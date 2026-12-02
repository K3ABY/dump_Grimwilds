-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local CampData = require(ReplicatedStorage.Data.CampData);
local u1 = {
    Kinds = { "Heirloom", "Oath", "Boon", "Encounter", "Preset", "Subclass" },
    KindNames = {
        Heirloom = "Heirlooms",
        Oath = "Shrine Oaths",
        Boon = "Boon Cards",
        Encounter = "Encounters",
        Preset = "Build Pages",
        Subclass = "Subclasses"
    },
    KindSingle = {
        Heirloom = "HEIRLOOM",
        Oath = "SHRINE OATH",
        Boon = "BOON CARD",
        Encounter = "ENCOUNTER",
        Preset = "BUILD PAGE",
        Subclass = "SUBCLASS"
    },
    KindBlurbs = {
        Heirloom = "A keepsake you carry into a run. One per class, and each one costs you something.",
        Oath = "New cards for the Shrine of Oaths. Anyone in the party who owns one adds it to the deal.",
        Boon = "Cards for your run draft. Once owned, they can turn up in your drafts.",
        Encounter = "New roads for the Grimwood. Anyone in the party who owns one brings it.",
        Preset = "Save more skill tree layouts and swap them in the lobby.",
        Subclass = "A new path for a class, with its own Dread ladder."
    },
    Classes = { "Warrior", "Rogue", "Brawler", "Wizard", "Ranger", "Priest" }
};

local function heirloom(p2, p3, p4, p5, p6, p7, p8, p9, p10, p11) -- Line: 19
    local v12 = {
        Kind = "Heirloom",
        Id = p2,
        Class = p3,
        Name = p4,
        Price = p6,
        Req = {
            Type = "classLevel",
            Class = p3,
            Count = p5
        },
        Boon = p7,
        Cost = p8,
        Glyph = p9,
        Values = p10 or {}
    };

    for i, v in p11 or {} do
        v12[i] = v;
    end;

    return v12;
end;

local function oath(p13, p14, p15, p16, p17, p18, p19, p20) -- Line: 27
    return {
        Kind = "Oath",
        Id = p13,
        Name = p14,
        Price = p15,
        Req = {
            Type = "blessings",
            Count = p16
        },
        Needs = {
            Station = "Shrine"
        },
        Boon = p17,
        Cost = p18,
        Glyph = p19,
        Tint = p20,
        Values = {},
        Passive = p13
    };
end;

local BoonData = script.Parent:FindFirstChild("BoonData");

if BoonData then
    BoonData = require(BoonData);
end;

local function boonCard(p21, p22, p23, p24) -- Line: 34
    -- upvalues: BoonData (copy)
    local v25 = BoonData and BoonData.Get(p21);
    local v26, v27;

    if v25 then
        v26, v27 = BoonData.Describe(p21, 1);
    else
        v26 = "";
        v27 = nil;
    end;

    local v28 = {
        Kind = "Boon",
        Glyph = "Star",
        Toggle = true,
        Id = p21
    };

    if v25 then
        p21 = v25.Name or p21;
    end;

    v28.Name = p21;
    v28.Price = p22;
    v28.Req = p23;
    v28.Boon = v26 == "" and "" or (v26 .. "." or "");
    v28.Cost = v27 and v27 .. "." or nil;
    v28.Tint = p24;
    v28.Bargain = v25 and v25.Bargain or nil;
    v28.Values = {};

    return v28;
end;

local function encounter(p29, p30, p31, p32, p33, p34, p35) -- Line: 43
    return {
        Kind = "Encounter",
        Id = p29,
        Name = p30,
        Price = p31,
        Req = p32,
        Boon = p33,
        Glyph = p34,
        Later = p35
    };
end;

