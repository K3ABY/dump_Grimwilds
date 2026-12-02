-- Decompiled with Potassium's decompiler.

local EffectData = require(script.Parent.EffectData);
local WildsData = require(script.Parent.WildsData);
local u1 = {
    PackBorn = {
        Name = "Pack-Born",
        Description = "Cairn Whelps share one turn. When it comes, the whole pack surges in together.",
        Values = {}
    },
    YoungBlood = {
        Name = "Young Blood",
        Description = "Gains {Rage} {@Rage} at the start of each of his turns. Reckless Swing costs him {Cost} of his max health and spends all his {@Rage}.",
        Values = {
            Rage = 10,
            Cost = "8%"
        },
        Tuning = {
            Rage = 10,
            Cost = 0.08
        }
    },
    TheHunt = {
        Icon = "rbxassetid://73636751446749",
        Name = "The Hunt",
        Description = "At half health the bear wakes: he acts twice every turn, he can\'t block, and at the start of each of his turns the hero who hurt him most since his last turn becomes his {@Quarry}. His single-target moves go for the Quarry, and his hits on it build double {@Rage}.",
        Values = {
            WakeAt = "50%"
        },
        Tuning = {
            WakeAt = 0.5,
            RageMult = 2
        }
    },
    Unbowed = {
        Icon = "rbxassetid://105258673952155",
        Name = "Unbowed",
        Description = "Can\'t be frozen, stunned, shocked, held, webbed or taunted.",
        Values = {}
    },
    BoneWard = {
        Name = "Bone Ward",
        Description = "Takes {Percent} less damage for each lit mark of the Rite. When the Coil answers and the marks go dark, he mends {Mend} of his health, then the plates burst off and he\'s {@Vulnerable} until his next turn.",
        Values = {
            Percent = "16%",
            Mend = "10%"
        }
    },
    TitheBound = {
        Icon = "rbxassetid://128565616515673",
        Name = "The Tithe",
        Description = "Every tithe he collects gives him {Damage} more damage, up to {Max}. Once the Mask has taken him, each Tithe counts twice.",
        Values = {
            Damage = "8%",
            Max = 6
        }
    },
    TitheScales = {
        Icon = "rbxassetid://101557668386675",
        Name = "Keep the Scales Even",
        Description = "The Keeper and Chasmjaw are weighed on the tithe scales. Every hit tips the scales toward the one it lands on. Once one has lost {Gap} more of its health than the other ({Solo} against a lone hero, {Two} against two), the scales tip: they gain a Tithe and the scales settle. Ends when either falls.",
        Values = {
            Gap = "35%",
            Solo = "50%",
            Two = "45%"
        }
    },
    ChasmLeashed = {
        Icon = "rbxassetid://119894720534834",
        Name = "Leashed",
        Description = "While the Tithe-Keeper stands, it goes for the hero who owes the most tithe, the one his Rite would turn to. Against a lone hero it acts every other round, and against two it rests every third round.",
        Values = {}
    },
    SorrelLucidMoments = {
        Icon = "rbxassetid://110200762838829",
        Name = "Lucid Moments",
        Description = "At {First}, {Second} and {Third} health he comes back to himself until his next turn. Spare him and he gains Resolve; strike him and he takes {Taken} more damage, but the blight lashes back for {Recoil}.",
        Values = {
            First = "75%",
            Second = "50%",
            Third = "25%",
            Taken = "50%",
            Recoil = 2.5
        }
    },
    SorrelSickness = {
        Icon = "rbxassetid://95695884352436",
        Name = "The Sickness",
        Description = "Every second round the blight gnaws {Gnaw} of his health.",
        Values = {
            Gnaw = "3%",
            GnawShare = 3
        }
    },
    SableForesight = {
        Icon = "rbxassetid://127660795776009",
        Name = "Foresight",
        Description = "Each round he Reads a hero, two against three or more. A Read hero\'s attack on him opens a feint check: time it and switch skills to Outwit him, or he dodges.",
        Values = {}
    },
    SableSolved = {
        Icon = "rbxassetid://119349576157662",
        Name = "Solved",
        Description = "A skill a hero uses on him {Uses} times is Solved for {Turns} turns: it deals {Cut} less and he answers with a free Gilded Talons. Basics are never Solved.",
        Values = {
            Uses = 3,
            Turns = 2,
            Cut = "60%"
        }
    },
    SableHoard = {
        Icon = "rbxassetid://133332596003798",
        Name = "Hoard",
        Description = "Each Hoard gives {Dealt} more damage and {Taken} less damage taken, up to {Max}. Crits, Outwitting him and returning his coin knock one loose.",
        Values = {
            Dealt = "6%",
            Taken = "3%",
            Max = 6
        }
    },
    SableThreeMoves = {
        Icon = "rbxassetid://131047857423659",
        Name = "Three Moves Ahead",
        Description = "At half health his fake crown falls. He Reads one more hero and starts laying out plans of three moves.",
        Values = {}
    },
    DreadThoughtAndMemory = {
        Icon = "rbxassetid://82897787214150",
        Name = "Thought and Memory",
        Description = "Each raven that reaches him also Solves the last skill its victim used. While any raven lives, Foresight reads one more hero, and the feint window is shorter.",
        Values = {}
    },
    DreadNothingEscapesMe = {
        Icon = "rbxassetid://83271754337508",
        Name = "Nothing Escapes Me",
        Description = "Called It always calls two heroes. Alone, he calls your next two moves in order. A hero he calls right also loses a passing buff to him.",
        Values = {}
    },
    DreadPerfectPlan = {
        Icon = "rbxassetid://107858885184486",
        Name = "The Perfect Plan",
        Description = "Once, at 25% health, he lays out a perfect plan. Break two of its steps (clip the dive, break a step, return the coin, kill a carrying raven, or Outwit him) and he\'s Unforeseen: the plan collapses, Checkmate never comes and he\'s Rattled. If it holds, Checkmate hits every hero.",
        Values = {}
    },
    StarvedHunts = {
        Icon = "rbxassetid://87018917099441",
        Name = "Hunts by Sound",
        Description = "It goes for whoever hurt it most since its last turn. A hero lost in the mist ({@Enshrouded}) is lost to it.",
        Values = {}
    },
    StarvedRegrowth = {
        Icon = "rbxassetid://84076614239837",
        Name = "Regrowth",
        Description = "At the end of each round it heals {Heal} of its health from the hedges, unless the party dealt {Break} of its health that round.",
        Values = {
            Heal = "4%",
            HealShare = 4,
            Break = "12%",
            BreakShare = 12
        }
    },
    StarvedPallFed = {
        Icon = "rbxassetid://115253748124718",
        Name = "Fed by the Pall",
        Description = "It grows with the fog it hunted in: up to {Damage} more damage and {Health} more health, by how thick the Pall was when the fight began.",
        Values = {
            Damage = "15%",
            DamageShare = 15,
            Health = "10%",
            HealthShare = 10
        }
    },
    StarvedRavenous = {
        Icon = "rbxassetid://138419728633190",
        Name = "Ravenous",
        Description = "Against three heroes it rakes again each round for {Three}; against four, for {Four}. Against a lone hero it deals {Solo} of its damage.",
        Values = {
            Three = "80%",
            ThreeShare = 80,
            Four = "120%",
            FourShare = 120,
            Solo = "90%",
            SoloShare = 90
        }
    },
    ChasmUnleashed = {
        Icon = "rbxassetid://110842351450773",
        Name = "Unleashed",
        Description = "If the Keeper falls first, its brow plates split and it\'s {@Unleashed}: {Damage} more damage, Rend catches a second hero, and it hunts by sound, going for whoever dealt the most damage since its last turn and passing over Guarding heroes unless they all are. The Rite circle lights in full.",
        Values = {
            Damage = "40%"
        }
    },
    ChasmSharedTithe = {
        Icon = "rbxassetid://88306637477249",
        Name = "The Tithe Is Shared",
        Description = "The Keeper\'s Tithe feeds it too: {Damage} more damage for each Tithe, and it heals {Heal} of its health for each Tithe he gains.",
        Values = {
            Damage = "8%",
            Heal = "3%"
        }
    },
    NothingLeftToHold = {
        Icon = "rbxassetid://87438766141790",
        Name = "Nothing Left to Hold",
        Description = "If Chasmjaw falls first, the Mask takes him at once (or he gains {Tithe} Tithes if it already has) and he heals {Heal} of his health.",
        Values = {
            Tithe = 2,
            Heal = "20%"
        }
    },
    DreadShortLeash = {
        Icon = "rbxassetid://89025887791582",
        Name = "Short Leash",
        Description = "The slam after Drag to the Altar deals {Damage} more damage.",
        Values = {
            Damage = "a third"
        }
    },
    DreadFromTheChasm = {
        Icon = "rbxassetid://129001338183012",
        Name = "From the Chasm",
        Description = "Once Unleashed, every third turn (fourth against one or two heroes) it climbs into the chasm and can\'t be targeted. On its next turn it drops on the loudest hero who isn\'t Guarding for {Damage} damage.",
        Values = {
            Damage = 5.5
        }
    },
    MaskTakesHim = {
        Icon = "rbxassetid://98014580228923",
        Name = "The Mask Takes Him",
        Description = "At half health the First Mask splits open and takes him. He rises off the altar, lights a mark of the Rite, deals {Damage} more damage, collects debts more often, and trades Smoke of Offering for Maw of the First Mask and Hungering. With three or more heroes, a captive rises with him.",
        Values = {
            Damage = "25%"
        }
    },
    DreadDoubleTithe = {
        Icon = "rbxassetid://108936437087273",
        Name = "Double Tithe",
        Description = "An unpaid tithe gives him two Tithes."
    },
    DreadUnfreedRise = {
        Icon = "rbxassetid://120782911191156",
        Name = "The Unfreed Rise",
        Description = "When the Mask takes him, every captive still caged rises as a delver thrall, up to {Max}. Each one heals him {Heal} of his health at the start of his turn.",
        Values = {
            Max = 2,
            Heal = "2%"
        }
    },
    MaskSplits = {
        Name = "The Mask Splits",
        Description = "At half health his mask cracks open. He lights a mark of the Rite, deals {Damage} more damage for the rest of the fight, and passes Sentence more often.",
        Values = {
            Damage = "25%"
        }
    },
    MawRite = {
        Name = "The Rite",
        Description = "The Mawsworn share a rune circle with {Marks} marks ({Solo} against a lone hero). Each lit mark gives every Mawsworn {Zeal} more damage. When all are lit, the Coil answers: {Damage} magic damage to every hero and {@Weakness} for 1 turn, and the marks go dark. In the Gloom one mark starts lit.",
        Values = {
            Marks = 3,
            Solo = 4,
            Zeal = "10%",
            Damage = 2.5
        }
    },
    RiteChant = {
        Name = "Coil Chant",
        Description = "Every move it makes starts a chant ({@Chanting}). If the chant holds until its next turn, a mark of the Rite lights. A hit for {Break} of its health, or {@Dazed}, Frozen, {@Bound} or Cocooned, breaks the chant.",
        Values = {
            Break = "a quarter"
        }
    },
    SwornReach = {
        Name = "Sworn Reach",
        Description = "Once a round, when a hero hits a chanting Mawsworn, it hooks that hero with the glaive.",
        Values = {}
    },
    LastLight = {
        Name = "Last Light",
        Description = "When it dies, its lantern shatters on the circle and lights a mark of the Rite.",
        Values = {}
    },
    SoulSiphon = {
        Icon = "rbxassetid://87261158330062",
        Name = "Soul Siphon",
        Description = "When you or your dead land the killing blow, your lantern drinks the soul for {Mana} mana.",
        Values = {
            Mana = 8
        },
        Tuning = {
            Mana = 8
        }
    },
    SoulChains = {
        Icon = "rbxassetid://130102132813595",
        Name = "Soul Chains",
        Description = "Your lantern moves and your dead\'s commanded hits add a {@SoulChain}, up to 3 per enemy. Your dead deal {Bonus} more damage to an enemy for each chain on it. Unburden detonates them.",
        Values = {
            Bonus = "5%"
        },
        Tuning = {
            Bonus = 0.05
        }
    },
    SoulBulwark = {
        Icon = "rbxassetid://125575764229055",
        Name = "Tower Shield",
        Description = "Empowered, your Knight takes up a tower shield. Its share of your {@SoulForce} grows to {Thread} of your max health and it hits {Soft} softer, and Invoke raises a {@Shieldwall}: until your next turn the Knight takes {Share} of each hit, then the party takes {Resist} less, and enemies that hit them take {Thorns} of that damage back as thorns.",
        Values = {
            Thread = "80%",
            Soft = "20%",
            Resist = "10%",
            Share = "20%",
            Thorns = "10%"
        },
        Tuning = {
            Thorns = 0.1
        }
    },
    SoulTrapper = {
        Icon = "rbxassetid://102592977149433",
        Name = "Trapper",
        Description = "Empowered, your Marksman carries a soul bola. Invoke throws it, leaving the target and the nearest other enemy {@Tangled} for {Turns} turns, and its share of your {@SoulForce} grows to {Thread}. Its arrows hit {Soft} softer.",
        Values = {
            Turns = 2,
            Thread = "50%",
            Soft = "20%"
        }
    },
    BreakingPoint = {
        Icon = "rbxassetid://120198344998562",
        Name = "Breaking Point",
        Description = "When a summon\'s {@SoulForce} breaks, it bursts for {Percent} of that summon\'s share as magic damage to every enemy.",
        Values = {
            Percent = "25%"
        },
        Tuning = {
            Percent = 0.25
        }
    },
    SharedBurden = {
        Icon = "rbxassetid://107531532559852",
        Name = "Shared Burden",
        Description = "While both of your summons stand, you take {Percent} less damage.",
        Values = {
            Percent = "5%"
        },
        Tuning = {
            Cut = 0.05
        }
    },
    BoneBulwark = {
        Icon = "rbxassetid://107531532559852",
        Name = "Bone Bulwark",
        Description = "While the Grave Colossus stands, allies take {Percent} less damage.",
        Values = {
            Percent = "20%"
        },
        Tuning = {
            Percent = 20
        }
    },
    SoulWeave = {
        Icon = "rbxassetid://81116226213069",
        Name = "Soul Weave",
        Description = "While the Chain Weaver stands, each of your Soul Chains counts as one and a half for everything that scales per chain.",
        Values = {
            Scale = "1.5"
        },
        Tuning = {
            Scale = 1.5
        }
    },
    SoulToll = {
        Icon = "rbxassetid://81116226213069",
        Name = "Soul Toll",
        Description = "{Percent} of the Pale Reaper\'s damage mends its Soul Force.",
        Values = {
            Percent = "15%"
        },
        Tuning = {
            Share = 0.15
        }
    },
    SoulHarvest = {
        Icon = "rbxassetid://81116226213069",
        Name = "Soul Harvest",
        Description = "When an enemy with your Soul Chains dies, you gain {Soul} mana for each chain.",
        Values = {
            Soul = 5
        },
        Tuning = {
            Soul = 5
        }
    },
    GraveWard = {
        Icon = "rbxassetid://84660393640165",
        Name = "Grave Ward",
        Description = "When one of your summons falls, you gain a {@Warded} worth {Percent} of your max health.",
        Values = {
            Percent = "20%"
        },
        Tuning = {
            Percent = 0.2
        }
    },
    BoundDead = {
        Icon = "rbxassetid://75748668118854",
        Name = "Bound Dead",
        Description = "Your Soul Knight and Soul Marksman stand with you from the start of every fight and can\'t be targeted. Their strength is your {@SoulForce}, sized from your max health: the Knight\'s share ({Knight}) takes your damage first, then the Marksman\'s ({Marksman}), then your health. A summon whose share runs out falls, and returns whole {Turns} turns later for {Cost} mana plus {CostShare} of its max Soul Force. Your dead can\'t be healed. Healing you fills your missing health first, and whatever is left over restores Soul Force for {Heal} as much. Max health you gain goes {Own} to your health and {Force} to your Soul Force. If you fall, they fall with you.",
        Values = {
            Knight = "60%",
            Marksman = "45%",
            Turns = 2,
            Cost = 20,
            CostShare = "25%",
            Heal = "1/3",
            Own = "1/3",
            Force = "2/3"
        },
        Tuning = {
            Knight = 0.6,
            Marksman = 0.45,
            Turns = 2,
            Cost = 20,
            CostShare = 0.25,
            HealShare = 0.3333333333333333,
            ForceShare = 0.6666666666666666,
            Forms = {
                Greatsword = {
                    Thread = 0.5,
                    Damage = 1.5,
                    Cleave = 0.5
                },
                Bulwark = {
                    Thread = 0.8,
                    Damage = 0.8,
                    Resist = 10,
                    Share = 20
                },
                HeavyBow = {
                    Thread = 0.35,
                    Damage = 1.5
                },
                Trapper = {
                    Thread = 0.5,
                    Damage = 0.8,
                    Turns = 2,
                    Echo = 25
                }
            }
        }
    },
    SoulBound = {
        Icon = "",
        Name = "Soul-Bound",
        Description = "Raised from a Soulwarden\'s lantern. Fights with its keeper\'s strength and goes out when the lantern goes dark.",
        Values = {},
        Tuning = {}
    },
    StickyFingers = {
        Name = "Sticky Fingers",
        Description = "After {Steals} steals it starts {@Fleeing} and bolts with the gold. Kill it first and the sack bursts: every robbed hero gets their gold back with {Bonus} extra.",
        Values = {
            Steals = 2,
            Turns = 1,
            Share = 50,
            Bonus = "50%"
        }
    },
    LooseChange = {
        Name = "Fat Sack",
        Description = "Carries {Sack} gold for every hero. Each hit knocks {Spill} out, but never below {Floor}. Kill him and the sack bursts: every hero gets what\'s left.",
        Values = {
            Sack = 480,
            Spill = 5,
            Floor = 150
        }
    },
    Tithes = {
        Icon = "rbxassetid://98367118531939",
        Name = "Tithes",
        Description = "Every hit he lands takes a tithe: one of your buffs, or {Mana} mana. Kill him and every tithe comes back.",
        Values = {
            Mana = 6
        }
    },
    Flares = {
        Icon = "rbxassetid://73502755762280",
        Name = "Flares",
        Description = "A lit flare calls a raider next round, unless someone hits the flare-bearer first. Up to {Calls} raiders a fight.",
        Values = {
            Calls = 2
        }
    },
    Tolls = {
        Icon = "rbxassetid://90168817417071",
        Name = "Tolls",
        Description = "Every {Every} rounds the bell rings and every hero is {@Soaked}, unless someone hit him that round.",
        Values = {
            Every = 3,
            Turns = 2
        }
    },
    AlmsCharm = {
        Icon = "rbxassetid://138087198963070",
        Name = "Alms",
        Description = "The first buff you lose each fight heals you for {Percent} of your max health.",
        Values = {
            Percent = "8%",
            Share = 0.08
        }
    },
    LookoutSpyglass = {
        Icon = "rbxassetid://123887303743275",
        Name = "Spyglass",
        Description = "On the road vote, see the next road\'s card types a step early.",
        Values = {}
    },
    DrownedHandbell = {
        Icon = "rbxassetid://77361008858268",
        Name = "Drowned Toll",
        Description = "On your turn, ring the bell: the most afflicted hero sheds every debuff. Recharges at camp.",
        Values = {}
    },
    SiltLung = {
        Icon = "rbxassetid://74720122035307",
        Name = "Silt Lung",
        Description = "Soaked only lasts one turn on you, and nothing can drag you under."
    },
    UndyingLamp = {
        Icon = "rbxassetid://127458953357071",
        Name = "Still Burning",
        Description = "The first time each fight you would be Lured, you aren\'t."
    },
    LampFlame = {
        Icon = "rbxassetid://127458953357071",
        Name = "The Undying Lamp",
        Description = "You carry the delver lamp. While it burns you can\'t be Lured, and your hits on Wickmoths, Lurecrawlers and Lampwhelks deal 15% more. Their hits put it out a little at a time, unless you Guard."
    },
    Hungering = {
        Icon = "rbxassetid://70686131748015",
        Name = "Hungering",
        Description = "Your weapon deals 8% more damage. End a turn without landing a hit and it bites you for 4% of your health. It can\'t be taken off this run."
    },
    EdgeboundHunger = {
        Icon = "rbxassetid://94274610951821",
        Name = "The Blade\'s Bearer",
        Description = "Hits whoever leads the race for the blade 20% harder."
    },
    WaysideWard = {
        Icon = "rbxassetid://103016627885733",
        Name = "Turn the Blow",
        Description = "At the start of a fight your whole party is warded: the first enemy hit on any of you does no damage. Once it\'s used, it comes back at your next camp."
    },
    WardenWard = {
        Icon = "rbxassetid://103016627885733",
        Name = "Warded",
        Description = "Starts every fight warded by its ward-stone: the first hit it takes does no damage."
    },
    WardBearerTrait = {
        Name = "The Ward-Stone",
        Description = "Whoever carries the shrine\'s ward-stone takes every attack. Pass it to an ally on your turn."
    },
    WishingCoin = {
        Icon = "rbxassetid://82652987234122",
        Name = "Make a Wish",
        Description = "At each camp, wish on the coin: pick one of three boons. It lasts for your next fight."
    },
    WellTrait = {
        Name = "Down the Well",
        Description = "Drags a hero down the well with silk. They can\'t act or be hit until an ally pulls the rope, or they climb out."
    },
    CartCover = {
        Name = "Behind the Cart",
        Description = "The blade at the back fights from behind the peddler\'s cart and can\'t be hit while it stands. When the others fall, it steps out."
    },
    BladeCowl = {
        Icon = "rbxassetid://72926699410413",
        Name = "Cut Back",
        Description = "Whenever you dodge an attack, you cut back at whoever threw it for 8 damage. Once per turn."
    },
    HolySmite = {
        Icon = "",
        Name = "Holy Smite",
        Description = "When you land a critical hit, a holy smite strikes the same foe for 5 damage. Once per turn."
    },
    KnightsOath = {
        Name = "The Knight\'s Oath",
        Description = "Each round he names an oath. Keep it and he weakens; break it and he hardens."
    },
    BrambleRegrowth = {
        Name = "Regrowth",
        Description = "Hits on it can sprout a thornling out of the ivy. Fire or frost withers the shoots instead."
    },
    RingHidden = {
        Name = "Hidden in the Ring",
        Description = "Only a hero who has eaten one of the ring\'s caps can see it to hit it. A new cap grows every round, and it eats them to heal."
    },
    PocketCap = {
        Icon = "",
        Name = "Pocket Cap",
        Description = "Once per fight, take a bite for a random taste: a heal, a Frenzy, or poison. Doesn\'t use your turn."
    },
    Thornbound = {
        Icon = "",
        Name = "Thornbound",
        Description = "When a melee hit lands on you, the attacker takes {Damage:Damage} of the damage it dealt.",
        Values = {
            Damage = "15%",
            Share = 0.15
        }
    },
    HermitLessons = {
        Name = "Lessons the Hard Way",
        Description = "A spar, not a killing: his blows never take a hero below 1 health. Every hero he hits learns a Lesson, and the Lessons stay for the run if you beat him."
    },
    HermitPatience = {
        Icon = "",
        Name = "Patience",
        Description = "If you took no damage since your last turn, you regain {Mana:Mana} mana at the start of your turn.",
        Values = {
            Mana = 5,
            ManaAmount = 5
        }
    },
    Turnabout = {
        Icon = "",
        Name = "Turnabout",
        Description = "When a foe\'s hit lands on you, a 12% chance you take none of it and the foe takes it instead."
    },
    TrapperLeash = {
        Name = "The Leash",
        Description = "His snared pups fight for him while he holds the leash. Bring him down first and every pup still standing is yours for the run."
    },
    OnTheWire = {
        Name = "On the Wire",
        Description = "A wolf pup on the Trapper\'s wire. It fights because it has to. Kill the Trapper and it goes free."
    },
    SwindlersHoop = {
        Icon = "",
        Name = "Hired Help",
        Description = "On your turn, use the hoop and pay {Cost} gold. A goblin joins the fight on your side. Recharges at camp.",
        Values = {
            Cost = 75
        }
    },
    Riddler = {
        Name = "A Deal Is a Deal",
        Description = "Answer {Answers} of her riddles and she yields: the fight ends as a win. While {@Staggered} she takes {Percent}% more damage.",
        Values = {
            Answers = 3,
            Percent = 20
        }
    },
    RiddleAnswer = {
        Name = "One Answer",
        Description = "Holds one answer to Silvereye\'s riddle. Strike her if she\'s right and Silvereye is {@Staggered}. Strike her if she\'s wrong and every hero is {@Blinded}."
    },
    SilverEye = {
        Icon = "",
        Name = "Silver Eye",
        Description = "On your turn, look at an enemy through the eye. Until your next turn, every hit on it has 25% more critical chance. It doesn\'t use up your turn and recharges at camp."
    },
    Grit = {
        Icon = "rbxassetid://109442098120974",
        Name = "Grit",
        Description = "Damage you take or block builds {@Grit}. On your next turn your attacks deal {Per} more damage for every point of it, up to {Cap}.",
        Values = {
            Per = "4%",
            Cap = "30%"
        }
    },
    WarriorsSpirit = {
        Icon = "rbxassetid://136443629172442",
        Name = "Warrior\'s Spirit",
        Description = "Once per encounter, dropping to half health: gain {Mana} mana, become {@Rallied} for {Turns} turns and ready Retribution.",
        Values = {
            Mana = 10,
            Turns = 3
        }
    },
    ActionSurge = {
        Icon = "rbxassetid://126021576504380",
        Name = "Action Surge",
        Description = "Your basic attack follows up with a second strike for {Percent} of its damage.",
        Values = {
            Percent = "20%"
        }
    },
    ThickHide = {
        Name = "Thick Hide",
        Description = "Physical hits deal {Reduction} less damage to it, but never less than half.",
        Values = {
            Reduction = 1
        }
    },
    OreHide = {
        Name = "Ore Hide",
        Description = "Three ore plates armor his back, each with {Armor} armor. While a plate holds, hits wear down its armor and only {Through} of the damage reaches him. The hit that breaks a plate tears it off, and the rest of that hit lands in full. {@Bleed}, {@Poison} and other damage over time go around the plates.",
        Values = {
            Armor = 8,
            Through = "30%",
            ThroughPercent = 30
        }
    },
    Stoneshell = {
        Name = "Stoneshell",
        Description = "Fights inside a shell of living rock that takes {Percent} less damage from hits. A critical hit or a hit of {Break} or more cracks it open, leaving it {@Cracked} for {Turns} turns.",
        Values = {
            Percent = "60%",
            Break = 8,
            Turns = 2
        }
    },
    StrawStuffed = {
        Name = "Straw-Stuffed",
        Description = "Has little blood to spill but burns easily. Takes only a third of the damage from {@Bleed}, and {Fire} more from fire and Witchburn.",
        Values = {
            Fire = "25%"
        }
    },
    GoblinInDisguise = {
        Name = "In Disguise",
        Description = "Starts the fight disguised as another enemy in it and uses that enemy\'s basic attack at {Share} damage. The first hit on it does no damage: it breaks the disguise, and the top goblin chops the hero who hit it.",
        Values = {
            Share = "half"
        }
    },
    GoblinSecondGoblin = {
        Name = "Second Goblin",
        Description = "Two lives. At 0 health the top goblin falls, and the bottom goblin fights on alone with {Share} of the health, quicker, with a knife.",
        Values = {
            Share = "half"
        }
    },
    GoblinBadBlood = {
        Name = "Bad Blood",
        Description = "The last goblin\'s first Ankle Stab goes for whoever killed the top goblin and deals {Bonus} more damage.",
        Values = {
            Bonus = "50%"
        }
    },
    ShamanSmashedBag = {
        Name = "Smashed Bag",
        Description = "When he dies his bag breaks, and a random potion splashes every hero: {@Poison}, {@Blinded} or {@Weakness} for {Turns} turn.",
        Values = {
            Turns = 1
        }
    },
    ShamanHidesBehindFriends = {
        Name = "Hides Behind Friends",
        Description = "Takes {Percent} less damage while another goblin is standing.",
        Values = {
            Percent = "25%"
        }
    },
    ShamanButterfingers = {
        Name = "Butterfingers",
        Description = "Each potion he throws has a {Chance} chance to splash the hero next to the target too, at half the damage and effect.",
        Values = {
            Chance = "20%"
        }
    },
    GrubThickSkull = {
        Name = "Thick Skull",
        Description = "The first hit he takes each round does {Percent} less damage.",
        Values = {
            Percent = "30%"
        }
    },
    GrubLittleBuddies = {
        Name = "Little Buddies",
        Description = "Deals {Percent} more damage while {Need} or more other goblins are standing.",
        Values = {
            Percent = "20%",
            Need = 2
        }
    },
    DartGobDirtyDarts = {
        Name = "Dirty Darts",
        Description = "Every {@Poison} he puts on a hero gets {Extra} more stack.",
        Values = {
            Extra = 1
        }
    },
    DartGobJustABush = {
        Name = "Just a Bush",
        Description = "Can\'t be targeted until his first attack, while another enemy can be.",
        Values = {}
    },
    GutWarboss = {
        Name = "Warboss",
        Description = "While he rides, every other goblin deals {Percent} more damage.",
        Values = {
            Percent = "15%",
            Mult = 0.15
        }
    },
    GutSnortinMad = {
        Name = "Snortin\' Mad",
        Description = "Every hit on him or the hog adds a rage stack. At {Need} stacks the next attack also tramples every hero for {Trample:Damage}.",
        Values = {
            Need = 3,
            Trample = 1.5
        }
    },
    GutThrownOff = {
        Name = "Thrown Off",
        Description = "Damage fills his stagger bar, full at {Fill} of his health. Daze, Freeze, Bind, Cocoon and Stagger each fill a quarter. When it\'s full the hog bucks him off and fights on its own with {Hog} of his health.",
        Values = {
            Fill = "40%",
            FillShare = 0.4,
            Hog = "45%",
            HogShare = 0.45
        }
    },
    GutGoblinCheer = {
        Name = "Warboss\'s Lot",
        Description = "Deals more damage while the Warboss rides, his banner stands, or he has ordered the attack on a hero.",
        Values = {}
    },
    DreadBurningPitch = {
        Name = "Burning Pitch",
        Description = "His club burns: Ride-By, Hog Wild and Club Smash leave the hero {@Burning} for {Turns} turns.",
        Values = {
            Turns = 2
        }
    },
    DreadBackInTheSaddle = {
        Name = "Back in the Saddle",
        Description = "Once a fight, the first time the hog makes it back to him he climbs back on. The hog\'s health folds into his and he heals {Heal}.",
        Values = {
            Heal = "25%",
            HealShare = 0.25
        }
    },
    SnatchGobSlippery = {
        Name = "Slippery",
        Description = "{Dodge} more dodge chance, and every attack he dodges makes his next hit deal {Bonus} more.",
        Values = {
            Dodge = "10%",
            DodgeAmount = 10,
            Bonus = "25%",
            BonusAmount = 25
        }
    },
    SnatchGobLoosePurse = {
        Name = "Loose Purse",
        Description = "A critical hit on him knocks a purse loose: every hero picks up {Gold} gold. Up to {Purses} times a fight.",
        Values = {
            Gold = 8,
            Purses = 3
        }
    },
    PotGobFindersKeepers = {
        Name = "Finders Keepers",
        Description = "When another goblin falls he grabs its stuff: {Bonus} more damage, stacking up to {Max} times.",
        Values = {
            Bonus = "15%",
            BonusAmount = 15,
            Max = 3
        }
    },
    PotGobPotHelmet = {
        Name = "Pot Helmet",
        Description = "Heroes can\'t leave him {@Dazed}, and the first critical hit on him each fight becomes a normal hit.",
        Values = {}
    },
    BanditBodyguard = {
        Icon = "rbxassetid://94297221773649",
        Name = "Bodyguard",
        Description = "Stands over the most hurt bandit beside it. The first single-target attack on that bandit each round hits the Brute instead. It never dodges.",
        Values = {}
    },
    BanditBadTemper = {
        Icon = "rbxassetid://113771871292854",
        Name = "Bad Temper",
        Description = "Every hit it takes adds {Bonus} damage to its next attack, up to {Max} stacks. The stacks are spent when it attacks.",
        Values = {
            Bonus = "10%",
            Max = 3
        }
    },
    BanditEasyPrey = {
        Icon = "rbxassetid://88545643073663",
        Name = "Easy Prey",
        Description = "At the start of the fight it marks the most hurt hero and goes for them about {Focus} times as often. A taunt breaks the mark, and it marks again {Turns} turns later.",
        Values = {
            Focus = 4,
            Turns = 3
        }
    },
    BanditSmokeStep = {
        Icon = "rbxassetid://122841630368577",
        Name = "Smoke Step",
        Description = "Has {Dodge} more dodge chance.",
        Values = {
            Dodge = "10%"
        }
    },
    BanditSmellOfBlood = {
        Icon = "rbxassetid://117206335540932",
        Name = "Smell of Blood",
        Description = "Has {Crit} more crit chance against Bleeding heroes.",
        Values = {
            Crit = "20%"
        }
    },
    BanditColdAim = {
        Icon = "rbxassetid://117836934785322",
        Name = "Cold Aim",
        Description = "Each round it takes no hit, its bolts deal {Bonus} more damage, up to {Max} stacks. Any hit on it resets them.",
        Values = {
            Bonus = "15%",
            Max = 3
        }
    },
    VaneBlindSide = {
        Icon = "rbxassetid://114154854086569",
        Name = "Blind Side",
        Description = "A patch covers his left eye. The heroes on his blind side have {Crit} more crit chance against him and can\'t be parried. After a blind-side crit he turns to face them, and the other end of the line becomes his blind side.",
        Values = {
            Crit = "20%"
        }
    },
    DreadRagsOfTheFallen = {
        Icon = "rbxassetid://91493201756328",
        Name = "Rags of the Fallen",
        Description = "Whenever a crew bandit falls, he ties their red rag to his belt and deals {Bonus} more damage, stacking.",
        Values = {
            Bonus = "10%"
        }
    },
    DreadSecondDuel = {
        Icon = "rbxassetid://82817633671738",
        Name = "Second Duel",
        Description = "The first time a Stand and Deliver is answered, he isn\'t Staggered: he calls out another hero at once (alone, you again). Answer the second call to stagger him."
    },
    DrilledPair = {
        Icon = "rbxassetid://76897958316891",
        Name = "Drilled Pair",
        Description = "Fencers drill in pairs. When a Lost Fencer hits a hero, the other Lost Fencers deal {Bonus} more damage to that hero for the rest of the round. When one falls, the rest fight on with {Grief} more damage.",
        Values = {
            Bonus = "25%",
            Grief = "20%"
        }
    },
    WitchfireTouched = {
        Name = "Witchfire-Touched",
        Description = "Its hits have a {Chance} chance to add 1 {@Witchburn}.",
        Values = {
            Chance = "20%"
        }
    },
    BonfireHeart = {
        Name = "Bonfire Heart",
        Description = "Gains 1 {@WardenHeat} every turn and whenever a Thrall falls, up to {Max}. Thralls beside him are {@WardenStoked}.",
        Values = {
            Max = 5
        }
    },
    Blindsight = {
        Name = "Blindsight",
        Description = "Has no eyes to blind. Immune to {@Blinded}.",
        Values = {}
    },
    Rewoven = {
        Name = "Rewoven",
        Description = "The first time it falls, the roots bind it into a cocoon with {Cocoon} of its health. If the cocoon lasts to its next turn, it rises with {Rise}. A Holy killing blow, or one while it\'s {@Chilled} or {@Frozen}, puts it down for good.",
        Values = {
            Cocoon = "25%",
            Rise = "35%"
        }
    },
    Overgrowth = {
        Name = "Overgrowth",
        Description = "Gains 1 Growth each turn, up to {Max}. The first hit it takes each round prunes 1 away. Facing a lone hero it only grows every other round.",
        Values = {
            Max = 3
        }
    },
    RootedInPlace = {
        Name = "Rooted in Place",
        Description = "Never moves. It can\'t block or dodge.",
        Values = {}
    },
    StillWater = {
        Name = "Still Water",
        Description = "Remembers the last move a hero used on it. If it was struck since its last turn, it answers with Reflection.",
        Values = {}
    },
    LeechScent = {
        Name = "Blood Scent",
        Description = "Its bites and leeches go for the hero with the least health, and its bites deal {Bonus} more damage to a hero under half health.",
        Values = {
            Bonus = 1
        }
    },
    ShieldedByKin = {
        Name = "Shielded by Kin",
        Description = "Takes {Cut}% less damage while another head stands. Staggered, it takes {Taken}% more.",
        Values = {
            Cut = 85,
            Taken = 20
        }
    },
    DreadRegrowth = {
        Icon = "rbxassetid://134715243728256",
        Name = "Regrowth",
        Description = "A sunk side head resurfaces at {Health} health {Rounds} rounds later while its kin still stands. Sink them both inside that window to stagger the old head.",
        Values = {
            Health = "40%",
            Rounds = 3
        }
    },
    DreadThirdJaw = {
        Icon = "rbxassetid://71241477274180",
        Name = "Third Jaw",
        Description = "When the old head calls the deep, a third head, Gloamjaw, surfaces with the others: it snaps and spits bile that leaves heroes {@Soaked}."
    },
    KinOfTheDeep = {
        Name = "Kin of the Deep",
        Description = "It doesn\'t die. It sinks under the water, and the old head can call it back once.",
        Values = {}
    },
    GlowDrunk = {
        Name = "Glow-drunk",
        Description = "In the Glow it starts the fight with 1 {@Glimmer}.",
        Values = {}
    },
    Hardshell = {
        Name = "Hardshell",
        Description = "The first hit it takes each round is cut by {Percent}. After that its shell is open until the round ends.",
        Values = {
            Percent = 50
        }
    },
    SharedVeins = {
        Name = "Shared Veins",
        Description = "At the start of each round it links up to {Links} other enemies, leaving them {@Veinlinked}. Damage dealt to a linked enemy is split evenly between the linked enemies and the Veinheart. Damage to the Veinheart itself is never shared.",
        Values = {
            Links = 2,
            SoloLinks = 1
        }
    },
    LampFed = {
        Name = "Lamp-fed",
        Description = "Takes {Percent} less damage from a hero it has {@Hushed}.",
        Values = {
            Percent = 25
        }
    },
    OutOfReach = {
        Name = "Out of Reach",
        Description = "While it hangs, melee can\'t touch it and everything else does {Cut}% less. Hoisted heroes hit it in full, and {Pain}% of the damage dealt to its arms runs up into it. Grounded, it takes {Taken}% more.",
        Values = {
            Cut = 85,
            Pain = 25,
            Taken = 25
        }
    },
    Numbing = {
        Name = "Numbing",
        Description = "At 0 health an arm goes limp and is drawn up for the rest of the phase. An arm left down a whole round without a hit grows restless, then grabs a hero. With three arms numbed, the Gloomhang falls.",
        Values = {}
    },
    LooseKnot = {
        Name = "Loose Knot",
        Description = "Grows a knot on its back each turn and throws it once it\'s full. A critical hit or a blunt blow knocks a grown knot loose.",
        Values = {}
    },
    AmberHeart = {
        Name = "Amber Heart",
        Description = "Takes {Ward} less physical damage while its amber holds, and shelters the allies beside it for {Spill}. Every hit cracks the amber, magic and holy hits twice. Three cracks shatter it and leave it {@Cracked} until it regrows.",
        Values = {
            Ward = "60%",
            Spill = "30%"
        }
    },
    Waterborn = {
        Name = "Waterborn",
        Description = "Always {@Soaked}, so anything that punishes Soaked works on it."
    },
    Venomous = {
        Name = "Venomous",
        Description = "Deals {Bonus} more damage to heroes suffering from {@Poison}.",
        Values = {
            Bonus = "30%"
        }
    },
    PackHunter = {
        Name = "Pack Hunter",
        Description = "Deals {Bonus} more damage for each other wolf still standing, up to {Cap}.",
        Values = {
            Bonus = "10%",
            Cap = "30%"
        }
    },
    BanditPassive = {
        Name = "Bandit Passive",
        Description = "Gain {Dodge} dodge chance for every living bandit in the encounter.",
        Values = {
            Dodge = "2%"
        }
    },
    PartingHex = {
        Name = "Parting Hex",
        Description = "Whoever lands the killing blow is {@Weakness} for {Turns} turns. A death from bleed, poison or rot curses no one.",
        Values = {
            Turns = 2
        }
    },
    WickerPrick = {
        Name = "Pins and Needles",
        Description = "At the end of her turn she pricks every standing effigy. Its hero takes damage that can\'t be blocked, more for each turn it has stood.",
        Values = {}
    },
    StolenWard = {
        Icon = "rbxassetid://105687787738711",
        Name = "Stolen Ward",
        Description = "Starts every fight {@Warded} for {Percent} of his health.",
        Values = {
            Percent = "10%"
        }
    },
    DreadStoneBearer = {
        Icon = "rbxassetid://75670137466274",
        Name = "Stone Bearer",
        Description = "A crewmate carries a shard of his ward-stone. While they stand he re-wards for {Percent} of his health each turn. If they fall, the shard bursts over every hero and he hits {Bonus} harder.",
        Values = {
            Percent = "6%",
            Bonus = "15%"
        }
    },
    DreadFireOnTheWall = {
        Icon = "rbxassetid://123835442989169",
        Name = "Fire on the Wall",
        Description = "An archer holds the palisade. While it stands his volleys leave heroes {@Burning}. Kill it and the fire goes out for {Rounds} rounds, until another climbs up.",
        Values = {
            Rounds = "2"
        }
    },
    DreadEclipse = {
        Icon = "rbxassetid://106368304215421",
        Name = "Eclipse",
        Description = "Comes out of the dark when its pack is gone."
    },
    DreadLastBanquet = {
        Icon = "rbxassetid://122950900687765",
        Name = "Last Banquet",
        Description = "His Feast becomes the Last Banquet."
    },
    DreadHeartwood = {
        Icon = "rbxassetid://132214678088336",
        Name = "Heartwood Sapling",
        Description = "When one of the pair falls, a sapling sprouts where it stood. Leave it {Rounds} rounds ({SoloRounds} alone) and the fallen one regrows at {Health} health.",
        Values = {
            Rounds = "3",
            SoloRounds = "4",
            Health = "30%"
        },
        Tuning = {
            Rounds = 3,
            SoloRounds = 4,
            HealthPercent = 30
        }
    },
    DreadBlackCandle = {
        Icon = "rbxassetid://89173053803741",
        Name = "Black Candle",
        Description = "Each effigy still standing when the candle burns takes another turn off it. After The Unmaking she relights it once at half length."
    },
    DreadNetCast = {
        Icon = "rbxassetid://130523957707658",
        Name = "Net Haul",
        Description = "Heals while a hero is {@Netted}."
    },
    DreadInterest = {
        Icon = "rbxassetid://122274945947639",
        Name = "Interest",
        Description = "Unpaid tolls stack. Each one doubles the next toll\'s gold and heal, and the third unpaid toll makes him Call the Debt: a free Bridge Breaker. Paying a toll clears the debt."
    },
    DreadEggSac = {
        Icon = "rbxassetid://98390475558232",
        Name = "Brood Clutch",
        Description = "Her egg sacs hatch at the start of her turn."
    },
    DreadStickyHoney = {
        Icon = "rbxassetid://135151602539576",
        Name = "Sticky Honey",
        Description = "{@Honeyed} heroes can\'t Guard."
    },
    DreadRunItDown = {
        Icon = "rbxassetid://103997487339092",
        Name = "Run It Down",
        Description = "Once Unchained, a Pounce on a {@Rooted} hero runs straight into a Bite on the weakest other hero, or the same hero for half."
    },
    DreadPassTheStone = {
        Icon = "rbxassetid://132604284018165",
        Name = "Pass the Stone",
        Description = "When the Stone Bearer falls, the shard passes to another of his crew once: a second bearer, a second burst."
    },
    DreadPackInTheDark = {
        Icon = "rbxassetid://84835955359756",
        Name = "Pack in the Dark",
        Description = "When he sinks into the dark, his pack sinks with him and can\'t be targeted until he pounces."
    },
    DreadSwarmSeason = {
        Icon = "rbxassetid://75780407274125",
        Name = "Swarm Season",
        Description = "The hive he hurls stays on the ground. Each round it stands, the swarm poisons a hero."
    },
    DreadBroodClutch = {
        Icon = "rbxassetid://97119985444425",
        Name = "Brood Clutch",
        Description = "Egg Sac lays two sacs at once (one solo). Spiderlings from a sac {@Webbed} their first target."
    },
    DreadDebtCollector = {
        Icon = "rbxassetid://109699181113262",
        Name = "Debt Collector",
        Description = "The Debt comes due on the second unpaid toll, and he nets whoever owes the most."
    },
    DreadCrossStitch = {
        Icon = "rbxassetid://89754665632831",
        Name = "Cross-Stitch",
        Description = "Thread the Needle stitches three heroes in a ring; a hit on one passes 40% to the next. Solo, both Hedge-Mages are stitched to you."
    },
    DreadHeirToTheCrown = {
        Icon = "rbxassetid://74776107341963",
        Name = "Heir to the Crown",
        Description = "When his crowned goblin falls, the crown passes to another once and he stays behind the throne a round longer."
    },
    DreadTwinJudgement = {
        Icon = "rbxassetid://116566861499546",
        Name = "Twin Judgement",
        Description = "Judgement marks two heroes, each cleansed on its own. Solo, it marks you twice."
    },
    DreadTripleShift = {
        Icon = "rbxassetid://78706085856122",
        Name = "Triple Shift",
        Description = "Every sixth order is all three at once."
    },
    DreadMarrowDeep = {
        Icon = "rbxassetid://117975436225299",
        Name = "Marrow Deep",
        Description = "Bone Marks stack. A hero with two can\'t Guard or be Covered against him."
    },
    DreadTwoLurkers = {
        Icon = "rbxassetid://128898150953486",
        Name = "Two Lurkers",
        Description = "Two Lurker Arms reach out at once, each for its own hero. Solo, both come for you and one Guard catches both."
    },
    DreadGloamjawLeads = {
        Icon = "rbxassetid://130119232140424",
        Name = "Gloamjaw Leads",
        Description = "Gloamjaw is up from the start and regrows like the other heads."
    },
    DreadBlackSunRite = {
        Icon = "rbxassetid://106368304215421",
        Name = "The Black Sun Rite",
        Description = "When Vael falls, a black sun rises from the pool, tethered to the root. Break its knots before Totality."
    },
    BlackSunTotality = {
        Icon = "rbxassetid://89173053803741",
        Name = "Totality",
        Description = "Counts down {Rounds} rounds ({Solo} alone). At zero it strikes every hero; Guard halves it. Survivors get {Restart} more.",
        Values = {
            Rounds = 4,
            Solo = 5,
            Restart = 2
        }
    },
    BlackSunTethers = {
        Icon = "rbxassetid://128777261585014",
        Name = "Tethered Knots",
        Description = "Can\'t be struck. Snap a knot to push Totality back a round. Snap them all and it falls."
    },
    DreadTwinDrip = {
        Icon = "rbxassetid://132786463747768",
        Name = "Twin Drip",
        Description = "Blightwater marks one more hero each drip, and Constrict\'s crash Venoms every hero it hits."
    },
    Mist = {
        Icon = "rbxassetid://111611633092709",
        Name = "Mist",
        Description = "Dodging a hit gives {Dodge} {@Mist}, each hit you land gives {Hit} and a kill gives {Kill}. You lose {Fade} at the end of each of your turns. It can build past 100 up to 150, and that extra is spent and fades first. The fewer heroes in the party, the bigger its damage bonus. The thicker the Mist, the harder the whole party is to hit and the harder it hits.",
        Values = {
            Dodge = 12,
            Hit = 5,
            Kill = 10,
            Fade = 8
        }
    },
    Fogborn = {
        Icon = "rbxassetid://76934332132277",
        Name = "Fogborn",
        Description = "Your dodge chance starts losing value at {Knee} instead of {Base}, so it climbs closer to the {Cap} cap. Veil of Blades gives you 1% critical damage for every 1% dodge chance you have.",
        Values = {
            Knee = "40%",
            Base = "25%",
            Cap = "50%"
        }
    },
    LowCloud = {
        Icon = "rbxassetid://108657357240669",
        Name = "Low Cloud",
        Description = "The {@Mist} fades {Fade} at the end of your turn instead of 8.",
        Values = {
            Fade = 4
        }
    },
    SharedVeil = {
        Icon = "rbxassetid://108657357240669",
        Name = "Shared Veil",
        Description = "Your allies gain critical damage equal to {Share}% of their dodge chance, a smaller Veil of Blades.",
        Values = {
            Share = 50
        }
    },
    WideShroud = {
        Icon = "rbxassetid://108657357240669",
        Name = "Wide Shroud",
        Description = "Shrouding costs {Mist} {@Mist} instead of 40, and both swapped allies get +{Dodge}% dodge chance while it lasts.",
        Values = {
            Mist = 25,
            Dodge = 10
        }
    },
    PaleWhiteout = {
        Icon = "rbxassetid://108657357240669",
        Name = "Whiteout",
        Description = "At Whiteout the party also gets +{Crit}% critical chance, and the field\'s damage bonus is {Damage}% instead of 16%.",
        Values = {
            Crit = 10,
            Damage = 24
        }
    },
    FogOfWar = {
        Icon = "rbxassetid://108657357240669",
        Name = "Fog of War",
        Description = "While the field is at Thick Fog or higher, enemies deal {Cut}% less damage.",
        Values = {
            Cut = 10
        }
    },
    UnseenBlade = {
        Icon = "rbxassetid://108657357240669",
        Name = "Unseen Blade",
        Description = "Your first hit after Enshrouded ends is a sure crit and deals {Bonus}% more.",
        Values = {
            Bonus = 30
        }
    },
    DewPoint = {
        Icon = "rbxassetid://119665635080449",
        Name = "Dew Point",
        Description = "When an ally dodges a hit, you gain {Mist} {@Mist}, up to {Max} a round.",
        Values = {
            Mist = 4,
            Max = 12
        }
    },
    MercTraits = {
        Icon = "rbxassetid://108427572929070",
        Name = "Mercenary Traits",
        Hidden = true,
        Description = "This mercenary\'s rolled Traits."
    },
    Blessings = {
        Icon = "rbxassetid://88250792517258",
        Name = "Blessings",
        Hidden = true,
        Description = "Bless charges: start each fight with {Start}, gain 1 each time you use Mend, up to {Cap}.",
        Values = {
            Cap = 3,
            Start = 1
        }
    },
    Knifework = {
        Icon = "rbxassetid://96613881573622",
        Name = "Knifework",
        Hidden = true,
        Description = "Fan of Blades charges: start each fight with 1, gain 1 for every dodge, for every kill, for every 2 crits (not from the knives) and, in a party, at the start of each of your turns, up to {Cap}.",
        Values = {
            Cap = 5
        }
    },
    Footwork = {
        Icon = "rbxassetid://108657357240669",
        Name = "Footwork",
        Description = "Automatically dodge the first dodgeable attack made against you each encounter."
    },
    FallFromGrace = {
        Icon = "rbxassetid://121933914774948",
        Name = "Fall from Grace",
        Description = "Each fight opens in {@Grace}: a halo ward of {Ward} of your max health and {Dodge} dodge. When it breaks or you drop below half health, you Fall and become {@Graceless} for the rest of the fight.",
        Values = {
            Ward = "20%",
            Dodge = "+8%"
        }
    },
    EmberPrice = {
        Icon = "rbxassetid://104710413290031",
        Name = "Ember Price",
        Description = "Short on mana? Pay up to {Cap} of it in health, {Rate} per mana. Never below 1 health. Health paid stokes {@Embers} twice as fast.",
        Values = {
            Rate = 0.75,
            Cap = 5
        }
    },
    Hellform = {
        Icon = "rbxassetid://110612675103426",
        Name = "Hellform",
        Description = "Damage you deal and take stokes your {@Embers} (see Kindling), full at {Fill} of your max health. Then you erupt on your next turn for {Turns}: {Bonus} more damage, your hits {@Scorched}, and you have {Crit} more critical chance.",
        Values = {
            Fill = "45%",
            Turns = "3 turns",
            Bonus = "20%",
            Crit = "2.5%"
        }
    },
    Kindling = {
        Icon = "rbxassetid://104710413290031",
        Name = "Kindling",
        Description = "Every hit you land stokes your {@Embers} by {Share} of its damage, {Hot} against {@Scorched} enemies, health you lose stokes them by {Lost} of it, and a killing blow stokes them by {Kill}. It works during Hellform too, banking toward the next one, up to {Cap} full.",
        Values = {
            Share = "15%",
            Hot = "30%",
            Lost = "7.5%",
            Kill = "33%",
            Cap = "half"
        }
    },
    BankedEmbers = {
        Icon = "rbxassetid://110612675103426",
        Name = "Banked Embers",
        Description = "Every form. Your {@Embers} are full at {Fill} of your max health and start each fight at least {Floor} full.",
        Values = {
            Fill = "35%",
            Floor = "20%"
        }
    },
    Accretion = {
        Icon = "rbxassetid://133007417722070",
        Name = "Accretion",
        Description = "Hits you land feed your black hole {Dealt} of their damage as {@Mass}, and health you lose feeds it {Taken}. It is full at {Fill} of your max health.",
        Values = {
            Dealt = "15%",
            Taken = "35%",
            Fill = "30%"
        }
    },
    EventHorizon = {
        Icon = "rbxassetid://106578835937302",
        Name = "Event Horizon",
        Description = "At full {@Mass}, your black hole flares on your next turn for {Turns}: you heal {Heal} of your max health, it swallows {Swallow} of every hit you take, your hits have a {Chance} chance to leave foes {@Shocked}, and Singularity spends no Mass. Then the Mass is gone.",
        Values = {
            Turns = "3 turns",
            Heal = "15%",
            Swallow = "20%",
            Chance = "25%"
        }
    },
    Supernova = {
        Icon = "rbxassetid://107935318628544",
        Name = "Supernova",
        Description = "When you fall, your black hole swallows you, flares into an event horizon and explodes, dealing {Share} of your max health plus all your {@Mass} to every enemy. Once per fight.",
        Values = {
            Share = "12%"
        }
    },
    PointOfNoReturn = {
        Icon = "rbxassetid://113422825024160",
        Name = "Point of No Return",
        Description = "Stellar and Supermassive. During Event Horizon, a foe hit by Singularity is caught in {@NoReturn} for {Turns}: it can\'t dodge and takes {Percent} more damage from everyone.",
        Values = {
            Turns = "2 turns",
            Percent = "10%"
        }
    },
    StolenStarlight = {
        Icon = "rbxassetid://136779321003951",
        Name = "Stolen Starlight",
        Description = "Supermassive. During Event Horizon, Singularity also tears starlight out of every other foe for {Share} of its damage, and you heal for {Heal} of all it tears out.",
        Values = {
            Share = "20%",
            Heal = "25%"
        }
    },
    BrimstoneLash = {
        Icon = "rbxassetid://110612675103426",
        Name = "Brimstone Lash",
        Description = "Archfiend and Primeval Fiend. When an enemy hits you, your tail lashes it for {Damage} damage, raised by whichever of your Physical, Magic or Holy Damage is highest, with a {Chance} chance to leave it {@Scorched}. A multi-hit move is answered once.",
        Values = {
            Damage = 2,
            Chance = "15%"
        }
    },
    PrimevalEruption = {
        Icon = "rbxassetid://110612675103426",
        Name = "Eruption",
        Description = "Primeval Fiend. Hellform lasts {Turns} longer. When it runs out, you erupt: every enemy takes {Share} of the damage you dealt in the form (at most {Cap} of your max health) and is {@Scorched}.",
        Values = {
            Turns = "1 turn",
            Share = "25%",
            Cap = "25%"
        }
    },
    Lichform = {
        Icon = "rbxassetid://110612675103426",
        Name = "Lichform",
        Description = "Damage you deal and take gathers your {@Soulfire} (see Grave Harvest), full at {Fill} of your max health. Then you ascend on your next turn for {Turns}: {Bonus} more damage, your hits {@Soulburn}, and you heal for {Steal} of the damage you deal.",
        Values = {
            Fill = "45%",
            Turns = "3 turns",
            Bonus = "20%",
            Steal = "5%"
        }
    },
    LichHarvest = {
        Icon = "rbxassetid://104710413290031",
        Name = "Grave Harvest",
        Description = "Every hit you land gathers your {@Soulfire} by {Share} of its damage, {Hot} against {@Soulburn} enemies, health you lose gathers it by {Lost} of it, and a killing blow gathers {Kill}. It works during Lichform too, banking toward the next one, up to {Cap} full.",
        Values = {
            Share = "15%",
            Hot = "30%",
            Lost = "7.5%",
            Kill = "33%",
            Cap = "half"
        }
    },
    Phylactery = {
        Icon = "rbxassetid://110612675103426",
        Name = "Phylactery",
        Description = "Your {@Soulfire} starts each fight at least {Floor} full.",
        Values = {
            Floor = "20%"
        }
    },
    GraveLash = {
        Icon = "rbxassetid://110612675103426",
        Name = "Grave Lash",
        Description = "When an enemy hits you, your tail lashes it for {Damage} damage, raised by whichever of your Physical, Magic or Holy Damage is highest, with a {Chance} chance to leave it {@Soulburn}. A multi-hit move is answered once.",
        Values = {
            Damage = 2,
            Chance = "15%"
        }
    },
    SoulNova = {
        Icon = "rbxassetid://110612675103426",
        Name = "Soul Nova",
        Description = "Lichform lasts {Turns} longer. When it runs out, you release a soul nova: every enemy takes {Share} of the damage you dealt in the form (at most your max health) and is {@Soulburn}.",
        Values = {
            Turns = "1 turn",
            Share = "25%"
        }
    },
    Acts = {
        Icon = "rbxassetid://105511016349582",
        Name = "The Show",
        Description = "Each of your turns is an act: {@TheHook}, {@TheBuildup}, {@TheClimax}, then {@TheFinale}. After two quiet turns the curtain rises again.",
        Values = {}
    },
    Marionette = {
        Icon = "rbxassetid://103684891277834",
        Name = "Marionette",
        Description = "An enemy that falls while {@Strung} by you rises as your puppet for {Turns} turns, with {Health} health. While Marionette is ready, your strings also catch the next ally who falls.",
        Values = {
            Turns = 2,
            Health = 5
        }
    },
    Puppeted = {
        Icon = "rbxassetid://118783644973451",
        Name = "Puppet",
        Description = "Held up by strings. Collapses when its turns run out.",
        Values = {}
    },
    WitheringTouch = {
        Icon = "rbxassetid://97229077282959",
        Name = "Withering Touch",
        Description = "Your hits on an enemy carrying a harmful status you put on it deal {Bonus:Damage} more damage.",
        Values = {
            Bonus = "6%"
        }
    },
    FeyBlight = {
        Icon = "rbxassetid://75315164603888",
        Name = "Fey Blight",
        Description = "Your {@Bleed}, {@Poison} and {@Rot} tick {Bonus} harder.",
        Values = {
            Bonus = "15%"
        }
    },
    LingeringHex = {
        Icon = "rbxassetid://103653553440573",
        Name = "Lingering Hex",
        Description = "The first harmful status you apply each encounter lasts {Turns} extra turn.",
        Values = {
            Turns = 1
        }
    },
    Carrion = {
        Icon = "rbxassetid://79427133152657",
        Name = "Carrion",
        Description = "You deal {Bonus} more damage to enemies below half health.",
        Values = {
            Bonus = "20%"
        }
    },
    PickTheWounded = {
        Icon = "rbxassetid://78124716127628",
        Name = "Pick the Wounded",
        Description = "The first time each enemy drops below half health, your crow dives at it for {Damage:Damage} damage and {Bleed} stacks of {@Bleed}.",
        Values = {
            Damage = 3,
            Bleed = 2
        }
    },
    Bloodhunt = {
        Icon = "rbxassetid://73534053977437",
        Name = "Bloodhunt",
        Description = "You have {Crit} more crit chance against {@Bleed} enemies.",
        Values = {
            Crit = "8%"
        }
    },
    DeepRunes = {
        Icon = "rbxassetid://113079831535946",
        Name = "Deep Runes",
        Description = "Every {@Warded} ward you gain is {Bonus} stronger and lasts {Extra} longer.",
        Values = {
            Bonus = "10%",
            Extra = "1 turn"
        }
    },
    SharpRunes = {
        Icon = "rbxassetid://113079831535946",
        Name = "Sharp Runes",
        Description = "Every damage buff you gain is {Bonus} stronger and lasts {Extra} longer.",
        Values = {
            Bonus = "10%",
            Extra = "1 turn"
        }
    },
    RuneRage = {
        Icon = "rbxassetid://116446666137743",
        Name = "Rune Rage",
        Description = "Each hit you land on an enemy lights one of your {Stones} runestones, one per hit. When all are lit, you gain {@RuneRage}: {Percent} damage for {Turns}, and the stones rest for {Rest}.",
        Values = {
            Stones = 3,
            Percent = "+10%",
            Turns = "2 turns",
            Rest = "2 turns"
        }
    },
    SwiftRunes = {
        Icon = "rbxassetid://113079831535946",
        Name = "Swift Runes",
        Description = "Every dodge or speed buff you gain is {Bonus} stronger and lasts {Extra} longer.",
        Values = {
            Bonus = "10%",
            Extra = "1 turn"
        }
    },
    RuneHaste = {
        Icon = "rbxassetid://116446666137743",
        Name = "Rune Haste",
        Description = "Each enemy attack you dodge lights one of your {Stones} runestones. When all are lit, your next turn comes right away, and the stones rest for {Rest}.",
        Values = {
            Stones = 3,
            Rest = "2 turns"
        }
    },
    KindredRunes = {
        Icon = "rbxassetid://113079831535946",
        Name = "Kindred Runes",
        Description = "Every buff you give, to an ally or yourself, is {Bonus} stronger and lasts {Extra} longer.",
        Values = {
            Bonus = "10%",
            Extra = "1 turn"
        }
    },
    RuneRadiance = {
        Icon = "rbxassetid://116446666137743",
        Name = "Rune Radiance",
        Description = "Each enemy hit on you or an ally lights one of your {Stones} runestones. When all are lit, you and every ally heal for {Heal} of max health and are cleansed of one harmful effect, and the stones rest for {Rest}.",
        Values = {
            Stones = 3,
            Heal = "3%",
            Rest = "2 turns"
        }
    },
    Spectrum = {
        Icon = "rbxassetid://113079831535946",
        Name = "Spectrum",
        Description = "Each colour among your lit runestones gives a bonus while lit: blue {Bonus} block, red {Bonus} damage, green {Bonus} dodge, yellow {Bonus} healing received.",
        Values = {
            Bonus = "+3%"
        }
    },
    Overflow = {
        Icon = "rbxassetid://113079831535946",
        Name = "Overflow",
        Description = "When all four runestones are the same colour, that payout\'s effects are {Bonus} stronger.",
        Values = {
            Bonus = "25%"
        }
    },
    PrismaticCharge = {
        Icon = "rbxassetid://116446666137743",
        Name = "Prismatic Charge",
        Description = "Your {Stones} runestones start blank. Getting hit lights one blue, landing a hit red (once a turn), dodging green, and every second hit on an ally yellow. When all are lit, 1 to 4 random effects from those colours fire, and the stones rest for {Rest}.",
        Values = {
            Stones = 4,
            Rest = "2 turns"
        }
    },
    RunestoneCharge = {
        Icon = "rbxassetid://116446666137743",
        Name = "Runestone Charge",
        Description = "Each enemy hit you take lights one of your {Stones} runestones, one per hit. When all are lit, you gain a {@Warded} ward worth {Ward} of your max health for {Turns}, and the stones rest for {Rest}.",
        Values = {
            Stones = 3,
            Ward = "10%",
            Turns = "3 turns",
            Rest = "2 turns"
        }
    },
    NightBlooded = {
        Icon = "rbxassetid://131530151417845",
        Name = "Night-Blooded",
        Description = "At night you deal {NightDealt} more damage and take {NightTaken} less.",
        Values = {
            NightDealt = "10%",
            NightTaken = "5%"
        }
    },
    BloodDrinker = {
        Icon = "rbxassetid://88270055008721",
        Name = "Blood Drinker",
        Description = "Hitting an enemy with {@Bleed} heals you for {Percent} of the damage dealt.",
        Values = {
            Percent = "2%"
        }
    },
    Enthrall = {
        Icon = "rbxassetid://88270055008721",
        Name = "Enthrall",
        Description = "Elder and Royal. Bite\'s cooldown is {Cooldown}. A Bite that lands leaves the enemy {@Enthralled}: its attacks on you deal {Cut} less until your next turn, and you heal for {Heal} of the damage each one would have dealt.",
        Values = {
            Cooldown = "4 turns",
            Cut = "25%",
            Heal = "15%"
        },
        Tuning = {
            Cut = 0.25,
            Heal = 0.15
        }
    },
    BatSwarm = {
        Icon = "rbxassetid://88270055008721",
        Name = "Bat Swarm",
        Description = "Royal. When you dodge an attack, you scatter into a swarm of bats and give the attacker {Stacks} of {@Bleed}. A multi-hit move is answered once.",
        Values = {
            Stacks = "1 stack"
        }
    },
    Pounce = {
        Icon = "rbxassetid://134765291505414",
        Name = "Pounce",
        Description = "Your first hit on each enemy deals {Bonus:Damage} more damage.",
        Values = {
            Bonus = "10%"
        }
    },
    QuickPaws = {
        Icon = "rbxassetid://127401271249801",
        Name = "Quick Paws",
        Description = "+{Initiative} initiative, so you act earlier in the turn order.",
        Values = {
            Initiative = 15
        }
    },
    Stalk = {
        Icon = "rbxassetid://84954499178196",
        Name = "Stalk",
        Description = "Each hit in a row on the same enemy deals {Step} more damage, up to {Max}. Hitting a different enemy starts it over.",
        Values = {
            Step = "5%",
            Max = "20%"
        }
    },
    Adaptable = {
        Icon = "rbxassetid://126842278896833",
        Name = "Adaptable",
        Description = "+{Bonus} class XP.",
        Values = {
            Bonus = "10%"
        }
    },
    JackOfAllTrades = {
        Icon = "rbxassetid://95001674672023",
        Name = "Jack of All Trades",
        Description = "The first time you use each move in a fight, its damage, healing and wards are {Bonus} stronger.",
        Values = {
            Bonus = "10%"
        }
    },
    DigDeep = {
        Icon = "rbxassetid://95851716603239",
        Name = "Dig Deep",
        Description = "The first time each fight you drop below {Below} health, you shake off your longest harmful status and heal {Heal} of your max health.",
        Values = {
            Below = "40%",
            Heal = "8%"
        }
    },
    GearGrit = {
        Icon = "rbxassetid://113062591854749",
        Name = "Grit",
        Description = "The first harmful status put on you each encounter lasts {Turns} turn less.",
        Values = {
            Turns = 1
        }
    },
    GearDelversGrit = {
        Icon = "rbxassetid://113062591854749",
        Name = "Delver\'s Grit",
        Description = "While you\'re above half health, you take {Cut} less damage.",
        Values = {
            Cut = "10%"
        },
        Tuning = {
            Cut = 0.1,
            Threshold = 0.5
        }
    },
    GearBloodInWater = {
        Icon = "rbxassetid://138866885159535",
        Name = "Blood in the Water",
        Description = "You deal {Bonus:Damage} more damage to enemies below half health.",
        Values = {
            Bonus = "15%"
        },
        Tuning = {
            Bonus = 0.15,
            Threshold = 0.5
        }
    },
    GearUndertow = {
        Icon = "rbxassetid://80503705452774",
        Name = "Undertow",
        Description = "Once a fight, when you drop below {Threshold} health, you gain {@Warded} worth {Ward} of your max health.",
        Values = {
            Threshold = "30%",
            Ward = "15%"
        },
        Tuning = {
            Threshold = 0.3,
            Ward = 0.15
        }
    },
    GearStillwater = {
        Icon = "rbxassetid://84538787944510",
        Name = "Stillwater",
        Description = "Your magic hits leave the target {@Soaked}, and deal {Bonus:Damage} more to enemies already {@Soaked}.",
        Values = {
            Bonus = "15%"
        },
        Tuning = {
            Bonus = 0.15,
            Turns = 3
        }
    },
    GearGlowsap = {
        Icon = "rbxassetid://121933914774948",
        Name = "Glowsap",
        Description = "You can\'t be {@Blighted} or {@Soaked}.",
        Values = {}
    },
    GearLurelight = {
        Icon = "rbxassetid://105916492142453",
        Name = "Lurelight",
        Description = "Your first attack each fight adds {Marks} {@Marked}.",
        Values = {
            Marks = 2
        }
    },
    GearGloomshade = {
        Icon = "rbxassetid://123624359894731",
        Name = "Gloomshade",
        Description = "Attacks from {@Stealth} deal {Bonus:Damage} more and leave the target {@Blighted}.",
        Values = {
            Bonus = "15%"
        },
        Tuning = {
            Bonus = 0.15,
            Turns = 3
        }
    },
    GearMirewalk = {
        Icon = "rbxassetid://113062591854749",
        Name = "Mirewalk",
        Description = "You can\'t be {@Soaked} or {@Mired}.",
        Values = {}
    },
    GearRootbreak = {
        Icon = "rbxassetid://113062591854749",
        Name = "Rootbreak",
        Description = "You can\'t be {@Rooted} or {@Dazed}.",
        Values = {}
    },
    Stout = {
        Icon = "rbxassetid://104493274816860",
        Name = "Stout",
        Description = "+{Health:Heal} max health.",
        Values = {
            Health = 3
        }
    },
    Hardening = {
        Icon = "rbxassetid://104076558118757",
        Name = "Hardening",
        Description = "Each hit you take adds 1 {@Hardened} Stone, up to {Max}. Each Stone cuts hit damage by {Step}. Stone resets each fight.",
        Values = {
            Max = 5,
            Step = "2%"
        }
    },
    Unmoved = {
        Icon = "rbxassetid://139303547948029",
        Name = "Unmoved",
        Description = "The first time each fight you\'d be {@Dazed}, {@Shocked}, {@Frozen}, {@Rooted}, {@Trapped} or {@Mossbound}, you resist it.",
        Values = {}
    },
    Stonesense = {
        Icon = "rbxassetid://125148380727555",
        Name = "Stonesense",
        Description = "+{Bonus} ore from mining.",
        Values = {
            Bonus = "15%"
        }
    },
    LeafOnTheWind = {
        Icon = "rbxassetid://102371994769537",
        Name = "Leaf on the Wind",
        Description = "Once per fight, the first enemy hit that would deal {Share} or more of your max health is dodged.",
        Values = {
            Share = "20%"
        }
    },
    Briarstep = {
        Icon = "rbxassetid://101792419594094",
        Name = "Briarstep",
        Description = "When you dodge an enemy\'s hit, it\'s {@Brambled} for {Turns} turns.",
        Values = {
            Turns = 2
        }
    },
    LightFooted = {
        Icon = "rbxassetid://76385675312442",
        Name = "Light-Footed",
        Description = "+{Dodge} dodge chance.",
        Values = {
            Dodge = "3%"
        }
    },
    KeenEye = {
        Icon = "rbxassetid://119995950141813",
        Name = "Keen Eye",
        Description = "Your first attack each encounter can\'t be dodged or blocked.",
        Values = {}
    },
    PursuerTrail = {
        Icon = "rbxassetid://76417894667848",
        Name = "On the Trail",
        Description = "Follows the party through the zone. Driven to {Retreat} health, it retreats and comes back later. Turn and face it on the road to end the hunt.",
        Values = {
            Retreat = "30%"
        }
    },
    LamplessUnseen = {
        Icon = "rbxassetid://86456922662688",
        Name = "Unseen",
        Description = "Can\'t be targeted until he acts, and slips back into the dark after each lunge. Area hits still find him.",
        Values = {}
    },
    ScentOfPrey = {
        Icon = "rbxassetid://82186096708913",
        Name = "Scent of Prey",
        Description = "Your hits deal {Bonus:Damage} more damage to enemies below half health.",
        Values = {
            Bonus = "12%"
        }
    },
    PackHowl = {
        Icon = "rbxassetid://137564575690328",
        Name = "Pack Howl",
        Description = "Once per fight, when you drop below half health, you and every ally gain {@Rallied} for {Turns} turns.",
        Values = {
            Turns = 2
        }
    },
    Feral = {
        Icon = "rbxassetid://98983114352222",
        Name = "Feral",
        Description = "+{Crit} crit chance.",
        Values = {
            Crit = "3%"
        }
    },
    TasteOfBlood = {
        Icon = "rbxassetid://138123139226068",
        Name = "Taste of Blood",
        Description = "After you land a crit, your next action deals {Bonus} more damage.",
        Values = {
            Bonus = "15%"
        }
    },
    DeepAmbush = {
        Icon = "rbxassetid://76405115825852",
        Name = "Deep Ambush",
        Description = "Your first attack each fight deals {Bonus:Damage} more damage.",
        Values = {
            Bonus = "20%"
        }
    },
    Shadowmeld = {
        Icon = "rbxassetid://126047933292606",
        Name = "Shadowmeld",
        Description = "If you haven\'t been hit since your last turn, your next attack deals {Bonus:Damage} more damage.",
        Values = {
            Bonus = "8%"
        }
    },
    Ambush = {
        Icon = "rbxassetid://109459974275107",
        Name = "Ambush",
        Description = "Your first attack each encounter deals {Bonus} more damage.",
        Values = {
            Bonus = "10%"
        }
    },
    Fade = {
        Icon = "rbxassetid://100397370787081",
        Name = "Fade",
        Description = "After you dodge, your next action gets +{Crit} crit chance.",
        Values = {
            Crit = "15%"
        }
    },
    Moonwell = {
        Icon = "rbxassetid://93521683201635",
        Name = "Moonwell",
        Description = "Start each encounter with {Mana:Mana} extra mana.",
        Values = {
            Mana = 10
        }
    },
    Moonshield = {
        Icon = "rbxassetid://93521683201635",
        Name = "Moonshield",
        Description = "Healing past your max health becomes a {@Warded} ward, up to {Cap} of your max health.",
        Values = {
            Cap = "15%"
        }
    },
    Moonbank = {
        Icon = "rbxassetid://93521683201635",
        Name = "Moonbank",
        Description = "Healing past your max health, and {Share} of the damage your wards absorb, is stored as Moonlight, up to {Cap} of your max health. It fades when the fight ends.",
        Values = {
            Share = "half",
            Cap = "20%"
        }
    },
    Crescent = {
        Icon = "rbxassetid://117055597120040",
        Name = "Crescent",
        Description = "With Moonlight of at least {Min} of your max health, your next attack spends it all as bonus magic damage.",
        Values = {
            Min = "5%"
        }
    },
    Moonlit = {
        Icon = "rbxassetid://117055597120040",
        Name = "Moonlit",
        Description = "Healing you do and receive is {Bonus} stronger, and your crits restore {Mana:Mana} mana, once per action.",
        Values = {
            Bonus = "15%",
            Mana = 3
        }
    },
    RotfedRoots = {
        Icon = "rbxassetid://133885698686813",
        Name = "Rotfed Roots",
        Description = "Immune to {@Rot}, and {@Poison} deals {Reduction} less damage to you. At the start of your turn, heal {Per:Heal} of your max health for each enemy carrying {@Rot}, up to {Max:Heal}.",
        Values = {
            Reduction = "50%",
            Per = "1%",
            Max = "3%"
        }
    },
    Rootbound = {
        Icon = "rbxassetid://109070033593410",
        Name = "Rootbound",
        Description = "Immune to {@Rot}, and {@Poison} deals {Reduction} less damage to you.",
        Values = {
            Reduction = "50%"
        }
    },
    SporeBloom = {
        Icon = "rbxassetid://81008342621809",
        Name = "Spore Bloom",
        Description = "Enemies that hit you have a {Chance} chance to gain {Stacks} stack of {@Rot}.",
        Values = {
            Chance = "20%",
            Stacks = 1
        }
    },
    ScaledHide = {
        Icon = "rbxassetid://120131823781575",
        Name = "Scaled Hide",
        Description = "Take {Reduction} less damage from attacks.",
        Values = {
            Reduction = "5%"
        }
    },
    Wyrmblood = {
        Icon = "rbxassetid://98089638196770",
        Name = "Wyrmblood",
        Description = "Your scale\'s element ends {Resist} sooner on you, and you deal up to {Bonus} more damage to foes suffering it, scaling with how many stacks or turns of it they have. Shadowscale at night and Dawnscale by day deal {Hour} more damage and take {Hour} less.",
        Values = {
            Resist = "1 turn",
            Bonus = "20%",
            Hour = "15%"
        }
    },
    DragonsPresence = {
        Icon = "rbxassetid://98089638196770",
        Name = "Dragon\'s Presence",
        Description = "Foes suffering your scale\'s element deal {Cut} less damage to you.",
        Values = {
            Cut = "5%"
        }
    },
    BreathImbuement = {
        Icon = "rbxassetid://98089638196770",
        Name = "Breath Imbuement",
        Description = "Your attacks have a {Chance} chance ({Multi} per hit on moves that hit more than once) to apply your scale\'s element: Cinderscale {@Burning}, Rimescale a stack of {@Chilled}, Venomscale {@Poison}. Shadowscale and Dawnscale don\'t imbue.",
        Values = {
            Chance = "20%",
            Multi = "5%"
        }
    },
    Rekindle = {
        Icon = "rbxassetid://98089638196770",
        Name = "Rekindle",
        Description = "When a foe suffering your scale\'s element dies, Dragon\'s Breath is ready again.",
        Values = {}
    },
    TailGlow = {
        Icon = "rbxassetid://90195266821615",
        Name = "Tail Glow",
        Description = "Light one tail with {@Glow} at the start of each of your turns, up to your tail count. Each lit tail gives {Damage} damage and {Crit} critical chance. When every tail is lit, one lost {@FoxDouble} returns.",
        Values = {
            Damage = "+2%",
            Crit = "+1%"
        }
    },
    Foxfire = {
        Icon = "rbxassetid://90195266821615",
        Name = "Foxfire",
        Description = "Damage you take fills your {@Foxfire} by {Taken} of it, damage your {@FoxDouble} soak by {Soaked}, healing you give by {Healing}, and hits you land on {@Beguiled} foes by {Beguiled}. It is full at {Fill} of your max health. It works during Moon Veil too, banking toward the next one, up to {Cap} full.",
        Values = {
            Taken = "15%",
            Soaked = "15%",
            Healing = "15%",
            Beguiled = "15%",
            Fill = "40%",
            Cap = "half"
        }
    },
    MoonVeil = {
        Icon = "rbxassetid://81938862002964",
        Name = "Moon Veil",
        Description = "At full {@Foxfire}, your next turn opens Moon Veil for {Turns}: you take {Cut} less damage, every ally takes {AllyCut} less, your hits leave foes {@Beguiled}, and at the start of each of your turns the most wounded hero heals {Heal} of their max health.",
        Values = {
            Turns = "3 turns",
            Cut = "20%",
            AllyCut = "10%",
            Heal = "4%"
        }
    },
    FoxDoubles = {
        Icon = "rbxassetid://132435131690433",
        Name = "Fox Doubles",
        Description = "Start each fight with {Count} {@FoxDouble} and get 1 back at the start of each of your turns, up to {Count}. Each absorbs {Absorb} of every hit you take, and each hit pops one. A popped double bursts into a foxfire wisp at the attacker for {Wisp} damage, scaled by your weapon. An area attack pops them all.",
        Values = {
            Absorb = "8%",
            AbsorbValue = 8,
            Count = 2,
            Wisp = 1.5
        }
    },
    KindledWisps = {
        Icon = "rbxassetid://90195266821615",
        Name = "Kindled Wisps",
        Description = "Genko. Each popped {@FoxDouble} bursts into {Burst} wisps, and your {@Foxfire} starts each fight at least {Floor} full.",
        Values = {
            Burst = 2,
            Floor = "20%",
            FloorValue = 0.2
        }
    },
    LingeringReflection = {
        Icon = "rbxassetid://132435131690433",
        Name = "Lingering Reflection",
        Description = "Byakko. You learn Inari\'s Blessing: spend {Cost} {@FoxDouble} to heal a hero for 15% of their max health and cleanse them.",
        Values = {
            Cost = 1
        }
    },
    HallOfMirrors = {
        Icon = "rbxassetid://81938862002964",
        Name = "Hall of Mirrors",
        Description = "Tenko. Moon Veil lasts {Extra} more turn. When it ends, every ally gets a {@FoxDouble} and every hero heals {Heal} of their max health.",
        Values = {
            Extra = 1,
            Heal = "10%",
            HealValue = 0.1
        }
    },
    NinefoldBlaze = {
        Icon = "rbxassetid://81938862002964",
        Name = "Ninefold Blaze",
        Description = "When all nine tails are lit they flare for {Turns} turns: your doubles absorb {Absorb} each.",
        Values = {
            Turns = 2,
            Absorb = "12%"
        }
    },
    DrakesFury = {
        Icon = "rbxassetid://123046765758336",
        Name = "Drake\'s Fury",
        Description = "When a single hit takes {Threshold} or more of your max health, you become {@Rallied} for {Turns} turns.",
        Values = {
            Threshold = "20%",
            Turns = 2
        }
    },
    SoulDrain = {
        Icon = "rbxassetid://95501721991693",
        Name = "Soul Drain",
        Description = "Heal for {Percent} of the damage you deal.",
        Values = {
            Percent = "6%"
        }
    },
    DeathsDoor = {
        Icon = "rbxassetid://95501721991693",
        Name = "Death\'s Door",
        Description = "The lower your health, the more damage you deal and the less you take from enemy hits, up to {Max} each at {Floor} health or lower.",
        Values = {
            Max = "15%",
            Floor = "10%"
        },
        Tuning = {
            Max = 0.15,
            Floor = 0.1
        }
    },
    Tethered = {
        Icon = "rbxassetid://97159774856481",
        Name = "Tethered",
        Description = "A root ties him to the Heart, which mends {Heal} of his health each round. A single hit for {Snap} of his max health, or {@Dazed} or {@Bound}, snaps it for {Turns} rounds: no mending, he takes {Percent} more damage until his next turn, and any order he has called breaks off. At half health the Heart wakes and the tether can\'t be snapped again.",
        Values = {
            Heal = "3%",
            Snap = "30%",
            Turns = 2,
            Percent = "20%"
        }
    },
    ShiftOrders = {
        Icon = "rbxassetid://132308822056077",
        Name = "Shift Orders",
        Description = "Every other turn he calls an order for his next turn. Brace!: rock falls on every hero; Guarding halves it. Lamp\'s On You: a heavy blow on the {@Spotlit} hero; another hero who Guards covers them, and a covering or Guarding hero takes half. Shift Change: a cocoon forms and a Delver rises from it; break it first. Snapping his tether breaks the order off. Once the Heart wakes he gives no more orders."
    },
    DreadDoubleShift = {
        Icon = "rbxassetid://114075158646158",
        Name = "Double Shift",
        Description = "Every third order is two at once: Brace! with Lamp\'s On You, or another order with one of them. The party has to Guard and cover in the same round."
    },
    DreadDeepRoots = {
        Icon = "rbxassetid://74143001149663",
        Name = "Deep Roots",
        Description = "Once the Heart wakes, his tether grows back into the oldest sap bulb and mends him {Heal} more each turn. Bursting that bulb snaps it: he takes {Percent} more damage until his next turn, and it regrows {Turns} turns later.",
        Values = {
            Heal = "3%",
            Percent = "20%",
            Turns = 2
        }
    },
    DreadMarkOfBone = {
        Icon = "rbxassetid://92421616370553",
        Name = "Mark of Bone",
        Description = "Whoever takes The Sentence Falls, or covers it, keeps a {@BoneMarked} for {Rounds} rounds. A Sentence on a Bone-Marked hero can\'t be Guarded or blocked. Alone, that Sentence spends the mark.",
        Values = {
            Rounds = "8"
        },
        Tuning = {
            Rounds = 8
        }
    },
    DreadSentenceOfMany = {
        Icon = "rbxassetid://123201999803120",
        Name = "Sentence of Many",
        Description = "The Sentence Falls also hits every other {@BoneMarked} hero for {Share} of its damage, which can\'t be blocked.",
        Values = {
            Share = "half"
        }
    },
    HexMawOpenMaw = {
        Icon = "rbxassetid://96927176859930",
        Name = "Open Maw",
        Description = "While its maw gapes for Swallow or Feed, it takes {Percent} more damage.",
        Values = {
            Percent = "20%"
        }
    },
    HexMawDevour = {
        Icon = "rbxassetid://96927176859930",
        Name = "Devour",
        Description = "When a hero falls, it snatches them up and eats them, healing {Heal} of its max health. A devoured hero can\'t be revived this fight. Death saves like Deathless and Spared still work first.",
        Values = {
            Heal = "15%"
        }
    },
    DreadRavenous = {
        Icon = "rbxassetid://96927176859930",
        Name = "Ravenous",
        Description = "Every Thrall it eats with Feed, and every fallen hero it devours, makes it deal {Damage} more damage for the rest of the fight.",
        Values = {
            Damage = "5%"
        }
    },
    DreadBottomless = {
        Icon = "rbxassetid://96927176859930",
        Name = "Bottomless",
        Description = "A swallowed hero comes back with half their mana gone, and it heals from every {@Witchburn} tick on them while they\'re inside."
    },
    DreadLurkingRoot = {
        Icon = "rbxassetid://95271332452481",
        Name = "The Lurking Root",
        Description = "A root heaves the soil behind a hero a turn ahead, then hooks them for {Damage} and drags them to the trap: they\'re the next one swallowed. A Guarding hero catches it for {Guard} and severs it, and so does dealing {Break} of its health to the root. A severed root stays down until the next phase.",
        Values = {
            Damage = 10,
            Guard = "a third",
            Break = "9%"
        },
        Tuning = {
            Damage = 10,
            GuardShare = 33,
            Every = 3
        }
    },
    DreadSpreadingMoss = {
        Icon = "rbxassetid://99053492043600",
        Name = "Spreading Moss",
        Description = "Drip of the Deep adds 2 {@Overgrowth}, and when a hero becomes {@Mossbound} every other hero gains 1."
    },
    DreadTwoRoots = {
        Icon = "rbxassetid://133710749724763",
        Name = "Two Roots",
        Description = "Two roots rise at once, each behind its own hero. They\'re severed only if every one is caught. Solo, both come for you."
    },
    DreadLurkerArm = {
        Icon = "rbxassetid://106682775683006",
        Name = "The Lurker Arm",
        Description = "A fifth arm reaches out of the dark behind a hero, marked by dust a turn ahead, and hooks them for {Damage} on its next turn. Damage can\'t numb it. A hero who is Guarding catches it: they take {Guard} and it\'s numbed until it climbs back. Otherwise it drags them, and the arms go for them first.",
        Values = {
            Damage = 9,
            Guard = "a third"
        },
        Tuning = {
            Damage = 9,
            GuardShare = 33,
            Every = 3
        }
    },
    DreadSpotted = {
        Icon = "rbxassetid://73292364312588",
        Name = "Spotted",
        Description = "After its first Fall, The Eye Opens leaves every hero it sees {@Spotted}. While anyone is Spotted, Hoist and restless arms only go for them. Guarding when the eye opens keeps you unseen."
    },
    DreadBlightwater = {
        Icon = "rbxassetid://85399152708734",
        Name = "Blightwater",
        Description = "It opens with its domain as a free cast: every second round blight drips onto a marked hero, and Rot\'s Gaze picks a Venomed hero first."
    },
    DreadSecondCircle = {
        Icon = "rbxassetid://128777261585014",
        Name = "Second Circle",
        Description = "Inside, Vael draws a second, smaller circle with {Marks} marks of its own ({Solo} alone). Its marks count toward the ritual, and both circles must be broken to leave early.",
        Values = {
            Marks = 2,
            Solo = 1
        }
    },
    HeartBulbs = {
        Icon = "rbxassetid://79435979749360",
        Name = "Heart Bulbs",
        Description = "Once the Heart wakes, it grows a sap bulb behind him every other turn, up to {Cap} ({SoloCap} alone). Each bulb mends him {Heal} a round and makes Sap Surge {Bonus} stronger. A burst bulb soaks the hero who burst it and the heroes beside them, and Undertow Grasp drags {@Soaked} heroes harder.",
        Values = {
            Cap = 3,
            SoloCap = 2,
            Heal = "3%",
            Bonus = "50%"
        }
    },
    Heartblessed = {
        Icon = "rbxassetid://122043034645704",
        Name = "Heartblessed",
        Description = "The Rootwarren\'s Heart blessed you. Once this run, a hit that would kill you leaves you at 1 health."
    },
    Deathless = {
        Icon = "rbxassetid://134425908134129",
        Name = "Deathless",
        Description = "Once per run, a hit that would kill you leaves you at {Health} health instead, and you become {@Rallied} for {Turns} turns.",
        Values = {
            Health = "25%",
            Turns = 3
        }
    },
    ShockingReanimation = {
        Icon = "rbxassetid://134425908134129",
        Name = "Shocking Reanimation",
        Description = "Once per run, a hit that would kill you leaves you at {Health} health instead, and you become {@Rallied} for {Turns} turns. Green lightning strikes you and arcs into every enemy for {Damage} magic damage, with a {Chance} chance to leave each one {@Shocked}.",
        Values = {
            Health = "25%",
            Turns = 3,
            Damage = 5,
            Chance = "50%"
        }
    },
    Vengeance = {
        Icon = "rbxassetid://134425908134129",
        Name = "Burning Vengeance",
        Description = "Once per run, a hit that would kill you leaves you at 1 health as a {@Vengeful} spirit for {Turns} turns: you can\'t die and deal {Bonus} more damage. Land a killing blow to heal {Heal} of your max health and end it. If you haven\'t killed anything by the end of your second turn, you die.",
        Values = {
            Turns = 2,
            Bonus = "40%",
            Heal = "35%"
        }
    },
    Steadfast = {
        Icon = "rbxassetid://114517029036205",
        Name = "Steadfast",
        Description = "Automatically block the first attack made against you each encounter, and your blocks stop an extra {Bonus} of the damage.",
        Values = {
            Bonus = "15%"
        }
    },
    Riposte = {
        Icon = "rbxassetid://104670292436198",
        Name = "Riposte",
        Description = "After you block an attack, your next Strike deals {Damage} more damage.",
        Values = {
            Damage = "50%"
        }
    },
    HoldTheLine = {
        Icon = "rbxassetid://125575764229055",
        Name = "Hold the Line",
        Description = "While you {@Guard}, enemies are far more likely to target you. Every block restores {Mana:Mana} mana.",
        Values = {
            Mana = 3
        }
    },
    LastStand = {
        Icon = "rbxassetid://112435325293966",
        Name = "Last Stand",
        Description = "Once between camps, a hit that would kill you leaves you at {Health:Heal} health instead.",
        Values = {
            Health = 1
        }
    },
    OathBulwark = {
        Icon = "rbxassetid://125575764229055",
        Name = "Oath of the Bulwark",
        Description = "When you block a hit, strike back for {Share:Damage} of the damage you blocked.",
        Oath = true,
        Values = {
            Share = "50%"
        },
        Tuning = {
            Share = 0.5
        }
    },
    OathAmbush = {
        Icon = "rbxassetid://107892081144494",
        Name = "Oath of the Ambush",
        Description = "Attacks you make from {@Stealth} deal {Bonus:Damage} more damage.",
        Oath = true,
        Values = {
            Bonus = "30%"
        },
        Tuning = {
            Bonus = 0.3
        }
    },
    OathKnockout = {
        Icon = "rbxassetid://80503705452774",
        Name = "Oath of the Knockout",
        Description = "Moves that spend {@Momentum} deal {Bonus:Damage} more damage for each stack spent.",
        Oath = true,
        Values = {
            Bonus = "5%"
        },
        Tuning = {
            PerStack = 0.05
        }
    },
    OathCounter = {
        Icon = "rbxassetid://81639569331081",
        Name = "Oath of the Counter",
        Description = "Attacks you dodge or block build 1 more {@Momentum}.",
        Oath = true,
        Values = {},
        Tuning = {
            Gain = 1
        }
    },
    OathRime = {
        Icon = "rbxassetid://84538787944510",
        Name = "Oath of Rime",
        Description = "Enemies with your {@Chilled} freeze one stack sooner.",
        Oath = true,
        Values = {},
        Tuning = {
            Sooner = 1
        }
    },
    OathJudgment = {
        Icon = "rbxassetid://109265831381614",
        Name = "Oath of Judgment",
        Description = "Your holy damage is {Bonus:Damage} stronger against {@Condemned} enemies.",
        Oath = true,
        Values = {
            Bonus = "15%"
        },
        Tuning = {
            Bonus = 0.15
        }
    },
    Oathkeeper = {
        Icon = "rbxassetid://98061931578862",
        Name = "Oathkeeper",
        Description = "Once per encounter, a hit worth more than a quarter of your max health deals half.",
        Oath = true,
        Values = {
            Threshold = 0.25,
            Cut = 0.5
        }
    },
    Onslaught = {
        Icon = "rbxassetid://117315652242367",
        Name = "Onslaught",
        Description = "You deal {Bonus:Damage} more damage to enemies above half health.",
        Oath = true,
        Values = {
            Bonus = "20%"
        },
        Tuning = {
            Bonus = 0.2,
            Threshold = 0.5
        }
    },
    Overbear = {
        Icon = "rbxassetid://117315652242367",
        Name = "Overbear",
        Description = "You deal {Bonus:Damage} more damage to enemies above half health.",
        Values = {
            Bonus = "15%"
        },
        Tuning = {
            Bonus = 0.15,
            Threshold = 0.5
        }
    },
    HelmWolfskin = {
        Name = "Wolf\'s Bite",
        Description = "Hew builds {Rage} more {@Rage}.",
        Values = {
            Rage = 2
        }
    },
    HelmRimeward = {
        Name = "Rimebound",
        Description = "Frost Lance\'s {@Chilled} lasts {Turns} turn longer.",
        Values = {
            Turns = 1
        }
    },
    HelmInquisitor = {
        Icon = "rbxassetid://121933914774948",
        Name = "Long Sentence",
        Description = "{@Condemned} you apply lasts {Turns} turn longer.",
        Values = {
            Turns = 1
        }
    },
    HelmHawkeye = {
        Name = "Hawk\'s Eye",
        Description = "Steady Aim gives {Crit} more critical chance.",
        Values = {
            Crit = "5%",
            Bonus = 5
        }
    },
    Unseen = {
        Icon = "rbxassetid://76740601300493",
        Name = "Unseen",
        Description = "When your attack finishes an enemy, you slip into {@Stealth} until your next turn.",
        Oath = true,
        Values = {}
    },
    RedTide = {
        Icon = "rbxassetid://91019960282882",
        Name = "Red Tide",
        Description = "When an enemy suffering from {@Bleed} dies, its stacks pass to a random enemy still standing.",
        Oath = true,
        Values = {}
    },
    UnbrokenRhythm = {
        Icon = "rbxassetid://97394056555517",
        Name = "Unbroken Rhythm",
        Description = "You no longer lose {@Momentum} when a turn ends without an attack, so Guard, Focus and items are safe.",
        Oath = true,
        Values = {}
    },
    Heavyweight = {
        Icon = "rbxassetid://80503705452774",
        Name = "Heavyweight",
        Description = "Each stack of {@Momentum} gives you {Percent} more damage.",
        Oath = true,
        Values = {
            Percent = "4%",
            PerStack = 0.04
        }
    },
    Shatter = {
        Icon = "rbxassetid://95483419282316",
        Name = "Shatter",
        Description = "When a {@Frozen} enemy shatters, the ice bursts and adds a stack of {@Chilled} to every other enemy.",
        Oath = true,
        Values = {}
    },
    LeyConduit = {
        Icon = "rbxassetid://102188711358253",
        Name = "Ley Conduit",
        Description = "A charged Overcharge keeps 1 {@ArcaneCharge} when it spends them.",
        Oath = true,
        Values = {}
    },
    Cutthroat = {
        Icon = "rbxassetid://102064701213418",
        Name = "Cutthroat",
        Description = "Critical hits on an enemy suffering from {@Bleed} have a {Chance} chance to add another stack.",
        Values = {
            Chance = "50%"
        },
        Tuning = {
            Chance = 0.5
        }
    },
    Shadowstep = {
        Icon = "rbxassetid://107892081144494",
        Name = "Shadowstep",
        Description = "Entering {@Stealth} makes you {@Primed} and takes {Cut} turn off Backstab\'s cooldown.",
        Values = {
            Cut = "1"
        },
        Tuning = {
            Cut = 1,
            Prime = 15
        }
    },
    BloodScent = {
        Icon = "rbxassetid://94586519776141",
        Name = "Blood Scent",
        Description = "Heal for {Heal:Heal} of the {@Bleed} damage you deal, Hemorrhages included.",
        Values = {
            Heal = "15%"
        },
        Tuning = {
            Heal = 0.15
        }
    },
    Hemorrhage = {
        Icon = "rbxassetid://123624359894731",
        Name = "Exsanguinate",
        Description = "+{Damage:Damage} damage against enemies at max {@Bleed} stacks.",
        Values = {
            Damage = "25%",
            Percent = 25
        }
    },
    SerratedEdge = {
        Icon = "rbxassetid://93410693454027",
        Name = "Serrated Edge",
        Description = "+{Damage:Damage} damage and +{Crit} crit against enemies with {@Bleed}. Strike has a {Chance} chance to add {@Bleed}.",
        Values = {
            Damage = "15%",
            Crit = "5%",
            Chance = "20%"
        }
    },
    Spellward = {
        Icon = "rbxassetid://125915091757572",
        Name = "Spellward",
        Description = "At the start of each encounter a ward forms around you, {@Warded} against the first {Absorb:Heal} damage for {Turns} turns.",
        Values = {
            Absorb = "6 + 0.5 per level",
            Base = 6,
            PerLevel = 0.5,
            Turns = 3
        }
    },
    ArcaneAttunement = {
        Icon = "rbxassetid://73335371751519",
        Name = "Arcane Attunement",
        Description = "Every spell you Overcharge builds a stack of {@ArcaneCharge}, up to {Stacks}. Each stack raises your magic damage by {Damage}. At {Stacks}, your next Overcharge spends them all: it can reach {Cap} instead of 2x and gains {Bonus} more.",
        Values = {
            Stacks = 3,
            Damage = "8%",
            Cap = "2.5x",
            Bonus = "25%"
        }
    },
    Overcharging = {
        Icon = "rbxassetid://95469423282534",
        Name = "Overcharge",
        Description = "Select a spell and pick its Overcharge card to Overcharge it. It takes all your mana and gains {Per} effectiveness for each mana beyond its cost, up to {Cap}. You need {Margin} more mana than the spell costs ({Free} for a free spell like Arcane Bolt). Arcane Overflow can\'t be Overcharged.",
        Values = {
            Per = "2%",
            Cap = "2x",
            Margin = "20%",
            Free = 20
        },
        Tuning = {
            Per = 0.02,
            Cap = 2,
            Need = 3,
            ChargedBonus = 1.25,
            ChargedCap = 2.5,
            Margin = 0.2,
            FreeNeed = 20
        }
    },
    ArcaneEcho = {
        Icon = "rbxassetid://108394864678329",
        Name = "Arcane Echo",
        Description = "Arcane Bolt is followed by an echo that hits for {Percent} of its damage.",
        Values = {
            Percent = "25%",
            Share = 0.25
        }
    },
    ManaShield = {
        Icon = "rbxassetid://92414323616886",
        Name = "Mana Shield",
        Description = "While you have mana, {Percent} of the damage you take is paid from your mana instead, at {Rate:Mana} mana per point.",
        Values = {
            Percent = "30%",
            Share = 0.3,
            Rate = 2
        }
    },
    Frostbite = {
        Icon = "rbxassetid://84538787944510",
        Name = "Frostbite",
        Description = "Your attacks deal {Damage:Damage} more damage to {@Chilled} enemies for each stack. {@Frozen} enemies count as {Stacks} stacks.",
        Values = {
            Damage = "6%",
            Percent = 6,
            Stacks = 3
        }
    },
    Overcharge = {
        Icon = "rbxassetid://95469423282534",
        Name = "Overload",
        Description = "An Overcharge that reaches its cap builds {Charges} {@ArcaneCharge} instead of 1.",
        Values = {
            Charges = 2,
            Stacks = 3
        },
        Tuning = {
            Charges = 2
        }
    },
    SlingerBoss = {
        Icon = "rbxassetid://75366278589850",
        Name = "Iron Nerve",
        Description = "Can\'t be frozen, stunned, shocked, held, webbed or taunted.",
        Values = {}
    },
    EmberStoke = {
        Icon = "rbxassetid://80308982357593",
        Name = "Stoked",
        Hidden = true,
        Description = "Hidden. Every turn he takes stokes his fire: {Damage} more damage per turn, with no limit.",
        Values = {
            Damage = "8%",
            Percent = 8
        }
    },
    HotBarrel = {
        Icon = "rbxassetid://80308982357593",
        Name = "Hot Barrel",
        Description = "Every hit he lands builds {@HotBarrel}. Each stack raises his damage by {Damage}, with no limit. Storm lightning doesn\'t build it.",
        Values = {
            Damage = "1%",
            Percent = 1
        }
    },
    Discharge = {
        Icon = "rbxassetid://102217004156674",
        Name = "Discharge",
        Description = "A turn with a move or an enemy that\'s new since your last reload builds 1 {@Discharge}, up to {Stacks}. Each stack pulls your next turn {Per} closer ({StormPer} in the storm). A turn with nothing new loses it all.",
        Values = {
            Stacks = 5,
            Per = "6%",
            StormPer = "10%"
        }
    },
    HairTrigger = {
        Icon = "rbxassetid://112228419645365",
        Name = "Hair Trigger",
        Description = "Your first skill after a reload deals {Bonus} more damage and can\'t be dodged.",
        Values = {
            Bonus = "35%"
        }
    },
    Speedloader = {
        Icon = "rbxassetid://80523764194900",
        Name = "Speedloader",
        Description = "Your cylinder holds {Rounds} rounds instead of 6.",
        Values = {
            Rounds = 8
        }
    },
    LiveCurrent = {
        Icon = "rbxassetid://71595284143056",
        Name = "Live Current",
        Description = "When Live Wire\'s counter fires, you gain {Stacks} {@Discharge}.",
        Values = {
            Stacks = 1
        }
    },
    StormOvercharge = {
        Icon = "rbxassetid://99547099102888",
        Name = "Overcharge",
        Description = "Gaining {@Discharge} while it\'s full leaves you {@Overcharged}: +{Crit}% critical chance and +{CritDamage}% critical damage this turn and the next.",
        Values = {
            Crit = 10,
            CritDamage = 20
        }
    },
    EyeOfTheStorm = {
        Icon = "rbxassetid://95262405816021",
        Name = "Eye of the Storm",
        Description = "Stormbringer\'s storm lasts {Turns} more turn.",
        Values = {
            Turns = 1
        }
    },
    LastSpark = {
        Icon = "rbxassetid://101479010866620",
        Name = "Last Spark",
        Description = "When you lose your {@Discharge}, a random enemy takes {Damage:Damage} magic damage for each stack lost.",
        Values = {
            Damage = 1
        }
    },
    Bounty = {
        Icon = "rbxassetid://74391849179595",
        Name = "Bounty",
        Description = "Your kills outside the storm give {Stacks} {@Discharge}.",
        Values = {
            Stacks = 1
        }
    },
    GroundingRod = {
        Icon = "rbxassetid://105364731445771",
        Name = "Grounding Rod",
        Description = "{@Shocked} enemies take {Bonus} more lightning damage from you.",
        Values = {
            Bonus = "15%"
        }
    },
    FastHands = {
        Icon = "rbxassetid://97837198655803",
        Name = "Fast Hands",
        Description = "A forced reload keeps half your {@Discharge} (rounded down) instead of losing it all.",
        Values = {}
    },
    GatheringStorm = {
        Icon = "rbxassetid://75325103362284",
        Name = "Gathering Storm",
        Description = "Stormglass set: each of your turns that starts in the storm gives {Stacks} {@Discharge}.",
        Values = {
            Stacks = 1
        }
    },
    DeadMansRound = {
        Icon = "rbxassetid://125270658495755",
        Name = "Dead Man\'s Round",
        Description = "Courier\'s set: the last round in your cylinder always crits and deals {Bonus} more.",
        Values = {
            Bonus = "25%"
        }
    },
    Momentum = {
        Icon = "rbxassetid://114669675637791",
        Name = "Momentum",
        Description = "+{Gain} {@Momentum} per attack landed or hit taken (max {Stacks}). Lose it all if you end a turn without attacking.",
        Values = {
            Gain = 1,
            Stacks = 5
        }
    },
    ShakeItOff = {
        Icon = "rbxassetid://122252099384663",
        Name = "Shake It Off",
        Description = "Spending {Threshold} or more {@Momentum} at once heals you for {Heal:Heal} for each stack spent, up to {Most} of your max health.",
        Values = {
            Threshold = 3,
            Heal = 0.7,
            Cap = 0.35,
            Most = "35%"
        }
    },
    Grudge = {
        Icon = "rbxassetid://76678665860970",
        Name = "Grudge",
        Description = "Once between camps, when a hit drops you below half health, gain {Stacks} {@Momentum}.",
        Values = {
            Stacks = 3
        }
    },
    IronChin = {
        Icon = "rbxassetid://81639569331081",
        Name = "Iron Chin",
        Description = "While you have {Threshold} or more {@Momentum}, you take {Percent} less damage.",
        Values = {
            Threshold = 3,
            Percent = "10%",
            Cut = 0.1
        }
    },
    Adrenaline = {
        Icon = "rbxassetid://81045870235918",
        Name = "Adrenaline",
        Description = "When your attack finishes an enemy, gain {Stacks} {@Momentum} and {Mana:Mana} mana.",
        Values = {
            Stacks = 2,
            Mana = 5
        }
    },
    Unstoppable = {
        Icon = "rbxassetid://90557181186363",
        Name = "Unstoppable",
        Description = "{@Momentum} can build up to {Stacks} stacks instead of 5.",
        Values = {
            Stacks = 7
        }
    },
    MercyAndWrath = {
        Icon = "rbxassetid://133653553328538",
        Name = "Mercy and Wrath",
        Description = "Mend, Bless and Mercy Condemn turn you to {@AspectMercy}; Smite and Wrath Condemn to {@AspectWrath}. In Mercy, holy damage also heals the most wounded ally for {Mercy:Heal}. In Wrath, heals also hit that ally\'s last attacker for {Share:Damage}.",
        Values = {
            Mercy = "15%",
            MercyPercent = 0.15,
            Share = "25%",
            Percent = 0.25
        }
    },
    AegisAndZeal = {
        Icon = "rbxassetid://130973474537737",
        Name = "Aegis and Zeal",
        Description = "Switch between {@AspectAegis} and {@AspectZeal} with your stance gem: it\'s free, then rests {GemCooldown} turn. Aegis: you take {Cut} less damage, and enemies are more likely to come for you. Zeal: your hits deal {Bonus} more, but you take {Taken} more. Every switch pays out: into Aegis the most wounded ally heals {Heal:Heal}; into Zeal your next hit deals {Charge:Damage} more as holy damage. Your physical hits gain half your holy damage bonus, and your holy hits half your physical.",
        Values = {
            Cut = "10%",
            Bonus = "20%",
            Taken = "10%",
            Heal = "6 + 0.6 per level",
            HealBase = 6,
            HealPerLevel = 0.6,
            Charge = "25%",
            GemCooldown = 1,
            CrossShare = 0.5
        }
    },
    Tempered = {
        Icon = "rbxassetid://140579801639988",
        Name = "Tempered",
        Description = "Changing stance restores {Mana} mana.",
        Values = {
            Mana = 5
        }
    },
    SwornShield = {
        Icon = "rbxassetid://107531532559852",
        Name = "Sworn Shield",
        Description = "Oath of Arms on an ally also gives it to you.",
        Values = {}
    },
    Unshaken = {
        Icon = "rbxassetid://93107653073886",
        Name = "Unshaken",
        Description = "Switching into {@AspectAegis} makes you {@Steeled} for 1 of your turns.",
        Values = {}
    },
    Vanguard = {
        Icon = "rbxassetid://96223135476309",
        Name = "Vanguard",
        Description = "After a stance switch, your next Rebuke or Smiting Blow costs no mana.",
        Values = {}
    },
    Shieldbearer = {
        Icon = "rbxassetid://75719534340027",
        Name = "Shieldbearer",
        Description = "Once per fight, when you or an ally drops below 40% health, you switch to {@AspectAegis}, paying out twice, and swear Oath of Arms over them, for free.",
        Values = {},
        Tuning = {
            Below = 0.4
        }
    },
    GearStitchedSoul = {
        Icon = "rbxassetid://120198344998562",
        Name = "Stitched Soul",
        Description = "Once a fight for each of your bound dead, a soul thread that would break holds at 1 instead.",
        Values = {}
    },
    GearGraspingDark = {
        Icon = "rbxassetid://130102132813595",
        Name = "Grasping Dark",
        Description = "Ghastly Assault also adds a {@SoulChain} to an enemy beside its target.",
        Values = {}
    },
    GearGraveBind = {
        Icon = "rbxassetid://102592977149433",
        Name = "Grave Bind",
        Description = "When an ally or one of your bound dead falls, the enemy that struck the blow is {@Rooted} for {Turns} turn.",
        Values = {
            Turns = 1
        }
    },
    GearTitheChain = {
        Name = "Paid in Full",
        Description = "Guarding gives you a {@TitheCoins}, up to {Max}. Your next hit deals {Percent} more damage for each one and spends them.",
        Values = {
            Max = 3,
            Percent = "8%"
        },
        Tuning = {
            Max = 3,
            Percent = 8
        }
    },
    GearChasmBit = {
        Icon = "rbxassetid://127508233315486",
        Name = "Owed",
        Description = "Your hits on the last foe that hit you deal {Percent} more damage.",
        Values = {
            Percent = "10%"
        },
        Tuning = {
            Percent = 10
        }
    },
    WardensLight = {
        Icon = "rbxassetid://115223478729038",
        Name = "Warden\'s Light",
        Description = "Turning to {@AspectAegis} also makes the most wounded other ally {@Steeled} for 1 of your turns.",
        Values = {}
    },
    Dawnstrike = {
        Icon = "rbxassetid://93120503675448",
        Name = "Dawnstrike",
        Description = "The first hit after you turn to {@AspectZeal} is a sure critical hit. Then it rests for {Turns} of your turns.",
        Values = {
            Turns = 3
        }
    },
    TabardUnbowed = {
        Icon = "rbxassetid://105258673952155",
        Name = "Unbowed",
        Description = "While in {@AspectZeal}, {@Dazed} and {@Weakness} last {Turns} turn less on you.",
        Values = {
            Turns = 1
        }
    },
    Dawnguard = {
        Icon = "rbxassetid://79815177850551",
        Name = "Dawnguard",
        Description = "Turning to {@AspectAegis} clears one harmful effect from you and one from the most wounded ally.",
        Oath = true,
        Values = {}
    },
    Sunfall = {
        Icon = "rbxassetid://134622693730216",
        Name = "Sunfall",
        Description = "{@AspectZeal}\'s damage bonus also splashes half to each enemy beside the target.",
        Oath = true,
        Values = {},
        Tuning = {
            Share = 0.5
        }
    },
    Afterglow = {
        Icon = "rbxassetid://117920450117062",
        Name = "Afterglow",
        Description = "Mend healing past full health becomes {@Warded} on the target, up to {Cap:Heal} per heal.",
        Values = {
            Cap = 3
        }
    },
    HolyBearing = {
        Icon = "rbxassetid://91030656893181",
        Name = "Holy Bearing",
        Description = "In {@AspectMercy} your heals are {Percent} stronger. In {@AspectWrath} you take {Percent} less damage.",
        Values = {
            Percent = "15%",
            Share = 0.15
        }
    },
    SavingGrace = {
        Icon = "rbxassetid://111137103895521",
        Name = "Saving Grace",
        Description = "Once between camps, when you or an ally would go down, they\'re left at 1 health and healed for {Heal:Heal}.",
        Values = {
            Heal = "5 + 1 per level",
            Base = 5,
            PerLevel = 1
        }
    },
    Devotion = {
        Icon = "rbxassetid://86067863306479",
        Name = "Devotion",
        Description = "Every spell you cast that heals refunds {Mana:Mana} mana.",
        Values = {
            Mana = 4
        }
    },
    Equilibrium = {
        Icon = "rbxassetid://118727495376654",
        Name = "Equilibrium",
        Description = "Mercy\'s heal and Wrath\'s strike both work whichever aspect you\'re in: your holy damage heals the most wounded ally, and your heals hit that ally\'s last attacker. Other aspect bonuses still follow your current aspect."
    },
    ShiftingLight = {
        Icon = "rbxassetid://100255265798298",
        Name = "Shifting Light",
        Description = "Changing aspect restores {Mana:Mana} mana.",
        Values = {
            Mana = 5
        }
    },
    UnbrokenFaith = {
        Icon = "rbxassetid://74289031385867",
        Name = "Unbroken Faith",
        Description = "Mercy heals {Mercy} and Wrath strikes for {Share}, up from 15% and 25%.",
        Values = {
            Mercy = "25%",
            MercyPercent = 0.25,
            Share = "35%",
            Percent = 0.35
        }
    },
    MarkedPrey = {
        Icon = "rbxassetid://78920745343683",
        Name = "Marked Prey",
        Description = "Your shots add {@Marked}, up to {Stacks}.",
        Values = {
            Stacks = 3,
            Percent = "5%",
            Turns = 3
        }
    },
    SteadyAim = {
        Icon = "rbxassetid://89571913545613",
        Name = "Steady Aim",
        Description = "{Crit} more critical chance against the enemy you shot on your last turn.",
        Values = {
            Crit = "15%",
            Bonus = 15
        }
    },
    Quiver = {
        Icon = "rbxassetid://96838794754887",
        Name = "Quiver",
        Description = "When an enemy reaches full {@Marked}, a random arrow goes into your quiver, up to {Slots}. Load one into a move to fire it with that arrow\'s effect. Bear Trap can\'t take arrows.",
        Values = {
            Slots = 3
        }
    },
    Predator = {
        Icon = "rbxassetid://77767927644989",
        Name = "Predator",
        Description = "You deal {Percent} more damage to enemies below half health.",
        Values = {
            Percent = "15%",
            Bonus = 0.15
        }
    },
    Survivalist = {
        Icon = "rbxassetid://96066288665505",
        Name = "Survivalist",
        Description = "The first time each fight a hit drops you below half health, you become {@Evasive} and heal {Heal:Heal}.",
        Values = {
            Heal = "4 + 1 per level",
            Base = 4,
            PerLevel = 1
        }
    },
    Exposed = {
        Icon = "rbxassetid://74878342629896",
        Name = "Exposed",
        Description = "Each {@Marked} you put on an enemy also cuts its dodge and block chance by {Percent}.",
        Values = {
            Percent = "5%",
            Cut = 5
        }
    },
    HuntersFocus = {
        Icon = "rbxassetid://112388148081140",
        Name = "Hunter\'s Focus",
        Description = "Killing an enemy with Marked for Death halves its cooldown, rounded up.",
        Values = {}
    },
    PatientHunter = {
        Icon = "rbxassetid://107350127502461",
        Name = "Patient Hunter",
        Description = "Your {@Marked} last {Turns} of the enemy\'s turns without a new one instead of 3.",
        Values = {
            Turns = 5
        }
    },
    Deadeye = {
        Icon = "rbxassetid://83708520557147",
        Name = "Deadeye",
        Description = "Every Headshot restores {Mana:Mana} mana.",
        Values = {
            Mana = 15
        }
    },
    BloodFrenzy = {
        Icon = "rbxassetid://91105651211622",
        Name = "Blood Frenzy",
        Description = "The first time each fight you drop below {Threshold} health, gain {@Frenzy} for {Turns} turns.",
        Values = {
            Threshold = "35%",
            Turns = 2
        }
    },
    ThreeJaws = {
        Icon = "rbxassetid://128211923442950",
        Name = "Three Jaws",
        Description = "Every third hit you land deals {Bonus:Damage} more damage and leaves the target {@Soaked}.",
        Values = {
            Bonus = "40%"
        },
        Tuning = {
            Bonus = 0.4,
            Every = 3,
            Turns = 2
        }
    },
    Unblinking = {
        Icon = "rbxassetid://114221155743124",
        Name = "Unblinking",
        Description = "Your hits on {@Vulnerable} enemies deal {Bonus:Damage} more damage.",
        Values = {
            Bonus = "25%"
        },
        Tuning = {
            Bonus = 0.25
        }
    },
    SilkVeil = {
        Icon = "rbxassetid://76489602646129",
        Name = "Silk Veil",
        Description = "The first attack made against you each fight misses."
    },
    Plunder = {
        Icon = "rbxassetid://99648624795954",
        Name = "Plunder",
        Description = "Killing an enemy grants {Gold:Value} gold and restores {Heal:Heal} health.",
        Values = {
            Gold = "4-6",
            Heal = 2
        }
    },
    Wickerheart = {
        Icon = "rbxassetid://111137103895521",
        Name = "Wickerheart",
        Description = "The first hit that would bring you down breaks the charm\'s poppet instead and leaves you at 1 health. The poppet mends at your next camp.",
        Values = {}
    },
    HungryRot = {
        Icon = "rbxassetid://80974906582206",
        Name = "Hungry Rot",
        Description = "Your attacks heal you for {Heal:Heal} of the damage they deal.",
        Values = {
            Heal = "10%"
        }
    },
    HollowHunger = {
        Icon = "rbxassetid://80974906582206",
        Name = "Hollow Hunger",
        Description = "Once you\'ve dealt damage equal to your max health in a fight, you receive {Bonus:Heal} more healing for {Turns} turns. It then recharges for {Cooldown} turns.",
        Values = {
            Bonus = "15%",
            Turns = 3,
            Cooldown = 2
        },
        Tuning = {
            Turns = 3,
            Cooldown = 2
        }
    },
    Hoarder = {
        Icon = "",
        Name = "Hoarder",
        Description = "You deal {Per} more damage for every {Gold} gold you carry, up to {Max}.",
        Values = {
            Per = "1%",
            Gold = 20,
            Max = "15%",
            Cap = 15
        }
    },
    Greed = {
        Icon = "",
        Name = "Greed",
        Description = "Enemies drop {Gold} more gold and {Loot} more loot. You can\'t use the party stash.",
        Values = {
            Gold = "50%",
            Loot = "50%",
            GoldAmount = 50,
            LootAmount = 50
        }
    },
    Thorns = {
        Icon = "rbxassetid://88502191412269",
        Name = "Thorns",
        Description = "Attackers take {Damage:Damage} of the damage they deal to you.",
        Values = {
            Damage = "10%",
            Share = 0.1
        }
    },
    Envenom = {
        Icon = "rbxassetid://73173257844028",
        Name = "Envenom",
        Description = "Your Strike leaves {@Poison} on the target for {Turns} turns.",
        Values = {
            Turns = 2
        }
    },
    HardToHit = {
        Icon = "rbxassetid://105003861125003",
        Name = "Hard to Hit",
        Description = "While you have {Stacks} or more {@Momentum}, you have {Dodge} more dodge chance.",
        Values = {
            Stacks = 3,
            Dodge = "5%",
            DodgeAmount = 5
        }
    },
    Leyline = {
        Icon = "rbxassetid://72518711522556",
        Name = "Leyline",
        Description = "The first spell you cast each fight costs no mana."
    },
    SlipAway = {
        Icon = "rbxassetid://82628655761404",
        Name = "Slip Away",
        Description = "After you land a critical hit, you have {Dodge} more dodge chance until your next turn.",
        Values = {
            Dodge = "10%",
            DodgeAmount = 10
        }
    },
    HuntersInstinct = {
        Icon = "rbxassetid://82628655761404",
        Name = "Hunter\'s Instinct",
        Description = "Your first attack each fight is a guaranteed critical hit."
    },
    Bulwark = {
        Icon = "rbxassetid://79373887376815",
        Name = "Bulwark",
        Description = "Blocking an attack restores {Mana:Mana} mana.",
        Values = {
            Mana = 4
        }
    },
    LingeringCuts = {
        Icon = "rbxassetid://123624359894731",
        Name = "Lingering Cuts",
        Description = "{@Bleed} you apply lasts {Turns} turn longer.",
        Values = {
            Turns = 1
        }
    },
    Hoarfrost = {
        Icon = "rbxassetid://84538787944510",
        Name = "Hoarfrost",
        Description = "When an enemy you {@Chilled} becomes {@Frozen}, you gain {Ward} {@Warded}.",
        Values = {
            Ward = 5
        }
    },
    Bonebreaker = {
        Icon = "rbxassetid://80503705452774",
        Name = "Bonebreaker",
        Description = "Haymaker adds {PerStack:Damage} damage for each stack of {@Momentum} instead of 2.",
        Values = {
            PerStack = 3
        }
    },
    Sanctuary = {
        Icon = "rbxassetid://84660393640165",
        Name = "Sanctuary",
        Description = "Healing someone below {Threshold} health also gives them {Ward} {@Warded}.",
        Values = {
            Ward = 4,
            Threshold = "half",
            Ratio = 0.5
        }
    },
    Verdict = {
        Icon = "rbxassetid://121933914774948",
        Name = "Verdict",
        Description = "Your holy damage against {@Condemned} enemies is {Percent} higher.",
        Values = {
            Percent = "20%",
            Bonus = 0.2
        }
    },
    CalledShot = {
        Icon = "rbxassetid://82628655761404",
        Name = "Called Shot",
        Description = "Aimed Shot and Marked for Death add {PerMark:Damage} damage for each {@Marked} spent instead of 4.",
        Values = {
            PerMark = 5
        }
    },
    Tripwire = {
        Icon = "rbxassetid://105916492142453",
        Name = "Tripwire",
        Description = "When your Bear Trap snaps it adds {Marks} {@Marked} instead of 2 and makes you {@Evasive}.",
        Values = {
            Marks = 3
        }
    },
    WardedAffix = {
        Name = "Warded",
        Description = "The first {Hits} hits against this enemy each fight deal {Percent} less damage.",
        Values = {
            Hits = 2,
            Percent = "50%"
        }
    },
    EnragedAffix = {
        Name = "Enraged",
        Description = "Below {Threshold} health, this enemy gains {@Frenzy} for the rest of the fight.",
        Values = {
            Threshold = "50%"
        }
    },
    FollowThrough = {
        Icon = "rbxassetid://126021576504380",
        Name = "Follow Through",
        Description = "After you land a critical hit, your next Strike can\'t be dodged."
    },
    ShoulderTheBlow = {
        Icon = "rbxassetid://114517029036205",
        Name = "Shoulder the Blow",
        Description = "Once a fight, when an ally drops below {Threshold} health, you {@Taunt} every enemy for {Turns} turn.",
        Values = {
            Threshold = "50%",
            Turns = 1
        }
    },
    NoQuarter = {
        Icon = "rbxassetid://117315652242367",
        Name = "No Quarter",
        Description = "When your attack kills an enemy, strike again at once for {Share} of a Strike\'s damage, once per turn. Your blocks stop 15% less damage.",
        Values = {
            Share = "half"
        },
        Tuning = {
            Share = 0.5
        }
    },
    BearTheBrunt = {
        Icon = "rbxassetid://125575764229055",
        Name = "Bear the Brunt",
        Description = "Retribution adds twice the damage you blocked, and its cap rises to {Cap}. Retribution\'s cooldown is 1 turn longer.",
        Values = {
            Cap = 30
        },
        Tuning = {
            Share = 2,
            Cap = 30,
            Cooldown = 1
        }
    },
    OathWall = {
        Icon = "rbxassetid://125575764229055",
        Name = "Oath of the Wall",
        Description = "Enemies that hit you while you\'re Taunting are {@Sundered} for {Turns} turns.",
        Oath = true,
        Values = {
            Turns = 2
        }
    },
    OathBlade = {
        Icon = "rbxassetid://117315652242367",
        Name = "Oath of the Blade",
        Description = "+{Bonus} critical damage against {@Vulnerable} enemies.",
        Oath = true,
        Values = {
            Bonus = "20%"
        },
        Tuning = {
            Bonus = 20
        }
    },
    OathAnvil = {
        Icon = "rbxassetid://109442098120974",
        Name = "Oath of the Anvil",
        Description = "Hits you block while Taunting build {Bonus} more {@Grit}.",
        Oath = true,
        Values = {
            Bonus = "25%"
        },
        Tuning = {
            Bonus = 0.25
        }
    },
    OathSlaughter = {
        Icon = "rbxassetid://126021576504380",
        Name = "Oath of Slaughter",
        Description = "Each kill this fight gives you {Per:Damage} more damage, up to {Max}.",
        Oath = true,
        Values = {
            Per = "5%",
            Max = "15%"
        },
        Tuning = {
            Per = 0.05,
            Max = 0.15
        }
    },
    OathIronWill = {
        Icon = "rbxassetid://136443629172442",
        Name = "Oath of Iron Will",
        Description = "When Warrior\'s Spirit cries out, Defensive Strike is ready again.",
        Oath = true
    },
    OathEnding = {
        Icon = "rbxassetid://112435325293966",
        Name = "Oath of Ending",
        Description = "Retribution\'s second slash always crits enemies below {Threshold} health.",
        Oath = true,
        Values = {
            Threshold = "40%"
        },
        Tuning = {
            Threshold = 0.4
        }
    },
    BloodForBlood = {
        Icon = "rbxassetid://104808856470123",
        Name = "Blood for Blood",
        Description = "While you\'re {@Bloodraged}, your hits deal {Bonus} more to an enemy that hit you since your last turn.",
        Values = {
            Bonus = "15%"
        },
        Tuning = {
            Bonus = 0.15
        }
    },
    BloodLedger = {
        Icon = "rbxassetid://94162210705073",
        Name = "Blood Ledger",
        Description = "Blood Debt builds from every hit you take, not only while {@Bloodraged}. Your Rage armour is halved.",
        Tuning = {
            Armour = 0.5
        }
    },
    OathScars = {
        Icon = "rbxassetid://92769856729096",
        Name = "Oath of Scars",
        Description = "Each hit you take while {@Bloodraged} gives you {Per:Damage} more damage until it ends, up to {Max}.",
        Oath = true,
        Values = {
            Per = "2%",
            Max = "20%"
        },
        Tuning = {
            Per = 0.02,
            Max = 0.2
        }
    },
    LeyTap = {
        Icon = "rbxassetid://73335371751519",
        Name = "Ley Tap",
        Description = "While you\'re {@Overflowing}, your spells deal {Bonus} more damage.",
        Values = {
            Bonus = "10%"
        },
        Tuning = {
            Bonus = 0.1
        }
    },
    RimeMantle = {
        Icon = "rbxassetid://84538787944510",
        Name = "Rime Mantle",
        Description = "Enemies that hit you gain a stack of {@Chilled} (once per enemy each turn). Frost Lance deals {Cut} less damage.",
        Values = {
            Cut = "15%"
        },
        Tuning = {
            Cut = 0.15,
            Stacks = 1
        }
    },
    CheapShot = {
        Icon = "rbxassetid://85477948500229",
        Name = "Cheap Shot",
        Description = "Backstab from {@Stealth} strikes again for {Share} of its damage.",
        Values = {
            Share = "40%"
        },
        Tuning = {
            Share = 0.4
        }
    },
    VanishingAct = {
        Icon = "rbxassetid://107892081144494",
        Name = "Vanishing Act",
        Description = "Backstab from {@Stealth} takes {Cut} turn off Stealth\'s cooldown.",
        Values = {
            Cut = "1"
        },
        Tuning = {
            Cut = 1
        }
    },
    CleanSweep = {
        Icon = "rbxassetid://76740601300493",
        Name = "Clean Sweep",
        Description = "When Thousand Cuts finishes an enemy, your other cooldowns are {Cut} turn shorter.",
        Values = {
            Cut = "1"
        },
        Tuning = {
            Cut = 1
        }
    },
    LastRites = {
        Icon = "rbxassetid://101650881551843",
        Name = "Last Rites",
        Description = "Thousand Cuts deals {Bonus} more damage.",
        Values = {
            Bonus = "25%"
        },
        Tuning = {
            Bonus = 0.25
        }
    },
    DeepVeins = {
        Icon = "rbxassetid://104637474436381",
        Name = "Deep Veins",
        Description = "Your Hemorrhages deal {Bonus} more damage.",
        Values = {
            Bonus = "20%"
        },
        Tuning = {
            Bonus = 0.2
        }
    },
    CoiledStrike = {
        Icon = "rbxassetid://72320382894478",
        Name = "Coiled Strike",
        Description = "Entering {@Stealth} makes you {@Coiled}, and each of your turns that starts in Stealth adds a stack, up to {Max}. Your next attack from Stealth deals {Per} more damage for each stack. Stealth no longer gives you dodge.",
        Values = {
            Max = "3",
            Per = "25%"
        },
        Tuning = {
            Max = 3,
            Per = 0.25
        }
    },
    Floodgate = {
        Icon = "rbxassetid://123624359894731",
        Name = "Floodgate",
        Description = "Each Hemorrhage short of a Major one deals two {@Bleed} ticks instead of one. Your Bleed stacks up to {Cut} lower.",
        Values = {
            Cut = "2"
        },
        Tuning = {
            Cut = 2,
            Ticks = 2
        }
    },
    OathWeepingWound = {
        Icon = "rbxassetid://102064701213418",
        Name = "Oath of the Weeping Wound",
        Description = "Pin Pointed Strikes deals {Per} more for each {@Bleed} stack on the target.",
        Oath = true,
        Values = {
            Per = "5%"
        },
        Tuning = {
            Per = 0.05
        }
    },
    OathQuietStep = {
        Icon = "rbxassetid://107892081144494",
        Name = "Oath of the Quiet Step",
        Description = "Slipping into {@Stealth} takes {Cut} turn off Thousand Cuts\' cooldown.",
        Oath = true,
        Values = {
            Cut = "1"
        },
        Tuning = {
            Cut = 1
        }
    },
    OathCrimsonTally = {
        Icon = "rbxassetid://96613881573622",
        Name = "Oath of the Crimson Tally",
        Description = "The first time each enemy reaches full {@Bleed} in a fight, gain {Charges} Fan of Blades charge.",
        Oath = true,
        Values = {
            Charges = "1"
        },
        Tuning = {
            Charges = 1
        }
    },
    OathHiddenEdge = {
        Icon = "rbxassetid://93410693454027",
        Name = "Oath of the Hidden Edge",
        Description = "Your attacks from {@Stealth} have {Crit} critical chance.",
        Oath = true,
        Values = {
            Crit = "+15%"
        },
        Tuning = {
            Crit = 15
        }
    },
    OathDeluge = {
        Icon = "rbxassetid://91019960282882",
        Name = "Oath of the Deluge",
        Description = "Your {@Bleed} deals {Per} more for each stack on the target.",
        Oath = true,
        Values = {
            Per = "2%"
        },
        Tuning = {
            Per = 0.02
        }
    },
    OathAssassin = {
        Icon = "rbxassetid://76740601300493",
        Name = "Oath of the Assassin",
        Description = "Thousand Cuts started from {@Stealth} deals {Bonus} more with every cut.",
        Oath = true,
        Values = {
            Bonus = "20%"
        },
        Tuning = {
            Bonus = 0.2
        }
    },
    SureFooting = {
        Icon = "rbxassetid://111611633092709",
        Name = "Sure Footing",
        Description = "Each Riposte counter gives you {Mist} {@Mist}.",
        Values = {
            Mist = "8"
        },
        Tuning = {
            Mist = 8
        }
    },
    MeasuredThrust = {
        Icon = "rbxassetid://104670292436198",
        Name = "Measured Thrust",
        Description = "Lunge deals {Per} more for each Riposte counter you have left.",
        Values = {
            Per = "10%"
        },
        Tuning = {
            Per = 0.1
        }
    },
    PressTheAttack = {
        Icon = "rbxassetid://104670292436198",
        Name = "Press the Attack",
        Description = "After a Riposte counter, your next Lunge or Flicker deals {Bonus} more.",
        Values = {
            Bonus = "25%"
        },
        Tuning = {
            Bonus = 0.25
        }
    },
    FinalBow = {
        Icon = "rbxassetid://76934332132277",
        Name = "Final Bow",
        Description = "When Pale Requiem finishes an enemy, its cooldown is ready again."
    },
    FogLantern = {
        Icon = "rbxassetid://119665635080449",
        Name = "Fog Lantern",
        Description = "At the start of your turn, gain {Mist} {@Mist} for each ally below half health.",
        Values = {
            Mist = "5"
        },
        Tuning = {
            Mist = 5,
            Threshold = 0.5
        }
    },
    LostInTheFog = {
        Icon = "rbxassetid://76934332132277",
        Name = "Lost in the Fog",
        Description = "{@Haunted} enemies miss {Per} more often for each Mist tier the field has reached.",
        Values = {
            Per = "2.5%"
        },
        Tuning = {
            Per = 2.5
        }
    },
    PallidWard = {
        Icon = "rbxassetid://119665635080449",
        Name = "Pallid Ward",
        Description = "When {@Enshrouded} ends, you are {@Warded} for {Ward} of your max health.",
        Values = {
            Ward = "10%"
        },
        Tuning = {
            Ward = 0.1,
            Length = 2
        }
    },
    ShepherdOfMist = {
        Icon = "rbxassetid://111611633092709",
        Name = "Shepherd of Mist",
        Description = "The {@Mist}\'s damage bonus is always as strong as when you fight alone. Lunge, Flicker and Pale Requiem deal {Cut} less.",
        Values = {
            Cut = "15%"
        },
        Tuning = {
            Cut = 0.15
        }
    },
    OathHearthFog = {
        Icon = "rbxassetid://119665635080449",
        Name = "Oath of the Hearth Fog",
        Description = "At the start of your turn, while the field is at Thick Fog or higher, every ally heals {Heal} of their max health.",
        Oath = true,
        Values = {
            Heal = "3%"
        },
        Tuning = {
            Heal = 0.03
        }
    },
    OathSalle = {
        Icon = "rbxassetid://104670292436198",
        Name = "Oath of the Salle",
        Description = "{CritDamage} critical damage while you hold Riposte\'s stance.",
        Oath = true,
        Values = {
            CritDamage = "+20%"
        },
        Tuning = {
            CritDamage = 20
        }
    },
    OathRisingReply = {
        Icon = "rbxassetid://104670292436198",
        Name = "Oath of the Rising Reply",
        Description = "Each Riposte counter in a stance deals {Step} more than the one before it.",
        Oath = true,
        Values = {
            Step = "25%"
        },
        Tuning = {
            Step = 0.25
        }
    },
    OathWhiteWall = {
        Icon = "rbxassetid://111611633092709",
        Name = "Oath of the White Wall",
        Description = "The first time each fight the field reaches Whiteout, every ally is cleansed of one harmful effect.",
        Oath = true
    },
    SteadyGaze = {
        Icon = "rbxassetid://89571913545613",
        Name = "Steady Gaze",
        Description = "Steady Aim also gives {Bonus} more critical damage.",
        Values = {
            Bonus = "15%"
        },
        Tuning = {
            Bonus = 15
        }
    },
    HeldBreath = {
        Icon = "rbxassetid://83708520557147",
        Name = "Held Breath",
        Description = "After you Focus, your next Aimed Shot or Marked for Death gets {Bonus} crit chance on top of your usual chance.",
        Values = {
            Bonus = "+15%"
        },
        Tuning = {
            Bonus = 15
        }
    },
    Featherstep = {
        Icon = "rbxassetid://96066288665505",
        Name = "Featherstep",
        Description = "Once a round, an attack you dodge takes {Cut} turn off Fall Back\'s cooldown.",
        Values = {
            Cut = "1"
        },
        Tuning = {
            Cut = 1
        }
    },
    SingleQuarry = {
        Icon = "rbxassetid://78920745343683",
        Name = "Single Quarry",
        Description = "Your shots deal {Bonus} more to the enemy you shot on your last turn and {Cut} less to every other enemy.",
        Values = {
            Bonus = "15%",
            Cut = "15%"
        },
        Tuning = {
            Bonus = 0.15,
            Cut = 0.15
        }
    },
    Kite = {
        Icon = "rbxassetid://105916492142453",
        Name = "Kite",
        Description = "While you\'re {@Evasive}, your attacks deal {Bonus} more. While you\'re not, you take {Taken} more damage.",
        Values = {
            Bonus = "20%",
            Taken = "15%"
        },
        Tuning = {
            Bonus = 0.2,
            Taken = 0.15
        }
    },
    OathBead = {
        Icon = "rbxassetid://82628655761404",
        Name = "Oath of the Bead",
        Description = "Aimed Shot gets {Bonus} crit chance on top of your usual chance against an enemy with full {@Marked}.",
        Oath = true,
        Values = {
            Bonus = "+10%"
        },
        Tuning = {
            Bonus = 10
        }
    },
    OathTalon = {
        Icon = "rbxassetid://107350127502461",
        Name = "Oath of the Talon",
        Description = "Your shots get {Per} more critical damage for each {@Marked} on the target.",
        Oath = true,
        Values = {
            Per = "4%"
        },
        Tuning = {
            Per = 4
        }
    },
    SlickHands = {
        Icon = "rbxassetid://80523764194900",
        Name = "Slick Hands",
        Description = "Every reload restores {Mana:Mana} mana.",
        Values = {
            Mana = 5
        },
        Tuning = {
            Mana = 5
        }
    },
    ItchyFinger = {
        Icon = "rbxassetid://112228419645365",
        Name = "Itchy Finger",
        Description = "Your first skill after a reload gets {Bonus} crit chance on top of your usual chance.",
        Values = {
            Bonus = "+15%"
        },
        Tuning = {
            Bonus = 15
        }
    },
    SecondBarrel = {
        Icon = "rbxassetid://125270658495755",
        Name = "Second Barrel",
        Description = "If Twin Shot\'s first shot crits, its second shot deals {Bonus} more.",
        Values = {
            Bonus = "25%"
        },
        Tuning = {
            Bonus = 0.25
        }
    },
    ColdIron = {
        Icon = "rbxassetid://97837198655803",
        Name = "Cold Iron",
        Description = "Your physical damage is {Phys} higher and your magic damage {Magic} lower.",
        Values = {
            Phys = "15%",
            Magic = "25%"
        }
    },
    Stormborn = {
        Icon = "rbxassetid://102217004156674",
        Name = "Stormborn",
        Description = "Your magic damage is {Magic} higher and your physical damage {Phys} lower.",
        Values = {
            Magic = "15%",
            Phys = "25%"
        }
    },
    OathIronSights = {
        Icon = "rbxassetid://99547099102888",
        Name = "Oath of the Iron Sights",
        Description = "At {Need} or more {@Discharge}, Twin Shot and Fan the Hammer get {Bonus} crit chance on top of your usual chance.",
        Oath = true,
        Values = {
            Need = "3",
            Bonus = "+10%"
        },
        Tuning = {
            Need = 3,
            Bonus = 10
        }
    },
    OathStormKing = {
        Icon = "rbxassetid://95262405816021",
        Name = "Oath of the Storm King",
        Description = "Your storm lightning can crit.",
        Oath = true
    },
    BrawlSetUp = {
        Icon = "rbxassetid://114669675637791",
        Name = "Set Up",
        Description = "When a Jab lands, your next Haymaker or Uppercut on that enemy deals {Bonus:Damage} more.",
        Values = {
            Bonus = "15%"
        },
        Tuning = {
            Bonus = 0.15
        }
    },
    BrawlPressure = {
        Icon = "rbxassetid://80503705452774",
        Name = "Pressure",
        Description = "While you hold {Stacks} or more {@Momentum}, Jab can\'t be dodged.",
        Values = {
            Stacks = 3
        },
        Tuning = {
            Stacks = 3
        }
    },
    BrawlWreckingBall = {
        Icon = "rbxassetid://90557181186363",
        Name = "Wrecking Ball",
        Description = "A Haymaker that spends {Spent} or more {@Momentum} leaves the target {@Sundered} for {Length} turns.",
        Values = {
            Spent = 5,
            Length = 2
        },
        Tuning = {
            Spent = 5,
            Length = 2
        }
    },
    BrawlGroundswell = {
        Icon = "rbxassetid://81045870235918",
        Name = "Groundswell",
        Description = "Ground Pound deals {Per:Damage} more for each enemy it hits, up to {Max}.",
        Values = {
            Per = "8%",
            Max = "32%"
        },
        Tuning = {
            Per = 0.08,
            Max = 0.32
        }
    },
    OathCutman = {
        Icon = "rbxassetid://122252099384663",
        Name = "Oath of the Cutman",
        Description = "When Slip Counter\'s counter lands, you heal {Heal} of your max health.",
        Oath = true,
        Values = {
            Heal = "4%"
        },
        Tuning = {
            Heal = 0.04
        }
    },
    OathHaymaker = {
        Icon = "rbxassetid://80503705452774",
        Name = "Oath of the Haymaker",
        Description = "A Haymaker that spends {Spent} or more {@Momentum} gets +{Crit} critical chance.",
        Oath = true,
        Values = {
            Spent = 5,
            Crit = "20%"
        },
        Tuning = {
            Spent = 5,
            Crit = 20
        }
    },
    OathLongCount = {
        Icon = "rbxassetid://76678665860970",
        Name = "Oath of the Long Count",
        Description = "Once per fight, when a hit drops you below {Below} of your health, you become {@Limitless} through your next turn.",
        Oath = true,
        Values = {
            Below = "25%"
        },
        Tuning = {
            Below = 0.25,
            Turns = 1
        }
    },
    OathBarrage = {
        Icon = "rbxassetid://80503705452774",
        Name = "Oath of the Barrage",
        Description = "While you hold {Stacks} or more {@Momentum}, Jab gets +{Crit} critical chance.",
        Oath = true,
        Values = {
            Stacks = 4,
            Crit = "10%"
        },
        Tuning = {
            Stacks = 4,
            Crit = 10
        }
    },
    OathUnbowed = {
        Icon = "rbxassetid://81639569331081",
        Name = "Oath of the Unbowed",
        Description = "While you\'re {@Limitless}, Slip Counter\'s counter strikes twice.",
        Oath = true,
        Values = {}
    },
    OathMainEvent = {
        Icon = "rbxassetid://97394056555517",
        Name = "Oath of the Main Event",
        Description = "Uppercut on a {@Dazed} target builds {Stacks} more {@Momentum}.",
        Oath = true,
        Values = {
            Stacks = 2
        },
        Tuning = {
            Stacks = 2
        }
    },
    DevourFlare = {
        Icon = "rbxassetid://122919094058095",
        Name = "Flare",
        Description = "In {@Hexflame}, your critical hits add {Stacks} {@Witchburn}.",
        Values = {
            Stacks = 1
        },
        Tuning = {
            Stacks = 1
        }
    },
    FeverPitch = {
        Icon = "rbxassetid://98160641366179",
        Name = "Fever Pitch",
        Description = "In {@Hexflame}, gain {Mana} mana at the start of your turn.",
        Values = {
            Mana = 5
        },
        Tuning = {
            Mana = 5
        }
    },
    CoolingAsh = {
        Icon = "rbxassetid://122269217655748",
        Name = "Cooling Ash",
        Description = "When {@Hexflame} ends, you heal {Heal} of your max health.",
        Values = {
            Heal = "10%"
        },
        Tuning = {
            Heal = 0.1
        }
    },
    Immolation = {
        Icon = "rbxassetid://98778374856907",
        Name = "Immolation",
        Description = "In {@Hexflame}, your self-burn climbs by {Climb} each turn, and {@Witchburn} you put on enemies adds {Bonus} more stacks instead of 1.",
        Values = {
            Climb = 2,
            Bonus = 2
        },
        Tuning = {
            Climb = 2,
            Bonus = 2
        }
    },
    Witchhide = {
        Icon = "rbxassetid://126734270130849",
        Name = "Witchhide",
        Description = "Enemies that hit you catch {Stacks} {@Witchburn}. Hits from enemies that aren\'t burning deal {Taken} more to you.",
        Values = {
            Stacks = 1,
            Taken = "10%"
        },
        Tuning = {
            Stacks = 1,
            Taken = 0.1
        }
    },
    OathCoal = {
        Icon = "rbxassetid://91139531619627",
        Name = "Oath of the Coal",
        Description = "When Devour the Flame draws {Need} or more {@Witchburn}, your longest cooldown other than Hexflame is {Cut} turn shorter.",
        Oath = true,
        Values = {
            Need = 8,
            Cut = 1
        },
        Tuning = {
            Need = 8,
            Cut = 1
        }
    },
    OathSpark = {
        Icon = "rbxassetid://103653553440573",
        Name = "Oath of the Spark",
        Description = "Hex Jab gets +{Crit} critical chance against enemies with {Stacks} or more {@Witchburn}.",
        Oath = true,
        Values = {
            Crit = "15%",
            Stacks = 3
        },
        Tuning = {
            Crit = 15,
            Stacks = 3
        }
    },
    OathCinderWall = {
        Icon = "rbxassetid://126734270130849",
        Name = "Oath of the Cinder Wall",
        Description = "In {@Hexflame}, enemy hits deal {Cut} less damage to you.",
        Oath = true,
        Values = {
            Cut = "10%"
        },
        Tuning = {
            Cut = 0.1
        }
    },
    OathBlaze = {
        Icon = "rbxassetid://108148609197687",
        Name = "Oath of the Blaze",
        Description = "Each enemy that dies with your {@Witchburn} on it gives you {Per:Damage} more damage for the rest of the fight, up to {Max}.",
        Oath = true,
        Values = {
            Per = "4%",
            Max = "20%"
        },
        Tuning = {
            Per = 0.04,
            Max = 0.2
        }
    },
    OathUndyingHearth = {
        Icon = "rbxassetid://98160641366179",
        Name = "Oath of the Undying Hearth",
        Description = "When Ember Hunger saves you, it also wards you for {Ward} of your max health.",
        Oath = true,
        Values = {
            Ward = "15%"
        },
        Tuning = {
            Ward = 0.15
        }
    },
    OathBlackFlame = {
        Icon = "rbxassetid://122919094058095",
        Name = "Oath of the Black Flame",
        Description = "Your {@Witchburn} deals {Bonus} more to enemies at their {@Witchburn} cap.",
        Oath = true,
        Values = {
            Bonus = "20%"
        },
        Tuning = {
            Bonus = 0.2
        }
    },
    Absolution = {
        Icon = "rbxassetid://86067863306479",
        Name = "Absolution",
        Description = "When an enemy you {@Condemned} dies, you regain {Mana:Mana} mana.",
        Values = {
            Mana = 15
        },
        Tuning = {
            Mana = 15
        }
    },
    WrathfulLight = {
        Icon = "rbxassetid://133653553328538",
        Name = "Wrathful Light",
        Description = "In {@AspectWrath}, your holy damage is {Bonus:Damage} stronger. In {@AspectWrath}, your heals are {HealCut} weaker.",
        Values = {
            Bonus = "20%",
            HealCut = "30%"
        },
        Tuning = {
            Bonus = 0.2,
            HealCut = 0.3
        }
    },
    Pyrebrand = {
        Icon = "rbxassetid://134622693730216",
        Name = "Pyrebrand",
        Description = "When an enemy burning with your {@HolyFlame} dies, the flame leaps to another enemy.",
        Values = {}
    },
    LivingShield = {
        Icon = "rbxassetid://107531532559852",
        Name = "Living Shield",
        Description = "Turning to {@AspectAegis} makes you {@Taunting}. While {@Taunting}, each hit you take heals the most wounded other ally for {Share} of its damage. You deal {Cut} less damage in {@AspectAegis}.",
        Values = {
            Share = "10%",
            Cut = "15%"
        },
        Tuning = {
            Share = 0.1,
            Cut = 0.15
        }
    },
    HolyWrath = {
        Icon = "rbxassetid://96223135476309",
        Name = "Holy Wrath",
        Description = "In {@AspectZeal}, your attacks get +{Crit} critical chance. In {@AspectZeal}, you take {Taken} more damage.",
        Values = {
            Crit = "15%",
            Taken = "10%"
        },
        Tuning = {
            Crit = 15,
            Taken = 0.1
        }
    },
    GraveHunger = {
        Icon = "rbxassetid://81116226213069",
        Name = "Grave Hunger",
        Description = "Each enemy your dead kill gives them {Per:Damage} more damage for the rest of the fight, up to {Max}.",
        Values = {
            Per = "5%",
            Max = "15%"
        },
        Tuning = {
            Per = 0.05,
            Max = 0.15
        }
    },
    VolleyOfTheDead = {
        Icon = "rbxassetid://130102132813595",
        Name = "Volley of the Dead",
        Description = "Empowered, each of your Marksman\'s three Soulshot arrows that lands adds a {@SoulChain}.",
        Values = {}
    },
    FallenVeil = {
        Icon = "rbxassetid://102592977149433",
        Name = "Fallen Veil",
        Description = "When your Knight or Marksman falls, you and every ally become {@Evasive}.",
        Values = {}
    },
    ShepherdOfSouls = {
        Icon = "rbxassetid://98367118531939",
        Name = "Shepherd of Souls",
        Description = "Heals you receive restore {@SoulForce} at full value instead of a third. Your dead deal {Cut} less damage.",
        Values = {
            Cut = "15%"
        }
    },
    VowWoundedFury = {
        Name = "Wounded Fury",
        Description = "Below {Threshold} health, this beast gains {@Frenzy} for {Percent} more damage for the rest of the fight.",
        Values = {
            Threshold = "50%",
            Percent = "25%"
        }
    },
    VowCourtGuard = {
        Name = "On Guard",
        Description = "The first hit this elite takes each fight deals {Percent} less damage.",
        Values = {
            Percent = "50%"
        }
    },
    VowEliteBodyguard = {
        Name = "Bodyguard",
        Description = "Once a fight, below {Threshold} health, this elite calls a bodyguard on its next turn.",
        Values = {
            Threshold = "50%"
        }
    },
    VampiricAffix = {
        Name = "Vampiric",
        Description = "This enemy heals for {Heal:Heal} of the damage it deals.",
        Values = {
            Heal = "35%"
        }
    },
    ThornedAffix = {
        Name = "Thorned",
        Description = "Attackers take {Damage:Damage} of the damage they deal to this enemy, at most {Cap} of their max health per hit.",
        Values = {
            Damage = "20%",
            Cap = "33%"
        },
        Tuning = {
            Ratio = 0.2,
            Cap = 0.33
        }
    },
    VengefulAffix = {
        Name = "Vengeful",
        Description = "When it dies, its killer is {@Avenged}: the next enemy hit on them deals {Damage:Damage} more.",
        Values = {
            Damage = "50%"
        }
    },
    BondedAffix = {
        Name = "Bonded",
        Description = "Chained to another enemy. Half of every hit on either goes to the other. The chain breaks when one falls.",
        Values = {},
        Tuning = {
            SharePercent = 50
        }
    },
    ShroudedAffix = {
        Name = "Shrouded",
        Description = "Can\'t be picked as a target while another enemy stands. Area hits still reach it.",
        Values = {}
    },
    DevouringAffix = {
        Name = "Devouring",
        Description = "When another enemy falls, it eats the body: heals {Heal:Heal} of its health and deals {Damage:Damage} more damage for the rest of the fight. Stacks.",
        Values = {
            Heal = "20%",
            Damage = "10%"
        },
        Tuning = {
            HealPercent = 20,
            DamagePercent = 10,
            EatBeat = 0.45
        }
    },
    TithingAffix = {
        Name = "Tithing",
        Description = "Its first hit each turn takes a tithe: one of your buffs, or {Mana} mana. Kill it and every tithe comes back.",
        Values = {
            Mana = 6
        }
    },
    DefiantAffix = {
        Name = "Defiant",
        Description = "The more hurt it is, the harder it hits: up to {Damage:Damage} more damage, reached at {Below} health and below.",
        Values = {
            Damage = "50%",
            Below = "30%"
        },
        Tuning = {
            MaxPercent = 50,
            CapAt = 0.3
        }
    },
    AdaptiveAffix = {
        Name = "Adaptive",
        Description = "Each hit it takes makes it {Step} more resistant to that damage type, up to {Max}. A hit of another type switches it over and starts again at {Step}.",
        Values = {
            Step = "10%",
            Max = "30%"
        },
        Tuning = {
            StepPercent = 10,
            MaxPercent = 30
        }
    },
    TollingAffix = {
        Name = "Tolling",
        Description = "Every {Every} rounds it tolls and every hero is {@Soaked}, unless someone hit it that round.",
        Values = {
            Every = 3,
            Turns = 2
        }
    },
    DeathlessAffix = {
        Name = "Deathless",
        Description = "The first hit that would kill it leaves it at 1 health instead.",
        Values = {}
    },
    TaxingAffix = {
        Name = "Taxing",
        Description = "While it stands, it takes {Heal:Heal} of all healing your party receives and heals itself with it.",
        Values = {
            Heal = "30%"
        },
        Tuning = {
            Percent = 30
        }
    },
    Rage = {
        Icon = "rbxassetid://94162210705073",
        Name = "Rage",
        Description = "Build {@Rage} from health lost ({PerPercent} per 1%, half when solo) and hits landed ({PerHit}), up to {Cap}. Every 10 Rage you hold cuts the damage you take by {Armour}.",
        Values = {
            PerPercent = 1,
            PerHit = 5,
            Cap = 100,
            Armour = "0.75%"
        },
        Tuning = {
            PerPercent = 1,
            SoloHealthShare = 0.5,
            PerHit = 5,
            PerBlock = 5,
            PerKill = 10,
            Cap = 100,
            ThreatPer = 1.5,
            ArmourPer = 0.75,
            ArmourStep = 10,
            DebtShare = 30,
            DebtTurns = 2,
            PayShare = 25
        }
    },
    WolfsHunger = {
        Icon = "rbxassetid://138866885159535",
        Name = "Wolf\'s Hunger",
        Description = "Start each fight with {Rage} {@Rage}.",
        Values = {
            Rage = 10
        },
        Tuning = {
            Rage = 10
        }
    },
    RedTithe = {
        Icon = "rbxassetid://92769856729096",
        Name = "Red Tithe",
        Description = "While {@Bloodraged}, your Lifesteal is {Lifesteal} higher.",
        Values = {
            Lifesteal = "8%"
        },
        Tuning = {
            Lifesteal = 8
        }
    },
    Seething = {
        Icon = "rbxassetid://140418865034820",
        Name = "Seething",
        Description = "Hits you land build {Rage} more {@Rage}.",
        Values = {
            Rage = 2
        },
        Tuning = {
            Rage = 2
        }
    },
    Gorge = {
        Icon = "rbxassetid://70962892290915",
        Name = "Gorge",
        Description = "Finishing an enemy builds {Rage} more {@Rage}.",
        Values = {
            Rage = 8
        },
        Tuning = {
            Rage = 8
        }
    },
    BankedCoals = {
        Icon = "rbxassetid://108141037616886",
        Name = "Banked Coals",
        Description = "Keep {Carry} of your {@Rage} between fights.",
        Values = {
            Carry = "25%"
        },
        Tuning = {
            Carry = 25
        }
    },
    BoilingOver = {
        Icon = "rbxassetid://108141037616886",
        Name = "Boiling Over",
        Description = "{@Rage} you\'d gain past full heals you instead: {Heal:Heal} health for every {Step} Rage, up to {Max} of your max health at a time.",
        Values = {
            Heal = 1,
            Step = 10,
            Max = "4%"
        },
        Tuning = {
            HealPer = 1,
            Step = 10,
            MaxPercent = 0.04
        }
    },
    PainEngine = {
        Icon = "rbxassetid://140418865034820",
        Name = "Pain Engine",
        Description = "{@Rage} from health you lose is {Bonus} higher, and below half health your Rage armour doubles.",
        Values = {
            Bonus = "50%"
        },
        Tuning = {
            Bonus = 0.5,
            Below = 0.5,
            Armour = 2
        }
    },
    FeedTheFire = {
        Icon = "rbxassetid://70962892290915",
        Name = "Feed the Fire",
        Description = "Finishing an enemy gives {Rage} {@Rage}, and an active {@Bloodraged} lasts {Turns} more turn.",
        Values = {
            Rage = 25,
            Turns = 1
        },
        Tuning = {
            Rage = 25,
            ExtraTurns = 1
        }
    },
    DeathWish = {
        Icon = "rbxassetid://126259253739638",
        Name = "Death Wish",
        Description = "While {@Bloodraged}, your attacks can\'t be dodged.",
        Values = {}
    },
    Unquenchable = {
        Icon = "rbxassetid://138866885159535",
        Name = "Unquenchable",
        Description = "{@Rage} builds up to {Cap} instead of 100.",
        Values = {
            Cap = 150
        },
        Tuning = {
            Cap = 150
        }
    },
    RedHarvest = {
        Icon = "rbxassetid://92769856729096",
        Name = "Red Harvest",
        Description = "Each enemy you finish gives you {Bonus:Damage} more damage for the rest of the fight, up to {Max}.",
        Oath = true,
        Values = {
            Bonus = "10%",
            Max = "30%"
        },
        Tuning = {
            PerKill = 0.1,
            MaxStacks = 3
        }
    },
    UndyingFury = {
        Icon = "rbxassetid://104808856470123",
        Name = "Undying Fury",
        Description = "While you\'re below half health and {@Bloodraged}, {Share} of each hit you take becomes Blood Debt instead of 30%.",
        Oath = true,
        Values = {
            Share = "45%"
        },
        Tuning = {
            Threshold = 0.5,
            DebtShare = 45
        }
    },
    PaleHide = {
        Name = "Pale Hide",
        Description = "Takes {Percent} less damage unless she\'s {@Marked}. She can\'t be killed: bring her low enough and she yields.",
        Values = {
            Percent = "25%"
        },
        Tuning = {
            Cut = 0.25
        }
    },
    Witchburn = {
        Icon = "rbxassetid://122919094058095",
        Name = "Witchburn",
        Description = "Your fist moves brand enemies with {@Witchburn}. Devour the Flame turns every stack back into healing.",
        Values = {}
    },
    EmberHunger = {
        Icon = "rbxassetid://98160641366179",
        Name = "Ember Hunger",
        Description = "Once per fight, a hit that would kill you first feeds you on every {@Witchburn} stack in the fight, healing as Devour the Flame does, before the hit lands. Enemies keep their Witchburn; your own Hexflame burn goes out.",
        Values = {
            Uses = 1
        }
    },
    SharedPyre = {
        Icon = "rbxassetid://100898643433819",
        Name = "Shared Pyre",
        Description = "Devour the Flame also heals each ally beside you for {Share} of what it healed you.",
        Values = {
            Share = "50%"
        },
        Tuning = {
            Share = 0.5
        }
    },
    HungryFlame = {
        Icon = "rbxassetid://114544833110497",
        Name = "Hungry Flame",
        Description = "Devour the Flame also burns each enemy for {PerStack} damage for every stack drawn from it, {Lit} in {@Hexflame}. It grows with your damage.",
        Values = {
            PerStack = 1,
            Lit = 2
        }
    },
    Smoulder = {
        Icon = "rbxassetid://103653553440573",
        Name = "Smoulder",
        Description = "{@Witchburn} you put on enemies lasts {Turns} turn longer.",
        Values = {
            Turns = 1
        }
    },
    AshenHide = {
        Icon = "rbxassetid://122269217655748",
        Name = "Ashen Hide",
        Description = "{@Kindled} cuts the damage you take by {Percent} instead of 15%.",
        Values = {
            Percent = "25%"
        },
        Tuning = {
            Cut = 25
        }
    },
    LiveCoals = {
        Icon = "rbxassetid://91139531619627",
        Name = "Live Coals",
        Description = "Devour the Flame leaves {Stacks} {@Witchburn} on each enemy it draws from.",
        Values = {
            Stacks = 1
        }
    },
    Pyrewarden = {
        Icon = "rbxassetid://98778374856907",
        Name = "Pyrewarden",
        Description = "In {@Hexflame}, your self-burn stops climbing at {Cap} stacks.",
        Values = {
            Cap = 3
        }
    },
    Cinderskin = {
        Icon = "rbxassetid://126734270130849",
        Name = "Cinderskin",
        Description = "You take {Per} less damage for each enemy with {@Witchburn}, up to {Max}.",
        Oath = true,
        Values = {
            Per = "3%",
            Max = "12%"
        },
        Tuning = {
            Per = 0.03,
            Max = 0.12
        }
    },
    PyreHeart = {
        Icon = "rbxassetid://108148609197687",
        Name = "Pyre Heart",
        Description = "When an enemy dies with your {@Witchburn} on it, you heal {Heal:Heal} for each stack.",
        Oath = true,
        Values = {
            Heal = 1
        }
    }
};

