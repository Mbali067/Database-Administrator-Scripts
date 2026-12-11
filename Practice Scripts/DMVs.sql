--Dynamic Management Views--

SELECT * FROM sys.sysprocesses

--Filtering user processes
SELECT * FROM sys.sysprocesses
WHERE spid > 50

EXEC sp_who2

--Get a count of SQL connections by IP address and Host Name
SELECT dec.client_net_address,
des.program_name,
des.host_name,
COUNT(dec.session_id) ASconnection_count
FROM
sys.dm_exec_sessions AS des
INNER JOIN sys.dm_exec_connections AS dec
ON des.session_id = dec.session_id
--WHERE LEFT(des.host_name,2) = 'WK'
GROUP BY dec.client_net
