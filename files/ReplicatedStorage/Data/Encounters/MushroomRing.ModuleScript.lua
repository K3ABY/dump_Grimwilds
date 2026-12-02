-- Decompiled with Potassium's decompiler.

local v1 = {
    Puffcap = {
        Priority = 4,
        LevelAddition = 0
    }
};

local function wake(p2) -- Line: 7
    return {
        {
            Text = "Hold your ground",
            Target = "Host",
            Beat = "Wake",
            Outcome = p2
        }
    };
end;

return require(game.ReplicatedStorage.Classes.PendingVersion)({
    MapIdentifier = "Forest3",
    MapType = "Combat",
    MapName = "Mushroom Ring",
    MapZone = "Forest",
    Category = "Neutral",
    EncounterType = "Event",
    MinProgress = 2,
    MaxProgress = 11,
    Weight = 8,
    Unique = true,
    Pending = true,
    MinEnemies = 2,
    Description = "A perfect ring of pale, glowing mushrooms. The air inside it is warm and smells of honey.",
    NightDescription = "A soft violet glow on the forest floor.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "The mushrooms pulse with a slow light, like breathing. Stories say never to step inside a ring like this. Stories say a lot of things.",
        Scene = {
            Set = "MushroomRing"
        },
        Options = { {
                Text = "Eat one",
                Target = "Cap",
                Beat = "Eat",
                Dialogue = "Sweet as honey. The colours start to slide, and in the middle of the ring something opens its eyes.",
                Options = { {
                        Text = "Hold your ground",
                        Target = "Host",
                        Beat = "Wake",
                        Outcome = "Eat"
                    } }
            }, {
                Text = "Harvest the caps",
                Target = "Ring",
                Beat = "Harvest",
                Dialogue = "You pick from the edge of the ring. The ground shivers under your hands, and the middle of the ring starts to rise.",
                Options = { {
                        Text = "Hold your ground",
                        Target = "Host",
                        Beat = "Wake",
                        Outcome = "Harvest"
                    } }
            } }
    },
    Outcomes = {
        Eat = {},
        Harvest = {
            Items = { {
                    Item = "Glowcap",
                    Quantity = { 2, 3 }
                } }
        }
    },
    EnemyData = {
        Guaranteed = { "Ring Host" },
        Eat = v1,
        Harvest = v1,
        Enemies = v1
    },
    Live = {
        Category = "Passive",
        NightDescription = "A soft green glow on the forest floor.",
        DialogueTree = {
            SceneImage = "rbxassetid://79907816071954",
            Dialogue = "The mushrooms pulse with a slow light, like breathing. Stories say you should never step inside a ring like this. Stories say a lot of things.",
            Options = { {
                    Text = "Eat one",
                    Rolls = { {
                            Weight = 40,
                            Dialogue = "Warmth floods your limbs. Your heartbeat slows and steadies, and your wounds stop aching.",
                            Options = { {
                                    Text = "Stand up",
                                    Outcome = "Vigor"
                                } }
                        }, {
                            Weight = 35,
                            Dialogue = "The world tilts. You spend a miserable few minutes on your knees in the moss before it passes.",
                            Options = { {
                                    Text = "Stagger on",
                                    Outcome = "Sick"
                                } }
                        }, {
                            Weight = 25,
                            Dialogue = "For a moment you can see every gap in every leaf, every weak point in every bark. The feeling fades, but not entirely.",
                            Options = { {
                                    Text = "Blink it away",
                                    Outcome = "Sight"
                                } }
                        } }
                }, {
                    Text = "Harvest the caps",
                    SceneImage = "rbxassetid://79907816071954",
                    Dialogue = "You pick them carefully from the outside of the ring. Traders pay well for these.",
                    Options = { {
                            Text = "Pack them up",
                            Outcome = "Harvest"
                        } }
                } }
        },
        Outcomes = {
            Vigor = {
                NoCombat = true,
                HealPercent = 0.2,
                BoonName = "RingVigor",
                StatBonus = {
                    MaxHealth = 5
                }
            },
            Sick = {
                NoCombat = true,
                DamagePercent = 0.2
            },
            Sight = {
                NoCombat = true,
                BoonName = "RingSight",
                StatBonus = {
                    CritChance = 4
                }
            },
            Harvest = {
                NoCombat = true,
                Items = { {
                        Item = "Glowcap",
                        Quantity = { 2, 3 }
                    } }
            }
        },
        EnemyData = {
            Enemies = {
                Spider = {
                    Priority = 4,
                    LevelAddition = 0
                }
            }
        }
    },

    Effect = function() -- Line: 128, Name: Effect
    end
}, script.Name);