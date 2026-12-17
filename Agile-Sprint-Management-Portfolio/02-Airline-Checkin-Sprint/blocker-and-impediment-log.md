# Blocked Dependency Log – Team 2: Hotel Room Booking

## The blocker

| Field | Details |
|---|---|
| Impediment ID | IMP-HB-01 |
| Description | The test API keys for the payment gateway, needed for HB-03 (online card payment), were rejected after the provider rotated its keys. |
| Impact | The team cannot run real payment tests or confirm the complete booking flow. The HB-03 acceptance criteria and part of the Sprint Goal are at risk. |
| Owner | Scrum Master, with the backend developer investigating the technical side |
| Escalation path | 1) Check the team's own configuration and secret store. 2) Raise a ticket with the provider's developer support. 3) If there is no answer, escalate to the provider's account manager and inform the Product Owner. |
| Expected resolution | Ask the provider for a status update the same working day. If new keys are not issued by the agreed checkpoint, continue allowed work against a mock response and decide with the Product Owner what can safely be shown. |

## Steps the Scrum Master takes

1. Ask the backend developer to confirm whether the fault is in the team's configuration or on the provider's side.
2. Contact the provider's support, and write the ticket number and the promised next-update time on the board.
3. If safe and agreed, help the team use a clearly labelled mock payment response so UI and non-production testing can continue.
4. Make sure a mock result is never presented as a successful live payment.
5. Tell the Product Owner what the impact is and support a discussion between the Product Owner and Developers about whether HB-03 can still meet its criteria in this sprint.
6. Keep the impediment visible until real keys work or the team has agreed how to handle the remaining work.

The Scrum Master helps the team resolve the blocker but cannot promise a date on which an outside provider will act.