u1.Glyphs = {
    Sword = "rbxassetid://115991272979754",
    Shield = "rbxassetid://84927873599356",
    Hp = "rbxassetid://122772733853943",
    Coin = "rbxassetid://83657427791381",
    Shade = "rbxassetid://116169565492967",
    Dagger = "rbxassetid://78313436531879",
    Fist = "rbxassetid://100186803268526",
    Wall = "rbxassetid://85032248155345",
    Str = "rbxassetid://103528054958762",
    Int = "rbxassetid://105429355389589",
    Ring = "rbxassetid://133394543074637",
    Mana = "rbxassetid://73549928335339",
    Dex = "rbxassetid://110438731158988",
    Eye = "rbxassetid://80921965131940",
    Crit = "rbxassetid://135310091423972",
    Faith = "rbxassetid://76831919448684",
    Mend = "rbxassetid://102450203434022",
    Regen = "rbxassetid://84101369913409",
    Title = "rbxassetid://80208947611742",
    Star = "rbxassetid://113829711181625",
    Camp = "rbxassetid://85242800479839"
};
local v36 = {
    heirloom(
        "GrandsiresWhetstone",
        "Warrior",
        "Grandsire\'s Whetstone",
        10,
        350,
        "Guarding hones your blade: your next attack is a sure critical hit.",
        "5% less critical chance.",
        "Sword",
        {},
        {
            Stats = {
                CritChance = -5
            }
        }
    ),
    heirloom(
        "ShieldWallStrap",
        "Warrior",
        "Shield-Wall Strap",
        18,
        600,
        "Steadfast blocks the first two attacks each fight.",
        "You start each fight with 10 less mana.",
        "Shield",
        {
            Blocks = 2,
            Mana = 10
        }
    ),
    heirloom(
        "RallyingBanner",
        "Warrior",
        "Rallying Banner",
        25,
        900,
        "While you\'re above half health, your allies take 10% less damage.",
        "You take 10% more damage.",
        "Shield",
        {
            Cut = 10,
            Taken = 10
        }
    ),
    heirloom(
        "FencesLedger",
        "Rogue",
        "Fence\'s Ledger",
        10,
        350,
        "15% off everything the Merchant sells.",
        "Enemies drop 10% less gold.",
        "Coin",
        {},
        {
            Perks = {
                TraderDiscount = 15,
                GoldFind = -10
            }
        }
    ),
    heirloom(
        "SmokeVial",
        "Rogue",
        "Smoke Vial",
        18,
        600,
        "You start every fight in Stealth.",
        "8% less max health.",
        "Shade",
        {
            Turns = 2
        },
        {
            HealthPercent = -8
        }
    ),
    heirloom(
        "WidowsThread",
        "Rogue",
        "Widow\'s Thread",
        25,
        900,
        "Enemies suffering your Bleed deal 10% less damage.",
        "15% less critical damage.",
        "Dagger",
        {
            Cut = 10
        },
        {
            Stats = {
                CritDamage = -15
            }
        }
    ),
    heirloom(
        "TapedKnuckles",
        "Brawler",
        "Taped Knuckles",
        10,
        350,
        "Critical hits build 1 extra Momentum.",
        "5% less max health.",
        "Fist",
        {
            Stacks = 1
        },
        {
            HealthPercent = -5
        }
    ),
    heirloom(
        "CrackedMouthguard",
        "Brawler",
        "Cracked Mouthguard",
        18,
        600,
        "Taking a hit builds 2 Momentum instead of 1.",
        "You take 5% more damage.",
        "Wall",
        {
            Stacks = 2,
            Taken = 5
        }
    ),
    heirloom(
        "ChampionsBelt",
        "Brawler",
        "Champion\'s Belt",
        25,
        900,
        "Haymaker also hits an enemy beside the target for half damage.",
        "Haymaker costs 10 more mana.",
        "Str",
        {
            Share = 0.5
        },
        {
            Action = "Haymaker",
            ManaExtra = 10
        }
    ),
    heirloom(
        "CrackedFocus",
        "Wizard",
        "Cracked Focus",
        10,
        350,
        "When a ward on you breaks, gain 1 Arcane Charge.",
        "10% less max mana.",
        "Int",
        {
            Stacks = 1
        },
        {
            ManaPercent = -10
        }
    ),
    heirloom(
        "RimeEtchedBand",
        "Wizard",
        "Rime-Etched Band",
        18,
        600,
        "Chilled you apply lasts one turn longer.",
        "Frost Lance costs 5 more mana.",
        "Ring",
        {
            Turns = 1
        },
        {
            Action = "FrostLance",
            ManaExtra = 5
        }
    ),
    heirloom(
        "LeyBoundCodex",
        "Wizard",
        "Ley-Bound Codex",
        25,
        900,
        "Your spells get 4% critical chance per Arcane Charge, spent Charge included. Oath of the Arcane\'s charged Overcharge counts as 3.",
        "Spellward is half as strong.",
        "Mana",
        {
            Crit = 4,
            Ward = 0.5
        }
    ),
    heirloom(
        "FletchersPouch",
        "Ranger",
        "Fletcher\'s Pouch",
        10,
        350,
        "You deal 20% more damage to enemies with no Marks.",
        "10 less Initiative.",
        "Dex",
        {
            Bonus = 20
        },
        {
            Stats = {
                InitiativeBonus = -10
            }
        }
    ),
    heirloom(
        "TrappersCoil",
        "Ranger",
        "Trapper\'s Coil",
        18,
        600,
        "Enemies you Root take 10% more damage from everyone.",
        "Bear Trap costs 5 more mana.",
        "Eye",
        {
            Bonus = 10
        },
        {
            Action = "BearTrap",
            ManaExtra = 5
        }
    ),
    heirloom(
        "EldersBowstring",
        "Ranger",
        "Elder\'s Bowstring",
        25,
        900,
        "Marked for Death lands a Headshot at 2 Marks.",
        "Marks fade one enemy turn sooner.",
        "Crit",
        {
            Marks = 2,
            Fade = 1
        }
    ),
    heirloom(
        "PilgrimsCenser",
        "Priest",
        "Pilgrim\'s Censer",
        10,
        350,
        "You start each fight Blessed for 2 turns.",
        "10% less max mana.",
        "Faith",
        {
            Turns = 2
        },
        {
            ManaPercent = -10
        }
    ),
    heirloom(
        "SaintsKnucklebone",
        "Priest",
        "Saint\'s Knucklebone",
        18,
        600,
        "Mend heals 20% more for each harmful effect on its target, up to 3.",
        "Mend heals 10% less.",
        "Mend",
        {
            Heal = 10,
            Per = 20,
            Max = 3
        }
    ),
    heirloom(
        "MartyrsRosary",
        "Priest",
        "Martyr\'s Rosary",
        25,
        900,
        "When an ally falls you turn to Wrath, and your next Smite deals double damage.",
        "10% less max health.",
        "Regen",
        {
            Multiplier = 2
        },
        {
            HealthPercent = -10
        }
    ),
    heirloom(
        "BearsarkPelt",
        "Berserker",
        "Bearsark Pelt",
        10,
        350,
        "Once per fight, a hit that would down you becomes Blood Debt instead. It starts draining a turn later.",
        "10% less max health.",
        "Hp",
        {
            Wait = 1
        },
        {
            HealthPercent = -10
        }
    ),
    heirloom(
        "HrolfsTorc",
        "Berserker",
        "Hrolf\'s Torc",
        18,
        600,
        "While you hold 50 or more Rage, Reckless Slashes and Earthsplitter cost no mana.",
        "At the start of your turn, you lose 10 Rage if you landed no hit since your last one.",
        "Ring",
        {
            Rage = 50,
            Drain = 10,
            Actions = { "RecklessSwing", "Earthsplitter" }
        }
    ),
    heirloom(
        "BearsarkWarHorn",
        "Berserker",
        "Bearsark War-Horn",
        25,
        900,
        "While you\'re Bloodraged, your allies deal 10% more damage and each of their hits gives you 3 Rage. Fighting alone, you deal the 10%.",
        "Bloodletting\'s cooldown is 1 turn longer.",
        "Str",
        {
            Bonus = 10,
            Rage = 3,
            Delay = 1
        }
    ),
    heirloom(
        "HedgeWitchsThimble",
        "Devourer",
        "Hedge-Witch\'s Thimble",
        10,
        350,
        "Kindle also wards you for 10% of your max health.",
        "Kindle costs 5 more mana.",
        "Shield",
        {
            Percent = 10
        },
        {
            Action = "Kindle",
            ManaExtra = 5
        }
    ),
    heirloom(
        "CovenEmber",
        "Devourer",
        "Coven Ember",
        18,
        600,
        "You start each fight in Hexflame.",
        "Hexflame\'s cooldown after you Devour is 2 turns longer.",
        "Str",
        {
            Delay = 2
        }
    ),
    heirloom(
        "WickerPoppet",
        "Devourer",
        "Wicker Poppet",
        25,
        900,
        "Devour the Flame also clears a harmful effect from you for every 5 stacks it draws, up to 3.",
        "Devour the Flame costs 10 more mana.",
        "Hp",
        {
            Per = 5,
            Max = 3
        },
        {
            Action = "DevourTheFlame",
            ManaExtra = 10
        }
    ),
    heirloom(
        "SquiresSunMedal",
        "Paladin",
        "Squire\'s Sun-Medal",
        10,
        350,
        "You start each fight in Zeal with your charged hit ready.",
        "8% less max health.",
        "Faith",
        {},
        {
            HealthPercent = -8
        }
    ),
    heirloom(
        "TwinFlameReliquary",
        "Paladin",
        "Twin-Flame Reliquary",
        18,
        600,
        "Consecrate\'s sigil pulses both ways every turn: it heals your allies and burns enemies, each at 60%.",
        "Consecrate costs 10 more mana.",
        "Shield",
        {
            Share = 60
        },
        {
            Action = "Consecrate",
            ManaExtra = 10
        }
    ),
    heirloom(
        "SunstonePommel",
        "Paladin",
        "Sunstone Pommel",
        25,
        900,
        "Every stance change gives you 4% more damage for the rest of the fight, up to 20%.",
        "Stance changes pay out half.",
        "Sword",
        {
            Bonus = 4,
            Max = 20,
            Cut = 50
        }
    ),
    heirloom(
        "GaolersKeyring",
        "Soulwarden",
        "Gaoler\'s Keyring",
        10,
        350,
        "Rend and Release leave 1 Soul Chain on every enemy they take chains from.",
        "Rend deals 15% less damage and Release shields 10% less.",
        "Ring",
        {
            Keep = 1,
            Cut = 15,
            WardCut = 10
        }
    ),
    heirloom(
        "MournersBell",
        "Soulwarden",
        "Mourner\'s Bell",
        18,
        600,
        "When Grave Union ends, your Soul Knight and Soul Marksman come back Empowered for 1 turn.",
        "Grave Union\'s cooldown is 1 turn longer.",
        "Shade",
        {
            Turns = 1,
            Delay = 1
        }
    ),
    heirloom(
        "CoffinNail",
        "Soulwarden",
        "Coffin Nail",
        25,
        900,
        "Your summons always crit an enemy holding 3 or more of your Soul Chains.",
        "Your Soul Force is 15% smaller.",
        "Crit",
        {
            Chains = 3
        },
        {
            Perks = {
                ThreadSize = -15
            }
        }
    ),
    heirloom(
        "GunsmithsChamberPin",
        "Stormslinger",
        "Gunsmith\'s Chamber Pin",
        10,
        350,
        "Twin Shot uses only 1 round instead of 2.",
        "Twin Shot deals 10% less damage.",
        "Ring",
        {
            Cut = 10
        }
    ),
    (heirloom(
        "TinWeathervane",
        "Stormslinger",
        "Tin Weathervane",
        18,
        600,
        "Enemies you push back or Shock take 10% more damage from everyone until their next turn.",
        "Thunderclap costs 5 more mana.",
        "Eye",
        {
            Bonus = 10
        },
        {
            Action = "Thunderclap",
            ManaExtra = 5
        }
    ))
};
local v37 = oath(
    "ShrineMirror",
    "Oath of the Mirror",
    350,
    25,
    "The first harmful effect each enemy puts on you is turned back on that enemy at double length.",
    "Every other harmful effect that lands on you lasts a turn longer.",
    "Eye",
    { 169, 184, 255 }
);
local v38 = oath(
    "ShrineLongNight",
    "Oath of the Long Night",
    350,
    30,
    "Each round, you deal 8% more damage. It keeps stacking until the fight ends.",
    "Each round, you also take 6% more damage.",
    "Shade",
    { 150, 140, 220 }
);
local v39 = oath(
    "ShrineSecondBreath",
    "Oath of the Second Breath",
    450,
    35,
    "Once a fight: your longest cooldown is ready again.",
    "The move you refresh comes back 1 turn slower next time.",
    "Regen",
    { 110, 200, 170 }
);
local v40 = oath(
    "ShrineGallows",
    "Oath of the Gallows",
    450,
    40,
    "Once a fight: an enemy below 30% health dies on the spot. Bosses and Guardians take a hit worth 15% of their max health.",
    "After Sentence, you can\'t crit for 2 turns.",
    "Dagger",
    { 216, 67, 58 }
);
v36[33], v36[34], v36[35], v36[36], v36[37], v36[38], v36[39], v36[40], v36[41], v36[42], v36[43], v36[44], v36[45], v36[46], v36[47], v36[48] = heirloom(
    "HairTriggerSpring",
    "Stormslinger",
    "Hair-Trigger Spring",
    25,
    900,
    "The first skill after a reload costs no mana.",
    "Hair Trigger\'s bonus is 15% instead of 35%.",
    "Crit",
    {
        Bonus = 15
    }
), heirloom(
    "OldMastersRing",
    "Mistwalker",
    "Old Master\'s Ring",
    10,
    350,
    "Dodging an attack gives 16 Mist instead of 12.",
    "Landing a hit gives 3 Mist instead of 5.",
    "Ring",
    {
        Dodge = 16,
        Hit = 3
    }
), heirloom(
    "DewdropBrooch",
    "Mistwalker",
    "Dewdrop Brooch",
    18,
    600,
    "When an ally dodges, they restore 3 mana, once per ally each round.",
    "Dew Point gives 1 Mist instead of 4.",
    "Shade",
    {
        Mana = 3,
        Dew = 1
    }
), heirloom(
    "CrackedFencingMask",
    "Mistwalker",
    "Cracked Fencing Mask",
    25,
    900,
    "Riposte\'s counter always crits.",
    "Riposte\'s stance no longer gives extra dodge.",
    "Crit",
    {}
), oath(
    "ShrineThorns",
    "Oath of Brambles",
    350,
    5,
    "Enemies that hit you take 20% of the damage back and are Rooted until their next turn.",
    "Rooted enemies take 15% less damage from you.",
    "Wall",
    { 150, 200, 120 }
), oath(
    "ShrineFang",
    "Oath of the Fang",
    350,
    10,
    "Your critical hits have a 30% chance to make the target Bleed (it stacks), and you crit Bleeding enemies 10% more often.",
    "Hits that don\'t crit deal 12% less damage.",
    "Crit",
    { 236, 120, 100 }
), oath(
    "ShrineCrown",
    "Oath of the Hollow Crown",
    350,
    15,
    "Each fight, the enemy with the most health is Crowned and takes 30% more damage from every hero. When it dies, every hero heals 8% and the crown passes on.",
    "The Crowned enemy deals 25% more damage.",
    "Title",
    { 240, 200, 110 }
), oath(
    "ShrineEcho",
    "Oath of the Echo",
    350,
    20,
    "Every third move you use on enemies repeats for free at half power on the same targets.",
    "Your first two moves each fight deal 25% less.",
    "Ring",
    { 199, 160, 240 }
), v37, v38, v39, v40, boonCard("TwinFates", 800, {
    Type = "level",
    Count = 15
}, { 222, 206, 255 }), boonCard("LastLight", 600, {
    Type = "falls",
    Count = 5
}, { 236, 110, 96 }), boonCard("PactOfAsh", 600, {
    Type = "blessings",
    Count = 10
}, { 236, 110, 96 }), boonCard("BlackCandle", 600, {
    Type = "camps",
    Count = 30
}, { 236, 110, 96 });
v36[49], v36[50], v36[51], v36[52], v36[53], v36[54], v36[55], v36[56], v36[57], v36[58], v36[59], v36[60] = boonCard("Overreach", 900, {
    Type = "level",
    Count = 25
}, { 236, 110, 96 }), boonCard(
    "Rootpulse",
    700,
    {
        Type = "slay",
        Count = 40,
        Label = "Lurecrawlers",
        Ids = { "Lurecrawler" }
    },
    { 176, 246, 222 }
), boonCard(
    "Taproot",
    900,
    {
        Type = "slay",
        Count = 1,
        Label = "the Undercoil",
        Ids = { "Undercoil" }
    },
    { 222, 206, 255 }
), boonCard(
    "Gloomwalker",
    1000,
    {
        Type = "slay",
        Count = 3,
        Label = "Undercoils",
        Ids = { "Undercoil" }
    },
    { 222, 206, 255 }
), boonCard("LanternOfVael", 900, {
    Type = "falls",
    Count = 15
}, { 236, 110, 96 }), {
    Id = "PoachersCamp",
    Kind = "Encounter",
    Name = "Poacher\'s Camp",
    Price = 500,
    Boon = "Poachers and their hounds hold a clearing full of traps and pelts.",
    Glyph = "Camp",
    Later = true,
    Req = {
        Type = "slay",
        Count = 150,
        Label = "wolves",
        Ids = { "Wolf", "Dire Wolf" }
    }
}, {
    Id = "HangedMansOak",
    Kind = "Encounter",
    Name = "Hanged Man\'s Oak",
    Price = 500,
    Boon = "A voice in the old oak trades a rare treasure for a curse.",
    Glyph = "Shade",
    Later = true,
    Req = {
        Type = "falls",
        Count = 10
    }
}, {
    Id = "LostPilgrim",
    Kind = "Encounter",
    Name = "Lost Pilgrim",
    Price = 500,
    Boon = "See a lost pilgrim safely through the woods for a blessing.",
    Glyph = "Faith",
    Later = true,
    Req = {
        Type = "camps",
        Count = 50
    }
}, {
    Id = "SunkenShrine",
    Kind = "Encounter",
    Name = "Sunken Shrine",
    Price = 500,
    Boon = "Dive for the offering at a drowned shrine, if the snappers let you.",
    Glyph = "Mana",
    Later = true,
    Req = {
        Type = "slay",
        Count = 40,
        Label = "Mossback Snappers",
        Ids = { "Mossback Snapper" }
    }
}, {
    Id = "RavensTithe",
    Kind = "Encounter",
    Name = "Raven\'s Tithe",
    Price = 500,
    Boon = "A fallen knight\'s gear, and the ravens that won\'t share it.",
    Glyph = "Eye",
    Later = true,
    Req = {
        Type = "slay",
        Count = 100,
        Label = "Carrion Ravens",
        Ids = { "Carrion Raven" }
    }
}, {
    Id = "PresetPage2",
    Kind = "Preset",
    Name = "Second Build Page",
    Page = 2,
    Price = 400,
    Boon = "Save a second skill tree layout for every class.",
    Glyph = "Title",
    Req = {
        Type = "level",
        Count = 10
    }
}, {
    Id = "PresetPage3",
    Kind = "Preset",
    Name = "Third Build Page",
    Page = 3,
    Price = 800,
    Boon = "Save a third skill tree layout for every class.",
    Glyph = "Title",
    Req = {
        Type = "level",
        Count = 20
    },
    Needs = {
        Item = "PresetPage2"
    }
};
u1.Items = v36;

