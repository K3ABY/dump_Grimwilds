-- Decompiled with Potassium's decompiler.

local v1 = {
    Lurecrawler = {
        Priority = 4,
        LevelAddition = 0
    },
    ["Mirethirst Leech"] = {
        Priority = 1,
        LevelAddition = 0
    }
};

return {
    MapIdentifier = "RootfallBreach",
    MapVariant = "Sapwell",
    MapType = "Combat",
    MapName = "Sapwell",
    MapZone = "HollowBelow",
    Category = "Neutral",
    EncounterType = "Event",
    MinProgress = 1,
    Weight = 8,
    Unique = true,
    MinEnemies = 2,
    Description = "A pool of glowing sap under a great root. Drink it, bottle it, or go after what glints at the bottom. Nothing here is free.",
    NightDescription = "A faint glow pooled in the dark.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "Sap drips from a split in a great root and pools in the rock below, glowing like the veins above. Something glints at the bottom of the pool. The surface trembles, though nothing touches it, and the lights hanging over it turn slowly, as if they were watching.",
        Options = { {
                Text = "Drink the sap",
                Dialogue = "It tastes of rain and bark, and warmth runs down into your limbs. Overhead, every hanging light swings toward the glow in your chest.",
                Options = { {
                        Text = "Fight",
                        Outcome = "Drink"
                    } }
            }, {
                Text = "Bottle it for the road",
                Dialogue = "You fill your flasks. As the level drops, the roots under the pool start to move. They were drinking too.",
                Options = { {
                        Text = "Fight",
                        Outcome = "Bottle"
                    } }
            }, {
                Text = "Reach for the glint",
                Dialogue = "Your hand closes on old coin. The lights hanging over the pool turn toward you, all at once, and they are not alone.",
                Options = { {
                        Text = "Fight",
                        Outcome = "Glint"
                    } }
            } }
    },
    Outcomes = {
        Drink = {},
        Bottle = {
            Items = { {
                    Item = "Gold",
                    Quantity = { 60, 90 }
                } }
        },
        Glint = {
            Items = { {
                    Item = "Gold",
                    Quantity = { 120, 170 }
                } }
        }
    },
    EnemyData = {
        Drink = v1,
        Bottle = {
            ["Blightroot Tendril"] = {
                Priority = 4,
                LevelAddition = 0
            },
            ["Rootbound Delver"] = {
                Priority = 2,
                LevelAddition = 0
            }
        },
        Glint = v1,
        Enemies = v1
    },

    Effect = function() -- Line: 67, Name: Effect
    end
};