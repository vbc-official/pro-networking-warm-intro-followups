#!/usr/bin/env python3
"""Python runner and input validator for pro-networking-warm-intro-followups."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "489",
  "slug": "pro-networking-warm-intro-followups",
  "title": "Building Authentic Professional Relationships and Warm Follow-Ups",
  "description": "Builds a sustainable, value-first networking system with crisp outreach scripts, warm introduction requests, informational interview agendas, and low-friction relationship maintenance.",
  "category": "Career, Productivity & Creator",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Networking Objective",
      "detail": "Goal (e.g., career exploration, industry peers, mentorship, advisory, client referrals)."
    },
    {
      "field": "Target Contacts / Tiers",
      "detail": "Key people or archetypes (dormant ties, 2nd-degree intros, cold industry leaders)."
    },
    {
      "field": "User Background & Value",
      "detail": "Relevant experience, shared communities/alumni links, or helpful insights you can offer."
    },
    {
      "field": "Weekly Time Budget",
      "detail": "Realistic weekly minutes available for outreach and relationship maintenance."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Audit and Tier Your Existing Network",
      "actions": [
        "List 25-50 contacts across three tiers: Inner Circle (quarterly), Warm/Dormant Ties (semi-annual), and New Target Peers.",
        "Set up a lightweight CRM/spreadsheet tracking Name, Context, Last Contact Date, and Next Touchpoint."
      ]
    },
    {
      "stepTitle": "Draft Value-First Outreach & Reconnection Scripts",
      "actions": [
        "Write a 3-to-4-sentence reconnection message referencing a shared memory, article, or milestone with zero immediate ask.",
        "Write a specific, respectful 15-to-20-minute informational chat request explaining why you value their specific perspective."
      ]
    },
    {
      "stepTitle": "Prepare Forwardable Warm-Intro Blurbs",
      "actions": [
        "Create a double-opt-in intro request template plus a self-contained 4-sentence forwardable blurb the connector can pass along in 10 seconds.",
        "Include a clear 'no pressure' opt-out line so the mutual contact never feels awkward declining."
      ]
    },
    {
      "stepTitle": "Structure High-Signal 20-Minute Conversations",
      "actions": [
        "Prepare 4-5 sharp, non-Googleable questions tailored to the guest's actual work and transitions.",
        "End every chat on time with: 'Is there anything you are working on where I could be helpful, or one other person you think I should learn from?'"
      ]
    },
    {
      "stepTitle": "Execute the 24-Hour & 30-Day Follow-Up Loop",
      "actions": [
        "Send a thank-you note within 24 hours referencing one specific takeaway.",
        "Send a 30-day 'closed-loop update' sharing how you applied their advice."
      ]
    }
  ],
  "rules": [
    "4-Sentence Cold/Warm Outreach Cap: 1) Context/Connection, 2) Genuine Specific Observation, 3) Small Clear Ask, 4) Graceful Exit ('No pressure if swamped').",
    "Double Opt-In Intro Rule: Always ask the connector if they are comfortable making an intro before sending the forwardable email.",
    "Closed-Loop Rule: Always report back when advice helped you - <5% of people do this, making you instantly memorable."
  ],
  "pitfalls": [
    "Sending 'Can I pick your brain?' with no specific topic, duration, or reason.",
    "Asking for a job referral in the very first message to a stranger.",
    "Failing to follow up after someone spends 30 minutes helping you.",
    "Only reaching out to people when laid off or desperate."
  ],
  "checklist": [
    "Lightweight personal CRM tracking template.",
    "4 outreach templates (dormant tie, cold peer, warm intro request, forwardable blurb).",
    "20-minute informational interview question bank.",
    "24-hour thank-you and 30-day closed-loop follow-up templates."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
