// MongoDB transaction: update seat and create booking together.
const { MongoClient } = require("mongodb");

async function main() {
  const client = new MongoClient("mongodb://127.0.0.1:27017/?replicaSet=rs0");
  await client.connect();
  const db = client.db("AirlineDB");
  const seats = db.collection("seats");
  const bookings = db.collection("bookings");
  const session = client.startSession();

  try {
    await session.withTransaction(async () => {
      const seat = await seats.updateOne(
        { seatNo: "1A", status: "AVAILABLE" },
        { $set: { status: "BOOKED" } }, { session }
      );
      if (seat.modifiedCount !== 1) throw new Error("Seat is not available.");

      await bookings.insertOne(
        { seatNo: "1A", passengerName: "Anu", fare: 4500 },
        { session }
      );
    });
    console.log("Booking saved.");
  } catch (error) {
    console.log("Booking failed:", error.message);
  } finally {
    await session.endSession();
    await client.close();
  }
}
main().catch(console.error);
