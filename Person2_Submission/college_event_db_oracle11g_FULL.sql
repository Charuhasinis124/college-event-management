-- =====================================================
-- College Event Management System  |  DBMS Mini Project
-- ORACLE 11g-compatible version  |  Run: @college_event_db_oracle.sql
-- Section A = Person 1 | B = Person 2 | C = Person 3
-- Note: Oracle has no ON DELETE RESTRICT keyword. Not writing
-- any ON DELETE clause gives the same behaviour (delete blocked).
-- =====================================================

SET LINESIZE 200
SET PAGESIZE 50

SET SQLBLANKLINES ON

-- Drop old tables and sequences if they exist (works on Oracle 11g)
BEGIN
  FOR t IN (SELECT table_name FROM user_tables WHERE table_name IN ('DEPARTMENT','STUDENT','CLUB','VENUE','EVENT','REGISTRATION','PAYMENT','FEEDBACK')) LOOP
    EXECUTE IMMEDIATE 'DROP TABLE ' || t.table_name || ' CASCADE CONSTRAINTS';
  END LOOP;
  FOR q IN (SELECT sequence_name FROM user_sequences WHERE sequence_name IN ('SEQ_DEPARTMENT','SEQ_STUDENT','SEQ_CLUB','SEQ_VENUE','SEQ_EVENT','SEQ_REGISTRATION','SEQ_PAYMENT','SEQ_FEEDBACK')) LOOP
    EXECUTE IMMEDIATE 'DROP SEQUENCE ' || q.sequence_name;
  END LOOP;
END;
/


-- =====================================================
-- SECTION A: PERSON 1 TABLES (Department, Student, Club)
-- =====================================================

CREATE TABLE Department (
    dept_id    NUMBER PRIMARY KEY,
    dept_name  VARCHAR2(100) NOT NULL UNIQUE,
    hod_name   VARCHAR2(100) NOT NULL
);

