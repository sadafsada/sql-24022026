mysql> SHOW DATABASES;
+--------------------+
| Database           |
+--------------------+
| codg_jfs_050       |
| information_schema |
| mysql              |
| performance_schema |
| sys                |
+--------------------+
5 rows in set (0.01 sec)

mysql> USE codg_jfs_050;
Database changed
mysql> CREATE TABLE employee_information(
    -> employee_id INT,
    -> first_name CHAR(100),
    -> last_name CHAR(100),
    -> date_of_joining DATE
    -> );
Query OK, 0 rows affected (0.11 sec)

mysql> SHOW TABLES;
+------------------------+
| Tables_in_codg_jfs_050 |
+------------------------+
| employee_information   |
+------------------------+
1 row in set (0.04 sec)

mysql> DESCRIBE employee_information;
+-----------------+-----------+------+-----+---------+-------+
| Field           | Type      | Null | Key | Default | Extra |
+-----------------+-----------+------+-----+---------+-------+
| employee_id     | int       | YES  |     | NULL    |       |
| first_name      | char(100) | YES  |     | NULL    |       |
| last_name       | char(100) | YES  |     | NULL    |       |
| date_of_joining | date      | YES  |     | NULL    |       |
+-----------------+-----------+------+-----+---------+-------+
4 rows in set (0.03 sec)

