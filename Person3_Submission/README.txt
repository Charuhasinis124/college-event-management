PERSON 3 SUBMISSION - REGISTRATION, PAYMENT AND FEEDBACK
College Event Management System (DBMS mini project)

WHAT IS IN THIS FOLDER
----------------------
sql/college_event_db_oracle_FULL_with_person3.sql
    READY-TO-RUN FULL DATABASE for Oracle 23ai: Person 1 and Person 2's
    master file (college_event_db_oracle_merged.sql) with my section already
    added at the end. Run this one file on an empty schema and everything
    (all 8 tables, all data, procedure, reports) is created. It is uploaded
    as a SEPARATE file so nothing in the team's master is overwritten.

sql/person3_section.sql
    Sample data (Registration 20 rows, Payment 16, Feedback 15), the stored
    procedure register_student, report queries R1-R6 and the test cases
    (commented out). The three tables themselves are already created in
    Section C of the master script, so this file has no CREATE TABLE.

menu/   (9 files - keep them together in ONE folder)
    menu.sql plus s_*.sql screens. A text menu for registration, payment,
    feedback, student view and reports.

docs/Test_Case_Document_Registration_Module.docx
    14 test cases with inputs, expected and actual results, plus screenshots.

docs/Person3_Report_Section.docx
    Ready-made section for the final report (tables, procedure, reports,
    screens, testing, normalization, improvements) with screenshots.

screenshots/
    tests/    the 14 test runs
    reports/  reports R1 to R4
    menu/     the menu demo
    tables/   DESCRIBE of the three tables

HOW TO ADD MY SECTION TO THE MASTER FILE
-----------------------------------------
1. Open college_event_db_oracle_merged.sql (master).
2. Paste the whole content of sql/person3_section.sql AFTER Person 2's
   data and queries, at the end of the file.
3. Run the master on an empty schema. It drops and recreates every table
   first, so the identity ids start at 1. My Payment rows use reg_id
   values 1 to 20, which only works because of that.
4. Check the counts: Registration 20, Payment 16, Feedback 15.

HOW TO RUN THE MENU
-------------------
1. Load the database first (master or 11g script, then person3_section.sql).
2. In SQL*Plus, log in and run:
       @"<full path>\menu\menu.sql"
   All nine menu files must be in the same folder.
3. Type a number and press Enter. At "Press Enter to return to the menu..."
   press Enter. Choose 0 to leave.
4. The menu saves its changes. Reload the scripts afterwards to get back to
   the clean 20 / 16 / 15 rows.
5. Nesting is limited to 20 levels by SQL*Plus. After about 18 actions,
   leave and run menu.sql again.

TESTED ON
---------
Oracle Database 11g Express Edition 11.2.0.2.0, SQL*Plus, using the 11g
script (college_event_db_oracle11g.sql). Please run once on the 23ai master
after merging and report any error.

FOR THE FINAL REPORT
--------------------
Use docs/Person3_Report_Section.docx and the screenshots folder.
Possible improvements to mention: UNIQUE (student_id, event_id) on Feedback
(needs Person 1 to add it to the Feedback table), locking for the last-seat
case, and a graphical front end.