CREATE TABLE Student (
    student_id NUMBER PRIMARY KEY,
    name       VARCHAR2(100) NOT NULL,
    email      VARCHAR2(100) NOT NULL UNIQUE,
    phone      VARCHAR2(15),
    year       NUMBER(1) NOT NULL CHECK (year BETWEEN 1 AND 4),
    dept_id    NUMBER NOT NULL,
    CONSTRAINT fk_student_dept FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

CREATE TABLE Club (
    club_id             NUMBER PRIMARY KEY,
    club_name           VARCHAR2(100) NOT NULL UNIQUE,
    faculty_coordinator VARCHAR2(100) NOT NULL,
    dept_id             NUMBER NOT NULL,
    CONSTRAINT fk_club_dept FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

-- =====================================================
-- SECTION B: PERSON 2 TABLES (Venue, Event)
-- start_time is stored as text 'HH:MM' (e.g. '10:30')
-- =====================================================

CREATE TABLE Venue (
    venue_id   NUMBER PRIMARY KEY,
    venue_name VARCHAR2(100) NOT NULL UNIQUE,
    capacity   NUMBER NOT NULL CHECK (capacity > 0),
    location   VARCHAR2(100) NOT NULL
);

CREATE TABLE Event (
    event_id   NUMBER PRIMARY KEY,
    title      VARCHAR2(150) NOT NULL,
    category   VARCHAR2(30) NOT NULL
               CHECK (category IN ('Technical','Cultural','Sports','Workshop','Seminar','Social')),
    event_date DATE NOT NULL,
    start_time VARCHAR2(5) NOT NULL,
    fee        NUMBER(8,2) DEFAULT 0 NOT NULL CHECK (fee >= 0),
    club_id    NUMBER NOT NULL,
    venue_id   NUMBER NOT NULL,
    CONSTRAINT fk_event_club  FOREIGN KEY (club_id)  REFERENCES Club(club_id),
    CONSTRAINT fk_event_venue FOREIGN KEY (venue_id) REFERENCES Venue(venue_id),
    CONSTRAINT uq_event_slot UNIQUE (venue_id, event_date, start_time)
);

-- =====================================================
-- SECTION C: PERSON 3 TABLES (Registration, Payment, Feedback)
-- =====================================================

CREATE TABLE Registration (
    reg_id     NUMBER PRIMARY KEY,
    student_id NUMBER NOT NULL,
    event_id   NUMBER NOT NULL,
    reg_date   DATE DEFAULT SYSDATE NOT NULL,
    status     VARCHAR2(20) DEFAULT 'Registered' NOT NULL
               CHECK (status IN ('Registered','Cancelled','Attended')),
    CONSTRAINT fk_reg_student FOREIGN KEY (student_id) REFERENCES Student(student_id),
    CONSTRAINT fk_reg_event   FOREIGN KEY (event_id)   REFERENCES Event(event_id),
    CONSTRAINT uq_reg UNIQUE (student_id, event_id)
);

CREATE TABLE Payment (
    payment_id NUMBER PRIMARY KEY,
    reg_id     NUMBER NOT NULL UNIQUE,
    amount     NUMBER(8,2) NOT NULL CHECK (amount >= 0),
    pay_mode   VARCHAR2(20) NOT NULL CHECK (pay_mode IN ('UPI','Card','Cash','NetBanking')),
    pay_date   DATE NOT NULL,
    pay_status VARCHAR2(20) DEFAULT 'Pending' NOT NULL
               CHECK (pay_status IN ('Pending','Paid','Failed','Refunded')),
    CONSTRAINT fk_pay_reg FOREIGN KEY (reg_id) REFERENCES Registration(reg_id)
);

CREATE TABLE Feedback (
    feedback_id NUMBER PRIMARY KEY,
    event_id    NUMBER NOT NULL,
    student_id  NUMBER NOT NULL,
    rating      NUMBER(1) NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comments    VARCHAR2(255),
    CONSTRAINT fk_fb_event   FOREIGN KEY (event_id)   REFERENCES Event(event_id),
    CONSTRAINT fk_fb_student FOREIGN KEY (student_id) REFERENCES Student(student_id)
);

-- =====================================================
-- AUTO ID: sequences + triggers (replaces IDENTITY columns for Oracle 11g)
-- =====================================================
CREATE SEQUENCE seq_department START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_student START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_club START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_venue START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_event START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_registration START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_payment START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_feedback START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE OR REPLACE TRIGGER trg_department_id
BEFORE INSERT ON Department FOR EACH ROW
BEGIN
  IF :NEW.dept_id IS NULL THEN
    SELECT seq_department.NEXTVAL INTO :NEW.dept_id FROM dual;
  END IF;
END;
/
CREATE OR REPLACE TRIGGER trg_student_id
BEFORE INSERT ON Student FOR EACH ROW
BEGIN
  IF :NEW.student_id IS NULL THEN
    SELECT seq_student.NEXTVAL INTO :NEW.student_id FROM dual;
  END IF;
END;
/
CREATE OR REPLACE TRIGGER trg_club_id
BEFORE INSERT ON Club FOR EACH ROW
BEGIN
  IF :NEW.club_id IS NULL THEN
    SELECT seq_club.NEXTVAL INTO :NEW.club_id FROM dual;
  END IF;
END;
/
CREATE OR REPLACE TRIGGER trg_venue_id
BEFORE INSERT ON Venue FOR EACH ROW
BEGIN
  IF :NEW.venue_id IS NULL THEN
    SELECT seq_venue.NEXTVAL INTO :NEW.venue_id FROM dual;
  END IF;
END;
/
CREATE OR REPLACE TRIGGER trg_event_id
BEFORE INSERT ON Event FOR EACH ROW
BEGIN
  IF :NEW.event_id IS NULL THEN
    SELECT seq_event.NEXTVAL INTO :NEW.event_id FROM dual;
  END IF;
END;
/
CREATE OR REPLACE TRIGGER trg_registration_id
BEFORE INSERT ON Registration FOR EACH ROW
BEGIN
  IF :NEW.reg_id IS NULL THEN
    SELECT seq_registration.NEXTVAL INTO :NEW.reg_id FROM dual;
  END IF;
END;
/
CREATE OR REPLACE TRIGGER trg_payment_id
BEFORE INSERT ON Payment FOR EACH ROW
BEGIN
  IF :NEW.payment_id IS NULL THEN
    SELECT seq_payment.NEXTVAL INTO :NEW.payment_id FROM dual;
  END IF;
END;
/
CREATE OR REPLACE TRIGGER trg_feedback_id
BEFORE INSERT ON Feedback FOR EACH ROW
BEGIN
  IF :NEW.feedback_id IS NULL THEN
    SELECT seq_feedback.NEXTVAL INTO :NEW.feedback_id FROM dual;
  END IF;
END;
/

-- =====================================================
-- PERSON 1 SAMPLE DATA
-- =====================================================

INSERT INTO Department (dept_name, hod_name) VALUES ('Computer Science and Engineering', 'Dr. Suresh Rao');
INSERT INTO Department (dept_name, hod_name) VALUES ('Information Science and Engineering', 'Dr. Meena Kulkarni');
INSERT INTO Department (dept_name, hod_name) VALUES ('Electronics and Communication Engineering', 'Dr. Ramesh Gowda');
INSERT INTO Department (dept_name, hod_name) VALUES ('Electrical and Electronics Engineering', 'Dr. Lakshmi Prasad');
INSERT INTO Department (dept_name, hod_name) VALUES ('Mechanical Engineering', 'Dr. Anil Shetty');
INSERT INTO Department (dept_name, hod_name) VALUES ('Civil Engineering', 'Dr. Kavitha Nair');
INSERT INTO Department (dept_name, hod_name) VALUES ('Artificial Intelligence and Machine Learning', 'Dr. Vikram Hegde');
INSERT INTO Department (dept_name, hod_name) VALUES ('Data Science', 'Dr. Sunitha Bhat');
INSERT INTO Department (dept_name, hod_name) VALUES ('Biotechnology', 'Dr. Prakash Iyer');
INSERT INTO Department (dept_name, hod_name) VALUES ('Chemical Engineering', 'Dr. Geetha Murthy');

INSERT INTO Student (name, email, phone, year, dept_id) VALUES ('Aarav Sharma',   'aarav.sharma@cit.edu.in',   '9876500001', 1, 1);
INSERT INTO Student (name, email, phone, year, dept_id) VALUES ('Diya Nair',      'diya.nair@cit.edu.in',      '9876500002', 2, 1);
INSERT INTO Student (name, email, phone, year, dept_id) VALUES ('Rohan Gowda',    'rohan.gowda@cit.edu.in',    '9876500003', 3, 2);
INSERT INTO Student (name, email, phone, year, dept_id) VALUES ('Sneha Reddy',    'sneha.reddy@cit.edu.in',    '9876500004', 4, 2);
INSERT INTO Student (name, email, phone, year, dept_id) VALUES ('Karthik Bhat',   'karthik.bhat@cit.edu.in',   '9876500005', 1, 3);
INSERT INTO Student (name, email, phone, year, dept_id) VALUES ('Priya Hegde',    'priya.hegde@cit.edu.in',    '9876500006', 2, 3);
INSERT INTO Student (name, email, phone, year, dept_id) VALUES ('Vivek Shetty',   'vivek.shetty@cit.edu.in',   '9876500007', 3, 4);
INSERT INTO Student (name, email, phone, year, dept_id) VALUES ('Meghana Rao',    'meghana.rao@cit.edu.in',    '9876500008', 1, 7);
INSERT INTO Student (name, email, phone, year, dept_id) VALUES ('Arjun Kulkarni', 'arjun.kulkarni@cit.edu.in', '9876500009', 2, 7);
INSERT INTO Student (name, email, phone, year, dept_id) VALUES ('Ishita Iyer',    'ishita.iyer@cit.edu.in',    '9876500010', 3, 8);
INSERT INTO Student (name, email, phone, year, dept_id) VALUES ('Nikhil Murthy',  'nikhil.murthy@cit.edu.in',  '9876500011', 4, 5);
INSERT INTO Student (name, email, phone, year, dept_id) VALUES ('Ananth Prasad',  'ananth.prasad@cit.edu.in',  '9876500012', 1, 6);

INSERT INTO Club (club_name, faculty_coordinator, dept_id) VALUES ('Coding Club', 'Prof. Harish K', 1);
INSERT INTO Club (club_name, faculty_coordinator, dept_id) VALUES ('Robotics Club', 'Prof. Deepa S', 3);
INSERT INTO Club (club_name, faculty_coordinator, dept_id) VALUES ('Cultural Club', 'Prof. Anitha R', 2);
INSERT INTO Club (club_name, faculty_coordinator, dept_id) VALUES ('Photography Club', 'Prof. Manjunath B', 6);
INSERT INTO Club (club_name, faculty_coordinator, dept_id) VALUES ('Music Club', 'Prof. Sandhya P', 4);
INSERT INTO Club (club_name, faculty_coordinator, dept_id) VALUES ('Drama Club', 'Prof. Rajesh N', 2);
INSERT INTO Club (club_name, faculty_coordinator, dept_id) VALUES ('Entrepreneurship Cell', 'Prof. Shilpa M', 5);
INSERT INTO Club (club_name, faculty_coordinator, dept_id) VALUES ('Sports Club', 'Prof. Mahesh G', 5);
INSERT INTO Club (club_name, faculty_coordinator, dept_id) VALUES ('AI Innovators Club', 'Prof. Naveen T', 7);
INSERT INTO Club (club_name, faculty_coordinator, dept_id) VALUES ('Literary Club', 'Prof. Pooja V', 8);

COMMIT;

-- =====================================================
-- PERSON 2 SAMPLE DATA (Venue, Event)
-- =====================================================
-- ---------- VENUE (10 rows) ----------
INSERT INTO Venue (venue_name, capacity, location) VALUES ('Main Auditorium',         1200, 'Admin Block');
INSERT INTO Venue (venue_name, capacity, location) VALUES ('Seminar Hall A',           150, 'CS Block');
INSERT INTO Venue (venue_name, capacity, location) VALUES ('Open Air Theatre',         800, 'Central Campus');
INSERT INTO Venue (venue_name, capacity, location) VALUES ('Indoor Stadium',           600, 'Sports Complex');
INSERT INTO Venue (venue_name, capacity, location) VALUES ('Computer Lab 1',            60, 'CS Block');
INSERT INTO Venue (venue_name, capacity, location) VALUES ('Library Conference Room',   80, 'Library Building');
INSERT INTO Venue (venue_name, capacity, location) VALUES ('Mini Auditorium',          300, 'ECE Block');
INSERT INTO Venue (venue_name, capacity, location) VALUES ('Football Ground',         1000, 'Sports Complex');
INSERT INTO Venue (venue_name, capacity, location) VALUES ('Seminar Hall B',           120, 'Mechanical Block');
INSERT INTO Venue (venue_name, capacity, location) VALUES ('Cafeteria Lawn',           400, 'Near Canteen');

-- ---------- EVENT (10 rows) ----------
-- Columns: title, category, event_date, start_time, fee, club name, venue name
INSERT INTO Event (title, category, event_date, start_time, fee, club_id, venue_id)
SELECT 'Hackathon 2026', 'Technical', DATE '2026-12-01', '09:00', 200, c.club_id, v.venue_id
FROM Club c, Venue v WHERE c.club_name = 'Coding Club' AND v.venue_name = 'Computer Lab 1';

INSERT INTO Event (title, category, event_date, start_time, fee, club_id, venue_id)
SELECT 'Annual Cultural Fest', 'Cultural', DATE '2026-12-04', '17:00', 100, c.club_id, v.venue_id
FROM Club c, Venue v WHERE c.club_name = 'Cultural Club' AND v.venue_name = 'Main Auditorium';

INSERT INTO Event (title, category, event_date, start_time, fee, club_id, venue_id)
SELECT 'Inter-Dept Cricket', 'Sports', DATE '2026-12-02', '08:00', 50, c.club_id, v.venue_id
FROM Club c, Venue v WHERE c.club_name = 'Sports Club' AND v.venue_name = 'Football Ground';

INSERT INTO Event (title, category, event_date, start_time, fee, club_id, venue_id)
SELECT 'Robo Wars', 'Technical', DATE '2026-12-05', '10:00', 150, c.club_id, v.venue_id
FROM Club c, Venue v WHERE c.club_name = 'Robotics Club' AND v.venue_name = 'Indoor Stadium';

INSERT INTO Event (title, category, event_date, start_time, fee, club_id, venue_id)
SELECT 'Debate Championship', 'Cultural', DATE '2026-12-03', '11:00', 0, c.club_id, v.venue_id
FROM Club c, Venue v WHERE c.club_name = 'Literary Club' AND v.venue_name = 'Mini Auditorium';

INSERT INTO Event (title, category, event_date, start_time, fee, club_id, venue_id)
SELECT 'Python Workshop', 'Workshop', DATE '2026-12-01', '14:00', 100, c.club_id, v.venue_id
FROM Club c, Venue v WHERE c.club_name = 'Coding Club' AND v.venue_name = 'Seminar Hall A';

INSERT INTO Event (title, category, event_date, start_time, fee, club_id, venue_id)
SELECT 'Open Mic Night', 'Social', DATE '2026-12-05', '18:00', 0, c.club_id, v.venue_id
FROM Club c, Venue v WHERE c.club_name = 'Music Club' AND v.venue_name = 'Open Air Theatre';

INSERT INTO Event (title, category, event_date, start_time, fee, club_id, venue_id)
SELECT 'Basketball Tournament', 'Sports', DATE '2026-12-02', '09:30', 75, c.club_id, v.venue_id
FROM Club c, Venue v WHERE c.club_name = 'Sports Club' AND v.venue_name = 'Indoor Stadium';

INSERT INTO Event (title, category, event_date, start_time, fee, club_id, venue_id)
SELECT 'AI Seminar', 'Seminar', DATE '2026-12-17', '15:00', 0, c.club_id, v.venue_id
FROM Club c, Venue v WHERE c.club_name = 'AI Innovators Club' AND v.venue_name = 'Seminar Hall B';

INSERT INTO Event (title, category, event_date, start_time, fee, club_id, venue_id)
SELECT 'Startup Pitch Night', 'Seminar', DATE '2026-12-19', '13:00', 0, c.club_id, v.venue_id
FROM Club c, Venue v WHERE c.club_name = 'Entrepreneurship Cell' AND v.venue_name = 'Library Conference Room';

COMMIT;



-- =====================================================
-- PERSON 1 QUERIES
-- =====================================================

COLUMN dept_name FORMAT A45
COLUMN name FORMAT A20
COLUMN club_name FORMAT A25
COLUMN faculty_coordinator FORMAT A22

-- Q1: Students by department
SELECT d.dept_name, s.student_id, s.name, s.year
FROM Student s
JOIN Department d ON s.dept_id = d.dept_id
ORDER BY d.dept_name, s.name;

-- Q2: Clubs by department
SELECT d.dept_name, c.club_name, c.faculty_coordinator
FROM Club c
JOIN Department d ON c.dept_id = d.dept_id
ORDER BY d.dept_name, c.club_name;

-- Q3: Students per year (GROUP BY)
SELECT year, COUNT(*) AS total_students
FROM Student
GROUP BY year
ORDER BY year;

-- Bonus: Students per department
SELECT d.dept_name, COUNT(s.student_id) AS total_students
FROM Department d
LEFT JOIN Student s ON d.dept_id = s.dept_id
GROUP BY d.dept_id, d.dept_name
ORDER BY total_students DESC;

-- =====================================================
-- PERSON 2 QUERIES
-- =====================================================
COLUMN venue_name FORMAT A25
COLUMN title FORMAT A25
COLUMN category FORMAT A12
COLUMN location FORMAT A18

-- Q0: Check the data
SELECT * FROM Venue;
SELECT * FROM Event;

-- Q1: Events with club and venue (3-table join)
SELECT e.event_id, e.title, e.category,
       TO_CHAR(e.event_date, 'DD-Mon-YYYY') AS event_day,
       e.start_time, c.club_name, v.venue_name
FROM Event e
JOIN Club  c ON e.club_id  = c.club_id
JOIN Venue v ON e.venue_id = v.venue_id
ORDER BY e.event_date, e.start_time;

-- Q2: Events held at a particular venue
SELECT e.title, TO_CHAR(e.event_date, 'DD-Mon-YYYY') AS event_day, e.start_time
FROM Event e
JOIN Venue v ON e.venue_id = v.venue_id
WHERE v.venue_name = 'Indoor Stadium'
ORDER BY e.event_date;

-- Q3: Venue utilisation (events per venue, includes unused venues)
SELECT v.venue_name, v.capacity, COUNT(e.event_id) AS total_events
FROM Venue v
LEFT JOIN Event e ON v.venue_id = e.venue_id
GROUP BY v.venue_id, v.venue_name, v.capacity
ORDER BY total_events DESC, v.venue_name;

-- Q4: Next 5 upcoming events
SELECT * FROM (
    SELECT e.title, TO_CHAR(e.event_date, 'DD-Mon-YYYY') AS event_day, e.start_time, v.venue_name
    FROM Event e
    JOIN Venue v ON e.venue_id = v.venue_id
    WHERE e.event_date >= TRUNC(SYSDATE)
    ORDER BY e.event_date, e.start_time
) WHERE ROWNUM <= 5;

-- Q5: Events and fees by category (GROUP BY)
SELECT category, COUNT(*) AS total_events,
       SUM(fee) AS total_fee, ROUND(AVG(fee), 2) AS avg_fee
FROM Event
GROUP BY category
ORDER BY total_events DESC;

-- Q6: Events organised per club (includes clubs with no events)
SELECT c.club_name, COUNT(e.event_id) AS events_organised
FROM Club c
LEFT JOIN Event e ON c.club_id = e.club_id
GROUP BY c.club_id, c.club_name
ORDER BY events_organised DESC, c.club_name;

-- Q7: Free vs paid events
SELECT CASE WHEN fee = 0 THEN 'Free' ELSE 'Paid' END AS event_type,
       COUNT(*) AS total_events
FROM Event
GROUP BY CASE WHEN fee = 0 THEN 'Free' ELSE 'Paid' END;

-- =====================================================
-- CONSTRAINT DEMOS (run one at a time; each should FAIL)
-- =====================================================
-- 1) Venue clash -> ORA-00001 unique constraint (UQ_EVENT_SLOT) violated
-- INSERT INTO Event (title, category, event_date, start_time, fee, club_id, venue_id)
-- VALUES ('Clash Event', 'Technical', DATE '2026-12-01', '09:00', 0, 1, 5);
--
-- 2) Club that does not exist -> ORA-02291 parent key not found
-- INSERT INTO Event (title, category, event_date, start_time, fee, club_id, venue_id)
-- VALUES ('Ghost Event', 'Technical', DATE '2026-12-30', '10:00', 0, 99, 1);
--
-- 3) Negative capacity -> ORA-02290 check constraint violated
-- INSERT INTO Venue (venue_name, capacity, location) VALUES ('Test Hall', -5, 'Nowhere');
--
-- 4) Deleting a venue that has events -> ORA-02292 child record found
-- DELETE FROM Venue WHERE venue_name = 'Indoor Stadium';

