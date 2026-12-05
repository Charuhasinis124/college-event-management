PROMPT
PROMPT === A STUDENT'S REGISTRATIONS AND PAYMENTS ===
ACCEPT sid NUMBER PROMPT 'Enter student id: '
COLUMN payment_status FORMAT A14
SELECT r.reg_id, e.title, e.event_date, r.status, NVL(p.pay_status, 'No payment') AS payment_status FROM Registration r JOIN Event e ON r.event_id = e.event_id LEFT JOIN Payment p ON r.reg_id = p.reg_id WHERE r.student_id = &sid ORDER BY r.reg_id;
COLUMN payment_status CLEAR
PAUSE Press Enter to return to the menu...
