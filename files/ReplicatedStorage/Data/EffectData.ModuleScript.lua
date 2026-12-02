-- Decompiled with Potassium's decompiler.

local u1 = {
    ThaneShielded = {
        Icon = 81268317769310,
        Label = "Behind the Shield",
        Description = "A Shieldthane\'s shield covers it. Takes {Percent} less damage until the Shieldthane\'s next turn.",
        Short = "Takes {Percent} less damage.",
        StackType = "Refresh",
        Percent = 50,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(196, 168, 128)
    },
    BoneMarked = {
        Icon = 89584687078102,
        Label = "Bone Mark",
        Description = "Has taken the Ossarch\'s sentence. His next Sentence on this hero can\'t be Guarded or blocked.",
        Short = "His next Sentence on this hero can\'t be Guarded.",
        StackType = "Refresh",
        DefaultLength = 9,
        ShowStacks = true,
        Kind = "Debuff",
        Colour = Color3.fromRGB(226, 214, 190)
    },
    Spotted = {
        Icon = 115080860188000,
        Label = "Spotted",
        Description = "Gloomhang\'s eye has seen you. Its arms only hoist or grab Spotted heroes, until the eye opens again.",
        Short = "Its arms only hoist or grab Spotted heroes.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(150, 210, 196)
    },
    Hoard = {
        Label = "Hoard",
        Description = "Gold piled on his chains. Deals {Percent} more damage and takes 3% less damage per stack. Crits on him knock a stack loose.",
        Short = "{Percent} more damage per stack.",
        StackType = "Stacking",
        Percent = 6,
        MaxStacks = 6,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(240, 200, 96)
    },
    Airborne = {
        Label = "Airborne",
        Description = "Up in the sky. Melee and ground moves deal half damage to him.",
        Short = "Melee and ground moves deal half.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(170, 214, 255)
    },
    Perched = {
        Label = "Watching",
        Description = "Watching from the high perch. He can\'t be targeted or hurt yet.",
        Short = "Can\'t be targeted.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(150, 160, 180)
    },
    Rattled = {
        Label = "Rattled",
        Description = "His plan broke. Takes {Percent} more damage per stack for the rest of the fight.",
        Short = "{Percent} more damage taken per stack.",
        StackType = "Stacking",
        Percent = 15,
        MaxStacks = 9,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Debuff",
        Colour = Color3.fromRGB(236, 150, 86)
    },
    Lucid = {
        Label = "Lucid",
        Description = "He\'s himself again for a moment. He won\'t attack and takes {Percent} more damage. Strike him and the blight lashes back; spare him and he gains Resolve.",
        Short = "Spare him for Resolve.",
        StackType = "Refresh",
        Percent = 50,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(255, 206, 110)
    },
    Resolve = {
        Label = "Resolve",
        Description = "He held on. Each stack makes his blighted moves {Percent} weaker.",
        Short = "{Percent} weaker per stack.",
        StackType = "Stacking",
        Percent = 15,
        MaxStacks = 3,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Debuff",
        Colour = Color3.fromRGB(255, 226, 150)
    },
    GildedRot = {
        Label = "Gilded Rot",
        Description = "A cursed coin. Deals 25% more damage, but rots each turn and bursts on every hero after three. Hit Sable to throw it back.",
        Short = "+25% damage; hit Sable to return it.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(214, 176, 72)
    },
    Solved = {
        Label = "Solved",
        Description = "Sable has solved one of your skills. It deals 60% less to him and he answers it with Gilded Talons. Basics are never Solved.",
        Short = "A skill is Solved.",
        StackType = "Refresh",
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(150, 210, 255)
    },
    CalledOut = {
        Label = "Called Out",
        Description = "Sable has called your next move (shown in the banner). Do it and you\'re hit and {@Silenced}. Do anything else and he\'s {@Vulnerable}.",
        Short = "He called your next move.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(150, 210, 255)
    },
    Silenced = {
        Label = "Silenced",
        Description = "Called out. Only basic moves (no mana cost, no cooldown) for {Turns}.",
        Short = "Basics only.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(150, 210, 255)
    },
    Carrying = {
        Label = "Carrying",
        Description = "Carrying a stolen buff to Sable. Kill it to give the buff back.",
        Short = "Kill it to return the buff.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(240, 200, 96)
    },
    Tithe = {
        Icon = 106838650195821,
        Label = "Tithe",
        Description = "The tithe he has collected. Deals {Percent} more damage per Tithe, twice that once the Mask has taken him.",
        Short = "{Percent} more damage per Tithe.",
        StackType = "Stacking",
        Percent = 8,
        MaxStacks = 6,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(226, 186, 104)
    },
    TitheWard = {
        Icon = 126571812346454,
        Label = "Tithe Ward",
        Description = "Every tithe chest left in the vault wards him. Takes {Percent} less damage per chest.",
        Short = "{Percent} less damage taken per chest.",
        StackType = "Stacking",
        Percent = 8,
        MaxStacks = 4,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(226, 218, 196)
    },
    TitheTaken = {
        Icon = 113265846867437,
        Label = "Taken by the Mask",
        Description = "The First Mask has taken him. Deals {Percent} more damage, and each Tithe counts twice.",
        Short = "{Percent} more damage.",
        StackType = "Refresh",
        Percent = 25,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(176, 140, 255)
    },
    AltarBroken = {
        Icon = 80983594314214,
        Label = "Altar Broken",
        Description = "The blast broke the altar under him, so the Mask took him without the Coil. No extra damage, and each Tithe counts once.",
        Short = "No extra damage.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(150, 140, 170)
    },
    TitheCoins = {
        Icon = 106838650195821,
        Label = "Tithe Coins",
        Description = "Paid in full. Your next hit deals {Percent} more damage for each coin, then they\'re spent.",
        Short = "Next hit deals more damage.",
        StackType = "Stacking",
        Percent = 8,
        MaxStacks = 3,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(236, 196, 110)
    },
    DeathsDoor = {
        Icon = 95501721991693,
        Label = "Death\'s Door",
        Description = "Deals {Stacks}% more damage and takes {Stacks}% less from enemy hits. Grows as health drops.",
        Short = "More damage dealt, less taken.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(110, 180, 255)
    },
    Coiled = {
        Icon = 87764597785056,
        Label = "Coiled",
        Description = "Your next attack from Stealth deals {Percent} more damage for each stack, then they\'re spent.",
        Short = "Next attack from Stealth deals more damage.",
        StackType = "Stacking",
        Percent = 25,
        MaxStacks = 3,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(122, 112, 168)
    },
    Pinned = {
        Icon = 102056044839085,
        Label = "Pinned",
        Description = "Hooked by Chasmjaw and dragged to the altar. Can\'t Guard, and on its next turn it slams you down. Hits on it from other heroes tear you free.",
        Short = "Can\'t Guard. The slam comes on its next turn.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(206, 120, 70)
    },
    Terrified = {
        Icon = 132508670944477,
        Label = "Terrified",
        Description = "The Starved\'s scream still rings in your ears. Deals {Percent} less damage for {Turns}.",
        Short = "Deals {Percent} less damage.",
        Percent = 25,
        StackType = "Refresh",
        DefaultLength = 1,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(176, 164, 214)
    },
    Briared = {
        Icon = 102056044839085,
        Label = "Choking Mist",
        Description = "The Starved\'s fog coils around you and starves you of every mend. No healing reaches you until the round ends.",
        Short = "No healing until the round ends.",
        StackType = "Refresh",
        DefaultLength = 1,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(176, 182, 196)
    },
    Champing = {
        Icon = 100339364869344,
        Label = "Champing",
        Description = "The iron bit glows. Bite Through is ready: it goes for a hero who is Guarding and bites through the guard.",
        Short = "Bite Through is ready. Guarding draws it.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(255, 128, 52)
    },
    Unleashed = {
        Icon = 83807928371019,
        Label = "Unleashed",
        Description = "The Keeper\'s leash is gone. Deals {Percent} more damage, Rend catches a second hero, and it hunts whoever is loudest.",
        Short = "{Percent} more damage.",
        StackType = "Refresh",
        Percent = 40,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(196, 160, 255)
    },
    InTheChasm = {
        Icon = 74667320183366,
        Label = "In the Chasm",
        Description = "Down in the chasm and out of reach until its next turn.",
        Short = "Can\'t be targeted.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(120, 104, 150)
    },
    Owing = {
        Icon = 75016296575328,
        Label = "Owing",
        Description = "This hero let the Tithe Rite collect from them. Collect the Debt and Chasmjaw deal {Percent} more damage to them for each Owing, up to {Max}. Refusing a Rite, or knocking loose a Debt aimed at them, clears one.",
        Short = "Collect the Debt and Chasmjaw deal {Percent} more damage per Owing.",
        StackType = "Stacking",
        Percent = 15,
        Max = 3,
        MaxStacks = 3,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Debuff",
        Colour = Color3.fromRGB(176, 120, 214)
    },
    Indebted = {
        Icon = 83978298179264,
        Label = "Indebted",
        Description = "The Tithe-Keeper is collecting from this hero. On his next turn the censer comes down on them. Two heroes hitting him first, or Dazing, freezing, binding or cocooning him, knocks it loose.",
        Short = "The censer falls on this hero next turn.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(226, 186, 104)
    },
    Sentenced = {
        Icon = 83978298179264,
        Label = "Sentenced",
        Description = "The Ossarch has passed sentence. On his next turn his scythe comes down on this hero. Guarding softens it. Dazing, freezing, binding or cocooning him stops it.",
        Short = "The Ossarch\'s scythe falls on this hero next turn.",
        StackType = "Refresh",
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(176, 140, 255)
    },
    BoneWard = {
        Icon = 126571812346454,
        Label = "Bone Ward",
        Description = "Bone plates grow over him with every lit mark of the Rite. Takes {Percent} less damage per mark. The number shows the marks lit.",
        Short = "{Percent} less damage taken per lit mark.",
        StackType = "Stacking",
        Percent = 16,
        MaxStacks = 4,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(226, 218, 196)
    },
    MaskSplit = {
        Icon = 73375118505985,
        Label = "Split Mask",
        Description = "His mask has cracked open. Deals {Percent} more damage until the fight ends.",
        Short = "{Percent} more damage.",
        StackType = "Refresh",
        Percent = 25,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(176, 140, 255)
    },
    Chanting = {
        Icon = 127178520979244,
        Label = "Chanting",
        Description = "Chanting for the Rite. If it\'s still chanting when its next turn starts, a mark of the Rite lights. A hit for a quarter of its health, or Dazed, Frozen, Bound or Cocooned, breaks the chant.",
        Short = "Lights a mark of the Rite next turn unless the chant is broken.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(176, 140, 255)
    },
    RiteZeal = {
        Icon = 109442098120974,
        Label = "The Rite",
        Description = "Each lit mark of the Rite gives the Mawsworn {Percent} more damage. The number shows the marks lit. When every mark is lit, the Coil answers and they go dark.",
        Short = "{Percent} more damage per lit mark.",
        StackType = "Stacking",
        Percent = 10,
        MaxStacks = 4,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(150, 110, 240)
    },
    SoulChain = {
        Label = "Soul Chain",
        Description = "Chained to a Soulwarden\'s lantern. Their dead deal 5% more damage to it for each chain, and Unburden detonates every chain. Currently {Stacks} of {MaxStacks} with {Turns} left.",
        Short = "Unburden detonates it.",
        StackType = "Stacking",
        MaxStacks = 3,
        DefaultLength = 6,
        ShowStacks = true,
        Kind = "Debuff",
        Icon = 134454307350025,
        Colour = Color3.fromRGB(78, 190, 214)
    },
    Withering = {
        Label = "Withering",
        Description = "Grave-light eats away at the body. Takes {Damage} damage at the start of each turn, {PerStack} for every stack. Currently {Stacks} of {MaxStacks} stacks with {Turns} left. Ignores block and dodge.",
        Short = "Damage at the start of each turn, more for each stack. Ignores block and dodge.",
        StackType = "Stacking",
        MaxStacks = 5,
        DamagePerStack = 1,
        DefaultLength = 3,
        ShowStacks = true,
        Kind = "Debuff",
        Icon = 0,
        Colour = Color3.fromRGB(176, 168, 196)
    },
    Empowered = {
        Label = "Empowered",
        Description = "Burning with lantern light. Deals {Percent} more damage and its ability is empowered for {Turns}.",
        Short = "More damage and an empowered ability.",
        StackType = "Refresh",
        Percent = 65,
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Buff",
        Icon = 126179590861846,
        Colour = Color3.fromRGB(232, 226, 255)
    },
    SoulGuarded = {
        Label = "Soulguard",
        Description = "Takes {Percent} less damage for {Turns}.",
        Short = "Takes less damage.",
        StackType = "Refresh",
        Percent = 30,
        DefaultLength = 1,
        ShowStacks = false,
        Kind = "Buff",
        Stealable = true,
        Icon = 83497310444760,
        Colour = Color3.fromRGB(186, 180, 214)
    },
    Imbued = {
        Label = "Imbued",
        Description = "The next attack is followed by a ghostly afterimage for {Percent} of its damage, half that on each enemy when it hits several. The afterimage chains what it hits, and the Soulwarden\'s dead strike the target. Lasts {Turns}.",
        Short = "Next attack leaves an afterimage.",
        StackType = "Refresh",
        Percent = 50,
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Buff",
        Stealable = true,
        Icon = 95321922838593,
        Colour = Color3.fromRGB(196, 214, 255)
    },
    SoulTaunt = {
        Label = "Soul Taunt",
        Description = "Every enemy must attack this soul until its next turn. Bosses only obey half the time.",
        Short = "Enemies must attack it. Bosses obey half the time.",
        StackType = "Refresh",
        DefaultLength = 1,
        ShowStacks = false,
        Kind = "Buff",
        Icon = 126126724086617,
        Colour = Color3.fromRGB(214, 96, 64)
    },
    Soulspent = {
        Label = "Soulspent",
        Description = "The lantern is spent. Gains no Soul Power for {Turns}.",
        Short = "Gains no Soul Power.",
        StackType = "Refresh",
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 124853303562993,
        Colour = Color3.fromRGB(96, 92, 110)
    },
    Windup = {
        Icon = 140010394921463,
        Label = "Winding Up",
        Description = "Winding up a heavy move on a marked hero. It lands on its next turn and takes 33% less damage until then. The right answer breaks it, often a big hit or Dazed, Frozen, Bound or Cocooned.",
        Short = "Lands a heavy move next turn and takes 33% less damage until then.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(214, 160, 92)
    },
    AmberShelter = {
        Label = "Amber Ward",
        Description = "Sheltered by an Amberback Thrall\'s amber. Takes 30% less physical damage while standing beside it, or 60% while linked to it. Shattering the amber ends it.",
        Short = "Takes less physical damage while the Thrall\'s amber holds.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(255, 142, 36)
    },
    Amberglazed = {
        Label = "Amberglazed",
        Description = "Glazed in hardened amber. Can\'t dodge and blocks half as often for {Turns}. Shattering the Thrall\'s amber frees them.",
        Short = "Can\'t dodge, and blocks half as often.",
        StackType = "Refresh",
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(232, 160, 54)
    },
    AmberFlaring = {
        Icon = 140010394921463,
        Label = "Flaring",
        Description = "Gathering amber light on the marked heroes. Amber Flare lands on its next turn, and it takes 33% less damage until then. Hits alone won\'t stop it: shattering its amber, or Dazed, Frozen, Bound or Cocooned, snuffs it out.",
        Short = "Amber Flare lands next turn unless its amber shatters.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(255, 204, 96)
    },
    CoilHunt = {
        Icon = 91309238879881,
        Label = "Hunting",
        Description = "Hunting a branded hero. It lunges at them on its next turn. It takes 33% less damage until then. If the branded hero hits it first, it flinches and the lunge misses.",
        Short = "Lunges at its prey next turn unless the prey hits it first.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(176, 140, 255)
    },
    Aiming = {
        Icon = 140010394921463,
        Label = "Aiming",
        Description = "Holding an arrow drawn on a hero. It fires on its next turn, and only a block will soften it. Daze it to spoil the shot.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(214, 120, 60)
    },
    Bleed = {
        Label = "Bleed",
        Description = "Deals {Damage} damage at the start of each turn, {PerStack} for every stack. Currently at {Stacks} of {MaxStacks} stacks with {Turns} left, for {Remaining} more damage. Ignores block and dodge, and grows with the attacker\'s damage. Landing another hit adds a stack and refreshes the duration. On an enemy at full stacks, another stack Hemorrhages it instead: one turn of Bleed damage at once. The fourth Hemorrhage is Major: all the Bleed damage left at once, and the Bleed ends. A Rogue\'s Bleed stacks up to 7.",
        Short = "Damage at the start of each turn, more for each stack, up to {MaxStacks}. Ignores block and dodge. More Bleed at full stacks Hemorrhages.",
        StackType = "Stacking",
        MaxStacks = 5,
        RogueMaxStacks = 7,
        DamagePerStack = 0.85,
        ScalesWithAttacker = true,
        HeroPower = 1.25,
        DefaultLength = 2,
        ShowStacks = true,
        Kind = "Debuff",
        Icon = 73534053977437,
        Colour = Color3.fromRGB(218, 24, 10)
    },
    Poison = {
        Label = "Poison",
        Description = "Deals {Damage} damage at the start of each turn, {PerStack} for every stack, then loses a stack. Currently at {Stacks} of {MaxStacks} stacks. Ignores block and dodge, and grows with the attacker\'s damage. More Poison adds stacks. At {StallAt} or more stacks, the move with the longest cooldown doesn\'t count down that turn.",
        Short = "Damage at the start of each turn that drops by one stack each turn, up to {MaxStacks} stacks. Ignores block and dodge.",
        StackType = "Countdown",
        MaxStacks = 6,
        StallAt = 3,
        DamagePerStack = 0.35,
        ScalesWithAttacker = true,
        DefaultLength = 2,
        ShowStacks = true,
        Kind = "Debuff",
        Icon = 131870112773333,
        Colour = Color3.fromRGB(107, 27, 204)
    },
    Rot = {
        Label = "Rot",
        Description = "Deals {Damage} damage at the start of each turn, {PerStack} for every stack, and takes {Percent} more damage from every other source while it lasts. Currently at {Stacks} of {MaxStacks} stacks with {Turns} left. Ignores block and dodge. Reapplying adds stacks and refreshes the duration.",
        Short = "Damage at the start of each turn, more for each stack, and {Percent} more damage taken from everything else. Ignores block and dodge.",
        StackType = "Stacking",
        MaxStacks = 5,
        DamagePerStack = 1,
        DefaultLength = 3,
        Percent = 10,
        ShowStacks = true,
        Kind = "Debuff",
        Icon = 128918529067288,
        Colour = Color3.fromRGB(142, 158, 54)
    },
    Mist = {
        Icon = 140082908362438,
        Label = "Mist",
        Description = "{Stacks} Mist over the field. Every hero dodges more and hits harder as it thickens: Haze at 25, Fog at 50, Thick Fog at 75, Whiteout at 100. It can build to 150; Mist past 100 is spent and fades first. The damage bonus is bigger the fewer heroes are in the party.",
        Short = "Every hero dodges more and hits harder as it thickens.",
        StackType = "Stacking",
        MaxStacks = 150,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(206, 198, 232),
        Tiers = { {
                At = 25,
                Name = "Haze",
                Dodge = 3,
                Damage = 4
            }, {
                At = 50,
                Name = "Fog",
                Dodge = 6,
                Damage = 8
            }, {
                At = 75,
                Name = "Thick Fog",
                Dodge = 9,
                Damage = 12
            }, {
                At = 100,
                Name = "Whiteout",
                Dodge = 12,
                Damage = 16
            } }
    },
    Enshrouded = {
        Icon = 93874837788319,
        Label = "Enshrouded",
        Description = "Lost in the mist. Can\'t be targeted, and dodges every hit, even undodgeable ones. Lasts {Turns}.",
        Short = "Can\'t be targeted, and dodges every hit, even undodgeable ones.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(206, 198, 232)
    },
    Shrouding = {
        Icon = 126319382125815,
        Label = "Shrouding",
        Description = "Swapped places with an ally in the mist. Enemies that go for one of you hit the other. Lasts {Turns}.",
        Short = "Swapped places: enemies that go for one of you hit the other.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(206, 198, 232)
    },
    RiposteStance = {
        Icon = 81251661755384,
        Label = "Riposte",
        Description = "En garde: {Dodge}% more dodge. Each hit you dodge or block, or that misses you through Haunt or Blind, is answered with a thrust and uses a counter ({Stacks} left). Ends when the counters run out, or in {Turns}.",
        Short = "More dodge; answers dodged, blocked, or Haunt and Blind misses with a thrust while counters last.",
        Dodge = 15,
        Threat = 100,
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(206, 198, 232)
    },
    Haunted = {
        Icon = 89457252811674,
        Label = "Haunted",
        Description = "A cold wisp hangs over it. It misses 10% of its attacks, and each time it misses or is dodged, the wisp stabs it. Lasts {Turns}.",
        Short = "Misses 10% of its attacks; the wisp stabs it whenever it misses or is dodged.",
        StackType = "Refresh",
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(206, 198, 232)
    },
    VeilOfBlades = {
        Icon = 124203617542186,
        Label = "Veil of Blades",
        Description = "Critical damage equal to your dodge chance, updated as it changes.",
        Short = "Critical damage equal to your dodge chance.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(206, 198, 232)
    },
    Stealth = {
        Label = "Stealth",
        Description = "{Threat} threat, so enemies are far less likely to target you, and {Dodge} more likely to dodge. The next attack made from Stealth halves the target\'s dodge and block, then breaks Stealth. Lasts {Turns}.",
        Short = "Enemies are far less likely to target you, and you\'re {Dodge} more likely to dodge. Your next attack halves the target\'s dodge and block, then breaks Stealth.",
        Dodge = 20,
        Threat = -35,
        StackType = "Refresh",
        ShowStacks = false,
        Kind = "Buff",
        Icon = 132703233016654,
        Colour = Color3.fromRGB(90, 100, 120)
    },
    Guard = {
        Label = "Guard",
        Description = "Raises block chance by {Block} for {Turns}.",
        Short = "Raises block chance by {Block}%.",
        StackType = "Refresh",
        Block = 100,
        ShowStacks = false,
        Kind = "Buff",
        Icon = 134393433615584,
        Colour = Color3.fromRGB(80, 140, 220)
    },
    HeldStandard = {
        Label = "Hold the Standard",
        Description = "Raises block chance by {Block} for {Turns}.",
        Short = "Raises block chance by {Block}%.",
        StackType = "Refresh",
        Block = 10,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Stealable = true,
        Icon = 134393433615584,
        Colour = Color3.fromRGB(176, 52, 42)
    },
    ElowensWard = {
        Label = "Elowen\'s Ward",
        Description = "Carrying Elowen\'s token: you take {Percent} less damage, 5% more for each of Sorrel\'s Resolve. In a party, Sable can\'t Read you. His Stoop always dives on you, and if you fall, he takes the token.",
        Short = "Less damage taken; Stoop dives on you.",
        StackType = "Refresh",
        Percent = 20,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Icon = 115223478729038,
        Colour = Color3.fromRGB(150, 220, 120)
    },
    StolenToken = {
        Label = "Stolen Token",
        Description = "Sable has Elowen\'s token: {Percent} more damage. Clip his Stoop to knock it loose.",
        Short = "More damage until his Stoop is clipped.",
        StackType = "Refresh",
        Percent = 15,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Icon = 115223478729038,
        Colour = Color3.fromRGB(150, 220, 120)
    },
    WardBearer = {
        Label = "Ward-Stone",
        Description = "Carrying the shrine\'s ward-stone. Every enemy attack aimed at one hero comes at this hero instead. Spend a turn to pass it to an ally.",
        Short = "Every single-target enemy attack comes at you. Pass it to an ally.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Icon = 74013020245362,
        Colour = Color3.fromRGB(110, 225, 200)
    },
    WaysideWarded = {
        Label = "Wayside Ward",
        Description = "The first enemy hit on the party this fight does no damage at all.",
        Short = "The party\'s first hit taken this fight does no damage.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Icon = 103016627885733,
        Colour = Color3.fromRGB(110, 225, 200)
    },
    Decoyed = {
        Label = "Decoy",
        Description = "A decoy takes the next enemy attack meant for you.",
        Short = "The next enemy attack hits a decoy.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Icon = 115327073331009,
        Colour = Color3.fromRGB(190, 190, 205)
    },
    Tethered = {
        Label = "Tethered",
        Description = "Part of the damage it takes is copied to the enemy it\'s tethered to.",
        Short = "Shares damage with its tethered partner.",
        StackType = "Refresh",
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 83046245563743,
        Colour = Color3.fromRGB(150, 215, 255)
    },
    WardenWarded = {
        Label = "Ward-Stone",
        Description = "Warded by the shrine\'s ward-stone. The first hit it takes this fight does no damage.",
        Short = "Its first hit taken this fight does no damage.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Icon = 74013020245362,
        Colour = Color3.fromRGB(110, 225, 200)
    },
    InTheWell = {
        Label = "In the Well",
        Description = "Dragged down the well. Can\'t act or be hit. An ally can pull the rope to get you out, or you climb out in {Turns}.",
        Short = "Can\'t act or be hit. An ally can pull the rope.",
        StackType = "Refresh",
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 131849094643032,
        Colour = Color3.fromRGB(120, 200, 190)
    },
    BehindCart = {
        Label = "Behind the Cart",
        Description = "Can\'t be hit while the peddler\'s cart stands. Break the cart to get at them, but the goods inside break with it.",
        Short = "Can\'t be hit while the cart stands.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Icon = 126126724086617,
        Colour = Color3.fromRGB(196, 160, 96)
    },
    Tripping = {
        Label = "Tripping",
        Description = "Ate a ring cap. You can see the Ring Host, and some things that aren\'t there. Lasts {Turns}.",
        Short = "Can see the Ring Host. Some foes aren\'t real.",
        StackType = "Refresh",
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Buff",
        Icon = 126126724086617,
        Colour = Color3.fromRGB(200, 140, 230)
    },
    Taunting = {
        Label = "Taunting",
        Description = "Drawing the enemy\'s eye. {Threat} threat, so attacks are far more likely to come your way. Lasts {Turns}.",
        Short = "Attacks are far more likely to come your way.",
        StackType = "Refresh",
        Threat = 700,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Icon = 126126724086617,
        Colour = Color3.fromRGB(214, 96, 64)
    },
    Purged = {
        Label = "Purged",
        Description = "Freshly cleansed. What was just cleared can\'t take hold again. Lasts {Turns}.",
        Short = "What was just cleared can\'t take hold again.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Icon = 74452525687046,
        Colour = Color3.fromRGB(196, 232, 170)
    },
    Primed = {
        Label = "Primed",
        Description = "Deals {Percent} more damage on its next turn.",
        StackType = "Refresh",
        Percent = 10,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Stealable = true,
        Icon = 75366278589850,
        Colour = Color3.fromRGB(240, 196, 96)
    },
    Focused = {
        Label = "Focused",
        Description = "Gathering power. Takes {Percent} more damage for {Turns}.",
        StackType = "Refresh",
        Percent = 25,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 75366278589850,
        Colour = Color3.fromRGB(96, 165, 250)
    },
    Vulnerable = {
        Label = "Vulnerable",
        Description = "Takes {Percent} more damage for {Turns}.",
        Short = "Takes {Percent} more damage.",
        StackType = "Refresh",
        Percent = 20,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 124853303562993,
        Colour = Color3.fromRGB(235, 140, 40)
    },
    Weakness = {
        Label = "Weak",
        Description = "Deals {Percent} less damage for {Turns}.",
        Short = "Deals {Percent} less damage.",
        StackType = "Refresh",
        Percent = 20,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 132508670944477,
        Colour = Color3.fromRGB(150, 150, 150)
    },
    Sundered = {
        Label = "Sundered",
        Description = "Deals {Percent} less damage for {Turns}.",
        Short = "Deals {Percent} less damage.",
        StackType = "Refresh",
        Percent = 10,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 132508670944477,
        Colour = Color3.fromRGB(176, 120, 96)
    },
    Grit = {
        Label = "Grit",
        Description = "Hardened by the hits you took. Deals {Stacks}% more damage this turn.",
        Short = "Deals {Stacks}% more damage this turn.",
        StackType = "Refresh",
        DefaultLength = 1,
        ShowStacks = true,
        Kind = "Buff",
        Icon = 109442098120974,
        Colour = Color3.fromRGB(196, 132, 82)
    },
    Rallied = {
        Label = "Rallied",
        Description = "Deals {Percent} more damage for {Turns}.",
        Short = "Deals {Percent} more damage.",
        StackType = "Refresh",
        Percent = 25,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Stealable = true,
        Icon = 109442098120974,
        Colour = Color3.fromRGB(214, 120, 60)
    },
    Hollowfed = {
        Label = "Hollowfed",
        Description = "Receives {Percent} more healing for {Turns}.",
        Short = "Receives {Percent} more healing.",
        StackType = "Refresh",
        Percent = 15,
        DefaultLength = 4,
        ShowStacks = false,
        Kind = "Buff",
        Stealable = true,
        Icon = 80974906582206,
        Colour = Color3.fromRGB(120, 196, 150)
    },
    Vengeful = {
        Label = "Vengeful",
        Description = "A vengeful spirit: can\'t die and deals {Percent} more damage for {Turns}. A killing blow heals it and ends this; otherwise it dies when this runs out.",
        Short = "Can\'t die, deals {Percent} more damage. Kill or die.",
        StackType = "Refresh",
        Percent = 40,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Icon = 109442098120974,
        Colour = Color3.fromRGB(235, 60, 30)
    },
    OrderBrace = {
        Label = "Brace!",
        Description = "The Foreman has called Brace! On his next turn rock comes down on every hero. Guarding braces you and halves it. Snapping his tether breaks the order off.",
        Short = "Rock falls on every hero next turn. Guard to brace.",
        StackType = "Refresh",
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Buff",
        Icon = 135923260181657,
        Colour = Color3.fromRGB(236, 196, 140)
    },
    OrderLamp = {
        Label = "Lamp\'s On You",
        Description = "The Foreman has fixed his lamp on a hero. On his next turn his pick comes down on them. Another hero who Guards covers them and takes half; a lit hero who Guards takes half. Snapping his tether breaks the order off.",
        Short = "A heavy blow on the lit hero next turn. Cover them by Guarding.",
        StackType = "Refresh",
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Buff",
        Icon = 108016611780230,
        Colour = Color3.fromRGB(255, 226, 150)
    },
    OrderShift = {
        Label = "Shift Change",
        Description = "The Foreman has called the next shift. On his next turn the cocoon splits open and a Rootbound Delver rises. Break it first; its roots snap back at whoever breaks it. Snapping his tether breaks the order off.",
        Short = "A Delver rises from the cocoon next turn. Break it first.",
        StackType = "Refresh",
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Buff",
        Icon = 103543140092863,
        Colour = Color3.fromRGB(200, 220, 210)
    },
    Spotlit = {
        Label = "Spotlit",
        Description = "Caught in the Foreman\'s lamp. Every enemy goes for this hero first. {Turns} left.",
        Short = "Every enemy goes for this hero first.",
        StackType = "Refresh",
        Threat = 700,
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 121395339932282,
        Colour = Color3.fromRGB(240, 206, 120)
    },
    BadTemper = {
        Icon = 119007211953766,
        Label = "Bad Temper",
        Description = "Wound up by the hits it took: its next attack deals {Percent} more damage per stack. Spent when it attacks.",
        Short = "Its next attack deals more damage for every hit it took. Spent when it attacks.",
        StackType = "Stacking",
        MaxStacks = 3,
        Percent = 10,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(204, 62, 44)
    },
    ColdAim = {
        Icon = 94574390758144,
        Label = "Cold Aim",
        Description = "Steady and unhurried: its bolts deal {Percent} more damage per stack. Any hit on it resets this.",
        Short = "Its bolts deal more damage for every round it went unhit. Any hit resets it.",
        StackType = "Stacking",
        MaxStacks = 3,
        Percent = 15,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(150, 190, 226)
    },
    SmokeStep = {
        Icon = 71119704679480,
        Label = "Smoke Step",
        Description = "Slipped away in smoke: {Dodge} more dodge chance until its next turn.",
        Short = "{Dodge} more dodge chance until its next turn.",
        StackType = "Refresh",
        Dodge = 30,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Stealable = true,
        Colour = Color3.fromRGB(150, 150, 160)
    },
    EasyPrey = {
        Icon = 140221226425347,
        Label = "Easy Prey",
        Description = "Marked by a Cutthroat. It goes for this hero far more often, and its Gutting Strike deals {Percent} more here. A taunt breaks the mark.",
        Short = "A Cutthroat goes for this hero far more often. A taunt breaks it.",
        StackType = "Refresh",
        Percent = 50,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(196, 40, 40)
    },
    VaneEnGarde = {
        Icon = 114579008543354,
        Label = "En Garde",
        Description = "Blades crossed. The first single-target hit on him is parried and answered with a double cut. Hits that strike several heroes, damage over time, Blunt hits and blind-side hits get through. Ends at the start of his next turn.",
        Short = "Parries the first single-target hit and cuts back. Blunt, AOE and blind-side hits get through.",
        StackType = "Refresh",
        DefaultLength = 1,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(176, 196, 222)
    },
    VaneBlindSide = {
        Icon = 108862207740910,
        Label = "Blind Side",
        Description = "On Vane\'s blind side: {Percent} more crit chance against him, and he can\'t parry your hits. A crit makes him turn to face you.",
        Short = "{Percent} more crit chance against Vane, and he can\'t parry you.",
        StackType = "Refresh",
        Percent = 20,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(226, 196, 120)
    },
    VaneUnbound = {
        Icon = 117246323106662,
        Label = "Unbound",
        Description = "The cape is off. He takes two turns a round, each hit deals {Percent} less damage, and he won\'t take En Garde.",
        Short = "Two turns a round; each hit deals {Percent} less.",
        StackType = "Refresh",
        Percent = 20,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(200, 52, 44)
    },
    RagsOfTheFallen = {
        Icon = 99026694482016,
        Label = "Rags of the Fallen",
        Description = "A fallen bandit\'s rag on his belt for each stack: deals {Percent} more damage per stack.",
        Short = "{Percent} more damage per fallen bandit.",
        StackType = "Stacking",
        MaxStacks = 9,
        Percent = 10,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(176, 36, 32)
    },
    GutOrdered = {
        Icon = 91309238879881,
        Label = "Orders",
        Description = "The Warboss pointed this hero out. Goblins deal {Percent} more damage to this hero and go for them first. {Turns} left.",
        StackType = "Refresh",
        Percent = 25,
        DefaultLength = 1,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(204, 120, 52)
    },
    Hunted = {
        Icon = 91309238879881,
        Label = "Hunted",
        Description = "Marked by the bandits\' leader. Bandits deal {Percent} more damage to this hero, their attacks can\'t be dodged, and they go for this hero first. {Turns} left.",
        StackType = "Refresh",
        Percent = 25,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(224, 82, 74)
    },
    Quarry = {
        Icon = 139587081213683,
        Label = "Quarry",
        Description = "Hrolf is hunting this hero. His single-target moves come here, and his hits on this hero build double Rage. At the start of his turn the hunt moves to whoever hurt him most since his last turn.",
        Short = "Hrolf hunts this hero. His hits here build double Rage.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(214, 48, 48)
    },
    BearWoken = {
        Icon = 119851201757008,
        Label = "The Bear Wakes",
        Description = "The bear in him is awake. He acts twice every turn, can\'t block, and hunts the hero who hurt him most since his last turn.",
        Short = "Acts twice a turn. Can\'t block. Hunts whoever hurt him most.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(176, 22, 36)
    },
    Avenged = {
        Icon = 87733128756137,
        Label = "Avenged",
        Description = "Marked by a Vengeful foe as it died. The next enemy hit on this hero deals {Percent} more.",
        Short = "The next enemy hit deals {Percent} more.",
        StackType = "Refresh",
        Percent = 50,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(214, 52, 64)
    },
    EnGarde = {
        Icon = 114579008543354,
        Label = "En Garde",
        Description = "Blade raised. The first melee attack on it is parried and answered with a cut. Ends at the start of its next turn.",
        StackType = "Refresh",
        DefaultLength = 1,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(176, 196, 222)
    },
    Riposting = {
        Icon = 114579008543354,
        Label = "Riposting",
        Description = "Blade raised. The first single-target attack on him is parried and answered with a counter cut. Ends at the start of his next turn.",
        StackType = "Refresh",
        DefaultLength = 1,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(176, 196, 222)
    },
    Unwarded = {
        Icon = 82213896138098,
        Label = "Unwarded",
        Description = "The ward-stone is broken. Deals {Percent} more damage until the fight ends.",
        StackType = "Refresh",
        Percent = 25,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(214, 70, 62)
    },
    Frenzy = {
        Label = "Frenzy",
        Description = "Driven mad by pain. Deals {Percent} more damage until the fight ends.",
        StackType = "Refresh",
        Percent = 40,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Icon = 73375118505985,
        Colour = Color3.fromRGB(190, 30, 30)
    },
    Threaded = {
        Label = "Threaded",
        Description = "Bound to a wicker effigy. Break it to cut the thread.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Effect",
        Icon = 78168557371377,
        Colour = Color3.fromRGB(170, 255, 110)
    },
    Grafted = {
        Label = "Grafted",
        Description = "Rooted to its partner. Half of every hit on one is passed to the other, and Mend the Grove heals both.",
        Short = "Half of every hit is passed to its partner.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Icon = 110124872919565,
        Colour = Color3.fromRGB(150, 190, 96)
    },
    Stitched = {
        Label = "Stitched",
        Description = "Sewn to another by the Wickermother. A hit on one deals 40% of it again to the other. Break an effigy or burn a Name Ribbon to cut the thread.",
        Short = "A hit on one deals 40% of it again to the other.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 73368206533187,
        Colour = Color3.fromRGB(150, 236, 120)
    },
    Witchbound = {
        Label = "Witchbound",
        Description = "Sold your name. Deals {Percent} more damage, and the Unmaking always finds you.",
        StackType = "Refresh",
        Percent = 35,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Effect",
        Icon = 73375118505985,
        Colour = Color3.fromRGB(120, 210, 90)
    },
    Nameless = {
        Label = "Nameless",
        Description = "Allies can\'t heal or buff you for {Turns}.",
        Short = "Allies can\'t heal or buff you.",
        StackType = "Refresh",
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 132508670944477,
        Colour = Color3.fromRGB(150, 156, 140)
    },
    Spent = {
        Label = "Spent",
        Description = "Takes {Percent} more damage for {Turns}.",
        Short = "Takes {Percent} more damage.",
        StackType = "Refresh",
        Percent = 30,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 124853303562993,
        Colour = Color3.fromRGB(120, 128, 108)
    },
    Lured = {
        Icon = 91309238879881,
        Label = "Lured",
        Description = "A Lurecrawler\'s light has this hero\'s eye. It drops on them on its next turn. Hit it first to snuff the lure. {Turns} left.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(110, 210, 178)
    },
    Latched = {
        Label = "Latched",
        Description = "A leech is feeding. Drains {Damage} health a turn into the Leech that set it. Guard scrapes it off, a cleanse removes it, and it drops if that Leech dies.",
        StackType = "Stacking",
        MaxStacks = 2,
        DamagePerStack = 1,
        ScalesWithAttacker = true,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Debuff",
        Colour = Color3.fromRGB(128, 146, 86)
    },
    Overgrowth = {
        Label = "Overgrowth",
        Icon = 97899378008574,
        Description = "Moss creeps over you. You deal {Percent} less damage per stack. It grows each round unless you Guard or Focus, and at 5 stacks you\'re {@Mossbound}.",
        Short = "Less damage per stack. Grows each round unless you Guard or Focus.",
        StackType = "Stacking",
        MaxStacks = 5,
        Percent = 5,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Debuff",
        Colour = Color3.fromRGB(150, 196, 96)
    },
    Mossbound = {
        Label = "Mossbound",
        Icon = 126979546229683,
        Description = "Covered in moss. Loses the next turn.",
        Short = "Loses the next turn.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(110, 150, 70)
    },
    Swallowed = {
        Label = "Swallowed",
        Icon = 87654943889007,
        Description = "Inside the Thornseer\'s trap. Your turn is a Struggle that breaks you out.",
        Short = "Your turn is a Struggle.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Effect",
        Colour = Color3.fromRGB(226, 112, 118)
    },
    HexSwallowed = {
        Label = "Swallowed",
        Icon = 87654943889007,
        Description = "Inside the HexMaw. Your turn is spent struggling, and its turns burn you. The party can make it gag you up.",
        Short = "Your turn is a Struggle.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Effect",
        Colour = Color3.fromRGB(115, 255, 40)
    },
    Lamplit = {
        Label = "Lamp",
        Icon = 92139998563669,
        Description = "You carry the delver lamp. While it burns you can\'t be Lured. Each round a Wickmoth, Lurecrawler or Lampwhelk hits you, one flame goes out, unless you Guard.",
        Short = "Can\'t be Lured.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(240, 190, 110)
    },
    Soaked = {
        Label = "Soaked",
        Icon = 118041811898258,
        Description = "Drenched in black water. Dodge chance cut by {Percent}. {Turns} left.",
        StackType = "Refresh",
        Percent = 50,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(72, 122, 130)
    },
    Drowning = {
        Label = "Drowning",
        Description = "Held under the black water. Can\'t Guard or dodge. {Turns} left.",
        Short = "Can\'t Guard or dodge.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(40, 96, 108)
    },
    Thinned = {
        Label = "Thinned",
        Description = "Leech spit thins the blood. Healing received is cut by {Percent}. {Turns} left.",
        Short = "Healing received is cut by {Percent}.",
        StackType = "Refresh",
        Percent = 50,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(150, 74, 84)
    },
    Hazed = {
        Label = "Hazed",
        Description = "Blight spores in the lungs. Healing received is cut by {Percent} for every stack, at {Stacks} of {MaxStacks}. Killing a Blightroot Tendril clears the haze.",
        Short = "Healing received is cut by {Percent} per stack.",
        StackType = "Stacking",
        MaxStacks = 5,
        Percent = 10,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Debuff",
        Colour = Color3.fromRGB(150, 128, 172)
    },
    Tangled = {
        Label = "Tangled",
        Description = "Tied to another enemy by a soul bola. A Soul Chain put on either goes on both, and {Percent} of the damage the party deals to one also hits the other. {Turns} left.",
        Short = "Shares Soul Chains and {Percent} of the damage it takes with the enemy it\'s tied to.",
        StackType = "Refresh",
        Percent = 25,
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(110, 170, 245)
    },
    Veinlinked = {
        Label = "Veinlinked",
        Description = "Tied into a Veinheart\'s roots. Damage it takes is split evenly with the other linked enemies and the Veinheart. {Turns} left.",
        Short = "Damage it takes is shared with the Veinheart\'s other links.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(150, 236, 206)
    },
    StillSurface = {
        Label = "Still Surface",
        Description = "Still as the pool. The first hero to strike it takes half the hit back at once. Ends at the start of its next turn.",
        Short = "The first hero to strike it takes half the hit back.",
        StackType = "Refresh",
        DefaultLength = 1,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(120, 172, 182)
    },
    Submerged = {
        Label = "Submerged",
        Description = "Under the black water. Can\'t act or be struck.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(70, 110, 120)
    },
    Staggered = {
        Label = "Staggered",
        Description = "Reeling. Loses its next turn and takes {Percent}% more damage.",
        StackType = "Refresh",
        Percent = 20,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 90001852446836,
        Colour = Color3.fromRGB(226, 182, 104)
    },
    SilverMarked = {
        Label = "Seen",
        Description = "Seen through the Silver Eye. Every hit on it has {Percent}% more critical chance until that hero\'s next turn.",
        Short = "Hits on it have {Percent}% more critical chance.",
        Percent = 25,
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Debuff",
        CritChanceAgainst = 25,
        Colour = Color3.fromRGB(196, 222, 240)
    },
    Held = {
        Label = "Held",
        Description = "Dragged under. Your turn is spent struggling. Hitting whatever holds you loosens its grip.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(52, 108, 98)
    },
    Watched = {
        Label = "Watched",
        Description = "It attacks you next.",
        StackType = "Refresh",
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(196, 186, 90)
    },
    GazeLocked = {
        Label = "Held Gaze",
        Description = "Locked in its stare. Attack before it looks away and the gaze lands hard.",
        Short = "Don\'t attack until it looks away.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 113834012060172,
        Colour = Color3.fromRGB(198, 180, 255)
    },
    Chained = {
        Label = "Chained",
        Description = "Bound to a rib by a rune chain. Can\'t Guard until the chain is snapped.",
        Short = "Can\'t Guard. Hit the chain to snap it.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 83046245563743,
        Colour = Color3.fromRGB(150, 112, 220)
    },
    PuppetString = {
        Label = "Puppet String",
        Description = "A violet string runs from Vael\'s fingers to you. Your next hit on an enemy jerks into the ally beside you instead. Guard or cut the string to break free.",
        Short = "Your next hit lands on an ally. Guard or cut the string.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 83046245563743,
        Colour = Color3.fromRGB(214, 196, 255)
    },
    Mired = {
        Label = "Mired",
        Description = "Stuck in the mud. Acts after the enemies next round.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(104, 88, 62)
    },
    Glimmer = {
        Label = "Glimmer",
        Description = "Stolen light. Every enemy deals {Percent} more damage for each stack, at {Stacks} of {MaxStacks}. It goes out when the Wickmoth dies.",
        StackType = "Stacking",
        MaxStacks = 3,
        Percent = 10,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Icon = 79146116835754,
        Colour = Color3.fromRGB(150, 236, 206)
    },
    Resonating = {
        Label = "Resonating",
        Description = "Still ringing with the Great Knell. Each toll of the Knell\'s bell hurts.",
        Short = "Each toll of the Knell\'s bell hurts.",
        StackType = "Refresh",
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 120161642474471,
        Colour = Color3.fromRGB(170, 130, 255)
    },
    Hushed = {
        Label = "Hushed",
        Description = "Its light was eaten. One move can\'t be used on the next turn.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 120161642474471,
        Colour = Color3.fromRGB(112, 120, 150)
    },
    Hoisted = {
        Label = "Hoisted",
        Description = "Hooked and lifted. You can only strike the arm holding you, or the body at full damage. Dropped at the end of next round.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(150, 210, 196)
    },
    Numbed = {
        Label = "Numbed",
        Description = "Limp and drawn up into the dark. Can\'t act or be struck.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(120, 130, 140)
    },
    Grounded = {
        Label = "Grounded",
        Description = "Fallen from the roof. Takes {Percent}% more damage and loses its next turn.",
        StackType = "Refresh",
        Percent = 25,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(226, 182, 104)
    },
    Rewoven = {
        Icon = 102592977149433,
        Label = "Rewoven",
        Description = "Bound in a root cocoon. If the cocoon lasts to its next turn, it rises with {Percent} health.",
        StackType = "Refresh",
        Percent = 35,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(110, 210, 178)
    },
    Trapped = {
        Label = "Trapped",
        Description = "Caught in a bear trap. Can\'t dodge at all. {Turns} left.",
        Short = "Can\'t dodge at all.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 105916492142453,
        Colour = Color3.fromRGB(150, 112, 70)
    },
    Rooted = {
        Label = "Rooted",
        Description = "Roots bind the feet. Dodge chance can\'t go above 20%, can\'t enter Stealth, and takes {Percent} more damage from Groundbreaker. {Turns} left.",
        Short = "Dodge chance can\'t go above 20%, can\'t enter Stealth, and takes {Percent} more damage from Groundbreaker.",
        StackType = "Refresh",
        Percent = 50,
        DodgeCap = 20,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 102592977149433,
        Colour = Color3.fromRGB(92, 72, 52)
    },
    Netted = {
        Label = "Netted",
        Description = "Caught in the troll\'s coin net. Can\'t Guard, and the troll mends while it holds. Hit him with a move to tear free. {Turns} left.",
        Short = "Can\'t Guard, and the troll mends while it holds. Hit him with a move to tear free.",
        StackType = "Refresh",
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 74758816571881,
        Colour = Color3.fromRGB(196, 168, 104)
    },
    Webbed = {
        Label = "Webbed",
        Description = "Silk binds the legs. Can\'t dodge or enter Stealth, and the Mother Spider\'s Cocoon goes for this hero first. {Turns} left.",
        Short = "Can\'t dodge or enter Stealth, and the Mother Spider\'s Cocoon goes for this hero first.",
        StackType = "Refresh",
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 105916492142453,
        Colour = Color3.fromRGB(214, 210, 196)
    },
    Blinded = {
        Label = "Blinded",
        Description = "Can\'t see straight. Attacks have a {Percent} chance to miss entirely. {Turns} left.",
        Short = "Attacks have a {Percent} chance to miss.",
        StackType = "Refresh",
        Percent = 25,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 108670310628944,
        Colour = Color3.fromRGB(88, 84, 112)
    },
    Cocooned = {
        Label = "Cocooned",
        Description = "Wrapped in silk and helpless. Loses their next turn, and the Mother Spider will feed on them. Hit her hard enough and she drops them.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 113095609912724,
        Colour = Color3.fromRGB(232, 226, 204)
    },
    Feeding = {
        Label = "Feeding",
        Description = "Holding a cocooned hero to feed on next turn. Deal {Percent} of her max health before then to make her drop them.",
        StackType = "Refresh",
        Percent = 15,
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Buff",
        Icon = 76597127490492,
        Colour = Color3.fromRGB(160, 44, 52)
    },
    Blighted = {
        Label = "Blighted",
        Description = "Blight clouds the blood. Healing received is cut by {Percent} for {Turns}.",
        Short = "Healing received is cut by {Percent}.",
        StackType = "Refresh",
        Percent = 50,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Icon = 132242038744152,
        Colour = Color3.fromRGB(128, 116, 140)
    },
    Judged = {
        Label = "Judged",
        Description = "Marked by the Monarch\'s lantern. On his next turn, his Judgement strikes this hero. Guarding halves it.",
        StackType = "Refresh",
        DefaultLength = 3,
        ShowStacks = true,
        Kind = "Debuff",
        Icon = 83978298179264,
        Colour = Color3.fromRGB(172, 150, 210)
    },
    Rearing = {
        Label = "Rearing",
        Description = "Rearing up for a Groundbreaker on his next turn. Deal {Percent} of his max health before then to topple him.",
        StackType = "Refresh",
        Percent = 15,
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Buff",
        Icon = 83691388046586,
        Colour = Color3.fromRGB(168, 72, 56)
    },
    Barkward = {
        Label = "Barkward",
        Description = "Bark hardens over him: +{Block}% block chance and {Percent} more damage for {Turns}.",
        StackType = "Refresh",
        Block = 30,
        Percent = 25,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Icon = 138311312831655,
        Colour = Color3.fromRGB(104, 138, 62)
    },
    Shelled = {
        Icon = 140257031690440,
        Label = "Shell Up",
        Description = "Pulled into its shell. Takes {Percent} less damage until its next turn.",
        StackType = "Refresh",
        Percent = 60,
        DefaultLength = 1,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(118, 138, 70)
    },
    Sheltered = {
        Icon = 82640735392065,
        Label = "Sheltered",
        Description = "Covered by a Mossback Snapper. Attacks aimed at this enemy strike the Snapper instead, though attacks that hit every enemy and damage over time still land. {Turns} left.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(92, 124, 66)
    },
    Stoneshell = {
        Icon = 126571812346454,
        Label = "Stoneshell",
        Description = "A shell of living rock. Hits deal {Percent} less damage. A critical hit, or a single hit of 8 or more, cracks it open.",
        StackType = "Refresh",
        Percent = 60,
        Break = 8,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(150, 140, 124)
    },
    Burrowed = {
        Icon = 89766686683546,
        Label = "Burrowed",
        Description = "Deep under the cave floor. Can\'t be targeted or hit until he comes back up.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(156, 122, 86)
    },
    Tremors = {
        Icon = 115955495664535,
        Label = "Tremors",
        Description = "The ground shakes under this hero. Something is digging toward them, and it will erupt beneath them on its next turn.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(196, 150, 92)
    },
    LightsOut = {
        Icon = 122691212248911,
        Label = "Lights Out",
        Description = "His lantern is smashed and the cave is dark. He acts first each round, and Burrow comes back a turn sooner.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(110, 150, 196)
    },
    Cracked = {
        Icon = 94835201802554,
        Label = "Cracked",
        Description = "Its shell is split open. Takes {Percent} more damage for {Turns}, then the shell grows back.",
        Short = "Takes {Percent} more damage until the shell grows back.",
        StackType = "Refresh",
        Percent = 25,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(214, 124, 62)
    },
    Chilled = {
        Icon = 73494098126971,
        Label = "Chilled",
        Description = "Frost slows every blow. Deals {Percent} less damage for each stack, at {Stacks} of {MaxStacks} with {Turns} left. A third stack freezes it solid, though bosses only stay Chilled.",
        Short = "Deals {Percent} less damage per stack. The third stack freezes it; bosses only stay Chilled.",
        StackType = "Stacking",
        MaxStacks = 3,
        DefaultLength = 3,
        Percent = 6,
        ShowStacks = true,
        Kind = "Debuff",
        Colour = Color3.fromRGB(120, 200, 235)
    },
    Frozen = {
        Icon = 133406542063833,
        Label = "Frozen",
        Description = "Frozen solid: skips its next turn and can\'t dodge or block. A boss breaks free on its turn instead, Thawing. The next hit against it deals {Percent} more damage and shatters the ice.",
        Short = "Skips its next turn (a boss breaks free, Thawing) and can\'t dodge or block. The next hit deals {Percent} more and shatters the ice.",
        StackType = "Refresh",
        Percent = 25,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(205, 240, 255)
    },
    Thawing = {
        Icon = 133406542063833,
        Label = "Thawing",
        Description = "Still stiff from breaking out of the ice. Deals {Percent} less damage until its next turn.",
        Short = "Deals {Percent} less damage until its next turn.",
        StackType = "Refresh",
        Percent = 25,
        DefaultLength = 1,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(170, 215, 240)
    },
    Thawed = {
        Icon = 133406542063833,
        Label = "Thawed",
        Description = "Just broke out of the ice. Can\'t be frozen again until after its next turn; Chill still slows it.",
        Short = "Can\'t be frozen again until after its next turn.",
        StackType = "Refresh",
        DefaultLength = 1,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(200, 230, 245)
    },
    Warded = {
        Icon = 84660393640165,
        Label = "Warded",
        Description = "An arcane ward absorbs the next {Stacks} damage, damage over time included. Fades in {Turns}.",
        Short = "A ward absorbs damage, damage over time included, until it breaks or fades.",
        StackType = "Stacking",
        MaxStacks = 30,
        DefaultLength = 3,
        ShowStacks = true,
        Kind = "Buff",
        Stealable = true,
        Colour = Color3.fromRGB(150, 170, 255)
    },
    ArcaneCharge = {
        Icon = 102342908661029,
        Label = "Arcane Charge",
        Description = "Stored arcane power from Overcharged spells. Magic damage is raised by {Percent} for each stack, at {Stacks} of {MaxStacks}. At 3, the next Overcharge spends them for a stronger cast. Arcane Annihilation also spends them for extra damage. Lasts the fight.",
        Short = "+{Percent} magic damage per stack, up to {MaxStacks}. At 3, the next Overcharge spends them. Arcane Annihilation spends them too.",
        StackType = "Stacking",
        MaxStacks = 3,
        DefaultLength = 99,
        Percent = 8,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(120, 108, 255)
    },
    Grace = {
        Icon = 129707635789211,
        Label = "Grace",
        Description = "A halo ward absorbs the next {Stacks} damage, and you have 8% more dodge. If it breaks, or you drop below half health, you Fall.",
        Short = "A halo ward and 8% more dodge. Break it and you Fall.",
        StackType = "Stacking",
        MaxStacks = 999,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Stealable = true,
        Colour = Color3.fromRGB(255, 232, 176)
    },
    Graceless = {
        Icon = 123629526569290,
        Label = "Graceless",
        Description = "Fallen for the rest of the fight. Deals 25% more damage with 10% more crit, and hits can\'t be dodged. Takes 10% more damage.",
        Short = "More damage and crit, undodgeable hits, takes more damage.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(255, 214, 140)
    },
    Embers = {
        Icon = 118483066000951,
        Label = "Embers",
        Description = "Stoked to {Stacks}%. At 100% you erupt on your next turn.",
        StackType = "Stacking",
        MaxStacks = 100,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(255, 112, 40)
    },
    Mass = {
        Icon = 97604160393970,
        Label = "Mass",
        Description = "Your black hole is {Stacks}% full. At 100% it opens Event Horizon on your next turn.",
        StackType = "Stacking",
        MaxStacks = 100,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(176, 150, 255)
    },
    EventHorizon = {
        Icon = 132736336911483,
        Label = "Event Horizon",
        Description = "Swallows 20% of every hit taken, hits have a 25% chance to Shock, and Singularity spends no Mass.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(150, 120, 255)
    },
    NoReturn = {
        Icon = 96928864152104,
        Label = "Point of No Return",
        Description = "Caught by a black hole. Can\'t dodge and takes {Percent} more damage.",
        Short = "Can\'t dodge and takes {Percent} more damage.",
        StackType = "Refresh",
        DefaultLength = 3,
        Percent = 10,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(130, 100, 230)
    },
    Hellform = {
        Icon = 136811235504686,
        Label = "Hellform",
        Description = "Deals 20% more damage, hits apply Scorched, and has 2.5% more critical chance.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(255, 77, 46)
    },
    Glow = {
        Icon = 92798350097599,
        Label = "Glow",
        Description = "{Stacks} tails lit. Each gives +2% damage and +1% critical chance.",
        StackType = "Stacking",
        MaxStacks = 9,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(255, 120, 150)
    },
    Foxfire = {
        Icon = 133693694364633,
        Label = "Foxfire",
        Description = "Gathered to {Stacks}%. At 100% Moon Veil opens on your next turn.",
        StackType = "Stacking",
        MaxStacks = 100,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(196, 176, 255)
    },
    MoonVeil = {
        Icon = 133693694364633,
        Label = "Moon Veil",
        Description = "Takes 20% less damage, hits leave foes Beguiled, and heals the most wounded hero each turn.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(214, 206, 255)
    },
    MoonWard = {
        Icon = 133693694364633,
        Label = "Moonward",
        Description = "Sheltered by a Moon Veil. Takes {Percent} less damage.",
        Short = "Takes {Percent} less damage.",
        StackType = "Refresh",
        Percent = 10,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(214, 206, 255)
    },
    Beguiled = {
        Icon = 132508670944477,
        Label = "Beguiled",
        Description = "Led astray by foxfire. Deals {Percent} less damage for {Turns}.",
        Short = "Deals {Percent} less damage.",
        StackType = "Refresh",
        Percent = 10,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(176, 150, 255)
    },
    FoxDouble = {
        Icon = 133693694364633,
        Label = "Fox Double",
        Description = "{Stacks} illusion doubles. Each absorbs 8% of every hit, then one pops. An area attack pops them all.",
        StackType = "Stacking",
        MaxStacks = 3,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(196, 176, 255)
    },
    FoxKindled = {
        Icon = 117828797069606,
        Label = "Kindled",
        Description = "Foxfire waits in this hero\'s hands: their next attack deals {Percent} more damage.",
        StackType = "Stacking",
        MaxStacks = 3,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(255, 170, 110)
    },
    NinefoldBlaze = {
        Icon = 83150620760991,
        Label = "Ninefold Blaze",
        Description = "All nine tails flare: doubles absorb 12% each.",
        StackType = "Refresh",
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(255, 210, 106)
    },
    TheHook = {
        Icon = 112387431774791,
        Label = "The Hook",
        Description = "Act 1. Enemies are drawn to you, you take 20% less damage, and attackers take 25% of it back.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(214, 160, 82)
    },
    TheBuildup = {
        Icon = 134011122113708,
        Label = "The Buildup",
        Description = "Act 2. You deal 10% less damage and take 10% more, but gain 5 extra mana.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(168, 142, 112)
    },
    TheClimax = {
        Icon = 116185893305287,
        Label = "The Climax",
        Description = "Act 3. Your first skill that costs mana deals and heals 75% more, plus 2% for each mana left after paying. Then your mana is spent.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(255, 196, 120)
    },
    TheFinale = {
        Icon = 73377225766003,
        Label = "The Finale",
        Description = "Act 4. You can\'t drop below 1 health until your next turn.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(196, 72, 84)
    },
    Strung = {
        Icon = 129974939061966,
        Label = "Strung",
        Description = "Tied by a Masquerader\'s strings. If it falls while Strung, it rises as their puppet.",
        StackType = "Refresh",
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(232, 220, 196)
    },
    Puppet = {
        Icon = 122653624010532,
        Label = "Puppet",
        Description = "Held up by strings. Collapses after {Stacks} more turns.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(232, 220, 196)
    },
    Scorched = {
        Icon = 115067475026509,
        Label = "Scorched",
        Description = "Takes {Percent} more damage for {Turns}.",
        Short = "Takes {Percent} more damage.",
        StackType = "Refresh",
        Percent = 10,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(196, 64, 30)
    },
    Soulburn = {
        Icon = 115067475026509,
        Label = "Soulburn",
        Description = "Takes {Percent} more damage for {Turns}.",
        Short = "Takes {Percent} more damage.",
        StackType = "Refresh",
        Percent = 10,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(70, 220, 130)
    },
    Soulfire = {
        Icon = 118483066000951,
        Label = "Soulfire",
        Description = "Gathered to {Stacks}%. At 100% you ascend into Lichform on your next turn.",
        StackType = "Stacking",
        MaxStacks = 100,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(110, 255, 160)
    },
    Lichform = {
        Icon = 136811235504686,
        Label = "Lichform",
        Description = "Deals 20% more damage, hits apply Soulburn, and heals for 5% of the damage dealt.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(80, 240, 150)
    },
    Discharge = {
        Icon = 100688636934967,
        Label = "Discharge",
        Description = "Crackling at {Stacks} stacks. Your next turn comes sooner. Lost after a turn with nothing new.",
        Short = "Pulls your next turn closer, up to {MaxStacks} stacks.",
        StackType = "Stacking",
        MaxStacks = 5,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(255, 226, 74)
    },
    Rounds = {
        Icon = 85734423419106,
        Label = "Rounds",
        Description = "{Stacks} rounds left in the cylinder.",
        Short = "Rounds left in the cylinder.",
        StackType = "Stacking",
        MaxStacks = 6,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(214, 190, 140)
    },
    HotBarrel = {
        Icon = 80308982357593,
        Label = "Hot Barrel",
        Description = "Deals {Percent} more damage for each stack. {Stacks} stacks.",
        Short = "More damage with every hit it lands.",
        StackType = "Stacking",
        Percent = 1,
        MaxStacks = 9999,
        DefaultLength = 999,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(255, 150, 60)
    },
    Charged = {
        Icon = 102216467297779,
        Label = "Charged",
        Threat = 150,
        Description = "The first enemy to hit you or that you dodge is struck by lightning. A Stormslinger\'s own charge also lets them act right after it. Lasts {Turns}.",
        Short = "Strikes back with lightning when hit.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(255, 226, 74)
    },
    Shocked = {
        Icon = 96943957379451,
        Label = "Shocked",
        Description = "Its next turn slips back one place.",
        Short = "Its next turn slips back one place.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(255, 226, 74)
    },
    Stormcalled = {
        Icon = 97465795285614,
        Label = "Storm",
        Description = "Shots add lightning, skills come faster and kills reload you, for {Turns}.",
        Short = "Shots add lightning and kills reload you.",
        StackType = "Refresh",
        DefaultLength = 4,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(255, 226, 74)
    },
    Overcharged = {
        Icon = 80308982357593,
        Label = "Overcharged",
        Description = "+{Crit}% critical chance and +{CritDamage}% critical damage. Lasts {Turns}.",
        Short = "More critical chance and damage.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Crit = 10,
        CritDamage = 20,
        Colour = Color3.fromRGB(255, 226, 74)
    },
    SoulForce = {
        Icon = 75748668118854,
        Label = "Soul Force",
        Description = "The strength of a Soulwarden\'s bound dead, held at the end of its health bar. Damage takes Soul Force first, the Knight\'s share before the Marksman\'s, then health.",
        Short = "Taken before health. The bound dead fall when their share runs out.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(46, 146, 138)
    },
    Shieldwall = {
        Icon = 81268317769310,
        Label = "Shieldwall",
        Description = "A Soul Knight stands before the party. The Knight takes {Share} of each hit and the rest is cut by {Percent}, until its keeper\'s next turn. With Thornwall, attackers take {Thorns} of what lands back as thorns.",
        Short = "The Knight takes a share of each hit, then {Percent} less.",
        StackType = "Refresh",
        Percent = 20,
        Share = 20,
        Thorns = 10,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(110, 170, 235)
    },
    BoneBulwark = {
        Icon = 81268317769310,
        Label = "Bone Bulwark",
        Description = "The Grave Colossus stands with the party: you take {Percent} less damage while it stands.",
        Short = "{Percent} less damage while the Grave Colossus stands.",
        StackType = "Refresh",
        Percent = 20,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(122, 172, 228)
    },
    Resonant = {
        Icon = 119962591279896,
        Label = "Resonant",
        Description = "The Overcharge still rings in you. Your mana regeneration is doubled this turn.",
        Short = "Double mana regen this turn.",
        StackType = "Refresh",
        Percent = 100,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(150, 128, 255)
    },
    Overflowing = {
        Icon = 119962591279896,
        Label = "Overflowing",
        Description = "Ley lines run through you. Mana regeneration is raised by {Percent} for {Turns}.",
        Short = "More mana each turn.",
        StackType = "Refresh",
        Percent = 100,
        DefaultLength = 4,
        ShowStacks = false,
        Kind = "Buff",
        Stealable = true,
        Colour = Color3.fromRGB(110, 150, 255)
    },
    Momentum = {
        Icon = 77170297793940,
        Label = "Momentum",
        Description = "Built by trading blows, now at {Stacks} stacks. Haymaker spends every stack for extra damage. Lost if a turn ends without an attack.",
        Short = "Built by landing attacks and taking hits, up to {MaxStacks}. Haymaker spends it. Lost if a turn ends without an attack.",
        StackType = "Stacking",
        MaxStacks = 5,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(240, 160, 60)
    },
    Limitless = {
        Icon = 76003598600176,
        Label = "Limitless",
        Description = "Past every limit for {Turns}. Take {Percent} less damage, {@Momentum} builds 1 past your max and can\'t be lost, and Haymaker gets its full Momentum bonus without spending. Ends back at your max.",
        Short = "Take {Percent} less damage. Momentum builds 1 past your max and can\'t be lost. Haymaker doesn\'t spend it.",
        StackType = "Refresh",
        Percent = 20,
        DefaultLength = 4,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(255, 140, 66)
    },
    Winded = {
        Icon = 81124522021475,
        Label = "Winded",
        Description = "Running on empty after breaking your limits. Can\'t build {@Momentum} or use Limitbreaker for {Turns}.",
        Short = "Can\'t build Momentum or use Limitbreaker.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(156, 146, 134)
    },
    Dazed = {
        Icon = 103881775020781,
        Label = "Dazed",
        Description = "Seeing stars. Dodge and block chance against incoming attacks are cut by {Percent} for {Turns}.",
        Short = "Dodge and block chance are cut by {Percent}.",
        StackType = "Refresh",
        Percent = 75,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(236, 214, 120)
    },
    Countering = {
        Icon = 85734423419106,
        Label = "Countering",
        Description = "Reading the enemy. The next {Stacks} attacks on this hero can\'t be dodged or blocked, deal {Percent} less damage and are answered with a counter. {Threat} threat until the counters run out. Ends at the start of their next turn.",
        StackType = "Refresh",
        Threat = 700,
        Percent = 75,
        DefaultLength = 1,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(230, 120, 70)
    },
    Runes = {
        Icon = 127178520979244,
        Label = "Runes",
        Description = "Carved with {Stacks} of {MaxStacks} binding runes. When the last rune is carved the circle closes and it is Bound.",
        StackType = "Stacking",
        MaxStacks = 3,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Debuff",
        Colour = Color3.fromRGB(128, 222, 255)
    },
    Bound = {
        Icon = 78168557371377,
        Label = "Bound",
        Description = "Held in a rune circle. Dodge and block chance against every attack are cut by {Percent} for {Turns}.",
        StackType = "Refresh",
        Percent = 50,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(150, 205, 255)
    },
    Runestones = {
        Icon = 127178520979244,
        Label = "Runestones",
        Description = "{Stacks} of 3 runestones lit. Each enemy hit you take lights one. When all three are lit, you gain a rune ward.",
        StackType = "Stacking",
        MaxStacks = 3,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(128, 222, 255)
    },
    Hardened = {
        Icon = 129170495453571,
        Label = "Hardened",
        Description = "{Stacks} of 5 Stone. Each cuts hit damage taken by 2%. Each hit you take adds one. Resets each fight.",
        StackType = "Stacking",
        MaxStacks = 5,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(176, 160, 138)
    },
    RageStones = {
        Icon = 127178520979244,
        Label = "Runestones",
        Description = "{Stacks} of 3 runestones lit. Each hit you land on an enemy lights one. When all three are lit, you gain Rune Rage.",
        StackType = "Stacking",
        MaxStacks = 3,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Effect",
        Colour = Color3.fromRGB(255, 90, 70)
    },
    RuneRage = {
        Icon = 78168557371377,
        Label = "Rune Rage",
        Description = "Your runes burn red. Deals {Percent} more damage for {Turns}.",
        Short = "Deals {Percent} more damage.",
        StackType = "Refresh",
        Percent = 10,
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Buff",
        Stealable = true,
        Colour = Color3.fromRGB(255, 80, 60)
    },
    HasteStones = {
        Icon = 127178520979244,
        Label = "Runestones",
        Description = "{Stacks} of 3 runestones lit. Each enemy attack you dodge lights one. When all three are lit, your next turn comes right away.",
        StackType = "Stacking",
        MaxStacks = 3,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Effect",
        Colour = Color3.fromRGB(80, 240, 130)
    },
    LightStones = {
        Icon = 127178520979244,
        Label = "Runestones",
        Description = "{Stacks} of 3 runestones lit. Each enemy hit on you or an ally lights one. When all three are lit, the party heals and is cleansed.",
        StackType = "Stacking",
        MaxStacks = 3,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Effect",
        Colour = Color3.fromRGB(255, 210, 80)
    },
    PrismStones = {
        Icon = 127178520979244,
        Label = "Runestones",
        Description = "{Stacks} of 4 runestones lit. Getting hit lights blue, landing a hit red, dodging green, and every second hit on an ally yellow.",
        StackType = "Stacking",
        MaxStacks = 4,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Effect",
        Colour = Color3.fromRGB(190, 210, 255)
    },
    BlueRune = {
        Icon = 127178520979244,
        Label = "Blue Rune",
        Description = "{Stacks} of your 4 runestones glow blue, lit by enemy hits on you. While one is lit you have +3% block chance. Blue payouts: Rune Ward, Stoneguard or Shelter.",
        StackType = "Stacking",
        MaxStacks = 4,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Effect",
        Colour = Color3.fromRGB(60, 160, 255)
    },
    RedRune = {
        Icon = 127178520979244,
        Label = "Red Rune",
        Description = "{Stacks} of your 4 runestones glow red, lit by your hits (once a turn). While one is lit you deal +3% damage. Red payouts: Rune Rage, Rune Bolt or Binding.",
        StackType = "Stacking",
        MaxStacks = 4,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Effect",
        Colour = Color3.fromRGB(255, 70, 50)
    },
    GreenRune = {
        Icon = 127178520979244,
        Label = "Green Rune",
        Description = "{Stacks} of your 4 runestones glow green, lit by attacks you dodge. While one is lit you have +3% dodge chance. Green payouts: Haste, Fleetfoot or Stall.",
        StackType = "Stacking",
        MaxStacks = 4,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Effect",
        Colour = Color3.fromRGB(60, 230, 110)
    },
    YellowRune = {
        Icon = 127178520979244,
        Label = "Yellow Rune",
        Description = "{Stacks} of your 4 runestones glow yellow, lit by every second enemy hit on an ally. While one is lit you get +3% healing. Yellow payouts: Radiance, Purify or Kinship.",
        StackType = "Stacking",
        MaxStacks = 4,
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Effect",
        Colour = Color3.fromRGB(255, 200, 40)
    },
    PrismGuard = {
        Icon = 127178520979244,
        Label = "Stoneguard",
        Description = "A blue rune guards you. {Percent} block chance for {Turns}.",
        StackType = "Refresh",
        Percent = 10,
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Buff",
        Stealable = true,
        Colour = Color3.fromRGB(60, 160, 255)
    },
    PrismRage = {
        Icon = 78168557371377,
        Label = "Rune Rage",
        Description = "A red rune burns. Deals {Percent} more damage for {Turns}.",
        StackType = "Refresh",
        Percent = 5,
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Buff",
        Stealable = true,
        Colour = Color3.fromRGB(255, 70, 50)
    },
    PrismFleet = {
        Icon = 127178520979244,
        Label = "Fleetfoot",
        Description = "A green rune quickens you. {Percent} dodge chance for {Turns}.",
        StackType = "Refresh",
        Percent = 5,
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Buff",
        Stealable = true,
        Colour = Color3.fromRGB(60, 230, 110)
    },
    RunesSpent = {
        Icon = 78168557371377,
        Label = "Runes Spent",
        Description = "Your runestones are resting. Hits start lighting them again in {Stacks} turns.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = true,
        Kind = "Effect",
        Colour = Color3.fromRGB(110, 140, 170)
    },
    Blessed = {
        Icon = 98061931578862,
        Label = "Blessed",
        Description = "A priest\'s blessing. Deals {Percent} more damage for {Turns}. Each extra Blessing on the same ally adds half as much again.",
        Short = "Deals {Percent} more damage. Extra Blessings add half as much each.",
        StackType = "Refresh",
        Percent = 20,
        Extra = 0.5,
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Buff",
        Stealable = true,
        Colour = Color3.fromRGB(255, 226, 150)
    },
    Haloed = {
        Icon = 84667024718512,
        Label = "Haloed",
        Description = "Ringed in a priest\'s light. The first hit it lands each turn also strikes for holy damage from the Priest, for {Turns}.",
        Short = "The first hit it lands each turn also strikes for holy damage.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Stealable = true,
        Colour = Color3.fromRGB(255, 236, 170)
    },
    Seared = {
        Icon = 121933914774948,
        Label = "Seared",
        Description = "Burned by holy light. Takes {Percent} more holy damage for {Turns}.",
        Short = "Takes {Percent} more holy damage.",
        StackType = "Refresh",
        Percent = 20,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(255, 176, 70)
    },
    Enthralled = {
        Icon = 88270055008721,
        Label = "Enthralled",
        Description = "In a vampire\'s thrall. Its attacks on the vampire that bit it deal {Percent} less until that vampire\'s next turn, and each one heals them.",
        Short = "Deals {Percent} less to the vampire that bit it, and heals them.",
        StackType = "Refresh",
        Percent = 25,
        DefaultLength = 1,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(196, 40, 72)
    },
    Condemned = {
        Icon = 116446666137743,
        Label = "Condemned",
        Description = "Bound in holy chains for {Turns}. Mercy chains: the first hit of each hero\'s action on it heals that hero. Wrath chains: at the start of its turn, it takes a share of the damage it took since its last turn.",
        Short = "Mercy: heroes who hit it heal. Wrath: it takes back a share of the damage dealt to it.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(250, 238, 190)
    },
    AspectMercy = {
        Icon = 84667024718512,
        Label = "Mercy",
        Description = "The Priest\'s gentle aspect. Holy damage the Priest casts also heals the most wounded ally for {Percent} of it. Smite and Wrath Condemn turn it to Wrath.",
        Short = "Holy damage you cast also heals the most wounded ally for {Percent} of it.",
        StackType = "Refresh",
        Percent = 15,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(232, 240, 255)
    },
    AspectWrath = {
        Icon = 121933914774948,
        Label = "Wrath",
        Description = "The Priest\'s fierce aspect. Heals the Priest casts also strike the enemy that last hit the healed ally for {Percent} of the heal, as holy damage. Mend, Bless and Mercy Condemn turn it to Mercy.",
        Short = "Heals you cast also strike the enemy that last hit that ally for {Percent} of the heal.",
        StackType = "Refresh",
        Percent = 25,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(255, 200, 80)
    },
    LingeringGrace = {
        Icon = 84667024718512,
        Label = "Lingering Grace",
        Description = "Healed at the start of each turn, with {Turns} left.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Stealable = true,
        Colour = Color3.fromRGB(170, 236, 150)
    },
    Marked = {
        Icon = 84954499178196,
        Label = "Marked",
        Description = "Hunted. Takes {Percent} more damage from whoever marked it for each Mark, and half that from everyone else, at {Stacks} of {MaxStacks}. The Marks fall off after {Turns} without a new one.",
        Short = "Takes {Percent} more damage per Mark from whoever marked it (half from everyone else), up to {MaxStacks}. Marks fade without a new one.",
        StackType = "Stacking",
        MaxStacks = 3,
        DefaultLength = 3,
        Percent = 5,
        AllyShare = 0.5,
        ShowStacks = true,
        Kind = "Debuff",
        Colour = Color3.fromRGB(236, 84, 70)
    },
    Evasive = {
        Icon = 107892081144494,
        Label = "Evasive",
        Description = "Light on the feet: {Dodge} more dodge chance until the next turn. Still counts toward the dodge cap.",
        Short = "{Dodge} more dodge chance until the next turn.",
        StackType = "Refresh",
        Dodge = 25,
        DefaultLength = 1,
        ShowStacks = false,
        Kind = "Buff",
        Stealable = true,
        Colour = Color3.fromRGB(170, 190, 220)
    },
    Snared = {
        Icon = 105916492142453,
        Label = "Bear Trap",
        Description = "A bear trap waits underfoot. It snaps shut at the start of this enemy\'s next turn.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(176, 140, 92)
    },
    Rage = {
        Label = "Rage",
        Description = "Fills as you lose health and land hits. Bloodthirst and Wrathfall spend it, and it empties when the fight ends.",
        Short = "Fills as you lose health and land hits. Bloodthirst and Wrathfall spend it. Enemies come for you as it rises, and it empties when the fight ends.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(196, 38, 50)
    },
    Exalted = {
        Icon = 98061931578862,
        Label = "Exalted",
        Description = "Risen on golden wings. Moves deal and heal {Percent} more, a pulse heals the party each turn, and {Threat} threat. Lasts {Turns}.",
        Short = "Moves deal and heal {Percent} more, a pulse heals the party each turn, and enemies come for you.",
        StackType = "Refresh",
        Percent = 30,
        Threat = 300,
        PulseBase = 3,
        PulsePerLevel = 0.25,
        DefaultLength = 4,
        ShowStacks = false,
        Kind = "Buff",
        EndsWithFight = true,
        Colour = Color3.fromRGB(255, 206, 110)
    },
    Bloodraged = {
        Icon = 73194926133847,
        Label = "Bloodraged",
        Description = "Deals 25% more damage for {Turns} and can\'t block. 30% of each hit taken becomes Blood Debt, paid back over the next 2 turns; landing hits pays it off. Rage from lost health doubles.",
        Short = "Deals 25% more damage and can\'t block. 30% of each hit taken becomes Blood Debt.",
        StackType = "Refresh",
        Dealt = 25,
        EnemyDealt = 30,
        EnemyTaken = 25,
        DefaultLength = 4,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(176, 22, 36)
    },
    WindingUp = {
        Icon = 125263069357255,
        Label = "Winding Up",
        Description = "Holding the greatsword high over a marked hero. Red Reckoning falls on his next turn, and only a block will soften it.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(214, 48, 48)
    },
    Faultline = {
        Icon = 139067740293865,
        Label = "Faultline",
        Description = "The ground under it is split. It erupts at the start of its next turn.",
        StackType = "Refresh",
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(150, 96, 70)
    },
    Moonmad = {
        Icon = 73375118505985,
        Label = "Moonmad",
        Description = "Driven wild by the full moon. Deals {Percent} more damage.",
        Percent = 30,
        StackType = "Refresh",
        DefaultLength = 99,
        Kind = "Buff",
        Colour = Color3.fromRGB(196, 72, 72)
    },
    Honeyed = {
        Icon = 125618044529366,
        Label = "Honeyed",
        Description = "Smeared in honey. Old Grizzle goes for this hero first, and his next hit on them heals him. {Turns} left.",
        Short = "Old Grizzle goes for this hero first, and his next hit on them heals him.",
        Threat = 500,
        StackType = "Refresh",
        DefaultLength = 4,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(240, 186, 80)
    },
    Brambled = {
        Icon = 102592977149433,
        Label = "Brambled",
        Description = "Thorns wrap the legs. {Percent} less dodge and block chance. Witchfire sets them alight. {Turns} left.",
        Short = "{Percent} less dodge and block chance. Witchfire sets them alight.",
        Percent = 15,
        StackType = "Refresh",
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(122, 156, 78)
    },
    Distracted = {
        Icon = 103881775020781,
        Label = "Distracted",
        Description = "A honking goose circles overhead. Attacks against it have {Percent} more crit chance. {Turns} left.",
        Short = "Attacks against it have {Percent} more crit chance.",
        StackType = "Refresh",
        DefaultLength = 2,
        Percent = 5,
        CritChanceAgainst = 5,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(250, 236, 196)
    },
    WellFed = {
        Icon = 126179590861846,
        Label = "Well Fed",
        Description = "Fed from the cornucopia. Deals {Percent} more damage and takes {Percent} less damage until the Gobblevin\'s next turn.",
        Short = "Deals {Percent} more damage and takes {Percent} less.",
        StackType = "Refresh",
        DefaultLength = 20,
        Percent = 5,
        ShowStacks = false,
        Kind = "Buff",
        Stealable = true,
        Colour = Color3.fromRGB(232, 168, 84)
    },
    Burning = {
        Icon = 115067475026509,
        Label = "Burning",
        Description = "On fire. Takes {Damage} damage at the start of each turn, {PerStack} for every stack, and takes {Percent} more damage from everything for every stack. Currently at {Stacks} of {MaxStacks} stacks with {Turns} left. Ignores block and dodge. Another burn adds a stack and refreshes the duration. An enemy at full stacks may spend its turn putting itself out; a boss shakes it off and still acts. Either way it can\'t catch fire again for 2 turns.",
        Short = "Damage at the start of each turn and {Percent} more damage taken, per stack, up to {MaxStacks}.",
        DamagePerStack = 0.75,
        ScalesWithAttacker = true,
        StackType = "Stacking",
        MaxStacks = 3,
        Percent = 5,
        SmotherChance = 60,
        DefaultLength = 3,
        ShowStacks = true,
        Kind = "Debuff",
        Colour = Color3.fromRGB(255, 132, 44)
    },
    Witchflame = {
        Icon = 115067475026509,
        Label = "Witchflame",
        Description = "Burning with witchfire. Takes {Damage} damage at the start of each turn. {Turns} left.",
        Short = "Takes damage at the start of each turn.",
        DamagePerStack = 1.5,
        ScalesWithAttacker = true,
        StackType = "Refresh",
        DefaultLength = 3,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(150, 220, 110)
    },
    Skittish = {
        Icon = 107892081144494,
        Label = "Skittish",
        Description = "Counts down each time it acts. When the count runs out it bolts, and its treasure goes with it.",
        StackType = "Refresh",
        ShowStacks = true,
        DefaultLength = 99,
        Kind = "Effect",
        Colour = Color3.fromRGB(232, 186, 84)
    },
    CatapultCrew = {
        Icon = 132028614500876,
        Label = "Catapult Crew",
        Description = "Works the catapult. Every second round one of the crew spends its turn firing a boulder at your back line. Kill the whole crew and it falls silent.",
        StackType = "Refresh",
        DefaultLength = 99,
        Kind = "Effect",
        Colour = Color3.fromRGB(196, 140, 90)
    },
    Covered = {
        Icon = 81268317769310,
        Label = "Covered",
        Description = "An ally is standing guard over this one until their next turn. Attacks aimed here strike the guard instead, though attacks that hit everyone and damage over time still land.",
        Short = "Attacks aimed here hit the guard instead. Attacks on everyone and damage over time still land.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(110, 170, 235)
    },
    Fleeing = {
        Icon = 107892081144494,
        Label = "Fleeing",
        Description = "Looking for a way out. The count drops each time it acts, and when it runs out it bolts on its next turn. Bring it down first.",
        StackType = "Refresh",
        ShowStacks = true,
        DefaultLength = 99,
        Kind = "Effect",
        Colour = Color3.fromRGB(232, 186, 84)
    },
    HoneyDrunk = {
        Icon = 103881775020781,
        Label = "Honey-Drunk",
        Description = "Swaying and stuffed with honey. Its attacks miss {Percent} of the time, but a hit that lands splashes onto a second hero.",
        StackType = "Refresh",
        Percent = 30,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Debuff",
        Colour = Color3.fromRGB(246, 196, 82)
    },
    Channeling = {
        Icon = 127178520979244,
        Label = "Channeling",
        Description = "Working a ritual, {Stacks} turns from done. Stun, freeze or daze it, or deal a quarter of its health before its next turn, and the ritual starts over.",
        StackType = "Refresh",
        ShowStacks = true,
        DefaultLength = 99,
        Kind = "Effect",
        Colour = Color3.fromRGB(150, 226, 120)
    },
    Witchburn = {
        Icon = 117474919123932,
        Label = "Witchburn",
        Description = "Green witch flame. Deals {Damage} damage at the start of each turn, {PerStack} for every stack, and each stack makes it take 5% more damage from the one who lit it (half that from anyone else). Currently at {Stacks} of {MaxStacks} stacks with {Turns} left. Ignores block and dodge. Its damage grows with the attacker\'s weapon damage and physical damage, and a little with their bonus critical chance and critical damage. A Devourer can devour the stacks to heal.",
        Short = "Damage at the start of each turn and 5% more damage taken from the one who lit it (half from others), more for each stack. Ignores block and dodge. A Devourer can devour it.",
        StackType = "Stacking",
        MaxStacks = 5,
        DamagePerStack = 2,
        Vulnerability = 5,
        AllyShare = 0.5,
        ScalesWithAttacker = true,
        DefaultLength = 3,
        ShowStacks = true,
        Kind = "Debuff",
        Colour = Color3.fromRGB(162, 232, 60)
    },
    Hexflame = {
        Icon = 94724037819292,
        Label = "Hexflame",
        Description = "Burning with your own witch flame. You gain a Witchburn stack each turn, up to 5. Your Witchburn adds one extra stack, enemies that hit you catch 2, and you deal 6% more damage for each stack on you. Ends when you Devour the Flame.",
        Short = "Burning yourself for power. Ends when you Devour the Flame.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        EndsWithFight = true,
        Threat = 200,
        Percent = 6,
        MaxSelf = 5,
        Retaliate = 2,
        LitCap = 7,
        Kind = "Buff",
        Colour = Color3.fromRGB(162, 232, 60)
    },
    EmberGuard = {
        Icon = 103237183977344,
        Label = "Witchfire Guard",
        Description = "Wrapped in witchfire. Takes {Percent} less damage, and heroes that hit her catch Witchburn. {Turns} left.",
        Short = "Takes less damage. Attackers catch Witchburn.",
        StackType = "Refresh",
        DefaultLength = 1,
        ShowStacks = false,
        Percent = 20,
        Stacks = 1,
        Kind = "Buff",
        Colour = Color3.fromRGB(162, 232, 60)
    },
    EmberLit = {
        Icon = 94724037819292,
        Label = "Hexflame",
        Description = "Burning in her own witch flame. She deals {Percent} more damage and every Witchburn she gives adds one more stack, but the fire burns her for {Burn} of her health each turn.",
        Short = "Hits harder and brands harder, but burns herself every turn.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        EndsWithFight = true,
        Percent = 30,
        Burn = "5%",
        BurnShare = 0.05,
        Kind = "Buff",
        Colour = Color3.fromRGB(162, 232, 60)
    },
    Kindled = {
        Icon = 103237183977344,
        Label = "Kindled",
        Description = "Wrapped in witchfire. Takes 15% less damage, and enemies that attack catch Witchburn. {Turns} left.",
        Short = "Takes less damage. Attackers catch Witchburn.",
        StackType = "Refresh",
        DefaultLength = 1,
        ShowStacks = false,
        Threat = 400,
        Percent = 15,
        Stacks = 1,
        Kind = "Buff",
        Colour = Color3.fromRGB(162, 232, 60)
    },
    WardenHeat = {
        Icon = 94724037819292,
        Label = "Heat",
        Description = "The fire in the Wicker Warden\'s chest, {Stacks} of {MaxStacks}. Grows every turn and whenever a Thrall falls. Flare and Smother spend all of it.",
        Short = "Fuel for Flare and Smother.",
        StackType = "Stacking",
        DefaultLength = 99,
        MaxStacks = 5,
        ShowStacks = true,
        EndsWithFight = true,
        Kind = "Buff",
        Colour = Color3.fromRGB(162, 232, 60)
    },
    WardenStoked = {
        Icon = 103237183977344,
        Label = "Stoked",
        Description = "Burning from the Wicker Warden\'s fire while beside him. Deals 25% more damage, and its hits add 1 Witchburn.",
        Short = "Deals more damage. Hits add Witchburn.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        EndsWithFight = true,
        Percent = 25,
        Kind = "Buff",
        Colour = Color3.fromRGB(162, 232, 60)
    },
    AspectAegis = {
        Icon = 89193047194551,
        Label = "Aegis",
        Description = "The Paladin\'s guarded stance. Takes {Percent} less damage and draws the enemy\'s eye: {Threat} threat.",
        Short = "Takes less damage. Draws attacks.",
        StackType = "Refresh",
        Percent = 10,
        Threat = 100,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(206, 224, 255)
    },
    AspectZeal = {
        Icon = 109458670121205,
        Label = "Zeal",
        Description = "The Paladin\'s fierce stance. Hits deal {Percent} more, but it takes 10% more damage.",
        Short = "Hits deal more. Takes more damage.",
        StackType = "Refresh",
        Percent = 20,
        Taken = 10,
        DefaultLength = 99,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(255, 186, 84)
    },
    Braced = {
        Icon = 83497310444760,
        Label = "Braced",
        Description = "Dug in. Takes {Percent} less damage until its next turn.",
        Short = "Takes less damage.",
        StackType = "Refresh",
        Percent = 15,
        DefaultLength = 1,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(214, 190, 140)
    },
    Consecration = {
        Icon = 77724071010489,
        Label = "Consecration",
        Description = "Holy ground. The Paladin\'s turns start by healing every ally in Aegis, or setting Holy Flame on every enemy in Zeal. {Turns} left.",
        Short = "Heals allies in Aegis, sets Holy Flame in Zeal.",
        StackType = "Refresh",
        DefaultLength = 3,
        ShowStacks = false,
        EndsWithFight = true,
        PulseBase = 3,
        PulsePerLevel = 0.4,
        Kind = "Buff",
        Colour = Color3.fromRGB(255, 226, 150)
    },
    Steeled = {
        Icon = 71859793464465,
        Label = "Steeled",
        Description = "A Paladin\'s oath. Takes {Percent} less damage. Counts down on the Paladin\'s turns: {Turns} left.",
        Short = "Takes less damage.",
        StackType = "Refresh",
        Percent = 15,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(190, 212, 246)
    },
    Anointed = {
        Icon = 74452525687046,
        Label = "Anointed",
        Description = "A Paladin\'s oath. Hits deal {Percent} more as holy damage, and the first hit each turn sets Holy Flame on the target. Counts down on the Paladin\'s turns: {Turns} left.",
        Short = "Hits deal extra holy damage and set Holy Flame.",
        StackType = "Refresh",
        Percent = 15,
        DefaultLength = 2,
        ShowStacks = false,
        Kind = "Buff",
        Colour = Color3.fromRGB(255, 206, 112)
    },
    Zealous = {
        Icon = 139799763124596,
        Label = "Zealous",
        Description = "The next hit deals {Percent} more as holy damage.",
        Short = "Next hit deals extra holy damage.",
        StackType = "Refresh",
        DefaultLength = 99,
        ShowStacks = false,
        EndsWithFight = true,
        Percent = 25,
        Kind = "Buff",
        Stealable = true,
        Colour = Color3.fromRGB(255, 186, 84)
    },
    Judgement = {
        Icon = 96498896510112,
        Label = "Gathered Judgement",
        Description = "Your next Final Judgement deals {Percent} more for each stack and spends them. {Stacks} of {MaxStacks}.",
        Short = "Next Final Judgement deals more.",
        StackType = "Stacking",
        MaxStacks = 3,
        DefaultLength = 99,
        ShowStacks = true,
        EndsWithFight = true,
        Percent = 15,
        Kind = "Buff",
        Colour = Color3.fromRGB(255, 214, 120)
    },
    HolyFlame = {
        Icon = 115067475026509,
        Label = "Holy Flame",
        Description = "Gold holy fire. Deals {Damage} holy damage at the start of each turn, {PerStack} for every stack. At {MaxStacks} stacks it also takes {Percent} more holy damage. {Stacks} of {MaxStacks} stacks, {Turns} left. Grows with the Paladin\'s holy damage.",
        Short = "Holy damage at the start of each turn, more for each stack.",
        StackType = "Stacking",
        MaxStacks = 5,
        DamagePerStack = 2,
        Percent = 15,
        DefaultLength = 2,
        ShowStacks = true,
        Kind = "Debuff",
        Colour = Color3.fromRGB(255, 206, 96)
    },
    Flow = {
        Label = "Flow",
        Description = "Builds with clean play: hits, dodges, blocks, kills and broken wind-ups. Drains when you miss, get hurt or repeat a move. Starts at 0 each fight.",
        Short = "Builds with hits, dodges, blocks and kills. Drains when you miss, get hurt or repeat a move.",
        StackType = "Refresh",
        Kind = "Rhythm",
        Keyword = true,
        Colour = Color3.fromRGB(122, 168, 236)
    },
    InFlow = {
        Label = "In Flow",
        Description = "Your Flow is at 50 or more.",
        Short = "Flow at 50 or more.",
        StackType = "Refresh",
        Kind = "Rhythm",
        Keyword = true,
        Colour = Color3.fromRGB(122, 168, 236)
    },
    Peak = {
        Label = "Peak",
        Description = "Your Flow reaches 100. Peak bonuses fire, then Flow empties.",
        Short = "Flow reaches 100. Peak bonuses fire, then Flow empties.",
        StackType = "Refresh",
        Kind = "Rhythm",
        Keyword = true,
        Colour = Color3.fromRGB(122, 168, 236)
    },
    Default = {
        Label = "?",
        Kind = "Effect",
        Description = "No description.",
        StackType = "Extend",
        ShowStacks = false,
        Colour = Color3.fromRGB(200, 200, 200)
    }
};

