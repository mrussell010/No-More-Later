# Troubleshooting: task completed but apps remain blocked

[Back to the case study](../README.md)

## An issue encountered during development

During real-device testing of the photo-proof iteration, a routine could be completed without the expected photo evidence—for example, the user had already eaten breakfast or gone to the gym and forgot to capture proof. The app could then continue blocking distracting apps even though the intended activity had actually been performed.

This was a usability failure in the workflow rather than proof of a Supabase outage or a confirmed database bug. It demonstrated the importance of considering real-world edge cases, not just the happy path.

The issue prompted reconsideration of the proof-only design. The original client source and fix history are unavailable, so no exact code change or successful regression test is claimed.

## How I would investigate a related support request

**Example ticket:** “I completed my task but my apps are still locked.”

1. Confirm the task, routine, expected unlock behavior and approximate completion time. Ask about permission changes and whether an error appeared, not for credentials or private photos.
2. Reproduce the workflow with a test account on a device that has the required Screen Time authorization.
3. Look up the task status, deadline and verification state. A task can be complete in real life but remain active in application data.
4. Check whether a blocking session still has no recorded end time. Compare its timestamps to the user's report.
5. Compare backend state with the iOS restrictions. A correctly completed database record does not prove that the device released its restrictions.
6. If a request works in an administrative environment but not in the normal client, check the authenticated identity, permissions, and relevant RLS policies. Reproduce the actual client context before concluding it is a policy defect.
7. Escalate with reproduction steps, expected versus actual behavior, timestamps, sanitized error details and the relevant evidence. Avoid arbitrary production writes just to close a ticket.

See [read-only diagnostic examples](../examples/support-diagnostics.sql). The examples select only operational fields and use a fictional identifier, not customer data. They were written for this case study using the verified schema and are not recovered application code. All three examples were accepted by PostgreSQL's EXPLAIN planner against the surviving schema in December 2026. The diagnostic SELECT statements were not executed, so no user records were returned. This check validates query planning, not real client authorization or the correctness of a troubleshooting conclusion.

## Example customer-facing response

> Thanks for explaining what happened. I understand that the task is complete but your selected apps are still locked. Could you confirm which task was affected, when you completed it, and whether the app showed a verification or permission error? I'll use that information to check whether the task was recorded as complete and whether the blocking session remained active. Please don't send passwords, private photos or other sensitive information.

## What this demonstrates

- Reproducing a reported issue and identifying the difference between expected and actual behavior.
- Using SQL to distinguish application data from client-side enforcement.
- Recognizing access-control, synchronization, scheduling and workflow failure modes without prematurely assigning a root cause.
- Communicating clearly with customers and escalating when evidence is incomplete.

This is a retrospective and an illustrative support investigation, not an actual support ticket or a claim of a verified fix.
