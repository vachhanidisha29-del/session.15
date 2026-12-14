-- Q1
CREATE DATABASE gym_membership_db;
USE hrdb;
CREATE TABLE members (
member_id INT PRIMARY KEY,
member_name VARCHAR(50),
joined_on DATE,
plan_months INT,
last_visit DATE
);

INSERT INTO members
(member_id, member_name, joined_on, plan_months, last_visit)
VALUES
(1, 'Aarav Shah', '2025-06-15', 12, '2026-11-10'),
(2, 'Priya Patel', '2025-12-01', 12, '2026-11-12'),
(3, 'Rahul Mehta', '2026-06-01', 6, '2026-11-05'),
(4, 'Neha Joshi', '2026-09-15', 3, '2026-11-08'),
(5, 'Karan Desai', '2026-10-01', 3, '2026-11-14'),
(6, 'Riya Shah', '2026-05-20', 6, '2026-10-25'),
(7, 'Dev Patel', '2025-09-10', 12, '2026-10-18'),
(8, 'Anaya Mehta', '2026-08-01', 6, '2026-11-01'),
(9, 'Vivek Shah', '2026-07-15', 3, '2026-10-30'),
(10, 'Mira Joshi', '2026-10-15', 1, '2026-11-15'),
(11, 'Arjun Patel', '2025-12-15', 12, '2026-09-20'),
(12, 'Diya Mehta', '2026-09-01', 3, '2026-11-09'),
(13, 'Sahil Shah', '2026-03-01', 6, '2026-10-12'),
(14, 'Tina Patel', '2026-04-15', 12, '2026-11-03'),
(15, 'Om Desai', '2026-06-15', 6, '2026-10-22');

-- Q2
SELECT
member_name,

YEAR(joined_on) AS join_year,

MONTH(joined_on) AS join_month,

DAY(joined_on) AS join_day,

NOW() AS checked_at,

DATE(NOW()) AS today_only

FROM members;

-- Q3
SELECT
member_id,
member_name,
joined_on,
plan_months,

DATE_ADD(
joined_on,
INTERVAL plan_months MONTH
) AS expiry_date,

DATE_SUB(
DATE_ADD(joined_on, INTERVAL plan_months MONTH),
INTERVAL 7 DAY
) AS reminder_date

FROM members;

-- Q4
SELECT
member_id,
member_name,

DATE_ADD(
joined_on,
INTERVAL plan_months MONTH
) AS expiry_date,

DATEDIFF(
DATE_ADD(joined_on, INTERVAL plan_months MONTH),
'2026-11-30'
) AS days_left

FROM members
WHERE DATE_ADD(
joined_on,
INTERVAL plan_months MONTH
) BETWEEN '2026-12-01' AND '2026-12-30'

ORDER BY expiry_date;

