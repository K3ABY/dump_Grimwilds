-- Decompiled with Potassium's decompiler.

return {
    LanternLash = {
        Reach = "Ranged",
        Name = "Ghastly Assault",
        Description = "Point your lantern at up to two enemies: your Soul Marksman attacks the first, then your Soul Knight the second, and each one hit gains a {@SoulChain}. When your dead can\'t act, you strike with the lantern for {Damage} physical damage instead.",
        Image = "rbxassetid://91489268298841",
        ManaCost = 0,
        FoeTargets = 2,
        Damage = 3,
        DamageType = "Physical",
        Values = {
            Chains = 1
        }
    },
    GhastlyArmament = {
        Reach = "Ranged",
        Name = "Ghastly Armament",
        Description = "Drive a ghostly spear from your lantern into the target\'s soul for {Damage} magic damage and a {@SoulChain}. Your dead strike it at once, then for your next {Turns} turns they attack it at the end of whatever you do, unless they already acted.",
        Image = "rbxassetid://109422904037453",
        ManaCost = 12,
        Cooldown = 3,
        Damage = 8,
        DamageType = "Magic",
        Values = {
            Turns = 2,
            Chains = 1
        }
    },
    Invoke = {
        Reach = "Self",
        Name = "Invoke",
        Description = "Call on your dead: the Soul Knight shield-bashes an enemy, the Soul Marksman looses a Soulshot, or both at once. When one has fallen, the other answers every turn.",
        Image = "rbxassetid://105878545849282",
        ManaCost = 10,
        SelfCast = true,
        Picks = { "InvokeKnight", "InvokeMarksman", "InvokeBoth" },
        FusedPicks = { "InvokeMega" }
    },
    InvokeKnight = {
        Reach = "Melee",
        PickedBy = "Invoke",
        Name = "Soul Knight",
        Description = "Your Soul Knight shield-bashes the target and leaves it {@Weakness} for {Turns} turn, while your Marksman looses a Soul Arrow at it. Empowered, its tree form changes the ability: the Tower Shield stands before the party, the Greatsword rends the target\'s chains.",
        Image = "rbxassetid://109345574746744",
        ManaCost = 10,
        Cooldown = 2,
        Values = {
            Turns = 1
        }
    },
    InvokeMarksman = {
        Reach = "Ranged",
        PickedBy = "Invoke",
        Name = "Soul Marksman",
        Description = "Your Soul Marksman looses a heavy Soulshot at the target and adds a {@SoulChain}, while your Knight slashes it. Empowered, it fires three arrows and leaves the target {@Vulnerable} if all three land; a Trapper throws a bola that leaves the target and the nearest other enemy {@Tangled} instead.",
        Image = "rbxassetid://127749909374046",
        ManaCost = 10,
        Cooldown = 2
    },
    InvokeBoth = {
        Reach = "Ranged",
        PickedBy = "Invoke",
        Name = "Both",
        Description = "Your Soul Knight shield-bashes the target while your Soul Marksman looses a Soulshot at it. Empowered, each uses its tree form\'s ability.",
        Image = "rbxassetid://105878545849282",
        ManaCost = 18,
        Cooldown = 2
    },
    Unburden = {
        Reach = "Ranged",
        Name = "Unburden",
        Description = "Cash in every {@SoulChain} on every enemy. Rend detonates them for damage and gives back mana for each. Release turns them into wards for your party and mends your dead\'s {@SoulForce}. The chains are used up.",
        Image = "rbxassetid://126597583768405",
        ManaCost = 10,
        Cooldown = 3,
        Damage = 6,
        DamageType = "Magic",
        AllTargets = true,
        Choice = true,
        Picks = { "UnburdenRend", "UnburdenRelease" },
        Values = {
            PerChain = 1.5
        }
    },
    UnburdenRend = {
        Reach = "Ranged",
        PickedBy = "Unburden",
        Name = "Rend",
        Description = "Detonate every {@SoulChain} on every enemy: {Damage} magic damage plus {PerChain} per chain on that enemy. The chains are used up, and each one gives you back {Refund} mana. Shares a cooldown with Release.",
        Image = "rbxassetid://126597583768405",
        ManaCost = 10,
        Cooldown = 3,
        Damage = 10,
        DamageType = "Magic",
        AllTargets = true,
        Values = {
            PerChain = 1.5,
            Refund = 2
        }
    },
    UnburdenRelease = {
        Reach = "Self",
        PickedBy = "Unburden",
        Name = "Release",
        Description = "Release every {@SoulChain} on every enemy. Each one wards every party member for {Ward} of their max health, up to {Cap}, and mends {Mend} of each of your dead\'s {@SoulForce}. The chains are used up. Shares a cooldown with Rend.",
        Image = "rbxassetid://126597583768405",
        ManaCost = 10,
        Cooldown = 3,
        SelfCast = true,
        Values = {
            Ward = "3%",
            Cap = "30%",
            Mend = "5%",
            WardPer = 3,
            WardCap = 30,
            MendPer = 5
        }
    },
    Empower = {
        Reach = "Self",
        Name = "Empower",
        Description = "Pour your lantern\'s light into one of your dead. It\'s {@Empowered} for {Turns} of your turns: {Percent} more damage and an empowered ability.",
        Image = "rbxassetid://96624407675692",
        ManaCost = 15,
        SelfCast = true,
        Picks = { "EmpowerGreatsword", "EmpowerBulwark", "EmpowerHeavyBow", "EmpowerTrapper" },
        FusedPicks = { "EmpowerMega", "EmpowerMegaTwin" },
        Values = {
            Turns = 2,
            Percent = "65%"
        }
    },
    EmpowerKnight = {
        Reach = "Self",
        PickedBy = "Empower",
        Name = "Soul Knight",
        Description = "Your Soul Knight is {@Empowered} for {Turns} of your turns: {Percent} more damage, and its shield bash Weakens for a turn longer. Then it strikes your last target.",
        Image = "rbxassetid://106945051308884",
        ManaCost = 15,
        Cooldown = 2,
        SelfCast = true,
        Values = {
            Turns = 2,
            Percent = "65%"
        }
    },
    EmpowerMarksman = {
        Reach = "Self",
        PickedBy = "Empower",
        Name = "Soul Marksman",
        Description = "Your Soul Marksman is {@Empowered} for {Turns} of your turns: {Percent} more damage, and its Soulshot fires three arrows. Then it shoots your last target.",
        Image = "rbxassetid://127715309755624",
        ManaCost = 15,
        Cooldown = 2,
        SelfCast = true,
        Values = {
            Turns = 2,
            Percent = "65%"
        }
    },
    EmpowerGreatsword = {
        Reach = "Self",
        PickedBy = "Empower",
        Name = "Greatsword",
        Description = "Your Soul Knight takes up a greatsword and is {@Empowered} for {Turns} of your turns. It hits {Damage} harder, and its strikes cleave the enemies beside its target for {Cleave}. Then it strikes your last target. Shares a cooldown with Tower Shield.",
        Image = "rbxassetid://106945051308884",
        ManaCost = 15,
        Cooldown = 2,
        SelfCast = true,
        ShareWith = "EmpowerBulwark",
        Values = {
            Turns = 2,
            Damage = "50%",
            Cleave = "half"
        }
    },
    EmpowerBulwark = {
        Reach = "Self",
        PickedBy = "Empower",
        Name = "Tower Shield",
        Description = "Your Soul Knight raises a tower shield and is {@Empowered} for {Turns} of your turns. Its share of your {@SoulForce} grows and it hits {Soft} softer, and Invoke raises a {@Shieldwall}. Then it strikes your last target. Shares a cooldown with Greatsword.",
        Image = "rbxassetid://106945051308884",
        ManaCost = 15,
        Cooldown = 2,
        SelfCast = true,
        ShareWith = "EmpowerGreatsword",
        Values = {
            Turns = 2,
            Soft = "20%"
        }
    },
    EmpowerHeavyBow = {
        Reach = "Self",
        PickedBy = "Empower",
        Name = "Heavy Bow",
        Description = "Your Soul Marksman takes up a crossbow and is {@Empowered} for {Turns} of your turns. It hits {Damage} harder, and its Soulshot fires three bolts. Then it shoots your last target. Shares a cooldown with Trapper.",
        Image = "rbxassetid://127715309755624",
        ManaCost = 15,
        Cooldown = 2,
        SelfCast = true,
        ShareWith = "EmpowerTrapper",
        Values = {
            Turns = 2,
            Damage = "50%"
        }
    },
    EmpowerTrapper = {
        Reach = "Self",
        PickedBy = "Empower",
        Name = "Trapper",
        Description = "Your Soul Marksman carries a soul bola and is {@Empowered} for {Turns} of your turns. Its share of your {@SoulForce} grows and it hits {Soft} softer, and Invoke throws the bola, leaving the target and the nearest other enemy {@Tangled}. Then it shoots your last target. Shares a cooldown with Heavy Bow.",
        Image = "rbxassetid://127715309755624",
        ManaCost = 15,
        Cooldown = 2,
        SelfCast = true,
        ShareWith = "EmpowerHeavyBow",
        Values = {
            Turns = 2,
            Soft = "20%"
        }
    },
    TakeToken = {
        Reach = "Self",
        Name = "Take Up the Token",
        Description = "Take Elowen\'s token from Sorrel\'s body: {@ElowensWard}. While you carry it, Sable\'s Stoop always dives on you, and if you fall, he takes the token. Takes your turn.",
        Image = "rbxassetid://120725263849459",
        ManaCost = 0,
        Cooldown = 0,
        SelfCast = true,
        Values = {}
    },
    PassToken = {
        Reach = "Self",
        Name = "Pass the Token",
        Description = "Hand Elowen\'s token to an ally. {@ElowensWard} goes with it. Takes your turn.",
        Image = "rbxassetid://82804998725479",
        ManaCost = 0,
        Cooldown = 0,
        AllyTarget = true,
        Values = {}
    },
    PassWardStone = {
        Reach = "Self",
        Name = "Pass the Stone",
        Description = "Hand the ward-stone to an ally. Every enemy attack aimed at one hero goes to them instead. Takes your turn.",
        Image = "rbxassetid://137258613685198",
        ManaCost = 0,
        Cooldown = 0,
        AllyTarget = true,
        Values = {}
    },
    PullRope = {
        Reach = "Self",
        Name = "Pull the Rope",
        Description = "Haul everyone in the well back up.",
        Image = "rbxassetid://126843643409957",
        ManaCost = 0,
        Cooldown = 0,
        SelfCast = true,
        Values = {}
    },
    HaulLine = {
        Reach = "Self",
        Name = "Haul the Line",
        Description = "Haul the diver up with what he\'s found. Nothing more comes up out of the water. Takes your turn.",
        Image = "rbxassetid://102731442455514",
        ManaCost = 0,
        Cooldown = 0,
        SelfCast = true,
        Values = {}
    },
    PocketCap = {
        Reach = "Self",
        Name = "Pocket Cap",
        Description = "Take a bite of the cap. Sweet heals {Heal} of your health, Sharp sends you into a Frenzy, Sour poisons you, and the world goes strange for a while. Doesn\'t use your turn. Once per fight.",
        Image = "",
        ManaCost = 0,
        FreeAction = true,
        Values = {
            Heal = "20%"
        }
    },
    WarbossRations = {
        Reach = "Self",
        Name = "Snack Break",
        Description = "Eat one of the Warboss\'s snacks: heal {Heal} of your health, and your next hit deals {Bonus} more. Doesn\'t use your turn. Once per fight.",
        Image = "",
        ManaCost = 0,
        FreeAction = true,
        Values = {
            Heal = "10%",
            Bonus = "20%"
        }
    },
    SoulImbue = {
        Reach = "Self",
        Name = "Soul Imbue",
        Description = "Bind a ghost to an ally: their next attack is followed by an afterimage of it for {Percent} of its damage, or {Area} of each hit when it strikes more than one enemy. Each enemy it hits gains a {@SoulChain}, and your dead strike the target at full power. Lasts {Turns} turns. Final moves aren\'t copied.",
        Image = "rbxassetid://82271429175529",
        ManaCost = 12,
        Cooldown = 3,
        AllyTarget = true,
        Values = {
            Percent = "50%",
            Area = "25%",
            Turns = 2
        }
    },
    Soulscape = {
        Reach = "Self",
        Name = "Soulscape",
        Description = "Drag the land of souls over the field for {Turns} turns. Your dead are {@Empowered}, and every enemy gains a {@SoulChain} now and at the start of each of your turns. Chains don\'t fade and Unburden doesn\'t use them up. Each chain drains {Siphon} magic damage at the start of your turn, and a dying enemy\'s chains pass to the nearest enemy.",
        Image = "rbxassetid://137284469555303",
        ManaCost = 40,
        Cooldown = 6,
        SelfCast = true,
        Values = {
            Turns = 3,
            Siphon = 1.5
        }
    },
    GraveUnion = {
        Reach = "Self",
        Name = "Grave Union",
        Description = "Your Soul Knight and Soul Marksman fuse into a mega minion for {Turns} of your turns, and fallen ones are pulled in: pick the Grave Colossus or the Pale Reaper, or the Chain Weaver once your tree unlocks it. Its Soul Force is both of theirs added together, refilled, and it still shields you. It acts through your moves like your dead do, Invoke calls its special and Empower works at half strength. When the turns run out it splits back, each keeping the same share of Soul Force. If its Soul Force breaks first, both fall.",
        Image = "rbxassetid://137284469555303",
        ManaCost = 40,
        Cooldown = 6,
        SelfCast = true,
        Choice = true,
        Picks = { "GraveUnionColossus", "GraveUnionReaper", "GraveUnionWeaver" },
        Grants = { "GraveUnionColossus", "GraveUnionReaper", "GraveUnionWeaver", "InvokeMega", "EmpowerMega", "EmpowerMegaTwin" },
        Values = {
            Turns = 3
        }
    },
    GraveUnionColossus = {
        Reach = "Self",
        PickedBy = "GraveUnion",
        PickLabel = "Grave Colossus",
        BlockedByUpgrade = "ChainWeaver",
        Name = "Grave Colossus",
        Description = "Fuse your dead into the Grave Colossus for {Turns} of your turns, with {Force} their Soul Force. Grave Cleave hits the target for {Cleave:Damage} and the enemies beside it for half. Coffin Slam hits for {Slam:Damage}, Weakens every enemy for 1 turn and gives the party Shieldwall. While it stands, allies take {Bulwark} less damage and enemies are drawn to you ({Threat} threat).",
        Image = "rbxassetid://137284469555303",
        ManaCost = 40,
        Cooldown = 6,
        SelfCast = true,
        Values = {
            Turns = 3,
            Force = "x1.5",
            Cleave = 10,
            Slam = 6,
            Bulwark = "20%",
            Threat = "+200"
        }
    },
    GraveUnionReaper = {
        Reach = "Self",
        PickedBy = "GraveUnion",
        PickLabel = "Pale Reaper",
        BlockedByUpgrade = "ChainWeaver",
        Name = "Pale Reaper",
        Description = "Fuse your dead into the Pale Reaper for {Turns} of your turns, with {Force} their Soul Force. Reap hits every enemy for {Reap:Damage}. Harvest hits the target for {Harvest:Damage}, plus {PerChain} for each Soul Chain it rips off, and hits harder the more health the target is missing (up to {Wounded} more at {Low} health or below); each kill keeps the fusion a turn longer, up to 2. {Toll} of the Reaper\'s damage mends its Soul Force.",
        Image = "rbxassetid://137284469555303",
        ManaCost = 40,
        Cooldown = 6,
        SelfCast = true,
        Values = {
            Turns = 3,
            Force = "x0.7",
            Reap = 13,
            Harvest = 45,
            PerChain = 3,
            Wounded = "50%",
            Low = "30%",
            Toll = "15%"
        }
    },
    GraveUnionWeaver = {
        Reach = "Self",
        PickedBy = "GraveUnion",
        PickLabel = "Chain Weaver",
        Name = "Chain Weaver",
        NeedsUpgrade = "ChainWeaver",
        Description = "Fuse your dead into the Chain Weaver for {Turns} of your turns, with {Force} their Soul Force. Fang Lash hits the target and another enemy for {Lash} each and chains both. Halo Reel chains every enemy and Roots any holding {Root} or more. While it stands, every {@SoulChain} counts as one and a half.",
        Image = "rbxassetid://137284469555303",
        ManaCost = 40,
        Cooldown = 6,
        SelfCast = true,
        Values = {
            Turns = 3,
            Force = "x1.0",
            Lash = 6,
            Root = 3
        }
    },
    FangLash = {
        Reach = "Ranged",
        Name = "Fang Lash",
        Description = "Both fang chains lash out for {Damage} physical damage, one at the target and one at another enemy, and each enemy hit gains a {@SoulChain}. With one enemy, both chains hit it.",
        Image = "rbxassetid://128327646657199",
        ManaCost = 0,
        Damage = 6,
        DamageType = "Physical"
    },
    HaloReel = {
        Reach = "Ranged",
        Name = "Halo Reel",
        Description = "The halo\'s fang hooks catch every enemy, and each gains a {@SoulChain}. Any enemy holding {Need} or more is torn by a burst of every chain the Weaver has for each {@SoulChain} on it, {Burst} physical damage a burst, then Rended without its chains breaking.",
        Image = "rbxassetid://95203361617627",
        ManaCost = 0,
        Values = {
            Need = 3,
            Burst = 3
        }
    },
    GraveCleave = {
        Reach = "Melee",
        Name = "Grave Cleave",
        Description = "A greatsword cleave for {Damage} physical damage, and half as much to the enemies beside the target.",
        Image = "rbxassetid://108196548503087",
        ManaCost = 0,
        Damage = 10,
        DamageType = "Physical",
        Values = {
            Splash = 0.5
        }
    },
    CoffinSlam = {
        Reach = "Ground",
        Name = "Coffin Slam",
        Description = "Slams the coffin shield down for {Damage} physical damage to the target. Every enemy is {@Weakness} for {Turns} turn, and the party gains {@Shieldwall} ({Resist}% less damage, and attackers take thorns) until your next turn.",
        Image = "rbxassetid://109345574746744",
        ManaCost = 0,
        Damage = 6,
        DamageType = "Physical",
        Values = {
            Turns = 1,
            Resist = 20
        }
    },
    GraveReap = {
        Reach = "Ranged",
        Name = "Reap",
        Description = "A wide scythe sweep for {Damage} physical damage to every enemy.",
        Image = "rbxassetid://108196548503087",
        ManaCost = 0,
        Damage = 13,
        DamageType = "Physical"
    },
    GraveHarvest = {
        Reach = "Ranged",
        Name = "Harvest",
        Description = "A giant soul scythe falls on the target for {Damage} physical damage, plus {PerChain} for each {@SoulChain} it rips off. It hits harder the more health the target is missing, up to {Wounded} more at {Low} health or below. Each kill keeps the fusion a turn longer, up to {MaxExtend}.",
        Image = "rbxassetid://108196548503087",
        ManaCost = 0,
        Damage = 45,
        DamageType = "Physical",
        Values = {
            PerChain = 3,
            Wounded = "50%",
            Low = "30%",
            MaxExtend = 2
        }
    },
    InvokeMega = {
        Reach = "Ranged",
        PickedBy = "Invoke",
        PickLabel = "Special",
        Name = "Mega Minion",
        Description = "Your mega minion uses its special on the target: the Grave Colossus\'s Coffin Slam, the Pale Reaper\'s Harvest or the Chain Weaver\'s Halo Reel.",
        Image = "rbxassetid://105878545849282",
        ManaCost = 10,
        Cooldown = 1
    },
    EmpowerMega = {
        Reach = "Self",
        PickedBy = "Empower",
        Name = "Mega Minion",
        Description = "Your mega minion is {@Empowered} for {Turns} of your turns at half strength: {Percent} more damage. Then it strikes your last target.",
        Image = "rbxassetid://96624407675692",
        ManaCost = 15,
        Cooldown = 2,
        SelfCast = true,
        Values = {
            Turns = 2,
            Percent = "32.5%"
        }
    },
    EmpowerMegaTwin = {
        Reach = "Self",
        PickedBy = "Empower",
        Name = "Mega Minion",
        Description = "Your other mega minion is {@Empowered} for {Turns} of your turns at half strength: {Percent} more damage. Then it strikes your last target. Shares its cooldown with the first.",
        Image = "rbxassetid://96624407675692",
        ManaCost = 15,
        Cooldown = 2,
        SelfCast = true,
        Values = {
            Turns = 2,
            Percent = "32.5%"
        }
    },
    SoulSlash = {
        Reach = "Melee",
        Name = "Soul Slash",
        Description = "A cold sword cut for {Damage} physical damage, sharpened by its keeper\'s magic.",
        Image = "rbxassetid://108196548503087",
        ManaCost = 0,
        Damage = 5,
        DamageType = "Physical",
        CrossShare = 0.25,
        CrossStat = "Magic"
    },
    SoulBash = {
        Reach = "Melee",
        Name = "Shield Bash",
        Description = "A ghostly shield bash for {Damage} physical damage that leaves the target {@Weakness} for {Turns} turn. Empowered, a turn longer.",
        Image = "rbxassetid://109345574746744",
        ManaCost = 0,
        Damage = 4,
        DamageType = "Physical",
        Values = {
            Turns = 1,
            EmpoweredTurns = 1
        }
    },
    SoulStab = {
        Reach = "Melee",
        Name = "Soul Rend",
        Description = "A greatsword stab for {Damage} physical damage, plus {PerChain} for each {@SoulChain} on the target. Then the chains detonate as Rend on it, and each one gives you back mana.",
        Image = "rbxassetid://108196548503087",
        ManaCost = 0,
        Damage = 20,
        DamageType = "Physical",
        Values = {
            PerChain = 1.5
        }
    },
    SoulShieldwall = {
        Reach = "Self",
        Name = "Shieldwall",
        Description = "Stand before the party until your keeper\'s next turn. The Knight takes {Share}% of each hit, then everyone takes {Resist}% less.",
        Image = "rbxassetid://109345574746744",
        ManaCost = 0,
        SelfCast = true,
        Values = {
            Resist = 20,
            Share = 20
        }
    },
    SoulCover = {
        Reach = "Self",
        Name = "Soul Cover",
        Description = "Stand before an ally until your keeper\'s next turn. Hits on them land on the keeper for {Resist} less, and they still take {Share}. Empowered, they take only {EmpoweredShare}.",
        Image = "rbxassetid://109345574746744",
        ManaCost = 0,
        Cooldown = 2,
        AllyTarget = true,
        Values = {
            Share = "25%",
            Resist = "30%",
            EmpoweredShare = "15%"
        }
    },
    SoulArrow = {
        Reach = "Ranged",
        Name = "Soul Arrow",
        Description = "A pale arrow for {Damage} physical damage, sharpened by its keeper\'s magic.",
        Image = "rbxassetid://123800831478145",
        ManaCost = 0,
        Damage = 5,
        DamageType = "Physical",
        CrossShare = 0.25,
        CrossStat = "Magic"
    },
    Soulshot = {
        Reach = "Ranged",
        Name = "Soulshot",
        Description = "A heavy soul arrow for {Damage} physical damage. Empowered: three arrows for {Volley} each, and if all three land the target is {@Vulnerable} for {Turns} turns. A Trapper throws a bola instead that leaves the target and the nearest other enemy {@Tangled} for {Turns} turns.",
        Image = "rbxassetid://127749909374046",
        ManaCost = 0,
        Cooldown = 2,
        Damage = 8,
        DamageType = "Physical",
        Values = {
            Volley = 5,
            Turns = 2
        }
    },
    SoulBolt = {
        Reach = "Ranged",
        Name = "Soul Bolt",
        Description = "A bolt of grave-light for {Damage} magic damage.",
        Image = "",
        ManaCost = 0,
        Damage = 4,
        DamageType = "Magic"
    },
    SoulSiphon = {
        Reach = "Ranged",
        Name = "Soul Siphon",
        Description = "Siphon a soul for {Damage} magic damage, a stack of {@Withering} and a {@SoulChain}, and give its keeper {Steal} Soul Power. Empowered: gives {EmpoweredSteal} and heals the keeper\'s other dead for {Heal} of their max health.",
        Image = "",
        ManaCost = 0,
        Cooldown = 2,
        Damage = 5,
        DamageType = "Magic",
        Values = {
            Steal = 6,
            EmpoweredSteal = 12,
            Heal = "20%",
            Stacks = 1,
            Turns = 3
        }
    },
    GoblinBanner = {
        Reach = "Self",
        Name = "Goblin Banner",
        Description = "Plant the King\'s banner. {Count} goblins fight beside you this battle, {Solo} if you\'re alone.",
        Image = "",
        ManaCost = 0,
        AllTargets = true,
        Values = {
            Count = 2,
            Solo = 3
        }
    },
    WardensBellRing = {
        Reach = "Self",
        Name = "Ring the Bell",
        Description = "Ring the drowned bell: an ally you choose sheds every debuff. Recharges at camp.",
        Image = "rbxassetid://98795423151697",
        ManaCost = 0,
        ItemTarget = true,
        AllyTarget = true
    },
    SwindlerHire = {
        Reach = "Self",
        Name = "Hire a Goblin",
        Description = "Pay {Cost} gold and a goblin fights beside you this battle. Recharges at camp.",
        Image = "",
        ManaCost = 0,
        SelfCast = true,
        Values = {
            Cost = 75
        }
    },
    WyrmBreath = {
        Reach = "Ranged",
        Name = "Dragon\'s Breath",
        Description = "Breathe your scale\'s element on a foe for {Damage} damage. Cinderscale: {@Burning}. Rimescale: {Chill} {@Chilled}. Venomscale: {@Poison}. Shadowscale and Dawnscale: {@Blinded}.",
        Image = "rbxassetid://89277674773702",
        ManaCost = 0,
        Cooldown = 3,
        Damage = 9,
        Values = {
            Burn = 3,
            Chill = 2,
            Poison = 3,
            Blind = 1
        }
    },
    FoxfireSwarm = {
        Reach = "Ranged",
        Name = "Foxfire Swarm",
        Description = "Loose {Wisps} foxfire wisps (one more for Genko). Each strikes a random foe for {Damage} damage, scaled by your weapon, and can\'t be dodged.",
        Image = "rbxassetid://75648526452812",
        ManaCost = 0,
        Cooldown = 3,
        AllTargets = true,
        Damage = 2.2,
        Values = {
            Wisps = 3
        }
    },
    Singularity = {
        Reach = "Ranged",
        Name = "Singularity",
        Description = "Hurl your black hole at an enemy for {Damage} magic damage plus all your {@Mass}. It spends half your Mass, or none during {@EventHorizon}.",
        Image = "rbxassetid://119219457009972",
        ManaCost = 0,
        Cooldown = 3,
        Damage = 6,
        DamageType = "Magic"
    },
    Hellbrand = {
        Reach = "Ranged",
        Name = "Hellbrand",
        Description = "Your horns charge a ball of hellfire and hurl it at an enemy for {Damage} magic damage plus {PhysShare} of your physical damage. It can\'t be dodged, leaves the target {@Scorched} and stokes your {@Embers} by {Embers}.",
        Image = "rbxassetid://110612675103426",
        ManaCost = 0,
        Cooldown = 3,
        Damage = 5,
        DamageType = "Magic",
        Values = {
            PhysShare = "50%",
            Embers = "20%"
        }
    },
    Soulbrand = {
        Reach = "Ranged",
        Name = "Soulbrand",
        Description = "Your horns gather a ball of soulfire and hurl it at an enemy for {Damage} magic damage plus {PhysShare} of your physical damage. It can\'t be dodged, leaves the target {@Soulburn} and gathers your {@Soulfire} by {Soulfire}.",
        Image = "rbxassetid://110612675103426",
        ManaCost = 0,
        Cooldown = 3,
        Damage = 5,
        DamageType = "Magic",
        Values = {
            PhysShare = "50%",
            Soulfire = "20%"
        }
    },
    FoxKindle = {
        Reach = "Self",
        Name = "Kindle",
        FreeAction = true,
        AllyTarget = true,
        Description = "Once a turn, without ending your turn: move up to {Glow} {@Glow} onto yourself or an ally. Their next attack deals {Bonus} more damage per Glow moved ({@FoxKindled}).",
        Image = "rbxassetid://102837342070661",
        ManaCost = 0,
        Values = {
            Glow = 2,
            Bonus = "10%"
        }
    },
    FoxfireLantern = {
        Reach = "Ranged",
        Name = "Foxfire Lantern",
        Description = "A lantern of foxfire gathers at your tails and floats into an enemy for {Damage} magic damage plus {PhysShare} of your physical damage. It can\'t be dodged, leaves the target {@Beguiled} and fills your {@Foxfire} by {Foxfire}.",
        Image = "rbxassetid://75648526452812",
        ManaCost = 0,
        Cooldown = 3,
        Damage = 5,
        DamageType = "Magic",
        Values = {
            PhysShare = "50%",
            Foxfire = "20%"
        }
    },
    InariBlessing = {
        Reach = "Self",
        Name = "Inari\'s Blessing",
        AllyTarget = true,
        Description = "Byakko and Tenko. Spend {Cost} {@FoxDouble} to heal yourself or an ally for {Heal} of their max health and remove one harmful effect. An ally also gets a {@FoxDouble}.",
        Image = "rbxassetid://77647738657788",
        ManaCost = 0,
        Cooldown = 3,
        Values = {
            Heal = "15%",
            HealValue = 0.15,
            Cost = 1
        }
    },
    HallOfMirrors = {
        Reach = "Self",
        Name = "Hall of Mirrors",
        FreeAction = true,
        SelfCast = true,
        Description = "Once per fight, without ending your turn: give every ally a {@FoxDouble} until your next turn.",
        Image = "rbxassetid://123190598033320",
        ManaCost = 0
    },
    ShatterGrace = {
        Reach = "Self",
        Name = "Shatter Grace",
        FreeAction = true,
        SelfCast = true,
        Description = "While in {@Grace}, without ending your turn: break your halo. It strikes every enemy for {Damage} holy damage plus {PhysShare} of your physical damage and the {@Grace} you had left, and you become {@Graceless}.",
        Image = "rbxassetid://123629526569290",
        ManaCost = 0,
        Damage = 4,
        DamageType = "Magic",
        Values = {
            PhysShare = "40%",
            PhysValue = 0.4
        }
    },
    Bite = {
        Reach = "Melee",
        Name = "Bite",
        Description = "Sink your fangs in for {Damage} damage, drinking {Heal:Heal} health and leaving {Bleed} stacks of {@Bleed}.",
        Image = "rbxassetid://90207227438165",
        ManaCost = 0,
        Cooldown = 5,
        Damage = 3,
        Values = {
            Heal = 5,
            Bleed = 2
        }
    },
    Marionette = {
        Reach = "Ranged",
        Name = "Marionette",
        Description = "Fling your strings for {Damage} damage and leave the target {@Strung} for {Turns} turns. If it falls before they snap, it rises as your puppet.",
        Image = "rbxassetid://115782104209891",
        ManaCost = 0,
        Cooldown = 5,
        Damage = 3,
        Values = {
            Turns = 2
        }
    },
    Strike = {
        Reach = "Melee",
        Name = "Strike",
        Description = "A quick swing of your weapon for {Damage} physical damage.",
        Image = "rbxassetid://114184538915862",
        ManaCost = 0,
        Damage = 5
    },
    ChargedStrike = {
        Reach = "Melee",
        Name = "Charged Strike",
        Description = "Wind up a heavy blow for {Damage} damage, leaving the target {@Vulnerable} for {Turns} turns.",
        Image = "rbxassetid://109028273043909",
        ManaCost = 15,
        Cooldown = 1,
        Damage = 12,
        Values = {
            Turns = 2
        }
    },
    Retribution = {
        Reach = "Melee",
        Name = "Retribution",
        Description = "Two slashes: {Hit:Damage}, then {Cut:Damage} plus all the damage you blocked or took since your last turn.",
        Image = "rbxassetid://118109017117101",
        ManaCost = 30,
        Cooldown = 3,
        Damage = 17,
        Values = {
            Hit = 7,
            Cut = 10,
            Share = 1.25,
            Cap = 20
        }
    },
    DefensiveStrike = {
        Reach = "Melee",
        Name = "Defensive Strike",
        Description = "Strike for {Damage} damage. You\'re {@Guard} until your next turn (+{Block} block) and {@Taunting} for {Turns} turns.",
        Image = "rbxassetid://126126724086617",
        ManaCost = 15,
        Cooldown = 3,
        Damage = 9,
        Values = {
            Block = "50%",
            GuardBlock = 50,
            Turns = 2,
            Threat = "+700"
        }
    },
    Whirlwind = {
        Reach = "Melee",
        Name = "Whirlwind Slashes",
        Description = "Spin for {Damage} damage to your target and {Splash:Damage} to each enemy beside it. Spins twice, plus once more per {ManaPerUse} mana left.",
        Image = "rbxassetid://116579274352587",
        ManaCost = 20,
        Cooldown = 2,
        ManaPerUse = 10,
        Damage = 4,
        Values = {
            Splash = 2
        }
    },
    SecondWind = {
        Reach = "Self",
        Name = "Second Wind",
        Description = "Catch your breath, recovering {Heal:Heal} health and {Restore:Mana} mana.",
        Image = "rbxassetid://84667024718512",
        ManaCost = 20,
        SelfCast = true,
        HealBase = 5,
        HealPerLevel = 1.25,
        Cooldown = 3,
        Values = {
            Heal = "5 + 1.25 per level",
            Restore = "5"
        }
    },
    Backstab = {
        Reach = "Melee",
        Name = "Backstab",
        Description = "Vanish and reappear behind the target, striking for {Damage} damage and leaving them {@Vulnerable} for {Turns} turns. From {@Stealth} it\'s always a critical hit.",
        Image = "rbxassetid://84058656017968",
        ManaCost = 15,
        Cooldown = 1,
        Damage = 14,
        Values = {
            Turns = 2
        }
    },
    ThousandCuts = {
        Reach = "Melee",
        Name = "Thousand Cuts",
        Description = "{Hits} cuts, each for {HitDamage:Damage}, then a dash for {Damage}. From {@Stealth}: executes below {Execute} health, and an execute lets you go again: recast Thousand Cuts for free, or use another move. Bosses take {BossBonus} more.",
        Image = "rbxassetid://101352625016950",
        ManaCost = 35,
        Cooldown = 3,
        Damage = 8,
        Values = {
            Hits = 16,
            HitDamage = "0.3 + 0.035 per level",
            HitBase = 0.3,
            HitPerLevel = 0.035,
            Execute = "30%",
            BossBonus = "30%"
        }
    },
    FanOfBlades = {
        Reach = "Ranged",
        Name = "Fan of Blades",
        Description = "Throw your charged knives. Pick enemies and spend a charge and {KnifeMana} mana on each knife you send at them; each knife deals {Damage} damage and applies {@Bleed}. You start each fight with 1 charge and gain one for every dodge, for every kill, for every 2 crits (not from the knives) and, in a party, at the start of each of your turns, up to {Cap}. From {@Stealth}, each knife has a {Ricochet} chance to bounce to a nearby enemy once.",
        Image = "rbxassetid://96613881573622",
        ManaCost = 0,
        Damage = 6,
        Knives = true,
        Values = {
            Cap = 5,
            Ricochet = "60%",
            RicochetChance = 0.6,
            KnifeMana = 2.5
        }
    },
    PinPointedStrikes = {
        Reach = "Melee",
        Name = "Pin Pointed Strikes",
        Description = "Three rapid strikes, each dealing {Damage} damage and applying a stack of {@Bleed}. From {@Stealth}, each strike deals {StealthBleed} more for every {@Bleed} stack on the target.",
        Image = "rbxassetid://125809631633032",
        ManaCost = 20,
        Cooldown = 1,
        Damage = 5,
        Values = {
            StealthBleed = "10%"
        }
    },
    Lunge = {
        Reach = "Melee",
        Name = "Lunge",
        Description = "A rapier thrust for {Damage} damage, plus up to {MistBonus} more the thicker your {@Mist} (all of it at 100). A sure crit if you dodged anything since your last turn.",
        Image = "rbxassetid://80991140760531",
        ManaCost = 0,
        Damage = 6,
        Values = {
            MistBonus = 2
        }
    },
    Riposte = {
        Reach = "Self",
        Name = "Riposte",
        Description = "Stand en garde for {Turns} turns: +{Dodge} dodge. The first {Counters} hits you dodge or block, or that miss you because the attacker is {@Haunted} or {@Blinded}, are answered with a thrust for {Counter:Damage} each, and the stance ends after the last one.",
        Image = "rbxassetid://95496069280880",
        ManaCost = 10,
        Cooldown = 2,
        SelfCast = true,
        Values = {
            Dodge = "15%",
            Counter = 8,
            Counters = 2,
            Turns = 2,
            Threat = "+100"
        }
    },
    Flick = {
        Reach = "Melee",
        Name = "Flicker",
        Description = "Three blurred thrusts for {Damage} damage each, or spend {Mist} {@Mist} more on Mistflicker to also gain a Riposte counter.",
        Image = "rbxassetid://135781513637941",
        ManaCost = 15,
        Cooldown = 2,
        Damage = 5.5,
        Choice = true,
        Picks = { "Flicker", "Mistflicker" },
        Values = {
            Mist = 25
        }
    },
    Flicker = {
        Reach = "Melee",
        PickedBy = "Flick",
        PickLabel = "Flicker",
        Name = "Flicker",
        Description = "Three blurred thrusts for {Damage} damage each.",
        Image = "rbxassetid://135781513637941",
        ManaCost = 15,
        Cooldown = 2,
        Damage = 5.5
    },
    Mistflicker = {
        Reach = "Melee",
        PickedBy = "Flick",
        PickLabel = "Mistflicker",
        Name = "Mistflicker",
        Description = "Spend {Mist} {@Mist} for three blurred thrusts of {Damage} damage each, then stand en garde with 1 {@RiposteStance} counter until your next turn. Already in Riposte, it adds a counter (up to its cap) and a turn.",
        Image = "rbxassetid://135781513637941",
        ManaCost = 15,
        Cooldown = 2,
        Damage = 5.5,
        Values = {
            Mist = 25
        }
    },
    Haunt = {
        Reach = "Ranged",
        Name = "Haunt",
        Description = "Mark an enemy with a cold wisp for {Turns} turns. It misses {Miss}% of its attacks, and each time it misses or is dodged, the wisp stabs it for {Stab:Damage} and you gain {Mist} {@Mist}. Doesn\'t use your turn.",
        Image = "rbxassetid://95207300140998",
        ManaCost = 15,
        Cooldown = 3,
        FreeAction = true,
        Values = {
            Turns = 2,
            Stab = 3,
            Mist = 5,
            Miss = 10
        }
    },
    Shroud = {
        Reach = "Self",
        Name = "Enshrouded",
        Description = "Spend {Mist} {@Mist}: hide yourself in it and cleanse your debuffs, or swap two allies\' places. Not on your first turn.",
        Image = "rbxassetid://136327253706119",
        ManaCost = 20,
        Cooldown = 3,
        Choice = true,
        Picks = { "Enshrouded", "Shrouding" },
        Values = {
            Mist = 40
        }
    },
    Shrouding = {
        Reach = "Self",
        PickedBy = "Shroud",
        PickLabel = "Shrouding",
        Name = "Shrouding",
        Description = "Spend {Mist} {@Mist} to swap two allies\' places for {Turns} turns, yourself included. Enemies that go for one of them hit the other. Not on your first turn.",
        Image = "rbxassetid://92034628679317",
        ManaCost = 20,
        Cooldown = 3,
        AllyTarget = true,
        AllyTargets = 2,
        PairOnly = true,
        Values = {
            Mist = 40,
            Turns = 2
        }
    },
    Enshrouded = {
        Reach = "Self",
        PickedBy = "Shroud",
        PickLabel = "Enshrouded",
        Name = "Enshrouded",
        Description = "Spend {Mist} {@Mist} to cleanse all your debuffs and become {@Enshrouded} until your next turn: you can\'t be targeted, and you dodge every hit, even undodgeable ones. Not on your first turn.",
        Image = "rbxassetid://136327253706119",
        ManaCost = 20,
        Cooldown = 3,
        SelfCast = true,
        Values = {
            Mist = 40
        }
    },
    PaleRequiem = {
        Reach = "Melee",
        Name = "Pale Requiem",
        Description = "Spend up to 100 {@Mist} (at least {Need}) on one thrust for {Damage} damage plus {Per} per Mist spent. At 100 Mist it can\'t be dodged.",
        Image = "rbxassetid://124667203489190",
        ManaCost = 25,
        Cooldown = 4,
        Damage = 10,
        Values = {
            Need = 50,
            Per = 0.35
        }
    },
    Stealth = {
        Reach = "Self",
        Name = "Stealth",
        Description = "Enter {@Stealth} for {Turns} turns: +{Dodge} dodge and rarely targeted. Your next attack halves their dodge and block.",
        Image = "rbxassetid://73018128294255",
        ManaCost = 10,
        Cooldown = 2,
        SelfCast = true,
        Values = {
            Turns = 3,
            Dodge = "20%",
            Threat = "-35"
        },
        BlockedBy = { "Rooted", "Webbed" }
    },
    ArcaneBolt = {
        Reach = "Ranged",
        Name = "Arcane Bolt",
        DamageType = "Magic",
        Description = "Loose a bolt of arcane force from your staff for {Damage} magic damage. It costs nothing, so every mana an Overcharge pours into it counts.",
        Image = "rbxassetid://97560573896077",
        ManaCost = 0,
        Damage = 8,
        Values = {}
    },
    FrostLance = {
        Reach = "Ranged",
        Name = "Frost Lance",
        DamageType = "Magic",
        Description = "Hurl a lance of ice for {Damage} magic damage and a stack of {@Chilled} for {Turns} turns.",
        Image = "rbxassetid://122104145190814",
        ManaCost = 18,
        Cooldown = 1,
        Damage = 11,
        Values = {
            Stacks = 1,
            Turns = 3
        }
    },
    ArcaneBarrier = {
        Reach = "Self",
        Name = "Arcane Barrier",
        Description = "Raise a barrier around yourself and every ally. Each one is {@Warded} against the next {Absorb:Heal} damage for {Turns} turns.",
        Image = "rbxassetid://116101386575531",
        ManaCost = 25,
        SelfCast = true,
        AbsorbBase = 4,
        AbsorbPerLevel = 0.5,
        Cooldown = 3,
        Values = {
            Absorb = "4 + 0.5 per level",
            Turns = 3
        }
    },
    ManaSiphon = {
        Reach = "Self",
        Name = "Arcane Overflow",
        Description = "Open yourself to the ley lines: {@Overflowing} for {Turns} of your turns, raising your mana regeneration by {Regen}%.",
        Image = "rbxassetid://119962591279896",
        ManaCost = 0,
        SelfCast = true,
        Cooldown = 4,
        Values = {
            Regen = 100,
            Turns = 3
        }
    },
    Blizzard = {
        Reach = "Ranged",
        Name = "Blizzard",
        DamageType = "Magic",
        Description = "Call down a storm of ice that hangs over the enemy line, striking every enemy {Hits} times for {Damage} magic damage. The first strike leaves a stack of {@Chilled}.",
        Image = "rbxassetid://114168459186026",
        ManaCost = 36,
        Cooldown = 3,
        Damage = 2.5,
        AllTargets = true,
        Values = {
            Hits = 3,
            Stacks = 2,
            Turns = 3
        }
    },
    ArcaneCataclysm = {
        Reach = "Ranged",
        Name = "Arcane Annihilation",
        DamageType = "Magic",
        Description = "{Volleys} volleys hit every enemy for {Damage} magic damage. Spends {@ArcaneCharge}: +{PerCharge:Damage} per volley per stack.",
        Image = "rbxassetid://91038704679981",
        ManaCost = 50,
        Cooldown = 4,
        Damage = 2.25,
        AllTargets = true,
        Values = {
            Volleys = 4,
            PerCharge = 0.6
        }
    },
    TwinShot = {
        Reach = "Ranged",
        Name = "Twin Shot",
        Description = "One shot from each pistol for {Shot:Damage} physical damage each. Uses {Rounds} rounds.",
        Image = "rbxassetid://117473903778955",
        ManaCost = 0,
        Damage = 5,
        DamageType = "Physical",
        CrossShare = 0.3333333333333333,
        CrossStat = "Magic",
        Values = {
            Shot = 2.5,
            Rounds = 2
        }
    },
    LiveWire = {
        Reach = "Self",
        Name = "Live Wire",
        Description = "Reload and leave the whole party {@Charged} until your next turn. The first enemy that hits or is dodged by each charged hero is struck by lightning for {Counter:Damage}. Your Discharge stays if at least one charge goes off, and when yours goes off you act right after it.",
        Image = "rbxassetid://82634164576670",
        ManaCost = 10,
        Cooldown = 2,
        SelfCast = true,
        DamageType = "Magic",
        CrossShare = 0.3333333333333333,
        CrossStat = "Magic",
        Values = {
            Counter = 4,
            Threat = "+150"
        }
    },
    ArcRound = {
        Reach = "Ranged",
        Name = "Arc Round",
        Description = "A charged round for {Damage} magic damage that arcs to another enemy for 75% of that, one you haven\'t hit yet when it can. Uses {Rounds} round.",
        Image = "rbxassetid://102760458891208",
        ManaCost = 15,
        Cooldown = 1,
        Damage = 10,
        DamageType = "Magic",
        CrossShare = 0.6,
        CrossStat = "Magic",
        Values = {
            Arc = 0.75,
            Rounds = 1
        }
    },
    FanTheHammer = {
        Reach = "Ranged",
        Name = "Fan the Hammer",
        Description = "Fire every round left, one enemy at a time, new targets first. The first shot deals {Shot:Damage} physical damage, dropping to {Lone:Damage} as enemies fall, and each shot after deals {Ramp} more for each {@Discharge}. Reloads when the cylinder runs dry.",
        Image = "rbxassetid://117029647521742",
        ManaCost = 15,
        Cooldown = 2,
        Damage = 3,
        DamageType = "Physical",
        Values = {
            Shot = 3,
            Lone = 2,
            Full = 4,
            Ramp = 0.15
        }
    },
    Thunderclap = {
        Reach = "Ranged",
        Name = "Thunderclap",
        Description = "Fire both pistols into the clouds. Lightning strikes every enemy for {Damage} magic damage and pushes each one back a turn. Uses {Rounds} rounds.",
        Image = "rbxassetid://73639004611216",
        ManaCost = 25,
        Cooldown = 2,
        Damage = 6,
        DamageType = "Magic",
        AllTargets = true,
        CrossShare = 0.3333333333333333,
        CrossStat = "Magic",
        Values = {
            Rounds = 2,
            Push = 1
        }
    },
    Stormbringer = {
        Reach = "Self",
        Name = "Stormbringer",
        Description = "Call the storm for {Turns} turns: every hit adds lightning for {Storm} of its base damage as magic damage, skills come faster, and kills reload you and pull your next turn {Advance} closer. At {Need} {@Discharge}, recast it as Thunderstrike: a volley of shots at every enemy, then a lightning strike. Thunderstrike hits harder the fewer enemies there are, up to twice as hard against one.",
        Image = "rbxassetid://136971848730092",
        ManaCost = 30,
        Cooldown = 4,
        SelfCast = true,
        CrossShare = 0.6,
        CrossStat = "Magic",
        ScalingRows = { {
                Label = "Volleys",
                Type = "Physical"
            }, {
                Label = "Strike",
                Type = "Magic"
            } },
        Values = {
            Turns = 3,
            Storm = "57.5%",
            StormShare = 0.575,
            Advance = "25%",
            Need = 5,
            Volley = 1.1,
            Final = 4.6,
            Full = 4,
            Max = 2
        }
    },
    Jab = {
        Reach = "Melee",
        Name = "Jab",
        Description = "Two quick punches for {Hit:Damage} physical damage each, {Damage} in total. Builds {Gain} {@Momentum} if either one lands.",
        Image = "rbxassetid://123627855048650",
        ManaCost = 0,
        Damage = 5,
        Values = {
            Hit = 2.5,
            Gain = 1
        }
    },
    Haymaker = {
        Reach = "Melee",
        Name = "Haymaker",
        Description = "A wound-up swing for {Damage} physical damage that spends all your {@Momentum}, adding {PerStack:Damage} damage for each stack. Spending {Daze} or more leaves the target {@Dazed}.",
        Image = "rbxassetid://123528875798650",
        ManaCost = 15,
        Cooldown = 1,
        Damage = 11,
        Values = {
            PerStack = 2,
            Daze = 3
        }
    },
    Uppercut = {
        Reach = "Melee",
        Name = "Uppercut",
        Description = "{Damage} physical damage, +{Gain} {@Momentum}. Always crits a {@Dazed} target and extends the Daze by {Extend} (max {MaxDaze}).",
        Image = "rbxassetid://73598413291952",
        ManaCost = 15,
        Cooldown = 1,
        Damage = 9,
        Values = {
            Gain = 1,
            Extend = 1,
            MaxDaze = 3
        }
    },
    SlipCounter = {
        Reach = "Self",
        Name = "Slip Counter",
        Description = "Until your next turn, the first attack on you deals {Cut} less damage and you hit back for {Counter:Damage}, +{Gain} {@Momentum}. You can\'t dodge or block while it\'s up. Enemies are far more likely to attack you until your counter is spent.",
        Image = "rbxassetid://119237974792653",
        ManaCost = 10,
        SelfCast = true,
        Cooldown = 3,
        Values = {
            Counter = 8,
            Gain = 2,
            Cut = "75%",
            Threat = "+700"
        }
    },
    GroundPound = {
        Reach = "Melee",
        Name = "Ground Pound",
        Description = "Drive both fists into the ground. The shockwave deals {Damage} physical damage to every enemy and builds {Gain} {@Momentum} for each enemy it hits.",
        Image = "rbxassetid://104104783737471",
        ManaCost = 20,
        Cooldown = 2,
        Damage = 6.5,
        AllTargets = true,
        Values = {
            Gain = 1
        }
    },
    Limitbreaker = {
        Reach = "Self",
        Name = "Limitbreaker",
        Description = "Gain {Gain} {@Momentum} and become {@Limitless} for {Turns} turns: take {Cut} less damage and build {Extra} Momentum past your max. When it ends, you drop back to your max.",
        Image = "rbxassetid://82078934240951",
        ManaCost = 30,
        Cooldown = 4,
        SelfCast = true,
        Values = {
            Gain = 2,
            Turns = 3,
            Cut = "20%",
            Extra = 1
        }
    },
    Smite = {
        Reach = "Ranged",
        Name = "Smite",
        DamageType = "Holy",
        Description = "A shaft of pale light drops onto the target for {Damage} holy damage. Turns you to {@AspectWrath}.",
        Image = "rbxassetid://92030906921616",
        ManaCost = 0,
        Damage = 5
    },
    Mend = {
        Reach = "Self",
        Name = "Mend",
        Description = "Heal yourself or an ally for {Heal:Heal} and gain a Blessing for Bless. Turns you to {@AspectMercy}.",
        Image = "rbxassetid://90606193187460",
        ManaCost = 15,
        AllyTarget = true,
        HealShare = 20,
        HealPerFaith = 0.4,
        Cooldown = 2,
        Values = {
            Heal = "20% + 0.4% per Faith of their max health"
        }
    },
    Bless = {
        Reach = "Self",
        Name = "Bless",
        Description = "Spend your Blessings on yourself or allies, {BlessMana} mana each. Each Blessing makes them {@Blessed} (+{Percent} damage) and cleanses one harmful effect. More Blessings on one ally add {Extra} each but don\'t last as long: 1 lasts {Turns} turns, 2 last 2, 3 last 1. You start each fight with {Start} Blessing and gain 1 each time you use Mend, up to {Cap}. Turns you to {@AspectMercy}.",
        Image = "rbxassetid://88250792517258",
        ManaCost = 0,
        AllyTarget = true,
        Blessings = true,
        Values = {
            Turns = 3,
            Percent = "20%",
            Extra = "10%",
            Length = 4,
            Cap = 3,
            Start = 1,
            PerMend = 1,
            BlessMana = 5
        }
    },
    Condemn = {
        Reach = "Ranged",
        Name = "Condemn",
        DamageType = "Holy",
        Description = "Bind an enemy in holy chains, {@Condemned} for {Turns} turns. Pick Mercy, whose chains heal the allies who hit it, or Wrath, whose chains strike it back for a share of the damage it takes.",
        Image = "rbxassetid://82633555612764",
        ManaCost = 15,
        Cooldown = 1,
        Choice = true,
        Picks = { "CondemnMercy", "CondemnWrath" },
        Values = {
            Turns = 2
        }
    },
    CondemnMercy = {
        Reach = "Ranged",
        PickedBy = "Condemn",
        PickLabel = "Mercy",
        Name = "Mercy Condemn",
        DamageType = "Holy",
        Description = "{Damage} holy damage and {@Condemned} for {Turns} turns: allies heal {Heal:Heal} when they hit it. Turns you to {@AspectMercy}.",
        Image = "rbxassetid://82633555612764",
        ManaCost = 15,
        Cooldown = 1,
        Damage = 7,
        HealBase = 2,
        HealPerLevel = 0.25,
        Values = {
            Turns = 2,
            Heal = "2 + 0.25 per level"
        }
    },
    CondemnWrath = {
        Reach = "Ranged",
        PickedBy = "Condemn",
        PickLabel = "Wrath",
        Name = "Wrath Condemn",
        DamageType = "Holy",
        Description = "{Damage} holy damage and {@Condemned} for {Turns} turns: it takes {HolyTaken} more holy damage, and at the start of each of its turns the chains strike it for {Share} of the damage it took since its last turn. Turns you to {@AspectWrath}.",
        Image = "rbxassetid://82633555612764",
        ManaCost = 15,
        Cooldown = 1,
        Damage = 7,
        Values = {
            Turns = 2,
            Share = "20%",
            ShareValue = 0.2,
            HolyTaken = "20%",
            HolyTakenValue = 20
        }
    },
    Radiance = {
        Reach = "Ranged",
        Name = "Radiance",
        DamageType = "Holy",
        Description = "The tome flares and a ring of light hits every enemy. In {@AspectMercy}: {Damage} holy damage, and every ally is healed for {Heal:Heal}. In {@AspectWrath}: {WrathDamage:Damage} holy damage, and every enemy is {@Seared} for {SearTurns} turns. Leaves your aspect as it is.",
        Image = "rbxassetid://82154618574256",
        ManaCost = 25,
        Cooldown = 2,
        Damage = 3,
        HealShare = 7,
        HealPerFaith = 0.15,
        AllTargets = true,
        Values = {
            Heal = "7% + 0.15% per Faith of their max health",
            WrathDamage = 5.5,
            SearTurns = 2
        }
    },
    Dawnbreak = {
        Reach = "Self",
        Name = "Dawnbreak",
        Description = "Rise on golden wings and become {@Exalted} for {Turns} turns. Your moves deal and heal {Bonus} more, a pulse heals every ally for {Pulse:Heal} at the start of each of your turns, and enemies come for you. Grants Second Dawn while it lasts.",
        Image = "rbxassetid://90715422020143",
        ManaCost = 40,
        Cooldown = 6,
        SelfCast = true,
        Values = {
            Turns = 3,
            Bonus = "30%",
            Pulse = "3 + 0.25 per level"
        }
    },
    SecondDawn = {
        Reach = "Self",
        Name = "Second Dawn",
        Description = "Raise a fallen ally with {Health} of their health. Once each Dawnbreak, only while {@Exalted}.",
        Image = "rbxassetid://90715422020143",
        ManaCost = 0,
        AllyTarget = true,
        FallenTarget = true,
        Values = {
            Health = "40%",
            HealthValue = 0.4
        }
    },
    QuickShot = {
        Reach = "Ranged",
        Name = "Quick Shot",
        Description = "Loose a fast arrow for {Damage} physical damage that adds a {@Marked}.",
        Image = "rbxassetid://98392855448971",
        ManaCost = 0,
        Damage = 6,
        Values = {
            Marks = 1
        }
    },
    AimedShot = {
        Reach = "Ranged",
        Name = "Aimed Shot",
        Description = "A long draw for {Damage} physical damage that can\'t be dodged. Spends every {@Marked} on the target for {PerMark:Damage} more damage each.",
        Image = "rbxassetid://133024234160220",
        ManaCost = 15,
        Cooldown = 1,
        Damage = 8.1,
        Values = {
            PerMark = 4
        }
    },
    FallBack = {
        Reach = "Ranged",
        Name = "Fall Back",
        Description = "Leap back and loose an arrow mid-air for {Damage} physical damage that adds a {@Marked}. You\'re {@Evasive} until your next turn, and each attack you dodge Marks the attacker and brings your next turn closer.",
        Image = "rbxassetid://115327073331009",
        ManaCost = 10,
        Damage = 6,
        Cooldown = 2,
        Values = {
            Marks = 1,
            DodgeMarks = 1,
            Hasten = 1
        }
    },
    BearTrap = {
        Reach = "Ground",
        Name = "Bear Trap",
        Description = "Toss a bear trap under the target, pushing its next turn back. When that turn starts the trap snaps shut for {Damage} physical damage, adds {Marks} {@Marked} and leaves it {@Trapped} for {Turns} turns.",
        Image = "rbxassetid://90909930411093",
        ManaCost = 15,
        Cooldown = 1,
        Damage = 6,
        Values = {
            Turns = 2,
            Marks = 2,
            Push = 1
        }
    },
    ArrowRain = {
        Reach = "Ranged",
        Name = "Arrow Rain",
        Description = "Loose a volley into the sky that falls on every enemy in {Barrages} barrages, each dealing {Damage} physical damage. Each barrage has a {Chance} chance to add a {@Marked} to every enemy it hits.",
        Image = "rbxassetid://70694348205028",
        ManaCost = 25,
        Cooldown = 2,
        Damage = 2.5,
        AllTargets = true,
        Values = {
            Barrages = 3,
            Chance = "30%",
            MarkChance = 30
        }
    },
    MarkedForDeath = {
        Reach = "Ranged",
        Name = "Marked for Death",
        Description = "A shot for {Damage} that can\'t be dodged. Spends every {@Marked} on the target for {PerMark:Damage} more damage each. At {Max} Marks it\'s a Headshot: {Headshot}x damage, and crits multiply it again.",
        Image = "rbxassetid://94291797166809",
        ManaCost = 50,
        Cooldown = 5,
        Damage = 11.2,
        Values = {
            Max = 3,
            Headshot = 1.75,
            PerMark = 4
        }
    },
    SilverEyeMark = {
        Reach = "Ranged",
        Name = "Silver Eye",
        Description = "Look at an enemy through the Silver Eye. Until your next turn, every hit on it has 25% more critical chance. Doesn\'t use your turn. Recharges at camp.",
        Image = "",
        ManaCost = 0,
        ItemTarget = true,
        FreeAction = true
    },
    Thrust = {
        Reach = "Melee",
        Name = "Thrust",
        Description = "A piercing lunge for {Damage} damage that leaves the target with {@Bleed} for {Turns} turns.",
        Image = "",
        ManaCost = 20,
        Damage = 3.5,
        Values = {
            Turns = 2
        }
    },
    ElkCall = {
        Reach = "Self",
        Name = "Call of the Elk",
        Description = "Blow the elk horn. The divine elk answers, healing every hero for {Percent:Heal} of their maximum health.",
        Image = "",
        ManaCost = 0,
        AllTargets = true,
        Values = {
            Percent = "40%",
            HealPercent = 0.4
        }
    },
    HealingDraught = {
        Reach = "Self",
        Name = "Healing Draught",
        Description = "Drink a draught that heals you for {Percent:Heal} of your maximum health.",
        Image = "",
        ManaCost = 0,
        SelfCast = true,
        Values = {
            Percent = "30%",
            HealPercent = 0.3
        }
    },
    ManaTonic = {
        Reach = "Self",
        Name = "Mana Tonic",
        Description = "Drink a tonic that restores {Mana} mana.",
        Image = "",
        ManaCost = 0,
        SelfCast = true,
        Values = {
            Mana = 30
        }
    },
    Antivenom = {
        Reach = "Self",
        Name = "Antivenom",
        Description = "Drink an antivenom that clears {@Poison} and {@Bleed} from you.",
        Image = "",
        ManaCost = 0,
        SelfCast = true
    },
    WardingQuartz = {
        Reach = "Self",
        Name = "Warding Quartz",
        Description = "Break a shard of warding quartz that clears one debuff from every hero.",
        Image = "",
        ManaCost = 0,
        SelfCast = true
    },
    ShrapnelPot = {
        Reach = "Ranged",
        Name = "Shrapnel Pot",
        Description = "Throw a pot of scrap that deals {Damage} damage to every enemy.",
        Image = "",
        ManaCost = 0,
        AllTargets = true,
        Values = {
            Damage = 5
        }
    },
    BlastingCharge = {
        Reach = "Ranged",
        Name = "Blasting Charge",
        Description = "Light one of Harold\'s charges and throw it for {Damage} damage to every enemy.",
        Image = "",
        ManaCost = 0,
        AllTargets = true,
        Values = {
            Damage = 12
        }
    },
    RousingSalts = {
        Reach = "Self",
        Name = "Rousing Salts",
        Description = "Revive a fallen ally with {Percent:Heal} of their maximum health.",
        Image = "",
        ManaCost = 0,
        AllTargets = true,
        Values = {
            Percent = "25%",
            HealthPercent = 0.25
        }
    },
    WitchrootDraught = {
        Reach = "Self",
        Name = "Witchroot Draught",
        Description = "Drink a draught that heals you for {Percent:Heal} of your maximum health and restores {Mana} mana.",
        Image = "",
        ManaCost = 0,
        SelfCast = true,
        Values = {
            Percent = "15%",
            HealPercent = 0.15,
            Mana = 15
        }
    },
    HalvardWatch = {
        Reach = "Self",
        Name = "The Last Watch",
        SelfCast = true,
        Description = "Lays hands on the most wounded hero to heal them, or swears a hero to the Watch, leaving them {@Blessed} for {Turns} turns.",
        Image = "",
        ManaCost = 0,
        Cooldown = 0,
        Values = {
            Heal = 0.08,
            HealBelow = 0.9,
            Turns = 2
        }
    },
    Witchfire = {
        Reach = "Ranged",
        Name = "Witchfire",
        Description = "Hurls a lick of witchfire at a hero for {Damage} magic damage.",
        Image = "",
        ManaCost = 0,
        Damage = 3.6
    },
    BurnNameRibbon = {
        Reach = "Self",
        Name = "Burn a Name Ribbon",
        Description = "Your effigy falls apart and {@Nameless} ends.",
        Image = "",
        ManaCost = 0,
        SelfCast = true
    },
    Staggered = {
        Reach = "Self",
        Name = "Staggered",
        Description = "Hauls himself back up after the fall.",
        Image = "",
        ManaCost = 0
    },
    EmberFeast = {
        Reach = "Ranged",
        Name = "Devour the Flame",
        Description = "Rips every {@Witchburn} stack out of the party. Each stack burns its hero for {Rip:Damage} and heals her {Heal} of her health.",
        Image = "rbxassetid://111515945153819",
        ManaCost = 15,
        Cooldown = 3,
        AllTargets = true,
        Values = {
            Rip = 1.2,
            Heal = "4%"
        },
        Tuning = {
            Heal = 0.04
        }
    },
    Hew = {
        Reach = "Melee",
        Name = "Hew",
        Description = "A heavy greatsword swing for {Damage} physical damage. Builds {Rage} {@Rage} if it lands.",
        Image = "rbxassetid://134804554527330",
        ManaCost = 0,
        Damage = 6,
        Values = {
            Rage = 18
        }
    },
    RecklessSwing = {
        Reach = "Melee",
        Name = "Reckless Slashes",
        Description = "Three wild slashes for {Damage} damage in all, plus {PerRage:Damage} for every {Step} {@Rage} you\'re holding. It doesn\'t spend your Rage.",
        Image = "rbxassetid://96143636021208",
        ManaCost = 15,
        Cooldown = 1,
        Damage = 9.5,
        Values = {
            PerRage = 0.8,
            Step = 10
        }
    },
    Bloodrage = {
        Reach = "Self",
        Name = "Bloodletting",
        Description = "Pay {Cost} of your current health to become {@Bloodraged} for {Turns} turns.",
        Image = "rbxassetid://119011610948441",
        ManaCost = 0,
        HealthCost = 0.1,
        SelfCast = true,
        Cooldown = 4,
        Values = {
            Cost = "10%",
            Turns = 3,
            Dealt = "25%"
        }
    },
    Bloodthirst = {
        Reach = "Melee",
        Name = "Bloodthirst",
        Description = "Spend {RageCost} {@Rage} on a greedy cut for {Damage} damage that heals you for {Heal} of the damage dealt plus {Missing} of your missing health, and clears your Blood Debt.",
        Image = "rbxassetid://138018454586465",
        ManaCost = 0,
        RageCost = 40,
        Cooldown = 1,
        Damage = 9,
        Values = {
            RageCost = 40,
            Heal = "30%",
            HealShare = 0.3,
            Missing = "8%",
            MissingShare = 0.08
        }
    },
    Earthsplitter = {
        Reach = "Ground",
        Name = "Earthsplitter",
        Description = "Drive the greatsword into the ground and send a fissure tearing to every enemy for {Damage} damage each, plus {PerRage:Damage} for every {Step} {@Rage} you\'re holding.",
        Image = "rbxassetid://104361418059588",
        ManaCost = 25,
        Cooldown = 2,
        AllTargets = true,
        Damage = 5,
        Values = {
            PerRage = 1,
            Step = 25
        }
    },
    Wrathfall = {
        Reach = "Melee",
        Name = "Wrathfall",
        Description = "Needs {RageMin} {@Rage} and spends it all. Crash down for {Damage}, +{PerRage:Damage} per {Step} Rage. At full Rage, +{Crit} crit chance. Can\'t be dodged.",
        Image = "rbxassetid://125263069357255",
        ManaCost = 0,
        RageMin = 75,
        Cooldown = 3,
        Damage = 14,
        Values = {
            PerRage = 1,
            Step = 4,
            RageMin = 75,
            Crit = "35%",
            CritBonus = 35
        }
    },
    ThornseerStruggle = {
        Name = "Struggle",
        Description = "Fights free from inside the trap.",
        Image = "rbxassetid://99401878959565",
        ManaCost = 0,
        Damage = 9,
        Reach = "Melee"
    },
    HexMawStruggle = {
        Name = "Struggle",
        Description = "Fights the maw from inside.",
        Image = "rbxassetid://96927176859930",
        ManaCost = 0,
        Damage = 4,
        Reach = "Melee"
    },
    HexJab = {
        Reach = "Melee",
        Name = "Hex Jab",
        Description = "Two quick punches for {Hit:Damage} physical damage each. Every punch that lands adds {Stacks} {@Witchburn}.",
        Image = "rbxassetid://123327371364890",
        ManaCost = 0,
        Damage = 5,
        Values = {
            Hit = 2.5,
            Stacks = 1
        }
    },
    DevourTheFlame = {
        Reach = "Ranged",
        Name = "Devour the Flame",
        Description = "Draw every {@Witchburn} stack out of every enemy and heal {PerStack:Heal} for each one. Stacks past the {Full}th heal half as much. In {@Hexflame} it draws your own stacks too and puts you out.",
        Image = "rbxassetid://111515945153819",
        ManaCost = 15,
        Cooldown = 2,
        AllTargets = true,
        Values = {
            PerStack = 1.5,
            Full = 10
        }
    },
    Witchbrand = {
        Reach = "Melee",
        Name = "Witchbrand",
        Description = "A burning palm for {Damage} physical damage that adds {Stacks} {@Witchburn}. If the target already had {Leap} or more, {Spread} stack leaps to each enemy beside it.",
        Image = "rbxassetid://125490233604323",
        ManaCost = 15,
        Cooldown = 1,
        Damage = 9,
        Values = {
            Stacks = 2,
            Leap = 3,
            Spread = 1
        }
    },
    Kindle = {
        Reach = "Self",
        Name = "Kindle",
        Description = "Wrap yourself in witchfire for {Turns} turns: take {Cut} less damage, and every enemy that attacks you catches {Stacks} {@Witchburn}. Draws attention ({Threat} threat).",
        Image = "rbxassetid://79018559815129",
        ManaCost = 10,
        Cooldown = 2,
        SelfCast = true,
        Values = {
            Cut = "15%",
            Stacks = 1,
            Threat = "+400",
            Turns = 2
        }
    },
    PyreSweep = {
        Reach = "Melee",
        Name = "Pyre Sweep",
        Description = "A burning backhand across the whole line: {Damage} physical damage and {Stacks} {@Witchburn} to every enemy.",
        Image = "rbxassetid://72107655335481",
        ManaCost = 25,
        Cooldown = 2,
        Damage = 4,
        AllTargets = true,
        Values = {
            Stacks = 1
        }
    },
    Hexflame = {
        Reach = "Self",
        Name = "Hexflame",
        Description = "Set yourself alight and enter {@Hexflame}. You burn with your own {@Witchburn}, one more stack each turn, but every Witchburn you apply adds one more and enemies that hit you catch {Retaliate}. Lasts until you Devour the Flame.",
        Image = "rbxassetid://122253894535541",
        ManaCost = 30,
        Cooldown = 4,
        SelfCast = true,
        Values = {
            Retaliate = 2
        }
    },
    HallowedCut = {
        Reach = "Melee",
        Name = "Hallowed Cut",
        Description = "A two-handed cut for {Damage} physical damage. In {@AspectAegis} you are {@Braced} until your next turn; in {@AspectZeal} it adds {Holy:Damage} holy damage.",
        Image = "rbxassetid://128138783500874",
        ManaCost = 0,
        Damage = 5,
        Values = {
            Holy = 2,
            BracedPercent = "10%"
        }
    },
    OathOfArms = {
        Reach = "Self",
        Name = "Oath of Arms",
        Description = "Swear an oath over one or two of your party, yourself included: over two it holds for {Turns} of your turns, over just one for {Long}. In {@AspectAegis} they heal {Heal:Heal} and are {@Steeled}: they take {Cut} less damage, and you are {@Taunting} for a round. In {@AspectZeal} they\'re {@Anointed}: their hits deal {Bonus:Damage} more as holy damage, and their first hit each turn sets {@HolyFlame}.",
        Image = "rbxassetid://126701332792940",
        ManaCost = 10,
        Cooldown = 2,
        AllyTarget = true,
        AllyTargets = 2,
        Values = {
            Turns = 2,
            Long = 3,
            Cut = "15%",
            Bonus = "15%",
            Heal = "4 + 0.5 per level",
            HealBase = 4,
            HealPerLevel = 0.5
        }
    },
    SmitingBlow = {
        Reach = "Melee",
        Name = "Smiting Blow",
        Description = "Bring the longsword down for {Damage} physical damage.",
        Image = "rbxassetid://75333135280396",
        ManaCost = 15,
        Cooldown = 1,
        Damage = 12
    },
    Rebuke = {
        Reach = "Melee",
        Name = "Rebuke",
        Description = "Strike for {Damage} physical damage and leave the target {@Weakness} for {Turns} turns: it deals {Percent} less damage.",
        Image = "rbxassetid://107185872565098",
        ManaCost = 15,
        Cooldown = 2,
        Damage = 8,
        Values = {
            Turns = 2,
            Percent = "20%"
        }
    },
    Consecrate = {
        Reach = "Ground",
        Name = "Consecrate",
        Description = "Drive your sword into the ground for {Damage} holy damage to every enemy. For {Turns} turns, your turns start by healing every ally {Pulse:Heal} in {@AspectAegis}, or setting {@HolyFlame} on every enemy in {@AspectZeal}.",
        Image = "rbxassetid://109936090948277",
        ManaCost = 25,
        Cooldown = 3,
        Damage = 4,
        DamageType = "Holy",
        AllTargets = true,
        Values = {
            Turns = 3,
            Pulse = "3 + 0.4 per level"
        }
    },
    FinalJudgement = {
        Reach = "Melee",
        Name = "Final Judgement",
        Description = "One unblockable strike that passes the verdict of your stance. In {@AspectAegis}: a great slash of light hurled at the target for {Aegis:Value} holy damage; every ally heals {Heal:Heal}, is {@Steeled} for {Steel} of your turns and sheds its longest harmful effect, and you are {@Taunting} for a round. In {@AspectZeal}: a leaping slam for {Zeal:Damage} physical damage, {ExecuteBonus}% more to a target under {ExecuteBelow}% health, and {@HolyFlame} on every enemy; a kill cuts the cooldown to {KillCooldown} turns. Then your stance switches for free, with the usual switch payout.",
        Image = "rbxassetid://79546253035551",
        ManaCost = 35,
        Cooldown = 4,
        Damage = 18,
        DamageType = "Physical",
        StanceScaling = { {
                Label = "Aegis",
                Type = "Holy",
                Share = "AegisPhys"
            }, {
                Label = "Zeal",
                Share = "ZealHoly"
            } },
        Values = {
            Zeal = 18,
            Aegis = 14,
            AegisPhys = 0.5,
            ZealHoly = 0.5,
            Steel = 2,
            Cleanse = 1,
            Heal = "4 + 0.5 per level",
            HealBase = 4,
            HealPerLevel = 0.5,
            ExecuteBelow = 40,
            ExecuteBonus = 50,
            KillCooldown = 2
        }
    }
};