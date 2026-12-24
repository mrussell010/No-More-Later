# Development and testing evidence

[Back to the case study](../README.md)

No More Later was developed with React Native and Expo and tested as an iOS app prototype. The confirmed development stack included Supabase, OpenAI for photo verification, RevenueCat, Resend and Netlify. I used Claude Code for much of the AI-assisted development, with additional assistance from Codex. My work included defining the product, refining the experience, integrating services, testing real-device workflows, and iterating on issues encountered during development.

## App Store Connect / TestFlight

The original App Store Connect screenshot shows version 1.0.0 and the following visible upload history:

| Build | Date created (as shown) | Upload status |
| --- | --- | --- |
| 37 | June 7, 2026 | Complete |
| 44 | July 20, 2026 | Failed |
| 45 | July 20, 2026 | Complete |
| 46 | July 22, 2026 | Complete |
| 47 | July 22, 2026 | Complete |

![Original App Store Connect TestFlight build upload history](../assets/testflight-builds.webp)

The screenshot verifies successful upload processing for four of the five entries shown. The failed build's cause is not known from this screenshot. The subsequent successful uploads demonstrate further iteration, not the reason the failed upload was resolved. Build numbers do not establish the total number of successful builds. TestFlight use does not imply commercial release or App Store approval.

## Product iteration

- The concept began as a task-accountability product, including proof-based completion.
- The product shifted toward Screen Time-based blocking and productivity workflows.
- Real-device testing uncovered limitations of requiring photo proof in every completion scenario.
- The surviving schema also contains routines, blocking sessions, emergency-pass transactions and project steps. Not every modeled feature can be verified in the uploaded builds.

## Current limitations

The development computer and original source were lost in a fire. The surviving backend and historical materials make it possible to document the project, but the original iOS build is not being distributed through this repository. The case study does not claim an active commercial release, current device functionality, or a verified final implementation for every designed feature.