for _, v in u1.Classes do
    if v == "Warrior" then
        table.insert(u1.Items, {
            Id = "RedSummons",
            Kind = "Subclass",
            Class = "Berserker",
            Name = "The Red Summons",
            Price = 600,
            Boon = "Take it into a Dread 15+ run as a Warrior and the Red Cairn will find you after your second camp. Hrolf only answers a Warrior who\'s been hitting hard on the way. Light his stones, survive his warband, then beat Hrolf himself to unlock the Berserker.",
            Glyph = "Crit",
            Encounter = "RedCairn",
            Req = {
                Type = "classLevel",
                Class = "Warrior",
                Count = 20
            }
        });
        table.insert(u1.Items, {
            Id = "BarrowSummons",
            Kind = "Subclass",
            Class = "Soulwarden",
            Name = "The Barrow Summons",
            Price = 600,
            Boon = "Take it into a Dread 15+ run as a Wizard and the Barrow King will wait for you in the Hollow Below. Beat him to unlock the Soulwarden.",
            Glyph = "Star",
            Encounter = "SunkenBarrow",
            Req = {
                Type = "classLevel",
                Class = "Wizard",
                Count = 20
            }
        });
    elseif v == "Brawler" then
        table.insert(u1.Items, {
            Id = "WitchsEmber",
            Kind = "Subclass",
            Class = "Devourer",
            Name = "The Witch\'s Ember",
            Price = 600,
            Boon = "The Ember eater found a way to harness hexflame without it destroying him, but the Hexmaw sealed him away in the Hedgewoods. They say a guard at the front entrance holds the key to finding him.",
            Glyph = "Str",
            Encounter = "Hedgewood",
            Req = {
                Type = "classLevel",
                Class = "Brawler",
                Count = 20
            }
        });
    elseif v == "Priest" then
        table.insert(u1.Items, {
            Id = "PaladinSummons",
            Kind = "Subclass",
            Class = "Paladin",
            Name = "The Paladin Summons",
            Price = 600,
            Boon = "Take it into a Dread 15+ run as a Priest. With 500 healing given and 10 Condemned foes slain, the sealed chapel in the Hollow Below will open. Defend it from the Knell to unlock the Paladin.",
            Glyph = "Star",
            Encounter = "Saintsmire",
            Req = {
                Type = "classLevel",
                Class = "Priest",
                Count = 15,
                Also = { {
                        Class = "Warrior",
                        Count = 15
                    } }
            }
        });
    elseif v == "Ranger" then
        table.insert(u1.Items, {
            Id = "StormSummons",
            Kind = "Subclass",
            Class = "Stormslinger",
            Name = "The Storm Summons",
            Price = 600,
            Boon = "Take it into a Dread 15+ run as a Ranger and the Stormbreak can find you in the Hollow Below. Climb the spires through the storm, turn the three summit vanes toward the spire\'s heart, and beat the gunslinger the lightning brings to unlock the Stormslinger.",
            Glyph = "Star",
            Encounter = "Stormbreak",
            Req = {
                Type = "classLevel",
                Class = "Ranger",
                Count = 20
            }
        });
        table.insert(u1.Items, {
            Id = "MistSummons",
            Kind = "Subclass",
            Class = "Mistwalker",
            Name = "The Mist Summons",
            Price = 600,
            Boon = "Take it into a Dread 15+ run as a Rogue and the Pale Hedge can find you in the Grimwood. Four lanterns over the hedge each need one thing: a level 20 Rogue, a Dread 15+ run, this summons, and 15 dodges and critical hits together this run. Light all four to part the hedge, find the wounded master in the Salle and beat the Starved to unlock the Mistwalker.",
            Glyph = "Star",
            Encounter = "PaleHedge",
            Req = {
                Type = "classLevel",
                Class = "Rogue",
                Count = 20
            }
        });
    else
        table.insert(u1.Items, {
            Kind = "Subclass",
            Price = 1500,
            Glyph = "Star",
            Later = true,
            Id = "Subclass" .. v,
            Class = v,
            Name = v .. " Subclass",
            Req = {
                Type = "seal",
                Count = 5,
                Class = v
            },
            Boon = "Opens the " .. v .. "\'s subclass."
        });
    end;
