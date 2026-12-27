# Inventory note

`$inc` with the filter `{ stock: { $gte: quantity } }` reduces stock only when enough stock is available. This is atomic for one product document.

A single-document update is enough when only the product stock document must change. Use a multi-document transaction when stock must be changed together with creating an order and order-line documents. If payment fails after reservation, the application can run another update to return the reserved quantity to stock.
