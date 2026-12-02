-- Decompiled with Potassium's decompiler.

local u1 = {
    Tiers = {
        Regular = { 1, 15, 40, 80, 150 },
        Boss = { 1, 3, 6, 10, 15 },
        Rare = { 1, 2, 4, 7, 10 }
    },
    TierNames = { "First Blood", "Studied", "Known", "Hunted", "Bane" },
    TierGlyphs = { "rbxassetid://107317244797656", "rbxassetid://74184047898905", "rbxassetid://114274303430552", "rbxassetid://100690556648848", "rbxassetid://129468357280002" },
    Bane = {
        Dealt = 0.05,
        Taken = 0.05
    },
    Zones = { {
            Id = "Grimwood",
            Name = "The Grimwood"
        }, {
            Id = "HollowBelow",
            Name = "The Hollow Below"
        } },
    Icons = {
        SorrelLucid = "rbxassetid://88161434546695",
        DreadNothingEscapesMe = "rbxassetid://83271754337508",
        DreadPerfectPlan = "rbxassetid://107858885184486",
        DreadThoughtAndMemory = "rbxassetid://82897787214150",
        SableForesight = "rbxassetid://127660795776009",
        SableHoard = "rbxassetid://133332596003798",
        SableSolved = "rbxassetid://119349576157662",
        SableThreeMoves = "rbxassetid://131047857423659",
        SorrelLucidMoments = "rbxassetid://110200762838829",
        SorrelSickness = "rbxassetid://95695884352436",
        DartGobBigPuff = "rbxassetid://82674689669342",
        DartGobDart = "rbxassetid://125797485360540",
        DartGobDirtyDarts = "rbxassetid://75738686443091",
        DartGobJustABush = "rbxassetid://112147636017852",
        DartGobPincushion = "rbxassetid://83514102501533",
        DartGobSleepy = "rbxassetid://131074144058457",
        GoblinAnkleStab = "rbxassetid://115566540641517",
        GoblinBadBlood = "rbxassetid://137429753182604",
        GoblinBigSwing = "rbxassetid://117489926363876",
        GoblinHoldStill = "rbxassetid://98382302523742",
        GoblinInDisguise = "rbxassetid://121840561405196",
        GoblinSecondGoblin = "rbxassetid://121796824199422",
        GoblinSurprise = "rbxassetid://116470892831753",
        GoblinTimber = "rbxassetid://90985833920497",
        GrubBigSquish = "rbxassetid://76607821312047",
        GrubBoarCharge = "rbxassetid://137644941340280",
        GrubGoblinToss = "rbxassetid://88464410528954",
        GrubLittleBuddies = "rbxassetid://84309125629630",
        GrubLogSweep = "rbxassetid://107318634338626",
        GrubSnackBreak = "rbxassetid://96293735303088",
        GrubThickSkull = "rbxassetid://104875576483228",
        GutBanner = "rbxassetid://103847642654075",
        GutHogWild = "rbxassetid://72491816490961",
        GutHorn = "rbxassetid://95801530597622",
        GutOrders = "rbxassetid://119627205379333",
        GutRideBy = "rbxassetid://133540233451443",
        GutSnortinMad = "rbxassetid://111584973664114",
        GutThrownOff = "rbxassetid://92319528365706",
        GutWarboss = "rbxassetid://102162229136923",
        PotGobFindersKeepers = "rbxassetid://126825248533672",
        PotGobJunkToss = "rbxassetid://123076838414013",
        PotGobPanSmack = "rbxassetid://106589736793099",
        PotGobPotHead = "rbxassetid://135516331733739",
        PotGobPotHelmet = "rbxassetid://122565982240792",
        ShamanButterfingers = "rbxassetid://134374898725306",
        ShamanHidesBehindFriends = "rbxassetid://98104826151831",
        ShamanMumboJumbo = "rbxassetid://103268778142257",
        ShamanSmashedBag = "rbxassetid://82143167739382",
        ShamanSwigIt = "rbxassetid://130322982843985",
        ShamanTasteTest = "rbxassetid://128740467247689",
        ShamanThrowPotion = "rbxassetid://97931507853487",
        SnatchGobDuck = "rbxassetid://92708400652643",
        SnatchGobLoosePurse = "rbxassetid://113616438246516",
        SnatchGobPickpocket = "rbxassetid://80856654489699",
        SnatchGobSlippery = "rbxassetid://106132829582395",
        SnatchGobSnipAndRun = "rbxassetid://117346863522176",
        VaneBlindSide = "rbxassetid://114154854086569",
        DreadRagsOfTheFallen = "rbxassetid://91493201756328",
        DreadSecondDuel = "rbxassetid://82817633671738",
        UndercoilQuill = "rbxassetid://73260388390617",
        UndercoilQuillWind = "rbxassetid://138810133574222",
        VaelPuppetStrings = "rbxassetid://79538777222457",
        VaelRuneStorm = "rbxassetid://81588156726481",
        VaelSoulSiphon = "rbxassetid://71903951465987",
        Rage = "rbxassetid://94162210705073",
        ThaneShieldWall = "rbxassetid://83945408091734",
        PackBorn = "rbxassetid://113121704529752",
        YoungBlood = "rbxassetid://103716398212712",
        TheHunt = "rbxassetid://73636751446749",
        Unbowed = "rbxassetid://105258673952155",
        PursuerTrail = "rbxassetid://76417894667848",
        LamplessUnseen = "rbxassetid://86456922662688",
        Feral = "rbxassetid://98983114352222",
        TasteOfBlood = "rbxassetid://138123139226068",
        NightBlooded = "rbxassetid://131530151417845",
        Carrion = "rbxassetid://79427133152657",
        PickTheWounded = "rbxassetid://78124716127628",
        SoulDrain = "rbxassetid://95501721991693",
        Ambush = "rbxassetid://109459974275107",
        BarrowBoundDead = "rbxassetid://75748668118854",
        BarrowWrathful = "rbxassetid://73375118505985",
        Blindsight = "rbxassetid://140356177471895",
        BoneWard = "rbxassetid://73767399345931",
        CraybackCrush = "rbxassetid://107123492413246",
        CraybackCutter = "rbxassetid://129940091412232",
        CraybackSiltSweep = "rbxassetid://137418387445000",
        DelverGraveDirt = "rbxassetid://98581748563096",
        DelverPickSwing = "rbxassetid://84293709454640",
        DelverPinPry = "rbxassetid://124242387107601",
        SiltGaffHook = "rbxassetid://128377623949906",
        SiltSpikeThrust = "rbxassetid://100741651127148",
        EdgeboundHunger = "rbxassetid://94274610951821",
        DelverRootLash = "rbxassetid://123582622850912",
        ThornseerDrip = "rbxassetid://138861487607868",
        DreadLurkingRoot = "rbxassetid://95271332452481",
        DreadSpreadingMoss = "rbxassetid://99053492043600",
        DreadTwoRoots = "rbxassetid://133710749724763",
        Hardshell = "rbxassetid://97585139182018",
        KinOfTheDeep = "rbxassetid://116597045230448",
        LeechBite = "rbxassetid://128619315757447",
        LeechFrenzy = "rbxassetid://101009678258511",
        LeechLatch = "rbxassetid://96240558497963",
        LeechScent = "rbxassetid://90270299705536",
        LeechThinBlood = "rbxassetid://77525386618567",
        LurecrawlerAmbushDrop = "rbxassetid://139039401863696",
        LurecrawlerGnash = "rbxassetid://86390560686267",
        LurecrawlerLure = "rbxassetid://111681003420636",
        MaskSplits = "rbxassetid://80333732796149",
        MirejawChurn = "rbxassetid://90928972817566",
        MirejawGulp = "rbxassetid://80016732579334",
        MirejawSpit = "rbxassetid://90073706036310",
        MurkwyrmCall = "rbxassetid://87555550453967",
        MurkwyrmCrush = "rbxassetid://110874252787711",
        MurkwyrmFlood = "rbxassetid://104012926069429",
        MurkwyrmTailLash = "rbxassetid://118075476111313",
        OssRaiseChant = "rbxassetid://89146773605026",
        OssReap = "rbxassetid://132799136838644",
        OssSentence = "rbxassetid://90852830120089",
        OssSentenceFall = "rbxassetid://109337120313534",
        OssWideReap = "rbxassetid://108246464655477",
        Overgrowth = "rbxassetid://80807264489972",
        Rewoven = "rbxassetid://121156828259934",
        RootedInPlace = "rbxassetid://73059538710367",
        SharedVeins = "rbxassetid://71905940453511",
        ShieldedByKin = "rbxassetid://88749838258602",
        SnapjawEyes = "rbxassetid://114262571758631",
        SnapjawSnap = "rbxassetid://110887029975142",
        StillWater = "rbxassetid://87703575611886",
        TendrilBloom = "rbxassetid://91060776820710",
        TendrilGrasp = "rbxassetid://111923517265683",
        TendrilLash = "rbxassetid://108970679593228",
        UndercoilBite = "rbxassetid://120070590286168",
        UndercoilCoil = "rbxassetid://129223134678507",
        UndercoilConstrict = "rbxassetid://124893961282838",
        UndercoilDevour = "rbxassetid://122743175243219",
        UndercoilDevourWind = "rbxassetid://118677927490728",
        UndercoilGaze = "rbxassetid://130336898816003",
        UndercoilGazeWind = "rbxassetid://130336898816003",
        UndercoilVenom = "rbxassetid://91520602932861",
        UndercoilVenomWind = "rbxassetid://91520602932861",
        VaelChains = "rbxassetid://117043506668772",
        VaelGaze = "rbxassetid://121566273447704",
        VaelHexBolt = "rbxassetid://138860622446793",
        VaelVenom = "rbxassetid://85543973979310",
        VeinheartSapSpit = "rbxassetid://105843393797220",
        VeinheartVeinPulse = "rbxassetid://83301704295724",
        WraithGrip = "rbxassetid://105975737257204",
        WraithReflection = "rbxassetid://87145743885096",
        WraithStillSurface = "rbxassetid://106336066110185",
        WraithUndertow = "rbxassetid://85659129006952",
        WyrmDeathRoll = "rbxassetid://90008989980020",
        WyrmDragUnder = "rbxassetid://115425823436014",
        ChiefStrike = "rbxassetid://114184538915862",
        ChiefTakeThem = "rbxassetid://96407245310281",
        ChiefWardHum = "rbxassetid://137313720798799",
        ChiefRiposte = "rbxassetid://128810024850014",
        ChiefCallTheCrew = "rbxassetid://112328572959219",
        ChiefShatterWard = "rbxassetid://85304671598553",
        StolenWard = "rbxassetid://105687787738711",
        BanditPassive = "rbxassetid://98933207187113",
        Barkward = "rbxassetid://88868951140144",
        BearBite = "rbxassetid://131820199883322",
        BearRoar = "rbxassetid://83389438701926",
        BearStrike = "rbxassetid://127424692582237",
        BlightBolt = "rbxassetid://87942317935630",
        BridgeTrollBoulder = "rbxassetid://107320554683333",
        BridgeTrollBreaker = "rbxassetid://101123829694989",
        BridgeTrollHide = "rbxassetid://120118224188484",
        BridgeTrollShakedown = "rbxassetid://78274976487232",
        BridgeTrollSmash = "rbxassetid://72462533237898",
        CrownOfSpores = "rbxassetid://104562934307524",
        CudgelSlam = "rbxassetid://83490996488296",
        DireWolfBite = "rbxassetid://119951632939642",
        DireWolfHamstring = "rbxassetid://134792768659987",
        DireWolfHowl = "rbxassetid://96229043504970",
        DireWolfPounce = "rbxassetid://78250517813522",
        DireWolfUnchained = "rbxassetid://120139421065092",
        Feint = "rbxassetid://109164773451450",
        GriefOfTheGrove = "rbxassetid://98452069707488",
        GrizzleClawAndIron = "rbxassetid://71528550436055",
        GrizzleHiveHurl = "rbxassetid://140304155330930",
        GrizzleMaul = "rbxassetid://94087663011331",
        GrizzleOldBellow = "rbxassetid://107704511552080",
        GrizzleWoundedFury = "rbxassetid://73194191317616",
        Groundbreaker = "rbxassetid://98807237868725",
        HollowBolt = "rbxassetid://133783483301773",
        LanternBolt = "rbxassetid://88065502980934",
        LanternsJudgement = "rbxassetid://92681165935199",
        MendTheGrove = "rbxassetid://107577546717962",
        MotherClutchBurst = "rbxassetid://104952574524546",
        MotherCocoon = "rbxassetid://83844390461892",
        MotherFangStrike = "rbxassetid://131973759332272",
        MotherSilkSnare = "rbxassetid://117091275751133",
        MotherVenomSpray = "rbxassetid://84532727825443",
        OreHide = "rbxassetid://104541965804532",
        PackHunter = "rbxassetid://71015172194789",
        PuffcapLastBreath = "rbxassetid://137647436590478",
        PuffcapMend = "rbxassetid://139789840522311",
        PuffcapPuff = "rbxassetid://80480585103818",
        RallyCry = "rbxassetid://115675886612707",
        RavenEyeRake = "rbxassetid://139598070408527",
        RavenGale = "rbxassetid://93862599971564",
        RavenPeck = "rbxassetid://127317208343814",
        RockmiteSnip = "rbxassetid://93617421286947",
        RootmawBurrow = "rbxassetid://135679257897913",
        RootmawCallBrood = "rbxassetid://82200485433511",
        RootmawCaveIn = "rbxassetid://72568047573796",
        RootmawGorge = "rbxassetid://76731665995587",
        RootmawLightsOut = "rbxassetid://76410039284337",
        RootmawMaw = "rbxassetid://83380746592348",
        Rootsnare = "rbxassetid://120206532877558",
        SnapperShellUp = "rbxassetid://78673625368178",
        SnapperShelter = "rbxassetid://115310726383629",
        SnapperSnap = "rbxassetid://119368828146526",
        SpiderBite = "rbxassetid://139591706899127",
        SpiderSwipe = "rbxassetid://137076569097682",
        StagBellow = "rbxassetid://130041366857657",
        StagCharge = "rbxassetid://71232910524220",
        StagGore = "rbxassetid://80584289519805",
        Stoneshell = "rbxassetid://117100128616340",
        TheLastLight = "rbxassetid://95213723735806",
        ThickHide = "rbxassetid://110589160349224",
        Thrust = "rbxassetid://124164728227540",
        Trample = "rbxassetid://134287767530515",
        Venomous = "rbxassetid://83424040919970",
        DenMotherFury = "rbxassetid://73375118505985",
        GoldenSkittish = "rbxassetid://107892081144494",
        GoldenBound = "rbxassetid://78250517813522",
        WellDragDown = "rbxassetid://123217526462492",
        WolfBite = "rbxassetid://128161350542649",
        WolfSwipe = "rbxassetid://78449396736227",
        GoblinPickpocket = "rbxassetid://96923939727336",
        StickyFingers = "rbxassetid://73110931769131",
        GoblinJab = "rbxassetid://79217873244332",
        GoblinSkewer = "rbxassetid://91545165558688",
        GoblinBrace = "rbxassetid://138282189492600",
        GoblinLoose = "rbxassetid://78774960401768",
        GoblinTakeAim = "rbxassetid://128270505016035",
        GoblinAimedShot = "rbxassetid://107008638594191",
        GoblinVolley = "rbxassetid://118970844955110",
        GoblinSkullBolt = "rbxassetid://95646233663070",
        GoblinMend = "rbxassetid://101928366563820",
        GoblinRattle = "rbxassetid://103464534089449",
        GoblinHack = "rbxassetid://120980256723024",
        GoblinCleave = "rbxassetid://140194056070031",
        GoblinBellow = "rbxassetid://102021848110017",
        GoblinKingSmash = "rbxassetid://76542543685452",
        GoblinKingBellyFlop = "rbxassetid://84317034021921",
        GoblinKingTax = "rbxassetid://94292760666093",
        GoblinKingHorde = "rbxassetid://101408380995710",
        GoblinKingFeast = "rbxassetid://107500364639416",
        WickmothWingBuffet = "rbxassetid://100858729529422",
        WickmothDrawnToLight = "rbxassetid://89889069684081",
        WickmothDustFlurry = "rbxassetid://94639447377404",
        GlowDrunk = "rbxassetid://136517712568982",
        LampwhelkShellBash = "rbxassetid://103191594047459",
        LampwhelkSnuff = "rbxassetid://81448830984729",
        LampwhelkSlimeSpit = "rbxassetid://107219763838318",
        LampFed = "rbxassetid://134733335409963",
        MawHexSpark = "rbxassetid://127933668796854",
        MawVenomBrand = "rbxassetid://79157231115415",
        MawBoneOffering = "rbxassetid://129267671848097",
        RiteChant = "rbxassetid://137930705702916",
        MawLanternCrack = "rbxassetid://86526878444686",
        MawShelterRite = "rbxassetid://140225268292485",
        MawGloomlight = "rbxassetid://127039540944084",
        LastLight = "rbxassetid://98046841861957",
        MawFangCut = "rbxassetid://81027817485716",
        MawCoilLunge = "rbxassetid://117003763096850",
        MawTwinHook = "rbxassetid://108020777251205",
        MawRite = "rbxassetid://113868068384591",
        ForemanPickStrike = "rbxassetid://127265702817427",
        ForemanLampMark = "rbxassetid://108045174044079",
        ForemanCaveIn = "rbxassetid://103241368720469",
        ForemanShiftChange = "rbxassetid://134132139195149",
        ForemanSapSurge = "rbxassetid://100671480330634",
        ForemanUndertow = "rbxassetid://89457727887477",
        ForemanOldShoring = "rbxassetid://129332949950662",
        Tethered = "rbxassetid://97159774856481",
        ForemanLampStrike = "rbxassetid://127256827514218",
        ForemanRootMaul = "rbxassetid://135063605119925",
        ShiftOrders = "rbxassetid://132308822056077",
        HeartBulbs = "rbxassetid://79435979749360",
        DreadBlackCandle = "rbxassetid://89173053803741",
        DreadDeepRoots = "rbxassetid://74143001149663",
        DreadDoubleShift = "rbxassetid://114075158646158",
        DreadFireOnTheWall = "rbxassetid://123835442989169",
        DreadHeartwood = "rbxassetid://132214678088336",
        DreadInterest = "rbxassetid://122274945947639",
        DreadLurkerArm = "rbxassetid://106682775683006",
        DreadMarkOfBone = "rbxassetid://92421616370553",
        DreadRegrowth = "rbxassetid://134715243728256",
        DreadRunItDown = "rbxassetid://103997487339092",
        DreadSecondCircle = "rbxassetid://128777261585014",
        DreadSentenceOfMany = "rbxassetid://123201999803120",
        DreadSpotted = "rbxassetid://73292364312588",
        DreadStickyHoney = "rbxassetid://135151602539576",
        DreadPassTheStone = "rbxassetid://132604284018165",
        DreadPackInTheDark = "rbxassetid://84835955359756",
        DreadSwarmSeason = "rbxassetid://75780407274125",
        DreadBroodClutch = "rbxassetid://97119985444425",
        DreadDebtCollector = "rbxassetid://109699181113262",
        DreadCrossStitch = "rbxassetid://89754665632831",
        DreadHeirToTheCrown = "rbxassetid://74776107341963",
        DreadTwinJudgement = "rbxassetid://116566861499546",
        DreadTripleShift = "rbxassetid://78706085856122",
        DreadMarrowDeep = "rbxassetid://117975436225299",
        DreadTwoLurkers = "rbxassetid://128898150953486",
        DreadGloamjawLeads = "rbxassetid://130119232140424",
        DreadTwinDrip = "rbxassetid://132786463747768",
        DreadBlackSunRite = "rbxassetid://106368304215421",
        BlackSunTotality = "rbxassetid://89173053803741",
        BlackSunTethers = "rbxassetid://128777261585014",
        DreadStoneBearer = "rbxassetid://75670137466274",
        DreadThirdJaw = "rbxassetid://71241477274180",
        Flares = "rbxassetid://73502755762280",
        Tithes = "rbxassetid://98367118531939",
        Tolls = "rbxassetid://90168817417071",
        DreadDoubleTithe = "rbxassetid://108936437087273",
        DreadUnfreedRise = "rbxassetid://120782911191156",
        MaskTakesHim = "rbxassetid://98014580228923",
        TitheBound = "rbxassetid://128565616515673",
        ChasmLeashed = "rbxassetid://119894720534834",
        ChasmUnleashed = "rbxassetid://110842351450773",
        ChasmSharedTithe = "rbxassetid://88306637477249",
        NothingLeftToHold = "rbxassetid://87438766141790",
        StarvedHunts = "rbxassetid://87018917099441",
        StarvedRegrowth = "rbxassetid://84076614239837",
        StarvedPallFed = "rbxassetid://115253748124718",
        StarvedRavenous = "rbxassetid://138419728633190",
        DrilledPair = "rbxassetid://76897958316891",
        DreadShortLeash = "rbxassetid://89025887791582",
        DreadFromTheChasm = "rbxassetid://129001338183012"
    },
    Traits = {
        Ambush = "Gloamkin",
        Carrion = "Corvin",
        PickTheWounded = "Corvin",
        SoulDrain = "Revenant",
        Feral = "Vargr",
        TasteOfBlood = "Vargr",
        NightBlooded = "Vespertil",
        PursuerTrail = "Dread 10",
        BoneWard = "Every lit mark",
        KnellToll = "End of each turn",
        KnellPhaseShift = "At half health",
        BarrowBoundDead = "When struck",
        BarrowWrathful = "At 25% health",
        BarrowRises = "At half health",
        BarrowRaise = "While the lantern stands",
        ChasmLeashed = "While the Keeper stands",
        ChasmUnleashed = "If the Keeper falls first",
        ChasmSharedTithe = "Every Tithe",
        NothingLeftToHold = "If Chasmjaw falls first",
        DreadShortLeash = "Dread 8",
        SorrelLucidMoments = "At 75%, 50% and 25%",
        SorrelSickness = "Every second round",
        SableForesight = "Each round",
        SableSolved = "Third use of a skill",
        SableHoard = "Per stolen buff",
        SableThreeMoves = "At half health",
        SableCalledIt = "Dread 8",
        DreadThoughtAndMemory = "Dread 15",
        DreadNothingEscapesMe = "Dread 30",
        DreadPerfectPlan = "Dread 45",
        DreadFromTheChasm = "Dread 15",
        MaskSplits = "At half health",
        MawRite = "Every Mawsworn",
        RiteChant = "Every move",
        LastLight = "When it dies",
        EelGalvanicArc = "After Charging",
        StormGalvanicArc = "After Charging",
        ThrallFlareRelease = "After Flaring",
        ChiefArchersOnTheWall = "Opening move",
        VaneBoltsFromTheRampart = "Opening move",
        VaneCapeOff = "At half health",
        VaneStandCall = "Dread 8",
        DreadRagsOfTheFallen = "Dread 15",
        DreadSecondDuel = "Dread 30",
        DreadPassTheStone = "Dread 30",
        DreadPackInTheDark = "Dread 30",
        DreadSwarmSeason = "Dread 30",
        DreadBroodClutch = "Dread 30",
        DreadDebtCollector = "Dread 30",
        DreadCrossStitch = "Dread 30",
        DreadHeirToTheCrown = "Dread 30",
        DreadTwinJudgement = "Dread 30",
        DreadTripleShift = "Dread 30",
        DreadMarrowDeep = "Dread 30",
        DreadTwoLurkers = "Dread 30",
        DreadGloamjawLeads = "Dread 30",
        DreadTwinDrip = "Dread 30",
        DreadBlackSunRite = "Dread 45",
        BlackSunTotality = "Every round",
        BlackSunTethers = "Aim at a knot",
        DreadStoneBearer = "Dread 8",
        DreadFireOnTheWall = "Dread 15",
        DireWolfEclipse = "Dread 8",
        DreadRunItDown = "Dread 15",
        GrizzleRobTheHive = "Dread 8",
        DreadStickyHoney = "Dread 15",
        MotherEggSac = "Dread 8",
        MotherDrink = "Dread 15",
        BridgeTrollNetCast = "Dread 8",
        DreadInterest = "Dread 15",
        WickerThreadTheNeedle = "Dread 8",
        DreadBlackCandle = "Dread 15",
        GoblinKingCrownToss = "Dread 8",
        GoblinKingLastBanquet = "Dread 15",
        MonarchGraft = "Dread 8",
        DreadHeartwood = "Dread 15",
        DreadDoubleShift = "Dread 8",
        DreadDeepRoots = "Dread 15",
        DreadMarkOfBone = "Dread 8",
        DreadSentenceOfMany = "Dread 15",
        DreadLurkerArm = "Dread 8",
        DreadSpotted = "Dread 15",
        DreadRegrowth = "Dread 8",
        DreadThirdJaw = "Dread 15",
        GloamjawBile = "Dread 15",
        UndercoilBlightwater = "Dread 8",
        DreadSecondCircle = "Dread 15",
        DireWolfMoonhowl = "Opening move",
        GrizzleShakeTheHives = "Opening move",
        BridgeTrollTollDue = "Opening move",
        WickerBramblewild = "Opening move",
        MotherBroodCeiling = "Opening move",
        MonarchGroveWakes = "Opening move",
        StickyFingers = "After two steals",
        LooseChange = "When struck",
        Riddler = "Three answers",
        RiddleAnswer = "When struck",
        ChiefShatterWard = "At 40% health",
        MotherClutchBurst = "Once badly hurt",
        DireWolfUnchained = "At half health",
        DireWolfCircle = "Once Unchained",
        GrizzleWoundedFury = "Once badly hurt",
        RootmawLightsOut = "At half health",
        BridgeTrollHide = "Every turn",
        TheLastLight = "If the Colossus falls",
        GriefOfTheGrove = "If the Monarch falls",
        PuffcapLastBreath = "When it dies",
        LooseKnot = "When struck",
        Overgrowth = "Every turn",
        StillWater = "When struck",
        LeechScent = "Under half health",
        GlowDrunk = "In the Glow",
        LampFed = "While a hero is Hushed",
        Hardshell = "First hit each round",
        SharedVeins = "Every round",
        ShieldedByKin = "While kin stand",
        KinOfTheDeep = "When struck down",
        Rewoven = "When it falls",
        DenMotherFury = "When a wolf falls",
        GoldenBound = "From its 2nd turn",
        GoldenSkittish = "On its 4th turn",
        WickerBargain = "At 70% health",
        LightTheCandle = "At 35% health",
        TheUnmaking = "When the candle burns out"
    },
    Custom = {
        Ambush = {
            Name = "Ambush",
            Description = "His first attack each fight deals 10% more damage."
        },
        Carrion = {
            Name = "Carrion",
            Description = "Deals 20% more damage to heroes below half health."
        },
        PickTheWounded = {
            Name = "Pick the Wounded",
            Description = "The first time each hero drops below half health, his crow dives at them for 3 damage and 2 stacks of {@Bleed}."
        },
        SoulDrain = {
            Name = "Soul Drain",
            Description = "Heals for 6% of the damage he deals."
        },
        Feral = {
            Name = "Feral",
            Description = "Has 3% more crit chance."
        },
        TasteOfBlood = {
            Name = "Taste of Blood",
            Description = "After he lands a crit, his attacks on his next turn deal 15% more damage."
        },
        NightBlooded = {
            Name = "Night-Blooded",
            Description = "At night he deals 10% more damage and takes 5% less."
        },
        BarrowBoundDead = {
            Name = "Bound Dead",
            Description = "His Barrow Knight and Barrow Marksman can\'t be struck. Hurting him wears down their soul threads, and one whose thread breaks is gone for 2 of his turns."
        },
        BarrowWrathful = {
            Name = "Wrathful",
            Description = "Gains {@Frenzy}, and his dead strike twice on every command."
        },
        PuffcapLastBreath = {
            Name = "Last Breath",
            Description = "Bursts as it dies, leaving {@Poison} on every hero who isn\'t holding {@Guard}."
        },
        DenMotherFury = {
            Name = "Mother\'s Fury",
            Description = "Every wolf that falls in front of her gives her {@Frenzy}: 15 more damage each, up to 60."
        },
        GoldenBound = {
            Name = "Bound",
            Description = "From its second turn it may leap aside, gaining 25 dodge chance until its next turn."
        },
        GoldenSkittish = {
            Name = "Skittish",
            Description = "Bolts on its fourth turn and takes its treasure with it. No XP and no loot if it gets away."
        }
    },
    Names = {
        BanditPassive = "Safety in Numbers"
    },
    Hidden = {
        GoblinTimberWindup = true,
        GrubBigSquishWindup = true,
        DartGobBigPuffWindup = true,
        GutHogWildWindup = true,
        ChasmClimb = true,
        ChasmDrop = true,
        DreadEclipse = true,
        DreadEggSac = true,
        DreadNetCast = true,
        DreadLastBanquet = true,
        GoblinKingBanquetFeast = true,
        MotherCocoonFeed = true,
        JudgementStrike = true,
        GroundbreakerSlam = true,
        Staggered = true,
        StarvedMaulGrab = true,
        StarvedDevourBite = true,
        BruteSkullCrackWindup = true,
        XbowTakeAim = true,
        VaneRideDown = true,
        VaneStandCombo = true,
        SorrelTalonExtra = true,
        SableTalonsExtra = true,
        SorrelSorrowcry = true,
        SableDive = true,
        SablePlan = true,
        MurderDeliver = true
    },
    TableLabels = {
        OreGems = "Gemstone",
        RewardGear = "A piece of gear",
        CaravanBonus = "Caravan cargo"
    },
    ItemGlyphs = {
        Coin = "rbxassetid://98656745014531",
        Star = "rbxassetid://113829711181625",
        Material = "rbxassetid://102048177757354",
        Weapons = "rbxassetid://115991272979754",
        OffHand = "rbxassetid://84927873599356",
        Helmets = "rbxassetid://106585904765130",
        Chest = "rbxassetid://79460536644773",
        Legs = "rbxassetid://98826240512881",
        Boots = "rbxassetid://121941068442913",
        Rings = "rbxassetid://133394543074637",
        Earrings = "rbxassetid://83127640060706",
        Back = "rbxassetid://110918704132035",
        Neck = "rbxassetid://70544265590173",
        Waist = "rbxassetid://82256923275226",
        Titles = "rbxassetid://80208947611742",
        Potions = "rbxassetid://118963889061740"
    },
    Order = {
        "Wolf",
        "Moss Warden",
        "Spider",
        "Spiderling",
        "Well Spider",
        "Bear",
        "Carrion Raven",
        "Silvereye",
        "Raven Sister",
        "Puffcap",
        "Ring Host",
        "Mossback Snapper",
        "Knurling",
        "Hollowed Stag",
        "Golden Stag",
        "Lookout Captain",
        "Bandit Brute",
        "Bandit Cutthroat",
        "Bandit Crossbowman",
        "Trapper",
        "Grim Huntsman",
        "Huntsman\'s Wolf",
        "Snatch Gob",
        "Pot Gob",
        "Dart Gob",
        "Brew Gob",
        "Tall Gob",
        "Grub Gob",
        "Goblin Swindler",
        "Wizard",
        "Shrinekeeper",
        "The Hermit",
        "Rockmite",
        "Dire Wolf",
        "Den Mother",
        "Mother Spider",
        "Old Grizzle",
        "Bridge Troll",
        "Vane the Red",
        "Warboss Gutsnort",
        "Goblin King",
        "Cairn Whelp",
        "Shieldthane",
        "Young Bearsark",
        "Hornblower",
        "Hrolf",
        "Rootmaw",
        "Hollow Monarch",
        "Blightroot Colossus",
        "Wickermother",
        "Twine-Bound Thrall",
        "Lost Fencer",
        "The Starved",
        "The Ember-Eater",
        "Sorrel",
        "Sable",
        "Murder Raven",
        "Lurecrawler",
        "Brood-Mother",
        "Rootbound Delver",
        "Bellwarden",
        "The Lampless",
        "Amberback Thrall",
        "Mawsworn Acolyte",
        "Mawsworn Warden",
        "Mawsworn Fang",
        "The Ossarch",
        "The Tithe-Keeper",
        "Chasmjaw",
        "The Rootbound Foreman",
        "Blightroot Tendril",
        "Mirethirst Leech",
        "Stillwater Wraith",
        "Wickmoth",
        "Lampwhelk",
        "Silt Crayback",
        "Lanternback Eel",
        "Stormback Eel",
        "Veinheart",
        "Murkwyrm",
        "Thornseer",
        "Undercoil",
        "Magister Vael",
        "The Black Sun",
        "The Barrow King",
        "The Knell",
        "The Stormslinger",
        "HexMaw"
    },
    Mobs = {
        Sorrel = {
            Kind = "Bird",
            Zone = "Grimwood",
            Where = "The Grimwood · The Heart Tree",
            Boss = true,
            Portrait = "rbxassetid://116641423089685",
            Lore = "One of two raven brothers who sought to become Elowen\'s apprentice and keep watch over the forest. She chose him. The blight took hold of him as the forest fell into chaos, and he still comes back to himself for moments at a time.",
            MoveOrder = { "SorrelTalon", "SorrelSweep", "SorrelSorrowcall", "SorrelLucid", "SorrelLucidMoments", "SorrelSickness" }
        },
        Sable = {
            Kind = "Bird",
            Zone = "Grimwood",
            Where = "The Grimwood · The Heart Tree",
            Boss = true,
            Portrait = "rbxassetid://84799708015832",
            Lore = "Sorrel\'s twin. Elowen passed him over because she saw greed in him. When the blight took his brother he knew how to stop it and did nothing, then took the Heart Tree\'s crown for himself. He studies every fighter he faces and keeps whatever his ravens steal.",
            MoveOrder = { "SableMurder", "SableTalons", "SableStoop", "SableRot", "SableGale", "SableForesight", "SableSolved", "SableHoard", "SableThreeMoves", "SableCalledIt", "DreadThoughtAndMemory", "DreadNothingEscapesMe", "DreadPerfectPlan" },
            Extra = { "SableCalledIt", "DreadThoughtAndMemory", "DreadNothingEscapesMe", "DreadPerfectPlan" }
        },
        ["Murder Raven"] = {
            Kind = "Bird",
            Zone = "Grimwood",
            Where = "Called by Sable",
            SummonOnly = true,
            Portrait = "rbxassetid://102006672760728",
            Lore = "One of the ravens that serve Sable. They take what they can from his enemies and carry it back to him.",
            MoveOrder = { "MurderSnatch" }
        },
        ["Snatch Gob"] = {
            Kind = "Goblin",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Portrait = "rbxassetid://128658326252737",
            Lore = "A hooded little cutpurse with a curved dagger and a sack on his hip. He snips and skips back out of reach, ducks behind his friends, and bolts once his pockets are full. Catch him first and the sack bursts.",
            MoveOrder = { "SnatchGobSnipAndRun", "SnatchGobPickpocket", "SnatchGobDuck", "StickyFingers", "SnatchGobSlippery", "SnatchGobLoosePurse" }
        },
        ["Pot Gob"] = {
            Kind = "Goblin",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Portrait = "rbxassetid://101403377726005",
            Lore = "A stubby brawler with a cooking pot for a helmet and a frying pan twice the size of his head. He bonks, headbutts and flings whatever junk is lying around, and gets braver every time another goblin drops.",
            MoveOrder = { "PotGobPanSmack", "PotGobPotHead", "PotGobJunkToss", "PotGobFindersKeepers", "PotGobPotHelmet" }
        },
        ["Dart Gob"] = {
            Kind = "Goblin",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Portrait = "rbxassetid://72435270540043",
            Lore = "A goblin dressed as a bush, with a long blowpipe and a bandolier of dirty darts. Nobody notices him until the first dart lands. When he takes a really big breath, hit him before he lets it out.",
            MoveOrder = { "DartGobDart", "DartGobPincushion", "DartGobSleepy", "DartGobBigPuff", "DartGobDirtyDarts", "DartGobJustABush" }
        },
        ["Brew Gob"] = {
            Kind = "Goblin",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Portrait = "rbxassetid://115373394315373",
            Lore = "Not a real shaman, just a goblin with a sack of stolen potions and a ladle he waves about. He doesn\'t know which bottle is which either, but the other goblins believe every word he chants.",
            MoveOrder = { "ShamanThrowPotion", "ShamanSwigIt", "ShamanTasteTest", "ShamanMumboJumbo", "ShamanHidesBehindFriends", "ShamanButterfingers", "ShamanSmashedBag" }
        },
        ["Tall Gob"] = {
            Kind = "Goblin",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Portrait = "rbxassetid://112868163976194",
            Lore = "Two goblins under one cloak, one on the other\'s shoulders. They pass for any other enemy in the fight until the first hit, then the top one swings a stolen greatsword. Drop him and the bottom one keeps coming with a knife.",
            MoveOrder = { "GoblinBigSwing", "GoblinTimber", "GoblinHoldStill", "GoblinSurprise", "GoblinAnkleStab", "GoblinInDisguise", "GoblinSecondGoblin", "GoblinBadBlood" }
        },
        ["Grub Gob"] = {
            Kind = "Goblin",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Portrait = "rbxassetid://126188213182407",
            Lore = "The biggest goblin anyone has seen, in a boar skull with a log for a club. He sweeps whole lines of heroes, throws smaller goblins at you, and when he crouches to jump, get out from under him.",
            MoveOrder = { "GrubLogSweep", "GrubGoblinToss", "GrubBigSquish", "GrubBoarCharge", "GrubSnackBreak", "GrubThickSkull", "GrubLittleBuddies" }
        },
        ["Goblin Swindler"] = {
            Kind = "Goblin",
            Zone = "Grimwood",
            Where = "The Shell Game",
            Portrait = "rbxassetid://122314940822058",
            Lore = "The dealer behind the crate, in a purple beret with a gold hoop in his ear. Catch him cheating and he fights for his sack: every hit knocks coins loose, he throws money at you and pays other goblins to jump in. Bring him down and the whole sack is yours.",
            MoveOrder = { "GoblinCoinToss", "GoblinSackSlam", "GoblinHireHelp", "LooseChange" }
        },
        ["Warboss Gutsnort"] = {
            Kind = "Goblin",
            Zone = "Grimwood",
            Where = "The Grimwood · The Goblin Fort",
            Portrait = "rbxassetid://110767475058953",
            Boss = true,
            Lore = "The one-eyed warboss of the goblin fort, riding a warthog with a worse temper than his. He points and the whole fort charges, and every hit on him or the hog only makes them madder. Knock him off and he fights on foot.",
            MoveOrder = { "GutRideBy", "GutOrders", "GutHorn", "GutHogWild", "GutBanner", "GutWarboss", "GutSnortinMad", "GutThrownOff" }
        },
        HexMaw = {
            Kind = "Horror",
            Zone = "Grimwood",
            Where = "The Grimwood · The Well Below",
            Boss = true,
            Lore = "The coven chained it in the well and fed it what they stitched. It wears the Thralls it could not finish as hands.",
            MoveOrder = { "HexMawStrungLarder", "HexMawRimSlam", "HexMawClaspedHammer", "HexMawHexbile", "HexMawGrip", "HexMawSwallow", "HexMawFeedWind", "HexMawFeed", "HexMawOpenMaw", "HexMawDevour" }
        },
        ["The Stormslinger"] = {
            Kind = "Humanoid",
            Zone = "Forest",
            Where = "Placeholder · Showdown",
            Boss = true,
            Portrait = "rbxassetid://100372484859915",
            Lore = "A gunslinger with a quick reload.",
            MoveOrder = { "SlingerQuickdraw", "SlingerTwinShot", "SlingerArcRound", "SlingerFanTheHammer", "SlingerThunderclap", "SlingerLiveWire", "SlingerStormbringer" }
        },
        ["The Knell"] = {
            Kind = "Undead",
            Zone = "HollowBelow",
            Where = "The Hollow Below · The Saintsmire",
            Boss = true,
            Lore = "The bell-ringer of the sealed chapel, who kept ringing after his head was gone. He carries the belfry on his back now.",
            MoveOrder = { "KnellBackhand", "KnellBellLash", "KnellHammerfall", "KnellGreatKnell", "KnellClapperSwing", "KnellToll", "KnellPhaseShift", "KnellSoulPeal" }
        },
        ["The Barrow King"] = {
            Kind = "Undead",
            Zone = "HollowBelow",
            Where = "The Hollow Below · The Sunken Barrow",
            Boss = true,
            Portrait = "rbxassetid://129174850620741",
            Lore = "A king buried with his court under the Hollow, who never let any of them rest. His knight and marksman still fight for him on threads of soul, and the lantern in his fist keeps every soul it takes.",
            MoveOrder = { "BarrowLash", "BarrowSpear", "BarrowSoulTheft", "BarrowRupture", "BarrowBulwark", "BarrowEmpower", "BarrowRises", "BarrowRaise" },
            Extra = { "BarrowBoundDead", "BarrowWrathful" }
        },
        ["The Rootbound Foreman"] = {
            Kind = "Rootbound",
            Zone = "HollowBelow",
            Where = "The Hollow Below · The Heart Chamber",
            Boss = true,
            Portrait = "rbxassetid://90656129457218",
            Lore = "He ran the delvers\' dig and ordered them down to the Heart. He reached it. The Heart grew into him, and he has kept the shifts going ever since.",
            MoveOrder = { "ForemanPickStrike", "ForemanCaveIn", "ForemanLampStrike", "ForemanShiftChange", "ForemanOldShoring", "ForemanRootMaul", "ForemanSapSurge", "ForemanUndertow", "Tethered", "ShiftOrders", "HeartBulbs", "DreadDoubleShift", "DreadDeepRoots", "DreadTripleShift" },
            Extra = { "DreadDoubleShift", "DreadDeepRoots", "DreadTripleShift" }
        },
        Chasmjaw = {
            Kind = "Beast",
            Zone = "HollowBelow",
            Where = "The Hollow Below · The Tithe Hold",
            Boss = true,
            Portrait = "rbxassetid://113976384026853",
            Lore = "A blind thing from the chasm behind the altar that hunted by sound. The Mawsworn lowered tithes into the chasm until it climbed out, then drove an iron bit through its mouth and chained it under the altar. The Keeper feeds it what the town pays.",
            MoveOrder = { "ChasmRend", "ChasmDrag", "ChasmSlam", "ChasmQuake", "ChasmBiteThrough", "ChasmLeashed", "ChasmUnleashed", "ChasmSharedTithe", "TitheScales", "DreadShortLeash", "DreadFromTheChasm" },
            Extra = { "DreadShortLeash", "DreadFromTheChasm" }
        },
        ["The Tithe-Keeper"] = {
            Kind = "Mawsworn",
            Zone = "HollowBelow",
            Where = "The Hollow Below · The Tithe Hold",
            Boss = true,
            Portrait = "rbxassetid://111052988736393",
            Lore = "The Hold\'s high priest. He collects Vael\'s tithe from the town in a bone censer, and the First Mask on his crown is what he answers to.",
            MoveOrder = { "KeeperTitheRite", "KeeperCenserSwing", "KeeperSmoke", "KeeperCollectDebt", "KeeperDebtFalls", "MaskTakesHim", "NothingLeftToHold", "KeeperMaw", "KeeperHungering", "TitheBound", "TitheScales", "MawRite", "DreadDoubleTithe", "DreadUnfreedRise" },
            Extra = { "KeeperTitheRite", "DreadDoubleTithe", "DreadUnfreedRise" }
        },
        ["The Ossarch"] = {
            Kind = "Mawsworn",
            Zone = "HollowBelow",
            Where = "The Hollow Below · The Bone Court",
            Boss = true,
            Portrait = "rbxassetid://90093588206499",
            Lore = "Vael\'s champion, the first delver to come back up wearing bone. He leads the chant with a scythe cut from a rib, and every mark the circle lights grows another plate over him.",
            MoveOrder = { "BoneWard", "OssReap", "OssWideReap", "OssSentence", "OssSentenceFall", "OssRaiseChant", "MaskSplits", "MawRite", "DreadMarkOfBone", "DreadSentenceOfMany", "DreadMarrowDeep" },
            Extra = { "DreadMarkOfBone", "DreadSentenceOfMany", "DreadMarrowDeep" }
        },
        ["Mawsworn Acolyte"] = {
            Kind = "Mawsworn",
            Zone = "HollowBelow",
            Where = "The Hollow Below",
            Portrait = "rbxassetid://107160858109237",
            Lore = "A delver who went down after the serpent and came back sworn to it. Behind the bone mask it never stops chanting.",
            MoveOrder = { "MawHexSpark", "MawVenomBrand", "MawBoneOffering", "RiteChant", "MawRite" }
        },
        ["Mawsworn Warden"] = {
            Kind = "Mawsworn",
            Zone = "HollowBelow",
            Where = "The Hollow Below",
            Portrait = "rbxassetid://102891129360041",
            Lore = "It carries a caged lantern on a pole and stands over the chanters. When it falls, the lantern breaks on the circle, and the light goes into the Rite.",
            MoveOrder = { "MawLanternCrack", "MawShelterRite", "MawGloomlight", "LastLight", "MawRite" }
        },
        ["Mawsworn Fang"] = {
            Kind = "Mawsworn",
            Zone = "HollowBelow",
            Where = "The Hollow Below",
            Portrait = "rbxassetid://86757356505508",
            Lore = "The youngest of the sworn, with two knives filed to fangs. It brands its prey, then pins them in the circle.",
            MoveOrder = { "MawFangCut", "MawCoilLunge", "MawTwinHook", "MawRite" }
        },
        ["Mawsworn Coilhook"] = {
            Kind = "Mawsworn",
            Zone = "HollowBelow",
            Where = "The Hollow Below",
            Portrait = "",
            Lore = "A sworn fighter with a bone glaive hooked at the back. It drags heroes out of their guard and stands over the chanters.",
            MoveOrder = { "MawFangReap", "MawHookHaul", "MawCoilSweep", "MawFeedCoil", "SwornReach", "MawRite" }
        },
        ["Goblin King"] = {
            Kind = "Goblin",
            Zone = "Grimwood",
            Where = "The Grimwood · The King\'s Hall",
            Boss = true,
            Portrait = "rbxassetid://119823094779218",
            Lore = "A fat warlord in a crown of chalk and stolen gold. He taxes everyone who passes, crushes anyone who refuses, and calls the whole warren when the fight turns.",
            MoveOrder = { "GoblinKingSmash", "GoblinKingBellyFlop", "GoblinKingTax", "GoblinKingHorde", "GoblinKingFeast", "GoblinKingCrownToss", "GoblinKingLastBanquet", "DreadHeirToTheCrown" },
            Extra = { "GoblinKingCrownToss", "GoblinKingLastBanquet", "DreadHeirToTheCrown" }
        },
        Wolf = {
            Kind = "Beast",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Portrait = "rbxassetid://133368494253937",
            Lore = "Lean grey timber wolves that run the Grimwood in packs.",
            MoveOrder = { "WolfSwipe", "WolfBite", "WolfHowl", "PackHunter" }
        },
        Spider = {
            Kind = "Arachnid",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Portrait = "rbxassetid://70615011297731",
            Lore = "Striped hunting spiders that run their prey down instead of waiting in a web.",
            MoveOrder = { "SpiderSwipe", "SpiderBite", "Venomous" }
        },
        Spiderling = {
            Kind = "Arachnid",
            Zone = "Grimwood",
            Where = "The Grimwood",
            SummonOnly = true,
            Portrait = "rbxassetid://70615011297731",
            Lore = "Newly hatched brood, small and frail. They only come when their mother calls, and they wither when she falls.",
            MoveOrder = { "SpiderSwipe" }
        },
        Bear = {
            Kind = "Beast",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Portrait = "rbxassetid://105829163537015",
            Lore = "A black bear with honey still on its chin, too heavy to dodge and thick-skinned.",
            MoveOrder = { "BearBite", "BearStrike", "BearRoar", "ThickHide" }
        },
        ["Carrion Raven"] = {
            Kind = "Bird",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Portrait = "rbxassetid://88326980547497",
            Lore = "Ravens grown huge on the forest\'s dead, black feathers glinting violet and eyes like dim coals.",
            MoveOrder = { "RavenPeck", "RavenEyeRake", "RavenGale" }
        },
        Silvereye = {
            Kind = "Bird",
            Zone = "Grimwood",
            Where = "The Grimwood · The Riddling Raven",
            Portrait = "",
            Lore = "The talking raven of the crooked signpost, with one eye gone to silver and a strand of things the dead dropped. Answer three riddles and she lets you go. Answer badly and her sisters take your eyes.",
            MoveOrder = { "SilvereyeRiddle", "RavenPeck", "RavenGale", "Riddler" }
        },
        ["Raven Sister"] = {
            Kind = "Bird",
            Zone = "Grimwood",
            Where = "Called by Silvereye",
            SummonOnly = true,
            Portrait = "",
            Lore = "Silvereye\'s pale sisters. Each one holds an answer, and only one of them is right.",
            MoveOrder = { "RiddleAnswer" }
        },
        Puffcap = {
            Kind = "Fungus",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Portrait = "rbxassetid://93489112404001",
            Lore = "A grumpy walking toadstool that keeps the Hollowed on their feet.",
            MoveOrder = { "PuffcapPuff", "PuffcapSporeDrift", "PuffcapMend", "PuffcapLastBreath" },
            Extra = { "PuffcapLastBreath" }
        },
        Lurecrawler = {
            Kind = "Beast",
            Zone = "HollowBelow",
            Where = "The Hollow Below",
            Portrait = "rbxassetid://86718954854833",
            Lore = "A pale, eyeless crawler that hangs from cave ceilings under a cloak of stolen roots and dangles a light for the curious.",
            MoveOrder = { "LurecrawlerGnash", "LurecrawlerLure", "LurecrawlerAmbushDrop", "Blindsight" }
        },
        ["Brood-Mother"] = {
            Kind = "Beast",
            Zone = "HollowBelow",
            Where = "The Glowcap Grotto",
            Portrait = "rbxassetid://86718954854833",
            Lore = "The warren\'s Lurecrawlers all hatch from one mother. She sleeps coiled round a hoard of shells and stolen light at the bottom of the Glowcap Grotto.",
            MoveOrder = { "LurecrawlerGnash", "LurecrawlerLure", "LurecrawlerAmbushDrop", "Blindsight" }
        },
        ["Rootbound Delver"] = {
            Kind = "Rootbound",
            Zone = "HollowBelow",
            Where = "The Hollow Below",
            Portrait = "rbxassetid://79192515311320",
            Lore = "A delver who dug too deep. The roots took him in, and they still walk him through the tunnels with his pick in hand.",
            MoveOrder = { "DelverPickSwing", "DelverRootLash", "DelverPinPry", "DelverGraveDirt", "Rewoven" }
        },
        ["Blightroot Tendril"] = {
            Kind = "Rootbound",
            Zone = "HollowBelow",
            Where = "The Hollow Below",
            Portrait = "rbxassetid://80718024832111",
            Lore = "A blighted root that punched up through the black water. Leave it alone and it keeps growing until the bud at its tip bursts.",
            MoveOrder = { "TendrilLash", "TendrilGrasp", "TendrilBloom", "Overgrowth", "RootedInPlace" }
        },
        ["Mirethirst Leech"] = {
            Kind = "Beast",
            Zone = "HollowBelow",
            Where = "The Hollow Below",
            Portrait = "rbxassetid://137876077564653",
            Lore = "A leech the size of a dog, fat on whatever wades into the black water. Its young ride the heroes it bites.",
            MoveOrder = { "LeechBite", "LeechLatch", "LeechFrenzy", "LeechThinBlood", "LeechScent" }
        },
        ["Stillwater Wraith"] = {
            Kind = "Spirit",
            Zone = "HollowBelow",
            Where = "The Hollow Below",
            Portrait = "rbxassetid://125497201809156",
            Lore = "Something that drowned in the deep pools and never left them.",
            MoveOrder = { "WraithUndertow", "WraithReflection", "WraithGrip", "WraithStillSurface", "StillWater" }
        },
        Murkwyrm = {
            Kind = "Beast",
            Zone = "HollowBelow",
            Where = "The Hollow Below · Murkwyrm\'s Wallow",
            Boss = true,
            Portrait = "rbxassetid://91436329904981",
            Lore = "Three heads on one body, grown fat on rootlight sap. The old one only fights in earnest once the other two are under.",
            MoveOrder = { "ShieldedByKin", "MurkwyrmCrush", "MurkwyrmTailLash", "SnapjawSnap", "SnapjawEyes", "WyrmDragUnder", "WyrmDeathRoll", "MirejawSpit", "MirejawChurn", "MirejawGulp", "KinOfTheDeep", "MurkwyrmCall", "MurkwyrmFlood", "DreadRegrowth", "DreadThirdJaw", "GloamjawBile", "DreadGloamjawLeads" },
            Extra = { "SnapjawSnap", "SnapjawEyes", "MirejawSpit", "MirejawChurn", "MirejawGulp", "KinOfTheDeep", "DreadRegrowth", "DreadThirdJaw", "GloamjawBile", "DreadGloamjawLeads" }
        },
        Wickmoth = {
            Kind = "Beast",
            Zone = "HollowBelow",
            Where = "The Hollow Below",
            Portrait = "rbxassetid://102931953460514",
            Lore = "A cave moth as wide as a cart, drawn to every lantern that comes down the shafts.",
            MoveOrder = { "WickmothWingBuffet", "WickmothDrawnToLight", "WickmothDustFlurry", "GlowDrunk" }
        },
        ["Silt Crayback"] = {
            Kind = "Beast",
            Zone = "HollowBelow",
            Where = "The Hollow Below",
            Portrait = "rbxassetid://124295247018605",
            Lore = "A blind crayfish as long as a delver is tall, crusted with silt. Its crusher is built for cracking snail shells.",
            MoveOrder = { "CraybackCutter", "CraybackCrush", "CraybackSiltSweep", "Hardshell" }
        },
        ["Amberback Thrall"] = {
            Kind = "Rootbound",
            Zone = "HollowBelow",
            Where = "The Hollow Below",
            Portrait = "rbxassetid://98816085325357",
            Lore = "A delver who slept too long against a weeping root. The resin set through him and kept growing. It still guards whoever stands beside him.",
            MoveOrder = { "ThrallSwipe", "ThrallResinFling", "ThrallAmberLink", "ThrallAmberFlare", "ThrallFlareRelease", "AmberHeart" }
        },
        ["Lanternback Eel"] = {
            Kind = "Beast",
            Zone = "HollowBelow",
            Where = "The Hollow Below",
            Portrait = "rbxassetid://122133013582461",
            Lore = "A pale eel of the black pools with glowing lanterns along its neck.",
            MoveOrder = { "EelSnap", "EelTailSplash", "EelCharging", "EelGalvanicArc", "Waterborn" }
        },
        ["Stormback Eel"] = {
            Kind = "Beast",
            Zone = "HollowBelow",
            Where = "The Stormbreak",
            Portrait = "rbxassetid://131222513974490",
            Lore = "The eels in the Stormbreak pools have swallowed so much lightning that their lanterns burn gold.",
            MoveOrder = { "EelSnap", "EelTailSplash", "EelCharging", "StormGalvanicArc", "Waterborn" }
        },
        Veinheart = {
            Kind = "Rootbound",
            Zone = "HollowBelow",
            Where = "The Hollow Below",
            Portrait = "rbxassetid://84668180272209",
            Lore = "A knot of swollen roots around a rootlight bulb, half sunk in black water. It threads its veins into whatever stands near it, and every wound bleeds into all of them.",
            MoveOrder = { "VeinheartSapSpit", "VeinheartVeinPulse", "SharedVeins", "RootedInPlace" }
        },
        ["Silt Diver"] = {
            Kind = "Delver",
            Zone = "HollowBelow",
            Where = "The Hollow Below · The Deep Line",
            Portrait = "rbxassetid://128739783120527",
            Lore = "A delver who still works the black water for what the old galleries lost. He dives on a rope and needs someone to hold it.",
            MoveOrder = { "SiltGaffHook", "SiltSpikeThrust" }
        },
        Edgebound = {
            Kind = "Rootbound",
            Zone = "HollowBelow",
            Where = "The Hollow Below · The Hungry Edge",
            Portrait = "rbxassetid://93474644488803",
            Lore = "A drowned delver still holding the sword that killed him. The blade keeps him standing.",
            MoveOrder = { "DelverPickSwing", "DelverRootLash", "DelverPinPry", "EdgeboundHunger" }
        },
        Lampmother = {
            Kind = "Beast",
            Zone = "HollowBelow",
            Where = "The Hollow Below · The Undying Lamp",
            Portrait = "rbxassetid://106925520793200",
            Lore = "The oldest Lampwhelk in the galleries, as big as a cart. It has lived for years beside the one delver lamp that never went out.",
            MoveOrder = { "LampwhelkShellBash", "LampwhelkSnuff", "LampwhelkSlimeSpit", "LampFed" }
        },
        Lampwhelk = {
            Kind = "Beast",
            Zone = "HollowBelow",
            Where = "The Hollow Below",
            Portrait = "rbxassetid://107960120829435",
            Lore = "A swamp snail that grew its shell around a delver\'s lost lantern. It eats light.",
            MoveOrder = { "LampwhelkShellBash", "LampwhelkSnuff", "LampwhelkSlimeSpit", "LampFed" }
        },
        ["The Black Sun"] = {
            Kind = "Horror",
            Zone = "HollowBelow",
            Where = "The Hollow Below · The Ascending Root",
            Boss = true,
            Portrait = "rbxassetid://134265906304348",
            Lore = "A black sun cracked with violet light, raised out of the pool on the root\'s own fingers. Something inside it still speaks with Vael\'s voice.",
            MoveOrder = { "VaelVenom", "VaelChains", "BlackSunTotality", "BlackSunTethers" },
            Extra = {}
        },
        ["Magister Vael"] = {
            Kind = "Horror",
            Zone = "HollowBelow",
            Where = "The Hollow Below · Inside the Undercoil",
            Boss = true,
            Portrait = "rbxassetid://129269497698279",
            Lore = "A robed figure in a bone mask with one glowing slit and branching bone antlers, floating over a rune circle inside the serpent. Broken shackles still hang from its wrists.",
            MoveOrder = { "VaelHexBolt", "VaelVenom", "VaelGaze", "VaelChains", "VaelPuppetStrings", "VaelRuneStorm", "VaelSoulSiphon" },
            Extra = { "VaelPuppetStrings", "VaelRuneStorm", "VaelSoulSiphon" }
        },
        Undercoil = {
            Kind = "Beast",
            Zone = "HollowBelow",
            Where = "The Hollow Below · The Ascending Root",
            Boss = true,
            Portrait = "rbxassetid://76488776005175",
            Lore = "A serpent long enough to coil all the way up the Ascending Root. Iron bands are clamped round its body, and something glows inside its throat.",
            MoveOrder = { "UndercoilBite", "UndercoilVenom", "UndercoilGazeWind", "UndercoilGaze", "UndercoilCoil", "UndercoilConstrict", "UndercoilQuillWind", "UndercoilQuill", "UndercoilDevourWind", "UndercoilDevour", "UndercoilBlightwater", "DreadSecondCircle", "DreadTwinDrip", "DreadBlackSunRite" },
            Extra = { "UndercoilQuillWind", "UndercoilQuill", "UndercoilBlightwater", "DreadSecondCircle", "DreadTwinDrip", "DreadBlackSunRite" }
        },
        Thornseer = {
            Kind = "Horror",
            Zone = "HollowBelow",
            Where = "The Hollow Below",
            Boss = true,
            Portrait = "rbxassetid://70757292341818",
            Lore = "A thornbound eye that took root in the roof of the Hollow. Its husks part to watch, and it has a flytrap for a hand.",
            MoveOrder = { "ThornseerDrip", "ThornseerGlare", "ThornseerRake", "ThornseerSnap", "ThornseerRoots", "ThornseerSporeVeil", "ThornseerStareWind", "ThornseerStare", "ThornseerSwallowWind", "ThornseerSwallow", "ThornseerSweep", "DreadLurkingRoot", "DreadSpreadingMoss", "DreadTwoRoots" },
            Extra = { "ThornseerDrip", "ThornseerSweep", "DreadLurkingRoot", "DreadSpreadingMoss", "DreadTwoRoots" }
        },
        Knurling = {
            Kind = "Woodkin",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Portrait = "",
            Lore = "Old stumps that woke up and wandered off. Each grows one knot on its back, and throws it at whatever comes too close.",
            MoveOrder = { "KnurlingJab", "KnurlingKnotburst", "LooseKnot" }
        },
        ["Mossback Snapper"] = {
            Kind = "Beast",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Portrait = "rbxassetid://113696099879637",
            Lore = "An old snapping turtle with a forest growing on its back and a rusty hook still caught in its lip.",
            MoveOrder = { "SnapperSnap", "SnapperShellSpin", "SnapperShellUp", "SnapperShelter" }
        },
        ["Hollowed Stag"] = {
            Kind = "Hollowed",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Portrait = "rbxassetid://101286686275770",
            Lore = "A great stag the Hollowing has eaten from the inside, rot glowing through its ribs.",
            MoveOrder = { "StagGore", "StagLowerAntlers", "StagCharge", "StagBellow" }
        },
        Shrinekeeper = {
            Kind = "Hedge-mage",
            Zone = "Grimwood",
            Where = "The Black Shrine",
            Portrait = "rbxassetid://139827301084773",
            Lore = "The hooded keeper of the black shrine. Everyone who passes owes it something, and he collects with every blow.",
            MoveOrder = { "Witchfire", "Thornhex", "HedgeWard", "Wisplight", "Tithes", "PartingHex", "Ambush" }
        },
        ["Bandit Brute"] = {
            Kind = "Bandit",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Portrait = "rbxassetid://75938357991876",
            Lore = "The Red Rags\' muscle. He plants himself beside whichever of the gang is bleeding worst and takes their blows, and every blow he soaks makes the next swing of his morningstar worse.",
            MoveOrder = { "BruteMaceStrike", "BruteSkullCrack", "BanditBodyguard", "BanditBadTemper", "BanditPassive" }
        },
        ["Bandit Cutthroat"] = {
            Kind = "Bandit",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Portrait = "rbxassetid://94252357447672",
            Lore = "A Red Rags knife who picks out the weakest of you before the first blow lands and won\'t let go. A cut, a bleed, and gone in a puff of smoke.",
            MoveOrder = { "CutthroatTwinCuts", "CutthroatGuttingStrike", "BanditEasyPrey", "BanditSmokeStep", "BanditSmellOfBlood", "BanditPassive" }
        },
        ["Bandit Crossbowman"] = {
            Kind = "Bandit",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Portrait = "rbxassetid://113476538398129",
            Lore = "He hangs back behind the gang with a hand crossbow and gets steadier every round nobody bothers him. When he levels it on you, hit him before he fires.",
            MoveOrder = { "XbowShot", "XbowAimedBolt", "XbowPinningShot", "BanditColdAim", "BanditPassive" }
        },
        ["Lookout Captain"] = {
            Kind = "Bandit",
            Zone = "Grimwood",
            Where = "The Grimwood · The Picked Camp",
            Portrait = "rbxassetid://92452714929464",
            Lore = "The raiders\' watch sergeant. He picks the camps clean, and a flare in his fist brings the rest of the crew running.",
            MoveOrder = { "Strike", "Feint", "Crosscut", "DuelistEnGarde", "CaptainLightFlare", "Flares", "BanditPassive", "Carrion", "PickTheWounded" }
        },
        Bellwarden = {
            Kind = "Revenant",
            Zone = "HollowBelow",
            Where = "The Hollow Below · The Drowned Bell",
            Portrait = "rbxassetid://106321463987859",
            Lore = "Whatever rings the bell over the black water. It climbs out when it\'s called, salt in its coat and the clapper still in its hand.",
            MoveOrder = { "DelverPickSwing", "DelverRootLash", "DelverPinPry", "DelverGraveDirt", "Tolls", "SoulDrain" }
        },
        ["Grim Huntsman"] = {
            Kind = "Vargr",
            Zone = "Grimwood",
            Where = "The Grimwood · On your trail",
            Portrait = "rbxassetid://123153100567684",
            Lore = "A poacher in a bone mask who hangs his lantern ahead of him on a pole. He follows anyone slow enough to leave a trail, and his wolf runs ahead when he blows the horn.",
            MoveOrder = { "HuntsmanSpearJab", "HuntsmanSnare", "HuntsmanHorn", "HuntsmanMarkedThrow", "PursuerTrail", "Feral", "TasteOfBlood" }
        },
        ["Huntsman\'s Wolf"] = {
            Kind = "Beast",
            Zone = "Grimwood",
            Where = "The Grimwood · At the Huntsman\'s horn",
            Portrait = "rbxassetid://102029651410902",
            SummonOnly = true,
            Lore = "The Huntsman\'s wolf. It comes when the horn blows and leaves when he does.",
            MoveOrder = { "WolfSwipe", "WolfBite" }
        },
        ["The Lampless"] = {
            Kind = "Vespertil",
            Zone = "HollowBelow",
            Where = "The Hollow Below · On your trail",
            Portrait = "rbxassetid://117201803544507",
            Lore = "A delver who lost his lamp and kept walking. He hunts by sound now.",
            MoveOrder = { "LamplessStrike", "LamplessListen", "LamplessLunge", "PursuerTrail", "LamplessUnseen", "NightBlooded" }
        },
        Wizard = {
            Kind = "Hedge-mage",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Portrait = "rbxassetid://127488017764852",
            Lore = "Hedge-mages who sold their names for witchfire. They sell wards to bandits, keep ravens, and curse whoever finally puts them down.",
            MoveOrder = { "Witchfire", "Thornhex", "HedgeWard", "Wisplight" }
        },
        Rockmite = {
            Kind = "Insect",
            Zone = "Grimwood",
            Where = "The Grimwood · Rootmaw Cave",
            Portrait = "rbxassetid://140720939050139",
            Lore = "Cave beetles that grow their shells from the ore they eat, and sit among the veins like one more seam of rock.",
            MoveOrder = { "RockmiteSnip", "Stoneshell" }
        },
        ["Dire Wolf"] = {
            Kind = "Beast",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Boss = true,
            Portrait = "rbxassetid://107427951429342",
            Lore = "The pack\'s alpha, twice the size of any wolf in the forest. Bandits once tried to break it as a war mount; it still wears their spiked collar and the chain it snapped.",
            MoveOrder = { "DireWolfMoonhowl", "DireWolfBite", "DireWolfHamstring", "DireWolfRakingBound", "DireWolfPounce", "DireWolfHowl", "DireWolfUnchained", "DireWolfCircle", "DireWolfEclipse", "DireWolfFromTheDark", "DreadRunItDown", "DreadPackInTheDark" },
            Extra = { "DireWolfMoonhowl", "DireWolfUnchained", "DireWolfEclipse", "DireWolfFromTheDark", "DreadRunItDown", "DreadPackInTheDark" }
        },
        ["Mother Spider"] = {
            Kind = "Arachnid",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Boss = true,
            Portrait = "rbxassetid://75679226080236",
            Lore = "The brood\'s matriarch, scarred and old, her egg sac dragging behind her.",
            MoveOrder = { "MotherBroodCeiling", "MotherFangStrike", "MotherSilkSnare", "MotherScythingLegs", "MotherVenomSpray", "MotherCocoon", "MotherClutchBurst", "MotherEggSac", "MotherDrink", "MotherDrinkDeep", "DreadBroodClutch" },
            Extra = { "MotherBroodCeiling", "MotherEggSac", "MotherDrink", "MotherDrinkDeep", "DreadBroodClutch" }
        },
        ["Old Grizzle"] = {
            Kind = "Hollowed",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Boss = true,
            Portrait = "rbxassetid://81193509212700",
            Lore = "A scarred giant of a bear with an old bear trap clamped on one paw. The Hollowing has taken root in its back.",
            MoveOrder = { "GrizzleShakeTheHives", "GrizzleMaul", "GrizzleClawAndIron", "GrizzleBackhand", "GrizzleHiveHurl", "GrizzleOldBellow", "GrizzleWoundedFury", "GrizzleRobTheHive", "GrizzleGorge", "DreadStickyHoney", "DreadSwarmSeason" },
            Extra = { "GrizzleShakeTheHives", "GrizzleWoundedFury", "GrizzleRobTheHive", "GrizzleGorge", "DreadStickyHoney", "DreadSwarmSeason" }
        },
        ["Bridge Troll"] = {
            Kind = "Troll",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Boss = true,
            Portrait = "rbxassetid://103668280044997",
            Lore = "A mossy hulk that pulled a mooring post off the old bridge and kept it. Everyone who walks through its stretch of the Grimwood owes it the toll.",
            MoveOrder = { "BridgeTrollTollDue", "BridgeTrollSmash", "BridgeTrollBoulder", "BridgeTrollShakedown", "BridgeTrollBreaker", "BridgeTrollHide", "BridgeTrollNetCast", "DreadInterest", "DreadDebtCollector" },
            Extra = { "BridgeTrollTollDue", "BridgeTrollHide", "BridgeTrollNetCast", "DreadInterest", "DreadDebtCollector" }
        },
        ["Vane the Red"] = {
            Kind = "Bandit",
            Zone = "Grimwood",
            Where = "The Grimwood · The Waystation",
            Boss = true,
            Portrait = "rbxassetid://96275248206046",
            Lore = "Leader of the Red Rags, who hold the Waystation on the forest road. A highwayman with twin scimitars and a patch over his left eye. Hit him from his blind side and he turns to face you. Wound him and he throws off his cape and fights twice as fast.",
            MoveOrder = { "VaneBoltsFromTheRampart", "VaneTwinCut", "VaneEnGarde", "VaneRideCall", "VaneWhistleUp", "VaneCapeOff", "VaneFlurry", "VaneBlindSide", "BanditPassive", "VaneStandCall", "DreadRagsOfTheFallen", "DreadSecondDuel" },
            Extra = { "VaneBoltsFromTheRampart", "VaneStandCall", "DreadRagsOfTheFallen", "DreadSecondDuel" }
        },
        Rootmaw = {
            Kind = "Beast",
            Zone = "Grimwood",
            Where = "The Grimwood · Rootmaw Cave",
            Boss = true,
            Portrait = "rbxassetid://86877964143486",
            Lore = "The thing the diggers woke. It eats its way through the rock and wears the ore it can\'t digest as plates on its back.",
            MoveOrder = { "RootmawMaw", "RootmawCaveIn", "RootmawBurrow", "RootmawGorge", "RootmawCallBrood", "OreHide", "RootmawLightsOut" },
            Extra = { "RootmawLightsOut" }
        },
        ["Hollow Monarch"] = {
            Kind = "Hollowed",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Boss = true,
            Portrait = "rbxassetid://80653915173718",
            Lore = "A crowned stag skull on a body of deadwood, carrying a lantern with a violet heart.",
            MoveOrder = { "MonarchGroveWakes", "LanternBolt", "BlightBolt", "CrownOfSpores", "MendTheGrove", "Barkward", "LanternsJudgement", "TheLastLight", "MonarchGraft", "DreadHeartwood", "DreadTwinJudgement" },
            Extra = { "MonarchGroveWakes", "MonarchGraft", "DreadHeartwood", "DreadTwinJudgement" }
        },
        ["The Ember-Eater"] = {
            Kind = "Witch",
            Zone = "Grimwood",
            Where = "The Grimwood · The Wicker Circle",
            Boss = true,
            Portrait = "rbxassetid://115419358686769",
            Lore = "The coven\'s fist. She keeps the Wickermother\'s door with her bare hands, brands trespassers with witch flame and swallows it back out of them. Only a brawler who means to take her fire ever meets her.",
            MoveOrder = { "EmberJab", "EmberBrand", "EmberSweep", "EmberGuardUp", "EmberFeast", "EmberHexflame", "EmberBeatdown" },
            Extra = { "EmberHexflame", "EmberBeatdown" }
        },
        ["Twine-Bound Thrall"] = {
            Kind = "Witch",
            Zone = "Grimwood",
            Where = "The Hedgewood",
            Portrait = "rbxassetid://71898374878925",
            Lore = "Whatever wanders into the Hedgewood and stays too long gets stuffed with straw and bound in twine. The coven hands each one a billhook and a lantern and sets it walking the hedges. When one throws its lantern open, look away.",
            MoveOrder = { "ThrallSlash", "ThrallHookDrag", "ThrallLanternFlare", "StrawStuffed" }
        },
        ["Lost Fencer"] = {
            Kind = "Spirit",
            Zone = "Grimwood",
            Where = "The Grimwood · The Pale Hedge",
            Portrait = "rbxassetid://95555805470670",
            Lore = "Students of the old fencing order who never left the drill. They still walk the hedge maze, masks down, though nothing looks out from behind the mesh. Catch one before it sees you and it will answer your challenge.",
            MoveOrder = { "FencerThrust", "FencerRiposte", "FencerFleetingCuts", "DrilledPair" }
        },
        ["The Starved"] = {
            Kind = "Horror",
            Zone = "Grimwood",
            Where = "The Grimwood · The Pale Hedge",
            Boss = true,
            Portrait = "rbxassetid://71831597383583",
            Lore = "The thing that broke the fencing order. It still hunts the hedges, blind and always hungry, and it follows the sound of whoever hurts it. The Pall feeds it.",
            MoveOrder = { "StarvedHunts", "StarvedRend", "StarvedMaul", "StarvedScreech", "StarvedBriarWall", "StarvedRegrowth", "StarvedPallFed", "StarvedDevour", "StarvedRavenous", "StarvedRavenousRake" },
            Extra = { "StarvedPallFed", "StarvedDevour", "StarvedRavenous", "StarvedRavenousRake" }
        },
        Wickermother = {
            Kind = "Witch",
            Zone = "Grimwood",
            Where = "The Grimwood · The Hedgewood",
            Boss = true,
            Portrait = "",
            Lore = "The coven-mother every hedge-mage sold her name to. She keeps a clearing ringed with wicker poppets, one for every adventurer who never walked back out.",
            MoveOrder = { "WickerBramblewild", "WickerLash", "WeaveEffigy", "WickerPrick", "CovenWard", "SpeakTheName", "BrambleCrown", "CallTheCoven", "WickerBargain", "LightTheCandle", "TheUnmaking", "WickerThreadTheNeedle", "DreadBlackCandle", "DreadCrossStitch" },
            Extra = { "WickerBramblewild", "WickerBargain", "LightTheCandle", "TheUnmaking", "WickerThreadTheNeedle", "DreadBlackCandle", "DreadCrossStitch" }
        },
        ["Blightroot Colossus"] = {
            Kind = "Hollowed",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Boss = true,
            Portrait = "rbxassetid://133724140030727",
            Lore = "A walking stump the size of a cottage, one arm rot-green and one long dead.",
            MoveOrder = { "CudgelSlam", "Rootsnare", "Trample", "Groundbreaker", "GriefOfTheGrove", "DreadHeartwood" },
            Extra = { "DreadHeartwood" }
        },
        ["Golden Stag"] = {
            Kind = "Beast",
            Zone = "Grimwood",
            Where = "The Grimwood",
            Rare = true,
            Portrait = "rbxassetid://129235946816483",
            Lore = "A stag with antlers of beaten gold that keeps wolves at its side like hounds. It never stays long, and whoever brings it down first walks away rich.",
            MoveOrder = { "StagGore", "GoldenBound", "GoldenSkittish" },
            Extra = { "GoldenBound", "GoldenSkittish" }
        },
        ["Moss Warden"] = {
            Kind = "Beast",
            Zone = "Grimwood",
            Where = "The Grimwood · Wayside Shrine",
            Portrait = "rbxassetid://78202137931340",
            Lore = "A moss-backed wolf that sleeps by the wayside shrine and wears its ward-stone. Pray, steal or pry, and it comes to see who you are.",
            MoveOrder = { "WolfSwipe", "WolfBite", "WolfHowl", "PackHunter", "WardenWard", "WardBearerTrait" },
            Extra = { "WardBearerTrait" }
        },
        ["Well Spider"] = {
            Kind = "Arachnid",
            Zone = "Grimwood",
            Where = "The Grimwood · Wishing Well",
            Portrait = "rbxassetid://76590090743582",
            Lore = "A pale spider that lives down the old wishing well, with the coins people threw stuck to its back.",
            MoveOrder = { "SpiderSwipe", "SpiderBite", "WellDragDown", "Venomous" }
        },
        ["Hired Blade"] = {
            Kind = "Bandit",
            Zone = "Grimwood",
            Where = "The Grimwood · Wandering Peddler",
            Portrait = "rbxassetid://110109426260915",
            Lore = "Sellswords a peddler pays to sit on his cart and look bored. Hood up, scarf up, a knife in each hand and more on the belt.",
            MoveOrder = { "Strike", "Thrust", "BladeThrow", "CartCover", "BanditPassive" }
        },
        ["Fallen Knight"] = {
            Kind = "Undead",
            Zone = "Grimwood",
            Where = "The Grimwood · Fallen Knight",
            Portrait = "rbxassetid://83730434126622",
            Lore = "A knight who died keeping a road nobody uses any more. Disturb him and he rises to test whether you are worth his gear.",
            MoveOrder = { "Strike", "Crosscut", "KnightsOath" }
        },
        ["Wagon Bramble"] = {
            Kind = "Plant",
            Zone = "Grimwood",
            Where = "The Grimwood · Overgrown Wagon",
            Portrait = "rbxassetid://80718024832111",
            Lore = "A bramble that grew through a dead merchant\'s wagon and kept growing. It guards the crates.",
            MoveOrder = { "TendrilLash", "TendrilGrasp", "BrambleRegrowth", "RootedInPlace" }
        },
        ["Ring Host"] = {
            Kind = "Fungus",
            Zone = "Grimwood",
            Where = "The Grimwood · Mushroom Ring",
            Portrait = "rbxassetid://93489112404001",
            Lore = "The oldest cap in a fairy ring. Sober eyes slide right off it; you have to taste the ring before you can see who keeps it.",
            MoveOrder = { "PuffcapPuff", "PuffcapSporeDrift", "HostFeast", "RingHidden" }
        },
        ["The Hermit"] = {
            Kind = "Humanoid",
            Zone = "Grimwood",
            Where = "The Grimwood · Hermit\'s Hut",
            Portrait = "rbxassetid://139827301084773",
            Lore = "An old man with a very large knife and a very old stick. He\'ll teach anyone who asks.",
            MoveOrder = { "Strike", "Feint", "Crosscut", "DuelistEnGarde", "HermitLessons" }
        },
        Trapper = {
            Kind = "Bandit",
            Zone = "Grimwood",
            Where = "The Grimwood · Snared Pup",
            Portrait = "rbxassetid://110109426260915",
            Lore = "Sells pelts at the forest\'s edge and wire to anyone who asks.",
            MoveOrder = { "Strike", "Thrust", "HuntsmanSnare", "TrapperLeash", "BanditPassive" }
        },
        ["Den Mother"] = {
            Kind = "Beast",
            Zone = "Grimwood",
            Where = "The Grimwood · The Den Mother",
            Boss = true,
            Portrait = "rbxassetid://92904665453238",
            Lore = "The pack\'s matriarch, grey to the muzzle and bigger than any wolf you have seen. She stays with the pups while the pack hunts, and comes out only when the den is raided.",
            MoveOrder = { "WolfBite", "WolfSwipe", "DenRakingSwipe", "PackHunter", "DenMotherFury" },
            Extra = { "DenMotherFury" }
        },
        ["Cairn Whelp"] = {
            Kind = "Warband",
            Zone = "Grimwood",
            Where = "The Grimwood · The Red Cairn",
            Portrait = "rbxassetid://94423248090988",
            Lore = "Hrolf\'s youngest students, more hatchet than sense.",
            MoveOrder = { "WhelpPackSurge", "PackBorn" }
        },
        Shieldthane = {
            Kind = "Warband",
            Zone = "Grimwood",
            Where = "The Grimwood · The Red Cairn",
            Portrait = "rbxassetid://82050487470407",
            Lore = "A sworn shield of the warband. He doesn\'t chase glory; he stands over the young ones and keeps them standing.",
            MoveOrder = { "Strike", "ThaneShieldWall" }
        },
        ["Young Bearsark"] = {
            Kind = "Warband",
            Zone = "Grimwood",
            Where = "The Grimwood · The Red Cairn",
            Portrait = "rbxassetid://86541419192042",
            Lore = "Hrolf\'s apprentice in rage. He hasn\'t learned to hold it yet, so he spends it all on one swing and pays for it.",
            MoveOrder = { "HrolfHew", "HrolfRecklessSwing", "Rage", "YoungBlood" }
        },
        Hornblower = {
            Kind = "Warband",
            Zone = "Grimwood",
            Where = "The Grimwood · The Red Cairn",
            Portrait = "rbxassetid://121338759285301",
            Lore = "The warband\'s grey elder. He fights less than he used to, but one blast of his horn and the whole cairn fights harder.",
            MoveOrder = { "HuntsmanSpearJab", "HornblowerRallyHorn" }
        },
        Hrolf = {
            Kind = "Bearsark",
            Zone = "Grimwood",
            Where = "The Grimwood · The Red Cairn",
            Boss = true,
            Portrait = "rbxassetid://132117545217728",
            Lore = "Hrolf the Bearsark, grey-braided under a bear\'s-head hood. He sits on the Red Cairn waiting for a Warrior worth the wait, and fights on rage and wounds alike.",
            MoveOrder = { "HrolfHew", "HrolfRecklessSwing", "HrolfWideHew", "HrolfBloodthirst", "HrolfWindUp", "HrolfCairnSplitter", "HrolfRedReckoning", "HrolfBloodrage", "HrolfMaul", "HrolfBearRoar", "Rage", "TheHunt", "Unbowed" }
        }
    }
};