-- =====================================================
-- PERSON 3 SECTION (Registration, Payment, Feedback)
-- ORACLE 23ai. Paste this AFTER Person 2's data/queries in the master file.
-- The tables themselves are already created in Section C of the master DDL.
--
-- NOTE: Payment uses literal reg_id values 1..20. This is safe because the
-- master script drops and recreates all tables, so identity ids always start
-- at 1 and follow the insertion order of the Registration rows below.
-- Event ids 1..10: 1 Hackathon, 2 Cultural Fest, 3 Cricket, 4 Robo Wars,
-- 5 Debate, 6 Python Workshop, 7 Open Mic, 8 Basketball, 9 AI Seminar,
-- 10 Startup Pitch. Student ids 1..12.
-- =====================================================

-- =====================================================
-- PERSON 3 SAMPLE DATA
-- =====================================================

-- ---------- REGISTRATION (20 rows) ----------
-- reg_id = order of insertion (1..20)
INSERT INTO Registration (student_id, event_id, reg_date, status) VALUES (1, 1,  DATE '2026-11-20', 'Attended');
INSERT INTO Registration (student_id, event_id, reg_date, status) VALUES (2, 1,  DATE '2026-11-21', 'Attended');
INSERT INTO Registration (student_id, event_id, reg_date, status) VALUES (3, 1,  DATE '2026-11-21', 'Attended');
INSERT INTO Registration (student_id, event_id, reg_date, status) VALUES (5, 1,  DATE '2026-11-22', 'Cancelled');
INSERT INTO Registration (student_id, event_id, reg_date, status) VALUES (1, 2,  DATE '2026-11-23', 'Attended');
INSERT INTO Registration (student_id, event_id, reg_date, status) VALUES (4, 2,  DATE '2026-11-23', 'Attended');
INSERT INTO Registration (student_id, event_id, reg_date, status) VALUES (6, 2,  DATE '2026-11-24', 'Attended');
INSERT INTO Registration (student_id, event_id, reg_date, status) VALUES (8, 2,  DATE '2026-11-24', 'Registered');
INSERT INTO Registration (student_id, event_id, reg_date, status) VALUES (7, 3,  DATE '2026-11-25', 'Attended');
INSERT INTO Registration (student_id, event_id, reg_date, status) VALUES (9, 3,  DATE '2026-11-25', 'Attended');
INSERT INTO Registration (student_id, event_id, reg_date, status) VALUES (11, 3, DATE '2026-11-26', 'Attended');
INSERT INTO Registration (student_id, event_id, reg_date, status) VALUES (5, 4,  DATE '2026-11-26', 'Attended');
INSERT INTO Registration (student_id, event_id, reg_date, status) VALUES (6, 4,  DATE '2026-11-27', 'Registered');
INSERT INTO Registration (student_id, event_id, reg_date, status) VALUES (2, 6,  DATE '2026-11-27', 'Attended');
INSERT INTO Registration (student_id, event_id, reg_date, status) VALUES (8, 6,  DATE '2026-11-28', 'Attended');
INSERT INTO Registration (student_id, event_id, reg_date, status) VALUES (11, 8, DATE '2026-11-28', 'Attended');
INSERT INTO Registration (student_id, event_id, reg_date, status) VALUES (3, 5,  DATE '2026-11-29', 'Attended');
INSERT INTO Registration (student_id, event_id, reg_date, status) VALUES (10, 7, DATE '2026-11-29', 'Attended');
INSERT INTO Registration (student_id, event_id, reg_date, status) VALUES (12, 9, DATE '2026-11-30', 'Registered');
INSERT INTO Registration (student_id, event_id, reg_date, status) VALUES (4, 10, DATE '2026-11-30', 'Registered');

