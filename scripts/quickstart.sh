#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="489"
SKILL_SLUG="pro-networking-warm-intro-followups"
REPO_URL="https://github.com/vbc-official/pro-networking-warm-intro-followups.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Networking Objective" "Goal (e.g., career exploration, industry peers, mentorship, advisory, client referrals)."
  printf '  - %s: %s\n' "Target Contacts / Tiers" "Key people or archetypes (dormant ties, 2nd-degree intros, cold industry leaders)."
  printf '  - %s: %s\n' "User Background & Value" "Relevant experience, shared communities/alumni links, or helpful insights you can offer."
  printf '  - %s: %s\n' "Weekly Time Budget" "Realistic weekly minutes available for outreach and relationship maintenance."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Lightweight personal CRM tracking template."
  printf '%s\n' "2. [ ] 4 outreach templates (dormant tie, cold peer, warm intro request, forwardable blurb)."
  printf '%s\n' "3. [ ] 20-minute informational interview question bank."
  printf '%s\n' "4. [ ] 24-hour thank-you and 30-day closed-loop follow-up templates."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Audit and Tier Your Existing Network"
  printf '   - %s\n' "List 25-50 contacts across three tiers: Inner Circle (quarterly), Warm/Dormant Ties (semi-annual), and New Target Peers."
  printf '   - %s\n' "Set up a lightweight CRM/spreadsheet tracking Name, Context, Last Contact Date, and Next Touchpoint."
  printf '%s\n' "2. Draft Value-First Outreach & Reconnection Scripts"
  printf '   - %s\n' "Write a 3-to-4-sentence reconnection message referencing a shared memory, article, or milestone with zero immediate ask."
  printf '   - %s\n' "Write a specific, respectful 15-to-20-minute informational chat request explaining why you value their specific perspective."
  printf '%s\n' "3. Prepare Forwardable Warm-Intro Blurbs"
  printf '   - %s\n' "Create a double-opt-in intro request template plus a self-contained 4-sentence forwardable blurb the connector can pass along in 10 seconds."
  printf '   - %s\n' "Include a clear 'no pressure' opt-out line so the mutual contact never feels awkward declining."
  printf '%s\n' "4. Structure High-Signal 20-Minute Conversations"
  printf '   - %s\n' "Prepare 4-5 sharp, non-Googleable questions tailored to the guest's actual work and transitions."
  printf '   - %s\n' "End every chat on time with: 'Is there anything you are working on where I could be helpful, or one other person you think I should learn from?'"
  printf '%s\n' "5. Execute the 24-Hour & 30-Day Follow-Up Loop"
  printf '   - %s\n' "Send a thank-you note within 24 hours referencing one specific takeaway."
  printf '   - %s\n' "Send a 30-day 'closed-loop update' sharing how you applied their advice."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "4-Sentence Cold/Warm Outreach Cap: 1) Context/Connection, 2) Genuine Specific Observation, 3) Small Clear Ask, 4) Graceful Exit ('No pressure if swamped')."
  printf '  * %s\n' "Double Opt-In Intro Rule: Always ask the connector if they are comfortable making an intro before sending the forwardable email."
  printf '  * %s\n' "Closed-Loop Rule: Always report back when advice helped you - <5% of people do this, making you instantly memorable."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
