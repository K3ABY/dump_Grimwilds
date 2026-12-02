-- Decompiled with Potassium's decompiler.

local v1 = {
    Puffcap = {
        Priority = 2,
        LevelAddition = 0
    },
    Wolf = {
        Priority = 3,
        LevelAddition = 0
    },
    Spider = {
        Priority = 3,
        LevelAddition = 0
    },
    ["Hollowed Stag"] = {
        Priority = 1,
        LevelAddition = 0
    },
    ["Carrion Raven"] = {
        Priority = 2,
        LevelAddition = 0
    }
};

return require(game.ReplicatedStorage.Classes.PendingVersion)({
    MapIdentifier = "ForestWolfDen",
    MapType = "Combat",
    MapName = "Hold the Ward-Stone",
    MapZone = "Forest",
    Category = "Neutral",
    EncounterType = "Event",
    Pending = true,
    MinProgress = 4,
    MaxProgress = 12,
    Weight = 8,
    Unique = true,
    Difficulty = 4,
    Description = "An old shrine stone still holds back the rot, but something is gnawing at it from the dark.",
    NightDescription = "Pale runes flicker in the trees. The light is going out.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "A standing stone rises from a ring of moss, carved with runes that glow a cold, pale blue. Past it, the forest is grey and dead. You can hear the Hollowed testing the edge of the ward, and the runes flicker every time they do.",
        Scene = {
            Set = "WardStone"
        },
        Options = { {
                Text = "Defend the stone",
                Target = "Stone",
                Beat = "Defend",
                Dialogue = "You put your backs to the shrine. The runes brighten, as if the stone knows. Then the treeline starts to move.",
                Options = { {
                        Text = "Hold the ward",
                        Target = "Hollowed",
                        Outcome = "Defend"
                    } }
            }, {
                Text = "Pry loose a rune",
                Target = "Rune",
                Beat = "Take",
                Dialogue = "The rune comes away warm in your hand. The ward gutters and goes out, and everything that was waiting on the other side comes at once.",
                Options = { {
                        Text = "Hold on",
                        Target = "Hollowed",
                        Outcome = "Take"
                    } }
            } }
    },
    Outcomes = {
        Defend = {
            Waves = {
                Count = 3,
                RestHeal = 0.05,
                Extra = { 0, 0, 1 },
                Text = { "The Hollowed come for the stone.", "More of them, drawn by the light.", "The last of them come all at once." }
            },
            Solo = {
                Waves = {
                    Count = 3,
                    RestHeal = 0.05,
                    Outnumbered = true,
                    Extra = { 0, 0, 1 },
                    Text = { "The Hollowed come for the stone.", "More of them, drawn by the light.", "The last of them come all at once." }
                }
            }
        },
        Take = {
            LootTable = "OreGems",
            Waves = {
                Count = 2,
                Extra = { 1, 1 },
                Text = { "The dark comes through where the ward was.", "The rest of them follow." }
            },
            Solo = {
                Waves = {
                    Count = 2,
                    Outnumbered = true,
                    Extra = { 0, 1 },
                    Text = { "The dark comes through where the ward was.", "The rest of them follow." }
                }
            },
            Items = { {
                    Item = "Gold",
                    Quantity = { 40, 60 }
                } }
        }
    },
    EnemyData = {
        Defend = v1,
        Take = v1,
        Enemies = v1
    },
    Live = {
        DialogueTree = {
            SceneImage = "rbxassetid://79907816071954",
            Dialogue = "A standing stone rises from a ring of moss, carved with runes that glow a cold, pale blue. Past it, the forest is grey and dead. Something keeps the rot on that side of the stone. You can hear the Hollowed testing the edge of the ward, and the runes flicker every time they do.",
            Options = { {
                    Text = "Defend the stone",
                    Dialogue = "You put your backs to the shrine. The runes brighten, as if the stone knows. Then the treeline starts to move.",
                    Options = { {
                            Text = "Hold the ward",
                            Outcome = "Defend"
                        } }
                } }
        },
        Outcomes = {
            Defend = {
                Waves = {
                    Count = 3,
                    RestHeal = 0.05,
                    Extra = { 0, 0, 1 },
                    Text = { "The Hollowed come for the stone.", "More of them, drawn by the light.", "The last of them come all at once." }
                },
                Solo = {
                    Waves = {
                        Count = 3,
                        RestHeal = 0.05,
                        Outnumbered = true,
                        Extra = { 0, 0, 1 },
                        Text = { "The Hollowed come for the stone.", "More of them, drawn by the light.", "The last of them come all at once." }
                    }
                }
            }
        },
        EnemyData = {
            Defend = v1,
            Enemies = v1
        }
    },

    Effect = function() -- Line: 150, Name: Effect
    end
}, script.Name);