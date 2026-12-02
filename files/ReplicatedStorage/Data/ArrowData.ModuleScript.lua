-- Decompiled with Potassium's decompiler.

local u1 = {
    Slots = 3,
    Moves = {
        QuickShot = "Single",
        AimedShot = "Single",
        FallBack = "Single",
        ArrowRain = "Rain",
        MarkedForDeath = "Ult"
    },
    RarityOrder = { "Common", "Rare", "Legendary" },
    RarityColours = {
        Common = Color3.fromRGB(216, 207, 184),
        Rare = Color3.fromRGB(143, 186, 245),
        Legendary = Color3.fromRGB(240, 196, 110)
    },
    Arrows = {
        Bounty = {
            Name = "Bounty Arrow",
            Rarity = "Common",
            Weight = 12,
            Icon = "92754114565092",
            Description = "If the target dies before your next turn, 2 arrows go into your quiver.",
            Tint = Color3.fromRGB(236, 200, 96),
            Values = {
                Single = {
                    Arrows = 2
                },
                Rain = {
                    Arrows = 1,
                    Max = 2
                },
                Ult = {
                    Arrows = 2
                }
            }
        },
        Gambit = {
            Name = "Gambit Arrow",
            Rarity = "Common",
            Weight = 12,
            Icon = "108535445599194",
            Description = "Damage rolls between x{Low} and x{High}.",
            Tint = Color3.fromRGB(200, 120, 230),
            Values = {
                Single = {
                    Low = 0.5,
                    High = 2.5
                },
                Rain = {
                    Low = 0.6,
                    High = 1.8
                },
                Ult = {
                    Low = 0.75,
                    High = 2
                }
            }
        },
        Cluster = {
            Name = "Cluster Arrow",
            Rarity = "Common",
            Weight = 12,
            Icon = "94432649583169",
            Description = "Breaks into {Count} arrows that hit random enemies for {Percent}.",
            Tint = Color3.fromRGB(230, 150, 90),
            Values = {
                Single = {
                    Count = 3,
                    Percent = 30
                },
                Rain = {
                    Count = 1,
                    Percent = 30
                },
                Ult = {
                    Count = 3,
                    Percent = 30
                }
            }
        },
        Grudge = {
            Name = "Grudge Arrow",
            Rarity = "Common",
            Weight = 12,
            Icon = "83599047746124",
            Description = "Deals bonus damage equal to {Percent} of what the target dealt on its last turn.",
            Tint = Color3.fromRGB(200, 70, 70),
            Values = {
                Single = {
                    Percent = 50,
                    Cap = 100
                },
                Rain = {
                    Percent = 50,
                    Cap = 100
                },
                Ult = {
                    Percent = 50,
                    Cap = 100
                }
            }
        },
        Ricochet = {
            Name = "Ricochet Arrow",
            Rarity = "Common",
            Weight = 12,
            Icon = "95777100987782",
            Description = "The hit bounces to another enemy for {Percent}.",
            Tint = Color3.fromRGB(150, 220, 200),
            Values = {
                Single = {
                    Percent = 50
                },
                Rain = {
                    Percent = 20
                },
                Ult = {
                    Percent = 50
                }
            }
        },
        Explosive = {
            Name = "Explosive Arrow",
            Rarity = "Rare",
            Weight = 8,
            Icon = "95143455959603",
            Description = "Explodes for {Percent} of the hit on the target and the enemies beside it.",
            Tint = Color3.fromRGB(255, 120, 40),
            Values = {
                Single = {
                    Percent = 40
                },
                Rain = {
                    Percent = 20
                },
                Ult = {
                    Percent = 40
                }
            }
        },
        Tether = {
            Name = "Tether Arrow",
            Rarity = "Rare",
            Weight = 8,
            Icon = "134712831421350",
            Description = "Links the target to another enemy for {Turns} turns. {Percent} of the damage either takes is copied to the other.",
            Tint = Color3.fromRGB(120, 200, 255),
            Values = {
                Single = {
                    Turns = 2,
                    Percent = 30
                },
                Rain = {
                    Turns = 2,
                    Percent = 20
                },
                Ult = {
                    Turns = 2,
                    Percent = 30
                }
            }
        },
        Thief = {
            Name = "Thief Arrow",
            Rarity = "Rare",
            Weight = 8,
            Icon = "132154240440068",
            Description = "Steals one buff from the target.",
            Tint = Color3.fromRGB(110, 210, 120),
            Values = {
                Single = {
                    Max = 1
                },
                Rain = {
                    Max = 3
                },
                Ult = {
                    Max = 1
                }
            }
        },
        Decoy = {
            Name = "Decoy Arrow",
            Rarity = "Rare",
            Weight = 8,
            Icon = "127084377861729",
            Description = "Leaves a decoy that takes the next attack meant for you.",
            Tint = Color3.fromRGB(190, 190, 205),
            Values = {
                Single = {},
                Rain = {},
                Ult = {}
            }
        },
        Hunters = {
            Name = "Hunter\'s Arrow",
            Rarity = "Legendary",
            Weight = 2,
            Icon = "102571104552870",
            Description = "Fills the target\'s {@Marked} before the hit.",
            Tint = Color3.fromRGB(240, 70, 70),
            Values = {
                Single = {
                    Fill = true
                },
                Rain = {
                    Marks = 1
                },
                Ult = {
                    Fill = true
                }
            }
        },
        Homing = {
            Name = "Homing Arrow",
            Rarity = "Legendary",
            Weight = 2,
            Icon = "101210738353066",
            Description = "Damage that missed is fired again at the most Marked enemy.",
            Tint = Color3.fromRGB(255, 230, 120),
            Values = {
                Single = {
                    Percent = 100
                },
                Rain = {
                    Percent = 50
                },
                Ult = {
                    Percent = 100
                }
            }
        },
        Phantom = {
            Name = "Phantom Arrow",
            Rarity = "Legendary",
            Weight = 1.8,
            Icon = "125908470398563",
            Description = "The move fires a second time for {Percent} damage.",
            Tint = Color3.fromRGB(170, 230, 255),
            Values = {
                Single = {
                    Percent = 75
                },
                Rain = {
                    Percent = 50
                },
                Ult = {
                    Percent = 60,
                    NoHeadshot = true
                }
            }
        },
        Splitting = {
            Name = "Splitting Arrow",
            Rarity = "Legendary",
            Weight = 1.6,
            Icon = "74627549900818",
            Description = "Splits into one arrow per enemy, each at full damage.",
            Tint = Color3.fromRGB(255, 255, 255),
            Values = {
                Single = {
                    Percent = 100
                },
                Rain = {
                    Barrages = 2
                },
                Ult = {
                    Percent = 50
                }
            }
        },
        Wildcard = {
            Name = "Wildcard Arrow",
            Rarity = "Legendary",
            Weight = 0.6,
            Icon = "116679944366077",
            Description = "Copies 2 or 3 random arrows.",
            Tint = Color3.fromRGB(255, 160, 220),
            Values = {
                Single = {
                    Two = 70
                },
                Rain = {
                    Two = 70
                },
                Ult = {
                    Two = 70
                }
            }
        }
    },
    Order = { "Bounty", "Gambit", "Cluster", "Grudge", "Ricochet", "Explosive", "Tether", "Thief", "Decoy", "Hunters", "Homing", "Phantom", "Splitting", "Wildcard" }
};

