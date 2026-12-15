# BookMyShow — Theatre Show Listing (Database Design)

A normalized relational schema and MySQL queries for browsing movie shows at a selected theatre and date. This assignment focuses on show listings, not ticket purchases, seat inventory or payment processing.

## Deliverables
- `BookMyShow_Assignment.docx`: P1 entity/attribute dictionary, keys, relationships, normalization proof, sample rows, full DDL and inserts; P2 query and expected result.
- `P1_schema_and_data.sql`: creates the seven tables and inserts illustrative sample data.
- `P2_list_shows.sql`: retrieves every show for a chosen theatre and local date.

## Run (MySQL 8.0+)
Use a new database and an account with CREATE privileges. In MySQL Workbench, open and execute P1, then P2. Alternatively:

```bash
mysql -u root -p < P1_schema_and_data.sql
mysql -u root -p < P2_list_shows.sql
```

P1 is intended for a fresh database (not a repeatable migration). P2 is repeatable and accepts theatre ID and date through session variables. Default inputs: theatre 1, 2023-04-25. Expected: eight shows across four movies. Rows for another theatre and another date are intentionally excluded.

## Design
Theatre 1:N Screen 1:N Show; Movie, Language and Format each 1:N MovieVersion; MovieVersion 1:N Show. All relations meet BCNF under the documented functional dependencies and business assumptions. Show timestamps are stored in theatre-local time for this single-time-zone example. The uniqueness constraint prevents two shows with the same start on one screen, but does not prevent overlapping show durations; that is outside the listing scope.

The seven-day date strip is UI input, not an entity; the date filter uses a half-open timestamp range. No Java or frontend code is required for this assignment.

## Verification
The expected result is derived from the sample records. SQL targets MySQL 8.0+; execute both scripts on MySQL to confirm before submission.