-- ---------- PAYMENT (16 rows, only for paid events, amount = event fee) ----------
INSERT INTO Payment (reg_id, amount, pay_mode, pay_date, pay_status) VALUES (1,  200, 'UPI',        DATE '2026-11-20', 'Paid');
INSERT INTO Payment (reg_id, amount, pay_mode, pay_date, pay_status) VALUES (2,  200, 'Card',       DATE '2026-11-21', 'Paid');
INSERT INTO Payment (reg_id, amount, pay_mode, pay_date, pay_status) VALUES (3,  200, 'UPI',        DATE '2026-11-21', 'Pending');
INSERT INTO Payment (reg_id, amount, pay_mode, pay_date, pay_status) VALUES (4,  200, 'UPI',        DATE '2026-11-22', 'Refunded');
INSERT INTO Payment (reg_id, amount, pay_mode, pay_date, pay_status) VALUES (5,  100, 'Cash',       DATE '2026-11-23', 'Paid');
INSERT INTO Payment (reg_id, amount, pay_mode, pay_date, pay_status) VALUES (6,  100, 'UPI',        DATE '2026-11-23', 'Paid');
INSERT INTO Payment (reg_id, amount, pay_mode, pay_date, pay_status) VALUES (7,  100, 'NetBanking', DATE '2026-11-24', 'Paid');
INSERT INTO Payment (reg_id, amount, pay_mode, pay_date, pay_status) VALUES (8,  100, 'Card',       DATE '2026-11-24', 'Failed');
INSERT INTO Payment (reg_id, amount, pay_mode, pay_date, pay_status) VALUES (9,   50, 'Cash',       DATE '2026-11-25', 'Paid');
INSERT INTO Payment (reg_id, amount, pay_mode, pay_date, pay_status) VALUES (10,  50, 'UPI',        DATE '2026-11-25', 'Paid');
INSERT INTO Payment (reg_id, amount, pay_mode, pay_date, pay_status) VALUES (11,  50, 'UPI',        DATE '2026-11-26', 'Paid');
INSERT INTO Payment (reg_id, amount, pay_mode, pay_date, pay_status) VALUES (12, 150, 'Card',       DATE '2026-11-26', 'Paid');
INSERT INTO Payment (reg_id, amount, pay_mode, pay_date, pay_status) VALUES (13, 150, 'UPI',        DATE '2026-11-27', 'Pending');
INSERT INTO Payment (reg_id, amount, pay_mode, pay_date, pay_status) VALUES (14, 100, 'UPI',        DATE '2026-11-27', 'Paid');
INSERT INTO Payment (reg_id, amount, pay_mode, pay_date, pay_status) VALUES (15, 100, 'NetBanking', DATE '2026-11-28', 'Paid');
INSERT INTO Payment (reg_id, amount, pay_mode, pay_date, pay_status) VALUES (16,  75, 'Cash',       DATE '2026-11-28', 'Paid');

