-- Decompiled with Potassium's decompiler.

local u1 = {
    SoulGreatsword = {
        Name = "Greatsword",
        Action = "SoulSlash"
    },
    SoulHeavyBow = {
        Name = "Heavy Bow",
        Action = "SoulArrow"
    },
    ReapersDue = {
        Name = "Reaper\'s Due",
        Action = "Unburden",
        PerChain = 2,
        Leech = 0.1
    },
    Legion = {
        Name = "Legion",
        Action = "GhastlyArmament",
        Turns = 3,
        Chains = 2
    },
    HeavyChains = {
        Name = "Heavy Chains",
        Action = "LanternLash",
        Chains = 2,
        Oath = true
    },
    SwiftReturn = {
        Name = "Swift Return",
        Turns = 1,
        Oath = true
    },
    OathGrave = {
        Name = "Oath of the Grave",
        Action = "Soulscape",
        Turns = 1,
        Return = 0.5,
        Oath = true
    },
    OathVigil = {
        Name = "Oath of the Vigil",
        Action = "Empower",
        Turns = 1,
        Oath = true
    },
    SunderingBlow = {
        Name = "Sundering Blow",
        Action = "ChargedStrike",
        Effect = "Sundered",
        Length = 2
    },
    RallyingBreath = {
        Name = "Rallying Breath",
        Action = "SecondWind",
        Mana = 10,
        AllyHeal = 0.5
    },
    Tempest = {
        Name = "Tempest",
        Action = "Whirlwind",
        ManaPerUse = 7
    },
    Executioner = {
        Name = "Executioner",
        Action = "Retribution",
        Threshold = 0.4,
        Bonus = 0.5
    },
    ReapingSpin = {
        Name = "Reaping Spin",
        Action = "Whirlwind",
        Effect = "Vulnerable",
        Length = 2
    },
    Bladestorm = {
        Name = "Bladestorm",
        Action = "Whirlwind",
        Hits = 3,
        Cut = 1
    },
    CutThemDown = {
        Name = "Cut Them Down",
        Action = "ChargedStrike",
        Threshold = 0.5,
        Bonus = 0.25
    },
    CleanKill = {
        Name = "Clean Kill",
        Action = "Retribution",
        Cut = 2
    },
    HeavyRetort = {
        Name = "Heavy Retort",
        Action = "Retribution",
        Effect = "Sundered",
        Length = 2
    },
    MountingWrath = {
        Name = "Mounting Wrath",
        Action = "Wrathfall",
        Per = 0.1,
        Max = 0.2
    },
    Tremor = {
        Name = "Tremor",
        Action = "Earthsplitter",
        Step = 20
    },
    BrokenGround = {
        Name = "Broken Ground",
        Action = "Earthsplitter",
        Bonus = 0.1
    },
    Headtaker = {
        Name = "Headtaker",
        Action = "Wrathfall",
        Cut = 1
    },
    BloodFeast = {
        Name = "Blood Feast",
        Action = "Bloodthirst",
        Share = 0.25
    },
    Rampage = {
        Name = "Rampage",
        Action = "Wrathfall",
        CooldownCut = 1,
        Effect = "Vulnerable",
        Length = 1
    },
    OathComet = {
        Name = "Oath of the Comet",
        Action = "Wrathfall",
        CritBonus = 50,
        Oath = true
    },
    OathOpenWound = {
        Name = "Oath of the Open Wound",
        Action = "Bloodrage",
        Oath = true
    },
    OathLastDrop = {
        Name = "Oath of the Last Drop",
        Action = "Bloodthirst",
        Max = 0.4,
        Oath = true
    },
    OathFallingSky = {
        Name = "Oath of the Falling Sky",
        Action = "Wrathfall",
        Step = 3,
        Oath = true
    },
    Unbound = {
        Name = "Unbound",
        Upgrades = "Overcharge",
        Cut = 1
    },
    Wellspring = {
        Name = "Wellspring",
        Action = "ManaSiphon",
        Turns = 1
    },
    Splinter = {
        Name = "Splinter",
        Action = "FrostLance",
        Stacks = 1
    },
    Squall = {
        Name = "Squall",
        Action = "Blizzard",
        CooldownCut = 1
    },
    Snowblind = {
        Name = "Snowblind",
        Action = "Blizzard",
        Effect = "Blinded",
        Length = 2
    },
    GlacialWake = {
        Name = "Glacial Wake",
        Action = "Blizzard",
        Effect = "Sundered",
        Length = 2
    },
    OathAnnihilator = {
        Name = "Oath of the Annihilator",
        Action = "ArcaneCataclysm",
        CooldownCut = 1,
        Oath = true
    },
    DrawABead = {
        Name = "Draw a Bead",
        Action = "QuickShot",
        Bonus = 0.3
    },
    Killshot = {
        Name = "Killshot",
        Action = "MarkedForDeath",
        Headshot = 2
    },
    TwinJaws = {
        Name = "Twin Jaws",
        Action = "BearTrap",
        Share = 0.5
    },
    HitAndRun = {
        Name = "Hit and Run",
        Action = "FallBack"
    },
    OathSnare = {
        Name = "Oath of the Snare",
        Action = "BearTrap",
        Push = 1,
        Oath = true
    },
    OathHuntsEnd = {
        Name = "Oath of the Hunt\'s End",
        Action = "MarkedForDeath",
        Effect = "Vulnerable",
        Length = 2,
        Oath = true
    },
    OathSquall = {
        Name = "Oath of the Squall",
        Action = "ArrowRain",
        Mana = 2,
        Oath = true
    },
    OathQuiver = {
        Name = "Oath of the Endless Quiver",
        Action = "ArrowRain",
        CooldownCut = 1,
        Oath = true
    },
    HotLead = {
        Name = "Hot Lead",
        Action = "FanTheHammer",
        Ramp = 0.25
    },
    DoubleCharge = {
        Name = "Double Charge",
        Action = "LiveWire"
    },
    StaticCling = {
        Name = "Static Cling",
        Action = "ArcRound",
        Effect = "Shocked",
        Length = 1
    },
    CleanArc = {
        Name = "Clean Arc",
        Action = "ArcRound",
        Arc = 1
    },
    Crackle = {
        Name = "Crackle",
        Action = "Thunderclap",
        Share = 0.3
    },
    OathDraw = {
        Name = "Oath of the Draw",
        Action = "TwinShot",
        Rounds = 3,
        Oath = true
    },
    OathEndlessSky = {
        Name = "Oath of the Endless Sky",
        Action = "Stormbringer",
        Need = 4,
        Oath = true
    },
    OathSmokingBarrel = {
        Name = "Oath of the Smoking Barrel",
        Action = "FanTheHammer",
        CooldownCut = 1,
        Oath = true
    },
    OathLiveLine = {
        Name = "Oath of the Live Line",
        Action = "LiveWire",
        ManaCost = 0,
        Oath = true
    },
    FencersRhythm = {
        Name = "Fencer\'s Rhythm",
        Action = "Riposte",
        Counters = 1
    },
    OathFogbound = {
        Name = "Oath of the Fogbound",
        Action = "Haunt",
        CooldownCut = 1,
        Oath = true
    },
    OathLastWord = {
        Name = "Oath of the Last Word",
        Action = "PaleRequiem",
        Max = 150,
        Oath = true
    },
    GoForBroke = {
        Name = "Go for Broke",
        Action = "Haymaker",
        ManaExtra = 10,
        Bonus = 0.25
    },
    MakeThemPay = {
        Name = "Make Them Pay",
        Action = "SlipCounter"
    },
    AnswerTheBell = {
        Name = "Answer the Bell",
        Action = "Limitbreaker"
    },
    Stonewall = {
        Name = "Stonewall",
        Action = "SlipCounter",
        Cooldown = 5,
        Length = 3
    },
    ForestFire = {
        Name = "Forest Fire",
        Action = "Witchbrand"
    },
    FanTheFlames = {
        Name = "Fan the Flames",
        Action = "PyreSweep",
        Need = 3,
        Cut = 1
    },
    BankedFire = {
        Name = "Banked Fire",
        Action = "Kindle",
        Turns = 1
    },
    Hearthguard = {
        Name = "Hearthguard",
        Action = "Kindle",
        Stacks = 2
    },
    CeaselessPrayer = {
        Name = "Ceaseless Prayer",
        Action = "Mend",
        CooldownCut = 1,
        ManaCost = 25
    },
    Sunburst = {
        Name = "Sunburst",
        Action = "Radiance",
        Per = 0.15,
        Max = 0.45
    },
    Lightfall = {
        Name = "Lightfall",
        Action = "Smite",
        Max = 0.3
    },
    RattlingChains = {
        Name = "Rattling Chains",
        Action = "Unburden",
        Turns = 1
    },
    DeathKnell = {
        Name = "Death Knell",
        Action = "UnburdenRend",
        ManaExtra = 10,
        Need = 3,
        Share = 0.5
    },
    ChainWeaver = {
        Name = "Chain Weaver",
        Action = "GraveUnionWeaver"
    },
    GraveLord = {
        Name = "Grave Lord",
        ManaExtra = 10,
        Turns = 3,
        Share = 1,
        Actions = { "GraveUnion", "GraveUnionColossus", "GraveUnionReaper", "GraveUnionWeaver" }
    },
    OathReaping = {
        Name = "Oath of Reaping",
        Action = "Unburden",
        Below = 0.5,
        Bonus = 0.25,
        Oath = true
    },
    OathSpear = {
        Name = "Oath of the Spear",
        Action = "GhastlyArmament",
        Bonus = 0.5,
        Oath = true
    },
    OathOssuary = {
        Name = "Oath of the Ossuary",
        Action = "Unburden",
        PerChain = 0.5,
        Oath = true
    },
    DeepCuts = {
        Name = "Deep Cuts",
        Action = "PinPointedStrikes",
        FinalStacks = 2
    },
    TwistTheKnife = {
        Name = "Twist the Knife",
        Action = "Backstab",
        Stacks = 2
    },
    FanOfKnives = {
        Name = "Serrated Knives",
        Action = "FanOfBlades",
        BleedStacks = 2
    },
    DeathByAThousand = {
        Name = "Death by a Thousand",
        Action = "ThousandCuts",
        Execute = 0.4
    },
    DeepFreeze = {
        Name = "Deep Freeze",
        Action = "FrostLance",
        Stacks = 2
    },
    PurifyingWard = {
        Name = "Purifying Ward",
        Action = "ArcaneBarrier",
        Cleanse = 1,
        WardBase = 1,
        WardPerLevel = 0.5
    },
    FocusedSiphon = {
        Name = "Focused Overflow",
        Action = "ManaSiphon"
    },
    Singularity = {
        Name = "Singularity",
        Action = "ArcaneCataclysm",
        Damage = 8,
        PerCharge = 2,
        Mana = 1
    },
    OneTwo = {
        Name = "One-Two",
        Action = "Jab",
        Gain = 2
    },
    RopeADope = {
        Name = "Rope-a-Dope",
        Action = "SlipCounter",
        Charges = 2
    },
    Aftershock = {
        Name = "Aftershock",
        Action = "GroundPound",
        Effect = "Weakness",
        Length = 2
    },
    Overtime = {
        Name = "Overtime",
        Action = "Limitbreaker",
        Turns = 1,
        Keep = 1,
        Cooldown = 5
    },
    UnyieldingCharge = {
        Name = "Unyielding Charge",
        Action = "ChargedStrike",
        ManaCost = 10,
        Cooldown = 1,
        Oath = true
    },
    WideGuard = {
        Name = "Wide Guard",
        Action = "DefensiveStrike",
        Share = 0.5,
        Oath = true
    },
    VeilOfNight = {
        Name = "Veil of Night",
        Action = "Stealth",
        Length = 4,
        Cleanse = 1,
        Oath = true
    },
    OpenVeins = {
        Name = "Open Veins",
        Action = "Backstab",
        PerStack = 1.5,
        Oath = true
    },
    BellRinger = {
        Name = "Bell Ringer",
        Action = "Haymaker",
        Daze = 2,
        ExtraLength = 1,
        Oath = true
    },
    LiverShot = {
        Name = "Glass Jaw",
        Action = "Uppercut",
        Effect = "Vulnerable",
        Length = 2,
        Oath = true
    },
    Permafrost = {
        Name = "Permafrost",
        Action = "Blizzard",
        ExtraHits = 1,
        Oath = true
    },
    Resonance = {
        Name = "Resonance",
        Regen = 100,
        Oath = true
    },
    LingeringGrace = {
        Name = "Lingering Grace",
        Action = "Mend",
        HealBase = 2,
        HealPerLevel = 0.5,
        Turns = 2
    },
    Aegis = {
        Name = "Aegis",
        Action = "Bless",
        Cut = 0.15
    },
    BlindingRadiance = {
        Name = "Blinding Radiance",
        Action = "Radiance",
        Effect = "Blinded",
        Length = 2,
        Percent = 35
    },
    Rekindle = {
        Name = "Rekindle",
        Action = "Dawnbreak",
        HealthPercent = 0.7
    },
    DoubleNock = {
        Name = "Double Nock",
        Action = "QuickShot",
        Damage = 3
    },
    CripplingSnare = {
        Name = "Crippling Snare",
        Action = "BearTrap",
        Effect = "Weakness",
        Length = 2
    },
    ArrowStorm = {
        Name = "Arrow Storm",
        Action = "ArrowRain",
        Barrages = 5
    },
    NextQuarry = {
        Name = "Next Quarry",
        Action = "MarkedForDeath"
    },
    WideMercy = {
        Name = "Wide Mercy",
        Action = "Mend",
        Share = 0.5,
        Oath = true
    },
    BindingChains = {
        Name = "Binding Chains",
        Action = "Condemn",
        ExtraLength = 1,
        Oath = true
    },
    PiercingShot = {
        Name = "Piercing Shot",
        Action = "AimedShot",
        Share = 0.5,
        Oath = true
    },
    BarbedTrap = {
        Name = "Barbed Trap",
        Action = "BearTrap",
        Effect = "Bleed",
        Stacks = 2,
        Length = 2,
        Oath = true
    },
    OathThicket = {
        Name = "Oath of the Thicket",
        Action = "BearTrap",
        ManaCost = 10,
        ExtraTurns = 1,
        Oath = true
    },
    Overhand = {
        Name = "Overhand",
        Action = "RecklessSwing",
        Step = 5
    },
    DeepThirst = {
        Name = "Deep Thirst",
        Action = "Bloodthirst",
        RageCost = 30,
        Heal = 0.35,
        Missing = 0.1
    },
    Faultline = {
        Name = "Faultline",
        Action = "Earthsplitter",
        Share = 0.5
    },
    Carnage = {
        Name = "Carnage",
        Action = "Wrathfall",
        Keep = 0.5,
        Max = 50
    },
    BloodPrice = {
        Name = "Blood Price",
        Action = "Bloodthirst",
        PayShort = true,
        HealthPerRage = 0.5,
        Oath = true
    },
    Rupture = {
        Name = "Rupture",
        Action = "Earthsplitter",
        Effect = "Sundered",
        Length = 2,
        Oath = true
    },
    OathCairn = {
        Name = "Oath of the Cairn",
        Action = "Wrathfall",
        RageMin = 65,
        Oath = true
    },
    DoubleTap = {
        Name = "Double Tap",
        Action = "TwinShot",
        Mana = 5
    },
    ForkedArc = {
        Name = "Forked Arc",
        Action = "ArcRound",
        Arcs = 1
    },
    HammerDown = {
        Name = "Hammer Down",
        Action = "FanTheHammer",
        Charged = 1
    },
    KeenMist = {
        Name = "Keen Mist",
        Upgrades = "Mist",
        Icon = "rbxassetid://111611633092709",
        Mist = 4
    },
    ReadyPoint = {
        Name = "Ready Point",
        Action = "Riposte",
        Counters = 3,
        Counter = 10
    },
    FlurryOfSteel = {
        Name = "Flurry of Steel",
        Action = "Flicker",
        Thrusts = 1
    },
    LastBreath = {
        Name = "Last Breath",
        Action = "PaleRequiem",
        Per = 0.45,
        Refund = 25
    },
    LongShroud = {
        Name = "Long Shroud",
        Action = "Shrouding",
        Turns = 3,
        Oath = true
    },
    LingeringHaunt = {
        Name = "Lingering Haunt",
        Action = "Haunt",
        Turns = 3,
        Stab = 4,
        Oath = true
    },
    Thunderhead = {
        Name = "Thunderhead",
        Action = "Thunderclap",
        Turns = 2,
        Push = 2
    },
    OathTempest = {
        Name = "Oath of the Tempest",
        Action = "Stormbringer",
        ManaCost = 20,
        CooldownCut = 1,
        Oath = true
    },
    GroundingWire = {
        Name = "Grounding Wire",
        Action = "LiveWire",
        Oath = true
    },
    Ricochet = {
        Name = "Ricochet",
        Action = "TwinShot",
        Oath = true
    },
    FirstSpark = {
        Name = "First Spark",
        Action = "HexJab",
        Stacks = 2
    },
    Wildfire = {
        Name = "Wildfire",
        Action = "Witchbrand",
        Leap = 2,
        Spread = 2
    },
    Bonfire = {
        Name = "Bonfire",
        Action = "PyreSweep",
        Stacks = 2
    },
    BurnBright = {
        Name = "Burn Bright",
        Action = "Hexflame",
        Percent = 8
    },
    Backdraft = {
        Name = "Backdraft",
        Action = "Kindle",
        Stacks = 1,
        Oath = true
    },
    Cinderfall = {
        Name = "Cinderfall",
        Action = "PyreSweep",
        PerStack = 1,
        Oath = true
    },
    OathWitchfire = {
        Name = "Oath of the Witchfire",
        Action = "Hexflame",
        ManaCost = 20,
        After = 3,
        Oath = true
    },
    SmiteFromShelter = {
        Name = "Smite from Shelter",
        Action = "SmitingBlow",
        Bonus = 4
    },
    TwinEdge = {
        Name = "Twin Edge",
        Action = "HallowedCut",
        Share = 60
    },
    BlazingSigil = {
        Name = "Blazing Sigil",
        Action = "Consecrate",
        Share = 60
    },
    Merciless = {
        Name = "Merciless",
        Action = "FinalJudgement",
        Below = 20,
        Mana = 15
    },
    HallowedCharge = {
        Name = "Hallowed Rebuke",
        Action = "Rebuke",
        Turns = 2,
        Oath = true
    },
    RighteousArc = {
        Name = "Righteous Arc",
        Action = "SmitingBlow",
        Share = 50,
        Oath = true
    },
    OathSentinel = {
        Name = "Oath of the Sentinel",
        Action = "Consecrate",
        Extra = 2,
        Oath = true
    },
    OathCrusade = {
        Name = "Oath of the Crusade",
        Action = "FinalJudgement",
        ManaCost = 30,
        CooldownCut = 1,
        Oath = true
    },
    HolyResolve = {
        Name = "Holy Resolve",
        Action = "HallowedCut",
        Heal = 4
    },
    SecondVerdict = {
        Name = "Second Verdict",
        Action = "SmitingBlow",
        Bonus = 50
    }
};

