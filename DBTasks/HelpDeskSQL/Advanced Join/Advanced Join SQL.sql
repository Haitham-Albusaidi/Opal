SELECT t.ticket_number,
       t.title,
       R.firstName + ' ' + R.lastName AS requester_name,
       R.email AS requester_email,
       R.department_id AS requester_department_id,
       TM.team_name,
       TM.department_id AS team_department_id
FROM   TICKET AS t
       LEFT OUTER JOIN
       USERR AS R
       ON t.requester_id = R.userID
       LEFT OUTER JOIN
       TEAM AS TM
       ON tm.team_id = T.team_id
WHERE  r.department_id != tm.department_id;

SELECT T.ticket_number,
       T.title,
       TA.assignment_id,
       TECH.firstName + ' ' + TECH.lastName AS technician_name,
       TECH.email AS technician_email
FROM   TICKET_ASSIGNMENT AS TA
       INNER JOIN
       USERR AS TECH
       ON TECH.userID = TA.technician_id
       INNER JOIN
       TICKET AS T
       ON T.ticket_id = TA.ticket_id
       LEFT OUTER JOIN
       TICKET_COMMENT AS TC
       ON TC.ticket_id = TA.ticket_id
          AND TC.userID = TA.technician_id
WHERE  TC.comment_id IS NULL;
 

SELECT TICKET.ticket_number,
       TECH1.firstName + ' ' + TECH1.lastName AS technician_1,
       TECH2.firstName + ' ' + TECH2.lastName AS technician_2
FROM   TICKET_ASSIGNMENT AS T1
       INNER JOIN
       TICKET_ASSIGNMENT AS T2
       ON t1.ticket_id = t2.ticket_id
       LEFT OUTER JOIN
       TICKET
       ON t1.ticket_id = TICKET.ticket_id
       LEFT OUTER JOIN
       USERR AS tech1
       ON tech1.userID = t1.technician_id
       LEFT OUTER JOIN
       USERR AS tech2
       ON tech2.userID = t2.technician_id
WHERE  t1.technician_id < t2.technician_id;


SELECT T.team_id,
       T.team_name,
       TT.ticket_number,
       TT.title,
       TT.statuss
FROM   Team AS T
       LEFT OUTER JOIN
       TICKET AS TT
       ON T.team_id = tt.team_id and TT.statuss = 'Open'