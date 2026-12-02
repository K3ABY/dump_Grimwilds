-- Decompiled with Potassium's decompiler.

local v1 = {
    ["Hermit\'s Hound"] = {
        Priority = 4,
        LevelAddition = 0
    }
};

local function spar(p2, p3) -- Line: 7
    return {
        {
            Target = "Hermit",
            Beat = "Rise",
            Text = p3 or "Spar",
            Outcome = p2
        }
    };
end;

return require(game.ReplicatedStorage.Classes.PendingVersion)({
    MapIdentifier = "Forest3",
    MapType = "Combat",
    MapName = "Hermit\'s Hut",
    MapZone = "Forest",
    Category = "Neutral",
    EncounterType = "Event",
    MinProgress = 4,
    MaxProgress = 11,
    Weight = 8,
    Unique = true,
    Pending = true,
    MinEnemies = 1,
    Description = "Smoke rises from a crooked hut. An old man sits outside, sharpening a stick with a very large knife.",
    NightDescription = "A single lit window, deep in the trees.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "The hermit doesn\'t look up. \"Warden\'s waking. You can smell it on the wind. Sit, if you\'re staying. I\'ve tea, and I\'ve advice, and I\'ve a stick for anyone who wants to learn something.\"",
        Scene = {
            Set = "HermitHut"
        },
        Options = { {
                Text = "Drink the tea",
                Target = "Kettle",
                Beat = "Tea",
                Dialogue = "It\'s bitter and far too hot, and it goes straight to your legs. \"Good,\" he says, getting up. \"Now. Let\'s see what you\'ve got.\"",
                Options = { {
                        Text = "Spar",
                        Target = "Hermit",
                        Beat = "Rise",
                        Outcome = "Tea"
                    } }
            }, {
                Text = "Ask about the Warden",
                Target = "Hermit",
                Beat = "Ask",
                Dialogue = "\"It was the forest\'s guardian, once. Now the rot guards it. Break its totems, or it\'ll never stop healing.\" He stands. \"But talk\'s cheap. Show me you\'d last.\"",
                Options = { {
                        Text = "Spar",
                        Target = "Hermit",
                        Beat = "Rise",
                        Outcome = "Ask"
                    } }
            }, {
                Text = "Spar with him",
                Target = "Sticks",
                Beat = "Pick",
                Dialogue = "He tosses you a stick and keeps the other. \"Nobody leaves my yard without a lesson.\"",
                Options = { {
                        Text = "En garde",
                        Target = "Hermit",
                        Beat = "Rise",
                        Outcome = "Spar"
                    } }
            } }
    },
    Outcomes = {
        Tea = {
            HealPercent = 0.3
        },
        Ask = {
            WeightBonus = {
                HollowedGrove = 15
            }
        },
        Spar = {}
    },
    EnemyData = {
        Guaranteed = { "The Hermit" },
        Tea = v1,
        Ask = v1,
        Spar = v1,
        Enemies = v1
    },
    Live = {
        DialogueTree = {
            SceneImage = "rbxassetid://79907816071954",
            Dialogue = "The hermit doesn\'t look up. \"Warden\'s waking,\" he says. \"You can smell it on the wind. Sit, if you\'re staying. I\'ve tea, and I\'ve advice, and I\'ve a stick for anyone who wants to learn something.\"",
            Options = {
                {
                    Text = "Drink the tea",
                    SceneImage = "rbxassetid://79907816071954",
                    Dialogue = "It\'s bitter and far too hot, and afterwards you feel better than you have in days.",
                    Options = { {
                            Text = "Thank him",
                            Outcome = "Tea"
                        } }
                },
                {
                    Text = "Ask about the Warden",
                    SceneImage = "rbxassetid://79907816071954",
                    Dialogue = "\"It was the forest\'s guardian, once. Now the rot guards it. Break its totems, or it\'ll never stop healing. The hollowed places will show you the way.\"",
                    Options = { {
                            Text = "Remember that",
                            Outcome = "Lore"
                        } }
                },
                {
                    Text = "Spar with him",
                    Rolls = { {
                            Weight = 60,
                            Dialogue = "He\'s faster than he looks. Much faster. By the end you\'re bruised all over, but you understand where you were leaving yourself open.",
                            Options = { {
                                    Text = "Bow",
                                    Outcome = "Lesson"
                                } }
                        }, {
                            Weight = 40,
                            Dialogue = "The stick catches you across the ribs, then the knee, then the ribs again. \"Keep your guard up,\" he says, helpfully. You will. You really will.",
                            Options = { {
                                    Text = "Limp away",
                                    Outcome = "Thrashed"
                                } }
                        } }
                }
            }
        },
        Outcomes = {
            Tea = {
                NoCombat = true,
                HealPercent = 0.4
            },
            Lore = {
                NoCombat = true,
                WeightBonus = {
                    HollowedGrove = 15
                }
            },
            Lesson = {
                NoCombat = true,
                BoonName = "HermitLesson",
                StatBonus = {
                    PhysDamage = 5
                }
            },
            Thrashed = {
                NoCombat = true,
                DamagePercent = 0.15,
                BoonName = "HermitGuard",
                StatBonus = {
                    BlockChance = 3
                }
            }
        },
        EnemyData = {
            Enemies = {
                ["Bandit Thief"] = {
                    Priority = 2,
                    LevelAddition = 0
                },
                ["Bandit Duelist"] = {
                    Priority = 2,
                    LevelAddition = 0
                }
            }
        }
    },

    Effect = function() -- Line: 139, Name: Effect
    end
}, script.Name);