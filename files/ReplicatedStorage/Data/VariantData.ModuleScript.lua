-- Decompiled with Potassium's decompiler.

local u1 = {
    Poison = {
        Chance = 10,
        Label = "Poison",
        Icon = "rbxassetid://107884166026940",
        InitiativeBonus = 0,
        XPMultiplier = 1.2,
        GoldMultiplier = 1.2,
        FXFolder = "Poison",
        ProcChance = 50,
        GradientA = Color3.fromRGB(110, 0, 165),
        GradientB = Color3.fromRGB(75, 18, 107),
        AttackEffects = {
            Poison = {
                Length = 2
            }
        },
        StatAddons = {}
    },
    Swift = {
        Chance = 10,
        Label = "Swift",
        Icon = "rbxassetid://71556001065527",
        InitiativeBonus = 40,
        XPMultiplier = 1.15,
        GoldMultiplier = 1.15,
        FXFolder = "Swift",
        GradientA = Color3.fromRGB(19, 172, 255),
        GradientB = Color3.fromRGB(29, 63, 107),
        AttackEffects = {},
        StatAddons = {
            Dexterity = 10
        }
    },
    Berserker = {
        Chance = 8,
        Label = "Berserker",
        Icon = "rbxassetid://79936504849613",
        InitiativeBonus = 10,
        XPMultiplier = 1.3,
        GoldMultiplier = 1.3,
        FXFolder = "Berserker",
        ProcChance = 50,
        GradientA = Color3.fromRGB(209, 19, 32),
        GradientB = Color3.fromRGB(91, 16, 23),
        AttackEffects = {
            Bleed = {
                Length = 2
            }
        },
        StatAddons = {
            Damage = 15,
            BlockChance = -40,
            DodgeChance = -40
        }
    },
    Gilded = {
        Chance = 5,
        Label = "Gilded",
        Icon = "rbxassetid://86200588684466",
        InitiativeBonus = 25,
        XPMultiplier = 1.15,
        GoldMultiplier = 2,
        FXFolder = "Gilded",
        GradientA = Color3.fromRGB(209, 143, 28),
        GradientB = Color3.fromRGB(86, 68, 16),
        AttackEffects = {},
        StatAddons = {
            Damage = 25
        }
    },
    Burning = {
        Chance = 6,
        Label = "Burning",
        Icon = "rbxassetid://115067475026509",
        InitiativeBonus = 0,
        XPMultiplier = 1.2,
        GoldMultiplier = 1.2,
        FXFolder = "Burning",
        ProcChance = 50,
        GradientA = Color3.fromRGB(255, 150, 60),
        GradientB = Color3.fromRGB(120, 40, 10),
        AttackEffects = {
            Burning = {
                Length = 2
            }
        },
        StatAddons = {}
    },
    Chilling = {
        Chance = 6,
        Label = "Chilling",
        Icon = "rbxassetid://73494098126971",
        InitiativeBonus = 0,
        XPMultiplier = 1.2,
        GoldMultiplier = 1.2,
        FXFolder = "Chilling",
        ProcChance = 50,
        GradientA = Color3.fromRGB(150, 220, 255),
        GradientB = Color3.fromRGB(40, 90, 130),
        AttackEffects = {
            Chilled = {
                Length = 2
            }
        },
        StatAddons = {}
    },
    Warded = {
        Chance = 3,
        MinProgress = 3,
        Label = "Warded",
        Icon = "rbxassetid://127736272608472",
        InitiativeBonus = 0,
        XPMultiplier = 1.25,
        GoldMultiplier = 1.25,
        GradientA = Color3.fromRGB(120, 200, 255),
        GradientB = Color3.fromRGB(40, 80, 120),
        AttackEffects = {},
        StatAddons = {},
        Passives = { "WardedAffix" }
    },
    Enraged = {
        Chance = 3,
        MinProgress = 3,
        Label = "Enraged",
        Icon = "rbxassetid://96194136826921",
        InitiativeBonus = 5,
        XPMultiplier = 1.25,
        GoldMultiplier = 1.25,
        GradientA = Color3.fromRGB(255, 120, 40),
        GradientB = Color3.fromRGB(110, 30, 10),
        AttackEffects = {},
        StatAddons = {},
        Passives = { "EnragedAffix" }
    },
    Vampiric = {
        Chance = 3,
        MinProgress = 4,
        Label = "Vampiric",
        Icon = "rbxassetid://112466813718649",
        InitiativeBonus = 0,
        XPMultiplier = 1.3,
        GoldMultiplier = 1.3,
        GradientA = Color3.fromRGB(170, 20, 60),
        GradientB = Color3.fromRGB(60, 5, 20),
        AttackEffects = {},
        StatAddons = {},
        Passives = { "VampiricAffix" }
    },
    Thorned = {
        Chance = 0,
        MinProgress = 4,
        Label = "Thorned",
        Icon = "rbxassetid://133962219709768",
        InitiativeBonus = 0,
        XPMultiplier = 1.3,
        GoldMultiplier = 1.3,
        GradientA = Color3.fromRGB(130, 170, 70),
        GradientB = Color3.fromRGB(50, 70, 25),
        AttackEffects = {},
        StatAddons = {},
        Passives = { "ThornedAffix" }
    },
    DreadAffixes = {
        Vengeful = {
            Label = "Vengeful",
            Icon = "rbxassetid://135529889424541",
            XPMultiplier = 1.25,
            GoldMultiplier = 1.25,
            MinDread = 10,
            GradientA = Color3.fromRGB(214, 52, 64),
            GradientB = Color3.fromRGB(84, 12, 22),
            Passives = { "VengefulAffix" }
        },
        Bonded = {
            Label = "Bonded",
            Icon = "rbxassetid://71862043107578",
            XPMultiplier = 1.25,
            GoldMultiplier = 1.25,
            MinDread = 15,
            GradientA = Color3.fromRGB(176, 146, 228),
            GradientB = Color3.fromRGB(58, 38, 96),
            Passives = { "BondedAffix" }
        },
        Shrouded = {
            Label = "Shrouded",
            Icon = "rbxassetid://84272269857240",
            XPMultiplier = 1.25,
            GoldMultiplier = 1.25,
            MinDread = 25,
            GradientA = Color3.fromRGB(160, 160, 190),
            GradientB = Color3.fromRGB(44, 44, 62),
            Passives = { "ShroudedAffix" }
        },
        Devouring = {
            Label = "Devouring",
            Icon = "rbxassetid://82524156886441",
            XPMultiplier = 1.25,
            GoldMultiplier = 1.25,
            MinDread = 10,
            GradientA = Color3.fromRGB(200, 128, 72),
            GradientB = Color3.fromRGB(86, 40, 20),
            Passives = { "DevouringAffix" }
        },
        Blighted = {
            Label = "Blighted",
            Icon = "rbxassetid://87126269701156",
            XPMultiplier = 1.25,
            GoldMultiplier = 1.25,
            MinDread = 15,
            ProcChance = 75,
            GradientA = Color3.fromRGB(150, 132, 170),
            GradientB = Color3.fromRGB(52, 44, 64),
            AttackEffects = {
                Blighted = {
                    Length = 2
                }
            },
            Passives = {}
        },
        Taxing = {
            Label = "Taxing",
            Icon = "rbxassetid://129977144848728",
            XPMultiplier = 1.25,
            GoldMultiplier = 1.25,
            MinDread = 25,
            GradientA = Color3.fromRGB(132, 196, 120),
            GradientB = Color3.fromRGB(40, 78, 36),
            Passives = { "TaxingAffix" }
        },
        Tithing = {
            Label = "Tithing",
            Icon = "rbxassetid://133924955064727",
            XPMultiplier = 1.25,
            GoldMultiplier = 1.25,
            MinDread = 25,
            Grudge = true,
            GradientA = Color3.fromRGB(214, 172, 86),
            GradientB = Color3.fromRGB(92, 64, 22),
            Passives = { "TithingAffix" }
        },
        Defiant = {
            Label = "Defiant",
            Icon = "rbxassetid://137349664824339",
            XPMultiplier = 1.25,
            GoldMultiplier = 1.25,
            MinDread = 25,
            Grudge = true,
            GradientA = Color3.fromRGB(255, 92, 72),
            GradientB = Color3.fromRGB(104, 22, 18),
            Passives = { "DefiantAffix" }
        },
        Adaptive = {
            Label = "Adaptive",
            Icon = "rbxassetid://137349664824339",
            XPMultiplier = 1.25,
            GoldMultiplier = 1.25,
            MinDread = 25,
            Grudge = true,
            GradientA = Color3.fromRGB(110, 236, 212),
            GradientB = Color3.fromRGB(120, 36, 140),
            Passives = { "AdaptiveAffix" }
        },
        Tolling = {
            Label = "Tolling",
            Icon = "rbxassetid://83827748628046",
            XPMultiplier = 1.25,
            GoldMultiplier = 1.25,
            MinDread = 25,
            Grudge = true,
            GradientA = Color3.fromRGB(120, 178, 196),
            GradientB = Color3.fromRGB(32, 70, 84),
            Passives = { "TollingAffix" }
        },
        Deathless = {
            Label = "Deathless",
            Icon = "rbxassetid://139358878034265",
            XPMultiplier = 1.25,
            GoldMultiplier = 1.25,
            MinDread = 25,
            Grudge = true,
            GradientA = Color3.fromRGB(222, 214, 190),
            GradientB = Color3.fromRGB(84, 78, 64),
            Passives = { "DeathlessAffix" }
        }
    },
    DreadAffixOrder = { "Vengeful", "Bonded", "Shrouded", "Devouring", "Tithing", "Defiant", "Tolling", "Adaptive", "Deathless", "Blighted", "Taxing" },
    AffixFloor = 10,
    AffixClashes = {}
};

