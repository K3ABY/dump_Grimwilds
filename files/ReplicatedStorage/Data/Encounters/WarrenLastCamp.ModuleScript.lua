-- Decompiled with Potassium's decompiler.

local v1 = {
    ["Rootbound Delver"] = {
        Priority = 3,
        LevelAddition = 0
    },
    Lurecrawler = {
        Priority = 1,
        LevelAddition = 0
    }
};

return {
    MapIdentifier = "Rootwarren",
    MapType = "Combat",
    MapName = "The Last Camp",
    MapZone = "HollowBelow",
    Category = "Neutral",
    EncounterType = "Event",
    ForceOnly = true,
    MinEnemies = 2,
    Description = "Bedrolls, a cold fire and a lamp still hanging from its post. The delvers who camped here never packed up.",
    NightDescription = "Bedrolls, a cold fire and a lamp still hanging from its post. The delvers who camped here never packed up.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "The delvers\' camp is just as they left it: bedrolls, packs, a cold fire. Their lamp still burns on its post.",
        Options = { {
                Text = "Rest here",
                Dialogue = "You light the fire and sleep in shifts. Nothing comes.",
                Options = { {
                        Text = "Move on",
                        Outcome = "Rest"
                    } }
            }, {
                Text = "Search the packs",
                Dialogue = "The packs are heavy. Then the bedrolls start to move. The delvers never left.",
                Options = { {
                        Text = "Fight",
                        Outcome = "Search"
                    } }
            }, {
                Text = "Leave the lamp lit",
                Dialogue = "You trim the wick and take its light with you.",
                Options = { {
                        Text = "Move on",
                        Outcome = "Lamp"
                    } }
            } }
    },
    Outcomes = {
        Rest = {
            NoCombat = true
        },
        Search = {},
        Lamp = {
            NoCombat = true,
            HealPercent = 0.1
        }
    },
    EnemyData = {
        Search = v1,
        Enemies = v1
    },

    Effect = function() -- Line: 54, Name: Effect
    end
};