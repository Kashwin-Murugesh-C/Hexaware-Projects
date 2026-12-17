# Sprint Plan and Backlog Refinement – Team 2: Hotel Room Booking

## 1. Team capacity

- Team members: 5
- Working days in the sprint: 9
- Focus factor: 75% (0.75)

Capacity = 5 × 9 × 0.75 = **33.75 focused person-days**.

At 6 productive hours per focused person-day: 33.75 × 6 = **202.5 focused hours**.

**Story-point commitment:** Hours and person-days cannot be turned directly into story points, because story points are relative estimates of size. No past velocity is available for this team. In this example the team reviews the stories, the dependencies and its capacity, and then chooses **26 points** of work. That figure is a planning decision, not a formula result.

## 2. Sprint Goal

**Sprint Goal:** A guest can search for available rooms, view a room's details, pay for the booking online and receive a confirmation voucher.

## 3. Selected stories and Definition of Ready

These stories are example data because no real backlog was supplied.

| ID | Story | Points | Definition of Ready check |
|---|---|---:|---|
| HB-01 | Search available rooms by city, dates and guests | 5 | Acceptance criteria written; availability API ready; test hotels loaded; estimated |
| HB-02 | View room details, photos and cancellation terms | 3 | Page design agreed; content fields confirmed; estimated |
| HB-03 | Pay for a booking online with a card | 8 | Payment and failure flows described; gateway test keys verified at planning; test cases ready; estimated |
| HB-04 | Generate a booking confirmation voucher (PDF) | 5 | Voucher fields and layout approved; sample bookings available; estimated |
| HB-05 | Apply a loyalty-member discount | 3 | Discount rules written down; test member accounts ready; estimated |
| HB-06 | Email the voucher to the guest | 2 | Email template approved; test inbox ready; estimated |
| **Total** | | **26** | |

A story is Ready when the team understands the user's need, the acceptance criteria are clear, important dependencies are known and the Developers can estimate it. The gateway keys worked during planning in this example; their later failure is logged as a new impediment.

## 4. Refinement for the next sprint: top five stories

| ID | Candidate story | First estimate | Refinement outcome |
|---|---|---:|---|
| HB-07 | Change the dates of an existing booking | 5 | Keep as one story; rules for price difference clarified |
| HB-08 | Add airport pickup, meal plans and spa slots to a booking | 13 | Too big; split into three stories |
| HB-09 | Upload ID proof for faster check-in | 8 | Keep; storage and privacy review noted as a dependency |
| HB-10 | Receive an SMS when a booking is confirmed or changed | 3 | Keep; trigger events and message text agreed |
| HB-11 | Cancel a booking and see the refund amount | 5 | Keep; refund policy needs confirmation from the hotel team |

### Splitting and re-estimating HB-08

The original story mixed three different services, so each can be built and tested on its own.

| New ID | Story after split | Estimate |
|---|---|---:|
| HB-08A | As a guest, I want to add an airport pickup to my booking. | 3 points |
| HB-08B | As a guest, I want to choose a meal plan for my stay. | 3 points |
| HB-08C | As a guest, I want to reserve a spa or activity slot. | 5 points |

The three pieces total 11 points instead of 13. The smaller scope of each piece is easier to understand, so the estimates are tighter. Before any is committed, the team should re-check the acceptance criteria and dependencies.
