-- Decompiled with Potassium's decompiler.

local v1 = {
    ["Snatch Gob"] = {
        Priority = 4,
        LevelAddition = 0
    },
    ["Pot Gob"] = {
        Priority = 3,
        LevelAddition = 0
    },
    ["Dart Gob"] = {
        Priority = 2,
        LevelAddition = 0
    },
    ["Brew Gob"] = {
        Priority = 2,
        LevelAddition = 0
    }
};
local v2 = { "Cup1", "Cup2", "Cup3" };
local v3 = { "Left cup", "Middle cup", "Right cup" };
local u4 = { {
        Weight = 45,
        Beat = "Hushed",
        Say = "\"Cheat? Me?\"",
        Dialogue = "He eyes your weapons. The ferns go quiet, and he shoves coins across the crate.",
        Options = { {
                Text = "Take the coins",
                Target = "Coins",
                Beat = "TakeCoins",
                Outcome = "Hushed"
            } }
    }, {
        Weight = 55,
        Beat = "Whistle",
        Dialogue = "He whistles through two fingers. The ferns come alive with knives.",
        Options = { {
                Text = "Fight",
                Beat = "Ambush",
                Outcome = "Jumped"
            } }
    } };
local u5 = {
    Text = "Kick the crate",
    Target = "Crate",
    Beat = "Kick",
    Dialogue = "The crate tips and a fat purse thumps out. The goblin shrieks.",
    Options = { {
            Text = "Fight for the purse",
            Target = "Purse",
            Beat = "Ambush",
            Outcome = "Flipped"
        } }
};

local function lostOptions(p6) -- Line: 36
    -- upvalues: u4 (copy), u5 (copy)
    return {
        {
            Text = "Pay up and go",
            Target = "Trail",
            Beat = "PayUp",
            Outcome = p6
        },
        {
            Text = "Call him a cheat",
            Target = "Goblin",
            Rolls = u4
        },
        u5
    };
end;

return {
    MapIdentifier = "Forest1",
    MapType = "Combat",
    MapName = "The Shell Game",
    MapZone = "Forest",
    Category = "Neutral",
    EncounterType = "Event",
    MinProgress = 1,
    MaxProgress = 10,
    Weight = 8,
    Unique = true,
    MinEnemies = 2,
    Description = "A goblin squats behind a crate with three clay cups, calling out to anyone who passes.",
    NightDescription = "A candle on a crate, and someone shuffling cups beside it.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Say = "\"Find the pea, win my coin! Twenty a go!\"",
        Dialogue = "Something in the ferns giggles.",
        Scene = {
            Set = "ShellGame"
        },
        Options = {
            {
                Text = "Bet 20 gold",
                Target = "Coins",
                Beat = "Bet",
                Say = "\"Watch the pea...\"",
                Dialogue = "Pick a cup.",
                Pick = {
                    Shuffle = "Honest",
                    Targets = v2,
                    Labels = v3
                },
                Found = {
                    Say = "\"Beginner\'s luck.\"",
                    Dialogue = "There\'s the pea. His ears go flat.",
                    Options = {
                        {
                            Text = "Take the winnings",
                            Target = "Coins",
                            Beat = "TakeCoins",
                            Outcome = "Won"
                        },
                        {
                            Text = "Double or nothing",
                            Say = "\"Again, then!\"",
                            Dialogue = "The cups blur. Pick one.",
                            Target = v2,
                            Pick = {
                                Shuffle = "Rigged",
                                Targets = v2,
                                Labels = v3
                            },
                            Found = {
                                Dialogue = "Pea. He tips most of his pouch into your hands.",
                                Options = { {
                                        Text = "Leave while you\'re ahead",
                                        Target = "Trail",
                                        Beat = "TakeCoins",
                                        Outcome = "WonBig"
                                    } }
                            },
                            Missed = {
                                Dialogue = "Empty. All three. The pea drops out of his sleeve, and he winks.",
                                Options = lostOptions("LostBig")
                            }
                        }
                    }
                },
                Missed = {
                    Say = "\"So close!\"",
                    Dialogue = "Empty. He lifts the other cup, and there\'s the pea.",
                    Options = lostOptions("Lost")
                }
            },
            {
                Text = "Call him a cheat",
                Target = "Goblin",
                Rolls = u4
            },
            u5
        }
    },
    Outcomes = {
        Won = {
            NoCombat = true,
            PerHero = true,
            Items = { {
                    Item = "Gold",
                    Quantity = { 20, 20 }
                } }
        },
        WonBig = {
            NoCombat = true,
            PerHero = true,
            Items = { {
                    Item = "Gold",
                    Quantity = { 60, 60 }
                } }
        },
        Lost = {
            NoCombat = true,
            GoldCost = 20
        },
        LostBig = {
            NoCombat = true,
            GoldCost = 20
        },
        Hushed = {
            NoCombat = true,
            Items = { {
                    Item = "Gold",
                    Quantity = { 15, 25 }
                } }
        },
        Jumped = {
            Items = { {
                    Item = "Gold",
                    Quantity = { 25, 35 }
                } }
        },
        Flipped = {
            Items = { {
                    Item = "Gold",
                    Quantity = { 70, 100 }
                } }
        }
    },
    EnemyData = {
        Guaranteed = { "Goblin Swindler" },
        Jumped = v1,
        Flipped = v1,
        Enemies = v1
    },

    Effect = function() -- Line: 145, Name: Effect
    end
};