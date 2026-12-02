-- Decompiled with Potassium's decompiler.

local v1 = {
    Lurecrawler = {
        Priority = 2,
        LevelAddition = 0
    },
    ["Rootbound Delver"] = {
        Priority = 2,
        LevelAddition = 0
    },
    ["Blightroot Tendril"] = {
        Priority = 1,
        LevelAddition = 0
    }
};
local v2 = { "The root closes in around the cut.", "The way out is still open. Run." };

return {
    MapIdentifier = "Rootwarren",
    MapVariant = "HeartChamber",
    MapType = "Combat",
    MapName = "The Heart\'s Offer",
    MapZone = "HollowBelow",
    Category = "Neutral",
    EncounterType = "Event",
    ForceOnly = true,
    ProgressValue = 0,
    NoTrail = true,
    MinEnemies = 2,
    Description = "The Heart lies open.",
    NightDescription = "The Heart lies open.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "With the foreman gone, the Heart lies open, gold and beating. There\'s a core in it for each of you. Cut yours, or leave the Heart whole. Nobody sees what you choose until everyone has.",
        Secret = {
            Pick = 1,
            Else = 2
        },
        Options = { {
                Text = "Cut a core",
                Dialogue = "Someone cut. The Heart shudders, and the root wakes around you.",
                Options = { {
                        Text = "Run",
                        Outcome = "Cut"
                    } }
            }, {
                Text = "Leave it whole",
                Dialogue = "Nobody cut. The Heart beats slower, and its light settles on every one of you.",
                Options = { {
                        Text = "Climb out",
                        Outcome = "Leave"
                    } }
            } }
    },
    Outcomes = {
        Cut = {
            Waves = {
                Count = 2,
                RestHeal = 0.05,
                Extra = { 0, 1 },
                Text = v2
            },
            Solo = {
                Waves = {
                    Count = 2,
                    RestHeal = 0.05,
                    Outnumbered = true,
                    Extra = { 0, 0 },
                    Text = v2
                }
            }
        },
        Leave = {
            NoCombat = true
        }
    },
    EnemyData = {
        Cut = v1,
        Enemies = v1
    },

    Effect = function() -- Line: 71, Name: Effect
    end
};