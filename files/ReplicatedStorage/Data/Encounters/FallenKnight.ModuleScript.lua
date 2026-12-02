-- Decompiled with Potassium's decompiler.

local v1 = {
    Wolf = {
        Priority = 4,
        LevelAddition = 0
    }
};

local function fight(p2) -- Line: 7
    return {
        {
            Text = "Face him",
            Target = "Knight",
            Beat = "Rise",
            Outcome = p2
        }
    };
end;

return require(game.ReplicatedStorage.Classes.PendingVersion)({
    MapIdentifier = "Forest2",
    MapType = "Combat",
    MapName = "Fallen Knight",
    MapZone = "Forest",
    Category = "Neutral",
    EncounterType = "Event",
    MinProgress = 5,
    MaxProgress = 11,
    Weight = 7,
    Unique = true,
    Pending = true,
    MinEnemies = 2,
    Description = "A knight in rusted armour sits against a tree, long dead. His shield is still strapped to his arm.",
    NightDescription = "Moonlight glinting off old steel.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "A dead knight lies against the old tree. His shield bears the ward rune.",
        Scene = {
            Set = "FallenKnight"
        },
        Options = { {
                Text = "Take his gear",
                Target = "Shield",
                Beat = "Take",
                Dialogue = "The shield comes free. The air goes cold, and something rises out of the rust.",
                Options = { {
                        Text = "Face him",
                        Target = "Knight",
                        Beat = "Rise",
                        Outcome = "Take"
                    } }
            }, {
                Text = "Bury him",
                Target = "Earth",
                Beat = "Bury",
                Dialogue = "You lay the last stone and feel steadier for it. Behind you, armour creaks.",
                Options = { {
                        Text = "Face him",
                        Target = "Knight",
                        Beat = "Rise",
                        Outcome = "Bury"
                    } }
            } }
    },
    Outcomes = {
        Take = {
            Items = { {
                    Item = "Iron",
                    Quantity = { 3, 4 }
                }, {
                    Item = "Scrap",
                    Quantity = 2
                } }
        },
        Bury = {
            HealPercent = 0.15
        }
    },
    EnemyData = {
        Guaranteed = { "Fallen Knight" },
        Take = v1,
        Bury = v1,
        Enemies = v1
    },
    Live = {
        DialogueTree = {
            SceneImage = "rbxassetid://79907816071954",
            Dialogue = "Moss has grown over the knight\'s greaves and a bird has nested in his helm. His shield bears the same rune as the old ward-stones.",
            Options = { {
                    Text = "Take his gear",
                    Rolls = { {
                            Weight = 60,
                            Dialogue = "The straps crumble at a touch. Most of it is rust, but there\'s good iron under the worst of it.",
                            Options = { {
                                    Text = "Take it",
                                    Outcome = "Salvage"
                                } }
                        }, {
                            Weight = 40,
                            Dialogue = "As the shield comes free, a cold wind rises out of nowhere. For a moment you feel the knight\'s grip on your arm, and his oath settles on your shoulders, heavy as the armour.",
                            Options = { {
                                    Text = "Bear it",
                                    Outcome = "Oath"
                                } }
                        } }
                }, {
                    Text = "Bury him",
                    SceneImage = "rbxassetid://79907816071954",
                    Dialogue = "It takes a long time. When you\'re done, the clearing feels quieter, and you feel steadier for having done it.",
                    Options = { {
                            Text = "Pay your respects",
                            Outcome = "Burial"
                        } }
                } }
        },
        Outcomes = {
            Salvage = {
                NoCombat = true,
                Items = { {
                        Item = "Iron",
                        Quantity = { 3, 4 }
                    }, {
                        Item = "Scrap",
                        Quantity = 2
                    } }
            },
            Oath = {
                NoCombat = true,
                DamagePercent = 0.2,
                BoonName = "KnightOath",
                StatBonus = {
                    BlockChance = 3,
                    BlockAmount = 5
                },
                Items = { {
                        Item = "Iron",
                        Quantity = 2
                    } }
            },
            Burial = {
                NoCombat = true,
                HealPercent = 0.15,
                BoonName = "HonoredDead",
                StatBonus = {
                    MaxHealth = 5
                }
            }
        },
        EnemyData = {
            Enemies = {
                Wolf = {
                    Priority = 4,
                    LevelAddition = 0
                }
            }
        }
    },

    Effect = function() -- Line: 125, Name: Effect
    end
}, script.Name);