FROM programming.python
SELECT COUNT(*)

SELECT COUNT(*) FROM programming.cpp;

SELECT * FROM databases.sql;

SELECT 
  word, meaning
FROM programming.python;

SELECT
  * EXCLUDE id
FROM databases.vectordb;


SELECT
  word
FROM
  databases.sql
WHERE
  NOT learnt;