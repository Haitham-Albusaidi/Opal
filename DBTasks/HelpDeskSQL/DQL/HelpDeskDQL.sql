select * from TICKET;

select ticket_number as Ticket_no from TICKET order by Ticket_no;

select * from  TICKET where statuss = 'open';

select * from  TICKET where statuss = 'open' and priorityy in ('high','Critical');

select * from  TICKET where asset_id is null;

select * from  TICKET where ticket_number like 'INC%';

select * from  ASSET where asset_tag like '%02';

select * from  USERR where firstName like '%a%' or firstName like 'A%';

select * from  ASSET where statuss = 'Available';

select * from TICKET_SLA where breached = 0 and first_response_at is not null and resolved_at is not null;

select top 2 * from TICKET ORDER BY ticket_id DESC;

select top 1 * from TICKET_SLA order by target_response_min asc;