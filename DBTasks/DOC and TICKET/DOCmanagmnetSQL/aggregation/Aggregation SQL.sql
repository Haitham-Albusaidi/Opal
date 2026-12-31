SELECT count(document_id) AS document_count
FROM   DOCUMENT;

SELECT count(document_id) AS document_count
FROM   DOCUMENT
WHERE  current_version_no > 0;

SELECT count(DISTINCT created_by)
FROM   DOCUMENT;

SELECT   count(document_id) AS NUM_of_Docs
FROM     DOCUMENT
GROUP BY folder_id
ORDER BY count(document_id),
         folder_id;

SELECT min(current_version_no) AS min,
       max(current_version_no) AS max,
       avg(version_number) AS avg
FROM   DOCUMENT, DOCUMENT_VERSION;

SELECT   dV.document_id
FROM     DOCUMENT_VERSION AS DV
GROUP BY DV.document_id
HAVING   avg(DV.version_number) > 1;

SELECT   count(version_number) AS count
FROM     DOCUMENT_VERSION
WHERE    version_number >= 2
GROUP BY document_id;

SELECT   d.document_id
FROM     DOCUMENT AS D
         INNER JOIN
         DOCUMENT_VERSION AS DV
         ON dv.document_id = d.document_id
GROUP BY d.document_id
HAVING   COUNT(*) > 1;

SELECT   folder_id,
         COUNT(document_id) AS document_count
FROM     DOCUMENT
GROUP BY folder_id
ORDER BY document_count DESC,
         folder_id;

SELECT *
FROM   FOLDER AS F
       INNER JOIN
       DOCUMENT AS D
       ON d.folder_id = f.folder_id
          AND d.title LIKE 'A%';

SELECT   TOP 2 count(document_id) AS count,
               folder_id
FROM     DOCUMENT
GROUP BY folder_id
ORDER BY count DESC,
         folder_id ASC;

-- it fails because it was trying to filter WHERE before the rasw was selected,
-- fix, move the condtion to having and dont use the alias because it still does not exist
SELECT   d.folder_id,
         COUNT(*) AS document_count
FROM     DOCUMENT AS d
GROUP BY d.folder_id
HAVING   COUNT(*) > 0;