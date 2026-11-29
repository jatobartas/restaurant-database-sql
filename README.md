# Restaurant Database (Oracle SQL)

## Introduction

Relational database project for a fictional restaurant: menu and dishes, ingredients and suppliers, staff, customers, table reservations, bills and payments. The project was conducted in 3 person groups at my university - Poznań University of Economics and Business. It was created during my last year of Bachelor's course in 2024, but uploaded to GitHub in 2026 with small corections. The first version was made as a final project for my Data Bases classes. Though the project was supposed to be a group project, resposibility of its development fell mostly on me. I designed most of the data model and wrote most of the SQL queries.

My project includes:
- a logical and a relational data model (Entity Relationship Diagrams made in Oracle SQL Developer Data Modeler),
- a schema of 12 tables with primary keys, foreign keys and unique indexes,
- sample data for the restaurant,
- two sequences that generate numbers automatically,
- 10 views that answer simple business questions and demonstrate different SQL techniques (grouping, sorting, joins, subqueries, single-row and group functions).

All tables and columns are named in Polish because the course was taught in Polish. English translations are provided below.

## Table of contents
- [Project](#project)
  - [1. Data model](#1-data-model)
  - [2. Schema & Files](#2-schema--files)
  - [3. Data](#3-data)
  - [4. Use cases](#4-use-cases)
- [How to run](#how-to-run)
- [Tools](#tools)
- [Author](#author)
  
## Project
### 1. Data model
#### Translations
<div align="center">

| Entity in the logical model | Table in SQL | English |
|:---|:---|:---|
| `Menu` | `MENU` | Menu |
| `Danie` | `DANIE` | Dish |
| `Składnik` | `SKŁADNIKI` | Ingredient |
| `Dostawca` | `DOSTAWCY` | Supplier |
| `Kierownik` | `KIEROWNIK` | Manager |
| `Pracownik` | `PRACOWNICY` | Employee |
| `Klient` | `KLIENCI` | Customer |
| `Rezerwacja` | `REZERWACJE` | Reservation |
| `Stolik` | `STOLIKI` | Table (in the restaurant) |
| `Rachunek` | `RACHUNKI` | Bill |
| `Płatność` | `PŁATNOŚCI` | Payment |

</div>

#### Entity Relationship Diagram (logical)

<p align="center">
  <img src="diagrams/erd_logical.png" alt="Logical model" width="800">
</p>

The logical model shows entities, their attributes and the relationships between them.

#### Entity Relationship Diagram (relational)

<p align="center">
  <img src="diagrams/erd_relational.png" alt="Relational model" width="800">
</p>

The relational model is generated from the logical model. It shows the actual tables with data types and keys:
- `P` – primary key,
- `F` – foreign key,
- `PF` – column that is both part of the primary key and a foreign key,
- `*` – `NOT NULL` column.

#### Relationships


<div align="center">

| # | Relationship | Type | Description |
|:---:|:---|:---:|:---|
| 1 | Customer – Reservation | N:M | One customer can make multiple reservations but one reservation is assigned only to one customer |
| 2 | Reservation – Table | N:1 | A table can have many reservations at different times, but one reservation is for only one table. |
| 3 | Table – Bill | 1:1 | Every served table must be assigned to only one bill and one bill can me assigned to only one table |
| 4 | Bill – Payment | 1:1 | One payment must belong to one bill, while a bill may not have a payment yet (unpaid). |
| 5 | Employee – Bill | 1:N | An employee issues many bills, and each bill has exactly one issuer. |
| 6 | Manager – Employee | 1:N | The manager has many subordinates, and an employee has only one manager. The manager is a separate entity and not a common employee|
| 7 | Manager – Supplier | 1:N | The manager receives the supplies from multiple supploers, and each supplier has one contact person (the manager). |
| 8 | Supplier – Ingredient | 1:N | A supplier delivers many ingredients, and each ingredient has only one supplier. |
| 9 | Ingredient – Dish | N:1 | One dish has many ingredients, and an ingredient is assigned to one dish. |
| 10 | Dish – Menu | N:1 | One menu has many dishes, and a dish belongs to one menu. |

</div>

### 2. Schema & Files

<div align="center">

| File | Content |
|:---|:---|
| `01_schema.sql` | DDL exported from Oracle SQL Developer Data Modeler: 12 tables, their primary keys, 2 unique indexes and 11 foreign keys. |
| `02_data.sql` | Session date format, 2 sequences, schema adjustments made during development (`ALTER TABLE`), sample data (`INSERT`, `UPDATE`) and `COMMIT`. |
| `03_views.sql` | 10 views (`perspektywa_1` – `perspektywa_10`; *perspektywa* means "view") presenting the use cases of the database. |
| `04_full_first_version.sql` | The original single-file version from 2024, kept only for reference. It is not meant to be run - statements are in the wrong order (e.g. dishes are inserted before the menu they reference, a sequence is dropped before it is used), which is why the code was later split and reordered into files. |

</div>

### 3. Data

All data is fictional, including names, phone numbers and PESEL numbers.

### 4. Use cases

## How to run
1. Open FreeSQL (freesql.com) or any Oracle Database.
2. Run `01_schema.sql` then `02_data.sql` then `03_views.sql`

## Tools
- Oracle SQL Developer & Data Modeler

## Author
Bartosz Malinowski

