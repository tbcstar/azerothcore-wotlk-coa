-- Keep the .additem help text in sync with the handler's argument order:
-- the item (and optional count) now come first, the optional player last.
UPDATE `command`
SET `help` = 'Syntax: .additem #itemID/[#itemName]/#itemLink [#itemCount] [playerName/playerGUID]\r\nAdds the specified item to you, the selected character or the specified character name/GUID.\r\nIf #itemCount is negative, you will remove #itemID.'
WHERE `name` = 'additem' AND `permission` = 2;
