# Sprint Review Agenda and Demo Plan – Team 2: Hotel Room Booking

## Agenda (40 minutes)

| Time | Activity | Led by |
|---:|---|---|
| 5 minutes | Welcome, restate the Sprint Goal and summarise what was finished | Product Owner |
| 20 minutes | Live demonstration of completed stories against their acceptance criteria | Developers |
| 10 minutes | Questions and feedback from the reservations desk and revenue team | Everyone |
| 5 minutes | Backlog updates, the payment key issue and options for the next sprint | Product Owner and Developers |

## Demo script (example acceptance checks)

Use the real test environment and test data during the demo.

### HB-01 – Search rooms
- Search for a city, dates and number of guests with known availability.
- **Expected:** Matching rooms are listed with prices.
- Search for dates with no rooms.
- **Expected:** A "No rooms available" message appears with a prompt to change the dates.

### HB-02 – Room details
- Open a room from the search results.
- **Expected:** Photos, facilities, price and cancellation terms are displayed correctly.

### HB-03 – Online payment
- Walk through the payment step.
- If the gateway keys are still invalid, show only the agreed mock flow and say clearly that live gateway verification is blocked.
- **Expected with the real gateway:** A successful payment confirms the booking; a declined card shows an error and no booking is confirmed.

### HB-04 – Confirmation voucher
- Complete a test booking.
- **Expected:** A PDF voucher shows the right guest name, dates, room type and booking reference.

### HB-05 – Loyalty discount
- Book with a test loyalty account, then with a normal account.
- **Expected:** The discount is applied only for the loyalty member and the total is correct.

### HB-06 – Email voucher
- Request an emailed voucher to a test address.
- **Expected:** A confirmation message appears and the test inbox receives the voucher.

Close the review by writing down the feedback and any new backlog items. The Sprint Review is a working session to inspect the Increment and adapt the backlog, not only a presentation.