function u1.Get(p2) -- Line: 3255
    -- upvalues: u1 (copy)
    return u1[p2] or u1.Default;
end;

u1.Colours = {
    Damage = Color3.fromRGB(255, 90, 82),
    Mana = Color3.fromRGB(96, 165, 250),
    Heal = Color3.fromRGB(126, 217, 87),
    Value = Color3.fromRGB(250, 204, 21)
};

function u1.Highlight(p3, p4) -- Line: 3270
    if typeof(p4) == "Color3" then
        p4 = string.format("rgb(%d,%d,%d)", math.round(p4.R * 255), math.round(p4.G * 255), (math.round(p4.B * 255)));
    end;

    return "<font color=\"" .. (p4 or "rgb(255,90,82)") .. "\"><b>" .. p3 .. "</b></font>";
end;

function u1.Tag(p5) -- Line: 3279
    -- upvalues: u1 (copy)
    local v6 = u1.Get(p5);

    return u1.Highlight(v6.Label or p5, v6.Colour);
end;

function u1.FormatTemplate(p7, p8, p9) -- Line: 3290
    -- upvalues: u1 (copy)
    local u10 = p8 or {};
    local u11 = p9 or {};

    return string.gsub(p7, "{([^{}]+)}", function(p12) -- Line: 3294
        -- upvalues: u1 (ref), u10 (ref), u11 (ref)
        if string.sub(p12, 1, 1) == "@" then
            return u1.Tag((string.sub(p12, 2)));
        end;

        local string_match_ret, v13 = string.match(p12, "^(%w+):(%w+)$");
        local v14 = string_match_ret or p12;
        local v15 = u10[v14];

        if v15 == nil then
            return "{" .. p12 .. "}";
        end;

        local v16 = v13 or (u11[v14] or "Value");

        return u1.Highlight(tostring(v15), u1.Colours[v16] or u1.Colours.Value);
    end);
