-- Decompiled with Potassium's decompiler.

local v1 = {
    ["Rootbound Delver"] = {
        Priority = 2,
        LevelAddition = 0
    },
    ["Mirethirst Leech"] = {
        Priority = 2,
        LevelAddition = 0
    },
    ["Stillwater Wraith"] = {
        Priority = 2,
        LevelAddition = 0
    },
    ["Amberback Thrall"] = {
        Priority = 1,
        LevelAddition = 0
    },
    Lampwhelk = {
        Priority = 1,
        LevelAddition = 0
    }
};
local v2 = { "The First Gallery. The cage shudders to a stop and something is waiting.", "The Drowned Gallery. Black water to the knees, and things rising out of it.", "The Bottom. The delvers never got this far. Their treasure did." };

return {
    MapIdentifier = "DrownedGalleries",
    MapVariant = "DelversLift",
    MapType = "Combat",
    MapName = "The Delvers\' Lift",
    MapZone = "HollowBelow",
    Category = "Neutral",
    EncounterType = "Event",
    MinProgress = 6,
    Weight = 8,
    Unique = true,
    Description = "An old lift cage still hangs over the galleries the delvers flooded and left. Their haul is somewhere at the bottom.",
    NightDescription = "Chains creak in the dark above a black shaft.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "A rusted cage hangs from a chain over a shaft, its winch still wound. Painted on the frame, in a delver\'s hand: THREE GALLERIES. HAUL AT THE BOTTOM. DO NOT STOP. Beside it, worn stairs lead down to a single gallery, and you can hear picks scraping there.",
        Options = { {
                Text = "Ride the lift down",
                Dialogue = "You crowd into the cage and kick the brake loose. The chain screams, and the dark rushes up to meet you.",
                Options = { {
                        Text = "Descend",
                        Outcome = "Ride"
                    } }
            }, {
                Text = "Cut the rope and take the stairs",
                Dialogue = "You cut the cage loose and listen to it fall a long, long way. Then you take the stairs, toward the picks.",
                Options = { {
                        Text = "Fight",
                        Outcome = "Stairs"
                    } }
            } }
    },
    Outcomes = {
        Ride = {
            Waves = {
                Count = 3,
                RestHeal = 0.05,
                Extra = { 0, 0, 1 },
                Text = v2
            },
            Solo = {
                Waves = {
                    Count = 3,
                    RestHeal = 0.05,
                    Outnumbered = true,
                    Extra = { 0, 0, 0 },
                    Text = v2
                }
            },
            WaveBonus = {
                From = 1,
                LootTable = "SunkenCache",
                Gold = { 15, 25 }
            }
        },
        Stairs = {
            Items = { {
                    Item = "Gold",
                    Quantity = { 25, 40 }
                } }
        }
    },
    EnemyData = {
        Ride = v1,
        Stairs = {
            ["Rootbound Delver"] = {
                Priority = 4,
                LevelAddition = 0
            },
            Lurecrawler = {
                Priority = 1,
                LevelAddition = 0
            }
        },
        Enemies = v1
    },

    Effect = function() -- Line: 81, Name: Effect
    end
};