for _, v in WildsData.Items do
    local v2 = v.Kind == "Heirloom" and v.Id or v.Passive;

    if v2 and not u1[v2] then
        u1[v2] = {
            Icon = WildsData.Icon(v),
            Name = v.Name,
            Description = v.Boon .. (v.Cost and ("\n<font color=\"#ff8a7a\">" .. v.Cost .. "</font>" or "") or ""),
            Values = {},
            Heirloom = v.Kind == "Heirloom" and true or nil
        };
    end;
end;

local OathData = script.Parent:FindFirstChild("OathData");

for _, v in (OathData and require(OathData) or {
    List = {}
}).List do
    local v3 = {};

    if v.Intro then
        table.insert(v3, v.Intro);
    end;

    if v.Toll then
        table.insert(v3, "Toll: " .. v.Toll);
    end;

    if v.Line then
        table.insert(v3, "Line: " .. v.Line);
    end;

    table.insert(v3, v.Boon);
    u1[v.Id] = {
        ShrineOath = true,
        Icon = v.Icon or "",
        Name = v.Name,
        Description = table.concat(v3, "\n") .. "\n<font color=\"#ff8a7a\">" .. (v.Line and "Break: " or "") .. v.Price .. "</font>",
        Values = {}
    };
end;

local CampData = script.Parent:FindFirstChild("CampData");
local v4 = CampData and require(CampData) or {
    Trophies = {}
};

