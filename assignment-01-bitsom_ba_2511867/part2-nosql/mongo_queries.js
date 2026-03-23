// OP1: insertMany() — insert all 3 documents

db.products.insertMany([
{
  product_id: "E1001",
  name: "Samsung Smart TV",
  category: "Electronics",
  price: 45000,
  brand: "Samsung",
  specs: { screen_size: "55 inch", resolution: "4K", voltage: "220V" },
  warranty_years: 2
},
{
  product_id: "C2001",
  name: "Men's Denim Jacket",
  category: "Clothing",
  price: 2500,
  brand: "Levis",
  sizes_available: ["S","M","L","XL"],
  material: "Denim"
},
{
  product_id: "G3001",
  name: "Organic Milk",
  category: "Groceries",
  price: 120,
  brand: "Amul",
  expiry_date: ISODate("2024-12-25"),
  nutritional_info: { protein:"3.4g", fat:"3.6g", calories:"60 kcal"}
}
]);

// OP2: find Electronics products with price > 20000

db.products.find({
category: "Electronics",
price: { $gt: 20000 }
});

// OP3: find Groceries expiring before 2025

db.products.find({
category: "Groceries",
expiry_date: { $lt: ISODate("2025-01-01") }
});

// OP4: updateOne — add discount field

db.products.updateOne(
{ product_id: "E1001" },
{ $set: { discount_percent: 10 } }
);

// OP5: createIndex on category

db.products.createIndex({ category: 1 });