WITH     TicketCounts
AS       (SELECT   team_id,
                   COUNT(*) AS total_tickets,
                   SUM(CASE WHEN statuss = 'Open' THEN 1 ELSE 0 END) AS open_tickets
          FROM     TICKET
          GROUP BY team_id),
         SlaCounts
AS       (SELECT   t.team_id,
                   COUNT(ts.ticket_id) AS total_slas,
                   SUM(CASE WHEN breached = 1 THEN 1 ELSE 0 END) AS breached
          FROM     TICKET_SLA AS ts
                   INNER JOIN
                   TICKET AS t
                   ON ts.ticket_id = t.ticket_id
          GROUP BY t.team_id),
         AssignmentCounts
AS       (SELECT   t.team_id,
                   count(tg.technician_id) AS TG
          FROM     TICKET_ASSIGNMENT AS TG
                   INNER JOIN
                   TICKET AS T
                   ON t.ticket_id = tg.ticket_id
          GROUP BY t.team_id),
         CommentCounts
AS       (SELECT   t.team_id,
                   SUM(CASE WHEN is_internal = 1 THEN 1 ELSE 0 END) AS internal
          FROM     TICKET_COMMENT AS TC
                   INNER JOIN
                   TICKET AS T
                   ON t.ticket_id = tc.ticket_id
          GROUP BY t.team_id)
SELECT   tm.team_id,
         COALESCE (tc.total_tickets, 0) AS total_tickets,
         COALESCE (TC.open_tickets, 0) AS open_tickets,
         COALESCE (sc.breached, 0) AS Breached,
         COALESCE (ac.TG, 0) AS assignment,
         COALESCE (CC.internal, 0) AS internal
FROM     TEAM AS tm
         LEFT OUTER JOIN
         TicketCounts AS tc
         ON tm.team_id = tc.team_id
         LEFT OUTER JOIN
         SlaCounts AS sc
         ON tm.team_id = sc.team_id
         LEFT OUTER JOIN
         AssignmentCounts AS AC
         ON tm.team_id = ac.team_id
         LEFT OUTER JOIN
         CommentCounts AS CC
         ON tm.team_id = CC.team_id
ORDER BY tm.team_id;






WITH     TeamsWithTickets
AS       (SELECT DISTINCT team_id
          FROM   TICKET),
         TeamCount
AS       (SELECT COUNT(*) AS total_teams
          FROM   TeamsWithTickets),
         UserTeamPairs
AS       (SELECT DISTINCT TA.technician_id AS user_id,
                          T.team_id
          FROM   TICKET_ASSIGNMENT AS TA
                 INNER JOIN
                 TICKET AS T
                 ON T.ticket_id = TA.ticket_id)
SELECT   UT.user_id
FROM     UserTeamPairs AS UT
         CROSS JOIN TeamCount AS TC
GROUP BY UT.user_id,
         TC.total_teams
HAVING   COUNT(DISTINCT UT.team_id) = TC.total_teams
ORDER BY UT.user_id;







WITH     TicketCommentCounts
AS       (SELECT   T.team_id,
                   T.ticket_id,
                   COUNT(TC.comment_id) AS comment
          FROM     TICKET AS T
                   LEFT OUTER JOIN
                   TICKET_COMMENT AS TC
                   ON tc.ticket_id = T.ticket_id
          GROUP BY T.team_id,
                   T.ticket_id)
SELECT   T_OUT.team_id,
         T_OUT.ticket_id,
         T_OUT.comment
FROM     TicketCommentCounts AS T_OUT
WHERE    (SELECT COUNT(*)
          FROM   TicketCommentCounts AS T_IN
          WHERE  T_IN.team_id = T_OUT.team_id
                 AND (T_IN.comment > T_OUT.comment
                      OR (T_IN.comment = T_OUT.comment
                          AND T_IN.ticket_id < T_OUT.ticket_id))) < 2
ORDER BY T_OUT.team_id,
         T_OUT.comment DESC,
         T_OUT.ticket_id;






/*
1. Alias scope:resolution_min in WHERE fails because WHERE runs before SELECT; it also removes teams with 0.
2. Filter placement: WHERE t.statuss = 'Open' deletes LEFT JOIN NULL rows, so
   team 12 disappears. Put the filter in ON or inside a CTE.
3. Fan-out: joining SLA and COMMENT multiplies rows (ticket 303: 240 becomes
   720). Aggregate each child table in its own CTE first.
4. Counting choice: COUNT(*) counts multiplied rows; use COUNT(c.comment_id)
   and CASE/SUM so teams with no rows show 0, not NULL.
*/


WITH     SlaByTeam
AS       (SELECT   M.team_id,
                   SUM(CASE WHEN S.ticket_id IS NULL THEN 0 ELSE S.target_resolution_min END) AS resolution_min
          FROM     TEAM AS M
                   LEFT OUTER JOIN
                   TICKET AS T
                   ON T.team_id = M.team_id
                      AND T.statuss = 'Open'
                   LEFT OUTER JOIN
                   TICKET_SLA AS S
                   ON S.ticket_id = T.ticket_id
          GROUP BY M.team_id),
         CommentsByTeam
AS       (SELECT   M.team_id,
                   COUNT(C.comment_id) AS comments
          FROM     TEAM AS M
                   LEFT OUTER JOIN
                   TICKET AS T
                   ON T.team_id = M.team_id
                      AND T.statuss = 'Open'
                   LEFT OUTER JOIN
                   TICKET_COMMENT AS C
                   ON C.ticket_id = T.ticket_id
          GROUP BY M.team_id)
SELECT   M.team_id,
         S.resolution_min,
         C.comments
FROM     TEAM AS M
         INNER JOIN
         SlaByTeam AS S
         ON S.team_id = M.team_id
         INNER JOIN
         CommentsByTeam AS C
         ON C.team_id = M.team_id
ORDER BY S.resolution_min DESC,
         M.team_id;

