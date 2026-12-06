-- =====================================================
-- PERSON 2 SAMPLE DATA + QUERIES (Venue, Event)  |  ORACLE
-- Paste AFTER Person 1's "COMMIT;" and BEFORE Person 3's data.
-- Event rows look up club_id and venue_id by NAME, so they
-- stay correct whatever IDs the Club/Venue rows get.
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
