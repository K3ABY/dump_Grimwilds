-- Decompiled with Potassium's decompiler.

local u1 = {
    DealCount = 3,
    FourthStone = 4,
    VoteTime = 45,
    MaxMarks = 3,
    RiteKey = "R",
    Art = {
        ShrineMoth = 89570336503066,
        ShrineSun = 71782802399665,
        ShrineGlass = 95657915819619,
        ShrineBlood = 113767883914527,
        ShrineApothecary = 129504207308179,
        ShrineReaper = 118411889545188,
        ShrineSpore = 102556291889302,
        ShrineGiantSlayer = 114345568272467,
        ShrineGilded = 73066749236282,
        ShrineWheel = 86207688997651,
        ShrineKinsworn = 87814680843721,
        ShrineLantern = 118441217162420,
        ShrineThorns = 111299169920949,
        ShrineFang = 113120458310114,
        ShrineTide = 96189681438359,
        ShrineBulwark = 90666363777106,
        ShrineOwl = 108100135507282,
        ShrineUnyielding = 122701960868812,
        ShrineHunt = 107442758976048,
        ShrineTithe = 122821070685930,
        ShrineTorrent = 103639445331244,
        ShrineRoot = 118021862397310,
        ShrineCrown = 104121596430248,
        ShrineEcho = 80230728138479,
        ShrineMirror = 98137613566548,
        ShrineLongNight = 134928054769069,
        ShrineSecondBreath = 110914354527060,
        ShrineGallows = 72304090402650
    },
    KindTints = {
        Pact = { 224, 184, 102 },
        Tenet = { 143, 179, 232 },
        Rite = { 199, 160, 240 }
    }
};

local function oath(p2, p3, p4, p5, p6, p7, p8, p9, p10, p11) -- Line: 46
    -- upvalues: u1 (copy)
    local v12 = u1.Art[p2];
    local v13 = {
        Id = p2,
        Numeral = p3,
        Name = p4,
        Kind = p5,
        Tag = p6,
        Tint = p7,
        Boon = p8,
        Price = p9,
        Values = p10 or {},
        Art = v12 and "rbxassetid://" .. v12 or ""
    };

    for i, v in p11 or {} do
        v13[i] = v;
    end;

    return v13;
end;

