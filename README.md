# SkillKit

> A skills system for Claude Code that teaches it exactly how to build your app, so you never have to explain the same thing twice.

**Version:** 1.9.0
**Author:** Manu
**License:** MIT
**Date:** 22/10/2026

---

## What is this?

This is a **skills system for Claude Code**. Copy one folder into your project, and Claude instantly knows:

- **What you're building** - Your app idea, features, and who it's for
- **How to build it** - The right patterns for your tech stack (TanStack Start, Supabase, Drizzle, etc.)
- **What you're working on** - Current tasks, progress, and where you left off
- **Security best practices** - Server-side authentication, protected routes, and secure patterns

**The core idea:** Skills auto-trigger based on what you're doing. Ask to "add payments" and Claude automatically uses the Stripe skill. Ask to "save my progress" and Claude updates your changelog and task list.

### Before & After

| Without Skills | With Skills |
|----------------|-------------|
| Re-explain your app every session | Describe once, Claude remembers forever |
| Claude forgets your tech stack | Claude knows exactly what tools you're using |
| Inconsistent code patterns | Same patterns applied consistently |
| "Where was I?" every morning | Progress tracked, context preserved |

---

## Quick Start

### New Project

1. **Copy `AGENTS.md` and the `.agents` folder** into your project root, then link the skills: `scripts/link-skills.sh /path/to/your-project`
2. **Start Claude Code** and say: *"Help me set up my project"*
3. **Answer a few questions** about what you're building
4. **Start building** - just describe what you want

### Existing Project

1. **Copy `AGENTS.md` and the `.agents` folder** into your project root, then link the skills: `scripts/link-skills.sh /path/to/your-project`
2. **Start Claude Code** and say: *"Help me set up my project"*
3. **Claude scans your codebase**, detects your tech stack, and generates documentation
4. **Confirm the findings** and start building

That's it. No configuration files to edit. No commands to memorize.

---

## How It Works

### What is a Skill?

A **skill** is a knowledge file that teaches Claude how to do something specific. Think of it like a reference guide that Claude reads when needed.

For example:
- The `stripe` skill contains patterns for payment integration
- The `better-auth` skill knows how to set up secure authentication
- The `shadcn` skill understands UI component patterns

**You don't need to read or edit these files.** Claude automatically uses the right skill based on what you're asking for. Just describe what you want in plain language.

### Skills Auto-Trigger

Skills are knowledge files that Claude reads when relevant. You don't invoke them - they activate automatically based on **trigger words** in what you say:

| What You Say | Skill Used | What Happens |
|--------------|------------|--------------|
| "Add user authentication" | `better-auth` | Sets up login, signup, sessions with your framework |
| "Create a database schema" | `prisma` or `drizzle` | Follows your ORM's patterns correctly |
| "Add payment processing" | `stripe` | Implements checkout, webhooks, subscriptions |
| "Add AI chat to my app" | `vercel-ai-sdk` | Sets up streaming, models, UI components |
| "Plan: make the widget look good at every size" | `feature-planner` | Plans one improvement with a three-column Definition of Done, builds it, and tries it in the running app |
| "Save my progress" | `session-log` | Updates changelog, tasks, dev context |
| "What should I work on?" | `task-tracker` | Shows status, suggests next task |
| "I tried it on my phone - the image looks off" | `task-tracker` | Turns what you saw into the next small lap |

**How trigger words work:** Each skill has specific words or phrases that activate it. For example, the `stripe` skill triggers on words like "payment", "checkout", "subscription", "billing". The `debugger` skill triggers on "error", "bug", "not working", "broken". You don't need to memorize these - just describe what you want naturally.

### Folder Structure

```
AGENTS.md                  # Canonical instructions all AI agents follow
.agents/
├── project/               # Project-specific (don't copy to other projects)
│   ├── projectbrief.md    # Your app description
│   ├── tasks.md           # Task list and progress
│   ├── changelog.md       # Session history
│   └── .setup-complete    # Setup marker
├── skills/                # Reusable - symlinked or copied to other projects
├── templates/             # Reusable - copy to other projects
├── commands/              # Reusable - copy to other projects
└── version.json
.claude/                   # Optional Claude Code compatibility
└── CLAUDE.md              # Pointer (@../AGENTS.md) so Claude Code loads AGENTS.md
```

### Core Files

These files give Claude context about your project:

| File | What It Does | When It's Used |
|------|--------------|----------------|
| `project/projectbrief.md` | Describes your app, tech stack, and features | Every conversation - Claude reads this first |
| `project/tasks.md` | Tracks what needs building and progress | When asking about status or next steps |
| `project/changelog.md` | Records session history | When saving progress or resuming work |
| `project/dev-context.md` | Architectural decisions, project config, in-progress state | Every conversation and when picking up unfinished work |

### Sharing Skills Across Projects

The folder structure separates project-specific files from reusable ones:

**To share skills with a new project, copy these folders:**
- `skills/`
- `templates/`
- `commands/`

**Don't copy:**
- `project/` (unique to each codebase)

---

## Workflow

### Starting Your Day

Just start chatting. Claude reads your project files and knows:
- What you're building
- Your tech stack
- Current tasks and their status
- Where you left off last session

### During Development

Describe what you want in plain language:

```
"Add a user profile page with avatar upload"
"Fix the bug where users can't log out"
"Make the dashboard load faster"
```

Claude uses the right skills automatically - Prisma patterns for database work, Shadcn patterns for UI, etc.

### The Build-Test-Try Loop

You build in small laps. You decide what to improve, define what "done" means, and try the result. Claude does the work in between and checks its own work before handing it to you.

```
plan -> approve -> build -> Claude tries it -> /wrap-up -> you try it -> next lap ... -> /go-live
```

**1. Plan one improvement.** Say "plan [what you want to improve]":

```
"Plan: the home widget looks cropped and only supports two sizes. Make it look good at every size."
```

Claude asks what good looks like, asks for screenshots, examples you like, or official docs links when they would help, and asks the few product questions that change the outcome. The plan includes a **Definition of Done** in three columns:

| Column | Who checks | Example |
|--------|------------|---------|
| Automated tests | The test suite, forever | "A logged-out visitor cannot see another user's data" |
| Claude checks in the running app | Claude, with screenshots | "The widget renders at every size, in every language" |
| You check on your device | You | "It feels right on my phone" |

Reading the Definition of Done is where you catch a misunderstanding for free, before anything is built on top of it.

**2. Claude builds and tries it.** Failing tests first, then code until they pass. Then Claude opens the real app (browser or simulator), screenshots every check, and fixes what is off. If it cannot check something, it tells you exactly what was not verified.

**3. `/wrap-up`.** Lint, tests, build, a pull request into `staging`, a fresh reviewer agent checks the change, merge into staging. It ends with a short "Try this" list and your staging link (or test build number for mobile).

**4. You try it.** On staging or your phone. Tell Claude what you saw in plain words. Each issue becomes the next small lap.

**5. `/go-live`.** When staging is ready for your users, Claude shows what will go live, asks for a yes, and releases it to production.

**Must Keep Working.** `dev-context.md` holds a short list of rules every change must respect (translations, accessibility, dark mode...). Every plan checks against it, so you don't have to repeat yourself.

### Ending Your Session

Say "save my progress" and Claude:
1. Updates `project/changelog.md` with what was accomplished
2. Updates `project/tasks.md` with completed and remaining items
3. Captures context in `dev-context.md` for unfinished features

Next session, Claude picks up exactly where you left off.

---

## Available Skills

