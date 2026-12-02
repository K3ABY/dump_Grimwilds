-- Decompiled with Potassium's decompiler.

local u1 = {
    Tiers = {
        Events = 10,
        Affixes = 10,
        EclipseAffixes = 25,
        BossMoves = 8,
        Pursuer = 10,
        BossTwists = 15,
        BossEscalations = 30,
        EclipseTwists = 45
    },
    Bosses = {
        ["Bandit Chief"] = {
            [8] = {
                Passives = { "DreadStoneBearer" }
            },
            [15] = {
                Passives = { "DreadFireOnTheWall" }
            },
            [30] = {
                Passives = { "DreadPassTheStone" }
            }
        },
        ["Warboss Gutsnort"] = {
            [8] = {
                Passives = { "DreadBurningPitch" }
            },
            [15] = {
                Passives = { "DreadBackInTheSaddle" }
            }
        },
        ["Vane the Red"] = {
            [8] = {
                Actions = { "VaneStandCall", "VaneStandCombo" }
            },
            [15] = {
                Passives = { "DreadRagsOfTheFallen" }
            },
            [30] = {
                Passives = { "DreadSecondDuel" }
            }
        },
        ["Dire Wolf"] = {
            [8] = {
                Actions = { "DireWolfEclipse", "DireWolfFromTheDark" },
                Passives = { "DreadEclipse" }
            },
            [15] = {
                Passives = { "DreadRunItDown" }
            },
            [30] = {
                Passives = { "DreadPackInTheDark" }
            }
        },
        ["Old Grizzle"] = {
            [8] = {
                Actions = { "GrizzleRobTheHive", "GrizzleGorge" }
            },
            [15] = {
                Passives = { "DreadStickyHoney" }
            },
            [30] = {
                Passives = { "DreadSwarmSeason" }
            }
        },
        ["Mother Spider"] = {
            [8] = {
                Actions = { "MotherEggSac" },
                Passives = { "DreadEggSac" }
            },
            [15] = {
                Actions = { "MotherDrink", "MotherDrinkDeep" }
            },
            [30] = {
                Passives = { "DreadBroodClutch" }
            }
        },
        ["Bridge Troll"] = {
            [8] = {
                Actions = { "BridgeTrollNetCast" },
                Passives = { "DreadNetCast" }
            },
            [15] = {
                Passives = { "DreadInterest" }
            },
            [30] = {
                Passives = { "DreadDebtCollector" }
            }
        },
        Wickermother = {
            [8] = {
                Actions = { "WickerThreadTheNeedle" }
            },
            [15] = {
                Passives = { "DreadBlackCandle" }
            },
            [30] = {
                Passives = { "DreadCrossStitch" }
            }
        },
        ["Hollow Monarch"] = {
            [8] = {
                Actions = { "MonarchGraft" }
            },
            [15] = {
                Passives = { "DreadHeartwood" }
            },
            [30] = {
                Passives = { "DreadTwinJudgement" }
            }
        },
        ["Blightroot Colossus"] = {
            [8] = {},
            [15] = {
                Passives = { "DreadHeartwood" }
            },
            [30] = {}
        },
        ["The Rootbound Foreman"] = {
            [8] = {
                Passives = { "DreadDoubleShift" }
            },
            [15] = {
                Passives = { "DreadDeepRoots" }
            },
            [30] = {
                Passives = { "DreadTripleShift" }
            }
        },
        ["The Ossarch"] = {
            [8] = {
                Passives = { "DreadMarkOfBone" }
            },
            [15] = {
                Passives = { "DreadSentenceOfMany" }
            },
            [30] = {
                Passives = { "DreadMarrowDeep" }
            }
        },
        Thornseer = {
            [8] = {
                Passives = { "DreadLurkingRoot" }
            },
            [15] = {
                Passives = { "DreadSpreadingMoss" }
            },
            [30] = {
                Passives = { "DreadTwoRoots" }
            }
        },
        HexMaw = {
            [8] = {
                Passives = { "DreadRavenous" }
            },
            [15] = {
                Passives = { "DreadBottomless" }
            }
        },
        Murkwyrm = {
            [8] = {
                Passives = { "DreadRegrowth" }
            },
            [15] = {
                Passives = { "DreadThirdJaw" }
            },
            [30] = {
                Passives = { "DreadGloamjawLeads" }
            }
        },
        Undercoil = {
            [8] = {
                Passives = { "DreadBlightwater" }
            },
            [15] = {
                Passives = { "DreadSecondCircle" }
            },
            [30] = {
                Passives = { "DreadTwinDrip" }
            },
            [45] = {
                Passives = { "DreadBlackSunRite" }
            }
        },
        ["Goblin King"] = {
            [8] = {
                Actions = { "GoblinKingCrownToss" }
            },
            [15] = {
                Actions = { "GoblinKingLastBanquet", "GoblinKingBanquetFeast" },
                Passives = { "DreadLastBanquet" }
            },
            [30] = {
                Passives = { "DreadHeirToTheCrown" }
            }
        }
    }
};
u1.Bosses["The Tithe-Keeper"] = {
    [8] = {
        Passives = { "DreadDoubleTithe" }
    },
    [15] = {
        Passives = { "DreadUnfreedRise" }
    }
};
u1.Bosses.Chasmjaw = {
    [8] = {
        Passives = { "DreadShortLeash" }
    },
    [15] = {
        Actions = { "ChasmClimb", "ChasmDrop" },
        Passives = { "DreadFromTheChasm" }
    }
};
u1.Bosses.Sable = {
    [8] = {
        Actions = { "SableCalledIt" }
    },
    [15] = {
        Passives = { "DreadThoughtAndMemory" }
    },
    [30] = {
        Passives = { "DreadNothingEscapesMe" }
    },
    [45] = {
        Passives = { "DreadPerfectPlan" }
    }
};
u1.Bosses.Sorrel = {
    [8] = {},
    [15] = {},
    [30] = {},
    [45] = {}
};
u1.AffixChance = {
    [10] = 0.3333333333333333,
    [15] = 0.5
};

