# 10-Day Burndown – Team 1: Grocery Delivery App

No daily completion table was supplied, so the figures below are example data created for this simulation.

**Sprint scope:** 20 story points  
**Ideal burn rate:** 20 points ÷ 10 days = 2.0 points per day.

| Day | Points finished that day | Actual remaining | Ideal remaining |
|---:|---:|---:|---:|
| Start | 0 | 20 | 20.0 |
| 1 | 0 | 20 | 18.0 |
| 2 | 3 | 17 | 16.0 |
| 3 | 0 | 17 | 14.0 |
| 4 | 5 | 12 | 12.0 |
| 5 | 0 | 12 | 10.0 |
| 6 | 5 | 7 | 8.0 |
| 7 | 0 | 7 | 6.0 |
| 8 | 4 | 3 | 4.0 |
| 9 | 0 | 3 | 2.0 |
| 10 | 3 | 0 | 0.0 |

Stories finished: GD-02 on Day 2 (3), GD-01 on Day 4 (5), GD-03 on Day 6 (5), GD-04 on Day 8 (4) and GD-06 on Day 10 (3).

## Chart

```mermaid
xychart-beta
    title "Grocery Delivery Sprint Burndown"
    x-axis ["Start", "D1", "D2", "D3", "D4", "D5", "D6", "D7", "D8", "D9", "D10"]
    y-axis "Points remaining" 0 --> 22
    line [20, 20, 17, 17, 12, 12, 7, 7, 3, 3, 0]
    line [20, 18, 16, 14, 12, 10, 8, 6, 4, 2, 0]
```

The first line shows actual remaining points and the second shows the ideal.

## Reading the trend

- The actual line moves in steps because points are only burned when a whole story meets the Definition of Done.
- The team was slightly behind the ideal line on Day 2 (17 against 16), level with it on Day 4 and ahead of it on Days 6 and 7.
- On Day 4 GD-06 replaced GD-05. Both were 3 points, so the total scope stayed at 20 and the chart did not need to be reset.
- The line reaches 0 on Day 10, so in this example every story in the final scope was completed. In a real sprint the chart should be updated from the actual state of the board, never adjusted to look smoother.
