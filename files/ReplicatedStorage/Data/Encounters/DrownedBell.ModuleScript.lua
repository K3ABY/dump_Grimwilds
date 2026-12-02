-- Decompiled with Potassium's decompiler.

local v1 = {
    Lurecrawler = {
        Priority = 2,
        LevelAddition = 0
    },
    ["Mirethirst Leech"] = {
        Priority = 1,
        LevelAddition = 0
    }
};

return {
    MapIdentifier = "DrownedGalleries",
    MapType = "Combat",
    MapName = "The Drowned Bell",
    MapZone = "HollowBelow",
    Category = "Neutral",
    EncounterType = "Event",
    MinDread = 10,
    MinProgress = 2,
    MaxProgress = 11,
    Weight = 7,
    Unique = true,
    MinEnemies = 2,
    Description = "A bell hangs over black water, and it rings by itself.",
    NightDescription = "A bell tolls somewhere over the black water. Nobody is ringing it.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "The bell sways. Something under the water is waiting for it.",
        Scene = {
            Set = "DrownedBell"
        },
        Options = { {
                Text = "Ring it",
                Target = "Bell",
                Beat = "Ring",
                Dialogue = "Black water soaks you to the bone. Something climbs the rope.",
                Options = { {
                        Text = "Fight",
                        Beat = "Rise",
                        Outcome = "Rung"
                    } }
            }, {
                Text = "Cut it down (a potion or 100 gold)",
                Target = "Rope",
                Beat = "Cut",
                DreadPay = "Gear",
                Dialogue = "The bell drags gear down with it. Something glints on the post.",
                Options = { {
                        Text = "Take it",
                        Target = "Glint",
                        Beat = "Take",
                        Outcome = "Cut"
                    } }
            } }
    },
    Outcomes = {
        Rung = {
            DreadPrice = "DrownedCold",
            DreadRelic = 3,
            DreadSource = "DrownedBell",
            Items = { {
                    Item = "Gold",
                    Quantity = { 30, 45 }
                } }
        },
        Cut = {
            NoCombat = true,
            DreadRelic = 2,
            DreadSource = "DrownedBell"
        }
    },
    EnemyData = {
        Guaranteed = { "Bellwarden" },
        Rung = v1,
        Enemies = v1
    },

    Effect = function() -- Line: 63, Name: Effect
    end
};