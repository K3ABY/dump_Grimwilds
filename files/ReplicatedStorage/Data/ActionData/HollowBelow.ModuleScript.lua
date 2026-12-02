-- Decompiled with Potassium's decompiler.

return {
    MawHexSpark = {
        Reach = "Ranged",
        Name = "Hex Spark",
        Description = "Flicks a violet spark from the crook for {Damage} magic damage, then starts a chant.",
        Image = "",
        ManaCost = 0,
        Damage = 2.6
    },
    MawVenomBrand = {
        Reach = "Ranged",
        Name = "Venom Brand",
        Description = "Brands a hero and the hero beside them with a coil rune, {Damage} magic damage each, leaving them {@Poison} for {Turns} turns. Then it starts a chant.",
        Image = "",
        Shape = "Cleave",
        ManaCost = 20,
        Cooldown = 3,
        Damage = 1.5,
        Values = {
            Turns = 2
        }
    },
    MawBoneOffering = {
        Reach = "Self",
        Name = "Bone Offering",
        Description = "Snaps a bone charm and pays {Cost} of its own health to light a mark of the Rite at once. That mark can\'t be broken. Then it starts a chant.",
        Image = "",
        ManaCost = 25,
        Cooldown = 4,
        SelfCast = true,
        Values = {
            Cost = "15%",
            Percent = 15
        }
    },
    MawLanternCrack = {
        Reach = "Melee",
        Name = "Lantern Crack",
        Description = "Swings the lantern pole into a hero for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 3
    },
    MawShelterRite = {
        Reach = "Self",
        Name = "Shelter the Rite",
        Description = "Stands over a chanting Mawsworn so attacks aimed at it hit the Warden instead until the Warden\'s next turn. With no one chanting, it takes {@Guard} instead.",
        Image = "",
        ManaCost = 15,
        Cooldown = 3,
        SelfCast = true
    },
    MawGloomlight = {
        Reach = "Ranged",
        Name = "Gloomlight",
        Description = "Throws open the lantern\'s shutter on a hero and the heroes beside them, {Damage} magic damage each, leaving them {@Blinded} for {Turns} turn.",
        Image = "",
        Shape = "Sweep",
        ManaCost = 20,
        Cooldown = 4,
        Damage = 1.5,
        Values = {
            Turns = 1
        }
    },
    MawFangCut = {
        Reach = "Melee",
        Name = "Fang Cut",
        Description = "A crossing cut with both knives for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 2.8
    },
    LamplessStrike = {
        Reach = "Melee",
        Name = "Strike",
        Description = "Brings his pick down on a hero for {Damage} damage.",
        Image = "rbxassetid://125174014090995",
        ManaCost = 0,
        Damage = 3
    },
    LamplessListen = {
        Reach = "Ranged",
        Name = "Listen",
        Description = "Listens for the hero who made the most noise last round and {@Marked} them. Doesn\'t take his turn.",
        Image = "rbxassetid://134225510820788",
        ManaCost = 0,
        Cooldown = 2,
        FreeAction = true
    },
    LamplessStalk = {
        Reach = "Ranged",
        Name = "Stalk",
        Description = "After his attack, picks out a hero to lunge at next turn.",
        Image = "rbxassetid://82728304438240",
        ManaCost = 0,
        Cooldown = 0
    },
    LamplessLunge = {
        Reach = "Melee",
        Name = "Lunge from the Dark",
        Description = "After an attack, stalks a hero, then lunges at them on his next turn for {Damage} damage and slips back into the dark. A {@Marked} hero can\'t dodge it. A hit of {Share} of his health, or a disable, breaks it.",
        Image = "rbxassetid://75860927058250",
        ManaCost = 0,
        Cooldown = 3,
        Damage = 6.5,
        Values = {
            Share = "30%"
        }
    },
    MawFangBrand = {
        Reach = "Ranged",
        Name = "Coil Brand",
        Description = "After its attack, brands a hero as its prey. Coil Lunge follows next turn.",
        Image = "",
        ManaCost = 0,
        Cooldown = 0
    },
    MawCoilLunge = {
        Reach = "Melee",
        Name = "Coil Lunge",
        Description = "After an attack, brands a hero as its prey, then lunges at them on its next turn for {Damage} damage and leaves them {@Bound} for {Turns} turn. If the branded hero hits it first, it flinches and the lunge misses.",
        Image = "",
        ManaCost = 0,
        Cooldown = 2,
        Damage = 4.5,
        Values = {
            Turns = 1
        }
    },
    MawTwinHook = {
        Reach = "Melee",
        Name = "Twin Hook",
        Description = "Hooks a hero and the hero beside them with the fang knives, {Damage} damage each.",
        Image = "",
        Shape = "Cleave",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 2.2
    },
    MawFangReap = {
        Reach = "Melee",
        Name = "Fang Reap",
        Description = "Hooks the fang glaive down through a hero for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 2.9
    },
    MawHookHaul = {
        Reach = "Melee",
        Name = "Hook and Haul",
        Description = "Hooks a hero with the back of the glaive and hauls them in for {Damage} damage, leaving them {@Vulnerable} for {Turns} turns.",
        Image = "",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 2.2,
        Values = {
            Turns = 2
        }
    },
    MawCoilSweep = {
        Reach = "Melee",
        Name = "Coil Sweep",
        Description = "Sweeps the glaive low through a hero and the heroes beside them, {Damage} damage each, leaving them {@Weakness} for {Turns} turn.",
        Image = "",
        Shape = "Sweep",
        ManaCost = 20,
        Cooldown = 4,
        Damage = 1.4,
        Values = {
            Turns = 1
        }
    },
    MawFeedCoil = {
        Reach = "Melee",
        Name = "Feed the Coil",
        Description = "Brings the glaive down on a hero for {Damage} damage. If they were {@Vulnerable}, a mark of the Rite lights.",
        Image = "",
        ManaCost = 20,
        Cooldown = 4,
        Damage = 2.4
    },
    MawSwornReach = {
        Reach = "Melee",
        Name = "Sworn Reach",
        Description = "Once a round, when a hero hits a chanting Mawsworn, it hooks them with the glaive for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 0.6
    },
    OssReap = {
        Reach = "Melee",
        Name = "Reap",
        Description = "Draws the bone scythe through a hero for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 6
    },
    OssWideReap = {
        Reach = "Melee",
        Name = "Wide Reap",
        Description = "Sweeps the scythe through a hero and the heroes beside them, {Damage} damage each. The first is left {@Poison} for {Turns} turns.",
        Image = "",
        Shape = "Sweep",
        ManaCost = 20,
        Cooldown = 3,
        Damage = 2.2,
        Values = {
            Turns = 2
        }
    },
    OssSentence = {
        Reach = "Ranged",
        Name = "Sentence",
        Description = "Points the scythe at a hero and passes sentence. On his next turn the blade comes down on them for {Damage} damage, {Mark} more for each lit mark of the Rite. Daze, freeze, bind or cocoon him to stop it.",
        Image = "",
        ManaCost = 15,
        Cooldown = 4,
        Damage = 11,
        Values = {
            Mark = "15%"
        }
    },
    ChasmRend = {
        Image = "rbxassetid://127830460674257",
        Reach = "Melee",
        Name = "Rend",
        Description = "Rakes its target with both sickle hooks for {Damage} damage. With three or more heroes, or once Unleashed, the hooks catch a second hero for {Second}.",
        ManaCost = 0,
        Damage = 2.6,
        Values = {
            Second = "80%",
            SecondShare = 80
        }
    },
    ChasmDrag = {
        Image = "rbxassetid://82469246918934",
        Reach = "Melee",
        Name = "Drag to the Altar",
        Description = "Hooks a hero for {Damage} damage and drags them to the altar. They\'re {@Pinned} and can\'t Guard, and on its next turn it slams them down for {Slam} and leaves them {@Dazed}. Hits on it from different heroes tear them free: one with one or two heroes, {Strikes} with three, {FourStrikes} with four. Dazing, freezing, binding or cocooning it does too. While the Keeper is collecting a debt, it drags the indebted hero.",
        ManaCost = 20,
        Cooldown = 3,
        Damage = 1.6,
        Values = {
            Slam = 3.8,
            Strikes = 2,
            FourStrikes = 3
        }
    },
    ChasmSlam = {
        Image = "rbxassetid://113049573126330",
        Reach = "Melee",
        Name = "Down on the Altar",
        Description = "Slams the pinned hero down on the altar stone for {Damage} damage and leaves them {@Dazed} for {Turns} turn.",
        ManaCost = 0,
        Damage = 3.8,
        Values = {
            Turns = 1
        }
    },
    ChasmQuake = {
        Image = "rbxassetid://125533477986869",
        Reach = "Ranged",
        Name = "Quarry Quake",
        Description = "Drives both hooks into the altar floor. Bone shards hit every hero for {Damage} damage and leave them {@Weakness} for {Turns} turn. It never uses this against a lone hero.",
        Shape = "Party",
        ManaCost = 25,
        Cooldown = 4,
        Damage = 1.2,
        Values = {
            Turns = 1
        }
    },
    ChasmBiteThrough = {
        Image = "rbxassetid://94147642808854",
        Reach = "Melee",
        Name = "Bite Through",
        Description = "Goes for a hero who is Guarding and bites through the guard: {Damage} damage that Guard doesn\'t soften. It strips {@Warded} and leaves them {@Vulnerable} for {Turns} turns ({SmallTurns} with one or two heroes). With nobody Guarding it bites its usual target and Guard works as normal. While it\'s ready the iron bit glows: {@Champing}.",
        ManaCost = 25,
        Cooldown = 3,
        Damage = 4.5,
        Values = {
            Turns = 2,
            SmallTurns = 1,
            SoloCooldown = 5
        }
    },
    ChasmClimb = {
        Image = "rbxassetid://129001338183012",
        Reach = "Self",
        Name = "Into the Chasm",
        Description = "Climbs down into the chasm. It can\'t be targeted until its next turn.",
        ManaCost = 0,
        SelfCast = true
    },
    ChasmDrop = {
        Image = "rbxassetid://129001338183012",
        Reach = "Melee",
        Name = "From the Chasm",
        Description = "Drops out of the chasm onto the loudest hero who isn\'t Guarding for {Damage} damage.",
        ManaCost = 0,
        Damage = 5.5
    },
    KeeperTitheRite = {
        Reach = "Self",
        Name = "The Tithe Rite",
        Description = "Raises the censer and calls the tithe. Every second round (every third against a lone hero) the bowl turns toward the hero who hurt him most. If they aren\'t Guarding when it collects, they take {Damage} damage ({Solo} against a lone hero, {Four} with four heroes) and he gains a Tithe (two against a lone hero), healing {Percent} of his health, and they are left {@Owing}. Guarding it clears one {@Owing}, and a lone hero who Guards it spills {Strip} of his Tithes. Dazing, freezing, binding or cocooning him breaks the collection.",
        Image = "rbxassetid://99849745465515",
        ManaCost = 0,
        SelfCast = true,
        Domain = "Tithe",
        Damage = 2.5,
        Values = {
            Percent = "3%",
            Solo = 5,
            Four = 3.5,
            Strip = 2
        }
    },
    KeeperCenserSwing = {
        Reach = "Melee",
        Name = "Censer Swing",
        Description = "Swings the bone censer into a hero for {Damage} damage.",
        Image = "rbxassetid://111472017821202",
        ManaCost = 0,
        Damage = 4.5
    },
    KeeperSmoke = {
        Reach = "Ranged",
        Name = "Smoke of Offering",
        Description = "Swings the censer wide: {Damage} damage to every hero. Two of them are {@Blinded} for {Turns} turn, three in a party of four.",
        Image = "rbxassetid://81156834779054",
        Shape = "Party",
        ManaCost = 20,
        Cooldown = 3,
        Damage = 1.6,
        Values = {
            Turns = 1,
            BigBlinds = 3
        }
    },
    KeeperCollectDebt = {
        Reach = "Ranged",
        Name = "Collect the Debt",
        Description = "Marks the weakest hero and lifts the censer. On his next turn it comes down for {Damage} damage, {Tithe} more for each Tithe, and harder on an {@Owing} hero. Hits from two different heroes (three in a party of three, all four in a party of four) knock the censer loose and it lands at a third, and so does Dazing, freezing, binding or cocooning him. Knocking it loose clears one {@Owing} from the hero.",
        Image = "rbxassetid://128923365807005",
        ManaCost = 25,
        Cooldown = 4,
        Damage = 7,
        Values = {
            Tithe = "12%",
            Strikes = 2,
            BigStrikes = 3,
            FourStrikes = 4
        }
    },
    KeeperDebtFalls = {
        Reach = "Melee",
        Name = "The Debt Falls",
        Description = "Brings the censer down on the indebted hero for {Damage} damage, {Tithe} more for each Tithe. If it lands in full he gains a Tithe.",
        Image = "rbxassetid://131337179124663",
        ManaCost = 0,
        Damage = 7,
        Values = {
            Tithe = "12%",
            Percent = 12,
            Broken = 33
        }
    },
    KeeperMaw = {
        Reach = "Ranged",
        Name = "Maw of the First Mask",
        Description = "The split mask breathes over the party: {Damage} damage to every hero.",
        Image = "rbxassetid://74419038994387",
        Shape = "Party",
        ManaCost = 25,
        Cooldown = 3,
        Damage = 2
    },
    KeeperHungering = {
        Reach = "Ranged",
        Name = "Hungering",
        Description = "Drags the hero with the most buffs toward the altar and eats every buff on them. He heals {Percent} for each one, gains a Tithe, and hits for {Damage}. A hero with nothing to eat takes {Empty} damage and is {@Weakness} for {Turns} turns.",
        Image = "rbxassetid://120771723652834",
        ManaCost = 20,
        Cooldown = 3,
        Damage = 2.5,
        Values = {
            Percent = "3%",
            Heal = 3,
            Empty = 5,
            Turns = 2
        }
    },
    OssSentenceFall = {
        Reach = "Melee",
        Name = "The Sentence Falls",
        Description = "Brings the scythe down on the sentenced hero for {Damage} damage, {Mark} more for each lit mark of the Rite.",
        Image = "",
        ManaCost = 0,
        Damage = 11,
        Values = {
            Mark = "15%",
            Percent = 15,
            ManyShare = 50
        }
    },
    OssRaiseChant = {
        Reach = "Self",
        Name = "Raise the Chant",
        Description = "Raises the scythe over the circle. Every other Mawsworn starts a chant at once.",
        Image = "",
        ManaCost = 10,
        Cooldown = 5,
        SelfCast = true
    },
    MawCoilAnswers = {
        Reach = "Ground",
        Name = "The Coil Answers",
        Description = "When every mark of the Rite is lit, a serpent coil rises under the party: {Damage} magic damage to every hero and {@Weakness} for {Turns} turn. Then the marks go dark.",
        Image = "",
        Shape = "Party",
        ManaCost = 0,
        Damage = 2.5,
        Values = {
            Turns = 1,
            OssarchDamage = 4.5,
            OssarchMend = 10
        }
    },
    BarrowLash = {
        Reach = "Ranged",
        Name = "Grave Lash",
        Description = "He points his lantern and his Barrow Knight and Barrow Marksman strike one hero together, adding a {@SoulChain}. With his dead down he lashes the hero himself for {Damage} damage.",
        Image = "rbxassetid://91489268298841",
        ManaCost = 0,
        Damage = 4,
        DamageType = "Physical",
        Values = {
            Chains = 1
        }
    },
    BarrowSpear = {
        Reach = "Ranged",
        Name = "Ghastly Spear",
        Description = "Draws a spear of soul light from his lantern and throws it for {Damage} magic damage and a {@SoulChain}. The hero is Haunted: at the start of his next turn his dead strike them again.",
        Image = "rbxassetid://109422904037453",
        ManaCost = 15,
        Cooldown = 1,
        Damage = 6,
        DamageType = "Magic",
        Values = {
            Chains = 1
        }
    },
    BarrowRupture = {
        Reach = "Ranged",
        Name = "Unburden",
        Description = "Detonates every {@SoulChain} on the party: {PerChain} magic damage per chain on each hero. The chains are used up, except during your Soulscape.",
        Image = "rbxassetid://126597583768405",
        Shape = "Party",
        ManaCost = 20,
        Cooldown = 3,
        Damage = 2.5,
        DamageType = "Magic",
        AllTargets = true,
        Values = {
            PerChain = 2.5
        }
    },
    BarrowBulwark = {
        Reach = "Self",
        Name = "Bulwark Invoke",
        Description = "His Barrow Knight covers him. He takes {Percent}% less damage for {Turns} turns. Breaking the Knight\'s thread ends it.",
        Image = "rbxassetid://109345574746744",
        ManaCost = 10,
        Cooldown = 3,
        SelfCast = true,
        Values = {
            Percent = 35,
            Turns = 2
        }
    },
    BarrowEmpower = {
        Reach = "Self",
        Name = "Empower",
        Description = "One of his dead takes a form for {Turns} turns: the Knight a greatsword, the Marksman a heavy bow. Its strikes deal {FormPercent}% more damage.",
        Image = "rbxassetid://106945051308884",
        ManaCost = 15,
        Cooldown = 3,
        SelfCast = true,
        Values = {
            Turns = 3,
            FormPercent = 50
        }
    },
    BarrowSoulTheft = {
        Reach = "Ranged",
        Name = "Soul Theft",
        Description = "Tears the soul out of the most chained hero. They are left {@Weakness} ({Percent}% less damage) for {Turns} turns, and their Stolen Soul fights for him, replaying their last attack. Destroy the soul to end the {@Weakness} and heal them.",
        Image = "rbxassetid://82271429175529",
        ManaCost = 25,
        Cooldown = 4,
        Values = {
            Percent = 30,
            Turns = 3
        }
    },
    BarrowRises = {
        Reach = "Self",
        Name = "The Barrow Rises",
        Description = "At half health the barrow wakes. His fallen dead return, and his soul lantern is set down on the floor. While it burns he raises a Barrow Thrall each turn, up to two. Break the lantern to stop him and stagger him.",
        Image = "rbxassetid://137284469555303",
        ManaCost = 0,
        SelfCast = true
    },
    BarrowRaise = {
        Reach = "Ranged",
        Name = "Raise the Barrow",
        Description = "Raises a Barrow Thrall from the floor, then his dead strike one hero.",
        Image = "rbxassetid://137284469555303",
        ManaCost = 0
    },
    BarrowSlash = {
        Reach = "Melee",
        Name = "Barrow Slash",
        Description = "A grave-cold sword cut for {Damage} physical damage.",
        Image = "rbxassetid://108196548503087",
        ManaCost = 0,
        Damage = 3.5,
        DamageType = "Physical",
        Values = {
            Form = 1.5
        }
    },
    BarrowArrow = {
        Reach = "Ranged",
        Name = "Barrow Arrow",
        Description = "A pale arrow for {Damage} physical damage.",
        Image = "rbxassetid://123800831478145",
        ManaCost = 0,
        Damage = 3,
        DamageType = "Physical",
        Values = {
            Form = 1.5
        }
    },
    BarrowThrallBolt = {
        Reach = "Ranged",
        Name = "Grave Bolt",
        Description = "A cold wisp for {Damage} magic damage.",
        Image = "",
        ManaCost = 0,
        Damage = 3,
        DamageType = "Magic"
    },
    BarrowSoulEcho = {
        Reach = "Ranged",
        Name = "Echo",
        Description = "Replays the stolen hero\'s last attack at another hero for {Share}% of its damage (at least {Min}). It fades after {Turns} turns.",
        Image = "rbxassetid://82271429175529",
        ManaCost = 0,
        Values = {
            Share = 60,
            Min = 3,
            Turns = 2
        }
    },
    PuppetCover = {
        Reach = "Self",
        Name = "Cover",
        Description = "Brace with {@Guard} and stand over the one who holds your strings until your next turn.",
        Image = "rbxassetid://70570112482686",
        ManaCost = 0,
        SelfCast = true
    },
    SlingerTwinShot = {
        Reach = "Ranged",
        Name = "Twin Shot",
        Description = "Two quick shots for {Shot:Damage} each.",
        Image = "rbxassetid://117473903778955",
        ManaCost = 0,
        Damage = 5,
        DamageType = "Physical",
        Values = {
            Shot = 2.5
        }
    },
    SlingerLiveWire = {
        Reach = "Self",
        Name = "Live Wire",
        Description = "Stands Charged until his next turn. The first hero to hit him is struck by lightning for {Counter:Damage}, and he acts right after.",
        Image = "rbxassetid://82634164576670",
        ManaCost = 10,
        Cooldown = 3,
        SelfCast = true,
        Values = {
            Counter = 4
        }
    },
    SlingerArcRound = {
        Reach = "Ranged",
        Name = "Arc Round",
        Description = "A charged round for {Damage} magic damage that arcs to another hero for {Arc} of that.",
        Image = "rbxassetid://102760458891208",
        ManaCost = 15,
        Cooldown = 2,
        Damage = 6,
        DamageType = "Magic",
        Values = {
            Arc = 0.75
        }
    },
    SlingerFanTheHammer = {
        Reach = "Ranged",
        Name = "Fan the Hammer",
        Description = "Fires {Base} shots plus one for each {@Discharge}, spread across the party, {Shot:Damage} each. Spends his Discharge.",
        Image = "rbxassetid://117029647521742",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 2,
        DamageType = "Physical",
        Values = {
            Shot = 2,
            Base = 3
        }
    },
    SlingerThunderclap = {
        Reach = "Ranged",
        Name = "Thunderclap",
        Description = "Both guns at the sky: lightning strikes every hero for {Damage} magic damage and leaves them {@Shocked}.",
        Image = "rbxassetid://73639004611216",
        ManaCost = 25,
        Cooldown = 3,
        AllTargets = true,
        Damage = 2.5,
        DamageType = "Magic",
        Values = {
            Turns = 1
        }
    },
    SlingerStormbringer = {
        Reach = "Self",
        Name = "Stormbringer",
        Description = "Below {Below} health he calls the storm for the rest of the fight: every hit adds lightning, he reloads faster and he takes two actions a turn.",
        Image = "rbxassetid://136971848730092",
        ManaCost = 0,
        SelfCast = true,
        Values = {
            Below = "66%"
        }
    },
    SlingerQuickdraw = {
        Reach = "Ranged",
        Name = "Quickdraw",
        Description = "On every hero\'s turn he reloads. If the cylinder fills before that hero acts, he fires {Shots} shots at them for {Damage} each until they act.",
        Image = "rbxassetid://117029647521742",
        Hidden = true,
        ManaCost = 0,
        Damage = 1,
        DamageType = "Physical",
        Values = {
            Shots = 8
        }
    },
    KnellBackhand = {
        Reach = "Melee",
        Name = "Backhand",
        Description = "A sweeping backhand for {Damage} damage. Goes for a {@Marked} hero first.",
        Image = "",
        ManaCost = 0,
        Damage = 8
    },
    KnellHammerfall = {
        Reach = "Melee",
        Name = "Hammerfall",
        Shape = "Sweep",
        Description = "Brings both fists down on a hero and their neighbours for {Damage} damage. The hero struck is {@Dazed} for {Turns} turn.",
        Image = "",
        ManaCost = 20,
        Cooldown = 3,
        Damage = 7.5,
        Values = {
            Turns = 1
        }
    },
    KnellBellLash = {
        Reach = "Ranged",
        Name = "Bell-rope Lash",
        Description = "Lashes a hero with the bell rope and hauls on it for {Damage} damage, leaving them {@Marked} with {Stacks} Marks. His backhand finds them next.",
        Image = "",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 5.5,
        Values = {
            Stacks = 2,
            Turns = 3
        }
    },
    KnellToll = {
        Reach = "Ranged",
        Name = "Toll",
        Description = "At the end of each of his turns the bell tolls, and every {@Resonating} hero takes {Damage} damage. On the third toll he gathers the Great Knell.",
        Image = "",
        ManaCost = 0,
        Cooldown = 0,
        Damage = 3.5
    },
    KnellGreatKnell = {
        Reach = "Ranged",
        Name = "The Great Knell",
        Shape = "Party",
        Description = "After the third toll the bell gathers. On his next turn it rings out over the whole party for {Damage} damage and leaves every hero {@Resonating} for {Turns} turns. Once the bell has cracked, the Great Knell also shakes every soul into another hero\'s body again. Dealing an eighth of his health before then muffles it: the count resets and he is {@Vulnerable} until his next turn.",
        Image = "",
        ManaCost = 0,
        Cooldown = 0,
        Damage = 11.5,
        Values = {
            Turns = 2
        }
    },
    KnellPhaseShift = {
        Reach = "Self",
        Name = "The Bell Cracks",
        SelfCast = true,
        Description = "At half health the roof caves in and he tears the clapper out of his bell. The peal leaves every hero {@Resonating} for {Turns} turns and, with two or more players, swaps every soul into another hero\'s body. He fights with the clapper as a flail, and the cracked bell tolls twice each turn.",
        Image = "",
        ManaCost = 0,
        Cooldown = 0,
        Values = {
            Turns = 2
        }
    },
    KnellSoulPeal = {
        Reach = "Ranged",
        Name = "Soul Peal",
        SelfCast = true,
        Description = "When the bell cracks, and each time the cracked bell rings the Great Knell, a peal knocks every hero\'s soul loose and drops it into another hero\'s body. Each player controls a different hero, with all of that hero\'s moves, until the fight ends or the souls are shaken again. Only with two or more players.",
        Image = "",
        ManaCost = 0,
        Cooldown = 0
    },
    KnellClapperSwing = {
        Reach = "Melee",
        Name = "Clapper Swing",
        Description = "Swings the torn clapper low across the front for {Damage} damage, clipping a hero beside them for {Splash:Damage}.",
        Image = "",
        ManaCost = 0,
        Damage = 9,
        Values = {
            Splash = 4
        }
    },
    ThrallSwipe = {
        Reach = "Melee",
        Name = "Gnarled Swipe",
        Description = "A crushing swing of its amber maul for {Damage} damage. Goes for {@Amberglazed} heroes first.",
        Image = "",
        ManaCost = 0,
        Damage = 2.5
    },
    ThrallResinFling = {
        Reach = "Ranged",
        Name = "Resin Fling",
        Description = "Flings a glob of hot resin at a hero and their neighbours for {Damage} damage, leaving them {@Sundered} for {Turns} turn.",
        Image = "",
        ManaCost = 15,
        Cooldown = 4,
        Damage = 1.5,
        Shape = "Sweep",
        Values = {
            Turns = 1
        }
    },
    ThrallAmberLink = {
        Reach = "Self",
        Name = "Amber Link",
        Description = "Threads its amber into its most hurt ally for {Turns} rounds. The ally takes {Ward} less physical damage, but the Thrall\'s own ward thins to {Thin}.",
        Image = "",
        ManaCost = 10,
        Cooldown = 3,
        SelfCast = true,
        Values = {
            Turns = 2,
            Ward = "60%",
            Thin = "30%"
        }
    },
    ThrallAmberFlare = {
        Reach = "Self",
        Name = "Flaring",
        Description = "After its attack, its amber gathers light and it marks a hero and their neighbours. Amber Flare hits them next turn. Hits alone won\'t stop it: shatter its amber, or Daze, Freeze, Bind or Cocoon it, to snuff it out.",
        Image = "",
        ManaCost = 0,
        Cooldown = 4,
        SelfCast = true
    },
    ThrallFlareRelease = {
        Reach = "Ranged",
        Name = "Amber Flare",
        Description = "A burst of amber light on every marked hero for {Damage} magic damage, leaving them {@Amberglazed} for {Turns} turns.",
        Image = "",
        ManaCost = 0,
        Damage = 2,
        Values = {
            Turns = 2
        }
    },
    EelSnap = {
        Reach = "Melee",
        Name = "Snap",
        Description = "A lunging bite for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 2.5
    },
    EelTailSplash = {
        Reach = "Ranged",
        Name = "Tail Splash",
        Description = "Slaps a sheet of black water over a hero and their neighbours for {Damage} damage, leaving them {@Soaked} for {Turns} turns.",
        Image = "",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 1.5,
        Shape = "Sweep",
        Values = {
            Turns = 3
        }
    },
    EelCharging = {
        Reach = "Self",
        Name = "Charging",
        Description = "After its attack, its lanterns light one by one and it marks a hero. Galvanic Arc hits them next turn. A hit for 30% of its health, or Dazed, Frozen, Bound or Cocooned, shorts it out.",
        Image = "",
        ManaCost = 0,
        Cooldown = 4,
        SelfCast = true
    },
    EelGalvanicArc = {
        Reach = "Ranged",
        Name = "Galvanic Arc",
        Description = "A bolt for {Damage} damage that jumps to every other {@Soaked} hero for {Jump:Damage}. Every hero it touches dries off.",
        Image = "",
        ManaCost = 0,
        Damage = 4,
        Values = {
            Jump = 1.5
        }
    },
    StormGalvanicArc = {
        Reach = "Ranged",
        Name = "Galvanic Arc",
        Description = "A bolt from the storm for {Damage} damage that jumps to every other hero: {Jump:Damage} to a {@Soaked} hero, {StormJump:Damage} to a dry one. Every hero it touches dries off.",
        Image = "",
        ManaCost = 0,
        Damage = 4,
        Values = {
            Jump = 1.5,
            StormJump = 0.75
        }
    },
    BruteMaceStrike = {
        Image = "",
        Reach = "Melee",
        Name = "Mace Strike",
        Description = "A heavy overhead swing of its morningstar for {Damage} damage.",
        ManaCost = 0,
        Damage = 4,
        Values = {}
    },
    BruteSkullCrackWindup = {
        Image = "",
        Reach = "Self",
        Name = "Skull Crack",
        SelfCast = true,
        Description = "After its attack, raises its mace over a hero. Skull Crack lands on them next turn.",
        ManaCost = 0,
        Cooldown = 4,
        Values = {}
    },
    BruteSkullCrack = {
        Image = "",
        Reach = "Melee",
        Name = "Skull Crack",
        Description = "After an attack, raises its mace over a hero, then brings it down on its next turn for {Damage} damage and knocks their next turn back {Places} place in the turn order. A hit for 30% of its health, or Dazed, Frozen, Bound or Cocooned, breaks it.",
        ManaCost = 0,
        Damage = 8,
        Values = {
            Places = 1
        }
    },
    UndercoilBlightwater = {
        Reach = "Self",
        Name = "Blightwater",
        Description = "Blight drips from its jaws, and it still acts that turn. Every second round a marked hero is {@Poison}ed, and Rot\'s Gaze seeks a Venomed hero first.",
        Image = "rbxassetid://85399152708734",
        ManaCost = 0,
        SelfCast = true,
        FreeAction = true,
        Domain = "Blightwater"
    },
    LurecrawlerGnash = {
        Reach = "Melee",
        Name = "Gnash",
        Description = "Scuttles in and bites a hero for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 3
    },
    LurecrawlerLure = {
        Reach = "Ranged",
        Name = "Lure",
        Description = "Flares its lure at a hero, leaving them {@Lured} for {Turns} turn. On its next turn it drops on them, unless that hero hits it first.",
        Image = "",
        ManaCost = 15,
        Cooldown = 3,
        Values = {
            Turns = 1
        }
    },
    LurecrawlerAmbushDrop = {
        Reach = "Melee",
        Name = "Ambush Drop",
        Description = "Leaps onto a {@Lured} hero for {Damage} damage. {@Guard} halves it.",
        Image = "",
        ManaCost = 0,
        Damage = 5
    },
    ForemanPickStrike = {
        Reach = "Melee",
        Name = "Pick Strike",
        Description = "Swings his heavy pick into a hero for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 5.5
    },
    ForemanLampMark = {
        Reach = "Ranged",
        Name = "Lamp Mark",
        Description = "Fixes his helmet lamp on a hero, leaving them {@Spotlit} for {Turns} turns. Every enemy goes for them first.",
        Image = "",
        ManaCost = 10,
        Cooldown = 3,
        Values = {
            Turns = 2
        }
    },
    ForemanCaveIn = {
        Reach = "Ranged",
        Name = "Cave-In",
        Description = "Answers his Brace! order. He drives his pick into the wall and rock comes down on every hero for {Damage} damage. A hero who is Guarding braces and takes only {GuardShare}% of it.",
        Image = "",
        Shape = "Party",
        ManaCost = 0,
        Damage = 5.5,
        Values = {
            GuardShare = 50
        }
    },
    ForemanLampStrike = {
        Reach = "Melee",
        Name = "Lamp Strike",
        Description = "Answers his Lamp\'s On You order: his pick comes down on the {@Spotlit} hero for {Damage} damage. If another hero is Guarding, they cover and take the blow instead. A covering or Guarding hero takes only {CoverShare}%.",
        Image = "",
        ManaCost = 0,
        Damage = 9.5,
        Values = {
            CoverShare = 50
        }
    },
    ForemanShiftChange = {
        Reach = "Self",
        Name = "Shift Change",
        Description = "Answers his Shift Change order: the cocoon he called up splits open and a Rootbound Delver rises. Break the cocoon first and its roots snap back at whoever broke it for {Lash} damage.",
        Image = "",
        ManaCost = 0,
        SelfCast = true,
        Values = {
            Lash = 1.5
        }
    },
    ForemanRootMaul = {
        Reach = "Melee",
        Name = "Root Maul",
        Description = "Once the Heart wakes, he brings his rooted arm down on a hero for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 7
    },
    ForemanSapSurge = {
        Reach = "Ground",
        Name = "Sap Surge",
        Description = "Once the Heart wakes, sap floods along the root under a hero and the heroes beside them, {Damage} damage each, {BulbBonus}% more for every sap bulb standing.",
        Image = "",
        Shape = "Sweep",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 2.5,
        Values = {
            BulbBonus = 50
        }
    },
    ForemanUndertow = {
        Reach = "Ground",
        Name = "Undertow Grasp",
        Description = "Once the Heart wakes, a root drags at a hero for {Damage} damage and leaves them {@Soaked} for {Turns} turns. It goes for a Soaked hero first and hits them {SoakedBonus}% harder.",
        Image = "",
        ManaCost = 10,
        Cooldown = 3,
        Damage = 2,
        Values = {
            Turns = 2,
            SoakedBonus = 75
        }
    },
    ForemanOldShoring = {
        Reach = "Self",
        Name = "Old Shoring",
        Description = "Strikes the rotten shoring. Every second round timbers come down on a marked hero for {Percent} of their max health. A hero who Guards steps clear, and the timbers land on a Delver instead.",
        Image = "",
        ManaCost = 0,
        SelfCast = true,
        Domain = "Shoring",
        Values = {
            Percent = "20%"
        }
    },
    DelverPickSwing = {
        Reach = "Melee",
        Name = "Pick Swing",
        Description = "Brings its rusted pick down on a hero for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 2.5
    },
    SiltGaffHook = {
        Reach = "Melee",
        Name = "Gaff Hook",
        Description = "Brings its gaff down on a hero and hooks them for {Damage} damage.",
        Image = "rbxassetid://128377623949906",
        ManaCost = 0,
        Damage = 2.5
    },
    SiltSpikeThrust = {
        Reach = "Melee",
        Name = "Spike Thrust",
        Description = "Lunges with its gaff\'s spike for {Damage} damage. If the hero is {@Rooted}, it wrenches the spike free for another {Damage}.",
        Image = "rbxassetid://100741651127148",
        ManaCost = 0,
        Cooldown = 2,
        Damage = 2.5
    },
    DelverRootLash = {
        Reach = "Ground",
        Name = "Root Lash",
        Description = "Drives a fist into the ground. Roots burst under a hero and the hero beside them for {Damage} damage each, and the first is {@Rooted} for {Turns} turns.",
        Image = "",
        Shape = "Cleave",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 2,
        Values = {
            Turns = 2
        }
    },
    TendrilBloom = {
        Reach = "Ranged",
        Name = "Blight Bloom",
        Description = "The bud bursts over the whole party: {Damage} damage to every hero and {@Blighted} for {Turns} turns. Its move at 3 Growth, and the bloom spends all of it.",
        Image = "",
        Shape = "Party",
        ManaCost = 0,
        Damage = 1.5,
        Values = {
            Turns = 2
        }
    },
    LeechBite = {
        Reach = "Melee",
        Name = "Bite",
        Description = "Clamps its sucker onto a hero for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 2.5
    },
    LeechLatch = {
        Reach = "Ranged",
        Name = "Latch",
        Description = "Flings a small leech onto a hero. It stays {@Latched}, draining {Drain} health a turn into the Leech, until {@Guard} scrapes it off, a cleanse removes it or the Leech dies. Up to {Max} at once.",
        Image = "",
        ManaCost = 15,
        Cooldown = 2,
        Values = {
            Drain = 1,
            Max = 2
        }
    },
    WraithUndertow = {
        Reach = "Melee",
        Name = "Undertow",
        Description = "Drags a hero under the black water for {Damage} damage, leaving them {@Soaked} for {Turns} turns.",
        Image = "",
        ManaCost = 0,
        Damage = 2.5,
        Values = {
            Turns = 2
        }
    },
    WraithReflection = {
        Reach = "Ranged",
        Name = "Reflection",
        Description = "Throws the last move a hero used on it back at half power, in the same shape.",
        Image = "",
        ManaCost = 0,
        Cooldown = 1,
        Values = {
            Power = 0.5
        }
    },
    WraithGrip = {
        Reach = "Melee",
        Name = "Drowning Grip",
        Description = "Presses a hero down into the black water for {Damage} magic damage. A {@Soaked} hero is left {@Drowning}: no Guard and no dodging until after their next turn.",
        Image = "",
        ManaCost = 0,
        Cooldown = 3,
        Damage = 2,
        Values = {
            Turns = 1
        }
    },
    WraithStillSurface = {
        Reach = "Self",
        SelfCast = true,
        Name = "Still Surface",
        Description = "Goes still as the pool until its next turn. The first hero to strike it takes half the hit back at once, up to {Cap}.",
        Image = "",
        ManaCost = 0,
        Cooldown = 3,
        Values = {
            Power = 0.5,
            Cap = 6
        }
    },
    LeechSwell = {
        Reach = "Self",
        Name = "Swell",
        Description = "After its attack, swells over the heroes its leeches ride. Feeding Frenzy follows next turn.",
        Image = "",
        ManaCost = 0,
        Cooldown = 0,
        SelfCast = true
    },
    LeechFrenzy = {
        Reach = "Ranged",
        Name = "Feeding Frenzy",
        Description = "Swells at the end of an attack, then on its next turn every leech it has set feeds at once: each {@Latched} hero loses {Drain} health per leech, and the Leech heals for all of it. A hit for 30% of its health, or Dazed, Frozen, Bound or Cocooned, breaks it.",
        Image = "",
        ManaCost = 0,
        Cooldown = 3,
        Values = {
            Drain = 1.5
        }
    },
    LeechThinBlood = {
        Reach = "Melee",
        Name = "Thin Blood",
        Description = "Bites a hero for {Damage} damage and thins their blood, leaving them {@Thinned} for {Turns} turns.",
        Image = "",
        ManaCost = 0,
        Cooldown = 3,
        Damage = 2,
        Values = {
            Turns = 2
        }
    },
    DelverPinPry = {
        Reach = "Melee",
        Name = "Pin and Pry",
        Description = "Drives its pick into a hero for {Damage} damage. If the hero is {@Rooted}, it pries the pick back out for another {Damage}.",
        Image = "",
        ManaCost = 0,
        Cooldown = 2,
        Damage = 2.5
    },
    DelverGraveDirt = {
        Reach = "Ranged",
        Name = "Grave Dirt",
        Description = "Scoops up a fistful of grave dirt and flings it in a hero\'s eyes for {Damage} damage, leaving them {@Blinded} for {Turns} turn.",
        Image = "",
        ManaCost = 0,
        Cooldown = 3,
        Damage = 1.5,
        Values = {
            Turns = 1
        }
    },
    MurkwyrmCrush = {
        Reach = "Melee",
        Name = "Crushing Bite",
        Description = "Bites down on a hero for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 6
    },
    MurkwyrmTailLash = {
        Reach = "Ranged",
        Name = "Tail Lash",
        Description = "Sweeps its tail through a hero and their neighbours for {Damage} damage. The hero struck is {@Mired}.",
        Image = "",
        ManaCost = 0,
        Damage = 2,
        Cooldown = 2,
        Shape = "Sweep"
    },
    MurkwyrmCall = {
        Reach = "Self",
        Name = "Call of the Deep",
        Description = "Once, at half health: calls the sunken heads back up at {Percent}% health.",
        Image = "",
        ManaCost = 0,
        Values = {
            Percent = 60
        }
    },
    MurkwyrmFlood = {
        Reach = "Ranged",
        Name = "The Deep Rises",
        Description = "Floods the Wallow. Every hero takes {Damage} damage and is {@Soaked}.",
        Image = "",
        ManaCost = 0,
        Damage = 1,
        Shape = "Party",
        Values = {
            Turns = 3
        }
    },
    SnapjawSnap = {
        Reach = "Melee",
        Name = "Snap",
        Description = "Snaps at a hero for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 3
    },
    SnapjawEyes = {
        Reach = "Ranged",
        Name = "Eyes in the Water",
        Description = "Fixes its eyes on a hero. Next turn it drags them under.",
        Image = "",
        ManaCost = 0,
        Cooldown = 3
    },
    WyrmDragUnder = {
        Reach = "Melee",
        Name = "Drag Under",
        Description = "Drags a hero under for {Damage} damage. They\'re {@Held} until the grip breaks.",
        Image = "",
        ManaCost = 0,
        Damage = 1.5,
        Cooldown = 2
    },
    WyrmDeathRoll = {
        Reach = "Ranged",
        Name = "Death Roll",
        Description = "Rolls with the held hero for {Damage} damage and lets go. They\'re {@Dazed}, {@Soaked} and {@Mired}.",
        Image = "",
        ManaCost = 0,
        Damage = 8,
        Values = {
            Dazed = 2,
            Soaked = 2,
            Mired = 2
        }
    },
    MirejawSpit = {
        Reach = "Ranged",
        Name = "Bog Spit",
        Description = "Spits black water at a hero for {Damage} damage, leaving them {@Soaked}.",
        Image = "",
        ManaCost = 0,
        Damage = 2.5,
        Values = {
            Turns = 2
        }
    },
    GloamjawBile = {
        Reach = "Ranged",
        Name = "Bile Spit",
        Description = "Spits black bile at a dry hero for {Damage} damage, leaving them {@Soaked} for longer.",
        Image = "rbxassetid://109763349414488",
        ManaCost = 10,
        Cooldown = 2,
        Damage = 3,
        Values = {
            Turns = 3
        }
    },
    MirejawChurn = {
        Reach = "Ranged",
        Name = "Churn the Mire",
        Description = "Churns the mud. Every hero takes {Damage} damage and is {@Mired}.",
        Image = "",
        ManaCost = 0,
        Damage = 1,
        Cooldown = 4,
        Shape = "Party",
        Values = {
            Turns = 2
        }
    },
    MirejawGulp = {
        Reach = "Self",
        Name = "Sap Gulp",
        Description = "Gulps rootlight sap and feeds it to the most hurt head, healing {Percent}% of its health.",
        Image = "",
        ManaCost = 0,
        Cooldown = 3,
        Values = {
            Percent = 18
        }
    },
    WickmothWingBuffet = {
        Reach = "Melee",
        Name = "Wing Buffet",
        Description = "Beats its dusty wings into a hero for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 2
    },
    WickmothDrawnToLight = {
        Reach = "Ranged",
        Name = "Drawn to Light",
        Description = "Steals the newest buff from the hero carrying the most and turns it into {@Glimmer}. A hero holding {@Guard} hides their light.",
        Image = "",
        ManaCost = 15,
        Cooldown = 2,
        Values = {}
    },
    WickmothDustFlurry = {
        Reach = "Ranged",
        Name = "Dust Flurry",
        Description = "Fans wing dust over a hero and their neighbours for {Damage} damage, leaving them {@Weakness} for {Turns} turn.",
        Image = "",
        ManaCost = 20,
        Cooldown = 4,
        Damage = 1.5,
        Shape = "Sweep",
        Values = {
            Turns = 1
        }
    },
    LampwhelkShellBash = {
        Reach = "Melee",
        Name = "Shell Bash",
        Description = "Swings its lantern shell down on a hero for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 2.5
    },
    LampwhelkSnuff = {
        Reach = "Ranged",
        Name = "Snuff",
        Description = "Eats the light of a hero\'s ready move with the longest cooldown, leaving it {@Hushed} on their next turn. In the Gloom it Hushes a hero beside them too.",
        Image = "",
        ManaCost = 15,
        Cooldown = 3,
        Values = {}
    },
    CraybackCutter = {
        Reach = "Melee",
        Name = "Cutter",
        Description = "Snips at a hero with its thin cutter claw for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 2.5
    },
    CraybackRaiseClaws = {
        Reach = "Self",
        Name = "Raise Claws",
        Description = "After its attack, raises its crusher over a hero. Crush lands on them next turn.",
        Image = "",
        ManaCost = 0,
        Cooldown = 0
    },
    CraybackCrush = {
        Reach = "Melee",
        Name = "Crush",
        Description = "After an attack, raises its crusher over a hero, then brings it down on its next turn for {Damage} damage. A hero who is Guarding gets pried open: the hit can\'t be blocked, deals {Bonus} more and leaves them {@Vulnerable} for {Turns} turn. A hit for 30% of its health, or Dazed, Frozen, Bound or Cocooned, breaks it.",
        Image = "",
        ManaCost = 0,
        Cooldown = 2,
        Damage = 4.5,
        Values = {
            Bonus = "100%",
            Turns = 1
        }
    },
    CraybackSiltSweep = {
        Reach = "Melee",
        Name = "Silt Sweep",
        Description = "Flicks its tail through the silt at a hero and their neighbours for {Damage} damage, leaving them {@Rooted} for {Turns} turns.",
        Image = "",
        ManaCost = 20,
        Cooldown = 4,
        Damage = 1.5,
        Shape = "Sweep",
        Values = {
            Turns = 2
        }
    },
    VeinheartSapSpit = {
        Reach = "Ranged",
        Name = "Sap Spit",
        Description = "Spits hot root sap at a hero for {Damage} magic damage.",
        Image = "",
        ManaCost = 0,
        Damage = 2,
        DamageType = "Magic"
    },
    VeinheartVeinPulse = {
        Reach = "Ranged",
        Name = "Vein Pulse",
        Shape = "Party",
        Description = "Only when it has nothing left to link: a pulse through the roots hits every hero for {Damage} magic damage.",
        Image = "",
        ManaCost = 20,
        Cooldown = 4,
        Damage = 1,
        DamageType = "Magic"
    },
    LampwhelkSlimeSpit = {
        Reach = "Ranged",
        Name = "Slime Spit",
        Description = "Spits slime over a hero and their neighbours for {Damage} damage, leaving them {@Soaked} for {Turns} turns.",
        Image = "",
        ManaCost = 20,
        Cooldown = 4,
        Damage = 1.5,
        Shape = "Sweep",
        Values = {
            Turns = 2
        }
    },
    ThornseerGlare = {
        Name = "Glare",
        Description = "A thin beam from the eye for {Damage} magic damage. After Full Bloom it strikes twice.",
        Image = "rbxassetid://115049900468208",
        ManaCost = 0,
        Damage = 6,
        Reach = "Ranged"
    },
    ThornseerRake = {
        Name = "Thorn Rake",
        Description = "The claw rakes up to two heroes side by side for {Damage} damage each and leaves them {@Bleed}ing.",
        Image = "rbxassetid://109966224721436",
        ManaCost = 0,
        Damage = 5,
        Cooldown = 2,
        Reach = "Melee",
        Values = {
            Bleed = 1
        }
    },
    ThornseerSnap = {
        Name = "Snap",
        Description = "The flytrap snaps shut on a hero for {Damage} damage and leaves them {@Dazed}. A Guarding hero isn\'t Dazed.",
        Image = "rbxassetid://73543496011115",
        ManaCost = 0,
        Damage = 10,
        Cooldown = 2,
        Reach = "Melee",
        Values = {
            Dazed = 1
        }
    },
    ThornseerRoots = {
        Name = "Grasping Roots",
        Description = "The claw slams the floor and roots burst up under up to two heroes for {Damage} damage. They\'re {@Rooted} and can\'t Guard, and the moss creeps on ({@Overgrowth}).",
        Image = "rbxassetid://114770835790101",
        ManaCost = 0,
        Damage = 4,
        Cooldown = 3,
        Reach = "Ground",
        Values = {
            Rooted = 2,
            Overgrowth = 1
        }
    },
    ThornseerSporeVeil = {
        Name = "Spore Veil",
        Description = "The husks puff spores over the party: {Damage} magic damage and a stack of {@Overgrowth} to every hero not Guarding.",
        Image = "rbxassetid://99345306455200",
        ManaCost = 0,
        Damage = 3,
        Cooldown = 3,
        Shape = "Party",
        Reach = "Ranged",
        Values = {
            Overgrowth = 1
        }
    },
    ThornseerSweep = {
        Name = "Sweeping Gaze",
        Description = "Once Uprooted, the eye sweeps the line for {Damage} magic damage to each hero. The first Guarding hero stops the beam. Alone, it sweeps you twice for {Solo}.",
        Image = "rbxassetid://124941300354774",
        ManaCost = 0,
        Damage = 5,
        Cooldown = 3,
        Shape = "Party",
        Reach = "Ranged",
        Values = {
            Solo = 4
        }
    },
    ThornseerStareWind = {
        Name = "The Eye Fixes",
        Description = "The eye narrows on a hero, and the Long Stare comes next turn. Deal {Break} of its health before then to blind the eye.",
        Image = "rbxassetid://74354568489166",
        ManaCost = 0,
        Reach = "Ranged",
        Values = {
            Break = "13%"
        }
    },
    ThornseerStare = {
        Name = "The Long Stare",
        Description = "The fixed eye fires for {Damage} magic damage. Cover moves it.",
        Image = "rbxassetid://112308975732144",
        ManaCost = 0,
        Damage = 14,
        Cooldown = 3,
        Reach = "Ranged"
    },
    ThornseerSwallowWind = {
        Name = "It Hungers",
        Description = "The trap gapes at the hero with the most moss on them, and swallows next turn.",
        Image = "rbxassetid://134234713518135",
        ManaCost = 0,
        Reach = "Melee"
    },
    ThornseerSwallow = {
        Name = "Swallow",
        Description = "The trap bites for {Damage} damage and swallows the hero, who takes {Digest} a turn inside for up to two turns. Guard to pull free. Deal {Break} of its health to make it spit them out and numb the trap. The swallowed hero\'s turn is a Struggle that breaks out.",
        Image = "rbxassetid://96927176859930",
        ManaCost = 0,
        Damage = 7,
        Reach = "Melee",
        Values = {
            Digest = 3,
            Break = "12%"
        }
    },
    ThornseerRoot = {
        Name = "The Lurking Root",
        Description = "A root bursts up behind a hero and hooks them.",
        Image = "rbxassetid://95271332452481",
        ManaCost = 0,
        Damage = 10,
        Reach = "Ground"
    },
    ThornseerDrip = {
        Reach = "Self",
        Name = "Drip of the Deep",
        Description = "Black water gathers in its roots, and it still acts that turn. Every second round a marked hero takes {Damage} damage and is {@Soaked}.",
        Image = "rbxassetid://138861487607868",
        ManaCost = 0,
        Damage = 3,
        SelfCast = true,
        FreeAction = true,
        Domain = "Deep"
    },
    UndercoilBite = {
        Name = "Bite",
        Description = "Strikes down onto a hero for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 4,
        Reach = "Melee"
    },
    UndercoilVenom = {
        Name = "Venom Bloom",
        Description = "Slams its open jaws down on the line and drags them through a hero and their neighbours for {Damage} damage. They\'re {@Poison} for {Turns} turns.",
        Image = "",
        ManaCost = 0,
        Damage = 5,
        Cooldown = 3,
        Shape = "Sweep",
        Reach = "Melee",
        Values = {
            Turns = 3
        }
    },
    UndercoilVenomWind = {
        Name = "Venom Bloom",
        Description = "Drops its open jaws onto the ledge in front of a hero, dripping. On its next turn it sweeps them through the line. Break the fangs first to stop it.",
        Image = "",
        ManaCost = 0,
        Cooldown = 4,
        Reach = "Self"
    },
    UndercoilDevourWind = {
        Name = "The Throat Swells",
        Description = "Lays its neck on the ledge and its throat swells with light. On its next turn it Devours the party.",
        Image = "",
        ManaCost = 0,
        Reach = "Self"
    },
    UndercoilDevour = {
        Name = "Devour",
        Description = "Swallows the whole party into the Belly Sanctum, where the Magister waits.",
        Image = "",
        ManaCost = 0,
        Shape = "Party",
        Reach = "Melee"
    },
    VaelHexBolt = {
        Name = "Hex Bolt",
        Description = "Hurls a bolt of violet light at a hero for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 3.5,
        Reach = "Ranged"
    },
    VaelVenom = {
        Name = "Stolen Venom",
        Description = "Casts the serpent\'s venom over a hero and their neighbours for {Damage} damage. They\'re {@Poison} for {Turns} turns.",
        Image = "",
        ManaCost = 0,
        Damage = 2,
        Cooldown = 3,
        Shape = "Sweep",
        Reach = "Ranged",
        Values = {
            Turns = 2
        }
    },
    UndercoilGaze = {
        Name = "Held Gaze",
        Description = "The stare breaks off and grazes every hero it was still watching.",
        Image = "",
        ManaCost = 0,
        Cooldown = 3,
        Reach = "Ranged",
        Values = {
            Turns = 3
        }
    },
    UndercoilCoil = {
        Name = "Draw the Coil",
        Description = "Draws its coil up behind the party. On its next turn it falls on every hero, and only Guard softens it. Break the coil to stop it.",
        Image = "",
        ManaCost = 0,
        Cooldown = 4,
        Reach = "Self"
    },
    UndercoilConstrict = {
        Name = "The Coil Falls",
        Description = "The drawn coil crashes down on every hero. Heroes who Guard take a third.",
        Image = "",
        ManaCost = 0,
        Shape = "Party",
        Reach = "Melee",
        Values = {
            Venom = 2
        }
    },
    UndercoilGazeWind = {
        Name = "Held Gaze",
        Description = "Lowers its head and locks eyes with a hero, two in a bigger party. Attack before its next turn and the gaze lands hard and leaves you {@Vulnerable}. Hold back and it only grazes you. Break the eyes to end it.",
        Image = "",
        ManaCost = 0,
        Cooldown = 4,
        Reach = "Self"
    },
    UndercoilQuillWind = {
        Name = "Quill Rattle",
        Description = "Raises its tail and rattles the bone quills at its tip, marking two heroes, three in a party of four. On its next turn it flings them. Guard to turn most of the volley, or break the rattle to stop it.",
        Image = "",
        ManaCost = 0,
        Cooldown = 4,
        Reach = "Self"
    },
    UndercoilQuill = {
        Name = "Quill Volley",
        Description = "Flings a spread of bone quills at every marked hero, leaving them {@Bleed}. Heroes who Guard take under a third and don\'t bleed.",
        Image = "",
        ManaCost = 0,
        Reach = "Ranged",
        Values = {
            Bleed = 2
        }
    },
    VaelGaze = {
        Name = "Stolen Gaze",
        Description = "Locks eyes with a hero through the serpent\'s stolen sight, two in a bigger party. Attack him before his next turn and the gaze lands hard and leaves you {@Vulnerable}. Hold back and it only grazes you.",
        Image = "",
        ManaCost = 0,
        Cooldown = 3,
        Reach = "Ranged",
        Values = {
            Turns = 3
        }
    },
    VaelChains = {
        Name = "Rune Chains",
        Description = "Chains a hero to a rib for {Damage} damage, two in a party of four, and calls the walls in. A {@Chained} hero can\'t Guard, and any hit aimed at the chain snaps it. When the walls close, only Guard softens them.",
        Image = "",
        ManaCost = 0,
        Damage = 2.5,
        Cooldown = 3,
        Reach = "Ranged"
    },
    VaelPuppetStrings = {
        Name = "Puppet Strings",
        Description = "Threads a violet string into a hero, two in a bigger party. Until his next turn, the next hit they land on an enemy jerks into the ally beside them instead, or back into them at half if they stand alone. Guard to slip it, or hit the string to cut it.",
        Image = "",
        ManaCost = 0,
        Cooldown = 3,
        Reach = "Ranged"
    },
    VaelRuneStorm = {
        Name = "Rune Storm",
        Description = "Burns a rune under every hero and raises a storm sigil over himself. At his next turn {Bolts} bolts strike each marked hero. Guard halves them. Break the sigil to stop the storm.",
        Image = "",
        ManaCost = 0,
        Cooldown = 4,
        Shape = "Party",
        Reach = "Ranged",
        Values = {
            Bolts = 3
        }
    },
    VaelSoulSiphon = {
        Name = "Soul Siphon",
        Description = "Tears the longest-lasting blessing off every hero and drinks it. He\'s {@Warded} for {Share}% of his health, plus any ward he tears away. A new siphon doesn\'t add to his ward.",
        Image = "",
        ManaCost = 0,
        Cooldown = 3,
        Shape = "Party",
        Reach = "Ranged",
        Values = {
            Share = 4
        }
    },
    LanternHex = {
        Name = "Lantern Hex",
        Description = "Flicks a spark of lantern-fire at a hero for {Damage} damage.",
        Image = "",
        ManaCost = 0,
        Damage = 2,
        Reach = "Ranged"
    },
    LanternMend = {
        Name = "Mend the Magister",
        Description = "Pours the lantern\'s light into Vael, healing him for {Share}% of his health.",
        Image = "",
        ManaCost = 0,
        Cooldown = 2,
        Reach = "Self",
        Values = {
            Share = 4
        }
    }
};