---Email Test:sent means it worked, failed means it didn't-----
SELECT mailitem_id, recipients, subject, sent_status, sent_date
FROM msdb.dbo.sysmail_allitems
ORDER BY mailitem_id DESC;


--Error check----
SELECT TOP 5 log_id, event_type, log_date, description
FROM msdb.dbo.sysmail_event_log
ORDER BY log_id DESC;