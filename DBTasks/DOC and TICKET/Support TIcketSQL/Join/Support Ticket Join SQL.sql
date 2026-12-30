SELECT T.ticket_number,
       TC.category_name
FROM   ticket_category AS TC
       INNER JOIN
       ticket AS T
       ON T.category_id = TC.category_id;

SELECT T.ticket_number,
       U.email Agent_Email,
       TM.responsibility
FROM   ticket_assignment AS TM
       LEFT OUTER JOIN
       ticket AS T
       ON T.ticket_id = TM.ticket_id
       LEFT OUTER JOIN
       userr AS U
       ON TM.agent_id = U.userID;

SELECT T.ticket_number,
       TC.category_name
FROM   ticket_category AS TC
       LEFT OUTER JOIN
       ticket AS T
       ON T.category_id = TC.category_id;

SELECT T.ticket_number,
       TC.category_name
FROM   ticket_category AS TC
       LEFT OUTER JOIN
       ticket AS T
       ON T.category_id = TC.category_id
WHERE  T.category_id IS NULL;

SELECT T.tag_name,
       TK.ticket_number
FROM   ticket_tag AS TT
       RIGHT OUTER JOIN
       tag AS T
       ON T.tag_id = TT.tag_id
       LEFT OUTER JOIN
       ticket AS TK
       ON TK.ticket_id = TT.ticket_id;

SELECT T.ticket_number,
       TC.category_name
FROM   ticket AS T
       FULL OUTER JOIN
       ticket_category AS TC
       ON TC.category_id = T.category_id;

SELECT   *
FROM     TAG
         CROSS JOIN role
ORDER BY tag_name;

SELECT C.category_name AS child_category_name,
       P.category_name AS parent_category_name
FROM   ticket_category AS C
       INNER JOIN
       ticket_category AS P
       ON C.parent_category_id = P.category_id;

SELECT T.ticket_number,
       TG.tag_name
FROM   TICKET AS T
       INNER JOIN
       TICKET_TAG AS TT
       ON T.ticket_id = TT.ticket_id
       INNER JOIN
       TAG AS TG
       ON TT.tag_id = TG.tag_id;

SELECT T.ticket_number,
       U.email AS customer_email,
       CP.company_name,
       TC.category_name
FROM   TICKET AS T
       INNER JOIN
       USERR AS U
       ON T.requester_id = U.userID
       INNER JOIN
       CUSTOMER_PROFILE AS CP
       ON U.userID = CP.userID
       INNER JOIN
       TICKET_CATEGORY AS TC
       ON T.category_id = TC.category_id;

SELECT TM.message_body,
       T.ticket_number,
       U.email AS author_email,
       TA.file_name
FROM   TICKET_MESSAGE AS TM
       INNER JOIN
       TICKET AS T
       ON TM.ticket_id = T.ticket_id
       INNER JOIN
       USERR AS U
       ON TM.author_id = U.userID
       LEFT OUTER JOIN
       TICKET_ATTACHMENT AS TA
       ON TM.message_id = TA.message_id;

SELECT T.ticket_number,
       TM.message_body,
       TM.created_at AS message_date
FROM   TICKET AS T
       LEFT OUTER JOIN
       TICKET_MESSAGE AS TM
       ON T.ticket_id = TM.ticket_id
          AND TM.is_internal = 0;
