
SELECT COUNT(*) AS ticket_count
FROM   TICKET;

SELECT COUNT(*) AS open_ticket_count
FROM   TICKET
WHERE  status = 'Open';

SELECT COUNT(DISTINCT requester_id) AS distinct_requester_count
FROM   TICKET;

SELECT   category_id,
         COUNT(*) AS ticket_count
FROM     TICKET
GROUP BY category_id
ORDER BY COUNT(*),
         category_id;

SELECT MIN(tag_id) AS min_tag_id,
       MAX(tag_id) AS max_tag_id
FROM   TICKET_TAG;

SELECT   tt.ticket_id
FROM     TICKET_TAG AS tt
GROUP BY tt.ticket_id
HAVING   COUNT(*) > 1;

SELECT   category_id,
         COUNT(*) AS ticket_count
FROM     TICKET
WHERE    status = 'Open'
GROUP BY category_id;

SELECT   t.category_id
FROM     TICKET AS t
GROUP BY t.category_id
HAVING   COUNT(*) > 1;

SELECT   category_id,
         COUNT(*) AS ticket_count
FROM     TICKET
GROUP BY category_id
ORDER BY ticket_count DESC,
         category_id;

SELECT   c.category_id,
         COUNT(t.ticket_id) AS ticket_count
FROM     TICKET_CATEGORY AS c
         LEFT OUTER JOIN
         TICKET AS t
         ON t.category_id = c.category_id
WHERE    t.status = 'Open'
GROUP BY c.category_id
ORDER BY c.category_id;

SELECT   c.category_id,
         COUNT(t.ticket_id) AS ticket_count
FROM     TICKET_CATEGORY AS c
         LEFT OUTER JOIN
         TICKET AS t
         ON t.category_id = c.category_id
            AND t.status = 'Open'
GROUP BY c.category_id
ORDER BY c.category_id;

SELECT   TOP 2 category_id,
               COUNT(*) AS ticket_count
FROM     TICKET
GROUP BY category_id
ORDER BY ticket_count DESC,
         category_id;

-- It fails because WHERE runs before GROUP BY and SELECT, so ticket_count does not exist yet
--and aggregate filtering cannot happen in WHERE.
SELECT   c.category_id,
         COUNT(*) AS ticket_count
FROM     TICKET_CATEGORY AS c
         INNER JOIN
         TICKET AS t
         ON t.category_id = c.category_id
GROUP BY c.category_id
HAVING   COUNT(*) > 1;