end;

u1.Icons = {
    CovenEmber = "rbxassetid://108317576732041",
    HedgeWitchsThimble = "rbxassetid://90915204476816",
    WickerPoppet = "rbxassetid://80140233117565",
    SquiresSunMedal = "rbxassetid://117891123193565",
    SunstonePommel = "rbxassetid://131119000482358",
    TwinFlameReliquary = "rbxassetid://134035190027430",
    BearsarkPelt = "rbxassetid://72434200755808",
    HrolfsTorc = "rbxassetid://124850419944442",
    BearsarkWarHorn = "rbxassetid://124102501367013",
    WornCollar = "rbxassetid://87153168028205",
    DroversBell = "rbxassetid://75972782143552",
    PaleMothersFang = "rbxassetid://100025257536686",
    TwinFates = "rbxassetid://88929501999062",
    LastLight = "rbxassetid://124168121597089",
    PactOfAsh = "rbxassetid://110945927834670",
    BlackCandle = "rbxassetid://81965204571074",
    Overreach = "rbxassetid://126627086428591",
    ChampionsBelt = "rbxassetid://86764963967646",
    CrackedFocus = "rbxassetid://114568190734126",
    CrackedMouthguard = "rbxassetid://84283568031436",
    EldersBowstring = "rbxassetid://100218155476247",
    FencesLedger = "rbxassetid://133327022007915",
    FletchersPouch = "rbxassetid://130790414899713",
    GrandsiresWhetstone = "rbxassetid://115949751896153",
    HangedMansOak = "rbxassetid://81779989664348",
    RallyingBanner = "rbxassetid://74669145435942",
    LeyBoundCodex = "rbxassetid://116689128366164",
    LostPilgrim = "rbxassetid://76942601656956",
    MartyrsRosary = "rbxassetid://112461300901273",
    PilgrimsCenser = "rbxassetid://116694237327105",
    PoachersCamp = "rbxassetid://110455912744495",
    PresetPage2 = "rbxassetid://75299533673688",
    PresetPage3 = "rbxassetid://103101780127860",
    RavensTithe = "rbxassetid://103081418073633",
    RimeEtchedBand = "rbxassetid://83993828975308",
    SaintsKnucklebone = "rbxassetid://110494669350640",
    ShieldWallStrap = "rbxassetid://99414222867024",
    SmokeVial = "rbxassetid://94211400404982",
    SunkenShrine = "rbxassetid://84113610511532",
    TapedKnuckles = "rbxassetid://85362351760828",
    TrappersCoil = "rbxassetid://133909212990117",
    WidowsThread = "rbxassetid://82231802306458"
};
u1.Index = {};

