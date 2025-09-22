Elevate Labs - SQL Developer Internship: Task 1 (Healthcare Schema Design)
This repository contains all the necessary files and documentation for the first task assigned during my SQL Developer Internship at Elevate Labs.

📝 Task Description
The objective of this task was to design and create a database schema for a chosen domain. The required steps were:

Choose a domain (e.g., Library, E-commerce).

Identify entities and their relationships.

Create the necessary tables using CREATE TABLE.

Define primary and foreign keys to enforce relationships.
The final outcome is a well-structured and normalized database schema.

🚀 My Approach & Solution
To tackle this, I broke the problem down into the following steps:

Domain Selection: I chose the Healthcare domain, as it presents clear and distinct entities like doctors, patients, and their interactions.

Entity Identification: I identified four primary entities: Doctors, Patients, Appointments, and MedicalRecords. I mapped out the relationships between them (e.g., a patient can have multiple appointments, a doctor can see multiple patients).

Schema Creation: I wrote the SQL script (healthcare_schema.sql) to create the four tables. I defined columns with appropriate data types (e.g., VARCHAR, INT, DATETIME) and constraints like NOT NULL and UNIQUE.

Defining Relationships: I established the links between tables using PRIMARY KEY and FOREIGN KEY constraints. For instance, Appointments table links to both Patients and Doctors. I also carefully selected ON DELETE actions (CASCADE and SET NULL) to ensure data integrity when records are removed.

The result is a logical and relational schema that can serve as the foundation for a healthcare management application.

📂 Files in this Repository
healthcare_schema.sql: The main SQL script containing the CREATE TABLE statements for the database schema.

🛠️ Tools & Technologies Used
Database: MySQL

IDE: [VS Code, MySQL Workbench]

🤔 Challenges & Learnings
One challenge was deciding on the most appropriate ON DELETE referential actions. For example, when a Patient record is deleted, their Appointments should also be removed (ON DELETE CASCADE), but if a Doctor record is removed, we might want to keep the appointment history, so I used ON DELETE SET NULL.

Through this task, I reinforced my understanding of relational database design, normalization, and the critical role of constraints in modeling real-world business logic and maintaining data integrity.
