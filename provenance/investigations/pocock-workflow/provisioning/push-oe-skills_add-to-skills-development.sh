#!/usr/bin/env bash
set -euo pipefail
set -x

# --- Configuration ---
readonly OE_SKILLS_PATH="/space/code_repositories/ai/mattpocock/oe-skills"
readonly SKILLS_DEV_PATH="/space/code_repositories/ai/mattpocock/skills-development"
readonly REMOTE="https://github.com/incus-skills"

# --- 1. Initial commit of oe-skills ---
cd "$OE_SKILLS_PATH"
# git init 2>/dev/null || true
# git add -A
# git commit -m "feat: initial OE skills collection (LPL + 28 instruments)
#
# - 28 skills (26 core + bind-terrain + tension)
# - SKILLS-TOPOLOGY.md (third diagram)
# - POLICY.md (14 rules)
# - INGRESS.md (layering, disciplines, ingress points)
# - WORKFLOWS.md (6 task-type diagrams)
# - DOCS-FORM.md (_docs.md template)
# - diagrams/ (traversal.mmd, constraint.mmd)
# - skills/map-entropy/_docs.md (worked example)"
#
# Create remote repo if it doesn't exist (requires gh CLI)
if ! git remote get-url origin 2>/dev/null; then
  gh repo create incus-skills/oe-skills --private --source . --remote origin
fi

git push -u origin master

# --- 2. Clone skills-development ---
if [[ ! -d "$SKILLS_DEV_PATH" ]]; then
  git clone "$REMOTE/skills-development.git" "$SKILLS_DEV_PATH"
fi

cd "$SKILLS_DEV_PATH"
git pull origin master

# --- 3. Add oe-skills as a submodule ---
git submodule add "$REMOTE/oe-skills.git" oe-skills

# --- 4. Commit and push the submodule addition ---
git commit -m "feat: add oe-skills as submodule

LPL + 28 instruments for Ecology Oriented Programming.
Terrain-specific vocabulary under the terrain-agnostic LPL grammar."

git push origin master

echo ""
echo "Done."
echo "  oe-skills:      $REMOTE/oe-skills"
echo "  skills-dev:     $REMOTE/skills-development (with oe-skills submodule)"
echo ""
echo "Verify:"
echo "  cd $SKILLS_DEV_PATH && git submodule status"
