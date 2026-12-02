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
- [Introduction](#introduction)
- [Project](#project)
  - [1. Data model](#1-data-model)
  - [2. Schema & Files](#2-schema--files)
  - [3. Tables creation](#3-tables-creation)
  - [4. Inserting the data into the tables](#4-inserting-the-data-into-the-tables)
  - [5. Use cases](#5-use-cases)
- [Project limitations](#project-limitations)
- [How to run](#how-to-run)
- [Tools](#tools)
- [Author](#author)
  
## Project
This part of the project describes how the database is built and what it can be used for. It starts with the data model, where the tables and the connections between them are shown on two diagrams and explained one by one. Then the SQL files are listed, followed by a closer look at how the tables are created and how they are filled with sample data using sequences. The last part presents 10 views that answer simple business questions about the restaurant.

### 1. Data model
The data model was designed in Oracle SQL Developer Data Modeler in two steps. First the logical model was created to show what the restaurant needs to store and how the entities are connected. Then it was converted into the relational model, which shows the actual tables with columns, data types and keys, and from which the SQL code was generated. Because all names in the project are in Polish, the section starts with translations, then shows both diagrams and ends with an explanation of every relationship.

#### Translations
The logical model uses singular names of entities while the SQL tables mostly use plural ones, so the table below connects both of them with their English equivalents.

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
The table below explains all 10 relationships from the diagrams - what type they are (1:1, 1:N, N:1 or N:M) and why they were designed this way.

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
The SQL code is split into separate files that have to be run in a good order. The base file was very unstructured so it had to be splited in 3 files (the 4th one is the original version of the project before structurizing. They are presented below.

<div align="center">

| File | Content |
|:---|:---|
| `01_schema.sql` | DDL exported from Oracle SQL Developer Data Modeler: 12 tables, their primary keys, 2 unique indexes and 11 foreign keys. |
| `02_data.sql` | Session date format, 2 sequences, schema adjustments made during development (`ALTER TABLE`), sample data (`INSERT`, `UPDATE`) and `COMMIT`. |
| `03_views.sql` | 10 views (`perspektywa_1` – `perspektywa_10`; *perspektywa* means "view") presenting the use cases of the database. |
| `04_full_first_version.sql` | The original single-file version from 2024, kept only for reference. It is not meant to be run - statements are in the wrong order (e.g. dishes are inserted before the menu they reference, a sequence is dropped before it is used), which is why the code was later split and reordered into files. |

</div>

All data is fictional, including names, phone numbers and PESEL numbers.

### 3. Tables creation
The file 01_schema.sql creates the structure of the database: 12 tables, their primary keys, 2 unique indexes and 11 foreign keys. It wasn't written by hand. It was generated by Oracle SQL Developer Data Modeler (from the relational model). This part presents how one table is built and how the tables are connected.

```sql
CREATE TABLE danie (
    id_dania     NUMBER NOT NULL,
    nazwa_dania  VARCHAR2(20),
    opis         VARCHAR2(20),
    cena         VARCHAR2(20),
    dostępność   VARCHAR2(20),
    produkty     VARCHAR2(20),
    menu_id_menu NUMBER
);

ALTER TABLE danie ADD CONSTRAINT danie_pk PRIMARY KEY ( id_dania );
```
- Every table is created the same way - code defines the columns and their data types, and then the primary key is added with `ALTER TABLE`
- The primary key (id_dania) identifies every dish, so it can't be empty or repeated.
- The column menu_id_menu will later become a foreign key pointing to the menu.

Then the menu_id_menu is becoming a foreign key:

```sql
ALTER TABLE danie
    ADD CONSTRAINT danie_menu_fk FOREIGN KEY ( menu_id_menu )
        REFERENCES menu ( id_menu );
```

- A foreign key ensures that two tables are connected. 
- All foreign keys are added at the end of the file

```sql
CREATE UNIQUE INDEX płatności__idx ON
    płatności (
        rachunki_id_rachunku
    ASC );
```
- A unique index doesn't allow the same value twice in a column. Here it is set on the foreign key to the bills - so one bill can have only one payment. 
- A foreign key together with a unique index creates a 1:1 relationship.
- The same is done for tables and bills in `STOLIKI`.

### 4. Inserting the data into the tables
The second file 02_data.sql presents filling the data into the tables. Two tables required sequences so at the beginning of the file they were created. In some cases a change of data type was required so it was also done. This section will show how do squences work and how 2 example tables where filled with data.

#### Sequences
```sql
CREATE SEQUENCE id_samochodu_seq
INCREMENT BY 1
START WITH 1
MAXVALUE 50
NOCACHE
NOCYCLE;

ALTER TABLE DOSTAWCY
ADD id_samochodu NUMERIC(2);

CREATE SEQUENCE numer_koszulki_seq
INCREMENT BY 1
START WITH 22
MAXVALUE 50
NOCACHE
NOCYCLE;

ALTER TABLE PRACOWNICY
ADD numer_koszulki_pilkarskiej NUMERIC(2);
```
- A sequence is an object in SQL which gives a new number every time `NEXTVAL` is called, so the numbers don't have to be typed by hand.
The first one gives the car a sequence called `id_samochodu_seq`.
- `INCREMENT BY 1` adds 1, every time `NEXTVAL` is called
- The numbers start from 1 stated by `START WITH 1`
- `MAXVALUE 50` ensures that the maximum number is 50 and `NOCYCLE` means that after reaching 50 the numbers won't be repeated and there's gonna be an error.
- `NOCACHE` means that Oracle doesn't prepare numbers in memory in advance.

The second sequence works very similar but instead of starting from 1, it starts numering from 22.
#### Filling the data (2 examples of table suppliers)

```sql
INSERT INTO DOSTAWCY(ID_DOSTAWCY, IMIĘ, NAZWISKO, TELEFON, NUMER_REJESTRACYJNY_SAMOCHODU, KIEROWNIK_ID_KIEROWNIKA, id_samochodu)
VALUES(1, 'JANUSZ', 'MAŁYSZ', 555555555, 'PO10001', 1, id_samochodu_seq.NEXTVAL);

INSERT INTO DOSTAWCY(ID_DOSTAWCY, IMIĘ, NAZWISKO, TELEFON, NUMER_REJESTRACYJNY_SAMOCHODU, KIEROWNIK_ID_KIEROWNIKA, id_samochodu)
VALUES(6, 'HENRYK', 'JADŁOMISTRZ', 987654321, 'PO87654', 1, id_samochodu_seq.NEXTVAL);
```
Every supplier is inserted to the table with `INSERT`. Instead of typing by hand the id of the car - the sequence is used. The first supplier gets 1, the next one 2, so on and so forth. The 1 just before the sequence in the code is the number of the manager which is the foreign key so manager had to be inserted before the suppliers.

The rest of the data are filled with the same format

```sql
INSERT INTO SKŁADNIKI(ID_SKŁADNIKA, NAZWA, GRAMATURA, DOSTAWCY_ID_DOSTAWCY, DANIE_ID_DANIA)
VALUES(15, 'POMIDOR', 3, 1, 2);
```
Then the changes are saved with `COMMIT` and therefore cannot be discarded with `ROLLBACK` (which discards uncommitted work and returns the database to its previous state).

### 5. Use cases
Every use case is saved as a view - a stored query that can be used like a table, so the result can be displayed with a simple `SELECT` without rewriting the whole query. The views were written to cover the SQL techniques required in the course: grouping, sorting, joins, subqueries and single-row and group functions.

<div align="center">

| View | Question | SQL technique |
|:---|:---|:---|
| `perspektywa_1` | How much was in summary paid by each method of payment | `GROUP BY`, `SUM` |
| `perspektywa_2` | Dishes in order of their price and with their availability | `ORDER BY` |
| `perspektywa_3` | Tables (number and id), their reservations (with number of people), and the amount paid by cash/card | `JOIN` |
| `perspektywa_4` | Dishes that are more expensive then the price of dish with ID = 5 (fries) | Subquery |
| `perspektywa_5` | Dishes that are more expensive then average price of the dishes | Subquery with `AVG` |
| `perspektywa_6` | Customers who ordered before 2024/12/31, and their receipt ID. Date in specific format | `TO_CHAR`, `TO_DATE` |
| `perspektywa_7` | Highest, lowest, average prices of dishes and their sum | `MAX`, `MIN`, `AVG`, `SUM` |
| `perspektywa_8` | Customers' phone numbers. If the number is missing it is replaced with 0 | `NVL` |
| `perspektywa_9` | Status of reservations written in CAPS LOCK | `UPPER` |
| `perspektywa_10` | Average payment amount | `ROUND`, `AVG` |

</div>

#### Perspektywa/View 1 - How much was in summary paid by each method of payment (GROUP BY, SUM)

```sql
CREATE VIEW perspektywa_1 AS
SELECT METODA_PŁATNOŚCI, SUM(KWOTA) AS SUMA_KWOTA
FROM PŁATNOŚCI
GROUP BY METODA_PŁATNOŚCI;
```

#### Perspektywa/View 2 - Dishes in order of their price and with their availability (ORDER BY)

```sql
CREATE VIEW perspektywa_2 AS
SELECT NAZWA_DANIA, CENA, DOSTĘPNOŚĆ
FROM DANIE
ORDER BY CENA ASC;
```

#### Perspektywa/View 3 - Tables (number and id), their reservations (with number of people), and the amount paid by cash/card (JOIN)

```sql
CREATE OR REPLACE VIEW perspektywa_3 AS
SELECT p.KWOTA, p.METODA_PŁATNOŚCI,r.status,r.id_klienta, re.ilość_osób,re.stoliki_id_stolika as id_stolika, s.NUMER_STOLIKA
FROM PłATNOŚCI p
JOIN RACHUNKI r
ON(p.DATA_PŁATNOŚCI = r.DATA_ZAMÓWIENIA)
    JOIN REZERWACJE re
ON(p.DATA_PŁATNOŚCI = re.DATA_REZERWACJI)
    JOIN STOLIKI s
ON(re.STOLIKI_ID_STOLIKA = s.ID_STOLIKA);
```
#### Perspektywa/View 4 - Dishes that are more expensive then the price of dish with ID = 5 (subquery)

```sql
CREATE VIEW perspektywa_4 AS
SELECT NAZWA_DANIA
FROM DANIE
WHERE CENA >(SELECT CENA
            FROM DANIE
            WHERE ID_DANIA = 5);
```
#### Perspektywa/View 5 - Dishes that are more expensive then average price of the dishes (subquery, AVG)

```sql
CREATE VIEW perspektywa_5 AS
SELECT NAZWA_DANIA
FROM DANIE
WHERE CENA >(SELECT AVG(CENA)
            FROM DANIE);
```
#### Perspektywa/View 6 - Customers who ordered before 2024/12/31, and their receipt ID. Date presented in specific format (TO_CHAR, TO_DATE)

```sql
CREATE VIEW perspektywa_6 AS
SELECT ID_RACHUNKU, ID_KLIENTA, STATUS, TO_CHAR(DATA_ZAMÓWIENIA, 'YYYY/Mon/DD') AS DATA
FROM RACHUNKI
WHERE DATA_ZAMÓWIENIA < TO_DATE('2024/12/31', 'YYYY/MM/DD');
```
#### Perspektywa/View 7 - Highest, lowest, average prices of dishes and their sum (MAX, MIN, AVG, SUM)

```sql
CREATE OR REPLACE VIEW perspektywa_7 AS
SELECT MAX(CENA) AS NAJDROZSZE, MIN(CENA) AS NAJTANSZE, AVG(CENA) AS SREDNIA, SUM(cena) AS SUMA_CEN_DAN
FROM DANIE;
```

#### Perspektywa/View 8 - Customers' phone numbers. If the number is missing it is replaced with 0 (NVL)

```sql
CREATE VIEW perspektywa_8 AS
SELECT NVL(TELEFON, 0) AS NUMER_LUB_ZERO
FROM KLIENCI;
```
#### Perspektywa/View 9 - Status of reservations written in CAPS LOCK (UPPER)

```sql
CREATE OR REPLACE VIEW perspektywa_9 AS
SELECT UPPER(STATUS) AS CAPS
FROM REZERWACJE;
```
#### Perspektywa/View 10 - Average payment amount (ROUND, AVG)

```sql
CREATE VIEW perspektywa_10 AS
SELECT ROUND(AVG(KWOTA), 2) AS ŚREDNIA_PŁATNOŚĆ
FROM PŁATNOŚCI;
```
## Project limitations

This was my first database project. Looking at it today, these are the things I would design differently:

- **Prices are stored as text** (`cena VARCHAR2(20)`). `AVG` and `SUM` still work because Oracle converts the text to numbers automatically, but `ORDER BY`, `MAX`, `MIN` and `>` compare the values as text, character by character. The results are correct here only because all prices have two digits; for example `'100'` would be treated as smaller than `'20'`. The column should be `NUMBER(6,2)`.
- **Date and time are stored separately**, and the time is text (`godzina VARCHAR2`). A single `DATE` or `TIMESTAMP` column would make it possible to sort and filter by exact time.
- **`perspektywa_3` joins tables by date**, not by keys. It returns correct rows only because every date appears once in the sample data. With two bills on the same day, rows would be duplicated. The joins should use the foreign keys (`płatności.rachunki_id_rachunku = rachunki.id_rachunku`, etc.).
- **Redundant columns.** `RELATION_1` is not filled with data; instead the customer is stored in plain `id_klienta` columns in `REZERWACJE` and `RACHUNKI`, which are not foreign keys, so the database does not check that the customer exists. `PŁATNOŚCI.id_rachunku_1` duplicates `rachunki_id_rachunku`.
- **Direction of the Table – Bill relationship.** The table points to the bill, so every table must have exactly one bill in its whole history. It would be more realistic if the bill pointed to the table (one table – many bills over time).
- **The ingredient belongs to only one dish**, so the same ingredient (e.g. potatoes) has to be added again for every dish. A junction table between dishes and ingredients (N:M) would solve this.
- **Sample data is only illustrative** and not fully consistent, e.g. some reservations are for more people than the table has seats.
- **Polish characters in table and column names** (e.g. `PŁATNOŚCI`) work in Oracle with a Unicode character set, but they are harder to type and may cause problems in other tools. ASCII names would be safer.

## How to run
1. Open FreeSQL (freesql.com) or any Oracle Database.
2. Run `01_schema.sql` then `02_data.sql` then `03_views.sql`

## Tools
- Oracle SQL Developer & Data Modeler
- FreeSQL (to run and test the database)

## Author
Bartosz Malinowski

