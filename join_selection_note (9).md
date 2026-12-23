# Join Selection Note – Set 4: E-Commerce Order and Payment Analysis

## Relationships
- `Customers` to `Orders`: one-to-many.
- `Orders` to `OrderItems`: one-to-many.
- `Products` to `OrderItems`: one-to-many.
- `Orders` to `Payments`: one-to-one in this sample dataset.

## SQL concepts used
- `INNER JOIN` returns only matching rows, such as orders with customer details.
- `LEFT JOIN` retains all customers even when they have no orders.
- Multiple joins combine order, item, product, customer and payment information.
- `IN` and scalar subqueries filter using results from another query.
- `EXISTS` / `NOT EXISTS` check related records.
- `GROUP BY` and `HAVING` summarize and filter aggregate values.
- A CTE and `DENSE_RANK()` calculate and rank order totals.

## MongoDB concepts used
- `$lookup` combines related collections.
- `$unwind` expands joined arrays.
- `$group` calculates customer spending and category revenue.
- `$project` shapes the report output.

## Execution order
1. Run `setup.sql` in SQL Server Management Studio.
2. Run `advanced_reports.sql` in the same database.
3. Run `reports.js` in `mongosh`.
4. Review this note to understand the join choices.

**Warning:** The SQL setup drops and recreates the dedicated `Day7_Ecommerce_Analysis` database. The MongoDB script drops and recreates the five collections in `day7_ecommerce_analysis`. Do not run it against data you need to preserve.
