# Scope Change, Blocked Stand-up and Automation – Team 3: Fitness Tracker App

## 1. Day 7 change request

It is Day 7 of a 10-day sprint, so three working days remain. The Product Owner requests **FT-06 – Export workout history as a CSV file**, which the team sizes at 3 points because it uses data the app already stores.

Current state: FT-01 and FT-02 are Done, FT-03 is 60% complete, FT-04 is in progress and FT-05 has not started.

### What could be removed?
FT-05 (social sharing, 4 points) has not started and has the lowest priority. It is the natural candidate to return to the Product Backlog.

### What needs care?
Matching story points is not enough on its own. With only three days left, the Developers must judge how much real work remains on FT-03 and FT-04 before they accept anything new. FT-04 is currently blocked by a permissions problem (see below), which adds risk.

### Decision for this example
The Product Owner and Developers agree to **swap FT-05 for FT-06**, on two conditions: the Developers confirm FT-06 needs no external dependency, and it starts only after FT-03 has a QA slot booked. Scope becomes 28 − 4 + 3 = **27 points**. If FT-04 is still blocked on Day 8, the team reviews the plan again with the Product Owner instead of pushing the work through.

### Protecting the Sprint Goal
- Do not weaken the Definition of Done to make room for the new story.
- Finish and test FT-03 and FT-04 first because they carry the Sprint Goal.
- Hold the scope discussion openly with the Product Owner and Developers.
- Leave FT-06 in the Product Backlog if it cannot be completed properly.

## 2. Stand-up statement from a blocked developer

**Mobile Developer update**

- **Yesterday:** Built the step-count card and the daily total display for FT-04.
- **Today:** I planned to connect the card to the phone health data and test the synced step numbers.
- **Impediment:** The team's developer account has not been granted access to the health data platform, so the sync call returns a permission error.

**Scrum Master's follow-up**

After the stand-up the Scrum Master finds out who administers the developer account and asks them to grant the required access, copying in the Product Owner so the risk to FT-04 is known. The mobile developer meanwhile continues with the parts of the story that need no real data, using sample data clearly marked as such. The Scrum Master confirms when access is granted and keeps the blocker on the board until the sync call works.

## 3. How automation supports the Definition of Done

Automation runs the same quality checks on every code change.

- **Unit tests:** Check small pieces of logic such as calorie calculations, weekly totals and goal percentages.
- **Static analysis and linting:** Catch style problems and likely bugs before a person reviews the code.
- **CI pipeline:** Builds the app and runs the checks whenever code is pushed or a pull request is opened. A failing required check is fixed before merging.

These checks support the DoD. They do not replace acceptance testing, human code review or the team's duty to deliver a working Increment.