mysql> SHOW CREATE TABLE employee_information;
+----------------------+---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| Table                | Create Table                                                                                                                                                                                                                                                  |
+----------------------+---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| employee_information | CREATE TABLE `employee_information` (
  `employee_id` int DEFAULT NULL,
  `first_name` char(100) DEFAULT NULL,
  `last_name` char(100) DEFAULT NULL,
  `date_of_joining` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci |
+----------------------+---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
1 row in set (0.02 sec)

mysql> SELECT *  FROM employee_information;
Empty set (0.01 sec)

mysql> SELECT employee_id,first_name FROM employee_information;
Empty set (0.00 sec)

mysql> SELECT
    -> employee_id,
    -> first_name,
    -> last_name
    -> FROM
    -> employee_information;
Empty set (0.00 sec)

mysql> INSERT INTO employee_information VALUES(101,'Akshat','Kumar','2020-12-31');
Query OK, 1 row affected (0.02 sec)

mysql> SELECT * FROM employee_information;
+-------------+------------+-----------+-----------------+
| employee_id | first_name | last_name | date_of_joining |
+-------------+------------+-----------+-----------------+
|         101 | Akshat     | Kumar     | 2020-12-31      |
+-------------+------------+-----------+-----------------+
1 row in set (0.01 sec)

mysql> INSERT INTO employee_information(employee_id,first_name,last_name,date_of_joining)VALUES(102,'Chetan','Sharma','2020-11-30');
Query OK, 1 row affected (0.02 sec)

mysql> SELECT * FROM employee_information;
+-------------+------------+-----------+-----------------+
| employee_id | first_name | last_name | date_of_joining |
+-------------+------------+-----------+-----------------+
|         101 | Akshat     | Kumar     | 2020-12-31      |
|         102 | Chetan     | Sharma    | 2020-11-30      |
+-------------+------------+-----------+-----------------+
2 rows in set (0.00 sec)

mysql> INSERT INTO employee_information (first_name,last_name)VALUES('Chetan','Sharma');
Query OK, 1 row affected (0.01 sec)

mysql> SELECT * FROM employee_information;
+-------------+------------+-----------+-----------------+
| employee_id | first_name | last_name | date_of_joining |
+-------------+------------+-----------+-----------------+
|         101 | Akshat     | Kumar     | 2020-12-31      |
|         102 | Chetan     | Sharma    | 2020-11-30      |
|        NULL | Chetan     | Sharma    | NULL            |
+-------------+------------+-----------+-----------------+
3 rows in set (0.00 sec)

mysql> INSERT INTO employee_information (first_name,last_name)VALUES('Bharat','Sharma');
Query OK, 1 row affected (0.01 sec)

mysql> INSERT INTO employee_information (first_name,employee_id)VALUES('Gaurav',104);
Query OK, 1 row affected (0.01 sec)

mysql> INSERT INTO employee_information VALUES(105,'Neha','Gupta','2020-12-31'),(106,'Varsha','Gupta','2020-12-31');
Query OK, 2 rows affected (0.02 sec)
Records: 2  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM employee_information;
+-------------+------------+-----------+-----------------+
| employee_id | first_name | last_name | date_of_joining |
+-------------+------------+-----------+-----------------+
|         101 | Akshat     | Kumar     | 2020-12-31      |
|         102 | Chetan     | Sharma    | 2020-11-30      |
|        NULL | Chetan     | Sharma    | NULL            |
|        NULL | Bharat     | Sharma    | NULL            |
|         104 | Gaurav     | NULL      | NULL            |
|         105 | Neha       | Gupta     | 2020-12-31      |
|         106 | Varsha     | Gupta     | 2020-12-31      |
+-------------+------------+-----------+-----------------+
7 rows in set (0.00 sec)

mysql> UPDATE employee_information SET date_of_joining='1111-11-1';
Query OK, 7 rows affected (0.01 sec)
Rows matched: 7  Changed: 7  Warnings: 0

mysql> SELECT * FROM employee_information;
+-------------+------------+-----------+-----------------+
| employee_id | first_name | last_name | date_of_joining |
+-------------+------------+-----------+-----------------+
|         101 | Akshat     | Kumar     | 1111-11-01      |
|         102 | Chetan     | Sharma    | 1111-11-01      |
|        NULL | Chetan     | Sharma    | 1111-11-01      |
|        NULL | Bharat     | Sharma    | 1111-11-01      |
|         104 | Gaurav     | NULL      | 1111-11-01      |
|         105 | Neha       | Gupta     | 1111-11-01      |
|         106 | Varsha     | Gupta     | 1111-11-01      |
+-------------+------------+-----------+-----------------+
7 rows in set (0.00 sec)

mysql> UPDATE employee_information SET date_of_joining='2020-08-25' WHERE first_name='Arvind';
Query OK, 0 rows affected (0.01 sec)
Rows matched: 0  Changed: 0  Warnings: 0

mysql> SELECT * FROM employee_information;
+-------------+------------+-----------+-----------------+
| employee_id | first_name | last_name | date_of_joining |
+-------------+------------+-----------+-----------------+
|         101 | Akshat     | Kumar     | 1111-11-01      |
|         102 | Chetan     | Sharma    | 1111-11-01      |
|        NULL | Chetan     | Sharma    | 1111-11-01      |
|        NULL | Bharat     | Sharma    | 1111-11-01      |
|         104 | Gaurav     | NULL      | 1111-11-01      |
|         105 | Neha       | Gupta     | 1111-11-01      |
|         106 | Varsha     | Gupta     | 1111-11-01      |
+-------------+------------+-----------+-----------------+
7 rows in set (0.00 sec)

mysql> UPDATE employee_information SET date_of_joining='2020-08-25' WHERE first_name='Akshat';
Query OK, 1 row affected (0.00 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> SELECT * FROM employee_information;
+-------------+------------+-----------+-----------------+
| employee_id | first_name | last_name | date_of_joining |
+-------------+------------+-----------+-----------------+
|         101 | Akshat     | Kumar     | 2020-08-25      |
|         102 | Chetan     | Sharma    | 1111-11-01      |
|        NULL | Chetan     | Sharma    | 1111-11-01      |
|        NULL | Bharat     | Sharma    | 1111-11-01      |
|         104 | Gaurav     | NULL      | 1111-11-01      |
|         105 | Neha       | Gupta     | 1111-11-01      |
|         106 | Varsha     | Gupta     | 1111-11-01      |
+-------------+------------+-----------+-----------------+
7 rows in set (0.00 sec)

mysql> UPDATE employee_information SET date_of_joining='2020-08-25' WHERE employee_id=100;
Query OK, 0 rows affected (0.00 sec)
Rows matched: 0  Changed: 0  Warnings: 0

mysql> UPDATE employee_information SET date_of_joining='2020-08-25' WHERE employee_id=106;
Query OK, 1 row affected (0.00 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> SELECT * FROM employee_information;
+-------------+------------+-----------+-----------------+
| employee_id | first_name | last_name | date_of_joining |
+-------------+------------+-----------+-----------------+
|         101 | Akshat     | Kumar     | 2020-08-25      |
|         102 | Chetan     | Sharma    | 1111-11-01      |
|        NULL | Chetan     | Sharma    | 1111-11-01      |
|        NULL | Bharat     | Sharma    | 1111-11-01      |
|         104 | Gaurav     | NULL      | 1111-11-01      |
|         105 | Neha       | Gupta     | 1111-11-01      |
|         106 | Varsha     | Gupta     | 2020-08-25      |
+-------------+------------+-----------+-----------------+
7 rows in set (0.00 sec)

mysql> UPDATE employee_information SET date_of_joining='2020-08-25' WHERE first_name='Neha' AND last_name='Kumar';
Query OK, 0 rows affected (0.01 sec)
Rows matched: 0  Changed: 0  Warnings: 0

mysql> UPDATE employee_information SET date_of_joining='2020-08-25' WHERE first_name='Neha' AND last_name='Gupta';
Query OK, 1 row affected (0.01 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> SELECT * FROM employee_information;
+-------------+------------+-----------+-----------------+
| employee_id | first_name | last_name | date_of_joining |
+-------------+------------+-----------+-----------------+
|         101 | Akshat     | Kumar     | 2020-08-25      |
|         102 | Chetan     | Sharma    | 1111-11-01      |
|        NULL | Chetan     | Sharma    | 1111-11-01      |
|        NULL | Bharat     | Sharma    | 1111-11-01      |
|         104 | Gaurav     | NULL      | 1111-11-01      |
|         105 | Neha       | Gupta     | 2020-08-25      |
|         106 | Varsha     | Gupta     | 2020-08-25      |
+-------------+------------+-----------+-----------------+
7 rows in set (0.00 sec)

mysql> UPDATE employee_information SET date_of_joining='2025-10-12',last_name='Verma' WHERE first_name='Akshat';
Query OK, 1 row affected (0.01 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> SELECT * FROM employee_information;
+-------------+------------+-----------+-----------------+
| employee_id | first_name | last_name | date_of_joining |
+-------------+------------+-----------+-----------------+
|         101 | Akshat     | Verma     | 2025-10-12      |
|         102 | Chetan     | Sharma    | 1111-11-01      |
|        NULL | Chetan     | Sharma    | 1111-11-01      |
|        NULL | Bharat     | Sharma    | 1111-11-01      |
|         104 | Gaurav     | NULL      | 1111-11-01      |
|         105 | Neha       | Gupta     | 2020-08-25      |
|         106 | Varsha     | Gupta     | 2020-08-25      |
+-------------+------------+-----------+-----------------+
7 rows in set (0.00 sec)

mysql> DELETE FROM employee_information;
Query OK, 7 rows affected (0.02 sec)

mysql> SELECT * FROM employee_information;
Empty set (0.01 sec)

mysql> DROP TABLE employee_information;
Query OK, 0 rows affected (0.07 sec)

mysql> SELECT * FROM employee_information;
ERROR 1146 (42S02): Table 'codg_jfs_050.employee_information' doesn't exist
mysql>