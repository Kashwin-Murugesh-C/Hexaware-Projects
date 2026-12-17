# Sprint Planning and Backlog – Team 1: Grocery Delivery App

## 1. Velocity and Sprint Goal

Velocities from the last three sprints: 18, 22 and 20 story points.

Average velocity = (18 + 22 + 20) / 3 = 60 / 3 = **20 points**.

The team uses **20 points** as its planning reference. It is a guide for the Developers, not a guarantee.

**Sprint Goal:** By the end of this 10-day sprint, a customer can browse groceries, build a cart, place an order with a payment option and follow the order's delivery status.

## 2. Selected backlog (example data)

No separate backlog was supplied, so these example stories are used for the simulation.

| ID | User story | Priority | Points | Status on Day 4 |
|---|---|---|---:|---|
| GD-01 | Browse and search products by category | High | 5 | Done |
| GD-02 | Add items to the cart and change quantities | High | 3 | Done |
| GD-03 | Place an order using UPI, card or cash on delivery | High | 5 | In progress |
| GD-04 | Track order status with push notifications | Medium | 4 | In progress |
| GD-05 | Save a "buy again" favourites list | Low | 3 | To do |
| **Total** | | | **20** | |

## 3. Task breakdown for three stories

### GD-01 – Browse and search products (5 points)

| Task | Owner | Estimate | Status |
|---|---|---:|---|
| Design product listing and search screen | Developer 1 – Frontend | 5 hours | Done |
| Build catalogue API with category filter and search | Developer 2 – Backend | 6 hours | Done |
| Add pagination and image caching | Developer 3 – Backend | 4 hours | Done |
| Test search results and empty-result messages | Developer 4 – QA | 3 hours | Done |
| **Total** | | **18 hours** | **Done** |

### GD-03 – Place an order (5 points)

| Task | Owner | Estimate | Status |
|---|---|---:|---|
| Build checkout and payment-choice screen | Developer 1 – Frontend | 6 hours | Done |
| Create order API with stock availability check | Developer 2 – Backend | 8 hours | In progress |
| Handle payment gateway callback | Developer 3 – Backend | 6 hours | In progress |
| Test failed payment and duplicate order cases | Developer 4 – QA | 4 hours | To do |
| Review checkout error messages | Developer 5 – Full-stack | 2 hours | To do |
| **Total** | | **26 hours** | **In progress** |

### GD-04 – Order status tracking (4 points)

| Task | Owner | Estimate | Status |
|---|---|---:|---|
| Create order-status event handler | Developer 3 – Backend | 5 hours | In progress |
| Connect push notification service | Developer 5 – Full-stack | 5 hours | To do |
| Test status alerts for each delivery stage | Developer 4 – QA | 3 hours | To do |
| **Total** | | **13 hours** | **In progress** |

Task estimates are in hours. Story points measure relative size and are not found by adding up hours.

## 4. Day 4 request: coupon codes

The Product Owner asks for **GD-06 – Apply a coupon code at checkout (3 points)** because a marketing campaign starts soon.

| Decision | Story | Reason |
|---|---|---|
| Add | GD-06 – Coupon code at checkout (3 points) | Time-bound business value |
| Move out of sprint | GD-05 – Favourites list (3 points) | Lowest priority and not started |
| Keep | GD-01 to GD-04 | They directly support the Sprint Goal |

Scope after the change: 5 + 3 + 5 + 4 + 3 = **20 points**, so the commitment is unchanged.

**Who decides?** The Product Owner and Developers talk it through. The Product Owner orders the Product Backlog and explains the value. The Developers say whether the swap fits their remaining capacity and the Sprint Goal. The Scrum Master facilitates the conversation and removes obstacles but does not set product scope.

## 5. Sprint board after the change

| Story | Points | Status |
|---|---:|---|
| GD-01 – Browse and search | 5 | Done |
| GD-02 – Cart | 3 | Done |
| GD-03 – Place order | 5 | In progress |
| GD-04 – Order tracking | 4 | In progress |
| GD-06 – Coupon code | 3 | To do |
| GD-05 – Favourites list | 3 | Returned to Product Backlog |
| **Sprint scope** | **20** | |
