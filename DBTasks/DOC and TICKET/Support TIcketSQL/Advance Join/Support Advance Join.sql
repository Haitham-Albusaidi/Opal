SELECT P.category_name AS top_level_category,
       S.category_name AS subcategory,
       t.ticket_number,
       t.subject,
       t.status
FROM   ticket_category AS P
       LEFT OUTER JOIN
       ticket_category AS S
       ON S.parent_category_id = P.category_id
       LEFT OUTER JOIN
       ticket AS t
       ON t.category_id = S.category_id
WHERE  P.parent_category_id IS NULL;

SELECT DISTINCT T1.ticket_number AS ticket_1,
                T2.ticket_number AS ticket_2,
                TAG.tag_name AS shared_tag
FROM   ticket AS T1
       INNER JOIN
       ticket_tag AS TG
       ON TG.ticket_id = T1.ticket_id
       INNER JOIN
       ticket_tag AS TG2
       ON TG2.tag_id = TG.tag_id
       INNER JOIN
       ticket AS T2
       ON T2.ticket_id = TG2.ticket_id
       INNER JOIN
       tag AS TAG
       ON TAG.tag_id = TG.tag_id
WHERE  T1.ticket_id < T2.ticket_id;

SELECT M.message_id,
       T.ticket_number,
       T.subject AS ticket_subject,
       M.author_id,
       M.message_body,
       M.is_internal
FROM   ticket_message AS M
       LEFT OUTER JOIN
       ticket AS T
       ON t.ticket_id = m.ticket_id
WHERE  m.is_internal = 1;



SELECT T.ticket_number AS ticket,
       A.file_name AS filee,
       U.email AS uploader_email
FROM   ticket_attachment AS A
       INNER JOIN
       ticket_message AS M
       ON M.message_id = A.message_id
       INNER JOIN
       ticket AS T
       ON T.ticket_id = M.ticket_id
       INNER JOIN
       userr AS U
       ON U.userID = A.uploaded_by
       LEFT OUTER JOIN
       ticket_assignment AS TA
       ON TA.ticket_id = T.ticket_id
          AND TA.agent_id = A.uploaded_by
WHERE  TA.assignment_id IS NULL;
