## Anomaly Analysis

### Insert Anomaly
In the denormalized dataset, product information such as product_id, product_name, category, and unit_price is stored inside order rows. If the company wants to add a new product that has not yet been ordered, it cannot be inserted because the table requires fields like order_id, customer_id, and quantity.

### Update Anomaly
An update anomaly occurs when the same data is repeated across multiple rows. For eg, the same customer may appear in several orders:

| customer_id | customer_name | customer_city |
|-------------|---------------|---------------|
| C001        | Rahul Sharma  | Mumbai        |
| C001        | Rahul Sharma  | Mumbai        |
| C001        | Rahul Sharma  | Mumbai        |

If the customer moves from Mumbai to Pune, every row containing C001 must be updated. If one row is missed, inconsistent data will occur.

### Delete Anomaly
A delete anomaly occurs when deleting a row removes important information unintentionally. For eg, if a product appears in only one order:

| order_id | product_id | product_name |
|----------|------------|--------------|
| ORD102   | P004       | Monitor      |

Deleting that order would also remove the only record of product P004. As a result, information about the product would be lost even though the company still sells it.

## Normalization Justification
Keeping all information in one table may appear simpler, but it creates several problems. In the denormalized dataset, customer information such as customer name and city is repeated across many rows whenever the same customer places multiple orders. This causes redundancy and leads to update anomalies. For example, if a customer changes their city, every row containing that customer must be updated. If one row is missed, the database will contain inconsistent data.
The dataset also suffers from insert anomalies. Product information is stored inside order records, meaning a new product cannot be added unless an order exists for it. Delete anomalies are another issue. If the only order containing a specific product or sales representative is deleted, all related information about that entity may also be lost. Normalization solves these issues by separating the data into logical tables such as Customers, Products, Orders, Sales Representatives, and Order Items. Each table stores information about a single entity and is linked using primary and foreign keys. This reduces redundancy, improves data consistency, and makes the database easier to maintain.

