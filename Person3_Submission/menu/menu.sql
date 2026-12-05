SET VERIFY OFF
SET FEEDBACK ON
SET SERVEROUTPUT ON
SET LINESIZE 150
SET PAGESIZE 50
COLUMN title FORMAT A25
COLUMN name FORMAT A20
COLUMN script NEW_VALUE script NOPRINT
COLUMN nxt NEW_VALUE nxt NOPRINT
PROMPT
PROMPT ==================================================
PROMPT   COLLEGE EVENT MANAGEMENT : REGISTRATION MODULE
PROMPT ==================================================
PROMPT   1. Register a student for an event
PROMPT   2. Make a payment for a registration
PROMPT   3. Give feedback for an event
PROMPT   4. View a student's registrations and payments
PROMPT   5. Reports (registrations, revenue, ratings, top 3)
PROMPT   0. Exit
PROMPT ==================================================
ACCEPT choice CHAR PROMPT 'Enter your choice: '
SET FEEDBACK OFF
SELECT CASE '&choice' WHEN '1' THEN 's_register.sql' WHEN '2' THEN 's_payment.sql' WHEN '3' THEN 's_feedback.sql' WHEN '4' THEN 's_myregs.sql' WHEN '5' THEN 's_reports.sql' WHEN '0' THEN 's_stop.sql' ELSE 's_invalid.sql' END AS script, CASE '&choice' WHEN '0' THEN 's_blank.sql' ELSE 'menu.sql' END AS nxt FROM dual;
SET FEEDBACK ON
@@&script
@@&nxt