-- ---------- FEEDBACK (15 rows, only from students who attended) ----------
-- Columns: event_id, student_id, rating, comments
INSERT INTO Feedback (event_id, student_id, rating, comments) VALUES (1, 1,  5, 'Great hackathon, well organised');
INSERT INTO Feedback (event_id, student_id, rating, comments) VALUES (1, 2,  4, 'Loved the problem statements');
INSERT INTO Feedback (event_id, student_id, rating, comments) VALUES (1, 3,  5, 'Excellent mentors');
INSERT INTO Feedback (event_id, student_id, rating, comments) VALUES (2, 1,  4, 'Amazing performances');
INSERT INTO Feedback (event_id, student_id, rating, comments) VALUES (2, 4,  5, 'Best event of the year');
INSERT INTO Feedback (event_id, student_id, rating, comments) VALUES (2, 6,  3, 'Seating was crowded');
INSERT INTO Feedback (event_id, student_id, rating, comments) VALUES (3, 7,  4, 'Fun matches');
INSERT INTO Feedback (event_id, student_id, rating, comments) VALUES (3, 9,  3, 'Started a bit late');
INSERT INTO Feedback (event_id, student_id, rating, comments) VALUES (3, 11, 4, 'Good turnout');
INSERT INTO Feedback (event_id, student_id, rating, comments) VALUES (4, 5,  5, 'Robots were awesome');
INSERT INTO Feedback (event_id, student_id, rating, comments) VALUES (6, 2,  5, 'Very practical workshop');
INSERT INTO Feedback (event_id, student_id, rating, comments) VALUES (6, 8,  4, 'Good pace and examples');
INSERT INTO Feedback (event_id, student_id, rating, comments) VALUES (8, 11, 3, 'Needs better scheduling');
INSERT INTO Feedback (event_id, student_id, rating, comments) VALUES (5, 3,  4, 'Strong debaters');
INSERT INTO Feedback (event_id, student_id, rating, comments) VALUES (7, 10, 5, 'Loved the open mic vibe');

