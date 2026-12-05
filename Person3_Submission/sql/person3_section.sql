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
