PROMPT
PROMPT === MAKE A PAYMENT ===
PROMPT Registrations that have no payment yet:
SELECT r.reg_id, s.name, e.title, e.fee, r.status FROM Registration r JOIN Student s ON r.student_id = s.student_id JOIN Event e ON r.event_id = e.event_id WHERE r.status <> 'Cancelled' AND NOT EXISTS (SELECT 1 FROM Payment p WHERE p.reg_id = r.reg_id) ORDER BY r.reg_id;
ACCEPT rid NUMBER PROMPT 'Enter registration id: '
ACCEPT pmode CHAR PROMPT 'Payment mode (UPI / Card / Cash / NetBanking): '
INSERT INTO Payment (reg_id, amount, pay_mode, pay_date, pay_status) SELECT r.reg_id, e.fee, CASE UPPER('&pmode') WHEN 'UPI' THEN 'UPI' WHEN 'CARD' THEN 'Card' WHEN 'CASH' THEN 'Cash' WHEN 'NETBANKING' THEN 'NetBanking' ELSE '&pmode' END, SYSDATE, 'Paid' FROM Registration r JOIN Event e ON r.event_id = e.event_id WHERE r.reg_id = &rid AND r.status <> 'Cancelled';
COMMIT;
PROMPT
PROMPT If the message above says 0 rows created, the registration id is wrong or cancelled.
PROMPT The amount is taken automatically from the event fee.
PROMPT Payment record:
SELECT payment_id, reg_id, amount, pay_mode, pay_status FROM Payment WHERE reg_id = &rid;
PAUSE Press Enter to return to the menu...
