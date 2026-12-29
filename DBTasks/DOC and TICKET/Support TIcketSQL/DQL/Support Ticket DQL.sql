select * from ticket;

select company_name as company_name from customer_profile order by company_name;

select * from ticket where status = 'Open';

select * from ticket where channel in ('Email','Chat');

select * from ticket_category where parent_category_id is null;

SELECT * FROM ticket_message WHERE ticket_id = 1 ORDER BY created_at ASC;

SELECT * FROM ticket_message WHERE is_internal = 1;

SELECT * FROM ticket_category WHERE category_name LIKE 'L%';

SELECT * FROM customer_profile WHERE company_name LIKE '%e%';

SELECT * FROM ticket_attachment WHERE file_name LIKE '%.png';

SELECT TOP 2 * FROM ticket ORDER BY ticket_number DESC;

SELECT TOP 3 * FROM userr ORDER BY first_name ASC;