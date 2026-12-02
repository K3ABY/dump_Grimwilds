-- Decompiled with Potassium's decompiler.

local u1 = {
    Forest = {
        Map = "Forest3",
        Coin = 250,
        Escorts = {
            ["Carrion Raven"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },
    HollowBelow = {
        Map = "Glowveins",
        Coin = 400,
        Escorts = {
            ["Mawsworn Acolyte"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Mawsworn Coilhook"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    }
};

local function build(p2) -- Line: 16
    -- upvalues: u1 (copy)
    local v3 = u1[p2] or u1.Forest;
    local v4 = {
        Text = "Break it anyway",
        Target = "Shrine",
        Beat = "Break",
        Dialogue = "The seal cracks. The keeper lifts his crook.",
        Options = { {
                Text = "Fight",
                Beat = "Rise",
                Outcome = "Broken"
            } }
    };

    return {
        MapType = "Combat",
        MapName = "The Black Shrine",
        Category = "Neutral",
        EncounterType = "Event",
        MinDread = 10,
        MinProgress = 2,
        MaxProgress = 11,
        Weight = 7,
        Unique = true,
        MinEnemies = 2,
        Description = "A black shrine stamped with the seal of dread. A hooded keeper waits beside it, palm out.",
        NightDescription = "A seal glows red on a shrine in the dark. Someone hooded waits beside it.",
        MusicDay = "ForestCombatDay",
        MusicNight = "ForestCombatNight",
        MapIdentifier = v3.Map,
        MapZone = p2,
        DialogueTree = {
            SceneImage = "rbxassetid://79907816071954",
            Say = "\"The road takes its due. Pay it.\"",
            Dialogue = "The seal on the shrine is warm.",
            Scene = {
                Set = "BlackShrine"
            },
            Options = {
                {
                    Text = "Offer blood",
                    Target = "Bowl",
                    Beat = "OfferBlood",
                    Say = "\"A tenth of one of you. For all of you.\"",
                    Dialogue = "The seal waits.",
                    Options = {
                        {
                            Text = "Let it drink",
                            Target = "Bowl",
                            Say = "\"Who bleeds?\"",
                            Dialogue = "Choose who gives their blood.",
                            HeroVote = {
                                Outcome = "Blood",
                                Beat = "Drink",
                                Target = "Bowl",
                                Caption = "%s gives their blood."
                            }
                        },
                        v4
                    }
                },
                {
                    Target = "Coins",
                    Beat = "OfferCoin",
                    Dialogue = "The alms box rattles.",
                    Text = "Offer " .. v3.Coin .. " gold",
                    Say = "\"" .. v3.Coin .. " each. Short? Then blood.\"",
                    Options = {
                        {
                            Text = "Pay the toll",
                            Target = "Coins",
                            Beat = "Pay",
                            Outcome = "Coin"
                        },
                        v4
                    }
                },
                {
                    Text = "Break the shrine",
                    Target = "Shrine",
                    Beat = "Break",
                    Dialogue = "The seal cracks. The keeper lifts his crook.",
                    Options = { {
                            Text = "Fight",
                            Beat = "Rise",
                            Outcome = "Broken"
                        } }
                }
            }
        },
        Outcomes = {
            Blood = {
                NoCombat = true,
                DreadPrice = "Blood",
                DreadRelic = 2,
                DreadSource = "BlackShrine"
            },
            Coin = {
                NoCombat = true,
                DreadPrice = "Coin",
                DreadRelic = 2,
                DreadSource = "BlackShrine",
                CoinPrice = v3.Coin
            },
            Broken = {
                DreadRelic = 3,
                DreadSource = "BlackShrine",
                Items = { {
                        Item = "Gold",
                        Quantity = { 30, 45 }
                    } }
            }
        },
        EnemyData = {
            Guaranteed = { "Shrinekeeper" },
            Broken = v3.Escorts,
            Enemies = v3.Escorts
        },

        Effect = function() -- Line: 110, Name: Effect
        end
    };
end;

local v5 = build("Forest");
v5.Build = build;

return v5;