for _, v in require(script.Parent.WildsData).List("Heirloom") do
    local v2 = {
        Heirloom = true,
        Name = v.Name,
        Action = v.Action,
        ManaExtra = v.ManaExtra
    };

    for i, v3 in v.Values do
        v2[i] = v3;
    end;

    u1[v.Id] = v2;
end;

function u1.Has(p3, p4) -- Line: 155
    local v5;

    if p3 == nil or type(p3.Upgrades) ~= "table" then
        v5 = false;
    else
        v5 = p3.Upgrades[p4] == true;
    end;

    return v5;
end;

function u1.Parse(p6) -- Line: 159
    local v7 = {};

    for i in string.gmatch(p6 or "", "[^,]+") do
        v7[i] = true;
    end;

    return v7;
end;

function u1.GetManaCost(p8, p9, p10) -- Line: 167
    -- upvalues: u1 (copy)
    local v11 = 0;

    for i in pairs(p10 or {}) do
        local v12 = u1[i];

        if type(v12) == "table" and (v12.Action == p8 or v12.Actions and table.find(v12.Actions, p8)) then
            if v12.ManaCost then
                p9 = v12.ManaCost;
            end;

            v11 = v11 + (v12.ManaExtra or 0);
        end;
    end;

    return (p9 or 0) + v11;
end;

function u1.GetRageCost(p13, p14, p15) -- Line: 182
    -- upvalues: u1 (copy)
    local v16;

    if p14 then
        v16 = p14.RageCost or p14.RageMin;
    else
        v16 = p14;
    end;

    if not v16 then
        return nil, false, false;
    end;

    local v17 = false;

    for i in pairs(p15 or {}) do
        local v18 = u1[i];

        if type(v18) == "table" and v18.Action == p13 then
            v16 = v18.RageCost or (v18.RageMin or v16);
            v17 = v17 or v18.PayShort == true;
        end;
    end;

    return v16, p14.RageMin ~= nil, v17;
end;

function u1.GetCooldown(p19, p20, p21) -- Line: 196
    -- upvalues: u1 (copy)
    local v22 = p20 or 0;
    local v23 = 0;

    for i in pairs(p21 or {}) do
        local v24 = u1[i];

        if type(v24) == "table" and v24.Action == p19 then
            if v24.Cooldown then
                v22 = math.max(v22, v24.Cooldown);
            end;

            v23 = v23 + (v24.CooldownCut or 0);
        end;
    end;

    if v23 > 0 and v22 > 0 then
        v22 = math.max(1, v22 - v23);
    end;

    return v22;
end;

return u1;