// MongoDB bank transfer: both account updates happen in one transaction.
const { MongoClient } = require("mongodb");

async function main() {
  const client = new MongoClient("mongodb://127.0.0.1:27017/?replicaSet=rs0");
  await client.connect();

  const db = client.db("BankFundsDB");
  const accounts = db.collection("accounts");
  const session = client.startSession();

  try {
    await session.withTransaction(async () => {
      const amount = 500;
      const sender = await accounts.findOne(
        { accountId: 101, status: "ACTIVE", balance: { $gte: amount } },
        { session }
      );
      const receiver = await accounts.findOne(
        { accountId: 102, status: "ACTIVE" }, { session }
      );
      if (!sender || !receiver) throw new Error("Account invalid or balance low.");

      await accounts.updateOne(
        { accountId: 101, balance: { $gte: amount } },
        { $inc: { balance: -amount } }, { session }
      );
      await accounts.updateOne(
        { accountId: 102 }, { $inc: { balance: amount } }, { session }
      );
    });
    console.log("Transfer completed.");
  } catch (error) {
    console.log("Transfer cancelled:", error.message);
  } finally {
    await session.endSession();
    await client.close();
  }
}
main().catch(console.error);
