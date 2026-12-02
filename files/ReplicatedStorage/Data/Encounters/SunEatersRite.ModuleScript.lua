-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Glowveins",
    MapType = "Combat",
    MapName = "The Sun-Eaters\' Rite",
    MapZone = "HollowBelow",
    Category = "Neutral",
    EncounterType = "Event",
    ForceOnly = true,
    TotalityOnly = true,
    Unique = true,
    NoChampion = true,
    MinEnemies = 4,
    Description = "Mawsworn chant round a rune circle. Above them hangs a black sun.",
    NightDescription = "Mawsworn chant round a rune circle. Above them hangs a black sun.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    RiteChampion = "Mawsworn Warden",
    Solo = {
        MinEnemies = 4
    },
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "Mawsworn chant round a rune circle, feeding a black sun. Their champion keeps watch.",
        Scene = {
            Set = "SunEatersRite"
        },
        Options = { {
                Text = "Break the rite",
                Target = "Circle",
                Beat = "Break",
                Dialogue = "The circle cracks. The chant stops, and the champion turns.",
                Reward = "Win: the Black Sun Rite\'s Totality comes a round later. Rite-breaker +1.",
                Options = { {
                        Text = "Fight",
                        Target = "Champion",
                        Beat = "Rise",
                        Outcome = "Break"
                    } }
            }, {
                Text = "Walk past",
                Target = "Trail",
                Beat = "Pass",
                Dialogue = "You leave them to it. Behind you the black sun swells.",
                Reward = "Price: the Black Sun Rite starts a round closer to Totality.",
                Options = { {
                        Text = "Go on",
                        Target = "Trail",
                        Beat = "Fed",
                        Outcome = "Pass"
                    } }
            } }
    },
    Outcomes = {
        Break = {
            RiteBroken = true,
            SetFlags = { "SunRiteBroken" }
        },
        Pass = {
            NoCombat = true,
            SetFlags = { "SunRiteWalked" }
        }
    },
    EnemyData = {
        Front = "Mawsworn Warden",
        Guaranteed = { "Mawsworn Warden", "Mawsworn Acolyte", "Mawsworn Fang", "Mawsworn Warden" },
        Enemies = {
            ["Mawsworn Fang"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Mawsworn Coilhook"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Mawsworn Acolyte"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 61, Name: Effect
    end
};