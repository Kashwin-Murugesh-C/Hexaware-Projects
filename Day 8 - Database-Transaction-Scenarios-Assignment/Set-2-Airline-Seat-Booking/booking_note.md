# Booking behaviour

Two customers cannot successfully book the same seat when the update checks `status: "AVAILABLE"`. The first transaction changes it to BOOKED. The second update affects zero rows and its transaction is rolled back. A UNIQUE constraint on the seat field in the bookings collection/table is an additional safeguard.

**READ COMMITTED:** The second session waits if the first session is updating the same seat. After the first commits, the second sees that the seat is no longer AVAILABLE.

**SERIALIZABLE:** Uses stronger locks to make concurrent operations behave as if they ran one after another. It can block the second session for longer. Both levels should allow only one successful booking when the conditional update and unique constraint are used.

**RANK and DENSE_RANK:** If fares are 5000, 4500, 4500, RANK gives 1, 2, 2; DENSE_RANK gives 1, 2, 2. With a tie at rank 1, RANK would give 1, 1, 3, while DENSE_RANK gives 1, 1, 2.

**MongoDB:** The seat update and booking insert are in one session transaction. A replica set is needed for multi-document transactions.