for i, v in u1.Mobs do
    v.Name = i;
    v.Boss = v.Boss == true;
    v.Rare = v.Rare == true;
    v.SummonOnly = v.SummonOnly == true;
end;

u1.Attached = false;

function u1.Get(p2) -- Line: 713
    -- upvalues: u1 (copy)
    return u1.Mobs[p2];
end;

function u1.Thresholds(p3) -- Line: 717
    -- upvalues: u1 (copy)
    local v4 = u1.Mobs[p3];

    if v4 and v4.Boss then
        return u1.Tiers.Boss;
    end;

    if v4 and v4.Rare then
        return u1.Tiers.Rare;
    end;

    return u1.Tiers.Regular;
end;

function u1.Tier(p5, p6) -- Line: 724
    -- upvalues: u1 (copy)
    if not u1.Mobs[p5] then
        return 0;
    end;

    local v7 = tonumber(p6) or 0;
    local v8 = 0;

    for i, v in ipairs(u1.Thresholds(p5)) do
        if v <= v7 then
            v8 = i;
        end;
    end;

    return v8;
end;

function u1.Next(p9, p10) -- Line: 736
    -- upvalues: u1 (copy)
    local v11 = u1.Tier(p9, p10);

    return u1.Thresholds(p9)[v11 + 1], v11 + 1;