for i, v in u1.Items do
    v.Order = i;
    v.Icon = u1.Icons[v.Id] or v.Icon;
    u1.Index[v.Id] = v;
end;

local function tableOf(p41) -- Line: 206
    return type(p41) == "table" and p41 and p41 or {};
end;

local function number(p42) -- Line: 210
    return type(p42) == "number" and p42 and p42 or 0;
end;

function u1.Get(p43) -- Line: 214
    -- upvalues: u1 (copy)
    return u1.Index[p43];
end;

function u1.Icon(p44) -- Line: 218
    -- upvalues: u1 (copy)
    return p44 and (p44.Icon or u1.Glyphs[p44.Glyph] or "") or "";
end;

function u1.Carried(p45, p46) -- Line: 222
    -- upvalues: u1 (copy)
    if type(p45) ~= "table" then
        return nil;
    end;

    local v47 = u1.Clean(p45.Owned);

    return u1.Get(u1.CleanCarry(p45.Carry, v47)[p46]);
end;

function u1.List(p48, p49) -- Line: 228
    -- upvalues: u1 (copy)
    local v50 = {};

    for _, v in u1.Items do
        if v.Kind == p48 and not (p49 and (v.Class ~= nil and v.Class ~= p49)) then
            table.insert(v50, v);
        end;
    end;

    return v50;
