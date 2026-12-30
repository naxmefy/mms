#!/usr/bin/env bash
# Run with bash tests/changelog.sh from the repository root. No GitHub access needed.
set -euo pipefail

repo=$(mktemp -d)
trap 'rm -rf -- "$repo"' EXIT
cp Makefile cliff.toml "$repo/"
cd "$repo"
git init -q
git config user.name Test
git config user.email test@example.invalid
git config commit.gpgsign false
git config tag.gpgsign false

# Capture the draft and its attachment without contacting GitHub.
mkdir bin
cat > bin/gh <<'EOF'
#!/usr/bin/env bash
set -eu
[[ "$*" == "release create $3 --verify-tag --draft --title $3 --notes-file - CHANGELOG.md" ]]
test -s CHANGELOG.md
cat > "$3.md"
EOF
chmod +x bin/gh
export PATH="$PWD/bin:$PATH"

git commit -q --allow-empty -m 'feat(tui): init (#24)' -m 'Closes #2'
git tag v0.1.0
make -s release-draft
grep -Fq '### feat' v0.1.0.md
grep -Fq '#### tui' v0.1.0.md
grep -Fq '/pull/24)' v0.1.0.md
grep -Fq '/issues/2)' v0.1.0.md

git commit -q --allow-empty -m 'fix: handle #123abc colors' -m 'Fixes #27'
if make -s release-draft 2>/dev/null; then
    echo "Expected an untagged checkout to fail" >&2
    exit 1
fi
git tag v0.2.0
make -s release-draft
grep -Fq '#### general' v0.2.0.md
grep -Fq 'handle #123abc colors' v0.2.0.md
grep -Fq '/issues/27)' v0.2.0.md
test "$(grep -c '^## ' v0.2.0.md)" -eq 1
test "$(grep -c '^## ' CHANGELOG.md)" -eq 2