function u1.AffixChanceAt(p2) -- Line: 127
    -- upvalues: u1 (copy)
    local v3 = -1;
    local v4 = 0;

    for i, v in pairs(u1.AffixChance) do
        if i <= (p2 or 0) and v3 < i then
            v4 = v;
            v3 = i;
        end;
    end;

    return v4;
end;

function u1.Reached(p5, p6) -- Line: 138
    -- upvalues: u1 (copy)
    local v7 = u1.Tiers[p6];
    local v8;

    if v7 == nil then
        v8 = false;
    else
        v8 = v7 <= (p5 or 0);
    end;

    return v8;
end;

function u1.BossTier(p9, p10) -- Line: 143
    -- upvalues: u1 (copy)
    local v11 = 0;

    for i in pairs(u1.Bosses[p9] or {}) do
        if i <= (p10 or 0) and v11 < i then
            v11 = i;
        end;
    end;

    return v11;
end;

function u1.BossGrants(p12, p13) -- Line: 154
    -- upvalues: u1 (copy)
    local v14 = u1.Bosses[p12];
    local v15 = {};
    local v16 = {
        Actions = {},
        Passives = {}
    };

    for i in pairs(v14 or {}) do
        if i <= (p13 or 0) then
            table.insert(v15, i);
        end;
    end;

    table.sort(v15);

    for _, v in ipairs(v15) do
        for _, v2 in ipairs(v14[v].Actions or {}) do
            table.insert(v16.Actions, v2);
        end;

        for _, v2 in ipairs(v14[v].Passives or {}) do
            table.insert(v16.Passives, v2);
        end;
    end;

    return v16;
end;

return u1;