end;

function u1.Stats(p51, p52) -- Line: 238
    -- upvalues: CampData (copy)
    local v53 = CampData.Stats(p51, p52);
    local Statistics = p51.Statistics;
    local Blessings = (type(Statistics) == "table" and Statistics and Statistics or {}).Blessings;
    v53.Blessings = type(Blessings) == "number" and Blessings and Blessings or 0;
    local Vows = p51.Vows;
    local Seals = (type(Vows) == "table" and Vows and Vows or {}).Seals;
    local v54 = {};

    for i, v in type(Seals) == "table" and Seals and Seals or {} do
        if type(i) == "string" and type(v) == "number" then
            v54[i] = v;
        end;
    end;

    v53.Seals = v54;
    local table_clone = table.clone;
    local Camp = p51.Camp;
    local Owned = (type(Camp) == "table" and Camp and Camp or {}).Owned;
    v53.CampOwned = table_clone(type(Owned) == "table" and Owned and Owned or {});

    return v53;
end;

local function counted(p55, p56, p57) -- Line: 253
    return {
        Text = p57,
        Have = math.min(p55, p56),
        Need = p56,
        Done = p56 <= p55
    };
end;

local u88 = {
    blessings = function(p58, p59) -- Line: 259
        local Blessings = p58.Blessings;
        local v60 = type(Blessings) == "number" and Blessings and Blessings or 0;
        local Count = p59.Count;

        return {
            Text = string.format("Swear %d oaths at the Shrine", p59.Count),
            Have = math.min(v60, Count),
            Need = Count,
            Done = Count <= v60
        };
    end,

    slay = function(p61, p62) -- Line: 263
        local v63 = 0;

        for _, v in p62.Ids do
            local AllKills = p61.AllKills;
            local v64 = (type(AllKills) == "table" and AllKills and AllKills or {})[v];
            v63 = v63 + (type(v64) == "number" and v64 and v64 or 0);
        end;

        local Count = p62.Count;

        return {
            Text = string.format("Slay %d %s", p62.Count, p62.Label or table.concat(p62.Ids, " or ")),
            Have = math.min(v63, Count),
            Need = Count,
            Done = Count <= v63
        };
    end,

    seal = function(p65, p66) -- Line: 271
        local Seals = p65.Seals;
        local v67 = (type(Seals) == "table" and Seals and Seals or {})[p66.Class];
        local v68 = type(v67) == "number" and v67 and v67 or 0;
        local Count = p66.Count;

        return {
            Text = string.format("Break the Dread %d seal as a %s", p66.Count, p66.Class),
            Have = math.min(v68, Count),
            Need = Count,
            Done = Count <= v68
        };
    end,

    falls = function(p69, p70) -- Line: 276
        local Falls = p69.Falls;
        local v71 = type(Falls) == "number" and Falls and Falls or 0;
        local Count = p70.Count;

        return {
            Text = string.format("Fall in %d runs", p70.Count),
            Have = math.min(v71, Count),
            Need = Count,
            Done = Count <= v71
        };
    end,

    level = function(p72, p73) -- Line: 280
        local Levels = p72.Levels;
        local v74 = 0;

        for _, v in type(Levels) == "table" and Levels and Levels or {} do
            local v75 = type(v) == "number" and v and v or 0;
            v74 = math.max(v74, v75);
        end;

        local Count = p73.Count;

        return {
            Text = string.format("Reach level %d with any class", p73.Count),
            Have = math.min(v74, Count),
            Need = Count,
            Done = Count <= v74
        };
    end,

    classLevel = function(p76, p77) -- Line: 288
        if not p77.Also then
            local Levels = p76.Levels;
            local v78 = (type(Levels) == "table" and Levels and Levels or {})[p77.Class];
            local v79 = type(v78) == "number" and v78 and v78 or 0;
            local Count = p77.Count;

            return {
                Text = string.format("Reach level %d as a %s", p77.Count, p77.Class),
                Have = math.min(v79, Count),
                Need = Count,
                Done = Count <= v79
            };
        end;

        local v80 = {
            {
                Class = p77.Class,
                Count = p77.Count
            }
        };

        for _, v in p77.Also do
            table.insert(v80, v);
        end;

        local v81 = 1;
        local v82 = {};
        local v83 = true;

        for _, v in v80 do
            local Levels = p76.Levels;
            local v84 = (type(Levels) == "table" and Levels and Levels or {})[v.Class];
            local v85 = (type(v84) == "number" and v84 and v84 or 0) / math.max(v.Count, 1);
            v81 = math.min(v81, v85);
            table.insert(v82, "a " .. v.Class);

            if v83 then
                v83 = v.Count == p77.Count;
            end;
        end;

        local v86;

        if v83 then
            v86 = string.format("Reach level %d as %s", p77.Count, table.concat(v82, " and "));
        else
            local v87 = {};

            for _, v in v80 do
                table.insert(v87, string.format("%s %d", v.Class, v.Count));
            end;

            v86 = "Reach " .. table.concat(v87, " and ");
        end;

        local math_floor_ret = math.floor(v81 * p77.Count);
        local Count = p77.Count;

        return {
            Text = v86,
            Have = math.min(math_floor_ret, Count),
            Need = Count,
            Done = Count <= math_floor_ret,
            Done = v81 >= 1
        };
    end
};

