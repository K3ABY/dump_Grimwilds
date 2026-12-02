-- Decompiled with Potassium's decompiler.

local v1 = {};
local v2 = {
    Label = "Show me your wares",
    Action = "Trade"
};
v1.Npcs = {
    Bryony = {
        Name = "Bryony",
        Role = "Baker",
        Farewell = "Keep your feet on the planks.",
        Greetings = { "Mind the crumbs, love. Fresh loaf\'s still warm.", "You look like you climbed all the way up on an empty belly." },
        Topics = {
            v2,
            {
                Label = "How do you bake up here?",
                Text = "Heartwood coals. They burn slow and never spit, so the tree doesn\'t mind. Much."
            },
            {
                Label = "Where is everyone?",
                Text = "Indoors with the shutters down. Since the Crownthief took the crown, nobody walks the bridges after dusk."
            }
        }
    },
    Fennel = {
        Name = "Fennel",
        Role = "Provisioner",
        Farewell = "Eat before you fight. Trust me.",
        Greetings = { "Stew, jerky, pickled roots. Nothing fancy, all of it filling.", "Hunters stopped coming up the stair. You\'ll have to do." },
        Topics = {
            v2,
            {
                Label = "What happened to the hunters?",
                Text = "Sable takes anything that moves on the high limbs. They hunt the roots now, and they don\'t come up much."
            }
        }
    },
    Hazel = {
        Name = "Hazel",
        Role = "Draper",
        Farewell = "Come back when you\'ve torn something.",
        Greetings = { "Leaf-dyed, every bolt. You won\'t find this green below the canopy.", "Careful with your boots near the fabric." },
        Topics = {
            v2,
            {
                Label = "Where does the silk come from?",
                Text = "The brood lofts. Old Mother Spinner left it behind when she moved out. Nobody asks where she went."
            }
        }
    },
    Wynn = {
        Name = "Wynn",
        Role = "Weaver",
        Farewell = "Tie your knots twice.",
        Greetings = { "Rootbound cord. Holds a grown man over a forty-stud drop. I\'ve checked.", "The loom never stops, even now." },
        Topics = {
            v2,
            {
                Label = "Who wove the bridges?",
                Text = "My grandmother, and hers before that. Every rope in Highbough came off a loom on this deck."
            }
        }
    },
    Tamsin = {
        Name = "Old Tamsin",
        Role = "Potter",
        Farewell = "Stopper it tight.",
        Greetings = { "Don\'t shake that one, it bites.", "Tonics in, coin out. Simple." },
        Topics = {
            v2,
            {
                Label = "What\'s in the witchroot?",
                Text = "Witchroot, mostly. And a little of what grows under it. You\'ll feel sharper. Then you\'ll feel tired."
            }
        }
    },
    Sorrel = {
        Name = "Sorrel",
        Role = "Herbalist",
        Farewell = "Heal well.",
        Greetings = { "The glowcap\'s best picked at dusk, when it\'s brightest.", "Cut yourself on a splinter? I\'ve got just the thing." },
        Topics = {
            v2,
            {
                Label = "Is the tree sick?",
                Text = "The top is. The rot came down from the nest. Where it touches the bark, nothing grows back."
            }
        }
    },
    Dunric = {
        Name = "Dunric",
        Role = "Smith",
        Farewell = "Keep your edge.",
        Greetings = { "Stoneborn on a tree. I know. The iron\'s good, that\'s why I stay.", "Mind the sparks. The deck\'s older than both of us." },
        Topics = {
            v2,
            {
                Label = "Why the Heartwood anvil?",
                Text = "Iron hammered on Heartwood keeps a little of the tree in it. Holds an edge in the damp, at least."
            },
            {
                Label = "Can the Skybolt kill him?",
                Text = "I forged the bolts myself. Put one through his wing and he\'ll come down. Whether he stays down is your job."
            }
        }
    },
    Mabry = {
        Name = "Mabry",
        Role = "Tavern Keeper",
        Farewell = "Come back and tell me how it went.",
        Greetings = { "Sit, sit. First cup\'s on the house. The second isn\'t.", "You\'re the ones going up to the nest? Then you\'d better eat." },
        Topics = {
            v2,
            {
                Label = "Heard any rumours?",
                Text = "Sable hates noise. Break something up high and he\'ll come looking. Do the loud jobs last, if you can."
            },
            {
                Label = "Why is it so quiet?",
                Text = "Half the village is boarded up in the Holdout Quarter. They\'ll only open the door for a friendly voice."
            }
        }
    },
    Kestrel = {
        Name = "Kestrel",
        Role = "Lookout",
        Farewell = "I\'ll shout if I see his wings.",
        Greetings = { "Keep low. He sees movement before he sees faces.", "Eyes up. Always eyes up." },
        Topics = { {
                Label = "How close is he to coming back?",
                Action = "Watch"
            }, {
                Label = "What still needs doing?",
                Action = "Jobs"
            }, {
                Label = "How do we bring him down?",
                Text = "The Skybolt on the high deck. Bowstring\'s with the Liftwarden, bolts at the smithy rack. Or call him down to the nest yourselves, if you\'re brave."
            } }
    },
    Rowan = {
        Name = "Rowan",
        Role = "Liftwarden",
        Farewell = "Hold the rail when the wind picks up.",
        Greetings = { "The lift runs on rope and my say-so.", "Come for the bowstring? Everyone does, eventually." },
        Topics = { {
                Id = "Bowstring",
                Label = "We need the Skybolt\'s bowstring",
                Action = "Bowstring"
            }, {
                Label = "Send the lift for us",
                Action = "SendLift",
                Sub = "It creaks. He might hear it."
            }, {
                Label = "What is the Skybolt?",
                Text = "A siege bow, built for drakes in my grandfather\'s day. String it, load a bolt from the smithy rack, and loose it at the nest."
            } }
    },
    Linden = {
        Name = "Sister Linden",
        Role = "Shrine Keeper",
        Farewell = "Go with the sap.",
        Greetings = { "The Heartwood remembers every hand that tends it.", "Be welcome. The tree is listening." },
        Topics = { {
                Id = "Bless",
                Label = "Ask for a blessing",
                Action = "BlessGold",
                Sub = "An offering of 60 gold, shared by the party."
            }, {
                Id = "BlessAmber",
                Label = "Offer an Amber",
                Action = "BlessAmber",
                Sub = "One Amber from your pack."
            }, {
                Label = "What does the blessing do?",
                Text = "The Heartwood will stand with you on the nest. Every hand in your party will strike harder for the first turns of the fight."
            } }
    },
    HoldoutA = {
        Name = "Pip",
        Role = "Behind the Door",
        Sealed = true,
        Farewell = "...Still here. Still not opening.",
        Greetings = { "Go away! Unless... you\'re not one of his ravens, are you?" },
        Topics = { {
                Id = "Free",
                Label = "It\'s safe. Come out.",
                Action = "Coax",
                Sub = "Quiet. They\'ll share what they have."
            }, {
                Id = "Pry",
                Label = "Stand back, I\'m prying it open.",
                Action = "Pry",
                Sub = "Loud, but there may be something hidden inside."
            } },
        Modes = {
            Freed = {
                Farewell = "Bye! Be careful up there!",
                Greetings = { "I can see the sky again! Thank you!", "Mum\'s going to be so cross I opened the door." },
                Topics = { {
                        Label = "Stay out of sight",
                        Text = "I will! I\'m good at hiding. I hid for three days."
                    } }
            }
        }
    },
    HoldoutB = {
        Name = "Old Hawthorn",
        Role = "Behind the Door",
        Sealed = true,
        Farewell = "Hmph.",
        Greetings = { "I\'ve nailed it shut, whoever you are. Took me all morning." },
        Topics = { {
                Id = "Free",
                Label = "We\'re here to deal with Sable.",
                Action = "Coax",
                Sub = "Quiet. They\'ll share what they have."
            }, {
                Id = "Pry",
                Label = "Stand back, I\'m prying it open.",
                Action = "Pry",
                Sub = "Loud, but there may be something hidden inside."
            } },
        Modes = {
            Freed = {
                Farewell = "Go on, then. Kill the thing.",
                Greetings = { "Fine. Fine! I\'m out. Happy?", "My knees thank you. My nails do not." },
                Topics = { {
                        Label = "Will you be all right?",
                        Text = "I outlived three winters and a drake. A raven won\'t be what does me in."
                    } }
            }
        }
    },
    HoldoutC = {
        Name = "Ivy",
        Role = "Behind the Door",
        Sealed = true,
        Farewell = "We\'ll wait. We\'re good at waiting.",
        Greetings = { "Please, the little ones are asleep. Who\'s there?" },
        Topics = { {
                Id = "Free",
                Label = "Friends. You can come out.",
                Action = "Coax",
                Sub = "Quiet. They\'ll share what they have."
            }, {
                Id = "Pry",
                Label = "Stand back, I\'m prying it open.",
                Action = "Pry",
                Sub = "Loud, but there may be something hidden inside."
            } },
        Modes = {
            Freed = {
                Farewell = "The Heartwood keep you.",
                Greetings = { "The children have never seen the bridges so empty.", "Thank you. I didn\'t think anyone was coming." },
                Topics = { {
                        Label = "Where will you go?",
                        Text = "The shrine. Sister Linden keeps a light burning there, and the ravens won\'t touch it."
                    } }
            }
        }
    },
    Alder = {
        Name = "Warden Alder",
        Role = "Market Watch",
        Farewell = "Watch the high limbs.",
        Greetings = { "Market\'s open, for what it\'s worth. Keep your blades sheathed.", "Strangers on the stair. Must be the ones the Lookout sent for." },
        Topics = { {
                Label = "What happened here?",
                Text = "Sable came down on the crown a month back. Took the lift crew, then the larder, then anyone who shouted. Now we whisper."
            }, {
                Label = "Any advice?",
                Text = "If you fall, the mist will spit you back up on the last deck you stood on. Don\'t make a habit of it."
            } }
    },
    Brenna = {
        Name = "Warden Brenna",
        Role = "Smithy Row Watch",
        Farewell = "Light keep you.",
        Greetings = { "Dunric\'s forge is the only thing keeping this deck warm.", "Halt. Ah, you\'re the hunters. Go on." },
        Topics = { {
                Label = "What\'s up at the crown?",
                Text = "Rot, chimes made of bones, and the rot clutch. Smash the eggs and fewer ravens come for you when he lands."
            } }
    },
    Marigold = {
        Name = "Marigold",
        Role = "Cottager",
        Farewell = "Quietly now.",
        Greetings = { "Keep your voice down, the little ones finally slept.", "Mind the washing tub, dear." },
        Topics = { {
                Label = "Do you need anything?",
                Text = "A night without those wings circling. And flour. Bryony\'s run out again."
            }, {
                Label = "How long has it been like this?",
                Text = "Since the last full moon. He took the Hollins\' goat right off this deck, bleating all the way up."
            } }
    },
    Bramble = {
        Name = "Old Bramble",
        Role = "Cottager",
        Farewell = "And wipe your feet.",
        Greetings = { "Hmph. More boots on my planks.", "Back in my day the bridges didn\'t sway like that." },
        Topics = { {
                Label = "Any advice for us?",
                Text = "The soft planks up top. Don\'t trust them. I went through one when I was your age and landed in my own soup."
            }, {
                Label = "What do you make of the Crownthief?",
                Text = "It\'s a raven. A big one. Shoot it."
            } }
    },
    Tansy = {
        Name = "Tansy",
        Role = "Apprentice Weaver",
        Farewell = "Bye! Don\'t fall!",
        Greetings = { "Wynn says I talk too much. Do I talk too much?", "Oh! Hello! Are you the hunters?" },
        Topics = { {
                Label = "What\'s the hut below?",
                Text = "The old weaving hut. It hangs off the branch on ropes. I tied half of them myself!"
            }, {
                Label = "Seen anything strange?",
                Text = "Feathers. Black ones, stuck in the rails every morning. Dozens of them."
            } }
    },
    Corwin = {
        Name = "Corwin",
        Role = "Archivist",
        Farewell = "I\'ll write you down.",
        Greetings = { "Ah, visitors. The Hollow Hall keeps a record of every one.", "Mind the ink. It\'s older than you are." },
        Topics = { {
                Label = "What is the Hollow Hall?",
                Text = "The trunk\'s hollow heart. The founders carved it out so the stair could climb inside the tree, out of the wind."
            }, {
                Label = "Has this happened before?",
                Text = "Never like this. The twins were Elowen\'s chosen once, and Sorrel kept the crown for her. Then he fell sick, and his brother took it. If you go up, smash the bone chimes first. That\'s Sable\'s hoard."
            } }
    },
    Nettle = {
        Name = "Nettle",
        Role = "Laundress",
        Farewell = "Hands off the sheets.",
        Greetings = { "Knock my line down and I\'ll knock you down.", "Wet sheets and wind. Lovely." },
        Topics = { {
                Label = "Why hang washing up here?",
                Text = "Best wind on the tree. Dries in an hour. Mind you, the ravens have taken three of my sheets for the nest."
            } }
    },
    Hob = {
        Name = "Hob",
        Role = "Upper West",
        Farewell = "Watch the grey bark.",
        Greetings = { "Everyone else moved down. I\'m too stubborn.", "You\'re a long way up. So am I." },
        Topics = { {
                Label = "Why stay up here?",
                Text = "Built this house with my own two hands. A raven doesn\'t get to have it."
            }, {
                Label = "What\'s further up?",
                Text = "Rot. The bark goes grey past the Skybolt Deck, and nobody lives in the Rookery any more. Watch the planks."
            } }
    },
    Hamm = {
        Name = "Harold",
        Role = "Blastman",
        Farewell = "Mind the Fang in the water. It hunts by ear.",
        Greetings = { "Lower that lamp. The Fang down here hears better than it sees.", "Still in one piece? Good. Keep your voice down." },
        Topics = { {
                Label = "Who are you?",
                Text = "Harold. I blasted this quarry for thirty years. When the masks came I crawled down here. Everyone else is caged or wearing one."
            }, {
                Label = "What are they doing up there?",
                Text = "Feeding the Rite. The Keeper takes his tithe from all of us, and whatever\'s chained in the chasm gets fed with it."
            }, {
                Id = "Ask",
                Label = "Can you help us stop him?",
                Text = "I can bring his altar down under him. My powder keg\'s in the Powder House on the east terrace. The key hangs on the Fang asleep in the bunkhouse. Crouch when you lift it."
            }, {
                Id = "Keg",
                Label = "Here\'s your keg.",
                Action = "GiveKeg"
            }, {
                Id = "Follow",
                Label = "Follow me to the altar.",
                Action = "Follow",
                Sub = "He\'s slow, and their lanterns will spot him."
            }, {
                Id = "Wait",
                Label = "Wait here.",
                Action = "Wait"
            } },
        Modes = {
            Dark = {
                Farewell = "...",
                Greetings = { "Who\'s there? I can\'t see a thing. Bring a light down here." },
                Topics = {}
            },
            Caged = {
                Farewell = "Don\'t leave me in here.",
                Greetings = { "Get me out of this cage before the Keeper comes for his tithe." },
                Topics = { {
                        Id = "Free",
                        Label = "Hold still, I\'ll get you out.",
                        Action = "Free"
                    } }
            },
            Placed = {
                Farewell = "Keep your heads down when you hear it.",
                Greetings = { "Fuse is laid. When the mask takes him, I light it.", "Go on up. I\'ll know the moment." },
                Topics = { {
                        Label = "Will you be safe down here?",
                        Text = "Safer than up there. The blast goes up, into the altar, not down here."
                    } }
            }
        }
    },
    HammCamp = {
        Name = "Harold",
        Role = "Blastman",
        Farewell = "Keep your powder dry.",
        Greetings = { "Still breathing? Good. There\'s a charge in your pack.", "Saved you a charge. Don\'t hold it once it\'s lit." },
        Topics = { {
                Label = "How do the charges work?",
                Text = "Light it on your turn and throw it at the lot of them. It won\'t finish anything, but it hits every one of them."
            }, {
                Label = "What happened to the Hold?",
                Text = "The chant\'s stopped. The ones under the masks will wake up not knowing where they are. That\'s their problem now."
            }, {
                Label = "Why come with us?",
                Text = "Thirty years I blasted rock for other people. Figured I\'d blast something worth it for once."
            } }
    }
};

return v1;