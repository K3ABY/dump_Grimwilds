-- Decompiled with Potassium's decompiler.

local EffectData = require(script.Parent.EffectData);
local u1 = {
    ["Cairn Whelp"] = {
        Name = "Cairn Whelp",
        Description = "Hrolf\'s youngest student. Falls in a hit or two, but the whole pack shares one turn and surges in together."
    },
    Shieldthane = {
        Name = "Shieldthane",
        Description = "A warband guard with a round shield. After he strikes, the most hurt of the warband goes {@ThaneShielded} until his next turn. Bring him down first or the pack won\'t fall."
    },
    ["Young Bearsark"] = {
        Name = "Young Bearsark",
        Description = "A berserker still learning. His {@Rage} climbs every turn he lives and every hit he takes, and his Reckless Swing grows with it."
    },
    Hornblower = {
        Name = "Hornblower",
        Description = "The warband\'s horn. Rally Horn leaves every fighter {@Rallied}, and the next to step into the ring arrive Rallied too."
    },
    ["Wicker Warden"] = {
        Name = "Wicker Warden",
        Description = "The coven\'s jailer, a wicker frame with witchfire in its chest. Its {@WardenHeat} builds every turn and whenever a Thrall falls, and it spends it all on a Flare across the party or a Smother that wards it. Thralls beside it are {@WardenStoked}."
    },
    ["The Ember-Eater"] = {
        Name = "The Ember-Eater",
        Description = "The Wickermother\'s brawler. Her fists brand heroes with Witchburn, and she rips the stacks back out to burn them and heal herself. At half health she sets herself alight: harder hits, but the fire eats her too."
    },
    ["The Ossarch"] = {
        Name = "The Ossarch",
        Description = "Vael\'s champion, masked in bone, with a scythe taller than a man. Every lit mark of the Rite hardens his ward, and he passes sentence on one hero before the blade falls. Break the Rite to break him."
    },
    ["Mawsworn Acolyte"] = {
        Name = "Mawsworn Acolyte",
        Description = "A masked ritualist with a rune crook. Every move starts a chant that lights the Rite on its next turn. Hit it hard or daze it to break the chant."
    },
    ["Mawsworn Warden"] = {
        Name = "Mawsworn Warden",
        Description = "A hooded guard with a caged lantern on a pole. It shelters whoever is chanting, blinds the line with its lantern, and lights the Rite as it dies."
    },
    ["Mawsworn Fang"] = {
        Name = "Mawsworn Fang",
        Description = "A fast zealot with two fang knives. It goes for poisoned heroes and pins them in a rune circle."
    },
    ["Mawsworn Coilhook"] = {
        Name = "Mawsworn Coilhook",
        Description = "A masked zealot with a hooked bone glaive. It hauls heroes in and leaves them open, then feeds the opening to the Rite. Hit a chanter while it stands near and it hooks you back."
    },
    ["Goblin Warrior"] = {
        Name = "Goblin Warrior",
        Description = "A goblin with a spear and a pot for a helmet. It skewers two heroes at once and braces over its wounded friends."
    },
    ["Goblin Marksman"] = {
        Name = "Goblin Marksman",
        Description = "A goblin archer that picks on wounded heroes. When it stops to aim, the next shot can\'t be dodged. Daze it to spoil the shot."
    },
    ["Goblin Shaman"] = {
        Name = "Goblin Shaman",
        Description = "A goblin with a skull on a stick. It mends the most wounded goblin and rattles the rest into a frenzy. Kill it first."
    },
    ["Goblin Champion"] = {
        Name = "Goblin Champion",
        Description = "The biggest goblin in the warren, swinging a stolen greatsword through whole rows of heroes and bellowing until they go weak."
    },
    ["Goblin King"] = {
        Name = "Goblin King",
        Description = "A fat goblin warlord. He taxes your purses, belly-flops the party into a daze and calls the warren to his side. Everything he takes spills out when he falls."
    },
    ["Bandit Thief"] = {
        Name = "Bandit Thief",
        Description = "A quick knife who strikes first and leaves heroes with {@Bleed}. Every bandit still standing makes the whole pack harder to pin down."
    },
    ["Bandit Brute"] = {
        Name = "Bandit Brute",
        Description = "The Red Rags\' muscle. It stands over its most hurt friend and takes the first hit meant for them, never bothers to dodge, and every blow it soaks makes its next swing hit harder. Its Skull Crack knocks a hero back in the turn order."
    },
    ["Tall Gob"] = {
        Name = "Tall Gob",
        Description = "Two goblins stacked up, passing as another enemy until someone hits them. Then the top one swings a stolen sword, and when he falls the bottom one fights on with a knife and a grudge."
    },
    ["Brew Gob"] = {
        Name = "Goblin Shaman",
        Description = "A goblin playing shaman with a stolen sack of potions. He lobs whatever bottle comes out first, patches up his friends and chants nonsense they believe in. Break the bag and everything in it splashes out."
    },
    ["Grub Gob"] = {
        Name = "Grub Gob",
        Description = "A huge goblin in a boar\'s skull, dragging a log for a club. He sweeps heroes aside, throws his smaller friends at them and sits on anyone he points at. Give him a moment and he stops for a snack."
    },
    ["Dart Gob"] = {
        Name = "Dart Gob",
        Description = "A goblin dressed as a bush, with a long blowpipe and a bandolier of dirty darts. Nobody notices him until the first dart lands. When he takes a really big breath, hit him before he lets it out."
    },
    ["Snatch Gob"] = {
        Name = "Snatch Gob",
        Description = "A quick little thief in a hood, with a curved dagger and a sack on his hip. He snips and skips away, ducks behind his friends, and once his pockets are full he runs for it. Catch him first and the sack bursts."
    },
    ["Pot Gob"] = {
        Name = "Pot Gob",
        Description = "A stubby brawler with a cooking pot for a helmet and a frying pan twice the size of his head. He bonks, headbutts and throws whatever junk is lying around, and gets braver every time another goblin drops."
    },
    ["Bandit Cutthroat"] = {
        Name = "Bandit Cutthroat",
        Description = "A quick knife that picks the weakest hero and hunts them, slips away in smoke after every attack, and cuts deeper into anyone already bleeding."
    },
    ["Bandit Crossbowman"] = {
        Name = "Bandit Crossbowman",
        Description = "Keeps to the back with a hand crossbow. Left alone it grows steadier every round, takes aim for a heavy bolt, and pins heroes in place. Hit it to spoil its aim."
    },
    ["Bandit Duelist"] = {
        Name = "Bandit Duelist",
        Description = "A sword-hand who fakes a lunge to draw a hero\'s guard, then cuts in and leaves them {@Vulnerable} for the rest of the pack. Every bandit still standing makes the whole pack harder to pin down."
    },
    Goblin = {
        Name = "Goblin",
        Description = "A goblin cutpurse. It jabs and lifts gold into its sack, and runs once the sack is heavy. Kill it first and the sack bursts, giving back more than it took."
    },
    Shrinekeeper = {
        Name = "Shrinekeeper",
        Description = "The hooded keeper of the black shrine. He casts like a hedge-mage, and every hit he lands takes a tithe: a buff, or some of your mana. Kill him and every tithe comes back."
    },
    ["Lookout Captain"] = {
        Name = "Lookout Captain",
        Description = "The raiders\' captain, a sword-hand with a bandolier of flares. A lit flare calls another raider next round, unless someone hits him first."
    },
    Bellwarden = {
        Name = "Bellwarden",
        Description = "The thing that answers the drowned bell. Every third round the bell rings and soaks the party, unless someone hit him that round."
    },
    ["Grim Huntsman"] = {
        Name = "Grim Huntsman",
        Description = "The Grimwood\'s Pursuer. He gains on quiet roads and camps. Driven to 30% he retreats; turn and face him to end the hunt."
    },
    ["Huntsman\'s Wolf"] = {
        Name = "Huntsman\'s Wolf",
        Description = "Comes when the Huntsman blows his horn."
    },
    ["The Lampless"] = {
        Name = "The Lampless",
        Description = "The Hollow\'s Pursuer. Every fight brings him closer. He can\'t be seen until he acts, and he lunges at whoever was loudest."
    },
    ["Goblin Swindler"] = {
        Name = "Goblin Swindler",
        Description = "The shell-game goblin, in a plumed beret and one gold hoop. He flings coins, slams his sack and pays goblins to fight for him. Every coin he spends is one you don\'t get: kill him and his sack bursts for every hero."
    },
    Bear = {
        Name = "Bear",
        Description = "A black bear with honey still on its chin. Too heavy to dodge and too thick to block, its hide soaks up part of every physical blow, so many small hits do far less than one big one. It answers with a roar that leaves the whole party {@Vulnerable} and {@Weakness}."
    },
    Spider = {
        Name = "Spider",
        Description = "A striped hunting spider that runs its prey down instead of waiting in a web. It neither dodges nor blocks, but its bite carries {@Poison}, and it hits harder on any hero already poisoned."
    },
    ["Mother Spider"] = {
        Name = "Mother Spider",
        Description = "The brood\'s matriarch, scarred and old, with her egg sac dragging behind her. Her fangs bite deeper into heroes with {@Poison}, her silk leaves them {@Webbed}, and her venom spray poisons the whole party. She wraps a hero until they are {@Cocooned} and feeds on them next turn unless she is hurt badly enough to drop them. Wound her and her egg sac bursts, loosing Spiderlings as she flies into a {@Frenzy}. She never dodges or blocks."
    },
    Spiderling = {
        Name = "Spiderling",
        Description = "A newly hatched brood spider, small and frail, but it bites all the same. It withers if its mother falls."
    },
    ["Carrion Raven"] = {
        Name = "Carrion Raven",
        Description = "A raven grown huge on the forest\'s dead, black feathers glinting violet and eyes like dim coals. It pecks at whoever looks weakest, rakes heroes\' eyes until they are {@Blinded}, and its Wing Gale batters the whole party and tears away {@Guard} and {@Stealth}. It never blocks, but it is quick to flutter out of the way."
    },
    Silvereye = {
        Name = "Silvereye",
        Description = "The talking raven of the signpost, one eye gone to silver. Every third turn she asks a riddle and calls three sisters, each holding an answer: strike the right one and she\'s {@Staggered}, strike a wrong one or wait too long and every hero is {@Blinded}. Answer three and she yields."
    },
    ["Raven Sister"] = {
        Name = "Raven Sister",
        Description = "One of Silvereye\'s pale sisters. She holds one answer to the riddle and doesn\'t fight."
    },
    Puffcap = {
        Name = "Puffcap",
        Description = "A grumpy walking toadstool that keeps the Hollowed on their feet. It coughs spores that cause {@Poison} and breathes healing spores into wounded allies. It can\'t block or dodge, but when it dies it bursts and leaves {@Poison} on every hero who isn\'t holding {@Guard}."
    },
    ["Mossback Snapper"] = {
        Name = "Mossback Snapper",
        Description = "An old snapping turtle with a forest growing on its back and a rusty hook still caught in its lip. Its beak snaps out fast enough to leave {@Bleed}. When hurt it pulls into its shell with {@Shelled} and shrugs off most damage, and it puts itself between the heroes and a wounded ally, leaving them {@Sheltered}: single attacks on that ally hit the shell instead. Attacks that hit every enemy go around it."
    },
    Rootmaw = {
        Name = "Rootmaw",
        Description = "The thing the diggers woke. It eats its way through the rock and wears the ore it can\'t digest as three plates on its back, with a miner\'s lantern still hooked on its flank. Hits wear its plates down before they reach the flesh, until a plate tears off. It can Burrow under the floor where nothing reaches it and erupt beneath a hero marked by {@Tremors}, and it calls Rockmites up out of the rock. Once badly hurt it smashes its own lantern and fights on in a frenzy in the dark."
    },
    Lurecrawler = {
        Name = "Lurecrawler",
        Description = "A pale, eyeless cave crawler that dangles a glowing lure from its brow. It flares the lure at a hero to leave them {@Lured}, then drops on them next turn. Hit it first and the lure goes out. It has no eyes, so it can\'t be {@Blinded}."
    },
    ["Brood-Mother"] = {
        Name = "Brood-Mother",
        Description = "The old Lurecrawler that lays the warren\'s eggs, grown huge on what her young drag home. She flares her lure at a hero to leave them {@Lured}, then drops on them next turn, and she bites far harder than her brood. Hit her first and the lure goes out. She has no eyes, so she can\'t be {@Blinded}."
    },
    ["The Rootbound Foreman"] = {
        Name = "The Rootbound Foreman",
        Description = "The delvers\' foreman, grown into the Heart he ordered them to dig for. Every other turn he calls an order for his next turn: Brace!, Lamp\'s On You or Shift Change, and each one has an answer. A root tether feeds him from the Heart; one big hit, a Daze or a Bind snaps it and breaks his order off. At half health the Heart takes him over: he stops giving orders and the Heart grows sap bulbs that feed him, but a burst bulb soaks the hero who burst it."
    },
    ["Rootbound Delver"] = {
        Name = "Rootbound Delver",
        Description = "A lost delver the roots have taken over. It swings a rusted pick, lashes roots up under two heroes, leaving one {@Rooted}, and pries its pick out of a Rooted hero for double damage. It flings grave dirt to leave a hero {@Blinded}. The first time it falls it binds itself in a root cocoon and rises again next turn, unless you break the cocoon first. Holy, or a killing blow while it\'s {@Chilled} or {@Frozen}, keeps it down."
    },
    ["Blightroot Tendril"] = {
        Name = "Blightroot Tendril",
        Description = "A blighted root that never moves. It gains Growth every turn: at 2 it roots a hero in place, at 3 its bud bursts over the whole party and leaves them {@Blighted}. The first hit it takes each round prunes a Growth away, so one hit a round keeps it small."
    },
    ["Mirethirst Leech"] = {
        Name = "Mirethirst Leech",
        Description = "A leech the size of a dog. It flings its young onto heroes, and each one stays {@Latched}, feeding the mother every turn until it\'s scraped off with {@Guard}, cleansed, or the mother dies. It can make every leech feed at once, its bite leaves a hero {@Thinned}, and it smells out the weakest hero."
    },
    ["Stillwater Wraith"] = {
        Name = "Stillwater Wraith",
        Description = "A drowned shape of still black water. Hit it and on its turn it throws your move back at half power, in the same shape. Leave it be and it drags a hero under, leaving them {@Soaked}, then holds a Soaked hero down so they\'re {@Drowning}. Sometimes it goes still, and the first hero to strike it takes half the hit back."
    },
    Murkwyrm = {
        Name = "Murkwyrm",
        Description = "A three-headed wyrm of the black water. The old head barely feels a blow while its kin still bite, so drown Snapjaw and Mirejaw first. With both under, it staggers."
    },
    Snapjaw = {
        Name = "Snapjaw",
        Description = "The hungry head. It fixes its {@Watched} eyes on a hero, then drags them under. Hit it to break the grip."
    },
    Mirejaw = {
        Name = "Mirejaw",
        Description = "The swollen head. It spits black water, churns the mud and feeds sap to its kin."
    },
    Wickmoth = {
        Name = "Wickmoth",
        Description = "A cave moth drawn to light. It steals the newest buff from whoever carries the most and turns it into {@Glimmer}, and every Glimmer makes every enemy hit harder. {@Guard} hides your light from it."
    },
    Chasmjaw = {
        Name = "Chasmjaw",
        Description = "The thing the Tithe-Keeper keeps chained under the altar, bitted with iron and hooked to the Rite. While he stands it hunts whoever owes the most tithe, drags heroes to the altar so they can\'t Guard, and bites through any Guard when its bit glows ({@Champing}). If he falls first it\'s {@Unleashed}."
    },
    Sorrel = {
        Name = "Sorrel",
        Description = "Elowen\'s chosen apprentice, sick with the blight. At 75%, 50% and 25% health he comes back to himself for a moment: spare him and he holds on a little longer, strike him and the blight lashes back."
    },
    Sable = {
        Name = "Sable",
        Description = "Sorrel\'s twin, who refused to help. He Reads a hero each round and dodges what he foresees unless you feint him, Solves skills you lean on, sends his Murder to steal your buffs, and at half health starts playing three moves ahead."
    },
    ["Murder Raven"] = {
        Name = "Murder Raven",
        Description = "One of Sable\'s thieves. It steals a passing buff and flies it to him. Kill it first and the buff goes back."
    },
    ["The Starved"] = {
        Name = "The Starved",
        Description = "The thing that killed the fencing order, still hunting its hedges. It goes for whoever hurts it most, grabs and mauls its quarry, and once wounded tries to devour the weakest hero. Hit it hard enough before it acts and the grab breaks. It heals from the hedges if the party lets up, and it grows with the Pall."
    },
    ["Silt Crayback"] = {
        Name = "Silt Crayback",
        Description = "A blind cave crayfish with a crusher made for shells. It pries open a hero who is Guarding, and its own shell halves the first hit it takes each round."
    },
    Veinheart = {
        Name = "Veinheart",
        Description = "A knot of swollen roots around a rootlight bulb. It ties other enemies into its veins, and damage dealt to any of them is shared out. Kill it first."
    },
    Lampwhelk = {
        Name = "Lampwhelk",
        Description = "A snail grown around a lost lantern. It eats the light of your biggest ready move, leaving it {@Hushed} on your next turn, and takes less damage from the hero it Hushed."
    },
    Undercoil = {
        Name = "Undercoil",
        Description = "A serpent coiled all the way up the Ascending Root. It bites, sweeps the line with venom, stares a hero down to leave them {@Vulnerable}, and draws its front coil back behind the party to crash it down on everyone the turn after."
    },
    ["The Black Sun"] = {
        Name = "The Black Sun",
        Description = "A cracked black sun held out of the pool by the root\'s own fingers, tethered to the root by three knots. Vael\'s echo casts from inside it."
    },
    ["Magister Vael"] = {
        Name = "Magister Vael",
        Description = "A robed figure floating over a rune circle inside the Undercoil. He casts the serpent\'s own powers, and his Ritual empowers the serpent when the party is spat out."
    },
    Thornseer = {
        Name = "Thornseer",
        Description = "A thornbound eye hanging from the roof. Its moss spreads on anyone who won\'t Guard or Focus, and its flytrap swallows the mossiest hero whole. At 70% it\'s Uprooted and takes more damage; at 50% it blooms and its Glare strikes twice."
    },
    HexMaw = {
        Name = "HexMaw",
        Description = "A mass of bound Thralls under a great sewn sack, living at the bottom of the Coven\'s well. It grips a hero and swallows them whole, lowers the hanging Thralls into its maw to feed, and drops more on whoever it marks. While the maw gapes it takes more damage. At half health its chains snap."
    },
    Knurling = {
        Name = "Knurling",
        Description = "An old stump that got up and walked. It stabs with a splintered arm to leave {@Bleed}, and grows a knot on its back to tear off and throw. A critical hit or a blunt blow knocks the knot loose."
    },
    Rockmite = {
        Name = "Rockmite",
        Description = "A cave beetle that grows its shell from the ore it eats, so it can sit among the veins looking like one more seam of rock. It scuttles in to snip at ankles. Its {@Stoneshell} shrugs off most hits, but a critical hit or a heavy blow leaves it {@Cracked} and soft for a couple of turns before the shell grows back."
    },
    Wolf = {
        Name = "Wolf",
        Description = "A lean grey timber wolf that hunts in packs. It rakes with its claws and lunges in to bite, and it hits harder for every other wolf still on its feet. It will not evade a single blow, and it does not need to."
    },
    ["Dire Wolf"] = {
        Name = "Dire Wolf",
        Description = "The pack\'s alpha, twice the size of any wolf in the forest, with a frost-grey mane and one eye clawed shut. Bandits once tried to break it as a war mount; it still wears their spiked collar and the chain it snapped. It hamstrings heroes until they are {@Rooted}, then leaps on them from across the field. Its howl leaves the pack {@Rallied} and calls more wolves. Wound it badly and it tears the collar off and flies into a {@Frenzy}. It never blocks."
    },
    ["Bridge Troll"] = {
        Name = "Bridge Troll",
        Description = "It lives under the old stone bridge and charges a toll in coin or bones. Its maul is the bridge\'s own toll-gate arm, capped with a carved keystone face it tore out of the arch. Its hide knits shut at the start of every turn unless it carries {@Bleed}. It shakes coin out of heroes and drops it all when it falls, throws chunks of the bridge that leave heroes {@Sundered}, and its Bridge Breaker leaves the whole party {@Dazed}, which its maul punishes. It never blocks or dodges."
    },
    Wizard = {
        Name = "Wizard",
        Description = "A hedge-mage who sold her name for witchfire. She roots heroes in brambles, wards her allies and curses whoever kills her. Carries {Mana:Mana} mana.",
        Values = {
            Mana = 75
        }
    },
    ["Vane the Red"] = {
        Name = "Vane the Red",
        Description = "The Red Rags\' captain, a one-eyed highwayman with two scimitars and a long red cape. He parries the careless, rides down the hero line and whistles up whichever bandit answers the party. Hit him from his blind side. At half health the cape comes off and he fights twice as fast."
    },
    ["Bandit Chief"] = {
        Name = "Bandit Chief",
        Description = "The man behind the shrine thefts, and bigger than any of his crew. He marks heroes {@Hunted} for his bandits, wards them all with a stolen stone at his collar, parries the careless and calls more blades over the palisade. Push him far enough and he crushes the stone himself."
    },
    ["The Stormslinger"] = {
        Name = "The Stormslinger",
        Description = "A gunslinger who reloads while you think. On every hero\'s turn he loads his cylinder, and if it fills before that hero acts he empties it into them, faster than the eye can follow. He can\'t be frozen or held. Below two thirds of his health he calls the storm for good and takes two actions a turn."
    },
    ["The Knell"] = {
        Name = "The Knell",
        Description = "A headless giant who carries the ruined chapel\'s belfry on his back, its bell hung where his head should be. Every turn the bell tolls, and on the third it gathers the Great Knell, a wave of unlight over the whole party that leaves them ringing. Hurt him enough while it gathers and the bell is muffled. At half health the roof caves in and he tears the clapper out to fight with it."
    },
    ["The Barrow King"] = {
        Name = "The Barrow King",
        Description = "A crowned lich under the Hollow who keeps the dead bound to his lantern. His Barrow Knight and Barrow Marksman fight beside him on soul threads that break when he is hurt, and he chains heroes to detonate them. He tears out the soul of the most chained hero to fight against the party. At half health the barrow wakes and his lantern raises thralls until it is broken. Near death he turns wrathful and his dead strike twice."
    },
    ["Barrow Knight"] = {
        Name = "Barrow Knight",
        Description = "A bound knight of the Barrow King. It can\'t be targeted: hurt the King to break its thread."
    },
    ["Barrow Marksman"] = {
        Name = "Barrow Marksman",
        Description = "A bound archer of the Barrow King. It can\'t be targeted: hurt the King to break its thread."
    },
    ["Barrow Thrall"] = {
        Name = "Barrow Thrall",
        Description = "A soul raised from the barrow floor by the King\'s lantern."
    },
    ["Barrow Lantern"] = {
        Name = "Barrow Lantern",
        Description = "The Barrow King\'s soul lantern. While it burns he raises thralls. Breaking it kills them and staggers him."
    },
    ["Stolen Soul"] = {
        Name = "Stolen Soul",
        Description = "A hero\'s soul, torn out by the Barrow King. It replays its owner\'s last attack against the party. Destroy it to return it."
    },
    Hrolf = {
        Name = "Hrolf",
        Description = "Hrolf the Bearsark, grey-braided under a bear\'s-head hood, has waited at the Red Cairn for a Warrior worth the wait. He fights with a greatsword and his own {@Rage}, built by every hit he lands and every wound he takes, and spends it on greedy cuts that heal him. Wound him badly and he goes {@Bloodraged}. When his Rage fills, or he is nearly beaten, he spends a turn {@WindingUp} over one hero, then leaps on them with a blow that can\'t be dodged. Only a block softens it."
    },
    ["Old Grizzle"] = {
        Name = "Old Grizzle",
        Description = "A scarred giant of a bear, still bristling with hunters\' arrows, with an old bear trap clamped on one paw. The Hollowing has taken root in its back. Its bite and claws leave heroes with {@Bleed}, the trap leaves them {@Sundered}, a hurled hive covers the party in {@Poison}, and its bellow leaves everyone {@Vulnerable} and {@Weakness}. Wound it badly and it will fly into a {@Frenzy}."
    },
    ["Hollowed Stag"] = {
        Name = "Hollowed Stag",
        Description = "A great stag the Hollowing has eaten from the inside, rot glowing through its ribs. It charges to leave a hero {@Vulnerable}, and its bellow bursts spores that leave the whole party with {@Rot}. It neither dodges nor blocks."
    },
    ["Hollow Monarch"] = {
        Name = "Hollow Monarch",
        Description = "A crowned stag skull on a body of deadwood, carrying a lantern with a violet heart. He covers the party in {@Rot} spores, mends and wards his allies, and marks a hero {@Judged} before striking them down and leaving them {@Blighted}; cleansing the mark snuffs it. If the Colossus falls, he draws its light into his lantern, burns hotter and calls the forest\'s stags to his side. His bolts carry {@Rot}."
    },
    ["Blightroot Colossus"] = {
        Name = "Blightroot Colossus",
        Description = "A walking stump the size of a cottage, one arm rot-green and one long dead. Its roots leave heroes {@Rooted}, and when it starts {@Rearing} it will smash the ground under the whole party unless it is hit hard enough to topple first. It never dodges, comes into the fight under {@Barkward}, and hunts whichever hero the Monarch has {@Judged}. If the Monarch falls, it flies into a {@Frenzy}."
    },
    ["Den Mother"] = {
        Name = "Den Mother",
        Description = "The pack\'s matriarch, grey to the muzzle and bigger than any wolf you have seen. She lets the pack do the work until they start to fall, then she stops holding back. Every wolf that dies in front of her makes her hit harder."
    },
    ["Golden Stag"] = {
        Name = "Golden Stag",
        Description = "A stag with antlers of beaten gold. It is quick, hard to pin down, and it will not stay to fight. After three rounds it bolts and takes its treasure with it, so bring it down first."
    }
};

function u1.FormatDescription(p2) -- Line: 393
    -- upvalues: u1 (copy), EffectData (copy)
    local v3 = u1[p2];

    return not (v3 and v3.Description) and "" or EffectData.FormatTemplate(v3.Description, v3.Values);
end;

return u1;