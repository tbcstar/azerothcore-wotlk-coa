-- The Random Battleground no longer draws Akhen City Ruins (BattlemasterList 836): bots have no tactics there yet. Its own queue stays open (Enabled = 1).
UPDATE `coa_ctf_battleground` SET `InRandom` = 0 WHERE `BattlemasterListId` = 836;