for _, v in v4.Trophies or {} do
    u1[v.Passive] = {
        Trophy = true,
        Icon = v.Icon or "",
        Name = v.Name,
        Description = v4.TrophyText and v4.TrophyText(v.Id) or v.Text,
        Values = {}
    };
end;

local DreadRelicData = script.Parent:FindFirstChild("DreadRelicData");
local v5 = DreadRelicData and require(DreadRelicData) or {
    Order = {},
    Relics = {}
};

for _, v in v5.Order do
    local v6 = v5.Relics[v];
    u1["DreadRelic" .. v] = {
        DreadRelic = true,
        Icon = v6.Icon or "",
        Name = v6.Name,
        Description = v5.Describe(v),
        Values = {}
    };
end;

local BoonData = script.Parent:FindFirstChild("BoonData");
local v7 = BoonData and require(BoonData) or {
    List = {}
};

for _, v in v7.List do
    if v.Passive then
        u1[v.Passive] = {
            Boon = true,
            Icon = v.Icon or "",
            Name = v.Name,
            Description = v7.Tooltip(v.Id, 1),
            Values = {}
        };
    end;
end;

u1.Dreadforged = {
    Icon = "rbxassetid://96622136828447",
    Name = "Dreadforged",
    Description = "Your Dreadforged gear answers the vows you swore.",
    Values = {}
};
u1.SigGrizzleFang = {
    Name = "Blood Frenzy",
    Description = "The first time each fight you drop below 35% health, gain {@Frenzy} for 2 turns. While {@Frenzy}, your hits heal you for 10% of the damage they deal.",
    Values = {}
};
u1.SigAlphafang = {
    Name = "Moonfang",
    Description = "Your hits on an enemy below half health, or one an ally hit since your last turn, deal 12% more, or 20% at night.",
    Values = {}
};
u1.SigHighwaymanCape = {
    Icon = "rbxassetid://91493201756328",
    Name = "Rags of the Fallen",
    Description = "Each enemy that falls this fight gives you 4% more damage, up to 3 times.",
    Values = {}
};
u1.SigHighwaymanHat = {
    Icon = "rbxassetid://87105449560044",
    Name = "Cold Stare",
    Description = "Each round you go without being hit gives you 4% more critical chance, up to 3 times. Any hit on you resets it.",
    Values = {}
};
u1.WpnHighwaymanScimitar = {
    Icon = "rbxassetid://112159524975877",
    Name = "Twin Cut",
    Description = "Your Riposte counters cut twice. The second cut deals 25% of the first.",
    Values = {}
};
u1.SigHoardChain = {
    Icon = "rbxassetid://91625489191833",
    Name = "Hoard",
    Description = "Your first hit on each enemy steals one of its buffs, or 4 gold if it has none. Each theft gives you 3% more damage this fight, up to 12%.",
    Values = {}
};
u1.WpnCrownthiefTalon = {
    Icon = "rbxassetid://106119725459845",
    Name = "Gilded Cut",
    Description = "Each critical hit gives you 4% more damage this fight, up to 4 times.",
    Values = {}
};
u1.WpnSorrelPsalter = {
    Icon = "rbxassetid://110011380837138",
    Name = "Elowen\'s Mercy",
    Description = "Your heals on anyone below half health also cleanse one of their debuffs.",
    Values = {}
};
u1.SigWarbossBanner = {
    Name = "Hold the Standard",
    Description = "The first time you drop below half health in a fight, all allies gain 10% block chance for 2 turns.",
    Values = {}
};
u1.SigWarbossHelm = {
    Name = "Thick Skull",
    Description = "The first hit you take each fight deals 50% less damage.",
    Values = {}
};
u1.WpnWarbossKnuckles = {
    Name = "Stampede",
    Description = "Your first attack each fight is a sure critical hit and leaves the target {@Dazed} for 1 turn.",
    Values = {}
};
u1.WpnWarbossKnucklesBurning = {
    Name = "Burning Stampede",
    Description = "Your first attack each fight is a sure critical hit and leaves the target {@Dazed} for 1 turn. Your hits have a 25% chance to set the target {@Burning} for 2 turns.",
    Values = {}
};
u1.WpnStandardPole = {
    Name = "Rally to Me",
    Description = "The first time each fight you or an ally drop below half health, you and that hero gain {@HeldStandard} (+10% block) for 2 turns.",
    Values = {}
};
u1.WpnGobStaff = {
    Name = "Don\'t Know What It Does",
    Description = "Your first attack each fight gets a random bonus: 50% more damage, its mana back, or the target set {@Burning} for 2 turns.",
    Values = {}
};
u1.WpnHogCaller = {
    Name = "Sound the Horn",
    Description = "Your first hit each fight leaves every hero {@Rallied}, dealing 10% more damage for 2 turns.",
    Values = {}
};
u1.GearWarHorn = {
    Name = "Charge!",
    Description = "You start each fight {@Evasive} until your first turn.",
    Values = {}
};
u1.GearStirrups = {
    Name = "Dug In",
    Description = "You can\'t be {@Staggered}.",
    Values = {}
};
u1.GearReinRing = {
    Name = "Ride-By",
    Description = "Your first hit each fight also hits the enemy beside the target for 40% of its damage.",
    Values = {}
};
u1.WarbossRations = {
    Name = "Snack Break",
    Description = "Once per fight, eat a snack: heal 10% of your max health and your next hit deals 20% more. Doesn\'t use your turn.",
    Values = {}
};
u1.SigSilkShroud = {
    Name = "Silk Veil",
    Description = "The first enemy to hit you each fight is {@Webbed} for 1 turn.",
    Values = {}
};
u1.SigTollStone = {
    Name = "The Toll",
    Description = "The first enemy to hit you each fight owes the toll. Your next hit on it deals 30% more and takes 15 gold.",
    Values = {}
};
u1.SigPlunder = {
    Name = "Plunder",
    Description = "Killing an enemy grants 4-6 gold, restores 5% of your max health and clears one debuff.",
    Values = {}
};
u1.SigBearsarkTorc = {
    Name = "Bearsark",
    Description = "When a single hit takes 20% or more of your max health, the attacker is {@Dazed} for 1 turn. Once per turn.",
    Values = {}
};
u1.SigOathSignet = {
    Name = "Holy Smite",
    Description = "Your first critical hit each fight calls down a holy smite on the same foe for 30% of the hit\'s damage.",
    Values = {}
};
u1.SigHexEye = {
    Name = "Open Eye",
    Description = "Your first hit each fight leaves the target {@Vulnerable} for 2 turns.",
    Values = {}
};
u1.SigHotBarrel = {
    Name = "Hot Barrel",
    Description = "Every fourth hit you land ricochets to another enemy for 40% of its damage.",
    Values = {}
};
u1.SigKnellTongue = {
    Name = "Toll of the Knell",
    Description = "Every third turn, your first hit also strikes every other enemy for 30% of its damage.",
    Values = {}
};
u1.SigForemanRivet = {
    Name = "Pinned Down",
    Description = "Your hits on {@Rooted}, {@Dazed} or {@Mired} enemies make that effect last 1 turn longer. Once per enemy each turn.",
    Values = {}
};
u1.SigBoneWard = {
    Name = "Bone Ward",
    Description = "The first critical hit an enemy lands on you each fight becomes a normal hit, and you gain {@Warded} equal to 10% of your max health.",
    Values = {}
};
u1.SigShedCoilscale = {
    Name = "Shed Skin",
    Description = "A hit that would bring you below 25% health is shed instead: you take none of it and lose every debuff. The scale grows back at your next camp.",
    Values = {}
};
u1.SigBarrowCrown = {
    Name = "Grave Bind",
    Description = "When an ally falls, the enemy that struck the blow is {@Rooted} and you gain {@Warded} equal to 10% of your max health.",
    Values = {}
};
u1.WpnGrizzlebrand = {
    Name = "Mauling Edge",
    Description = "Your critical hits leave the target {@Vulnerable} for 1 turn.",
    Values = {}
};
u1.WpnGrizzleReaver = {
    Name = "Feast",
    Description = "While {@Bloodraged}, killing an enemy heals you for 8% of your max health.",
    Values = {}
};
u1.WpnGrizzleclaw = {
    Name = "Swipe",
    Description = "Haymaker also swipes the enemy beside the target for 40% of its damage.",
    Values = {}
};
u1.WpnGrizzlebore = {
    Name = "Opening Shot",
    Description = "Your first hit on each enemy leaves it {@Soaked} for 2 turns.",
    Values = {}
};
u1.WpnWolfjaw = {
    Name = "Pack Bite",
    Description = "Your hits on an enemy an ally hit since your last turn build 3 more {@Rage}.",
    Values = {}
};
u1.WpnVenomfang = {
    Name = "Venom Edge",
    Description = "Your critical hits {@Poison} the target for 2 turns.",
    Values = {}
};
u1.WpnTrollhewer = {
    Name = "Toll of Blows",
    Description = "Each hit you take stores a Toll, up to 5. Your next Hew spends them for 8% more damage each.",
    Values = {}
};
u1.WpnTuskbreaker = {
    Name = "Tusk Break",
    Description = "Your first critical hit on each enemy leaves it {@Dazed} for 1 turn.",
    Values = {}
};
u1.WpnTrollhide = {
    Name = "Troll\'s Hide",
    Description = "Blocking a hit also hits the attacker back for 50% of what you blocked.",
    Values = {}
};
u1.WpnHrolfOathblade = {
    Name = "Hrolf\'s Oath",
    Description = "Your hits build 15% more {@Rage}.",
    Values = {}
};
u1.WpnEmberEater = {
    Name = "Eater\'s Maw",
    Description = "Devour the Flame also spreads 2 {@Witchburn} to the enemy beside the target.",
    Values = {}
};
u1.WpnMandrake = {
    Name = "Mandrake Root",
    Description = "Enemies you freeze stay {@Vulnerable} until 1 turn after they thaw.",
    Values = {}
};
u1.WpnWellChain = {
    Name = "Well-Chain",
    Description = "Enemies held by your {@SoulChain} take 5% more damage from the whole party.",
    Values = {}
};
u1.WpnBookOfNames = {
    Name = "Written Name",
    Description = "While an enemy you Condemn stays {@Condemned}, every hero\'s hits on it heal them for 3% of the damage.",
    Values = {}
};
u1.WpnWitchHunter = {
    Name = "Witch-Hunter",
    Description = "Your hits on {@Shocked} enemies also add 1 {@Witchburn}.",
    Values = {}
};
u1.WpnBarrowlight = {
    Name = "Barrow Light",
    Description = "Each time your bound dead rise, their first hit deals 25% more.",
    Values = {}
};
u1.WpnWidowmaker = {
    Name = "Widowmaker",
    Description = "Every third hit you land strikes again for half its damage.",
    Values = {}
};
u1.WpnHeartsplitter = {
    Name = "Heartcleave",
    Description = "Hew on an enemy below half health deals 30% more damage and builds 8 more {@Rage}.",
    Values = {}
};
u1.WpnRootfang = {
    Name = "Root Drink",
    Description = "Your {@Bleed} ticks heal you for 25% of their damage.",
    Values = {}
};
u1.WpnThornheart = {
    Name = "Thornheart",
    Description = "When you block a hit, the attacker is {@Rooted} for 1 turn. Once per turn.",
    Values = {}
};
u1.WpnHeartwoodStaff = {
    Name = "Heartwood Flow",
    Description = "Each spell you cast makes your spells cost 1 less mana for the rest of the fight, up to 5 less.",
    Values = {}
};
u1.SigOldMaster = {
    Name = "Fencer\'s Rhythm",
    Description = "Each time you dodge a hit, your damage goes up by 3% for the rest of the fight, up to 15%.",
    Values = {}
};
u1.WpnMonarch = {
    Name = "Monarch\'s Grace",
    Description = "Your heals on an ally below half health also give them {@Warded} worth 25% of the heal.",
    Values = {}
};
u1.WpnRootboundFist = {
    Name = "Rootbound",
    Description = "At 5 {@Momentum} or more, your first hit on each enemy leaves it {@Rooted} for 1 turn.",
    Values = {}
};
u1.WpnMoonlitRapier = {
    Name = "Moonlit Edge",
    Description = "Your critical hits give 4 {@Mist}.",
    Values = {}
};
u1.WpnStillwaterRapier = {
    Name = "Undertow",
    Description = "Lunge leaves the target {@Soaked} for 2 turns. Your hits on Soaked enemies give 2 {@Mist}.",
    Values = {}
};
u1.WpnMistheart = {
    Name = "Mistheart",
    Description = "Pale Requiem gives back 20 {@Mist} if it kills.",
    Values = {}
};
u1.WpnDawnheart = {
    Name = "Dawnheart",
    Description = "After you change aspect, your next hit heals the most wounded ally for 15% of its damage.",
    Values = {}
};
u1.WpnHeartwoodLantern = {
    Name = "Lantern\'s Command",
    Description = "Once per turn, when you cast a spell that costs mana at an enemy, each of your bound dead also strikes it for 30% of its usual damage.",
    Values = {}
};
u1.WpnDeepstorm = {
    Name = "Deepstorm",
    Description = "Every third {@Discharge} you gain also leaves a random enemy {@Shocked} for 1 turn.",
    Values = {}
};
u1.GearFogweave = {
    Name = "Fogweave",
    Description = "Your dodges give 3 more {@Mist}.",
    Values = {}
};
u1.GearDuelist = {
    Name = "Duelist",
    Description = "Riposte counters leave the attacker {@Dazed} for 1 turn.",
    Values = {}
};
u1.GearMirewraith = {
    Name = "Mirewraith",
    Description = "Becoming {@Enshrouded} heals you {Heal} of your max health.",
    Values = {
        Heal = "8%"
    },
    Tuning = {
        Heal = 0.08
    }
};
u1.GearSiltDuelist = {
    Name = "Silt-Duelist",
    Description = "Haunt\'s stab leaves the target {@Mired} for 1 turn.",
    Values = {}
};
u1.GearSunkenAegis = {
    Name = "Sunken Aegis",
    Description = "In {@AspectAegis}, you take 8% less damage.",
    Values = {}
};
u1.GearLamplit = {
    Name = "Lamplit",
    Description = "Killing an enemy in {@AspectZeal} turns you to {@AspectAegis} and gives you 6 {@Warded}. Once per turn.",
    Values = {}
};
u1.GearMourner = {
    Name = "Mourner",
    Description = "Your bound dead\'s hits heal you for 5% of their damage.",
    Values = {}
};
u1.GearDeepbound = {
    Name = "Deepbound",
    Description = "Your bound dead take 10% less damage.",
    Values = {}
};
u1.GearEmbersoaked = {
    Name = "Embersoaked",
    Description = "When an enemy with {@Witchburn} dies, you heal 5% of your max health.",
    Values = {}
};
u1.GearAshveil = {
    Name = "Smouldering Wraps",
    Description = "When you devour {@Witchburn}, you gain {@Warded} equal to 2% of your max health for each stack.",
    Values = {},
    Tuning = {
        PerStack = 0.02
    }
};
u1.GearThunderwick = {
    Name = "Thunderwick",
    Description = "When you leave an enemy {@Shocked}, gain 1 {@Discharge}.",
    Values = {}
};
u1.SetIronbound = {
    Name = "Ironbound",
    Description = "The first hit you take each time you {@Guard} deals 10% less damage.",
    Values = {}
};
u1.SetBearhide = {
    Name = "Bearhide",
    Description = "Your first hit each fight leaves the target {@Dazed} for 1 turn.",
    Values = {}
};
u1.SetSiltShell = {
    Name = "Silt-Shell",
    Description = "+3 block chance while you\'re above half health.",
    Values = {}
};
u1.SetWyrmscale = {
    Name = "Wyrmscale",
    Description = "Your critical hits on enemies above half health leave 1 {@Bleed}.",
    Values = {}
};
u1.SetWolfskin = {
    Name = "Wolfskin",
    Description = "Start each fight with 5 {@Rage}.",
    Values = {}
};
u1.SetBloodsworn = {
    Name = "Bloodsworn",
    Description = "{@Bloodraged} lasts 1 turn longer.",
    Values = {}
};
u1.SetGloomhook = {
    Name = "Gloomhook",
    Description = "Killing an enemy gives 8 {@Rage}.",
    Values = {}
};
u1.SetVeinheart = {
    Name = "Veinheart",
    Description = "Below half health, your hits heal you for 3% of their damage.",
    Values = {}
};
u1.SetPitFighter = {
    Name = "Pit Fighter",
    Description = "Dodging a hit gives 1 {@Momentum}.",
    Values = {}
};
u1.SetTuskbreaker = {
    Name = "Tuskbreaker",
    Description = "Haymaker critical hits give 2 {@Momentum}.",
    Values = {}
};
u1.SetCrayclaw = {
    Name = "Crayclaw",
    Description = "+3 block chance at 5 {@Momentum} or more.",
    Values = {}
};
u1.SetLampglass = {
    Name = "Lampglass",
    Description = "Undertow\'s ward is 20% of your max health instead of 15%.",
    Values = {}
};
u1.SetCutthroat = {
    Name = "Cutthroat",
    Description = "{@Bleed} you apply lasts 1 turn longer.",
    Values = {}
};
u1.SetNightshade = {
    Name = "Nightshade",
    Description = "Your first attack on each enemy has +10% critical chance.",
    Values = {}
};
u1.SetGloamweave = {
    Name = "Gloamweave",
    Description = "Your first attack from {@Stealth} each fight is a sure critical hit.",
    Values = {}
};
u1.SetLeechfang = {
    Name = "Leechfang",
    Description = "Your hits on enemies with {@Bleed} heal you for 3% of their damage.",
    Values = {}
};
u1.SetFalconer = {
    Name = "Falconer",
    Description = "Your first hit each fight adds 1 {@Marked}.",
    Values = {}
};
u1.SetSilkstalker = {
    Name = "Silkstalker",
    Description = "{@Evasive} lasts 1 turn longer.",
    Values = {}
};
u1.SetLurelight = {
    Name = "Lurelight",
    Description = "Your first attack each fight can\'t be dodged.",
    Values = {}
};
u1.SetMurkskin = {
    Name = "Murkskin",
    Description = "A snapped Bear Trap also leaves the target {@Mired}.",
    Values = {}
};
u1.SetFeywoven = {
    Name = "Feywoven",
    Description = "Leyline also gives 5 mana.",
    Values = {}
};
u1.SetRimeward = {
    Name = "Rimeward",
    Description = "Hitting a {@Chilled} enemy gives 2 mana, once per turn.",
    Values = {}
};
u1.SetStillwater = {
    Name = "Stillwater",
    Description = "{@Soaked} you apply lasts 1 turn longer.",
    Values = {}
};
u1.SetVeinfrost = {
    Name = "Veinfrost",
    Description = "At the start of your turn, gain 4 mana if an enemy is {@Frozen}.",
    Values = {}
};
u1.SetLightkeeper = {
    Name = "Lightkeeper",
    Description = "Your heals on an ally below half health heal 10% more.",
    Values = {}
};
u1.SetInquisitor = {
    Name = "Inquisitor",
    Description = "When a {@Condemned} enemy dies, every hero heals 4% of their max health.",
    Values = {}
};
u1.SetBonebinder = {
    Name = "Bonebinder",
    Description = "Your first Condemn each fight costs no mana.",
    Values = {}
};
u1.SetLampbearer = {
    Name = "Lampbearer",
    Description = "Mend also gives its target 3 {@Warded}.",
    Values = {}
};
u1.SetDawnwarden = {
    Name = "Dawnwarden",
    Description = "{@Steeled} you give lasts 1 turn longer.",
    Values = {}
};
u1.SetZealot = {
    Name = "Zealot",
    Description = "Your critical hits in {@AspectZeal} give 3 mana. Once per turn.",
    Values = {}
};
u1.SetGravecaller = {
    Name = "Gravecaller",
    Description = "When your bound dead hit an enemy held by a {@SoulChain}, they add another chain. Once per turn.",
    Values = {}
};
u1.SetThreadbound = {
    Name = "Threadbound",
    Description = "Your bound dead return 1 turn sooner.",
    Values = {}
};
u1.SetHexbrand = {
    Name = "Hexbrand",
    Description = "Your hits on enemies with {@Witchburn} add 1 more stack. Once per turn.",
    Values = {}
};
u1.SetPyrebound = {
    Name = "Pyrebound",
    Description = "{@Witchburn} you apply lasts 1 turn longer.",
    Values = {}
};
u1.SetFogweave = {
    Name = "Fogweave",
    Description = "Start each fight with 15 {@Mist}.",
    Values = {}
};
u1.SetDuelist = {
    Name = "Duelist",
    Description = "A Riposte counter gives you 10 {@Mist}.",
    Values = {}
};
u1.SetMirewraith = {
    Name = "Mirewraith",
    Description = "When {@Enshrouded} ends, gain 10 {@Mist}.",
    Values = {}
};
u1.SetSiltDuelist = {
    Name = "Silt-Duelist",
    Description = "{@Haunted} lasts 1 turn longer.",
    Values = {}
};
u1.SetSunkenAegis = {
    Name = "Sunken Aegis",
    Description = "Turning to {@AspectAegis} gives you 6 {@Warded}.",
    Values = {}
};
u1.SetLamplit = {
    Name = "Lamplit",
    Description = "After you turn to {@AspectZeal}, your next hit leaves the target {@Vulnerable} for 1 turn.",
    Values = {}
};
u1.SetMourner = {
    Name = "Mourner",
    Description = "Ghastly Assault adds 1 more {@SoulChain}.",
    Values = {}
};
u1.SetDeepbound = {
    Name = "Deepbound",
    Description = "When one of your bound dead falls, gain 5 mana.",
    Values = {}
};
u1.SetEmbersoaked = {
    Name = "Embersoaked",
    Description = "Devour the Flame on an enemy with 6 or more {@Witchburn} leaves it {@Dazed} for 1 turn.",
    Values = {}
};
u1.SetAshveil = {
    Name = "Ashveil",
    Description = "Devour the Flame gives you {@Warded} equal to 5% of your max health.",
    Values = {}
};
u1.SetThunderwick = {
    Name = "Thunderwick",
    Description = "{@Shocked} you apply lasts 1 turn longer.",
    Values = {}
};
u1.SetCourierShot = {
    Name = "Courier\'s Draw",
    Description = "Your first attack each fight is a sure critical hit.",
    Values = {}
};
u1.SetHibernate = {
    Name = "Hibernate",
    Description = "Once per camp, the first time you drop below 30% health, you gain {@Frenzy} for 2 turns.",
    Values = {}
};
u1.SetPackHunt = {
    Name = "Blood Trail",
    Description = "Your critical hits leave 1 {@Bleed}. Your allies\' hits on Bleeding enemies have 5% more critical chance.",
    Values = {}
};
u1.SetDeepwalkerTread = {
    Name = "Deepwalker\'s Tread",
    Description = "You can\'t be {@Soaked} or {@Mired}.",
    Values = {}
};
u1.SetSecondBreath = {
    Name = "Second Breath",
    Description = "The first time each fight you drop below half health, gain {@Warded} equal to 15% of your max health and lose one debuff.",
    Values = {}
};

function u1.FormatDescription(p8) -- Line: 4151
    -- upvalues: u1 (copy), EffectData (copy)
    local v9 = u1[p8];

    return not (v9 and v9.Description) and "" or EffectData.FormatTemplate(v9.Description, v9.Values);
end;

return u1;