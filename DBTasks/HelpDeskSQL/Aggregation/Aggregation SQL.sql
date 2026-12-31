SELECT count(*)
FROM   TICKET;

SELECT count(*)
FROM   TICKET
WHERE  statuss = 'Open';

SELECT count(DISTINCT requester_id)
FROM   TICKET;

SELECT   count(*) AS count,
         team_id
FROM     TICKET
GROUP BY team_id
ORDER BY count(*),
         team_id;

SELECT min(target_response_min) min,
       max(target_response_min) max
FROM   TICKET_SLA;

SELECT   ticket_id,
         count(technician_id) tech_count
FROM     TICKET_ASSIGNMENT
GROUP BY ticket_id
HAVING   count(technician_id) > 1;

SELECT   count(*) AS count,
         team_id
FROM     TICKET
WHERE    priorityy IN (
    'High',
    'Critical'
)
GROUP BY team_id;

SELECT   count(*) AS count,
         team_id
FROM     TICKET
GROUP BY team_id
HAVING   count(*) > 1;

SELECT   count(*) AS ticket_count,
         team_id
FROM     TICKET
GROUP BY team_id
ORDER BY ticket_count,
         team_id;

SELECT   TEAM.team_id,
         TEAM.team_name,
         COUNT(TICKET.ticket_id) AS open_ticket_count
FROM     TEAM
         LEFT OUTER JOIN
         TICKET
         ON TICKET.team_id = TEAM.team_id
            AND statuss = 'Open'
GROUP BY TEAM.team_id,
         TEAM.team_name
ORDER BY TEAM.team_id;

SELECT   TOP 2 team_id,
               COUNT(*) AS ticket_count
FROM     TICKET
GROUP BY team_id
ORDER BY ticket_count DESC,
         team_id ASC;

-- WHERE runs before GROUP BY and SELECT,
--so the ticket_count alias doesn't exist yet and group filters must use HAVING instead.
SELECT   t.team_id,
         COUNT(*) AS ticket_count
FROM     TICKET AS t
GROUP BY t.team_id
HAVING   COUNT(*) > 1
ORDER BY ticket_count DESC,
         t.team_id ASC;