function u1.AffixOpen(p2, p3, p4) -- Line: 328
    -- upvalues: u1 (copy)
    local v5 = u1.DreadAffixes[p2];

    if not v5 then
        return false;
    end;

    if not v5.Grudge then
        return (p3 or 0) >= (v5.MinDread or 0);
    end;

    local v6;

    if type(p4) == "table" then
        v6 = (tonumber(p4[p2]) or 0) > 0;
    else
        v6 = false;
    end;

    return v6;
end;

function u1.AffixList(p7) -- Line: 339
    -- upvalues: u1 (copy)
    if type(p7) == "table" then
        return p7;
    end;

    local v8 = {};

    if type(p7) == "string" then
        for i in string.gmatch(p7, "[^,]+") do
            local string_match_ret = string.match(i, "^%s*(.-)%s*$");

            if u1.DreadAffixes[string_match_ret] and not table.find(v8, string_match_ret) then
                table.insert(v8, string_match_ret);
            end;
        end;
    end;

    return v8;
end;

function u1.HasAffix(p9, p10) -- Line: 355
    -- upvalues: u1 (copy)
    return table.find(u1.AffixList(p9), p10) ~= nil;
end;

u1.RollOrder = { "Poison", "Swift", "Berserker", "Gilded", "Burning", "Chilling", "Warded", "Enraged", "Vampiric" };

return u1;