# College Event Management System
DBMS Mini Project | Oracle 23ai 

A database for managing college events: clubs organise events at venues, students register and pay, and attendees give feedback.

## Team
- Ananya K N: Department, Student, Club (ER design, schema, normalization)
- Charuhasini: Venue, Event
- Aishwarya Lakshmi: Registration, Payment, Feedback (register_student procedure, reports, tests)

## Tables (8)
Department, Student, Club, Venue, Event, Registration, Payment, Feedback

## Features
- Normalized to 3NF with PK, FK, UNIQUE, CHECK and NOT NULL constraints
- A venue cannot be booked twice at the same date and time
- A student cannot register twice for the same event
- register_student procedure blocks registration when a venue is full
- Reports: registrations, revenue, ratings and top events

## Repository
- sql/college_event_db_oracle.sql: master script, builds all tables and data
- docs/: ER diagram and schema diagram
- screenshots/, Person2_Submission/, Person3_Submission/: each member's outputs

## How to run
1. Start Oracle 23ai (Docker image or local install).
2. Connect: sqlplus <user>@localhost:1521/FREEPDB1
3. Run: @sql/college_event_db_oracle.sql
