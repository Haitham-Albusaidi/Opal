SELECT   D.title AS document_title,
         F.folder_name
FROM     DOCUMENT AS D
         INNER JOIN
         FOLDER AS F
         ON D.folder_id = F.folder_id


SELECT D.title AS document_title,
       F.folder_name,
       DT.department_name
FROM   DOCUMENT AS D
       INNER JOIN
       FOLDER AS F
       ON F.folder_id = D.folder_id
       INNER JOIN
       DEPARTMENT AS DT
       ON DT.department_id = F.department_id;


SELECT F.folder_name,
       D.title AS document_title
FROM   FOLDER AS F
       LEFT OUTER JOIN
       DOCUMENT AS D
       ON D.folder_id = F.folder_id;



SELECT F.folder_id,
       F.folder_name
FROM   FOLDER AS F
       LEFT OUTER JOIN
       DOCUMENT AS D
       ON D.folder_id = F.folder_id
WHERE  D.document_id IS NULL;


SELECT U.email,
       DS.permission_level,
       DS.share_id
FROM   DOCUMENT_SHARE AS DS
       RIGHT OUTER JOIN
       USERR AS U
       ON U.userID = DS.userID;


SELECT F.folder_name,
       D.title AS document_title
FROM   FOLDER AS F
       FULL OUTER JOIN
       DOCUMENT AS D
       ON D.folder_id = F.folder_id;


SELECT R.role_name,
       DT.department_name
FROM   ROLEE AS R
       CROSS JOIN
       DEPARTMENT AS DT


SELECT C.folder_name AS child_folder,
       P.folder_name AS parent_folder
FROM   FOLDER AS C
       INNER JOIN
       FOLDER AS P
       ON C.parent_folder_id = P.folder_id;


SELECT UG.group_name,
       U.email AS member_email,
       GM.group_role
FROM   GROUP_MEMBER AS GM
       INNER JOIN
       USER_GROUP AS UG
       ON UG.group_id = GM.group_id
       INNER JOIN
       USERR AS U
       ON U.userID = GM.userID


SELECT D.title AS document_title,
       DV.version_number,
       U.email AS uploader_email,
       DT.department_name AS uploader_department
FROM   DOCUMENT_VERSION AS DV
       INNER JOIN
       DOCUMENT AS D
       ON D.document_id = DV.document_id
       INNER JOIN
       USERR AS U
       ON U.userID = DV.uploaded_by
       INNER JOIN
       DEPARTMENT AS DT
       ON DT.department_id = U.department_id



SELECT D.document_id,
       D.title AS document_title,
       U_SHARE.email AS share_recipient_email,
       U_LOCK.email AS lock_holder_email
FROM   DOCUMENT AS D
       LEFT OUTER JOIN
       DOCUMENT_SHARE AS DS
       ON DS.document_id = D.document_id
       LEFT OUTER JOIN
       USERR AS U_SHARE
       ON U_SHARE.userID = DS.userID
       LEFT OUTER JOIN
       DOCUMENT_LOCK AS DL
       ON DL.document_id = D.document_id
       LEFT OUTER JOIN
       USERR AS U_LOCK
       ON U_LOCK.userID = DL.locked_by



SELECT D.document_id,
       D.title AS document_title,
       U.email AS active_share_recipient_email,
       DS.permission_level
FROM   DOCUMENT AS D
       LEFT OUTER JOIN
       DOCUMENT_SHARE AS DS
       ON DS.document_id = D.document_id
      AND DS.is_active = 1
       LEFT OUTER JOIN
       USERR AS U
       ON U.userID = DS.userID
