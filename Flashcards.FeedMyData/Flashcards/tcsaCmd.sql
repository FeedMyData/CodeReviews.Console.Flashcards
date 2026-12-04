DROP TABLE IF EXISTS flash.flashcards;

DROP TABLE IF EXISTS flash.studies;

DECLARE @SchemaName AS NVARCHAR (128) = 'flash';

DECLARE @DropTables AS NVARCHAR (MAX) = '';

--Drop Tables
SELECT @DropTables += 'DROP TABLE [' + TABLE_SCHEMA + '].[' + TABLE_NAME + ']; '
FROM   INFORMATION_SCHEMA.TABLES
WHERE  TABLE_SCHEMA = @SchemaName
       AND TABLE_TYPE = 'BASE TABLE';

EXECUTE sp_executesql @DropTables;