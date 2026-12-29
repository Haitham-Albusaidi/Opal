select * from USERR;

select folder_name as folder_name from FOLDER order by folder_name;

select * from FOLDER where parent_folder_id is null;

select * from DOCUMENT where created_by = 2 order by title;

select * from DOCUMENT where current_version_no >0;

select * from DOCUMENT where title like 'A%';

select * from DOCUMENT where title like '%o%';

select * from USERR where first_name like '%n';

select * from DOCUMENT_SHARE where permission_level = 'read' order by document_id;

SELECT TOP 2 * FROM DOCUMENT ORDER BY current_version_no DESC;

select top 1 * from DOCUMENT_VERSION where document_id = 1 order by version_number desc;