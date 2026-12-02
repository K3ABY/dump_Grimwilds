-- Decompiled with Potassium's decompiler.

return {
    WhelpPackSurge = {
        Reach = "Melee",
        Name = "The Pack Surges",
        Description = "Every Cairn Whelp still standing rushes in on the same turn and chops at a hero for {Damage} damage each.",
        Image = "rbxassetid://107900082671557",
        ManaCost = 0,
        Damage = 3
    },
    ThaneShieldWall = {
        Reach = "Self",
        Name = "Shield Wall",
        Description = "After his attack, raises his shield over the most hurt of the warband. Until his next turn it is {@ThaneShielded} and takes {Percent} less damage.",
        Image = "",
        ManaCost = 0,
        Cooldown = 2,
        SelfCast = true,
        Values = {
            Percent = "50%"
        }
    },
    HornblowerRallyHorn = {
        Reach = "Self",
        Name = "Rally Horn",
        Description = "Sounds the war horn. Every fighter of the warband is {@Rallied} for {Turns} turns, and the next {Count} to step into the ring arrive {@Rallied}.",
        Image = "rbxassetid://126090958675333",
        ManaCost = 20,
        Cooldown = 3,
        SelfCast = true,
        Values = {
            Turns = 2,
            Count = 2
        }
    },
    HuntsmanSpearJab = {
        Reach = "Melee",
        Name = "Spear Jab",
        Description = "Drives his spear into a hero for {Damage} damage.",
        Image = "rbxassetid://74604633123062",
        ManaCost = 0,
        Damage = 3.4
    },
    HuntsmanSnare = {
        Reach = "Ranged",
        Name = "Snare",
        Description = "Flings a wire snare at a hero\'s feet for {Damage} damage. They\'re {@Rooted} for {Turns} turns.",
        Image = "rbxassetid://139638258138220",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 1.6,
        Values = {
            Turns = 2
        }
    },
    HuntsmanHorn = {
        Reach = "Self",
        Name = "Hunting Horn",
        Description = "Blows his horn, and his wolf runs in to fight beside him. One wolf at a time.",
        Image = "rbxassetid://126090958675333",
        ManaCost = 20,
        Cooldown = 4,
        SelfCast = true
    },
    HuntsmanMarkPrey = {
        Reach = "Ranged",
        Name = "Mark the Prey",
        Description = "After his attack, marks a hero for his next throw.",
        Image = "rbxassetid://80177243108293",
        ManaCost = 0,
        Cooldown = 0
    },
    HuntsmanMarkedThrow = {
        Reach = "Ranged",
        Name = "Marked Throw",
        Description = "After an attack, marks a hero, then throws his spear at them on his next turn for {Damage} damage and reels it back on its wire. A hit of {Share} of his health, or a disable, throws him off.",
        Image = "rbxassetid://94950811558989",
        ManaCost = 0,
        Cooldown = 3,
        Damage = 6,
        Values = {
            Share = "25%"
        }
    },
    SorrelTalon = {
        Image = "rbxassetid://136514833389031",
        Reach = "Melee",
        Name = "Blighted Talon",
        Description = "A sick, clumsy talon: {Damage} damage and {@Poison} for {Turns} turn.",
        ManaCost = 0,
        Damage = 3.5,
        Values = {
            Turns = 1
        }
    },
    SorrelSweep = {
        Image = "rbxassetid://84672022681139",
        Reach = "Ranged",
        Name = "Withering Sweep",
        Description = "His drooping wing sheds rotten feathers over up to {Count} heroes: {Damage} damage and {@Weakness} for {Turns} turn. He never uses this against a lone hero.",
        Shape = "Party",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 1.4,
        Values = {
            Turns = 1,
            Count = 3
        }
    },
    SorrelSorrowcall = {
        Image = "rbxassetid://81219016592712",
        Reach = "Ranged",
        Name = "Sorrowcall",
        Description = "His cry builds. On his next turn it breaks over every hero for {Sorrow} damage, unless the party deals {Break} of his health first ({SoloBreak} against a lone hero).",
        ManaCost = 15,
        Cooldown = 4,
        Damage = 0,
        Values = {
            Sorrow = 2.5,
            Break = "20%",
            BreakShare = 20,
            SoloBreak = "10%",
            SoloShare = 10
        }
    },
    SorrelSorrowcry = {
        Reach = "Ranged",
        Name = "Sorrowcall",
        Description = "The cry he built: {Damage} damage to every hero.",
        Shape = "Party",
        ManaCost = 0,
        Damage = 2.5
    },
    SorrelLucid = {
        Reach = "Self",
        SelfCast = true,
        Name = "Lucid",
        Description = "He comes back to himself for a moment and helps: he wards the most hurt hero for {Ward} of their health.",
        ManaCost = 0,
        Values = {
            Ward = "15%",
            WardShare = 15
        }
    },
    SorrelTalonExtra = {
        Reach = "Melee",
        Name = "Blighted Talon",
        Description = "Against two or more heroes he strikes again at the end of his turn.",
        ManaCost = 0,
        Damage = 3.5
    },
    SableTalons = {
        Image = "rbxassetid://79509952555420",
        Reach = "Melee",
        Name = "Gilded Talons",
        Description = "Gold-shod talons: {Damage} damage and {@Bleed}.",
        ManaCost = 0,
        Damage = 8.6,
        Values = {
            Turns = 2
        }
    },
    SableTalonsExtra = {
        Reach = "Melee",
        Name = "Gilded Talons",
        Description = "Against two or more heroes he strikes again at the end of his turn.",
        ManaCost = 0,
        Damage = 8.6
    },
    SableStoop = {
        Image = "rbxassetid://74859034826730",
        Reach = "Self",
        Name = "Stoop",
        Description = "He climbs into the sky and marks a hero he is Reading. On his next turn he dives on them for {Dive} damage, {PerHoard} more per Hoard, unless the party deals {Break} of his health first ({SoloBreak} against a lone hero). While he\'s up, melee and ground moves deal {Airborne} damage. Clipped, he crashes, {@Vulnerable}, and doesn\'t dive.",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 0,
        Values = {
            Dive = 13.3,
            PerHoard = "10%",
            PerHoardShare = 10,
            Break = "20%",
            BreakShare = 20,
            SoloBreak = "10%",
            SoloShare = 10,
            Airborne = "50%",
            AirShare = 50
        }
    },
    SableDive = {
        Reach = "Melee",
        Name = "Stoop",
        Description = "The dive: {Damage} damage, {PerHoard} more per Hoard. Guarding halves it.",
        ManaCost = 0,
        Damage = 13.3,
        Values = {
            PerHoard = "10%",
            PerHoardShare = 10
        }
    },
    SableRot = {
        Image = "rbxassetid://102881207540072",
        Reach = "Ranged",
        Name = "Gilded Rot",
        Description = "Gives a hero a cursed coin: they deal {Bonus} more damage, but it rots them for {Tick1}, {Tick2} and {Tick3} damage on their next three turns, then bursts for {Damage} damage on every hero. The holder\'s next hit on Sable throws it back for {Return} more damage, and he loses a Hoard. He never uses this against a lone hero.",
        ManaCost = 15,
        Cooldown = 4,
        Damage = 6.7,
        Values = {
            Bonus = "25%",
            BonusShare = 25,
            Tick1 = 1.9,
            Tick2 = 2.9,
            Tick3 = 3.8,
            Return = "50%",
            ReturnShare = 50
        }
    },
    SableGale = {
        Image = "rbxassetid://88032392005057",
        Reach = "Ranged",
        Name = "Rime Gale",
        Description = "A frozen wingbeat over up to {Count} heroes: {Damage} damage and {@Chilled}. He never uses this against a lone hero.",
        Shape = "Party",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 3.4,
        Values = {
            Count = 3,
            Turns = 1
        }
    },
    SableMurder = {
        Image = "rbxassetid://95516492889554",
        Reach = "Self",
        SelfCast = true,
        Name = "The Murder",
        Description = "His opening move. Every {Every} rounds ({SoloEvery} against a lone hero) Murder Ravens come, {Count} at a time ({BigCount} against three or more heroes), never more than {Max} at once. Each steals a passing buff and flies it to him for a Hoard. Kill it first and the buff goes back.",
        ManaCost = 0,
        Values = {
            Every = 2,
            SoloEvery = 3,
            Count = 1,
            BigCount = 2,
            Max = 3
        }
    },
    SablePlan = {
        Reach = "Self",
        SelfCast = true,
        Name = "Three Moves Ahead",
        Description = "He lays out his next three moves and their targets, then plays them in order. Deal {Break} of his health before a step plays ({SoloBreak} against a lone hero), or clip a Stoop step, and it breaks: he\'s {@Rattled}. If all three play, he takes a free Gilded Talons on the weakest hero and a Hoard.",
        ManaCost = 0,
        Values = {
            Break = "20%",
            BreakShare = 20,
            SoloBreak = "10%",
            SoloShare = 10
        }
    },
    SableCalledIt = {
        Image = "rbxassetid://99701885069603",
        Reach = "Self",
        SelfCast = true,
        Name = "Called It",
        Description = "After his move, he calls what a hero will do next from their habit so far: attack, support, guard or item. If they do it, they take {Damage} damage and are {@Silenced}. If they do anything else, the call is wasted.",
        ManaCost = 0,
        Cooldown = 6,
        Damage = 11.4,
        Values = {}
    },
    MurderSnatch = {
        Image = "rbxassetid://82657696175507",
        Reach = "Melee",
        Name = "Snatch",
        Description = "Steals a passing buff from a hero to fly to Sable on its next turn. With nothing to take it drains {Mana} mana, or pecks for {Damage} damage; after two empty trips it flies home.",
        ManaCost = 0,
        Damage = 2.3,
        Values = {
            Mana = 10
        }
    },
    MurderDeliver = {
        Reach = "Self",
        SelfCast = true,
        Name = "Deliver",
        Description = "Flies the stolen buff to Sable: he gains a Hoard.",
        ManaCost = 0
    },
    StarvedRend = {
        Image = "rbxassetid://100926683975617",
        Reach = "Melee",
        Name = "Rend",
        Description = "Rakes its quarry for {Damage} damage. Against two heroes the claws catch the other for {Duo}; against three or more, a second hero for {Second}.",
        ManaCost = 0,
        Damage = 7.2,
        Values = {
            Duo = "40%",
            DuoShare = 40,
            Second = "80%",
            SecondShare = 80
        }
    },
    StarvedScreech = {
        Image = "rbxassetid://88761069573204",
        Reach = "Ranged",
        Name = "Screech",
        Description = "Screams across the Salle. Every hero takes {Damage} damage and is {@Terrified} for {Turns} turn. It never screams at a lone hero.",
        Shape = "Party",
        ManaCost = 20,
        Cooldown = 4,
        Damage = 2.4,
        Values = {
            Turns = 1
        }
    },
    StarvedMaul = {
        Image = "rbxassetid://81051570648163",
        Reach = "Melee",
        Name = "Maul",
        Description = "Locks onto its quarry. On its next turn it grabs and mauls them for {Maul} damage and leaves them {@Dazed}, unless the party deals {Break} of its health first ({SoloBreak} against a lone hero). A Guard stops the Daze.",
        ManaCost = 15,
        Cooldown = 4,
        Damage = 0,
        Values = {
            Maul = 14,
            Break = "20%",
            BreakShare = 20,
            SoloBreak = "10%",
            SoloShare = 10
        }
    },
    StarvedMaulGrab = {
        Reach = "Melee",
        Name = "Maul",
        Description = "The grab it locked on to: {Damage} damage and {@Dazed}, unless Guarded.",
        ManaCost = 0,
        Damage = 14,
        Values = {
            Turns = 1
        }
    },
    StarvedDevour = {
        Image = "rbxassetid://125488979312805",
        Reach = "Melee",
        Name = "Devour",
        Description = "Below {Below} health, it marks the weakest hero. On its next turn it devours them: they lose {Bite} of their health and it heals {Heal}, unless the party deals {Break} of its health first ({SoloBreak} against a lone hero).",
        ManaCost = 20,
        Cooldown = 4,
        Damage = 0,
        Values = {
            Below = "60%",
            BelowShare = 60,
            Bite = "85%",
            BiteShare = 85,
            Heal = "12%",
            HealShare = 12,
            Break = "22%",
            BreakShare = 22,
            SoloBreak = "12%",
            SoloShare = 12
        }
    },
    StarvedDevourBite = {
        Reach = "Melee",
        Name = "Devour",
        Description = "The bite it marked: the hero loses {Bite} of their health and it heals {Heal}.",
        ManaCost = 0,
        Damage = 0,
        Values = {
            Bite = "85%",
            BiteShare = 85,
            Heal = "12%",
            HealShare = 12
        }
    },
    StarvedBriarWall = {
        Image = "rbxassetid://79496156262365",
        Reach = "Ranged",
        Name = "Starving Mist",
        Description = "It slams the ground and a starving fog rolls over the party: every hero takes {Damage} damage and is {@Briared} until the round ends, so no healing reaches them. It never uses this against a lone hero.",
        Shape = "Party",
        ManaCost = 20,
        Cooldown = 5,
        Damage = 1.8,
        Values = {}
    },
    StarvedRavenousRake = {
        Image = "rbxassetid://138419728633190",
        Reach = "Melee",
        Name = "Ravenous",
        Description = "Against three or more heroes it rakes again at the end of its turn: {Damage} damage scaled by its Ravenous passive.",
        ManaCost = 0,
        Damage = 7.2,
        Values = {}
    },
    WellDragDown = {
        Reach = "Ranged",
        Name = "Down the Well",
        Description = "Lashes a hero with silk for {Damage} damage and drags them down the well. They can\'t act or be hit until an ally pulls the rope.",
        Image = "rbxassetid://123217526462492",
        ManaCost = 20,
        Cooldown = 4,
        Damage = 2,
        Values = {}
    },
    BladeThrow = {
        Reach = "Ranged",
        Name = "Knife Throw",
        Description = "Throws a knife for {Damage} damage. The blade behind the cart throws every turn.",
        Image = "",
        ManaCost = 0,
        Cooldown = 0,
        Damage = 4,
        Values = {}
    },
    HostFeast = {
        Reach = "Self",
        Name = "Feast",
        Description = "Eats a cap from the ring and heals {Heal:Heal} of its health.",
        Image = "",
        ManaCost = 0,
        Cooldown = 2,
        Values = {
            Heal = "30%",
            Percent = 30
        }
    },
    GoblinPickpocket = {
        Reach = "Melee",
        Name = "Pickpocket",
        Description = "Jabs a hero for {Damage} damage and lifts up to {Gold} gold from their purse into its sack.",
        Image = "",
        ManaCost = 10,
        Cooldown = 2,
        Damage = 2,
        Values = {
            Gold = 15
        }
    },
    GoblinJab = {
        Reach = "Melee",
        Name = "Jab",
        Description = "Pokes a hero with its spear for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 3.2
    },
    GoblinSkewer = {
        Reach = "Melee",
        Name = "Skewer",
        Description = "Drives the spear through a hero and into the hero beside them, {Damage} damage each.",
        Image = "",
        Shape = "Cleave",
        ManaCost = 15,
        Cooldown = 2,
        Damage = 2.6
    },
    GoblinBrace = {
        Reach = "Self",
        Name = "Brace",
        Description = "Plants its spear and takes {@Guard}, standing over a wounded goblin so attacks aimed at it hit the Warrior instead until its next turn.",
        Image = "",
        ManaCost = 15,
        Cooldown = 3,
        SelfCast = true
    },
    GoblinLoose = {
        Reach = "Ranged",
        Name = "Loose",
        Description = "Shoots a hero for {Damage} damage, preferring a wounded one.",
        Image = "",
        ManaCost = 0,
        Damage = 2.8
    },
    GoblinTakeAim = {
        Reach = "Ranged",
        Name = "Take Aim",
        Description = "Draws on one hero and holds it, {@Aiming}. On its next turn it fires Aimed Shot at them. Daze it to spoil the shot.",
        Image = "",
        ManaCost = 15,
        Cooldown = 4
    },
    GoblinAimedShot = {
        Reach = "Ranged",
        Name = "Aimed Shot",
        Description = "Lets fly at the hero it drew on for {Damage} damage. It can\'t be dodged; only a block softens it.",
        Image = "",
        ManaCost = 0,
        Damage = 5.5
    },
    GoblinVolley = {
        Reach = "Ranged",
        Name = "Volley",
        Description = "Lobs a fistful of arrows over a hero and the heroes beside them, {Damage} damage each.",
        Image = "",
        Shape = "Sweep",
        ManaCost = 20,
        Cooldown = 4,
        Damage = 1.6
    },
    GoblinSkullBolt = {
        Reach = "Ranged",
        Name = "Skull Bolt",
        Description = "Spits a bolt of ember from the skull\'s eyes for {Damage} magic damage.",
        Image = "",
        ManaCost = 0,
        Damage = 3
    },
    GoblinMend = {
        Reach = "Self",
        Name = "Mend",
        Description = "Mutters over the most wounded goblin below {Below} health and restores {Heal:Heal} of their health.",
        Image = "",
        ManaCost = 20,
        Cooldown = 2,
        SelfCast = true,
        Values = {
            Heal = "25%",
            Percent = 25,
            Below = "70%"
        }
    },
    GoblinRattle = {
        Reach = "Self",
        Name = "Rallying Rattle",
        Description = "Rattles the skull staff and leaves every goblin {@Rallied} for {Turns} turns.",
        Image = "",
        ManaCost = 25,
        Cooldown = 4,
        SelfCast = true,
        Values = {
            Turns = 2
        }
    },
    GoblinHack = {
        Reach = "Melee",
        Name = "Hack",
        Description = "A heavy chop for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 4.5
    },
    GoblinCleave = {
        Reach = "Melee",
        Name = "Cleave",
        Description = "Swings the greatsword through a hero and the heroes beside them, {Damage} damage each.",
        Image = "",
        Shape = "Sweep",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 2.8
    },
    GoblinBellow = {
        Reach = "Ranged",
        Name = "Bellow",
        Description = "Roars at the party and leaves every hero {@Weakness} for {Turns} turns.",
        Image = "",
        Shape = "Party",
        ManaCost = 20,
        Cooldown = 4,
        Values = {
            Turns = 2
        }
    },
    GoblinKingSmash = {
        Reach = "Melee",
        Name = "Scepter Smash",
        Description = "Brings the scepter down on a hero for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 4.5
    },
    GoblinKingBellyFlop = {
        Reach = "Melee",
        Name = "Belly Flop",
        Description = "Lands belly first on a hero and the heroes beside them, {Damage} damage each, leaving them {@Dazed} for {Turns} turns.",
        Image = "",
        Shape = "Sweep",
        ManaCost = 20,
        Cooldown = 3,
        Damage = 3,
        Values = {
            Turns = 2
        }
    },
    GoblinKingTax = {
        Reach = "Ranged",
        Name = "Royal Tax",
        Description = "Demands up to {Gold} gold from every hero. If he collects anything he is {@Rallied} for {Turns} turns. He gives it all back when he dies.",
        Image = "",
        Shape = "Party",
        ManaCost = 15,
        Cooldown = 4,
        Values = {
            Gold = 10,
            Turns = 2
        }
    },
    GoblinKingHorde = {
        Reach = "Self",
        Name = "Call the Horde",
        Description = "Bellows for his goblins and up to {Count} answer. Only {Uses} times a fight, and they carry no spoils.",
        Image = "",
        ManaCost = 30,
        Cooldown = 5,
        SelfCast = true,
        Values = {
            Count = 2,
            Uses = 2
        }
    },
    GoblinKingFeast = {
        Reach = "Self",
        Name = "Feast",
        Description = "Once a fight, below half health, he gorges and restores {Heal} of his health.",
        Image = "",
        ManaCost = 25,
        SelfCast = true,
        Values = {
            Heal = "20%",
            Percent = 20
        }
    },
    GoblinPurseSnatch = {
        Reach = "Ranged",
        Name = "Purse Snatch",
        Description = "Snatches {Share} of every hero\'s gold into his sack, at most {Max} each. Then he runs for it.",
        Image = "",
        Shape = "Party",
        ManaCost = 0,
        Values = {
            Share = "25%",
            Percent = 25,
            Min = 10,
            Max = 75
        }
    },
    GoblinCoinToss = {
        Reach = "Ranged",
        Name = "Coin Toss",
        Description = "Flings a fistful of coins at a hero for {Damage} damage. They scatter in the ferns, and his sack is {Gold} gold lighter.",
        Image = "",
        ManaCost = 10,
        Cooldown = 2,
        Damage = 3,
        Values = {
            Gold = 40
        }
    },
    GoblinSackSlam = {
        Reach = "Melee",
        Name = "Sack Slam",
        Description = "Spins and slams his fat sack into a hero for {Damage} damage, leaving them {@Dazed} for {Turns} turns.",
        Image = "",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 3.8,
        Values = {
            Turns = 2
        }
    },
    GoblinHireHelp = {
        Reach = "Self",
        Name = "Hire Help",
        Description = "Whistles and pays a goblin {Gold} gold from his sack to join the fight. Only {Uses} times a fight, and hired goblins carry no spoils.",
        Image = "",
        ManaCost = 15,
        Cooldown = 4,
        SelfCast = true,
        Values = {
            Gold = 60,
            Uses = 2
        }
    },
    CaptainLightFlare = {
        Reach = "Self",
        Name = "Light a Flare",
        Description = "Lights a flare. Next round it calls a raider, unless someone hits him first.",
        Image = "rbxassetid://109952040395360",
        ManaCost = 0,
        Cooldown = 3,
        SelfCast = true
    },
    BearStrike = {
        Reach = "Melee",
        Name = "Strike",
        Description = "Two heavy swipes, each for {Damage} damage. The second goes wide and catches a hero beside them for {Splash:Damage}.",
        Image = "",
        ManaCost = 10,
        Cooldown = 2,
        Damage = 3.25,
        Values = {
            Splash = 2
        }
    },
    BearBite = {
        Reach = "Melee",
        Name = "Bite",
        Description = "A lunging bite for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 3
    },
    BearRoar = {
        Reach = "Ranged",
        Name = "Roar",
        Shape = "Party",
        Description = "A bellow that leaves every hero {@Vulnerable} and {@Weakness} for {Turns} turns, then marks the hero who hit it hardest since its last turn. Strike goes for them next turn.",
        Image = "",
        ManaCost = 10,
        Cooldown = 3,
        Values = {
            Turns = 2
        }
    },
    GrizzleMaul = {
        Reach = "Melee",
        Name = "Maul",
        Description = "Lunges and clamps his jaws on a hero for {Damage} damage, shaking them for a stack of {@Bleed}. After his Wounded Fury he bites twice.",
        Image = "",
        ManaCost = 0,
        Damage = 4
    },
    GrizzleClawAndIron = {
        Reach = "Melee",
        Name = "Claw and Iron",
        Description = "Rakes a hero for {Damage} damage and a stack of {@Bleed}, then brings the bear trap on his paw down on them for {Iron:Damage} damage, leaving them {@Sundered} for {Turns} turns.",
        Image = "",
        ManaCost = 10,
        Damage = 3,
        Values = {
            Iron = 4,
            Turns = 2
        }
    },
    GrizzleRobTheHive = {
        Reach = "Self",
        Name = "Rob the Hive",
        Description = "After his attack, claws a hive down to eat. A hit for {Break} of his health, or Dazed, Frozen, Bound or Cocooned, makes him drop it.",
        Image = "rbxassetid://128651889722115",
        ManaCost = 0,
        Cooldown = 4,
        Values = {
            Break = "30%",
            BreakPercent = 30
        }
    },
    GrizzleGorge = {
        Reach = "Self",
        Name = "Gorge",
        Description = "At the start of his next turn he eats the hive he raided, healing {Heal} of his health and leaving every hero {@Honeyed} for {Turns} turns, then acts as normal.",
        Image = "rbxassetid://112561186443519",
        ManaCost = 0,
        Values = {
            Heal = "12%",
            Percent = 12,
            Turns = 3
        }
    },
    GrizzleHiveHurl = {
        Reach = "Ranged",
        Name = "Hive Hurl",
        Description = "Tears a broken hive loose and hurls it at a hero for {Damage} damage. The swarm stings the whole party with {@Poison} for {Turns} turns.",
        Image = "",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 3,
        Values = {
            Turns = 2
        }
    },
    GrizzleOldBellow = {
        Reach = "Ranged",
        Name = "Old Bellow",
        Shape = "Party",
        Description = "Rears onto his hind legs and roars, leaving every hero {@Vulnerable} and {@Weakness} for {Turns} turns.",
        Image = "",
        ManaCost = 10,
        Cooldown = 3,
        Values = {
            Turns = 2
        }
    },
    GrizzleWoundedFury = {
        Reach = "Ranged",
        Name = "Wounded Fury",
        FreeAction = true,
        Description = "Once badly hurt, he pounds the ground and roars himself into a {@Frenzy}, leaving every hero {@Vulnerable} for {Turns} turns. His Maul bites twice from then on.",
        Image = "",
        ManaCost = 0,
        Values = {
            Turns = 2
        }
    },
    MotherFangStrike = {
        Reach = "Melee",
        Name = "Fang Strike",
        Description = "Lunges and sinks both fangs into a hero for {Damage} damage, {Bonus} more against a hero with {@Poison}.",
        Image = "",
        ManaCost = 0,
        Damage = 4,
        Values = {
            Bonus = "50%",
            BonusPercent = 50
        }
    },
    MotherSilkSnare = {
        Reach = "Ranged",
        Name = "Silk Snare",
        Description = "Swings her abdomen round and flings a silk net at a hero for {Damage} damage, leaving them {@Webbed} for {Turns} turns.",
        Image = "",
        ManaCost = 10,
        Cooldown = 2,
        Damage = 2,
        Values = {
            Turns = 2
        }
    },
    MotherVenomSpray = {
        Reach = "Ranged",
        Name = "Venom Spray",
        Shape = "Party",
        Description = "Rears up and sprays venom over the party for {Damage} damage and {@Poison} for {Turns} turns on every hero. Heroes already carrying {@Poison} are also left {@Weakness} for {Turns} turns.",
        Image = "",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 1.5,
        Values = {
            Turns = 2
        }
    },
    MotherCocoon = {
        Reach = "Melee",
        Name = "Cocoon",
        Description = "Grabs a hero, {@Webbed} ones first, and wraps them in silk. A {@Cocooned} hero loses their next turn, and on her next turn she feeds on them for {Feed:Damage} damage and heals as much. Deal {Percent} of her max health before then and she drops them.",
        Image = "",
        ManaCost = 25,
        Cooldown = 4,
        Values = {
            Feed = 6,
            Percent = "15%",
            Share = 15
        }
    },
    MotherCocoonFeed = {
        Reach = "Melee",
        Name = "Feed",
        Description = "Sinks her fangs into the {@Cocooned} hero for {Damage} damage and heals as much.",
        Image = "",
        ManaCost = 0,
        Damage = 6
    },
    MotherClutchBurst = {
        Reach = "Self",
        Name = "Clutch Burst",
        FreeAction = true,
        Description = "Once badly hurt, she tears her egg sac open. Spiderlings join the fight, and any without room swarm a hero with {@Poison} for {Turns} turns. She flies into a {@Frenzy} of {Percent} more damage.",
        Image = "",
        ManaCost = 0,
        Values = {
            Count = 2,
            SoloCount = 1,
            Percent = 30,
            Turns = 2,
            Summon = "Spiderling"
        }
    },
    GoblinKingCrownToss = {
        Reach = "Self",
        Name = "Crown Toss",
        Description = "When he calls the horde, he throws his crown to one of them. The crowned goblin is {@Rallied}, takes {Shield} less damage while the horde stands with it, and he hides behind his throne until it falls or {Rounds} rounds pass.",
        Image = "rbxassetid://136767454260154",
        ManaCost = 20,
        Cooldown = 5,
        SelfCast = true,
        Values = {
            Rounds = 2,
            Shield = "30%"
        }
    },
    GoblinKingLastBanquet = {
        Reach = "Self",
        Name = "Last Banquet",
        Description = "After his Feast he sets out a banquet. At the start of his next turn he eats again for {Heal} more of his health and then acts, unless he\'s Dazed, Frozen, Bound or Cocooned first. Damage won\'t stop him.",
        Image = "rbxassetid://122950900687765",
        ManaCost = 25,
        SelfCast = true,
        Values = {
            Heal = "15%"
        }
    },
    GoblinKingBanquetFeast = {
        Reach = "Self",
        Name = "The Banquet",
        Description = "Eats the Last Banquet and restores {Heal} more of his health.",
        Image = "",
        ManaCost = 0,
        SelfCast = true,
        Values = {
            Heal = "15%",
            Percent = 15
        }
    },
    MonarchGraft = {
        Reach = "Ranged",
        Name = "Graft",
        Description = "After his move, grafts a root between the Monarch and the Colossus for {Rounds} rounds. While {@Grafted}, {Share} of every hit on one is passed to the other, and Mend the Grove heals both.",
        Image = "rbxassetid://104399360431872",
        ManaCost = 15,
        Cooldown = 5,
        Values = {
            Rounds = 2,
            Share = "50%",
            SharePercent = 50
        }
    },
    WickerThreadTheNeedle = {
        Reach = "Ranged",
        Name = "Thread the Needle",
        Description = "Her Weave also stitches the woven hero to a second hero. While they\'re {@Stitched}, a hit on one deals {Share} of it again to the other, until an effigy breaks or a Name Ribbon burns. Alone, she stitches you to her nearest Hedge-Mage instead, and hits on the mage hurt you.",
        Image = "rbxassetid://120916764649550",
        ManaCost = 20,
        Cooldown = 4,
        Values = {
            Share = "40%",
            SharePercent = 40
        }
    },
    BridgeTrollNetCast = {
        Reach = "Ranged",
        Name = "Net Cast",
        Description = "His Shakedown throws the coin net over the hero too. A {@Netted} hero can\'t Guard for {Turns} turns, and he heals {Heal} at the start of each of his turns while it holds. The hero tears free by hitting him with a move.",
        Image = "rbxassetid://130523957707658",
        ManaCost = 15,
        Cooldown = 3,
        Values = {
            Hit = 1.5,
            Turns = 2,
            Heal = "4%",
            HealPercent = 4
        }
    },
    MotherEggSac = {
        Reach = "Self",
        Name = "Egg Sac",
        Description = "After her attack, lays a glowing egg sac at the back. Unless it\'s destroyed, it hatches {Count} Spiderlings in {Rounds} rounds ({SoloCount} solo).",
        Image = "rbxassetid://98390475558232",
        ManaCost = 15,
        Cooldown = 5,
        Values = {
            Rounds = 2,
            Count = 2,
            SoloCount = 1,
            Turns = 2,
            Summon = "Spiderling"
        }
    },
    MotherDrink = {
        Reach = "Self",
        Name = "Drink",
        Description = "After her attack, fixes on a {@Webbed} hero to drink from them. A hit for {Break} of her health, Dazed, Frozen, Bound or Cocooned, or the hero losing {@Webbed} spoils it, and she attacks as normal instead.",
        Image = "rbxassetid://114415946824959",
        ManaCost = 0,
        Cooldown = 4,
        Values = {
            Break = "30%",
            BreakPercent = 30
        }
    },
    MotherDrinkDeep = {
        Reach = "Melee",
        Name = "Drink Deep",
        Description = "Drains the marked hero for {Damage} damage that can\'t be dodged or blocked and heals as much.",
        Image = "rbxassetid://133319096369042",
        ManaCost = 0,
        Damage = 6
    },
    RavenPeck = {
        Reach = "Melee",
        Name = "Peck",
        Description = "Hops in and drives its beak into a hero for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 3
    },
    RavenEyeRake = {
        Reach = "Melee",
        Name = "Eye Rake",
        Description = "Leaps at a hero\'s face and rakes it with its talons for {Damage} damage, leaving them {@Blinded} for {Turns} turns. A blinded hero\'s attacks miss {Percent} of the time.",
        Image = "",
        ManaCost = 10,
        Cooldown = 3,
        Damage = 2.5,
        Values = {
            Turns = 2,
            Percent = "25%",
            MissPercent = 25
        }
    },
    RavenGale = {
        Reach = "Ranged",
        Name = "Wing Gale",
        Description = "Rises up and beats its wings three times, battering the whole party for {Damage} damage and blowing away their {@Guard} and {@Stealth}.",
        Image = "",
        ManaCost = 15,
        Cooldown = 4,
        Damage = 1.5
    },
    SilvereyeRiddle = {
        Reach = "Self",
        Name = "Riddle Me This",
        Description = "Asks the party a riddle and calls {Sisters} sisters, each holding an answer. Strike the right sister and she\'s {@Staggered}. Strike a wrong one, or leave it unanswered until her next turn, and every hero is {@Blinded} for {Turns} turns. Answer {Answers} and she yields.",
        Image = "",
        ManaCost = 0,
        SelfCast = true,
        Values = {
            Sisters = 3,
            Turns = 2,
            Answers = 3,
            Every = 3
        }
    },
    PuffcapPuff = {
        Reach = "Ranged",
        Name = "Spore Puff",
        Description = "Coughs a cloud of spores at a hero for {Damage} damage, leaving {@Poison} for {Turns} turns.",
        Image = "",
        ManaCost = 0,
        Damage = 2,
        Values = {
            Turns = 2
        }
    },
    PuffcapMend = {
        Reach = "Self",
        Name = "Spore Mend",
        Description = "Breathes healing spores into a wounded ally below {Below} health, restoring {Heal:Heal} of their health.",
        Image = "",
        ManaCost = 15,
        Cooldown = 2,
        Values = {
            Heal = "25%",
            Percent = 25,
            Below = "70%"
        }
    },
    SnapperSnap = {
        Reach = "Melee",
        Name = "Snap",
        Description = "Shoots its hooked beak out at a hero for {Damage} damage, with a {Chance} chance to leave a stack of {@Bleed}.",
        Image = "",
        ManaCost = 0,
        Damage = 3.5,
        Values = {
            Chance = "35%",
            BleedChance = 35
        }
    },
    SnapperShellUp = {
        Reach = "Self",
        Name = "Shell Up",
        Description = "Pulls into its mossy shell, taking {Percent} less damage until its next turn.",
        Image = "",
        ManaCost = 10,
        Cooldown = 3,
        Values = {
            Percent = "60%",
            Reduction = 60
        }
    },
    SnapperShelter = {
        Reach = "Self",
        Name = "Shelter",
        Description = "Stamps the ground and puts its shell between the heroes and an ally. For {Turns} turns, attacks aimed at that ally strike the Snapper instead. Attacks that hit every enemy, and damage over time, still reach them.",
        Image = "",
        ManaCost = 15,
        Cooldown = 3,
        Values = {
            Turns = 2
        }
    },
    RockmiteSnip = {
        Reach = "Melee",
        Name = "Snip",
        Description = "Scuttles in and snips at a hero\'s ankles with its rock-edged mandibles for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 2.5
    },
    RootmawMaw = {
        Reach = "Melee",
        Name = "Maw",
        Description = "Lumbers in and clamps his huge jaws on a hero for {Damage} damage, tearing open a stack of {@Bleed}.",
        Image = "",
        ManaCost = 0,
        Damage = 6
    },
    RootmawCaveIn = {
        Reach = "Ranged",
        Name = "Cave-In",
        Description = "Rears up and slams the cave floor. Rock rains from the ceiling onto every hero for {Damage} damage. Guarding halves it.",
        Image = "",
        ManaCost = 20,
        Cooldown = 4,
        Damage = 3.5
    },
    RootmawBurrow = {
        Reach = "Ground",
        Name = "Burrow",
        Description = "Digs under the cave floor, where nothing can reach him, and follows a hero\'s footsteps, leaving them with {@Tremors}. On his next turn he erupts under them for {Erupt:Damage} damage that can\'t be dodged or blocked, leaving them {@Dazed} for {Turns} turns.",
        Image = "",
        ManaCost = 15,
        Cooldown = 5,
        Values = {
            Erupt = 9,
            Turns = 2
        }
    },
    RootmawErupt = {
        Reach = "Melee",
        Name = "Erupt",
        Description = "Bursts up out of the ground under the hero he was hunting for {Damage} damage that can\'t be dodged or blocked, leaving them {@Dazed} for {Turns} turns.",
        Image = "",
        ManaCost = 0,
        Damage = 9,
        Values = {
            Turns = 2
        }
    },
    RootmawGorge = {
        Reach = "Self",
        Name = "Gorge",
        Description = "Tears ore out of the cave floor and swallows it. One plate torn from his Ore Hide grows back with full armor. He can only do this {Uses} times a fight.",
        Image = "",
        ManaCost = 15,
        Cooldown = 5,
        Values = {
            Uses = 2
        }
    },
    RootmawCallBrood = {
        Reach = "Self",
        Name = "Call the Brood",
        Description = "Stamps and screeches into the rock. Up to {Count} Rockmites dig up out of the cave floor to join the fight.",
        Image = "",
        ManaCost = 20,
        Cooldown = 6,
        Values = {
            Count = 2,
            Summon = "Rockmite"
        }
    },
    RootmawLightsOut = {
        Reach = "Self",
        Name = "Lights Out",
        FreeAction = true,
        Description = "Once badly hurt, he smashes the lantern on his flank and the cave goes dark. He flies into a {@Frenzy} of {Percent} more damage, and from then on he acts first each round and Burrow comes back a turn sooner.",
        Image = "",
        ManaCost = 0,
        Values = {
            Percent = "25%",
            FrenzyPercent = 25
        }
    },
    DireWolfBite = {
        Reach = "Melee",
        Name = "Savage Bite",
        Description = "Lunges and bites a hero for {Damage} damage, {Bonus} more against a hero with {@Bleed}. Once Unchained, the bite leaves a stack of {@Bleed}.",
        Image = "",
        ManaCost = 0,
        Damage = 4,
        Values = {
            Bonus = "40%",
            BonusPercent = 40
        }
    },
    DireWolfHamstring = {
        Reach = "Melee",
        Name = "Hamstring",
        Description = "Darts in low and tears at a hero\'s legs for {Damage} damage and a stack of {@Bleed}, leaving them {@Rooted} for {Turns} turns.",
        Image = "",
        ManaCost = 10,
        Cooldown = 2,
        Damage = 3,
        Values = {
            Turns = 3
        }
    },
    DireWolfEclipse = {
        Reach = "Self",
        Name = "Eclipse",
        Description = "After its attack, the moon goes dark. It sinks into the shadows and marks a hero, and can\'t be targeted while its pack still stands. From the Dark follows next turn.",
        Image = "rbxassetid://106368304215421",
        ManaCost = 0,
        Cooldown = 4
    },
    DireWolfFromTheDark = {
        Reach = "Melee",
        Name = "From the Dark",
        Description = "Leaps out of the shadows in a Rending Pounce on the marked hero that can\'t be dodged: {Damage} damage, {Bonus} more if they are {@Rooted} and {Pack} more for every other wolf still standing. They are left {@Vulnerable} for {Turns} turns.",
        Image = "rbxassetid://85658236728077",
        ManaCost = 0,
        Damage = 7,
        Values = {
            Pack = "15%",
            PackPercent = 15,
            Turns = 2,
            Bonus = "50%",
            BonusPercent = 50
        }
    },
    DireWolfPounce = {
        Reach = "Melee",
        Name = "Rending Pounce",
        Description = "Leaps from where it stands onto a hero, {@Rooted} ones first, and savages them for {Damage} damage, {Bonus} more if they are {@Rooted}. They are left {@Vulnerable} for {Turns} turns.",
        Image = "",
        ManaCost = 25,
        Cooldown = 4,
        Damage = 7,
        Values = {
            Turns = 2,
            Bonus = "50%",
            BonusPercent = 50
        }
    },
    DireWolfHowl = {
        Reach = "Self",
        Name = "Howl of the Pack",
        Description = "Sits back and howls, leaving every wolf {@Rallied} for {Turns} turns. If there is room, a Wolf answers the call.",
        Image = "",
        ManaCost = 15,
        Cooldown = 4,
        Values = {
            Turns = 3,
            MaxSummons = 2,
            Summon = "Wolf"
        }
    },
    DireWolfUnchained = {
        Reach = "Self",
        Name = "Unchained",
        FreeAction = true,
        Description = "Once badly hurt, it rears and thrashes until the broken collar snaps off, flying into a {@Frenzy} of {Percent} more damage for the rest of the fight. Its Savage Bite causes {@Bleed} from then on.",
        Image = "",
        ManaCost = 0,
        Values = {
            Percent = 30
        }
    },
    BridgeTrollSmash = {
        Reach = "Melee",
        Name = "Mooring Post",
        Description = "Brings its mooring post down on a hero for {Damage} damage, {Bonus} more if they are {@Dazed}.",
        Image = "",
        ManaCost = 0,
        Damage = 5,
        Values = {
            Bonus = "40%",
            BonusPercent = 40
        }
    },
    BridgeTrollBoulder = {
        Reach = "Ranged",
        Name = "Hurl Boulder",
        Description = "Claws a stone out of the riverbank and throws it at a hero for {Damage} damage, leaving them {@Sundered} for {Turns} turns. It bursts on impact, and the heroes beside them take {Splash:Damage}.",
        Image = "",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 4.5,
        Values = {
            Turns = 2,
            Splash = 1.5
        }
    },
    BridgeTrollShakedown = {
        Reach = "Melee",
        Name = "Shakedown",
        Description = "Grabs a hero and shakes them for {Damage} damage until up to {Gold} gold falls into its net. The troll drops everything it took when it dies.",
        Image = "",
        ManaCost = 10,
        Cooldown = 3,
        Damage = 3,
        Values = {
            Gold = 25
        }
    },
    BridgeTrollBreaker = {
        Reach = "Ground",
        Name = "Bridge Breaker",
        Description = "Leaps and slams the post down with both hands, dealing {Damage} damage to every hero and leaving them {@Dazed} for {Turns} turns. Guarding halves it.",
        Image = "",
        ManaCost = 35,
        Cooldown = 4,
        Shape = "Party",
        Damage = 4,
        Values = {
            Turns = 2
        }
    },
    BridgeTrollTollDue = {
        Reach = "Self",
        Name = "Toll Due",
        Description = "Thumps its post and demands the toll. Every second round it marks a hero who owes it. If they don\'t hit the troll first, it takes up to {Gold} gold and heals {Percent} of its health. A hero with an empty purse takes {Damage} damage instead.",
        Image = "",
        ManaCost = 0,
        SelfCast = true,
        Domain = "Toll",
        Damage = 2,
        Values = {
            Gold = 15,
            Percent = "5%"
        }
    },
    BridgeTrollHide = {
        Reach = "Self",
        Name = "Troll Hide",
        Description = "Regenerates {Percent} of its health at the start of each of its turns. A hero\'s {@Bleed} keeps the wounds open and stops it.",
        Image = "",
        ManaCost = 0,
        Values = {
            Percent = "6%",
            RegenPercent = 6
        }
    },
    Feint = {
        Reach = "Melee",
        Name = "Feint",
        Description = "Fakes a lunge to draw a hero\'s guard, then cuts in for {Damage} damage and leaves them {@Vulnerable} for {Turns} turns.",
        Image = "",
        ManaCost = 20,
        Damage = 3,
        Values = {
            Turns = 2
        }
    },
    SpiderSwipe = {
        Reach = "Melee",
        Name = "Swipe",
        Description = "Rears up and brings both front legs down for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 3
    },
    SpiderBite = {
        Reach = "Melee",
        Name = "Bite",
        Description = "A venomous bite for {Damage} damage that applies {@Poison} for {Turns} turns, twice as long on a {@Webbed} hero.",
        Image = "",
        ManaCost = 10,
        Damage = 4,
        Values = {
            Turns = 3
        }
    },
    WolfSwipe = {
        Reach = "Melee",
        Name = "Swipe",
        Description = "A clawing swipe for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 3
    },
    WolfBite = {
        Reach = "Melee",
        Name = "Bite",
        Description = "A savage bite for {Damage} damage.",
        Image = "",
        ManaCost = 10,
        Damage = 4
    },
    StagGore = {
        Reach = "Melee",
        Name = "Gore",
        Description = "A lowered-antler lunge for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 3.5
    },
    StagCharge = {
        Reach = "Melee",
        Name = "Hollow Charge",
        Description = "After lowering its antlers at a hero, it charges them for {Damage} damage, leaving the target {@Vulnerable} for {Turns} turns. The charge clips a hero beside them for {Splash:Damage}.",
        Image = "",
        ManaCost = 0,
        Cooldown = 3,
        Damage = 5,
        Values = {
            Turns = 2,
            Splash = 2
        }
    },
    StagBellow = {
        Reach = "Ranged",
        Name = "Blight Bellow",
        Shape = "Party",
        Description = "A rearing bellow that bursts rot spores over the party, giving every hero {Stacks} stacks of {@Rot} for {Turns} turns.",
        Image = "",
        ManaCost = 15,
        Cooldown = 4,
        Values = {
            Turns = 3,
            Stacks = 2
        }
    },
    StagLowerAntlers = {
        Reach = "Melee",
        Name = "Lower Antlers",
        Description = "After its attack, lowers its antlers at a hero and scrapes the ground. Hollow Charge hits them next turn. Dazed, Frozen, Bound or Cocooned stops it and leaves it {@Staggered}.",
        Image = "",
        ManaCost = 0,
        Cooldown = 0
    },
    WolfHowl = {
        Reach = "Ranged",
        Name = "Howl",
        Description = "After its attack, howls and marks a hero. Until its next turn the whole pack goes for them, then it bites. Any hit on the howler cuts the howl short.",
        Image = "",
        ManaCost = 0,
        Cooldown = 3
    },
    DuelistEnGarde = {
        Reach = "Self",
        Name = "En Garde",
        Description = "After its attack, raises its blade. Until its next turn, the first melee attack on it is parried and answered with a cut for {Damage} damage that leaves the attacker {@Vulnerable} for {Turns} turn. Ranged and magic attacks get through.",
        Image = "",
        ManaCost = 0,
        Cooldown = 3,
        SelfCast = true,
        Damage = 2.5,
        Values = {
            Turns = 1
        }
    },
    GoblinBigSwing = {
        Image = "",
        Reach = "Melee",
        Name = "Big Swing",
        Description = "The top goblin takes one wild two-handed chop at a hero for {Damage} damage.",
        ManaCost = 0,
        Damage = 3.75,
        Values = {}
    },
    GoblinTimberWindup = {
        Image = "",
        Reach = "Self",
        Name = "Timber!",
        SelfCast = true,
        Description = "After its attack, the top goblin leans way back with the sword over its head. Timber! falls on that hero next turn.",
        ManaCost = 0,
        Cooldown = 4,
        Values = {}
    },
    GoblinTimber = {
        Image = "",
        Reach = "Melee",
        Name = "Timber!",
        Description = "After an attack, the top goblin leans way back with the sword over its head, then the whole stack topples into a falling chop on its next turn for {Damage} damage. A hit for 30% of its health, or Dazed, Frozen, Bound or Cocooned, breaks it.",
        ManaCost = 0,
        Damage = 9,
        Values = {}
    },
    GoblinHoldStill = {
        Image = "",
        Reach = "Melee",
        Name = "Hold Still!",
        Description = "The bottom goblin grabs a hero\'s leg, leaving them {@Rooted} for {Turns} turn, while the top goblin puts his sword away and punches them {Hits} times for {Damage} damage each.",
        ManaCost = 20,
        Cooldown = 3,
        Damage = 0.4,
        Values = {
            Hits = 5,
            Turns = 1
        }
    },
    GoblinSurprise = {
        Image = "",
        Reach = "Melee",
        Name = "Surprise!",
        Description = "When its disguise is broken, the top goblin chops the hero who broke it for {Damage} damage, without using a turn.",
        ManaCost = 0,
        Damage = 2.5,
        Values = {}
    },
    GoblinAnkleStab = {
        Image = "",
        Reach = "Melee",
        Name = "Ankle Stab",
        Description = "The last goblin stabs a hero in the ankle for {Damage} damage.",
        ManaCost = 0,
        Damage = 2.5,
        Values = {}
    },
    ShamanThrowPotion = {
        Image = "",
        Reach = "Ranged",
        Name = "Throw Potion",
        Description = "Lobs a random bottle from his bag at a hero for {Damage} damage. It splashes them {@Poison} for {Poison} turns, {@Blinded} for {Blind} turn or {@Weakness} for {Weak} turns.",
        ManaCost = 0,
        Damage = 1.5,
        Values = {
            Poison = 2,
            Blind = 1,
            Weak = 2
        }
    },
    ShamanSwigIt = {
        Image = "",
        Reach = "Self",
        Name = "Swig It",
        SelfCast = true,
        Description = "Throws a red healing potion to the most hurt goblin below {Below} health, restoring {Heal:Heal} of their health.",
        ManaCost = 20,
        Cooldown = 2,
        Values = {
            Heal = "25%",
            Percent = 25,
            Below = "70%"
        }
    },
    ShamanMumboJumbo = {
        Image = "",
        Reach = "Self",
        Name = "Mumbo Jumbo",
        SelfCast = true,
        Description = "Waves the ladle and chants nonsense. Nothing magic happens, but the other goblins believe it and are {@Rallied} for {Turns} turns. With no other goblin about, he just looks silly.",
        ManaCost = 25,
        Cooldown = 4,
        Values = {
            Turns = 2
        }
    },
    ShamanTasteTest = {
        Image = "",
        Reach = "Self",
        Name = "Taste Test",
        SelfCast = true,
        Description = "Drinks a random bottle himself. Usually it\'s a good one and he heals {Heal:Heal} or turns {@Evasive}, but one time in three it\'s the wrong one and he is {@Poison} for {Poison} turns.",
        ManaCost = 0,
        Cooldown = 3,
        Values = {
            Heal = "30%",
            Percent = 30,
            Poison = 2,
            Bad = 0.34
        }
    },
    GrubLogSweep = {
        Image = "",
        Reach = "Melee",
        Name = "Log Sweep",
        Description = "Drags his log round in a wide sideways swing: {Damage} damage to a hero and {Splash:Damage} to the heroes beside them.",
        ManaCost = 0,
        Damage = 3,
        Values = {
            Splash = 1.5
        }
    },
    GrubGoblinToss = {
        Image = "",
        Reach = "Ranged",
        Name = "Goblin Toss",
        Description = "Grabs another goblin and throws it at a hero for {Damage} damage. It lands beside them and gets a free attack. With no goblin to grab, he throws a rock for {Rock:Damage} instead.",
        ManaCost = 0,
        Cooldown = 3,
        Damage = 3,
        Values = {
            Rock = 2.5
        }
    },
    GrubBigSquishWindup = {
        Image = "",
        Reach = "Self",
        Name = "Big Squish",
        SelfCast = true,
        Description = "Points out a hero and crouches, ready to jump. Big Squish lands on that hero next turn.",
        ManaCost = 0,
        Cooldown = 4,
        Values = {}
    },
    GrubBigSquish = {
        Image = "",
        Reach = "Melee",
        Name = "Big Squish",
        Description = "Points out a hero, then on his next turn jumps and sits on them for {Damage} damage, leaving them {@Dazed} for {Turns} turn. A hit for 30% of his health, or Dazed, Frozen, Bound or Cocooned, breaks it.",
        ManaCost = 0,
        Damage = 9,
        Values = {
            Turns = 1
        }
    },
    GrubSnackBreak = {
        Image = "",
        Reach = "Self",
        Name = "Snack Break",
        SelfCast = true,
        Description = "Gnaws the bone from his pouch, healing {Heal:Heal} of his health. His next attack deals {Bonus} more damage.",
        ManaCost = 0,
        Cooldown = 3,
        Values = {
            Heal = "20%",
            Percent = 20,
            Bonus = "30%",
            Mult = 1.3
        }
    },
    GrubBoarCharge = {
        Image = "",
        Reach = "Melee",
        Name = "Boar Charge",
        Description = "Lowers the boar skull and charges a hero, goring them for {Damage} damage and leaving them {@Bleed} for {Turns} turns.",
        ManaCost = 0,
        Cooldown = 2,
        Damage = 5,
        Values = {
            Turns = 2
        }
    },
    DartGobDart = {
        Image = "",
        Reach = "Ranged",
        Name = "Dart",
        Description = "Puffs a dirty dart at a hero for {Damage} damage and {Poison} {@Poison}.",
        ManaCost = 0,
        Damage = 1.5,
        Values = {
            Poison = 2
        }
    },
    DartGobPincushion = {
        Image = "",
        Reach = "Ranged",
        Name = "Pincushion",
        Description = "Three quick puffs, each at a random hero: {Damage} damage and {Poison} {@Poison} per dart.",
        ManaCost = 15,
        Cooldown = 2,
        Damage = 1,
        Values = {
            Darts = 3,
            Poison = 1
        }
    },
    DartGobSleepy = {
        Image = "",
        Reach = "Ranged",
        Name = "Sleepy Dart",
        Description = "A slow, floaty dart for {Damage} damage that leaves a hero groggy: {@Weakness} for {Turns} turns.",
        ManaCost = 20,
        Cooldown = 3,
        Damage = 1,
        Values = {
            Turns = 2
        }
    },
    DartGobBigPuffWindup = {
        Image = "",
        Reach = "Self",
        Name = "Big Puff",
        SelfCast = true,
        Description = "Takes a huge breath and holds it, aiming at a hero. Big Puff hits that hero next turn.",
        ManaCost = 0,
        Cooldown = 4,
        Values = {}
    },
    DartGobBigPuff = {
        Image = "",
        Reach = "Ranged",
        Name = "Big Puff",
        Description = "Holds his breath on a hero, then next turn blasts a fistful of darts at them for {Damage} damage and {Poison} {@Poison}. Any hit while he holds his breath makes him cough it out.",
        ManaCost = 0,
        Damage = 3.5,
        Values = {
            Poison = 3
        }
    },
    GutRideBy = {
        Image = "",
        Reach = "Melee",
        Name = "Ride-By",
        Description = "The hog runs past a hero and he clubs them on the way: {Damage} damage to the hero and {Splash:Damage} to a hero beside them.",
        ManaCost = 0,
        Damage = 4,
        Values = {
            Splash = 1.5
        }
    },
    GutHogWildWindup = {
        Image = "",
        Reach = "Self",
        Name = "Hog Wild",
        SelfCast = true,
        Description = "The hog paws and snorts at a hero. Next turn it charges them.",
        ManaCost = 0,
        Cooldown = 4,
        Values = {}
    },
    GutHogWild = {
        Image = "",
        Reach = "Melee",
        Name = "Hog Wild",
        Description = "The hog charges the hero it snorted at for {Damage} damage and leaves them {@Staggered}. A hit for 30% of his health, or Dazed, Frozen, Bound or Cocooned, breaks it. A hero who Guards stops the charge and leaves the hog {@Staggered}.",
        ManaCost = 0,
        Damage = 9,
        Values = {}
    },
    GutHorn = {
        Image = "",
        Reach = "Self",
        Name = "Sound the Horn!",
        SelfCast = true,
        Description = "Blows his war horn and {Count} goblins come over the wall. No more than {Max} of them at a time.",
        ManaCost = 0,
        Cooldown = 4,
        Values = {
            Count = 2,
            Max = 2
        }
    },
    GutOrders = {
        Image = "",
        Reach = "Ranged",
        Name = "Warboss\'s Orders",
        Description = "Points his club at a hero. Until his next turn every goblin goes after that hero and deals {Percent} more damage to them.",
        ManaCost = 0,
        Cooldown = 3,
        Values = {
            Percent = "25%",
            Turns = 1
        }
    },
    GutBanner = {
        Image = "",
        Reach = "Self",
        Name = "Plant the Banner",
        SelfCast = true,
        Description = "Plants his war banner in the ground. While it stands, goblins deal {Percent} more damage. It has {Health} of his health.",
        ManaCost = 0,
        Cooldown = 5,
        Values = {
            Percent = "20%",
            Health = "10%",
            Share = 0.1
        }
    },
    GutFootClubSmash = {
        Image = "",
        Reach = "Melee",
        Name = "Club Smash",
        Description = "Brings the war club down on a hero for {Damage} damage.",
        ManaCost = 0,
        Damage = 4.5,
        Values = {}
    },
    GutGetBackHere = {
        Image = "",
        Reach = "Ranged",
        Name = "Get Back Here!",
        Description = "Points his club at a hero and bellows for the hog. On its next turn the hog charges that hero for {Mult}x damage.",
        ManaCost = 0,
        Cooldown = 2,
        Values = {
            Mult = 1.5
        }
    },
    HogGore = {
        Image = "",
        Reach = "Melee",
        Name = "Gore",
        Description = "Hooks a hero with its tusks for {Damage} damage.",
        ManaCost = 0,
        Damage = 3.5,
        Values = {}
    },
    HogBackToBoss = {
        Image = "",
        Reach = "Self",
        Name = "Back to the Boss",
        SelfCast = true,
        Description = "Runs back to the Warboss and stands guard. While it\'s beside him he takes {Percent} less damage. A Daze, a Stagger or a hit for {Knock} of its health knocks it away.",
        ManaCost = 0,
        Cooldown = 2,
        Values = {
            Percent = "25%",
            Cut = 0.25,
            Knock = "20%",
            KnockShare = 0.2
        }
    },
    SnatchGobSnipAndRun = {
        Image = "",
        Reach = "Melee",
        Name = "Snip and Run",
        Description = "A quick snip at a hero for {Damage} damage, then he skips back out of reach with {Dodge} more dodge chance until his next turn.",
        ManaCost = 0,
        Damage = 1.2,
        Values = {
            Dodge = "15%",
            DodgeAmount = 15
        }
    },
    SnatchGobPickpocket = {
        Image = "",
        Reach = "Melee",
        Name = "Pickpocket",
        Description = "A little jab for {Damage} damage while his other hand goes for the hero\'s purse: steals up to {Gold} gold.",
        ManaCost = 15,
        Cooldown = 2,
        Damage = 1,
        Values = {
            Gold = 15
        }
    },
    SnatchGobDuck = {
        Image = "",
        Reach = "Self",
        Name = "Duck!",
        SelfCast = true,
        Description = "Ducks behind his friends: can\'t be targeted until his next turn while another enemy can be, and his next hit deals {Bonus} more.",
        ManaCost = 0,
        Cooldown = 4,
        Values = {
            Bonus = "30%",
            BonusAmount = 30
        }
    },
    PotGobPanSmack = {
        Image = "",
        Reach = "Melee",
        Name = "Pan Smack",
        Description = "Brings his frying pan straight down on a hero for {Damage} damage, with a {Chance} chance to leave them {@Dazed} for {Turns} turn.",
        ManaCost = 0,
        Damage = 1.2,
        Values = {
            Chance = "25%",
            ChanceAmount = 25,
            Turns = 1
        }
    },
    PotGobPotHead = {
        Image = "",
        Reach = "Melee",
        Name = "Pot Head",
        Description = "A helmet-first headbutt for {Damage} damage that leaves the hero {@Dazed} for {Turns} turn. He sees stars too and is {@Dazed} himself for {Turns} turn.",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 2.5,
        Values = {
            Turns = 1
        }
    },
    PotGobJunkToss = {
        Image = "",
        Reach = "Ranged",
        Name = "Junk Toss",
        Description = "Scoops up a bit of junk with his pan and flings it at a hero: a spoon for {Spoon} damage, a fork for {Fork} damage and {Bleed} {@Bleed}, or a bell for {Bell} damage that leaves them {@Dazed} for {Turns} turn.",
        ManaCost = 0,
        Cooldown = 2,
        Damage = 1,
        Values = {
            Spoon = 1,
            Fork = 1,
            Bleed = 1,
            Bell = 0.5,
            Turns = 1
        }
    },
    CutthroatTwinCuts = {
        Image = "",
        Reach = "Melee",
        Name = "Twin Cuts",
        Description = "Two backhand slashes at one hero for {Damage} damage each.",
        ManaCost = 0,
        Damage = 1.75,
        Values = {
            Hits = 2
        }
    },
    CutthroatGuttingStrike = {
        Image = "",
        Reach = "Melee",
        Name = "Gutting Strike",
        Description = "A low thrust for {Damage} damage that leaves the hero with {@Bleed} for {Turns} turns. Deals {Bonus} more to its Easy Prey.",
        ManaCost = 20,
        Cooldown = 3,
        Damage = 3,
        Values = {
            Turns = 2,
            Bonus = "50%"
        }
    },
    XbowShot = {
        Image = "",
        Reach = "Ranged",
        Name = "Bolt",
        Description = "Fires its hand crossbow at one hero for {Damage} damage.",
        ManaCost = 0,
        Damage = 2.5,
        Values = {}
    },
    XbowTakeAim = {
        Image = "",
        Reach = "Self",
        Name = "Aimed Bolt",
        SelfCast = true,
        Description = "After its attack, levels its crossbow on a hero. Aimed Bolt fires at them next turn.",
        ManaCost = 0,
        Cooldown = 3,
        Values = {}
    },
    XbowAimedBolt = {
        Image = "",
        Reach = "Ranged",
        Name = "Aimed Bolt",
        Description = "After an attack, levels its crossbow on a hero, then fires on its next turn for {Damage} damage. Any hit on it while it aims spoils the shot.",
        ManaCost = 0,
        Damage = 11,
        Values = {}
    },
    XbowPinningShot = {
        Image = "",
        Reach = "Ranged",
        Name = "Pinning Shot",
        Description = "A bolt at a hero\'s feet for {Damage} damage that leaves them {@Rooted} for {Turns} turn.",
        ManaCost = 20,
        Cooldown = 3,
        Damage = 2,
        Values = {
            Turns = 1
        }
    },
    VaneTwinCut = {
        Image = "rbxassetid://70995895112221",
        Reach = "Melee",
        Name = "Twin Cut",
        Description = "Two quick cuts with both scimitars at one hero for {Damage} damage each.",
        ManaCost = 0,
        Damage = 2.2,
        Values = {
            Hits = 2
        }
    },
    VaneFlurry = {
        Image = "rbxassetid://113206853567972",
        Reach = "Melee",
        Name = "Flurry",
        Description = "With the cape gone, Twin Cut becomes three cuts at one hero for {Damage} damage each.",
        ManaCost = 0,
        Damage = 1.8,
        Values = {
            Hits = 3
        }
    },
    VaneEnGarde = {
        Image = "rbxassetid://88823747913406",
        Reach = "Self",
        Name = "En Garde",
        SelfCast = true,
        Description = "Crosses his blades. Until his next turn, the first single-target hit on him is parried and answered with a double cut for {Damage} damage each. Hits that strike several heroes, damage over time, Blunt hits and hits from his blind side get through.",
        ManaCost = 20,
        Cooldown = 3,
        Damage = 2,
        Values = {
            Hits = 2
        }
    },
    VaneRideCall = {
        Image = "rbxassetid://111888643835957",
        Reach = "Self",
        Name = "Ride Down the Line",
        SelfCast = true,
        Description = "After his attack, points his scimitar down the hero line. Ride Down the Line cuts through them next turn.",
        ManaCost = 0,
        Cooldown = 4,
        Values = {}
    },
    VaneRideDown = {
        Image = "rbxassetid://111888643835957",
        Reach = "Melee",
        Name = "Ride Down the Line",
        Description = "After an attack, points down the hero line, then on his next turn cuts through up to {Heroes} heroes in a zig-zag for {Damage} damage each. The first hero in his path who Guards stops him dead and leaves him Staggered. A hit for 30% of his health, or Dazed, Frozen, Bound or Cocooned, breaks it.",
        ManaCost = 0,
        Damage = 3,
        Values = {
            Heroes = 3
        }
    },
    VaneBoltsFromTheRampart = {
        Reach = "Self",
        Name = "Bolts from the Rampart",
        Description = "Signals the crossbowmen on the balcony. Every second round they take aim at a hero, two in bigger parties, and shoot them the round after for {Damage} damage. The bolt can\'t be dodged, but a hero who Guards blocks it.",
        Image = "rbxassetid://122238429570353",
        ManaCost = 0,
        SelfCast = true,
        Domain = "Bolts",
        Damage = 5
    },
    VaneWhistleUp = {
        Image = "rbxassetid://87280956649718",
        Reach = "Self",
        Name = "Whistle Up",
        SelfCast = true,
        Description = "Whistles up the crew bandit that answers the party: a Brute when he\'s taking a beating, a Cutthroat when a hero is low, a Crossbowman when the party hides behind Guards. Only while fewer than {Crew} other bandits stand ({SoloCrew} against a lone hero), up to {Uses} times a fight. They carry no spoils.",
        ManaCost = 25,
        Cooldown = 4,
        Values = {
            Crew = 2,
            SoloCrew = 1,
            Uses = 2
        }
    },
    VaneCapeOff = {
        Image = "rbxassetid://99878252445781",
        Reach = "Ranged",
        Name = "Cape Off",
        FreeAction = true,
        Description = "At half health he throws his cape over a hero, leaving them {@Blinded} for {Turns} turns, and fights on unbound: two turns a round with each hit {Weaker} weaker, Twin Cut becomes Flurry, and no more En Garde. Doesn\'t cost his turn.",
        ManaCost = 0,
        Values = {
            Turns = 2,
            Weaker = "20%"
        }
    },
    VaneStandCall = {
        Image = "rbxassetid://124351242851849",
        Reach = "Self",
        Name = "Stand and Deliver",
        SelfCast = true,
        Description = "After his attack, levels a blade at one hero and calls them out. Stand and Deliver hits them next turn.",
        ManaCost = 0,
        Cooldown = 4,
        Values = {}
    },
    VaneStandCombo = {
        Image = "rbxassetid://124351242851849",
        Reach = "Melee",
        Name = "Stand and Deliver",
        Description = "After an attack, calls out one hero, then on his next turn hits them with a four-cut duel combo for {Damage} damage each. Only the called hero can answer: their hit before his turn cancels it and leaves him Staggered. Any other hero who hits him meanwhile is {@Hunted} by the crew for {Turns} turns.",
        ManaCost = 0,
        Damage = 1.8,
        Values = {
            Hits = 4,
            Turns = 2
        }
    },
    FencerThrust = {
        Image = "",
        Reach = "Melee",
        Name = "Thrust",
        Description = "A drilled lunge with its rapier for {Damage} damage.",
        ManaCost = 0,
        Damage = 3.2,
        Values = {}
    },
    FencerRiposte = {
        Image = "",
        Reach = "Self",
        Name = "Riposte",
        Description = "After its attack, settles into a guard. Until its next turn, the first melee attack on it is turned aside and answered with a thrust for {Damage} damage that leaves the attacker {@Vulnerable} for {Turns} turn. Ranged and magic attacks get through.",
        ManaCost = 0,
        Cooldown = 3,
        SelfCast = true,
        Damage = 2.5,
        Values = {
            Turns = 1
        }
    },
    FencerFleetingCuts = {
        Image = "",
        Reach = "Melee",
        Name = "Fleeting Cuts",
        Description = "Three quick thrusts at one hero for {Damage} damage each.",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 1.3,
        Values = {
            Hits = 3
        }
    },
    RallyCry = {
        Reach = "Self",
        Name = "Rally Cry",
        Description = "A bellowed order that leaves every enemy {@Rallied} for {Turns} turns.",
        Image = "",
        ManaCost = 20,
        Cooldown = 4,
        Values = {
            Turns = 2
        }
    },
    ChiefStrike = {
        Reach = "Melee",
        Name = "Strike",
        Description = "A heavy broadsword cut for {Damage} physical damage.",
        Image = "rbxassetid://114184538915862",
        ManaCost = 0,
        Damage = 4.2
    },
    ChiefTakeThem = {
        Reach = "Ranged",
        Name = "Take Them!",
        Description = "Points his blade at a hero and marks them {@Hunted} for {Turns} turns. Bandits deal {Percent} more damage to them, their attacks can\'t be dodged, and every bandit goes for that hero first.",
        Image = "rbxassetid://96407245310281",
        ManaCost = 25,
        Cooldown = 3,
        Values = {
            Turns = 2,
            Percent = "25%"
        }
    },
    ChiefWardHum = {
        Reach = "Self",
        Name = "Ward Hum",
        Description = "The stolen ward-stone flares. He gains {@Warded} for {Self} of his health and every other bandit gains {Crew} of theirs, for {Turns} turns.",
        Image = "rbxassetid://137313720798799",
        ManaCost = 30,
        Cooldown = 4,
        SelfCast = true,
        Values = {
            Self = "12%",
            Crew = "6%",
            SelfShare = 0.12,
            CrewShare = 0.06,
            Turns = 3
        }
    },
    ChiefRiposte = {
        Reach = "Self",
        Name = "Riposte",
        Description = "Raises his blade and waits. Until his next turn, the first single-target attack on him is parried and answered with a cut for {Damage} damage that leaves the attacker {@Vulnerable} for {Turns} turns.",
        Image = "rbxassetid://128810024850014",
        ManaCost = 20,
        Cooldown = 3,
        SelfCast = true,
        Damage = 3,
        Values = {
            Turns = 2
        }
    },
    ChiefCallTheCrew = {
        Reach = "Self",
        Name = "Call the Crew",
        Description = "Bellows for his crew. Every bandit is {@Rallied} for {Turns} turns. While fewer than {Crew} other bandits stand ({SoloCrew} against a lone hero), a Thief or Duelist vaults the palisade to join, up to {Uses} times a fight. They carry no spoils.",
        Image = "rbxassetid://112328572959219",
        ManaCost = 30,
        Cooldown = 4,
        SelfCast = true,
        Values = {
            Turns = 2,
            Crew = 2,
            SoloCrew = 1,
            Uses = 2
        }
    },
    ChiefShatterWard = {
        Reach = "Ranged",
        Name = "Shatter the Ward",
        FreeAction = true,
        Description = "Once badly hurt, he crushes the ward-stone. Every hero takes {Damage} damage that can\'t be dodged and is {@Dazed} for {Turns} turn. He fights {@Unwarded} for the rest of the fight: {Percent} more damage, and no more Ward Hum.",
        Image = "rbxassetid://85304671598553",
        ManaCost = 0,
        AllTargets = true,
        Damage = 4,
        Values = {
            Turns = 1,
            Percent = "25%"
        }
    },
    FrenziedRoar = {
        Reach = "Ranged",
        Name = "Frenzied Roar",
        Description = "Wounded and furious, it roars itself into a {@Frenzy} and leaves every hero {@Vulnerable} for {Turns} turns.",
        Image = "",
        ManaCost = 0,
        Values = {
            Turns = 2
        }
    },
    HollowBolt = {
        Reach = "Ranged",
        Name = "Hollow Bolt",
        Description = "Hurls a mote of rot for {Damage} magic damage.",
        Image = "",
        ManaCost = 0,
        Damage = 4.5
    },
    Thornhex = {
        Reach = "Ranged",
        Name = "Thornhex",
        Description = "Brambles tear up around a hero for {Damage} magic damage and leave them {@Rooted} for {Turns} turns. They spread to a hero beside them for {Splash:Damage}, rooting them for {SplashTurns} turns.",
        Image = "",
        ManaCost = 20,
        Cooldown = 3,
        Damage = 2.5,
        Values = {
            Turns = 3,
            Splash = 1.5,
            SplashTurns = 2
        }
    },
    HedgeWard = {
        Reach = "Self",
        Name = "Hedge Ward",
        Description = "Wards the most wounded ally, or herself, for {Percent} of their max health. The ward lasts {Turns} turns.",
        Image = "",
        ManaCost = 25,
        Cooldown = 3,
        Values = {
            Percent = "25%",
            Share = 25,
            Turns = 3
        }
    },
    Wisplight = {
        Reach = "Ranged",
        Name = "Wisplight",
        Description = "Three wisps leave her lantern and each strikes a random hero for {Damage} magic damage.",
        Image = "",
        ManaCost = 30,
        Cooldown = 4,
        Damage = 2.5
    },
    WickerLash = {
        Reach = "Ranged",
        Name = "Witchfire Lash",
        Description = "Lashes a hero with witchfire for {Damage} magic damage. Once the wicker burns, a second lash hits another hero for half.",
        Image = "",
        ManaCost = 0,
        Damage = 4.5,
        Values = {
            Splash = 50
        }
    },
    WeaveEffigy = {
        Reach = "Ranged",
        Name = "Weave Effigy",
        Description = "Binds a wicker effigy to the hero who hurt her most. While it stands, she pricks them every turn.",
        Image = "",
        ManaCost = 15,
        Cooldown = 2,
        Values = {
            Prick = 1.5,
            Step = 0.75,
            Burn = 1.5
        }
    },
    CovenWard = {
        Reach = "Self",
        Name = "Coven Ward",
        Description = "Wards herself and every Hedge-Mage for {Percent} of their max health for {Turns} turns.",
        Image = "",
        ManaCost = 25,
        Cooldown = 4,
        Values = {
            Percent = "15%",
            Share = 15,
            Turns = 3
        }
    },
    SpeakTheName = {
        Reach = "Ranged",
        Name = "Speak the Name",
        Description = "Takes a hero\'s name. They are {@Nameless} for {Turns} turns.",
        Image = "",
        ManaCost = 20,
        Cooldown = 3,
        Values = {
            Turns = 2
        }
    },
    BrambleCrown = {
        Reach = "Ranged",
        Name = "Bramble Crown",
        Description = "Thorns tear up under every hero for {Damage} magic damage. Heroes bound to an effigy are {@Rooted} for {Turns} turns.",
        Image = "",
        ManaCost = 30,
        Cooldown = 4,
        Damage = 2.5,
        Values = {
            Turns = 2
        }
    },
    CallTheCoven = {
        Reach = "Self",
        Name = "Call the Coven",
        Description = "A Hedge-Mage steps out of the wicker ring.",
        Image = "",
        ManaCost = 35,
        Cooldown = 4
    },
    ChiefArchersOnTheWall = {
        Reach = "Self",
        Name = "Archers on the Wall",
        Description = "Calls archers up onto the palisade. Every second round they mark a hero, two in bigger parties, and shoot them the round after for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        SelfCast = true,
        Domain = "Volley",
        Damage = 3
    },
    DireWolfMoonhowl = {
        Reach = "Self",
        Name = "Moonhowl",
        Description = "Howls up a full moon. Every wolf in the fight is {@Moonmad} and deals {Percent} more damage until the Dire Wolf falls.",
        Image = "",
        ManaCost = 0,
        SelfCast = true,
        Domain = "Moon",
        Values = {
            Percent = "20%"
        }
    },
    GrizzleShakeTheHives = {
        Reach = "Self",
        Name = "Shake the Hives",
        Description = "Shakes the hives loose overhead. Every second round one drops on a marked hero for {Damage} damage, leaving them {@Poison} and {@Honeyed}.",
        Image = "",
        ManaCost = 0,
        SelfCast = true,
        Domain = "Hives",
        Damage = 2
    },
    WickerBramblewild = {
        Reach = "Self",
        Name = "Bramblewild",
        Description = "Brambles creep across the ground. Every second round they wrap a marked hero, leaving them {@Brambled} with a stack of {@Bleed}. Witchfire sets the brambles alight with {@Witchflame}.",
        Image = "",
        ManaCost = 0,
        SelfCast = true,
        Domain = "Bramble"
    },
    MotherBroodCeiling = {
        Reach = "Self",
        Name = "Brood Ceiling",
        Description = "Strings the ceiling with silk. Every second round a web drops on a marked hero, leaving them {@Webbed}, and in a party every other drop brings a Spiderling down with it.",
        Image = "",
        ManaCost = 0,
        SelfCast = true,
        Domain = "Brood"
    },
    MonarchGroveWakes = {
        Reach = "Self",
        Name = "The Grove Wakes",
        Description = "Wakes the grove. Every second round roots grip a marked hero, leaving them {@Rooted}, and a Hollowed Stag answers whenever none stands.",
        Image = "",
        ManaCost = 0,
        SelfCast = true,
        Domain = "Grove"
    },
    WickerBargain = {
        Reach = "Ranged",
        Name = "The Bargain",
        Description = "Offers every hero a deal. Sell your name to become {@Witchbound}, or refuse and be {@Weakness} for {Turns} turns.",
        Image = "",
        ManaCost = 0,
        Values = {
            Turns = 2
        }
    },
    LightTheCandle = {
        Reach = "Self",
        Name = "Light the Candle",
        Description = "Lights the black candle. It burns out in {Turns} turns.",
        Image = "",
        ManaCost = 0,
        Values = {
            Turns = 3
        }
    },
    TheUnmaking = {
        Reach = "Ranged",
        Name = "The Unmaking",
        Description = "When the candle burns out, every hero bound to an effigy or {@Witchbound} takes {Damage} magic damage that can\'t be blocked. Then she is {@Spent} for {Turns} turns.",
        Image = "",
        ManaCost = 0,
        Damage = 10,
        Values = {
            Turns = 2
        }
    },
    LanternBolt = {
        Reach = "Ranged",
        Name = "Lantern Bolt",
        Description = "Looses a bolt of blight from the staff\'s lantern for {Damage} magic damage and {Stacks} stack of {@Rot} for {Turns} turns.",
        Image = "",
        ManaCost = 0,
        Damage = 4,
        Values = {
            Stacks = 1,
            Turns = 3
        }
    },
    BlightBolt = {
        Reach = "Ranged",
        Name = "Blight Bolt",
        Description = "Two bolts of blight at two different heroes, {Damage} magic damage each. The second leaves its target {@Blighted} through their next turn.",
        Image = "",
        ManaCost = 0,
        Damage = 3,
        Values = {
            Turns = 1
        }
    },
    CrownOfSpores = {
        Reach = "Ranged",
        Name = "Crown of Spores",
        Description = "His antler crown bursts, giving every hero {Stacks} stacks of {@Rot} for {Turns} turns.",
        Image = "",
        ManaCost = 20,
        Cooldown = 4,
        Values = {
            Turns = 3,
            Stacks = 2
        }
    },
    MendTheGrove = {
        Reach = "Self",
        Name = "Mend the Grove",
        Description = "Pours the lantern\'s light into a wounded ally below {Below} health, restoring {Heal:Heal} of their health and clearing one harmful effect.",
        Image = "",
        ManaCost = 20,
        Cooldown = 3,
        Values = {
            Heal = "12%",
            Percent = 12,
            Below = "60%"
        }
    },
    Barkward = {
        Reach = "Self",
        Name = "Barkward",
        Description = "Hardens an ally\'s bark, giving them {@Barkward} for {Turns} turns. He saves it for the Colossus while it rears.",
        Image = "",
        ManaCost = 15,
        Cooldown = 4,
        Values = {
            Turns = 2
        }
    },
    LanternsJudgement = {
        Reach = "Ranged",
        Name = "Lantern\'s Judgement",
        Description = "Raises the lantern and marks a hero {@Judged}. On his next turn it strikes them for {Damage} magic damage and leaves them {@Blighted} for {Turns} turns. Guarding halves it, and cleansing the mark snuffs the strike. While the mark is up, the Colossus hunts that hero.",
        Image = "",
        ManaCost = 30,
        Cooldown = 5,
        Damage = 11,
        Values = {
            Turns = 2
        }
    },
    JudgementStrike = {
        Reach = "Ranged",
        Name = "Judgement",
        Description = "The lantern comes down on the {@Judged} hero for {Damage} magic damage, leaving them {@Blighted} for {Turns} turns.",
        Image = "",
        ManaCost = 0,
        Damage = 11,
        Values = {
            Turns = 2
        }
    },
    TheLastLight = {
        Reach = "Self",
        Name = "The Last Light",
        FreeAction = true,
        Description = "With the Colossus fallen, the lantern burns hotter and a Hollowed Stag answers from the forest. He gains a {@Frenzy} of {Percent} more damage, fires twin Blight Bolts and marks heroes for Judgement more often. The Stag withers when he falls.",
        Image = "",
        ManaCost = 0,
        Values = {
            Percent = 30,
            JudgementCooldown = 3,
            Summon = "Hollowed Stag"
        }
    },
    CudgelSlam = {
        Reach = "Melee",
        Name = "Cudgel Slam",
        Description = "Brings his great fist down on a hero for {Damage} damage. He swings at the {@Judged} hero when there is one.",
        Image = "",
        ManaCost = 0,
        Damage = 6
    },
    Rootsnare = {
        Reach = "Ground",
        Name = "Rootsnare",
        Description = "Punches the earth and roots burst beneath a hero for {Damage} damage and the hero beside them for {Splash:Damage}, leaving both {@Rooted} for {Turns} turns.",
        Image = "",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 3,
        Values = {
            Turns = 2,
            Splash = 1.5
        }
    },
    Trample = {
        Reach = "Melee",
        Name = "Trample",
        Description = "Charges a hero and hammers down for {Damage} damage, leaving them {@Vulnerable} for {Turns} turns. He charges the {@Judged} hero when there is one.",
        Image = "",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 6,
        Values = {
            Turns = 2
        }
    },
    Groundbreaker = {
        Reach = "Ground",
        Name = "Groundbreaker",
        Shape = "Party",
        Description = "Rears up, {@Rearing}. On his next turn he smashes the ground for {Damage} damage to every hero, {RootedBonus} more against {@Rooted} heroes. It can\'t be dodged, but Guarding halves it. Deal {Topple} of his max health while he rears to topple him; a toppled Colossus is {@Vulnerable} through his next turn.",
        Image = "",
        ManaCost = 25,
        Cooldown = 5,
        Damage = 8,
        Values = {
            RootedBonus = "50%",
            Topple = "15%"
        }
    },
    GroundbreakerSlam = {
        Reach = "Ground",
        Name = "Groundbreaker",
        Description = "Smashes the ground for {Damage} damage to every hero that can\'t be dodged, more against {@Rooted} heroes.",
        Image = "",
        ManaCost = 0,
        Damage = 8,
        Values = {
            RootedBonus = 50,
            RuptureSpeed = 40
        }
    },
    GriefOfTheGrove = {
        Reach = "Self",
        Name = "Grief of the Grove",
        FreeAction = true,
        Description = "With the Monarch fallen, he goes into a {@Frenzy} of {Percent} more damage. Groundbreaker comes back faster and Cudgel Slam also hits a second hero for half damage.",
        Image = "",
        ManaCost = 0,
        Values = {
            Percent = 40,
            GroundbreakerCooldown = 3
        }
    },
    EmberJab = {
        Reach = "Melee",
        Name = "Ember Jab",
        Description = "Two witch-fire jabs for {Hit:Damage} damage each. Every punch that lands adds {Stacks} {@Witchburn}.",
        Image = "rbxassetid://123327371364890",
        ManaCost = 0,
        Damage = 5,
        Values = {
            Hit = 2.5,
            Stacks = 1
        }
    },
    EmberBrand = {
        Reach = "Melee",
        Name = "Witchbrand",
        Description = "A burning palm for {Damage} damage that adds {Stacks} {@Witchburn}. If the hero already had {Leap} or more, a stack leaps to each hero beside them.",
        Image = "rbxassetid://125490233604323",
        ManaCost = 15,
        Cooldown = 2,
        Damage = 6,
        Values = {
            Stacks = 2,
            Leap = 2,
            Spread = 1
        }
    },
    EmberSweep = {
        Reach = "Melee",
        Name = "Pyre Sweep",
        Description = "A burning backhand across the whole party: {Damage} damage and {Stacks} {@Witchburn} to every hero.",
        Image = "rbxassetid://72107655335481",
        ManaCost = 20,
        Cooldown = 3,
        Damage = 2.5,
        AllTargets = true,
        Values = {
            Stacks = 1
        }
    },
    EmberBeatdown = {
        Reach = "Melee",
        Name = "Beatdown",
        Description = "A bonus action that doesn\'t use his turn, only on a hero at {Threshold} health or lower: a cursed jab, a Pyre Sweep, another cursed jab, then a hexflame haymaker for {Finisher} damage that can\'t be dodged or blocked.",
        Image = "rbxassetid://123327371364890",
        ManaCost = 0,
        FreeAction = true,
        Damage = 10000,
        Values = {
            Hit = 2.5,
            Stacks = 1,
            Sweep = 2.5,
            Finisher = 10000,
            Threshold = "25%",
            Share = 0.25
        }
    },
    EmberGuardUp = {
        Reach = "Self",
        Name = "Witchfire Guard",
        Description = "Wraps herself in witchfire until her next turn: {@EmberGuard}.",
        Image = "rbxassetid://79018559815129",
        ManaCost = 10,
        Cooldown = 3,
        SelfCast = true
    },
    EmberHexflame = {
        Reach = "Self",
        Name = "Hexflame",
        Description = "On her first turn she sets herself alight: {@EmberLit} for the rest of the fight.",
        Image = "rbxassetid://122253894535541",
        ManaCost = 0,
        SelfCast = true
    },
    HrolfHew = {
        Reach = "Melee",
        Name = "Hew",
        Description = "A heavy greatsword swing for {Damage} physical damage. Builds {Rage} {@Rage} if it lands.",
        Image = "rbxassetid://134804554527330",
        ManaCost = 0,
        Damage = 4.5,
        Values = {
            Rage = 12
        }
    },
    HrolfRecklessSwing = {
        Reach = "Melee",
        Name = "Reckless Swing",
        Description = "Brings the greatsword down overhead for {Damage} damage, plus {PerRage:Damage} for every {Step} {@Rage} he\'s holding.",
        Image = "rbxassetid://96143636021208",
        ManaCost = 15,
        Cooldown = 2,
        Damage = 8,
        Values = {
            PerRage = 1,
            Step = 10
        }
    },
    HrolfCairnSplitter = {
        Reach = "Melee",
        Name = "Cairn Splitter",
        Shape = "Party",
        Description = "Drives the greatsword into the ground and tears a fissure through the party for {Damage} damage to every hero, plus {PerRage:Damage} for every {Step} {@Rage} he\'s holding.",
        Image = "rbxassetid://104361418059588",
        ManaCost = 20,
        Cooldown = 3,
        AllTargets = true,
        Damage = 3,
        Values = {
            PerRage = 1,
            Step = 25
        }
    },
    HrolfBloodthirst = {
        Reach = "Melee",
        Name = "Bloodthirst",
        Description = "Spends {RageCost} {@Rage} on a greedy cut for {Damage} damage that heals him for {Heal} of the damage dealt.",
        Image = "rbxassetid://138018454586465",
        ManaCost = 0,
        RageCost = 40,
        Cooldown = 2,
        Damage = 5,
        Values = {
            RageCost = 40,
            Heal = "60%",
            HealShare = 0.6
        }
    },
    HrolfBloodrage = {
        Reach = "Self",
        Name = "Bloodrage",
        FreeAction = true,
        Description = "Once badly hurt he lets the red take him and becomes {@Bloodraged} for {Turns} turns: he deals {Dealt} more damage and takes {Taken} more, and he can\'t block.",
        Image = "rbxassetid://119011610948441",
        ManaCost = 0,
        SelfCast = true,
        Values = {
            Turns = 3,
            Dealt = "30%",
            Taken = "25%"
        }
    },
    HrolfWindUp = {
        Reach = "Self",
        Name = "Winding Up",
        Description = "Raises the greatsword over one hero and holds it there, {@WindingUp}. On his next turn he brings Red Reckoning down on them.",
        Image = "rbxassetid://103321214179710",
        ManaCost = 0
    },
    HrolfRedReckoning = {
        Reach = "Melee",
        Name = "Red Reckoning",
        Description = "Leaps on the marked hero and spends all his {@Rage} on one blow for {Damage} damage, plus {PerRage:Damage} for every {Step} Rage spent. It can\'t be dodged, but a hero holding {@Guard} blocks it.",
        Image = "rbxassetid://126708983529201",
        ManaCost = 0,
        Damage = 14,
        Values = {
            PerRage = 1,
            Step = 5
        }
    },
    PaleHowl = {
        Reach = "Self",
        Name = "Silver Howl",
        Description = "Throws her head back and howls for the pack. Another wolf answers.",
        Image = "rbxassetid://96229043504970",
        ManaCost = 0,
        SelfCast = true
    },
    PaleWail = {
        Reach = "Ranged",
        Name = "Pale Wail",
        Description = "Lifts her head and lets out a cold, hollow wail. Every hero takes {Damage} damage and is left with {@Weakness} for {Turns} turns.",
        Image = "",
        Shape = "Party",
        ManaCost = 20,
        Cooldown = 4,
        Damage = 1.5,
        Values = {
            Turns = 2
        }
    },
    DenRakingSwipe = {
        Reach = "Melee",
        Name = "Raking Swipe",
        Description = "Rakes across two heroes side by side for {Damage} damage each.",
        Image = "",
        Shape = "Cleave",
        ManaCost = 10,
        Cooldown = 2,
        Damage = 2.5
    },
    GrizzleBackhand = {
        Reach = "Melee",
        Name = "Backhand",
        Description = "Swings a heavy paw across the line, hitting a hero and the heroes on both sides for {Damage} damage each. After his Wounded Fury, the hero he aimed at is also left {@Sundered} for {Turns} turns.",
        Image = "",
        Shape = "Sweep",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 2.5,
        Values = {
            Turns = 2
        }
    },
    DireWolfRakingBound = {
        Reach = "Melee",
        Name = "Raking Bound",
        Description = "Bounds through two heroes side by side, raking each for {Damage} damage. The first is left with a stack of {@Bleed}.",
        Image = "",
        Shape = "Cleave",
        ManaCost = 10,
        Cooldown = 2,
        Damage = 3
    },
    DireWolfCircle = {
        Reach = "Melee",
        Name = "Circle the Kill",
        Description = "Once Unchained, it circles the party snapping at every hero for {Damage} damage, {Bonus} more against a hero with {@Bleed}.",
        Image = "",
        Shape = "Party",
        ManaCost = 20,
        Cooldown = 4,
        Damage = 1.8,
        Values = {
            Bonus = "40%",
            BonusPercent = 40
        }
    },
    MotherScythingLegs = {
        Reach = "Melee",
        Name = "Scything Legs",
        Description = "Rears up and scythes her front legs across the line, hitting a hero and the heroes on both sides for {Damage} damage each, {Bonus} more against a hero with {@Poison}.",
        Image = "",
        Shape = "Sweep",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 2.5,
        Values = {
            Bonus = "30%",
            BonusPercent = 30
        }
    },
    ChiefBroadswordArc = {
        Reach = "Melee",
        Name = "Broadsword Arc",
        Description = "Spins through the line with a wide broadsword cut, hitting a hero and the heroes on both sides for {Damage} damage each.",
        Image = "",
        Shape = "Sweep",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 2.5
    },
    ChiefDirtyTrick = {
        Reach = "Ranged",
        Name = "Dirty Trick",
        Description = "Flings a fistful of grit into the eyes of two heroes side by side for {Damage} damage each, leaving both {@Blinded} through their next turn.",
        Image = "",
        Shape = "Cleave",
        ManaCost = 20,
        Cooldown = 4,
        Damage = 1.5,
        Values = {
            Turns = 1
        }
    },
    HrolfWideHew = {
        Reach = "Melee",
        Name = "Wide Hew",
        Description = "Spins the greatsword flat through the line, hitting a hero and the heroes on both sides for {Damage} damage each. Builds {Rage} {@Rage} for every hero it lands on.",
        Image = "rbxassetid://130004703742369",
        Shape = "Sweep",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 3,
        Values = {
            Rage = 4
        }
    },
    HrolfMaul = {
        Reach = "Melee",
        Name = "Maul",
        Description = "Two savage greatsword blows on one hero, {Damage} damage each. Builds {Rage} {@Rage} for every blow that lands.",
        Image = "rbxassetid://71819415627603",
        ManaCost = 0,
        Damage = 3,
        Values = {
            Rage = 8,
            Hits = 2
        }
    },
    HrolfBearRoar = {
        Reach = "Self",
        Name = "Bear\'s Roar",
        Shape = "Party",
        AllTargets = true,
        Description = "A roar that shakes the ring: every hero is {@Weakness} for {Turns} turn, dealing {Percent} less damage. Gains {Rage} {@Rage} for every hero it shakes.",
        Image = "rbxassetid://128135394154565",
        ManaCost = 15,
        Cooldown = 4,
        Values = {
            Turns = 1,
            Percent = "20%",
            Rage = 5
        }
    },
    HrolfBearWakes = {
        Reach = "Self",
        Name = "The Bear Wakes",
        FreeAction = true,
        SelfCast = true,
        Description = "At half health the bear in him wakes. He roars, acts twice every turn, can\'t block for the rest of the fight, and starts hunting his {@Quarry}.",
        Image = "rbxassetid://119851201757008",
        ManaCost = 0
    },
    Crosscut = {
        Reach = "Melee",
        Name = "Crosscut",
        Description = "Two quick cuts on two heroes side by side, {Damage} damage each.",
        Image = "",
        Shape = "Cleave",
        ManaCost = 20,
        Cooldown = 2,
        Damage = 2.5
    },
    SnapperShellSpin = {
        Reach = "Melee",
        Name = "Shell Spin",
        Description = "Tucks into its shell and spins across the line, hitting a hero and the heroes on both sides for {Damage} damage each. It stays in its shell, taking {Percent} less damage until its next turn.",
        Image = "",
        Shape = "Sweep",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 2,
        Values = {
            Percent = "60%",
            Reduction = 60
        }
    },
    TendrilLash = {
        Reach = "Ranged",
        Name = "Thorn Lash",
        Description = "Whips its head and flings a spray of thorns at a hero for {Damage} damage. Its move at 0 or 1 Growth.",
        Image = "",
        ManaCost = 0,
        Damage = 2
    },
    TendrilGrasp = {
        Reach = "Ground",
        Name = "Grasp",
        Description = "Drives its bud into the mud. Roots coil up round a hero for {Damage} damage and leave them {@Rooted} for {Turns} turns. Its move at 2 Growth.",
        Image = "",
        ManaCost = 0,
        Damage = 2,
        Values = {
            Turns = 2
        }
    },
    HexMawRimSlam = {
        Name = "Rim Slam",
        Description = "A hand of bound Thralls comes down on a hero for {Damage} damage.",
        Image = "rbxassetid://96927176859930",
        ManaCost = 0,
        Damage = 6,
        Reach = "Ranged"
    },
    HexMawClaspedHammer = {
        Name = "Clasped Hammer",
        Description = "It claps its hands into one fist and hammers the party {Slams} times. Each slam deals {Splash} damage to every hero, and the hero it lands on takes {Damage} instead and is {@Dazed}.",
        Image = "rbxassetid://96927176859930",
        ManaCost = 0,
        Damage = 4,
        Cooldown = 3,
        Shape = "Party",
        Reach = "Ranged",
        Values = {
            Slams = 3,
            Splash = 1.5,
            Dazed = 1
        }
    },
    HexMawHexbile = {
        Name = "Hexbile",
        Description = "It spits green hexflame over up to two heroes for {Damage} magic damage and {Witchburn} stacks of {@Witchburn}.",
        Image = "rbxassetid://96927176859930",
        ManaCost = 0,
        Damage = 3,
        Cooldown = 3,
        Reach = "Ranged",
        Values = {
            Witchburn = 2
        }
    },
    HexMawGrip = {
        Name = "It Hungers",
        Description = "A hand closes around a hero and the maw opens. It swallows them next turn. Deal {Break} of its health before then ({SoloBreak} if you\'re fighting alone), or disable it, to break the grip and stagger it.",
        Image = "rbxassetid://96927176859930",
        ManaCost = 0,
        Reach = "Ranged",
        Values = {
            Break = "10%",
            SoloBreak = "4%"
        }
    },
    HexMawSwallow = {
        Name = "Swallow",
        Description = "It bites the gripped hero for {Damage} damage and swallows them. Inside, they take {Digest} magic damage and a stack of {@Witchburn} on each of its turns for two turns, then it spits them out. Guarding halves the bite. Deal {Break} of its health to make it gag them up.",
        Image = "rbxassetid://96927176859930",
        ManaCost = 0,
        Damage = 5,
        Reach = "Ranged",
        Values = {
            Digest = 2,
            Break = "12%"
        }
    },
    HexMawFeedWind = {
        Name = "The Larder Lowers",
        Description = "A chain lowers one of the hanging Thralls toward the maw. Next turn it eats it and heals {Heal} of its health. Cut the Thrall down first to starve it.",
        Image = "rbxassetid://96927176859930",
        ManaCost = 0,
        Shape = "Self",
        Reach = "Self",
        Values = {
            Heal = "12%"
        }
    },
    HexMawFeed = {
        Name = "Feed",
        Description = "It eats every lowered Thrall still hanging and heals {Heal} of its health for each.",
        Image = "rbxassetid://96927176859930",
        ManaCost = 0,
        Shape = "Self",
        Reach = "Self",
        Values = {
            Heal = 12
        }
    },
    HexMawStrungLarder = {
        Name = "Strung Larder",
        Description = "Thralls hang from every chain. Every second round a marked hero has one dropped on them for {Damage} damage and a stack of {@Witchburn}, and it gets up to fight.",
        Image = "rbxassetid://96927176859930",
        ManaCost = 0,
        Damage = 2,
        Shape = "Self",
        Reach = "Self",
        SelfCast = true
    },
    DomainLarder = {
        Name = "Strung Larder",
        Description = "A hanging Thrall drops from its chain.",
        Image = "rbxassetid://96927176859930",
        ManaCost = 0,
        Damage = 2,
        Reach = "Ranged"
    },
    ThrallSlash = {
        Reach = "Melee",
        Name = "Billhook Slash",
        Description = "Hacks at a hero with its rusted billhook for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 3.5,
        Values = {}
    },
    ThrallHookDrag = {
        Reach = "Melee",
        Name = "Hook and Drag",
        Description = "Catches a hero with the billhook and yanks them off their feet for {Damage} damage, leaving them {@Dazed} for {Turns} turn.",
        Image = "",
        ManaCost = 10,
        Cooldown = 2,
        Damage = 3,
        Values = {
            Turns = 1
        }
    },
    ThrallLanternFlare = {
        Reach = "Ranged",
        Name = "Lantern Flare",
        Description = "Throws open its witch-lantern. Green light bursts over a hero and the heroes beside them for {Damage} damage each, leaving them {@Blinded} for {Turns} turn. Only one Thrall can flare each round.",
        Image = "",
        Shape = "Sweep",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 1.5,
        Values = {
            Turns = 1,
            Max = 3
        }
    },
    WardenEmberGrip = {
        Reach = "Melee",
        Name = "Ember Grip",
        Description = "Clamps a burning wicker hand on a hero for {Damage} damage and {Stacks} {@Witchburn}, plus 1 more at {PerHeat} Heat or more.",
        Image = "",
        ManaCost = 0,
        Damage = 4.5,
        Values = {
            Stacks = 1,
            PerHeat = 3
        }
    },
    WardenFlare = {
        Reach = "Ranged",
        Name = "Flare",
        Description = "Throws open the cage in his chest and spends all his Heat. Every hero takes {Damage} damage for each Heat spent and {Stacks} {@Witchburn}. Needs {Need} Heat.",
        Image = "",
        Shape = "Party",
        ManaCost = 20,
        Cooldown = 3,
        Damage = 0.6,
        Values = {
            Stacks = 1,
            Need = 3
        }
    },
    WardenSmother = {
        Reach = "Self",
        SelfCast = true,
        Name = "Smother",
        Description = "Folds his arms over the fire and spends all his Heat to go {@Warded} for {Share} of his max health for each Heat spent. Needs {Need} Heat.",
        Image = "",
        ManaCost = 10,
        Cooldown = 3,
        Values = {
            Share = "6%",
            Need = 2
        }
    },
    KnurlingJab = {
        Reach = "Melee",
        Name = "Splinter Jab",
        Description = "Stabs a hero with its splintered arm for {Damage} damage, leaving {@Bleed} for {Turns} turns.",
        Image = "",
        ManaCost = 0,
        Damage = 2,
        Values = {
            Turns = 2
        }
    },
    KnurlingKnotburst = {
        Reach = "Ranged",
        Name = "Knotburst",
        Description = "Tears the grown knot off its back and throws it. It bursts on a hero for {Damage} damage and {@Bleed}, and splinters hit the heroes beside them for {Splash}. Splinters only dig into heroes already Bleeding.",
        Image = "",
        Shape = "Sweep",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 2,
        Values = {
            Splash = 1.2,
            Turns = 2
        }
    },
    PuffcapSporeDrift = {
        Reach = "Ranged",
        Name = "Spore Drift",
        Description = "Breathes out a drifting cloud that settles over two heroes side by side for {Damage} damage each, leaving {@Poison} for {Turns} turns.",
        Image = "",
        Shape = "Cleave",
        ManaCost = 10,
        Cooldown = 3,
        Damage = 1.5,
        Values = {
            Turns = 2
        }
    }
};