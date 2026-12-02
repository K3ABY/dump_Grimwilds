-- Decompiled with Potassium's decompiler.

return require(game.ReplicatedStorage.Classes.PendingVersion)({
    MapIdentifier = "Forest1",
    MapType = "Combat",
    MapName = "The Wounded Elk",
    MapZone = "Forest",
    Category = "Neutral",
    EncounterType = "Event",
    Pending = true,
    MinProgress = 2,
    MaxProgress = 10,
    Weight = 7,
    Unique = true,
    Difficulty = 4,
    Description = "Pale light between the trees, and men shouting. Something holy is bleeding gold.",
    NightDescription = "A white glow in the dark woods, and torches circling it.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "A great white elk lies in the ferns with an arrow in its flank and a snare biting into one leg. Its blood runs gold. Bandits are closing in with rope and saws, already arguing over what the antlers will fetch. The elk lifts its head and looks straight at you.",
        Scene = {
            Set = "DivineElk"
        },
        Options = { {
                Text = "Defend the elk",
                Target = "Elk",
                Beat = "Defend",
                Dialogue = "You step between the elk and the bandits. Their leader whistles, and more of them come crashing out of the trees.",
                Options = { {
                        Text = "Hold the line",
                        Target = "Bandits",
                        Outcome = "Defend"
                    } }
            }, {
                Text = "Cut the snare",
                Target = "Snare",
                Beat = "Free",
                Dialogue = "The wire parts. The elk heaves itself up, touches its nose to your shoulder, and is gone into the trees. The bandits watch their prize go, then turn on you.",
                Options = { {
                        Text = "Fight",
                        Target = "Bandits",
                        Outcome = "Free"
                    } }
            } }
    },
    Outcomes = {
        Defend = {
            Waves = {
                Count = { 2, 3 },
                Extra = { 0, 1, 1 },
                Text = { "Bandits close in on the wounded elk.", "More bandits break from the treeline.", "Their leader sends in the last of them." }
            },
            SceneProps = { {
                    Prop = "Divine Elk",
                    Anchor = "Party",
                    Behind = 10,
                    Depth = 2,
                    Turn = 0.45,
                    Frame = true,
                    Scale = 1.2,
                    Animation = "ElkLie",
                    Ambience = "WoundedElk"
                } },
            Items = { {
                    Item = "Elk Horn",
                    Quantity = 1,
                    ToStash = true
                } }
        },
        Free = {
            MinEnemies = 3,
            HealPercent = 0.25,
            Items = { {
                    Item = "Gold",
                    Quantity = { 25, 40 }
                } }
        }
    },
    EnemyData = {
        Defend = {
            ["Bandit Thief"] = {
                Priority = 3,
                LevelAddition = 0
            },
            ["Bandit Duelist"] = {
                Priority = 2,
                LevelAddition = 0
            }
        },
        Free = {
            ["Bandit Thief"] = {
                Priority = 3,
                LevelAddition = 1
            },
            ["Bandit Duelist"] = {
                Priority = 2,
                LevelAddition = 1
            }
        },
        Enemies = {
            ["Bandit Thief"] = {
                Priority = 3,
                LevelAddition = 0
            },
            ["Bandit Duelist"] = {
                Priority = 2,
                LevelAddition = 0
            }
        }
    },
    Live = {
        DialogueTree = {
            SceneImage = "rbxassetid://79907816071954",
            Dialogue = "A great white elk lies in the ferns with an arrow in its flank and a snare biting into one leg. Its blood runs gold. Bandits are closing in with rope and saws, already arguing over what the antlers will fetch. The elk lifts its head and looks straight at you.",
            Options = { {
                    Text = "Defend the elk",
                    Dialogue = "You step between the elk and the bandits. Their leader whistles, and more of them come crashing out of the trees.",
                    Options = { {
                            Text = "Hold the line",
                            Outcome = "Defend"
                        } }
                } }
        },
        Outcomes = {
            Defend = {
                Waves = {
                    Count = { 2, 3 },
                    Extra = { 0, 1, 1 },
                    Text = { "Bandits close in on the wounded elk.", "More bandits break from the treeline.", "Their leader sends in the last of them." }
                },
                SceneProps = { {
                        Prop = "Divine Elk",
                        Anchor = "Party",
                        Behind = 10,
                        Depth = 2,
                        Turn = 0.45,
                        Frame = true,
                        Scale = 1.2,
                        Animation = "ElkLie",
                        Ambience = "WoundedElk"
                    } },
                Items = { {
                        Item = "Elk Horn",
                        Quantity = 1,
                        ToStash = true
                    } }
            }
        },
        EnemyData = {
            Defend = {
                ["Bandit Thief"] = {
                    Priority = 3,
                    LevelAddition = 0
                },
                ["Bandit Duelist"] = {
                    Priority = 2,
                    LevelAddition = 0
                }
            },
            Enemies = {
                ["Bandit Thief"] = {
                    Priority = 3,
                    LevelAddition = 0
                },
                ["Bandit Duelist"] = {
                    Priority = 2,
                    LevelAddition = 0
                }
            }
        }
    },

    Effect = function() -- Line: 123, Name: Effect
    end
}, script.Name);