end;

function u1.HasBane(p12, p13) -- Line: 742
    -- upvalues: u1 (copy)
    return u1.Tier(p12, p13) >= 5;
end;

function u1.Banes(p14) -- Line: 746
    -- upvalues: u1 (copy)
    local v15 = {};

    for i in pairs(u1.Mobs) do
        local v16;

        if p14 then
            v16 = p14[i];
        else
            v16 = p14;
        end;

        if u1.HasBane(i, v16) then
            v15[i] = true;
        end;
    end;

    return v15;
end;

function u1.Counts(p17) -- Line: 756
    -- upvalues: u1 (copy)
    local v18 = 0;
    local v19 = 0;

    for i in pairs(u1.Mobs) do
        local v20;

        if p17 then
            v20 = p17[i];
        else
            v20 = p17;
        end;

        local v21 = tonumber(v20) or 0;

        if v21 > 0 then
            v18 = v18 + 1;
        end;

        if u1.HasBane(i, v21) then
            v19 = v19 + 1;
        end;
    end;

    return v18, #u1.Order, v19;
end;

function u1.Clean(p22) -- Line: 766
    -- upvalues: u1 (copy)
    local v23 = {};

    if type(p22) ~= "table" then
        return v23;
    end;

    for i in pairs(u1.Mobs) do
        local v24 = tonumber(p22[i]);

        if v24 and v24 > 0 then
            v23[i] = math.floor(v24);
        end;
    end;

    return v23;
end;

function u1.Attach(p25) -- Line: 778
    -- upvalues: u1 (copy)
    if type(p25) ~= "table" or type(p25.Mobs) ~= "table" then
        return false;
    end;

    for i, v in p25.Mobs do
        if type(v) == "table" then
            u1.Mobs[i] = v;
        end;
    end;

    if type(p25.Order) == "table" then
        u1.Order = p25.Order;
    end;

    if type(p25.Zones) == "table" then
        u1.Zones = p25.Zones;
    end;

    u1.Attached = true;

    return true;
end;

return u1;