local v14 = { 143, 208, 108 };
local v15 = {};
local v16 = oath(
    "ShrineSpore",
    "IV",
    "Oath of the Spore",
    "Pact",
    "EFFECTS",
    { 186, 206, 120 },
    "When an enemy dies, its {@Bleed}, {@Poison}, {@Rot}, {@Chilled} and {@Marked} spread to every other enemy.",
    "When an enemy dies, every other enemy heals {p:Heal}% of its max health.",
    {
        Heal = 5,
        Spread = { "Bleed", "Poison", "Rot", "Chilled", "Marked" }
    }
);
local v17 = oath(
    "ShrineMoth",
    "VI",
    "Oath of the Moth",
    "Pact",
    "DARK",
    { 169, 184, 255 },
    "Every enemy starts every fight {@Blinded} for 2 turns, 3 in night fights.",
    "In day fights, you\'re {@Blinded} for your first 2 turns too.",
    {
        Blind = 25,
        Turns = 2,
        Night = 3,
        SelfTurns = 2,
        SelfBlind = 25
    },
    {
        SoftPrice = "In day fights, you\'re {@Blinded} for your first turn too.",
        Soft = {
            SelfTurns = 1
        }
    }
);
v15[1], v15[2], v15[3], v15[4], v15[5], v15[6], v15[7], v15[8], v15[9], v15[10], v15[11], v15[12], v15[13], v15[14], v15[15], v15[16] = oath(
    "ShrineGlass",
    "I",
    "Oath of Glass",
    "Pact",
    "OPENER",
    { 200, 220, 236 },
    "Your first hit each fight deals 60% more damage, can\'t be dodged or blocked, and leaves the target {@Vulnerable} for 2 turns.",
    "Your next two hits after it deal {p:After}% less damage.",
    {
        Multiplier = 1.6,
        Mark = 15,
        MarkTurns = 2,
        After = 20,
        Hits = 2
    }
), oath(
    "ShrineBlood",
    "II",
    "Oath of Blood",
    "Pact",
    "MANA",
    { 110, 166, 255 },
    "When you\'re short on mana, your health covers up to 20 of it (1 health per 2 mana). Casts paid in blood deal 20% more damage.",
    "A cast paid in blood leaves you {@Vulnerable} ({p:Exposed}%) until your next turn.",
    {
        Cover = 20,
        PerHealth = 2,
        Bonus = 20,
        Exposed = 15
    }
), oath(
    "ShrineReaper",
    "III",
    "Oath of the Reaper",
    "Pact",
    "KILLS",
    { 224, 101, 90 },
    "A kill heals you 12% of your max health and makes you {@Rallied} (+15% damage) for 3 turns.",
    "Bosses and Guardians take {p:Cut}% less damage from you.",
    {
        Heal = 12,
        Rally = 15,
        Turns = 3,
        Cut = 12
    }
), v16, oath(
    "ShrineGiantSlayer",
    "V",
    "Oath of the Giant-Slayer",
    "Pact",
    "BIG GAME",
    { 216, 67, 58 },
    "Bosses, Guardians and elites take 20% more damage from you.",
    "Every other enemy takes {p:Smaller}% less damage from you.",
    {
        Bigger = 20,
        Smaller = 15
    }
), v17, oath(
    "ShrineSun",
    "VII",
    "Oath of the Sun",
    "Pact",
    "LIGHT",
    { 240, 205, 120 },
    "Every heal you get also leaves you {@Warded} for half as much, the full amount in day fights.",
    "In night fights, healing on you is {p:Heal}% weaker.",
    {
        Ward = 0.5,
        DayWard = 1,
        Heal = 25
    }
), oath(
    "ShrineApothecary",
    "VIII",
    "Oath of the Apothecary",
    "Pact",
    "POTIONS",
    { 168, 224, 138 },
    "Drinking a potion doesn\'t end your turn (once per turn), and every potion also clears a harmful effect.",
    "Potions are {p:Potion}% weaker.",
    {
        Potion = 20
    }
), oath(
    "ShrineGilded",
    "IX",
    "Oath of the Gilded Hand",
    "Pact",
    "GOLD",
    { 240, 192, 96 },
    "You deal 1% more damage for every 20 gold you carry (up to 25%), and kills drop 25% more gold.",
    "For every 10% of your max health you lose, {p:Drop}% of your gold drops. Falling drops another {p:Fall}%.",
    {
        Per = 20,
        Cap = 25,
        Gold = 25,
        Drop = 4,
        Step = 10,
        Fall = 25
    }
), oath(
    "ShrineTide",
    "X",
    "Oath of the Tide",
    "Pact",
    "FOCUS",
    { 110, 170, 255 },
    "Focus restores 50% more mana and no longer leaves you exposed.",
    "Your moves cost {p:Tax}% more mana until you\'ve Focused this fight.",
    {
        Focus = 50,
        Tax = 10
    }
), oath(
    "ShrineBulwark",
    "XI",
    "Oath of the Rampart",
    "Pact",
    "GUARD",
    { 201, 192, 168 },
    "Guarding gives you a ward worth 12% of your max health, and your blocks stop 15% more until your next turn.",
    "The turn after you Guard, you deal {p:Cut}% less damage.",
    {
        Ward = 12,
        Block = 15,
        Cut = 20
    }
), oath(
    "ShrineOwl",
    "XII",
    "Oath of the Owl",
    "Pact",
    "PARTY ONLY",
    { 169, 184, 255 },
    "Whoever has the most health draws far more of the enemies\' single-target attacks.",
    "Area attacks deal {p:Taken}% more to everyone else.",
    {
        Threat = 2.5,
        Taken = 15
    },
    {
        Party = true
    }
), oath(
    "ShrineUnyielding",
    "XIII",
    "Oath of the Unyielding",
    "Pact",
    "EFFECTS",
    { 255, 196, 120 },
    "Harmful effects on you wear off a turn sooner, and {@Bleed}, {@Poison} and {@Rot} on you deal 25% less.",
    "While you have no harmful effects, healing on you is {p:Heal}% weaker.",
    {
        Shorter = 1,
        Dot = 25,
        Heal = 15
    }
), oath(
    "ShrineHunt",
    "XIV",
    "Oath of the Hunt",
    "Tenet",
    "PREY",
    { 214, 120, 96 },
    "Per Mark, your Prey takes 7% more damage from you. Killing it heals you 8%, and the next-biggest enemy becomes your Prey.",
    "You lose your Marks and are {@Weakness} ({p:Weak}%) for 2 turns.",
    {
        Bonus = 7,
        Heal = 8,
        Weak = 25,
        Turns = 2
    },
    {
        Intro = "Your Prey is the enemy with the most health.",
        Toll = "Damage your Prey.",
        Line = "Using a single-target move on any other enemy."
    }
), oath(
    "ShrineTithe",
    "XV",
    "Oath of the Tithe",
    "Tenet",
    "HEALTH",
    { 196, 84, 84 },
    "Per Mark, +3% damage and 1.5% lifesteal.",
    "Skipping the tithe costs you a Mark.",
    {
        Pay = 6,
        Bonus = 3,
        Lifesteal = 1.5
    },
    {
        Toll = "Pay {p:Pay}% of your max health at your oath seal before you act.",
        Click = "Pay the tithe",
        ClickFree = true
    }
), oath(
    "ShrineTorrent",
    "XVI",
    "Oath of the Torrent",
    "Tenet",
    "TIMING",
    { 120, 200, 230 },
    "Per Mark, +6% damage, and your moves cost 8% less mana.",
    "Guarding, Focusing or holding a move back costs you a Mark.",
    {
        Bonus = 6,
        Cut = 8
    },
    {
        Toll = "Use your most expensive move that\'s ready and you can afford.",
        SoftPrice = "Guarding, Focusing or holding a move back costs you a Mark, except the first time each fight."
    }
);
v15[17], v15[18], v15[19], v15[20], v15[21], v15[22], v15[23], v15[24], v15[25], v15[26], v15[27], v15[28] = oath(
    "ShrineKinsworn",
    "XVII",
    "Oath of the Kinsworn",
    "Tenet",
    "PARTY ONLY",
    { 232, 176, 112 },
    "Per shared Mark, every hero deals 6% more damage.",
    "Everyone loses the Marks and is {@Weakness} ({p:Weak}%) for 2 turns.",
    {
        Bonus = 6,
        Weak = 15,
        Turns = 2
    },
    {
        Party = true,
        Intro = "The first enemy anyone damages each round is the Pledge.",
        Toll = "Every hero damages the Pledge on their turn. Marks are shared.",
        Line = "Any hero hitting another enemy with a single-target move."
    }
), oath(
    "ShrineWheel",
    "XVIII",
    "Oath of the Wheel",
    "Rite",
    "FORTUNE",
    { 196, 160, 240 },
    "Spin the Wheel, once a fight: pick one of two blessings.",
    "Spinning the Wheel ends your turn.",
    {},
    {
        Rite = "Spin the Wheel",
        Click = "Spin the Wheel",
        SoftPrice = "Spinning the Wheel ends your turn, except your first spin after each camp."
    }
), oath(
    "ShrineLantern",
    "XIX",
    "Oath of the Lantern",
    "Rite",
    "PARTY ONLY",
    { 240, 200, 120 },
    "Pass the Lantern, once a fight: an ally you pick takes a turn right after yours. Ends your turn.",
    "After you pass it, you take {p:Taken}% more damage until your next turn.",
    {
        Taken = 20
    },
    {
        Party = true,
        Rite = "Pass the Lantern",
        RiteTarget = "Ally",
        Click = "Pass the Lantern"
    }
), oath(
    "ShrineRoot",
    "XX",
    "Oath of the Root",
    "Rite",
    "ROOTS",
    { 150, 200, 120 },
    "Take Root, once a fight: {@Rooted} every enemy until its next turn and {@Warded} yourself for 15% of your max health. Ends your turn.",
    "You\'re {@Rooted} until your next turn too.",
    {
        Ward = 15
    },
    {
        Rite = "Take Root",
        Click = "Take Root",
        SoftPrice = "No price."
    }
), oath("ShrineThorns", "XXI", "Oath of Brambles", "Pact", "THORNS", v14, "Enemies that hit you take 20% of the damage back and are {@Rooted} until their next turn.", "{@Rooted} enemies take {p:Cut}% less damage from you.", {
    Thorns = 20,
    Turns = 1,
    Cut = 15
}, {
    Wilds = true
}), oath("ShrineFang", "XXII", "Oath of the Fang", "Pact", "CRITS", v14, "Your critical hits have a 30% chance to make the target {@Bleed} (it stacks), and you crit Bleeding enemies 10% more often.", "Hits that don\'t crit deal {p:Weak}% less damage.", {
    Crit = 10,
    Weak = 12,
    Bleed = 30
}, {
    Wilds = true
}), oath("ShrineCrown", "XXIII", "Oath of the Hollow Crown", "Pact", "FOCUS FIRE", v14, "Each fight, the enemy with the most health is Crowned and takes 30% more damage from every hero. When it dies, every hero heals 8% and the crown passes on.", "The Crowned enemy deals {p:Taken}% more damage.", {
    Bonus = 30,
    Heal = 8,
    Taken = 25
}, {
    Wilds = true
}), oath("ShrineEcho", "XXIV", "Oath of the Echo", "Pact", "REPEATS", v14, "Every third move you use on enemies repeats for free at half power on the same targets.", "Your first two moves each fight deal {p:Cut}% less.", {
    Every = 3,
    Power = 50,
    Opening = 2,
    Cut = 25
}, {
    Wilds = true
}), oath("ShrineMirror", "XXV", "Oath of the Mirror", "Pact", "EFFECTS", v14, "The first harmful effect each enemy puts on you is turned back on that enemy at double length.", "Every other harmful effect that lands on you lasts a turn longer.", {
    Scale = 2,
    Longer = 1
}, {
    Wilds = true,
    SoftPrice = "The next harmful effect each enemy puts on you after that lasts a turn longer."
}), oath("ShrineLongNight", "XXVI", "Oath of the Long Night", "Pact", "ESCALATION", v14, "Each round, you deal 8% more damage. It keeps stacking until the fight ends.", "Each round, you also take {p:Taken}% more damage.", {
    Dealt = 8,
    Taken = 6
}, {
    Wilds = true
}), oath("ShrineSecondBreath", "XXVII", "Oath of the Second Breath", "Rite", "COOLDOWNS", v14, "Second Breath, once a fight: your longest cooldown is ready again.", "The move you refresh comes back 1 turn slower next time.", {
    Longer = 1
}, {
    Wilds = true,
    Rite = "Second Breath",
    RiteFree = true,
    Click = "Second Breath",
    SoftPrice = "No price."
}), oath("ShrineGallows", "XXVIII", "Oath of the Gallows", "Rite", "EXECUTE", v14, "Sentence, once a fight: an enemy below 30% health dies on the spot. Bosses and Guardians take a hit worth 15% of their max health instead. Ends your turn.", "After Sentence, you can\'t crit for 2 turns.", {
    Threshold = 30,
    Boss = 15,
    NoCrit = 2
}, {
    Wilds = true,
    Rite = "Sentence",
    RiteTarget = "Enemy",
    Click = "Sentence",
    SoftPrice = "After Sentence, you can\'t crit on your next turn.",
    Soft = {
        NoCrit = 1
    }
});
u1.List = v15;
u1.Fortunes = {
    Blessings = { {
            Key = "Rallied",
            Name = "Rallied",
            Effect = "Rallied",
            Data = {
                Percent = 25,
                Length = 4
            }
        }, {
            Key = "Warded",
            Name = "Warded",
            Effect = "Warded",
            Ward = 20,
            Data = {
                Length = 4
            }
        }, {
            Key = "Mana",
            Name = "Full Well",
            Mana = 40
        }, {
            Key = "Evasive",
            Name = "Light Feet",
            Effect = "Evasive",
            Data = {
                Dodge = 25,
                Length = 3
            }
        }, {
            Key = "Cleansed",
            Name = "Cleansed",
            Cleanse = true
        } },
    Curses = { {
            Key = "Vulnerable",
            Name = "Curse: Exposed",
            Effect = "Vulnerable",
            Data = {
                Percent = 20
            }
        }, {
            Key = "Weakness",
            Name = "Curse: Weakened",
            Effect = "Weakness",
            Data = {
                Percent = 20
            }
        }, {
            Key = "Blinded",
            Name = "Curse: Dimmed",
            Effect = "Blinded",
            Data = {
                Percent = 20
            }
        } }
};
u1.Card = {
    ShrineGlass = { "Your first hit each fight deals 60% more, can\'t miss, and leaves the target {@Vulnerable}.", "Your next two hits after it deal {p:After}% less." },
    ShrineBlood = { "Short on mana? Pay up to 20 of it in health. Blood-paid casts deal 20% more.", "A blood-paid cast leaves you {@Vulnerable} ({p:Exposed}%) until your next turn." },
    ShrineReaper = { "A kill heals 12% of your max health and makes you {@Rallied} for 3 turns.", "Bosses and Guardians take {p:Cut}% less from you." },
    ShrineSpore = { "A dying enemy\'s {@Bleed}, {@Poison}, {@Rot}, {@Chilled} and {@Marked} spread to every other enemy.", "When an enemy dies, the others heal {p:Heal}% of their max health." },
    ShrineGiantSlayer = { "Bosses, Guardians and elites take 20% more from you.", "Every other enemy takes {p:Smaller}% less." },
    ShrineSun = { "Every heal on you also gives you a ward worth half of it, all of it by day.", "In night fights, healing on you is {p:Heal}% weaker." },
    ShrineApothecary = { "Once a turn, a potion doesn\'t end your turn. Potions also clear a harmful effect.", "Potions are {p:Potion}% weaker." },
    ShrineGilded = { "+1% damage for every 20 gold you carry, up to 25%. Kills drop 25% more gold.", "Lose {p:Drop}% of your gold per 10% health lost, and {p:Fall}% when you fall." },
    ShrineTide = { "Focus restores 50% more mana and doesn\'t leave you exposed.", "Moves cost {p:Tax}% more mana until you\'ve Focused this fight." },
    ShrineBulwark = { "Guarding wards you for 12% of your max health, and blocks stop 15% more.", "The turn after you Guard, you deal {p:Cut}% less." },
    ShrineOwl = { "The hero with the most health draws far more single-target attacks.", "Area attacks deal {p:Taken}% more to everyone else." },
    ShrineUnyielding = { "Harmful effects on you end a turn sooner. {@Bleed}, {@Poison} and {@Rot} on you deal 25% less.", "Healing on you is {p:Heal}% weaker while you have no harmful effects." },
    ShrineHunt = { "Damage your Prey, the biggest enemy, each turn to earn Marks. Per Mark: +7% damage to it.", "Hit another enemy with a single-target move: lose your Marks and be {@Weakness} ({p:Weak}%) for 2 turns." },
    ShrineTithe = { "Pay {p:Pay}% of your max health at your seal each turn to earn Marks. Per Mark: +3% damage, 1.5% lifesteal.", "Skip the tithe and lose a Mark." },
    ShrineTorrent = { "Use your priciest ready move each turn to earn Marks. Per Mark: +6% damage, moves 8% cheaper.", "Guard, Focus or hold back and lose a Mark.", "Guard, Focus or hold back and lose a Mark, after the first time each fight." },
    ShrineKinsworn = { "Everyone hits the round\'s first target to earn shared Marks. Per Mark: +6% damage for all.", "Anyone hits another target and everyone is {@Weakness} ({p:Weak}%) for 2 turns." },
    ShrineWheel = { "Once a fight, spin the Wheel and pick one of two blessings.", "Spinning ends your turn.", "Spinning ends your turn, except your first spin after each camp." },
    ShrineLantern = { "Once a fight, pass the lantern: an ally you pick acts right after you.", "After passing it, you take {p:Taken}% more damage until your next turn." },
    ShrineRoot = { "Once a fight, {@Rooted} every enemy and ward yourself for 15% of your max health.", "You\'re {@Rooted} until your next turn too.", "No price." },
    ShrineThorns = { "Attackers take 20% of the hit back and are {@Rooted} until their next turn.", "{@Rooted} enemies take {p:Cut}% less from you." },
    ShrineFang = { "Your crits have a 30% chance to make the target {@Bleed}. +10% crit chance on Bleeding enemies.", "Hits that don\'t crit deal {p:Weak}% less damage." },
    ShrineCrown = { "The biggest enemy is Crowned and takes 30% more from every hero. When it falls, you all heal 8%.", "The Crowned enemy deals {p:Taken}% more damage." },
    ShrineEcho = { "Every third move you use on enemies repeats for free at half power.", "Your first two moves each fight deal {p:Cut}% less." },
    ShrineMirror = { "The first harmful effect each enemy gives you bounces back at double length.", "Other harmful effects on you last a turn longer.", "The next harmful effect from that enemy lasts a turn longer." },
    ShrineLongNight = { "Each round, you deal 8% more damage. It keeps stacking.", "Each round, you also take {p:Taken}% more damage." },
    ShrineSecondBreath = { "Once a fight, your longest cooldown is ready again.", "The move you refresh comes back 1 turn slower next time.", "No price." },
    ShrineGallows = { "Once a fight, kill an enemy under 30% health. Bosses take 15% of their max health instead.", "After Sentence, you can\'t crit for 2 turns.", "After Sentence, you can\'t crit on your next turn." }
};
u1.PriceScale = 0.75;

