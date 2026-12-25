---
name: ams-design-intelligence
description: Plan, design, build and independently review distinctive, accessible UI for AMS projects. Use for new interfaces, dashboard layout, landing pages, brand websites, moodboards, UX audits, and visual refinement. Pair with ams-ui-motion for motion implementation.
---
# AMS Design Intelligence — v1.0.0

## Scope and precedence
Follow the active project's AGENTS.md, user requirements, existing design system, framework, accessibility and security constraints before this skill. This skill is original orchestration guidance, not a vendored copy of upstream packages. It does not install external dependencies or imply that upstream skills have been activated.

## Select a reference by task
| Source | Use |
| --- | --- |
| https://github.com/flohoeller/affectui | Agent components and trace patterns; React examples are reference only for Vue |
| https://github.com/prathameshagrawal/design-anti-slop | Structural and conceptual layout critique; likely match for the abbreviated source supplied |
| https://github.com/pbakaus/impeccable | Independent critique, audit and visual refinement |
| https://github.com/nextlevelbuilder/ui-ux-pro-max-skill | UX patterns, design tokens and framework guidance |
| https://github.com/Leonxlnx/taste-skill | Landing pages and creative direction |
| https://github.com/LeoStehlik/no-slop-ui | Operational dashboards and information hierarchy |
| https://github.com/anthropics/skills/tree/main/skills/frontend-design | Frontend design approach and deliberate composition |
| https://github.com/agshinrajabov/no-slop-design | Reference research and moodboard-first design |
| https://github.com/Nutlope/hallmark | Brand pages, distinctiveness and anti-pattern review |
| https://github.com/emilkowalski/skills | Interaction polish and motion review |

Choose one lead for the surface, one complementary source and a separate review pass. Do not run every tool on every task. Inspect licenses, versions, instructions and scripts before using external content; pin reviewed revisions, do not auto-execute downloaded scripts, and never send private data to external services without authorization. Do not replace Vue with React in Memoh to reuse a component. The separate ams-ui-motion skill governs motion implementation and testing.

## Workflow
1. Discover: identify audience, primary task, existing components, platform, real content, brand constraints, language and expected output. Preserve existing interactions. Ask only if a missing answer prevents safe useful progress.
2. Research: for major new visual directions, collect 3–5 relevant, legally usable references with source URLs and rationale. Write an annotated moodboard or equivalent reference brief. Do not copy a competitor's identity or fabricate references.
3. Compose: define information hierarchy, layout, action priority, typography, spacing and color tokens. Choose a distinctive direction appropriate to the product, not decorative novelty. Use real or clearly labeled sample content.
4. Build: reuse components, respect framework and tokens, implement real actions, loading, empty, error, disabled and success states. Never show invented approvals, metrics or testimonials.
5. Review: inspect a rendered page independently of the generation pass. Prioritize blocking usability and accessibility defects before aesthetics; compare with the brief and baseline. Test keyboard, focus, contrast, zoom, responsive behavior, Arabic RTL, reduced motion and actual action wiring.
6. Refine: fix blockers and high-priority defects, rerun affected checks, then polish spacing, typography and motion. Do not break existing functionality to improve appearance. Document changes and unresolved issues.
7. Deliver: report paths, reference sources, decisions, actual tests, screenshots when available and remaining risks. Record durable brand decisions in project DESIGN.md where appropriate; never claim untested browser or performance results.

## Project routing
- AMS AI OS: real agent states and clear approvals, readable traces, Vue-compatible components.
- AMS Daily: priority of tasks and decisions; functional mobile layout, no ornamental charts.
- RMX and DJ interfaces: accessible audio controls; UI thread and DSP isolation; meters reflect real signals.
- Rim Technology: use the approved brand palette, authentic service evidence, and working booking/contact paths; never invent customer claims.
- Brand and landing pages: one clear primary conversion, content-led layout and verified claims.

## Acceptance criteria
- A1: primary user task and action are clear; information hierarchy matches the surface.
- A2: source citations and design rationale exist for major new visual directions; no copied identity or fabricated references.
- A3: component ownership and design tokens are respected; no unreviewed dependencies.
- A4: actual interactive states and links work, including failure and recovery.
- A5: keyboard, focus, contrast, reduced motion and mobile/RTL requirements are tested where applicable.
- A6: before/after or rendered evidence supports review findings; no unverified score inflation.
- A7: no invented facts, hidden approvals, secrets, or exposed private traces.
- A8: performance is measured when relevant, not asserted; motion follows ams-ui-motion.

## Review format
List findings with severity (blocker, high, medium, low), evidence, proposed fix, and retest result. Mark a check as not run if evidence is unavailable. Do not certify a production deployment from a static skill-file check.
