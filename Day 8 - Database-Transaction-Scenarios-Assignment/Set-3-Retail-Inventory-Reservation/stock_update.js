// Single-document stock reservation using $inc.
const { MongoClient } = require("mongodb");

async function main() {
  const client = new MongoClient("mongodb://127.0.0.1:27017");
  await client.connect();
  const products = client.db("RetailDB").collection("products");

  const quantity = 2;
  const result = await products.updateOne(
    { productId: 1, stock: { $gte: quantity } },
    { $inc: { stock: -quantity } }
  );

  if (result.modifiedCount === 1) {
    console.log("Stock reserved.");
  } else {
    console.log("Insufficient stock.");
  }
  await client.close();
}
main().catch(console.error);
