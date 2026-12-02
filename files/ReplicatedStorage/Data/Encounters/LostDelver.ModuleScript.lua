-- Decompiled with Potassium's decompiler.

local v1 = {
    ["Blightroot Tendril"] = {
        Priority = 2,
        LevelAddition = 0
    },
    ["Mirethirst Leech"] = {
        Priority = 2,
        LevelAddition = 0
    },
    Lurecrawler = {
        Priority = 2,
        LevelAddition = 0
    }
};
local v2 = { "The roots tighten, and things in the water turn toward his light.", "More of them, drawn by the lamp." };

return {
    MapIdentifier = "DrownedGalleries",
    MapVariant = "LostDelver",
    MapType = "Combat",
    MapName = "The Lost Delver",
    MapZone = "HollowBelow",
    Category = "Neutral",
    EncounterType = "Event",
    MinProgress = 3,
    Weight = 8,
    Unique = true,
    Description = "A delver\'s lamp still burns inside a cocoon of roots. Someone is calling from in there.",
    NightDescription = "A lamp glows inside the roots, and a voice begs in the dark.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "A delver is buried to the chest in a cocoon of living root, his lamp still lit on his helmet. \"Cut me loose,\" he croaks. \"Please. They feed on whatever the roots hold.\" Something in the black water has already seen his light.",
        Options = { {
                Text = "Cut him free",
                Dialogue = "You put your blades to the roots. They tighten as if they felt it, and the water starts to move.",
                Options = { {
                        Text = "Hold them off",
                        Outcome = "Free"
                    } }
            }, {
                Text = "Take his lamp and go",
                Dialogue = "You pull the lamp from his helmet and turn away. He screams after you. The light in your hand draws every crawler in the hollow.",
                Options = { {
                        Text = "Fight",
                        Outcome = "Lamp"
                    } }
            } }
    },
    Outcomes = {
        Free = {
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
        Lamp = {
            Items = { {
                    Item = "Gold",
                    Quantity = { 20, 35 }
                } }
        }
    },
    EnemyData = {
        Guaranteed = { "Blightroot Tendril" },
        Free = v1,
        Lamp = {
            Lurecrawler = {
                Priority = 4,
                LevelAddition = 0
            },
            ["Mirethirst Leech"] = {
                Priority = 1,
                LevelAddition = 0
            }
        },
        Enemies = v1
    },

    Effect = function() -- Line: 78, Name: Effect
    end
};