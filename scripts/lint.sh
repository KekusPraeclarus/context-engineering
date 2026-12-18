#!/usr/bin/env bash
# Mechanical checks for a context graph: broken relative links, stale
# last_verified stamps, ASD-STE100 punctuation, orphaned skill files,
# prompt/command sync, the gotchas inbox, and always-on layer size. Errors fail
# the run, warnings do not.
#
# Usage:
#   lint.sh               self-lint the skill
#   lint.sh <project-dir> lint a project's markdown + report its always-on size
set -u

SKILL_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TARGET="${1:-$SKILL_ROOT}"
TARGET="$(cd "$TARGET" 2>/dev/null && pwd)" || { echo "ERROR  target directory not found: ${1:-}"; exit 1; }

ERRORS=0
WARNINGS=0
err()  { echo "ERROR  $1"; ERRORS=$((ERRORS + 1)); }
warn() { echo "WARN   $1"; WARNINGS=$((WARNINGS + 1)); }

STALE_DAYS=120
CUTOFF="$(date -v-${STALE_DAYS}d +%Y-%m-%d 2>/dev/null || date -d "${STALE_DAYS} days ago" +%Y-%m-%d)"

# A project lists trees that are data or frozen records. The punctuation check
# skips those prefixes. Broken links in the same files still fail the run.
EXCEPT_PREFIXES=()
if [ -f "$TARGET/ops/context-lint-exceptions" ]; then
  while IFS= read -r prefix || [ -n "$prefix" ]; do
    case "$prefix" in
      ''|\#*) continue ;;
    esac
    prefix="${prefix%$'\r'}"
    prefix="${prefix#"${prefix%%[![:space:]]*}"}"
    prefix="${prefix%"${prefix##*[![:space:]]}"}"
    prefix="${prefix%/}"
    [ -n "$prefix" ] || continue
    EXCEPT_PREFIXES+=("$prefix")
  done < "$TARGET/ops/context-lint-exceptions"
fi

punct_exempt() {
  local rel="$1" prefix
  [ "${#EXCEPT_PREFIXES[@]}" -eq 0 ] && return 1
  for prefix in "${EXCEPT_PREFIXES[@]}"; do
    case "$rel" in
      "$prefix"|"$prefix"/*) return 0 ;;
    esac
  done
  return 1
}

# Prune by directory name, never by full path: an absolute path under a dotted
# parent such as ~/.cursor would otherwise match a '*/.*/*' filter and silently
# exclude every file.
md_files() {
  find "$TARGET" -mindepth 1 \
    \( -type d \( -name '.*' -o -name node_modules -o -name target -o -name dist -o -name build -o -name lib \) -prune \) \
    -o \( -type f -name '*.md' -print \)
}

# --- links + freshness on every markdown file under target ---
while IFS= read -r f; do
  rel="${f#"$TARGET"/}"

  # A template's links point into a project that does not exist yet, so they
  # are examples rather than references.
  skip_links=0
  if [ "$TARGET" = "$SKILL_ROOT" ]; then
    case "$rel" in templates/*) skip_links=1 ;; esac
  fi

  in_code=0
  while IFS= read -r line; do
    [ "$skip_links" -eq 1 ] && break
    case "$line" in
      '```'*) in_code=$((1 - in_code)); continue ;;
    esac
    [ "$in_code" -eq 1 ] && continue
    case "$line" in
      *']('*) ;;
      *) continue ;;
    esac
    while IFS= read -r link; do
      [ -z "$link" ] && continue
      case "$link" in
        http://*|https://*|mailto:*|'#'*|'{'*) continue ;;
      esac
      path="${link%%#*}"
      [ -z "$path" ] && continue
      case "$path" in
        '~'*) abs="${path/#\~/$HOME}" ;;
        /*)   abs="$path" ;;
        *)    abs="$(dirname "$f")/$path" ;;
      esac
      [ -e "$abs" ] || err "$rel: broken link -> $link"
    done < <(printf '%s\n' "$line" | grep -oE '\]\([^)]+\)' | sed -E 's/^\]\(//; s/\)$//')
  done < "$f"

  # ASD-STE100 punctuation: an em-dash, en-dash, or prose semicolon marks a
  # sentence that needs a split. Code fences and inline code are exempt.
  # ops/context-lint-exceptions skips trees that are data or frozen records.
  if ! punct_exempt "$rel"; then
    in_code=0
    lineno=0
    while IFS= read -r line; do
      lineno=$((lineno + 1))
      case "$line" in
        '```'*) in_code=$((1 - in_code)); continue ;;
      esac
      [ "$in_code" -eq 1 ] && continue
      stripped="$(printf '%s' "$line" | sed -E 's/`[^`]*`//g')"
      case "$stripped" in
        *—*|*–*) warn "$rel:$lineno: em-dash or en-dash in prose (split the sentence)" ;;
      esac
      case "$stripped" in
        *\;*) warn "$rel:$lineno: semicolon in prose (split the sentence)" ;;
      esac
    done < "$f"
  fi

  # File mtime changes on copy and checkout, so only the explicit stamp counts
  lv="$(grep -m1 '^last_verified:' "$f" | awk '{print $2}')"
  case "$lv" in
    [0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9])
      [ "$lv" \< "$CUTOFF" ] && warn "$rel: last_verified $lv is older than $STALE_DAYS days" ;;
  esac
done < <(md_files)

# --- skill self-lint extras ---
if [ "$TARGET" = "$SKILL_ROOT" ]; then
  # An unreachable file is dead weight: it costs maintenance and no agent finds
  # it. Each ref and each template must be reachable from SKILL.md or a ref.
  for f in "$SKILL_ROOT"/refs/*.md; do
    b="$(basename "$f")"
    grep -qF "refs/$b" "$SKILL_ROOT/SKILL.md" || err "refs/$b is orphaned: SKILL.md does not route to it"
  done

  for t in "$SKILL_ROOT"/templates/*.md; do
    b="$(basename "$t")"
    grep -rqF "templates/$b" "$SKILL_ROOT/SKILL.md" "$SKILL_ROOT/refs" "$SKILL_ROOT/prompts" \
      || err "templates/$b is orphaned: nothing links to it"
  done

  for p in "$SKILL_ROOT"/prompts/*.md; do
    b="$(basename "$p")"
    grep -qF "prompts/$b" "$SKILL_ROOT/SKILL.md" || err "SKILL.md does not route to prompts/$b"
    grep -qF "/${b%.md}" "$SKILL_ROOT/README.md" || err "README.md command list is missing /${b%.md}"
    if [ -d "$HOME/.cursor/commands" ]; then
      cmd="$HOME/.cursor/commands/$b"
      if [ -L "$cmd" ] && [ ! -e "$cmd" ]; then
        err "broken command symlink: $cmd"
      elif [ ! -e "$cmd" ]; then
        warn "$b is not symlinked into ~/.cursor/commands"
      fi
    fi
  done
fi

# --- gotchas inbox must be drained (project mode) ---
if [ "$TARGET" != "$SKILL_ROOT" ]; then
  # docs/ is the legacy home. An unverified inbox there is ambient-loadable.
  [ -f "$TARGET/docs/gotchas.md" ] && err "docs/gotchas.md: move the inbox to ops/gotchas.md (outside the default context path)"
  if [ -f "$TARGET/ops/gotchas.md" ]; then
    g="$TARGET/ops/gotchas.md"
    entries="$(grep -cE '^- G[0-9]+ \[' "$g")"
    size="$(wc -c < "$g" | tr -d ' ')"
    if [ "$entries" -gt 0 ]; then
      warn "ops/gotchas.md holds $entries undrained entr(ies) - promote or delete on the next session-learning/maintenance pass"
    fi
    if [ "$entries" -gt 30 ] || [ "$size" -gt 4096 ]; then
      err "ops/gotchas.md exceeds cap ($entries entries, ${size}B > 30 entries / 4KB) - drain immediately"
    fi
  fi
fi

# --- always-on layer size (project mode) ---
if [ "$TARGET" != "$SKILL_ROOT" ]; then
  total=0
  report() {
    sz="$(wc -c < "$1" | tr -d ' ')"
    total=$((total + sz))
    echo "INFO   always-on: ${1#"$TARGET"/} (~$((sz / 4)) tokens)"
  }
  for f in "$TARGET/AGENTS.md" "$TARGET/.cursorrules"; do
    [ -f "$f" ] && report "$f"
  done
  if [ -d "$TARGET/.cursor/rules" ]; then
    while IFS= read -r f; do
      grep -q '^alwaysApply: *true' "$f" && report "$f"
    done < <(find "$TARGET/.cursor/rules" -name '*.mdc')
  fi
  # A skill description loads each turn unless the skill opts out of model invocation
  if [ -d "$TARGET/.cursor/skills" ]; then
    while IFS= read -r f; do
      head_block="$(sed -n '1,10p' "$f")"
      printf '%s\n' "$head_block" | grep -q '^disable-model-invocation: *true' && continue
      sz="$(printf '%s\n' "$head_block" | grep -m1 '^description:' | wc -c | tr -d ' ')"
      total=$((total + sz))
      echo "INFO   always-on: ${f#"$TARGET"/} description (~$((sz / 4)) tokens)"
    done < <(find "$TARGET/.cursor/skills" -name SKILL.md)
  fi
  if [ "$total" -gt 0 ]; then
    echo "INFO   always-on layer total: ~$((total / 4)) tokens (see refs/rules-layer.md for the budget)"
  fi
fi

echo
echo "lint: $ERRORS error(s), $WARNINGS warning(s)"
[ "$ERRORS" -gt 0 ] && exit 1
exit 0