local function shown(p18) -- Line: 135
    if type(p18) == "number" and p18 % 1 ~= 0 then
        return string.format("%.1f", p18);
    end;

    return tostring(p18);
end;

function u1.SoftValue(p19, p20) -- Line: 142
    -- upvalues: u1 (copy)
    if p19.Soft and p19.Soft[p20] ~= nil then
        return p19.Soft[p20];
    end;

    local v21 = p19.Values[p20];

    if type(v21) ~= "number" then
        return v21;
    end;

    local v22 = v21 * u1.PriceScale;

    if v22 * 2 % 1 == 0 then
        return v22;
    end;

    return math.floor(v22 + 0.5);
end;

function u1.Fill(u23, p24, u25) -- Line: 157
    -- upvalues: shown (copy), u1 (copy)
    return string.gsub(p24 or "", "{p:(%w+)}", function(p26) -- Line: 158
        -- upvalues: shown (ref), u25 (copy), u1 (ref), u23 (copy)
        return shown(u25 and u1.SoftValue(u23, p26) or u23.Values[p26]);
    end);
end;

function u1.CardText(p27, p28) -- Line: 163
    -- upvalues: u1 (copy)
    local v29 = u1.Card[p27.Id];
    local v30 = v29 and v29[2] or p27.Templates.Price;

    if p28 then
        v30 = v29 and v29[3] or (p27.SoftPrice or v30);
    end;

    return u1.Fill(p27, v29 and v29[1] or p27.Templates.Boon, p28), u1.Fill(p27, v30, p28);
