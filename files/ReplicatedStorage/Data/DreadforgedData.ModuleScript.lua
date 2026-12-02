-- Decompiled with Potassium's decompiler.

local u1 = {
    MinDread = 25,
    Chance = {
        From = 25,
        To = 55,
        Low = 0.1,
        High = 0.25
    },
    Passive = "Dreadforged",
    Brand = {
        ItemId = 672,
        Chance = 0.2
    },
    Affixes = {
        Thornhide = {
            Name = "Splitting",
            Text = "+{V}% damage to enemies above half health",
            Values = { 6, 9, 12 }
        },
        SharpenedFangs = {
            Name = "Braced",
            Text = "Blocks stop {V}% more damage",
            Stat = "BlockAmount",
            Values = { 6, 9, 12 }
        },
        SwarmingWilds = {
            Name = "Cleaving",
            Text = "Your first hit each fight also hits the enemy beside it for {V}%",
            Values = { 30 }
        },
        GildedHunt = {
            Name = "Elite-slayer",
            Text = "+{V}% damage to elites",
            Values = { 10 }
        },
        ColdEmbers = {
            Name = "Banked Coals",
            Text = "Camp rests heal {V}% more",
            Values = { 20, 35 }
        },
        DeeperWoods = {
            Name = "Road-worn",
            Text = "+1 max mana for each fight won, up to +{V}",
            Values = { 10 }
        },
        GrimwoodFog = {
            Name = "Night-eyed",
            Text = "At night: +{V}% damage and +2% crit chance",
            Crit = 2,
            Values = { 5 }
        },
        SpoiledSupplies = {
            Name = "Tincture",
            Text = "Potions work {V}% better",
            Values = { 25 }
        },
        WaningLight = {
            Name = "Hearthward",
            Text = "+{V}% max health",
            Values = { 6 }
        },
        GrizzledWilds = {
            Name = "Beastbane",
            Text = "+{V}% damage to beasts",
            Values = { 10 }
        },
        PriceOnHeads = {
            Name = "Bounty-hunter",
            Text = "+{V}% damage to bandits",
            Values = { 10 }
        },
        TrollsToll = {
            Name = "Haggler",
            Text = "Merchant prices {V}% lower",
            Values = { 15 }
        },
        CrownedInRot = {
            Name = "Kingslayer",
            Text = "+{V}% damage to bosses",
            Values = { 8 }
        },
        MireFed = {
            Name = "Dry-shod",
            Text = "Soaked and Mired on you last {V} turn less",
            Values = { 1 },
            Effects = { "Soaked", "Mired" }
        },
        CourtSits = {
            Name = "Sunder",
            Text = "Elites have {V} less block chance against you",
            Values = { 10 }
        },
        ShiftChange = {
            Name = "Delver\'s Bane",
            Text = "+{V}% damage to the Rootbound",
            Values = { 12 }
        },
        CrownedInGloom = {
            Name = "Gloombreaker",
            Text = "+{V}% damage to Hollow Guardians",
            Values = { 8 }
        },
        ElderWilds = {
            Name = "Veteran",
            Text = "+{V}% damage to higher-level enemies",
            Values = { 4, 8 }
        },
        Bloodscent = {
            Name = "Steadfast",
            Text = "Take 1% less damage each round, up to {V}%",
            Values = { 10 }
        },
        NoRespite = {
            Name = "Second Wind",
            Text = "+{V}% healing after fights",
            Values = { 50 }
        },
        PickedClean = {
            Name = "Scavenger",
            Text = "+{V}% materials from kills",
            Values = { 25 }
        },
        DeepOath = {
            Name = "Oathkeeper",
            Text = "Start Hollow fights with {V} mana",
            Values = { 10 }
        },
        DeepPressure = {
            Name = "Deepdelver",
            Text = "+{V}% damage in the Hollow",
            Values = { 4, 8 }
        },
        EndlessGloom = {
            Name = "Gloomwalker",
            Text = "In the Gloom: +{V}% damage and +3% dodge chance",
            Dodge = 3,
            Values = { 5 }
        },
        StirredDepths = {
            Name = "Depthbreaker",
            Text = "+{V}% damage to Hollow bosses",
            Values = { 10 }
        },
        Branded = {
            Name = "Unbranding",
            Text = "+{V}% damage to elites with a Dread affix",
            Values = { 10 }
        },
        OldGrudges = {
            Name = "Grudgebreaker",
            Text = "Take {V}% less damage from enemies with a Dread affix",
            Values = { 10 }
        },
        MarkedPack = {
            Name = "Pack-breaker",
            Text = "+{V}% crit chance against regular enemies with a Dread affix",
            Values = { 8 }
        },
        HuntGrows = {
            Name = "Huntsbane",
            Text = "+{V}% damage to the Pursuer",
            Values = { 15 }
        },
        ChampionsRoad = {
            Name = "Champion\'s Bane",
            Text = "+{V}% damage to Dread Champions",
            Values = { 15 }
        },
        BlackSun = {
            Name = "Lightbearer",
            Text = "In Eclipse weather: +{V}% damage and +2% dodge chance",
            Dodge = 2,
            Values = { 6, 9 }
        },
        ShadowHeir = {
            Name = "Heir-breaker",
            Text = "+{V}% damage to enemies with two or more Dread affixes",
            Values = { 12 }
        },
        StolenLight = {
            Name = "Unstolen",
            Text = "Take {V}% less damage from critical hits",
            Values = { 15 }
        }
    }
};

function u1.Value(p2, p3) -- Line: 44
    -- upvalues: u1 (copy)
    local v4 = u1.Affixes[p2];

    return not v4 and 0 or v4.Values[math.clamp(p3 or 1, 1, #v4.Values)];
end;

function u1.Describe(p5, p6) -- Line: 52
    -- upvalues: u1 (copy)
    local v7 = u1.Affixes[p5];

    return not v7 and "" or string.gsub(v7.Text, "{V}", (tostring(u1.Value(p5, p6))));
end;

function u1.ChanceAt(p8) -- Line: 60
    -- upvalues: u1 (copy)
    local Chance = u1.Chance;

    if (p8 or 0) < Chance.From then
        return 0;
    end;

    local math_clamp_ret = math.clamp((p8 - Chance.From) / (Chance.To - Chance.From), 0, 1);

    return Chance.Low + (Chance.High - Chance.Low) * math_clamp_ret;
end;

return u1;