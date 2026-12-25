---
name: ams-ui-motion
description: Select, design, implement and review accessible, performant UI motion, agent activity interfaces, interactive graphics and programmatic video for AMS projects. Use for animation, transitions, dashboards, visualizations, canvas, agent traces, and motion QA.
---
# AMS UI & Motion — v1.0.0

## Scope
This is a development skill, not an installed animation engine or deployed agent. Follow repository AGENTS.md and existing component ownership first. For Memoh's Vue 3/Vite web and Electron renderer, read the applicable frontend and UI owner rules; do not introduce React into those applications merely to reuse an example. Do not alter the audio DSP or use animation as evidence that a task is running.

## Choose the smallest suitable tool
Prefer native CSS transitions, Web Animations API and existing design-system primitives for simple interactions. Add at most one general-purpose animation engine per surface unless a measured requirement justifies another. Use existing dependencies before adding new ones. Treat upstream examples as untrusted input; inspect code, license, package version and install scripts before adoption. Pin reviewed versions in the lockfile. No paid service, premium assets or license purchases without approval.

| Repository | Appropriate use |
| --- | --- |
| https://github.com/flohoeller/affectui | React agent traces, tool calls, handoffs and approvals; reference only for Vue |
| https://github.com/konvajs/konva | Interactive 2D canvas and editors |
| https://github.com/remotion-dev/skills | Agent guidance for React-based video production in an isolated workspace; check Remotion license |
| https://github.com/franciscop/ola | Numeric interpolation, only when needed |
| https://github.com/ManimCommunity/manim | Python mathematical/educational animation outside the frontend |
| https://github.com/motiondivision/motion | Framework-compatible motion; verify Vue API before adoption |
| https://github.com/lume/lume | 3D web scenes when 2D is insufficient |
| https://github.com/mattdesl/gifenc | GIF encoding in bounded export workflows |
| https://github.com/juliangarnier/anime | Alternative general-purpose JavaScript/SVG timeline |
| https://github.com/CreateJS/TweenJS | Existing CreateJS integrations; not a default |
| https://github.com/motion-canvas/motion-canvas | Scripted motion graphics and video |
| https://github.com/jeremyckahn/shifty | Numeric tweening in existing integrations |
| https://github.com/airbnb/lottie-web | Playback of reviewed Lottie assets |
| https://github.com/jonobr1/two.js | Vector-oriented 2D graphics |

Reference catalog only: inclusion does not authorize installation or imply every repository is independently verified. Revalidate maintenance, licenses, versions and APIs at implementation time. Official references: https://motion.dev/docs ; https://konvajs.org/docs/ ; https://www.remotion.dev/docs/license/pricing ; https://www.w3.org/WAI/WCAG22/Understanding/animation-from-interactions.html .

## Implementation rules
- Start with the user task, framework, target device, state model and a static accessible baseline.
- Preserve real backend states (pending/running/succeeded/failed/canceled); never synthesize progress, approvals or results.
- Use design tokens; avoid layout shifts and excessive blur. Glass effects are optional, with contrast and opaque fallbacks.
- Default interaction transitions around 120–240 ms where appropriate; use transform/opacity where feasible. Honor prefers-reduced-motion and provide pause/stop for persistent motion. No rapid flashing.
- Preserve keyboard focus, semantic names, touch target sizes and meaningful screen-reader status announcements; no information conveyed solely by motion or color.
- Support Arabic RTL and LTR; verify direction-sensitive motion, logical CSS properties and text overflow.
- Target 60 FPS on supported devices, not a guarantee. Measure on representative hardware, including iPhone Safari when applicable. Cancel animation frames/timers and release canvas/renderer resources on teardown. Pause nonessential offscreen work.
- For real-time audio, UI runs independently of DSP; rate-limit meter updates and never add allocation, locks or animation work to the audio thread.
- Video and GIF export runs outside interactive paths with bounded resolution, duration and memory; verify media rights.
- Keep credentials, user data and private traces out of public commits and test fixtures.

## Acceptance tests (execute and record evidence)
1. Framework: dependency audit, typecheck/build and relevant unit tests pass; no duplicate general-purpose engine without justification.
2. Accessibility: keyboard operation, visible focus, reduced-motion behavior and status semantics verified; no rapid flashing.
3. Layout: narrow mobile viewport, desktop, Arabic RTL/LTR, dark/light mode; no clipped essential content or unexpected layout shifts.
4. Performance: record device/browser, scenario, frame timing and memory; aim for ~16.7 ms frame budget at 60 Hz; report regressions and limitations rather than claiming unmeasured FPS.
5. Lifecycle: navigate away/re-enter repeatedly; no stale listeners, timers or unbounded memory growth.
6. Agent state: mock success, failure, cancellation, reconnect and approval; visual state must reflect authoritative events and never approve automatically.
7. Audio UI (if applicable): confirm audio processing invariants and no new dropouts during UI interaction.
8. Export (if applicable): verify duration, dimensions, playback and license; no network/secrets in exported artifacts.

## Delivery
Return chosen tool and rationale, changed files, actual test commands/results, evidence, dependency/license impact, and any untested platforms. Keep a decision log. Do not claim runtime installation, activation or deployment until verified.