COMMIT;

-- =====================================================
-- PERSON 3: PROCEDURE - register a student (checks venue capacity)
-- Run this block as a whole. The "/" on its own line is required in SQL*Plus.
-- =====================================================
SET SERVEROUTPUT ON

CREATE OR REPLACE PROCEDURE register_student (
    p_student_id IN NUMBER,
    p_event_id   IN NUMBER
) AS
    v_capacity NUMBER;
    v_count    NUMBER;
BEGIN
    -- capacity of the venue where this event is held
    SELECT v.capacity
    INTO   v_capacity
    FROM   Event e
    JOIN   Venue v ON e.venue_id = v.venue_id
    WHERE  e.event_id = p_event_id;

    -- seats already taken (cancelled registrations free up a seat)
    SELECT COUNT(*)
    INTO   v_count
    FROM   Registration
    WHERE  event_id = p_event_id
    AND    status <> 'Cancelled';

    IF v_count >= v_capacity THEN
        RAISE_APPLICATION_ERROR(-20001, 'Registration failed: venue is full');
    END IF;

    INSERT INTO Registration (student_id, event_id) VALUES (p_student_id, p_event_id);
    DBMS_OUTPUT.PUT_LINE('Registered student ' || p_student_id || ' for event ' || p_event_id);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20002, 'Registration failed: event does not exist');