end;

u1.Index = {};

for i, v in u1.List do
    v.Order = i;
    v.KindTint = u1.KindTints[v.Kind];
    v.Templates = {};
    local v31 = v;

    for _, v2 in { "Boon", "Price", "Toll", "Line", "Intro" } do
        if v31[v2] then
            v31.Templates[v2] = v31[v2];
            v31[v2] = u1.Fill(v31, v31[v2], false);
        end;
    end;

    u1.Index[v31.Id] = v31;
end;

function u1.Get(p32) -- Line: 187
    -- upvalues: u1 (copy)
    return u1.Index[p32];
end;

function u1.Value(p33, p34, p35) -- Line: 191
    -- upvalues: u1 (copy)
    local v36 = u1.Index[p33];

    if v36 then
        v36 = v36.Values[p34];
    end;

    if v36 == nil then
        return p35;
    end;

    return v36;
end;

function u1.Plain(p37) -- Line: 200
    return string.gsub(p37 or "", "{@(%w+)}", "%1");
end;

function u1.Fortune(p38) -- Line: 204
    -- upvalues: u1 (copy)
    for _, v in { u1.Fortunes.Blessings, u1.Fortunes.Curses } do
        for _, v2 in v do
            if v2.Key == p38 then
                return v2;
            end;
        end;
    end;

    return nil;