function u1.Check(p89, p90) -- Line: 319
    -- upvalues: u88 (copy), CampData (copy)
    local v91 = p89 or {};
    local v92;

    if p90 then
        v92 = u88[p90.Type];
    else
        v92 = p90;
    end;

    local v93;

    if v92 then
        v93 = v92(v91, p90);
    else
        v93 = CampData.Check(v91, p90);
    end;

    if v91.All == true then
        v93.Done = true;
        v93.Have = v93.Need;
    end;

    return v93;
end;

function u1.Owns(p94, p95) -- Line: 335
    -- upvalues: u1 (copy)
    if type(p94) ~= "table" then
        return false;
    end;

    local v96 = u1.MovedFrom[p95];
    local v97;

    if p94[p95] == true then
        v97 = true;
    elseif v96 == nil then
        v97 = false;
    else
        v97 = p94[v96] == true;
    end;

    return v97;
end;

function u1.NeedsText(p98) -- Line: 341
    -- upvalues: CampData (copy), u1 (copy)
    local Needs = p98.Needs;

    if not Needs then
        return nil;
    end;

    if Needs.Station then
        local v99 = CampData.Get(Needs.Station);

        return "Build the " .. (v99 and v99.Name or Needs.Station) .. " first";
    end;

    if not Needs.Item then
        return nil;
    end;

    local v100 = u1.Get(Needs.Item);

    return "Buy the " .. (v100 and v100.Name or Needs.Item) .. " first";
