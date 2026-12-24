# No More Later — iOS productivity app

**Founder / product developer:** Maximilian Russell  
**Project status:** Tested through TestFlight; not publicly released

No More Later is a productivity and accountability app for iOS, built with React Native and Expo. Instead of relying exclusively on a timer, the app connects access to distracting apps with completing planned tasks and routines. An earlier iteration used photo-based AI verification as part of that workflow.

I led the product definition, development direction, integration work and hands-on testing, using AI-assisted development primarily through Claude Code, with additional help from Codex. This repository is a technical case study rather than the complete application source.

<p align="center">
  <img src="assets/home.webp" alt="Product preview: task list and app lock state" width="185">
  <img src="assets/verification.webp" alt="Product preview: AI task verification result" width="185">
  <img src="assets/routine.webp" alt="Product preview: recurring routine and completion history" width="185">
  <img src="assets/block-screen.webp" alt="Product preview: blocked app screen" width="185">
</p>

*Original product presentation images from the app's development. They show the photo-verification and Screen Time concept; they are not a claim that every feature shipped in the latest build.*

## How the system fits together

```mermaid
flowchart LR
    U["iOS app: React Native + Expo"] <-->|"App and permission state"| ST["Apple Screen Time APIs"]
    U -.->|"Account and application data"| SB["Supabase"]
    SB --> A["Auth / user identity"]
    SB --> DB["PostgreSQL + RLS"]
    DB --> D["Tasks, routines, sessions, projects, passes"]
    W["Website waitlist / Netlify hosting"] -.-> E["Supabase Edge Functions"]
    E -.-> DB
    U -.->|"Earlier photo-proof workflow"| AI["OpenAI API"]
    U -.->|"Subscription integration"| RC["RevenueCat"]
    subgraph Email["Email service used in the project"]
      R["Resend"]
    end
```

The stack is confirmed by the founder, surviving backend and development materials. Dashed arrows represent reconstructed high-level integration paths, not recovered API call sequences. Resend is shown separately because the exact email-triggering path is not recovered.

## Technical scope

| Area | Implementation or evidence |
| --- | --- |
| Mobile application | React Native and Expo for iOS; app and website blocking, scheduled tasks and routines, focus sessions and emergency overrides described in development history |
| Device integration | Apple Screen Time APIs and device permission flows; blocking is an iOS-side responsibility, not a database operation |
| Backend | Supabase and its PostgreSQL database; eight application tables with foreign-key relationships across the core data model |
| Authentication | Supabase user identity linked to profiles; database triggers for onboarding and initial passes |
| Security | Row Level Security enabled on all eight inspected application tables |
| Serverless functions | Two deployed Supabase Edge Functions for waitlist signup and unsubscription |
| AI integration | OpenAI for photo-proof verification in an earlier iteration; exact model, request format and implementation are not recovered |
| Subscription management | RevenueCat; exact product, entitlement and backend synchronization configuration not recovered |
| Email delivery | Resend; exact trigger and message configuration not recovered |
| Web hosting | Netlify; exact deployment configuration not recovered |
| Delivery | TestFlight testing and App Store Connect build uploads, including completed build 47 |
| Development tools | Claude Code and Codex; AI-assisted SQL and application development |

## A technical support perspective

A real-device test exposed a problem: a task could be completed in the real world, but forgetting or being unable to capture its proof left distracting apps blocked. That uncovered a difference between actual task completion, recorded completion and device-side enforcement.

The case study includes a retrospective on this issue, a diagnostic approach using the surviving database model, and read-only SQL examples for investigating task and blocking state. These are examples for analysis, not a claim that the original issue was reproduced or resolved in the recovered project.

## Evidence and further reading

- [Technical architecture and database relationships](docs/architecture.md)
- [Troubleshooting case study and SQL examples](docs/troubleshooting.md)
- [TestFlight build history](docs/development-history.md)
- [Read-only diagnostic SQL](examples/support-diagnostics.sql)

## Scope and confidentiality

The original frontend source was lost when the development computer was destroyed in a fire. This documentation was assembled from the surviving Supabase backend, App Store Connect build history, original product images, and development recollections. It is not a source distribution or a runnable reconstruction.

No credentials, project endpoints, user records, private code or full database export are included. The backend was inspected read-only. Screenshots and text describe a prototype tested during development, not a product available on the App Store.
