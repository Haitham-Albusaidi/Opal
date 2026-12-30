
SELECT D.document_id,
       D.title,
       f.folder_name child,
       F2.folder_name parent,
       DT.department_name
FROM   DOCUMENT AS D
       LEFT OUTER JOIN
       FOLDER AS F
       ON F.folder_id = D.folder_id
       LEFT OUTER JOIN
       DEPARTMENT AS DT
       ON DT.department_id = F.department_id
       LEFT OUTER JOIN
       Folder AS F2
       ON F.parent_folder_id = F2.folder_id;


SELECT DS.share_id,
       D.title AS document_title,
       Ureceive.email AS receiving_user_email,
       Ureceive.department_id AS user_department_id,
       F.folder_name,
       F.department_id AS folder_department_id
FROM   DOCUMENT_SHARE AS DS
       LEFT OUTER JOIN
       DOCUMENT AS D
       ON d.document_id = ds.document_id
       LEFT OUTER JOIN
       userr AS Ureceive
       ON ureceive.userID = ds.userID
       INNER JOIN
       FOLDER AS F
       ON f.folder_id = D.folder_id
WHERE  f.department_id != Ureceive.department_id;


SELECT D.document_id,
       D.title,
       D.current_version_no
FROM   DOCUMENT AS D
       LEFT OUTER JOIN
       DOCUMENT_VERSION AS DV
       ON dv.version_number = D.current_version_no
          AND DV.document_id = D.document_id
WHERE  dv.version_id IS NULL;


SELECT *
FROM   GROUP_MEMBER AS GM
       INNER JOIN
       DOCUMENT_SHARE AS DS
       ON gm.userID = DS.shared_by;

