# Written Asynchronous Stand-up – Team 2: Hotel Room Booking

## Team and time zones

The team works from India Standard Time (IST, UTC+5:30) and Central European Time (CET, UTC+1). The two groups share about four hours of working-day overlap, so each person posts a written update in the team channel at the start of their own day.

### Rohan – Backend (IST)
**Posted:** 09:30 IST

- **Yesterday:** Completed the room availability API for HB-01 and its unit tests.
- **Today:** Investigate the rejected gateway keys and prepare a mock payment endpoint if the team agrees it is suitable for UI testing.
- **Impediment:** The payment gateway test keys are being rejected (IMP-HB-01). I sent the error output to the Scrum Master.

### Meera – QA (IST)
**Posted:** 09:50 IST

- **Yesterday:** Tested the room details page for HB-02 and the discount rules for HB-05.
- **Today:** Test the PDF voucher layout and booking reference for HB-04.
- **Impediment:** The real card-payment test is blocked until valid keys are available. Other stories can still be tested.

### Lukas – Frontend (CET)
**Posted:** 09:00 CET

- **Yesterday:** Linked the room photo gallery to the room details response for HB-02.
- **Today:** Finish the confirmation email screen for HB-06 and prepare the demo environment.
- **Impediment:** I need the mock payment endpoint address from Rohan to check the failed-payment message.

## Hand-offs between time zones

Rohan will post the mock endpoint details in the thread before his day ends, which is about 13:30 CET, so Lukas can pick them up the same afternoon. Meera will keep the live payment test marked "Blocked" until valid keys exist. All replies stay in the one thread so both groups can see the latest status when they come online.

## Written stand-up versus live stand-up

| Aspect | Written asynchronous | Live meeting |
|---|---|---|
| Time zones | Everyone posts within their own working hours. | One slot may be too early or late for part of the team. |
| Record | The channel keeps a searchable history. | Someone has to take notes. |
| Discussion | Replies can be slow. | Blockers can be talked through immediately. |
| Works best for | Teams with little overlap in working hours. | Teams that share a comfortable meeting time. |

A written stand-up must still help the Developers plan the day together. It should not turn into a long report for a manager. Everyone reads the updates and follows up on blockers quickly.
