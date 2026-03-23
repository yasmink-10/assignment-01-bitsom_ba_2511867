## Storage Systems

Different storage systems are used based on the type of data and use case. MySQL is used for storing patient records, treatments, and transactions because it ensures high consistency and reliability using ACID properties. This is critical in healthcare systems where accuracy is essential.

MongoDB is used to store doctors' notes and unstructured text data because it allows flexible schema design. Medical notes can vary significantly, so a NoSQL database is more suitable.

A Data Lake is used to store raw data such as ICU sensor data, logs, and images. This allows the system to handle large volumes of structured and unstructured data efficiently.

A Data Warehouse is used for reporting purposes. It stores cleaned and structured data optimized for analytical queries such as monthly reports and cost analysis.

A Vector Database is used to enable semantic search. It stores embeddings of patient records and notes so doctors can ask questions in natural language and retrieve relevant information.

## OLTP vs OLAP Boundary

The OLTP system includes MySQL and MongoDB, where real-time transactions such as patient updates, treatments, and notes are recorded. These systems are optimized for fast inserts and updates.

The OLAP system begins when data is moved into the Data Warehouse. At this stage, the data is cleaned, transformed, and optimized for analysis and reporting. Queries here are complex and involve aggregation, such as monthly reports and trends.

Thus, the boundary lies between operational databases (MySQL, MongoDB) and analytical systems (Data Warehouse).

## Trade-offs

One major trade-off in this design is between consistency and scalability. Using multiple systems like MySQL, MongoDB, and a Data Lake increases complexity and requires data synchronization between systems.

To mitigate this, an ETL pipeline can be used to regularly transfer and clean data from operational systems into the Data Warehouse. Additionally, data validation and monitoring tools can ensure consistency across systems.

This approach balances performance, scalability, and reliability while supporting all required functionalities.