end;

local function Highlight(p17) -- Line: 3312
    -- upvalues: u1 (copy)
    return u1.Highlight(p17);
end;

local function Plural(p18, p19) -- Line: 3316
    return p18 .. " " .. p19 .. (p18 == 1 and "" or "s");
end;

function u1.FormatDescription(p20, p21) -- Line: 3322
    -- upvalues: u1 (copy), Highlight (copy)
    local u22 = u1.Get(p20);

    if not u22.Description then
        return "";
    end;

    local u23 = p21 or {};
    local v24 = u23.Stacks or 1;
    local v25 = u23.Length or (u22.DefaultLength or 0);
    local v26 = math.round((u22.DamagePerStack or 0) * (u23.Power or 1) * 10) / 10;
    local v27 = math.round(v24 * v26 * 10) / 10;
    local u28 = {
        Stacks = tostring(v24),
        MaxStacks = tostring(u23.MaxStacks or (u22.MaxStacks or "-")),
        PerStack = tostring(v26),
        Damage = tostring(v27)
    };
    local v29 = math.round(v27 * v25 * 10) / 10;
    u28.Remaining = tostring(v29);
    u28.Dodge = tostring(u22.Dodge or 0) .. "%";
    u28.Turns = v25 .. " " .. "turn" .. (v25 == 1 and "" or "s");
    u28.Length = tostring(v25);
    u28.Percent = tostring(u23.Percent or (u22.Percent or 0)) .. "%";
    u28.Block = tostring(u22.Block or 0);
    u28.Threat = ((u22.Threat or 0) > 0 and "+" or "") .. tostring(u22.Threat or 0);
    u28.HealthCut = string.format("%.1f%%", (u22.HealthPerTurn or 0) * v25 * 100);

    return string.gsub(u23.Template or u22.Description, "{(%w+)}", function(p30) -- Line: 3347
        -- upvalues: u28 (copy), u23 (ref), u22 (copy), Highlight (ref)
        local v31 = u28[p30];

        if v31 == nil then
            local v32 = u23[p30];

            if v32 == nil then
                v32 = u22[p30];
            end;

            if type(v32) == "number" then
                v31 = tostring(v32);
            end;
        end;

        if v31 == nil then
            return "{" .. p30 .. "}";
        end;

        return Highlight(v31);
    end);
end;

function u1.FormatShort(p33) -- Line: 3365
    -- upvalues: u1 (copy)
    local v34 = u1.Get(p33);

    return u1.FormatDescription(p33, {
        Template = v34.Short
    });
end;

return u1;