### Workflow
| Skill | What It Does |
|-------|--------------|
| `project-setup` | Initialize new projects with recommended stack (TanStack Start, Supabase, Drizzle) |
| `feature-planner` | Plan one improvement per lap (intent, references, design spec, Must Keep Working, three-column Definition of Done), write failing tests first, build until green, then try it in the running app with screenshots |
| `session-log` | Save progress at session end |
| `task-tracker` | Track tasks and progress; turns what you saw on a test build into next-lap tasks |
| `dev-server` | Manage dev servers, kill ports |
| `skill-creator` | Create new skills from successful patterns |
| `code-reviewer` | Review code for quality, security, maintainability |
| `debugger` | Systematically investigate and fix errors |
| `update-stack` | Update all dependencies - audits outdated packages, fetches changelogs for major version jumps, classifies migration effort (Easy/Medium/Hard), then applies updates by choice |
| `improve` | Survey a codebase as a senior advisor and produce prioritized, self-contained implementation plans for other agents to execute (read-only) — **third-party**, by [shadcn](https://github.com/shadcn/improve) (MIT), see [Credits](#credits) |
| `plan-review` | Draft a plan, dispatch critic subagents to attack it, then present a hardened plan |

### Framework
| Skill | What It Does |
|-------|--------------|
| `astro` | Content-focused sites with islands architecture |
| `nextjs` | Next.js App Router patterns |
| `tanstack-start` | TanStack Start full-stack patterns, 5 rendering modes (CSR, SSR, data-only, RSC low-level, RSC composite) |

### Database
| Skill | What It Does |
|-------|--------------|
| `prisma` | Prisma ORM patterns |
| `drizzle` | Drizzle ORM patterns (recommended for serverless) |
| `supabase` | Supabase with Realtime subscriptions, RLS, and ORM integration |
| `convex` | Convex real-time backend |
| `electric-sql` | Electric SQL local-first sync (for self-hosted Postgres only) |
| `neon` | Neon serverless Postgres |
| `postgres-naming` | PostgreSQL naming conventions - snake_case in DB, camelCase in code, with ORM mapping examples |

### Auth
| Skill | What It Does |
|-------|--------------|
| `better-auth` | Better Auth with server-side protection, tRPC integration, TanStack Start patterns, plus official BetterAuth guides for security, 2FA, organizations, email/password |

### Payments
| Skill | What It Does |
|-------|--------------|
| `stripe` | Stripe checkout, webhooks, subscriptions |
| `polar` | Polar open-source monetization |

### UI
| Skill | What It Does |
|-------|--------------|
| `shadcn` | Shadcn UI component patterns (CLI v4: skills, presets, monorepo, dry-run, Base UI) |
| `untitledui` | Untitled UI React components |
| `pragmatic-drag-and-drop` | Atlassian's framework-agnostic drag-and-drop toolkit - draggable/drop target/monitor primitives, sortable lists, kanban boards, file drops, optional hitbox/auto-scroll/accessibility packages |
| `animation-patterns` | Web app UI animation patterns - button press feedback, icon states, skeleton loaders, toasts, modals, dropdowns, number tickers, spring physics, layout animations, state transitions |

### AI
| Skill | What It Does |
|-------|--------------|
| `vercel-ai-sdk` | Vercel AI SDK streaming and tools |
| `openrouter` | OpenRouter multi-model API |

### CMS
| Skill | What It Does |
|-------|--------------|
| `payload` | Payload CMS - collections, fields, hooks, access control, queries, adapters, plugins, custom endpoints, Form Builder, headless CMS patterns, deployment (official Payload skills + SkillKit extensions) |
| `payload-blocks` | Payload blocks field - define blocks, add blocks to collections, configure admin options (initCollapsed, isSortable, minRows, maxRows), render blocks on the frontend by blockType |
| `cms-migration` | Migrate from any CMS (WordPress, Contentful, Strapi, Sanity, Webflow) to Payload - interactive config-first workflow with field type reference |

### API
| Skill | What It Does |
|-------|--------------|
| `server-actions` | Next.js Server Actions |
| `orpc` | oRPC type-safe APIs |
| `unkey` | Unkey API key management |
| `zefix` | Zefix Swiss company lookup (search, UID, SOGC publications) |
| `apollo` | Apollo.io people and company enrichment, search, and CRM |

### Backend
| Skill | What It Does |
|-------|--------------|
| `durable-streams` | Resumable AI streaming |
| `motia` | Event-driven workflows, background jobs, multi-step processing |
| `workflow-devkit` | Vercel durable workflows |

### Cloudflare
Primary source of truth for Cloudflare-related skills: https://developers.cloudflare.com/

| Skill | What It Does |
|-------|--------------|
| `workers-core` | Foundation for Cloudflare Workers - wrangler CLI, bindings (KV, R2, D1, Durable Objects, Queues, AI, Hyperdrive), secrets, custom domains, static assets, Workers Builds CI/CD, Pages migration |
| `tanstack-start` | Deploy TanStack Start to Workers - Cloudflare Vite Plugin, bindings via cloudflare:workers, custom entrypoints for queues/crons, migration from Nitro |
| `astro` | Deploy Astro to Workers - static (SSG) and server-rendered (SSR), @astrojs/cloudflare adapter, bindings, Payload CMS integration |
| `react-vite` | Deploy React + Vite SPA to Workers - Worker API backend, SPA routing, Cloudflare Vite Plugin |
| `react-router` | Deploy React Router v7 (ex-Remix) to Workers - Cloudflare Vite Plugin, bindings via context.cloudflare.env, Durable Objects export |
| `nextjs` | Deploy Next.js to Workers - OpenNext adapter (@opennextjs/cloudflare), ISR with R2, dev vs preview, remote bindings |
| `agents` | Cloudflare Agents SDK - stateful AI agents with AIChatAgent and Think, state management (setState, SQL), tools (server/client/human-in-the-loop), scheduling (cron/delayed/interval), sub-agents (facets), managed fiber jobs, agent tool orchestration (agentTool), workflows, MCP, codemode (dynamic JS execution), shell/workspace, Chat SDK adapter, Postgres session providers, React hooks (useAgent, useAgentChat) |
| `agents-voice` | Voice AI agents on Cloudflare Workers - withVoice/withVoiceInput mixins, STT providers (WorkersAIFluxSTT, WorkersAINova3STT), TTS, barge-in interruption, React hooks (useVoiceAgent, useVoiceInput), framework-agnostic VoiceClient |
| `queues` | Cloudflare Queues - message queue for async processing with producers (send, sendBatch), push consumers (batch handler, ack/retry, exponential backoff), pull consumers (HTTP API), dead letter queues, message delays, Agents SDK integration |
| `tunnel` | Production Cloudflare Tunnel (cloudflared daemon) - dashboard and CLI tunnel creation, config.yml with ingress rules, origin parameters, run parameters, Docker and Kubernetes deployment, system service, replicas for HA, firewall rules (port 7844), Prometheus metrics, troubleshooting |
| `local-dev-tunnels` | Expose local dev server via Cloudflare Tunnel - quick tunnels (random trycloudflare.com URLs), named tunnels (stable hostnames), Wrangler flags (--tunnel, --tunnel-name), Vite plugin tunnel config, security considerations, Cloudflare Access protection |
| `sandbox-tunnels` | Cloudflare Sandbox SDK tunnels API - expose a service inside a sandbox container on a zero-config *.trycloudflare.com URL via sandbox.tunnels.get/list/destroy, TunnelInfo type, RPC transport requirement, glibc image constraint, limitations (no SSE, no persistent hostname, DNS warm-up, WARP egress) |
| `flagship` | Cloudflare Flagship feature flag service - wrangler binding, binding API (getBooleanValue/getStringValue/getNumberValue/getObjectValue/get + *Details variants), OpenFeature SDK (server provider for Workers/Node.js, client provider for browsers), targeting rules with 11 operators, percentage rollouts with consistent hashing, evaluation context, evaluation reasons and error codes |
| `dynamic-workers` | Cloudflare Dynamic Workers - spawn isolated Workers at runtime from code strings via LOADER.load()/get(), WorkerCode config, module types, egress control, custom bindings, Tail Workers observability, Durable Object Facets, Dynamic Workflows, runtime bundling with @cloudflare/worker-bundler |

### Deployment
| Skill | What It Does |
|-------|--------------|
| `vercel` | Vercel deployment |
| `netlify-edge` | Netlify Edge Functions |
| `railway` | Railway deployment platform - projects, services, databases, domains, CLI, GraphQL API (official Railway skill) |
| `cloudflare-pages` | Astro + Payload CMS monorepo deployment to Railway (backend) + Cloudflare Pages (frontend), deploy hooks, R2 storage (legacy - see Cloudflare skills) |
| `appwrite` | Appwrite BaaS |

### Email
| Skill | What It Does |
|-------|--------------|
| `autosend` | AutoSend transactional and marketing email (volume-based pricing, Resend drop-in compatible) |
| `resend` | Resend email platform - sending, receiving, React Email templates, deliverability, compliance (includes official Resend skills) |
| `unosend` | Unosend email, SMS, and WhatsApp API - transactional/bulk sending, templates, email validation, audiences, contacts, webhooks, scheduled delivery |

### Platform
| Skill | What It Does |
|-------|--------------|
| `chrome-extension` | Chrome Extension (MV3) |
| `expo` | Expo mobile apps, i18n, Expo UI (SwiftUI/Jetpack Compose) |
| `react-native` | React Native patterns, animations with React Native Ease |
| `wordpress` | WordPress plugins |
| `app-onboarding` | Design and build a high-converting questionnaire-style mobile app onboarding flow |
| `app-store` | Apple App Store asset best practices - app icon, screenshots, app previews, product page header, search results creative, In-App Events, submission checklist |

### Scraping
| Skill | What It Does |
|-------|--------------|
| `firecrawl` | Firecrawl web scraping, crawling, search, and file parsing - scrape (markdown, extract, question, highlights, video, audio, branding), crawl (multi-page with streaming), search (domain filtering, categories), parse (local PDF/DOCX/XLSX upload), map, batch scrape, lockdown mode |

### Tooling
| Skill | What It Does |
|-------|--------------|
| `bun` | Bun runtime |
| `react-doctor` | React Doctor code health scanning, ESLint integration, and CI gating for web and React Native projects |
| `test-harness` | Set up a test runner (Vitest for fast checks, Playwright for browser journeys) so acceptance checks have somewhere to live |
| `ultracite-setup` | Ultracite linting setup and configuration |
| `validation` | Zod/Valibot/ArkType validation |

### Design
| Skill | What It Does |
|-------|--------------|
| `ui-ux` | Master UI/UX design skill for **web and mobile** - one entry point covering craft (8pt grid, red square method, block framing, proximity, typography, color, depth), UX patterns (adaptive UI, empty/search states, input methods, post-purchase), conversion/decision design (framing, anchoring, trust, component tactics), and platform conventions (mobile touch/tab/safe-area/iOS-Material, web click/nav/responsive/hover). Folds in the former `typography` and `animation` skills. Cross-links `ui/shadcn`, `ui/animation-patterns`, `platform/expo`. **Third-party**, adapted from multiple sources (Malewicz/Hype4, UX Peak, Sips, Butterick, Supafast), see [Credits](#credits) |
| `emil-kowalski/*` | Eleven vendored skills for animation and UI polish decisions - `emil-design-eng` (overall philosophy), `animate`/`animate-expo` (build web/RN animations from scratch), `review-animations`/`improve-animations` (critique a diff / audit a whole codebase), `find-animation-opportunities` (where to add motion, and where not to), `animation-vocabulary` (name a motion effect), `apple-design` (Apple HIG translated for web), `ask-sonner` (Sonner toast library guide), `pick-ui-library` and `prototype` (manual-invoke only). **Third-party**, vendored unmodified from Emil Kowalski (creator of Sonner/Vaul), see [Credits](#credits) |

### Web Development
| Skill | What It Does |
|-------|--------------|
| `webdesign` | Master web design skill - orchestrates sub-skills for design philosophy, Tailwind implementation, UI polish, redesigns, and visual style systems |
| `hallmark` | Anti-AI-slop design skill for greenfield pages, audits, redesigns, and design extraction from URLs or screenshots — **third-party**, by [Nutlope (Hassan El Mghari)](https://github.com/Nutlope/hallmark) (MIT), see [Credits](#credits) |
| `scroll-cinematic` | Award-winning "3D scroll" website builder - cinematic hero + scroll-scrubbed canvas (requires Higgsfield MCP) |
| `tailwind-polish` | Tailwind CSS implementation techniques for production-quality UI polish |

### Tools
| Skill | What It Does |
|-------|--------------|
| `domain-brainstormer` | Find available domain names |

## Credits

Most skills in SkillKit are original work. A few are third-party skills, included as-is or lightly adapted, with their own license and authorship kept intact:

| Skill(s) | Original author | Source | License |
|----------|-----------------|--------|---------|
| `hallmark` | Hassan El Mghari (Nutlope) | [github.com/Nutlope/hallmark](https://github.com/Nutlope/hallmark) | MIT |
| `improve` | shadcn | [github.com/shadcn/improve](https://github.com/shadcn/improve) | MIT |
| `ui-ux` (craft + mobile conventions) | Michal Malewicz | [hype4.academy](https://hype4.academy) | - |
| `ui-ux` (UX patterns + conversion) | UX Peak | [uxpeak.com](https://uxpeak.com) | - |
| `ui-ux` (design philosophy) | Tim, Sips (Sips App) | - | - |
| `ui-ux` (web typography) | Butterick's Practical Typography | [practicaltypography.com](https://practicaltypography.com) | - |
| `ui-ux` (web motion) | Supafast | [withsupafast.com](https://withsupafast.com) | - |
| `design/emil-kowalski/*` | Emil Kowalski | [github.com/emilkowalski/skills](https://github.com/emilkowalski/skills) | MIT |
| Build-test-try loop (`feature-planner`, `wrap-up`, `task-tracker`) | Beto Moedano (Code with Beto), adapting Anthropic's AI-native SDLC playbook for solo builders | [codewithbeto.dev](https://codewithbeto.dev) | - |

The `ui-ux` and build-test-try loop sources are educational material (courses, talks, articles) whose rules and frameworks were adapted into skill form with attribution; they are not code libraries with a software license. If you are one of these creators and want the attribution changed or the content removed, open an issue.

---

## Creating Your Own Skills

When you accomplish something successfully, tell Claude:

```
"Create a skill from what we just did"
```

Claude packages the approach into a reusable skill. Next time you need the same pattern, it's applied automatically.

---

## For Vibe Coders

**You're the target audience.** This system is designed for product engineers who describe what they want in plain language.

### Tips

1. **Describe outcomes, not code**
   - "Add a dark mode toggle"
   - Not "Create a useState hook with..."

2. **One improvement per lap works best**
   - "Make the profile page load faster"
   - Not "Build the entire app"

3. **Point out inconsistencies**
   - "This doesn't match the dashboard"
   - Claude will check existing code and fix it

4. **Let Claude handle technical decisions**
   - You focus on what you want
   - Claude figures out how to build it

5. **Save your progress**
   - Say "save my progress" at session end
   - Or use `/log` slash command

---

## FAQ

**How do I start?**
Copy `.claude` to your project, open Claude Code, say "help me set up my project."

**Does this change my code?**
The skills system only adds files in `.claude`. Your app code changes as you request features.

**Can I use this with an existing project?**
Yes. Claude scans your codebase and auto-generates the projectbrief.

**How do I create new skills?**
Say "create a skill from what we just did" after accomplishing something you want to repeat.

**What about multi-session work?**
Say "save my progress" at session end. Claude saves context to `dev-context.md` so you pick up exactly where you left off.

**How does code review work?**
During `/wrap-up`, a fresh reviewer agent (one that hasn't seen your conversation) reviews every pull request on your machine, using the `code-reviewer` checklist. Claude checks its findings, fixes the real ones, and only then merges to staging. Greptile can be used instead if you prefer a cloud reviewer.

**How do I share skills with other projects?**
Copy `skills/`, `templates/`, and `commands/` folders. The `project/` folder stays unique to each codebase.

---

## Recommended Stack

For new web apps, the skills system recommends:

| Layer | Choice | Why |
|-------|--------|-----|
| Framework | TanStack Start | Modern full-stack React, no vendor lock-in |
| Database | Supabase | Managed Postgres, free tier, Realtime built-in |
| ORM | Drizzle | Lighter than Prisma, great for serverless |
| Auth | Better Auth | Flexible, server-side security, works with any DB |
| UI | Tailwind + shadcn/ui | Copy-paste components, easy customization |

The `project-setup` skill automatically recommends this stack and detects your package manager (bun, pnpm, npm, yarn).

---

## Changelog

### v1.9.0 (22/10/2026)
- **The build-test-try loop** - SkillKit's workflow is now a small repeating loop for solo builders instead of a straight line that auto-merged on green tests: plan one improvement, Claude builds it and tries it in the running app, `/wrap-up` merges it into staging, you try it on a device, what you notice becomes the next lap, and `/go-live` releases staging to production. Adapted from Beto Moedano's solo-builder version of Anthropic's AI-native SDLC playbook, see [Credits](#credits).
- **`feature-planner` reworked** - One improvement per lap. Starts from the intent, optional references (screenshots, examples, official docs), and the product questions that change the outcome. Leaner plan with a Design spec and a three-column Definition of Done: automated tests / Claude checks in the running app / you check on your device. New step: Claude tries the change in the running app (browser, Expo MCP simulator tools, or simulator screenshots), screenshots every check, retries up to 3 times, and never claims a check it could not run. Creates its own branch from the test branch instead of bouncing to `/branch`.
- **`wrap-up` merges to staging, never to production** - Runs a fresh local reviewer agent on every PR by default (Greptile still supported, never both), merges into the test branch, confirms the staging URL loads (or offers an opt-in TestFlight / internal-track test build for mobile, asking before every build), and ends with a "Try this" list. A failing review now stops the merge instead of merging anyway after 3 cycles.
- **New `/go-live` command** - Lists what is on staging and not yet live, flags anything you have not tried, asks for a yes, then releases staging to main (web) or hands off to app store submission (mobile).
- **`task-tracker` "After You Tried It"** - Say what you saw on a test build in plain words; each finding becomes a small next-lap task linked to the tried one.
- **Must Keep Working** - New `dev-context.md` section for standing rules every change must respect (translations, accessibility, dark mode). Every plan checks against it; `feature-planner` asks once to fill it in.
- **Fix: no more hardcoded `dev` branch** - `wrap-up` and `create-branch` targeted a `dev` branch no setup creates. Both now resolve the test branch from `## Deployment` in dev-context, else `staging`, else ask if only `dev` exists, else `main` with a one-time warning.
- **Behaviour changes when updating** - Projects without a `## Code Review` section now get the local reviewer instead of a plain auto-merge. Feature branches made from `dev` before this update: finish and merge them first, or retarget their PR to your test branch. Setup questionnaires now recommend the local reviewer; Greptile is an optional alternative.

### v1.8.0 (21/08/2026)
- **New `design/emil-kowalski/*` skill family** - Eleven skills for animation and UI polish decisions, vendored unmodified from [Emil Kowalski's skills repo](https://github.com/emilkowalski/skills) (creator of Sonner/Vaul, design engineering background at Vercel and Linear): `emil-design-eng` (overall philosophy), `animate`/`animate-expo` (web/React Native animation implementation), `review-animations`/`improve-animations` (diff-level critique / codebase-wide audit), `find-animation-opportunities`, `animation-vocabulary`, `apple-design`, `ask-sonner`, plus manual-invoke-only `pick-ui-library` and `prototype`. **Third-party**, MIT licensed, see [Credits](#credits).
- **`platform/app-store` expanded to cover App Review, not just assets** - New section on getting the app binary approved: pre-submission fundamentals, dark patterns to avoid on an initial submission (vs. higher-risk patterns to save for later versions with an approval history), how to write review notes and a demo video, expedited review / requesting a call from Apple, and why scope creep in the first submission is the biggest speed killer.
- **`platform/expo` gains password-field and App Tracking Transparency guidance** - `TextInput` `textContentType`/`autoComplete` configuration to avoid iOS autofill/keychain bugs, and the ordering rule for requesting the ATT prompt before initializing attribution/ad SDKs (AppsFlyer, Adjust, TikTok Ads SDK, Meta SDK).
- **`deployment/cloudflare-pages` documents a Cloudflare bot-protection SEO trap** - Bot Fight Mode / Super Bot Fight Mode / Crawl Control and WAF custom rules can silently block Googlebot, presenting as an organic ranking drop. Added to the verification checklist and troubleshooting section with concrete fix steps.
- **`design/ui-ux` adds Refero style-reference search and a scoped-redesign triage order** - Search [Refero Styles](https://styles.refero.design) for real extracted `DESIGN.md` design systems before designing from scratch, and a priority order (onboarding, home screen, core action screen, paywall, empty/success/progress states) for engagements where a full redesign isn't in scope.

### v1.7.1 (08/08/2026)
- **New `platform/app-store` skill** - Apple App Store Connect asset best practices: app icon, product page header, search results creative, screenshots, app preview videos, and In-App Events, plus content rules (no pricing/URLs/unverified awards, 4+ age rating for all assets) and a pre-submission checklist. Sourced from [Apple's official App Store asset best practices page](https://developer.apple.com/app-store/asset-best-practices/). Cross-links `platform/app-onboarding` (in-app first-run experience) and `platform/expo` (build/submit via EAS).

### v1.7.0 (25/07/2026)
- **Test-first workflow across `feature-planner` and `wrap-up`** - The plan's old "Testing Strategy" bullet list becomes **Acceptance Checks**, split into machine-checked (one correct answer: data ownership, auth boundaries, money/credit arithmetic, response and error shapes, persistence, rejection cases) and human-judged (design, wording, generated content quality). The checks are written in plain language and approved by the user *before* implementation, which is where a misunderstanding surfaces cheaply. After approval, `feature-planner` writes the machine-checked items as real tests, confirms they fail for the right reason, then builds until green. Editing a check to make it pass is explicitly disallowed.
- **`wrap-up` now gates on the test suite** - New Step 5 runs the tests between lint and build. A red suite stops the wrap-up: no committing over failures, no reporting the session as done. Skipping or deleting a check to reach green is not allowed; a check that needs to change is raised with the user. Projects with no `test` script are not blocked, but the summary says so instead of implying coverage that does not exist, and a feature that shipped with no checks gets flagged. Session summaries now report test status alongside lint and build.
- **New `tooling/test-harness` skill** - Sets up the runner so the above has somewhere to live. Two layers with different jobs: Vitest for fast checks that run on every commit, Playwright for five to eight browser journeys pointed at a real deployed URL (which is what catches a silently broken staging deploy when nobody tests locally). Covers config, directory layout mirroring the source tree, role/label-based selectors over CSS classes, test credentials via env rather than hardcoded, and CI wiring. Includes an explicit "what not to do" list: no coverage thresholds, no second runner, no asserting on AI-generated content, no mocking the thing under test.

### v1.6.1 (14/07/2026)
- **New `workflow/plan-review` skill** - Adversarial plan review: after a plan is drafted (by `feature-planner`, `improve`, or Plan Mode), dispatches fresh-context critic subagents to attack it across three lenses (blast radius, over-engineering, convention/principle compliance), vets their objections against the actual code before accepting any of them, folds accepted ones into the plan, then presents a hardened plan with a Review Summary before implementation starts. Complements `feature-planner` rather than replacing it. Inspired by a third-party Claude Code setup's adversarial `/plan` review step.

### v1.6.0 (14/07/2026)
- **New `design/ui-ux` master skill (web + mobile)** - One consolidated design skill replacing the separate `typography` and `animation` skills. Thin dispatcher (`SKILL.md`) plus eight on-demand references: `foundations` (8pt grid, red square method, block framing, proximity, hierarchy), `typography` (web + mobile scales), `color-and-depth` (palette, contrast/WCAG, shadows, gradients), `motion` (tasteful defaults, anti-patterns), `patterns` (adaptive UI, empty/search states, input methods, post-purchase), `conversion` (framing, anchoring, specificity, trust, component tactics), `mobile` (44pt touch, tab bars, safe areas, iOS/Material), and `web` (click targets, top nav, responsive, hover/focus). Opens with a thin "build experiences, not screens" philosophy layer. Cross-links `ui/shadcn`, `ui/animation-patterns`, `platform/expo`, and the copy skills rather than duplicating them. Content adapted with attribution from Michal Malewicz/Hype4 Academy, UX Peak, Sips, Butterick's Practical Typography, and Supafast - see [Credits](README.md#credits).
- **Retired `design/typography` and `design/animation`** - folded into `design/ui-ux` (their sources, Butterick and Supafast, carried forward into Credits). Repointed `ui/animation-patterns` cross-references accordingly.
- **Expo AI tooling reference** - Added `platform/expo/ai-tooling.md` covering the Expo MCP (`expo.dev/ai` - read dashboard build logs, control the simulator; server vs local capabilities), `expo doctor` for catching version mismatches before debugging, and the Expo skills registry (`expo.dev/skills`). Scoped to Expo-technical tooling; generic agent-workflow hygiene deliberately excluded.

### v1.5.0 (14/07/2026)
- **Web Development skills consolidated** - Added `scroll-cinematic` (3D scroll site builder, requires Higgsfield MCP) and `tailwind-polish` into `web-development/` - both original work. Also added `hallmark` (anti-AI-slop design audits/redesigns), a third-party skill by [Hassan El Mghari (Nutlope)](https://github.com/Nutlope/hallmark) (MIT) - see [Credits](README.md#credits). Fifteen third-party design-system presets adapted from MengTo/Skills were evaluated and removed to avoid overlap with `webdesign` and `hallmark` - kept the skill kit to one design orchestrator (`webdesign`) plus one specialist (`hallmark`) instead of three competing entry points for the same job.
- **Improve skill** - Added `workflow/improve`, a third-party skill by [shadcn](https://github.com/shadcn/improve) (MIT) - see [Credits](README.md#credits): surveys a codebase as a senior advisor and produces prioritized, self-contained implementation plans for other agents to execute. Strictly read-only.
- **App Onboarding skill** - New original `platform/app-onboarding` skill: designs and builds a high-converting questionnaire-style mobile app onboarding flow (goal question, pain points, social proof, permission priming, app demo, paywall) modelled on top subscription apps.
- **Payload migrations reference** - New `cms/payload/reference/MIGRATIONS.md` covering manual SQL migration patterns, versioned collection gotchas (delete+insert semantics, `_pages_v` backfill, `_uuid` column on version array tables), and R2/S3 empty-credential crashes.
- **Astro props gotcha** - Documented a silent blank-page bug in `framework/astro` caused by referencing `Astro.props` before destructuring it (TDZ `ReferenceError` swallowed by Astro).

### v1.4.1 (03/06/2026)
- **Pragmatic Drag and Drop skill** - New `ui/pragmatic-drag-and-drop` skill for Atlassian's framework-agnostic drag-and-drop toolkit. Covers the three adapters (element, text-selection, external/files), draggable/dropTarget/monitor primitives with React `useEffect` cleanup pattern using `combine`, sortable list with closest-edge detection from `@atlaskit/pragmatic-drag-and-drop-hitbox`, kanban board (cards as draggables, columns as drop targets, board-level monitor), and OS file drop via the external adapter. Includes optional packages table (hitbox, react-drop-indicator, flourish, auto-scroll, react-accessibility, live-region, react-beautiful-dnd-migration, unit-testing), accessibility guidance (react-accessibility package + live-region announcements), and 8 common gotchas (cleanup leaks, untyped payloads, hot canDrop, mobile touch-action, external adapter for files, empty dropTargets guard).
- **Payload Blocks skill** - New `cms/payload-blocks` skill for building flexible page layouts with Payload's blocks field. Covers block definition (`slug`, `fields`, `labels`, `imageURL`, `imageAltText`, `interfaceName`), directory structure (`src/blocks/`), adding a blocks field to a collection (`minRows`, `maxRows`, `label`, `hidden`, `access`), admin config (`initCollapsed`, `isSortable`), auto-generated `blockType` and `blockName` in the API response, common block patterns (hero, CTA, rich text, content-with-media), TypeScript type generation with named interfaces, and frontend rendering by switching on `blockType` with a `RenderBlocks` component. Includes common gotchas (stable slugs, depth for media, type narrowing, block groups).
- **Cloudflare Tunnel skill** - New `cloudflare/tunnel` skill for production Cloudflare Tunnel (`cloudflared`) deployment and operations. Covers the full lifecycle: `cloudflared` installation (macOS/Linux/Windows/Docker/source), quick tunnels (TryCloudflare for testing), dashboard (remotely-managed) and CLI (locally-managed) tunnel creation, `config.yml` structure with ingress rules (HTTP, HTTPS, SSH, RDP, TCP, Unix sockets, wildcards, path-based routing), origin parameters (TLS, HTTP, connection, access settings), all run parameters with environment variables, Docker deployment (run, Compose, networking), Kubernetes deployment (Secret, Deployment manifest with liveness probe, security context, service discovery), system service installation (systemd/launchd/Windows), replicas for high availability (failover only, no load balancing, no autoscaling), complete firewall IP tables (global, US, FedRAMP regions with SNI-based rules), Prometheus metrics (tunnel health, sessions, QUIC RTT, Go runtime), health check endpoint (`/ready`), notifications, log streaming, and comprehensive troubleshooting.
- **Cloudflare Workers frontend** - Removed all Cloudflare Pages references across 11 skill files. All frontend deployments now use Workers. Updated `deployment/cloudflare-pages`, `cloudflare/astro`, Payload deployment and headless CMS docs, Astro framework headless-cms guide, security audit, and `workflow/project-setup`. Deploy guide rewritten for Workers Builds. URLs updated from `*.pages.dev` to `*.workers.dev`, wrangler config updated from `pages_build_output_dir` to `assets.directory`.
- **Cloudflare Sandbox Tunnels skill** - New `cloudflare/sandbox-tunnels` skill for the `@cloudflare/sandbox` SDK tunnels API. Covers `sandbox.tunnels.get()` (expose a port, idempotent), `sandbox.tunnels.list()`, `sandbox.tunnels.destroy()`, the `TunnelInfo` type, RPC transport requirement, glibc image constraint, and all limitations (no persistent hostname, no SSE support, DNS warm-up delay, WARP/Zero Trust egress blocking).
- **Cloudflare Flagship skill** - New `cloudflare/flagship` skill for Cloudflare's feature flag service. Covers dashboard app/flag setup, wrangler binding configuration, full binding API (getBooleanValue, getStringValue, getNumberValue, getObjectValue, plus all *Details variants), OpenFeature SDK integration, targeting rules with all 11 operators, AND/OR logical grouping up to 6 levels deep, percentage rollouts with consistent hashing, all evaluation reasons and error codes, TypeScript types, and 8 common gotchas.
- **Cloudflare Dynamic Workers skill** - New `cloudflare/dynamic-workers` skill for spawning isolated Workers at runtime from code strings. Covers the Worker Loader binding, `load()` vs `get()`, the full `WorkerCode` config object, all module types (ES module, CJS, Python, text, binary, JSON), egress control, custom bindings via `WorkerEntrypoint`, observability via Tail Workers, Durable Object Facets, Dynamic Workflows, and runtime bundling with `@cloudflare/worker-bundler`.
- **React Doctor skill** - New `tooling/react-doctor` skill for React code health scanning. Covers CLI one-off scans, ESLint integration with official framework configs (`recommended`, `next`, `react-native`, `tanstack-start`, `tanstack-query`), CLI config (`react-doctor.config.json`), GitHub Actions CI gating with score thresholds, and agent skill installation. Includes `reference/FRAMEWORKS.md` with per-framework setup and rule suppression lists for React Native/Expo.
- **UI Animation Patterns skill** - New `ui/animation-patterns` skill for web app component animations. Covers button press feedback, icon animations, skeleton/shimmer loaders, toast notifications, modal and dropdown entrance/exit, number ticker, typewriter effect, layout animations, state transitions, rubber-banding drag, and spring presets. Includes accessible motion setup (useReducedMotion), performance rules, and 8 common gotchas. Distinct from `design/animation` which covers marketing page animations.
- **Update Stack skill enhanced** - Rewrote `workflow/update-stack` to add automatic changelog research for major version jumps. Now fetches and summarizes breaking changes for each major bump before asking what to do, classifies migration effort as Easy/Medium/Hard with time estimates, includes a reference table of changelog URLs for 20+ common packages, and presents a consolidated view with effort labels so the user can make an informed choice before any updates are applied.

### v1.4.0 (21/05/2026)
- **Cloudflare Agents SDK skill overhaul** - Major restructure of `cloudflare/agents` to cover agents@0.13.x and the sibling package ecosystem. Rewrote SKILL.md as a router pointing to dedicated reference files for each capability: sub-agents/facets (`subAgent()`, `parentAgent()`, facet-only wrangler config rules), agent tool orchestration (`agentTool()`, `runAgentTool()` from `agents/agent-tools`), managed fiber jobs (`runFiber()`, `keepAlive()`, terminal status, cancellation), Think class (`@cloudflare/think` - opinionated chat base with lifecycle hooks and workspace tools), codemode (`@cloudflare/codemode` - dynamic JS execution via LLM-generated code), shell/workspace (`@cloudflare/shell` - in-memory and durable filesystems with git), Chat SDK adapter (`agents/chat-sdk` - `createChatSdkState`, sharding), and Postgres session providers (experimental Hyperdrive-backed session/context/search). Updated patterns reference with agent tool orchestration pattern. Trimmed advanced.md to remove duplicated sub-agents content.
- **New `cloudflare/agents-voice` skill** - Dedicated skill for real-time voice AI agents using `@cloudflare/voice`. Covers `withVoice` (full pipeline: continuous STT, LLM turn handling, streaming TTS, barge-in) and `withVoiceInput` (transcription only), STT providers (`WorkersAIFluxSTT` for full agents, `WorkersAINova3STT` for input-only), TTS, `onTurn` handler with streaming support, barge-in interruption semantics, React hooks (`useVoiceAgent`, `useVoiceInput` with `enabled` option), framework-agnostic `VoiceClient`, SFU utilities, and common gotchas (pin version, concise responses, keepAlive is automatic).

### v1.3.6 (20/05/2026)
- **Cloudflare Local Dev Tunnels skill** - New `cloudflare/local-dev-tunnels` skill for exposing local dev servers over Cloudflare Tunnel. Covers quick tunnels (random `*.trycloudflare.com` URLs, zero config, session-only) and named tunnels (stable hostnames with `cloudflared` setup and DNS routing). Includes Wrangler integration (`--tunnel` auto-start flag, `--tunnel-name` for named tunnels, interactive `[t]` toggle), Cloudflare Vite plugin config (`tunnel.name`, `tunnel.autoStart`), Vite preview host validation (`preview.allowedHosts`), security considerations (HMR source code exposure, remote bindings, admin endpoints), Cloudflare Access protection for stable environments, CLI reference table, and 10 common gotchas.
- **Firecrawl skill update (v2.10)** - Major rewrite of the `scraping/firecrawl` skill to cover Firecrawl v2.10 features. Added: parse endpoint for local file upload (PDF, DOCX, XLSX up to 50MB with OCR modes), question format (natural-language Q&A about page content), highlights format (extract exact matching text), lockdown mode (index-only, no outbound requests), video/audio extraction, branding extraction (colors, fonts, UI components), search with `includeDomains`/`excludeDomains` domain filtering, map endpoint for URL discovery, batch scrape, async crawl with real-time WebSocket streaming, caching controls, complete format reference table with credit costs, and 10 common gotchas.

### v1.3.5 (16/05/2026)
- **Official Payload CMS skills integration** - Replaced the custom Payload skill with the official skills from `payloadcms/skills`. The `payload` skill now includes SKILL.md + 11 reference docs covering collections, fields (all types with validation and admin options), field type guards, hooks (collection/field/context patterns), access control (basic + advanced with RBAC, multi-tenant, time-based, subscription-based, factory functions), queries (operators, Local/REST/GraphQL APIs), custom endpoints, adapters (database, storage, email, transactions), advanced patterns (auth, jobs queue, components, plugins, localization), and plugin development (architecture, monorepo structure, patterns, best practices). Our 4 custom reference files (Form Builder, headless CMS with Astro, content sync, Cloudflare deployment) are preserved alongside the official docs.
- **CMS migration skill** - New `cms/cms-migration` skill for migrating from WordPress, Contentful, Strapi, Sanity, Webflow, and other CMS platforms to Payload. Interactive 5-phase config-first workflow: data analysis, propose collection config, iterate with user, additional collections, migration approach. Includes complete Payload field type reference with source patterns and migration mapping tables for WordPress, Contentful, and Strapi.

### v1.3.4 (12/05/2026)
- **Cloudflare Queues skill** - New `cloudflare/queues` skill for asynchronous message processing on Workers. Covers producers (`send`, `sendBatch` with content types and delays), push consumers (batch `queue()` handler with explicit `ack()`/`retry()`, exponential backoff, `waitUntil` patterns), pull consumers (HTTP API with visibility timeout), dead letter queues, consumer settings (`max_batch_size`, `max_batch_timeout`, `max_retries`, `max_concurrency`), message delays (on send, on retry, queue-level defaults), and integration with the Agents SDK (agent as producer, queue consumer updating agent state). Includes CLI commands, limits reference, and 10 common gotchas.

### v1.3.3 (11/05/2026)
- **Cloudflare Agents SDK skill** - New `cloudflare/agents` skill for building stateful AI applications on Cloudflare. Covers the Agent class with TypeScript decorators (`@callable()`), AIChatAgent for streaming chat with automatic message persistence, state management (`setState` with real-time client sync, embedded SQLite via `this.sql`, validation), three tool types (server-side auto-execute, client-side browser tools, human-in-the-loop approval with `needsApproval`), scheduling (`schedule()` for delayed/date/cron, `scheduleEvery()` for intervals, idempotency rules), React hooks (`useAgent` for state sync, `useAgentChat` for chat UI), and AI model integration (Workers AI with no API key, OpenAI, Anthropic, Gemini via AI SDK, AI Gateway). Includes advanced reference covering sub-agents (parallel execution, isolated SQLite, typed RPC), AgentWorkflow for durable multi-step processing with retry, MCP server/client integration, browser tools via Chrome DevTools Protocol, and WebSocket streaming patterns that solve the Workers runtime limit for long-running AI workloads. Architecture patterns reference provides ready-to-use recipes: simple chat, tool-using agents, orchestrator-workers, scheduled processing, and multi-model routing.

### v1.3.2 (30/04/2026)
- **Cloudflare source of truth** - Marked the official Cloudflare developer documentation (https://developers.cloudflare.com/) as the primary source of truth for Cloudflare-related skills. Added the rule to the Cloudflare Workers core skill and the skill router so framework-specific Cloudflare skills inherit the guidance.

### v1.3.1 (2026-04-23)
- **TanStack Start rendering modes** - Added new `rendering-modes.md` reference file covering all 5 SSR/RSC rendering modes: CSR (`ssr: false`), SSR (default), Data-only SSR (`ssr: 'data-only'`), RSC Low-Level API (`renderServerComponent()`), and RSC Composite Components (`createCompositeComponent()`). Includes per-mode code examples, Vite RSC plugin setup, decision tree for choosing the right mode, and patterns for mixing modes in a single app. Updated SKILL.md with quick reference table and RSC trigger words.

### v1.3.0 (2026-04-21)
- **Cloudflare Workers skills** - New `cloudflare/` skill category with 6 skills for deploying frameworks to Cloudflare Workers (replacing Pages as the primary deployment target). Includes `workers-core` (wrangler, bindings, secrets, custom domains, CI/CD, Pages migration), `tanstack-start` (Cloudflare Vite Plugin, migration from Nitro), `astro` (SSG and SSR with adapter), `react-vite` (SPA with Worker API), `react-router` (React Router v7 full-stack), and `nextjs` (OpenNext adapter). Skills cover the full lifecycle: setup, configuration, bindings access, deployment, and common gotchas. Marked `deployment/cloudflare-pages` as legacy.

### v1.2.27 (2026-04-20)
- **PostgreSQL naming conventions skill** - Enforces snake_case naming in the database layer (tables, columns, indexes, constraints, enums) and camelCase mapping in the TypeScript codebase. Covers all naming rules (plural tables, singular columns, `{table_singular}_id` foreign keys, `is_`/`has_`/`can_` booleans, `_at` timestamps, `idx_` indexes, alphabetical junction tables), recommended data types (TEXT over VARCHAR, TIMESTAMPTZ over TIMESTAMP, JSONB over JSON), anti-patterns to avoid (Hungarian notation, quoted identifiers, camelCase in DB), and complete ORM mapping examples for both Drizzle and Prisma. Based on PostgreSQL community standards.

### v1.2.26 (2026-04-14)
- **Web app isolated DB strategy** - Removed the production-to-staging DB sync recommendation from the web app wizard. Replaced with the correct isolated environment approach: migrations-as-code (generate locally, commit to repo, run on deploy per environment), seed data for staging, and a full breaking change protocol. Production data never leaves production. Updated `railway-webapp-deploy.md`, `questionnaire.md`, and `wizard-flow.md`.

### v1.2.25 (2026-04-09)
- **Web app staging & Railway deployment** - Added `railway-webapp-deploy.md` to the project-setup skill. Documents the full two-environment Railway setup (Production connected to `main`, Staging connected to `staging`) with step-by-step CLI commands, DB sync GitHub Action, and auth/CORS config for both domains. Updated `questionnaire.md` with Q9 (deployment platform, Railway recommended), added Railway + three-branch strategy to the default recommended stack, mapped deployment config to `dev-context.md`, and added Railway setup tasks to the task generator. Updated `wizard-flow.md` with Step 5b that writes the branching strategy and PR target into `dev-context.md` so `/wrap-up` automatically targets `staging` instead of `main` for feature branch PRs.

### v1.2.24 (2026-03-23)
- **Payload content sync** - Added `content-sync.md` reference to the Payload CMS skill. Documents two approaches for pushing local content to a live Payload backend when `onInit` seeding can't update existing data: Local API (recommended - boots Payload against the target database, no auth needed) and REST API (alternative - requires running backend and admin credentials). Includes battle-tested script template, locale handling, draft/published workflow, common migration bugs (timestamp defaults, non-idempotent enum renames, missing version locale records), and key takeaways about Payload's version table architecture.

### v1.2.23 (2026-03-23)
- **Astro 6 update** - Rewrote Astro skill for v6. Added Built-in Fonts API (auto self-hosting, optimized fallbacks, preload), Live Content Collections (request-time CMS content without rebuilds), Content Security Policy (auto script/style hashing), Route Caching (experimental, platform-agnostic with stale-while-revalidate), improved Cloudflare support (workerd runtime at all stages), experimental Rust compiler and Queued Rendering. Updated breaking changes: Node 22+ required, Zod import from `astro/zod`, Vite 7, Shiki 4.
- **Web animation skill** - Opinionated animation rules for web projects based on analysis of 200+ SaaS websites. Covers the 5 places to animate (hero fade-in, card hover, scroll reveals, FAQ accordions, form validation) with exact durations, easing functions, and transform values. Includes anti-patterns list (no parallax on everything, no auto-playing carousels, no scroll-jacking), a quick reference table, performance tips, and the "animation test" checklist. Works with Tailwind, vanilla CSS, and Framer Motion.

### v1.2.21 (2026-03-23)
- **Expo i18n (internationalization)** - Added multi-language support section to the Expo skill using react-i18next + expo-localization. Covers setup, typed locale files with TypeScript safety, i18next configuration with device language detection via `getLocales()`, `useTranslation()` hook usage, user language override with expo-sqlite KV store persistence, runtime language switching via `i18n.changeLanguage()`, adding new languages (AI-friendly task), and RTL support for Arabic/Hebrew. Works with Expo Go - no prebuild needed.
- **React Native animations with React Native Ease** - Added animations section to React Native skill. Covers React Native Ease by App and Flow - a zero-JS-overhead animation library that runs entirely on native platform APIs (Core Animation on iOS, Animator on Android). Includes decision table for when to use Ease vs Reanimated, EaseView usage (fade, scale, opacity, transforms, background color), cross-fade between states, staggered reveal with delays, supported animatable properties, and migration guide from Reanimated for simple animations. Ease requires prebuild (not Expo Go).
- **Expo UI tips (SDK 55)** - Added Expo UI section to the Expo skill covering 6 production tips for SwiftUI and Jetpack Compose integration: `ignoreSafeArea` property to prevent unwanted keyboard avoidance, `matchContents` for auto-sizing Host views to native content, `RNHostView` to embed React Native views inside SwiftUI/Compose screens, platform file extensions (`.ios.tsx`, `.android.tsx`) to avoid cross-platform breakage, centralized API logic with shared Context instead of duplicating business logic in platform files, and platform colors (`color.ios.system.*`, `color.android.dynamic.*`) that adapt to system theme, dark mode, and Android wallpaper.

### v1.2.20 (2026-03-11)
- **Unosend email skill** - Email, SMS, and WhatsApp API platform with competitive pricing and high limits. Covers transactional and bulk email sending (up to 100 per batch), template management with mustache variables, scheduled delivery, priority levels, attachments, email validation (syntax, MX, disposable, catch-all, typo detection), audience and contact management, webhook event tracking, domain setup (SPF/DKIM), Better Auth integration (verification, password reset, OTP), and full TypeScript SDK with error handling patterns.

### v1.2.19 (2026-03-07)
- **React Native skill - 2026 update** - Rewrote the React Native skill to reflect modern best practices: Expo is now the recommended approach for all new RN projects (no longer "for rapid prototyping only"); added opinionated `src/` folder structure with `app/`, `components/`, `lib/`, `hooks/`, `types/` subdirectories; added API layer separation pattern (fetch logic in `lib/`, types in `types/`); added FlatList with infinite scroll pattern using `onEndReached` + limit/offset pagination; updated run commands to use bun. Added Android drawable icon support for native tabs in the Expo `advanced-router.md` (the iOS-only `sfSymbol` issue + fix with built-in Android drawables).

### v1.2.18 (2026-03-06)
- **Shadcn UI skill - CLI v4 update** - Rewrote the shadcn skill for CLI v4. Now covers: shadcn/skills (official AI skills via skills.sh with `shadcn info --json` for project context), presets (design config codes for scaffolding and switching themes/fonts/radius/base library in one command), monorepo support (`--monorepo` flag with Turborepo, `@workspace/ui` imports), Base UI primitives (`--base radix` or `--base base`), dry-run/diff/view flags for previewing and security-inspecting changes before writing, project templates (Next.js, Vite, TanStack Start, React Router, Astro, Laravel), new CLI commands (`search`, `view`, `docs`, `info`, `build`, `migrate`), demo component for design system preview (`shadcn add demo`), first-class font management (`shadcn add font <name>`), trusted registries (react-bits, tailark, etc.), registry types (`registry:base`, `registry:font`), and `shadcn migrate radix` for unified radix-ui package migration. Removed project-specific VoltrixCRM references.

### v1.2.17 (2026-03-04)
- **Cloudflare Pages skill - complete R2 and env var coverage** - Restructured the deployment skill from 3 steps to 4 steps: Railway, Cloudflare R2 Storage (new), Cloudflare Pages, Connect Services (new). All 10 Railway environment variables now documented in a single table with "When to set" column. Added full R2 bucket creation walkthrough (bucket creation, public access, API token generation, Railway variable setup). Added "Connect Services" step for CLIENT_URI and deploy hook setup after Cloudflare Pages is created. Added import map regeneration troubleshooting (S3 plugin client component not in import map). Updated checklist and environment variable flow diagram.

### v1.2.16 (2026-03-03)
- **Cloudflare Pages deployment skill** - Created standalone `deployment/cloudflare-pages` skill for Astro + Payload CMS monorepo deployment to Railway (backend) + Cloudflare Pages (frontend). Covers full deployment flow: Railway project setup with Dockerfile multi-stage build, PostgreSQL, environment variables; Cloudflare Pages build settings, wrangler.jsonc, security headers; deploy hooks for CMS-triggered rebuilds; R2 storage integration; environment variable flow diagram; troubleshooting guide. Previously this knowledge was locked inside the project-setup wizard reference files.
- **Content website wizard improvements** - Added DATABASE_URI warning (template ships with wrong database URL) and stale node_modules cleanup step to setup checklist. Now 18 steps across 5 phases.

### v1.2.15 (2026-03-02)
- **Cloudflare Pages deployment guide** - Added step-by-step guide for deploying Astro frontend to Cloudflare Pages. Covers GitHub connection, exact build settings (build command `bun install && bun run build`, output `dist`, root directory `frontend`), environment variables (`PAYLOAD_URL`), post-deploy verification (Build system v3, `nodejs_compat` flag, branch control), custom domains, rebuild triggers, and troubleshooting. Also clarified dev server commands in the content website questionnaire: frontend uses `bun run dev`, backend uses `pnpm run dev` (Payload requires Node.js runtime). Replaced loose task groups with a numbered 17-step setup checklist across 5 phases (local setup, GitHub, backend deployment, frontend deployment, verification).

### v1.2.14 (2026-03-02)
- **Payload auto-seeding admin users** - Added `onInit` hook pattern to Payload CMS skill and headless-cms reference for automatic admin account creation on first startup. Uses `PAYLOAD_ADMIN_EMAILS` (comma-separated) and `PAYLOAD_ADMIN_PASSWORD` environment variables. Updated content website setup questionnaire to read user-specific seeding config from auto-memory, resolve `{project}` placeholders, write values to `.env`, and document in `dev-context.md`. Generic and safe for public use - user-specific email templates stay in auto-memory, never in skill files.

### v1.2.13 (2026-03-02)
- **Railway Payload deployment guide** - Added step-by-step Railway deployment guide for content websites (Astro + Payload CMS monorepo). Covers project creation, Postgres provisioning, GitHub connection, monorepo root directory setup (`/backend`), Dockerfile builder config, the 3 required environment variables (`DATABASE_URI`, `PAYLOAD_PUBLIC_SERVER_URL`, `PAYLOAD_SECRET`) using Railway template syntax, domain generation, and troubleshooting. Also fixed `DATABASE_URL` to `DATABASE_URI` throughout the content website setup questionnaire.

### v1.2.12 (2026-02-27)
- **Agent Skills spec compliance** - Audited all 64 skills against the official Anthropic Agent Skills specification. Fixed name/directory mismatches, resolved duplicate skill names (`tooling/ultracite` renamed to `tooling/ultracite-setup`), split 5 oversized SKILL.md files into main files + 16 reference files (Payload 7, Supabase 5, Expo 2, Astro 1, TanStack Start 1), and updated all 64 description fields to Anthropic's recommended "Use this skill when..." format for better skill activation.

### v1.2.11 (2026-02-27)
- **Official Railway skill integration** - Replaced the TanStack-specific Railway skill with the official skill from `railwayapp/railway-skills`. Now covers the full Railway platform: project/service/database setup, deploy and release management (monorepo, Dockerfile, Railpack), environment and variable configuration (template syntax, private networking, multi-region), health monitoring and failure triage (logs, metrics, filtered queries), and GraphQL API access (project mutations, service creation, metrics, template search). Includes 5 reference files (setup, deploy, configure, operate, request) and a `railway-api.sh` GraphQL helper script.
- **Official Resend skills integration** - Rewrote the Resend skill with 20 official skill files from `resend/resend-skills`, `resend/email-best-practices`, and `resend/react-email`. Now covers sending (single/batch, idempotency, retries, webhooks, domain warm-up, suppression lists), receiving (inbound domains, MX setup, attachments, forwarding), React Email (components, Tailwind CSS, patterns, i18n, sending), templates (API lifecycle, variables, aliases), AI agent inbox (5 security levels, prompt injection protection), deliverability (SPF/DKIM/DMARC), compliance (CAN-SPAM, GDPR, CASL), and 10 best-practice resource files.

### v1.2.10 (2026-02-25)
- **Official Ultracite skill integration** - Rewrote the Ultracite skill based on the official `haydenbleasel/ultracite` skill from skills.sh. Now covers all three linter backends (Biome, ESLint + Prettier, Oxlint + Oxfmt), full CLI commands (check, fix, doctor, init), non-interactive init flags for CI, framework presets, comprehensive code standards (formatting, style, type safety, async, React, performance, security), troubleshooting with `doctor`, and context-aware rule overrides.

### v1.2.9 (2026-02-19)
- **Official BetterAuth skills** - Integrated 6 official skills from `better-auth/skills` into the Better Auth skill: best practices (config, sessions, hooks, plugins), security (rate limiting, CSRF, trusted origins, cookies, OAuth PKCE, IP tracking, audit logging), create-auth wizard (project scanning + questionnaire), email/password (verification, password reset, hashing, timing attack prevention), organizations (multi-tenant, teams, RBAC, invitations, dynamic access control), and two-factor auth (TOTP, OTP, backup codes, trusted devices)

### v1.2.8 (2026-02-17)
- **Content website env simplification** - Content websites no longer create `.env.production` (production vars go directly in deployment platform dashboards). Removed `.env.example` concept from content website wizard - Claude generates `.env` files directly. Database URLs point to external services by default.

### v1.2.7 (2026-02-17)
- **Content website setup fix** - Environment setup now creates both `.env` and `.env.production` files (was only creating `.env`). Removed incorrect "Start PostgreSQL via Docker Compose" task since content websites use external database services (Cloudflare D1, Supabase, Neon, Railway, etc.)

### v1.2.6 (2026-02-16)
- **External brief import** - Setup wizard now asks "Do you have a project brief?" before the questionnaire. Users can paste briefs from Claude Projects, Google Docs, or any source. The wizard extracts relevant info, skips already-answered questions, and merges everything into the internal projectbrief format. Works for both web apps and content websites.

### v1.2.5 (2026-02-16)
- **Pre-filled projectbrief support** - Content website setup wizard now reads and preserves existing projectbrief.md content instead of overwriting it, enabling templates to ship with pre-written technical references

### v1.2.4 (2026-02-16)
- **Typography skill** - Web typography rules based on Butterick's Practical Typography: font sizes (15-25px body), line height (120-145%), line length (45-90 chars), heading hierarchy, font pairing, color, letter spacing, kerning, paragraph spacing, responsive typography, and a complete starter stylesheet

### v1.2.3 (2026-02-15)
- **Content website setup wizard** - Project setup now asks "Web application or Content website?" as the first question, routing to the appropriate questionnaire
- **Content website questionnaire** - Simplified 3-question flow for Astro + Payload CMS sites: deployment targets (backend + frontend) and project description
- **Template-aware setup** - Content website wizard recognizes that the Astro + Payload monorepo template is already in place, only creates documentation and configures environment variables
- **Astro + Payload detection** - Codebase auto-detection now recognizes Astro and Payload CMS projects

### v1.2.2 (2026-02-14)
- **Payload on Cloudflare Workers** - Full deployment guide with D1 database, R2 storage, Wrangler config, migrations, and cost comparison (~$5/month vs ~$28/month Railway)
- **Astro + Payload CMS theming** - CMS-driven theme pattern using CSS variables generated from Payload fields via Astro's `<style define:vars>`
- **Payload build trigger strategies** - Three approaches for triggering Astro rebuilds: admin button, debounced auto-rebuild, and per-change webhooks
- **Payload live preview with Astro** - postMessage-based preview in Payload's side panel, plus block-level preview via server routes
- **Local API caveat** - Documented `__dirname` ES module scope error when using Payload's Local API with Astro SSG mode

### v1.2.1 (2026-02-13)
- **Payload CMS skill** - Comprehensive headless CMS skill with collections, blocks, media, hooks, REST API, Form Builder plugin, monorepo deployment (Railway + Cloudflare Pages), and Bun runtime compatibility
- **Astro headless CMS integration** - View Transitions, prefetching, and complete Payload + Astro patterns
- **Server-first rendering guide** - Anti-flash/double-load patterns in best-practices and TanStack Start skills
- **Loader caching** - staleTime patterns, TanStack Query ensureQueryData, and Link preloading for skeleton-only-on-first-visit

### v1.2.0 (2026-02-11)
- **Simplified workflow** - Consolidated /push + /merge into single `/wrap-up` command (log, lint, build, commit, push, PR, merge, cleanup)
- **Greptile code review** - Optional automated code review cycle with confidence scoring, auto-fix, and 100-file limit detection
- **Project config in dev-context.md** - Package Manager and Code Review config now live in `project/dev-context.md` (survives SkillKit updates)
- **CLAUDE.md stays generic** - No more project-specific sections in CLAUDE.md, safe to overwrite on updates
- **Dynamic package manager** - All skills use project-configured runner instead of hardcoded `npx`
- **UI scope discipline** - New rule preventing over-application of styles to unrelated components
- **TanStack Start security** - Nitro middleware for HTTP security headers (X-Content-Type-Options, X-Frame-Options, HSTS, etc.)
- **Database bundle leak prevention** - Prisma and Drizzle skills now enforce API route patterns to prevent client bundle leaks
- **AutoSend email skill** - Cheaper email alternative with transactional, marketing, bulk send, Better Auth integration, and Resend drop-in compatibility
- **Zefix API skill** - Swiss company data lookup via Zefix Public REST API (search, UID lookup, SOGC publications, legal forms)
- **Apollo API skill** - Apollo.io people and company data enrichment, search, and CRM operations (bulk enrichment, credit-free people search)

### v1.1.0 (2026-02-04)
- **Server-side auth patterns** - Better Auth skill now enforces secure server-side authentication
- **TanStack Start guide** - Complete auth setup with `beforeLoad`, middleware, and `tanstackStartCookies`
- **tRPC authentication** - Protected procedures with session context
- **Supabase Realtime** - Real-time subscriptions guide with React hooks
- **Electric SQL guidance** - Clarified when to use (self-hosted only, not with Supabase)
- **Package manager detection** - Auto-detects bun/pnpm/yarn/npm from lock files
- **Recommended stack** - Default recommendation is now TanStack Start + Supabase + Drizzle + Better Auth
- **Update stack skill** - New skill to safely update all dependencies with breaking change detection
- **Railway deployment** - Complete deployment guide for TanStack Start with Nitro SSR, including troubleshooting for common issues

### v1.0.1 (2026-01-17)
- **Folder reorganization** - Project-specific files moved to `project/` subfolder
- **Feature planner skill** - Plan features with ASCII mockups before implementation
- **Easy skill sharing** - Copy `skills/`, `templates/`, `commands/` to new projects

### v1.0.0 (2026-01-04)
- **Skills-based architecture** - Technology patterns auto-trigger based on context
- **Workflow skills** - Code review, debugging, and linting built-in
- **Dev context** - Preserves state across sessions for complex features
- **Skill creator** - Package successful patterns for reuse
- **Verification patterns** - Each skill includes how to verify it works
- **Slash commands** - `/log` for explicit session logging

---

**Ready to start?** Copy `.claude` to your project and say "help me set up."