END register_student;
/

-- =====================================================
-- PERSON 3 REPORTS
-- =====================================================
COLUMN title FORMAT A25
COLUMN event_title FORMAT A25
COLUMN pay_status FORMAT A12

-- R1: Registrations per event (cancelled ones not counted; events with 0 still shown)
SELECT e.title, COUNT(r.reg_id) AS total_registrations
FROM Event e
LEFT JOIN Registration r ON e.event_id = r.event_id AND r.status <> 'Cancelled'
GROUP BY e.event_id, e.title
ORDER BY total_registrations DESC, e.title;

-- R2: Total revenue per event (only payments with status 'Paid')
SELECT e.title, NVL(SUM(p.amount), 0) AS total_revenue
FROM Event e
LEFT JOIN Registration r ON e.event_id = r.event_id
LEFT JOIN Payment p      ON r.reg_id   = p.reg_id AND p.pay_status = 'Paid'
GROUP BY e.event_id, e.title
ORDER BY total_revenue DESC, e.title;

-- R3: Average rating per event (events with no feedback show NULL -> 'No ratings')
SELECT e.title,
       COUNT(f.feedback_id) AS total_ratings,
       NVL(TO_CHAR(ROUND(AVG(f.rating), 2)), 'No ratings') AS avg_rating
FROM Event e
LEFT JOIN Feedback f ON e.event_id = f.event_id
GROUP BY e.event_id, e.title
ORDER BY AVG(f.rating) DESC NULLS LAST, e.title;