end;

function u1.Deck(p39, p40, p41) -- Line: 215
    -- upvalues: u1 (copy)
    local v42 = {};

    for _, v in u1.List do
        local v43 = not v.Wilds or p40[v.Id];

        if v43 then
            if v.Party and p39 <= 1 then
                v43 = false;
            else
                v43 = v.Id ~= p41;
            end;
        end;

        if v43 then
            table.insert(v42, v.Id);
        end;
    end;

    return v42;
end;

function u1.Hand(p44, p45, p46, p47) -- Line: 226
    -- upvalues: u1 (copy)
    local u48 = u1.Deck(p44, p45, p46);
    local u49 = {};

    local function draw(p50) -- Line: 229
        -- upvalues: u48 (copy), u1 (ref), u49 (copy)
        local v51 = {};

        for i, v in u48 do
            if not p50 or p50(u1.Index[v]) then
                table.insert(v51, i);
            end;
        end;

        if #v51 == 0 then
            return false;
        end;

        local table_remove = table.remove;
        local v52 = v51[math.random(1, #v51)];
        table.insert(u49, table_remove(u48, v52));

        return true;
    end;

    local function isPact(p53) -- Line: 240
        return p53.Kind == "Pact";
    end;

    local function isWild(p54) -- Line: 243
        return p54.Kind ~= "Pact";
    end;

    for i = 1, p47 - 1 do
        local v55;

        if draw(isPact) then
            v55 = i;
        else
            draw();
            v55 = i;
        end;
    end;

    if #u49 < p47 and not draw(isWild) then
        draw();
    end;

    return u49;
end;

return u1;