function u1.Kind(p2) -- Line: 55
    -- upvalues: u1 (copy)
    return u1.Moves[p2];
end;

function u1.Value(p3, p4, p5) -- Line: 59
    -- upvalues: u1 (copy)
    local v6 = u1.Arrows[p3];
    local v7 = v6 and v6.Values and v6.Values[u1.Moves[p4] or "Single"];

    if v7 then
        v7 = v7[p5];
    end;

    return v7;
end;

function u1.Roll(p8) -- Line: 66
    -- upvalues: u1 (copy)
    local v9 = 0;

    for _, v in ipairs(u1.Order) do
        if not (p8 and p8[v]) then
            v9 = v9 + u1.Arrows[v].Weight;
        end;
    end;

    local v10 = math.random() * v9;

    for _, v in ipairs(u1.Order) do
        if not (p8 and p8[v]) then
            v10 = v10 - u1.Arrows[v].Weight;

            if v10 <= 0 then
                return v;
            end;
        end;
    end;

    return u1.Order[1];
end;

function u1.FormatDescription(p11, p12) -- Line: 85
    -- upvalues: u1 (copy)
    local v13 = u1.Arrows[p11];

    if not v13 then
        return "";
    end;

    local u14 = v13.Values[u1.Moves[p12] or "Single"] or (v13.Values.Single or {});

    return v13.Description:gsub("{(%w+)}", function(p15) -- Line: 90
        -- upvalues: u14 (copy)
        local v16 = u14[p15];

        if v16 == nil then
            return "{" .. p15 .. "}";
        end;

        if p15 == "Percent" or p15 == "Cap" then
            return tostring(v16) .. "%";
        end;

        return tostring(v16);
    end);
end;

return u1;