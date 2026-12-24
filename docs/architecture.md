# Architecture and data model

[Back to the case study](../README.md)

## System responsibilities

| Component | What it does | Evidence |
| --- | --- | --- |
| React Native + Expo (iOS client) | Presents tasks, routines, proof and blocking state; handles device authorization and user interactions | Founder-confirmed framework, product previews and development history |
| Apple Screen Time integration | Enforces restrictions on the device; unlocks must be managed by the app's device-side logic | Development history and blocking screen preview |
| Supabase Auth | Provides user identity; the surviving schema links profile and application data to auth.users | Verified foreign keys and onboarding triggers |
| PostgreSQL | Persists user-level task, routine, session, pass and project state | Verified table metadata |
| Row Level Security (RLS) | Provides database-level access-policy enforcement | Enabled on all eight inspected public tables; policy correctness was not audited |
| Edge Functions | Separate website waitlist registration and unsubscription endpoints | Two deployed functions verified by name and status |
| OpenAI API | Evaluates submitted proof in the earlier app workflow | Founder-confirmed provider and product preview; exact model and transport not recovered |
| RevenueCat | Subscription and purchase management | Founder-confirmed service; exact entitlement, billing and synchronization flow not recovered |
| Resend | Email delivery | Founder-confirmed service; exact message types and triggering component not recovered |
| Netlify | Web hosting | Founder-confirmed service; exact deployment configuration not recovered |

The founder confirmed React Native, Expo, OpenAI, RevenueCat, Resend and Netlify as part of the development stack. The original client code is unavailable; exact SDK versions, network call sequences, authorization handling, subscription synchronization, email initiation and deployment configuration are not asserted. Service responsibilities above describe their role at a high level rather than a verified sequence of calls.

## Verified relational model

This simplified entity-relationship diagram uses actual table names and foreign keys observed in the surviving PostgreSQL schema. It intentionally leaves out sensitive fields and internal implementation details.

```mermaid
erDiagram
    AUTH_USERS ||--o| PROFILES : "id"
    PROFILES ||--o{ COMMITMENTS : "user_id"
    AUTH_USERS ||--o{ RECURRING_SCHEDULES : "user_id"
    AUTH_USERS ||--o{ BLOCK_SESSIONS : "user_id"
    AUTH_USERS ||--o{ PASS_TRANSACTIONS : "user_id"
    AUTH_USERS ||--o{ PROJECTS : "user_id"
    PROJECTS ||--o{ PROJECT_STEPS : "project_id"
    RECURRING_SCHEDULES o|--o{ COMMITMENTS : "recurring_schedule_id"
    PROJECT_STEPS o|--o{ COMMITMENTS : "project_step_id"
    COMMITMENTS o|--o{ PASS_TRANSACTIONS : "commitment_id"
    AUTH_USERS {
      uuid id PK
    }
    PROFILES {
      uuid id PK, FK
      int passes
      text subscription_status
    }
    COMMITMENTS {
      uuid id PK
      uuid user_id FK
      uuid recurring_schedule_id FK
      uuid project_step_id FK
      timestamptz deadline
      text status
    }
    RECURRING_SCHEDULES {
      uuid id PK
      uuid user_id FK
      text status
      text timezone
    }
    BLOCK_SESSIONS {
      uuid id PK
      uuid user_id FK
      timestamptz started_at
      timestamptz ended_at
      text trigger_type
    }
    PASS_TRANSACTIONS {
      uuid id PK
      uuid user_id FK
      uuid commitment_id FK
      text transaction_type
    }
    PROJECTS {
      uuid id PK
      uuid user_id FK
      text status
    }
    PROJECT_STEPS {
      uuid id PK
      uuid project_id FK
      int position
      text status
    }
    WAITLIST {
      uuid id PK
      timestamptz created_at
    }
```

The waitlist is a separate application table. A `trigger_id` field on block sessions exists, but no foreign key for it was observed, so the diagram does not imply a database-enforced link. Optional foreign keys do not establish a one-to-one relationship.

## Database behavior

- UUID primary keys identify application records.
- Foreign keys enforce relationships between users, tasks, schedules, projects, and pass transactions.
- CHECK constraints restrict several status and category values.
- Timestamps track task deadlines and blocking-session start/end state; routines have a timezone field for scheduling.
- The enabled trigger on `auth.users` calls a new-user handler; an enabled trigger on `profiles` calls the initial-pass handler. Their names and bindings were verified; their function bodies are not included.
- RLS is enabled on all application tables inspected. This confirms the feature is configured, not that every policy or privileged function has been security-audited.

## Reconstructed example workflow

1. A user signs in and works with their associated profile.
2. A task or recurring routine defines a commitment and a deadline.
3. The iOS client coordinates restrictions through Apple Screen Time APIs.
4. The app tracks completion state in the backend. In a photo-proof iteration, OpenAI-based verification informed whether a commitment was verified.
5. The app reconciles recorded progress with local restrictions and blocking-session state.

This is a high-level interpretation of the product behavior and surviving schema, not a recovered sequence of exact client requests. Legacy photo fields and later project-related tables coexist in the surviving schema; their presence does not prove they all shipped together.

## Verification boundaries

Schema metadata, foreign keys, RLS flags, database trigger bindings and deployed Edge Function names were inspected in December 2026. The mobile framework and additional service providers were confirmed by the founder. No personal application records, API keys, credentials, source implementation or private endpoint details are published here.
