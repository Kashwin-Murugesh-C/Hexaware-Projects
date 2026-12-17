# Day 3 Stand-up and Impediment Register – Team 1: Grocery Delivery App

## Day 3 stand-up updates

### Developer 1 – Frontend
- **Yesterday:** Completed the quantity stepper in the cart for GD-02.
- **Today:** Start the order summary and payment-choice section of the checkout screen for GD-03.
- **Impediment:** I need the final "item out of stock" error text from the backend before I can finish the checkout messages.

### Developer 2 – Backend
- **Yesterday:** Finished the catalogue search API and category filter for GD-01.
- **Today:** Begin the order creation endpoint with the stock check for GD-03.
- **Impediment:** None right now.

### Developer 3 – Backend
- **Yesterday:** Wrote the first version of the payment gateway callback handler.
- **Today:** Add signature verification and handle the "payment pending" state for GD-03.
- **Impediment:** None right now.

### Developer 4 – QA
- **Yesterday:** Checked cart totals and quantity limits for GD-02.
- **Today:** Write checkout test cases and re-test the product search on the test server.
- **Impediment:** The push notification test project has expired credentials, so I cannot check GD-04 alert delivery on a test phone.

## Impediment register

| ID | Raised | Impediment | Effect | Owner | Next step | Status |
|---|---|---|---|---|---|---|
| IMP-GD-01 | Day 3 | Push notification test credentials expired | GD-04 alerts cannot be verified by QA | Scrum Master | Ask the platform administrator for renewed test credentials and confirm the new date | Open |
| IMP-GD-02 | Day 3 | Out-of-stock error text not shared with frontend | Checkout error handling for GD-03 may slip | Developer 2 – Backend | Send the agreed error codes and sample messages to Developer 1 | In progress |

The stand-up is a planning meeting for the Developers. The Scrum Master picks up the impediments afterwards and does not use the meeting to collect status for a manager.
