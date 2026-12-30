SELECT ticket.ticket_number,
       team.team_name
FROM   TICKET
       INNER JOIN
       TEAM
       ON TICKET.team_id = TEAM.team_id;

SELECT ticket.ticket_number,
       team.team_name,
       DEPARTMENT.department_name
FROM   TICKET
       INNER JOIN
       TEAM
       ON TICKET.team_id = TEAM.team_id
       INNER JOIN
       DEPARTMENT
       ON team.department_id = DEPARTMENT.department_id;

SELECT team.*,
       ticket.*
FROM   team
       LEFT OUTER JOIN
       TICKET
       ON TICKET.team_id = TEAM.team_id;

SELECT team.*,
       ticket.*
FROM   team
       LEFT OUTER JOIN
       TICKET
       ON TICKET.team_id = TEAM.team_id
WHERE  ticket_id IS NULL;

SELECT *
FROM   TICKET_ASSIGNMENT
       RIGHT OUTER JOIN
       USERR
       ON TICKET_ASSIGNMENT.technician_id = userr.userID;

SELECT team.team_id,
       team.team_name,
       ticket.ticket_id,
       ticket.ticket_number
FROM   team
       FULL OUTER JOIN
       TICKET
       ON TICKET.team_id = TEAM.team_id;

SELECT   *
FROM     TEAM
         CROSS JOIN ROLEE
ORDER BY team_name;

SELECT u1.userID user1_id,
       u1.firstName user1_name,
       u2.userID user2_id,
       u2.firstName user2_name,
       u1.role_id
FROM   userr AS u1, userr AS u2
WHERE  u1.role_id = u2.role_id
       AND u2.userID > u1.userID;

SELECT T.team_name,
       U.email,
       TM.team_role
FROM   TEAM_MEMBER AS TM
       INNER JOIN
       TEAM AS T
       ON T.team_id = TM.team_id
       INNER JOIN
       USERR AS U
       ON TM.userID = U.userID;

SELECT T.ticket_number,
       TM.team_name,
       U.email tech_Email,
       TA.responsibility
FROM   TICKET_ASSIGNMENT AS TA
       INNER JOIN
       TICKET AS T
       ON T.ticket_id = TA.ticket_id
       INNER JOIN
       USERR AS U
       ON TA.technician_id = U.userID
       INNER JOIN
       TEAM AS TM
       ON T.team_id = TM.team_id;

SELECT T.ticket_number,
       A.asset_tag,
       SLA.breached
FROM   TICKET AS T
       LEFT OUTER JOIN
       ASSET AS A
       ON T.asset_id = a.asset_id
       LEFT OUTER JOIN
       TICKET_SLA AS SLA
       ON SLA.ticket_id = T.ticket_id;


SELECT T.ticket_number,
       TM.content,
       U.email
FROM   TICKET AS T
       LEFT OUTER JOIN
       TICKET_COMMENT AS TM
       ON T.ticket_id = TM.ticket_id
       LEFT OUTER JOIN
       USERR AS U
       ON U.userID = TM.userID
WHERE  TM.is_internal = 1;