end;

function u1.NeedsMet(p101, p102, p103) -- Line: 355
    -- upvalues: CampData (copy), u1 (copy)
    local Needs = p103.Needs;

    if not Needs then
        return true;
    end;

    if not Needs.Station then
        return not Needs.Item and true or u1.Owns(p101, Needs.Item);
    end;

    local v104 = true;
    local v105;

    if p102 then
        v105 = p102.CampOwned;
    else
        v105 = p102;
    end;

    if CampData.Level(type(v105) == "table" and v105 and v105 or {}, Needs.Station) >= 1 then
        p102 = v104;
    elseif p102 then
        p102 = p102.All == true;
    end;

    return p102;
end;

function u1.State(p106, p107, p108, p109) -- Line: 367
    -- upvalues: u1 (copy)
    local v110 = u1.Check(p107, p109.Req);

    if p109.Later or p109.Closed then
        return "Soon", v110;
    end;

    if u1.Owns(p106, p109.Id) then
        if p109.Kind == "Heirloom" and (type(p108) == "table" and p108[p109.Class] == p109.Id) then
            return "Carry", v110;
        end;

        return "Own", v110;
    end;

    if not v110.Done then
        return "Lock", v110;
    end;

    if u1.NeedsMet(p106, p107, p109) then
        return "Buy", v110;
    end;

    return "Needs", v110;
end;

u1.Moved = {
    ShrineTide = "ShrineCrown",
    ShrineBulwark = "ShrineEcho",
    ShrineOwl = "ShrineMirror",
    ShrineUnyielding = "ShrineLongNight"
};
u1.MovedFrom = {};

for i, v in u1.Moved do
    u1.MovedFrom[v] = i;
end;

function u1.Clean(p111) -- Line: 393
    -- upvalues: u1 (copy)
    local v112 = {};

    for i, v in type(p111) == "table" and p111 and p111 or {} do
        local v113 = u1.Get(u1.Moved[i] or i);

        if v == true and (v113 and not v113.Later) then
            v112[v113.Id] = true;
        end;
    end;

    return v112;
end;

function u1.CleanCarry(p114, p115) -- Line: 404
    -- upvalues: u1 (copy)
    local v116 = {};

    for i, v in type(p114) == "table" and p114 and p114 or {} do
        local v117 = u1.Get(v);

        if v117 and (v117.Kind == "Heirloom" and (v117.Class == i and u1.Owns(p115, v))) then
            v116[i] = v;
        end;
    end;

    return v116;
end;

function u1.Pages(p118) -- Line: 415
    -- upvalues: u1 (copy)
    local v119 = 1;

    for _, v in u1.Items do
        if v.Kind == "Preset" and u1.Owns(p118, v.Id) then
            v119 = math.max(v119, v.Page);
        end;
    end;

    return v119;
end;

function u1.Counts(p120, p121, p122, p123) -- Line: 425
    -- upvalues: u1 (copy)
    local v124 = 0;
    local v125 = 0;
    local v126 = 0;

    for _, v in u1.List(p122) do
        if not (v.Later or v.Closed) then
            v124 = v124 + 1;
            local v127 = u1.State(p120, p121, p123, v);

            if v127 == "Own" or v127 == "Carry" then
                v125 = v125 + 1;
            elseif v127 == "Buy" then
                v126 = v126 + 1;
            end;
        end;
    end;

    return v125, v124, v126;
end;

function u1.Toggles(p128) -- Line: 441
    local v129;

    if p128 == nil then
        v129 = false;
    else
        v129 = p128.Kind == "Encounter" and true or p128.Toggle == true;
    end;

    return v129;
end;

function u1.CleanDisabled(p130, p131) -- Line: 445
    -- upvalues: u1 (copy)
    local v132 = {};

    for i, v in type(p130) == "table" and p130 and p130 or {} do
        if v == true and (u1.Owns(p131, i) and u1.Toggles(u1.Get(i))) then
            v132[i] = true;
        end;
    end;

    return v132;
end;

function u1.Active(p133, p134) -- Line: 455
    -- upvalues: u1 (copy)
    if type(p133) ~= "table" then
        return false;
    end;

    local v135 = u1.Get(p134);

    if v135 and v135.Closed then
        return false;
    end;

    if not u1.Owns(u1.Clean(p133.Owned), p134) then
        return false;
    end;

    local v136 = u1.Toggles(v135);

    if v136 then
        if type(p133.Disabled) == "table" then
            v136 = p133.Disabled[p134] == true;
        else
            v136 = false;
        end;
    end;

    return not v136;
end;

function u1.OwnedBy(p137, p138) -- Line: 463
    -- upvalues: u1 (copy)
    for _, v in type(p137) == "table" and p137 and p137 or {} do
        if u1.Owns(v, p138) then
            return true;
        end;
    end;

    return false;
end;

return u1;