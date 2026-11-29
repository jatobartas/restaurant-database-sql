# Restaurant Database (Oracle SQL)

## Introduction

Relational database project for a fictional restaurant: menu and dishes, ingredients and suppliers, staff, customers, table reservations, bills and payments. The project was conducted in 3 person groups at my university - Poznań University of Economics and Business. It was created during my last year of Bachelor's course in 2024, but uploaded to GitHub in 2026 with small corections. The first version was made as a final project for my Data Bases classes. Though the project was supposed to be a group project, resposibility of its development fell mostly on me. I designed most of the data model and wrote most of the SQL queries.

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

| Polish (table) | English |
|:---|:---|
| `MENU` | Menu |
| `DANIE` | Dish |
| `SKŁADNIK` | Ingredient |
| `DOSTAWCA` | Supplier |
| `KIEROWNIK` | Manager |
| `PRACOWNIK` | Employee |
| `KLIENT` | Customer |
| `REZERWACJA` | Reservation |
| `STOLIK` | Table|
| `RACHUNEK` | Bill |
| `PŁATNOŚĆ` | Payment |

</div>

#### Entity Relationship Diagram (logical)
<p align="center">
  <img src="diagrams/erd_logical.png" alt="Logical model" width="800">
</p>

#### Entity Relationship Diagram (relational)
<p align="center">
  <img src="diagrams/erd_relational.png" alt="Relational model" width="800">
</p>

#### Explanation of chosen relationships

#### Relationships

<div align="center">

| # | Relationship | Type | Description |
|:---:|:---|:---:|:---|
| 1 | Customer - Reservation | N:M | One customer may have multiple reservations, and one reservations can include multiple customers (a group). The relation between them (Relation_1) was created automatically by DataModeler probably because of the N:M relationship. |
| 2 | Reservation - Table | N:1 | A table can have multiple reservations at different times but one reservation is for only one table. |
| 3 | Table - Bill | 1:1 | The direction could possibly be changed to the other way so Table points to a Bill (so one bill could have only one table in its whole history) |
| 4 | Bill - Payment | 1:1 | One bill is paid with one payment. A payment must have a bill but a bill may not have a payment yet (unpaid) |
| 5 | Employee - Bill | 1:N | Employee issues many bills and one bill has only one issuer |
| 6 | Manager - Employee | 1:N | The manager has many subordinates and an employee has only one manager. It is a separate role (not an employee) |
| 7 | Manager - Supplier | 1:N | The manager handles many suppliers and each supplier has one contact person (manager) |
| 8 | Supplier - Ingridient | 1:N | Supplier delivers many ingridients and one ingridient has only one supplier. |
| 9 | Ingridient - Dish | N:1 | One dish has many ingridients and an ingridient is assigned to one dish. |
| 10 | Dish - Menu | N:1 | One menu has multiple dishes and a dish belongs to one menu. |

</div>

### 2. Schema & Files

### 3. Data

### 4. Use cases

## How to run
1. Open FreeSQL (freesql.com) or any Oracle Database.
2. Run `01_schema.sql` then `02_data.sql` then `03_views.sql`

## Tools
- Oracle SQL Developer & Data Modeler

## Author
Bartosz Malinowski

