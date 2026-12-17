# Definition of Done and CI Pipeline – Team 1: Grocery Delivery App

The Definition of Done (DoD) is the team's shared quality checklist for every story. The CI pipeline runs some of those checks automatically so they happen the same way every time.

| Pipeline stage | What happens | DoD item it supports |
|---|---|---|
| **Build** | The app is compiled and packaged, and the build fails on any error. | The application builds without errors. |
| **Automated tests** | Unit and API tests run for cart totals, coupon rules, stock checks and order creation. | Tests pass and key ordering flows work. |
| **Review** | A teammate reviews the pull request and QA checks the story's acceptance criteria on the test server. | Code is reviewed and acceptance criteria are met. |
| **Staging smoke test** | After deployment to staging, a short run-through of search, cart and checkout is performed. | The new change does not break existing features. |
| **Merge** | Once checks and approval are green, the change is merged into the main branch. | The work is integrated into the shared product. |

If the build or tests fail, the author fixes the problem before the change is merged. Automation supports review and teamwork; it does not replace them. The team should agree its DoD before the sprint starts and apply the same list to every story.
