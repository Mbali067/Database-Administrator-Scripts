SELECT
    XEvent.query('(event/data/value/deadlock)[1]') AS DeadlockGraph
FROM
(
    SELECT CAST(event_data AS XML) AS XEvent
    FROM sys.fn_xe_file_target_read_file(
        'system_health*.xel',
        NULL,
        NULL,
        NULL
    )
) AS Data
WHERE XEvent.value('(event/@name)[1]', 'varchar(50)')
      = 'xml_deadlock_report';