-- R4: Top 3 events by registrations
-- (ROWNUM version, works on both Oracle 11g and 23ai)
SELECT title, total_registrations
FROM (
    SELECT e.title, COUNT(r.reg_id) AS total_registrations
    FROM Event e
    JOIN Registration r ON e.event_id = r.event_id
    WHERE r.status <> 'Cancelled'
    GROUP BY e.event_id, e.title
    ORDER BY total_registrations DESC, e.title
)
WHERE ROWNUM <= 3;

-- R5 (extra): Payment status summary
SELECT pay_status, COUNT(*) AS total_payments, SUM(amount) AS total_amount
FROM Payment
GROUP BY pay_status
ORDER BY total_payments DESC;

-- R6 (extra): Students with pending or failed payments
SELECT s.name, e.title, p.amount, p.pay_status
FROM Payment p
JOIN Registration r ON p.reg_id = r.reg_id
JOIN Student s      ON r.student_id = s.student_id
JOIN Event e        ON r.event_id = e.event_id
WHERE p.pay_status IN ('Pending', 'Failed')
ORDER BY s.name;

-- =====================================================
-- PERSON 3 TEST CASES (run ONE at a time; copy the output into the test document)
-- Each block is commented out so the master script runs cleanly.
-- =====================================================

-- T1  Valid registration -> succeeds ("Registered student 12 for event 2")
-- EXEC register_student(12, 2);
-- ROLLBACK;

-- T2  Same student registers twice -> ORA-00001 unique constraint (UQ_REG) violated
-- EXEC register_student(1, 1);

-- T3  Student does not exist -> ORA-02291 parent key not found (FK_REG_STUDENT)
-- EXEC register_student(99, 1);

-- T4  Event does not exist -> ORA-20002 event does not exist
-- EXEC register_student(1, 99);

-- T5  Venue full -> ORA-20001 venue is full
--     (Computer Lab 1 already has 3 active registrations for Hackathon, so set capacity to 3 temporarily)
-- UPDATE Venue SET capacity = 3 WHERE venue_name = 'Computer Lab 1';
-- EXEC register_student(6, 1);
-- ROLLBACK;

-- T6  Negative payment amount -> ORA-02290 check constraint violated
-- INSERT INTO Payment (reg_id, amount, pay_mode, pay_date, pay_status)
-- VALUES (19, -50, 'UPI', SYSDATE, 'Paid');

-- T7  Invalid payment mode -> ORA-02290 check constraint violated
-- INSERT INTO Payment (reg_id, amount, pay_mode, pay_date, pay_status)
-- VALUES (19, 0, 'Bitcoin', SYSDATE, 'Paid');

-- T8  Second payment for the same registration -> ORA-00001 unique constraint violated
-- INSERT INTO Payment (reg_id, amount, pay_mode, pay_date, pay_status)
-- VALUES (1, 200, 'UPI', SYSDATE, 'Paid');

-- T9  Payment for a registration that does not exist -> ORA-02291 parent key not found (FK_PAY_REG)
-- INSERT INTO Payment (reg_id, amount, pay_mode, pay_date, pay_status)
-- VALUES (999, 100, 'UPI', SYSDATE, 'Paid');

-- T10 Rating outside 1-5 -> ORA-02290 check constraint violated
-- INSERT INTO Feedback (event_id, student_id, rating, comments) VALUES (1, 4, 6, 'Too high');

-- T11 Feedback for an event that does not exist -> ORA-02291 parent key not found (FK_FB_EVENT)
-- INSERT INTO Feedback (event_id, student_id, rating, comments) VALUES (99, 1, 4, 'Ghost event');

-- T12 Invalid registration status -> ORA-02290 check constraint violated
-- INSERT INTO Registration (student_id, event_id, status) VALUES (12, 1, 'Maybe');

-- T13 Delete a student who has registrations -> ORA-02292 child record found
-- DELETE FROM Student WHERE student_id = 1;

-- T14 Delete a registration that has a payment -> ORA-02292 child record found
-- DELETE FROM Registration WHERE reg_id = 1;
