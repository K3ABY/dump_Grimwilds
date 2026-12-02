-- Decompiled with Potassium's decompiler.

local v1 = { "Cloth_Deepcut", "Cloth_Twin" };
local u2 = {
    Slots = { "Dye", "Pattern", "Trim", "End", "Sigil", "Aura", "Frame", "Rod", "Finial", "Season" },
    SlotNames = {
        Dye = "Dye",
        Pattern = "Pattern",
        Trim = "Trim",
        End = "End",
        Sigil = "Sigil",
        Aura = "Aura",
        Frame = "Frame",
        Rod = "Rod",
        Finial = "Finial",
        Season = "Season"
    },
    SlotLevel = {
        Aura = 8,
        Frame = 10
    },
    Looks = {
        [2] = "Saddle and Ironbound trims",
        [3] = "Fade dyes, riveted tag",
        [4] = "Tag colours, Standard end",
        [5] = "Guild patterns, thorned tag",
        [6] = "Guild Cord, Lantern chain",
        [7] = "Engraved tag, guild trims, Battlement",
        [8] = "Crest auras",
        [9] = "Crown sigils, Laurel, Tasselled end",
        [10] = "Gilded frame and tag"
    },
    HiddenLooks = {},
    CordLevel = 6,
    TagSheet = "rbxassetid://120142368171412",
    TagNotch = "rbxassetid://91872745025883",
    TagSprites = {
        Band_Gold = { 64, 0, 60, 60 },
        Band_Iron = { 0, 0, 60, 60 },
        Ear_Gold_L = { 192, 64, 12, 36 },
        Ear_Gold_R = { 208, 64, 12, 36 },
        Ear_Iron_L = { 160, 64, 12, 36 },
        Ear_Iron_R = { 176, 64, 12, 36 },
        Medal = { 128, 64, 28, 28 },
        Rail_Engraved = { 0, 64, 60, 60 },
        Rail_Plain = { 192, 0, 60, 60 },
        Rail_Riveted = { 128, 0, 60, 60 },
        Rivet_Bone = { 64, 64, 28, 28 },
        Rivet_Gold = { 96, 64, 28, 28 },
        Shine = { 224, 64, 24, 36 },
        Thorn_Bone_BL = { 64, 128, 28, 28 },
        Thorn_Bone_BR = { 96, 128, 28, 28 },
        Thorn_Bone_TL = { 0, 128, 28, 28 },
        Thorn_Bone_TR = { 32, 128, 28, 28 },
        Thorn_Gold_BL = { 64, 160, 28, 28 },
        Thorn_Gold_BR = { 96, 160, 28, 28 },
        Thorn_Gold_TL = { 0, 160, 28, 28 },
        Thorn_Gold_TR = { 32, 160, 28, 28 },
        Thorn_Iron_BL = { 192, 128, 28, 28 },
        Thorn_Iron_BR = { 224, 128, 28, 28 },
        Thorn_Iron_TL = { 128, 128, 28, 28 },
        Thorn_Iron_TR = { 160, 128, 28, 28 }
    },
    TagTiers = { {
            Level = 1,
            Name = "Plain"
        }, {
            Level = 3,
            Name = "Riveted",
            Band = "Iron",
            Rail = "Riveted",
            Rivet = "Bone"
        }, {
            Level = 5,
            Name = "Thorned",
            Band = "Iron",
            Rail = "Plain",
            Rivet = "Bone",
            Thorn = "Bone"
        }, {
            Level = 7,
            Name = "Engraved",
            Band = "Iron",
            Rail = "Engraved",
            Rivet = "Bone",
            Thorn = "Iron",
            Ear = "Iron",
            Glint = "Iron"
        }, {
            Level = 10,
            Name = "Gilded",
            Band = "Gold",
            Rail = "Engraved",
            Rivet = "Gold",
            Thorn = "Gold",
            Ear = "Gold",
            Glint = "Gold",
            Medal = true
        } },
    Sheet = "rbxassetid://139528480973674",
    Rays = "rbxassetid://129512559104657",
    Sheets = { "rbxassetid://139528480973674", "rbxassetid://138295333058899", "rbxassetid://107101399293130", "rbxassetid://70410888515315", "rbxassetid://102308917575106", "rbxassetid://123607739298672", "rbxassetid://70746351167085" },
    Sprites = {
        Glyph_Renown = { 54, 425, 14, 14, 0, 0 },
        Glyph_Skull = { 70, 425, 12, 12, 0, 0 },
        Glyph_Together = { 84, 425, 17, 12, 0, 0 },
        Pattern_Bordure_Fringe = { 398, 152, 76, 122, 0, 0 },
        Pattern_Bordure_Pelt = { 788, 152, 76, 121, 0, 0 },
        Pattern_Bordure_Point = { 86, 152, 76, 131, 0, 0 },
        Pattern_Bordure_Swallow = { 242, 152, 76, 130, 0, 0 },
        Pattern_Bordure_Tattered = { 164, 152, 76, 131, 0, 0 },
        Pattern_Bordure_Triple = { 320, 152, 76, 130, 0, 0 },
        Pattern_Pily_Fringe = { 622, 304, 75, 73, 0, 0 },
        Pattern_Pily_Pelt = { 699, 304, 75, 73, 0, 0 },
        Pattern_Pily_Point = { 545, 304, 75, 73, 0, 0 },
        Pattern_Pily_Swallow = { 468, 304, 75, 73, 0, 0 },
        Pattern_Pily_Tattered = { 776, 304, 75, 73, 0, 0 },
        Pattern_Pily_Triple = { 853, 304, 75, 73, 0, 0 },
        Pattern_Seme_Fringe = { 0, 304, 76, 119, 0, 3 },
        Pattern_Seme_Pelt = { 312, 304, 76, 118, 0, 3 },
        Pattern_Seme_Point = { 944, 152, 76, 119, 0, 3 },
        Pattern_Seme_Swallow = { 866, 152, 76, 119, 0, 3 },
        Pattern_Seme_Tattered = { 78, 304, 76, 119, 0, 3 },
        Pattern_Seme_Triple = { 156, 304, 76, 119, 0, 3 },
        Pattern_Wavy_Fringe = { 234, 304, 76, 118, 0, 4 },
        Pattern_Wavy_Pelt = { 390, 304, 76, 117, 0, 4 },
        Pattern_Wavy_Point = { 554, 152, 76, 121, 0, 4 },
        Pattern_Wavy_Swallow = { 476, 152, 76, 121, 0, 4 },
        Pattern_Wavy_Tattered = { 632, 152, 76, 121, 0, 4 },
        Pattern_Wavy_Triple = { 710, 152, 76, 121, 0, 4 },
        Sigil_Chalice = { 36, 425, 16, 16, 0, 0 },
        Sigil_Crown = { 18, 425, 16, 16, 0, 0 },
        Sigil_Flame = { 966, 304, 16, 16, 0, 0 },
        Sigil_Keep = { 930, 304, 16, 16, 0, 0 },
        Sigil_Key = { 1002, 304, 16, 16, 0, 0 },
        Sigil_Moon = { 948, 304, 16, 16, 0, 0 },
        Sigil_Skull = { 984, 304, 16, 16, 0, 0 },
        Sigil_Star = { 0, 425, 16, 16, 0, 0 },
        Trim_Verdant_Fringe = { 688, 0, 84, 150, 0, 0 },
        Trim_Verdant_Pelt = { 774, 0, 84, 150, 0, 0 },
        Trim_Verdant_Point = { 602, 0, 84, 150, 0, 0 },
        Trim_Verdant_Swallow = { 516, 0, 84, 150, 0, 0 },
        Trim_Verdant_Tattered = { 860, 0, 84, 150, 0, 0 },
        Trim_Verdant_Triple = { 0, 152, 84, 150, 0, 0 },
        Trim_Warden_Fringe = { 172, 0, 84, 150, 0, 0 },
        Trim_Warden_Pelt = { 258, 0, 84, 150, 0, 0 },
        Trim_Warden_Point = { 86, 0, 84, 150, 0, 0 },
        Trim_Warden_Swallow = { 0, 0, 84, 150, 0, 0 },
        Trim_Warden_Tattered = { 344, 0, 84, 150, 0, 0 },
        Trim_Warden_Triple = { 430, 0, 84, 150, 0, 0 },
        Cloth_Battlement = { 0, 0, 84, 150, 0, 0, 2 },
        Cloth_Pennant = { 86, 0, 84, 150, 0, 0, 2 },
        Cloth_Standard = { 172, 0, 84, 150, 0, 0, 2 },
        Cloth_Tasselled = { 258, 0, 84, 150, 0, 0, 2 },
        Pattern_Bordure_Battlement = { 882, 456, 76, 126, 0, 0, 2 },
        Pattern_Bordure_Pennant = { 258, 456, 76, 131, 0, 0, 2 },
        Pattern_Bordure_Standard = { 156, 608, 76, 125, 0, 0, 2 },
        Pattern_Bordure_Tasselled = { 648, 456, 76, 127, 0, 0, 2 },
        Pattern_Embattled_Battlement = { 698, 736, 76, 21, 0, 0, 2 },
        Pattern_Embattled_Pennant = { 776, 736, 76, 21, 0, 0, 2 },
        Pattern_Embattled_Standard = { 854, 736, 76, 21, 0, 0, 2 },
        Pattern_Embattled_Swallow = { 932, 736, 76, 21, 0, 0, 2 },
        Pattern_Embattled_Tasselled = { 0, 833, 76, 21, 0, 0, 2 },
        Pattern_Flaunches_Battlement = { 0, 736, 76, 95, 0, 15, 2 },
        Pattern_Flaunches_Pennant = { 78, 736, 76, 95, 0, 15, 2 },
        Pattern_Flaunches_Standard = { 156, 736, 76, 95, 0, 15, 2 },
        Pattern_Flaunches_Swallow = { 234, 736, 76, 95, 0, 15, 2 },
        Pattern_Flaunches_Tasselled = { 312, 736, 76, 95, 0, 15, 2 },
        Pattern_Fretty_Battlement = { 0, 608, 76, 126, 0, 0, 2 },
        Pattern_Fretty_Pennant = { 336, 456, 76, 131, 0, 0, 2 },
        Pattern_Fretty_Standard = { 234, 608, 76, 125, 0, 0, 2 },
        Pattern_Fretty_Swallow = { 492, 456, 76, 130, 0, 0, 2 },
        Pattern_Fretty_Tasselled = { 390, 608, 76, 124, 0, 0, 2 },
        Pattern_Gyronny_Battlement = { 78, 608, 76, 126, 0, 0, 2 },
        Pattern_Gyronny_Pennant = { 414, 456, 76, 131, 0, 0, 2 },
        Pattern_Gyronny_Standard = { 312, 608, 76, 125, 0, 0, 2 },
        Pattern_Gyronny_Swallow = { 570, 456, 76, 130, 0, 0, 2 },
        Pattern_Gyronny_Tasselled = { 726, 456, 76, 127, 0, 0, 2 },
        Pattern_Pily_Battlement = { 390, 736, 75, 73, 0, 0, 2 },
        Pattern_Pily_Pennant = { 467, 736, 75, 73, 0, 0, 2 },
        Pattern_Pily_Standard = { 544, 736, 75, 73, 0, 0, 2 },
        Pattern_Pily_Tasselled = { 621, 736, 75, 73, 0, 0, 2 },
        Pattern_Seme_Battlement = { 702, 608, 76, 119, 0, 3, 2 },
        Pattern_Seme_Pennant = { 780, 608, 76, 119, 0, 3, 2 },
        Pattern_Seme_Standard = { 858, 608, 76, 119, 0, 3, 2 },
        Pattern_Seme_Tasselled = { 936, 608, 76, 118, 0, 3, 2 },
        Pattern_Wavy_Battlement = { 468, 608, 76, 121, 0, 4, 2 },
        Pattern_Wavy_Pennant = { 804, 456, 76, 127, 0, 4, 2 },
        Pattern_Wavy_Standard = { 546, 608, 76, 121, 0, 4, 2 },
        Pattern_Wavy_Tasselled = { 624, 608, 76, 121, 0, 4, 2 },
        Sigil_Anvil = { 78, 833, 16, 16, 0, 0, 2 },
        Sigil_Bell = { 96, 833, 16, 16, 0, 0, 2 },
        Sigil_Flag = { 114, 833, 16, 16, 0, 0, 2 },
        Sigil_Lantern = { 132, 833, 16, 16, 0, 0, 2 },
        Trim_Brass_Battlement = { 344, 0, 84, 150, 0, 0, 2 },
        Trim_Brass_Pennant = { 430, 0, 84, 150, 0, 0, 2 },
        Trim_Brass_Standard = { 516, 0, 84, 150, 0, 0, 2 },
        Trim_Brass_Tasselled = { 602, 0, 84, 150, 0, 0, 2 },
        Trim_Ironbound_Battlement = { 688, 0, 84, 150, 0, 0, 2 },
        Trim_Ironbound_Pennant = { 774, 0, 84, 150, 0, 0, 2 },
        Trim_Ironbound_Standard = { 860, 0, 84, 150, 0, 0, 2 },
        Trim_Ironbound_Swallow = { 0, 152, 84, 150, 0, 0, 2 },
        Trim_Ironbound_Tasselled = { 86, 152, 84, 150, 0, 0, 2 },
        Trim_Lanternchain_Battlement = { 172, 152, 84, 150, 0, 0, 2 },
        Trim_Lanternchain_Pennant = { 258, 152, 84, 150, 0, 0, 2 },
        Trim_Lanternchain_Standard = { 344, 152, 84, 150, 0, 0, 2 },
        Trim_Lanternchain_Swallow = { 430, 152, 84, 150, 0, 0, 2 },
        Trim_Lanternchain_Tasselled = { 516, 152, 84, 150, 0, 0, 2 },
        Trim_Laurel_Battlement = { 602, 152, 84, 150, 0, 0, 2 },
        Trim_Laurel_Pennant = { 688, 152, 84, 150, 0, 0, 2 },
        Trim_Laurel_Standard = { 774, 152, 84, 150, 0, 0, 2 },
        Trim_Laurel_Swallow = { 860, 152, 84, 150, 0, 0, 2 },
        Trim_Laurel_Tasselled = { 0, 304, 84, 150, 0, 0, 2 },
        Trim_Saddle_Battlement = { 86, 304, 84, 150, 0, 0, 2 },
        Trim_Saddle_Pennant = { 172, 304, 84, 150, 0, 0, 2 },
        Trim_Saddle_Standard = { 258, 304, 84, 150, 0, 0, 2 },
        Trim_Saddle_Swallow = { 344, 304, 84, 150, 0, 0, 2 },
        Trim_Saddle_Tasselled = { 430, 304, 84, 150, 0, 0, 2 },
        Trim_Verdant_Battlement = { 516, 304, 84, 150, 0, 0, 2 },
        Trim_Verdant_Pennant = { 602, 304, 84, 150, 0, 0, 2 },
        Trim_Verdant_Standard = { 688, 304, 84, 150, 0, 0, 2 },
        Trim_Verdant_Tasselled = { 774, 304, 84, 150, 0, 0, 2 },
        Trim_Warden_Battlement = { 860, 304, 84, 150, 0, 0, 2 },
        Trim_Warden_Pennant = { 0, 456, 84, 150, 0, 0, 2 },
        Trim_Warden_Standard = { 86, 456, 84, 150, 0, 0, 2 },
        Trim_Warden_Tasselled = { 172, 456, 84, 150, 0, 0, 2 },
        Cloth_Moonhem = { 430, 0, 84, 150, 0, 0, 3 },
        Fx_Corona_1 = { 552, 232, 57, 50, 13, 30, 3 },
        Fx_Corona_2 = { 611, 232, 57, 50, 13, 30, 3 },
        Fx_Corona_3 = { 670, 232, 57, 50, 13, 30, 3 },
        Fx_Corona_4 = { 729, 232, 57, 50, 13, 30, 3 },
        Fx_Corona_5 = { 788, 232, 57, 50, 13, 30, 3 },
        Fx_Corona_6 = { 847, 232, 57, 50, 13, 30, 3 },
        Fx_Corona_7 = { 906, 232, 57, 50, 13, 30, 3 },
        Fx_Corona_8 = { 965, 232, 57, 50, 13, 30, 3 },
        Fx_Corona_9 = { 0, 312, 57, 50, 13, 30, 3 },
        Fx_Corona_10 = { 59, 312, 57, 50, 13, 30, 3 },
        Fx_Corona_11 = { 118, 312, 57, 50, 13, 30, 3 },
        Fx_Corona_12 = { 177, 312, 57, 50, 13, 30, 3 },
        Fx_Corona_13 = { 236, 312, 57, 50, 13, 30, 3 },
        Fx_Corona_14 = { 295, 312, 57, 50, 13, 30, 3 },
        Fx_Corona_15 = { 354, 312, 57, 50, 13, 30, 3 },
        Fx_Corona_16 = { 413, 312, 57, 50, 13, 30, 3 },
        Fx_Corona_17 = { 472, 312, 57, 50, 13, 30, 3 },
        Fx_Corona_18 = { 531, 312, 57, 50, 13, 30, 3 },
        Fx_Corona_19 = { 590, 312, 57, 50, 13, 30, 3 },
        Fx_Corona_20 = { 649, 312, 57, 50, 13, 30, 3 },
        Fx_Corona_21 = { 708, 312, 57, 50, 13, 30, 3 },
        Fx_Corona_22 = { 767, 312, 57, 50, 13, 30, 3 },
        Fx_Corona_23 = { 826, 312, 57, 50, 13, 30, 3 },
        Fx_Corona_24 = { 885, 312, 57, 50, 13, 30, 3 },
        Fx_MoonHem_1 = { 754, 364, 73, 10, 6, 135, 3 },
        Fx_MoonHem_2 = { 829, 364, 73, 10, 6, 135, 3 },
        Fx_MoonHem_3 = { 904, 364, 73, 10, 6, 135, 3 },
        Fx_MoonHem_4 = { 0, 390, 73, 10, 6, 135, 3 },
        Fx_MoonHem_5 = { 75, 390, 73, 10, 6, 135, 3 },
        Fx_MoonHem_6 = { 150, 390, 73, 10, 6, 135, 3 },
        Fx_MoonHem_7 = { 225, 390, 73, 10, 6, 135, 3 },
        Fx_MoonHem_8 = { 300, 390, 73, 10, 6, 135, 3 },
        Fx_MoonHem_9 = { 375, 390, 73, 10, 6, 135, 3 },
        Fx_MoonHem_10 = { 450, 390, 73, 10, 6, 135, 3 },
        Fx_MoonHem_11 = { 525, 390, 73, 10, 6, 135, 3 },
        Fx_MoonHem_12 = { 600, 390, 73, 10, 6, 135, 3 },
        Fx_MoonHem_13 = { 675, 390, 73, 10, 6, 135, 3 },
        Fx_MoonHem_14 = { 750, 390, 73, 10, 6, 135, 3 },
        Fx_MoonHem_15 = { 825, 390, 73, 10, 6, 135, 3 },
        Fx_MoonHem_16 = { 900, 390, 73, 10, 6, 135, 3 },
        Fx_MoonHem_17 = { 0, 402, 73, 10, 6, 135, 3 },
        Fx_MoonHem_18 = { 75, 402, 73, 10, 6, 135, 3 },
        Fx_MoonHem_19 = { 150, 402, 73, 10, 6, 135, 3 },
        Fx_MoonHem_20 = { 225, 402, 73, 10, 6, 135, 3 },
        Fx_MoonHem_21 = { 300, 402, 73, 10, 6, 135, 3 },
        Fx_MoonHem_22 = { 375, 402, 73, 10, 6, 135, 3 },
        Fx_MoonHem_23 = { 450, 402, 73, 10, 6, 135, 3 },
        Fx_MoonHem_24 = { 525, 402, 73, 10, 6, 135, 3 },
        Fx_Stars_1 = { 837, 0, 67, 78, 8, 28, 3 },
        Fx_Stars_2 = { 906, 0, 67, 78, 8, 28, 3 },
        Fx_Stars_3 = { 0, 152, 67, 78, 8, 28, 3 },
        Fx_Stars_4 = { 69, 152, 67, 78, 8, 28, 3 },
        Fx_Stars_5 = { 138, 152, 67, 78, 8, 28, 3 },
        Fx_Stars_6 = { 207, 152, 67, 78, 8, 28, 3 },
        Fx_Stars_7 = { 276, 152, 67, 78, 8, 28, 3 },
        Fx_Stars_8 = { 345, 152, 67, 78, 8, 28, 3 },
        Fx_Stars_9 = { 414, 152, 67, 78, 8, 28, 3 },
        Fx_Stars_10 = { 483, 152, 67, 78, 8, 28, 3 },
        Fx_Stars_11 = { 552, 152, 67, 78, 8, 28, 3 },
        Fx_Stars_12 = { 621, 152, 67, 78, 8, 28, 3 },
        Fx_Stars_13 = { 690, 152, 67, 78, 8, 28, 3 },
        Fx_Stars_14 = { 759, 152, 67, 78, 8, 28, 3 },
        Fx_Stars_15 = { 828, 152, 67, 78, 8, 28, 3 },
        Fx_Stars_16 = { 897, 152, 67, 78, 8, 28, 3 },
        Fx_Stars_17 = { 0, 232, 67, 78, 8, 28, 3 },
        Fx_Stars_18 = { 69, 232, 67, 78, 8, 28, 3 },
        Fx_Stars_19 = { 138, 232, 67, 78, 8, 28, 3 },
        Fx_Stars_20 = { 207, 232, 67, 78, 8, 28, 3 },
        Fx_Stars_21 = { 276, 232, 67, 78, 8, 28, 3 },
        Fx_Stars_22 = { 345, 232, 67, 78, 8, 28, 3 },
        Fx_Stars_23 = { 414, 232, 67, 78, 8, 28, 3 },
        Fx_Stars_24 = { 483, 232, 67, 78, 8, 28, 3 },
        Pattern_Starfall = { 768, 0, 67, 85, 6, 6, 3 },
        Sigil_Moonslip_1 = { 944, 312, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_2 = { 970, 312, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_3 = { 996, 312, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_4 = { 0, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_5 = { 26, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_6 = { 52, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_7 = { 78, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_8 = { 104, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_9 = { 130, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_10 = { 156, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_11 = { 182, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_12 = { 208, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_13 = { 234, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_14 = { 260, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_15 = { 286, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_16 = { 312, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_17 = { 338, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_18 = { 364, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_19 = { 390, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_20 = { 416, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_21 = { 442, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_22 = { 468, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_23 = { 494, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_24 = { 520, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_25 = { 546, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_26 = { 572, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_27 = { 598, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_28 = { 624, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_29 = { 650, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_30 = { 676, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_31 = { 702, 364, 24, 24, 0, 0, 3 },
        Sigil_Moonslip_32 = { 728, 364, 24, 24, 0, 0, 3 },
        TrimGlow_Moonsilver = { 688, 0, 78, 104, 3, 12, 3 },
        Trim_Brass_Moonhem = { 602, 0, 84, 150, 0, 0, 3 },
        Trim_Moonsilver_Battlement = { 258, 0, 84, 150, 0, 0, 3 },
        Trim_Moonsilver_Moonhem = { 516, 0, 84, 150, 0, 0, 3 },
        Trim_Moonsilver_Pennant = { 86, 0, 84, 150, 0, 0, 3 },
        Trim_Moonsilver_Standard = { 172, 0, 84, 150, 0, 0, 3 },
        Trim_Moonsilver_Swallow = { 0, 0, 84, 150, 0, 0, 3 },
        Trim_Moonsilver_Tasselled = { 344, 0, 84, 150, 0, 0, 3 },
        Sigil_Moonslip = { 944, 312, 24, 24, 0, 0, 3 },
        CoinGlow_Crowned = { 1008, 132, 15, 15, -7, -7, 6 },
        Coin_Banded = { 140, 231, 15, 15, -7, -7, 6 },
        Coin_Crowned = { 156, 231, 15, 15, -7, -7, 6 },
        Coin_Laureled = { 172, 231, 15, 15, -7, -7, 6 },
        Coin_Marked = { 188, 231, 15, 15, -7, -7, 6 },
        FrameGlow_Dread_F4 = { 298, 132, 40, 40, 0, 0, 6 },
        Frame_Dread_F1 = { 339, 132, 40, 40, 0, 0, 6 },
        Frame_Dread_F2 = { 380, 132, 40, 40, 0, 0, 6 },
        Frame_Dread_F3 = { 421, 132, 40, 40, 0, 0, 6 },
        Frame_Dread_F4 = { 462, 132, 40, 40, 0, 0, 6 },
        HemGlow_Deepcut_F4 = { 713, 132, 82, 29, 1, 116, 6 },
        HemGlow_Deepcut_R = { 658, 986, 82, 31, 2, 116, 5 },
        HemGlow_Twin_F4 = { 641, 201, 76, 23, 4, 122, 6 },
        HemGlow_Twin_R = { 161, 201, 79, 25, 2, 122, 6 },
        Hem_Deepcut_F1 = { 573, 986, 84, 31, 0, 117, 5 },
        Hem_Deepcut_F2 = { 152, 986, 84, 32, 0, 116, 5 },
        Hem_Deepcut_F3 = { 237, 986, 84, 32, 0, 116, 5 },
        Hem_Deepcut_F4 = { 322, 986, 84, 32, 0, 116, 5 },
        Hem_Deepcut_R = { 407, 986, 84, 32, 0, 116, 5 },
        Hem_Deepcut_T = { 741, 986, 84, 30, 0, 118, 5 },
        Hem_Twin_F1 = { 796, 132, 80, 29, 2, 119, 6 },
        Hem_Twin_F2 = { 492, 986, 80, 32, 2, 116, 5 },
        Hem_Twin_F3 = { 877, 132, 80, 29, 2, 119, 6 },
        Hem_Twin_F4 = { 0, 201, 80, 29, 2, 119, 6 },
        Hem_Twin_R = { 81, 201, 79, 26, 2, 122, 6 },
        Hem_Twin_T = { 826, 986, 80, 30, 2, 118, 5 },
        Knot_Crowned = { 70, 1013, 15, 9, -7, -4, 4 },
        Knot_Laureled = { 86, 1013, 15, 9, -7, -4, 4 },
        Link = { 128, 1013, 3, 4, -1, 0, 4 },
        Num_0 = { 1020, 0, 3, 5, 0, 0, 4 },
        Num_1 = { 1022, 906, 2, 5, 0, 0, 4 },
        Num_2 = { 1020, 151, 3, 5, 0, 0, 4 },
        Num_3 = { 1020, 302, 3, 5, 0, 0, 4 },
        Num_4 = { 1020, 453, 3, 5, 0, 0, 4 },
        Num_5 = { 1020, 604, 3, 5, 0, 0, 4 },
        Num_6 = { 1020, 755, 3, 5, 0, 0, 4 },
        Num_7 = { 102, 1013, 3, 5, 0, 0, 4 },
        Num_8 = { 106, 1013, 3, 5, 0, 0, 4 },
        Num_9 = { 110, 1013, 3, 5, 0, 0, 4 },
        Num_I = { 126, 1013, 1, 5, 0, 0, 4 },
        Num_P = { 114, 1013, 3, 5, 0, 0, 4 },
        Num_V = { 118, 1013, 3, 5, 0, 0, 4 },
        Num_X = { 122, 1013, 3, 5, 0, 0, 4 },
        PatternGlow_Ascent_F4 = { 78, 986, 73, 36, 6, 71, 5 },
        PatternGlow_Ascent_R = { 224, 132, 73, 44, 6, 63, 6 },
        PatternGlow_Crownlets_F4 = { 0, 906, 72, 79, 5, 22, 5 },
        PatternGlow_Crownlets_R = { 73, 906, 72, 79, 5, 22, 5 },
        PatternGlow_Tally_F4 = { 663, 906, 72, 73, 6, 28, 5 },
        PatternGlow_Tally_R = { 736, 906, 72, 73, 6, 28, 5 },
        Pattern_Ascent_F1 = { 204, 231, 77, 14, 0, 77, 6 },
        Pattern_Ascent_F2 = { 788, 201, 77, 22, 0, 69, 6 },
        Pattern_Ascent_F3 = { 907, 986, 77, 30, 0, 61, 5 },
        Pattern_Ascent_F4 = { 0, 986, 77, 38, 0, 53, 5 },
        Pattern_Ascent_R = { 68, 132, 77, 46, 0, 45, 6 },
        Pattern_Ascent_T = { 146, 132, 77, 46, 0, 45, 6 },
        Pattern_Bordure_Deepcut = { 308, 0, 76, 125, 0, 0, 6 },
        Pattern_Bordure_Twin = { 0, 0, 76, 131, 0, 0, 6 },
        Pattern_Crownlets_F1 = { 146, 906, 68, 77, 1, 4, 5 },
        Pattern_Crownlets_F2 = { 854, 906, 74, 81, 1, 4, 4 },
        Pattern_Crownlets_F3 = { 929, 906, 75, 80, 1, 4, 4 },
        Pattern_Crownlets_F4 = { 632, 906, 73, 83, 1, 4, 4 },
        Pattern_Crownlets_R = { 706, 906, 73, 83, 1, 4, 4 },
        Pattern_Crownlets_T = { 780, 906, 73, 83, 1, 4, 4 },
        Pattern_Embattled_Deepcut = { 866, 201, 76, 21, 0, 0, 6 },
        Pattern_Embattled_Twin = { 943, 201, 76, 21, 0, 0, 6 },
        Pattern_Flaunches_Deepcut = { 478, 906, 76, 95, 0, 15, 4 },
        Pattern_Flaunches_Twin = { 555, 906, 76, 95, 0, 15, 4 },
        Pattern_Fretty_Deepcut = { 462, 0, 76, 124, 0, 0, 6 },
        Pattern_Fretty_Twin = { 77, 0, 76, 131, 0, 0, 6 },
        Pattern_Gyronny_Deepcut = { 385, 0, 76, 125, 0, 0, 6 },
        Pattern_Gyronny_Twin = { 154, 0, 76, 131, 0, 0, 6 },
        Pattern_Pily_Deepcut = { 511, 906, 75, 73, 0, 0, 5 },
        Pattern_Pily_Twin = { 587, 906, 75, 73, 0, 0, 5 },
        Pattern_Seme_Deepcut = { 616, 0, 76, 119, 0, 3, 6 },
        Pattern_Seme_Twin = { 693, 0, 76, 119, 0, 3, 6 },
        Pattern_Tally_F1 = { 0, 1013, 69, 10, 4, 62, 4 },
        Pattern_Tally_F2 = { 718, 201, 69, 23, 4, 62, 6 },
        Pattern_Tally_F3 = { 215, 906, 73, 75, 2, 10, 5 },
        Pattern_Tally_F4 = { 289, 906, 73, 75, 2, 10, 5 },
        Pattern_Tally_R = { 363, 906, 73, 75, 2, 10, 5 },
        Pattern_Tally_T = { 437, 906, 73, 75, 2, 10, 5 },
        Pattern_Wavy_Deepcut = { 539, 0, 76, 120, 0, 4, 6 },
        Pattern_Wavy_Twin = { 231, 0, 76, 127, 0, 4, 6 },
        PlateGlow_Crowned = { 0, 231, 27, 19, -13, -11, 6 },
        Plate_Banded = { 28, 231, 27, 19, -13, -11, 6 },
        Plate_Crowned = { 56, 231, 27, 19, -13, -11, 6 },
        Plate_Laureled = { 84, 231, 27, 19, -13, -11, 6 },
        Plate_Marked = { 112, 231, 27, 19, -13, -11, 6 },
        Ribbon_Crowned_1 = { 1005, 906, 16, 68, -8, 0, 4 },
        Ribbon_Crowned_10 = { 809, 906, 16, 68, -8, 0, 5 },
        Ribbon_Crowned_11 = { 826, 906, 16, 68, -8, 0, 5 },
        Ribbon_Crowned_12 = { 843, 906, 16, 68, -8, 0, 5 },
        Ribbon_Crowned_13 = { 860, 906, 16, 68, -8, 0, 5 },
        Ribbon_Crowned_14 = { 877, 906, 16, 68, -8, 0, 5 },
        Ribbon_Crowned_15 = { 894, 906, 16, 68, -8, 0, 5 },
        Ribbon_Crowned_16 = { 911, 906, 16, 68, -8, 0, 5 },
        Ribbon_Crowned_2 = { 928, 906, 16, 68, -8, 0, 5 },
        Ribbon_Crowned_3 = { 945, 906, 16, 68, -8, 0, 5 },
        Ribbon_Crowned_4 = { 962, 906, 16, 68, -8, 0, 5 },
        Ribbon_Crowned_5 = { 979, 906, 16, 68, -8, 0, 5 },
        Ribbon_Crowned_6 = { 996, 906, 16, 68, -8, 0, 5 },
        Ribbon_Crowned_7 = { 770, 0, 16, 68, -8, 0, 6 },
        Ribbon_Crowned_8 = { 787, 0, 16, 68, -8, 0, 6 },
        Ribbon_Crowned_9 = { 804, 0, 16, 68, -8, 0, 6 },
        Ribbon_Laureled_1 = { 821, 0, 16, 68, -8, 0, 6 },
        Ribbon_Laureled_10 = { 838, 0, 16, 68, -8, 0, 6 },
        Ribbon_Laureled_11 = { 855, 0, 16, 68, -8, 0, 6 },
        Ribbon_Laureled_12 = { 872, 0, 16, 68, -8, 0, 6 },
        Ribbon_Laureled_13 = { 889, 0, 16, 68, -8, 0, 6 },
        Ribbon_Laureled_14 = { 906, 0, 16, 68, -8, 0, 6 },
        Ribbon_Laureled_15 = { 923, 0, 16, 68, -8, 0, 6 },
        Ribbon_Laureled_16 = { 940, 0, 16, 68, -8, 0, 6 },
        Ribbon_Laureled_2 = { 957, 0, 16, 68, -8, 0, 6 },
        Ribbon_Laureled_3 = { 974, 0, 16, 68, -8, 0, 6 },
        Ribbon_Laureled_4 = { 991, 0, 16, 68, -8, 0, 6 },
        Ribbon_Laureled_5 = { 1008, 0, 16, 68, -8, 0, 6 },
        Ribbon_Laureled_6 = { 0, 132, 16, 68, -8, 0, 6 },
        Ribbon_Laureled_7 = { 17, 132, 16, 68, -8, 0, 6 },
        Ribbon_Laureled_8 = { 34, 132, 16, 68, -8, 0, 6 },
        Ribbon_Laureled_9 = { 51, 132, 16, 68, -8, 0, 6 },
        RodGlow_Podium_F4 = { 985, 986, 34, 30, -17, -17, 5 },
        RodGlow_Podium_T = { 503, 132, 34, 30, -17, -17, 6 },
        Rod_Podium_F1 = { 538, 132, 34, 30, -17, -17, 6 },
        Rod_Podium_F2 = { 573, 132, 34, 30, -17, -17, 6 },
        Rod_Podium_F3 = { 608, 132, 34, 30, -17, -17, 6 },
        Rod_Podium_F4 = { 643, 132, 34, 30, -17, -17, 6 },
        Rod_Podium_T = { 678, 132, 34, 30, -17, -17, 6 },
        Sigil_Horn_F1 = { 958, 132, 24, 24, 0, 0, 6 },
        Sigil_Horn_F2 = { 983, 132, 24, 24, 0, 0, 6 },
        Sigil_Horn_F3 = { 241, 201, 24, 24, 0, 0, 6 },
        Sigil_Horn_F4 = { 266, 201, 24, 24, 0, 0, 6 },
        Sigil_Horn_R = { 291, 201, 24, 24, 0, 0, 6 },
        Sigil_Horn_T = { 316, 201, 24, 24, 0, 0, 6 },
        Sigil_Hourglass_F1 = { 341, 201, 24, 24, 0, 0, 6 },
        Sigil_Hourglass_F2 = { 366, 201, 24, 24, 0, 0, 6 },
        Sigil_Hourglass_F3 = { 391, 201, 24, 24, 0, 0, 6 },
        Sigil_Hourglass_F4 = { 416, 201, 24, 24, 0, 0, 6 },
        Sigil_Hourglass_R = { 441, 201, 24, 24, 0, 0, 6 },
        Sigil_Hourglass_T = { 466, 201, 24, 24, 0, 0, 6 },
        Sigil_Trophy_F1 = { 491, 201, 24, 24, 0, 0, 6 },
        Sigil_Trophy_F2 = { 516, 201, 24, 24, 0, 0, 6 },
        Sigil_Trophy_F3 = { 541, 201, 24, 24, 0, 0, 6 },
        Sigil_Trophy_F4 = { 566, 201, 24, 24, 0, 0, 6 },
        Sigil_Trophy_R = { 591, 201, 24, 24, 0, 0, 6 },
        Sigil_Trophy_T = { 616, 201, 24, 24, 0, 0, 6 },
        TrimGlow_Milestones_F4 = { 158, 906, 79, 105, 2, 11, 4 },
        TrimGlow_Milestones_R = { 0, 906, 78, 106, 3, 12, 4 },
        TrimGlow_Sealwork_F4 = { 238, 906, 79, 105, 2, 11, 4 },
        TrimGlow_Sealwork_R = { 79, 906, 78, 106, 3, 12, 4 },
        TrimGlow_Unbroken_F4 = { 318, 906, 79, 104, 2, 11, 4 },
        TrimGlow_Unbroken_R = { 398, 906, 79, 104, 3, 12, 4 },
        FinialGlow_SunlessIII_L = { 276, 739, 20, 20, 0, 0, 7 },
        FinialGlow_SunlessIII_R = { 297, 739, 20, 20, 0, 0, 7 },
        Finial_SunlessIII_L = { 318, 739, 20, 20, 0, 0, 7 },
        Finial_SunlessIII_R = { 339, 739, 20, 20, 0, 0, 7 },
        Finial_SunlessII_L = { 360, 739, 20, 20, 0, 0, 7 },
        Finial_SunlessII_R = { 381, 739, 20, 20, 0, 0, 7 },
        Finial_SunlessI_L = { 402, 739, 20, 20, 0, 0, 7 },
        Finial_SunlessI_R = { 423, 739, 20, 20, 0, 0, 7 },
        FrameGlow_Smoulder_F1_Battlement = { 935, 702, 84, 29, 0, 115, 7 },
        FrameGlow_Smoulder_F1_Deepcut = { 595, 702, 84, 31, 0, 115, 7 },
        FrameGlow_Smoulder_F1_Pennant = { 340, 702, 84, 34, 0, 114, 7 },
        FrameGlow_Smoulder_F1_Standard = { 85, 739, 84, 28, 0, 115, 7 },
        FrameGlow_Smoulder_F1_Swallow = { 510, 702, 84, 33, 0, 115, 7 },
        FrameGlow_Smoulder_F1_Tasselled = { 765, 702, 84, 30, 0, 114, 7 },
        FrameGlow_Smoulder_F1_Twin = { 425, 702, 84, 34, 0, 114, 7 },
        FrameGlow_Smoulder_F2_Battlement = { 85, 637, 84, 63, 0, 80, 7 },
        FrameGlow_Smoulder_F2_Deepcut = { 935, 540, 84, 64, 0, 80, 7 },
        FrameGlow_Smoulder_F2_Pennant = { 510, 540, 84, 69, 0, 79, 7 },
        FrameGlow_Smoulder_F2_Standard = { 255, 637, 84, 62, 0, 80, 7 },
        FrameGlow_Smoulder_F2_Swallow = { 680, 540, 84, 68, 0, 80, 7 },
        FrameGlow_Smoulder_F2_Tasselled = { 170, 637, 84, 63, 0, 79, 7 },
        FrameGlow_Smoulder_F2_Twin = { 595, 540, 84, 69, 0, 79, 7 },
        FrameGlow_Smoulder_F3_Battlement = { 595, 436, 84, 98, 0, 47, 7 },
        FrameGlow_Smoulder_F3_Deepcut = { 425, 436, 84, 99, 0, 47, 7 },
        FrameGlow_Smoulder_F3_Pennant = { 340, 436, 84, 101, 0, 47, 7 },
        FrameGlow_Smoulder_F3_Standard = { 0, 540, 84, 96, 0, 47, 7 },
        FrameGlow_Smoulder_F3_Swallow = { 510, 436, 84, 99, 0, 47, 7 },
        FrameGlow_Smoulder_F3_Tasselled = { 85, 540, 84, 93, 0, 47, 7 },
        FrameGlow_Smoulder_F3_Twin = { 935, 302, 84, 103, 0, 47, 7 },
        FrameGlow_Smoulder_F4_Battlement = { 425, 302, 84, 128, 0, 17, 7 },
        FrameGlow_Smoulder_F4_Deepcut = { 255, 302, 84, 130, 0, 17, 7 },
        FrameGlow_Smoulder_F4_Pennant = { 340, 302, 84, 129, 0, 17, 7 },
        FrameGlow_Smoulder_F4_Standard = { 765, 302, 84, 127, 0, 17, 7 },
        FrameGlow_Smoulder_F4_Swallow = { 170, 302, 84, 132, 0, 17, 7 },
        FrameGlow_Smoulder_F4_Tasselled = { 510, 302, 84, 128, 0, 17, 7 },
        FrameGlow_Smoulder_F4_Twin = { 765, 151, 84, 133, 0, 17, 7 },
        Frame_Smoulder_F1_Battlement = { 850, 702, 84, 30, 0, 115, 7 },
        Frame_Smoulder_F1_Deepcut = { 170, 702, 84, 35, 0, 115, 7 },
        Frame_Smoulder_F1_Pennant = { 0, 702, 84, 36, 0, 114, 7 },
        Frame_Smoulder_F1_Standard = { 0, 739, 84, 29, 0, 115, 7 },
        Frame_Smoulder_F1_Swallow = { 255, 702, 84, 35, 0, 115, 7 },
        Frame_Smoulder_F1_Tasselled = { 680, 702, 84, 31, 0, 114, 7 },
        Frame_Smoulder_F1_Twin = { 85, 702, 84, 36, 0, 114, 7 },
        Frame_Smoulder_F2_Battlement = { 850, 540, 84, 65, 0, 80, 7 },
        Frame_Smoulder_F2_Deepcut = { 340, 540, 84, 70, 0, 80, 7 },
        Frame_Smoulder_F2_Pennant = { 170, 540, 84, 71, 0, 79, 7 },
        Frame_Smoulder_F2_Standard = { 0, 637, 84, 64, 0, 80, 7 },
        Frame_Smoulder_F2_Swallow = { 425, 540, 84, 70, 0, 80, 7 },
        Frame_Smoulder_F2_Tasselled = { 765, 540, 84, 66, 0, 79, 7 },
        Frame_Smoulder_F2_Twin = { 255, 540, 84, 71, 0, 79, 7 },
        Frame_Smoulder_F3_Battlement = { 680, 436, 84, 98, 0, 47, 7 },
        Frame_Smoulder_F3_Deepcut = { 0, 436, 84, 103, 0, 47, 7 },
        Frame_Smoulder_F3_Pennant = { 85, 436, 84, 103, 0, 47, 7 },
        Frame_Smoulder_F3_Standard = { 850, 436, 84, 97, 0, 47, 7 },
        Frame_Smoulder_F3_Swallow = { 170, 436, 84, 103, 0, 47, 7 },
        Frame_Smoulder_F3_Tasselled = { 765, 436, 84, 98, 0, 47, 7 },
        Frame_Smoulder_F3_Twin = { 255, 436, 84, 103, 0, 47, 7 },
        Frame_Smoulder_F4_Battlement = { 595, 302, 84, 128, 0, 17, 7 },
        Frame_Smoulder_F4_Deepcut = { 850, 151, 84, 133, 0, 17, 7 },
        Frame_Smoulder_F4_Pennant = { 935, 151, 84, 133, 0, 17, 7 },
        Frame_Smoulder_F4_Standard = { 850, 302, 84, 127, 0, 17, 7 },
        Frame_Smoulder_F4_Swallow = { 0, 302, 84, 133, 0, 17, 7 },
        Frame_Smoulder_F4_Tasselled = { 680, 302, 84, 128, 0, 17, 7 },
        Frame_Smoulder_F4_Twin = { 85, 302, 84, 133, 0, 17, 7 },
        Fx_TCorona_1 = { 340, 637, 53, 52, 15, 29, 7 },
        Fx_TCorona_10 = { 394, 637, 53, 52, 15, 29, 7 },
        Fx_TCorona_11 = { 448, 637, 53, 52, 15, 29, 7 },
        Fx_TCorona_12 = { 502, 637, 53, 52, 15, 29, 7 },
        Fx_TCorona_2 = { 556, 637, 53, 52, 15, 29, 7 },
        Fx_TCorona_3 = { 610, 637, 53, 52, 15, 29, 7 },
        Fx_TCorona_4 = { 664, 637, 53, 52, 15, 29, 7 },
        Fx_TCorona_5 = { 718, 637, 53, 52, 15, 29, 7 },
        Fx_TCorona_6 = { 772, 637, 53, 52, 15, 29, 7 },
        Fx_TCorona_7 = { 826, 637, 53, 52, 15, 29, 7 },
        Fx_TCorona_8 = { 880, 637, 53, 52, 15, 29, 7 },
        Fx_TCorona_9 = { 934, 637, 53, 52, 15, 29, 7 },
        Glyph_BlackSun = { 444, 739, 13, 13, 0, 0, 7 },
        HemGlow_Allsworn = { 458, 739, 77, 5, 5, 148, 7 },
        Hem_Allsworn = { 170, 739, 80, 28, 3, 128, 7 },
        Sigil_SunlessSun = { 251, 739, 24, 24, 0, 0, 7 },
        TrimGlow_CoronaIII = { 935, 436, 82, 97, 1, 23, 7 },
        Trim_CoronaIII_Battlement = { 0, 0, 84, 150, 0, 0, 7 },
        Trim_CoronaIII_Deepcut = { 85, 0, 84, 150, 0, 0, 7 },
        Trim_CoronaIII_Pennant = { 170, 0, 84, 150, 0, 0, 7 },
        Trim_CoronaIII_Standard = { 255, 0, 84, 150, 0, 0, 7 },
        Trim_CoronaIII_Swallow = { 340, 0, 84, 150, 0, 0, 7 },
        Trim_CoronaIII_Tasselled = { 425, 0, 84, 150, 0, 0, 7 },
        Trim_CoronaIII_Twin = { 510, 0, 84, 150, 0, 0, 7 },
        Trim_CoronaII_Battlement = { 595, 0, 84, 150, 0, 0, 7 },
        Trim_CoronaII_Deepcut = { 680, 0, 84, 150, 0, 0, 7 },
        Trim_CoronaII_Pennant = { 765, 0, 84, 150, 0, 0, 7 },
        Trim_CoronaII_Standard = { 850, 0, 84, 150, 0, 0, 7 },
        Trim_CoronaII_Swallow = { 935, 0, 84, 150, 0, 0, 7 },
        Trim_CoronaII_Tasselled = { 0, 151, 84, 150, 0, 0, 7 },
        Trim_CoronaII_Twin = { 85, 151, 84, 150, 0, 0, 7 },
        Trim_CoronaI_Battlement = { 170, 151, 84, 150, 0, 0, 7 },
        Trim_CoronaI_Deepcut = { 255, 151, 84, 150, 0, 0, 7 },
        Trim_CoronaI_Pennant = { 340, 151, 84, 150, 0, 0, 7 },
        Trim_CoronaI_Standard = { 425, 151, 84, 150, 0, 0, 7 },
        Trim_CoronaI_Swallow = { 510, 151, 84, 150, 0, 0, 7 },
        Trim_CoronaI_Tasselled = { 595, 151, 84, 150, 0, 0, 7 },
        Trim_CoronaI_Twin = { 680, 151, 84, 150, 0, 0, 7 }
    }
};

for _, v in { "Brass", "Ironbound", "Lanternchain", "Laurel", "Moonsilver", "Saddle", "Verdant", "Warden" } do
    local v3 = v;

    for _, v2 in { "Deepcut", "Twin" } do
        table.insert(v1, "Trim_" .. v3 .. "_" .. v2);
    end;
end;

for _, v in { "Milestones", "Unbroken", "Sealwork" } do
    local v4 = v;

    for _, v2 in { "F1", "F2", "F3", "F4", "T", "R" } do
        local v5 = v2;

        for _, v3 in { "Swallow", "Pennant", "Standard", "Battlement", "Tasselled", "Deepcut", "Twin" } do
            table.insert(v1, "Trim_" .. v4 .. "_" .. v5 .. "_" .. v3);
        end;
    end;
end;

table.sort(v1);

for i, v in v1 do
    local v6 = (i - 1) % 72;
    u2.Sprites[v] = {
        v6 % 12 * 85,
        v6 // 12 * 151,
        84,
        150,
        0,
        0,
        i <= 72 and 4 or 5
    };
end;

local function feat(p7, p8) -- Line: 307
    return {
        Key = p7,
        Tier = p8
    };
end;

local function lights(p9, p10, p11) -- Line: 311
    local v12 = {
        Dir = 0,
        Sway = 0.6,
        Size = 2,
        Colours = p9,
        Count = 3 + (p10 or 0),
        Lanes = { 0.3, 0.5, 0.7 },
        Life = { 2.6, 3.8 },
        Travel = { 0, 0 },
        Start = { 0.15, 0.18 }
    };

    for i, v in p11 or {} do
        v12[i] = v;
    end;

    return v12;
end;

local v13 = {
    F1 = lights({ Color3.fromRGB(236, 236, 242), Color3.fromRGB(170, 170, 182), Color3.fromRGB(96, 96, 110) }),
    F2 = lights({ Color3.fromRGB(255, 228, 184), Color3.fromRGB(216, 152, 92), Color3.fromRGB(132, 80, 40) }),
    F3 = lights({ Color3.fromRGB(255, 255, 255), Color3.fromRGB(208, 214, 228), Color3.fromRGB(122, 130, 148) }),
    F4 = lights({ Color3.fromRGB(255, 248, 216), Color3.fromRGB(255, 212, 120), Color3.fromRGB(214, 150, 60) }, 3),
    T = lights({ Color3.fromRGB(255, 236, 190), Color3.fromRGB(250, 190, 110), Color3.fromRGB(200, 72, 56) }, 4, {
        Dir = -1,
        Travel = { 0.03, 0.07 }
    }),
    R = lights({ Color3.fromRGB(232, 255, 248), Color3.fromRGB(150, 240, 220), Color3.fromRGB(40, 150, 130) }, 3, {
        Trail = true
    })
};
u2.Default = {
    Dye = "Azure",
    Pattern = "None",
    Trim = "Brass",
    End = "Swallow",
    Sigil = "Boss",
    Aura = "None",
    Frame = "None",
    Rod = "None",
    Finial = "None",
    Season = "None"
};
u2.Pieces = {
    Dye = {
        {
            Id = "Azure",
            Name = "Azure",
            Guild = true,
            Colour = Color3.fromRGB(40, 88, 164)
        },
        {
            Id = "Gules",
            Name = "Gules",
            Guild = true,
            Colour = Color3.fromRGB(156, 40, 40)
        },
        {
            Id = "Vert",
            Name = "Vert",
            Guild = true,
            Colour = Color3.fromRGB(40, 110, 66)
        },
        {
            Id = "Purpure",
            Name = "Purpure",
            Guild = true,
            Colour = Color3.fromRGB(102, 54, 140)
        },
        {
            Id = "Sable",
            Name = "Sable",
            Guild = true,
            Colour = Color3.fromRGB(40, 38, 46)
        },
        {
            Id = "Or",
            Name = "Or",
            Guild = true,
            Colour = Color3.fromRGB(196, 152, 52)
        },
        {
            Id = "Argent",
            Name = "Argent",
            Guild = true,
            Colour = Color3.fromRGB(204, 204, 210)
        },
        {
            Id = "Tenne",
            Name = "Tenné",
            Guild = true,
            Colour = Color3.fromRGB(180, 96, 36)
        },
        {
            Id = "Embersky",
            Name = "Embersky",
            Level = 3,
            Guild = true,
            Fade = { Color3.fromRGB(150, 60, 40), Color3.fromRGB(60, 30, 70) }
        },
        {
            Id = "Frostfall",
            Name = "Frostfall",
            Level = 3,
            Guild = true,
            Fade = { Color3.fromRGB(40, 70, 120), Color3.fromRGB(140, 150, 170) }
        },
        {
            Id = "Harvest",
            Name = "Harvest",
            Level = 3,
            Guild = true,
            Fade = { Color3.fromRGB(40, 90, 60), Color3.fromRGB(150, 130, 60) }
        },
        {
            Id = "Nightfall",
            Name = "Nightfall",
            Level = 3,
            Guild = true,
            Fade = { Color3.fromRGB(30, 30, 40), Color3.fromRGB(120, 40, 50) }
        },
        {
            Id = "Hearth",
            Name = "Hearth",
            Level = 3,
            Guild = true,
            Fade = { Color3.fromRGB(170, 140, 80), Color3.fromRGB(110, 50, 30) }
        },
        {
            Id = "Midnight",
            Name = "Midnight",
            Guild = true,
            Only = "8436e86cd1714b3e",
            Fade = { Color3.fromRGB(14, 16, 30), Color3.fromRGB(52, 40, 78) }
        }
    },
    Pattern = {
        {
            Id = "None"
        },
        {
            Id = "Wavy",
            Name = "Wavy",
            Level = 5,
            Guild = true
        },
        {
            Id = "Bordure",
            Name = "Bordure",
            Level = 5,
            Guild = true
        },
        {
            Id = "Pily",
            Name = "Pily",
            Level = 5,
            Guild = true
        },
        {
            Id = "Seme",
            Name = "Starry",
            Level = 5,
            Guild = true
        },
        {
            Id = "Gyronny",
            Name = "Gyronny",
            Guild = true
        },
        {
            Id = "Flaunches",
            Name = "Flaunches",
            Guild = true
        },
        {
            Id = "Embattled",
            Name = "Embattled",
            Level = 5,
            Guild = true
        },
        {
            Id = "Fretty",
            Name = "Fretty",
            Level = 5,
            Guild = true
        },
        {
            Id = "Starfall",
            Name = "Starfall",
            Guild = true,
            Only = "8436e86cd1714b3e",
            Untinted = true,
            Anim = {
                Prefix = "Fx_Stars_",
                Rate = 8
            }
        },
        {
            Id = "Tally",
            Name = "Tally",
            Guild = true,
            Untinted = true,
            Style = "Forged",
            Feat = {
                Key = "Tally",
                Tier = 1
            }
        },
        {
            Id = "TallyThread",
            Base = "Tally",
            Name = "Stitched tally",
            Guild = true,
            Untinted = true,
            Style = "Thread",
            Feat = {
                Key = "Tally",
                Tier = 5
            }
        },
        {
            Id = "TallyRune",
            Base = "Tally",
            Name = "Runecut tally",
            Guild = true,
            Untinted = true,
            Style = "Rune",
            Feat = {
                Key = "Tally",
                Tier = 6
            }
        },
        {
            Id = "Ascent",
            Name = "Ascent",
            Guild = true,
            Untinted = true,
            Style = "Forged",
            Feat = {
                Key = "Ascent",
                Tier = 1
            }
        },
        {
            Id = "AscentThread",
            Base = "Ascent",
            Name = "Stitched ascent",
            Guild = true,
            Untinted = true,
            Style = "Thread",
            Feat = {
                Key = "Ascent",
                Tier = 5
            }
        },
        {
            Id = "AscentRune",
            Base = "Ascent",
            Name = "Runecut ascent",
            Guild = true,
            Untinted = true,
            Style = "Rune",
            Feat = {
                Key = "Ascent",
                Tier = 6
            }
        },
        {
            Id = "Crownlets",
            Name = "Crownlets",
            Guild = true,
            Untinted = true,
            Style = "Forged",
            Feat = {
                Key = "Crownbreakers",
                Tier = 1
            }
        },
        {
            Id = "CrownletsThread",
            Base = "Crownlets",
            Name = "Stitched crownlets",
            Guild = true,
            Untinted = true,
            Style = "Thread",
            Feat = {
                Key = "Crownbreakers",
                Tier = 5
            }
        },
        {
            Id = "CrownletsRune",
            Base = "Crownlets",
            Name = "Runecut crownlets",
            Guild = true,
            Untinted = true,
            Style = "Rune",
            Feat = {
                Key = "Crownbreakers",
                Tier = 6
            }
        }
    },
    Trim = {
        {
            Id = "Brass"
        },
        {
            Id = "Saddle",
            Name = "Saddle stitch",
            Level = 2,
            Guild = true
        },
        {
            Id = "Ironbound",
            Name = "Ironbound",
            Level = 2,
            Guild = true
        },
        {
            Id = "Lanternchain",
            Name = "Lantern chain",
            Level = 6,
            Guild = true
        },
        {
            Id = "Warden",
            Name = "Warden",
            Level = 7,
            Guild = true
        },
        {
            Id = "Verdant",
            Name = "Verdigris",
            Level = 7,
            Guild = true
        },
        {
            Id = "Laurel",
            Name = "Laurel and ribbon",
            Level = 9,
            Guild = true
        },
        {
            Id = "Moonsilver",
            Name = "Moonsilver",
            Guild = true,
            Only = "8436e86cd1714b3e",
            Anim = {
                Glow = "TrimGlow_Moonsilver",
                Period = 3.2,
                Min = 0.3,
                Max = 1,
                Corona = "Fx_Corona_",
                Rate = 10
            }
        },
        {
            Id = "Milestones",
            Name = "Milestones",
            Guild = true,
            Style = "Forged",
            Feat = {
                Key = "LongRoad",
                Tier = 1
            }
        },
        {
            Id = "MilestonesThread",
            Base = "Milestones",
            Name = "Stitched milestones",
            Guild = true,
            Style = "Thread",
            Feat = {
                Key = "LongRoad",
                Tier = 5
            }
        },
        {
            Id = "MilestonesRune",
            Base = "Milestones",
            Name = "Runecut milestones",
            Guild = true,
            Style = "Rune",
            Feat = {
                Key = "LongRoad",
                Tier = 6
            }
        },
        {
            Id = "Unbroken",
            Name = "Unbroken",
            Guild = true,
            Style = "Forged",
            Feat = {
                Key = "Unbroken",
                Tier = 1
            }
        },
        {
            Id = "UnbrokenThread",
            Base = "Unbroken",
            Name = "Stitched unbroken",
            Guild = true,
            Style = "Thread",
            Feat = {
                Key = "Unbroken",
                Tier = 5
            }
        },
        {
            Id = "UnbrokenRune",
            Base = "Unbroken",
            Name = "Runecut unbroken",
            Guild = true,
            Style = "Rune",
            Feat = {
                Key = "Unbroken",
                Tier = 6
            }
        },
        {
            Id = "Sealwork",
            Name = "Sealwork",
            Guild = true,
            Style = "Forged",
            Feat = {
                Key = "SwornWork",
                Tier = 1
            }
        },
        {
            Id = "SealworkThread",
            Base = "Sealwork",
            Name = "Stitched sealwork",
            Guild = true,
            Style = "Thread",
            Feat = {
                Key = "SwornWork",
                Tier = 5
            }
        },
        {
            Id = "SealworkRune",
            Base = "Sealwork",
            Name = "Runecut sealwork",
            Guild = true,
            Style = "Rune",
            Feat = {
                Key = "SwornWork",
                Tier = 6
            }
        },
        {
            Id = "CoronaI",
            Name = "Corona I",
            Guild = true,
            Totality = "Corona",
            TotalityTier = 1
        },
        {
            Id = "CoronaII",
            Name = "Corona II",
            Guild = true,
            Totality = "Corona",
            TotalityTier = 2
        },
        {
            Id = "CoronaIII",
            Name = "Corona III",
            Guild = true,
            Totality = "Corona",
            TotalityTier = 3,
            Anim = {
                Glow = "TrimGlow_CoronaIII",
                Period = 3.4,
                Min = 0.3,
                Max = 1,
                Corona = "Fx_TCorona_",
                Rate = 8
            }
        }
    },
    End = {
        {
            Id = "Swallow"
        },
        {
            Id = "Pennant",
            Name = "Pennant",
            Guild = true,
            Tassels = "Middle"
        },
        {
            Id = "Standard",
            Name = "Standard",
            Level = 4,
            Guild = true,
            Tassels = "Corners"
        },
        {
            Id = "Battlement",
            Name = "Battlement",
            Level = 7,
            Guild = true
        },
        {
            Id = "Tasselled",
            Name = "Tasselled",
            Level = 9,
            Guild = true
        },
        {
            Id = "Moonhem",
            Name = "Moonhem",
            Guild = true,
            Only = "8436e86cd1714b3e",
            Fallback = "Swallow",
            Anim = {
                Prefix = "Fx_MoonHem_",
                Rate = 8
            }
        },
        {
            Id = "Deepcut",
            Name = "Deepcut",
            Guild = true,
            Shape = "Deepcut",
            Style = "Forged",
            Feat = {
                Key = "DeepDread",
                Tier = 1
            }
        },
        {
            Id = "DeepcutThread",
            Base = "Deepcut",
            Name = "Stitched deepcut",
            Guild = true,
            Shape = "Deepcut",
            Style = "Thread",
            Feat = {
                Key = "DeepDread",
                Tier = 5
            }
        },
        {
            Id = "DeepcutRune",
            Base = "Deepcut",
            Name = "Runecut deepcut",
            Guild = true,
            Shape = "Deepcut",
            Style = "Rune",
            Feat = {
                Key = "DeepDread",
                Tier = 6
            }
        },
        {
            Id = "Twin",
            Name = "Twin tails",
            Guild = true,
            Shape = "Twin",
            Style = "Forged",
            Feat = {
                Key = "ShoulderToShoulder",
                Tier = 1
            }
        },
        {
            Id = "TwinThread",
            Base = "Twin",
            Name = "Stitched tails",
            Guild = true,
            Shape = "Twin",
            Style = "Thread",
            Feat = {
                Key = "ShoulderToShoulder",
                Tier = 5
            }
        },
        {
            Id = "TwinRune",
            Base = "Twin",
            Name = "Runecut tails",
            Guild = true,
            Shape = "Twin",
            Style = "Rune",
            Feat = {
                Key = "ShoulderToShoulder",
                Tier = 6
            }
        },
        {
            Id = "Allsworn",
            Name = "Allsworn hem",
            Guild = true,
            Shape = "Standard",
            Totality = "AllswornHem",
            Art = "Hem_Allsworn",
            ArtGlow = "HemGlow_Allsworn"
        }
    },
    Sigil = {
        {
            Id = "Boss",
            Name = "Medallion"
        },
        {
            Id = "Keep",
            Name = "Keep",
            Guild = true
        },
        {
            Id = "Moon",
            Name = "Moon",
            Guild = true
        },
        {
            Id = "Flame",
            Name = "Flame",
            Guild = true
        },
        {
            Id = "Skull",
            Name = "Skull",
            Guild = true
        },
        {
            Id = "Key",
            Name = "Key",
            Guild = true
        },
        {
            Id = "Star",
            Name = "Star",
            Guild = true
        },
        {
            Id = "Lantern",
            Name = "Lantern",
            Guild = true
        },
        {
            Id = "Anvil",
            Name = "Anvil",
            Guild = true
        },
        {
            Id = "Bell",
            Name = "Bell",
            Guild = true
        },
        {
            Id = "Flag",
            Name = "Flag",
            Guild = true
        },
        {
            Id = "Crown",
            Name = "Crown",
            Level = 9,
            Guild = true
        },
        {
            Id = "Chalice",
            Name = "Chalice",
            Level = 9,
            Guild = true
        },
        {
            Id = "Moonslip",
            Name = "Slipped moon",
            Guild = true,
            Only = "8436e86cd1714b3e",
            Anim = {
                Prefix = "Sigil_Moonslip_",
                Rate = 10,
                Glow = Color3.fromRGB(150, 190, 255)
            }
        },
        {
            Id = "Hourglass",
            Name = "Hourglass",
            Guild = true,
            Untinted = true,
            Style = "Forged",
            Feat = {
                Key = "TodaysRoad",
                Tier = 1
            }
        },
        {
            Id = "HourglassThread",
            Base = "Hourglass",
            Name = "Stitched hourglass",
            Guild = true,
            Untinted = true,
            Style = "Thread",
            Feat = {
                Key = "TodaysRoad",
                Tier = 5
            }
        },
        {
            Id = "HourglassRune",
            Base = "Hourglass",
            Name = "Runecut hourglass",
            Guild = true,
            Untinted = true,
            Style = "Rune",
            Feat = {
                Key = "TodaysRoad",
                Tier = 6
            }
        },
        {
            Id = "Trophy",
            Name = "Trophy",
            Guild = true,
            Untinted = true,
            Style = "Forged",
            Feat = {
                Key = "TrophyHall",
                Tier = 1
            }
        },
        {
            Id = "TrophyThread",
            Base = "Trophy",
            Name = "Stitched trophy",
            Guild = true,
            Untinted = true,
            Style = "Thread",
            Feat = {
                Key = "TrophyHall",
                Tier = 5
            }
        },
        {
            Id = "TrophyRune",
            Base = "Trophy",
            Name = "Runecut trophy",
            Guild = true,
            Untinted = true,
            Style = "Rune",
            Feat = {
                Key = "TrophyHall",
                Tier = 6
            }
        },
        {
            Id = "Horn",
            Name = "Broken horn",
            Guild = true,
            Untinted = true,
            Style = "Forged",
            Feat = {
                Key = "Huntbreakers",
                Tier = 1
            }
        },
        {
            Id = "HornThread",
            Base = "Horn",
            Name = "Stitched horn",
            Guild = true,
            Untinted = true,
            Style = "Thread",
            Feat = {
                Key = "Huntbreakers",
                Tier = 5
            }
        },
        {
            Id = "HornRune",
            Base = "Horn",
            Name = "Runecut horn",
            Guild = true,
            Untinted = true,
            Style = "Rune",
            Feat = {
                Key = "Huntbreakers",
                Tier = 6
            }
        },
        {
            Id = "SunlessSun",
            Name = "Black Sun",
            Guild = true,
            Untinted = true,
            Totality = "BlackSun",
            Anim = {
                Glow = Color3.fromRGB(222, 226, 246)
            }
        }
    },
    Aura = {
        {
            Id = "None"
        },
        {
            Id = "Lanternlight",
            Name = "Lantern motes",
            Guild = true,
            Motes = {
                Dir = -1,
                Count = 8,
                Sway = 1.5,
                Colours = {
                    Color3.fromRGB(255, 238, 196),
                    Color3.fromRGB(255, 200, 118),
                    Color3.fromRGB(220, 136, 62),
                    Color3.fromRGB(128, 70, 34)
                },
                Life = { 3.4, 4.8 },
                Travel = { 0.16, 0.28 },
                Start = { 0.5, 0.95 }
            }
        },
        {
            Id = "Ashfall",
            Name = "Ashfall",
            Guild = true,
            Motes = {
                Dir = 1,
                Count = 10,
                Sway = 3,
                Colours = {
                    Color3.fromRGB(255, 190, 130),
                    Color3.fromRGB(196, 188, 178),
                    Color3.fromRGB(140, 134, 128),
                    Color3.fromRGB(84, 80, 78)
                },
                Life = { 3.8, 5.2 },
                Travel = { 0.4, 0.62 },
                Start = { 0.02, 0.3 }
            }
        },
        {
            Id = "Gleam",
            Name = "Crest gleam",
            Guild = true,
            Motes = {
                Colours = "Dye",
                Dir = 0,
                Count = 10,
                Sway = 2.5,
                Life = { 3.4, 5 },
                Travel = { 0, 0 },
                Start = { 0.08, 0.92 }
            }
        },
        {
            Id = "Starlift",
            Name = "Starlift",
            Guild = true,
            Only = "8436e86cd1714b3e",
            Motes = {
                Dir = -1,
                Count = 9,
                Sway = 2,
                Blink = true,
                Trail = true,
                Colours = { Color3.fromRGB(255, 255, 255), Color3.fromRGB(200, 222, 255), Color3.fromRGB(130, 150, 230) },
                Life = { 3.2, 4.6 },
                Travel = { 0.1, 0.2 },
                Start = { 0.15, 0.95 }
            }
        },
        {
            Id = "Lights",
            Name = "Three lights",
            Guild = true,
            Style = "Forged",
            Feat = {
                Key = "CleanSweep",
                Tier = 1
            },
            Tiers = v13
        },
        {
            Id = "LightsThread",
            Base = "Lights",
            Name = "Stitched lights",
            Guild = true,
            Style = "Thread",
            Feat = {
                Key = "CleanSweep",
                Tier = 5
            },
            Tiers = v13
        },
        {
            Id = "LightsRune",
            Base = "Lights",
            Name = "Runecut lights",
            Guild = true,
            Style = "Rune",
            Feat = {
                Key = "CleanSweep",
                Tier = 6
            },
            Tiers = v13
        }
    },
    Frame = { {
            Id = "None",
            Name = "Plain"
        }, {
            Id = "Gilded",
            Name = "Gilded"
        }, {
            Id = "Smoulder",
            Name = "Smoulder trim",
            Guild = true,
            Style = "Forged",
            PerEnd = true,
            Feat = {
                Key = "DeepestClear",
                Tier = 1
            }
        } },
    Rod = { {
            Id = "None",
            Name = "Bare"
        }, {
            Id = "Podium",
            Name = "Podium crown",
            Guild = true,
            Style = "Forged",
            Feat = {
                Key = "Podium",
                Tier = 1
            }
        }, {
            Id = "PodiumThread",
            Base = "Podium",
            Name = "Podium rosette",
            Guild = true,
            Style = "Thread",
            Feat = {
                Key = "Podium",
                Tier = 5
            }
        } },
    Finial = { {
            Id = "None",
            Name = "Plain"
        }, {
            Id = "SunlessI",
            Name = "Sunless finial I",
            Guild = true,
            Totality = "Finial",
            TotalityTier = 1,
            Art = "Finial_SunlessI"
        }, {
            Id = "SunlessII",
            Name = "Sunless finial II",
            Guild = true,
            Totality = "Finial",
            TotalityTier = 2,
            Art = "Finial_SunlessII"
        }, {
            Id = "SunlessIII",
            Name = "Sunless finial III",
            Guild = true,
            Totality = "Finial",
            TotalityTier = 3,
            Art = "Finial_SunlessIII",
            ArtGlow = "FinialGlow_SunlessIII"
        } },
    Season = { {
            Id = "None",
            Name = "None"
        }, {
            Id = "Coins",
            Name = "Season coins",
            Guild = true,
            Season = "Coins"
        }, {
            Id = "Ribbons",
            Name = "Season ribbons",
            Guild = true,
            Season = "Ribbons"
        }, {
            Id = "Plate",
            Name = "Season plate",
            Guild = true,
            Season = "Plate"
        } }
};
local u14 = {};

for i, v in u2.Pieces do
    u14[i] = {};
    local v15 = i;

    for i2, v2 in v do
        v2.Kind = v15;
        v2.Order = i2;
        u14[v15][v2.Id] = v2;
    end;
end;

local u16 = { { 10, "X" }, { 9, "IX" }, { 5, "V" }, { 4, "IV" }, { 1, "I" } };

function u2.Numeral(p17) -- Line: 462
    -- upvalues: u16 (copy)
    local v18 = tonumber(p17) or 0;
    local math_floor_ret = math.floor(v18);

    if math_floor_ret <= 0 then
        return "P";
    end;

    if math_floor_ret >= 40 then
        return tostring(math_floor_ret);
    end;

    local v19 = {};

    for _, v in u16 do
        local v20 = v;

        while v20[1] <= math_floor_ret do
            table.insert(v19, v20[2]);
            math_floor_ret = math_floor_ret - v20[1];
        end;
    end;

    return table.concat(v19);
end;

function u2.Get(p21, p22) -- Line: 476
    -- upvalues: u14 (copy), u2 (copy)
    local v23 = u14[p21];

    if not v23 or type(p22) ~= "string" then
        return nil;
    end;

    local v24 = v23[p22];

    if v24 or p21 ~= "Season" then
        return v24;
    end;

    local v25 = tonumber(string.match(p22, "^Plate(%d+)$"));

    if not v25 or v25 > 999 then
        return nil;
    end;

    local v26 = {
        Kind = "Season",
        Guild = true,
        Season = "Plate",
        Id = p22,
        Order = v25 + 100,
        Plate = v25,
        Name = v25 == 0 and "Pre-season" or "Season " .. u2.Numeral(v25)
    };
    v23[p22] = v26;

    return v26;
end;

function u2.Need(p27, p28) -- Line: 488
    -- upvalues: u2 (copy)
    local v29 = u2.Get(p27, p28);

    return not v29 and (1 / 0) or ((p28 == u2.Default[p27] or (v29.Only or (v29.Feat or (v29.Season or v29.Totality)))) and 1 or math.max(v29.Level or 1, u2.SlotLevel[p27] or 1));
end;

function u2.Opens(p30, p31, p32) -- Line: 495
    -- upvalues: u2 (copy)
    local v33 = tonumber(p32) or 1;

    return math.floor(v33) >= u2.Need(p30, p31);
end;

function u2.Check(p34) -- Line: 499
    -- upvalues: u2 (copy)
    if type(p34) ~= "table" then
        return nil, "Pick your crest.";
    end;

    local v35 = {};

    for _, v in u2.Slots do
        local v36 = u2.Current(v, p34[v]);

        if v36 == nil then
            v36 = u2.Default[v];
        end;

        if not u2.Get(v, v36) then
            return nil, "That piece can\'t be used.";
        end;

        v35[v] = v36;
    end;

    return v35;
end;

function u2.Locked(p37, p38) -- Line: 513
    -- upvalues: u2 (copy)
    local v39 = 1;

    for _, v in u2.Slots do
        if p37[v] ~= u2.Default[v] then
            v39 = math.max(v39, u2.Need(v, p37[v]));
        end;
    end;

    local v40 = tonumber(p38) or 1;

    if math.floor(v40) < v39 then
        return v39;
    end;

    return nil;
end;

function u2.Clean(p41, p42, p43, p44) -- Line: 526
    -- upvalues: u2 (copy)
    local v45 = {};
    local v46 = type(p41) == "table" and p41 and p41 or {};
    local v47 = u2.Grades(p44);

    if v47 then
        local H = v47.H;
        local B = v47.B;
        local T = v47.T;
        v45.G = v47.G;
        v45.H = H;
        v45.B = B;
        v45.T = T;
    else
        v45.T = u2.Unlocks(v46.T);
        v45.G = {};

        if type(v46.G) == "table" then
            for i, v in v46.G do
                if type(i) == "string" and (#i <= 24 and tonumber(v)) then
                    local G = v45.G;
                    local v48 = tonumber(v);
                    local math_floor_ret = math.floor(v48);
                    G[i] = math.clamp(math_floor_ret, 0, 9);
                end;
            end;
        end;

        v45.H = type(v46.H) == "string" and #v46.H <= 400 and (v46.H or "") or "";

        if type(v46.B) == "table" then
            v45.B = {};

            for i, v in v46.B do
                if type(i) == "string" and (#i <= 24 and tonumber(v)) then
                    local B = v45.B;
                    local v49 = tonumber(v);
                    local math_floor_ret = math.floor(v49);
                    B[i] = math.clamp(math_floor_ret, 0, 9);
                end;
            end;
        end;
    end;

    for _, v in u2.Slots do
        local v50 = u2.Current(v, v46[v]);
        local v51 = u2.Get(v, v50);

        if v51 and (p42 == nil or u2.Opens(v, v50, p42)) and ((p43 == nil or u2.Usable(v51, p43)) and (v47 == nil or u2.Earned(v51, v45))) then
            v45[v] = v50;
        else
            v45[v] = u2.Default[v];
        end;
    end;

    return v45;
end;

function u2.TagTier(p52) -- Line: 564
    -- upvalues: u2 (copy)
    local v53 = tonumber(p52) or 1;
    local math_floor_ret = math.floor(v53);
    local v54 = u2.TagTiers[1];

    for _, v in u2.TagTiers do
        if v.Level <= math_floor_ret then
            v54 = v;
        end;
    end;

    return v54;
end;

function u2.Same(p55, p56) -- Line: 575
    -- upvalues: u2 (copy)
    for _, v in u2.Slots do
        local v57;

        if p55 then
            v57 = p55[v];
        else
            v57 = p55;
        end;

        local v58;

        if p56 then
            v58 = p56[v];
        else
            v58 = p56;
        end;

        if v57 ~= v58 then
            return false;
        end;
    end;

    return true;
end;

function u2.Own(p59, p60) -- Line: 582
    -- upvalues: u2 (copy)
    local v61 = u2.Get(p59, p60);
    local v62;

    if v61 == nil then
        v62 = false;
    else
        v62 = v61.Guild == true;
    end;

    return v62;
end;

function u2.Sprite(p63) -- Line: 587
    -- upvalues: u2 (copy)
    return u2.Sprites[p63];
end;

function u2.SheetOf(p64) -- Line: 591
    -- upvalues: u2 (copy)
    return u2.Sheets[p64 and p64[7] or 1] or u2.Sheet;
end;

function u2.Tassels(p65) -- Line: 595
    -- upvalues: u2 (copy)
    if p65 then
        p65 = p65.End;
    end;

    local v66 = u2.Get("End", p65);

    if v66 and v66.Guild then
        return v66.Tassels;
    end;

    return nil;
end;

function u2.Dye(p67) -- Line: 603
    -- upvalues: u2 (copy)
    local v68 = u2.Fade(p67);

    if v68 then
        return v68[1]:Lerp(v68[2], 0.5);
    end;

    return u2.Colour(p67) or u2.Get("Dye", u2.Default.Dye).Colour;
end;

function u2.AuraSpec(p69) -- Line: 611
    -- upvalues: u2 (copy)
    local v70;

    if p69 then
        v70 = p69.Aura;
    else
        v70 = p69;
    end;

    local v71 = u2.Get("Aura", v70);

    if not (v71 and v71.Guild) then
        return nil;
    end;

    local v72 = v71.Tiers and u2.Variant(p69, v71);
    local v73 = v72 and (v71.Tiers[v72] or v71.Tiers.F1) or v71.Motes;

    if not v73 then
        return nil;
    end;

    local table_clone_ret = table.clone(v73);
    table_clone_ret.Key = "Guild:" .. v71.Id .. (v72 and ":" .. v72 or "");

    if table_clone_ret.Colours == "Dye" then
        local v74 = u2.Dye(p69);
        local Color3_new_ret = Color3.new(1, 1, 1);
        table_clone_ret.Colours = { v74:Lerp(Color3_new_ret, 0.85), v74:Lerp(Color3_new_ret, 0.45), v74 };
        table_clone_ret.Key = table_clone_ret.Key .. ":" .. v74:ToHex();
    end;

    return table_clone_ret;
end;

function u2.Cord(p75, p76) -- Line: 628
    -- upvalues: u2 (copy)
    if type(p75) == "table" then
        local v77 = tonumber(p75.Level) or 1;

        if math.floor(v77) >= u2.CordLevel then
            local v78 = u2.Clean(p75.Crest, p75.Level, p75.Id, u2.Source(p75));
            local v79 = u2.Dye(v78);
            local v80 = typeof(p76) == "Color3" and p76 and p76 or Color3.fromRGB(142, 180, 216);

            local function list(p81) -- Line: 633
                return { math.floor(p81.R * 255 + 0.5), math.floor(p81.G * 255 + 0.5), (math.floor(p81.B * 255 + 0.5)) };
            end;

            return {
                D = list(v79),
                T = list(v80),
                S = v78.Sigil
            };
        end;
    end;

    return nil;
end;

function u2.Fade(p82) -- Line: 639
    -- upvalues: u2 (copy)
    if p82 then
        p82 = p82.Dye;
    end;

    local v83 = u2.Get("Dye", p82);

    if v83 then
        v83 = v83.Fade;
    end;

    return v83;
end;

function u2.Colour(p84) -- Line: 644
    -- upvalues: u2 (copy)
    if p84 then
        p84 = p84.Dye;
    end;

    local v85 = u2.Get("Dye", p84);

    if v85 then
        v85 = v85.Colour;
    end;

    return v85;
end;

function u2.LookAt(p86, p87) -- Line: 649
    -- upvalues: u2 (copy)
    if u2.HiddenLooks[p86] then
        return nil;
    end;

    local v88 = u2.Looks[p86];

    if v88 then
        p87 = v88;
    elseif p87 then
        p87 = p87[p86];
    end;

    return p87;
end;

function u2.Look(p89) -- Line: 654
    -- upvalues: u2 (copy)
    return {
        Accent = "Shade",
        Charm = "None",
        Dye = u2.Own("Dye", p89.Dye) and "Woad" or p89.Dye,
        Pattern = u2.Own("Pattern", p89.Pattern) and "None" or p89.Pattern,
        Trim = u2.Own("Trim", p89.Trim) and "Brass" or p89.Trim,
        End = u2.Own("End", p89.End) and "Swallow" or p89.End,
        Sigil = p89.Sigil == "Boss" and "Crest" or (u2.Own("Sigil", p89.Sigil) and "Crest" or p89.Sigil),
        Aura = u2.Own("Aura", p89.Aura) and "None" or p89.Aura
    };
end;

function u2.Usable(p90, p91) -- Line: 667
    local v92;

    if p90 == nil then
        v92 = false;
    else
        v92 = p90.Only == nil and true or p90.Only == p91;
    end;

    return v92;
end;

function u2.Allowed(p93, p94) -- Line: 671
    -- upvalues: u2 (copy)
    if type(p93) ~= "table" then
        return false;
    end;

    for _, v in u2.Slots do
        local v95 = u2.Get(v, p93[v]);

        if v95 and not u2.Usable(v95, p94) then
            return false;
        end;
    end;

    return true;
end;

function u2.List(p96, p97, p98) -- Line: 680
    -- upvalues: u2 (copy)
    local v99 = {};

    for _, v in u2.Pieces[p96] or {} do
        if u2.Usable(v, p97) and v.Season ~= "Plate" then
            table.insert(v99, v);
        end;
    end;

    if p96 == "Season" then
        local v100 = u2.History(p98);

        for i = #v100, 1, -1 do
            table.insert(v99, u2.Get("Season", "Plate" .. v100[i].Season));
            local _ = i;
        end;

        if #v100 == 0 then
            table.insert(v99, u2.Get("Season", "Plate"));
        end;
    end;

    return v99;
end;

function u2.SlotOpen(p101, p102, p103, p104) -- Line: 699
    -- upvalues: u2 (copy)
    local v105 = tonumber(p102) or 1;

    if math.floor(v105) >= (u2.SlotLevel[p101] or 1) then
        return true;
    end;

    for _, v in u2.Pieces[p101] or {} do
        if v.Only ~= nil and v.Only == p103 then
            return true;
        end;

        if v.Feat and (p104 and u2.Earned(v, p104)) then
            return true;
        end;
    end;

    return false;
end;

local u106 = {};

function u2.Frames(p107) -- Line: 710
    -- upvalues: u106 (copy), u2 (copy)
    local v108 = u106[p107];

    if not v108 then
        local v109 = 1;
        v108 = {};

        while u2.Sprites[p107 .. v109] do
            table.insert(v108, p107 .. v109);
            v109 = v109 + 1;
        end;

        u106[p107] = v108;
    end;

    return v108;
end;

function u2.Shape(p110) -- Line: 724
    -- upvalues: u2 (copy)
    local v111 = u2.Get("End", p110);

    if v111 then
        p110 = v111.Shape or p110;
    end;

    return p110;
end;

function u2.EndSprite(p112, p113) -- Line: 729
    -- upvalues: u2 (copy)
    local v114 = p112 .. "_" .. tostring(u2.Shape(p113));

    if u2.Sprites[v114] then
        return v114;
    end;

    local v115 = u2.Get("End", p113);

    if v115 and (v115.Fallback and u2.Sprites[p112 .. "_" .. v115.Fallback]) then
        return p112 .. "_" .. v115.Fallback;
    end;

    if u2.Sprites[p112] then
        return p112;
    end;

    return nil;
end;

u2.StyleNames = {
    Forged = "Forged",
    Thread = "Threadwork",
    Rune = "Runecut"
};
u2.TierLetters = {
    Crowned = "C",
    Laureled = "L",
    Banded = "B",
    Marked = "M"
};
u2.TierRanks = {
    Crowned = 1,
    Laureled = 2,
    Banded = 3,
    Marked = 4
};
u2.CoinCount = 5;
u2.RibbonCount = 2;
u2.GlowColours = {
    F4 = Color3.fromRGB(255, 222, 140),
    R = Color3.fromRGB(140, 255, 222)
};
local u116 = {
    C = "Crowned",
    L = "Laureled",
    B = "Banded",
    M = "Marked"
};
local u117 = {
    Trim = "Trim_",
    Pattern = "Pattern_",
    End = "Hem_",
    Sigil = "Sigil_",
    Frame = "Frame_",
    Rod = "Rod_"
};
local u118 = {
    Trim = "TrimGlow_",
    Pattern = "PatternGlow_",
    End = "HemGlow_",
    Frame = "FrameGlow_",
    Rod = "RodGlow_"
};
local u119 = nil;

local function guildData() -- Line: 757
    -- upvalues: u119 (ref)
    if u119 == nil then
        local success, result = pcall(require, script.Parent:FindFirstChild("GuildData"));

        if not (success and (type(result) == "table" and result)) then
            result = false;
        end;

        u119 = result;
    end;

    return u119 or nil;
end;

function u2.FeatName(p120) -- Line: 765
    -- upvalues: u119 (ref)
    if u119 == nil then
        local success, result = pcall(require, script.Parent:FindFirstChild("GuildData"));

        if not (success and (type(result) == "table" and result)) then
            result = false;
        end;

        u119 = result;
    end;

    local v121 = u119 or nil;
    local v122 = v121 and v121.Feat and v121.Feat(p120);

    return v122 and v122.Name or tostring(p120);
end;

function u2.Source(p123) -- Line: 771
    if type(p123) ~= "table" then
        return nil;
    end;

    local v124;

    if type(p123.Totality) == "table" then
        v124 = p123.Totality or nil;
    else
        v124 = nil;
    end;

    local v125 = {
        Feats = type(p123.Feats) == "table" and (p123.Feats or {}) or {},
        Seasons = type(p123.Seasons) == "table" and (p123.Seasons or {}) or {}
    };
    local v126;

    if type(p123.Owned) == "table" then
        v126 = p123.Owned or nil;
    else
        v126 = nil;
    end;

    v125.Owned = v126;
    v125.Totality = v124 and type(v124.Unlocks) == "table" and v124.Unlocks or (type(p123.Crest) == "table" and (type(p123.Crest.T) == "table" and p123.Crest.T) or {});

    return v125;
end;

function u2.OwnKey(p127, p128, p129) -- Line: 777
    local v130 = tonumber(p129) or 1;
    local math_floor_ret = math.floor(v130);

    return tostring(p127) .. ":" .. tostring(p128) .. (math_floor_ret > 1 and "#" .. math_floor_ret or "");
end;

function u2.Bought(p131, p132) -- Line: 782
    -- upvalues: u2 (copy)
    if type(p131) ~= "table" or not p132 then
        return 0;
    end;

    local v133 = 0;

    while v133 < 4 and p131[u2.OwnKey(p132.Kind, p132.Id, v133 + 1)] == true do
        v133 = v133 + 1;
    end;

    return v133;
end;

function u2.Grades(p134) -- Line: 791
    -- upvalues: u119 (ref), u2 (copy)
    if type(p134) ~= "table" or type(p134.Feats) ~= "table" then
        return nil;
    end;

    if u119 == nil then
        local success, result = pcall(require, script.Parent:FindFirstChild("GuildData"));

        if not (success and (type(result) == "table" and result)) then
            result = false;
        end;

        u119 = result;
    end;

    local v135 = u119 or nil;
    local FeatTiers = p134.FeatTiers;

    if type(FeatTiers) == "table" and type(FeatTiers[1]) == "table" then
        FeatTiers = {};

        for _, v in FeatTiers do
            if type(v) == "table" and type(v.Key) == "string" then
                FeatTiers[v.Key] = v.Tier;
            end;
        end;
    elseif type(FeatTiers) ~= "table" then
        FeatTiers = nil;
    end;

    local v136 = {};

    for _, v in v135 and (v135.FeatTiers or {}) or {} do
        local v137 = FeatTiers and tonumber(FeatTiers[v.Key]) or (v135.FeatTier and (v135.FeatTier(p134, v.Key) or 0) or 0);
        local v138 = tonumber(v137) or 0;
        local math_floor_ret = math.floor(v138);

        if math_floor_ret > 0 then
            v136[v.Key] = math_floor_ret;
        end;
    end;

    local v139 = {};

    for i, v in type(p134.Seasons) == "table" and p134.Seasons or (type(p134.Season) == "table" and type(p134.Season.Past) == "table" and (p134.Season.Past or {}) or {}) do
        local v140 = tonumber(i);
        local v141;

        if type(v) == "table" then
            v141 = u2.TierLetters[v.Tier];
        else
            v141 = false;
        end;

        if v140 and (v140 >= 0 and v141) then
            local v142 = { math.floor(v140), v141 };
            table.insert(v139, v142);
        end;
    end;

    table.sort(v139, function(p143, p144) -- Line: 823
        return p143[1] < p144[1];
    end);
    local v145 = {};

    for _, v in v139 do
        table.insert(v145, v[1] .. v[2]);
    end;

    local v146;

    if type(p134.Owned) == "table" then
        v146 = {};

        for _, v in u2.Pieces do
            for _, v2 in v do
                if v2.Feat and v2.Style == "Forged" then
                    v146[v2.Feat.Key] = u2.Bought(p134.Owned, v2);
                end;
            end;
        end;
    else
        v146 = nil;
    end;

    local v147 = {
        G = v136,
        H = table.concat(v145, ","),
        B = v146
    };
    local Unlocks = u2.Unlocks;
    local v148 = p134.Totality or p134.T;

    if not v148 then
        if type(p134.Crest) == "table" then
            v148 = p134.Crest.T;
        else
            v148 = false;
        end;
    end;

    v147.T = Unlocks(v148);

    return v147;
end;

function u2.History(p149) -- Line: 844
    -- upvalues: u116 (copy)
    local v150 = {};
    local v151;

    if type(p149) == "table" then
        v151 = p149.H;
    else
        v151 = false;
    end;

    if type(v151) ~= "string" then
        return v150;
    end;

    for i, v in string.gmatch(v151, "(%d+)(%a)") do
        if u116[v] then
            local v152 = {
                Season = tonumber(i),
                Tier = u116[v]
            };
            table.insert(v150, v152);
        end;
    end;

    table.sort(v150, function(p153, p154) -- Line: 853
        return p153.Season < p154.Season;
    end);

    return v150;
end;

function u2.Tier(p155, p156) -- Line: 859
    local v157;

    if type(p155) == "table" and type(p155.G) == "table" then
        v157 = p155.G or nil;
    else
        v157 = nil;
    end;

    if not (p156 and (p156.Feat and v157)) then
        return 0;
    end;

    local v158 = tonumber(v157[p156.Feat.Key]) or 0;
    local math_floor_ret = math.floor(v158);

    return math.max(math_floor_ret, 0);
end;

function u2.Variant(p159, p160) -- Line: 865
    -- upvalues: u2 (copy)
    if not (p160 and p160.Feat) then
        return nil;
    end;

    if p160.Style == "Thread" then
        return "T";
    end;

    if p160.Style == "Rune" then
        return "R";
    end;

    local v161 = u2.Tier(p159, p160);
    local v162;

    if type(p159) == "table" and type(p159.B) == "table" then
        v162 = p159.B or nil;
    else
        v162 = nil;
    end;

    if v162 then
        local v163 = tonumber(v162[p160.Feat.Key]) or 0;
        local math_floor_ret = math.floor(v163);
        v161 = math.min(v161, math_floor_ret);
    end;

    return "F" .. math.clamp(v161, 1, 4);
end;

function u2.Earned(p164, p165) -- Line: 877
    -- upvalues: u2 (copy)
    if not p164 then
        return false;
    end;

    if p164.Totality then
        local v166 = type(p165) == "table" and type(p165.T) == "table" and (p165.T or {}) or {};

        return (tonumber(v166[p164.Totality]) or 0) >= (p164.TotalityTier or 1);
    end;

    if p164.Feat then
        return u2.Tier(p165, p164) >= p164.Feat.Tier;
    end;

    if not p164.Season then
        return true;
    end;

    local v167 = u2.History(p165);

    if p164.Season == "Plate" then
        for _, v in v167 do
            if v.Season == p164.Plate then
                return true;
            end;
        end;

        return false;
    end;

    local v168 = p164.Season == "Ribbons" and 2 or 3;

    for _, v in v167 do
        if (u2.TierRanks[v.Tier] or 99) <= v168 then
            return true;
        end;
    end;

    return false;
end;

function u2.LockText(p169) -- Line: 903
    -- upvalues: u2 (copy)
    if not p169 then
        return "";
    end;

    if p169.Feat then
        return u2.FeatName(p169.Feat.Key) .. " " .. u2.Numeral(p169.Feat.Tier);
    end;

    if not p169.Totality then
        return p169.Season == "Ribbons" and "Laureled season" or (p169.Season == "Coins" and "Banded season" or (p169.Season and "Season tier" or ""));
    end;

    local v170 = u2.TotalityLocks[p169.Totality];

    return type(v170) ~= "table" and (v170 or "Totality") or (v170[p169.TotalityTier or 1] or v170[1]);
end;

function u2.Gated(p171, p172) -- Line: 921
    -- upvalues: u2 (copy)
    local v173 = u2.Grades(p172);

    if type(p171) ~= "table" or not v173 then
        return nil;
    end;

    for _, v in u2.Slots do
        local v174 = u2.Get(v, p171[v]);

        if v174 and not u2.Earned(v174, v173) then
            return "That piece needs " .. u2.LockText(v174) .. ".";
        end;
    end;

    return nil;
end;

function u2.FeatSprite(p175, p176, p177) -- Line: 933
    -- upvalues: u2 (copy), u117 (copy), u118 (copy)
    local v178;

    if p176 then
        v178 = p176[p175];
    else
        v178 = p176;
    end;

    local v179 = u2.Get(p175, u2.Current(p175, v178));

    if v179 and (v179.Art and p175 == "End") then
        return v179.Art, v179.ArtGlow, nil;
    end;

    local v180 = u2.Variant(p176, v179);

    if not (v180 and u117[p175]) then
        return nil;
    end;

    local v181 = (v179.Base or v179.Id) .. "_" .. v180;
    local v182 = u117[p175] .. v181;
    local v183 = u118[p175] and u118[p175] .. v181;

    if p175 == "Trim" or v179.PerEnd then
        local v184;

        if p177 then
            v184 = p177;
        elseif p176 then
            v184 = p176.End;
        else
            v184 = p176;
        end;

        v182 = u2.EndSprite(v182, v184);
    end;

    if v179.PerEnd then
        if v183 then
            if p177 then
                p176 = p177;
            elseif p176 then
                p176 = p176.End;
            end;

            v183 = u2.EndSprite(v183, p176);
        end;
    elseif v182 and not u2.Sprites[v182] then
        v182 = nil;
    end;

    if v183 and not u2.Sprites[v183] then
        v183 = nil;
    end;

    return v182, v183, v180;
end;

function u2.FinialArt(p185) -- Line: 957
    -- upvalues: u2 (copy)
    if p185 then
        p185 = p185.Finial;
    end;

    local v186 = u2.Get("Finial", p185);

    if v186 and v186.Art then
        return v186.Art, v186.ArtGlow;
    end;

    return nil;
end;

u2.Renamed = {
    Frame = {
        Dread = "Smoulder"
    }
};
u2.TotalityLocks = {
    BlackSun = "A Totality mark",
    AllswornHem = "Totality 63 with four",
    Corona = { "1 Totality mark", "5 Totality marks", "15 Totality marks" },
    Finial = { "1 Totality win", "5 Totality wins", "15 Totality wins" }
};

function u2.Current(p187, p188) -- Line: 967
    -- upvalues: u2 (copy)
    local v189 = u2.Renamed[p187];

    if v189 then
        p188 = v189[p188] or p188;
    end;

    return p188;
end;

function u2.Unlocks(p190) -- Line: 972
    local v191 = {};

    if type(p190) ~= "table" then
        return v191;
    end;

    for i, v in p190 do
        if type(i) == "string" and #i <= 24 then
            local v192;

            if v == true then
                v192 = 1;
            else
                local v193 = tonumber(v) or 0;
                v192 = math.floor(v193);
            end;

            if v192 > 0 then
                v191[i] = math.clamp(v192, 0, 9);
            end;
        end;
    end;

    return v191;
end;

function u2.Migrate(p194) -- Line: 986
    -- upvalues: u2 (copy)
    if type(p194) ~= "table" then
        return false;
    end;

    local v195 = false;
    local v196;

    if type(p194.Owned) == "table" then
        v196 = p194.Owned or nil;
    else
        v196 = nil;
    end;

    for i, v in u2.Renamed do
        local v197 = i;

        for i2, v2 in v do
            if type(p194.Crest) == "table" and p194.Crest[v197] == i2 then
                p194.Crest[v197] = v2;

                if v196 then
                    v196[u2.OwnKey(v197, v2, 1)] = true;
                    v195 = true;
                else
                    v195 = true;
                end;
            end;

            if v196 then
                local v198 = v2;
                local v199 = i2;

                for i3 = 1, 4 do
                    local v200 = u2.OwnKey(v197, v199, i3);
                    local v201;

                    if v196[v200] then
                        v196[v200] = nil;
                        v196[u2.OwnKey(v197, v198, i3)] = true;
                        v201 = i3;
                        v195 = true;
                    else
                        v201 = i3;
                    end;
                end;
            end;
        end;
    end;

    return v195;
end;

function u2.SeasonShow(p202) -- Line: 1014
    -- upvalues: u2 (copy)
    local v203;

    if p202 then
        v203 = p202.Season;
    else
        v203 = p202;
    end;

    local v204 = u2.Get("Season", v203);

    if not (v204 and (v204.Season and u2.Earned(v204, p202))) then
        return nil;
    end;

    local v205 = u2.History(p202);

    if v204.Season == "Plate" then
        for _, v in v205 do
            if v.Season == v204.Plate then
                return {
                    Kind = "Plate",
                    List = { v }
                };
            end;
        end;

        return nil;
    end;

    local v206 = v204.Season == "Ribbons" and 2 or 3;
    local v207 = v204.Season == "Ribbons" and u2.RibbonCount or u2.CoinCount;
    local v208 = {};

    for i = #v205, 1, -1 do
        local v209 = v205[i];
        local v210;

        if (u2.TierRanks[v209.Tier] or 99) <= v206 then
            table.insert(v208, 1, v209);

            if v207 <= #v208 then
                break;
            end;

            v210 = i;
        else
            v210 = i;
        end;
    end;

    return {
        Kind = v204.Season,
        List = v208
    };
end;

u2.SigilNudge = {
    Sigil_Anvil = { 0.5, 0 },
    Sigil_Bell = { 0, 0.5 },
    Sigil_Crown = { 0, -0.5 },
    Sigil_Flame = { 0, 0.5 },
    Sigil_Lantern = { 0, 0.5 },
    Sigil_Moon = { 0, -0.5 },
    Sigil_SunlessSun = { 0, -0.5 },
    Horn = { 0, 2.5 },
    Trophy = { 0, 1 }
};

return u2;