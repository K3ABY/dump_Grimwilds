-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RaceData = require(ReplicatedStorage.Data.RaceData);
local ClassData = require(ReplicatedStorage.Data.ClassData);
local FaceData = require(ReplicatedStorage.Data.FaceData);
local SkillNodes = require(ReplicatedStorage.Data.SkillNodes);
local CharacterAppearance = require(ReplicatedStorage.Classes.CharacterAppearance);
local SkinData = require(ReplicatedStorage.Data.SkinData);
local u1 = {
    Classes = { "Warrior", "Priest", "Ranger", "Rogue", "Wizard", "Brawler", "Berserker", "Paladin", "Stormslinger", "Mistwalker", "Soulwarden", "Devourer" },
    HallClears = 0,
    OutfitChance = 0.05,
    DefaultRace = "Human",
    MaxParty = 4,
    MaxDread = 60,
    BoardSize = 3,
    MaxSameClass = 2,
    DayLength = 86400,
    RotationLength = 21600,
    StartLevel = 10,
    MaxLevel = 40,
    StartSlots = 3,
    MaxSlots = 6,
    SlotPrices = {
        [4] = 1000,
        [5] = 2000,
        [6] = 3000
    },
    RerollPrices = { 0, 100 },
    NameLength = {
        Min = 2,
        Max = 16
    },
    Stances = { "Balanced", "Aggressive", "Guardian", "Support" },
    BasePrice = 250,
    Grades = { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic" },
    RaceOdds = {
        Common = 51.5,
        Uncommon = 27,
        Rare = 14,
        Epic = 5,
        Legendary = 2.5,
        Mythic = 0.5
    },
    RaceScale = {
        Common = 1,
        Uncommon = 1.5,
        Rare = 2.5,
        Epic = 3,
        Legendary = 3.5,
        Mythic = 4
    },
    NeverRaces = {
        Starforged = true
    },
    TraitOrder = { "Common", "Rare", "Epic", "Legendary" },
    TraitOdds = {
        Common = 60,
        Rare = 30,
        Epic = 9,
        Legendary = 1
    },
    TraitScale = {
        Common = 1,
        Rare = 1.6,
        Epic = 3,
        Legendary = 10
    },
    PriceStep = 50,
    Traits = {
        {
            Id = "Hardy",
            Name = "Hardy",
            Rarity = "Common",
            Text = "+8% max health",
            HealthPercent = 8
        },
        {
            Id = "Keen",
            Name = "Keen",
            Rarity = "Common",
            Text = "+4% critical chance",
            CritChance = 4
        },
        {
            Id = "Stalwart",
            Name = "Stalwart",
            Rarity = "Common",
            Text = "+5% block chance",
            BlockChance = 5
        },
        {
            Id = "Quick",
            Name = "Quick",
            Rarity = "Common",
            Text = "+10% initiative",
            Initiative = 10
        },
        {
            Id = "QuickStudy",
            Name = "Quick Study",
            Rarity = "Common",
            Text = "+20% merc XP",
            XPPercent = 20
        },
        {
            Id = "ThickSkinned",
            Name = "Thick-Skinned",
            Rarity = "Common",
            Text = "Takes 5% less damage",
            DamageTakenPercent = 5
        },
        {
            Id = "Brutal",
            Name = "Brutal",
            Rarity = "Common",
            Text = "+10% critical damage",
            CritDamage = 10
        },
        {
            Id = "Focused",
            Name = "Focused",
            Rarity = "Common",
            Text = "+10% max mana",
            ManaPercent = 10
        },
        {
            Id = "Mighty",
            Name = "Mighty",
            Rarity = "Common",
            Text = "+2 to its main stat",
            MainStat = 2
        },
        {
            Id = "Thrifty",
            Name = "Thrifty",
            Rarity = "Common",
            Text = "Its purse starts each run with +50 gold",
            Gold = 50
        },
        {
            Id = "Bloodthirsty",
            Name = "Bloodthirsty",
            Rarity = "Rare",
            Text = "+15% damage while under half health",
            DamagePercent = 15,
            Below = 0.5
        },
        {
            Id = "SteadyHands",
            Name = "Steady Hands",
            Rarity = "Rare",
            Text = "+15% healing done",
            HealPercent = 15
        },
        {
            Id = "Nimble",
            Name = "Nimble",
            Rarity = "Rare",
            Text = "+6% dodge chance",
            DodgeChance = 6
        },
        {
            Id = "Avenger",
            Name = "Avenger",
            Rarity = "Rare",
            Text = "+25% damage on its next hit after an ally goes down",
            DamagePercent = 25
        },
        {
            Id = "Opportunist",
            Name = "Opportunist",
            Rarity = "Rare",
            Text = "+15% damage to enemies under half health",
            DamagePercent = 15,
            Below = 0.5
        },
        {
            Id = "Bodyguard",
            Name = "Bodyguard",
            Rarity = "Rare",
            Text = "+10% block chance while its owner is under half health",
            BlockChance = 10,
            Below = 0.5
        },
        {
            Id = "Momentum",
            Name = "Momentum",
            Rarity = "Rare",
            Text = "+3% damage for each turn it takes in a fight, up to +15%",
            StepPercent = 3,
            MaxPercent = 15
        },
        {
            Id = "Reaper",
            Name = "Reaper",
            Rarity = "Rare",
            Text = "Heals 5% of its max health when it lands a killing blow",
            HealPercent = 5
        },
        {
            Id = "IronWill",
            Name = "Iron Will",
            Rarity = "Rare",
            Text = "Ignores the first harmful effect put on it each fight"
        },
        {
            Id = "Unbreakable",
            Name = "Unbreakable",
            Rarity = "Epic",
            Text = "Once per fight, a killing blow leaves it at 1 health"
        },
        {
            Id = "Warded",
            Name = "Warded",
            Rarity = "Epic",
            Text = "Starts every fight with a ward of 10% of its max health",
            WardPercent = 10
        },
        {
            Id = "Duelist",
            Name = "Duelist",
            Rarity = "Epic",
            Text = "Its first hit each fight is always a critical hit"
        },
        {
            Id = "Resilient",
            Name = "Resilient",
            Rarity = "Epic",
            Text = "The first time each fight it drops under half health, it heals 20% of its max health",
            HealPercent = 20,
            Below = 0.5
        },
        {
            Id = "Inspiring",
            Name = "Inspiring",
            Rarity = "Epic",
            Text = "While it\'s alive, the rest of the party deals 5% more damage",
            DamagePercent = 5
        },
        {
            Id = "LuckyStar",
            Name = "Lucky Star",
            Rarity = "Legendary",
            Text = "+8% critical chance and +8% dodge chance",
            CritChance = 8,
            DodgeChance = 8
        },
        {
            Id = "Gifted",
            Name = "Gifted",
            Rarity = "Legendary",
            Text = "Also has a Rare and an Epic Trait",
            Bonus = { "Rare", "Epic" }
        },
        {
            Id = "Warbanner",
            Name = "Warbanner",
            Rarity = "Legendary",
            Text = "While it\'s alive, the rest of the party takes 8% less damage",
            DamageTakenPercent = 8
        }
    },
    GearSlots = { "Helmet", "Chest", "Boots", "Weapon" },
    GearRarities = { "Common", "Uncommon", "Rare", "Epic" },
    GearRarityScale = {
        Common = 1,
        Uncommon = 1.4,
        Rare = 1.9,
        Epic = 2.5
    },
    GearOdds = {
        Common = 60,
        Uncommon = 28,
        Rare = 10,
        Epic = 2
    },
    GearOddsPerDread = {
        Common = -0.5,
        Uncommon = 0.2,
        Rare = 0.2,
        Epic = 0.1
    },
    GearMinCommon = 15,
    GearFloor = 0.25,
    GearFullLevel = 10,
    ArmourySize = 40,
    GearNodeRarity = "Epic",
    GearSecondNode = 0.05,
    GearStatOrder = { "MaxHealth", "Power", "BlockChance", "DodgeChance", "CritChance", "CritDamage", "InitiativeBonus", "Healing" },
    GearStatNames = {
        MaxHealth = "Max Health",
        Power = "Damage",
        BlockChance = "Block Chance",
        DodgeChance = "Dodge Chance",
        CritChance = "Crit Chance",
        CritDamage = "Crit Damage",
        InitiativeBonus = "Initiative",
        Healing = "Healing"
    },
    GearPercent = {
        BlockChance = true,
        DodgeChance = true,
        CritChance = true,
        CritDamage = true,
        Healing = true,
        Power = true
    },
    PowerStats = {
        Warrior = { "PhysDamage" },
        Ranger = { "PhysDamage" },
        Priest = { "HolyDamage", "Healing" }
    },
    GearBases = {
        {
            Id = "IronCap",
            Name = "Iron Cap",
            Slot = "Helmet",
            Stats = {
                MaxHealth = 8,
                CritChance = 1.5
            }
        },
        {
            Id = "LeatherHood",
            Name = "Leather Hood",
            Slot = "Helmet",
            Stats = {
                MaxHealth = 4,
                CritChance = 2,
                DodgeChance = 1.5
            }
        },
        {
            Id = "WardenHelm",
            Name = "Warden Helm",
            Slot = "Helmet",
            Stats = {
                MaxHealth = 10,
                BlockChance = 1.5
            }
        },
        {
            Id = "MailShirt",
            Name = "Mail Shirt",
            Slot = "Chest",
            Stats = {
                MaxHealth = 14,
                BlockChance = 2.5
            }
        },
        {
            Id = "Gambeson",
            Name = "Padded Gambeson",
            Slot = "Chest",
            Stats = {
                MaxHealth = 10,
                DodgeChance = 1.5,
                InitiativeBonus = 4
            }
        },
        {
            Id = "Vestment",
            Name = "Blessed Vestment",
            Slot = "Chest",
            Stats = {
                MaxHealth = 10,
                Healing = 6
            }
        },
        {
            Id = "SwiftBoots",
            Name = "Swift Boots",
            Slot = "Boots",
            Stats = {
                MaxHealth = 4,
                DodgeChance = 2,
                InitiativeBonus = 6
            }
        },
        {
            Id = "IronshodBoots",
            Name = "Ironshod Boots",
            Slot = "Boots",
            Stats = {
                MaxHealth = 8,
                BlockChance = 1.5
            }
        },
        {
            Id = "HunterTreads",
            Name = "Hunter\'s Treads",
            Slot = "Boots",
            Stats = {
                InitiativeBonus = 10,
                CritChance = 1
            }
        },
        {
            Id = "KeenEdge",
            Name = "Keen Edge",
            Slot = "Weapon",
            Stats = {
                Power = 6,
                CritDamage = 6
            }
        },
        {
            Id = "HeavyArms",
            Name = "Heavy Arms",
            Slot = "Weapon",
            Stats = {
                Power = 9
            }
        },
        {
            Id = "BalancedArms",
            Name = "Balanced Arms",
            Slot = "Weapon",
            Stats = {
                Power = 4,
                CritChance = 2
            }
        }
    },
    Names = {
        Human = {
            Male = { "Aldric", "Bram", "Corwin", "Edric", "Gareth", "Halden", "Osric", "Tobin", "Rowan", "Wendel" },
            Female = { "Aveline", "Brenna", "Cora", "Edda", "Isolde", "Maren", "Rosalind", "Tamsin", "Wren", "Elsbeth" }
        },
        Stoneborn = {
            Male = { "Borrin", "Dagmar", "Grundal", "Hroth", "Korrik", "Thrain", "Ulfgar", "Brak" },
            Female = { "Brunna", "Dagny", "Helka", "Sigrun", "Torra", "Vigdis", "Grenna", "Astra" }
        },
        Sylvan = {
            Male = { "Aelric", "Caelan", "Faelan", "Ithren", "Lorien", "Talwyn", "Theron", "Vael" },
            Female = { "Aerin", "Elowen", "Ilsa", "Lyra", "Nimue", "Seren", "Sylvie", "Thalia" }
        },
        Feyborn = {
            Male = { "Briar", "Fennick", "Hollin", "Oberic", "Quill", "Thistle", "Wick", "Ash" },
            Female = { "Bramble", "Clover", "Fae", "Juniper", "Marigold", "Pip", "Sorrel", "Tansy" }
        },
        Gloamkin = {
            Male = { "Mordrin", "Nox", "Umbric", "Vesper", "Sable", "Grimm", "Shade", "Murk" },
            Female = { "Nyx", "Umbra", "Velka", "Wisp", "Morwen", "Ebba", "Lune", "Dimma" }
        },
        Vargr = {
            Male = { "Fenrik", "Garm", "Ulvar", "Skoll", "Ragnar", "Torvald", "Vigo", "Bjorn" },
            Female = { "Freydis", "Hilde", "Runa", "Sigra", "Ylva", "Kari", "Astrid", "Gunna" }
        },
        Duskborn = {
            Male = { "Azrel", "Cassian", "Darius", "Malchior", "Sorin", "Valen", "Corvus", "Lucan" },
            Female = { "Ambra", "Celene", "Liora", "Mirela", "Noctua", "Selis", "Vespera", "Ilyria" }
        },
        Felari = {
            Male = { "Kesh", "Tavi", "Mirro", "Saffir", "Zahir", "Rook", "Jinn", "Ravi" },
            Female = { "Amara", "Leysa", "Mira", "Sahra", "Tali", "Zara", "Kesha", "Inara" }
        },
        Hollowborn = {
            Male = { "Ashen", "Cinder", "Grael", "Hollis", "Mort", "Rennick", "Silas", "Tharn" },
            Female = { "Ashlin", "Cerys", "Ivy", "Mab", "Pell", "Rue", "Senna", "Vela" }
        },
        Corvin = {
            Male = { "Corvick", "Crake", "Dunlin", "Kestrel", "Pike", "Shrike", "Talon", "Wick" },
            Female = { "Avocet", "Brisa", "Kitta", "Merla", "Pica", "Rhea", "Starla", "Teal" }
        },
        Vespertil = {
            Male = { "Ardel", "Castor", "Lazlo", "Malek", "Quillon", "Severin", "Vasil", "Zoltan" },
            Female = { "Carmilla", "Ilona", "Mina", "Nadja", "Sabine", "Vesna", "Yelena", "Zora" }
        },
        Revenant = {
            Male = { "Absalom", "Bane", "Draven", "Gaunt", "Lazarus", "Mordecai", "Thorne", "Wraith" },
            Female = { "Ashka", "Bleak", "Dirge", "Hesper", "Lenore", "Morrow", "Requie", "Vesperine" }
        },
        Runeborn = {
            Male = { "Aurik", "Dagaz", "Eiwaz", "Hagal", "Ingvar", "Kenaz", "Othal", "Tiwaz" },
            Female = { "Ansa", "Berka", "Elhaz", "Isa", "Laguz", "Runa", "Sowilo", "Wynna" }
        },
        Wyrmkin = {
            Male = { "Ashgar", "Drakon", "Ignar", "Kaelith", "Pyrrus", "Scorvane", "Torvak", "Vyrax" },
            Female = { "Aurelith", "Cindra", "Drakna", "Ember", "Nythra", "Saphira", "Vaelora", "Zyrah" }
        },
        Hellsworn = {
            Male = { "Azrakel", "Brimmoth", "Cindrak", "Malphar", "Pyrael", "Sargoth", "Vorrex", "Zethar" },
            Female = { "Ashka", "Belith", "Cinderis", "Morvaine", "Pyra", "Sythra", "Vexa", "Ysolde" }
        },
        Kitsune = {
            Male = { "Akio", "Haru", "Kaito", "Ren", "Shiro", "Sora", "Tsukio", "Yoru" },
            Female = { "Akane", "Hana", "Kiyo", "Kohaku", "Miko", "Sakura", "Tamamo", "Yuki" }
        }
    },
    Hair = {
        Male = { "Charmer", "Pal", "Brown", "Spiky", "Spikes", "Messy", "Shaggy", "Anime", "Cool Cut", "Clean Spikes", "Short Wolf", "Parted", "Grunge Wolf", "Messy Boy", "Fringe", "Middle Swept", "Messy Anime", "Curly", "Manga Hero", "Swept", "Layered", "Thin Bangs", "Tousled", "Middle Part", "Front Swoop", "Fluffy Shag", "Messy Manga", "Mullet", "Crop", "Side Shave", "Swept Dark", "Shaggy Classic", "Wolf Short", "Tied Back", "Wolfcut" },
        Female = { "Bun", "Updo", "Long", "Beautiful", "Straight", "Ponytail", "Belfast Waves", "Cinnamon", "Royal Braid", "Ethereal", "Twin Tails", "Side Buns", "Big Curls", "Lush Waves", "French Braids", "Messy Buns", "Action Pony", "Flowy Tails", "Long Locks", "Split Bangs", "Pastel", "High Pony", "Beach Waves", "Long Straight", "Trim Pony", "Mermaid", "Braid Ponies", "High Tails", "Blunt Bangs", "Flowy", "Twin Braids", "Short Bun", "Silver Locks", "Bun Braid", "Low Buns", "Soft Curls", "Dawn", "Braided Pony", "Soho", "Long Pony", "Preppy Braid", "Soho Curls", "Long Curls", "Wolfcut", "Short Wolf" }
    },
    Brows = {
        Male = { "Default", "Thick", "Stern", "Thin", "Slit" },
        Female = { "Default", "Thin", "Arched", "Soft", "Kind" }
    },
    LegacyRanks = {
        Recruit = 10,
        Sworn = 18,
        Veteran = 25,
        Champion = 31
    },
    LegacyRacePrices = {
        Common = 200,
        Uncommon = 400,
        Rare = 800,
        Epic = 1200
    }
};

local function pick(p2, p3) -- Line: 183
    if type(p3) == "table" and #p3 ~= 0 then
        return p3[p2:NextInteger(1, #p3)];
    end;

    return nil;
end;

local function weighted(p4, p5, p6) -- Line: 188
    local v7 = 0;

    for _, v in p6 do
        v7 = v7 + (p5[v] or 0);
    end;

    local v8 = p4:NextNumber(0, v7);

    for _, v in p6 do
        v8 = v8 - (p5[v] or 0);

        if v8 < 0 then
            return v;
        end;
    end;

    return p6[1];
end;

local function gradeIndex(p9) -- Line: 203
    -- upvalues: u1 (copy)
    return table.find(u1.Grades, p9) or 1;
end;

function u1.IsClass(p10) -- Line: 207
    -- upvalues: u1 (copy)
    local v11;

    if type(p10) == "string" then
        v11 = table.find(u1.Classes, p10) ~= nil;
    else
        v11 = false;
    end;

    return v11;
end;

function u1.Parent(p12) -- Line: 211
    -- upvalues: ClassData (copy)
    local v13 = ClassData[p12];

    return v13 and v13.Parent or nil;
end;

function u1.Day(p14) -- Line: 216
    -- upvalues: u1 (copy)
    local v15 = p14 or DateTime.now().UnixTimestamp;

    return math.floor(v15 / u1.DayLength);
end;

function u1.Rotation(p16) -- Line: 220
    -- upvalues: u1 (copy)
    local v17 = p16 or DateTime.now().UnixTimestamp;

    return math.floor(v17 / u1.RotationLength);
end;

function u1.ResetIn(p18) -- Line: 224
    -- upvalues: u1 (copy)
    local v19 = p18 or DateTime.now().UnixTimestamp;

    return (u1.Rotation(v19) + 1) * u1.RotationLength - v19;
end;

function u1.Seed(p20, p21, p22) -- Line: 229
    local v23 = tonumber(p20) or 0;

    return (math.abs(v23) % 2147483 * 7919 + (tonumber(p21) or 0) * 104729 + (tonumber(p22) or 0) * 15485863) % 2147483647;
end;

function u1.Trait(p24) -- Line: 234
    -- upvalues: u1 (copy)
    for _, v in u1.Traits do
        if v.Id == p24 then
            return v;
        end;
    end;

    return nil;
end;

function u1.Rarity(p25) -- Line: 243
    -- upvalues: RaceData (copy)
    local v26 = RaceData.Races[p25];

    return v26 and v26.Rarity or nil;
end;

function u1.VariantTitle(p27, p28) -- Line: 248
    -- upvalues: RaceData (copy)
    if not (p28 and (RaceData.ShowsVariants and RaceData.ShowsVariants(p27))) then
        return nil;
    end;

    local v29 = RaceData.Variant(p27, p28);
    local v30;

    if v29 then
        v30 = v29.Title or v29.Name or nil;
    else
        v30 = nil;
    end;

    return v30;
end;

function u1.Hireable(p31) -- Line: 254
    -- upvalues: RaceData (copy), u1 (copy)
    local v32 = RaceData.Races[p31];
    local v33;

    if type(v32) == "table" then
        v33 = not (v32.Hidden or (v32.DevOnly or u1.NeverRaces[p31])) and u1.RaceOdds[v32.Rarity] ~= nil;
    else
        v33 = false;
    end;

    return v33;
end;

function u1.RacesOf(p34) -- Line: 259
    -- upvalues: RaceData (copy), u1 (copy)
    local v35 = {};

    for _, v in RaceData.Rollable() do
        if u1.Hireable(v) and RaceData.Races[v].Rarity == p34 then
            table.insert(v35, v);
        end;
    end;

    return v35;
end;

function u1.RollRace(p36) -- Line: 269
    -- upvalues: u1 (copy), weighted (copy)
    local v37 = {};

    for _, v in u1.Grades do
        if #u1.RacesOf(v) > 0 then
            table.insert(v37, v);
        end;
    end;

    local v38 = weighted(p36, u1.RaceOdds, v37);
    local v39 = u1.RacesOf(v38);
    local v40;

    if type(v39) == "table" and #v39 ~= 0 then
        v40 = v39[p36:NextInteger(1, #v39)];
    else
        v40 = nil;
    end;

    return v40 or u1.DefaultRace;
end;

function u1.RollTrait(p41, p42) -- Line: 280
    -- upvalues: weighted (copy), u1 (copy)
    local v43 = weighted(p41, u1.TraitOdds, p42 or u1.TraitOrder);
    local v44 = {};

    for _, v in u1.Traits do
        if v.Rarity == v43 then
            table.insert(v44, v.Id);
        end;
    end;

    if type(v44) == "table" and #v44 ~= 0 then
        return v44[p41:NextInteger(1, #v44)];
    end;

    return nil;
end;

function u1.RollBonusTrait(p45, p46) -- Line: 291
    -- upvalues: u1 (copy)
    local v47 = u1.Trait(p46);

    if v47 then
        v47 = v47.Bonus;
    end;

    if not v47 then
        return nil, nil;
    end;

    local v48;

    if v47[1] then
        v48 = u1.RollTrait(p45, { v47[1] }) or nil;
    else
        v48 = nil;
    end;

    return v48, v47[2] and u1.RollTrait(p45, { v47[2] }) or nil;
end;

function u1.RollOutfit(p49, p50, p51) -- Line: 300
    -- upvalues: u1 (copy), SkinData (copy)
    if p49:NextNumber() >= u1.OutfitChance then
        return nil;
    end;

    local v52 = {};

    for i, v in SkinData.Skins do
        if v.Class == p50 and (v.Race == nil or v.Race == p51) then
            table.insert(v52, i);
        end;
    end;

    table.sort(v52);

    if type(v52) == "table" and #v52 ~= 0 then
        return v52[p49:NextInteger(1, #v52)];
    end;

    return nil;
end;

function u1.TraitIds(p53) -- Line: 312
    -- upvalues: u1 (copy)
    local v54 = {};

    if type(p53) ~= "table" then
        return v54;
    end;

    for _, v in { p53.Trait, p53.BonusTrait, p53.ExtraTrait } do
        if u1.Trait(v) and not table.find(v54, v) then
            table.insert(v54, v);
        end;
    end;

    return v54;
end;

function u1.FillBonusTraits(p55) -- Line: 323
    -- upvalues: u1 (copy)
    local v56;

    if type(p55) == "table" then
        v56 = u1.Trait(p55.Trait);
    else
        v56 = false;
    end;

    if v56 then
        v56 = v56.Bonus;
    end;

    if not v56 then
        return false;
    end;

    local Random_new = Random.new;
    local v57 = tonumber(p55.Seed) or 1;
    local v58 = Random_new((math.floor(v57)));
    local v59, v59 = u1.RollBonusTrait(v58, p55.Trait);
    local v60;

    if u1.Trait(p55.BonusTrait) then
        v60 = false;
    else
        p55.BonusTrait = v59;
        v60 = true;
    end;

    if v56[2] and not u1.Trait(p55.ExtraTrait) then
        if v59 == p55.BonusTrait then
            if v59 == p55.BonusTrait or not v59 then
                v59 = nil;
            end;
        end;

        p55.ExtraTrait = v59;
        v60 = true;
    end;

    return v60;
end;

local function available(p61, p62) -- Line: 345
    local v63 = {};

    for _, v in p61 do
        if table.find(p62, v) then
            table.insert(v63, v);
        end;
    end;

    return v63;
end;

function u1.RollLook(u64, u65, p66) -- Line: 355
    -- upvalues: RaceData (copy), u1 (copy), CharacterAppearance (copy), available (copy), FaceData (copy)
    local v67 = RaceData.Races[u65] or RaceData.Races[u1.DefaultRace];
    local u68;

    if RaceData.HasVariants and RaceData.HasVariants(u65) then
        u68 = RaceData.RollVariant(u64, u65) or nil;
    else
        u68 = nil;
    end;

    local v69 = p66 == "Female";
    local v70 = CharacterAppearance.HairPresets();
    local v71 = available(v69 and u1.Hair.Female or u1.Hair.Male, v70);

    local function _(p72, p73) -- Line: 361
        -- upvalues: RaceData (ref), u65 (copy), u68 (copy), u64 (copy)
        local v74 = RaceData.FaceOptions(u65, u68, p72);

        if v74 and #v74 > 0 then
            local v75 = u64;

            if type(v74) == "table" and #v74 ~= 0 then
                return v74[v75:NextInteger(1, #v74)];
            end;

            return nil;
        end;

        local v76 = u64;

        if type(p73) == "table" and #p73 ~= 0 then
            return p73[v76:NextInteger(1, #p73)];
        end;

        return nil;
    end;

    local function _(p77) -- Line: 368
        local v78 = {};

        for _, v in p77 do
            table.insert(v78, v.Name);
        end;

        return v78;
    end;

    local v79 = {
        Accessory = 1,
        Extra = 1,
        Race = u65,
        Variant = u68,
        Body = v69 and "Female" or "Male",
        Lashes = v69
    };
    local v80 = #RaceData.SkinPalette(u65, u68);
    v79.Skin = u64:NextInteger(1, (math.max(1, v80)));
    local v81 = #RaceData.HairPalette(u65, u68);
    v79.HairColour = u64:NextInteger(1, (math.max(1, v81)));
    local v82 = #RaceData.EyePalette(u65, u68);
    v79.EyeColour = u64:NextInteger(1, (math.max(1, v82)));
    v79.Tint = u64:NextInteger(1, (math.max(1, v67.Tints and (#v67.Tints or 1) or 1)));
    local v83;

    if type(v71) == "table" and #v71 ~= 0 then
        v83 = v71[u64:NextInteger(1, #v71)];
    else
        v83 = nil;
    end;

    v79.Hair = v83 or (v70[2] or "None");
    local v84 = {};

    for _, v in FaceData.Eyes do
        table.insert(v84, v.Name);
    end;

    local v85 = RaceData.FaceOptions(u65, u68, "Eyes");
    local v86;

    if v85 and #v85 > 0 then
        if type(v85) == "table" and #v85 ~= 0 then
            v86 = v85[u64:NextInteger(1, #v85)];
        else
            v86 = nil;
        end;
    elseif type(v84) == "table" and #v84 ~= 0 then
        v86 = v84[u64:NextInteger(1, #v84)];
    else
        v86 = nil;
    end;

    v79.Eyes = v86;
    local v87 = v69 and u1.Brows.Female or u1.Brows.Male;
    local v88 = RaceData.FaceOptions(u65, u68, "Brows");
    local v89;

    if v88 and #v88 > 0 then
        if type(v88) == "table" and #v88 ~= 0 then
            v89 = v88[u64:NextInteger(1, #v88)];
        else
            v89 = nil;
        end;
    elseif type(v87) == "table" and #v87 ~= 0 then
        v89 = v87[u64:NextInteger(1, #v87)];
    else
        v89 = nil;
    end;

    v79.Brows = v89;
    local v90 = {};

    for _, v in FaceData.Mouths do
        table.insert(v90, v.Name);
    end;

    local v91 = RaceData.FaceOptions(u65, u68, "Mouths");
    local v92;

    if v91 and #v91 > 0 then
        if type(v91) == "table" and #v91 ~= 0 then
            v92 = v91[u64:NextInteger(1, #v91)];
        else
            v92 = nil;
        end;
    elseif type(v90) == "table" and #v90 ~= 0 then
        v92 = v90[u64:NextInteger(1, #v90)];
    else
        v92 = nil;
    end;

    v79.Mouth = v92;
    v79.Marking = u64:NextInteger(1, (math.max(1, v67.Markings and (#v67.Markings or 1) or 1)));
    v79.Pupil = u64:NextInteger(1, (math.max(1, v67.Pupils and (#v67.Pupils or 1) or 1)));
    local v93 = CharacterAppearance.AccessoryOptions(v67, u68);

    if type(v93) == "table" and #v93 > 0 then
        v79.Accessory = u64:NextInteger(1, #v93);
    end;

    local v94 = CharacterAppearance.ExtraOptions(v67, u68);

    if type(v94) == "table" and #v94 > 0 then
        v79.Extra = u64:NextInteger(1, #v94);
    end;

    return CharacterAppearance.Normalise(v79, u65);
end;

function u1.RollName(p95, p96, p97) -- Line: 404
    -- upvalues: u1 (copy)
    local v98 = u1.Names[p96] or u1.Names[u1.DefaultRace];
    local v99 = p97 == "Female" and v98.Female or v98.Male;
    local v100;

    if type(v99) == "table" and #v99 ~= 0 then
        v100 = v99[p95:NextInteger(1, #v99)];
    else
        v100 = nil;
    end;

    return v100 or "Sellsword";
end;

function u1.Sides(p101) -- Line: 409
    -- upvalues: SkillNodes (copy)
    return SkillNodes.WebSides and SkillNodes.WebSides[p101] or {};
end;

function u1.Plan(u102, p103, p104, p105) -- Line: 413
    -- upvalues: SkillNodes (copy), u1 (copy)
    local v106 = SkillNodes[u102];

    if not (v106 and (SkillNodes.IsWeb and SkillNodes.IsWeb(u102))) then
        return {};
    end;

    local v107 = p105 or SkillNodes.PointLevel(u1.MaxLevel);
    local v108 = u1.Sides(u102);
    local v109 = v108[1] == p103 and v108[2] or v108[1];
    local v110 = {};

    for i, v in v106 do
        if type(v) == "table" and v.Dependencies then
            table.insert(v110, i);
        end;
    end;

    table.sort(v110);
    local Random_new_ret = Random.new(tonumber(p104) or 1);
    local v111 = {};

    for _, v in v110 do
        v111[v] = Random_new_ret:NextNumber();
    end;

    local v112 = {};

    for _, v in v110 do
        v112[v] = v112[v] or {};
        local v113 = v;

        for _, v2 in v106[v].Links or {} do
            if v106[v2] and v106[v2].Dependencies then
                v112[v2] = v112[v2] or {};
                v112[v113][v2] = true;
                v112[v2][v113] = true;
            end;
        end;
    end;

    local v114 = {};

    for _, v in v110 do
        local v115 = v106[v];

        if v115.Side == p103 and (v115.NodeType == "Milestone" or v115.NodeType == "Keystone") then
            local v116 = v115.Choice or v;

            if not v114[v116] or v111[v] > v111[v114[v116]] then
                v114[v116] = v;
            end;
        end;
    end;

    local v117 = {};

    for _, v in v114 do
        v117[v] = true;
    end;

    local u118 = {};

    local function blocked(p119) -- Line: 458
        -- upvalues: u118 (copy), SkillNodes (ref), u102 (copy)
        return u118[p119] or SkillNodes.ChoiceTaken(u102, u118, p119) ~= nil;
    end;

    local v120 = {};

    for i = 1, v107 do
        local _ = i;
        local v121 = {};
        local v122 = {};

        for i2 in v117 do
            if not u118[i2] and SkillNodes.ChoiceTaken(u102, u118, i2) == nil then
                v121[i2] = 0;
                table.insert(v122, i2);
            end;
        end;

        table.sort(v122);
        local v123 = 1;

        while v123 <= #v122 do
            local v124 = v122[v123];
            v123 = v123 + 1;

            for i2 in v112[v124] do
                if v121[i2] == nil and (v106[i2].Side ~= v109 and not SkillNodes.ChoiceTaken(u102, u118, i2)) then
                    v121[i2] = v121[v124] + 1;
                    table.insert(v122, i2);
                end;
            end;
        end;

        local v125 = nil;
        local v126 = nil;

        for _, v in { false, true } do
            local v127 = v;

            for _, v2 in v110 do
                local v128 = v106[v2];

                if (v127 or v128.Side ~= v109) and SkillNodes.GetState(u102, u118, v2, (1 / 0)) == "Available" then
                    local v129 = (v128.Side == p103 and 3 or (v128.Side == v109 and -6 or 1)) - (v121[v2] or 40) * 2 + v111[v2];

                    if v117[v2] then
                        v129 = v129 + 100;
                    end;

                    if not v125 or v125 < v129 then
                        v126 = v2;
                        v125 = v129;
                    end;
                end;
            end;

            if v126 then
                break;
            end;
        end;

        if not v126 then
            break;
        end;

        u118[v126] = true;
        table.insert(v120, v126);
    end;

    return v120;
end;

function u1.PlanTaken(p130) -- Line: 505
    -- upvalues: SkillNodes (copy), u1 (copy)
    local PointLevel = SkillNodes.PointLevel;
    local v131 = tonumber(p130) or 0;

    return PointLevel((math.clamp(v131, 0, u1.MaxLevel)));
end;

function u1.RollOaths(p132, p133) -- Line: 509
    -- upvalues: SkillNodes (copy)
    local v134 = {};

    for _, v in SkillNodes.Oaths[p133] or {} do
        local Picks = v.Picks;
        local v135;

        if type(Picks) == "table" and #Picks ~= 0 then
            v135 = Picks[p132:NextInteger(1, #Picks)];
        else
            v135 = nil;
        end;

        if v135 then
            v134[v.Id] = v135.Id;
        end;
    end;

    return v134;
end;

function u1.SealForLevel(p136) -- Line: 520
    -- upvalues: SkillNodes (copy)
    local v137 = tonumber(p136) or 0;

    if v137 <= SkillNodes.LevelCap(0) then
        return 0;
    end;

    for _, v in SkillNodes.CapSeals() do
        if v137 <= SkillNodes.LevelCap(v) then
            return v;
        end;
    end;

    return (1 / 0);
end;

function u1.OpenOaths(p138, p139, p140) -- Line: 531
    -- upvalues: u1 (copy), SkillNodes (copy)
    if p140 then
        p140 = u1.Trait(p140.Trait);
    end;

    local v141 = u1.SealForLevel((tonumber(p139) or 0) + (p140 and p140.OathLevels or 0));
    local v142 = {};

    for _, v in SkillNodes.Oaths[p138] or {} do
        if (v.Seal or 0) <= v141 then
            table.insert(v142, v.Id);
        end;
    end;

    return v142;
end;

function u1.Grade(p143) -- Line: 543
    -- upvalues: u1 (copy)
    local v144 = u1.Rarity(p143.Race);
    local v145 = table.find(u1.Grades, v144) or 1;
    local v146 = u1.Trait(p143.Trait);
    local v147 = v146 and (table.find(u1.Grades, v146.Rarity) or 1) or 1;

    return u1.Grades[math.max(v145, v147)];
end;

function u1.Price(p148) -- Line: 550
    -- upvalues: u1 (copy)
    local v149 = u1.Trait(p148.Trait);
    local v150 = u1.BasePrice * (u1.RaceScale[u1.Rarity(p148.Race)] or 1);

    return math.floor(v150 * (v149 and u1.TraitScale[v149.Rarity] or 1) / u1.PriceStep + 0.5) * u1.PriceStep;
end;

function u1.JoinLevel(p151) -- Line: 556
    -- upvalues: u1 (copy)
    local v152 = u1.Trait(p151.Trait);

    return math.min(u1.MaxLevel, u1.StartLevel + (v152 and v152.StartLevels or 0));
end;

function u1.GearBase(p153) -- Line: 561
    -- upvalues: u1 (copy)
    for _, v in u1.GearBases do
        if v.Id == p153 then
            return v;
        end;
    end;

    return nil;
end;

function u1.GearNodePool(p154) -- Line: 570
    -- upvalues: SkillNodes (copy)
    local v155 = SkillNodes[p154];
    local v156 = {};

    if type(v155) ~= "table" then
        return v156;
    end;

    for i, v in v155 do
        if not (type(v) ~= "table" or not (v.Dependencies and (v.Grants or (v.Perks or v.Kind))) or (v.Choice or v.NodeType == "Keystone")) then
            table.insert(v156, i);
        end;
    end;

    table.sort(v156);

    return v156;
end;

function u1.GearNodes(p157) -- Line: 583
    -- upvalues: u1 (copy)
    local v158 = {};

    if type(p157) ~= "table" or (type(p157.Nodes) ~= "table" or not u1.IsClass(p157.NodeClass)) then
        return v158;
    end;

    local v159 = u1.GearNodePool(p157.NodeClass);

    for _, v in p157.Nodes do
        if type(v) == "string" and (table.find(v159, v) and not table.find(v158, v)) then
            table.insert(v158, v);
        end;
    end;

    return v158;
end;

function u1.GearNodeInfo(p160) -- Line: 595
    -- upvalues: SkillNodes (copy), u1 (copy)
    local v161 = {};
    local v162;

    if p160 then
        v162 = SkillNodes[p160.NodeClass];
    else
        v162 = p160;
    end;

    for _, v in u1.GearNodes(p160) do
        local v163 = v162[v];
        table.insert(v161, {
            Id = v,
            Class = p160.NodeClass,
            Title = v163.Title or v,
            Text = v163.Description or "",
            Icon = v163.Icon
        });
    end;

    return v161;
end;

function u1.ValidGear(p164) -- Line: 605
    -- upvalues: u1 (copy)
    if type(p164) ~= "table" or type(p164.Id) ~= "string" then
        return false;
    end;

    local v165 = u1.GearBase(p164.Base);
    local v166;

    if v165 == nil or v165.Slot ~= p164.Slot then
        v166 = false;
    else
        v166 = u1.GearRarityScale[p164.Rarity] ~= nil;
    end;

    return v166;
end;

function u1.EquipNodes(p167, p168) -- Line: 611
    -- upvalues: u1 (copy)
    local v169 = {};

    if type(p167) ~= "table" then
        return v169;
    end;

    for _, v in u1.GearSlots do
        local v170 = p167[v];

        if u1.ValidGear(v170) and (v170.Slot == v and v170.NodeClass == p168) then
            for _, v2 in u1.GearNodes(v170) do
                v169[v2] = true;
            end;
        end;
    end;

    return v169;
end;

function u1.GearName(p171) -- Line: 625
    -- upvalues: u1 (copy)
    if p171 then
        p171 = u1.GearBase(p171.Base);
    end;

    return p171 and p171.Name or "Gear";
end;

function u1.GearScaleAt(p172) -- Line: 630
    -- upvalues: u1 (copy)
    local v173 = ((tonumber(p172) or 1) - 1) / (u1.GearFullLevel - 1);
    local math_clamp_ret = math.clamp(v173, 0, 1);

    return u1.GearFloor + (1 - u1.GearFloor) * math_clamp_ret;
end;

function u1.GearValues(p174, p175) -- Line: 635
    -- upvalues: u1 (copy)
    local v176 = {};
    local v177;

    if p174 then
        v177 = u1.GearBase(p174.Base);
    else
        v177 = p174;
    end;

    if not v177 then
        return v176;
    end;

    local v178 = (u1.GearRarityScale[p174.Rarity] or 1) * (p175 and u1.GearScaleAt(p175) or 1);

    for i, v in v177.Stats do
        v176[i] = math.round(v * v178 * 10) / 10;
    end;

    return v176;
end;

function u1.GearStats(p179, p180, p181) -- Line: 646
    -- upvalues: u1 (copy)
    local v182 = {};

    if type(p179) ~= "table" then
        return v182;
    end;

    for _, v in u1.GearSlots do
        local v183 = p179[v];

        if u1.ValidGear(v183) and v183.Slot == v then
            for i, v2 in u1.GearValues(v183, p181) do
                local v184 = v2;

                for _, v3 in i == "Power" and (u1.PowerStats[p180] or ({ "PhysDamage" } or { i })) or { i } do
                    v182[v3] = math.round(((v182[v3] or 0) + v184) * 10) / 10;
                end;
            end;
        end;
    end;

    return v182;
end;

function u1.GearDropCount(p185, p186) -- Line: 663
    local v187 = tonumber(p186) or 0;
    local math_max_ret = math.max(0, v187);
    local v188 = (math.min(math_max_ret, 60) / 60) ^ 1.5 * 0.4;
    local v189 = math_max_ret >= 60 and 0.05 or 0;
    local v190 = p185:NextNumber();

    return v190 < v189 and 3 or (v190 < v189 + v188 and 2 or 1);
end;

function u1.GearRarityOdds(p191) -- Line: 673
    -- upvalues: u1 (copy)
    local v192 = tonumber(p191) or 0;
    local math_max_ret = math.max(0, v192);
    local v193 = {};

    for _, v in u1.GearRarities do
        v193[v] = u1.GearOdds[v] + u1.GearOddsPerDread[v] * math_max_ret;
    end;

    v193.Common = math.max(u1.GearMinCommon, v193.Common);

    return v193;
end;

function u1.RollGear(p194, p195, p196) -- Line: 683
    -- upvalues: u1 (copy), weighted (copy)
    local GearBases = u1.GearBases;
    local v197;

    if type(GearBases) == "table" and #GearBases ~= 0 then
        v197 = GearBases[p194:NextInteger(1, #GearBases)];
    else
        v197 = nil;
    end;

    local v198 = {
        Slot = v197.Slot,
        Base = v197.Id,
        Rarity = weighted(p194, u1.GearRarityOdds(p195), u1.GearRarities)
    };

    if v198.Rarity == u1.GearNodeRarity and u1.IsClass(p196) then
        local v199 = u1.GearNodePool(p196);
        local v200 = p194:NextNumber() < u1.GearSecondNode and 2 or 1;
        local math_min_ret = math.min(#v199, v200);

        if math_min_ret > 0 then
            v198.NodeClass = p196;
            v198.Nodes = {};

            for i = 1, math_min_ret do
                local v201 = p194:NextInteger(1, #v199);
                table.insert(v198.Nodes, table.remove(v199, v201));
                local _ = i;
            end;
        end;
    end;

    return v198;
end;

function u1.RollGearDrops(p202, p203, p204) -- Line: 705
    -- upvalues: u1 (copy)
    local v205 = {};

    for i = 1, u1.GearDropCount(p202, p203) do
        table.insert(v205, u1.RollGear(p202, p203, p204));
        local _ = i;
    end;

    return v205;
end;

function u1.RollMerc(p206, p207) -- Line: 713
    -- upvalues: u1 (copy)
    if not p207 then
        local Classes = u1.Classes;

        if type(Classes) == "table" and #Classes ~= 0 then
            p207 = Classes[p206:NextInteger(1, #Classes)];
        else
            p207 = nil;
        end;
    end;

    local v208 = u1.RollRace(p206);
    local v209 = p206:NextNumber() < 0.5 and "Female" or "Male";
    local v210 = {
        BonusTrait = nil,
        ExtraTrait = nil,
        Class = p207,
        Race = v208,
        Name = u1.RollName(p206, v208, v209),
        Appearance = u1.RollLook(p206, v208, v209),
        Trait = u1.RollTrait(p206)
    };
    local v211 = u1.Sides(p207);
    local v212;

    if type(v211) == "table" and #v211 ~= 0 then
        v212 = v211[p206:NextInteger(1, #v211)];
    else
        v212 = nil;
    end;

    v210.Side = v212;
    v210.Oaths = u1.RollOaths(p206, p207);
    v210.Seed = p206:NextInteger(1, 2147483646);
    local v213, v214 = u1.RollBonusTrait(p206, v210.Trait);
    v210.BonusTrait = v213;
    v210.ExtraTrait = v214;
    v210.Outfit = u1.RollOutfit(p206, p207, v208);

    return v210;
end;

function u1.RollBoard(p215, p216, p217, p218) -- Line: 734
    -- upvalues: u1 (copy)
    local Random_new_ret = Random.new(u1.Seed(p215, p216, p217));
    local v219 = {};
    local v220 = {};

    for i = 1, u1.BoardSize do
        local _ = i;
        local v221 = {};

        for _, v in u1.Classes do
            if (v219[v] or 0) < u1.MaxSameClass and (p218 == nil or table.find(p218, v)) then
                table.insert(v221, v);
            end;
        end;

        local v222;

        if type(v221) == "table" and #v221 ~= 0 then
            v222 = v221[Random_new_ret:NextInteger(1, #v221)];
        else
            v222 = nil;
        end;

        local v223 = v222 or u1.Classes[1];
        v219[v223] = (v219[v223] or 0) + 1;
        table.insert(v220, u1.RollMerc(Random_new_ret, v223));
    end;

    return v220;
end;

function u1.RerollPrice(p224) -- Line: 752
    -- upvalues: u1 (copy)
    local RerollPrices = u1.RerollPrices;
    local v225 = (tonumber(p224) or 0) + 1;

    return RerollPrices[math.min(v225, #RerollPrices)];
end;

function u1.Find(p226, p227) -- Line: 757
    local v228;

    if type(p226) == "table" and type(p226.Mercs) == "table" then
        v228 = p226.Mercs or nil;
    else
        v228 = nil;
    end;

    local v229;

    if v228 and type(v228.Roster) == "table" then
        v229 = v228.Roster or nil;
    else
        v229 = nil;
    end;

    if not v229 or type(p227) ~= "string" then
        return nil;
    end;

    for i, v in v229 do
        if type(v) == "table" and v.Id == p227 then
            return v, i;
        end;
    end;

    return nil;
end;

return u1;