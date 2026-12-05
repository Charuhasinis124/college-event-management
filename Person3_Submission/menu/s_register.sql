PROMPT
PROMPT === REGISTER A STUDENT FOR AN EVENT ===
PROMPT Students:
SELECT student_id, name, year FROM Student ORDER BY student_id;
PROMPT Events (fee and venue capacity):
SELECT e.event_id, e.title, e.fee, v.capacity FROM Event e JOIN Venue v ON e.venue_id = v.venue_id ORDER BY e.event_id;
ACCEPT sid NUMBER PROMPT 'Enter student id: '
ACCEPT eid NUMBER PROMPT 'Enter event id: '
EXEC register_student(&sid, &eid)
COMMIT;
PROMPT
PROMPT This student's registrations:
SELECT r.reg_id, e.title, r.status FROM Registration r JOIN Event e ON r.event_id = e.event_id WHERE r.student_id = &sid ORDER BY r.reg_id;
PAUSE Press Enter to return to the menu...
