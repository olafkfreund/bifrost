---
title: "What's new: the program board, lifecycle sync, and a real migration on camera"
layout: default
date: 2026-06-20
nav_exclude: true
description: "Recent features — a GitHub-native program board (Board / Roadmap / Issues), proposal lifecycle synced to board status, a management KPI and roadmap-snapshot export, and a full screencast of a real Azure DevOps migration."
---

# What's new: the program board, lifecycle sync, and a real migration on camera
{: .fs-8 }

{{ page.date | date: "%B %-d, %Y" }}
{: .fs-3 .fw-300 .text-grey-dk-000 }

The last few weeks added a way to **run the migration on GitHub itself**, tightened the link
between the review portal and that plan, and put the whole end-to-end loop on camera against a
real Azure DevOps organisation. Here is what shipped.

---

## A GitHub-native program board

A portfolio migration is a programme of work, not a single conversion — so Bifrost now provisions
the place to track it on GitHub's own golden-path features. From a dry-run plan, it creates a
dedicated repo and an org Project with three views surfaced in the portal under one menu:

- **Board** — the kanban mirror of every pipeline's migration state.
- **Roadmap** — a wave timeline, so a hundred pipelines become a sequenced plan rather than a flat
  backlog.
- **Issues** — one tracking issue per pipeline, carrying its risk band and manual-task runbook.

Provisioning goes through the GitHub GraphQL API and is **gated** — like every outward-facing
path in Bifrost, it is opt-in and does nothing until you enable it. The default remains the
air-gapped, single-box experience where nothing leaves your network.

## The proposal lifecycle now drives board status

The review portal and the board are no longer two separate pictures. As a proposal moves through
its lifecycle — `draft -> in_review -> approved -> committed -> validated` — that transition is
**synced to the tracking issue's Status** on the program board. Approve a conversion in the
three-pane diff and the board reflects it; the audit log records the transition either way. The
board is a live view of the migration, not a snapshot someone has to keep up to date by hand.

## Management export: KPIs and a roadmap snapshot

For the people who own the migration but do not live in the portal, there is a one-click export:
a **KPI summary** (how much of the portfolio is converted, reviewed, committed, and validated, with
the risk mix) and a **roadmap snapshot** suitable for a status deck. The numbers come straight
from the deterministic risk model and the job state machine — the same source of truth the
engineers see, so the report never drifts from reality.

## A real migration, end to end, on camera

Finally, the thesis is now something you can watch rather than take on trust. The new
[showcase]({{ '/showcase' | relative_url }}) is a screencast of a **real** migration of a live
Azure DevOps organisation — three projects, six YAML pipelines — to GitHub Actions: a portfolio
audit, the Importer's conversion with Bifrost surfacing the gaps, a grounded review in the portal,
real pull requests opened against public repositories, and the program board tracking it all. The
recording is backed by a published transcript and the exact scripts used to produce it, so the run
is reproducible rather than a polished demo.

It is on the [showcase page]({{ '/showcase' | relative_url }}) and linked from the
[home page]({{ '/' | relative_url }}).

---

Under the hood the conversion path keeps getting more honest, too: a dry-run that the Importer
cannot convert (it writes an `error.txt` instead of a workflow) is now surfaced as a clear failure
rather than passing through as an empty, falsely low-risk proposal. Review-first means the reviewer
sees the failure — never a silent gap.

As always: the LLM explains and fills gaps; it never produces the risk score, and it never converts
a pipeline from scratch. Everything above is opt-in, attestable, and works with a local model only.
