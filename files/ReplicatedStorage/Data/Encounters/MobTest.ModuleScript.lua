-- Decompiled with Potassium's decompiler.

local v1 = {
    MapIdentifier = "Glowveins",
    MapType = "Combat",
    MapName = "Mob Test",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 99,
    MaxProgress = 99,
    Weight = 0,
    MinEnemies = 1,
    Description = "A test fight. The roster comes from the workspace HarnessMobs attribute.",
    NightDescription = "A test fight. The roster comes from the workspace HarnessMobs attribute.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = {},
        Enemies = {}
    },

    Effect = function() -- Line: 20, Name: Effect
    end
};
local Attribute = workspace:GetAttribute("HarnessMap");

if type(Attribute) == "string" and Attribute ~= "" then
    v1.MapIdentifier = Attribute;
end;

local Attribute2 = workspace:GetAttribute("HarnessVariant");

if type(Attribute2) == "string" and Attribute2 ~= "" then
    v1.MapVariant = Attribute2;
end;

local Attribute3 = workspace:GetAttribute("HarnessMobs");

for i in string.gmatch(type(Attribute3) == "string" and Attribute3 and Attribute3 or "Lurecrawler", "[^,]+") do
    local string_match_ret = string.match(i, "^%s*(.-)%s*$");

    if string_match_ret ~= "" then
        table.insert(v1.EnemyData.Guaranteed, string_match_ret);
    end;
end;

return v1;