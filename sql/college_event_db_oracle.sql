-- =====================================================
-- College Event Management System  |  DBMS Mini Project
-- ORACLE version (23ai Free)  |  Run: @college_event_db_oracle.sql
-- Section A = Person 1 | B = Person 2 | C = Person 3
-- Note: Oracle has no ON DELETE RESTRICT keyword. Not writing
-- any ON DELETE clause gives the same behaviour (delete blocked).
-- =====================================================

SET LINESIZE 200
SET PAGESIZE 50

DROP TABLE IF EXISTS Feedback CASCADE CONSTRAINTS;
DROP TABLE IF EXISTS Payment CASCADE CONSTRAINTS;
DROP TABLE IF EXISTS Registration CASCADE CONSTRAINTS;
DROP TABLE IF EXISTS Event CASCADE CONSTRAINTS;
DROP TABLE IF EXISTS Venue CASCADE CONSTRAINTS;
DROP TABLE IF EXISTS Club CASCADE CONSTRAINTS;
DROP TABLE IF EXISTS Student CASCADE CONSTRAINTS;
DROP TABLE IF EXISTS Department CASCADE CONSTRAINTS;

-- =====================================================
-- SECTION A: PERSON 1 TABLES (Department, Student, Club)
-- =====================================================

CREATE TABLE Department (
    dept_id    NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    dept_name  VARCHAR2(100) NOT NULL UNIQUE,
    hod_name   VARCHAR2(100) NOT NULL
);

CREATE TABLE Student (
    student_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name       VARCHAR2(100) NOT NULL,
    email      VARCHAR2(100) NOT NULL UNIQUE,
    phone      VARCHAR2(15),
    year       NUMBER(1) NOT NULL CHECK (year BETWEEN 1 AND 4),
    dept_id    NUMBER NOT NULL,
    CONSTRAINT fk_student_dept FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

CREATE TABLE Club (
    club_id             NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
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
    venue_id   NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    venue_name VARCHAR2(100) NOT NULL UNIQUE,
    capacity   NUMBER NOT NULL CHECK (capacity > 0),
    location   VARCHAR2(100) NOT NULL
);

CREATE TABLE Event (
    event_id   NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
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
    reg_id     NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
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
    payment_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    reg_id     NUMBER NOT NULL UNIQUE,
    amount     NUMBER(8,2) NOT NULL CHECK (amount >= 0),
    pay_mode   VARCHAR2(20) NOT NULL CHECK (pay_mode IN ('UPI','Card','Cash','NetBanking')),
    pay_date   DATE NOT NULL,
    pay_status VARCHAR2(20) DEFAULT 'Pending' NOT NULL
               CHECK (pay_status IN ('Pending','Paid','Failed','Refunded')),
    CONSTRAINT fk_pay_reg FOREIGN KEY (reg_id) REFERENCES Registration(reg_id)
);

CREATE TABLE Feedback (
    feedback_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    event_id    NUMBER NOT NULL,
    student_id  NUMBER NOT NULL,
    rating      NUMBER(1) NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comments    VARCHAR2(255),
    CONSTRAINT fk_fb_event   FOREIGN KEY (event_id)   REFERENCES Event(event_id),
    CONSTRAINT fk_fb_student FOREIGN KEY (student_id) REFERENCES Student(student_id)
);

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
SELECT 'Hackathon 2026', 'Technical', DATE '2026-12-10', '09:00', 200, c.club_id, v.venue_id
FROM Club c, Venue v WHERE c.club_name = 'Coding Club' AND v.venue_name = 'Computer Lab 1';

INSERT INTO Event (title, category, event_date, start_time, fee, club_id, venue_id)
SELECT 'Annual Cultural Fest', 'Cultural', DATE '2026-12-15', '17:00', 100, c.club_id, v.venue_id
FROM Club c, Venue v WHERE c.club_name = 'Cultural Club' AND v.venue_name = 'Main Auditorium';

INSERT INTO Event (title, category, event_date, start_time, fee, club_id, venue_id)
SELECT 'Inter-Dept Cricket', 'Sports', DATE '2026-12-12', '08:00', 50, c.club_id, v.venue_id
FROM Club c, Venue v WHERE c.club_name = 'Sports Club' AND v.venue_name = 'Football Ground';

INSERT INTO Event (title, category, event_date, start_time, fee, club_id, venue_id)
SELECT 'Robo Wars', 'Technical', DATE '2026-12-18', '10:00', 150, c.club_id, v.venue_id
FROM Club c, Venue v WHERE c.club_name = 'Robotics Club' AND v.venue_name = 'Indoor Stadium';

INSERT INTO Event (title, category, event_date, start_time, fee, club_id, venue_id)
SELECT 'Debate Championship', 'Cultural', DATE '2026-12-20', '11:00', 0, c.club_id, v.venue_id
FROM Club c, Venue v WHERE c.club_name = 'Literary Club' AND v.venue_name = 'Mini Auditorium';

INSERT INTO Event (title, category, event_date, start_time, fee, club_id, venue_id)
SELECT 'Python Workshop', 'Workshop', DATE '2026-12-11', '14:00', 100, c.club_id, v.venue_id
FROM Club c, Venue v WHERE c.club_name = 'Coding Club' AND v.venue_name = 'Seminar Hall A';

INSERT INTO Event (title, category, event_date, start_time, fee, club_id, venue_id)
SELECT 'Open Mic Night', 'Social', DATE '2026-12-22', '18:00', 0, c.club_id, v.venue_id
FROM Club c, Venue v WHERE c.club_name = 'Music Club' AND v.venue_name = 'Open Air Theatre';

INSERT INTO Event (title, category, event_date, start_time, fee, club_id, venue_id)
SELECT 'Basketball Tournament', 'Sports', DATE '2026-12-14', '09:30', 75, c.club_id, v.venue_id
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
SELECT e.title, TO_CHAR(e.event_date, 'DD-Mon-YYYY') AS event_day, e.start_time, v.venue_name
FROM Event e
JOIN Venue v ON e.venue_id = v.venue_id
WHERE e.event_date >= TRUNC(SYSDATE)
ORDER BY e.event_date, e.start_time
FETCH FIRST 5 ROWS ONLY;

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
-- VALUES ('Clash Event', 'Technical', DATE '2026-12-10', '09:00', 0, 1, 5);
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
