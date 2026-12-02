-- Decompiled with Potassium's decompiler.

local v1 = {
    ["Bandit Thief"] = {
        Priority = 2,
        LevelAddition = 0
    },
    ["Bandit Duelist"] = {
        Priority = 2,
        LevelAddition = 0
    }
};
local v2 = { {
        Name = "Wolf",
        Count = 2,
        Label = "PACK",
        HealthScale = 0.8,
        Actions = { "WolfSwipe", "WolfBite" }
    } };

local function hunt(p3) -- Line: 12
    return {
        {
            Text = "Poachers!",
            Target = "Pack",
            Beat = "Hunt",
            Outcome = p3
        }
    };
end;

return require(game.ReplicatedStorage.Classes.PendingVersion)({
    MapIdentifier = "Forest3",
    MapType = "Combat",
    MapName = "The Pack Remembers",
    MapZone = "Forest",
    Category = "Neutral",
    EncounterType = "Event",
    Unique = true,
    Pending = true,
    FlagDelay = 3,
    ForceWhenReady = true,
    MinEnemies = 3,
    Description = "Grey shapes pace alongside you through the trees. They\'re not hunting. One of them has a limp.",
    NightDescription = "Eyes in the dark, keeping pace. Not closing in.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    RequiresFlags = { "WolfFriend" },
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "A wolf pack steps out of the trees and stops a short distance away. At the front, a young wolf with a scarred hind leg. It drops something at your feet and waits.",
        Scene = {
            Set = "PackRemembers"
        },
        Options = { {
                Text = "Stand still",
                Target = "Pup",
                Beat = "Gift",
                Rolls = { {
                        Weight = 60,
                        Dialogue = "It\'s a fresh kill, and more than you need. Then every head in the pack snaps toward the trees. Snares, voices: the men who trapped the pup are close.",
                        Options = { {
                                Text = "Poachers!",
                                Target = "Pack",
                                Beat = "Hunt",
                                Outcome = "Gift"
                            } }
                    }, {
                        Weight = 40,
                        Dialogue = "The young wolf presses its head against your hand. Then it stiffens, hackles up, and the whole pack turns to the treeline. Poachers.",
                        Options = { {
                                Text = "Poachers!",
                                Target = "Pack",
                                Beat = "Hunt",
                                Outcome = "Bond"
                            } }
                    } }
            }, {
                Text = "Follow them",
                Target = "Pack",
                Beat = "Follow",
                Dialogue = "They lead you to an old hunter\'s cache, long abandoned. Not so abandoned: its owners come crashing back through the trees, snares in hand.",
                Options = { {
                        Text = "Poachers!",
                        Target = "Pack",
                        Beat = "Hunt",
                        Outcome = "Cache"
                    } }
            } }
    },
    Outcomes = {
        Gift = {
            HealPercent = 0.2,
            Allies = v2,
            Items = { {
                    Item = "Hide",
                    Quantity = 2
                }, {
                    Item = "Fang",
                    Quantity = 1
                } }
        },
        Bond = {
            BoonName = "PackBond",
            Duration = 4,
            Allies = v2,
            StatBonus = {
                DodgeChance = 3,
                CritChance = 3
            }
        },
        Cache = {
            Allies = v2,
            Items = { {
                    Item = "Gold",
                    Quantity = { 40, 60 }
                }, {
                    Item = "Fang",
                    Quantity = 2
                } }
        }
    },
    EnemyData = {
        Gift = v1,
        Bond = v1,
        Cache = v1,
        Enemies = v1
    },
    Live = {
        DialogueTree = {
            SceneImage = "rbxassetid://79907816071954",
            Dialogue = "A wolf pack steps out of the trees and stops a short distance away. At the front, a young wolf with a scarred hind leg. It drops something at your feet and waits.",
            Options = { {
                    Text = "Stand still",
                    Rolls = { {
                            Weight = 60,
                            Dialogue = "It\'s a fresh kill, and more than you need. The pack watches you take it, then melts back into the forest.",
                            Options = { {
                                    Text = "Take it",
                                    Outcome = "Gift"
                                } }
                        }, {
                            Weight = 40,
                            Dialogue = "The young wolf pads up and presses its head against your hand. When the pack leaves, you can still hear it howling, keeping pace, for miles.",
                            Options = { {
                                    Text = "Move on",
                                    Outcome = "Bond"
                                } }
                        } }
                }, {
                    Text = "Follow them",
                    SceneImage = "rbxassetid://79907816071954",
                    Dialogue = "They lead you to an old hunter\'s cache, long abandoned, then vanish.",
                    Options = { {
                            Text = "Open it",
                            Outcome = "Cache"
                        } }
                } }
        },
        Outcomes = {
            Gift = {
                NoCombat = true,
                HealPercent = 0.2,
                Items = { {
                        Item = "Hide",
                        Quantity = 2
                    }, {
                        Item = "Fang",
                        Quantity = 1
                    } }
            },
            Bond = {
                NoCombat = true,
                BoonName = "PackBond",
                Duration = 4,
                StatBonus = {
                    DodgeChance = 3,
                    CritChance = 3
                }
            },
            Cache = {
                NoCombat = true,
                Items = { {
                        Item = "Gold",
                        Quantity = { 40, 60 }
                    }, {
                        Item = "Fang",
                        Quantity = 2
                    } }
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

    Effect = function() -- Line: 151, Name: Effect
    end
}, script.Name);