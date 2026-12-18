#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
