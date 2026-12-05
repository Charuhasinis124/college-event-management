PROMPT
PROMPT === GIVE FEEDBACK FOR AN EVENT ===
PROMPT Students who can give feedback (registration not cancelled):
SELECT r.student_id, s.name, r.event_id, e.title FROM Registration r JOIN Student s ON r.student_id = s.student_id JOIN Event e ON r.event_id = e.event_id WHERE r.status <> 'Cancelled' ORDER BY r.student_id, r.event_id;
ACCEPT sid NUMBER PROMPT 'Enter student id: '
ACCEPT eid NUMBER PROMPT 'Enter event id: '
ACCEPT rate NUMBER PROMPT 'Rating (1 to 5): '
ACCEPT cmt CHAR PROMPT 'Comment (do not use apostrophes): '
INSERT INTO Feedback (event_id, student_id, rating, comments) SELECT &eid, &sid, &rate, '&cmt' FROM Registration WHERE student_id = &sid AND event_id = &eid AND status <> 'Cancelled';
COMMIT;
PROMPT
PROMPT If the message above says 0 rows created, this student is not registered for this event.
PROMPT Ratings for this event:
SELECT e.title, COUNT(f.feedback_id) AS total_ratings, ROUND(AVG(f.rating), 2) AS average FROM Event e JOIN Feedback f ON e.event_id = f.event_id WHERE e.event_id = &eid GROUP BY e.title;
PAUSE Press Enter to return to the menu...
