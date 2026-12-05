PROMPT
PROMPT === REPORT 1: REGISTRATIONS PER EVENT ===
SELECT e.title, COUNT(r.reg_id) AS total_registrations FROM Event e LEFT JOIN Registration r ON e.event_id = r.event_id AND r.status <> 'Cancelled' GROUP BY e.event_id, e.title ORDER BY total_registrations DESC, e.title;
PROMPT === REPORT 2: TOTAL REVENUE PER EVENT (PAID ONLY) ===
SELECT e.title, NVL(SUM(p.amount), 0) AS total_revenue FROM Event e LEFT JOIN Registration r ON e.event_id = r.event_id LEFT JOIN Payment p ON r.reg_id = p.reg_id AND p.pay_status = 'Paid' GROUP BY e.event_id, e.title ORDER BY total_revenue DESC, e.title;
PROMPT === REPORT 3: AVERAGE RATING PER EVENT ===
COLUMN avg_rating FORMAT A12
SELECT e.title, COUNT(f.feedback_id) AS total_ratings, NVL(TO_CHAR(ROUND(AVG(f.rating), 2)), 'No ratings') AS avg_rating FROM Event e LEFT JOIN Feedback f ON e.event_id = f.event_id GROUP BY e.event_id, e.title ORDER BY AVG(f.rating) DESC NULLS LAST, e.title;
COLUMN avg_rating CLEAR
PROMPT === REPORT 4: TOP 3 EVENTS BY REGISTRATIONS ===
SELECT title, total_registrations FROM (SELECT e.title, COUNT(r.reg_id) AS total_registrations FROM Event e JOIN Registration r ON e.event_id = r.event_id WHERE r.status <> 'Cancelled' GROUP BY e.event_id, e.title ORDER BY total_registrations DESC, e.title) WHERE ROWNUM <= 3;
PAUSE Press Enter to return to the menu...
