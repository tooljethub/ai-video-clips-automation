#!/usr/bin/env bash
# Structure + content checks for ai-video-clips-automation.
# Usage: bash tests/verify.sh   (from repo root or anywhere)
set -u
cd "$(dirname "$0")/.." || exit 1
fail=0
check_file() { if [ -f "$1" ]; then echo "OK   file $1"; else echo "FAIL missing $1"; fail=1; fi; }
check_grep() { # file, pattern, label
  if grep -qi -- "$2" "$1" 2>/dev/null; then echo "OK   $3"; else echo "FAIL $3 ($1)"; fail=1; fi
}

for f in README.md LICENSE CHANGELOG.md CONTRIBUTING.md \
  docs/workflow-long-to-shorts.md docs/caption-spec.md docs/frame-spec.md \
  docs/publish-checklist.md \
  skills/clip-selection/SKILL.md skills/caption-timing/SKILL.md \
  skills/shorts-hook/SKILL.md \
  examples/clip-plan.example.json tests/verify.sh; do
  check_file "$f"
done

# Keyword-rich README
for kw in "ai video clips" "youtube shorts automation" "video captions" "clip generator"; do
  check_grep README.md "$kw" "README keyword: $kw"
done

# Locked rules present
check_grep README.md "not affiliated with ToolJet" "non-affiliation note"
check_grep README.md "bottom ~15%" "dark bottom control zone rule"
check_grep README.md "#2563eb" "blue inner edge"
check_grep README.md "TOOLJETHUB.COM" "frame top text"
check_grep docs/frame-spec.md "Try it FREE" "frame bottom text"
check_grep docs/caption-spec.md "word-by-word" "word-by-word captions"
check_grep docs/workflow-long-to-shorts.md "16:00" "publish blocks PKT"
check_grep docs/workflow-long-to-shorts.md "30-minute" "30-minute platform gap"
check_grep LICENSE "MIT License" "MIT licence"
check_grep LICENSE "ToolJet Hub" "licence holder"

# Skills have front matter name
for s in clip-selection caption-timing shorts-hook video-or-channel-scope moment-clip-pipeline documentary-pipeline; do
  check_grep "skills/$s/SKILL.md" "^name: $s" "skill front matter: $s"
done

# Documentary skill: exact command workflow + file contract + attribution
for kw in "vo.mp3" "assets.zip" "theradiotv.net/documentaries-with-free-skill-file" "parts"; do
  check_grep skills/documentary-pipeline/SKILL.md "$kw" "documentary skill: $kw"
done
check_grep skills/documentary-pipeline/SKILL.md 'send exactly `run`' "documentary skill: run command"
check_grep skills/documentary-pipeline/SKILL.md 'send `start`' "documentary skill: start command"

# Every local link in README points at a real file
if command -v python3 >/dev/null 2>&1; then
  if python3 - <<'PYEOF'
import pathlib, re, sys
text = pathlib.Path("README.md").read_text()
broken = [u for u in re.findall(r"\[[^\]]*\]\(([^)]+)\)", text)
          if not u.startswith(("http", "mailto:", "#"))
          and not pathlib.Path(u.split("#")[0]).exists()]
sys.exit(1 if broken else 0)
PYEOF
  then
    echo "OK   README local links all exist"
  else
    echo "FAIL README has broken local links"; fail=1
  fi
fi

# Example JSON is valid
if command -v python3 >/dev/null 2>&1; then
  if python3 -m json.tool examples/clip-plan.example.json >/dev/null 2>&1; then
    echo "OK   example JSON valid"
  else
    echo "FAIL example JSON invalid"; fail=1
  fi
else
  echo "SKIP JSON check (python3 not found)"
fi

# Publish checklist: exact description + exactly 10 topics listed
check_grep docs/publish-checklist.md "AI video clips automation: turn long tutorials" "exact GitHub description"
topics=$(sed -n '/^ai-video-clips$/,/^ai-video-generator$/p' docs/publish-checklist.md | grep -c '^[a-z0-9-]*$')
if [ "$topics" -eq 10 ]; then echo "OK   10 GitHub topics"; else echo "FAIL topics count=$topics (want 10)"; fail=1; fi

# Secret-pattern scan (file + line only, never values)
pattern='(sk-[A-Za-z0-9]{20,}|ghp_[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}|BEGIN [A-Z ]*PRIVATE KEY|api[_-]?key[[:space:]]*[:=][[:space:]]*[^[:space:]]+|password[[:space:]]*[:=][[:space:]]*[^[:space:]]+)'
hits=$(grep -RInE --exclude-dir=.git "$pattern" . 2>/dev/null | cut -d: -f1,2)
if [ -z "$hits" ]; then
  echo "OK   secret scan: 0 hits"
else
  echo "FAIL secret scan hits (file:line):"; echo "$hits"; fail=1
fi

if [ "$fail" -eq 0 ]; then echo "PASS all checks"; else echo "FAILURES present"; fi
exit "$fail"
