-- Decompiled with Potassium's decompiler.

local u1 = {
    Sheets = { "rbxassetid://116053439764146", "rbxassetid://108440973197525", "rbxassetid://90571469063391", "rbxassetid://107683566605277", "rbxassetid://138451126741834", "rbxassetid://78233377765306", "rbxassetid://118552853872486", "rbxassetid://81483110530987", "rbxassetid://83392462082590", "rbxassetid://115948450019073", "rbxassetid://117881996648292", "rbxassetid://84339019859424", "rbxassetid://73811680910134", "rbxassetid://126663479719018", "rbxassetid://115198081247960", "rbxassetid://133077140809542", "rbxassetid://110856389417184", "rbxassetid://96544544908167" },
    Sprites = {
        AuraCorona_E_Eclipse_Fringe = { 17, 372, 128, 66, 110 },
        AuraCorona_E_Eclipse_Pelt = { 17, 440, 128, 66, 110 },
        AuraCorona_E_Eclipse_Point = { 17, 508, 128, 66, 110 },
        AuraCorona_E_Eclipse_Swallow = { 17, 576, 128, 66, 110 },
        AuraCorona_E_Eclipse_Tattered = { 17, 644, 128, 66, 110 },
        AuraCorona_E_Eclipse_Torn = { 17, 712, 128, 66, 110 },
        AuraCorona_E_Eclipse_Triple = { 17, 780, 128, 66, 110 },
        AuraCorona_LH_Eclipse_Fringe = { 16, 0, 0, 94, 182 },
        AuraCorona_LH_Eclipse_Pelt = { 16, 96, 0, 94, 182 },
        AuraCorona_LH_Eclipse_Point = { 16, 192, 0, 94, 182 },
        AuraCorona_LH_Eclipse_Swallow = { 16, 288, 0, 94, 182 },
        AuraCorona_LH_Eclipse_Tattered = { 16, 384, 0, 94, 182 },
        AuraCorona_LH_Eclipse_Triple = { 16, 480, 0, 94, 182 },
        AuraCorona_L_Eclipse_Fringe = { 16, 688, 358, 94, 160 },
        AuraCorona_L_Eclipse_Pelt = { 16, 784, 358, 94, 160 },
        AuraCorona_L_Eclipse_Point = { 16, 880, 358, 94, 160 },
        AuraCorona_L_Eclipse_Swallow = { 16, 0, 532, 94, 160 },
        AuraCorona_L_Eclipse_Tattered = { 16, 96, 532, 94, 160 },
        AuraCorona_L_Eclipse_Triple = { 16, 192, 532, 94, 160 },
        AuraCorona_T_Eclipse_Fringe = { 16, 430, 846, 70, 136 },
        AuraCorona_T_Eclipse_Pelt = { 16, 502, 846, 70, 136 },
        AuraCorona_T_Eclipse_Point = { 16, 574, 846, 70, 136 },
        AuraCorona_T_Eclipse_Swallow = { 16, 646, 846, 70, 136 },
        AuraCorona_T_Eclipse_Tattered = { 16, 718, 846, 70, 136 },
        AuraCorona_T_Eclipse_Triple = { 16, 790, 846, 70, 136 },
        Charm_SealShard = { 17, 602, 897, 13, 26 },
        Sigil_BlackSun = { 18, 459, 339, 16, 16 },
        TrimCorona_L_BloodMoon_1 = { 17, 304, 529, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_10 = { 17, 372, 529, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_11 = { 17, 440, 529, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_12 = { 17, 508, 529, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_13 = { 17, 576, 529, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_14 = { 17, 644, 529, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_15 = { 17, 712, 529, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_16 = { 17, 780, 529, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_17 = { 17, 848, 529, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_18 = { 17, 916, 529, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_19 = { 17, 0, 598, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_2 = { 17, 68, 598, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_20 = { 17, 136, 598, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_21 = { 17, 204, 598, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_22 = { 17, 272, 598, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_23 = { 17, 340, 598, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_24 = { 17, 408, 598, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_3 = { 17, 476, 598, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_4 = { 17, 544, 598, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_5 = { 17, 612, 598, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_6 = { 17, 680, 598, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_7 = { 17, 748, 598, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_8 = { 17, 816, 598, 66, 61, 9, 24 },
        TrimCorona_L_BloodMoon_9 = { 17, 884, 598, 66, 61, 9, 24 },
        TrimCorona_L_Sundered_1 = { 17, 464, 358, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_10 = { 17, 540, 358, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_11 = { 17, 616, 358, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_12 = { 17, 692, 358, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_13 = { 17, 768, 358, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_14 = { 17, 844, 358, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_15 = { 17, 920, 358, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_16 = { 17, 0, 460, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_17 = { 17, 76, 460, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_18 = { 17, 152, 460, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_19 = { 17, 228, 460, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_2 = { 17, 304, 460, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_20 = { 17, 380, 460, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_21 = { 17, 456, 460, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_22 = { 17, 532, 460, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_23 = { 17, 608, 460, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_24 = { 17, 684, 460, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_3 = { 17, 760, 460, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_4 = { 17, 836, 460, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_5 = { 17, 912, 460, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_6 = { 17, 0, 529, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_7 = { 17, 76, 529, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_8 = { 17, 152, 529, 74, 67, 5, 21 },
        TrimCorona_L_Sundered_9 = { 17, 228, 529, 74, 67, 5, 21 },
        TrimFlame_E_BloodMoon_Fringe_1 = { 18, 840, 497, 48, 4, 4, 85 },
        TrimFlame_E_BloodMoon_Fringe_10 = { 18, 890, 497, 48, 4, 4, 85 },
        TrimFlame_E_BloodMoon_Fringe_11 = { 18, 940, 497, 48, 4, 4, 85 },
        TrimFlame_E_BloodMoon_Fringe_12 = { 18, 0, 503, 48, 4, 4, 85 },
        TrimFlame_E_BloodMoon_Fringe_2 = { 18, 50, 503, 48, 4, 4, 85 },
        TrimFlame_E_BloodMoon_Fringe_3 = { 18, 100, 503, 48, 4, 4, 85 },
        TrimFlame_E_BloodMoon_Fringe_4 = { 18, 150, 503, 48, 4, 4, 85 },
        TrimFlame_E_BloodMoon_Fringe_5 = { 18, 200, 503, 48, 4, 4, 85 },
        TrimFlame_E_BloodMoon_Fringe_6 = { 18, 250, 503, 48, 4, 4, 85 },
        TrimFlame_E_BloodMoon_Fringe_7 = { 18, 300, 503, 48, 4, 4, 85 },
        TrimFlame_E_BloodMoon_Fringe_8 = { 18, 350, 503, 48, 4, 4, 85 },
        TrimFlame_E_BloodMoon_Fringe_9 = { 18, 400, 503, 48, 4, 4, 85 },
        TrimFlame_E_BloodMoon_Pelt_1 = { 18, 450, 503, 48, 4, 4, 84 },
        TrimFlame_E_BloodMoon_Pelt_10 = { 18, 500, 503, 48, 4, 4, 84 },
        TrimFlame_E_BloodMoon_Pelt_11 = { 18, 550, 503, 48, 4, 4, 84 },
        TrimFlame_E_BloodMoon_Pelt_12 = { 18, 600, 503, 48, 4, 4, 84 },
        TrimFlame_E_BloodMoon_Pelt_2 = { 18, 650, 503, 48, 4, 4, 84 },
        TrimFlame_E_BloodMoon_Pelt_3 = { 18, 700, 503, 48, 4, 4, 84 },
        TrimFlame_E_BloodMoon_Pelt_4 = { 18, 750, 503, 48, 4, 4, 84 },
        TrimFlame_E_BloodMoon_Pelt_5 = { 18, 800, 503, 48, 4, 4, 84 },
        TrimFlame_E_BloodMoon_Pelt_6 = { 18, 850, 503, 48, 4, 4, 84 },
        TrimFlame_E_BloodMoon_Pelt_7 = { 18, 900, 503, 48, 4, 4, 84 },
        TrimFlame_E_BloodMoon_Pelt_8 = { 18, 950, 503, 48, 4, 4, 84 },
        TrimFlame_E_BloodMoon_Pelt_9 = { 18, 0, 509, 48, 4, 4, 84 },
        TrimFlame_E_BloodMoon_Point_1 = { 18, 168, 357, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Point_10 = { 18, 218, 357, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Point_11 = { 18, 268, 357, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Point_12 = { 18, 318, 357, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Point_2 = { 18, 368, 357, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Point_3 = { 18, 418, 357, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Point_4 = { 18, 468, 357, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Point_5 = { 18, 518, 357, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Point_6 = { 18, 568, 357, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Point_7 = { 18, 618, 357, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Point_8 = { 18, 668, 357, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Point_9 = { 18, 718, 357, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Swallow_1 = { 18, 350, 373, 48, 13, 4, 83 },
        TrimFlame_E_BloodMoon_Swallow_10 = { 18, 400, 373, 48, 13, 4, 83 },
        TrimFlame_E_BloodMoon_Swallow_11 = { 18, 450, 373, 48, 13, 4, 83 },
        TrimFlame_E_BloodMoon_Swallow_12 = { 18, 500, 373, 48, 13, 4, 83 },
        TrimFlame_E_BloodMoon_Swallow_2 = { 18, 550, 373, 48, 13, 4, 83 },
        TrimFlame_E_BloodMoon_Swallow_3 = { 18, 600, 373, 48, 13, 4, 83 },
        TrimFlame_E_BloodMoon_Swallow_4 = { 18, 650, 373, 48, 13, 4, 83 },
        TrimFlame_E_BloodMoon_Swallow_5 = { 18, 700, 373, 48, 13, 4, 83 },
        TrimFlame_E_BloodMoon_Swallow_6 = { 18, 750, 373, 48, 13, 4, 83 },
        TrimFlame_E_BloodMoon_Swallow_7 = { 18, 800, 373, 48, 13, 4, 83 },
        TrimFlame_E_BloodMoon_Swallow_8 = { 18, 850, 373, 48, 13, 4, 83 },
        TrimFlame_E_BloodMoon_Swallow_9 = { 18, 900, 373, 48, 13, 4, 83 },
        TrimFlame_E_BloodMoon_Tattered_1 = { 18, 768, 357, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Tattered_10 = { 18, 818, 357, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Tattered_11 = { 18, 868, 357, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Tattered_12 = { 18, 918, 357, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Tattered_2 = { 18, 968, 357, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Tattered_3 = { 18, 0, 373, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Tattered_4 = { 18, 50, 373, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Tattered_5 = { 18, 100, 373, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Tattered_6 = { 18, 150, 373, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Tattered_7 = { 18, 200, 373, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Tattered_8 = { 18, 250, 373, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Tattered_9 = { 18, 300, 373, 48, 14, 4, 83 },
        TrimFlame_E_BloodMoon_Triple_1 = { 18, 280, 403, 48, 12, 4, 85 },
        TrimFlame_E_BloodMoon_Triple_10 = { 18, 330, 403, 48, 12, 4, 85 },
        TrimFlame_E_BloodMoon_Triple_11 = { 18, 380, 403, 48, 12, 4, 85 },
        TrimFlame_E_BloodMoon_Triple_12 = { 18, 430, 403, 48, 12, 4, 85 },
        TrimFlame_E_BloodMoon_Triple_2 = { 18, 480, 403, 48, 12, 4, 85 },
        TrimFlame_E_BloodMoon_Triple_3 = { 18, 530, 403, 48, 12, 4, 85 },
        TrimFlame_E_BloodMoon_Triple_4 = { 18, 580, 403, 48, 12, 4, 85 },
        TrimFlame_E_BloodMoon_Triple_5 = { 18, 630, 403, 48, 12, 4, 85 },
        TrimFlame_E_BloodMoon_Triple_6 = { 18, 680, 403, 48, 12, 4, 85 },
        TrimFlame_E_BloodMoon_Triple_7 = { 18, 730, 403, 48, 12, 4, 85 },
        TrimFlame_E_BloodMoon_Triple_8 = { 18, 780, 403, 48, 12, 4, 85 },
        TrimFlame_E_BloodMoon_Triple_9 = { 18, 830, 403, 48, 12, 4, 85 },
        TrimFlame_E_Sundered_Fringe_1 = { 18, 224, 430, 49, 11, 3, 78 },
        TrimFlame_E_Sundered_Fringe_10 = { 18, 275, 430, 49, 11, 3, 78 },
        TrimFlame_E_Sundered_Fringe_11 = { 18, 326, 430, 49, 11, 3, 78 },
        TrimFlame_E_Sundered_Fringe_12 = { 18, 377, 430, 49, 11, 3, 78 },
        TrimFlame_E_Sundered_Fringe_2 = { 18, 428, 430, 49, 11, 3, 78 },
        TrimFlame_E_Sundered_Fringe_3 = { 18, 479, 430, 49, 11, 3, 78 },
        TrimFlame_E_Sundered_Fringe_4 = { 18, 530, 430, 49, 11, 3, 78 },
        TrimFlame_E_Sundered_Fringe_5 = { 18, 581, 430, 49, 11, 3, 78 },
        TrimFlame_E_Sundered_Fringe_6 = { 18, 632, 430, 49, 11, 3, 78 },
        TrimFlame_E_Sundered_Fringe_7 = { 18, 683, 430, 49, 11, 3, 78 },
        TrimFlame_E_Sundered_Fringe_8 = { 18, 734, 430, 49, 11, 3, 78 },
        TrimFlame_E_Sundered_Fringe_9 = { 18, 785, 430, 49, 11, 3, 78 },
        TrimFlame_E_Sundered_Pelt_1 = { 18, 836, 430, 49, 11, 3, 77 },
        TrimFlame_E_Sundered_Pelt_10 = { 18, 887, 430, 49, 11, 3, 77 },
        TrimFlame_E_Sundered_Pelt_11 = { 18, 938, 430, 49, 11, 3, 77 },
        TrimFlame_E_Sundered_Pelt_12 = { 18, 0, 443, 49, 11, 3, 77 },
        TrimFlame_E_Sundered_Pelt_2 = { 18, 51, 443, 49, 11, 3, 77 },
        TrimFlame_E_Sundered_Pelt_3 = { 18, 102, 443, 49, 11, 3, 77 },
        TrimFlame_E_Sundered_Pelt_4 = { 18, 153, 443, 49, 11, 3, 77 },
        TrimFlame_E_Sundered_Pelt_5 = { 18, 204, 443, 49, 11, 3, 77 },
        TrimFlame_E_Sundered_Pelt_6 = { 18, 255, 443, 49, 11, 3, 77 },
        TrimFlame_E_Sundered_Pelt_7 = { 18, 306, 443, 49, 11, 3, 77 },
        TrimFlame_E_Sundered_Pelt_8 = { 18, 357, 443, 49, 11, 3, 77 },
        TrimFlame_E_Sundered_Pelt_9 = { 18, 408, 443, 49, 11, 3, 77 },
        TrimFlame_E_Sundered_Point_1 = { 18, 86, 50, 49, 22, 3, 75 },
        TrimFlame_E_Sundered_Point_10 = { 18, 137, 50, 49, 22, 3, 75 },
        TrimFlame_E_Sundered_Point_11 = { 18, 188, 50, 49, 22, 3, 75 },
        TrimFlame_E_Sundered_Point_12 = { 18, 239, 50, 49, 22, 3, 75 },
        TrimFlame_E_Sundered_Point_2 = { 18, 290, 50, 49, 22, 3, 75 },
        TrimFlame_E_Sundered_Point_3 = { 18, 341, 50, 49, 22, 3, 75 },
        TrimFlame_E_Sundered_Point_4 = { 18, 392, 50, 49, 22, 3, 75 },
        TrimFlame_E_Sundered_Point_5 = { 18, 443, 50, 49, 22, 3, 75 },
        TrimFlame_E_Sundered_Point_6 = { 18, 494, 50, 49, 22, 3, 75 },
        TrimFlame_E_Sundered_Point_7 = { 18, 545, 50, 49, 22, 3, 75 },
        TrimFlame_E_Sundered_Point_8 = { 18, 596, 50, 49, 22, 3, 75 },
        TrimFlame_E_Sundered_Point_9 = { 18, 647, 50, 49, 22, 3, 75 },
        TrimFlame_E_Sundered_Swallow_1 = { 18, 602, 204, 49, 18, 3, 78 },
        TrimFlame_E_Sundered_Swallow_10 = { 18, 653, 204, 49, 18, 3, 78 },
        TrimFlame_E_Sundered_Swallow_11 = { 18, 704, 204, 49, 18, 3, 78 },
        TrimFlame_E_Sundered_Swallow_12 = { 18, 755, 204, 49, 18, 3, 78 },
        TrimFlame_E_Sundered_Swallow_2 = { 18, 806, 204, 49, 18, 3, 78 },
        TrimFlame_E_Sundered_Swallow_3 = { 18, 857, 204, 49, 18, 3, 78 },
        TrimFlame_E_Sundered_Swallow_4 = { 18, 908, 204, 49, 18, 3, 78 },
        TrimFlame_E_Sundered_Swallow_5 = { 18, 959, 204, 49, 18, 3, 78 },
        TrimFlame_E_Sundered_Swallow_6 = { 18, 0, 224, 49, 18, 3, 78 },
        TrimFlame_E_Sundered_Swallow_7 = { 18, 51, 224, 49, 18, 3, 78 },
        TrimFlame_E_Sundered_Swallow_8 = { 18, 102, 224, 49, 18, 3, 78 },
        TrimFlame_E_Sundered_Swallow_9 = { 18, 153, 224, 49, 18, 3, 78 },
        TrimFlame_E_Sundered_Tattered_1 = { 18, 840, 320, 49, 16, 3, 81 },
        TrimFlame_E_Sundered_Tattered_10 = { 18, 891, 320, 49, 16, 3, 81 },
        TrimFlame_E_Sundered_Tattered_11 = { 18, 942, 320, 49, 16, 3, 81 },
        TrimFlame_E_Sundered_Tattered_12 = { 18, 0, 339, 49, 16, 3, 81 },
        TrimFlame_E_Sundered_Tattered_2 = { 18, 51, 339, 49, 16, 3, 81 },
        TrimFlame_E_Sundered_Tattered_3 = { 18, 102, 339, 49, 16, 3, 81 },
        TrimFlame_E_Sundered_Tattered_4 = { 18, 153, 339, 49, 16, 3, 81 },
        TrimFlame_E_Sundered_Tattered_5 = { 18, 204, 339, 49, 16, 3, 81 },
        TrimFlame_E_Sundered_Tattered_6 = { 18, 255, 339, 49, 16, 3, 81 },
        TrimFlame_E_Sundered_Tattered_7 = { 18, 306, 339, 49, 16, 3, 81 },
        TrimFlame_E_Sundered_Tattered_8 = { 18, 357, 339, 49, 16, 3, 81 },
        TrimFlame_E_Sundered_Tattered_9 = { 18, 408, 339, 49, 16, 3, 81 },
        TrimFlame_E_Sundered_Triple_1 = { 18, 516, 119, 49, 20, 3, 77 },
        TrimFlame_E_Sundered_Triple_10 = { 18, 567, 119, 49, 20, 3, 77 },
        TrimFlame_E_Sundered_Triple_11 = { 18, 618, 119, 49, 20, 3, 77 },
        TrimFlame_E_Sundered_Triple_12 = { 18, 669, 119, 49, 20, 3, 77 },
        TrimFlame_E_Sundered_Triple_2 = { 18, 720, 119, 49, 20, 3, 77 },
        TrimFlame_E_Sundered_Triple_3 = { 18, 771, 119, 49, 20, 3, 77 },
        TrimFlame_E_Sundered_Triple_4 = { 18, 822, 119, 49, 20, 3, 77 },
        TrimFlame_E_Sundered_Triple_5 = { 18, 873, 119, 49, 20, 3, 77 },
        TrimFlame_E_Sundered_Triple_6 = { 18, 924, 119, 49, 20, 3, 77 },
        TrimFlame_E_Sundered_Triple_7 = { 18, 975, 119, 49, 20, 3, 77 },
        TrimFlame_E_Sundered_Triple_8 = { 18, 0, 141, 49, 20, 3, 77 },
        TrimFlame_E_Sundered_Triple_9 = { 18, 51, 141, 49, 20, 3, 77 },
        TrimFlame_LH_BloodMoon_Fringe_1 = { 18, 220, 456, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Fringe_10 = { 18, 306, 456, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Fringe_11 = { 18, 392, 456, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Fringe_12 = { 18, 478, 456, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Fringe_2 = { 18, 564, 456, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Fringe_3 = { 18, 650, 456, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Fringe_4 = { 18, 736, 456, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Fringe_5 = { 18, 822, 456, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Fringe_6 = { 18, 908, 456, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Fringe_7 = { 18, 0, 465, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Fringe_8 = { 18, 86, 465, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Fringe_9 = { 18, 172, 465, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Pelt_1 = { 18, 258, 465, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Pelt_10 = { 18, 344, 465, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Pelt_11 = { 18, 430, 465, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Pelt_12 = { 18, 516, 465, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Pelt_2 = { 18, 602, 465, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Pelt_3 = { 18, 688, 465, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Pelt_4 = { 18, 774, 465, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Pelt_5 = { 18, 860, 465, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Pelt_6 = { 18, 0, 473, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Pelt_7 = { 18, 86, 473, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Pelt_8 = { 18, 172, 473, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Pelt_9 = { 18, 258, 473, 84, 6, 0, 151 },
        TrimFlame_LH_BloodMoon_Point_1 = { 17, 617, 897, 84, 25, 0, 142 },
        TrimFlame_LH_BloodMoon_Point_10 = { 17, 703, 897, 84, 25, 0, 142 },
        TrimFlame_LH_BloodMoon_Point_11 = { 17, 789, 897, 84, 25, 0, 142 },
        TrimFlame_LH_BloodMoon_Point_12 = { 17, 875, 897, 84, 25, 0, 142 },
        TrimFlame_LH_BloodMoon_Point_2 = { 17, 0, 925, 84, 25, 0, 142 },
        TrimFlame_LH_BloodMoon_Point_3 = { 17, 86, 925, 84, 25, 0, 142 },
        TrimFlame_LH_BloodMoon_Point_4 = { 17, 172, 925, 84, 25, 0, 142 },
        TrimFlame_LH_BloodMoon_Point_5 = { 17, 258, 925, 84, 25, 0, 142 },
        TrimFlame_LH_BloodMoon_Point_6 = { 17, 344, 925, 84, 25, 0, 142 },
        TrimFlame_LH_BloodMoon_Point_7 = { 17, 430, 925, 84, 25, 0, 142 },
        TrimFlame_LH_BloodMoon_Point_8 = { 17, 516, 925, 84, 25, 0, 142 },
        TrimFlame_LH_BloodMoon_Point_9 = { 17, 602, 925, 84, 25, 0, 142 },
        TrimFlame_LH_BloodMoon_Swallow_1 = { 18, 392, 74, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Swallow_10 = { 18, 478, 74, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Swallow_11 = { 18, 564, 74, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Swallow_12 = { 18, 650, 74, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Swallow_2 = { 18, 736, 74, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Swallow_3 = { 18, 822, 74, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Swallow_4 = { 18, 908, 74, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Swallow_5 = { 18, 0, 97, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Swallow_6 = { 18, 86, 97, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Swallow_7 = { 18, 172, 97, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Swallow_8 = { 18, 258, 97, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Swallow_9 = { 18, 344, 97, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Tattered_1 = { 18, 430, 97, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Tattered_10 = { 18, 516, 97, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Tattered_11 = { 18, 602, 97, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Tattered_12 = { 18, 688, 97, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Tattered_2 = { 18, 774, 97, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Tattered_3 = { 18, 860, 97, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Tattered_4 = { 18, 0, 119, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Tattered_5 = { 18, 86, 119, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Tattered_6 = { 18, 172, 119, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Tattered_7 = { 18, 258, 119, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Tattered_8 = { 18, 344, 119, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Tattered_9 = { 18, 430, 119, 84, 20, 0, 147 },
        TrimFlame_LH_BloodMoon_Triple_1 = { 18, 448, 163, 84, 18, 0, 148 },
        TrimFlame_LH_BloodMoon_Triple_10 = { 18, 534, 163, 84, 18, 0, 148 },
        TrimFlame_LH_BloodMoon_Triple_11 = { 18, 620, 163, 84, 18, 0, 148 },
        TrimFlame_LH_BloodMoon_Triple_12 = { 18, 706, 163, 84, 18, 0, 148 },
        TrimFlame_LH_BloodMoon_Triple_2 = { 18, 792, 163, 84, 18, 0, 148 },
        TrimFlame_LH_BloodMoon_Triple_3 = { 18, 878, 163, 84, 18, 0, 148 },
        TrimFlame_LH_BloodMoon_Triple_4 = { 18, 0, 184, 84, 18, 0, 148 },
        TrimFlame_LH_BloodMoon_Triple_5 = { 18, 86, 184, 84, 18, 0, 148 },
        TrimFlame_LH_BloodMoon_Triple_6 = { 18, 172, 184, 84, 18, 0, 148 },
        TrimFlame_LH_BloodMoon_Triple_7 = { 18, 258, 184, 84, 18, 0, 148 },
        TrimFlame_LH_BloodMoon_Triple_8 = { 18, 344, 184, 84, 18, 0, 148 },
        TrimFlame_LH_BloodMoon_Triple_9 = { 18, 430, 184, 84, 18, 0, 148 },
        TrimFlame_LH_Sundered_Fringe_1 = { 18, 204, 224, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Fringe_10 = { 18, 290, 224, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Fringe_11 = { 18, 376, 224, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Fringe_12 = { 18, 462, 224, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Fringe_2 = { 18, 548, 224, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Fringe_3 = { 18, 634, 224, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Fringe_4 = { 18, 720, 224, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Fringe_5 = { 18, 806, 224, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Fringe_6 = { 18, 892, 224, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Fringe_7 = { 18, 0, 244, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Fringe_8 = { 18, 86, 244, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Fringe_9 = { 18, 172, 244, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Pelt_1 = { 18, 258, 244, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Pelt_10 = { 18, 344, 244, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Pelt_11 = { 18, 430, 244, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Pelt_12 = { 18, 516, 244, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Pelt_2 = { 18, 602, 244, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Pelt_3 = { 18, 688, 244, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Pelt_4 = { 18, 774, 244, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Pelt_5 = { 18, 860, 244, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Pelt_6 = { 18, 0, 263, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Pelt_7 = { 18, 86, 263, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Pelt_8 = { 18, 172, 263, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Pelt_9 = { 18, 258, 263, 84, 17, 0, 141 },
        TrimFlame_LH_Sundered_Point_1 = { 17, 0, 661, 84, 36, 0, 131 },
        TrimFlame_LH_Sundered_Point_10 = { 17, 86, 661, 84, 36, 0, 131 },
        TrimFlame_LH_Sundered_Point_11 = { 17, 172, 661, 84, 36, 0, 131 },
        TrimFlame_LH_Sundered_Point_12 = { 17, 258, 661, 84, 36, 0, 131 },
        TrimFlame_LH_Sundered_Point_2 = { 17, 344, 661, 84, 36, 0, 131 },
        TrimFlame_LH_Sundered_Point_3 = { 17, 430, 661, 84, 36, 0, 131 },
        TrimFlame_LH_Sundered_Point_4 = { 17, 516, 661, 84, 36, 0, 131 },
        TrimFlame_LH_Sundered_Point_5 = { 17, 602, 661, 84, 36, 0, 131 },
        TrimFlame_LH_Sundered_Point_6 = { 17, 688, 661, 84, 36, 0, 131 },
        TrimFlame_LH_Sundered_Point_7 = { 17, 774, 661, 84, 36, 0, 131 },
        TrimFlame_LH_Sundered_Point_8 = { 17, 860, 661, 84, 36, 0, 131 },
        TrimFlame_LH_Sundered_Point_9 = { 17, 0, 699, 84, 36, 0, 131 },
        TrimFlame_LH_Sundered_Swallow_1 = { 17, 172, 737, 84, 29, 0, 138 },
        TrimFlame_LH_Sundered_Swallow_10 = { 17, 258, 737, 84, 29, 0, 138 },
        TrimFlame_LH_Sundered_Swallow_11 = { 17, 344, 737, 84, 29, 0, 138 },
        TrimFlame_LH_Sundered_Swallow_12 = { 17, 430, 737, 84, 29, 0, 138 },
        TrimFlame_LH_Sundered_Swallow_2 = { 17, 516, 737, 84, 29, 0, 138 },
        TrimFlame_LH_Sundered_Swallow_3 = { 17, 602, 737, 84, 29, 0, 138 },
        TrimFlame_LH_Sundered_Swallow_4 = { 17, 688, 737, 84, 29, 0, 138 },
        TrimFlame_LH_Sundered_Swallow_5 = { 17, 774, 737, 84, 29, 0, 138 },
        TrimFlame_LH_Sundered_Swallow_6 = { 17, 860, 737, 84, 29, 0, 138 },
        TrimFlame_LH_Sundered_Swallow_7 = { 17, 0, 775, 84, 29, 0, 138 },
        TrimFlame_LH_Sundered_Swallow_8 = { 17, 86, 775, 84, 29, 0, 138 },
        TrimFlame_LH_Sundered_Swallow_9 = { 17, 172, 775, 84, 29, 0, 138 },
        TrimFlame_LH_Sundered_Tattered_1 = { 17, 860, 979, 84, 24, 0, 144 },
        TrimFlame_LH_Sundered_Tattered_10 = { 18, 0, 0, 84, 24, 0, 144 },
        TrimFlame_LH_Sundered_Tattered_11 = { 18, 86, 0, 84, 24, 0, 144 },
        TrimFlame_LH_Sundered_Tattered_12 = { 18, 172, 0, 84, 24, 0, 144 },
        TrimFlame_LH_Sundered_Tattered_2 = { 18, 258, 0, 84, 24, 0, 144 },
        TrimFlame_LH_Sundered_Tattered_3 = { 18, 344, 0, 84, 24, 0, 144 },
        TrimFlame_LH_Sundered_Tattered_4 = { 18, 430, 0, 84, 24, 0, 144 },
        TrimFlame_LH_Sundered_Tattered_5 = { 18, 516, 0, 84, 24, 0, 144 },
        TrimFlame_LH_Sundered_Tattered_6 = { 18, 602, 0, 84, 24, 0, 144 },
        TrimFlame_LH_Sundered_Tattered_7 = { 18, 688, 0, 84, 24, 0, 144 },
        TrimFlame_LH_Sundered_Tattered_8 = { 18, 774, 0, 84, 24, 0, 144 },
        TrimFlame_LH_Sundered_Tattered_9 = { 18, 860, 0, 84, 24, 0, 144 },
        TrimFlame_LH_Sundered_Triple_1 = { 17, 344, 806, 84, 28, 0, 138 },
        TrimFlame_LH_Sundered_Triple_10 = { 17, 430, 806, 84, 28, 0, 138 },
        TrimFlame_LH_Sundered_Triple_11 = { 17, 516, 806, 84, 28, 0, 138 },
        TrimFlame_LH_Sundered_Triple_12 = { 17, 602, 806, 84, 28, 0, 138 },
        TrimFlame_LH_Sundered_Triple_2 = { 17, 688, 806, 84, 28, 0, 138 },
        TrimFlame_LH_Sundered_Triple_3 = { 17, 774, 806, 84, 28, 0, 138 },
        TrimFlame_LH_Sundered_Triple_4 = { 17, 860, 806, 84, 28, 0, 138 },
        TrimFlame_LH_Sundered_Triple_5 = { 17, 0, 837, 84, 28, 0, 138 },
        TrimFlame_LH_Sundered_Triple_6 = { 17, 86, 837, 84, 28, 0, 138 },
        TrimFlame_LH_Sundered_Triple_7 = { 17, 172, 837, 84, 28, 0, 138 },
        TrimFlame_LH_Sundered_Triple_8 = { 17, 258, 837, 84, 28, 0, 138 },
        TrimFlame_LH_Sundered_Triple_9 = { 17, 344, 837, 84, 28, 0, 138 },
        TrimFlame_L_BloodMoon_Fringe_1 = { 18, 344, 473, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Fringe_10 = { 18, 430, 473, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Fringe_11 = { 18, 516, 473, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Fringe_12 = { 18, 602, 473, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Fringe_2 = { 18, 688, 473, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Fringe_3 = { 18, 774, 473, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Fringe_4 = { 18, 860, 473, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Fringe_5 = { 18, 0, 481, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Fringe_6 = { 18, 86, 481, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Fringe_7 = { 18, 172, 481, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Fringe_8 = { 18, 258, 481, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Fringe_9 = { 18, 344, 481, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Pelt_1 = { 18, 430, 481, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Pelt_10 = { 18, 516, 481, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Pelt_11 = { 18, 602, 481, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Pelt_12 = { 18, 688, 481, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Pelt_2 = { 18, 774, 481, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Pelt_3 = { 18, 860, 481, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Pelt_4 = { 18, 0, 489, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Pelt_5 = { 18, 86, 489, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Pelt_6 = { 18, 172, 489, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Pelt_7 = { 18, 258, 489, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Pelt_8 = { 18, 344, 489, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Pelt_9 = { 18, 430, 489, 84, 6, 0, 129 },
        TrimFlame_L_BloodMoon_Point_1 = { 17, 688, 925, 84, 25, 0, 120 },
        TrimFlame_L_BloodMoon_Point_10 = { 17, 774, 925, 84, 25, 0, 120 },
        TrimFlame_L_BloodMoon_Point_11 = { 17, 860, 925, 84, 25, 0, 120 },
        TrimFlame_L_BloodMoon_Point_12 = { 17, 0, 952, 84, 25, 0, 120 },
        TrimFlame_L_BloodMoon_Point_2 = { 17, 86, 952, 84, 25, 0, 120 },
        TrimFlame_L_BloodMoon_Point_3 = { 17, 172, 952, 84, 25, 0, 120 },
        TrimFlame_L_BloodMoon_Point_4 = { 17, 258, 952, 84, 25, 0, 120 },
        TrimFlame_L_BloodMoon_Point_5 = { 17, 344, 952, 84, 25, 0, 120 },
        TrimFlame_L_BloodMoon_Point_6 = { 17, 430, 952, 84, 25, 0, 120 },
        TrimFlame_L_BloodMoon_Point_7 = { 17, 516, 952, 84, 25, 0, 120 },
        TrimFlame_L_BloodMoon_Point_8 = { 17, 602, 952, 84, 25, 0, 120 },
        TrimFlame_L_BloodMoon_Point_9 = { 17, 688, 952, 84, 25, 0, 120 },
        TrimFlame_L_BloodMoon_Swallow_1 = { 18, 0, 26, 84, 22, 0, 123 },
        TrimFlame_L_BloodMoon_Swallow_10 = { 18, 86, 26, 84, 22, 0, 123 },
        TrimFlame_L_BloodMoon_Swallow_11 = { 18, 172, 26, 84, 22, 0, 123 },
        TrimFlame_L_BloodMoon_Swallow_12 = { 18, 258, 26, 84, 22, 0, 123 },
        TrimFlame_L_BloodMoon_Swallow_2 = { 18, 344, 26, 84, 22, 0, 123 },
        TrimFlame_L_BloodMoon_Swallow_3 = { 18, 430, 26, 84, 22, 0, 123 },
        TrimFlame_L_BloodMoon_Swallow_4 = { 18, 516, 26, 84, 22, 0, 123 },
        TrimFlame_L_BloodMoon_Swallow_5 = { 18, 602, 26, 84, 22, 0, 123 },
        TrimFlame_L_BloodMoon_Swallow_6 = { 18, 688, 26, 84, 22, 0, 123 },
        TrimFlame_L_BloodMoon_Swallow_7 = { 18, 774, 26, 84, 22, 0, 123 },
        TrimFlame_L_BloodMoon_Swallow_8 = { 18, 860, 26, 84, 22, 0, 123 },
        TrimFlame_L_BloodMoon_Swallow_9 = { 18, 0, 50, 84, 22, 0, 123 },
        TrimFlame_L_BloodMoon_Tattered_1 = { 17, 516, 867, 84, 26, 0, 119 },
        TrimFlame_L_BloodMoon_Tattered_10 = { 17, 602, 867, 84, 26, 0, 119 },
        TrimFlame_L_BloodMoon_Tattered_11 = { 17, 688, 867, 84, 26, 0, 119 },
        TrimFlame_L_BloodMoon_Tattered_12 = { 17, 774, 867, 84, 26, 0, 119 },
        TrimFlame_L_BloodMoon_Tattered_2 = { 17, 860, 867, 84, 26, 0, 119 },
        TrimFlame_L_BloodMoon_Tattered_3 = { 17, 0, 897, 84, 26, 0, 119 },
        TrimFlame_L_BloodMoon_Tattered_4 = { 17, 86, 897, 84, 26, 0, 119 },
        TrimFlame_L_BloodMoon_Tattered_5 = { 17, 172, 897, 84, 26, 0, 119 },
        TrimFlame_L_BloodMoon_Tattered_6 = { 17, 258, 897, 84, 26, 0, 119 },
        TrimFlame_L_BloodMoon_Tattered_7 = { 17, 344, 897, 84, 26, 0, 119 },
        TrimFlame_L_BloodMoon_Tattered_8 = { 17, 430, 897, 84, 26, 0, 119 },
        TrimFlame_L_BloodMoon_Tattered_9 = { 17, 516, 897, 84, 26, 0, 119 },
        TrimFlame_L_BloodMoon_Triple_1 = { 18, 516, 184, 84, 18, 0, 126 },
        TrimFlame_L_BloodMoon_Triple_10 = { 18, 602, 184, 84, 18, 0, 126 },
        TrimFlame_L_BloodMoon_Triple_11 = { 18, 688, 184, 84, 18, 0, 126 },
        TrimFlame_L_BloodMoon_Triple_12 = { 18, 774, 184, 84, 18, 0, 126 },
        TrimFlame_L_BloodMoon_Triple_2 = { 18, 860, 184, 84, 18, 0, 126 },
        TrimFlame_L_BloodMoon_Triple_3 = { 18, 0, 204, 84, 18, 0, 126 },
        TrimFlame_L_BloodMoon_Triple_4 = { 18, 86, 204, 84, 18, 0, 126 },
        TrimFlame_L_BloodMoon_Triple_5 = { 18, 172, 204, 84, 18, 0, 126 },
        TrimFlame_L_BloodMoon_Triple_6 = { 18, 258, 204, 84, 18, 0, 126 },
        TrimFlame_L_BloodMoon_Triple_7 = { 18, 344, 204, 84, 18, 0, 126 },
        TrimFlame_L_BloodMoon_Triple_8 = { 18, 430, 204, 84, 18, 0, 126 },
        TrimFlame_L_BloodMoon_Triple_9 = { 18, 516, 204, 84, 18, 0, 126 },
        TrimFlame_L_Sundered_Fringe_1 = { 18, 344, 263, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Fringe_10 = { 18, 430, 263, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Fringe_11 = { 18, 516, 263, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Fringe_12 = { 18, 602, 263, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Fringe_2 = { 18, 688, 263, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Fringe_3 = { 18, 774, 263, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Fringe_4 = { 18, 860, 263, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Fringe_5 = { 18, 0, 282, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Fringe_6 = { 18, 86, 282, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Fringe_7 = { 18, 172, 282, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Fringe_8 = { 18, 258, 282, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Fringe_9 = { 18, 344, 282, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Pelt_1 = { 18, 430, 282, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Pelt_10 = { 18, 516, 282, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Pelt_11 = { 18, 602, 282, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Pelt_12 = { 18, 688, 282, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Pelt_2 = { 18, 774, 282, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Pelt_3 = { 18, 860, 282, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Pelt_4 = { 18, 0, 301, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Pelt_5 = { 18, 86, 301, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Pelt_6 = { 18, 172, 301, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Pelt_7 = { 18, 258, 301, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Pelt_8 = { 18, 344, 301, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Pelt_9 = { 18, 430, 301, 84, 17, 0, 119 },
        TrimFlame_L_Sundered_Point_1 = { 17, 86, 699, 84, 36, 0, 109 },
        TrimFlame_L_Sundered_Point_10 = { 17, 172, 699, 84, 36, 0, 109 },
        TrimFlame_L_Sundered_Point_11 = { 17, 258, 699, 84, 36, 0, 109 },
        TrimFlame_L_Sundered_Point_12 = { 17, 344, 699, 84, 36, 0, 109 },
        TrimFlame_L_Sundered_Point_2 = { 17, 430, 699, 84, 36, 0, 109 },
        TrimFlame_L_Sundered_Point_3 = { 17, 516, 699, 84, 36, 0, 109 },
        TrimFlame_L_Sundered_Point_4 = { 17, 602, 699, 84, 36, 0, 109 },
        TrimFlame_L_Sundered_Point_5 = { 17, 688, 699, 84, 36, 0, 109 },
        TrimFlame_L_Sundered_Point_6 = { 17, 774, 699, 84, 36, 0, 109 },
        TrimFlame_L_Sundered_Point_7 = { 17, 860, 699, 84, 36, 0, 109 },
        TrimFlame_L_Sundered_Point_8 = { 17, 0, 737, 84, 36, 0, 109 },
        TrimFlame_L_Sundered_Point_9 = { 17, 86, 737, 84, 36, 0, 109 },
        TrimFlame_L_Sundered_Swallow_1 = { 17, 258, 775, 84, 29, 0, 116 },
        TrimFlame_L_Sundered_Swallow_10 = { 17, 344, 775, 84, 29, 0, 116 },
        TrimFlame_L_Sundered_Swallow_11 = { 17, 430, 775, 84, 29, 0, 116 },
        TrimFlame_L_Sundered_Swallow_12 = { 17, 516, 775, 84, 29, 0, 116 },
        TrimFlame_L_Sundered_Swallow_2 = { 17, 602, 775, 84, 29, 0, 116 },
        TrimFlame_L_Sundered_Swallow_3 = { 17, 688, 775, 84, 29, 0, 116 },
        TrimFlame_L_Sundered_Swallow_4 = { 17, 774, 775, 84, 29, 0, 116 },
        TrimFlame_L_Sundered_Swallow_5 = { 17, 860, 775, 84, 29, 0, 116 },
        TrimFlame_L_Sundered_Swallow_6 = { 17, 0, 806, 84, 29, 0, 116 },
        TrimFlame_L_Sundered_Swallow_7 = { 17, 86, 806, 84, 29, 0, 116 },
        TrimFlame_L_Sundered_Swallow_8 = { 17, 172, 806, 84, 29, 0, 116 },
        TrimFlame_L_Sundered_Swallow_9 = { 17, 258, 806, 84, 29, 0, 116 },
        TrimFlame_L_Sundered_Tattered_1 = { 17, 774, 952, 84, 25, 0, 121 },
        TrimFlame_L_Sundered_Tattered_10 = { 17, 860, 952, 84, 25, 0, 121 },
        TrimFlame_L_Sundered_Tattered_11 = { 17, 0, 979, 84, 25, 0, 121 },
        TrimFlame_L_Sundered_Tattered_12 = { 17, 86, 979, 84, 25, 0, 121 },
        TrimFlame_L_Sundered_Tattered_2 = { 17, 172, 979, 84, 25, 0, 121 },
        TrimFlame_L_Sundered_Tattered_3 = { 17, 258, 979, 84, 25, 0, 121 },
        TrimFlame_L_Sundered_Tattered_4 = { 17, 344, 979, 84, 25, 0, 121 },
        TrimFlame_L_Sundered_Tattered_5 = { 17, 430, 979, 84, 25, 0, 121 },
        TrimFlame_L_Sundered_Tattered_6 = { 17, 516, 979, 84, 25, 0, 121 },
        TrimFlame_L_Sundered_Tattered_7 = { 17, 602, 979, 84, 25, 0, 121 },
        TrimFlame_L_Sundered_Tattered_8 = { 17, 688, 979, 84, 25, 0, 121 },
        TrimFlame_L_Sundered_Tattered_9 = { 17, 774, 979, 84, 25, 0, 121 },
        TrimFlame_L_Sundered_Triple_1 = { 17, 430, 837, 84, 28, 0, 116 },
        TrimFlame_L_Sundered_Triple_10 = { 17, 516, 837, 84, 28, 0, 116 },
        TrimFlame_L_Sundered_Triple_11 = { 17, 602, 837, 84, 28, 0, 116 },
        TrimFlame_L_Sundered_Triple_12 = { 17, 688, 837, 84, 28, 0, 116 },
        TrimFlame_L_Sundered_Triple_2 = { 17, 774, 837, 84, 28, 0, 116 },
        TrimFlame_L_Sundered_Triple_3 = { 17, 860, 837, 84, 28, 0, 116 },
        TrimFlame_L_Sundered_Triple_4 = { 17, 0, 867, 84, 28, 0, 116 },
        TrimFlame_L_Sundered_Triple_5 = { 17, 86, 867, 84, 28, 0, 116 },
        TrimFlame_L_Sundered_Triple_6 = { 17, 172, 867, 84, 28, 0, 116 },
        TrimFlame_L_Sundered_Triple_7 = { 17, 258, 867, 84, 28, 0, 116 },
        TrimFlame_L_Sundered_Triple_8 = { 17, 344, 867, 84, 28, 0, 116 },
        TrimFlame_L_Sundered_Triple_9 = { 17, 430, 867, 84, 28, 0, 116 },
        TrimFlame_T_BloodMoon_Fringe_1 = { 18, 516, 489, 54, 4, 3, 108 },
        TrimFlame_T_BloodMoon_Fringe_10 = { 18, 572, 489, 54, 4, 3, 108 },
        TrimFlame_T_BloodMoon_Fringe_11 = { 18, 628, 489, 54, 4, 3, 108 },
        TrimFlame_T_BloodMoon_Fringe_12 = { 18, 684, 489, 54, 4, 3, 108 },
        TrimFlame_T_BloodMoon_Fringe_2 = { 18, 740, 489, 54, 4, 3, 108 },
        TrimFlame_T_BloodMoon_Fringe_3 = { 18, 796, 489, 54, 4, 3, 108 },
        TrimFlame_T_BloodMoon_Fringe_4 = { 18, 852, 489, 54, 4, 3, 108 },
        TrimFlame_T_BloodMoon_Fringe_5 = { 18, 908, 489, 54, 4, 3, 108 },
        TrimFlame_T_BloodMoon_Fringe_6 = { 18, 964, 489, 54, 4, 3, 108 },
        TrimFlame_T_BloodMoon_Fringe_7 = { 18, 0, 497, 54, 4, 3, 108 },
        TrimFlame_T_BloodMoon_Fringe_8 = { 18, 56, 497, 54, 4, 3, 108 },
        TrimFlame_T_BloodMoon_Fringe_9 = { 18, 112, 497, 54, 4, 3, 108 },
        TrimFlame_T_BloodMoon_Pelt_1 = { 18, 168, 497, 54, 4, 3, 106 },
        TrimFlame_T_BloodMoon_Pelt_10 = { 18, 224, 497, 54, 4, 3, 106 },
        TrimFlame_T_BloodMoon_Pelt_11 = { 18, 280, 497, 54, 4, 3, 106 },
        TrimFlame_T_BloodMoon_Pelt_12 = { 18, 336, 497, 54, 4, 3, 106 },
        TrimFlame_T_BloodMoon_Pelt_2 = { 18, 392, 497, 54, 4, 3, 106 },
        TrimFlame_T_BloodMoon_Pelt_3 = { 18, 448, 497, 54, 4, 3, 106 },
        TrimFlame_T_BloodMoon_Pelt_4 = { 18, 504, 497, 54, 4, 3, 106 },
        TrimFlame_T_BloodMoon_Pelt_5 = { 18, 560, 497, 54, 4, 3, 106 },
        TrimFlame_T_BloodMoon_Pelt_6 = { 18, 616, 497, 54, 4, 3, 106 },
        TrimFlame_T_BloodMoon_Pelt_7 = { 18, 672, 497, 54, 4, 3, 106 },
        TrimFlame_T_BloodMoon_Pelt_8 = { 18, 728, 497, 54, 4, 3, 106 },
        TrimFlame_T_BloodMoon_Pelt_9 = { 18, 784, 497, 54, 4, 3, 106 },
        TrimFlame_T_BloodMoon_Point_1 = { 18, 516, 301, 54, 17, 3, 105 },
        TrimFlame_T_BloodMoon_Point_10 = { 18, 572, 301, 54, 17, 3, 105 },
        TrimFlame_T_BloodMoon_Point_11 = { 18, 628, 301, 54, 17, 3, 105 },
        TrimFlame_T_BloodMoon_Point_12 = { 18, 684, 301, 54, 17, 3, 105 },
        TrimFlame_T_BloodMoon_Point_2 = { 18, 740, 301, 54, 17, 3, 105 },
        TrimFlame_T_BloodMoon_Point_3 = { 18, 796, 301, 54, 17, 3, 105 },
        TrimFlame_T_BloodMoon_Point_4 = { 18, 852, 301, 54, 17, 3, 105 },
        TrimFlame_T_BloodMoon_Point_5 = { 18, 908, 301, 54, 17, 3, 105 },
        TrimFlame_T_BloodMoon_Point_6 = { 18, 964, 301, 54, 17, 3, 105 },
        TrimFlame_T_BloodMoon_Point_7 = { 18, 0, 320, 54, 17, 3, 105 },
        TrimFlame_T_BloodMoon_Point_8 = { 18, 56, 320, 54, 17, 3, 105 },
        TrimFlame_T_BloodMoon_Point_9 = { 18, 112, 320, 54, 17, 3, 105 },
        TrimFlame_T_BloodMoon_Swallow_1 = { 18, 477, 339, 54, 14, 3, 107 },
        TrimFlame_T_BloodMoon_Swallow_10 = { 18, 533, 339, 54, 14, 3, 107 },
        TrimFlame_T_BloodMoon_Swallow_11 = { 18, 589, 339, 54, 14, 3, 107 },
        TrimFlame_T_BloodMoon_Swallow_12 = { 18, 645, 339, 54, 14, 3, 107 },
        TrimFlame_T_BloodMoon_Swallow_2 = { 18, 701, 339, 54, 14, 3, 107 },
        TrimFlame_T_BloodMoon_Swallow_3 = { 18, 757, 339, 54, 14, 3, 107 },
        TrimFlame_T_BloodMoon_Swallow_4 = { 18, 813, 339, 54, 14, 3, 107 },
        TrimFlame_T_BloodMoon_Swallow_5 = { 18, 869, 339, 54, 14, 3, 107 },
        TrimFlame_T_BloodMoon_Swallow_6 = { 18, 925, 339, 54, 14, 3, 107 },
        TrimFlame_T_BloodMoon_Swallow_7 = { 18, 0, 357, 54, 14, 3, 107 },
        TrimFlame_T_BloodMoon_Swallow_8 = { 18, 56, 357, 54, 14, 3, 107 },
        TrimFlame_T_BloodMoon_Swallow_9 = { 18, 112, 357, 54, 14, 3, 107 },
        TrimFlame_T_BloodMoon_Tattered_1 = { 18, 950, 373, 54, 12, 3, 110 },
        TrimFlame_T_BloodMoon_Tattered_10 = { 18, 0, 389, 54, 12, 3, 110 },
        TrimFlame_T_BloodMoon_Tattered_11 = { 18, 56, 389, 54, 12, 3, 110 },
        TrimFlame_T_BloodMoon_Tattered_12 = { 18, 112, 389, 54, 12, 3, 110 },
        TrimFlame_T_BloodMoon_Tattered_2 = { 18, 168, 389, 54, 12, 3, 110 },
        TrimFlame_T_BloodMoon_Tattered_3 = { 18, 224, 389, 54, 12, 3, 110 },
        TrimFlame_T_BloodMoon_Tattered_4 = { 18, 280, 389, 54, 12, 3, 110 },
        TrimFlame_T_BloodMoon_Tattered_5 = { 18, 336, 389, 54, 12, 3, 110 },
        TrimFlame_T_BloodMoon_Tattered_6 = { 18, 392, 389, 54, 12, 3, 110 },
        TrimFlame_T_BloodMoon_Tattered_7 = { 18, 448, 389, 54, 12, 3, 110 },
        TrimFlame_T_BloodMoon_Tattered_8 = { 18, 504, 389, 54, 12, 3, 110 },
        TrimFlame_T_BloodMoon_Tattered_9 = { 18, 560, 389, 54, 12, 3, 110 },
        TrimFlame_T_BloodMoon_Triple_1 = { 18, 616, 389, 54, 12, 3, 109 },
        TrimFlame_T_BloodMoon_Triple_10 = { 18, 672, 389, 54, 12, 3, 109 },
        TrimFlame_T_BloodMoon_Triple_11 = { 18, 728, 389, 54, 12, 3, 109 },
        TrimFlame_T_BloodMoon_Triple_12 = { 18, 784, 389, 54, 12, 3, 109 },
        TrimFlame_T_BloodMoon_Triple_2 = { 18, 840, 389, 54, 12, 3, 109 },
        TrimFlame_T_BloodMoon_Triple_3 = { 18, 896, 389, 54, 12, 3, 109 },
        TrimFlame_T_BloodMoon_Triple_4 = { 18, 952, 389, 54, 12, 3, 109 },
        TrimFlame_T_BloodMoon_Triple_5 = { 18, 0, 403, 54, 12, 3, 109 },
        TrimFlame_T_BloodMoon_Triple_6 = { 18, 56, 403, 54, 12, 3, 109 },
        TrimFlame_T_BloodMoon_Triple_7 = { 18, 112, 403, 54, 12, 3, 109 },
        TrimFlame_T_BloodMoon_Triple_8 = { 18, 168, 403, 54, 12, 3, 109 },
        TrimFlame_T_BloodMoon_Triple_9 = { 18, 224, 403, 54, 12, 3, 109 },
        TrimFlame_T_Sundered_Fringe_1 = { 18, 880, 403, 54, 11, 3, 101 },
        TrimFlame_T_Sundered_Fringe_10 = { 18, 936, 403, 54, 11, 3, 101 },
        TrimFlame_T_Sundered_Fringe_11 = { 18, 0, 417, 54, 11, 3, 101 },
        TrimFlame_T_Sundered_Fringe_12 = { 18, 56, 417, 54, 11, 3, 101 },
        TrimFlame_T_Sundered_Fringe_2 = { 18, 112, 417, 54, 11, 3, 101 },
        TrimFlame_T_Sundered_Fringe_3 = { 18, 168, 417, 54, 11, 3, 101 },
        TrimFlame_T_Sundered_Fringe_4 = { 18, 224, 417, 54, 11, 3, 101 },
        TrimFlame_T_Sundered_Fringe_5 = { 18, 280, 417, 54, 11, 3, 101 },
        TrimFlame_T_Sundered_Fringe_6 = { 18, 336, 417, 54, 11, 3, 101 },
        TrimFlame_T_Sundered_Fringe_7 = { 18, 392, 417, 54, 11, 3, 101 },
        TrimFlame_T_Sundered_Fringe_8 = { 18, 448, 417, 54, 11, 3, 101 },
        TrimFlame_T_Sundered_Fringe_9 = { 18, 504, 417, 54, 11, 3, 101 },
        TrimFlame_T_Sundered_Pelt_1 = { 18, 560, 417, 54, 11, 3, 99 },
        TrimFlame_T_Sundered_Pelt_10 = { 18, 616, 417, 54, 11, 3, 99 },
        TrimFlame_T_Sundered_Pelt_11 = { 18, 672, 417, 54, 11, 3, 99 },
        TrimFlame_T_Sundered_Pelt_12 = { 18, 728, 417, 54, 11, 3, 99 },
        TrimFlame_T_Sundered_Pelt_2 = { 18, 784, 417, 54, 11, 3, 99 },
        TrimFlame_T_Sundered_Pelt_3 = { 18, 840, 417, 54, 11, 3, 99 },
        TrimFlame_T_Sundered_Pelt_4 = { 18, 896, 417, 54, 11, 3, 99 },
        TrimFlame_T_Sundered_Pelt_5 = { 18, 952, 417, 54, 11, 3, 99 },
        TrimFlame_T_Sundered_Pelt_6 = { 18, 0, 430, 54, 11, 3, 99 },
        TrimFlame_T_Sundered_Pelt_7 = { 18, 56, 430, 54, 11, 3, 99 },
        TrimFlame_T_Sundered_Pelt_8 = { 18, 112, 430, 54, 11, 3, 99 },
        TrimFlame_T_Sundered_Pelt_9 = { 18, 168, 430, 54, 11, 3, 99 },
        TrimFlame_T_Sundered_Point_1 = { 18, 698, 50, 54, 21, 3, 101 },
        TrimFlame_T_Sundered_Point_10 = { 18, 754, 50, 54, 21, 3, 101 },
        TrimFlame_T_Sundered_Point_11 = { 18, 810, 50, 54, 21, 3, 101 },
        TrimFlame_T_Sundered_Point_12 = { 18, 866, 50, 54, 21, 3, 101 },
        TrimFlame_T_Sundered_Point_2 = { 18, 922, 50, 54, 21, 3, 101 },
        TrimFlame_T_Sundered_Point_3 = { 18, 0, 74, 54, 21, 3, 101 },
        TrimFlame_T_Sundered_Point_4 = { 18, 56, 74, 54, 21, 3, 101 },
        TrimFlame_T_Sundered_Point_5 = { 18, 112, 74, 54, 21, 3, 101 },
        TrimFlame_T_Sundered_Point_6 = { 18, 168, 74, 54, 21, 3, 101 },
        TrimFlame_T_Sundered_Point_7 = { 18, 224, 74, 54, 21, 3, 101 },
        TrimFlame_T_Sundered_Point_8 = { 18, 280, 74, 54, 21, 3, 101 },
        TrimFlame_T_Sundered_Point_9 = { 18, 336, 74, 54, 21, 3, 101 },
        TrimFlame_T_Sundered_Swallow_1 = { 18, 102, 141, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Swallow_10 = { 18, 158, 141, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Swallow_11 = { 18, 214, 141, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Swallow_12 = { 18, 270, 141, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Swallow_2 = { 18, 326, 141, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Swallow_3 = { 18, 382, 141, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Swallow_4 = { 18, 438, 141, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Swallow_5 = { 18, 494, 141, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Swallow_6 = { 18, 550, 141, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Swallow_7 = { 18, 606, 141, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Swallow_8 = { 18, 662, 141, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Swallow_9 = { 18, 718, 141, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Tattered_1 = { 18, 168, 320, 54, 16, 3, 106 },
        TrimFlame_T_Sundered_Tattered_10 = { 18, 224, 320, 54, 16, 3, 106 },
        TrimFlame_T_Sundered_Tattered_11 = { 18, 280, 320, 54, 16, 3, 106 },
        TrimFlame_T_Sundered_Tattered_12 = { 18, 336, 320, 54, 16, 3, 106 },
        TrimFlame_T_Sundered_Tattered_2 = { 18, 392, 320, 54, 16, 3, 106 },
        TrimFlame_T_Sundered_Tattered_3 = { 18, 448, 320, 54, 16, 3, 106 },
        TrimFlame_T_Sundered_Tattered_4 = { 18, 504, 320, 54, 16, 3, 106 },
        TrimFlame_T_Sundered_Tattered_5 = { 18, 560, 320, 54, 16, 3, 106 },
        TrimFlame_T_Sundered_Tattered_6 = { 18, 616, 320, 54, 16, 3, 106 },
        TrimFlame_T_Sundered_Tattered_7 = { 18, 672, 320, 54, 16, 3, 106 },
        TrimFlame_T_Sundered_Tattered_8 = { 18, 728, 320, 54, 16, 3, 106 },
        TrimFlame_T_Sundered_Tattered_9 = { 18, 784, 320, 54, 16, 3, 106 },
        TrimFlame_T_Sundered_Triple_1 = { 18, 774, 141, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Triple_10 = { 18, 830, 141, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Triple_11 = { 18, 886, 141, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Triple_12 = { 18, 942, 141, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Triple_2 = { 18, 0, 163, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Triple_3 = { 18, 56, 163, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Triple_4 = { 18, 112, 163, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Triple_5 = { 18, 168, 163, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Triple_6 = { 18, 224, 163, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Triple_7 = { 18, 280, 163, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Triple_8 = { 18, 336, 163, 54, 19, 3, 102 },
        TrimFlame_T_Sundered_Triple_9 = { 18, 392, 163, 54, 19, 3, 102 },
        TrimGlow_E_BloodMoon_Fringe = { 17, 848, 128, 56, 100 },
        TrimGlow_E_BloodMoon_Pelt = { 17, 906, 128, 56, 100 },
        TrimGlow_E_BloodMoon_Point = { 17, 964, 128, 56, 100 },
        TrimGlow_E_BloodMoon_Swallow = { 17, 0, 256, 56, 100 },
        TrimGlow_E_BloodMoon_Tattered = { 17, 58, 256, 56, 100 },
        TrimGlow_E_BloodMoon_Torn = { 17, 116, 256, 56, 100 },
        TrimGlow_E_BloodMoon_Triple = { 17, 174, 256, 56, 100 },
        TrimGlow_E_Sundered_Fringe = { 17, 232, 256, 56, 100 },
        TrimGlow_E_Sundered_Pelt = { 17, 290, 256, 56, 100 },
        TrimGlow_E_Sundered_Point = { 17, 348, 256, 56, 100 },
        TrimGlow_E_Sundered_Swallow = { 17, 406, 256, 56, 100 },
        TrimGlow_E_Sundered_Tattered = { 17, 464, 256, 56, 100 },
        TrimGlow_E_Sundered_Torn = { 17, 522, 256, 56, 100 },
        TrimGlow_E_Sundered_Triple = { 17, 580, 256, 56, 100 },
        TrimGlow_LH_BloodMoon_Fringe = { 16, 576, 0, 84, 172 },
        TrimGlow_LH_BloodMoon_Pelt = { 16, 662, 0, 84, 172 },
        TrimGlow_LH_BloodMoon_Point = { 16, 748, 0, 84, 172 },
        TrimGlow_LH_BloodMoon_Swallow = { 16, 834, 0, 84, 172 },
        TrimGlow_LH_BloodMoon_Tattered = { 16, 920, 0, 84, 172 },
        TrimGlow_LH_BloodMoon_Triple = { 16, 0, 184, 84, 172 },
        TrimGlow_LH_Sundered_Fringe = { 16, 86, 184, 84, 172 },
        TrimGlow_LH_Sundered_Pelt = { 16, 172, 184, 84, 172 },
        TrimGlow_LH_Sundered_Point = { 16, 258, 184, 84, 172 },
        TrimGlow_LH_Sundered_Swallow = { 16, 344, 184, 84, 172 },
        TrimGlow_LH_Sundered_Tattered = { 16, 430, 184, 84, 172 },
        TrimGlow_LH_Sundered_Triple = { 16, 516, 184, 84, 172 },
        TrimGlow_L_BloodMoon_Fringe = { 16, 288, 532, 84, 150 },
        TrimGlow_L_BloodMoon_Pelt = { 16, 374, 532, 84, 150 },
        TrimGlow_L_BloodMoon_Point = { 16, 460, 532, 84, 150 },
        TrimGlow_L_BloodMoon_Swallow = { 16, 546, 532, 84, 150 },
        TrimGlow_L_BloodMoon_Tattered = { 16, 632, 532, 84, 150 },
        TrimGlow_L_BloodMoon_Triple = { 16, 718, 532, 84, 150 },
        TrimGlow_L_Sundered_Fringe = { 16, 804, 532, 84, 150 },
        TrimGlow_L_Sundered_Pelt = { 16, 890, 532, 84, 150 },
        TrimGlow_L_Sundered_Point = { 16, 0, 694, 84, 150 },
        TrimGlow_L_Sundered_Swallow = { 16, 86, 694, 84, 150 },
        TrimGlow_L_Sundered_Tattered = { 16, 172, 694, 84, 150 },
        TrimGlow_L_Sundered_Triple = { 16, 258, 694, 84, 150 },
        TrimGlow_T_BloodMoon_Fringe = { 16, 862, 846, 60, 126 },
        TrimGlow_T_BloodMoon_Pelt = { 16, 924, 846, 60, 126 },
        TrimGlow_T_BloodMoon_Point = { 17, 0, 0, 60, 126 },
        TrimGlow_T_BloodMoon_Swallow = { 17, 62, 0, 60, 126 },
        TrimGlow_T_BloodMoon_Tattered = { 17, 124, 0, 60, 126 },
        TrimGlow_T_BloodMoon_Triple = { 17, 186, 0, 60, 126 },
        TrimGlow_T_Sundered_Fringe = { 17, 248, 0, 60, 126 },
        TrimGlow_T_Sundered_Pelt = { 17, 310, 0, 60, 126 },
        TrimGlow_T_Sundered_Point = { 17, 372, 0, 60, 126 },
        TrimGlow_T_Sundered_Swallow = { 17, 434, 0, 60, 126 },
        TrimGlow_T_Sundered_Tattered = { 17, 496, 0, 60, 126 },
        TrimGlow_T_Sundered_Triple = { 17, 558, 0, 60, 126 },
        TrimTop_L_BloodMoon_1 = { 18, 459, 443, 17, 9, 33, 0 },
        TrimTop_L_BloodMoon_10 = { 18, 478, 443, 17, 9, 33, 0 },
        TrimTop_L_BloodMoon_11 = { 18, 497, 443, 17, 9, 33, 0 },
        TrimTop_L_BloodMoon_12 = { 18, 516, 443, 17, 9, 33, 0 },
        TrimTop_L_BloodMoon_2 = { 18, 535, 443, 17, 9, 33, 0 },
        TrimTop_L_BloodMoon_3 = { 18, 554, 443, 17, 9, 33, 0 },
        TrimTop_L_BloodMoon_4 = { 18, 573, 443, 17, 9, 33, 0 },
        TrimTop_L_BloodMoon_5 = { 18, 592, 443, 17, 9, 33, 0 },
        TrimTop_L_BloodMoon_6 = { 18, 611, 443, 17, 9, 33, 0 },
        TrimTop_L_BloodMoon_7 = { 18, 630, 443, 17, 9, 33, 0 },
        TrimTop_L_BloodMoon_8 = { 18, 649, 443, 17, 9, 33, 0 },
        TrimTop_L_BloodMoon_9 = { 18, 668, 443, 17, 9, 33, 0 },
        TrimTop_L_Sundered_1 = { 18, 687, 443, 42, 7, 21, 1 },
        TrimTop_L_Sundered_10 = { 18, 731, 443, 42, 7, 21, 1 },
        TrimTop_L_Sundered_11 = { 18, 775, 443, 42, 7, 21, 1 },
        TrimTop_L_Sundered_12 = { 18, 819, 443, 42, 7, 21, 1 },
        TrimTop_L_Sundered_2 = { 18, 863, 443, 42, 7, 21, 1 },
        TrimTop_L_Sundered_3 = { 18, 907, 443, 42, 7, 21, 1 },
        TrimTop_L_Sundered_4 = { 18, 951, 443, 42, 7, 21, 1 },
        TrimTop_L_Sundered_5 = { 18, 0, 456, 42, 7, 21, 1 },
        TrimTop_L_Sundered_6 = { 18, 44, 456, 42, 7, 21, 1 },
        TrimTop_L_Sundered_7 = { 18, 88, 456, 42, 7, 21, 1 },
        TrimTop_L_Sundered_8 = { 18, 132, 456, 42, 7, 21, 1 },
        TrimTop_L_Sundered_9 = { 18, 176, 456, 42, 7, 21, 1 },
        Trim_E_BloodMoon_Fringe = { 17, 638, 256, 56, 100 },
        Trim_E_BloodMoon_Pelt = { 17, 696, 256, 56, 100 },
        Trim_E_BloodMoon_Point = { 17, 754, 256, 56, 100 },
        Trim_E_BloodMoon_Swallow = { 17, 812, 256, 56, 100 },
        Trim_E_BloodMoon_Tattered = { 17, 870, 256, 56, 100 },
        Trim_E_BloodMoon_Torn = { 17, 928, 256, 56, 100 },
        Trim_E_BloodMoon_Triple = { 17, 0, 358, 56, 100 },
        Trim_E_Sundered_Fringe = { 17, 58, 358, 56, 100 },
        Trim_E_Sundered_Pelt = { 17, 116, 358, 56, 100 },
        Trim_E_Sundered_Point = { 17, 174, 358, 56, 100 },
        Trim_E_Sundered_Swallow = { 17, 232, 358, 56, 100 },
        Trim_E_Sundered_Tattered = { 17, 290, 358, 56, 100 },
        Trim_E_Sundered_Torn = { 17, 348, 358, 56, 100 },
        Trim_E_Sundered_Triple = { 17, 406, 358, 56, 100 },
        Trim_LH_BloodMoon_Fringe = { 16, 602, 184, 84, 172 },
        Trim_LH_BloodMoon_Pelt = { 16, 688, 184, 84, 172 },
        Trim_LH_BloodMoon_Point = { 16, 774, 184, 84, 172 },
        Trim_LH_BloodMoon_Swallow = { 16, 860, 184, 84, 172 },
        Trim_LH_BloodMoon_Tattered = { 16, 0, 358, 84, 172 },
        Trim_LH_BloodMoon_Triple = { 16, 86, 358, 84, 172 },
        Trim_LH_Sundered_Fringe = { 16, 172, 358, 84, 172 },
        Trim_LH_Sundered_Pelt = { 16, 258, 358, 84, 172 },
        Trim_LH_Sundered_Point = { 16, 344, 358, 84, 172 },
        Trim_LH_Sundered_Swallow = { 16, 430, 358, 84, 172 },
        Trim_LH_Sundered_Tattered = { 16, 516, 358, 84, 172 },
        Trim_LH_Sundered_Triple = { 16, 602, 358, 84, 172 },
        Trim_L_BloodMoon_Fringe = { 16, 344, 694, 84, 150 },
        Trim_L_BloodMoon_Pelt = { 16, 430, 694, 84, 150 },
        Trim_L_BloodMoon_Point = { 16, 516, 694, 84, 150 },
        Trim_L_BloodMoon_Swallow = { 16, 602, 694, 84, 150 },
        Trim_L_BloodMoon_Tattered = { 16, 688, 694, 84, 150 },
        Trim_L_BloodMoon_Triple = { 16, 774, 694, 84, 150 },
        Trim_L_Sundered_Fringe = { 16, 860, 694, 84, 150 },
        Trim_L_Sundered_Pelt = { 16, 0, 846, 84, 150 },
        Trim_L_Sundered_Point = { 16, 86, 846, 84, 150 },
        Trim_L_Sundered_Swallow = { 16, 172, 846, 84, 150 },
        Trim_L_Sundered_Tattered = { 16, 258, 846, 84, 150 },
        Trim_L_Sundered_Triple = { 16, 344, 846, 84, 150 },
        Trim_T_BloodMoon_Fringe = { 17, 620, 0, 60, 126 },
        Trim_T_BloodMoon_Pelt = { 17, 682, 0, 60, 126 },
        Trim_T_BloodMoon_Point = { 17, 744, 0, 60, 126 },
        Trim_T_BloodMoon_Swallow = { 17, 806, 0, 60, 126 },
        Trim_T_BloodMoon_Tattered = { 17, 868, 0, 60, 126 },
        Trim_T_BloodMoon_Triple = { 17, 930, 0, 60, 126 },
        Trim_T_Sundered_Fringe = { 17, 0, 128, 60, 126 },
        Trim_T_Sundered_Pelt = { 17, 62, 128, 60, 126 },
        Trim_T_Sundered_Point = { 17, 124, 128, 60, 126 },
        Trim_T_Sundered_Swallow = { 17, 186, 128, 60, 126 },
        Trim_T_Sundered_Tattered = { 17, 248, 128, 60, 126 },
        Trim_T_Sundered_Triple = { 17, 310, 128, 60, 126 },
        Charm_AmberShard = { 14, 516, 692, 13, 26 },
        Charm_Barrowlight = { 14, 531, 692, 13, 26 },
        Charm_GloomHook = { 14, 546, 692, 13, 26 },
        Charm_KnellClapper = { 14, 561, 692, 13, 26 },
        Charm_MurkScale = { 14, 576, 692, 13, 26 },
        Charm_RibBlade = { 14, 591, 692, 13, 26 },
        Charm_VaelEye = { 14, 606, 692, 13, 26 },
        Pattern_E_Coiled_Fringe = { 14, 692, 0, 54, 85, 0, 0 },
        Pattern_E_Coiled_Pelt = { 14, 748, 0, 54, 84, 0, 0 },
        Pattern_E_Coiled_Point = { 14, 402, 0, 54, 88, 0, 0 },
        Pattern_E_Coiled_Swallow = { 14, 0, 0, 54, 92, 0, 0 },
        Pattern_E_Coiled_Tattered = { 14, 56, 0, 54, 92, 0, 0 },
        Pattern_E_Coiled_Torn = { 14, 804, 0, 54, 81, 0, 0 },
        Pattern_E_Coiled_Triple = { 14, 112, 0, 54, 91, 0, 0 },
        Pattern_E_Hooked_Fringe = { 14, 756, 467, 42, 48, 6, 0 },
        Pattern_E_Hooked_Pelt = { 14, 800, 467, 42, 48, 6, 0 },
        Pattern_E_Hooked_Point = { 14, 844, 467, 42, 48, 6, 0 },
        Pattern_E_Hooked_Swallow = { 14, 888, 467, 42, 48, 6, 0 },
        Pattern_E_Hooked_Tattered = { 14, 932, 467, 42, 48, 6, 0 },
        Pattern_E_Hooked_Torn = { 14, 976, 467, 42, 48, 6, 0 },
        Pattern_E_Hooked_Triple = { 14, 0, 526, 42, 48, 6, 0 },
        Pattern_E_Ribbed_Fringe = { 14, 594, 256, 42, 77, 6, 8 },
        Pattern_E_Ribbed_Pelt = { 14, 638, 256, 42, 76, 6, 8 },
        Pattern_E_Ribbed_Point = { 14, 462, 256, 42, 78, 6, 8 },
        Pattern_E_Ribbed_Swallow = { 14, 682, 256, 42, 74, 6, 8 },
        Pattern_E_Ribbed_Tattered = { 14, 506, 256, 42, 78, 6, 8 },
        Pattern_E_Ribbed_Torn = { 14, 124, 336, 42, 67, 6, 8 },
        Pattern_E_Ribbed_Triple = { 14, 550, 256, 42, 78, 6, 8 },
        Pattern_E_Warrens_Fringe = { 14, 420, 467, 54, 50, 0, 33 },
        Pattern_E_Warrens_Pelt = { 14, 476, 467, 54, 50, 0, 33 },
        Pattern_E_Warrens_Point = { 14, 532, 467, 54, 50, 0, 33 },
        Pattern_E_Warrens_Swallow = { 14, 700, 467, 54, 49, 0, 33 },
        Pattern_E_Warrens_Tattered = { 14, 588, 467, 54, 50, 0, 33 },
        Pattern_E_Warrens_Torn = { 14, 44, 526, 54, 47, 0, 33 },
        Pattern_E_Warrens_Triple = { 14, 644, 467, 54, 50, 0, 33 },
        Pattern_LH_Coiled_Fringe = { 13, 602, 152, 76, 130, 0, 0 },
        Pattern_LH_Coiled_Pelt = { 13, 680, 152, 76, 130, 0, 0 },
        Pattern_LH_Coiled_Point = { 13, 758, 152, 76, 130, 0, 0 },
        Pattern_LH_Coiled_Swallow = { 13, 836, 152, 76, 130, 0, 0 },
        Pattern_LH_Coiled_Tattered = { 13, 914, 152, 76, 130, 0, 0 },
        Pattern_LH_Coiled_Triple = { 13, 0, 304, 76, 130, 0, 0 },
        Pattern_LH_Hooked_Fringe = { 14, 675, 175, 64, 78, 6, 0 },
        Pattern_LH_Hooked_Pelt = { 14, 741, 175, 64, 78, 6, 0 },
        Pattern_LH_Hooked_Point = { 14, 807, 175, 64, 78, 6, 0 },
        Pattern_LH_Hooked_Swallow = { 14, 873, 175, 64, 78, 6, 0 },
        Pattern_LH_Hooked_Tattered = { 14, 939, 175, 64, 78, 6, 0 },
        Pattern_LH_Hooked_Triple = { 14, 0, 256, 64, 78, 6, 0 },
        Pattern_LH_Ribbed_Fringe = { 14, 726, 256, 60, 70, 8, 63 },
        Pattern_LH_Ribbed_Pelt = { 14, 788, 256, 60, 70, 8, 63 },
        Pattern_LH_Ribbed_Point = { 14, 850, 256, 60, 70, 8, 63 },
        Pattern_LH_Ribbed_Swallow = { 14, 912, 256, 60, 70, 8, 63 },
        Pattern_LH_Ribbed_Tattered = { 14, 0, 336, 60, 70, 8, 63 },
        Pattern_LH_Ribbed_Triple = { 14, 62, 336, 60, 70, 8, 63 },
        Pattern_LH_Warrens_Fringe = { 14, 458, 0, 76, 87, 0, 57 },
        Pattern_LH_Warrens_Pelt = { 14, 536, 0, 76, 87, 0, 57 },
        Pattern_LH_Warrens_Point = { 14, 614, 0, 76, 87, 0, 57 },
        Pattern_LH_Warrens_Swallow = { 14, 168, 0, 76, 88, 0, 57 },
        Pattern_LH_Warrens_Tattered = { 14, 246, 0, 76, 88, 0, 57 },
        Pattern_LH_Warrens_Triple = { 14, 324, 0, 76, 88, 0, 57 },
        Pattern_L_Coiled_Fringe = { 13, 0, 692, 76, 122, 0, 0 },
        Pattern_L_Coiled_Pelt = { 13, 78, 692, 76, 122, 0, 0 },
        Pattern_L_Coiled_Point = { 13, 930, 564, 76, 124, 0, 0 },
        Pattern_L_Coiled_Swallow = { 13, 78, 304, 76, 129, 0, 0 },
        Pattern_L_Coiled_Tattered = { 13, 234, 304, 76, 127, 0, 0 },
        Pattern_L_Coiled_Triple = { 13, 156, 304, 76, 129, 0, 0 },
        Pattern_L_Hooked_Fringe = { 14, 66, 256, 64, 78, 6, 0 },
        Pattern_L_Hooked_Pelt = { 14, 132, 256, 64, 78, 6, 0 },
        Pattern_L_Hooked_Point = { 14, 198, 256, 64, 78, 6, 0 },
        Pattern_L_Hooked_Swallow = { 14, 264, 256, 64, 78, 6, 0 },
        Pattern_L_Hooked_Tattered = { 14, 330, 256, 64, 78, 6, 0 },
        Pattern_L_Hooked_Triple = { 14, 396, 256, 64, 78, 6, 0 },
        Pattern_L_Ribbed_Fringe = { 14, 884, 336, 60, 59, 8, 63 },
        Pattern_L_Ribbed_Pelt = { 14, 946, 336, 60, 59, 8, 63 },
        Pattern_L_Ribbed_Point = { 14, 636, 336, 60, 60, 8, 63 },
        Pattern_L_Ribbed_Swallow = { 14, 698, 336, 60, 60, 8, 63 },
        Pattern_L_Ribbed_Tattered = { 14, 760, 336, 60, 60, 8, 63 },
        Pattern_L_Ribbed_Triple = { 14, 822, 336, 60, 60, 8, 63 },
        Pattern_L_Warrens_Fringe = { 14, 480, 336, 76, 65, 0, 57 },
        Pattern_L_Warrens_Pelt = { 14, 558, 336, 76, 65, 0, 57 },
        Pattern_L_Warrens_Point = { 14, 168, 336, 76, 66, 0, 57 },
        Pattern_L_Warrens_Swallow = { 14, 246, 336, 76, 66, 0, 57 },
        Pattern_L_Warrens_Tattered = { 14, 324, 336, 76, 66, 0, 57 },
        Pattern_L_Warrens_Triple = { 14, 402, 336, 76, 66, 0, 57 },
        Sigil_Barrow = { 15, 300, 78, 16, 16 },
        Sigil_Coil = { 15, 318, 78, 16, 16 },
        Sigil_Gloom = { 15, 336, 78, 16, 16 },
        Sigil_Knell = { 15, 354, 78, 16, 16 },
        Sigil_Lamp = { 15, 372, 78, 16, 16 },
        Sigil_Ossarch = { 15, 390, 78, 16, 16 },
        Sigil_Pick = { 15, 408, 78, 16, 16 },
        Sigil_Wyrm = { 15, 426, 78, 16, 16 },
        TrimCorona_L_Eclipse_1 = { 14, 860, 0, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_10 = { 14, 935, 0, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_11 = { 14, 0, 94, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_12 = { 14, 75, 94, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_13 = { 14, 150, 94, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_14 = { 14, 225, 94, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_15 = { 14, 300, 94, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_16 = { 14, 375, 94, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_17 = { 14, 450, 94, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_18 = { 14, 525, 94, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_19 = { 14, 600, 94, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_2 = { 14, 675, 94, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_20 = { 14, 750, 94, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_21 = { 14, 825, 94, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_22 = { 14, 900, 94, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_23 = { 14, 0, 175, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_24 = { 14, 75, 175, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_3 = { 14, 150, 175, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_4 = { 14, 225, 175, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_5 = { 14, 300, 175, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_6 = { 14, 375, 175, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_7 = { 14, 450, 175, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_8 = { 14, 525, 175, 73, 79, 6, 18 },
        TrimCorona_L_Eclipse_9 = { 14, 600, 175, 73, 79, 6, 18 },
        TrimCorona_L_Eternal_1 = { 14, 0, 408, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_10 = { 14, 60, 408, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_11 = { 14, 120, 408, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_12 = { 14, 180, 408, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_13 = { 14, 240, 408, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_14 = { 14, 300, 408, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_15 = { 14, 360, 408, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_16 = { 14, 420, 408, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_17 = { 14, 480, 408, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_18 = { 14, 540, 408, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_19 = { 14, 600, 408, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_2 = { 14, 660, 408, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_20 = { 14, 720, 408, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_21 = { 14, 780, 408, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_22 = { 14, 840, 408, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_23 = { 14, 900, 408, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_24 = { 14, 960, 408, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_3 = { 14, 0, 467, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_4 = { 14, 60, 467, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_5 = { 14, 120, 467, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_6 = { 14, 180, 467, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_7 = { 14, 240, 467, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_8 = { 14, 300, 467, 58, 57, 13, 26 },
        TrimCorona_L_Eternal_9 = { 14, 360, 467, 58, 57, 13, 26 },
        TrimFlame_E_Eclipse_Fringe_1 = { 15, 280, 259, 48, 7, 4, 82 },
        TrimFlame_E_Eclipse_Fringe_10 = { 15, 330, 259, 48, 7, 4, 82 },
        TrimFlame_E_Eclipse_Fringe_11 = { 15, 380, 259, 48, 7, 4, 82 },
        TrimFlame_E_Eclipse_Fringe_12 = { 15, 430, 259, 48, 7, 4, 82 },
        TrimFlame_E_Eclipse_Fringe_2 = { 15, 480, 259, 48, 7, 4, 82 },
        TrimFlame_E_Eclipse_Fringe_3 = { 15, 530, 259, 48, 7, 4, 82 },
        TrimFlame_E_Eclipse_Fringe_4 = { 15, 580, 259, 48, 7, 4, 82 },
        TrimFlame_E_Eclipse_Fringe_5 = { 15, 630, 259, 48, 7, 4, 82 },
        TrimFlame_E_Eclipse_Fringe_6 = { 15, 680, 259, 48, 7, 4, 82 },
        TrimFlame_E_Eclipse_Fringe_7 = { 15, 730, 259, 48, 7, 4, 82 },
        TrimFlame_E_Eclipse_Fringe_8 = { 15, 780, 259, 48, 7, 4, 82 },
        TrimFlame_E_Eclipse_Fringe_9 = { 15, 830, 259, 48, 7, 4, 82 },
        TrimFlame_E_Eclipse_Pelt_1 = { 15, 880, 259, 48, 7, 4, 81 },
        TrimFlame_E_Eclipse_Pelt_10 = { 15, 930, 259, 48, 7, 4, 81 },
        TrimFlame_E_Eclipse_Pelt_11 = { 15, 0, 268, 48, 7, 4, 81 },
        TrimFlame_E_Eclipse_Pelt_12 = { 15, 50, 268, 48, 7, 4, 81 },
        TrimFlame_E_Eclipse_Pelt_2 = { 15, 100, 268, 48, 7, 4, 81 },
        TrimFlame_E_Eclipse_Pelt_3 = { 15, 150, 268, 48, 7, 4, 81 },
        TrimFlame_E_Eclipse_Pelt_4 = { 15, 200, 268, 48, 7, 4, 81 },
        TrimFlame_E_Eclipse_Pelt_5 = { 15, 250, 268, 48, 7, 4, 81 },
        TrimFlame_E_Eclipse_Pelt_6 = { 15, 300, 268, 48, 7, 4, 81 },
        TrimFlame_E_Eclipse_Pelt_7 = { 15, 350, 268, 48, 7, 4, 81 },
        TrimFlame_E_Eclipse_Pelt_8 = { 15, 400, 268, 48, 7, 4, 81 },
        TrimFlame_E_Eclipse_Pelt_9 = { 15, 450, 268, 48, 7, 4, 81 },
        TrimFlame_E_Eclipse_Point_1 = { 15, 112, 59, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Point_10 = { 15, 162, 59, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Point_11 = { 15, 212, 59, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Point_12 = { 15, 262, 59, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Point_2 = { 15, 312, 59, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Point_3 = { 15, 362, 59, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Point_4 = { 15, 412, 59, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Point_5 = { 15, 462, 59, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Point_6 = { 15, 512, 59, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Point_7 = { 15, 562, 59, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Point_8 = { 15, 612, 59, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Point_9 = { 15, 662, 59, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Swallow_1 = { 14, 946, 994, 48, 18, 4, 78 },
        TrimFlame_E_Eclipse_Swallow_10 = { 15, 0, 0, 48, 18, 4, 78 },
        TrimFlame_E_Eclipse_Swallow_11 = { 15, 50, 0, 48, 18, 4, 78 },
        TrimFlame_E_Eclipse_Swallow_12 = { 15, 100, 0, 48, 18, 4, 78 },
        TrimFlame_E_Eclipse_Swallow_2 = { 15, 150, 0, 48, 18, 4, 78 },
        TrimFlame_E_Eclipse_Swallow_3 = { 15, 200, 0, 48, 18, 4, 78 },
        TrimFlame_E_Eclipse_Swallow_4 = { 15, 250, 0, 48, 18, 4, 78 },
        TrimFlame_E_Eclipse_Swallow_5 = { 15, 300, 0, 48, 18, 4, 78 },
        TrimFlame_E_Eclipse_Swallow_6 = { 15, 350, 0, 48, 18, 4, 78 },
        TrimFlame_E_Eclipse_Swallow_7 = { 15, 400, 0, 48, 18, 4, 78 },
        TrimFlame_E_Eclipse_Swallow_8 = { 15, 450, 0, 48, 18, 4, 78 },
        TrimFlame_E_Eclipse_Swallow_9 = { 15, 500, 0, 48, 18, 4, 78 },
        TrimFlame_E_Eclipse_Tattered_1 = { 15, 650, 129, 48, 13, 4, 84 },
        TrimFlame_E_Eclipse_Tattered_10 = { 15, 700, 129, 48, 13, 4, 84 },
        TrimFlame_E_Eclipse_Tattered_11 = { 15, 750, 129, 48, 13, 4, 84 },
        TrimFlame_E_Eclipse_Tattered_12 = { 15, 800, 129, 48, 13, 4, 84 },
        TrimFlame_E_Eclipse_Tattered_2 = { 15, 850, 129, 48, 13, 4, 84 },
        TrimFlame_E_Eclipse_Tattered_3 = { 15, 900, 129, 48, 13, 4, 84 },
        TrimFlame_E_Eclipse_Tattered_4 = { 15, 950, 129, 48, 13, 4, 84 },
        TrimFlame_E_Eclipse_Tattered_5 = { 15, 0, 145, 48, 13, 4, 84 },
        TrimFlame_E_Eclipse_Tattered_6 = { 15, 50, 145, 48, 13, 4, 84 },
        TrimFlame_E_Eclipse_Tattered_7 = { 15, 100, 145, 48, 13, 4, 84 },
        TrimFlame_E_Eclipse_Tattered_8 = { 15, 150, 145, 48, 13, 4, 84 },
        TrimFlame_E_Eclipse_Tattered_9 = { 15, 200, 145, 48, 13, 4, 84 },
        TrimFlame_E_Eclipse_Triple_1 = { 15, 712, 59, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Triple_10 = { 15, 762, 59, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Triple_11 = { 15, 812, 59, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Triple_12 = { 15, 862, 59, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Triple_2 = { 15, 912, 59, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Triple_3 = { 15, 962, 59, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Triple_4 = { 15, 0, 78, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Triple_5 = { 15, 50, 78, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Triple_6 = { 15, 100, 78, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Triple_7 = { 15, 150, 78, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Triple_8 = { 15, 200, 78, 48, 16, 4, 81 },
        TrimFlame_E_Eclipse_Triple_9 = { 15, 250, 78, 48, 16, 4, 81 },
        TrimFlame_E_Eternal_Fringe_1 = { 15, 500, 268, 48, 6, 4, 83 },
        TrimFlame_E_Eternal_Fringe_10 = { 15, 550, 268, 48, 6, 4, 83 },
        TrimFlame_E_Eternal_Fringe_11 = { 15, 600, 268, 48, 6, 4, 83 },
        TrimFlame_E_Eternal_Fringe_12 = { 15, 650, 268, 48, 6, 4, 83 },
        TrimFlame_E_Eternal_Fringe_2 = { 15, 700, 268, 48, 6, 4, 83 },
        TrimFlame_E_Eternal_Fringe_3 = { 15, 750, 268, 48, 6, 4, 83 },
        TrimFlame_E_Eternal_Fringe_4 = { 15, 800, 268, 48, 6, 4, 83 },
        TrimFlame_E_Eternal_Fringe_5 = { 15, 850, 268, 48, 6, 4, 83 },
        TrimFlame_E_Eternal_Fringe_6 = { 15, 900, 268, 48, 6, 4, 83 },
        TrimFlame_E_Eternal_Fringe_7 = { 15, 950, 268, 48, 6, 4, 83 },
        TrimFlame_E_Eternal_Fringe_8 = { 15, 0, 277, 48, 6, 4, 83 },
        TrimFlame_E_Eternal_Fringe_9 = { 15, 50, 277, 48, 6, 4, 83 },
        TrimFlame_E_Eternal_Pelt_1 = { 15, 100, 277, 48, 5, 4, 83 },
        TrimFlame_E_Eternal_Pelt_10 = { 15, 150, 277, 48, 5, 4, 83 },
        TrimFlame_E_Eternal_Pelt_11 = { 15, 200, 277, 48, 5, 4, 83 },
        TrimFlame_E_Eternal_Pelt_12 = { 15, 250, 277, 48, 5, 4, 83 },
        TrimFlame_E_Eternal_Pelt_2 = { 15, 300, 277, 48, 5, 4, 83 },
        TrimFlame_E_Eternal_Pelt_3 = { 15, 350, 277, 48, 5, 4, 83 },
        TrimFlame_E_Eternal_Pelt_4 = { 15, 400, 277, 48, 5, 4, 83 },
        TrimFlame_E_Eternal_Pelt_5 = { 15, 450, 277, 48, 5, 4, 83 },
        TrimFlame_E_Eternal_Pelt_6 = { 15, 500, 277, 48, 5, 4, 83 },
        TrimFlame_E_Eternal_Pelt_7 = { 15, 550, 277, 48, 5, 4, 83 },
        TrimFlame_E_Eternal_Pelt_8 = { 15, 600, 277, 48, 5, 4, 83 },
        TrimFlame_E_Eternal_Pelt_9 = { 15, 650, 277, 48, 5, 4, 83 },
        TrimFlame_E_Eternal_Point_1 = { 15, 550, 0, 48, 18, 4, 79 },
        TrimFlame_E_Eternal_Point_10 = { 15, 600, 0, 48, 18, 4, 79 },
        TrimFlame_E_Eternal_Point_11 = { 15, 650, 0, 48, 18, 4, 79 },
        TrimFlame_E_Eternal_Point_12 = { 15, 700, 0, 48, 18, 4, 79 },
        TrimFlame_E_Eternal_Point_2 = { 15, 750, 0, 48, 18, 4, 79 },
        TrimFlame_E_Eternal_Point_3 = { 15, 800, 0, 48, 18, 4, 79 },
        TrimFlame_E_Eternal_Point_4 = { 15, 850, 0, 48, 18, 4, 79 },
        TrimFlame_E_Eternal_Point_5 = { 15, 900, 0, 48, 18, 4, 79 },
        TrimFlame_E_Eternal_Point_6 = { 15, 950, 0, 48, 18, 4, 79 },
        TrimFlame_E_Eternal_Point_7 = { 15, 0, 20, 48, 18, 4, 79 },
        TrimFlame_E_Eternal_Point_8 = { 15, 50, 20, 48, 18, 4, 79 },
        TrimFlame_E_Eternal_Point_9 = { 15, 100, 20, 48, 18, 4, 79 },
        TrimFlame_E_Eternal_Swallow_1 = { 15, 150, 20, 48, 18, 4, 78 },
        TrimFlame_E_Eternal_Swallow_10 = { 15, 200, 20, 48, 18, 4, 78 },
        TrimFlame_E_Eternal_Swallow_11 = { 15, 250, 20, 48, 18, 4, 78 },
        TrimFlame_E_Eternal_Swallow_12 = { 15, 300, 20, 48, 18, 4, 78 },
        TrimFlame_E_Eternal_Swallow_2 = { 15, 350, 20, 48, 18, 4, 78 },
        TrimFlame_E_Eternal_Swallow_3 = { 15, 400, 20, 48, 18, 4, 78 },
        TrimFlame_E_Eternal_Swallow_4 = { 15, 450, 20, 48, 18, 4, 78 },
        TrimFlame_E_Eternal_Swallow_5 = { 15, 500, 20, 48, 18, 4, 78 },
        TrimFlame_E_Eternal_Swallow_6 = { 15, 550, 20, 48, 18, 4, 78 },
        TrimFlame_E_Eternal_Swallow_7 = { 15, 600, 20, 48, 18, 4, 78 },
        TrimFlame_E_Eternal_Swallow_8 = { 15, 650, 20, 48, 18, 4, 78 },
        TrimFlame_E_Eternal_Swallow_9 = { 15, 700, 20, 48, 18, 4, 78 },
        TrimFlame_E_Eternal_Tattered_1 = { 15, 448, 113, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Tattered_10 = { 15, 498, 113, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Tattered_11 = { 15, 548, 113, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Tattered_12 = { 15, 598, 113, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Tattered_2 = { 15, 648, 113, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Tattered_3 = { 15, 698, 113, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Tattered_4 = { 15, 748, 113, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Tattered_5 = { 15, 798, 113, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Tattered_6 = { 15, 848, 113, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Tattered_7 = { 15, 898, 113, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Tattered_8 = { 15, 948, 113, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Tattered_9 = { 15, 0, 129, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Triple_1 = { 15, 50, 129, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Triple_10 = { 15, 100, 129, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Triple_11 = { 15, 150, 129, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Triple_12 = { 15, 200, 129, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Triple_2 = { 15, 250, 129, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Triple_3 = { 15, 300, 129, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Triple_4 = { 15, 350, 129, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Triple_5 = { 15, 400, 129, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Triple_6 = { 15, 450, 129, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Triple_7 = { 15, 500, 129, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Triple_8 = { 15, 550, 129, 48, 14, 4, 83 },
        TrimFlame_E_Eternal_Triple_9 = { 15, 600, 129, 48, 14, 4, 83 },
        TrimFlame_LH_Eclipse_Fringe_1 = { 15, 922, 145, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Fringe_10 = { 15, 0, 160, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Fringe_11 = { 15, 86, 160, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Fringe_12 = { 15, 172, 160, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Fringe_2 = { 15, 258, 160, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Fringe_3 = { 15, 344, 160, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Fringe_4 = { 15, 430, 160, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Fringe_5 = { 15, 516, 160, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Fringe_6 = { 15, 602, 160, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Fringe_7 = { 15, 688, 160, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Fringe_8 = { 15, 774, 160, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Fringe_9 = { 15, 860, 160, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Pelt_1 = { 15, 0, 169, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Pelt_10 = { 15, 86, 169, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Pelt_11 = { 15, 172, 169, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Pelt_12 = { 15, 258, 169, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Pelt_2 = { 15, 344, 169, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Pelt_3 = { 15, 430, 169, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Pelt_4 = { 15, 516, 169, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Pelt_5 = { 15, 602, 169, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Pelt_6 = { 15, 688, 169, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Pelt_7 = { 15, 774, 169, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Pelt_8 = { 15, 860, 169, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Pelt_9 = { 15, 0, 178, 84, 7, 0, 150 },
        TrimFlame_LH_Eclipse_Point_1 = { 14, 100, 526, 84, 27, 0, 140 },
        TrimFlame_LH_Eclipse_Point_10 = { 14, 186, 526, 84, 27, 0, 140 },
        TrimFlame_LH_Eclipse_Point_11 = { 14, 272, 526, 84, 27, 0, 140 },
        TrimFlame_LH_Eclipse_Point_12 = { 14, 358, 526, 84, 27, 0, 140 },
        TrimFlame_LH_Eclipse_Point_2 = { 14, 444, 526, 84, 27, 0, 140 },
        TrimFlame_LH_Eclipse_Point_3 = { 14, 530, 526, 84, 27, 0, 140 },
        TrimFlame_LH_Eclipse_Point_4 = { 14, 616, 526, 84, 27, 0, 140 },
        TrimFlame_LH_Eclipse_Point_5 = { 14, 702, 526, 84, 27, 0, 140 },
        TrimFlame_LH_Eclipse_Point_6 = { 14, 788, 526, 84, 27, 0, 140 },
        TrimFlame_LH_Eclipse_Point_7 = { 14, 874, 526, 84, 27, 0, 140 },
        TrimFlame_LH_Eclipse_Point_8 = { 14, 0, 576, 84, 27, 0, 140 },
        TrimFlame_LH_Eclipse_Point_9 = { 14, 86, 576, 84, 27, 0, 140 },
        TrimFlame_LH_Eclipse_Swallow_1 = { 14, 621, 692, 84, 24, 0, 143 },
        TrimFlame_LH_Eclipse_Swallow_10 = { 14, 707, 692, 84, 24, 0, 143 },
        TrimFlame_LH_Eclipse_Swallow_11 = { 14, 793, 692, 84, 24, 0, 143 },
        TrimFlame_LH_Eclipse_Swallow_12 = { 14, 879, 692, 84, 24, 0, 143 },
        TrimFlame_LH_Eclipse_Swallow_2 = { 14, 0, 720, 84, 24, 0, 143 },
        TrimFlame_LH_Eclipse_Swallow_3 = { 14, 86, 720, 84, 24, 0, 143 },
        TrimFlame_LH_Eclipse_Swallow_4 = { 14, 172, 720, 84, 24, 0, 143 },
        TrimFlame_LH_Eclipse_Swallow_5 = { 14, 258, 720, 84, 24, 0, 143 },
        TrimFlame_LH_Eclipse_Swallow_6 = { 14, 344, 720, 84, 24, 0, 143 },
        TrimFlame_LH_Eclipse_Swallow_7 = { 14, 430, 720, 84, 24, 0, 143 },
        TrimFlame_LH_Eclipse_Swallow_8 = { 14, 516, 720, 84, 24, 0, 143 },
        TrimFlame_LH_Eclipse_Swallow_9 = { 14, 602, 720, 84, 24, 0, 143 },
        TrimFlame_LH_Eclipse_Tattered_1 = { 14, 0, 821, 84, 20, 0, 147 },
        TrimFlame_LH_Eclipse_Tattered_10 = { 14, 86, 821, 84, 20, 0, 147 },
        TrimFlame_LH_Eclipse_Tattered_11 = { 14, 172, 821, 84, 20, 0, 147 },
        TrimFlame_LH_Eclipse_Tattered_12 = { 14, 258, 821, 84, 20, 0, 147 },
        TrimFlame_LH_Eclipse_Tattered_2 = { 14, 344, 821, 84, 20, 0, 147 },
        TrimFlame_LH_Eclipse_Tattered_3 = { 14, 430, 821, 84, 20, 0, 147 },
        TrimFlame_LH_Eclipse_Tattered_4 = { 14, 516, 821, 84, 20, 0, 147 },
        TrimFlame_LH_Eclipse_Tattered_5 = { 14, 602, 821, 84, 20, 0, 147 },
        TrimFlame_LH_Eclipse_Tattered_6 = { 14, 688, 821, 84, 20, 0, 147 },
        TrimFlame_LH_Eclipse_Tattered_7 = { 14, 774, 821, 84, 20, 0, 147 },
        TrimFlame_LH_Eclipse_Tattered_8 = { 14, 860, 821, 84, 20, 0, 147 },
        TrimFlame_LH_Eclipse_Tattered_9 = { 14, 0, 843, 84, 20, 0, 147 },
        TrimFlame_LH_Eclipse_Triple_1 = { 14, 616, 909, 84, 19, 0, 147 },
        TrimFlame_LH_Eclipse_Triple_10 = { 14, 702, 909, 84, 19, 0, 147 },
        TrimFlame_LH_Eclipse_Triple_11 = { 14, 788, 909, 84, 19, 0, 147 },
        TrimFlame_LH_Eclipse_Triple_12 = { 14, 874, 909, 84, 19, 0, 147 },
        TrimFlame_LH_Eclipse_Triple_2 = { 14, 0, 931, 84, 19, 0, 147 },
        TrimFlame_LH_Eclipse_Triple_3 = { 14, 86, 931, 84, 19, 0, 147 },
        TrimFlame_LH_Eclipse_Triple_4 = { 14, 172, 931, 84, 19, 0, 147 },
        TrimFlame_LH_Eclipse_Triple_5 = { 14, 258, 931, 84, 19, 0, 147 },
        TrimFlame_LH_Eclipse_Triple_6 = { 14, 344, 931, 84, 19, 0, 147 },
        TrimFlame_LH_Eclipse_Triple_7 = { 14, 430, 931, 84, 19, 0, 147 },
        TrimFlame_LH_Eclipse_Triple_8 = { 14, 516, 931, 84, 19, 0, 147 },
        TrimFlame_LH_Eclipse_Triple_9 = { 14, 602, 931, 84, 19, 0, 147 },
        TrimFlame_LH_Eternal_Fringe_1 = { 15, 86, 178, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Fringe_10 = { 15, 172, 178, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Fringe_11 = { 15, 258, 178, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Fringe_12 = { 15, 344, 178, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Fringe_2 = { 15, 430, 178, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Fringe_3 = { 15, 516, 178, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Fringe_4 = { 15, 602, 178, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Fringe_5 = { 15, 688, 178, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Fringe_6 = { 15, 774, 178, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Fringe_7 = { 15, 860, 178, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Fringe_8 = { 15, 0, 187, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Fringe_9 = { 15, 86, 187, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Pelt_1 = { 15, 172, 187, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Pelt_10 = { 15, 258, 187, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Pelt_11 = { 15, 344, 187, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Pelt_12 = { 15, 430, 187, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Pelt_2 = { 15, 516, 187, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Pelt_3 = { 15, 602, 187, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Pelt_4 = { 15, 688, 187, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Pelt_5 = { 15, 774, 187, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Pelt_6 = { 15, 860, 187, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Pelt_7 = { 15, 0, 196, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Pelt_8 = { 15, 86, 196, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Pelt_9 = { 15, 172, 196, 84, 7, 0, 150 },
        TrimFlame_LH_Eternal_Point_1 = { 14, 172, 576, 84, 27, 0, 140 },
        TrimFlame_LH_Eternal_Point_10 = { 14, 258, 576, 84, 27, 0, 140 },
        TrimFlame_LH_Eternal_Point_11 = { 14, 344, 576, 84, 27, 0, 140 },
        TrimFlame_LH_Eternal_Point_12 = { 14, 430, 576, 84, 27, 0, 140 },
        TrimFlame_LH_Eternal_Point_2 = { 14, 516, 576, 84, 27, 0, 140 },
        TrimFlame_LH_Eternal_Point_3 = { 14, 602, 576, 84, 27, 0, 140 },
        TrimFlame_LH_Eternal_Point_4 = { 14, 688, 576, 84, 27, 0, 140 },
        TrimFlame_LH_Eternal_Point_5 = { 14, 774, 576, 84, 27, 0, 140 },
        TrimFlame_LH_Eternal_Point_6 = { 14, 860, 576, 84, 27, 0, 140 },
        TrimFlame_LH_Eternal_Point_7 = { 14, 0, 605, 84, 27, 0, 140 },
        TrimFlame_LH_Eternal_Point_8 = { 14, 86, 605, 84, 27, 0, 140 },
        TrimFlame_LH_Eternal_Point_9 = { 14, 172, 605, 84, 27, 0, 140 },
        TrimFlame_LH_Eternal_Swallow_1 = { 14, 86, 843, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Swallow_10 = { 14, 172, 843, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Swallow_11 = { 14, 258, 843, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Swallow_12 = { 14, 344, 843, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Swallow_2 = { 14, 430, 843, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Swallow_3 = { 14, 516, 843, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Swallow_4 = { 14, 602, 843, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Swallow_5 = { 14, 688, 843, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Swallow_6 = { 14, 774, 843, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Swallow_7 = { 14, 860, 843, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Swallow_8 = { 14, 0, 865, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Swallow_9 = { 14, 86, 865, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Tattered_1 = { 14, 172, 865, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Tattered_10 = { 14, 258, 865, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Tattered_11 = { 14, 344, 865, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Tattered_12 = { 14, 430, 865, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Tattered_2 = { 14, 516, 865, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Tattered_3 = { 14, 602, 865, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Tattered_4 = { 14, 688, 865, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Tattered_5 = { 14, 774, 865, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Tattered_6 = { 14, 860, 865, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Tattered_7 = { 14, 0, 887, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Tattered_8 = { 14, 86, 887, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Tattered_9 = { 14, 172, 887, 84, 20, 0, 147 },
        TrimFlame_LH_Eternal_Triple_1 = { 14, 688, 931, 84, 19, 0, 147 },
        TrimFlame_LH_Eternal_Triple_10 = { 14, 774, 931, 84, 19, 0, 147 },
        TrimFlame_LH_Eternal_Triple_11 = { 14, 860, 931, 84, 19, 0, 147 },
        TrimFlame_LH_Eternal_Triple_12 = { 14, 0, 952, 84, 19, 0, 147 },
        TrimFlame_LH_Eternal_Triple_2 = { 14, 86, 952, 84, 19, 0, 147 },
        TrimFlame_LH_Eternal_Triple_3 = { 14, 172, 952, 84, 19, 0, 147 },
        TrimFlame_LH_Eternal_Triple_4 = { 14, 258, 952, 84, 19, 0, 147 },
        TrimFlame_LH_Eternal_Triple_5 = { 14, 344, 952, 84, 19, 0, 147 },
        TrimFlame_LH_Eternal_Triple_6 = { 14, 430, 952, 84, 19, 0, 147 },
        TrimFlame_LH_Eternal_Triple_7 = { 14, 516, 952, 84, 19, 0, 147 },
        TrimFlame_LH_Eternal_Triple_8 = { 14, 602, 952, 84, 19, 0, 147 },
        TrimFlame_LH_Eternal_Triple_9 = { 14, 688, 952, 84, 19, 0, 147 },
        TrimFlame_L_Eclipse_Fringe_1 = { 15, 258, 196, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Fringe_10 = { 15, 344, 196, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Fringe_11 = { 15, 430, 196, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Fringe_12 = { 15, 516, 196, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Fringe_2 = { 15, 602, 196, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Fringe_3 = { 15, 688, 196, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Fringe_4 = { 15, 774, 196, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Fringe_5 = { 15, 860, 196, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Fringe_6 = { 15, 0, 205, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Fringe_7 = { 15, 86, 205, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Fringe_8 = { 15, 172, 205, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Fringe_9 = { 15, 258, 205, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Pelt_1 = { 15, 344, 205, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Pelt_10 = { 15, 430, 205, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Pelt_11 = { 15, 516, 205, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Pelt_12 = { 15, 602, 205, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Pelt_2 = { 15, 688, 205, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Pelt_3 = { 15, 774, 205, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Pelt_4 = { 15, 860, 205, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Pelt_5 = { 15, 0, 214, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Pelt_6 = { 15, 86, 214, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Pelt_7 = { 15, 172, 214, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Pelt_8 = { 15, 258, 214, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Pelt_9 = { 15, 344, 214, 84, 7, 0, 128 },
        TrimFlame_L_Eclipse_Point_1 = { 14, 258, 605, 84, 27, 0, 118 },
        TrimFlame_L_Eclipse_Point_10 = { 14, 344, 605, 84, 27, 0, 118 },
        TrimFlame_L_Eclipse_Point_11 = { 14, 430, 605, 84, 27, 0, 118 },
        TrimFlame_L_Eclipse_Point_12 = { 14, 516, 605, 84, 27, 0, 118 },
        TrimFlame_L_Eclipse_Point_2 = { 14, 602, 605, 84, 27, 0, 118 },
        TrimFlame_L_Eclipse_Point_3 = { 14, 688, 605, 84, 27, 0, 118 },
        TrimFlame_L_Eclipse_Point_4 = { 14, 774, 605, 84, 27, 0, 118 },
        TrimFlame_L_Eclipse_Point_5 = { 14, 860, 605, 84, 27, 0, 118 },
        TrimFlame_L_Eclipse_Point_6 = { 14, 0, 634, 84, 27, 0, 118 },
        TrimFlame_L_Eclipse_Point_7 = { 14, 86, 634, 84, 27, 0, 118 },
        TrimFlame_L_Eclipse_Point_8 = { 14, 172, 634, 84, 27, 0, 118 },
        TrimFlame_L_Eclipse_Point_9 = { 14, 258, 634, 84, 27, 0, 118 },
        TrimFlame_L_Eclipse_Swallow_1 = { 14, 688, 720, 84, 24, 0, 121 },
        TrimFlame_L_Eclipse_Swallow_10 = { 14, 774, 720, 84, 24, 0, 121 },
        TrimFlame_L_Eclipse_Swallow_11 = { 14, 860, 720, 84, 24, 0, 121 },
        TrimFlame_L_Eclipse_Swallow_12 = { 14, 0, 746, 84, 24, 0, 121 },
        TrimFlame_L_Eclipse_Swallow_2 = { 14, 86, 746, 84, 24, 0, 121 },
        TrimFlame_L_Eclipse_Swallow_3 = { 14, 172, 746, 84, 24, 0, 121 },
        TrimFlame_L_Eclipse_Swallow_4 = { 14, 258, 746, 84, 24, 0, 121 },
        TrimFlame_L_Eclipse_Swallow_5 = { 14, 344, 746, 84, 24, 0, 121 },
        TrimFlame_L_Eclipse_Swallow_6 = { 14, 430, 746, 84, 24, 0, 121 },
        TrimFlame_L_Eclipse_Swallow_7 = { 14, 516, 746, 84, 24, 0, 121 },
        TrimFlame_L_Eclipse_Swallow_8 = { 14, 602, 746, 84, 24, 0, 121 },
        TrimFlame_L_Eclipse_Swallow_9 = { 14, 688, 746, 84, 24, 0, 121 },
        TrimFlame_L_Eclipse_Tattered_1 = { 14, 860, 772, 84, 22, 0, 123 },
        TrimFlame_L_Eclipse_Tattered_10 = { 14, 0, 797, 84, 22, 0, 123 },
        TrimFlame_L_Eclipse_Tattered_11 = { 14, 86, 797, 84, 22, 0, 123 },
        TrimFlame_L_Eclipse_Tattered_12 = { 14, 172, 797, 84, 22, 0, 123 },
        TrimFlame_L_Eclipse_Tattered_2 = { 14, 258, 797, 84, 22, 0, 123 },
        TrimFlame_L_Eclipse_Tattered_3 = { 14, 344, 797, 84, 22, 0, 123 },
        TrimFlame_L_Eclipse_Tattered_4 = { 14, 430, 797, 84, 22, 0, 123 },
        TrimFlame_L_Eclipse_Tattered_5 = { 14, 516, 797, 84, 22, 0, 123 },
        TrimFlame_L_Eclipse_Tattered_6 = { 14, 602, 797, 84, 22, 0, 123 },
        TrimFlame_L_Eclipse_Tattered_7 = { 14, 688, 797, 84, 22, 0, 123 },
        TrimFlame_L_Eclipse_Tattered_8 = { 14, 774, 797, 84, 22, 0, 123 },
        TrimFlame_L_Eclipse_Tattered_9 = { 14, 860, 797, 84, 22, 0, 123 },
        TrimFlame_L_Eclipse_Triple_1 = { 14, 774, 952, 84, 19, 0, 125 },
        TrimFlame_L_Eclipse_Triple_10 = { 14, 860, 952, 84, 19, 0, 125 },
        TrimFlame_L_Eclipse_Triple_11 = { 14, 0, 973, 84, 19, 0, 125 },
        TrimFlame_L_Eclipse_Triple_12 = { 14, 86, 973, 84, 19, 0, 125 },
        TrimFlame_L_Eclipse_Triple_2 = { 14, 172, 973, 84, 19, 0, 125 },
        TrimFlame_L_Eclipse_Triple_3 = { 14, 258, 973, 84, 19, 0, 125 },
        TrimFlame_L_Eclipse_Triple_4 = { 14, 344, 973, 84, 19, 0, 125 },
        TrimFlame_L_Eclipse_Triple_5 = { 14, 430, 973, 84, 19, 0, 125 },
        TrimFlame_L_Eclipse_Triple_6 = { 14, 516, 973, 84, 19, 0, 125 },
        TrimFlame_L_Eclipse_Triple_7 = { 14, 602, 973, 84, 19, 0, 125 },
        TrimFlame_L_Eclipse_Triple_8 = { 14, 688, 973, 84, 19, 0, 125 },
        TrimFlame_L_Eclipse_Triple_9 = { 14, 774, 973, 84, 19, 0, 125 },
        TrimFlame_L_Eternal_Fringe_1 = { 15, 430, 214, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Fringe_10 = { 15, 516, 214, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Fringe_11 = { 15, 602, 214, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Fringe_12 = { 15, 688, 214, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Fringe_2 = { 15, 774, 214, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Fringe_3 = { 15, 860, 214, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Fringe_4 = { 15, 0, 223, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Fringe_5 = { 15, 86, 223, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Fringe_6 = { 15, 172, 223, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Fringe_7 = { 15, 258, 223, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Fringe_8 = { 15, 344, 223, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Fringe_9 = { 15, 430, 223, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Pelt_1 = { 15, 516, 223, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Pelt_10 = { 15, 602, 223, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Pelt_11 = { 15, 688, 223, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Pelt_12 = { 15, 774, 223, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Pelt_2 = { 15, 860, 223, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Pelt_3 = { 15, 0, 232, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Pelt_4 = { 15, 86, 232, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Pelt_5 = { 15, 172, 232, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Pelt_6 = { 15, 258, 232, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Pelt_7 = { 15, 344, 232, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Pelt_8 = { 15, 430, 232, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Pelt_9 = { 15, 516, 232, 84, 7, 0, 128 },
        TrimFlame_L_Eternal_Point_1 = { 14, 344, 634, 84, 27, 0, 118 },
        TrimFlame_L_Eternal_Point_10 = { 14, 430, 634, 84, 27, 0, 118 },
        TrimFlame_L_Eternal_Point_11 = { 14, 516, 634, 84, 27, 0, 118 },
        TrimFlame_L_Eternal_Point_12 = { 14, 602, 634, 84, 27, 0, 118 },
        TrimFlame_L_Eternal_Point_2 = { 14, 688, 634, 84, 27, 0, 118 },
        TrimFlame_L_Eternal_Point_3 = { 14, 774, 634, 84, 27, 0, 118 },
        TrimFlame_L_Eternal_Point_4 = { 14, 860, 634, 84, 27, 0, 118 },
        TrimFlame_L_Eternal_Point_5 = { 14, 0, 663, 84, 27, 0, 118 },
        TrimFlame_L_Eternal_Point_6 = { 14, 86, 663, 84, 27, 0, 118 },
        TrimFlame_L_Eternal_Point_7 = { 14, 172, 663, 84, 27, 0, 118 },
        TrimFlame_L_Eternal_Point_8 = { 14, 258, 663, 84, 27, 0, 118 },
        TrimFlame_L_Eternal_Point_9 = { 14, 344, 663, 84, 27, 0, 118 },
        TrimFlame_L_Eternal_Swallow_1 = { 14, 774, 746, 84, 23, 0, 122 },
        TrimFlame_L_Eternal_Swallow_10 = { 14, 860, 746, 84, 23, 0, 122 },
        TrimFlame_L_Eternal_Swallow_11 = { 14, 0, 772, 84, 23, 0, 122 },
        TrimFlame_L_Eternal_Swallow_12 = { 14, 86, 772, 84, 23, 0, 122 },
        TrimFlame_L_Eternal_Swallow_2 = { 14, 172, 772, 84, 23, 0, 122 },
        TrimFlame_L_Eternal_Swallow_3 = { 14, 258, 772, 84, 23, 0, 122 },
        TrimFlame_L_Eternal_Swallow_4 = { 14, 344, 772, 84, 23, 0, 122 },
        TrimFlame_L_Eternal_Swallow_5 = { 14, 430, 772, 84, 23, 0, 122 },
        TrimFlame_L_Eternal_Swallow_6 = { 14, 516, 772, 84, 23, 0, 122 },
        TrimFlame_L_Eternal_Swallow_7 = { 14, 602, 772, 84, 23, 0, 122 },
        TrimFlame_L_Eternal_Swallow_8 = { 14, 688, 772, 84, 23, 0, 122 },
        TrimFlame_L_Eternal_Swallow_9 = { 14, 774, 772, 84, 23, 0, 122 },
        TrimFlame_L_Eternal_Tattered_1 = { 14, 430, 663, 84, 26, 0, 119 },
        TrimFlame_L_Eternal_Tattered_10 = { 14, 516, 663, 84, 26, 0, 119 },
        TrimFlame_L_Eternal_Tattered_11 = { 14, 602, 663, 84, 26, 0, 119 },
        TrimFlame_L_Eternal_Tattered_12 = { 14, 688, 663, 84, 26, 0, 119 },
        TrimFlame_L_Eternal_Tattered_2 = { 14, 774, 663, 84, 26, 0, 119 },
        TrimFlame_L_Eternal_Tattered_3 = { 14, 860, 663, 84, 26, 0, 119 },
        TrimFlame_L_Eternal_Tattered_4 = { 14, 0, 692, 84, 26, 0, 119 },
        TrimFlame_L_Eternal_Tattered_5 = { 14, 86, 692, 84, 26, 0, 119 },
        TrimFlame_L_Eternal_Tattered_6 = { 14, 172, 692, 84, 26, 0, 119 },
        TrimFlame_L_Eternal_Tattered_7 = { 14, 258, 692, 84, 26, 0, 119 },
        TrimFlame_L_Eternal_Tattered_8 = { 14, 344, 692, 84, 26, 0, 119 },
        TrimFlame_L_Eternal_Tattered_9 = { 14, 430, 692, 84, 26, 0, 119 },
        TrimFlame_L_Eternal_Triple_1 = { 14, 860, 973, 84, 19, 0, 125 },
        TrimFlame_L_Eternal_Triple_10 = { 14, 0, 994, 84, 19, 0, 125 },
        TrimFlame_L_Eternal_Triple_11 = { 14, 86, 994, 84, 19, 0, 125 },
        TrimFlame_L_Eternal_Triple_12 = { 14, 172, 994, 84, 19, 0, 125 },
        TrimFlame_L_Eternal_Triple_2 = { 14, 258, 994, 84, 19, 0, 125 },
        TrimFlame_L_Eternal_Triple_3 = { 14, 344, 994, 84, 19, 0, 125 },
        TrimFlame_L_Eternal_Triple_4 = { 14, 430, 994, 84, 19, 0, 125 },
        TrimFlame_L_Eternal_Triple_5 = { 14, 516, 994, 84, 19, 0, 125 },
        TrimFlame_L_Eternal_Triple_6 = { 14, 602, 994, 84, 19, 0, 125 },
        TrimFlame_L_Eternal_Triple_7 = { 14, 688, 994, 84, 19, 0, 125 },
        TrimFlame_L_Eternal_Triple_8 = { 14, 774, 994, 84, 19, 0, 125 },
        TrimFlame_L_Eternal_Triple_9 = { 14, 860, 994, 84, 19, 0, 125 },
        TrimFlame_T_Eclipse_Fringe_1 = { 15, 602, 232, 54, 7, 3, 105 },
        TrimFlame_T_Eclipse_Fringe_10 = { 15, 658, 232, 54, 7, 3, 105 },
        TrimFlame_T_Eclipse_Fringe_11 = { 15, 714, 232, 54, 7, 3, 105 },
        TrimFlame_T_Eclipse_Fringe_12 = { 15, 770, 232, 54, 7, 3, 105 },
        TrimFlame_T_Eclipse_Fringe_2 = { 15, 826, 232, 54, 7, 3, 105 },
        TrimFlame_T_Eclipse_Fringe_3 = { 15, 882, 232, 54, 7, 3, 105 },
        TrimFlame_T_Eclipse_Fringe_4 = { 15, 938, 232, 54, 7, 3, 105 },
        TrimFlame_T_Eclipse_Fringe_5 = { 15, 0, 241, 54, 7, 3, 105 },
        TrimFlame_T_Eclipse_Fringe_6 = { 15, 56, 241, 54, 7, 3, 105 },
        TrimFlame_T_Eclipse_Fringe_7 = { 15, 112, 241, 54, 7, 3, 105 },
        TrimFlame_T_Eclipse_Fringe_8 = { 15, 168, 241, 54, 7, 3, 105 },
        TrimFlame_T_Eclipse_Fringe_9 = { 15, 224, 241, 54, 7, 3, 105 },
        TrimFlame_T_Eclipse_Pelt_1 = { 15, 280, 241, 54, 7, 3, 103 },
        TrimFlame_T_Eclipse_Pelt_10 = { 15, 336, 241, 54, 7, 3, 103 },
        TrimFlame_T_Eclipse_Pelt_11 = { 15, 392, 241, 54, 7, 3, 103 },
        TrimFlame_T_Eclipse_Pelt_12 = { 15, 448, 241, 54, 7, 3, 103 },
        TrimFlame_T_Eclipse_Pelt_2 = { 15, 504, 241, 54, 7, 3, 103 },
        TrimFlame_T_Eclipse_Pelt_3 = { 15, 560, 241, 54, 7, 3, 103 },
        TrimFlame_T_Eclipse_Pelt_4 = { 15, 616, 241, 54, 7, 3, 103 },
        TrimFlame_T_Eclipse_Pelt_5 = { 15, 672, 241, 54, 7, 3, 103 },
        TrimFlame_T_Eclipse_Pelt_6 = { 15, 728, 241, 54, 7, 3, 103 },
        TrimFlame_T_Eclipse_Pelt_7 = { 15, 784, 241, 54, 7, 3, 103 },
        TrimFlame_T_Eclipse_Pelt_8 = { 15, 840, 241, 54, 7, 3, 103 },
        TrimFlame_T_Eclipse_Pelt_9 = { 15, 896, 241, 54, 7, 3, 103 },
        TrimFlame_T_Eclipse_Point_1 = { 14, 258, 887, 54, 20, 3, 102 },
        TrimFlame_T_Eclipse_Point_10 = { 14, 314, 887, 54, 20, 3, 102 },
        TrimFlame_T_Eclipse_Point_11 = { 14, 370, 887, 54, 20, 3, 102 },
        TrimFlame_T_Eclipse_Point_12 = { 14, 426, 887, 54, 20, 3, 102 },
        TrimFlame_T_Eclipse_Point_2 = { 14, 482, 887, 54, 20, 3, 102 },
        TrimFlame_T_Eclipse_Point_3 = { 14, 538, 887, 54, 20, 3, 102 },
        TrimFlame_T_Eclipse_Point_4 = { 14, 594, 887, 54, 20, 3, 102 },
        TrimFlame_T_Eclipse_Point_5 = { 14, 650, 887, 54, 20, 3, 102 },
        TrimFlame_T_Eclipse_Point_6 = { 14, 706, 887, 54, 20, 3, 102 },
        TrimFlame_T_Eclipse_Point_7 = { 14, 762, 887, 54, 20, 3, 102 },
        TrimFlame_T_Eclipse_Point_8 = { 14, 818, 887, 54, 20, 3, 102 },
        TrimFlame_T_Eclipse_Point_9 = { 14, 874, 887, 54, 20, 3, 102 },
        TrimFlame_T_Eclipse_Swallow_1 = { 15, 750, 20, 54, 17, 3, 104 },
        TrimFlame_T_Eclipse_Swallow_10 = { 15, 806, 20, 54, 17, 3, 104 },
        TrimFlame_T_Eclipse_Swallow_11 = { 15, 862, 20, 54, 17, 3, 104 },
        TrimFlame_T_Eclipse_Swallow_12 = { 15, 918, 20, 54, 17, 3, 104 },
        TrimFlame_T_Eclipse_Swallow_2 = { 15, 0, 40, 54, 17, 3, 104 },
        TrimFlame_T_Eclipse_Swallow_3 = { 15, 56, 40, 54, 17, 3, 104 },
        TrimFlame_T_Eclipse_Swallow_4 = { 15, 112, 40, 54, 17, 3, 104 },
        TrimFlame_T_Eclipse_Swallow_5 = { 15, 168, 40, 54, 17, 3, 104 },
        TrimFlame_T_Eclipse_Swallow_6 = { 15, 224, 40, 54, 17, 3, 104 },
        TrimFlame_T_Eclipse_Swallow_7 = { 15, 280, 40, 54, 17, 3, 104 },
        TrimFlame_T_Eclipse_Swallow_8 = { 15, 336, 40, 54, 17, 3, 104 },
        TrimFlame_T_Eclipse_Swallow_9 = { 15, 392, 40, 54, 17, 3, 104 },
        TrimFlame_T_Eclipse_Tattered_1 = { 15, 250, 145, 54, 12, 3, 110 },
        TrimFlame_T_Eclipse_Tattered_10 = { 15, 306, 145, 54, 12, 3, 110 },
        TrimFlame_T_Eclipse_Tattered_11 = { 15, 362, 145, 54, 12, 3, 110 },
        TrimFlame_T_Eclipse_Tattered_12 = { 15, 418, 145, 54, 12, 3, 110 },
        TrimFlame_T_Eclipse_Tattered_2 = { 15, 474, 145, 54, 12, 3, 110 },
        TrimFlame_T_Eclipse_Tattered_3 = { 15, 530, 145, 54, 12, 3, 110 },
        TrimFlame_T_Eclipse_Tattered_4 = { 15, 586, 145, 54, 12, 3, 110 },
        TrimFlame_T_Eclipse_Tattered_5 = { 15, 642, 145, 54, 12, 3, 110 },
        TrimFlame_T_Eclipse_Tattered_6 = { 15, 698, 145, 54, 12, 3, 110 },
        TrimFlame_T_Eclipse_Tattered_7 = { 15, 754, 145, 54, 12, 3, 110 },
        TrimFlame_T_Eclipse_Tattered_8 = { 15, 810, 145, 54, 12, 3, 110 },
        TrimFlame_T_Eclipse_Tattered_9 = { 15, 866, 145, 54, 12, 3, 110 },
        TrimFlame_T_Eclipse_Triple_1 = { 15, 444, 78, 54, 15, 3, 106 },
        TrimFlame_T_Eclipse_Triple_10 = { 15, 500, 78, 54, 15, 3, 106 },
        TrimFlame_T_Eclipse_Triple_11 = { 15, 556, 78, 54, 15, 3, 106 },
        TrimFlame_T_Eclipse_Triple_12 = { 15, 612, 78, 54, 15, 3, 106 },
        TrimFlame_T_Eclipse_Triple_2 = { 15, 668, 78, 54, 15, 3, 106 },
        TrimFlame_T_Eclipse_Triple_3 = { 15, 724, 78, 54, 15, 3, 106 },
        TrimFlame_T_Eclipse_Triple_4 = { 15, 780, 78, 54, 15, 3, 106 },
        TrimFlame_T_Eclipse_Triple_5 = { 15, 836, 78, 54, 15, 3, 106 },
        TrimFlame_T_Eclipse_Triple_6 = { 15, 892, 78, 54, 15, 3, 106 },
        TrimFlame_T_Eclipse_Triple_7 = { 15, 948, 78, 54, 15, 3, 106 },
        TrimFlame_T_Eclipse_Triple_8 = { 15, 0, 96, 54, 15, 3, 106 },
        TrimFlame_T_Eclipse_Triple_9 = { 15, 56, 96, 54, 15, 3, 106 },
        TrimFlame_T_Eternal_Fringe_1 = { 15, 952, 241, 54, 7, 3, 105 },
        TrimFlame_T_Eternal_Fringe_10 = { 15, 0, 250, 54, 7, 3, 105 },
        TrimFlame_T_Eternal_Fringe_11 = { 15, 56, 250, 54, 7, 3, 105 },
        TrimFlame_T_Eternal_Fringe_12 = { 15, 112, 250, 54, 7, 3, 105 },
        TrimFlame_T_Eternal_Fringe_2 = { 15, 168, 250, 54, 7, 3, 105 },
        TrimFlame_T_Eternal_Fringe_3 = { 15, 224, 250, 54, 7, 3, 105 },
        TrimFlame_T_Eternal_Fringe_4 = { 15, 280, 250, 54, 7, 3, 105 },
        TrimFlame_T_Eternal_Fringe_5 = { 15, 336, 250, 54, 7, 3, 105 },
        TrimFlame_T_Eternal_Fringe_6 = { 15, 392, 250, 54, 7, 3, 105 },
        TrimFlame_T_Eternal_Fringe_7 = { 15, 448, 250, 54, 7, 3, 105 },
        TrimFlame_T_Eternal_Fringe_8 = { 15, 504, 250, 54, 7, 3, 105 },
        TrimFlame_T_Eternal_Fringe_9 = { 15, 560, 250, 54, 7, 3, 105 },
        TrimFlame_T_Eternal_Pelt_1 = { 15, 616, 250, 54, 7, 3, 103 },
        TrimFlame_T_Eternal_Pelt_10 = { 15, 672, 250, 54, 7, 3, 103 },
        TrimFlame_T_Eternal_Pelt_11 = { 15, 728, 250, 54, 7, 3, 103 },
        TrimFlame_T_Eternal_Pelt_12 = { 15, 784, 250, 54, 7, 3, 103 },
        TrimFlame_T_Eternal_Pelt_2 = { 15, 840, 250, 54, 7, 3, 103 },
        TrimFlame_T_Eternal_Pelt_3 = { 15, 896, 250, 54, 7, 3, 103 },
        TrimFlame_T_Eternal_Pelt_4 = { 15, 952, 250, 54, 7, 3, 103 },
        TrimFlame_T_Eternal_Pelt_5 = { 15, 0, 259, 54, 7, 3, 103 },
        TrimFlame_T_Eternal_Pelt_6 = { 15, 56, 259, 54, 7, 3, 103 },
        TrimFlame_T_Eternal_Pelt_7 = { 15, 112, 259, 54, 7, 3, 103 },
        TrimFlame_T_Eternal_Pelt_8 = { 15, 168, 259, 54, 7, 3, 103 },
        TrimFlame_T_Eternal_Pelt_9 = { 15, 224, 259, 54, 7, 3, 103 },
        TrimFlame_T_Eternal_Point_1 = { 14, 930, 887, 54, 20, 3, 102 },
        TrimFlame_T_Eternal_Point_10 = { 14, 0, 909, 54, 20, 3, 102 },
        TrimFlame_T_Eternal_Point_11 = { 14, 56, 909, 54, 20, 3, 102 },
        TrimFlame_T_Eternal_Point_12 = { 14, 112, 909, 54, 20, 3, 102 },
        TrimFlame_T_Eternal_Point_2 = { 14, 168, 909, 54, 20, 3, 102 },
        TrimFlame_T_Eternal_Point_3 = { 14, 224, 909, 54, 20, 3, 102 },
        TrimFlame_T_Eternal_Point_4 = { 14, 280, 909, 54, 20, 3, 102 },
        TrimFlame_T_Eternal_Point_5 = { 14, 336, 909, 54, 20, 3, 102 },
        TrimFlame_T_Eternal_Point_6 = { 14, 392, 909, 54, 20, 3, 102 },
        TrimFlame_T_Eternal_Point_7 = { 14, 448, 909, 54, 20, 3, 102 },
        TrimFlame_T_Eternal_Point_8 = { 14, 504, 909, 54, 20, 3, 102 },
        TrimFlame_T_Eternal_Point_9 = { 14, 560, 909, 54, 20, 3, 102 },
        TrimFlame_T_Eternal_Swallow_1 = { 15, 448, 40, 54, 17, 3, 104 },
        TrimFlame_T_Eternal_Swallow_10 = { 15, 504, 40, 54, 17, 3, 104 },
        TrimFlame_T_Eternal_Swallow_11 = { 15, 560, 40, 54, 17, 3, 104 },
        TrimFlame_T_Eternal_Swallow_12 = { 15, 616, 40, 54, 17, 3, 104 },
        TrimFlame_T_Eternal_Swallow_2 = { 15, 672, 40, 54, 17, 3, 104 },
        TrimFlame_T_Eternal_Swallow_3 = { 15, 728, 40, 54, 17, 3, 104 },
        TrimFlame_T_Eternal_Swallow_4 = { 15, 784, 40, 54, 17, 3, 104 },
        TrimFlame_T_Eternal_Swallow_5 = { 15, 840, 40, 54, 17, 3, 104 },
        TrimFlame_T_Eternal_Swallow_6 = { 15, 896, 40, 54, 17, 3, 104 },
        TrimFlame_T_Eternal_Swallow_7 = { 15, 952, 40, 54, 17, 3, 104 },
        TrimFlame_T_Eternal_Swallow_8 = { 15, 0, 59, 54, 17, 3, 104 },
        TrimFlame_T_Eternal_Swallow_9 = { 15, 56, 59, 54, 17, 3, 104 },
        TrimFlame_T_Eternal_Tattered_1 = { 15, 784, 96, 54, 14, 3, 108 },
        TrimFlame_T_Eternal_Tattered_10 = { 15, 840, 96, 54, 14, 3, 108 },
        TrimFlame_T_Eternal_Tattered_11 = { 15, 896, 96, 54, 14, 3, 108 },
        TrimFlame_T_Eternal_Tattered_12 = { 15, 952, 96, 54, 14, 3, 108 },
        TrimFlame_T_Eternal_Tattered_2 = { 15, 0, 113, 54, 14, 3, 108 },
        TrimFlame_T_Eternal_Tattered_3 = { 15, 56, 113, 54, 14, 3, 108 },
        TrimFlame_T_Eternal_Tattered_4 = { 15, 112, 113, 54, 14, 3, 108 },
        TrimFlame_T_Eternal_Tattered_5 = { 15, 168, 113, 54, 14, 3, 108 },
        TrimFlame_T_Eternal_Tattered_6 = { 15, 224, 113, 54, 14, 3, 108 },
        TrimFlame_T_Eternal_Tattered_7 = { 15, 280, 113, 54, 14, 3, 108 },
        TrimFlame_T_Eternal_Tattered_8 = { 15, 336, 113, 54, 14, 3, 108 },
        TrimFlame_T_Eternal_Tattered_9 = { 15, 392, 113, 54, 14, 3, 108 },
        TrimFlame_T_Eternal_Triple_1 = { 15, 112, 96, 54, 15, 3, 106 },
        TrimFlame_T_Eternal_Triple_10 = { 15, 168, 96, 54, 15, 3, 106 },
        TrimFlame_T_Eternal_Triple_11 = { 15, 224, 96, 54, 15, 3, 106 },
        TrimFlame_T_Eternal_Triple_12 = { 15, 280, 96, 54, 15, 3, 106 },
        TrimFlame_T_Eternal_Triple_2 = { 15, 336, 96, 54, 15, 3, 106 },
        TrimFlame_T_Eternal_Triple_3 = { 15, 392, 96, 54, 15, 3, 106 },
        TrimFlame_T_Eternal_Triple_4 = { 15, 448, 96, 54, 15, 3, 106 },
        TrimFlame_T_Eternal_Triple_5 = { 15, 504, 96, 54, 15, 3, 106 },
        TrimFlame_T_Eternal_Triple_6 = { 15, 560, 96, 54, 15, 3, 106 },
        TrimFlame_T_Eternal_Triple_7 = { 15, 616, 96, 54, 15, 3, 106 },
        TrimFlame_T_Eternal_Triple_8 = { 15, 672, 96, 54, 15, 3, 106 },
        TrimFlame_T_Eternal_Triple_9 = { 15, 728, 96, 54, 15, 3, 106 },
        TrimGlint_E_Eternal_Fringe = { 13, 156, 692, 56, 100 },
        TrimGlint_E_Eternal_Pelt = { 13, 214, 692, 56, 100 },
        TrimGlint_E_Eternal_Point = { 13, 272, 692, 56, 100 },
        TrimGlint_E_Eternal_Swallow = { 13, 330, 692, 56, 100 },
        TrimGlint_E_Eternal_Tattered = { 13, 388, 692, 56, 100 },
        TrimGlint_E_Eternal_Torn = { 13, 446, 692, 56, 100 },
        TrimGlint_E_Eternal_Triple = { 13, 504, 692, 56, 100 },
        TrimGlint_LH_Eternal_Fringe = { 12, 0, 0, 84, 172 },
        TrimGlint_LH_Eternal_Pelt = { 12, 86, 0, 84, 172 },
        TrimGlint_LH_Eternal_Point = { 12, 172, 0, 84, 172 },
        TrimGlint_LH_Eternal_Swallow = { 12, 258, 0, 84, 172 },
        TrimGlint_LH_Eternal_Tattered = { 12, 344, 0, 84, 172 },
        TrimGlint_LH_Eternal_Triple = { 12, 430, 0, 84, 172 },
        TrimGlint_L_Eternal_Fringe = { 12, 774, 522, 84, 150 },
        TrimGlint_L_Eternal_Pelt = { 12, 860, 522, 84, 150 },
        TrimGlint_L_Eternal_Point = { 12, 0, 696, 84, 150 },
        TrimGlint_L_Eternal_Swallow = { 12, 86, 696, 84, 150 },
        TrimGlint_L_Eternal_Tattered = { 12, 172, 696, 84, 150 },
        TrimGlint_L_Eternal_Triple = { 12, 258, 696, 84, 150 },
        TrimGlint_T_Eternal_Fringe = { 13, 312, 304, 60, 126 },
        TrimGlint_T_Eternal_Pelt = { 13, 374, 304, 60, 126 },
        TrimGlint_T_Eternal_Point = { 13, 436, 304, 60, 126 },
        TrimGlint_T_Eternal_Swallow = { 13, 498, 304, 60, 126 },
        TrimGlint_T_Eternal_Tattered = { 13, 560, 304, 60, 126 },
        TrimGlint_T_Eternal_Triple = { 13, 622, 304, 60, 126 },
        TrimGlow_E_Barrow_Fringe = { 13, 562, 692, 56, 100 },
        TrimGlow_E_Barrow_Pelt = { 13, 620, 692, 56, 100 },
        TrimGlow_E_Barrow_Point = { 13, 678, 692, 56, 100 },
        TrimGlow_E_Barrow_Swallow = { 13, 736, 692, 56, 100 },
        TrimGlow_E_Barrow_Tattered = { 13, 794, 692, 56, 100 },
        TrimGlow_E_Barrow_Torn = { 13, 852, 692, 56, 100 },
        TrimGlow_E_Barrow_Triple = { 13, 910, 692, 56, 100 },
        TrimGlow_E_Eclipse_Fringe = { 13, 968, 692, 56, 100 },
        TrimGlow_E_Eclipse_Pelt = { 13, 0, 816, 56, 100 },
        TrimGlow_E_Eclipse_Point = { 13, 58, 816, 56, 100 },
        TrimGlow_E_Eclipse_Swallow = { 13, 116, 816, 56, 100 },
        TrimGlow_E_Eclipse_Tattered = { 13, 174, 816, 56, 100 },
        TrimGlow_E_Eclipse_Torn = { 13, 232, 816, 56, 100 },
        TrimGlow_E_Eclipse_Triple = { 13, 290, 816, 56, 100 },
        TrimGlow_LH_Barrow_Fringe = { 12, 516, 0, 84, 172 },
        TrimGlow_LH_Barrow_Pelt = { 12, 602, 0, 84, 172 },
        TrimGlow_LH_Barrow_Point = { 12, 688, 0, 84, 172 },
        TrimGlow_LH_Barrow_Swallow = { 12, 774, 0, 84, 172 },
        TrimGlow_LH_Barrow_Tattered = { 12, 860, 0, 84, 172 },
        TrimGlow_LH_Barrow_Triple = { 12, 0, 174, 84, 172 },
        TrimGlow_LH_Eclipse_Fringe = { 12, 86, 174, 84, 172 },
        TrimGlow_LH_Eclipse_Pelt = { 12, 172, 174, 84, 172 },
        TrimGlow_LH_Eclipse_Point = { 12, 258, 174, 84, 172 },
        TrimGlow_LH_Eclipse_Swallow = { 12, 344, 174, 84, 172 },
        TrimGlow_LH_Eclipse_Tattered = { 12, 430, 174, 84, 172 },
        TrimGlow_LH_Eclipse_Triple = { 12, 516, 174, 84, 172 },
        TrimGlow_L_Barrow_Fringe = { 12, 344, 696, 84, 150 },
        TrimGlow_L_Barrow_Pelt = { 12, 430, 696, 84, 150 },
        TrimGlow_L_Barrow_Point = { 12, 516, 696, 84, 150 },
        TrimGlow_L_Barrow_Swallow = { 12, 602, 696, 84, 150 },
        TrimGlow_L_Barrow_Tattered = { 12, 688, 696, 84, 150 },
        TrimGlow_L_Barrow_Triple = { 12, 774, 696, 84, 150 },
        TrimGlow_L_Eclipse_Fringe = { 12, 860, 696, 84, 150 },
        TrimGlow_L_Eclipse_Pelt = { 12, 0, 848, 84, 150 },
        TrimGlow_L_Eclipse_Point = { 12, 86, 848, 84, 150 },
        TrimGlow_L_Eclipse_Swallow = { 12, 172, 848, 84, 150 },
        TrimGlow_L_Eclipse_Tattered = { 12, 258, 848, 84, 150 },
        TrimGlow_L_Eclipse_Triple = { 12, 344, 848, 84, 150 },
        TrimGlow_T_Barrow_Fringe = { 13, 684, 304, 60, 126 },
        TrimGlow_T_Barrow_Pelt = { 13, 746, 304, 60, 126 },
        TrimGlow_T_Barrow_Point = { 13, 808, 304, 60, 126 },
        TrimGlow_T_Barrow_Swallow = { 13, 870, 304, 60, 126 },
        TrimGlow_T_Barrow_Tattered = { 13, 932, 304, 60, 126 },
        TrimGlow_T_Barrow_Triple = { 13, 0, 436, 60, 126 },
        TrimGlow_T_Eclipse_Fringe = { 13, 62, 436, 60, 126 },
        TrimGlow_T_Eclipse_Pelt = { 13, 124, 436, 60, 126 },
        TrimGlow_T_Eclipse_Point = { 13, 186, 436, 60, 126 },
        TrimGlow_T_Eclipse_Swallow = { 13, 248, 436, 60, 126 },
        TrimGlow_T_Eclipse_Tattered = { 13, 310, 436, 60, 126 },
        TrimGlow_T_Eclipse_Triple = { 13, 372, 436, 60, 126 },
        TrimTop_L_Eternal_1 = { 15, 700, 277, 51, 4, 16, 1 },
        TrimTop_L_Eternal_10 = { 15, 753, 277, 51, 4, 16, 1 },
        TrimTop_L_Eternal_11 = { 15, 806, 277, 51, 4, 16, 1 },
        TrimTop_L_Eternal_12 = { 15, 859, 277, 51, 4, 16, 1 },
        TrimTop_L_Eternal_2 = { 15, 912, 277, 51, 4, 16, 1 },
        TrimTop_L_Eternal_3 = { 15, 965, 277, 51, 4, 16, 1 },
        TrimTop_L_Eternal_4 = { 15, 0, 285, 51, 4, 16, 1 },
        TrimTop_L_Eternal_5 = { 15, 53, 285, 51, 4, 16, 1 },
        TrimTop_L_Eternal_6 = { 15, 106, 285, 51, 4, 16, 1 },
        TrimTop_L_Eternal_7 = { 15, 159, 285, 51, 4, 16, 1 },
        TrimTop_L_Eternal_8 = { 15, 212, 285, 51, 4, 16, 1 },
        TrimTop_L_Eternal_9 = { 15, 265, 285, 51, 4, 16, 1 },
        Trim_E_Barrow_Fringe = { 13, 348, 816, 56, 100 },
        Trim_E_Barrow_Pelt = { 13, 406, 816, 56, 100 },
        Trim_E_Barrow_Point = { 13, 464, 816, 56, 100 },
        Trim_E_Barrow_Swallow = { 13, 522, 816, 56, 100 },
        Trim_E_Barrow_Tattered = { 13, 580, 816, 56, 100 },
        Trim_E_Barrow_Torn = { 13, 638, 816, 56, 100 },
        Trim_E_Barrow_Triple = { 13, 696, 816, 56, 100 },
        Trim_E_Bell_Fringe = { 13, 754, 816, 56, 100 },
        Trim_E_Bell_Pelt = { 13, 812, 816, 56, 100 },
        Trim_E_Bell_Point = { 13, 870, 816, 56, 100 },
        Trim_E_Bell_Swallow = { 13, 928, 816, 56, 100 },
        Trim_E_Bell_Tattered = { 13, 0, 918, 56, 100 },
        Trim_E_Bell_Torn = { 13, 58, 918, 56, 100 },
        Trim_E_Bell_Triple = { 13, 116, 918, 56, 100 },
        Trim_E_Eclipse_Fringe = { 13, 174, 918, 56, 100 },
        Trim_E_Eclipse_Pelt = { 13, 232, 918, 56, 100 },
        Trim_E_Eclipse_Point = { 13, 290, 918, 56, 100 },
        Trim_E_Eclipse_Swallow = { 13, 348, 918, 56, 100 },
        Trim_E_Eclipse_Tattered = { 13, 406, 918, 56, 100 },
        Trim_E_Eclipse_Torn = { 13, 464, 918, 56, 100 },
        Trim_E_Eclipse_Triple = { 13, 522, 918, 56, 100 },
        Trim_E_Eternal_Fringe = { 13, 580, 918, 56, 100 },
        Trim_E_Eternal_Pelt = { 13, 638, 918, 56, 100 },
        Trim_E_Eternal_Point = { 13, 696, 918, 56, 100 },
        Trim_E_Eternal_Swallow = { 13, 754, 918, 56, 100 },
        Trim_E_Eternal_Tattered = { 13, 812, 918, 56, 100 },
        Trim_E_Eternal_Torn = { 13, 870, 918, 56, 100 },
        Trim_E_Eternal_Triple = { 13, 928, 918, 56, 100 },
        Trim_LH_Barrow_Fringe = { 12, 602, 174, 84, 172 },
        Trim_LH_Barrow_Pelt = { 12, 688, 174, 84, 172 },
        Trim_LH_Barrow_Point = { 12, 774, 174, 84, 172 },
        Trim_LH_Barrow_Swallow = { 12, 860, 174, 84, 172 },
        Trim_LH_Barrow_Tattered = { 12, 0, 348, 84, 172 },
        Trim_LH_Barrow_Triple = { 12, 86, 348, 84, 172 },
        Trim_LH_Bell_Fringe = { 12, 172, 348, 84, 172 },
        Trim_LH_Bell_Pelt = { 12, 258, 348, 84, 172 },
        Trim_LH_Bell_Point = { 12, 344, 348, 84, 172 },
        Trim_LH_Bell_Swallow = { 12, 430, 348, 84, 172 },
        Trim_LH_Bell_Tattered = { 12, 516, 348, 84, 172 },
        Trim_LH_Bell_Triple = { 12, 602, 348, 84, 172 },
        Trim_LH_Eclipse_Fringe = { 12, 688, 348, 84, 172 },
        Trim_LH_Eclipse_Pelt = { 12, 774, 348, 84, 172 },
        Trim_LH_Eclipse_Point = { 12, 860, 348, 84, 172 },
        Trim_LH_Eclipse_Swallow = { 12, 0, 522, 84, 172 },
        Trim_LH_Eclipse_Tattered = { 12, 86, 522, 84, 172 },
        Trim_LH_Eclipse_Triple = { 12, 172, 522, 84, 172 },
        Trim_LH_Eternal_Fringe = { 12, 258, 522, 84, 172 },
        Trim_LH_Eternal_Pelt = { 12, 344, 522, 84, 172 },
        Trim_LH_Eternal_Point = { 12, 430, 522, 84, 172 },
        Trim_LH_Eternal_Swallow = { 12, 516, 522, 84, 172 },
        Trim_LH_Eternal_Tattered = { 12, 602, 522, 84, 172 },
        Trim_LH_Eternal_Triple = { 12, 688, 522, 84, 172 },
        Trim_L_Barrow_Fringe = { 12, 430, 848, 84, 150 },
        Trim_L_Barrow_Pelt = { 12, 516, 848, 84, 150 },
        Trim_L_Barrow_Point = { 12, 602, 848, 84, 150 },
        Trim_L_Barrow_Swallow = { 12, 688, 848, 84, 150 },
        Trim_L_Barrow_Tattered = { 12, 774, 848, 84, 150 },
        Trim_L_Barrow_Triple = { 12, 860, 848, 84, 150 },
        Trim_L_Bell_Fringe = { 13, 0, 0, 84, 150 },
        Trim_L_Bell_Pelt = { 13, 86, 0, 84, 150 },
        Trim_L_Bell_Point = { 13, 172, 0, 84, 150 },
        Trim_L_Bell_Swallow = { 13, 258, 0, 84, 150 },
        Trim_L_Bell_Tattered = { 13, 344, 0, 84, 150 },
        Trim_L_Bell_Triple = { 13, 430, 0, 84, 150 },
        Trim_L_Eclipse_Fringe = { 13, 516, 0, 84, 150 },
        Trim_L_Eclipse_Pelt = { 13, 602, 0, 84, 150 },
        Trim_L_Eclipse_Point = { 13, 688, 0, 84, 150 },
        Trim_L_Eclipse_Swallow = { 13, 774, 0, 84, 150 },
        Trim_L_Eclipse_Tattered = { 13, 860, 0, 84, 150 },
        Trim_L_Eclipse_Triple = { 13, 0, 152, 84, 150 },
        Trim_L_Eternal_Fringe = { 13, 86, 152, 84, 150 },
        Trim_L_Eternal_Pelt = { 13, 172, 152, 84, 150 },
        Trim_L_Eternal_Point = { 13, 258, 152, 84, 150 },
        Trim_L_Eternal_Swallow = { 13, 344, 152, 84, 150 },
        Trim_L_Eternal_Tattered = { 13, 430, 152, 84, 150 },
        Trim_L_Eternal_Triple = { 13, 516, 152, 84, 150 },
        Trim_T_Barrow_Fringe = { 13, 434, 436, 60, 126 },
        Trim_T_Barrow_Pelt = { 13, 496, 436, 60, 126 },
        Trim_T_Barrow_Point = { 13, 558, 436, 60, 126 },
        Trim_T_Barrow_Swallow = { 13, 620, 436, 60, 126 },
        Trim_T_Barrow_Tattered = { 13, 682, 436, 60, 126 },
        Trim_T_Barrow_Triple = { 13, 744, 436, 60, 126 },
        Trim_T_Bell_Fringe = { 13, 806, 436, 60, 126 },
        Trim_T_Bell_Pelt = { 13, 868, 436, 60, 126 },
        Trim_T_Bell_Point = { 13, 930, 436, 60, 126 },
        Trim_T_Bell_Swallow = { 13, 0, 564, 60, 126 },
        Trim_T_Bell_Tattered = { 13, 62, 564, 60, 126 },
        Trim_T_Bell_Triple = { 13, 124, 564, 60, 126 },
        Trim_T_Eclipse_Fringe = { 13, 186, 564, 60, 126 },
        Trim_T_Eclipse_Pelt = { 13, 248, 564, 60, 126 },
        Trim_T_Eclipse_Point = { 13, 310, 564, 60, 126 },
        Trim_T_Eclipse_Swallow = { 13, 372, 564, 60, 126 },
        Trim_T_Eclipse_Tattered = { 13, 434, 564, 60, 126 },
        Trim_T_Eclipse_Triple = { 13, 496, 564, 60, 126 },
        Trim_T_Eternal_Fringe = { 13, 558, 564, 60, 126 },
        Trim_T_Eternal_Pelt = { 13, 620, 564, 60, 126 },
        Trim_T_Eternal_Point = { 13, 682, 564, 60, 126 },
        Trim_T_Eternal_Swallow = { 13, 744, 564, 60, 126 },
        Trim_T_Eternal_Tattered = { 13, 806, 564, 60, 126 },
        Trim_T_Eternal_Triple = { 13, 868, 564, 60, 126 },
        Charm_AlphaFang = { 5, 896, 446, 13, 26 },
        Charm_GrizzleClaw = { 5, 911, 446, 13, 26 },
        Charm_Heartwood = { 5, 926, 446, 13, 26 },
        Charm_RaiderToken = { 5, 941, 446, 13, 26 },
        Charm_Runestone = { 5, 956, 446, 13, 26 },
        Charm_SpiderFang = { 5, 971, 446, 13, 26 },
        Charm_TrollTooth = { 5, 986, 446, 13, 26 },
        Charm_WaxSeal = { 5, 1001, 446, 13, 26 },
        Cloth_E_Fringe = { 4, 0, 0, 56, 100 },
        Cloth_E_Pelt = { 4, 58, 0, 56, 100 },
        Cloth_E_Point = { 4, 116, 0, 56, 100 },
        Cloth_E_Swallow = { 4, 174, 0, 56, 100 },
        Cloth_E_Tattered = { 4, 232, 0, 56, 100 },
        Cloth_E_Torn = { 4, 290, 0, 56, 100 },
        Cloth_E_Triple = { 4, 348, 0, 56, 100 },
        Cloth_LH_Fringe = { 5, 0, 0, 84, 172 },
        Cloth_LH_Pelt = { 5, 86, 0, 84, 172 },
        Cloth_LH_Point = { 5, 172, 0, 84, 172 },
        Cloth_LH_Swallow = { 5, 258, 0, 84, 172 },
        Cloth_LH_Tattered = { 5, 344, 0, 84, 172 },
        Cloth_LH_Triple = { 5, 430, 0, 84, 172 },
        Cloth_L_Fringe = { 1, 0, 0, 84, 150 },
        Cloth_L_Pelt = { 1, 86, 0, 84, 150 },
        Cloth_L_Point = { 1, 172, 0, 84, 150 },
        Cloth_L_Swallow = { 1, 258, 0, 84, 150 },
        Cloth_L_Tattered = { 1, 344, 0, 84, 150 },
        Cloth_L_Triple = { 1, 430, 0, 84, 150 },
        Cloth_T_Fringe = { 3, 0, 0, 60, 126 },
        Cloth_T_Pelt = { 3, 62, 0, 60, 126 },
        Cloth_T_Point = { 3, 124, 0, 60, 126 },
        Cloth_T_Swallow = { 3, 186, 0, 60, 126 },
        Cloth_T_Tattered = { 3, 248, 0, 60, 126 },
        Cloth_T_Triple = { 3, 310, 0, 60, 126 },
        PatternGlow_E_Rootbound_Fringe = { 7, 860, 672, 42, 33, 7, 52 },
        PatternGlow_E_Rootbound_Pelt = { 7, 904, 672, 42, 33, 7, 51 },
        PatternGlow_E_Rootbound_Point = { 7, 168, 672, 42, 38, 7, 55 },
        PatternGlow_E_Rootbound_Swallow = { 7, 668, 628, 42, 40, 7, 50 },
        PatternGlow_E_Rootbound_Tattered = { 7, 368, 672, 42, 37, 7, 55 },
        PatternGlow_E_Rootbound_Torn = { 7, 712, 628, 42, 40, 7, 46 },
        PatternGlow_E_Rootbound_Triple = { 7, 212, 672, 42, 38, 7, 55 },
        PatternGlow_LH_Rootbound_Fringe = { 7, 320, 172, 68, 81, 3, 63 },
        PatternGlow_LH_Rootbound_Pelt = { 7, 390, 172, 68, 81, 3, 63 },
        PatternGlow_LH_Rootbound_Point = { 6, 212, 883, 67, 86, 4, 63 },
        PatternGlow_LH_Rootbound_Swallow = { 6, 281, 883, 69, 86, 3, 64 },
        PatternGlow_LH_Rootbound_Tattered = { 6, 680, 788, 68, 89, 4, 63 },
        PatternGlow_LH_Rootbound_Triple = { 6, 750, 788, 69, 89, 3, 64 },
        PatternGlow_L_Rootbound_Fringe = { 7, 56, 403, 67, 63, 4, 59 },
        PatternGlow_L_Rootbound_Pelt = { 7, 125, 403, 67, 63, 4, 59 },
        PatternGlow_L_Rootbound_Point = { 7, 78, 332, 66, 68, 5, 59 },
        PatternGlow_L_Rootbound_Swallow = { 7, 683, 256, 67, 70, 4, 58 },
        PatternGlow_L_Rootbound_Tattered = { 7, 234, 256, 66, 72, 5, 58 },
        PatternGlow_L_Rootbound_Triple = { 7, 302, 256, 67, 72, 4, 59 },
        Pattern_E_Bend_Fringe = { 7, 614, 332, 54, 66, 0, 6 },
        Pattern_E_Bend_Pelt = { 7, 670, 332, 54, 66, 0, 6 },
        Pattern_E_Bend_Point = { 7, 726, 332, 54, 66, 0, 6 },
        Pattern_E_Bend_Swallow = { 7, 782, 332, 54, 66, 0, 6 },
        Pattern_E_Bend_Tattered = { 7, 838, 332, 54, 66, 0, 6 },
        Pattern_E_Bend_Torn = { 7, 0, 403, 54, 64, 0, 6 },
        Pattern_E_Bend_Triple = { 7, 894, 332, 54, 66, 0, 6 },
        Pattern_E_Bridgestone_Fringe = { 7, 740, 578, 54, 42, 0, 43 },
        Pattern_E_Bridgestone_Pelt = { 7, 612, 628, 54, 41, 0, 43 },
        Pattern_E_Bridgestone_Point = { 7, 804, 469, 54, 49, 0, 43 },
        Pattern_E_Bridgestone_Swallow = { 7, 860, 469, 54, 49, 0, 43 },
        Pattern_E_Bridgestone_Tattered = { 7, 916, 469, 54, 49, 0, 43 },
        Pattern_E_Bridgestone_Torn = { 7, 628, 578, 54, 43, 0, 43 },
        Pattern_E_Bridgestone_Triple = { 7, 0, 527, 54, 49, 0, 43 },
        Pattern_E_Chequy_Fringe = { 6, 705, 883, 54, 85, 0, 0 },
        Pattern_E_Chequy_Pelt = { 6, 902, 883, 54, 84, 0, 0 },
        Pattern_E_Chequy_Point = { 6, 390, 678, 54, 93, 0, 0 },
        Pattern_E_Chequy_Swallow = { 6, 446, 678, 54, 93, 0, 0 },
        Pattern_E_Chequy_Tattered = { 6, 502, 678, 54, 93, 0, 0 },
        Pattern_E_Chequy_Torn = { 6, 352, 883, 54, 86, 0, 0 },
        Pattern_E_Chequy_Triple = { 6, 558, 678, 54, 93, 0, 0 },
        Pattern_E_Chevron_Fringe = { 7, 468, 672, 54, 35, 0, 37 },
        Pattern_E_Chevron_Pelt = { 7, 524, 672, 54, 35, 0, 37 },
        Pattern_E_Chevron_Point = { 7, 580, 672, 54, 35, 0, 37 },
        Pattern_E_Chevron_Swallow = { 7, 636, 672, 54, 35, 0, 37 },
        Pattern_E_Chevron_Tattered = { 7, 692, 672, 54, 35, 0, 37 },
        Pattern_E_Chevron_Torn = { 7, 748, 672, 54, 35, 0, 37 },
        Pattern_E_Chevron_Triple = { 7, 804, 672, 54, 35, 0, 37 },
        Pattern_E_Claws_Fringe = { 7, 756, 628, 54, 39, 0, 31 },
        Pattern_E_Claws_Pelt = { 7, 812, 628, 54, 39, 0, 31 },
        Pattern_E_Claws_Point = { 7, 868, 628, 54, 39, 0, 31 },
        Pattern_E_Claws_Swallow = { 7, 924, 628, 54, 39, 0, 31 },
        Pattern_E_Claws_Tattered = { 7, 0, 672, 54, 39, 0, 31 },
        Pattern_E_Claws_Torn = { 7, 256, 672, 54, 38, 0, 31 },
        Pattern_E_Claws_Triple = { 7, 56, 672, 54, 39, 0, 31 },
        Pattern_E_Fanged_Fringe = { 7, 312, 672, 54, 38, 0, 47 },
        Pattern_E_Fanged_Pelt = { 7, 412, 672, 54, 37, 0, 47 },
        Pattern_E_Fanged_Point = { 7, 182, 578, 54, 46, 0, 47 },
        Pattern_E_Fanged_Swallow = { 7, 238, 578, 54, 46, 0, 47 },
        Pattern_E_Fanged_Tattered = { 7, 294, 578, 54, 46, 0, 47 },
        Pattern_E_Fanged_Torn = { 7, 112, 672, 54, 39, 0, 47 },
        Pattern_E_Fanged_Triple = { 7, 350, 578, 54, 46, 0, 47 },
        Pattern_E_Pale_Fringe = { 6, 761, 883, 27, 85, 0, 0 },
        Pattern_E_Pale_Pelt = { 6, 958, 883, 27, 84, 0, 0 },
        Pattern_E_Pale_Point = { 6, 614, 678, 27, 93, 0, 0 },
        Pattern_E_Pale_Swallow = { 6, 643, 678, 27, 93, 0, 0 },
        Pattern_E_Pale_Tattered = { 6, 672, 678, 27, 93, 0, 0 },
        Pattern_E_Pale_Torn = { 6, 408, 883, 27, 86, 0, 0 },
        Pattern_E_Pale_Triple = { 6, 701, 678, 27, 93, 0, 0 },
        Pattern_E_Palisade_Fringe = { 7, 406, 578, 53, 46, 0, 39 },
        Pattern_E_Palisade_Pelt = { 7, 461, 578, 53, 45, 0, 39 },
        Pattern_E_Palisade_Point = { 7, 104, 469, 53, 54, 0, 39 },
        Pattern_E_Palisade_Swallow = { 7, 159, 469, 53, 54, 0, 39 },
        Pattern_E_Palisade_Tattered = { 7, 214, 469, 53, 54, 0, 39 },
        Pattern_E_Palisade_Torn = { 7, 78, 578, 53, 47, 0, 39 },
        Pattern_E_Palisade_Triple = { 7, 269, 469, 53, 54, 0, 39 },
        Pattern_E_Quarterly_Fringe = { 6, 790, 883, 54, 85, 0, 0 },
        Pattern_E_Quarterly_Pelt = { 7, 0, 0, 54, 84, 0, 0 },
        Pattern_E_Quarterly_Point = { 6, 730, 678, 54, 93, 0, 0 },
        Pattern_E_Quarterly_Swallow = { 6, 786, 678, 54, 93, 0, 0 },
        Pattern_E_Quarterly_Tattered = { 6, 842, 678, 54, 93, 0, 0 },
        Pattern_E_Quarterly_Torn = { 6, 437, 883, 54, 86, 0, 0 },
        Pattern_E_Quarterly_Triple = { 6, 898, 678, 54, 93, 0, 0 },
        Pattern_E_Rootbound_Fringe = { 7, 56, 527, 47, 48, 3, 37 },
        Pattern_E_Rootbound_Pelt = { 7, 133, 578, 47, 47, 3, 37 },
        Pattern_E_Rootbound_Point = { 7, 974, 403, 46, 56, 3, 37 },
        Pattern_E_Rootbound_Swallow = { 7, 324, 469, 49, 53, 3, 37 },
        Pattern_E_Rootbound_Tattered = { 7, 51, 469, 51, 55, 3, 37 },
        Pattern_E_Rootbound_Torn = { 7, 755, 469, 47, 50, 3, 36 },
        Pattern_E_Rootbound_Triple = { 7, 0, 469, 49, 56, 5, 37 },
        Pattern_E_Saltire_Fringe = { 7, 754, 86, 54, 82, 0, 0 },
        Pattern_E_Saltire_Pelt = { 7, 810, 86, 54, 82, 0, 0 },
        Pattern_E_Saltire_Point = { 7, 460, 172, 54, 81, 0, 0 },
        Pattern_E_Saltire_Swallow = { 7, 866, 86, 54, 82, 0, 0 },
        Pattern_E_Saltire_Tattered = { 7, 922, 86, 54, 82, 0, 0 },
        Pattern_E_Saltire_Torn = { 7, 0, 172, 54, 82, 0, 0 },
        Pattern_E_Saltire_Triple = { 7, 56, 172, 54, 82, 0, 0 },
        Pattern_E_Shell_Fringe = { 7, 572, 578, 54, 44, 0, 41 },
        Pattern_E_Shell_Pelt = { 7, 684, 578, 54, 43, 0, 41 },
        Pattern_E_Shell_Point = { 7, 643, 469, 54, 51, 0, 41 },
        Pattern_E_Shell_Swallow = { 7, 699, 469, 54, 51, 0, 41 },
        Pattern_E_Shell_Tattered = { 7, 375, 469, 54, 52, 0, 41 },
        Pattern_E_Shell_Torn = { 7, 516, 578, 54, 45, 0, 41 },
        Pattern_E_Shell_Triple = { 7, 431, 469, 54, 52, 0, 41 },
        Pattern_E_Spored_Fringe = { 7, 112, 172, 50, 82, 2, 3 },
        Pattern_E_Spored_Pelt = { 7, 516, 172, 50, 81, 2, 3 },
        Pattern_E_Spored_Point = { 7, 390, 86, 50, 83, 2, 3 },
        Pattern_E_Spored_Swallow = { 7, 442, 86, 50, 83, 2, 3 },
        Pattern_E_Spored_Tattered = { 7, 494, 86, 50, 83, 2, 3 },
        Pattern_E_Spored_Torn = { 7, 568, 172, 50, 81, 2, 3 },
        Pattern_E_Spored_Triple = { 7, 546, 86, 50, 83, 2, 3 },
        Pattern_E_Webbed_Fringe = { 6, 846, 883, 54, 85, 0, 0 },
        Pattern_E_Webbed_Pelt = { 7, 56, 0, 54, 84, 0, 0 },
        Pattern_E_Webbed_Point = { 6, 390, 788, 54, 91, 0, 0 },
        Pattern_E_Webbed_Swallow = { 7, 112, 0, 54, 84, 0, 0 },
        Pattern_E_Webbed_Tattered = { 6, 493, 883, 54, 86, 0, 0 },
        Pattern_E_Webbed_Torn = { 7, 950, 332, 54, 65, 0, 0 },
        Pattern_E_Webbed_Triple = { 6, 156, 883, 54, 88, 0, 0 },
        Pattern_LH_Bend_Fringe = { 7, 168, 0, 76, 84, 0, 0 },
        Pattern_LH_Bend_Pelt = { 7, 246, 0, 76, 84, 0, 0 },
        Pattern_LH_Bend_Point = { 7, 324, 0, 76, 84, 0, 0 },
        Pattern_LH_Bend_Swallow = { 7, 402, 0, 76, 84, 0, 0 },
        Pattern_LH_Bend_Tattered = { 7, 480, 0, 76, 84, 0, 0 },
        Pattern_LH_Bend_Triple = { 7, 558, 0, 76, 84, 0, 0 },
        Pattern_LH_Bridgestone_Fringe = { 7, 620, 172, 76, 80, 0, 64 },
        Pattern_LH_Bridgestone_Pelt = { 7, 698, 172, 76, 80, 0, 64 },
        Pattern_LH_Bridgestone_Point = { 6, 821, 788, 76, 89, 0, 64 },
        Pattern_LH_Bridgestone_Swallow = { 6, 899, 788, 76, 89, 0, 64 },
        Pattern_LH_Bridgestone_Tattered = { 6, 0, 883, 76, 89, 0, 64 },
        Pattern_LH_Bridgestone_Triple = { 6, 78, 883, 76, 89, 0, 64 },
        Pattern_LH_Chequy_Fringe = { 6, 784, 0, 76, 144, 0, 0 },
        Pattern_LH_Chequy_Pelt = { 6, 862, 0, 76, 144, 0, 0 },
        Pattern_LH_Chequy_Point = { 6, 0, 0, 76, 154, 0, 0 },
        Pattern_LH_Chequy_Swallow = { 6, 392, 0, 76, 153, 0, 0 },
        Pattern_LH_Chequy_Tattered = { 6, 78, 0, 76, 154, 0, 0 },
        Pattern_LH_Chequy_Triple = { 6, 470, 0, 76, 153, 0, 0 },
        Pattern_LH_Chevron_Fringe = { 7, 105, 527, 76, 48, 0, 58 },
        Pattern_LH_Chevron_Pelt = { 7, 183, 527, 76, 48, 0, 58 },
        Pattern_LH_Chevron_Point = { 7, 261, 527, 76, 48, 0, 58 },
        Pattern_LH_Chevron_Swallow = { 7, 339, 527, 76, 48, 0, 58 },
        Pattern_LH_Chevron_Tattered = { 7, 417, 527, 76, 48, 0, 58 },
        Pattern_LH_Chevron_Triple = { 7, 495, 527, 76, 48, 0, 58 },
        Pattern_LH_Claws_Fringe = { 7, 796, 578, 66, 42, 6, 52 },
        Pattern_LH_Claws_Pelt = { 7, 864, 578, 66, 42, 6, 52 },
        Pattern_LH_Claws_Point = { 7, 932, 578, 66, 42, 6, 52 },
        Pattern_LH_Claws_Swallow = { 7, 0, 628, 66, 42, 6, 52 },
        Pattern_LH_Claws_Tattered = { 7, 68, 628, 66, 42, 6, 52 },
        Pattern_LH_Claws_Triple = { 7, 136, 628, 66, 42, 6, 52 },
        Pattern_LH_Fanged_Fringe = { 7, 932, 172, 76, 74, 0, 70 },
        Pattern_LH_Fanged_Pelt = { 7, 0, 256, 76, 74, 0, 70 },
        Pattern_LH_Fanged_Point = { 7, 636, 0, 76, 84, 0, 70 },
        Pattern_LH_Fanged_Swallow = { 7, 598, 86, 76, 83, 0, 70 },
        Pattern_LH_Fanged_Tattered = { 7, 714, 0, 76, 84, 0, 70 },
        Pattern_LH_Fanged_Triple = { 7, 676, 86, 76, 83, 0, 70 },
        Pattern_LH_Pale_Fringe = { 6, 940, 0, 38, 144, 0, 0 },
        Pattern_LH_Pale_Pelt = { 6, 980, 0, 38, 144, 0, 0 },
        Pattern_LH_Pale_Point = { 6, 156, 0, 38, 154, 0, 0 },
        Pattern_LH_Pale_Swallow = { 6, 548, 0, 38, 153, 0, 0 },
        Pattern_LH_Pale_Tattered = { 6, 196, 0, 38, 154, 0, 0 },
        Pattern_LH_Pale_Triple = { 6, 588, 0, 38, 153, 0, 0 },
        Pattern_LH_Palisade_Fringe = { 7, 792, 0, 76, 84, 0, 60 },
        Pattern_LH_Palisade_Pelt = { 7, 870, 0, 76, 84, 0, 60 },
        Pattern_LH_Palisade_Point = { 6, 156, 678, 76, 94, 0, 60 },
        Pattern_LH_Palisade_Swallow = { 6, 0, 788, 76, 93, 0, 60 },
        Pattern_LH_Palisade_Tattered = { 6, 234, 678, 76, 94, 0, 60 },
        Pattern_LH_Palisade_Triple = { 6, 78, 788, 76, 93, 0, 60 },
        Pattern_LH_Quarterly_Fringe = { 6, 0, 156, 76, 144, 0, 0 },
        Pattern_LH_Quarterly_Pelt = { 6, 78, 156, 76, 144, 0, 0 },
        Pattern_LH_Quarterly_Point = { 6, 236, 0, 76, 154, 0, 0 },
        Pattern_LH_Quarterly_Swallow = { 6, 628, 0, 76, 153, 0, 0 },
        Pattern_LH_Quarterly_Tattered = { 6, 314, 0, 76, 154, 0, 0 },
        Pattern_LH_Quarterly_Triple = { 6, 706, 0, 76, 153, 0, 0 },
        Pattern_LH_Rootbound_Fringe = { 6, 549, 883, 76, 86, 0, 58 },
        Pattern_LH_Rootbound_Pelt = { 6, 627, 883, 76, 86, 0, 58 },
        Pattern_LH_Rootbound_Point = { 6, 446, 788, 76, 91, 0, 58 },
        Pattern_LH_Rootbound_Swallow = { 6, 156, 788, 76, 92, 0, 58 },
        Pattern_LH_Rootbound_Tattered = { 6, 312, 678, 76, 94, 0, 58 },
        Pattern_LH_Rootbound_Triple = { 6, 78, 678, 76, 95, 0, 58 },
        Pattern_LH_Saltire_Fringe = { 6, 154, 559, 76, 108, 0, 0 },
        Pattern_LH_Saltire_Pelt = { 6, 232, 559, 76, 108, 0, 0 },
        Pattern_LH_Saltire_Point = { 6, 310, 559, 76, 108, 0, 0 },
        Pattern_LH_Saltire_Swallow = { 6, 388, 559, 76, 108, 0, 0 },
        Pattern_LH_Saltire_Tattered = { 6, 466, 559, 76, 108, 0, 0 },
        Pattern_LH_Saltire_Triple = { 6, 544, 559, 76, 108, 0, 0 },
        Pattern_LH_Shell_Fringe = { 7, 164, 172, 76, 82, 0, 62 },
        Pattern_LH_Shell_Pelt = { 7, 242, 172, 76, 82, 0, 62 },
        Pattern_LH_Shell_Point = { 6, 234, 788, 76, 92, 0, 62 },
        Pattern_LH_Shell_Swallow = { 6, 524, 788, 76, 91, 0, 62 },
        Pattern_LH_Shell_Tattered = { 6, 312, 788, 76, 92, 0, 62 },
        Pattern_LH_Shell_Triple = { 6, 602, 788, 76, 91, 0, 62 },
        Pattern_LH_Spored_Fringe = { 6, 387, 156, 75, 139, 1, 5 },
        Pattern_LH_Spored_Pelt = { 6, 464, 156, 75, 139, 1, 5 },
        Pattern_LH_Spored_Point = { 6, 156, 156, 75, 142, 1, 5 },
        Pattern_LH_Spored_Swallow = { 6, 541, 156, 75, 138, 1, 5 },
        Pattern_LH_Spored_Tattered = { 6, 233, 156, 75, 142, 1, 5 },
        Pattern_LH_Spored_Triple = { 6, 310, 156, 75, 141, 1, 5 },
        Pattern_LH_Webbed_Fringe = { 6, 392, 302, 76, 123, 0, 0 },
        Pattern_LH_Webbed_Pelt = { 6, 470, 302, 76, 123, 0, 0 },
        Pattern_LH_Webbed_Point = { 6, 548, 302, 76, 123, 0, 0 },
        Pattern_LH_Webbed_Swallow = { 6, 626, 302, 76, 123, 0, 0 },
        Pattern_LH_Webbed_Tattered = { 6, 704, 302, 76, 123, 0, 0 },
        Pattern_LH_Webbed_Triple = { 6, 782, 302, 76, 123, 0, 0 },
        Pattern_L_Bend_Fringe = { 7, 948, 0, 76, 84, 0, 0 },
        Pattern_L_Bend_Pelt = { 7, 0, 86, 76, 84, 0, 0 },
        Pattern_L_Bend_Point = { 7, 78, 86, 76, 84, 0, 0 },
        Pattern_L_Bend_Swallow = { 7, 156, 86, 76, 84, 0, 0 },
        Pattern_L_Bend_Tattered = { 7, 234, 86, 76, 84, 0, 0 },
        Pattern_L_Bend_Triple = { 7, 312, 86, 76, 84, 0, 0 },
        Pattern_L_Bridgestone_Fringe = { 7, 818, 403, 76, 58, 0, 64 },
        Pattern_L_Bridgestone_Pelt = { 7, 896, 403, 76, 58, 0, 64 },
        Pattern_L_Bridgestone_Point = { 7, 146, 332, 76, 68, 0, 64 },
        Pattern_L_Bridgestone_Swallow = { 7, 458, 332, 76, 67, 0, 64 },
        Pattern_L_Bridgestone_Tattered = { 7, 224, 332, 76, 68, 0, 64 },
        Pattern_L_Bridgestone_Triple = { 7, 536, 332, 76, 67, 0, 64 },
        Pattern_L_Chequy_Fringe = { 6, 0, 435, 76, 122, 0, 0 },
        Pattern_L_Chequy_Pelt = { 6, 78, 435, 76, 122, 0, 0 },
        Pattern_L_Chequy_Point = { 6, 618, 156, 76, 132, 0, 0 },
        Pattern_L_Chequy_Swallow = { 6, 0, 302, 76, 131, 0, 0 },
        Pattern_L_Chequy_Tattered = { 6, 696, 156, 76, 132, 0, 0 },
        Pattern_L_Chequy_Triple = { 6, 78, 302, 76, 131, 0, 0 },
        Pattern_L_Chevron_Fringe = { 7, 573, 527, 76, 48, 0, 58 },
        Pattern_L_Chevron_Pelt = { 7, 651, 527, 76, 48, 0, 58 },
        Pattern_L_Chevron_Point = { 7, 729, 527, 76, 48, 0, 58 },
        Pattern_L_Chevron_Swallow = { 7, 807, 527, 76, 48, 0, 58 },
        Pattern_L_Chevron_Tattered = { 7, 885, 527, 76, 48, 0, 58 },
        Pattern_L_Chevron_Triple = { 7, 0, 578, 76, 48, 0, 58 },
        Pattern_L_Claws_Fringe = { 7, 204, 628, 66, 42, 6, 52 },
        Pattern_L_Claws_Pelt = { 7, 272, 628, 66, 42, 6, 52 },
        Pattern_L_Claws_Point = { 7, 340, 628, 66, 42, 6, 52 },
        Pattern_L_Claws_Swallow = { 7, 408, 628, 66, 42, 6, 52 },
        Pattern_L_Claws_Tattered = { 7, 476, 628, 66, 42, 6, 52 },
        Pattern_L_Claws_Triple = { 7, 544, 628, 66, 42, 6, 52 },
        Pattern_L_Fanged_Fringe = { 7, 487, 469, 76, 52, 0, 70 },
        Pattern_L_Fanged_Pelt = { 7, 565, 469, 76, 52, 0, 70 },
        Pattern_L_Fanged_Point = { 7, 194, 403, 76, 62, 0, 70 },
        Pattern_L_Fanged_Swallow = { 7, 506, 403, 76, 61, 0, 70 },
        Pattern_L_Fanged_Tattered = { 7, 272, 403, 76, 62, 0, 70 },
        Pattern_L_Fanged_Triple = { 7, 584, 403, 76, 61, 0, 70 },
        Pattern_L_Pale_Fringe = { 6, 156, 435, 38, 122, 0, 0 },
        Pattern_L_Pale_Pelt = { 6, 196, 435, 38, 122, 0, 0 },
        Pattern_L_Pale_Point = { 6, 774, 156, 38, 132, 0, 0 },
        Pattern_L_Pale_Swallow = { 6, 156, 302, 38, 131, 0, 0 },
        Pattern_L_Pale_Tattered = { 6, 814, 156, 38, 132, 0, 0 },
        Pattern_L_Pale_Triple = { 6, 196, 302, 38, 131, 0, 0 },
        Pattern_L_Palisade_Fringe = { 7, 350, 403, 76, 62, 0, 60 },
        Pattern_L_Palisade_Pelt = { 7, 428, 403, 76, 62, 0, 60 },
        Pattern_L_Palisade_Point = { 7, 371, 256, 76, 72, 0, 60 },
        Pattern_L_Palisade_Swallow = { 7, 527, 256, 76, 71, 0, 60 },
        Pattern_L_Palisade_Tattered = { 7, 449, 256, 76, 72, 0, 60 },
        Pattern_L_Palisade_Triple = { 7, 605, 256, 76, 71, 0, 60 },
        Pattern_L_Quarterly_Fringe = { 6, 236, 435, 76, 122, 0, 0 },
        Pattern_L_Quarterly_Pelt = { 6, 314, 435, 76, 122, 0, 0 },
        Pattern_L_Quarterly_Point = { 6, 854, 156, 76, 132, 0, 0 },
        Pattern_L_Quarterly_Swallow = { 6, 236, 302, 76, 131, 0, 0 },
        Pattern_L_Quarterly_Tattered = { 6, 932, 156, 76, 132, 0, 0 },
        Pattern_L_Quarterly_Triple = { 6, 314, 302, 76, 131, 0, 0 },
        Pattern_L_Rootbound_Fringe = { 7, 302, 332, 76, 68, 0, 54 },
        Pattern_L_Rootbound_Pelt = { 7, 380, 332, 76, 68, 0, 54 },
        Pattern_L_Rootbound_Point = { 7, 156, 256, 76, 73, 0, 54 },
        Pattern_L_Rootbound_Swallow = { 7, 78, 256, 76, 74, 0, 54 },
        Pattern_L_Rootbound_Tattered = { 7, 854, 172, 76, 76, 0, 54 },
        Pattern_L_Rootbound_Triple = { 7, 776, 172, 76, 77, 0, 54 },
        Pattern_L_Saltire_Fringe = { 6, 622, 559, 76, 108, 0, 0 },
        Pattern_L_Saltire_Pelt = { 6, 700, 559, 76, 108, 0, 0 },
        Pattern_L_Saltire_Point = { 6, 778, 559, 76, 108, 0, 0 },
        Pattern_L_Saltire_Swallow = { 6, 856, 559, 76, 108, 0, 0 },
        Pattern_L_Saltire_Tattered = { 6, 934, 559, 76, 108, 0, 0 },
        Pattern_L_Saltire_Triple = { 6, 0, 678, 76, 108, 0, 0 },
        Pattern_L_Shell_Fringe = { 7, 662, 403, 76, 60, 0, 62 },
        Pattern_L_Shell_Pelt = { 7, 740, 403, 76, 60, 0, 62 },
        Pattern_L_Shell_Point = { 7, 752, 256, 76, 70, 0, 62 },
        Pattern_L_Shell_Swallow = { 7, 908, 256, 76, 69, 0, 62 },
        Pattern_L_Shell_Tattered = { 7, 830, 256, 76, 70, 0, 62 },
        Pattern_L_Shell_Triple = { 7, 0, 332, 76, 69, 0, 62 },
        Pattern_L_Spored_Fringe = { 6, 858, 435, 75, 117, 1, 5 },
        Pattern_L_Spored_Pelt = { 6, 935, 435, 75, 117, 1, 5 },
        Pattern_L_Spored_Point = { 6, 704, 435, 75, 118, 1, 5 },
        Pattern_L_Spored_Swallow = { 6, 0, 559, 75, 117, 1, 5 },
        Pattern_L_Spored_Tattered = { 6, 781, 435, 75, 118, 1, 5 },
        Pattern_L_Spored_Triple = { 6, 77, 559, 75, 116, 1, 5 },
        Pattern_L_Webbed_Fringe = { 6, 392, 435, 76, 122, 0, 0 },
        Pattern_L_Webbed_Pelt = { 6, 470, 435, 76, 122, 0, 0 },
        Pattern_L_Webbed_Point = { 6, 860, 302, 76, 123, 0, 0 },
        Pattern_L_Webbed_Swallow = { 6, 548, 435, 76, 122, 0, 0 },
        Pattern_L_Webbed_Tattered = { 6, 938, 302, 76, 123, 0, 0 },
        Pattern_L_Webbed_Triple = { 6, 626, 435, 76, 121, 0, 0 },
        Sigil_Alpha = { 5, 19, 521, 16, 16 },
        Sigil_Antlers = { 5, 37, 521, 16, 16 },
        Sigil_Arrowhead = { 5, 55, 521, 16, 16 },
        Sigil_Brood = { 5, 73, 521, 16, 16 },
        Sigil_Bulwark = { 5, 91, 521, 16, 16 },
        Sigil_Crow = { 5, 109, 521, 16, 16 },
        Sigil_Daggers = { 5, 127, 521, 16, 16 },
        Sigil_Eye = { 5, 145, 521, 16, 16 },
        Sigil_Frostmark = { 5, 163, 521, 16, 16 },
        Sigil_Grizzle = { 5, 181, 521, 16, 16 },
        Sigil_Hollow = { 5, 199, 521, 16, 16 },
        Sigil_Knuckle = { 5, 217, 521, 16, 16 },
        Sigil_Monarch = { 5, 235, 521, 16, 16 },
        Sigil_Moth = { 5, 253, 521, 16, 16 },
        Sigil_Raider = { 5, 271, 521, 16, 16 },
        Sigil_Raven = { 5, 289, 521, 16, 16 },
        Sigil_Toadstool = { 5, 307, 521, 16, 16 },
        Sigil_Tome = { 5, 325, 521, 16, 16 },
        Sigil_Troll = { 5, 343, 521, 16, 16 },
        Sigil_Turtle = { 5, 361, 521, 16, 16 },
        Sigil_Wolf = { 5, 379, 521, 16, 16 },
        Trim_E_Blight_Fringe = { 4, 406, 0, 56, 100 },
        Trim_E_Blight_Pelt = { 4, 464, 0, 56, 100 },
        Trim_E_Blight_Point = { 4, 522, 0, 56, 100 },
        Trim_E_Blight_Swallow = { 4, 580, 0, 56, 100 },
        Trim_E_Blight_Tattered = { 4, 638, 0, 56, 100 },
        Trim_E_Blight_Torn = { 4, 696, 0, 56, 100 },
        Trim_E_Blight_Triple = { 4, 754, 0, 56, 100 },
        Trim_E_Bone_Fringe = { 4, 812, 0, 56, 100 },
        Trim_E_Bone_Pelt = { 4, 870, 0, 56, 100 },
        Trim_E_Bone_Point = { 4, 928, 0, 56, 100 },
        Trim_E_Bone_Swallow = { 4, 0, 102, 56, 100 },
        Trim_E_Bone_Tattered = { 4, 58, 102, 56, 100 },
        Trim_E_Bone_Torn = { 4, 116, 102, 56, 100 },
        Trim_E_Bone_Triple = { 4, 174, 102, 56, 100 },
        Trim_E_Brass_Fringe = { 4, 232, 102, 56, 100 },
        Trim_E_Brass_Pelt = { 4, 290, 102, 56, 100 },
        Trim_E_Brass_Point = { 4, 348, 102, 56, 100 },
        Trim_E_Brass_Swallow = { 4, 406, 102, 56, 100 },
        Trim_E_Brass_Tattered = { 4, 464, 102, 56, 100 },
        Trim_E_Brass_Torn = { 4, 522, 102, 56, 100 },
        Trim_E_Brass_Triple = { 4, 580, 102, 56, 100 },
        Trim_E_Bronze_Fringe = { 4, 638, 102, 56, 100 },
        Trim_E_Bronze_Pelt = { 4, 696, 102, 56, 100 },
        Trim_E_Bronze_Point = { 4, 754, 102, 56, 100 },
        Trim_E_Bronze_Swallow = { 4, 812, 102, 56, 100 },
        Trim_E_Bronze_Tattered = { 4, 870, 102, 56, 100 },
        Trim_E_Bronze_Torn = { 4, 928, 102, 56, 100 },
        Trim_E_Bronze_Triple = { 4, 0, 204, 56, 100 },
        Trim_E_Gold_Fringe = { 4, 464, 204, 56, 100 },
        Trim_E_Gold_Pelt = { 4, 522, 204, 56, 100 },
        Trim_E_Gold_Point = { 4, 580, 204, 56, 100 },
        Trim_E_Gold_Swallow = { 4, 638, 204, 56, 100 },
        Trim_E_Gold_Tattered = { 4, 696, 204, 56, 100 },
        Trim_E_Gold_Torn = { 4, 754, 204, 56, 100 },
        Trim_E_Gold_Triple = { 4, 812, 204, 56, 100 },
        Trim_E_Iron_Fringe = { 4, 870, 204, 56, 100 },
        Trim_E_Iron_Pelt = { 4, 928, 204, 56, 100 },
        Trim_E_Iron_Point = { 4, 0, 306, 56, 100 },
        Trim_E_Iron_Swallow = { 4, 58, 306, 56, 100 },
        Trim_E_Iron_Tattered = { 4, 116, 306, 56, 100 },
        Trim_E_Iron_Torn = { 4, 174, 306, 56, 100 },
        Trim_E_Iron_Triple = { 4, 232, 306, 56, 100 },
        Trim_E_Silver_Fringe = { 4, 290, 306, 56, 100 },
        Trim_E_Silver_Pelt = { 4, 348, 306, 56, 100 },
        Trim_E_Silver_Point = { 4, 406, 306, 56, 100 },
        Trim_E_Silver_Swallow = { 4, 464, 306, 56, 100 },
        Trim_E_Silver_Tattered = { 4, 522, 306, 56, 100 },
        Trim_E_Silver_Torn = { 4, 580, 306, 56, 100 },
        Trim_E_Silver_Triple = { 4, 638, 306, 56, 100 },
        Trim_E_Thorn_Fringe = { 4, 696, 306, 56, 100 },
        Trim_E_Thorn_Pelt = { 4, 754, 306, 56, 100 },
        Trim_E_Thorn_Point = { 4, 812, 306, 56, 100 },
        Trim_E_Thorn_Swallow = { 4, 870, 306, 56, 100 },
        Trim_E_Thorn_Tattered = { 4, 928, 306, 56, 100 },
        Trim_E_Thorn_Torn = { 4, 0, 408, 56, 100 },
        Trim_E_Thorn_Triple = { 4, 58, 408, 56, 100 },
        Trim_LH_Blight_Fringe = { 2, 0, 0, 84, 172 },
        Trim_LH_Blight_Pelt = { 2, 86, 0, 84, 172 },
        Trim_LH_Blight_Point = { 2, 172, 0, 84, 172 },
        Trim_LH_Blight_Swallow = { 2, 258, 0, 84, 172 },
        Trim_LH_Blight_Tattered = { 2, 344, 0, 84, 172 },
        Trim_LH_Blight_Triple = { 2, 430, 0, 84, 172 },
        Trim_LH_Bone_Fringe = { 2, 516, 0, 84, 172 },
        Trim_LH_Bone_Pelt = { 2, 602, 0, 84, 172 },
        Trim_LH_Bone_Point = { 2, 688, 0, 84, 172 },
        Trim_LH_Bone_Swallow = { 2, 774, 0, 84, 172 },
        Trim_LH_Bone_Tattered = { 2, 860, 0, 84, 172 },
        Trim_LH_Bone_Triple = { 2, 0, 174, 84, 172 },
        Trim_LH_Brass_Fringe = { 2, 86, 174, 84, 172 },
        Trim_LH_Brass_Pelt = { 2, 172, 174, 84, 172 },
        Trim_LH_Brass_Point = { 2, 258, 174, 84, 172 },
        Trim_LH_Brass_Swallow = { 2, 344, 174, 84, 172 },
        Trim_LH_Brass_Tattered = { 2, 430, 174, 84, 172 },
        Trim_LH_Brass_Triple = { 2, 516, 174, 84, 172 },
        Trim_LH_Bronze_Fringe = { 2, 602, 174, 84, 172 },
        Trim_LH_Bronze_Pelt = { 2, 688, 174, 84, 172 },
        Trim_LH_Bronze_Point = { 2, 774, 174, 84, 172 },
        Trim_LH_Bronze_Swallow = { 2, 860, 174, 84, 172 },
        Trim_LH_Bronze_Tattered = { 2, 0, 348, 84, 172 },
        Trim_LH_Bronze_Triple = { 2, 86, 348, 84, 172 },
        Trim_LH_Gold_Fringe = { 2, 688, 348, 84, 172 },
        Trim_LH_Gold_Pelt = { 2, 774, 348, 84, 172 },
        Trim_LH_Gold_Point = { 2, 860, 348, 84, 172 },
        Trim_LH_Gold_Swallow = { 2, 0, 522, 84, 172 },
        Trim_LH_Gold_Tattered = { 2, 86, 522, 84, 172 },
        Trim_LH_Gold_Triple = { 2, 172, 522, 84, 172 },
        Trim_LH_Iron_Fringe = { 2, 258, 522, 84, 172 },
        Trim_LH_Iron_Pelt = { 2, 344, 522, 84, 172 },
        Trim_LH_Iron_Point = { 2, 430, 522, 84, 172 },
        Trim_LH_Iron_Swallow = { 2, 516, 522, 84, 172 },
        Trim_LH_Iron_Tattered = { 2, 602, 522, 84, 172 },
        Trim_LH_Iron_Triple = { 2, 688, 522, 84, 172 },
        Trim_LH_Silver_Fringe = { 2, 774, 522, 84, 172 },
        Trim_LH_Silver_Pelt = { 2, 860, 522, 84, 172 },
        Trim_LH_Silver_Point = { 2, 0, 696, 84, 172 },
        Trim_LH_Silver_Swallow = { 2, 86, 696, 84, 172 },
        Trim_LH_Silver_Tattered = { 2, 172, 696, 84, 172 },
        Trim_LH_Silver_Triple = { 2, 258, 696, 84, 172 },
        Trim_LH_Thorn_Fringe = { 2, 344, 696, 84, 172 },
        Trim_LH_Thorn_Pelt = { 2, 430, 696, 84, 172 },
        Trim_LH_Thorn_Point = { 2, 516, 696, 84, 172 },
        Trim_LH_Thorn_Swallow = { 2, 602, 696, 84, 172 },
        Trim_LH_Thorn_Tattered = { 2, 688, 696, 84, 172 },
        Trim_LH_Thorn_Triple = { 2, 774, 696, 84, 172 },
        Trim_L_Blight_Fringe = { 1, 516, 0, 84, 150 },
        Trim_L_Blight_Pelt = { 1, 602, 0, 84, 150 },
        Trim_L_Blight_Point = { 1, 688, 0, 84, 150 },
        Trim_L_Blight_Swallow = { 1, 774, 0, 84, 150 },
        Trim_L_Blight_Tattered = { 1, 860, 0, 84, 150 },
        Trim_L_Blight_Triple = { 1, 0, 152, 84, 150 },
        Trim_L_Bone_Fringe = { 1, 86, 152, 84, 150 },
        Trim_L_Bone_Pelt = { 1, 172, 152, 84, 150 },
        Trim_L_Bone_Point = { 1, 258, 152, 84, 150 },
        Trim_L_Bone_Swallow = { 1, 344, 152, 84, 150 },
        Trim_L_Bone_Tattered = { 1, 430, 152, 84, 150 },
        Trim_L_Bone_Triple = { 1, 516, 152, 84, 150 },
        Trim_L_Brass_Fringe = { 1, 602, 152, 84, 150 },
        Trim_L_Brass_Pelt = { 1, 688, 152, 84, 150 },
        Trim_L_Brass_Point = { 1, 774, 152, 84, 150 },
        Trim_L_Brass_Swallow = { 1, 860, 152, 84, 150 },
        Trim_L_Brass_Tattered = { 1, 0, 304, 84, 150 },
        Trim_L_Brass_Triple = { 1, 86, 304, 84, 150 },
        Trim_L_Bronze_Fringe = { 1, 172, 304, 84, 150 },
        Trim_L_Bronze_Pelt = { 1, 258, 304, 84, 150 },
        Trim_L_Bronze_Point = { 1, 344, 304, 84, 150 },
        Trim_L_Bronze_Swallow = { 1, 430, 304, 84, 150 },
        Trim_L_Bronze_Tattered = { 1, 516, 304, 84, 150 },
        Trim_L_Bronze_Triple = { 1, 602, 304, 84, 150 },
        Trim_L_Gold_Fringe = { 1, 258, 456, 84, 150 },
        Trim_L_Gold_Pelt = { 1, 344, 456, 84, 150 },
        Trim_L_Gold_Point = { 1, 430, 456, 84, 150 },
        Trim_L_Gold_Swallow = { 1, 516, 456, 84, 150 },
        Trim_L_Gold_Tattered = { 1, 602, 456, 84, 150 },
        Trim_L_Gold_Triple = { 1, 688, 456, 84, 150 },
        Trim_L_Iron_Fringe = { 1, 774, 456, 84, 150 },
        Trim_L_Iron_Pelt = { 1, 860, 456, 84, 150 },
        Trim_L_Iron_Point = { 1, 0, 608, 84, 150 },
        Trim_L_Iron_Swallow = { 1, 86, 608, 84, 150 },
        Trim_L_Iron_Tattered = { 1, 172, 608, 84, 150 },
        Trim_L_Iron_Triple = { 1, 258, 608, 84, 150 },
        Trim_L_Silver_Fringe = { 1, 344, 608, 84, 150 },
        Trim_L_Silver_Pelt = { 1, 430, 608, 84, 150 },
        Trim_L_Silver_Point = { 1, 516, 608, 84, 150 },
        Trim_L_Silver_Swallow = { 1, 602, 608, 84, 150 },
        Trim_L_Silver_Tattered = { 1, 688, 608, 84, 150 },
        Trim_L_Silver_Triple = { 1, 774, 608, 84, 150 },
        Trim_L_Thorn_Fringe = { 1, 860, 608, 84, 150 },
        Trim_L_Thorn_Pelt = { 1, 0, 760, 84, 150 },
        Trim_L_Thorn_Point = { 1, 86, 760, 84, 150 },
        Trim_L_Thorn_Swallow = { 1, 172, 760, 84, 150 },
        Trim_L_Thorn_Tattered = { 1, 258, 760, 84, 150 },
        Trim_L_Thorn_Triple = { 1, 344, 760, 84, 150 },
        Trim_T_Blight_Fringe = { 3, 372, 0, 60, 126 },
        Trim_T_Blight_Pelt = { 3, 434, 0, 60, 126 },
        Trim_T_Blight_Point = { 3, 496, 0, 60, 126 },
        Trim_T_Blight_Swallow = { 3, 558, 0, 60, 126 },
        Trim_T_Blight_Tattered = { 3, 620, 0, 60, 126 },
        Trim_T_Blight_Triple = { 3, 682, 0, 60, 126 },
        Trim_T_Bone_Fringe = { 3, 744, 0, 60, 126 },
        Trim_T_Bone_Pelt = { 3, 806, 0, 60, 126 },
        Trim_T_Bone_Point = { 3, 868, 0, 60, 126 },
        Trim_T_Bone_Swallow = { 3, 930, 0, 60, 126 },
        Trim_T_Bone_Tattered = { 3, 0, 128, 60, 126 },
        Trim_T_Bone_Triple = { 3, 62, 128, 60, 126 },
        Trim_T_Brass_Fringe = { 3, 124, 128, 60, 126 },
        Trim_T_Brass_Pelt = { 3, 186, 128, 60, 126 },
        Trim_T_Brass_Point = { 3, 248, 128, 60, 126 },
        Trim_T_Brass_Swallow = { 3, 310, 128, 60, 126 },
        Trim_T_Brass_Tattered = { 3, 372, 128, 60, 126 },
        Trim_T_Brass_Triple = { 3, 434, 128, 60, 126 },
        Trim_T_Bronze_Fringe = { 3, 496, 128, 60, 126 },
        Trim_T_Bronze_Pelt = { 3, 558, 128, 60, 126 },
        Trim_T_Bronze_Point = { 3, 620, 128, 60, 126 },
        Trim_T_Bronze_Swallow = { 3, 682, 128, 60, 126 },
        Trim_T_Bronze_Tattered = { 3, 744, 128, 60, 126 },
        Trim_T_Bronze_Triple = { 3, 806, 128, 60, 126 },
        Trim_T_Gold_Fringe = { 3, 248, 256, 60, 126 },
        Trim_T_Gold_Pelt = { 3, 310, 256, 60, 126 },
        Trim_T_Gold_Point = { 3, 372, 256, 60, 126 },
        Trim_T_Gold_Swallow = { 3, 434, 256, 60, 126 },
        Trim_T_Gold_Tattered = { 3, 496, 256, 60, 126 },
        Trim_T_Gold_Triple = { 3, 558, 256, 60, 126 },
        Trim_T_Iron_Fringe = { 3, 620, 256, 60, 126 },
        Trim_T_Iron_Pelt = { 3, 682, 256, 60, 126 },
        Trim_T_Iron_Point = { 3, 744, 256, 60, 126 },
        Trim_T_Iron_Swallow = { 3, 806, 256, 60, 126 },
        Trim_T_Iron_Tattered = { 3, 868, 256, 60, 126 },
        Trim_T_Iron_Triple = { 3, 930, 256, 60, 126 },
        Trim_T_Silver_Fringe = { 3, 0, 384, 60, 126 },
        Trim_T_Silver_Pelt = { 3, 62, 384, 60, 126 },
        Trim_T_Silver_Point = { 3, 124, 384, 60, 126 },
        Trim_T_Silver_Swallow = { 3, 186, 384, 60, 126 },
        Trim_T_Silver_Tattered = { 3, 248, 384, 60, 126 },
        Trim_T_Silver_Triple = { 3, 310, 384, 60, 126 },
        Trim_T_Thorn_Fringe = { 3, 372, 384, 60, 126 },
        Trim_T_Thorn_Pelt = { 3, 434, 384, 60, 126 },
        Trim_T_Thorn_Point = { 3, 496, 384, 60, 126 },
        Trim_T_Thorn_Swallow = { 3, 558, 384, 60, 126 },
        Trim_T_Thorn_Tattered = { 3, 620, 384, 60, 126 },
        Trim_T_Thorn_Triple = { 3, 682, 384, 60, 126 },
        UI_Badge = { 5, 0, 521, 17, 21 },
        UI_MeterFill = { 5, 409, 521, 6, 4 },
        UI_MeterTrack = { 5, 397, 521, 10, 8 },
        Charm_Bounty = { 10, 602, 928, 13, 26 },
        Charm_ElkHorn = { 10, 617, 928, 13, 26 },
        Charm_MawTooth = { 10, 632, 928, 13, 26 },
        Charm_OathRing = { 10, 647, 928, 13, 26 },
        Charm_Spindle = { 10, 662, 928, 13, 26 },
        Charm_Tally = { 10, 677, 928, 13, 26 },
        PatternGlow_E_Veined_Fringe = { 11, 726, 100, 52, 6, 1, 69 },
        PatternGlow_E_Veined_Pelt = { 11, 780, 100, 52, 6, 1, 68 },
        PatternGlow_E_Veined_Point = { 11, 140, 71, 52, 11, 1, 70 },
        PatternGlow_E_Veined_Swallow = { 11, 86, 71, 52, 14, 1, 65 },
        PatternGlow_E_Veined_Tattered = { 11, 0, 100, 52, 7, 1, 73 },
        PatternGlow_E_Veined_Torn = { 10, 430, 956, 51, 25, 1, 51 },
        PatternGlow_E_Veined_Triple = { 11, 834, 100, 52, 6, 1, 76 },
        PatternGlow_LH_Veined_Fringe = { 10, 664, 708, 70, 34, 0, 97 },
        PatternGlow_LH_Veined_Pelt = { 10, 736, 708, 70, 34, 0, 97 },
        PatternGlow_LH_Veined_Point = { 10, 352, 708, 70, 46, 0, 93 },
        PatternGlow_LH_Veined_Swallow = { 10, 808, 708, 70, 34, 0, 102 },
        PatternGlow_LH_Veined_Tattered = { 10, 880, 708, 70, 34, 0, 106 },
        PatternGlow_LH_Veined_Triple = { 10, 952, 708, 70, 34, 0, 106 },
        PatternGlow_L_Veined_Fringe = { 10, 0, 763, 70, 34, 0, 75 },
        PatternGlow_L_Veined_Pelt = { 10, 72, 763, 70, 34, 0, 75 },
        PatternGlow_L_Veined_Point = { 10, 424, 708, 70, 46, 0, 71 },
        PatternGlow_L_Veined_Swallow = { 10, 144, 763, 70, 34, 0, 80 },
        PatternGlow_L_Veined_Tattered = { 10, 216, 763, 70, 34, 0, 84 },
        PatternGlow_L_Veined_Triple = { 10, 288, 763, 70, 34, 0, 84 },
        Pattern_E_Knotted_Fringe = { 10, 216, 547, 54, 85, 0, 0 },
        Pattern_E_Knotted_Pelt = { 10, 382, 547, 54, 84, 0, 0 },
        Pattern_E_Knotted_Point = { 10, 922, 445, 54, 92, 0, 0 },
        Pattern_E_Knotted_Swallow = { 10, 754, 445, 54, 93, 0, 0 },
        Pattern_E_Knotted_Tattered = { 10, 810, 445, 54, 93, 0, 0 },
        Pattern_E_Knotted_Torn = { 10, 272, 547, 54, 85, 0, 0 },
        Pattern_E_Knotted_Triple = { 10, 866, 445, 54, 93, 0, 0 },
        Pattern_E_Veined_Fringe = { 10, 360, 763, 54, 34, 0, 51 },
        Pattern_E_Veined_Pelt = { 10, 416, 763, 54, 34, 0, 50 },
        Pattern_E_Veined_Point = { 10, 496, 708, 54, 43, 0, 50 },
        Pattern_E_Veined_Swallow = { 10, 608, 708, 54, 38, 0, 52 },
        Pattern_E_Veined_Tattered = { 10, 552, 708, 54, 39, 0, 53 },
        Pattern_E_Veined_Torn = { 10, 296, 708, 54, 49, 0, 37 },
        Pattern_E_Veined_Triple = { 10, 472, 763, 54, 34, 0, 58 },
        Pattern_E_Warded_Fringe = { 10, 546, 547, 54, 72, 0, 0 },
        Pattern_E_Warded_Pelt = { 10, 602, 547, 54, 72, 0, 0 },
        Pattern_E_Warded_Point = { 10, 658, 547, 54, 72, 0, 0 },
        Pattern_E_Warded_Swallow = { 10, 714, 547, 54, 72, 0, 0 },
        Pattern_E_Warded_Tattered = { 10, 770, 547, 54, 72, 0, 0 },
        Pattern_E_Warded_Torn = { 10, 956, 547, 54, 68, 0, 0 },
        Pattern_E_Warded_Triple = { 10, 826, 547, 54, 72, 0, 0 },
        Pattern_E_Wicker_Fringe = { 10, 438, 547, 52, 82, 1, 1 },
        Pattern_E_Wicker_Pelt = { 10, 492, 547, 52, 82, 1, 1 },
        Pattern_E_Wicker_Point = { 10, 0, 547, 52, 92, 1, 1 },
        Pattern_E_Wicker_Swallow = { 10, 54, 547, 52, 92, 1, 1 },
        Pattern_E_Wicker_Tattered = { 10, 108, 547, 52, 92, 1, 1 },
        Pattern_E_Wicker_Torn = { 10, 328, 547, 52, 85, 1, 1 },
        Pattern_E_Wicker_Triple = { 10, 162, 547, 52, 92, 1, 1 },
        Pattern_LH_Knotted_Fringe = { 9, 326, 456, 76, 144, 0, 0 },
        Pattern_LH_Knotted_Pelt = { 9, 404, 456, 76, 144, 0, 0 },
        Pattern_LH_Knotted_Point = { 8, 344, 696, 76, 154, 0, 0 },
        Pattern_LH_Knotted_Swallow = { 8, 732, 696, 76, 152, 0, 0 },
        Pattern_LH_Knotted_Tattered = { 8, 422, 696, 76, 154, 0, 0 },
        Pattern_LH_Knotted_Triple = { 8, 500, 696, 76, 153, 0, 0 },
        Pattern_LH_Veined_Fringe = { 10, 0, 708, 72, 53, 0, 91 },
        Pattern_LH_Veined_Pelt = { 10, 74, 708, 72, 53, 0, 91 },
        Pattern_LH_Veined_Point = { 10, 222, 641, 72, 60, 0, 91 },
        Pattern_LH_Veined_Swallow = { 10, 74, 641, 72, 64, 0, 87 },
        Pattern_LH_Veined_Tattered = { 10, 0, 641, 72, 65, 0, 88 },
        Pattern_LH_Veined_Triple = { 10, 370, 641, 72, 59, 0, 94 },
        Pattern_LH_Warded_Fringe = { 9, 636, 456, 76, 139, 0, 0 },
        Pattern_LH_Warded_Pelt = { 9, 714, 456, 76, 139, 0, 0 },
        Pattern_LH_Warded_Point = { 9, 792, 456, 76, 139, 0, 0 },
        Pattern_LH_Warded_Swallow = { 9, 870, 456, 76, 139, 0, 0 },
        Pattern_LH_Warded_Tattered = { 9, 948, 456, 76, 139, 0, 0 },
        Pattern_LH_Warded_Triple = { 9, 0, 608, 76, 139, 0, 0 },
        Pattern_LH_Wicker_Fringe = { 9, 482, 456, 75, 142, 1, 1 },
        Pattern_LH_Wicker_Pelt = { 9, 559, 456, 75, 142, 1, 1 },
        Pattern_LH_Wicker_Point = { 8, 578, 696, 75, 153, 1, 1 },
        Pattern_LH_Wicker_Swallow = { 9, 172, 456, 75, 150, 1, 1 },
        Pattern_LH_Wicker_Tattered = { 8, 655, 696, 75, 153, 1, 1 },
        Pattern_LH_Wicker_Triple = { 9, 249, 456, 75, 150, 1, 1 },
        Pattern_L_Knotted_Fringe = { 10, 682, 0, 76, 122, 0, 0 },
        Pattern_L_Knotted_Pelt = { 10, 760, 0, 76, 122, 0, 0 },
        Pattern_L_Knotted_Point = { 9, 156, 608, 76, 131, 0, 0 },
        Pattern_L_Knotted_Swallow = { 9, 234, 608, 76, 131, 0, 0 },
        Pattern_L_Knotted_Tattered = { 9, 78, 608, 76, 132, 0, 0 },
        Pattern_L_Knotted_Triple = { 9, 312, 608, 76, 131, 0, 0 },
        Pattern_L_Veined_Fringe = { 10, 148, 708, 72, 53, 0, 69 },
        Pattern_L_Veined_Pelt = { 10, 222, 708, 72, 53, 0, 69 },
        Pattern_L_Veined_Point = { 10, 296, 641, 72, 60, 0, 69 },
        Pattern_L_Veined_Swallow = { 10, 148, 641, 72, 64, 0, 65 },
        Pattern_L_Veined_Tattered = { 10, 882, 547, 72, 68, 0, 63 },
        Pattern_L_Veined_Triple = { 10, 444, 641, 72, 59, 0, 72 },
        Pattern_L_Warded_Fringe = { 10, 0, 128, 76, 111, 0, 0 },
        Pattern_L_Warded_Pelt = { 10, 78, 128, 76, 111, 0, 0 },
        Pattern_L_Warded_Point = { 10, 156, 128, 76, 111, 0, 0 },
        Pattern_L_Warded_Swallow = { 10, 234, 128, 76, 111, 0, 0 },
        Pattern_L_Warded_Tattered = { 10, 312, 128, 76, 111, 0, 0 },
        Pattern_L_Warded_Triple = { 10, 390, 128, 76, 111, 0, 0 },
        Pattern_L_Wicker_Fringe = { 10, 838, 0, 75, 121, 1, 1 },
        Pattern_L_Wicker_Pelt = { 10, 915, 0, 75, 121, 1, 1 },
        Pattern_L_Wicker_Point = { 9, 467, 608, 75, 130, 1, 1 },
        Pattern_L_Wicker_Swallow = { 9, 544, 608, 75, 130, 1, 1 },
        Pattern_L_Wicker_Tattered = { 9, 390, 608, 75, 131, 1, 1 },
        Pattern_L_Wicker_Triple = { 9, 621, 608, 75, 130, 1, 1 },
        Sigil_Beetle = { 11, 52, 19, 16, 16 },
        Sigil_Cairn = { 11, 70, 19, 16, 16 },
        Sigil_Greatsword = { 11, 88, 19, 16, 16 },
        Sigil_Hex = { 11, 106, 19, 16, 16 },
        Sigil_Knot = { 11, 124, 19, 16, 16 },
        Sigil_Maw = { 11, 142, 19, 16, 16 },
        Sigil_Poppet = { 11, 160, 19, 16, 16 },
        Sigil_Wheel = { 11, 178, 19, 16, 16 },
        TrimCorona_L_BlackSun_1 = { 10, 518, 641, 61, 59, 12, 25 },
        TrimCorona_L_BlackSun_2 = { 10, 581, 641, 61, 59, 12, 25 },
        TrimCorona_L_BlackSun_3 = { 10, 644, 641, 61, 59, 12, 25 },
        TrimCorona_L_BlackSun_4 = { 10, 707, 641, 61, 59, 12, 25 },
        TrimCorona_L_BlackSun_5 = { 10, 770, 641, 61, 59, 12, 25 },
        TrimCorona_L_BlackSun_6 = { 10, 833, 641, 61, 59, 12, 25 },
        TrimCorona_L_BlackSun_7 = { 10, 896, 641, 61, 59, 12, 25 },
        TrimCorona_L_BlackSun_8 = { 10, 959, 641, 61, 59, 12, 25 },
        TrimFlame_E_Dreadfire_Fringe_1 = { 11, 116, 88, 50, 10, 3, 81 },
        TrimFlame_E_Dreadfire_Fringe_2 = { 11, 168, 88, 50, 10, 3, 81 },
        TrimFlame_E_Dreadfire_Fringe_3 = { 11, 220, 88, 50, 10, 3, 81 },
        TrimFlame_E_Dreadfire_Fringe_4 = { 11, 272, 88, 50, 10, 3, 81 },
        TrimFlame_E_Dreadfire_Fringe_5 = { 11, 324, 88, 50, 10, 3, 81 },
        TrimFlame_E_Dreadfire_Fringe_6 = { 11, 376, 88, 50, 10, 3, 81 },
        TrimFlame_E_Dreadfire_Fringe_7 = { 11, 428, 88, 50, 10, 3, 81 },
        TrimFlame_E_Dreadfire_Fringe_8 = { 11, 480, 88, 50, 10, 3, 81 },
        TrimFlame_E_Dreadfire_Pelt_1 = { 11, 532, 88, 50, 10, 3, 80 },
        TrimFlame_E_Dreadfire_Pelt_2 = { 11, 584, 88, 50, 10, 3, 80 },
        TrimFlame_E_Dreadfire_Pelt_3 = { 11, 636, 88, 50, 10, 3, 80 },
        TrimFlame_E_Dreadfire_Pelt_4 = { 11, 688, 88, 50, 10, 3, 80 },
        TrimFlame_E_Dreadfire_Pelt_5 = { 11, 740, 88, 50, 10, 3, 80 },
        TrimFlame_E_Dreadfire_Pelt_6 = { 11, 792, 88, 50, 10, 3, 80 },
        TrimFlame_E_Dreadfire_Pelt_7 = { 11, 844, 88, 50, 10, 3, 80 },
        TrimFlame_E_Dreadfire_Pelt_8 = { 11, 896, 88, 50, 10, 3, 80 },
        TrimFlame_E_Dreadfire_Point_1 = { 10, 406, 983, 50, 20, 3, 79 },
        TrimFlame_E_Dreadfire_Point_2 = { 10, 458, 983, 50, 20, 3, 79 },
        TrimFlame_E_Dreadfire_Point_3 = { 10, 510, 983, 50, 20, 3, 79 },
        TrimFlame_E_Dreadfire_Point_4 = { 10, 562, 983, 50, 20, 3, 79 },
        TrimFlame_E_Dreadfire_Point_5 = { 10, 614, 983, 50, 20, 3, 79 },
        TrimFlame_E_Dreadfire_Point_6 = { 10, 666, 983, 50, 20, 3, 79 },
        TrimFlame_E_Dreadfire_Point_7 = { 10, 718, 983, 50, 20, 3, 79 },
        TrimFlame_E_Dreadfire_Point_8 = { 10, 770, 983, 50, 20, 3, 79 },
        TrimFlame_E_Dreadfire_Swallow_1 = { 10, 822, 983, 50, 19, 3, 78 },
        TrimFlame_E_Dreadfire_Swallow_2 = { 10, 874, 983, 50, 19, 3, 78 },
        TrimFlame_E_Dreadfire_Swallow_3 = { 10, 926, 983, 50, 19, 3, 78 },
        TrimFlame_E_Dreadfire_Swallow_4 = { 10, 0, 1005, 50, 19, 3, 78 },
        TrimFlame_E_Dreadfire_Swallow_5 = { 10, 52, 1005, 50, 19, 3, 78 },
        TrimFlame_E_Dreadfire_Swallow_6 = { 10, 104, 1005, 50, 19, 3, 78 },
        TrimFlame_E_Dreadfire_Swallow_7 = { 10, 156, 1005, 50, 19, 3, 78 },
        TrimFlame_E_Dreadfire_Swallow_8 = { 10, 208, 1005, 50, 19, 3, 78 },
        TrimFlame_E_Dreadfire_Tattered_1 = { 10, 724, 1005, 50, 17, 3, 82 },
        TrimFlame_E_Dreadfire_Tattered_2 = { 10, 776, 1005, 50, 17, 3, 82 },
        TrimFlame_E_Dreadfire_Tattered_3 = { 10, 828, 1005, 50, 17, 3, 82 },
        TrimFlame_E_Dreadfire_Tattered_4 = { 10, 880, 1005, 50, 17, 3, 82 },
        TrimFlame_E_Dreadfire_Tattered_5 = { 10, 932, 1005, 50, 17, 3, 82 },
        TrimFlame_E_Dreadfire_Tattered_6 = { 11, 0, 0, 50, 17, 3, 82 },
        TrimFlame_E_Dreadfire_Tattered_7 = { 11, 52, 0, 50, 17, 3, 82 },
        TrimFlame_E_Dreadfire_Tattered_8 = { 11, 104, 0, 50, 17, 3, 82 },
        TrimFlame_E_Dreadfire_Torn_1 = { 11, 948, 88, 7, 8, 40, 85 },
        TrimFlame_E_Dreadfire_Torn_2 = { 11, 957, 88, 7, 8, 40, 85 },
        TrimFlame_E_Dreadfire_Torn_3 = { 11, 966, 88, 7, 8, 40, 85 },
        TrimFlame_E_Dreadfire_Torn_4 = { 11, 975, 88, 7, 8, 40, 85 },
        TrimFlame_E_Dreadfire_Torn_5 = { 11, 984, 88, 7, 8, 40, 85 },
        TrimFlame_E_Dreadfire_Torn_6 = { 11, 993, 88, 7, 8, 40, 85 },
        TrimFlame_E_Dreadfire_Torn_7 = { 11, 1002, 88, 7, 8, 40, 85 },
        TrimFlame_E_Dreadfire_Torn_8 = { 11, 1011, 88, 7, 8, 40, 85 },
        TrimFlame_E_Dreadfire_Triple_1 = { 11, 620, 0, 50, 16, 3, 82 },
        TrimFlame_E_Dreadfire_Triple_2 = { 11, 672, 0, 50, 16, 3, 82 },
        TrimFlame_E_Dreadfire_Triple_3 = { 11, 724, 0, 50, 16, 3, 82 },
        TrimFlame_E_Dreadfire_Triple_4 = { 11, 776, 0, 50, 16, 3, 82 },
        TrimFlame_E_Dreadfire_Triple_5 = { 11, 828, 0, 50, 16, 3, 82 },
        TrimFlame_E_Dreadfire_Triple_6 = { 11, 880, 0, 50, 16, 3, 82 },
        TrimFlame_E_Dreadfire_Triple_7 = { 11, 932, 0, 50, 16, 3, 82 },
        TrimFlame_E_Dreadfire_Triple_8 = { 11, 0, 19, 50, 16, 3, 82 },
        TrimFlame_LH_Dreadfire_Fringe_1 = { 11, 196, 19, 84, 15, 0, 146 },
        TrimFlame_LH_Dreadfire_Fringe_2 = { 11, 282, 19, 84, 15, 0, 146 },
        TrimFlame_LH_Dreadfire_Fringe_3 = { 11, 368, 19, 84, 15, 0, 146 },
        TrimFlame_LH_Dreadfire_Fringe_4 = { 11, 454, 19, 84, 15, 0, 146 },
        TrimFlame_LH_Dreadfire_Fringe_5 = { 11, 540, 19, 84, 15, 0, 146 },
        TrimFlame_LH_Dreadfire_Fringe_6 = { 11, 626, 19, 84, 15, 0, 146 },
        TrimFlame_LH_Dreadfire_Fringe_7 = { 11, 712, 19, 84, 15, 0, 146 },
        TrimFlame_LH_Dreadfire_Fringe_8 = { 11, 798, 19, 84, 15, 0, 146 },
        TrimFlame_LH_Dreadfire_Pelt_1 = { 11, 884, 19, 84, 15, 0, 146 },
        TrimFlame_LH_Dreadfire_Pelt_2 = { 11, 0, 37, 84, 15, 0, 146 },
        TrimFlame_LH_Dreadfire_Pelt_3 = { 11, 86, 37, 84, 15, 0, 146 },
        TrimFlame_LH_Dreadfire_Pelt_4 = { 11, 172, 37, 84, 15, 0, 146 },
        TrimFlame_LH_Dreadfire_Pelt_5 = { 11, 258, 37, 84, 15, 0, 146 },
        TrimFlame_LH_Dreadfire_Pelt_6 = { 11, 344, 37, 84, 15, 0, 146 },
        TrimFlame_LH_Dreadfire_Pelt_7 = { 11, 430, 37, 84, 15, 0, 146 },
        TrimFlame_LH_Dreadfire_Pelt_8 = { 11, 516, 37, 84, 15, 0, 146 },
        TrimFlame_LH_Dreadfire_Point_1 = { 10, 528, 763, 84, 31, 0, 140 },
        TrimFlame_LH_Dreadfire_Point_2 = { 10, 614, 763, 84, 31, 0, 140 },
        TrimFlame_LH_Dreadfire_Point_3 = { 10, 700, 763, 84, 31, 0, 140 },
        TrimFlame_LH_Dreadfire_Point_4 = { 10, 786, 763, 84, 31, 0, 140 },
        TrimFlame_LH_Dreadfire_Point_5 = { 10, 872, 763, 84, 31, 0, 140 },
        TrimFlame_LH_Dreadfire_Point_6 = { 10, 0, 799, 84, 31, 0, 140 },
        TrimFlame_LH_Dreadfire_Point_7 = { 10, 86, 799, 84, 31, 0, 140 },
        TrimFlame_LH_Dreadfire_Point_8 = { 10, 172, 799, 84, 31, 0, 140 },
        TrimFlame_LH_Dreadfire_Swallow_1 = { 10, 258, 799, 84, 31, 0, 140 },
        TrimFlame_LH_Dreadfire_Swallow_2 = { 10, 344, 799, 84, 31, 0, 140 },
        TrimFlame_LH_Dreadfire_Swallow_3 = { 10, 430, 799, 84, 31, 0, 140 },
        TrimFlame_LH_Dreadfire_Swallow_4 = { 10, 516, 799, 84, 31, 0, 140 },
        TrimFlame_LH_Dreadfire_Swallow_5 = { 10, 602, 799, 84, 31, 0, 140 },
        TrimFlame_LH_Dreadfire_Swallow_6 = { 10, 688, 799, 84, 31, 0, 140 },
        TrimFlame_LH_Dreadfire_Swallow_7 = { 10, 774, 799, 84, 31, 0, 140 },
        TrimFlame_LH_Dreadfire_Swallow_8 = { 10, 860, 799, 84, 31, 0, 140 },
        TrimFlame_LH_Dreadfire_Tattered_1 = { 10, 692, 928, 84, 25, 0, 146 },
        TrimFlame_LH_Dreadfire_Tattered_2 = { 10, 778, 928, 84, 25, 0, 146 },
        TrimFlame_LH_Dreadfire_Tattered_3 = { 10, 864, 928, 84, 25, 0, 146 },
        TrimFlame_LH_Dreadfire_Tattered_4 = { 10, 0, 956, 84, 25, 0, 146 },
        TrimFlame_LH_Dreadfire_Tattered_5 = { 10, 86, 956, 84, 25, 0, 146 },
        TrimFlame_LH_Dreadfire_Tattered_6 = { 10, 172, 956, 84, 25, 0, 146 },
        TrimFlame_LH_Dreadfire_Tattered_7 = { 10, 258, 956, 84, 25, 0, 146 },
        TrimFlame_LH_Dreadfire_Tattered_8 = { 10, 344, 956, 84, 25, 0, 146 },
        TrimFlame_LH_Dreadfire_Triple_1 = { 10, 172, 898, 84, 26, 0, 144 },
        TrimFlame_LH_Dreadfire_Triple_2 = { 10, 258, 898, 84, 26, 0, 144 },
        TrimFlame_LH_Dreadfire_Triple_3 = { 10, 344, 898, 84, 26, 0, 144 },
        TrimFlame_LH_Dreadfire_Triple_4 = { 10, 430, 898, 84, 26, 0, 144 },
        TrimFlame_LH_Dreadfire_Triple_5 = { 10, 516, 898, 84, 26, 0, 144 },
        TrimFlame_LH_Dreadfire_Triple_6 = { 10, 602, 898, 84, 26, 0, 144 },
        TrimFlame_LH_Dreadfire_Triple_7 = { 10, 688, 898, 84, 26, 0, 144 },
        TrimFlame_LH_Dreadfire_Triple_8 = { 10, 774, 898, 84, 26, 0, 144 },
        TrimFlame_L_Dreadfire_Fringe_1 = { 11, 602, 37, 84, 15, 0, 124 },
        TrimFlame_L_Dreadfire_Fringe_2 = { 11, 688, 37, 84, 15, 0, 124 },
        TrimFlame_L_Dreadfire_Fringe_3 = { 11, 774, 37, 84, 15, 0, 124 },
        TrimFlame_L_Dreadfire_Fringe_4 = { 11, 860, 37, 84, 15, 0, 124 },
        TrimFlame_L_Dreadfire_Fringe_5 = { 11, 0, 54, 84, 15, 0, 124 },
        TrimFlame_L_Dreadfire_Fringe_6 = { 11, 86, 54, 84, 15, 0, 124 },
        TrimFlame_L_Dreadfire_Fringe_7 = { 11, 172, 54, 84, 15, 0, 124 },
        TrimFlame_L_Dreadfire_Fringe_8 = { 11, 258, 54, 84, 15, 0, 124 },
        TrimFlame_L_Dreadfire_Pelt_1 = { 11, 344, 54, 84, 15, 0, 124 },
        TrimFlame_L_Dreadfire_Pelt_2 = { 11, 430, 54, 84, 15, 0, 124 },
        TrimFlame_L_Dreadfire_Pelt_3 = { 11, 516, 54, 84, 15, 0, 124 },
        TrimFlame_L_Dreadfire_Pelt_4 = { 11, 602, 54, 84, 15, 0, 124 },
        TrimFlame_L_Dreadfire_Pelt_5 = { 11, 688, 54, 84, 15, 0, 124 },
        TrimFlame_L_Dreadfire_Pelt_6 = { 11, 774, 54, 84, 15, 0, 124 },
        TrimFlame_L_Dreadfire_Pelt_7 = { 11, 860, 54, 84, 15, 0, 124 },
        TrimFlame_L_Dreadfire_Pelt_8 = { 11, 0, 71, 84, 15, 0, 124 },
        TrimFlame_L_Dreadfire_Point_1 = { 10, 0, 832, 84, 31, 0, 118 },
        TrimFlame_L_Dreadfire_Point_2 = { 10, 86, 832, 84, 31, 0, 118 },
        TrimFlame_L_Dreadfire_Point_3 = { 10, 172, 832, 84, 31, 0, 118 },
        TrimFlame_L_Dreadfire_Point_4 = { 10, 258, 832, 84, 31, 0, 118 },
        TrimFlame_L_Dreadfire_Point_5 = { 10, 344, 832, 84, 31, 0, 118 },
        TrimFlame_L_Dreadfire_Point_6 = { 10, 430, 832, 84, 31, 0, 118 },
        TrimFlame_L_Dreadfire_Point_7 = { 10, 516, 832, 84, 31, 0, 118 },
        TrimFlame_L_Dreadfire_Point_8 = { 10, 602, 832, 84, 31, 0, 118 },
        TrimFlame_L_Dreadfire_Swallow_1 = { 10, 688, 832, 84, 31, 0, 118 },
        TrimFlame_L_Dreadfire_Swallow_2 = { 10, 774, 832, 84, 31, 0, 118 },
        TrimFlame_L_Dreadfire_Swallow_3 = { 10, 860, 832, 84, 31, 0, 118 },
        TrimFlame_L_Dreadfire_Swallow_4 = { 10, 0, 865, 84, 31, 0, 118 },
        TrimFlame_L_Dreadfire_Swallow_5 = { 10, 86, 865, 84, 31, 0, 118 },
        TrimFlame_L_Dreadfire_Swallow_6 = { 10, 172, 865, 84, 31, 0, 118 },
        TrimFlame_L_Dreadfire_Swallow_7 = { 10, 258, 865, 84, 31, 0, 118 },
        TrimFlame_L_Dreadfire_Swallow_8 = { 10, 344, 865, 84, 31, 0, 118 },
        TrimFlame_L_Dreadfire_Tattered_1 = { 10, 430, 865, 84, 28, 0, 121 },
        TrimFlame_L_Dreadfire_Tattered_2 = { 10, 516, 865, 84, 28, 0, 121 },
        TrimFlame_L_Dreadfire_Tattered_3 = { 10, 602, 865, 84, 28, 0, 121 },
        TrimFlame_L_Dreadfire_Tattered_4 = { 10, 688, 865, 84, 28, 0, 121 },
        TrimFlame_L_Dreadfire_Tattered_5 = { 10, 774, 865, 84, 28, 0, 121 },
        TrimFlame_L_Dreadfire_Tattered_6 = { 10, 860, 865, 84, 28, 0, 121 },
        TrimFlame_L_Dreadfire_Tattered_7 = { 10, 0, 898, 84, 28, 0, 121 },
        TrimFlame_L_Dreadfire_Tattered_8 = { 10, 86, 898, 84, 28, 0, 121 },
        TrimFlame_L_Dreadfire_Triple_1 = { 10, 860, 898, 84, 26, 0, 122 },
        TrimFlame_L_Dreadfire_Triple_2 = { 10, 0, 928, 84, 26, 0, 122 },
        TrimFlame_L_Dreadfire_Triple_3 = { 10, 86, 928, 84, 26, 0, 122 },
        TrimFlame_L_Dreadfire_Triple_4 = { 10, 172, 928, 84, 26, 0, 122 },
        TrimFlame_L_Dreadfire_Triple_5 = { 10, 258, 928, 84, 26, 0, 122 },
        TrimFlame_L_Dreadfire_Triple_6 = { 10, 344, 928, 84, 26, 0, 122 },
        TrimFlame_L_Dreadfire_Triple_7 = { 10, 430, 928, 84, 26, 0, 122 },
        TrimFlame_L_Dreadfire_Triple_8 = { 10, 516, 928, 84, 26, 0, 122 },
        TrimFlame_T_Dreadfire_Fringe_1 = { 11, 194, 71, 56, 10, 2, 102 },
        TrimFlame_T_Dreadfire_Fringe_2 = { 11, 252, 71, 56, 10, 2, 102 },
        TrimFlame_T_Dreadfire_Fringe_3 = { 11, 310, 71, 56, 10, 2, 102 },
        TrimFlame_T_Dreadfire_Fringe_4 = { 11, 368, 71, 56, 10, 2, 102 },
        TrimFlame_T_Dreadfire_Fringe_5 = { 11, 426, 71, 56, 10, 2, 102 },
        TrimFlame_T_Dreadfire_Fringe_6 = { 11, 484, 71, 56, 10, 2, 102 },
        TrimFlame_T_Dreadfire_Fringe_7 = { 11, 542, 71, 56, 10, 2, 102 },
        TrimFlame_T_Dreadfire_Fringe_8 = { 11, 600, 71, 56, 10, 2, 102 },
        TrimFlame_T_Dreadfire_Pelt_1 = { 11, 658, 71, 56, 10, 2, 100 },
        TrimFlame_T_Dreadfire_Pelt_2 = { 11, 716, 71, 56, 10, 2, 100 },
        TrimFlame_T_Dreadfire_Pelt_3 = { 11, 774, 71, 56, 10, 2, 100 },
        TrimFlame_T_Dreadfire_Pelt_4 = { 11, 832, 71, 56, 10, 2, 100 },
        TrimFlame_T_Dreadfire_Pelt_5 = { 11, 890, 71, 56, 10, 2, 100 },
        TrimFlame_T_Dreadfire_Pelt_6 = { 11, 948, 71, 56, 10, 2, 100 },
        TrimFlame_T_Dreadfire_Pelt_7 = { 11, 0, 88, 56, 10, 2, 100 },
        TrimFlame_T_Dreadfire_Pelt_8 = { 11, 58, 88, 56, 10, 2, 100 },
        TrimFlame_T_Dreadfire_Point_1 = { 10, 483, 956, 56, 21, 2, 101 },
        TrimFlame_T_Dreadfire_Point_2 = { 10, 541, 956, 56, 21, 2, 101 },
        TrimFlame_T_Dreadfire_Point_3 = { 10, 599, 956, 56, 21, 2, 101 },
        TrimFlame_T_Dreadfire_Point_4 = { 10, 657, 956, 56, 21, 2, 101 },
        TrimFlame_T_Dreadfire_Point_5 = { 10, 715, 956, 56, 21, 2, 101 },
        TrimFlame_T_Dreadfire_Point_6 = { 10, 773, 956, 56, 21, 2, 101 },
        TrimFlame_T_Dreadfire_Point_7 = { 10, 831, 956, 56, 21, 2, 101 },
        TrimFlame_T_Dreadfire_Point_8 = { 10, 889, 956, 56, 21, 2, 101 },
        TrimFlame_T_Dreadfire_Swallow_1 = { 10, 947, 956, 56, 20, 2, 101 },
        TrimFlame_T_Dreadfire_Swallow_2 = { 10, 0, 983, 56, 20, 2, 101 },
        TrimFlame_T_Dreadfire_Swallow_3 = { 10, 58, 983, 56, 20, 2, 101 },
        TrimFlame_T_Dreadfire_Swallow_4 = { 10, 116, 983, 56, 20, 2, 101 },
        TrimFlame_T_Dreadfire_Swallow_5 = { 10, 174, 983, 56, 20, 2, 101 },
        TrimFlame_T_Dreadfire_Swallow_6 = { 10, 232, 983, 56, 20, 2, 101 },
        TrimFlame_T_Dreadfire_Swallow_7 = { 10, 290, 983, 56, 20, 2, 101 },
        TrimFlame_T_Dreadfire_Swallow_8 = { 10, 348, 983, 56, 20, 2, 101 },
        TrimFlame_T_Dreadfire_Tattered_1 = { 10, 260, 1005, 56, 18, 2, 104 },
        TrimFlame_T_Dreadfire_Tattered_2 = { 10, 318, 1005, 56, 18, 2, 104 },
        TrimFlame_T_Dreadfire_Tattered_3 = { 10, 376, 1005, 56, 18, 2, 104 },
        TrimFlame_T_Dreadfire_Tattered_4 = { 10, 434, 1005, 56, 18, 2, 104 },
        TrimFlame_T_Dreadfire_Tattered_5 = { 10, 492, 1005, 56, 18, 2, 104 },
        TrimFlame_T_Dreadfire_Tattered_6 = { 10, 550, 1005, 56, 18, 2, 104 },
        TrimFlame_T_Dreadfire_Tattered_7 = { 10, 608, 1005, 56, 18, 2, 104 },
        TrimFlame_T_Dreadfire_Tattered_8 = { 10, 666, 1005, 56, 18, 2, 104 },
        TrimFlame_T_Dreadfire_Triple_1 = { 11, 156, 0, 56, 16, 2, 105 },
        TrimFlame_T_Dreadfire_Triple_2 = { 11, 214, 0, 56, 16, 2, 105 },
        TrimFlame_T_Dreadfire_Triple_3 = { 11, 272, 0, 56, 16, 2, 105 },
        TrimFlame_T_Dreadfire_Triple_4 = { 11, 330, 0, 56, 16, 2, 105 },
        TrimFlame_T_Dreadfire_Triple_5 = { 11, 388, 0, 56, 16, 2, 105 },
        TrimFlame_T_Dreadfire_Triple_6 = { 11, 446, 0, 56, 16, 2, 105 },
        TrimFlame_T_Dreadfire_Triple_7 = { 11, 504, 0, 56, 16, 2, 105 },
        TrimFlame_T_Dreadfire_Triple_8 = { 11, 562, 0, 56, 16, 2, 105 },
        TrimGlint_E_BlackSun_Fringe = { 10, 468, 128, 56, 100 },
        TrimGlint_E_BlackSun_Pelt = { 10, 526, 128, 56, 100 },
        TrimGlint_E_BlackSun_Point = { 10, 584, 128, 56, 100 },
        TrimGlint_E_BlackSun_Swallow = { 10, 642, 128, 56, 100 },
        TrimGlint_E_BlackSun_Tattered = { 10, 700, 128, 56, 100 },
        TrimGlint_E_BlackSun_Torn = { 10, 758, 128, 56, 100 },
        TrimGlint_E_BlackSun_Triple = { 10, 816, 128, 56, 100 },
        TrimGlint_LH_BlackSun_Fringe = { 8, 0, 0, 84, 172 },
        TrimGlint_LH_BlackSun_Pelt = { 8, 86, 0, 84, 172 },
        TrimGlint_LH_BlackSun_Point = { 8, 172, 0, 84, 172 },
        TrimGlint_LH_BlackSun_Swallow = { 8, 258, 0, 84, 172 },
        TrimGlint_LH_BlackSun_Tattered = { 8, 344, 0, 84, 172 },
        TrimGlint_LH_BlackSun_Triple = { 8, 430, 0, 84, 172 },
        TrimGlint_L_BlackSun_Fringe = { 8, 810, 696, 84, 150 },
        TrimGlint_L_BlackSun_Pelt = { 8, 896, 696, 84, 150 },
        TrimGlint_L_BlackSun_Point = { 8, 0, 870, 84, 150 },
        TrimGlint_L_BlackSun_Swallow = { 8, 86, 870, 84, 150 },
        TrimGlint_L_BlackSun_Tattered = { 8, 172, 870, 84, 150 },
        TrimGlint_L_BlackSun_Triple = { 8, 258, 870, 84, 150 },
        TrimGlint_T_BlackSun_Fringe = { 9, 698, 608, 60, 126 },
        TrimGlint_T_BlackSun_Pelt = { 9, 760, 608, 60, 126 },
        TrimGlint_T_BlackSun_Point = { 9, 822, 608, 60, 126 },
        TrimGlint_T_BlackSun_Swallow = { 9, 884, 608, 60, 126 },
        TrimGlint_T_BlackSun_Tattered = { 9, 946, 608, 60, 126 },
        TrimGlint_T_BlackSun_Triple = { 9, 0, 749, 60, 126 },
        TrimGlow_E_Dreadfire_Fringe = { 10, 874, 128, 56, 100 },
        TrimGlow_E_Dreadfire_Pelt = { 10, 932, 128, 56, 100 },
        TrimGlow_E_Dreadfire_Point = { 10, 0, 241, 56, 100 },
        TrimGlow_E_Dreadfire_Swallow = { 10, 58, 241, 56, 100 },
        TrimGlow_E_Dreadfire_Tattered = { 10, 116, 241, 56, 100 },
        TrimGlow_E_Dreadfire_Torn = { 10, 174, 241, 56, 100 },
        TrimGlow_E_Dreadfire_Triple = { 10, 232, 241, 56, 100 },
        TrimGlow_E_Molten_Fringe = { 10, 290, 241, 56, 100 },
        TrimGlow_E_Molten_Pelt = { 10, 348, 241, 56, 100 },
        TrimGlow_E_Molten_Point = { 10, 406, 241, 56, 100 },
        TrimGlow_E_Molten_Swallow = { 10, 464, 241, 56, 100 },
        TrimGlow_E_Molten_Tattered = { 10, 522, 241, 56, 100 },
        TrimGlow_E_Molten_Torn = { 10, 580, 241, 56, 100 },
        TrimGlow_E_Molten_Triple = { 10, 638, 241, 56, 100 },
        TrimGlow_LH_Dreadfire_Fringe = { 8, 516, 0, 84, 172 },
        TrimGlow_LH_Dreadfire_Pelt = { 8, 602, 0, 84, 172 },
        TrimGlow_LH_Dreadfire_Point = { 8, 688, 0, 84, 172 },
        TrimGlow_LH_Dreadfire_Swallow = { 8, 774, 0, 84, 172 },
        TrimGlow_LH_Dreadfire_Tattered = { 8, 860, 0, 84, 172 },
        TrimGlow_LH_Dreadfire_Triple = { 8, 0, 174, 84, 172 },
        TrimGlow_LH_Molten_Fringe = { 8, 86, 174, 84, 172 },
        TrimGlow_LH_Molten_Pelt = { 8, 172, 174, 84, 172 },
        TrimGlow_LH_Molten_Point = { 8, 258, 174, 84, 172 },
        TrimGlow_LH_Molten_Swallow = { 8, 344, 174, 84, 172 },
        TrimGlow_LH_Molten_Tattered = { 8, 430, 174, 84, 172 },
        TrimGlow_LH_Molten_Triple = { 8, 516, 174, 84, 172 },
        TrimGlow_L_Dreadfire_Fringe = { 8, 344, 870, 84, 150 },
        TrimGlow_L_Dreadfire_Pelt = { 8, 430, 870, 84, 150 },
        TrimGlow_L_Dreadfire_Point = { 8, 516, 870, 84, 150 },
        TrimGlow_L_Dreadfire_Swallow = { 8, 602, 870, 84, 150 },
        TrimGlow_L_Dreadfire_Tattered = { 8, 688, 870, 84, 150 },
        TrimGlow_L_Dreadfire_Triple = { 8, 774, 870, 84, 150 },
        TrimGlow_L_Molten_Fringe = { 8, 860, 870, 84, 150 },
        TrimGlow_L_Molten_Pelt = { 9, 0, 0, 84, 150 },
        TrimGlow_L_Molten_Point = { 9, 86, 0, 84, 150 },
        TrimGlow_L_Molten_Swallow = { 9, 172, 0, 84, 150 },
        TrimGlow_L_Molten_Tattered = { 9, 258, 0, 84, 150 },
        TrimGlow_L_Molten_Triple = { 9, 344, 0, 84, 150 },
        TrimGlow_T_Dreadfire_Fringe = { 9, 62, 749, 60, 126 },
        TrimGlow_T_Dreadfire_Pelt = { 9, 124, 749, 60, 126 },
        TrimGlow_T_Dreadfire_Point = { 9, 186, 749, 60, 126 },
        TrimGlow_T_Dreadfire_Swallow = { 9, 248, 749, 60, 126 },
        TrimGlow_T_Dreadfire_Tattered = { 9, 310, 749, 60, 126 },
        TrimGlow_T_Dreadfire_Triple = { 9, 372, 749, 60, 126 },
        TrimGlow_T_Molten_Fringe = { 9, 434, 749, 60, 126 },
        TrimGlow_T_Molten_Pelt = { 9, 496, 749, 60, 126 },
        TrimGlow_T_Molten_Point = { 9, 558, 749, 60, 126 },
        TrimGlow_T_Molten_Swallow = { 9, 620, 749, 60, 126 },
        TrimGlow_T_Molten_Tattered = { 9, 682, 749, 60, 126 },
        TrimGlow_T_Molten_Triple = { 9, 744, 749, 60, 126 },
        TrimTop_L_Dreadfire_1 = { 11, 54, 100, 82, 6, 1, 0 },
        TrimTop_L_Dreadfire_2 = { 11, 138, 100, 82, 6, 1, 0 },
        TrimTop_L_Dreadfire_3 = { 11, 222, 100, 82, 6, 1, 0 },
        TrimTop_L_Dreadfire_4 = { 11, 306, 100, 82, 6, 1, 0 },
        TrimTop_L_Dreadfire_5 = { 11, 390, 100, 82, 6, 1, 0 },
        TrimTop_L_Dreadfire_6 = { 11, 474, 100, 82, 6, 1, 0 },
        TrimTop_L_Dreadfire_7 = { 11, 558, 100, 82, 6, 1, 0 },
        TrimTop_L_Dreadfire_8 = { 11, 642, 100, 82, 6, 1, 0 },
        Trim_E_BlackSun_Fringe = { 10, 696, 241, 56, 100 },
        Trim_E_BlackSun_Pelt = { 10, 754, 241, 56, 100 },
        Trim_E_BlackSun_Point = { 10, 812, 241, 56, 100 },
        Trim_E_BlackSun_Swallow = { 10, 870, 241, 56, 100 },
        Trim_E_BlackSun_Tattered = { 10, 928, 241, 56, 100 },
        Trim_E_BlackSun_Torn = { 10, 0, 343, 56, 100 },
        Trim_E_BlackSun_Triple = { 10, 58, 343, 56, 100 },
        Trim_E_Dreadfire_Fringe = { 10, 116, 343, 56, 100 },
        Trim_E_Dreadfire_Pelt = { 10, 174, 343, 56, 100 },
        Trim_E_Dreadfire_Point = { 10, 232, 343, 56, 100 },
        Trim_E_Dreadfire_Swallow = { 10, 290, 343, 56, 100 },
        Trim_E_Dreadfire_Tattered = { 10, 348, 343, 56, 100 },
        Trim_E_Dreadfire_Torn = { 10, 406, 343, 56, 100 },
        Trim_E_Dreadfire_Triple = { 10, 464, 343, 56, 100 },
        Trim_E_Molten_Fringe = { 10, 522, 343, 56, 100 },
        Trim_E_Molten_Pelt = { 10, 580, 343, 56, 100 },
        Trim_E_Molten_Point = { 10, 638, 343, 56, 100 },
        Trim_E_Molten_Swallow = { 10, 696, 343, 56, 100 },
        Trim_E_Molten_Tattered = { 10, 754, 343, 56, 100 },
        Trim_E_Molten_Torn = { 10, 812, 343, 56, 100 },
        Trim_E_Molten_Triple = { 10, 870, 343, 56, 100 },
        Trim_E_Ore_Fringe = { 10, 928, 343, 56, 100 },
        Trim_E_Ore_Pelt = { 10, 0, 445, 56, 100 },
        Trim_E_Ore_Point = { 10, 58, 445, 56, 100 },
        Trim_E_Ore_Swallow = { 10, 116, 445, 56, 100 },
        Trim_E_Ore_Tattered = { 10, 174, 445, 56, 100 },
        Trim_E_Ore_Torn = { 10, 232, 445, 56, 100 },
        Trim_E_Ore_Triple = { 10, 290, 445, 56, 100 },
        Trim_E_Wicker_Fringe = { 10, 348, 445, 56, 100 },
        Trim_E_Wicker_Pelt = { 10, 406, 445, 56, 100 },
        Trim_E_Wicker_Point = { 10, 464, 445, 56, 100 },
        Trim_E_Wicker_Swallow = { 10, 522, 445, 56, 100 },
        Trim_E_Wicker_Tattered = { 10, 580, 445, 56, 100 },
        Trim_E_Wicker_Torn = { 10, 638, 445, 56, 100 },
        Trim_E_Wicker_Triple = { 10, 696, 445, 56, 100 },
        Trim_LH_BlackSun_Fringe = { 8, 602, 174, 84, 172 },
        Trim_LH_BlackSun_Pelt = { 8, 688, 174, 84, 172 },
        Trim_LH_BlackSun_Point = { 8, 774, 174, 84, 172 },
        Trim_LH_BlackSun_Swallow = { 8, 860, 174, 84, 172 },
        Trim_LH_BlackSun_Tattered = { 8, 0, 348, 84, 172 },
        Trim_LH_BlackSun_Triple = { 8, 86, 348, 84, 172 },
        Trim_LH_Dreadfire_Fringe = { 8, 172, 348, 84, 172 },
        Trim_LH_Dreadfire_Pelt = { 8, 258, 348, 84, 172 },
        Trim_LH_Dreadfire_Point = { 8, 344, 348, 84, 172 },
        Trim_LH_Dreadfire_Swallow = { 8, 430, 348, 84, 172 },
        Trim_LH_Dreadfire_Tattered = { 8, 516, 348, 84, 172 },
        Trim_LH_Dreadfire_Triple = { 8, 602, 348, 84, 172 },
        Trim_LH_Molten_Fringe = { 8, 688, 348, 84, 172 },
        Trim_LH_Molten_Pelt = { 8, 774, 348, 84, 172 },
        Trim_LH_Molten_Point = { 8, 860, 348, 84, 172 },
        Trim_LH_Molten_Swallow = { 8, 0, 522, 84, 172 },
        Trim_LH_Molten_Tattered = { 8, 86, 522, 84, 172 },
        Trim_LH_Molten_Triple = { 8, 172, 522, 84, 172 },
        Trim_LH_Ore_Fringe = { 8, 258, 522, 84, 172 },
        Trim_LH_Ore_Pelt = { 8, 344, 522, 84, 172 },
        Trim_LH_Ore_Point = { 8, 430, 522, 84, 172 },
        Trim_LH_Ore_Swallow = { 8, 516, 522, 84, 172 },
        Trim_LH_Ore_Tattered = { 8, 602, 522, 84, 172 },
        Trim_LH_Ore_Triple = { 8, 688, 522, 84, 172 },
        Trim_LH_Wicker_Fringe = { 8, 774, 522, 84, 172 },
        Trim_LH_Wicker_Pelt = { 8, 860, 522, 84, 172 },
        Trim_LH_Wicker_Point = { 8, 0, 696, 84, 172 },
        Trim_LH_Wicker_Swallow = { 8, 86, 696, 84, 172 },
        Trim_LH_Wicker_Tattered = { 8, 172, 696, 84, 172 },
        Trim_LH_Wicker_Triple = { 8, 258, 696, 84, 172 },
        Trim_L_BlackSun_Fringe = { 9, 430, 0, 84, 150 },
        Trim_L_BlackSun_Pelt = { 9, 516, 0, 84, 150 },
        Trim_L_BlackSun_Point = { 9, 602, 0, 84, 150 },
        Trim_L_BlackSun_Swallow = { 9, 688, 0, 84, 150 },
        Trim_L_BlackSun_Tattered = { 9, 774, 0, 84, 150 },
        Trim_L_BlackSun_Triple = { 9, 860, 0, 84, 150 },
        Trim_L_Dreadfire_Fringe = { 9, 0, 152, 84, 150 },
        Trim_L_Dreadfire_Pelt = { 9, 86, 152, 84, 150 },
        Trim_L_Dreadfire_Point = { 9, 172, 152, 84, 150 },
        Trim_L_Dreadfire_Swallow = { 9, 258, 152, 84, 150 },
        Trim_L_Dreadfire_Tattered = { 9, 344, 152, 84, 150 },
        Trim_L_Dreadfire_Triple = { 9, 430, 152, 84, 150 },
        Trim_L_Molten_Fringe = { 9, 516, 152, 84, 150 },
        Trim_L_Molten_Pelt = { 9, 602, 152, 84, 150 },
        Trim_L_Molten_Point = { 9, 688, 152, 84, 150 },
        Trim_L_Molten_Swallow = { 9, 774, 152, 84, 150 },
        Trim_L_Molten_Tattered = { 9, 860, 152, 84, 150 },
        Trim_L_Molten_Triple = { 9, 0, 304, 84, 150 },
        Trim_L_Ore_Fringe = { 9, 86, 304, 84, 150 },
        Trim_L_Ore_Pelt = { 9, 172, 304, 84, 150 },
        Trim_L_Ore_Point = { 9, 258, 304, 84, 150 },
        Trim_L_Ore_Swallow = { 9, 344, 304, 84, 150 },
        Trim_L_Ore_Tattered = { 9, 430, 304, 84, 150 },
        Trim_L_Ore_Triple = { 9, 516, 304, 84, 150 },
        Trim_L_Wicker_Fringe = { 9, 602, 304, 84, 150 },
        Trim_L_Wicker_Pelt = { 9, 688, 304, 84, 150 },
        Trim_L_Wicker_Point = { 9, 774, 304, 84, 150 },
        Trim_L_Wicker_Swallow = { 9, 860, 304, 84, 150 },
        Trim_L_Wicker_Tattered = { 9, 0, 456, 84, 150 },
        Trim_L_Wicker_Triple = { 9, 86, 456, 84, 150 },
        Trim_T_BlackSun_Fringe = { 9, 806, 749, 60, 126 },
        Trim_T_BlackSun_Pelt = { 9, 868, 749, 60, 126 },
        Trim_T_BlackSun_Point = { 9, 930, 749, 60, 126 },
        Trim_T_BlackSun_Swallow = { 9, 0, 877, 60, 126 },
        Trim_T_BlackSun_Tattered = { 9, 62, 877, 60, 126 },
        Trim_T_BlackSun_Triple = { 9, 124, 877, 60, 126 },
        Trim_T_Dreadfire_Fringe = { 9, 186, 877, 60, 126 },
        Trim_T_Dreadfire_Pelt = { 9, 248, 877, 60, 126 },
        Trim_T_Dreadfire_Point = { 9, 310, 877, 60, 126 },
        Trim_T_Dreadfire_Swallow = { 9, 372, 877, 60, 126 },
        Trim_T_Dreadfire_Tattered = { 9, 434, 877, 60, 126 },
        Trim_T_Dreadfire_Triple = { 9, 496, 877, 60, 126 },
        Trim_T_Molten_Fringe = { 9, 558, 877, 60, 126 },
        Trim_T_Molten_Pelt = { 9, 620, 877, 60, 126 },
        Trim_T_Molten_Point = { 9, 682, 877, 60, 126 },
        Trim_T_Molten_Swallow = { 9, 744, 877, 60, 126 },
        Trim_T_Molten_Tattered = { 9, 806, 877, 60, 126 },
        Trim_T_Molten_Triple = { 9, 868, 877, 60, 126 },
        Trim_T_Ore_Fringe = { 9, 930, 877, 60, 126 },
        Trim_T_Ore_Pelt = { 10, 0, 0, 60, 126 },
        Trim_T_Ore_Point = { 10, 62, 0, 60, 126 },
        Trim_T_Ore_Swallow = { 10, 124, 0, 60, 126 },
        Trim_T_Ore_Tattered = { 10, 186, 0, 60, 126 },
        Trim_T_Ore_Triple = { 10, 248, 0, 60, 126 },
        Trim_T_Wicker_Fringe = { 10, 310, 0, 60, 126 },
        Trim_T_Wicker_Pelt = { 10, 372, 0, 60, 126 },
        Trim_T_Wicker_Point = { 10, 434, 0, 60, 126 },
        Trim_T_Wicker_Swallow = { 10, 496, 0, 60, 126 },
        Trim_T_Wicker_Tattered = { 10, 558, 0, 60, 126 },
        Trim_T_Wicker_Triple = { 10, 620, 0, 60, 126 },
        TrimCorona_L_LastVow_1 = { 24, 132, 572, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_10 = { 24, 190, 572, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_11 = { 24, 248, 572, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_12 = { 24, 306, 572, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_13 = { 24, 364, 572, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_14 = { 24, 422, 572, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_15 = { 24, 480, 572, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_16 = { 24, 538, 572, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_17 = { 24, 596, 572, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_18 = { 24, 654, 572, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_19 = { 24, 712, 572, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_2 = { 24, 770, 572, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_20 = { 24, 828, 572, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_21 = { 24, 886, 572, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_22 = { 24, 944, 572, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_23 = { 24, 0, 638, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_24 = { 24, 58, 638, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_3 = { 24, 116, 638, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_4 = { 24, 174, 638, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_5 = { 24, 232, 638, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_6 = { 24, 290, 638, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_7 = { 24, 348, 638, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_8 = { 24, 406, 638, 56, 57, 14, 26 },
        TrimCorona_L_LastVow_9 = { 24, 464, 638, 56, 57, 14, 26 },
        TrimCorona_L_ShadowHeir_1 = { 24, 825, 280, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_10 = { 24, 895, 280, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_11 = { 24, 0, 356, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_12 = { 24, 70, 356, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_13 = { 24, 140, 356, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_14 = { 24, 210, 356, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_15 = { 24, 280, 356, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_16 = { 24, 350, 356, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_17 = { 24, 420, 356, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_18 = { 24, 490, 356, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_19 = { 24, 560, 356, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_2 = { 24, 630, 356, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_20 = { 24, 700, 356, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_21 = { 24, 770, 356, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_22 = { 24, 840, 356, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_23 = { 24, 910, 356, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_24 = { 24, 0, 431, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_3 = { 24, 70, 431, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_4 = { 24, 140, 431, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_5 = { 24, 210, 431, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_6 = { 24, 280, 431, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_7 = { 24, 350, 431, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_8 = { 24, 420, 431, 68, 73, 8, 18 },
        TrimCorona_L_ShadowHeir_9 = { 24, 490, 431, 68, 73, 8, 18 },
        TrimCorona_L_Starless_1 = { 24, 0, 204, 73, 74, 5, 18 },
        TrimCorona_L_Starless_10 = { 24, 75, 204, 73, 74, 5, 18 },
        TrimCorona_L_Starless_11 = { 24, 150, 204, 73, 74, 5, 18 },
        TrimCorona_L_Starless_12 = { 24, 225, 204, 73, 74, 5, 18 },
        TrimCorona_L_Starless_13 = { 24, 300, 204, 73, 74, 5, 18 },
        TrimCorona_L_Starless_14 = { 24, 375, 204, 73, 74, 5, 18 },
        TrimCorona_L_Starless_15 = { 24, 450, 204, 73, 74, 5, 18 },
        TrimCorona_L_Starless_16 = { 24, 525, 204, 73, 74, 5, 18 },
        TrimCorona_L_Starless_17 = { 24, 600, 204, 73, 74, 5, 18 },
        TrimCorona_L_Starless_18 = { 24, 675, 204, 73, 74, 5, 18 },
        TrimCorona_L_Starless_19 = { 24, 750, 204, 73, 74, 5, 18 },
        TrimCorona_L_Starless_2 = { 24, 825, 204, 73, 74, 5, 18 },
        TrimCorona_L_Starless_20 = { 24, 900, 204, 73, 74, 5, 18 },
        TrimCorona_L_Starless_21 = { 24, 0, 280, 73, 74, 5, 18 },
        TrimCorona_L_Starless_22 = { 24, 75, 280, 73, 74, 5, 18 },
        TrimCorona_L_Starless_23 = { 24, 150, 280, 73, 74, 5, 18 },
        TrimCorona_L_Starless_24 = { 24, 225, 280, 73, 74, 5, 18 },
        TrimCorona_L_Starless_3 = { 24, 300, 280, 73, 74, 5, 18 },
        TrimCorona_L_Starless_4 = { 24, 375, 280, 73, 74, 5, 18 },
        TrimCorona_L_Starless_5 = { 24, 450, 280, 73, 74, 5, 18 },
        TrimCorona_L_Starless_6 = { 24, 525, 280, 73, 74, 5, 18 },
        TrimCorona_L_Starless_7 = { 24, 600, 280, 73, 74, 5, 18 },
        TrimCorona_L_Starless_8 = { 24, 675, 280, 73, 74, 5, 18 },
        TrimCorona_L_Starless_9 = { 24, 750, 280, 73, 74, 5, 18 },
        TrimCorona_L_StolenLight_1 = { 24, 560, 431, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_10 = { 24, 626, 431, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_11 = { 24, 692, 431, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_12 = { 24, 758, 431, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_13 = { 24, 824, 431, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_14 = { 24, 890, 431, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_15 = { 24, 956, 431, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_16 = { 24, 0, 506, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_17 = { 24, 66, 506, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_18 = { 24, 132, 506, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_19 = { 24, 198, 506, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_2 = { 24, 264, 506, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_20 = { 24, 330, 506, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_21 = { 24, 396, 506, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_22 = { 24, 462, 506, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_23 = { 24, 528, 506, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_24 = { 24, 594, 506, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_3 = { 24, 660, 506, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_4 = { 24, 726, 506, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_5 = { 24, 792, 506, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_6 = { 24, 858, 506, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_7 = { 24, 924, 506, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_8 = { 24, 0, 572, 64, 64, 10, 22 },
        TrimCorona_L_StolenLight_9 = { 24, 66, 572, 64, 64, 10, 22 },
        TrimFlame_E_LastVow_Fringe_1 = { 26, 327, 385, 48, 6, 4, 83 },
        TrimFlame_E_LastVow_Fringe_10 = { 26, 377, 385, 48, 6, 4, 83 },
        TrimFlame_E_LastVow_Fringe_11 = { 26, 427, 385, 48, 6, 4, 83 },
        TrimFlame_E_LastVow_Fringe_12 = { 26, 477, 385, 48, 6, 4, 83 },
        TrimFlame_E_LastVow_Fringe_2 = { 26, 527, 385, 48, 6, 4, 83 },
        TrimFlame_E_LastVow_Fringe_3 = { 26, 577, 385, 48, 6, 4, 83 },
        TrimFlame_E_LastVow_Fringe_4 = { 26, 627, 385, 48, 6, 4, 83 },
        TrimFlame_E_LastVow_Fringe_5 = { 26, 677, 385, 48, 6, 4, 83 },
        TrimFlame_E_LastVow_Fringe_6 = { 26, 727, 385, 48, 6, 4, 83 },
        TrimFlame_E_LastVow_Fringe_7 = { 26, 777, 385, 48, 6, 4, 83 },
        TrimFlame_E_LastVow_Fringe_8 = { 26, 827, 385, 48, 6, 4, 83 },
        TrimFlame_E_LastVow_Fringe_9 = { 26, 877, 385, 48, 6, 4, 83 },
        TrimFlame_E_LastVow_Pelt_1 = { 26, 840, 353, 48, 9, 4, 79 },
        TrimFlame_E_LastVow_Pelt_10 = { 26, 890, 353, 48, 9, 4, 79 },
        TrimFlame_E_LastVow_Pelt_11 = { 26, 940, 353, 48, 9, 4, 79 },
        TrimFlame_E_LastVow_Pelt_12 = { 26, 0, 364, 48, 9, 4, 79 },
        TrimFlame_E_LastVow_Pelt_2 = { 26, 50, 364, 48, 9, 4, 79 },
        TrimFlame_E_LastVow_Pelt_3 = { 26, 100, 364, 48, 9, 4, 79 },
        TrimFlame_E_LastVow_Pelt_4 = { 26, 150, 364, 48, 9, 4, 79 },
        TrimFlame_E_LastVow_Pelt_5 = { 26, 200, 364, 48, 9, 4, 79 },
        TrimFlame_E_LastVow_Pelt_6 = { 26, 250, 364, 48, 9, 4, 79 },
        TrimFlame_E_LastVow_Pelt_7 = { 26, 300, 364, 48, 9, 4, 79 },
        TrimFlame_E_LastVow_Pelt_8 = { 26, 350, 364, 48, 9, 4, 79 },
        TrimFlame_E_LastVow_Pelt_9 = { 26, 400, 364, 48, 9, 4, 79 },
        TrimFlame_E_LastVow_Point_1 = { 26, 448, 48, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Point_10 = { 26, 498, 48, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Point_11 = { 26, 548, 48, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Point_12 = { 26, 598, 48, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Point_2 = { 26, 648, 48, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Point_3 = { 26, 698, 48, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Point_4 = { 26, 748, 48, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Point_5 = { 26, 798, 48, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Point_6 = { 26, 848, 48, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Point_7 = { 26, 898, 48, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Point_8 = { 26, 948, 48, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Point_9 = { 26, 0, 64, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Swallow_1 = { 25, 672, 869, 48, 18, 4, 78 },
        TrimFlame_E_LastVow_Swallow_10 = { 25, 722, 869, 48, 18, 4, 78 },
        TrimFlame_E_LastVow_Swallow_11 = { 25, 772, 869, 48, 18, 4, 78 },
        TrimFlame_E_LastVow_Swallow_12 = { 25, 822, 869, 48, 18, 4, 78 },
        TrimFlame_E_LastVow_Swallow_2 = { 25, 872, 869, 48, 18, 4, 78 },
        TrimFlame_E_LastVow_Swallow_3 = { 25, 922, 869, 48, 18, 4, 78 },
        TrimFlame_E_LastVow_Swallow_4 = { 25, 972, 869, 48, 18, 4, 78 },
        TrimFlame_E_LastVow_Swallow_5 = { 25, 0, 889, 48, 18, 4, 78 },
        TrimFlame_E_LastVow_Swallow_6 = { 25, 50, 889, 48, 18, 4, 78 },
        TrimFlame_E_LastVow_Swallow_7 = { 25, 100, 889, 48, 18, 4, 78 },
        TrimFlame_E_LastVow_Swallow_8 = { 25, 150, 889, 48, 18, 4, 78 },
        TrimFlame_E_LastVow_Swallow_9 = { 25, 200, 889, 48, 18, 4, 78 },
        TrimFlame_E_LastVow_Tattered_1 = { 25, 250, 889, 48, 18, 4, 79 },
        TrimFlame_E_LastVow_Tattered_10 = { 25, 300, 889, 48, 18, 4, 79 },
        TrimFlame_E_LastVow_Tattered_11 = { 25, 350, 889, 48, 18, 4, 79 },
        TrimFlame_E_LastVow_Tattered_12 = { 25, 400, 889, 48, 18, 4, 79 },
        TrimFlame_E_LastVow_Tattered_2 = { 25, 450, 889, 48, 18, 4, 79 },
        TrimFlame_E_LastVow_Tattered_3 = { 25, 500, 889, 48, 18, 4, 79 },
        TrimFlame_E_LastVow_Tattered_4 = { 25, 550, 889, 48, 18, 4, 79 },
        TrimFlame_E_LastVow_Tattered_5 = { 25, 600, 889, 48, 18, 4, 79 },
        TrimFlame_E_LastVow_Tattered_6 = { 25, 650, 889, 48, 18, 4, 79 },
        TrimFlame_E_LastVow_Tattered_7 = { 25, 700, 889, 48, 18, 4, 79 },
        TrimFlame_E_LastVow_Tattered_8 = { 25, 750, 889, 48, 18, 4, 79 },
        TrimFlame_E_LastVow_Tattered_9 = { 25, 800, 889, 48, 18, 4, 79 },
        TrimFlame_E_LastVow_Triple_1 = { 26, 50, 64, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Triple_10 = { 26, 100, 64, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Triple_11 = { 26, 150, 64, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Triple_12 = { 26, 200, 64, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Triple_2 = { 26, 250, 64, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Triple_3 = { 26, 300, 64, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Triple_4 = { 26, 350, 64, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Triple_5 = { 26, 400, 64, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Triple_6 = { 26, 450, 64, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Triple_7 = { 26, 500, 64, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Triple_8 = { 26, 550, 64, 48, 14, 4, 83 },
        TrimFlame_E_LastVow_Triple_9 = { 26, 600, 64, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Fringe_1 = { 26, 616, 407, 48, 4, 4, 85 },
        TrimFlame_E_ShadowHeir_Fringe_10 = { 26, 666, 407, 48, 4, 4, 85 },
        TrimFlame_E_ShadowHeir_Fringe_11 = { 26, 716, 407, 48, 4, 4, 85 },
        TrimFlame_E_ShadowHeir_Fringe_12 = { 26, 766, 407, 48, 4, 4, 85 },
        TrimFlame_E_ShadowHeir_Fringe_2 = { 26, 816, 407, 48, 4, 4, 85 },
        TrimFlame_E_ShadowHeir_Fringe_3 = { 26, 866, 407, 48, 4, 4, 85 },
        TrimFlame_E_ShadowHeir_Fringe_4 = { 26, 916, 407, 48, 4, 4, 85 },
        TrimFlame_E_ShadowHeir_Fringe_5 = { 26, 966, 407, 48, 4, 4, 85 },
        TrimFlame_E_ShadowHeir_Fringe_6 = { 26, 0, 413, 48, 4, 4, 85 },
        TrimFlame_E_ShadowHeir_Fringe_7 = { 26, 50, 413, 48, 4, 4, 85 },
        TrimFlame_E_ShadowHeir_Fringe_8 = { 26, 100, 413, 48, 4, 4, 85 },
        TrimFlame_E_ShadowHeir_Fringe_9 = { 26, 150, 413, 48, 4, 4, 85 },
        TrimFlame_E_ShadowHeir_Pelt_1 = { 26, 200, 413, 48, 4, 4, 84 },
        TrimFlame_E_ShadowHeir_Pelt_10 = { 26, 250, 413, 48, 4, 4, 84 },
        TrimFlame_E_ShadowHeir_Pelt_11 = { 26, 300, 413, 48, 4, 4, 84 },
        TrimFlame_E_ShadowHeir_Pelt_12 = { 26, 350, 413, 48, 4, 4, 84 },
        TrimFlame_E_ShadowHeir_Pelt_2 = { 26, 400, 413, 48, 4, 4, 84 },
        TrimFlame_E_ShadowHeir_Pelt_3 = { 26, 450, 413, 48, 4, 4, 84 },
        TrimFlame_E_ShadowHeir_Pelt_4 = { 26, 500, 413, 48, 4, 4, 84 },
        TrimFlame_E_ShadowHeir_Pelt_5 = { 26, 550, 413, 48, 4, 4, 84 },
        TrimFlame_E_ShadowHeir_Pelt_6 = { 26, 600, 413, 48, 4, 4, 84 },
        TrimFlame_E_ShadowHeir_Pelt_7 = { 26, 650, 413, 48, 4, 4, 84 },
        TrimFlame_E_ShadowHeir_Pelt_8 = { 26, 700, 413, 48, 4, 4, 84 },
        TrimFlame_E_ShadowHeir_Pelt_9 = { 26, 750, 413, 48, 4, 4, 84 },
        TrimFlame_E_ShadowHeir_Point_1 = { 26, 650, 64, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Point_10 = { 26, 700, 64, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Point_11 = { 26, 750, 64, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Point_12 = { 26, 800, 64, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Point_2 = { 26, 850, 64, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Point_3 = { 26, 900, 64, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Point_4 = { 26, 950, 64, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Point_5 = { 26, 0, 80, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Point_6 = { 26, 50, 80, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Point_7 = { 26, 100, 80, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Point_8 = { 26, 150, 80, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Point_9 = { 26, 200, 80, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Swallow_1 = { 26, 616, 144, 48, 13, 4, 83 },
        TrimFlame_E_ShadowHeir_Swallow_10 = { 26, 666, 144, 48, 13, 4, 83 },
        TrimFlame_E_ShadowHeir_Swallow_11 = { 26, 716, 144, 48, 13, 4, 83 },
        TrimFlame_E_ShadowHeir_Swallow_12 = { 26, 766, 144, 48, 13, 4, 83 },
        TrimFlame_E_ShadowHeir_Swallow_2 = { 26, 816, 144, 48, 13, 4, 83 },
        TrimFlame_E_ShadowHeir_Swallow_3 = { 26, 866, 144, 48, 13, 4, 83 },
        TrimFlame_E_ShadowHeir_Swallow_4 = { 26, 916, 144, 48, 13, 4, 83 },
        TrimFlame_E_ShadowHeir_Swallow_5 = { 26, 966, 144, 48, 13, 4, 83 },
        TrimFlame_E_ShadowHeir_Swallow_6 = { 26, 0, 159, 48, 13, 4, 83 },
        TrimFlame_E_ShadowHeir_Swallow_7 = { 26, 50, 159, 48, 13, 4, 83 },
        TrimFlame_E_ShadowHeir_Swallow_8 = { 26, 100, 159, 48, 13, 4, 83 },
        TrimFlame_E_ShadowHeir_Swallow_9 = { 26, 150, 159, 48, 13, 4, 83 },
        TrimFlame_E_ShadowHeir_Tattered_1 = { 26, 250, 80, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Tattered_10 = { 26, 300, 80, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Tattered_11 = { 26, 350, 80, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Tattered_12 = { 26, 400, 80, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Tattered_2 = { 26, 450, 80, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Tattered_3 = { 26, 500, 80, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Tattered_4 = { 26, 550, 80, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Tattered_5 = { 26, 600, 80, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Tattered_6 = { 26, 650, 80, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Tattered_7 = { 26, 700, 80, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Tattered_8 = { 26, 750, 80, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Tattered_9 = { 26, 800, 80, 48, 14, 4, 83 },
        TrimFlame_E_ShadowHeir_Triple_1 = { 26, 200, 159, 48, 13, 4, 84 },
        TrimFlame_E_ShadowHeir_Triple_10 = { 26, 250, 159, 48, 13, 4, 84 },
        TrimFlame_E_ShadowHeir_Triple_11 = { 26, 300, 159, 48, 13, 4, 84 },
        TrimFlame_E_ShadowHeir_Triple_12 = { 26, 350, 159, 48, 13, 4, 84 },
        TrimFlame_E_ShadowHeir_Triple_2 = { 26, 400, 159, 48, 13, 4, 84 },
        TrimFlame_E_ShadowHeir_Triple_3 = { 26, 450, 159, 48, 13, 4, 84 },
        TrimFlame_E_ShadowHeir_Triple_4 = { 26, 500, 159, 48, 13, 4, 84 },
        TrimFlame_E_ShadowHeir_Triple_5 = { 26, 550, 159, 48, 13, 4, 84 },
        TrimFlame_E_ShadowHeir_Triple_6 = { 26, 600, 159, 48, 13, 4, 84 },
        TrimFlame_E_ShadowHeir_Triple_7 = { 26, 650, 159, 48, 13, 4, 84 },
        TrimFlame_E_ShadowHeir_Triple_8 = { 26, 700, 159, 48, 13, 4, 84 },
        TrimFlame_E_ShadowHeir_Triple_9 = { 26, 750, 159, 48, 13, 4, 84 },
        TrimFlame_E_Starless_Fringe_1 = { 26, 850, 80, 48, 14, 4, 78 },
        TrimFlame_E_Starless_Fringe_10 = { 26, 900, 80, 48, 14, 4, 78 },
        TrimFlame_E_Starless_Fringe_11 = { 26, 950, 80, 48, 14, 4, 78 },
        TrimFlame_E_Starless_Fringe_12 = { 26, 0, 96, 48, 14, 4, 78 },
        TrimFlame_E_Starless_Fringe_2 = { 26, 50, 96, 48, 14, 4, 78 },
        TrimFlame_E_Starless_Fringe_3 = { 26, 100, 96, 48, 14, 4, 78 },
        TrimFlame_E_Starless_Fringe_4 = { 26, 150, 96, 48, 14, 4, 78 },
        TrimFlame_E_Starless_Fringe_5 = { 26, 200, 96, 48, 14, 4, 78 },
        TrimFlame_E_Starless_Fringe_6 = { 26, 250, 96, 48, 14, 4, 78 },
        TrimFlame_E_Starless_Fringe_7 = { 26, 300, 96, 48, 14, 4, 78 },
        TrimFlame_E_Starless_Fringe_8 = { 26, 350, 96, 48, 14, 4, 78 },
        TrimFlame_E_Starless_Fringe_9 = { 26, 400, 96, 48, 14, 4, 78 },
        TrimFlame_E_Starless_Pelt_1 = { 26, 450, 96, 48, 14, 4, 77 },
        TrimFlame_E_Starless_Pelt_10 = { 26, 500, 96, 48, 14, 4, 77 },
        TrimFlame_E_Starless_Pelt_11 = { 26, 550, 96, 48, 14, 4, 77 },
        TrimFlame_E_Starless_Pelt_12 = { 26, 600, 96, 48, 14, 4, 77 },
        TrimFlame_E_Starless_Pelt_2 = { 26, 650, 96, 48, 14, 4, 77 },
        TrimFlame_E_Starless_Pelt_3 = { 26, 700, 96, 48, 14, 4, 77 },
        TrimFlame_E_Starless_Pelt_4 = { 26, 750, 96, 48, 14, 4, 77 },
        TrimFlame_E_Starless_Pelt_5 = { 26, 800, 96, 48, 14, 4, 77 },
        TrimFlame_E_Starless_Pelt_6 = { 26, 850, 96, 48, 14, 4, 77 },
        TrimFlame_E_Starless_Pelt_7 = { 26, 900, 96, 48, 14, 4, 77 },
        TrimFlame_E_Starless_Pelt_8 = { 26, 950, 96, 48, 14, 4, 77 },
        TrimFlame_E_Starless_Pelt_9 = { 26, 0, 112, 48, 14, 4, 77 },
        TrimFlame_E_Starless_Point_1 = { 25, 602, 478, 48, 24, 4, 76 },
        TrimFlame_E_Starless_Point_10 = { 25, 652, 478, 48, 24, 4, 76 },
        TrimFlame_E_Starless_Point_11 = { 25, 702, 478, 48, 24, 4, 76 },
        TrimFlame_E_Starless_Point_12 = { 25, 752, 478, 48, 24, 4, 76 },
        TrimFlame_E_Starless_Point_2 = { 25, 802, 478, 48, 24, 4, 76 },
        TrimFlame_E_Starless_Point_3 = { 25, 852, 478, 48, 24, 4, 76 },
        TrimFlame_E_Starless_Point_4 = { 25, 902, 478, 48, 24, 4, 76 },
        TrimFlame_E_Starless_Point_5 = { 25, 952, 478, 48, 24, 4, 76 },
        TrimFlame_E_Starless_Point_6 = { 25, 0, 505, 48, 24, 4, 76 },
        TrimFlame_E_Starless_Point_7 = { 25, 50, 505, 48, 24, 4, 76 },
        TrimFlame_E_Starless_Point_8 = { 25, 100, 505, 48, 24, 4, 76 },
        TrimFlame_E_Starless_Point_9 = { 25, 150, 505, 48, 24, 4, 76 },
        TrimFlame_E_Starless_Swallow_1 = { 25, 258, 531, 48, 22, 4, 74 },
        TrimFlame_E_Starless_Swallow_10 = { 25, 308, 531, 48, 22, 4, 74 },
        TrimFlame_E_Starless_Swallow_11 = { 25, 358, 531, 48, 22, 4, 74 },
        TrimFlame_E_Starless_Swallow_12 = { 25, 408, 531, 48, 22, 4, 74 },
        TrimFlame_E_Starless_Swallow_2 = { 25, 458, 531, 48, 22, 4, 74 },
        TrimFlame_E_Starless_Swallow_3 = { 25, 508, 531, 48, 22, 4, 74 },
        TrimFlame_E_Starless_Swallow_4 = { 25, 558, 531, 48, 22, 4, 74 },
        TrimFlame_E_Starless_Swallow_5 = { 25, 608, 531, 48, 22, 4, 74 },
        TrimFlame_E_Starless_Swallow_6 = { 25, 658, 531, 48, 22, 4, 74 },
        TrimFlame_E_Starless_Swallow_7 = { 25, 708, 531, 48, 22, 4, 74 },
        TrimFlame_E_Starless_Swallow_8 = { 25, 758, 531, 48, 22, 4, 74 },
        TrimFlame_E_Starless_Swallow_9 = { 25, 808, 531, 48, 22, 4, 74 },
        TrimFlame_E_Starless_Tattered_1 = { 25, 112, 716, 48, 21, 4, 79 },
        TrimFlame_E_Starless_Tattered_10 = { 25, 162, 716, 48, 21, 4, 79 },
        TrimFlame_E_Starless_Tattered_11 = { 25, 212, 716, 48, 21, 4, 79 },
        TrimFlame_E_Starless_Tattered_12 = { 25, 262, 716, 48, 21, 4, 79 },
        TrimFlame_E_Starless_Tattered_2 = { 25, 312, 716, 48, 21, 4, 79 },
        TrimFlame_E_Starless_Tattered_3 = { 25, 362, 716, 48, 21, 4, 79 },
        TrimFlame_E_Starless_Tattered_4 = { 25, 412, 716, 48, 21, 4, 79 },
        TrimFlame_E_Starless_Tattered_5 = { 25, 462, 716, 48, 21, 4, 79 },
        TrimFlame_E_Starless_Tattered_6 = { 25, 512, 716, 48, 21, 4, 79 },
        TrimFlame_E_Starless_Tattered_7 = { 25, 562, 716, 48, 21, 4, 79 },
        TrimFlame_E_Starless_Tattered_8 = { 25, 612, 716, 48, 21, 4, 79 },
        TrimFlame_E_Starless_Tattered_9 = { 25, 662, 716, 48, 21, 4, 79 },
        TrimFlame_E_Starless_Triple_1 = { 25, 602, 984, 48, 16, 4, 83 },
        TrimFlame_E_Starless_Triple_10 = { 25, 652, 984, 48, 16, 4, 83 },
        TrimFlame_E_Starless_Triple_11 = { 25, 702, 984, 48, 16, 4, 83 },
        TrimFlame_E_Starless_Triple_12 = { 25, 752, 984, 48, 16, 4, 83 },
        TrimFlame_E_Starless_Triple_2 = { 25, 802, 984, 48, 16, 4, 83 },
        TrimFlame_E_Starless_Triple_3 = { 25, 852, 984, 48, 16, 4, 83 },
        TrimFlame_E_Starless_Triple_4 = { 25, 902, 984, 48, 16, 4, 83 },
        TrimFlame_E_Starless_Triple_5 = { 25, 952, 984, 48, 16, 4, 83 },
        TrimFlame_E_Starless_Triple_6 = { 25, 0, 1002, 48, 16, 4, 83 },
        TrimFlame_E_Starless_Triple_7 = { 25, 50, 1002, 48, 16, 4, 83 },
        TrimFlame_E_Starless_Triple_8 = { 25, 100, 1002, 48, 16, 4, 83 },
        TrimFlame_E_Starless_Triple_9 = { 25, 150, 1002, 48, 16, 4, 83 },
        TrimFlame_E_StolenLight_Fringe_1 = { 26, 800, 413, 48, 4, 4, 85 },
        TrimFlame_E_StolenLight_Fringe_10 = { 26, 850, 413, 48, 4, 4, 85 },
        TrimFlame_E_StolenLight_Fringe_11 = { 26, 900, 413, 48, 4, 4, 85 },
        TrimFlame_E_StolenLight_Fringe_12 = { 26, 950, 413, 48, 4, 4, 85 },
        TrimFlame_E_StolenLight_Fringe_2 = { 26, 0, 419, 48, 4, 4, 85 },
        TrimFlame_E_StolenLight_Fringe_3 = { 26, 50, 419, 48, 4, 4, 85 },
        TrimFlame_E_StolenLight_Fringe_4 = { 26, 100, 419, 48, 4, 4, 85 },
        TrimFlame_E_StolenLight_Fringe_5 = { 26, 150, 419, 48, 4, 4, 85 },
        TrimFlame_E_StolenLight_Fringe_6 = { 26, 200, 419, 48, 4, 4, 85 },
        TrimFlame_E_StolenLight_Fringe_7 = { 26, 250, 419, 48, 4, 4, 85 },
        TrimFlame_E_StolenLight_Fringe_8 = { 26, 300, 419, 48, 4, 4, 85 },
        TrimFlame_E_StolenLight_Fringe_9 = { 26, 350, 419, 48, 4, 4, 85 },
        TrimFlame_E_StolenLight_Pelt_1 = { 26, 400, 419, 48, 4, 4, 84 },
        TrimFlame_E_StolenLight_Pelt_10 = { 26, 450, 419, 48, 4, 4, 84 },
        TrimFlame_E_StolenLight_Pelt_11 = { 26, 500, 419, 48, 4, 4, 84 },
        TrimFlame_E_StolenLight_Pelt_12 = { 26, 550, 419, 48, 4, 4, 84 },
        TrimFlame_E_StolenLight_Pelt_2 = { 26, 600, 419, 48, 4, 4, 84 },
        TrimFlame_E_StolenLight_Pelt_3 = { 26, 650, 419, 48, 4, 4, 84 },
        TrimFlame_E_StolenLight_Pelt_4 = { 26, 700, 419, 48, 4, 4, 84 },
        TrimFlame_E_StolenLight_Pelt_5 = { 26, 750, 419, 48, 4, 4, 84 },
        TrimFlame_E_StolenLight_Pelt_6 = { 26, 800, 419, 48, 4, 4, 84 },
        TrimFlame_E_StolenLight_Pelt_7 = { 26, 850, 419, 48, 4, 4, 84 },
        TrimFlame_E_StolenLight_Pelt_8 = { 26, 900, 419, 48, 4, 4, 84 },
        TrimFlame_E_StolenLight_Pelt_9 = { 26, 950, 419, 48, 4, 4, 84 },
        TrimFlame_E_StolenLight_Point_1 = { 26, 50, 112, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Point_10 = { 26, 100, 112, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Point_11 = { 26, 150, 112, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Point_12 = { 26, 200, 112, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Point_2 = { 26, 250, 112, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Point_3 = { 26, 300, 112, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Point_4 = { 26, 350, 112, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Point_5 = { 26, 400, 112, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Point_6 = { 26, 450, 112, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Point_7 = { 26, 500, 112, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Point_8 = { 26, 550, 112, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Point_9 = { 26, 600, 112, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Swallow_1 = { 26, 800, 159, 48, 13, 4, 83 },
        TrimFlame_E_StolenLight_Swallow_10 = { 26, 850, 159, 48, 13, 4, 83 },
        TrimFlame_E_StolenLight_Swallow_11 = { 26, 900, 159, 48, 13, 4, 83 },
        TrimFlame_E_StolenLight_Swallow_12 = { 26, 950, 159, 48, 13, 4, 83 },
        TrimFlame_E_StolenLight_Swallow_2 = { 26, 0, 174, 48, 13, 4, 83 },
        TrimFlame_E_StolenLight_Swallow_3 = { 26, 50, 174, 48, 13, 4, 83 },
        TrimFlame_E_StolenLight_Swallow_4 = { 26, 100, 174, 48, 13, 4, 83 },
        TrimFlame_E_StolenLight_Swallow_5 = { 26, 150, 174, 48, 13, 4, 83 },
        TrimFlame_E_StolenLight_Swallow_6 = { 26, 200, 174, 48, 13, 4, 83 },
        TrimFlame_E_StolenLight_Swallow_7 = { 26, 250, 174, 48, 13, 4, 83 },
        TrimFlame_E_StolenLight_Swallow_8 = { 26, 300, 174, 48, 13, 4, 83 },
        TrimFlame_E_StolenLight_Swallow_9 = { 26, 350, 174, 48, 13, 4, 83 },
        TrimFlame_E_StolenLight_Tattered_1 = { 26, 650, 112, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Tattered_10 = { 26, 700, 112, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Tattered_11 = { 26, 750, 112, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Tattered_12 = { 26, 800, 112, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Tattered_2 = { 26, 850, 112, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Tattered_3 = { 26, 900, 112, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Tattered_4 = { 26, 950, 112, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Tattered_5 = { 26, 0, 128, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Tattered_6 = { 26, 50, 128, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Tattered_7 = { 26, 100, 128, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Tattered_8 = { 26, 150, 128, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Tattered_9 = { 26, 200, 128, 48, 14, 4, 83 },
        TrimFlame_E_StolenLight_Triple_1 = { 26, 400, 174, 48, 13, 4, 84 },
        TrimFlame_E_StolenLight_Triple_10 = { 26, 450, 174, 48, 13, 4, 84 },
        TrimFlame_E_StolenLight_Triple_11 = { 26, 500, 174, 48, 13, 4, 84 },
        TrimFlame_E_StolenLight_Triple_12 = { 26, 550, 174, 48, 13, 4, 84 },
        TrimFlame_E_StolenLight_Triple_2 = { 26, 600, 174, 48, 13, 4, 84 },
        TrimFlame_E_StolenLight_Triple_3 = { 26, 650, 174, 48, 13, 4, 84 },
        TrimFlame_E_StolenLight_Triple_4 = { 26, 700, 174, 48, 13, 4, 84 },
        TrimFlame_E_StolenLight_Triple_5 = { 26, 750, 174, 48, 13, 4, 84 },
        TrimFlame_E_StolenLight_Triple_6 = { 26, 800, 174, 48, 13, 4, 84 },
        TrimFlame_E_StolenLight_Triple_7 = { 26, 850, 174, 48, 13, 4, 84 },
        TrimFlame_E_StolenLight_Triple_8 = { 26, 900, 174, 48, 13, 4, 84 },
        TrimFlame_E_StolenLight_Triple_9 = { 26, 950, 174, 48, 13, 4, 84 },
        TrimFlame_LH_LastVow_Fringe_1 = { 26, 672, 217, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Fringe_10 = { 26, 758, 217, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Fringe_11 = { 26, 844, 217, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Fringe_12 = { 26, 930, 217, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Fringe_2 = { 26, 0, 230, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Fringe_3 = { 26, 86, 230, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Fringe_4 = { 26, 172, 230, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Fringe_5 = { 26, 258, 230, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Fringe_6 = { 26, 344, 230, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Fringe_7 = { 26, 430, 230, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Fringe_8 = { 26, 516, 230, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Fringe_9 = { 26, 602, 230, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Pelt_1 = { 26, 688, 230, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Pelt_10 = { 26, 774, 230, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Pelt_11 = { 26, 860, 230, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Pelt_12 = { 26, 0, 242, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Pelt_2 = { 26, 86, 242, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Pelt_3 = { 26, 172, 242, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Pelt_4 = { 26, 258, 242, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Pelt_5 = { 26, 344, 242, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Pelt_6 = { 26, 430, 242, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Pelt_7 = { 26, 516, 242, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Pelt_8 = { 26, 602, 242, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Pelt_9 = { 26, 688, 242, 84, 10, 0, 147 },
        TrimFlame_LH_LastVow_Point_1 = { 25, 258, 0, 84, 31, 0, 136 },
        TrimFlame_LH_LastVow_Point_10 = { 25, 344, 0, 84, 31, 0, 136 },
        TrimFlame_LH_LastVow_Point_11 = { 25, 430, 0, 84, 31, 0, 136 },
        TrimFlame_LH_LastVow_Point_12 = { 25, 516, 0, 84, 31, 0, 136 },
        TrimFlame_LH_LastVow_Point_2 = { 25, 602, 0, 84, 31, 0, 136 },
        TrimFlame_LH_LastVow_Point_3 = { 25, 688, 0, 84, 31, 0, 136 },
        TrimFlame_LH_LastVow_Point_4 = { 25, 774, 0, 84, 31, 0, 136 },
        TrimFlame_LH_LastVow_Point_5 = { 25, 860, 0, 84, 31, 0, 136 },
        TrimFlame_LH_LastVow_Point_6 = { 25, 0, 34, 84, 31, 0, 136 },
        TrimFlame_LH_LastVow_Point_7 = { 25, 86, 34, 84, 31, 0, 136 },
        TrimFlame_LH_LastVow_Point_8 = { 25, 172, 34, 84, 31, 0, 136 },
        TrimFlame_LH_LastVow_Point_9 = { 25, 258, 34, 84, 31, 0, 136 },
        TrimFlame_LH_LastVow_Swallow_1 = { 25, 344, 34, 84, 30, 0, 137 },
        TrimFlame_LH_LastVow_Swallow_10 = { 25, 430, 34, 84, 30, 0, 137 },
        TrimFlame_LH_LastVow_Swallow_11 = { 25, 516, 34, 84, 30, 0, 137 },
        TrimFlame_LH_LastVow_Swallow_12 = { 25, 602, 34, 84, 30, 0, 137 },
        TrimFlame_LH_LastVow_Swallow_2 = { 25, 688, 34, 84, 30, 0, 137 },
        TrimFlame_LH_LastVow_Swallow_3 = { 25, 774, 34, 84, 30, 0, 137 },
        TrimFlame_LH_LastVow_Swallow_4 = { 25, 860, 34, 84, 30, 0, 137 },
        TrimFlame_LH_LastVow_Swallow_5 = { 25, 0, 67, 84, 30, 0, 137 },
        TrimFlame_LH_LastVow_Swallow_6 = { 25, 86, 67, 84, 30, 0, 137 },
        TrimFlame_LH_LastVow_Swallow_7 = { 25, 172, 67, 84, 30, 0, 137 },
        TrimFlame_LH_LastVow_Swallow_8 = { 25, 258, 67, 84, 30, 0, 137 },
        TrimFlame_LH_LastVow_Swallow_9 = { 25, 344, 67, 84, 30, 0, 137 },
        TrimFlame_LH_LastVow_Tattered_1 = { 25, 712, 716, 84, 20, 0, 147 },
        TrimFlame_LH_LastVow_Tattered_10 = { 25, 798, 716, 84, 20, 0, 147 },
        TrimFlame_LH_LastVow_Tattered_11 = { 25, 884, 716, 84, 20, 0, 147 },
        TrimFlame_LH_LastVow_Tattered_12 = { 25, 0, 739, 84, 20, 0, 147 },
        TrimFlame_LH_LastVow_Tattered_2 = { 25, 86, 739, 84, 20, 0, 147 },
        TrimFlame_LH_LastVow_Tattered_3 = { 25, 172, 739, 84, 20, 0, 147 },
        TrimFlame_LH_LastVow_Tattered_4 = { 25, 258, 739, 84, 20, 0, 147 },
        TrimFlame_LH_LastVow_Tattered_5 = { 25, 344, 739, 84, 20, 0, 147 },
        TrimFlame_LH_LastVow_Tattered_6 = { 25, 430, 739, 84, 20, 0, 147 },
        TrimFlame_LH_LastVow_Tattered_7 = { 25, 516, 739, 84, 20, 0, 147 },
        TrimFlame_LH_LastVow_Tattered_8 = { 25, 602, 739, 84, 20, 0, 147 },
        TrimFlame_LH_LastVow_Tattered_9 = { 25, 688, 739, 84, 20, 0, 147 },
        TrimFlame_LH_LastVow_Triple_1 = { 25, 616, 805, 84, 19, 0, 147 },
        TrimFlame_LH_LastVow_Triple_10 = { 25, 702, 805, 84, 19, 0, 147 },
        TrimFlame_LH_LastVow_Triple_11 = { 25, 788, 805, 84, 19, 0, 147 },
        TrimFlame_LH_LastVow_Triple_12 = { 25, 874, 805, 84, 19, 0, 147 },
        TrimFlame_LH_LastVow_Triple_2 = { 25, 0, 827, 84, 19, 0, 147 },
        TrimFlame_LH_LastVow_Triple_3 = { 25, 86, 827, 84, 19, 0, 147 },
        TrimFlame_LH_LastVow_Triple_4 = { 25, 172, 827, 84, 19, 0, 147 },
        TrimFlame_LH_LastVow_Triple_5 = { 25, 258, 827, 84, 19, 0, 147 },
        TrimFlame_LH_LastVow_Triple_6 = { 25, 344, 827, 84, 19, 0, 147 },
        TrimFlame_LH_LastVow_Triple_7 = { 25, 430, 827, 84, 19, 0, 147 },
        TrimFlame_LH_LastVow_Triple_8 = { 25, 516, 827, 84, 19, 0, 147 },
        TrimFlame_LH_LastVow_Triple_9 = { 25, 602, 827, 84, 19, 0, 147 },
        TrimFlame_LH_ShadowHeir_Fringe_1 = { 26, 774, 242, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Fringe_10 = { 26, 860, 242, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Fringe_11 = { 26, 0, 254, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Fringe_12 = { 26, 86, 254, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Fringe_2 = { 26, 172, 254, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Fringe_3 = { 26, 258, 254, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Fringe_4 = { 26, 344, 254, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Fringe_5 = { 26, 430, 254, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Fringe_6 = { 26, 516, 254, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Fringe_7 = { 26, 602, 254, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Fringe_8 = { 26, 688, 254, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Fringe_9 = { 26, 774, 254, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Pelt_1 = { 26, 860, 254, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Pelt_10 = { 26, 0, 265, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Pelt_11 = { 26, 86, 265, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Pelt_12 = { 26, 172, 265, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Pelt_2 = { 26, 258, 265, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Pelt_3 = { 26, 344, 265, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Pelt_4 = { 26, 430, 265, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Pelt_5 = { 26, 516, 265, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Pelt_6 = { 26, 602, 265, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Pelt_7 = { 26, 688, 265, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Pelt_8 = { 26, 774, 265, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Pelt_9 = { 26, 860, 265, 84, 9, 0, 148 },
        TrimFlame_LH_ShadowHeir_Point_1 = { 25, 516, 99, 84, 29, 0, 138 },
        TrimFlame_LH_ShadowHeir_Point_10 = { 25, 602, 99, 84, 29, 0, 138 },
        TrimFlame_LH_ShadowHeir_Point_11 = { 25, 688, 99, 84, 29, 0, 138 },
        TrimFlame_LH_ShadowHeir_Point_12 = { 25, 774, 99, 84, 29, 0, 138 },
        TrimFlame_LH_ShadowHeir_Point_2 = { 25, 860, 99, 84, 29, 0, 138 },
        TrimFlame_LH_ShadowHeir_Point_3 = { 25, 0, 131, 84, 29, 0, 138 },
        TrimFlame_LH_ShadowHeir_Point_4 = { 25, 86, 131, 84, 29, 0, 138 },
        TrimFlame_LH_ShadowHeir_Point_5 = { 25, 172, 131, 84, 29, 0, 138 },
        TrimFlame_LH_ShadowHeir_Point_6 = { 25, 258, 131, 84, 29, 0, 138 },
        TrimFlame_LH_ShadowHeir_Point_7 = { 25, 344, 131, 84, 29, 0, 138 },
        TrimFlame_LH_ShadowHeir_Point_8 = { 25, 430, 131, 84, 29, 0, 138 },
        TrimFlame_LH_ShadowHeir_Point_9 = { 25, 516, 131, 84, 29, 0, 138 },
        TrimFlame_LH_ShadowHeir_Swallow_1 = { 25, 774, 739, 84, 20, 0, 147 },
        TrimFlame_LH_ShadowHeir_Swallow_10 = { 25, 860, 739, 84, 20, 0, 147 },
        TrimFlame_LH_ShadowHeir_Swallow_11 = { 25, 0, 761, 84, 20, 0, 147 },
        TrimFlame_LH_ShadowHeir_Swallow_12 = { 25, 86, 761, 84, 20, 0, 147 },
        TrimFlame_LH_ShadowHeir_Swallow_2 = { 25, 172, 761, 84, 20, 0, 147 },
        TrimFlame_LH_ShadowHeir_Swallow_3 = { 25, 258, 761, 84, 20, 0, 147 },
        TrimFlame_LH_ShadowHeir_Swallow_4 = { 25, 344, 761, 84, 20, 0, 147 },
        TrimFlame_LH_ShadowHeir_Swallow_5 = { 25, 430, 761, 84, 20, 0, 147 },
        TrimFlame_LH_ShadowHeir_Swallow_6 = { 25, 516, 761, 84, 20, 0, 147 },
        TrimFlame_LH_ShadowHeir_Swallow_7 = { 25, 602, 761, 84, 20, 0, 147 },
        TrimFlame_LH_ShadowHeir_Swallow_8 = { 25, 688, 761, 84, 20, 0, 147 },
        TrimFlame_LH_ShadowHeir_Swallow_9 = { 25, 774, 761, 84, 20, 0, 147 },
        TrimFlame_LH_ShadowHeir_Tattered_1 = { 25, 860, 224, 84, 26, 0, 141 },
        TrimFlame_LH_ShadowHeir_Tattered_10 = { 25, 0, 255, 84, 26, 0, 141 },
        TrimFlame_LH_ShadowHeir_Tattered_11 = { 25, 86, 255, 84, 26, 0, 141 },
        TrimFlame_LH_ShadowHeir_Tattered_12 = { 25, 172, 255, 84, 26, 0, 141 },
        TrimFlame_LH_ShadowHeir_Tattered_2 = { 25, 258, 255, 84, 26, 0, 141 },
        TrimFlame_LH_ShadowHeir_Tattered_3 = { 25, 344, 255, 84, 26, 0, 141 },
        TrimFlame_LH_ShadowHeir_Tattered_4 = { 25, 430, 255, 84, 26, 0, 141 },
        TrimFlame_LH_ShadowHeir_Tattered_5 = { 25, 516, 255, 84, 26, 0, 141 },
        TrimFlame_LH_ShadowHeir_Tattered_6 = { 25, 602, 255, 84, 26, 0, 141 },
        TrimFlame_LH_ShadowHeir_Tattered_7 = { 25, 688, 255, 84, 26, 0, 141 },
        TrimFlame_LH_ShadowHeir_Tattered_8 = { 25, 774, 255, 84, 26, 0, 141 },
        TrimFlame_LH_ShadowHeir_Tattered_9 = { 25, 860, 255, 84, 26, 0, 141 },
        TrimFlame_LH_ShadowHeir_Triple_1 = { 25, 858, 531, 84, 21, 0, 145 },
        TrimFlame_LH_ShadowHeir_Triple_10 = { 25, 0, 555, 84, 21, 0, 145 },
        TrimFlame_LH_ShadowHeir_Triple_11 = { 25, 86, 555, 84, 21, 0, 145 },
        TrimFlame_LH_ShadowHeir_Triple_12 = { 25, 172, 555, 84, 21, 0, 145 },
        TrimFlame_LH_ShadowHeir_Triple_2 = { 25, 258, 555, 84, 21, 0, 145 },
        TrimFlame_LH_ShadowHeir_Triple_3 = { 25, 344, 555, 84, 21, 0, 145 },
        TrimFlame_LH_ShadowHeir_Triple_4 = { 25, 430, 555, 84, 21, 0, 145 },
        TrimFlame_LH_ShadowHeir_Triple_5 = { 25, 516, 555, 84, 21, 0, 145 },
        TrimFlame_LH_ShadowHeir_Triple_6 = { 25, 602, 555, 84, 21, 0, 145 },
        TrimFlame_LH_ShadowHeir_Triple_7 = { 25, 688, 555, 84, 21, 0, 145 },
        TrimFlame_LH_ShadowHeir_Triple_8 = { 25, 774, 555, 84, 21, 0, 145 },
        TrimFlame_LH_ShadowHeir_Triple_9 = { 25, 860, 555, 84, 21, 0, 145 },
        TrimFlame_LH_Starless_Fringe_1 = { 25, 0, 578, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Fringe_10 = { 25, 86, 578, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Fringe_11 = { 25, 172, 578, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Fringe_12 = { 25, 258, 578, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Fringe_2 = { 25, 344, 578, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Fringe_3 = { 25, 430, 578, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Fringe_4 = { 25, 516, 578, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Fringe_5 = { 25, 602, 578, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Fringe_6 = { 25, 688, 578, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Fringe_7 = { 25, 774, 578, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Fringe_8 = { 25, 860, 578, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Fringe_9 = { 25, 0, 601, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Pelt_1 = { 25, 86, 601, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Pelt_10 = { 25, 172, 601, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Pelt_11 = { 25, 258, 601, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Pelt_12 = { 25, 344, 601, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Pelt_2 = { 25, 430, 601, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Pelt_3 = { 25, 516, 601, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Pelt_4 = { 25, 602, 601, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Pelt_5 = { 25, 688, 601, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Pelt_6 = { 25, 774, 601, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Pelt_7 = { 25, 860, 601, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Pelt_8 = { 25, 0, 624, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Pelt_9 = { 25, 86, 624, 84, 21, 0, 136 },
        TrimFlame_LH_Starless_Point_1 = { 24, 522, 638, 84, 39, 0, 129 },
        TrimFlame_LH_Starless_Point_10 = { 24, 608, 638, 84, 39, 0, 129 },
        TrimFlame_LH_Starless_Point_11 = { 24, 694, 638, 84, 39, 0, 129 },
        TrimFlame_LH_Starless_Point_12 = { 24, 780, 638, 84, 39, 0, 129 },
        TrimFlame_LH_Starless_Point_2 = { 24, 866, 638, 84, 39, 0, 129 },
        TrimFlame_LH_Starless_Point_3 = { 24, 0, 697, 84, 39, 0, 129 },
        TrimFlame_LH_Starless_Point_4 = { 24, 86, 697, 84, 39, 0, 129 },
        TrimFlame_LH_Starless_Point_5 = { 24, 172, 697, 84, 39, 0, 129 },
        TrimFlame_LH_Starless_Point_6 = { 24, 258, 697, 84, 39, 0, 129 },
        TrimFlame_LH_Starless_Point_7 = { 24, 344, 697, 84, 39, 0, 129 },
        TrimFlame_LH_Starless_Point_8 = { 24, 430, 697, 84, 39, 0, 129 },
        TrimFlame_LH_Starless_Point_9 = { 24, 516, 697, 84, 39, 0, 129 },
        TrimFlame_LH_Starless_Swallow_1 = { 24, 688, 738, 84, 35, 0, 132 },
        TrimFlame_LH_Starless_Swallow_10 = { 24, 774, 738, 84, 35, 0, 132 },
        TrimFlame_LH_Starless_Swallow_11 = { 24, 860, 738, 84, 35, 0, 132 },
        TrimFlame_LH_Starless_Swallow_12 = { 24, 0, 779, 84, 35, 0, 132 },
        TrimFlame_LH_Starless_Swallow_2 = { 24, 86, 779, 84, 35, 0, 132 },
        TrimFlame_LH_Starless_Swallow_3 = { 24, 172, 779, 84, 35, 0, 132 },
        TrimFlame_LH_Starless_Swallow_4 = { 24, 258, 779, 84, 35, 0, 132 },
        TrimFlame_LH_Starless_Swallow_5 = { 24, 344, 779, 84, 35, 0, 132 },
        TrimFlame_LH_Starless_Swallow_6 = { 24, 430, 779, 84, 35, 0, 132 },
        TrimFlame_LH_Starless_Swallow_7 = { 24, 516, 779, 84, 35, 0, 132 },
        TrimFlame_LH_Starless_Swallow_8 = { 24, 602, 779, 84, 35, 0, 132 },
        TrimFlame_LH_Starless_Swallow_9 = { 24, 688, 779, 84, 35, 0, 132 },
        TrimFlame_LH_Starless_Tattered_1 = { 24, 86, 927, 84, 34, 0, 137 },
        TrimFlame_LH_Starless_Tattered_10 = { 24, 172, 927, 84, 34, 0, 137 },
        TrimFlame_LH_Starless_Tattered_11 = { 24, 258, 927, 84, 34, 0, 137 },
        TrimFlame_LH_Starless_Tattered_12 = { 24, 344, 927, 84, 34, 0, 137 },
        TrimFlame_LH_Starless_Tattered_2 = { 24, 430, 927, 84, 34, 0, 137 },
        TrimFlame_LH_Starless_Tattered_3 = { 24, 516, 927, 84, 34, 0, 137 },
        TrimFlame_LH_Starless_Tattered_4 = { 24, 602, 927, 84, 34, 0, 137 },
        TrimFlame_LH_Starless_Tattered_5 = { 24, 688, 927, 84, 34, 0, 137 },
        TrimFlame_LH_Starless_Tattered_6 = { 24, 774, 927, 84, 34, 0, 137 },
        TrimFlame_LH_Starless_Tattered_7 = { 24, 860, 927, 84, 34, 0, 137 },
        TrimFlame_LH_Starless_Tattered_8 = { 24, 0, 964, 84, 34, 0, 137 },
        TrimFlame_LH_Starless_Tattered_9 = { 24, 86, 964, 84, 34, 0, 137 },
        TrimFlame_LH_Starless_Triple_1 = { 24, 774, 779, 84, 35, 0, 133 },
        TrimFlame_LH_Starless_Triple_10 = { 24, 860, 779, 84, 35, 0, 133 },
        TrimFlame_LH_Starless_Triple_11 = { 24, 0, 816, 84, 35, 0, 133 },
        TrimFlame_LH_Starless_Triple_12 = { 24, 86, 816, 84, 35, 0, 133 },
        TrimFlame_LH_Starless_Triple_2 = { 24, 172, 816, 84, 35, 0, 133 },
        TrimFlame_LH_Starless_Triple_3 = { 24, 258, 816, 84, 35, 0, 133 },
        TrimFlame_LH_Starless_Triple_4 = { 24, 344, 816, 84, 35, 0, 133 },
        TrimFlame_LH_Starless_Triple_5 = { 24, 430, 816, 84, 35, 0, 133 },
        TrimFlame_LH_Starless_Triple_6 = { 24, 516, 816, 84, 35, 0, 133 },
        TrimFlame_LH_Starless_Triple_7 = { 24, 602, 816, 84, 35, 0, 133 },
        TrimFlame_LH_Starless_Triple_8 = { 24, 688, 816, 84, 35, 0, 133 },
        TrimFlame_LH_Starless_Triple_9 = { 24, 774, 816, 84, 35, 0, 133 },
        TrimFlame_LH_StolenLight_Fringe_1 = { 26, 0, 276, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Fringe_10 = { 26, 86, 276, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Fringe_11 = { 26, 172, 276, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Fringe_12 = { 26, 258, 276, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Fringe_2 = { 26, 344, 276, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Fringe_3 = { 26, 430, 276, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Fringe_4 = { 26, 516, 276, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Fringe_5 = { 26, 602, 276, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Fringe_6 = { 26, 688, 276, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Fringe_7 = { 26, 774, 276, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Fringe_8 = { 26, 860, 276, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Fringe_9 = { 26, 0, 287, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Pelt_1 = { 26, 86, 287, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Pelt_10 = { 26, 172, 287, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Pelt_11 = { 26, 258, 287, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Pelt_12 = { 26, 344, 287, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Pelt_2 = { 26, 430, 287, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Pelt_3 = { 26, 516, 287, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Pelt_4 = { 26, 602, 287, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Pelt_5 = { 26, 688, 287, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Pelt_6 = { 26, 774, 287, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Pelt_7 = { 26, 860, 287, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Pelt_8 = { 26, 0, 298, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Pelt_9 = { 26, 86, 298, 84, 9, 0, 148 },
        TrimFlame_LH_StolenLight_Point_1 = { 25, 602, 131, 84, 29, 0, 138 },
        TrimFlame_LH_StolenLight_Point_10 = { 25, 688, 131, 84, 29, 0, 138 },
        TrimFlame_LH_StolenLight_Point_11 = { 25, 774, 131, 84, 29, 0, 138 },
        TrimFlame_LH_StolenLight_Point_12 = { 25, 860, 131, 84, 29, 0, 138 },
        TrimFlame_LH_StolenLight_Point_2 = { 25, 0, 162, 84, 29, 0, 138 },
        TrimFlame_LH_StolenLight_Point_3 = { 25, 86, 162, 84, 29, 0, 138 },
        TrimFlame_LH_StolenLight_Point_4 = { 25, 172, 162, 84, 29, 0, 138 },
        TrimFlame_LH_StolenLight_Point_5 = { 25, 258, 162, 84, 29, 0, 138 },
        TrimFlame_LH_StolenLight_Point_6 = { 25, 344, 162, 84, 29, 0, 138 },
        TrimFlame_LH_StolenLight_Point_7 = { 25, 430, 162, 84, 29, 0, 138 },
        TrimFlame_LH_StolenLight_Point_8 = { 25, 516, 162, 84, 29, 0, 138 },
        TrimFlame_LH_StolenLight_Point_9 = { 25, 602, 162, 84, 29, 0, 138 },
        TrimFlame_LH_StolenLight_Swallow_1 = { 25, 860, 761, 84, 20, 0, 147 },
        TrimFlame_LH_StolenLight_Swallow_10 = { 25, 0, 783, 84, 20, 0, 147 },
        TrimFlame_LH_StolenLight_Swallow_11 = { 25, 86, 783, 84, 20, 0, 147 },
        TrimFlame_LH_StolenLight_Swallow_12 = { 25, 172, 783, 84, 20, 0, 147 },
        TrimFlame_LH_StolenLight_Swallow_2 = { 25, 258, 783, 84, 20, 0, 147 },
        TrimFlame_LH_StolenLight_Swallow_3 = { 25, 344, 783, 84, 20, 0, 147 },
        TrimFlame_LH_StolenLight_Swallow_4 = { 25, 430, 783, 84, 20, 0, 147 },
        TrimFlame_LH_StolenLight_Swallow_5 = { 25, 516, 783, 84, 20, 0, 147 },
        TrimFlame_LH_StolenLight_Swallow_6 = { 25, 602, 783, 84, 20, 0, 147 },
        TrimFlame_LH_StolenLight_Swallow_7 = { 25, 688, 783, 84, 20, 0, 147 },
        TrimFlame_LH_StolenLight_Swallow_8 = { 25, 774, 783, 84, 20, 0, 147 },
        TrimFlame_LH_StolenLight_Swallow_9 = { 25, 860, 783, 84, 20, 0, 147 },
        TrimFlame_LH_StolenLight_Tattered_1 = { 25, 0, 283, 84, 26, 0, 141 },
        TrimFlame_LH_StolenLight_Tattered_10 = { 25, 86, 283, 84, 26, 0, 141 },
        TrimFlame_LH_StolenLight_Tattered_11 = { 25, 172, 283, 84, 26, 0, 141 },
        TrimFlame_LH_StolenLight_Tattered_12 = { 25, 258, 283, 84, 26, 0, 141 },
        TrimFlame_LH_StolenLight_Tattered_2 = { 25, 344, 283, 84, 26, 0, 141 },
        TrimFlame_LH_StolenLight_Tattered_3 = { 25, 430, 283, 84, 26, 0, 141 },
        TrimFlame_LH_StolenLight_Tattered_4 = { 25, 516, 283, 84, 26, 0, 141 },
        TrimFlame_LH_StolenLight_Tattered_5 = { 25, 602, 283, 84, 26, 0, 141 },
        TrimFlame_LH_StolenLight_Tattered_6 = { 25, 688, 283, 84, 26, 0, 141 },
        TrimFlame_LH_StolenLight_Tattered_7 = { 25, 774, 283, 84, 26, 0, 141 },
        TrimFlame_LH_StolenLight_Tattered_8 = { 25, 860, 283, 84, 26, 0, 141 },
        TrimFlame_LH_StolenLight_Tattered_9 = { 25, 0, 311, 84, 26, 0, 141 },
        TrimFlame_LH_StolenLight_Triple_1 = { 25, 172, 624, 84, 21, 0, 145 },
        TrimFlame_LH_StolenLight_Triple_10 = { 25, 258, 624, 84, 21, 0, 145 },
        TrimFlame_LH_StolenLight_Triple_11 = { 25, 344, 624, 84, 21, 0, 145 },
        TrimFlame_LH_StolenLight_Triple_12 = { 25, 430, 624, 84, 21, 0, 145 },
        TrimFlame_LH_StolenLight_Triple_2 = { 25, 516, 624, 84, 21, 0, 145 },
        TrimFlame_LH_StolenLight_Triple_3 = { 25, 602, 624, 84, 21, 0, 145 },
        TrimFlame_LH_StolenLight_Triple_4 = { 25, 688, 624, 84, 21, 0, 145 },
        TrimFlame_LH_StolenLight_Triple_5 = { 25, 774, 624, 84, 21, 0, 145 },
        TrimFlame_LH_StolenLight_Triple_6 = { 25, 860, 624, 84, 21, 0, 145 },
        TrimFlame_LH_StolenLight_Triple_7 = { 25, 0, 647, 84, 21, 0, 145 },
        TrimFlame_LH_StolenLight_Triple_8 = { 25, 86, 647, 84, 21, 0, 145 },
        TrimFlame_LH_StolenLight_Triple_9 = { 25, 172, 647, 84, 21, 0, 145 },
        TrimFlame_L_LastVow_Fringe_1 = { 25, 872, 1002, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Fringe_10 = { 26, 0, 0, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Fringe_11 = { 26, 86, 0, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Fringe_12 = { 26, 172, 0, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Fringe_2 = { 26, 258, 0, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Fringe_3 = { 26, 344, 0, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Fringe_4 = { 26, 430, 0, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Fringe_5 = { 26, 516, 0, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Fringe_6 = { 26, 602, 0, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Fringe_7 = { 26, 688, 0, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Fringe_8 = { 26, 774, 0, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Fringe_9 = { 26, 860, 0, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Pelt_1 = { 26, 0, 16, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Pelt_10 = { 26, 86, 16, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Pelt_11 = { 26, 172, 16, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Pelt_12 = { 26, 258, 16, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Pelt_2 = { 26, 344, 16, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Pelt_3 = { 26, 430, 16, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Pelt_4 = { 26, 516, 16, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Pelt_5 = { 26, 602, 16, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Pelt_6 = { 26, 688, 16, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Pelt_7 = { 26, 774, 16, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Pelt_8 = { 26, 860, 16, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Pelt_9 = { 26, 0, 32, 84, 14, 0, 121 },
        TrimFlame_L_LastVow_Point_1 = { 24, 172, 964, 84, 32, 0, 113 },
        TrimFlame_L_LastVow_Point_10 = { 24, 258, 964, 84, 32, 0, 113 },
        TrimFlame_L_LastVow_Point_11 = { 24, 344, 964, 84, 32, 0, 113 },
        TrimFlame_L_LastVow_Point_12 = { 24, 430, 964, 84, 32, 0, 113 },
        TrimFlame_L_LastVow_Point_2 = { 24, 516, 964, 84, 32, 0, 113 },
        TrimFlame_L_LastVow_Point_3 = { 24, 602, 964, 84, 32, 0, 113 },
        TrimFlame_L_LastVow_Point_4 = { 24, 688, 964, 84, 32, 0, 113 },
        TrimFlame_L_LastVow_Point_5 = { 24, 774, 964, 84, 32, 0, 113 },
        TrimFlame_L_LastVow_Point_6 = { 24, 860, 964, 84, 32, 0, 113 },
        TrimFlame_L_LastVow_Point_7 = { 25, 0, 0, 84, 32, 0, 113 },
        TrimFlame_L_LastVow_Point_8 = { 25, 86, 0, 84, 32, 0, 113 },
        TrimFlame_L_LastVow_Point_9 = { 25, 172, 0, 84, 32, 0, 113 },
        TrimFlame_L_LastVow_Swallow_1 = { 25, 86, 311, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Swallow_10 = { 25, 172, 311, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Swallow_11 = { 25, 258, 311, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Swallow_12 = { 25, 344, 311, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Swallow_2 = { 25, 430, 311, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Swallow_3 = { 25, 516, 311, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Swallow_4 = { 25, 602, 311, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Swallow_5 = { 25, 688, 311, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Swallow_6 = { 25, 774, 311, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Swallow_7 = { 25, 860, 311, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Swallow_8 = { 25, 0, 339, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Swallow_9 = { 25, 86, 339, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Tattered_1 = { 25, 172, 339, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Tattered_10 = { 25, 258, 339, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Tattered_11 = { 25, 344, 339, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Tattered_12 = { 25, 430, 339, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Tattered_2 = { 25, 516, 339, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Tattered_3 = { 25, 602, 339, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Tattered_4 = { 25, 688, 339, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Tattered_5 = { 25, 774, 339, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Tattered_6 = { 25, 860, 339, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Tattered_7 = { 25, 0, 367, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Tattered_8 = { 25, 86, 367, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Tattered_9 = { 25, 172, 367, 84, 26, 0, 119 },
        TrimFlame_L_LastVow_Triple_1 = { 25, 200, 505, 84, 22, 0, 122 },
        TrimFlame_L_LastVow_Triple_10 = { 25, 286, 505, 84, 22, 0, 122 },
        TrimFlame_L_LastVow_Triple_11 = { 25, 372, 505, 84, 22, 0, 122 },
        TrimFlame_L_LastVow_Triple_12 = { 25, 458, 505, 84, 22, 0, 122 },
        TrimFlame_L_LastVow_Triple_2 = { 25, 544, 505, 84, 22, 0, 122 },
        TrimFlame_L_LastVow_Triple_3 = { 25, 630, 505, 84, 22, 0, 122 },
        TrimFlame_L_LastVow_Triple_4 = { 25, 716, 505, 84, 22, 0, 122 },
        TrimFlame_L_LastVow_Triple_5 = { 25, 802, 505, 84, 22, 0, 122 },
        TrimFlame_L_LastVow_Triple_6 = { 25, 888, 505, 84, 22, 0, 122 },
        TrimFlame_L_LastVow_Triple_7 = { 25, 0, 531, 84, 22, 0, 122 },
        TrimFlame_L_LastVow_Triple_8 = { 25, 86, 531, 84, 22, 0, 122 },
        TrimFlame_L_LastVow_Triple_9 = { 25, 172, 531, 84, 22, 0, 122 },
        TrimFlame_L_ShadowHeir_Fringe_1 = { 26, 172, 298, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Fringe_10 = { 26, 258, 298, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Fringe_11 = { 26, 344, 298, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Fringe_12 = { 26, 430, 298, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Fringe_2 = { 26, 516, 298, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Fringe_3 = { 26, 602, 298, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Fringe_4 = { 26, 688, 298, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Fringe_5 = { 26, 774, 298, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Fringe_6 = { 26, 860, 298, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Fringe_7 = { 26, 0, 309, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Fringe_8 = { 26, 86, 309, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Fringe_9 = { 26, 172, 309, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Pelt_1 = { 26, 258, 309, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Pelt_10 = { 26, 344, 309, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Pelt_11 = { 26, 430, 309, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Pelt_12 = { 26, 516, 309, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Pelt_2 = { 26, 602, 309, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Pelt_3 = { 26, 688, 309, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Pelt_4 = { 26, 774, 309, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Pelt_5 = { 26, 860, 309, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Pelt_6 = { 26, 0, 320, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Pelt_7 = { 26, 86, 320, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Pelt_8 = { 26, 172, 320, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Pelt_9 = { 26, 258, 320, 84, 9, 0, 126 },
        TrimFlame_L_ShadowHeir_Point_1 = { 25, 688, 162, 84, 29, 0, 116 },
        TrimFlame_L_ShadowHeir_Point_10 = { 25, 774, 162, 84, 29, 0, 116 },
        TrimFlame_L_ShadowHeir_Point_11 = { 25, 860, 162, 84, 29, 0, 116 },
        TrimFlame_L_ShadowHeir_Point_12 = { 25, 0, 193, 84, 29, 0, 116 },
        TrimFlame_L_ShadowHeir_Point_2 = { 25, 86, 193, 84, 29, 0, 116 },
        TrimFlame_L_ShadowHeir_Point_3 = { 25, 172, 193, 84, 29, 0, 116 },
        TrimFlame_L_ShadowHeir_Point_4 = { 25, 258, 193, 84, 29, 0, 116 },
        TrimFlame_L_ShadowHeir_Point_5 = { 25, 344, 193, 84, 29, 0, 116 },
        TrimFlame_L_ShadowHeir_Point_6 = { 25, 430, 193, 84, 29, 0, 116 },
        TrimFlame_L_ShadowHeir_Point_7 = { 25, 516, 193, 84, 29, 0, 116 },
        TrimFlame_L_ShadowHeir_Point_8 = { 25, 602, 193, 84, 29, 0, 116 },
        TrimFlame_L_ShadowHeir_Point_9 = { 25, 688, 193, 84, 29, 0, 116 },
        TrimFlame_L_ShadowHeir_Swallow_1 = { 25, 430, 423, 84, 25, 0, 120 },
        TrimFlame_L_ShadowHeir_Swallow_10 = { 25, 516, 423, 84, 25, 0, 120 },
        TrimFlame_L_ShadowHeir_Swallow_11 = { 25, 602, 423, 84, 25, 0, 120 },
        TrimFlame_L_ShadowHeir_Swallow_12 = { 25, 688, 423, 84, 25, 0, 120 },
        TrimFlame_L_ShadowHeir_Swallow_2 = { 25, 774, 423, 84, 25, 0, 120 },
        TrimFlame_L_ShadowHeir_Swallow_3 = { 25, 860, 423, 84, 25, 0, 120 },
        TrimFlame_L_ShadowHeir_Swallow_4 = { 25, 0, 451, 84, 25, 0, 120 },
        TrimFlame_L_ShadowHeir_Swallow_5 = { 25, 86, 451, 84, 25, 0, 120 },
        TrimFlame_L_ShadowHeir_Swallow_6 = { 25, 172, 451, 84, 25, 0, 120 },
        TrimFlame_L_ShadowHeir_Swallow_7 = { 25, 258, 451, 84, 25, 0, 120 },
        TrimFlame_L_ShadowHeir_Swallow_8 = { 25, 344, 451, 84, 25, 0, 120 },
        TrimFlame_L_ShadowHeir_Swallow_9 = { 25, 430, 451, 84, 25, 0, 120 },
        TrimFlame_L_ShadowHeir_Tattered_1 = { 25, 258, 367, 84, 26, 0, 119 },
        TrimFlame_L_ShadowHeir_Tattered_10 = { 25, 344, 367, 84, 26, 0, 119 },
        TrimFlame_L_ShadowHeir_Tattered_11 = { 25, 430, 367, 84, 26, 0, 119 },
        TrimFlame_L_ShadowHeir_Tattered_12 = { 25, 516, 367, 84, 26, 0, 119 },
        TrimFlame_L_ShadowHeir_Tattered_2 = { 25, 602, 367, 84, 26, 0, 119 },
        TrimFlame_L_ShadowHeir_Tattered_3 = { 25, 688, 367, 84, 26, 0, 119 },
        TrimFlame_L_ShadowHeir_Tattered_4 = { 25, 774, 367, 84, 26, 0, 119 },
        TrimFlame_L_ShadowHeir_Tattered_5 = { 25, 860, 367, 84, 26, 0, 119 },
        TrimFlame_L_ShadowHeir_Tattered_6 = { 25, 0, 395, 84, 26, 0, 119 },
        TrimFlame_L_ShadowHeir_Tattered_7 = { 25, 86, 395, 84, 26, 0, 119 },
        TrimFlame_L_ShadowHeir_Tattered_8 = { 25, 172, 395, 84, 26, 0, 119 },
        TrimFlame_L_ShadowHeir_Tattered_9 = { 25, 258, 395, 84, 26, 0, 119 },
        TrimFlame_L_ShadowHeir_Triple_1 = { 25, 258, 647, 84, 21, 0, 123 },
        TrimFlame_L_ShadowHeir_Triple_10 = { 25, 344, 647, 84, 21, 0, 123 },
        TrimFlame_L_ShadowHeir_Triple_11 = { 25, 430, 647, 84, 21, 0, 123 },
        TrimFlame_L_ShadowHeir_Triple_12 = { 25, 516, 647, 84, 21, 0, 123 },
        TrimFlame_L_ShadowHeir_Triple_2 = { 25, 602, 647, 84, 21, 0, 123 },
        TrimFlame_L_ShadowHeir_Triple_3 = { 25, 688, 647, 84, 21, 0, 123 },
        TrimFlame_L_ShadowHeir_Triple_4 = { 25, 774, 647, 84, 21, 0, 123 },
        TrimFlame_L_ShadowHeir_Triple_5 = { 25, 860, 647, 84, 21, 0, 123 },
        TrimFlame_L_ShadowHeir_Triple_6 = { 25, 0, 670, 84, 21, 0, 123 },
        TrimFlame_L_ShadowHeir_Triple_7 = { 25, 86, 670, 84, 21, 0, 123 },
        TrimFlame_L_ShadowHeir_Triple_8 = { 25, 172, 670, 84, 21, 0, 123 },
        TrimFlame_L_ShadowHeir_Triple_9 = { 25, 258, 670, 84, 21, 0, 123 },
        TrimFlame_L_Starless_Fringe_1 = { 25, 504, 947, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Fringe_10 = { 25, 590, 947, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Fringe_11 = { 25, 676, 947, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Fringe_12 = { 25, 762, 947, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Fringe_2 = { 25, 848, 947, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Fringe_3 = { 25, 934, 947, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Fringe_4 = { 25, 0, 966, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Fringe_5 = { 25, 86, 966, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Fringe_6 = { 25, 172, 966, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Fringe_7 = { 25, 258, 966, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Fringe_8 = { 25, 344, 966, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Fringe_9 = { 25, 430, 966, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Pelt_1 = { 25, 516, 966, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Pelt_10 = { 25, 602, 966, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Pelt_11 = { 25, 688, 966, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Pelt_12 = { 25, 774, 966, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Pelt_2 = { 25, 860, 966, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Pelt_3 = { 25, 0, 984, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Pelt_4 = { 25, 86, 984, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Pelt_5 = { 25, 172, 984, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Pelt_6 = { 25, 258, 984, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Pelt_7 = { 25, 344, 984, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Pelt_8 = { 25, 430, 984, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Pelt_9 = { 25, 516, 984, 84, 16, 0, 119 },
        TrimFlame_L_Starless_Point_1 = { 24, 602, 697, 84, 39, 0, 107 },
        TrimFlame_L_Starless_Point_10 = { 24, 688, 697, 84, 39, 0, 107 },
        TrimFlame_L_Starless_Point_11 = { 24, 774, 697, 84, 39, 0, 107 },
        TrimFlame_L_Starless_Point_12 = { 24, 860, 697, 84, 39, 0, 107 },
        TrimFlame_L_Starless_Point_2 = { 24, 0, 738, 84, 39, 0, 107 },
        TrimFlame_L_Starless_Point_3 = { 24, 86, 738, 84, 39, 0, 107 },
        TrimFlame_L_Starless_Point_4 = { 24, 172, 738, 84, 39, 0, 107 },
        TrimFlame_L_Starless_Point_5 = { 24, 258, 738, 84, 39, 0, 107 },
        TrimFlame_L_Starless_Point_6 = { 24, 344, 738, 84, 39, 0, 107 },
        TrimFlame_L_Starless_Point_7 = { 24, 430, 738, 84, 39, 0, 107 },
        TrimFlame_L_Starless_Point_8 = { 24, 516, 738, 84, 39, 0, 107 },
        TrimFlame_L_Starless_Point_9 = { 24, 602, 738, 84, 39, 0, 107 },
        TrimFlame_L_Starless_Swallow_1 = { 24, 860, 816, 84, 35, 0, 110 },
        TrimFlame_L_Starless_Swallow_10 = { 24, 0, 853, 84, 35, 0, 110 },
        TrimFlame_L_Starless_Swallow_11 = { 24, 86, 853, 84, 35, 0, 110 },
        TrimFlame_L_Starless_Swallow_12 = { 24, 172, 853, 84, 35, 0, 110 },
        TrimFlame_L_Starless_Swallow_2 = { 24, 258, 853, 84, 35, 0, 110 },
        TrimFlame_L_Starless_Swallow_3 = { 24, 344, 853, 84, 35, 0, 110 },
        TrimFlame_L_Starless_Swallow_4 = { 24, 430, 853, 84, 35, 0, 110 },
        TrimFlame_L_Starless_Swallow_5 = { 24, 516, 853, 84, 35, 0, 110 },
        TrimFlame_L_Starless_Swallow_6 = { 24, 602, 853, 84, 35, 0, 110 },
        TrimFlame_L_Starless_Swallow_7 = { 24, 688, 853, 84, 35, 0, 110 },
        TrimFlame_L_Starless_Swallow_8 = { 24, 774, 853, 84, 35, 0, 110 },
        TrimFlame_L_Starless_Swallow_9 = { 24, 860, 853, 84, 35, 0, 110 },
        TrimFlame_L_Starless_Tattered_1 = { 25, 430, 67, 84, 30, 0, 119 },
        TrimFlame_L_Starless_Tattered_10 = { 25, 516, 67, 84, 30, 0, 119 },
        TrimFlame_L_Starless_Tattered_11 = { 25, 602, 67, 84, 30, 0, 119 },
        TrimFlame_L_Starless_Tattered_12 = { 25, 688, 67, 84, 30, 0, 119 },
        TrimFlame_L_Starless_Tattered_2 = { 25, 774, 67, 84, 30, 0, 119 },
        TrimFlame_L_Starless_Tattered_3 = { 25, 860, 67, 84, 30, 0, 119 },
        TrimFlame_L_Starless_Tattered_4 = { 25, 0, 99, 84, 30, 0, 119 },
        TrimFlame_L_Starless_Tattered_5 = { 25, 86, 99, 84, 30, 0, 119 },
        TrimFlame_L_Starless_Tattered_6 = { 25, 172, 99, 84, 30, 0, 119 },
        TrimFlame_L_Starless_Tattered_7 = { 25, 258, 99, 84, 30, 0, 119 },
        TrimFlame_L_Starless_Tattered_8 = { 25, 344, 99, 84, 30, 0, 119 },
        TrimFlame_L_Starless_Tattered_9 = { 25, 430, 99, 84, 30, 0, 119 },
        TrimFlame_L_Starless_Triple_1 = { 24, 0, 890, 84, 35, 0, 111 },
        TrimFlame_L_Starless_Triple_10 = { 24, 86, 890, 84, 35, 0, 111 },
        TrimFlame_L_Starless_Triple_11 = { 24, 172, 890, 84, 35, 0, 111 },
        TrimFlame_L_Starless_Triple_12 = { 24, 258, 890, 84, 35, 0, 111 },
        TrimFlame_L_Starless_Triple_2 = { 24, 344, 890, 84, 35, 0, 111 },
        TrimFlame_L_Starless_Triple_3 = { 24, 430, 890, 84, 35, 0, 111 },
        TrimFlame_L_Starless_Triple_4 = { 24, 516, 890, 84, 35, 0, 111 },
        TrimFlame_L_Starless_Triple_5 = { 24, 602, 890, 84, 35, 0, 111 },
        TrimFlame_L_Starless_Triple_6 = { 24, 688, 890, 84, 35, 0, 111 },
        TrimFlame_L_Starless_Triple_7 = { 24, 774, 890, 84, 35, 0, 111 },
        TrimFlame_L_Starless_Triple_8 = { 24, 860, 890, 84, 35, 0, 111 },
        TrimFlame_L_Starless_Triple_9 = { 24, 0, 927, 84, 35, 0, 111 },
        TrimFlame_L_StolenLight_Fringe_1 = { 26, 344, 320, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Fringe_10 = { 26, 430, 320, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Fringe_11 = { 26, 516, 320, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Fringe_12 = { 26, 602, 320, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Fringe_2 = { 26, 688, 320, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Fringe_3 = { 26, 774, 320, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Fringe_4 = { 26, 860, 320, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Fringe_5 = { 26, 0, 331, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Fringe_6 = { 26, 86, 331, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Fringe_7 = { 26, 172, 331, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Fringe_8 = { 26, 258, 331, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Fringe_9 = { 26, 344, 331, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Pelt_1 = { 26, 430, 331, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Pelt_10 = { 26, 516, 331, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Pelt_11 = { 26, 602, 331, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Pelt_12 = { 26, 688, 331, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Pelt_2 = { 26, 774, 331, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Pelt_3 = { 26, 860, 331, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Pelt_4 = { 26, 0, 342, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Pelt_5 = { 26, 86, 342, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Pelt_6 = { 26, 172, 342, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Pelt_7 = { 26, 258, 342, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Pelt_8 = { 26, 344, 342, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Pelt_9 = { 26, 430, 342, 84, 9, 0, 126 },
        TrimFlame_L_StolenLight_Point_1 = { 25, 774, 193, 84, 29, 0, 116 },
        TrimFlame_L_StolenLight_Point_10 = { 25, 860, 193, 84, 29, 0, 116 },
        TrimFlame_L_StolenLight_Point_11 = { 25, 0, 224, 84, 29, 0, 116 },
        TrimFlame_L_StolenLight_Point_12 = { 25, 86, 224, 84, 29, 0, 116 },
        TrimFlame_L_StolenLight_Point_2 = { 25, 172, 224, 84, 29, 0, 116 },
        TrimFlame_L_StolenLight_Point_3 = { 25, 258, 224, 84, 29, 0, 116 },
        TrimFlame_L_StolenLight_Point_4 = { 25, 344, 224, 84, 29, 0, 116 },
        TrimFlame_L_StolenLight_Point_5 = { 25, 430, 224, 84, 29, 0, 116 },
        TrimFlame_L_StolenLight_Point_6 = { 25, 516, 224, 84, 29, 0, 116 },
        TrimFlame_L_StolenLight_Point_7 = { 25, 602, 224, 84, 29, 0, 116 },
        TrimFlame_L_StolenLight_Point_8 = { 25, 688, 224, 84, 29, 0, 116 },
        TrimFlame_L_StolenLight_Point_9 = { 25, 774, 224, 84, 29, 0, 116 },
        TrimFlame_L_StolenLight_Swallow_1 = { 25, 516, 451, 84, 25, 0, 120 },
        TrimFlame_L_StolenLight_Swallow_10 = { 25, 602, 451, 84, 25, 0, 120 },
        TrimFlame_L_StolenLight_Swallow_11 = { 25, 688, 451, 84, 25, 0, 120 },
        TrimFlame_L_StolenLight_Swallow_12 = { 25, 774, 451, 84, 25, 0, 120 },
        TrimFlame_L_StolenLight_Swallow_2 = { 25, 860, 451, 84, 25, 0, 120 },
        TrimFlame_L_StolenLight_Swallow_3 = { 25, 0, 478, 84, 25, 0, 120 },
        TrimFlame_L_StolenLight_Swallow_4 = { 25, 86, 478, 84, 25, 0, 120 },
        TrimFlame_L_StolenLight_Swallow_5 = { 25, 172, 478, 84, 25, 0, 120 },
        TrimFlame_L_StolenLight_Swallow_6 = { 25, 258, 478, 84, 25, 0, 120 },
        TrimFlame_L_StolenLight_Swallow_7 = { 25, 344, 478, 84, 25, 0, 120 },
        TrimFlame_L_StolenLight_Swallow_8 = { 25, 430, 478, 84, 25, 0, 120 },
        TrimFlame_L_StolenLight_Swallow_9 = { 25, 516, 478, 84, 25, 0, 120 },
        TrimFlame_L_StolenLight_Tattered_1 = { 25, 344, 395, 84, 26, 0, 119 },
        TrimFlame_L_StolenLight_Tattered_10 = { 25, 430, 395, 84, 26, 0, 119 },
        TrimFlame_L_StolenLight_Tattered_11 = { 25, 516, 395, 84, 26, 0, 119 },
        TrimFlame_L_StolenLight_Tattered_12 = { 25, 602, 395, 84, 26, 0, 119 },
        TrimFlame_L_StolenLight_Tattered_2 = { 25, 688, 395, 84, 26, 0, 119 },
        TrimFlame_L_StolenLight_Tattered_3 = { 25, 774, 395, 84, 26, 0, 119 },
        TrimFlame_L_StolenLight_Tattered_4 = { 25, 860, 395, 84, 26, 0, 119 },
        TrimFlame_L_StolenLight_Tattered_5 = { 25, 0, 423, 84, 26, 0, 119 },
        TrimFlame_L_StolenLight_Tattered_6 = { 25, 86, 423, 84, 26, 0, 119 },
        TrimFlame_L_StolenLight_Tattered_7 = { 25, 172, 423, 84, 26, 0, 119 },
        TrimFlame_L_StolenLight_Tattered_8 = { 25, 258, 423, 84, 26, 0, 119 },
        TrimFlame_L_StolenLight_Tattered_9 = { 25, 344, 423, 84, 26, 0, 119 },
        TrimFlame_L_StolenLight_Triple_1 = { 25, 344, 670, 84, 21, 0, 123 },
        TrimFlame_L_StolenLight_Triple_10 = { 25, 430, 670, 84, 21, 0, 123 },
        TrimFlame_L_StolenLight_Triple_11 = { 25, 516, 670, 84, 21, 0, 123 },
        TrimFlame_L_StolenLight_Triple_12 = { 25, 602, 670, 84, 21, 0, 123 },
        TrimFlame_L_StolenLight_Triple_2 = { 25, 688, 670, 84, 21, 0, 123 },
        TrimFlame_L_StolenLight_Triple_3 = { 25, 774, 670, 84, 21, 0, 123 },
        TrimFlame_L_StolenLight_Triple_4 = { 25, 860, 670, 84, 21, 0, 123 },
        TrimFlame_L_StolenLight_Triple_5 = { 25, 0, 693, 84, 21, 0, 123 },
        TrimFlame_L_StolenLight_Triple_6 = { 25, 86, 693, 84, 21, 0, 123 },
        TrimFlame_L_StolenLight_Triple_7 = { 25, 172, 693, 84, 21, 0, 123 },
        TrimFlame_L_StolenLight_Triple_8 = { 25, 258, 693, 84, 21, 0, 123 },
        TrimFlame_L_StolenLight_Triple_9 = { 25, 344, 693, 84, 21, 0, 123 },
        TrimFlame_T_LastVow_Fringe_1 = { 26, 516, 342, 54, 9, 3, 103 },
        TrimFlame_T_LastVow_Fringe_10 = { 26, 572, 342, 54, 9, 3, 103 },
        TrimFlame_T_LastVow_Fringe_11 = { 26, 628, 342, 54, 9, 3, 103 },
        TrimFlame_T_LastVow_Fringe_12 = { 26, 684, 342, 54, 9, 3, 103 },
        TrimFlame_T_LastVow_Fringe_2 = { 26, 740, 342, 54, 9, 3, 103 },
        TrimFlame_T_LastVow_Fringe_3 = { 26, 796, 342, 54, 9, 3, 103 },
        TrimFlame_T_LastVow_Fringe_4 = { 26, 852, 342, 54, 9, 3, 103 },
        TrimFlame_T_LastVow_Fringe_5 = { 26, 908, 342, 54, 9, 3, 103 },
        TrimFlame_T_LastVow_Fringe_6 = { 26, 964, 342, 54, 9, 3, 103 },
        TrimFlame_T_LastVow_Fringe_7 = { 26, 0, 353, 54, 9, 3, 103 },
        TrimFlame_T_LastVow_Fringe_8 = { 26, 56, 353, 54, 9, 3, 103 },
        TrimFlame_T_LastVow_Fringe_9 = { 26, 112, 353, 54, 9, 3, 103 },
        TrimFlame_T_LastVow_Pelt_1 = { 26, 168, 353, 54, 9, 3, 101 },
        TrimFlame_T_LastVow_Pelt_10 = { 26, 224, 353, 54, 9, 3, 101 },
        TrimFlame_T_LastVow_Pelt_11 = { 26, 280, 353, 54, 9, 3, 101 },
        TrimFlame_T_LastVow_Pelt_12 = { 26, 336, 353, 54, 9, 3, 101 },
        TrimFlame_T_LastVow_Pelt_2 = { 26, 392, 353, 54, 9, 3, 101 },
        TrimFlame_T_LastVow_Pelt_3 = { 26, 448, 353, 54, 9, 3, 101 },
        TrimFlame_T_LastVow_Pelt_4 = { 26, 504, 353, 54, 9, 3, 101 },
        TrimFlame_T_LastVow_Pelt_5 = { 26, 560, 353, 54, 9, 3, 101 },
        TrimFlame_T_LastVow_Pelt_6 = { 26, 616, 353, 54, 9, 3, 101 },
        TrimFlame_T_LastVow_Pelt_7 = { 26, 672, 353, 54, 9, 3, 101 },
        TrimFlame_T_LastVow_Pelt_8 = { 26, 728, 353, 54, 9, 3, 101 },
        TrimFlame_T_LastVow_Pelt_9 = { 26, 784, 353, 54, 9, 3, 101 },
        TrimFlame_T_LastVow_Point_1 = { 25, 430, 693, 54, 21, 3, 101 },
        TrimFlame_T_LastVow_Point_10 = { 25, 486, 693, 54, 21, 3, 101 },
        TrimFlame_T_LastVow_Point_11 = { 25, 542, 693, 54, 21, 3, 101 },
        TrimFlame_T_LastVow_Point_12 = { 25, 598, 693, 54, 21, 3, 101 },
        TrimFlame_T_LastVow_Point_2 = { 25, 654, 693, 54, 21, 3, 101 },
        TrimFlame_T_LastVow_Point_3 = { 25, 710, 693, 54, 21, 3, 101 },
        TrimFlame_T_LastVow_Point_4 = { 25, 766, 693, 54, 21, 3, 101 },
        TrimFlame_T_LastVow_Point_5 = { 25, 822, 693, 54, 21, 3, 101 },
        TrimFlame_T_LastVow_Point_6 = { 25, 878, 693, 54, 21, 3, 101 },
        TrimFlame_T_LastVow_Point_7 = { 25, 934, 693, 54, 21, 3, 101 },
        TrimFlame_T_LastVow_Point_8 = { 25, 0, 716, 54, 21, 3, 101 },
        TrimFlame_T_LastVow_Point_9 = { 25, 56, 716, 54, 21, 3, 101 },
        TrimFlame_T_LastVow_Swallow_1 = { 25, 850, 889, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Swallow_10 = { 25, 906, 889, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Swallow_11 = { 25, 962, 889, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Swallow_12 = { 25, 0, 909, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Swallow_2 = { 25, 56, 909, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Swallow_3 = { 25, 112, 909, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Swallow_4 = { 25, 168, 909, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Swallow_5 = { 25, 224, 909, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Swallow_6 = { 25, 280, 909, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Swallow_7 = { 25, 336, 909, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Swallow_8 = { 25, 392, 909, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Swallow_9 = { 25, 448, 909, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Tattered_1 = { 25, 200, 1002, 54, 15, 3, 107 },
        TrimFlame_T_LastVow_Tattered_10 = { 25, 256, 1002, 54, 15, 3, 107 },
        TrimFlame_T_LastVow_Tattered_11 = { 25, 312, 1002, 54, 15, 3, 107 },
        TrimFlame_T_LastVow_Tattered_12 = { 25, 368, 1002, 54, 15, 3, 107 },
        TrimFlame_T_LastVow_Tattered_2 = { 25, 424, 1002, 54, 15, 3, 107 },
        TrimFlame_T_LastVow_Tattered_3 = { 25, 480, 1002, 54, 15, 3, 107 },
        TrimFlame_T_LastVow_Tattered_4 = { 25, 536, 1002, 54, 15, 3, 107 },
        TrimFlame_T_LastVow_Tattered_5 = { 25, 592, 1002, 54, 15, 3, 107 },
        TrimFlame_T_LastVow_Tattered_6 = { 25, 648, 1002, 54, 15, 3, 107 },
        TrimFlame_T_LastVow_Tattered_7 = { 25, 704, 1002, 54, 15, 3, 107 },
        TrimFlame_T_LastVow_Tattered_8 = { 25, 760, 1002, 54, 15, 3, 107 },
        TrimFlame_T_LastVow_Tattered_9 = { 25, 816, 1002, 54, 15, 3, 107 },
        TrimFlame_T_LastVow_Triple_1 = { 25, 504, 909, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Triple_10 = { 25, 560, 909, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Triple_11 = { 25, 616, 909, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Triple_12 = { 25, 672, 909, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Triple_2 = { 25, 728, 909, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Triple_3 = { 25, 784, 909, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Triple_4 = { 25, 840, 909, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Triple_5 = { 25, 896, 909, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Triple_6 = { 25, 952, 909, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Triple_7 = { 25, 0, 928, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Triple_8 = { 25, 56, 928, 54, 17, 3, 104 },
        TrimFlame_T_LastVow_Triple_9 = { 25, 112, 928, 54, 17, 3, 104 },
        TrimFlame_T_ShadowHeir_Fringe_1 = { 26, 927, 385, 54, 4, 3, 108 },
        TrimFlame_T_ShadowHeir_Fringe_10 = { 26, 0, 395, 54, 4, 3, 108 },
        TrimFlame_T_ShadowHeir_Fringe_11 = { 26, 56, 395, 54, 4, 3, 108 },
        TrimFlame_T_ShadowHeir_Fringe_12 = { 26, 112, 395, 54, 4, 3, 108 },
        TrimFlame_T_ShadowHeir_Fringe_2 = { 26, 168, 395, 54, 4, 3, 108 },
        TrimFlame_T_ShadowHeir_Fringe_3 = { 26, 224, 395, 54, 4, 3, 108 },
        TrimFlame_T_ShadowHeir_Fringe_4 = { 26, 280, 395, 54, 4, 3, 108 },
        TrimFlame_T_ShadowHeir_Fringe_5 = { 26, 336, 395, 54, 4, 3, 108 },
        TrimFlame_T_ShadowHeir_Fringe_6 = { 26, 392, 395, 54, 4, 3, 108 },
        TrimFlame_T_ShadowHeir_Fringe_7 = { 26, 448, 395, 54, 4, 3, 108 },
        TrimFlame_T_ShadowHeir_Fringe_8 = { 26, 504, 395, 54, 4, 3, 108 },
        TrimFlame_T_ShadowHeir_Fringe_9 = { 26, 560, 395, 54, 4, 3, 108 },
        TrimFlame_T_ShadowHeir_Pelt_1 = { 26, 616, 395, 54, 4, 3, 106 },
        TrimFlame_T_ShadowHeir_Pelt_10 = { 26, 672, 395, 54, 4, 3, 106 },
        TrimFlame_T_ShadowHeir_Pelt_11 = { 26, 728, 395, 54, 4, 3, 106 },
        TrimFlame_T_ShadowHeir_Pelt_12 = { 26, 784, 395, 54, 4, 3, 106 },
        TrimFlame_T_ShadowHeir_Pelt_2 = { 26, 840, 395, 54, 4, 3, 106 },
        TrimFlame_T_ShadowHeir_Pelt_3 = { 26, 896, 395, 54, 4, 3, 106 },
        TrimFlame_T_ShadowHeir_Pelt_4 = { 26, 952, 395, 54, 4, 3, 106 },
        TrimFlame_T_ShadowHeir_Pelt_5 = { 26, 0, 401, 54, 4, 3, 106 },
        TrimFlame_T_ShadowHeir_Pelt_6 = { 26, 56, 401, 54, 4, 3, 106 },
        TrimFlame_T_ShadowHeir_Pelt_7 = { 26, 112, 401, 54, 4, 3, 106 },
        TrimFlame_T_ShadowHeir_Pelt_8 = { 26, 168, 401, 54, 4, 3, 106 },
        TrimFlame_T_ShadowHeir_Pelt_9 = { 26, 224, 401, 54, 4, 3, 106 },
        TrimFlame_T_ShadowHeir_Point_1 = { 25, 168, 928, 54, 17, 3, 105 },
        TrimFlame_T_ShadowHeir_Point_10 = { 25, 224, 928, 54, 17, 3, 105 },
        TrimFlame_T_ShadowHeir_Point_11 = { 25, 280, 928, 54, 17, 3, 105 },
        TrimFlame_T_ShadowHeir_Point_12 = { 25, 336, 928, 54, 17, 3, 105 },
        TrimFlame_T_ShadowHeir_Point_2 = { 25, 392, 928, 54, 17, 3, 105 },
        TrimFlame_T_ShadowHeir_Point_3 = { 25, 448, 928, 54, 17, 3, 105 },
        TrimFlame_T_ShadowHeir_Point_4 = { 25, 504, 928, 54, 17, 3, 105 },
        TrimFlame_T_ShadowHeir_Point_5 = { 25, 560, 928, 54, 17, 3, 105 },
        TrimFlame_T_ShadowHeir_Point_6 = { 25, 616, 928, 54, 17, 3, 105 },
        TrimFlame_T_ShadowHeir_Point_7 = { 25, 672, 928, 54, 17, 3, 105 },
        TrimFlame_T_ShadowHeir_Point_8 = { 25, 728, 928, 54, 17, 3, 105 },
        TrimFlame_T_ShadowHeir_Point_9 = { 25, 784, 928, 54, 17, 3, 105 },
        TrimFlame_T_ShadowHeir_Swallow_1 = { 26, 86, 32, 54, 14, 3, 107 },
        TrimFlame_T_ShadowHeir_Swallow_10 = { 26, 142, 32, 54, 14, 3, 107 },
        TrimFlame_T_ShadowHeir_Swallow_11 = { 26, 198, 32, 54, 14, 3, 107 },
        TrimFlame_T_ShadowHeir_Swallow_12 = { 26, 254, 32, 54, 14, 3, 107 },
        TrimFlame_T_ShadowHeir_Swallow_2 = { 26, 310, 32, 54, 14, 3, 107 },
        TrimFlame_T_ShadowHeir_Swallow_3 = { 26, 366, 32, 54, 14, 3, 107 },
        TrimFlame_T_ShadowHeir_Swallow_4 = { 26, 422, 32, 54, 14, 3, 107 },
        TrimFlame_T_ShadowHeir_Swallow_5 = { 26, 478, 32, 54, 14, 3, 107 },
        TrimFlame_T_ShadowHeir_Swallow_6 = { 26, 534, 32, 54, 14, 3, 107 },
        TrimFlame_T_ShadowHeir_Swallow_7 = { 26, 590, 32, 54, 14, 3, 107 },
        TrimFlame_T_ShadowHeir_Swallow_8 = { 26, 646, 32, 54, 14, 3, 107 },
        TrimFlame_T_ShadowHeir_Swallow_9 = { 26, 702, 32, 54, 14, 3, 107 },
        TrimFlame_T_ShadowHeir_Tattered_1 = { 26, 250, 128, 54, 13, 3, 109 },
        TrimFlame_T_ShadowHeir_Tattered_10 = { 26, 306, 128, 54, 13, 3, 109 },
        TrimFlame_T_ShadowHeir_Tattered_11 = { 26, 362, 128, 54, 13, 3, 109 },
        TrimFlame_T_ShadowHeir_Tattered_12 = { 26, 418, 128, 54, 13, 3, 109 },
        TrimFlame_T_ShadowHeir_Tattered_2 = { 26, 474, 128, 54, 13, 3, 109 },
        TrimFlame_T_ShadowHeir_Tattered_3 = { 26, 530, 128, 54, 13, 3, 109 },
        TrimFlame_T_ShadowHeir_Tattered_4 = { 26, 586, 128, 54, 13, 3, 109 },
        TrimFlame_T_ShadowHeir_Tattered_5 = { 26, 642, 128, 54, 13, 3, 109 },
        TrimFlame_T_ShadowHeir_Tattered_6 = { 26, 698, 128, 54, 13, 3, 109 },
        TrimFlame_T_ShadowHeir_Tattered_7 = { 26, 754, 128, 54, 13, 3, 109 },
        TrimFlame_T_ShadowHeir_Tattered_8 = { 26, 810, 128, 54, 13, 3, 109 },
        TrimFlame_T_ShadowHeir_Tattered_9 = { 26, 866, 128, 54, 13, 3, 109 },
        TrimFlame_T_ShadowHeir_Triple_1 = { 26, 0, 189, 54, 12, 3, 109 },
        TrimFlame_T_ShadowHeir_Triple_10 = { 26, 56, 189, 54, 12, 3, 109 },
        TrimFlame_T_ShadowHeir_Triple_11 = { 26, 112, 189, 54, 12, 3, 109 },
        TrimFlame_T_ShadowHeir_Triple_12 = { 26, 168, 189, 54, 12, 3, 109 },
        TrimFlame_T_ShadowHeir_Triple_2 = { 26, 224, 189, 54, 12, 3, 109 },
        TrimFlame_T_ShadowHeir_Triple_3 = { 26, 280, 189, 54, 12, 3, 109 },
        TrimFlame_T_ShadowHeir_Triple_4 = { 26, 336, 189, 54, 12, 3, 109 },
        TrimFlame_T_ShadowHeir_Triple_5 = { 26, 392, 189, 54, 12, 3, 109 },
        TrimFlame_T_ShadowHeir_Triple_6 = { 26, 448, 189, 54, 12, 3, 109 },
        TrimFlame_T_ShadowHeir_Triple_7 = { 26, 504, 189, 54, 12, 3, 109 },
        TrimFlame_T_ShadowHeir_Triple_8 = { 26, 560, 189, 54, 12, 3, 109 },
        TrimFlame_T_ShadowHeir_Triple_9 = { 26, 616, 189, 54, 12, 3, 109 },
        TrimFlame_T_Starless_Fringe_1 = { 26, 336, 203, 54, 11, 3, 101 },
        TrimFlame_T_Starless_Fringe_10 = { 26, 392, 203, 54, 11, 3, 101 },
        TrimFlame_T_Starless_Fringe_11 = { 26, 448, 203, 54, 11, 3, 101 },
        TrimFlame_T_Starless_Fringe_12 = { 26, 504, 203, 54, 11, 3, 101 },
        TrimFlame_T_Starless_Fringe_2 = { 26, 560, 203, 54, 11, 3, 101 },
        TrimFlame_T_Starless_Fringe_3 = { 26, 616, 203, 54, 11, 3, 101 },
        TrimFlame_T_Starless_Fringe_4 = { 26, 672, 203, 54, 11, 3, 101 },
        TrimFlame_T_Starless_Fringe_5 = { 26, 728, 203, 54, 11, 3, 101 },
        TrimFlame_T_Starless_Fringe_6 = { 26, 784, 203, 54, 11, 3, 101 },
        TrimFlame_T_Starless_Fringe_7 = { 26, 840, 203, 54, 11, 3, 101 },
        TrimFlame_T_Starless_Fringe_8 = { 26, 896, 203, 54, 11, 3, 101 },
        TrimFlame_T_Starless_Fringe_9 = { 26, 952, 203, 54, 11, 3, 101 },
        TrimFlame_T_Starless_Pelt_1 = { 26, 0, 217, 54, 11, 3, 99 },
        TrimFlame_T_Starless_Pelt_10 = { 26, 56, 217, 54, 11, 3, 99 },
        TrimFlame_T_Starless_Pelt_11 = { 26, 112, 217, 54, 11, 3, 99 },
        TrimFlame_T_Starless_Pelt_12 = { 26, 168, 217, 54, 11, 3, 99 },
        TrimFlame_T_Starless_Pelt_2 = { 26, 224, 217, 54, 11, 3, 99 },
        TrimFlame_T_Starless_Pelt_3 = { 26, 280, 217, 54, 11, 3, 99 },
        TrimFlame_T_Starless_Pelt_4 = { 26, 336, 217, 54, 11, 3, 99 },
        TrimFlame_T_Starless_Pelt_5 = { 26, 392, 217, 54, 11, 3, 99 },
        TrimFlame_T_Starless_Pelt_6 = { 26, 448, 217, 54, 11, 3, 99 },
        TrimFlame_T_Starless_Pelt_7 = { 26, 504, 217, 54, 11, 3, 99 },
        TrimFlame_T_Starless_Pelt_8 = { 26, 560, 217, 54, 11, 3, 99 },
        TrimFlame_T_Starless_Pelt_9 = { 26, 616, 217, 54, 11, 3, 99 },
        TrimFlame_T_Starless_Point_1 = { 25, 946, 783, 54, 20, 3, 102 },
        TrimFlame_T_Starless_Point_10 = { 25, 0, 805, 54, 20, 3, 102 },
        TrimFlame_T_Starless_Point_11 = { 25, 56, 805, 54, 20, 3, 102 },
        TrimFlame_T_Starless_Point_12 = { 25, 112, 805, 54, 20, 3, 102 },
        TrimFlame_T_Starless_Point_2 = { 25, 168, 805, 54, 20, 3, 102 },
        TrimFlame_T_Starless_Point_3 = { 25, 224, 805, 54, 20, 3, 102 },
        TrimFlame_T_Starless_Point_4 = { 25, 280, 805, 54, 20, 3, 102 },
        TrimFlame_T_Starless_Point_5 = { 25, 336, 805, 54, 20, 3, 102 },
        TrimFlame_T_Starless_Point_6 = { 25, 392, 805, 54, 20, 3, 102 },
        TrimFlame_T_Starless_Point_7 = { 25, 448, 805, 54, 20, 3, 102 },
        TrimFlame_T_Starless_Point_8 = { 25, 504, 805, 54, 20, 3, 102 },
        TrimFlame_T_Starless_Point_9 = { 25, 560, 805, 54, 20, 3, 102 },
        TrimFlame_T_Starless_Swallow_1 = { 25, 688, 827, 54, 19, 3, 102 },
        TrimFlame_T_Starless_Swallow_10 = { 25, 744, 827, 54, 19, 3, 102 },
        TrimFlame_T_Starless_Swallow_11 = { 25, 800, 827, 54, 19, 3, 102 },
        TrimFlame_T_Starless_Swallow_12 = { 25, 856, 827, 54, 19, 3, 102 },
        TrimFlame_T_Starless_Swallow_2 = { 25, 912, 827, 54, 19, 3, 102 },
        TrimFlame_T_Starless_Swallow_3 = { 25, 968, 827, 54, 19, 3, 102 },
        TrimFlame_T_Starless_Swallow_4 = { 25, 0, 848, 54, 19, 3, 102 },
        TrimFlame_T_Starless_Swallow_5 = { 25, 56, 848, 54, 19, 3, 102 },
        TrimFlame_T_Starless_Swallow_6 = { 25, 112, 848, 54, 19, 3, 102 },
        TrimFlame_T_Starless_Swallow_7 = { 25, 168, 848, 54, 19, 3, 102 },
        TrimFlame_T_Starless_Swallow_8 = { 25, 224, 848, 54, 19, 3, 102 },
        TrimFlame_T_Starless_Swallow_9 = { 25, 280, 848, 54, 19, 3, 102 },
        TrimFlame_T_Starless_Tattered_1 = { 25, 336, 848, 54, 19, 3, 106 },
        TrimFlame_T_Starless_Tattered_10 = { 25, 392, 848, 54, 19, 3, 106 },
        TrimFlame_T_Starless_Tattered_11 = { 25, 448, 848, 54, 19, 3, 106 },
        TrimFlame_T_Starless_Tattered_12 = { 25, 504, 848, 54, 19, 3, 106 },
        TrimFlame_T_Starless_Tattered_2 = { 25, 560, 848, 54, 19, 3, 106 },
        TrimFlame_T_Starless_Tattered_3 = { 25, 616, 848, 54, 19, 3, 106 },
        TrimFlame_T_Starless_Tattered_4 = { 25, 672, 848, 54, 19, 3, 106 },
        TrimFlame_T_Starless_Tattered_5 = { 25, 728, 848, 54, 19, 3, 106 },
        TrimFlame_T_Starless_Tattered_6 = { 25, 784, 848, 54, 19, 3, 106 },
        TrimFlame_T_Starless_Tattered_7 = { 25, 840, 848, 54, 19, 3, 106 },
        TrimFlame_T_Starless_Tattered_8 = { 25, 896, 848, 54, 19, 3, 106 },
        TrimFlame_T_Starless_Tattered_9 = { 25, 952, 848, 54, 19, 3, 106 },
        TrimFlame_T_Starless_Triple_1 = { 25, 0, 869, 54, 18, 3, 104 },
        TrimFlame_T_Starless_Triple_10 = { 25, 56, 869, 54, 18, 3, 104 },
        TrimFlame_T_Starless_Triple_11 = { 25, 112, 869, 54, 18, 3, 104 },
        TrimFlame_T_Starless_Triple_12 = { 25, 168, 869, 54, 18, 3, 104 },
        TrimFlame_T_Starless_Triple_2 = { 25, 224, 869, 54, 18, 3, 104 },
        TrimFlame_T_Starless_Triple_3 = { 25, 280, 869, 54, 18, 3, 104 },
        TrimFlame_T_Starless_Triple_4 = { 25, 336, 869, 54, 18, 3, 104 },
        TrimFlame_T_Starless_Triple_5 = { 25, 392, 869, 54, 18, 3, 104 },
        TrimFlame_T_Starless_Triple_6 = { 25, 448, 869, 54, 18, 3, 104 },
        TrimFlame_T_Starless_Triple_7 = { 25, 504, 869, 54, 18, 3, 104 },
        TrimFlame_T_Starless_Triple_8 = { 25, 560, 869, 54, 18, 3, 104 },
        TrimFlame_T_Starless_Triple_9 = { 25, 616, 869, 54, 18, 3, 104 },
        TrimFlame_T_StolenLight_Fringe_1 = { 26, 280, 401, 54, 4, 3, 108 },
        TrimFlame_T_StolenLight_Fringe_10 = { 26, 336, 401, 54, 4, 3, 108 },
        TrimFlame_T_StolenLight_Fringe_11 = { 26, 392, 401, 54, 4, 3, 108 },
        TrimFlame_T_StolenLight_Fringe_12 = { 26, 448, 401, 54, 4, 3, 108 },
        TrimFlame_T_StolenLight_Fringe_2 = { 26, 504, 401, 54, 4, 3, 108 },
        TrimFlame_T_StolenLight_Fringe_3 = { 26, 560, 401, 54, 4, 3, 108 },
        TrimFlame_T_StolenLight_Fringe_4 = { 26, 616, 401, 54, 4, 3, 108 },
        TrimFlame_T_StolenLight_Fringe_5 = { 26, 672, 401, 54, 4, 3, 108 },
        TrimFlame_T_StolenLight_Fringe_6 = { 26, 728, 401, 54, 4, 3, 108 },
        TrimFlame_T_StolenLight_Fringe_7 = { 26, 784, 401, 54, 4, 3, 108 },
        TrimFlame_T_StolenLight_Fringe_8 = { 26, 840, 401, 54, 4, 3, 108 },
        TrimFlame_T_StolenLight_Fringe_9 = { 26, 896, 401, 54, 4, 3, 108 },
        TrimFlame_T_StolenLight_Pelt_1 = { 26, 952, 401, 54, 4, 3, 106 },
        TrimFlame_T_StolenLight_Pelt_10 = { 26, 0, 407, 54, 4, 3, 106 },
        TrimFlame_T_StolenLight_Pelt_11 = { 26, 56, 407, 54, 4, 3, 106 },
        TrimFlame_T_StolenLight_Pelt_12 = { 26, 112, 407, 54, 4, 3, 106 },
        TrimFlame_T_StolenLight_Pelt_2 = { 26, 168, 407, 54, 4, 3, 106 },
        TrimFlame_T_StolenLight_Pelt_3 = { 26, 224, 407, 54, 4, 3, 106 },
        TrimFlame_T_StolenLight_Pelt_4 = { 26, 280, 407, 54, 4, 3, 106 },
        TrimFlame_T_StolenLight_Pelt_5 = { 26, 336, 407, 54, 4, 3, 106 },
        TrimFlame_T_StolenLight_Pelt_6 = { 26, 392, 407, 54, 4, 3, 106 },
        TrimFlame_T_StolenLight_Pelt_7 = { 26, 448, 407, 54, 4, 3, 106 },
        TrimFlame_T_StolenLight_Pelt_8 = { 26, 504, 407, 54, 4, 3, 106 },
        TrimFlame_T_StolenLight_Pelt_9 = { 26, 560, 407, 54, 4, 3, 106 },
        TrimFlame_T_StolenLight_Point_1 = { 25, 840, 928, 54, 17, 3, 105 },
        TrimFlame_T_StolenLight_Point_10 = { 25, 896, 928, 54, 17, 3, 105 },
        TrimFlame_T_StolenLight_Point_11 = { 25, 952, 928, 54, 17, 3, 105 },
        TrimFlame_T_StolenLight_Point_12 = { 25, 0, 947, 54, 17, 3, 105 },
        TrimFlame_T_StolenLight_Point_2 = { 25, 56, 947, 54, 17, 3, 105 },
        TrimFlame_T_StolenLight_Point_3 = { 25, 112, 947, 54, 17, 3, 105 },
        TrimFlame_T_StolenLight_Point_4 = { 25, 168, 947, 54, 17, 3, 105 },
        TrimFlame_T_StolenLight_Point_5 = { 25, 224, 947, 54, 17, 3, 105 },
        TrimFlame_T_StolenLight_Point_6 = { 25, 280, 947, 54, 17, 3, 105 },
        TrimFlame_T_StolenLight_Point_7 = { 25, 336, 947, 54, 17, 3, 105 },
        TrimFlame_T_StolenLight_Point_8 = { 25, 392, 947, 54, 17, 3, 105 },
        TrimFlame_T_StolenLight_Point_9 = { 25, 448, 947, 54, 17, 3, 105 },
        TrimFlame_T_StolenLight_Swallow_1 = { 26, 758, 32, 54, 14, 3, 107 },
        TrimFlame_T_StolenLight_Swallow_10 = { 26, 814, 32, 54, 14, 3, 107 },
        TrimFlame_T_StolenLight_Swallow_11 = { 26, 870, 32, 54, 14, 3, 107 },
        TrimFlame_T_StolenLight_Swallow_12 = { 26, 926, 32, 54, 14, 3, 107 },
        TrimFlame_T_StolenLight_Swallow_2 = { 26, 0, 48, 54, 14, 3, 107 },
        TrimFlame_T_StolenLight_Swallow_3 = { 26, 56, 48, 54, 14, 3, 107 },
        TrimFlame_T_StolenLight_Swallow_4 = { 26, 112, 48, 54, 14, 3, 107 },
        TrimFlame_T_StolenLight_Swallow_5 = { 26, 168, 48, 54, 14, 3, 107 },
        TrimFlame_T_StolenLight_Swallow_6 = { 26, 224, 48, 54, 14, 3, 107 },
        TrimFlame_T_StolenLight_Swallow_7 = { 26, 280, 48, 54, 14, 3, 107 },
        TrimFlame_T_StolenLight_Swallow_8 = { 26, 336, 48, 54, 14, 3, 107 },
        TrimFlame_T_StolenLight_Swallow_9 = { 26, 392, 48, 54, 14, 3, 107 },
        TrimFlame_T_StolenLight_Tattered_1 = { 26, 922, 128, 54, 13, 3, 109 },
        TrimFlame_T_StolenLight_Tattered_10 = { 26, 0, 144, 54, 13, 3, 109 },
        TrimFlame_T_StolenLight_Tattered_11 = { 26, 56, 144, 54, 13, 3, 109 },
        TrimFlame_T_StolenLight_Tattered_12 = { 26, 112, 144, 54, 13, 3, 109 },
        TrimFlame_T_StolenLight_Tattered_2 = { 26, 168, 144, 54, 13, 3, 109 },
        TrimFlame_T_StolenLight_Tattered_3 = { 26, 224, 144, 54, 13, 3, 109 },
        TrimFlame_T_StolenLight_Tattered_4 = { 26, 280, 144, 54, 13, 3, 109 },
        TrimFlame_T_StolenLight_Tattered_5 = { 26, 336, 144, 54, 13, 3, 109 },
        TrimFlame_T_StolenLight_Tattered_6 = { 26, 392, 144, 54, 13, 3, 109 },
        TrimFlame_T_StolenLight_Tattered_7 = { 26, 448, 144, 54, 13, 3, 109 },
        TrimFlame_T_StolenLight_Tattered_8 = { 26, 504, 144, 54, 13, 3, 109 },
        TrimFlame_T_StolenLight_Tattered_9 = { 26, 560, 144, 54, 13, 3, 109 },
        TrimFlame_T_StolenLight_Triple_1 = { 26, 672, 189, 54, 12, 3, 109 },
        TrimFlame_T_StolenLight_Triple_10 = { 26, 728, 189, 54, 12, 3, 109 },
        TrimFlame_T_StolenLight_Triple_11 = { 26, 784, 189, 54, 12, 3, 109 },
        TrimFlame_T_StolenLight_Triple_12 = { 26, 840, 189, 54, 12, 3, 109 },
        TrimFlame_T_StolenLight_Triple_2 = { 26, 896, 189, 54, 12, 3, 109 },
        TrimFlame_T_StolenLight_Triple_3 = { 26, 952, 189, 54, 12, 3, 109 },
        TrimFlame_T_StolenLight_Triple_4 = { 26, 0, 203, 54, 12, 3, 109 },
        TrimFlame_T_StolenLight_Triple_5 = { 26, 56, 203, 54, 12, 3, 109 },
        TrimFlame_T_StolenLight_Triple_6 = { 26, 112, 203, 54, 12, 3, 109 },
        TrimFlame_T_StolenLight_Triple_7 = { 26, 168, 203, 54, 12, 3, 109 },
        TrimFlame_T_StolenLight_Triple_8 = { 26, 224, 203, 54, 12, 3, 109 },
        TrimFlame_T_StolenLight_Triple_9 = { 26, 280, 203, 54, 12, 3, 109 },
        TrimGlow_E_LastVow_Fringe = { 23, 682, 712, 56, 100 },
        TrimGlow_E_LastVow_Pelt = { 23, 740, 712, 56, 100 },
        TrimGlow_E_LastVow_Point = { 23, 798, 712, 56, 100 },
        TrimGlow_E_LastVow_Swallow = { 23, 856, 712, 56, 100 },
        TrimGlow_E_LastVow_Tattered = { 23, 914, 712, 56, 100 },
        TrimGlow_E_LastVow_Torn = { 23, 0, 840, 56, 100 },
        TrimGlow_E_LastVow_Triple = { 23, 58, 840, 56, 100 },
        TrimGlow_E_ShadowHeir_Fringe = { 23, 116, 840, 56, 100 },
        TrimGlow_E_ShadowHeir_Pelt = { 23, 174, 840, 56, 100 },
        TrimGlow_E_ShadowHeir_Point = { 23, 232, 840, 56, 100 },
        TrimGlow_E_ShadowHeir_Swallow = { 23, 290, 840, 56, 100 },
        TrimGlow_E_ShadowHeir_Tattered = { 23, 348, 840, 56, 100 },
        TrimGlow_E_ShadowHeir_Torn = { 23, 406, 840, 56, 100 },
        TrimGlow_E_ShadowHeir_Triple = { 23, 464, 840, 56, 100 },
        TrimGlow_E_Starless_Fringe = { 23, 522, 840, 56, 100 },
        TrimGlow_E_Starless_Pelt = { 23, 580, 840, 56, 100 },
        TrimGlow_E_Starless_Point = { 23, 638, 840, 56, 100 },
        TrimGlow_E_Starless_Swallow = { 23, 696, 840, 56, 100 },
        TrimGlow_E_Starless_Tattered = { 23, 754, 840, 56, 100 },
        TrimGlow_E_Starless_Torn = { 23, 812, 840, 56, 100 },
        TrimGlow_E_Starless_Triple = { 23, 870, 840, 56, 100 },
        TrimGlow_E_StolenLight_Fringe = { 23, 928, 840, 56, 100 },
        TrimGlow_E_StolenLight_Pelt = { 24, 0, 0, 56, 100 },
        TrimGlow_E_StolenLight_Point = { 24, 58, 0, 56, 100 },
        TrimGlow_E_StolenLight_Swallow = { 24, 116, 0, 56, 100 },
        TrimGlow_E_StolenLight_Tattered = { 24, 174, 0, 56, 100 },
        TrimGlow_E_StolenLight_Torn = { 24, 232, 0, 56, 100 },
        TrimGlow_E_StolenLight_Triple = { 24, 290, 0, 56, 100 },
        TrimGlow_LH_LastVow_Fringe = { 22, 0, 0, 84, 172 },
        TrimGlow_LH_LastVow_Pelt = { 22, 86, 0, 84, 172 },
        TrimGlow_LH_LastVow_Point = { 22, 172, 0, 84, 172 },
        TrimGlow_LH_LastVow_Swallow = { 22, 258, 0, 84, 172 },
        TrimGlow_LH_LastVow_Tattered = { 22, 344, 0, 84, 172 },
        TrimGlow_LH_LastVow_Triple = { 22, 430, 0, 84, 172 },
        TrimGlow_LH_ShadowHeir_Fringe = { 22, 516, 0, 84, 172 },
        TrimGlow_LH_ShadowHeir_Pelt = { 22, 602, 0, 84, 172 },
        TrimGlow_LH_ShadowHeir_Point = { 22, 688, 0, 84, 172 },
        TrimGlow_LH_ShadowHeir_Swallow = { 22, 774, 0, 84, 172 },
        TrimGlow_LH_ShadowHeir_Tattered = { 22, 860, 0, 84, 172 },
        TrimGlow_LH_ShadowHeir_Triple = { 22, 0, 174, 84, 172 },
        TrimGlow_LH_Starless_Fringe = { 22, 86, 174, 84, 172 },
        TrimGlow_LH_Starless_Pelt = { 22, 172, 174, 84, 172 },
        TrimGlow_LH_Starless_Point = { 22, 258, 174, 84, 172 },
        TrimGlow_LH_Starless_Swallow = { 22, 344, 174, 84, 172 },
        TrimGlow_LH_Starless_Tattered = { 22, 430, 174, 84, 172 },
        TrimGlow_LH_Starless_Triple = { 22, 516, 174, 84, 172 },
        TrimGlow_LH_StolenLight_Fringe = { 22, 602, 174, 84, 172 },
        TrimGlow_LH_StolenLight_Pelt = { 22, 688, 174, 84, 172 },
        TrimGlow_LH_StolenLight_Point = { 22, 774, 174, 84, 172 },
        TrimGlow_LH_StolenLight_Swallow = { 22, 860, 174, 84, 172 },
        TrimGlow_LH_StolenLight_Tattered = { 22, 0, 348, 84, 172 },
        TrimGlow_LH_StolenLight_Triple = { 22, 86, 348, 84, 172 },
        TrimGlow_L_LastVow_Fringe = { 22, 344, 696, 84, 150 },
        TrimGlow_L_LastVow_Pelt = { 22, 430, 696, 84, 150 },
        TrimGlow_L_LastVow_Point = { 22, 516, 696, 84, 150 },
        TrimGlow_L_LastVow_Swallow = { 22, 602, 696, 84, 150 },
        TrimGlow_L_LastVow_Tattered = { 22, 688, 696, 84, 150 },
        TrimGlow_L_LastVow_Triple = { 22, 774, 696, 84, 150 },
        TrimGlow_L_ShadowHeir_Fringe = { 22, 860, 696, 84, 150 },
        TrimGlow_L_ShadowHeir_Pelt = { 22, 0, 870, 84, 150 },
        TrimGlow_L_ShadowHeir_Point = { 22, 86, 870, 84, 150 },
        TrimGlow_L_ShadowHeir_Swallow = { 22, 172, 870, 84, 150 },
        TrimGlow_L_ShadowHeir_Tattered = { 22, 258, 870, 84, 150 },
        TrimGlow_L_ShadowHeir_Triple = { 22, 344, 870, 84, 150 },
        TrimGlow_L_Starless_Fringe = { 22, 430, 870, 84, 150 },
        TrimGlow_L_Starless_Pelt = { 22, 516, 870, 84, 150 },
        TrimGlow_L_Starless_Point = { 22, 602, 870, 84, 150 },
        TrimGlow_L_Starless_Swallow = { 22, 688, 870, 84, 150 },
        TrimGlow_L_Starless_Tattered = { 22, 774, 870, 84, 150 },
        TrimGlow_L_Starless_Triple = { 22, 860, 870, 84, 150 },
        TrimGlow_L_StolenLight_Fringe = { 23, 0, 0, 84, 150 },
        TrimGlow_L_StolenLight_Pelt = { 23, 86, 0, 84, 150 },
        TrimGlow_L_StolenLight_Point = { 23, 172, 0, 84, 150 },
        TrimGlow_L_StolenLight_Swallow = { 23, 258, 0, 84, 150 },
        TrimGlow_L_StolenLight_Tattered = { 23, 344, 0, 84, 150 },
        TrimGlow_L_StolenLight_Triple = { 23, 430, 0, 84, 150 },
        TrimGlow_T_LastVow_Fringe = { 23, 688, 304, 60, 126 },
        TrimGlow_T_LastVow_Pelt = { 23, 750, 304, 60, 126 },
        TrimGlow_T_LastVow_Point = { 23, 812, 304, 60, 126 },
        TrimGlow_T_LastVow_Swallow = { 23, 874, 304, 60, 126 },
        TrimGlow_T_LastVow_Tattered = { 23, 936, 304, 60, 126 },
        TrimGlow_T_LastVow_Triple = { 23, 0, 456, 60, 126 },
        TrimGlow_T_ShadowHeir_Fringe = { 23, 62, 456, 60, 126 },
        TrimGlow_T_ShadowHeir_Pelt = { 23, 124, 456, 60, 126 },
        TrimGlow_T_ShadowHeir_Point = { 23, 186, 456, 60, 126 },
        TrimGlow_T_ShadowHeir_Swallow = { 23, 248, 456, 60, 126 },
        TrimGlow_T_ShadowHeir_Tattered = { 23, 310, 456, 60, 126 },
        TrimGlow_T_ShadowHeir_Triple = { 23, 372, 456, 60, 126 },
        TrimGlow_T_Starless_Fringe = { 23, 434, 456, 60, 126 },
        TrimGlow_T_Starless_Pelt = { 23, 496, 456, 60, 126 },
        TrimGlow_T_Starless_Point = { 23, 558, 456, 60, 126 },
        TrimGlow_T_Starless_Swallow = { 23, 620, 456, 60, 126 },
        TrimGlow_T_Starless_Tattered = { 23, 682, 456, 60, 126 },
        TrimGlow_T_Starless_Triple = { 23, 744, 456, 60, 126 },
        TrimGlow_T_StolenLight_Fringe = { 23, 806, 456, 60, 126 },
        TrimGlow_T_StolenLight_Pelt = { 23, 868, 456, 60, 126 },
        TrimGlow_T_StolenLight_Point = { 23, 930, 456, 60, 126 },
        TrimGlow_T_StolenLight_Swallow = { 23, 0, 584, 60, 126 },
        TrimGlow_T_StolenLight_Tattered = { 23, 62, 584, 60, 126 },
        TrimGlow_T_StolenLight_Triple = { 23, 124, 584, 60, 126 },
        TrimTop_L_LastVow_1 = { 26, 27, 385, 23, 8, 30, 0 },
        TrimTop_L_LastVow_10 = { 26, 52, 385, 23, 8, 30, 0 },
        TrimTop_L_LastVow_11 = { 26, 77, 385, 23, 8, 30, 0 },
        TrimTop_L_LastVow_12 = { 26, 102, 385, 23, 8, 30, 0 },
        TrimTop_L_LastVow_2 = { 26, 127, 385, 23, 8, 30, 0 },
        TrimTop_L_LastVow_3 = { 26, 152, 385, 23, 8, 30, 0 },
        TrimTop_L_LastVow_4 = { 26, 177, 385, 23, 8, 30, 0 },
        TrimTop_L_LastVow_5 = { 26, 202, 385, 23, 8, 30, 0 },
        TrimTop_L_LastVow_6 = { 26, 227, 385, 23, 8, 30, 0 },
        TrimTop_L_LastVow_7 = { 26, 252, 385, 23, 8, 30, 0 },
        TrimTop_L_LastVow_8 = { 26, 277, 385, 23, 8, 30, 0 },
        TrimTop_L_LastVow_9 = { 26, 302, 385, 23, 8, 30, 0 },
        TrimTop_L_ShadowHeir_1 = { 26, 450, 364, 58, 8, 11, 0 },
        TrimTop_L_ShadowHeir_10 = { 26, 510, 364, 58, 8, 11, 0 },
        TrimTop_L_ShadowHeir_11 = { 26, 570, 364, 58, 8, 11, 0 },
        TrimTop_L_ShadowHeir_12 = { 26, 630, 364, 58, 8, 11, 0 },
        TrimTop_L_ShadowHeir_2 = { 26, 690, 364, 58, 8, 11, 0 },
        TrimTop_L_ShadowHeir_3 = { 26, 750, 364, 58, 8, 11, 0 },
        TrimTop_L_ShadowHeir_4 = { 26, 810, 364, 58, 8, 11, 0 },
        TrimTop_L_ShadowHeir_5 = { 26, 870, 364, 58, 8, 11, 0 },
        TrimTop_L_ShadowHeir_6 = { 26, 930, 364, 58, 8, 11, 0 },
        TrimTop_L_ShadowHeir_7 = { 26, 0, 375, 58, 8, 11, 0 },
        TrimTop_L_ShadowHeir_8 = { 26, 60, 375, 58, 8, 11, 0 },
        TrimTop_L_ShadowHeir_9 = { 26, 120, 375, 58, 8, 11, 0 },
        TrimTop_L_Starless_1 = { 26, 180, 375, 43, 8, 20, 0 },
        TrimTop_L_Starless_10 = { 26, 225, 375, 43, 8, 20, 0 },
        TrimTop_L_Starless_11 = { 26, 270, 375, 43, 8, 20, 0 },
        TrimTop_L_Starless_12 = { 26, 315, 375, 43, 8, 20, 0 },
        TrimTop_L_Starless_2 = { 26, 360, 375, 43, 8, 20, 0 },
        TrimTop_L_Starless_3 = { 26, 405, 375, 43, 8, 20, 0 },
        TrimTop_L_Starless_4 = { 26, 450, 375, 43, 8, 20, 0 },
        TrimTop_L_Starless_5 = { 26, 495, 375, 43, 8, 20, 0 },
        TrimTop_L_Starless_6 = { 26, 540, 375, 43, 8, 20, 0 },
        TrimTop_L_Starless_7 = { 26, 585, 375, 43, 8, 20, 0 },
        TrimTop_L_Starless_8 = { 26, 630, 375, 43, 8, 20, 0 },
        TrimTop_L_Starless_9 = { 26, 675, 375, 43, 8, 20, 0 },
        TrimTop_L_StolenLight_1 = { 26, 720, 375, 25, 8, 29, 0 },
        TrimTop_L_StolenLight_10 = { 26, 747, 375, 25, 8, 29, 0 },
        TrimTop_L_StolenLight_11 = { 26, 774, 375, 25, 8, 29, 0 },
        TrimTop_L_StolenLight_12 = { 26, 801, 375, 25, 8, 29, 0 },
        TrimTop_L_StolenLight_2 = { 26, 828, 375, 25, 8, 29, 0 },
        TrimTop_L_StolenLight_3 = { 26, 855, 375, 25, 8, 29, 0 },
        TrimTop_L_StolenLight_4 = { 26, 882, 375, 25, 8, 29, 0 },
        TrimTop_L_StolenLight_5 = { 26, 909, 375, 25, 8, 29, 0 },
        TrimTop_L_StolenLight_6 = { 26, 936, 375, 25, 8, 29, 0 },
        TrimTop_L_StolenLight_7 = { 26, 963, 375, 25, 8, 29, 0 },
        TrimTop_L_StolenLight_8 = { 26, 990, 375, 25, 8, 29, 0 },
        TrimTop_L_StolenLight_9 = { 26, 0, 385, 25, 8, 29, 0 },
        Trim_E_LastVow_Fringe = { 24, 348, 0, 56, 100 },
        Trim_E_LastVow_Pelt = { 24, 406, 0, 56, 100 },
        Trim_E_LastVow_Point = { 24, 464, 0, 56, 100 },
        Trim_E_LastVow_Swallow = { 24, 522, 0, 56, 100 },
        Trim_E_LastVow_Tattered = { 24, 580, 0, 56, 100 },
        Trim_E_LastVow_Torn = { 24, 638, 0, 56, 100 },
        Trim_E_LastVow_Triple = { 24, 696, 0, 56, 100 },
        Trim_E_ShadowHeir_Fringe = { 24, 754, 0, 56, 100 },
        Trim_E_ShadowHeir_Pelt = { 24, 812, 0, 56, 100 },
        Trim_E_ShadowHeir_Point = { 24, 870, 0, 56, 100 },
        Trim_E_ShadowHeir_Swallow = { 24, 928, 0, 56, 100 },
        Trim_E_ShadowHeir_Tattered = { 24, 0, 102, 56, 100 },
        Trim_E_ShadowHeir_Torn = { 24, 58, 102, 56, 100 },
        Trim_E_ShadowHeir_Triple = { 24, 116, 102, 56, 100 },
        Trim_E_Starless_Fringe = { 24, 174, 102, 56, 100 },
        Trim_E_Starless_Pelt = { 24, 232, 102, 56, 100 },
        Trim_E_Starless_Point = { 24, 290, 102, 56, 100 },
        Trim_E_Starless_Swallow = { 24, 348, 102, 56, 100 },
        Trim_E_Starless_Tattered = { 24, 406, 102, 56, 100 },
        Trim_E_Starless_Torn = { 24, 464, 102, 56, 100 },
        Trim_E_Starless_Triple = { 24, 522, 102, 56, 100 },
        Trim_E_StolenLight_Fringe = { 24, 580, 102, 56, 100 },
        Trim_E_StolenLight_Pelt = { 24, 638, 102, 56, 100 },
        Trim_E_StolenLight_Point = { 24, 696, 102, 56, 100 },
        Trim_E_StolenLight_Swallow = { 24, 754, 102, 56, 100 },
        Trim_E_StolenLight_Tattered = { 24, 812, 102, 56, 100 },
        Trim_E_StolenLight_Torn = { 24, 870, 102, 56, 100 },
        Trim_E_StolenLight_Triple = { 24, 928, 102, 56, 100 },
        Trim_LH_LastVow_Fringe = { 22, 172, 348, 84, 172 },
        Trim_LH_LastVow_Pelt = { 22, 258, 348, 84, 172 },
        Trim_LH_LastVow_Point = { 22, 344, 348, 84, 172 },
        Trim_LH_LastVow_Swallow = { 22, 430, 348, 84, 172 },
        Trim_LH_LastVow_Tattered = { 22, 516, 348, 84, 172 },
        Trim_LH_LastVow_Triple = { 22, 602, 348, 84, 172 },
        Trim_LH_ShadowHeir_Fringe = { 22, 688, 348, 84, 172 },
        Trim_LH_ShadowHeir_Pelt = { 22, 774, 348, 84, 172 },
        Trim_LH_ShadowHeir_Point = { 22, 860, 348, 84, 172 },
        Trim_LH_ShadowHeir_Swallow = { 22, 0, 522, 84, 172 },
        Trim_LH_ShadowHeir_Tattered = { 22, 86, 522, 84, 172 },
        Trim_LH_ShadowHeir_Triple = { 22, 172, 522, 84, 172 },
        Trim_LH_Starless_Fringe = { 22, 258, 522, 84, 172 },
        Trim_LH_Starless_Pelt = { 22, 344, 522, 84, 172 },
        Trim_LH_Starless_Point = { 22, 430, 522, 84, 172 },
        Trim_LH_Starless_Swallow = { 22, 516, 522, 84, 172 },
        Trim_LH_Starless_Tattered = { 22, 602, 522, 84, 172 },
        Trim_LH_Starless_Triple = { 22, 688, 522, 84, 172 },
        Trim_LH_StolenLight_Fringe = { 22, 774, 522, 84, 172 },
        Trim_LH_StolenLight_Pelt = { 22, 860, 522, 84, 172 },
        Trim_LH_StolenLight_Point = { 22, 0, 696, 84, 172 },
        Trim_LH_StolenLight_Swallow = { 22, 86, 696, 84, 172 },
        Trim_LH_StolenLight_Tattered = { 22, 172, 696, 84, 172 },
        Trim_LH_StolenLight_Triple = { 22, 258, 696, 84, 172 },
        Trim_L_LastVow_Fringe = { 23, 516, 0, 84, 150 },
        Trim_L_LastVow_Pelt = { 23, 602, 0, 84, 150 },
        Trim_L_LastVow_Point = { 23, 688, 0, 84, 150 },
        Trim_L_LastVow_Swallow = { 23, 774, 0, 84, 150 },
        Trim_L_LastVow_Tattered = { 23, 860, 0, 84, 150 },
        Trim_L_LastVow_Triple = { 23, 0, 152, 84, 150 },
        Trim_L_ShadowHeir_Fringe = { 23, 86, 152, 84, 150 },
        Trim_L_ShadowHeir_Pelt = { 23, 172, 152, 84, 150 },
        Trim_L_ShadowHeir_Point = { 23, 258, 152, 84, 150 },
        Trim_L_ShadowHeir_Swallow = { 23, 344, 152, 84, 150 },
        Trim_L_ShadowHeir_Tattered = { 23, 430, 152, 84, 150 },
        Trim_L_ShadowHeir_Triple = { 23, 516, 152, 84, 150 },
        Trim_L_Starless_Fringe = { 23, 602, 152, 84, 150 },
        Trim_L_Starless_Pelt = { 23, 688, 152, 84, 150 },
        Trim_L_Starless_Point = { 23, 774, 152, 84, 150 },
        Trim_L_Starless_Swallow = { 23, 860, 152, 84, 150 },
        Trim_L_Starless_Tattered = { 23, 0, 304, 84, 150 },
        Trim_L_Starless_Triple = { 23, 86, 304, 84, 150 },
        Trim_L_StolenLight_Fringe = { 23, 172, 304, 84, 150 },
        Trim_L_StolenLight_Pelt = { 23, 258, 304, 84, 150 },
        Trim_L_StolenLight_Point = { 23, 344, 304, 84, 150 },
        Trim_L_StolenLight_Swallow = { 23, 430, 304, 84, 150 },
        Trim_L_StolenLight_Tattered = { 23, 516, 304, 84, 150 },
        Trim_L_StolenLight_Triple = { 23, 602, 304, 84, 150 },
        Trim_T_LastVow_Fringe = { 23, 186, 584, 60, 126 },
        Trim_T_LastVow_Pelt = { 23, 248, 584, 60, 126 },
        Trim_T_LastVow_Point = { 23, 310, 584, 60, 126 },
        Trim_T_LastVow_Swallow = { 23, 372, 584, 60, 126 },
        Trim_T_LastVow_Tattered = { 23, 434, 584, 60, 126 },
        Trim_T_LastVow_Triple = { 23, 496, 584, 60, 126 },
        Trim_T_ShadowHeir_Fringe = { 23, 558, 584, 60, 126 },
        Trim_T_ShadowHeir_Pelt = { 23, 620, 584, 60, 126 },
        Trim_T_ShadowHeir_Point = { 23, 682, 584, 60, 126 },
        Trim_T_ShadowHeir_Swallow = { 23, 744, 584, 60, 126 },
        Trim_T_ShadowHeir_Tattered = { 23, 806, 584, 60, 126 },
        Trim_T_ShadowHeir_Triple = { 23, 868, 584, 60, 126 },
        Trim_T_Starless_Fringe = { 23, 930, 584, 60, 126 },
        Trim_T_Starless_Pelt = { 23, 0, 712, 60, 126 },
        Trim_T_Starless_Point = { 23, 62, 712, 60, 126 },
        Trim_T_Starless_Swallow = { 23, 124, 712, 60, 126 },
        Trim_T_Starless_Tattered = { 23, 186, 712, 60, 126 },
        Trim_T_Starless_Triple = { 23, 248, 712, 60, 126 },
        Trim_T_StolenLight_Fringe = { 23, 310, 712, 60, 126 },
        Trim_T_StolenLight_Pelt = { 23, 372, 712, 60, 126 },
        Trim_T_StolenLight_Point = { 23, 434, 712, 60, 126 },
        Trim_T_StolenLight_Swallow = { 23, 496, 712, 60, 126 },
        Trim_T_StolenLight_Tattered = { 23, 558, 712, 60, 126 },
        Trim_T_StolenLight_Triple = { 23, 620, 712, 60, 126 }
    },
    CharmY = {
        Cloth_L_Swallow = 132,
        Cloth_LH_Swallow = 154,
        Cloth_E_Swallow = 87,
        Cloth_L_Point = 149,
        Cloth_LH_Point = 171,
        Cloth_E_Point = 99,
        Cloth_L_Fringe = 146,
        Cloth_LH_Fringe = 168,
        Cloth_E_Fringe = 91,
        Cloth_L_Pelt = 139,
        Cloth_LH_Pelt = 161,
        Cloth_E_Pelt = 90,
        Cloth_L_Tattered = 146,
        Cloth_LH_Tattered = 168,
        Cloth_E_Tattered = 98,
        Cloth_L_Triple = 148,
        Cloth_LH_Triple = 170,
        Cloth_E_Triple = 98
    },
    Kinds = { "Dye", "Pattern", "Trim", "End", "Sigil", "Charm", "Aura" },
    Default = {
        Dye = "Class",
        Pattern = "None",
        Accent = "Shade",
        Trim = "Brass",
        End = "Swallow",
        Sigil = "Crest",
        Charm = "None",
        Aura = "None"
    },
    Bosses = {
        OldGrizzle = "Old Grizzle",
        AlphasDen = "the Alpha\'s Den",
        MotherSpiderNest = "Mother Spider\'s Nest",
        RaiderStockade = "the Waystation",
        TrollBridge = "the Bridge Troll"
    },
    KillGroups = {
        Wolves = { "Wolf", "Dire Wolf" },
        Bandits = { "Bandit Thief", "Bandit Duelist", "Bandit Brute", "Bandit Cutthroat", "Bandit Crossbowman" },
        Spiders = { "Spider", "Spiderling" }
    },
    FeatText = {
        [1] = "Feat · Grimwood clear at Dread 1",
        [5] = "Feat · Grimwood clear at Dread 5",
        [10] = "Feat · Grimwood clear at Dread 10",
        [15] = "Feat · Hollow clear at Dread 15",
        [20] = "Feat · Hollow clear at Dread 20",
        [25] = "Feat · Hollow clear at Dread 25, every vow at full rank",
        [30] = "Feat · Hollow clear at Dread 30",
        [35] = "Feat · Hollow clear at Dread 35",
        [40] = "Feat · Hollow clear at Dread 40",
        [45] = "Feat · Hollow clear at Dread 45",
        [50] = "Feat · Hollow clear at Dread 50",
        [55] = "Feat · Hollow clear at Dread 55",
        [60] = "Feat · Hollow clear at Dread 60",
        [70] = "Feat · Hollow clear at Dread 70",
        [80] = "Feat · Hollow clear at Dread 80"
    },
    Catalog = {
        Dye = {
            {
                Id = "Class",
                Name = "Class colour",
                Price = 0
            },
            {
                Id = "Ash",
                Name = "Ash",
                Price = 50,
                Colour = Color3.fromRGB(128, 124, 118),
                Req = {
                    Type = "runs",
                    Count = 5
                }
            },
            {
                Id = "Bone",
                Name = "Bone",
                Price = 65,
                Colour = Color3.fromRGB(214, 204, 178),
                Req = {
                    Type = "level",
                    Count = 10
                }
            },
            {
                Id = "Soot",
                Name = "Soot",
                Price = 75,
                Colour = Color3.fromRGB(52, 48, 54),
                Req = {
                    Type = "levels",
                    Count = 10,
                    Classes = 2
                }
            },
            {
                Id = "Moss",
                Name = "Moss",
                Price = 95,
                Colour = Color3.fromRGB(78, 112, 60),
                Req = {
                    Type = "level",
                    Count = 15
                }
            },
            {
                Id = "Ochre",
                Name = "Ochre",
                Price = 95,
                Colour = Color3.fromRGB(176, 140, 58),
                Req = {
                    Type = "runs",
                    Count = 30
                }
            },
            {
                Id = "Pine",
                Name = "Pine",
                Price = 115,
                Colour = Color3.fromRGB(42, 92, 84),
                Req = {
                    Type = "level",
                    Count = 20
                }
            },
            {
                Id = "Woad",
                Name = "Woad",
                Price = 130,
                Colour = Color3.fromRGB(56, 84, 150),
                Req = {
                    Type = "runs",
                    Count = 60
                }
            },
            {
                Id = "Ember",
                Name = "Ember",
                Price = 140,
                Colour = Color3.fromRGB(178, 88, 40),
                Req = {
                    Type = "boss",
                    Id = "OldGrizzle",
                    Count = 5
                }
            },
            {
                Id = "Blood",
                Name = "Blood",
                Price = 160,
                Colour = Color3.fromRGB(150, 36, 34),
                Req = {
                    Type = "boss",
                    Id = "RaiderStockade",
                    Count = 5
                }
            },
            {
                Id = "Dusk",
                Name = "Dusk",
                Price = 190,
                Colour = Color3.fromRGB(96, 66, 138),
                Req = {
                    Type = "clears",
                    Count = 3
                }
            },
            {
                Id = "Frost",
                Name = "Frost",
                Price = 290,
                Colour = Color3.fromRGB(150, 184, 212),
                Req = {
                    Type = "level",
                    Count = 28
                }
            },
            {
                Id = "Rot",
                Name = "Rot",
                Price = 290,
                Colour = Color3.fromRGB(104, 124, 46),
                Req = {
                    Type = "final",
                    Id = "Blightroot Colossus",
                    Dread = 5
                }
            },
            {
                Id = "Emberfall",
                Name = "Emberfall",
                Price = 415,
                Fade = { Color3.fromRGB(226, 132, 58), Color3.fromRGB(112, 22, 24) },
                Req = {
                    Type = "clear",
                    Dread = 10
                }
            },
            {
                Id = "Duskfade",
                Name = "Duskfade",
                Price = 575,
                Fade = { Color3.fromRGB(158, 118, 210), Color3.fromRGB(26, 20, 34) },
                Req = {
                    Type = "clear",
                    Dread = 15
                }
            },
            {
                Id = "Slate",
                Name = "Slate",
                Price = 190,
                Colour = Color3.fromRGB(62, 72, 86),
                Req = {
                    Type = "slay",
                    Id = "Rootmaw",
                    Count = 5
                }
            },
            {
                Id = "Hallow",
                Name = "Hallow",
                Price = 255,
                Colour = Color3.fromRGB(176, 206, 196),
                Req = {
                    Type = "encounter",
                    Id = "DivineElk",
                    Count = 15
                }
            },
            {
                Id = "Dawn",
                Name = "Dawn",
                Price = 385,
                Fade = { Color3.fromRGB(246, 196, 110), Color3.fromRGB(150, 52, 70) },
                Req = {
                    Type = "daily",
                    Count = 10
                }
            },
            {
                Id = "Witchfire",
                Name = "Witchfire",
                Price = 480,
                Fade = { Color3.fromRGB(168, 222, 128), Color3.fromRGB(18, 40, 24) },
                Req = {
                    Type = "final",
                    Id = "Wickermother",
                    Dread = 10
                }
            },
            {
                Id = "Cairn",
                Name = "Cairn",
                Price = 510,
                Fade = { Color3.fromRGB(200, 44, 34), Color3.fromRGB(32, 8, 10) },
                Req = {
                    Type = "slay",
                    Id = "Hrolf",
                    Count = 10
                }
            },
            {
                Id = "Murk",
                Name = "Murk",
                Price = 190,
                Colour = Color3.fromRGB(46, 60, 40),
                Req = {
                    Type = "slay",
                    Id = "Murkwyrm",
                    Count = 5
                }
            },
            {
                Id = "Gloam",
                Name = "Gloam",
                Price = 190,
                Colour = Color3.fromRGB(40, 34, 62),
                Req = {
                    Type = "slay",
                    Id = "Thornseer",
                    Count = 5
                }
            },
            {
                Id = "Amber",
                Name = "Amber",
                Price = 255,
                Colour = Color3.fromRGB(190, 118, 36),
                Req = {
                    Type = "kill",
                    Count = 150,
                    Ids = { "Amberback Thrall" }
                }
            },
            {
                Id = "Lanternlight",
                Name = "Lanternlight",
                Price = 255,
                Colour = Color3.fromRGB(40, 124, 122),
                Req = {
                    Type = "kill",
                    Count = 150,
                    Ids = { "Lanternback Eel" }
                }
            },
            {
                Id = "Vaelfire",
                Name = "Vaelfire",
                Price = 1025,
                Fade = { Color3.fromRGB(84, 40, 132), Color3.fromRGB(30, 118, 116) },
                Req = {
                    Type = "final",
                    Id = "Magister Vael",
                    Dread = 30
                }
            },
            {
                Id = "Eclipse",
                Name = "Eclipse",
                Price = 1535,
                Fade = { Color3.fromRGB(12, 8, 20), Color3.fromRGB(138, 64, 232) },
                Req = {
                    Type = "dreadClears",
                    Dread = 35,
                    Count = 3
                }
            },
            {
                Id = "Hollowheart",
                Name = "Hollowheart",
                Price = 1600,
                Fade = { Color3.fromRGB(52, 214, 188), Color3.fromRGB(4, 16, 18) },
                Req = {
                    Type = "finalList",
                    Dread = 30,
                    Label = "every Hollow Below guardian",
                    Ids = { "Murkwyrm", "Thornseer", "The Ossarch", "The Barrow King", "The Rootbound Foreman", "The Knell", "Magister Vael" }
                }
            },
            {
                Id = "Kingsgold",
                Name = "Kingsgold",
                Price = 1600,
                Fade = { Color3.fromRGB(255, 222, 132), Color3.fromRGB(88, 44, 10) },
                Req = {
                    Type = "bestiaryTop",
                    Count = 30
                }
            },
            {
                Id = "Starfall",
                Name = "Starfall",
                Price = 1280,
                Fade = { Color3.fromRGB(196, 214, 255), Color3.fromRGB(10, 12, 40) },
                Req = {
                    Type = "daily",
                    Count = 40
                }
            },
            {
                Id = "Ashen",
                Name = "Ashen",
                Price = 1280,
                Fade = { Color3.fromRGB(236, 230, 218), Color3.fromRGB(26, 24, 28) },
                Req = {
                    Type = "bounties",
                    Count = 200
                }
            },
            {
                Id = "Soulflame",
                Name = "Soulflame",
                Price = 1920,
                Fade = { Color3.fromRGB(150, 236, 255), Color3.fromRGB(92, 20, 120) },
                Req = {
                    Type = "dreadClears",
                    Dread = 35,
                    Count = 10
                }
            },
            {
                Id = "Ruinfall",
                Name = "Ruinfall",
                Price = 3200,
                Fade = { Color3.fromRGB(12, 4, 6), Color3.fromRGB(200, 20, 30) },
                Req = {
                    Type = "dreadClears",
                    Dread = 50,
                    Count = 5
                }
            }
        },
        Pattern = {
            {
                Id = "None",
                Name = "Plain",
                Price = 0
            },
            {
                Id = "Pale",
                Name = "Per pale",
                Price = 130,
                Req = {
                    Type = "level",
                    Count = 10
                }
            },
            {
                Id = "Quarterly",
                Name = "Quartered",
                Price = 140,
                Req = {
                    Type = "runs",
                    Count = 15
                }
            },
            {
                Id = "Chevron",
                Name = "Chevron",
                Price = 160,
                Req = {
                    Type = "level",
                    Count = 15
                }
            },
            {
                Id = "Bend",
                Name = "Bend",
                Price = 160,
                Req = {
                    Type = "bosses",
                    Count = 3
                }
            },
            {
                Id = "Saltire",
                Name = "Saltire",
                Price = 190,
                Req = {
                    Type = "bossesAll"
                }
            },
            {
                Id = "Chequy",
                Name = "Chequy",
                Price = 225,
                Req = {
                    Type = "level",
                    Count = 25
                }
            },
            {
                Id = "Claws",
                Name = "Clawed",
                Price = 190,
                Req = {
                    Type = "kill",
                    Group = "Wolves",
                    Count = 250
                }
            },
            {
                Id = "Spored",
                Name = "Spored",
                Price = 225,
                Req = {
                    Type = "kill",
                    Count = 200,
                    Ids = { "Puffcap" }
                }
            },
            {
                Id = "Shell",
                Name = "Shell",
                Price = 225,
                Req = {
                    Type = "kill",
                    Count = 100,
                    Ids = { "Mossback Snapper" }
                }
            },
            {
                Id = "Fanged",
                Name = "Fanged",
                Price = 255,
                Req = {
                    Type = "boss",
                    Id = "AlphasDen",
                    Count = 10
                }
            },
            {
                Id = "Webbed",
                Name = "Webbed",
                Price = 255,
                Req = {
                    Type = "boss",
                    Id = "MotherSpiderNest",
                    Count = 10
                }
            },
            {
                Id = "Palisade",
                Name = "Palisade",
                Price = 255,
                Req = {
                    Type = "boss",
                    Id = "RaiderStockade",
                    Count = 10
                }
            },
            {
                Id = "Bridgestone",
                Name = "Bridgestone",
                Price = 255,
                Req = {
                    Type = "boss",
                    Id = "TrollBridge",
                    Count = 10
                }
            },
            {
                Id = "Rootbound",
                Name = "Rootbound",
                Price = 510,
                Glow = true,
                Req = {
                    Type = "clear",
                    Dread = 15
                }
            },
            {
                Id = "Knotted",
                Name = "Knotted",
                Price = 225,
                Req = {
                    Type = "kill",
                    Count = 250,
                    Ids = { "Knurling" }
                }
            },
            {
                Id = "Warded",
                Name = "Warded",
                Price = 225,
                Req = {
                    Type = "kill",
                    Count = 200,
                    Label = "Hedge-Mages",
                    Ids = { "Wizard" }
                }
            },
            {
                Id = "Wicker",
                Name = "Wickerwork",
                Price = 290,
                Req = {
                    Type = "slay",
                    Id = "Wickermother",
                    Count = 10
                }
            },
            {
                Id = "Veined",
                Name = "Veined",
                Price = 290,
                Glow = true,
                Req = {
                    Type = "slay",
                    Id = "Rootmaw",
                    Count = 10
                }
            },
            {
                Id = "Coiled",
                Name = "Coiled",
                Price = 320,
                Req = {
                    Type = "slay",
                    Id = "Magister Vael",
                    Count = 5
                }
            },
            {
                Id = "Hooked",
                Name = "Hooked",
                Price = 290,
                Req = {
                    Type = "slay",
                    Id = "Thornseer",
                    Count = 10
                }
            },
            {
                Id = "Ribbed",
                Name = "Ribbed",
                Price = 290,
                Req = {
                    Type = "slay",
                    Id = "The Ossarch",
                    Count = 10
                }
            },
            {
                Id = "Warrens",
                Name = "Warrens",
                Price = 290,
                Req = {
                    Type = "slay",
                    Id = "The Rootbound Foreman",
                    Count = 10
                }
            }
        },
        Trim = {
            {
                Id = "Brass",
                Name = "Brass",
                Price = 0
            },
            {
                Id = "Bone",
                Name = "Bone stitch",
                Price = 190,
                Req = {
                    Type = "level",
                    Count = 15
                }
            },
            {
                Id = "Iron",
                Name = "Iron",
                Price = 290,
                Req = {
                    Type = "bossListDread",
                    Dread = 5,
                    Ids = { "OldGrizzle", "TrollBridge" }
                }
            },
            {
                Id = "Thorn",
                Name = "Thornvine",
                Price = 320,
                Req = {
                    Type = "clear",
                    Dread = 8
                }
            },
            {
                Id = "Bronze",
                Name = "Bronze",
                Price = 225,
                Feat = 5
            },
            {
                Id = "Silver",
                Name = "Silver",
                Price = 320,
                Feat = 10
            },
            {
                Id = "Gold",
                Name = "Gold",
                Price = 450,
                Feat = 15
            },
            {
                Id = "Blight",
                Name = "Blight",
                Price = 575,
                Feat = 20
            },
            {
                Id = "Molten",
                Name = "Molten",
                Price = 770,
                Feat = 25,
                Glow = true,
                Anim = "Molten"
            },
            {
                Id = "Ore",
                Name = "Oreband",
                Price = 385,
                Req = {
                    Type = "final",
                    Id = "Rootmaw",
                    Dread = 10
                }
            },
            {
                Id = "Wicker",
                Name = "Wicker",
                Price = 450,
                Req = {
                    Type = "final",
                    Id = "Wickermother",
                    Dread = 15
                }
            },
            {
                Id = "Dreadfire",
                Name = "Dreadfire",
                Price = 960,
                Feat = 30,
                Glow = true,
                Anim = "Pyre"
            },
            {
                Id = "BlackSun",
                Name = "Black Sun",
                Price = 1280,
                Feat = 35,
                Glow = true,
                Anim = "Sun"
            },
            {
                Id = "Bell",
                Name = "Bellbronze",
                Price = 450,
                Req = {
                    Type = "slay",
                    Id = "The Knell",
                    Count = 10
                }
            },
            {
                Id = "Barrow",
                Name = "Barrowlight",
                Price = 510,
                Glow = true,
                Anim = "Soul",
                Req = {
                    Type = "slay",
                    Id = "The Barrow King",
                    Count = 10
                }
            },
            {
                Id = "Eternal",
                Name = "Eternal",
                Price = 1920,
                Feat = 40,
                Glow = true,
                Anim = "Eternal"
            },
            {
                Id = "Eclipse",
                Name = "Eclipse",
                Price = 2560,
                Feat = 45,
                Glow = true,
                Anim = "Eclipse"
            },
            {
                Id = "Sundered",
                Name = "Sundered",
                Price = 3200,
                Feat = 50,
                Glow = true,
                Anim = "Sundered"
            },
            {
                Id = "BloodMoon",
                Name = "Blood Moon",
                Price = 3840,
                Feat = 55,
                Glow = true,
                Anim = "BloodMoon"
            },
            {
                Id = "Starless",
                Name = "Starless",
                Price = 4480,
                Feat = 60,
                Glow = true,
                Anim = "Starless"
            },
            {
                Id = "ShadowHeir",
                Name = "Shadow Heir",
                Price = 5760,
                Feat = 70,
                Glow = true,
                Anim = "ShadowHeir"
            },
            {
                Id = "StolenLight",
                Name = "Stolen Light",
                Price = 7040,
                Feat = 80,
                Glow = true,
                Anim = "StolenLight"
            }
        },
        End = { {
                Id = "Swallow",
                Name = "Swallowtail",
                Price = 0
            }, {
                Id = "Point",
                Name = "Point",
                Price = 190,
                Req = {
                    Type = "level",
                    Count = 15
                }
            }, {
                Id = "Tattered",
                Name = "Tattered",
                Price = 190,
                Req = {
                    Type = "falls",
                    Count = 40
                }
            }, {
                Id = "Fringe",
                Name = "Fringe",
                Price = 225,
                Req = {
                    Type = "runs",
                    Count = 50
                }
            }, {
                Id = "Pelt",
                Name = "Pelt",
                Price = 320,
                Req = {
                    Type = "boss",
                    Id = "OldGrizzle",
                    Count = 15
                }
            }, {
                Id = "Triple",
                Name = "Triple tail",
                Price = 385,
                Req = {
                    Type = "bossesAll",
                    Dread = 10
                }
            } },
        Sigil = {
            {
                Id = "Crest",
                Name = "Class crest",
                Price = 0
            },
            {
                Id = "Bulwark",
                Name = "Bulwark",
                Price = 190,
                Req = {
                    Type = "classLevel",
                    Class = "Warrior",
                    Count = 25
                }
            },
            {
                Id = "Daggers",
                Name = "Daggers",
                Price = 190,
                Req = {
                    Type = "classLevel",
                    Class = "Rogue",
                    Count = 25
                }
            },
            {
                Id = "Knuckle",
                Name = "Knuckle",
                Price = 190,
                Req = {
                    Type = "classLevel",
                    Class = "Brawler",
                    Count = 25
                }
            },
            {
                Id = "Frostmark",
                Name = "Frostmark",
                Price = 190,
                Req = {
                    Type = "classLevel",
                    Class = "Wizard",
                    Count = 25
                }
            },
            {
                Id = "Tome",
                Name = "Tome",
                Price = 190,
                Req = {
                    Type = "classLevel",
                    Class = "Priest",
                    Count = 25
                }
            },
            {
                Id = "Arrowhead",
                Name = "Arrowhead",
                Price = 190,
                Req = {
                    Type = "classLevel",
                    Class = "Ranger",
                    Count = 25
                }
            },
            {
                Id = "Crow",
                Name = "Crow",
                Price = 190,
                Req = {
                    Type = "falls",
                    Count = 75
                }
            },
            {
                Id = "Wolf",
                Name = "Wolf",
                Price = 225,
                Req = {
                    Type = "kill",
                    Group = "Wolves",
                    Count = 400
                }
            },
            {
                Id = "Raven",
                Name = "Raven",
                Price = 225,
                Req = {
                    Type = "kill",
                    Count = 150,
                    Ids = { "Carrion Raven" }
                }
            },
            {
                Id = "Toadstool",
                Name = "Toadstool",
                Price = 225,
                Req = {
                    Type = "kill",
                    Count = 250,
                    Ids = { "Puffcap" }
                }
            },
            {
                Id = "Antlers",
                Name = "Stag",
                Price = 255,
                Req = {
                    Type = "kill",
                    Count = 75,
                    Ids = { "Hollowed Stag" }
                }
            },
            {
                Id = "Turtle",
                Name = "Snapper",
                Price = 255,
                Req = {
                    Type = "kill",
                    Count = 120,
                    Ids = { "Mossback Snapper" }
                }
            },
            {
                Id = "Moth",
                Name = "Moth",
                Price = 255,
                Req = {
                    Type = "levels",
                    Count = 25,
                    Classes = 2
                }
            },
            {
                Id = "Hollow",
                Name = "Hollow tree",
                Price = 290,
                Req = {
                    Type = "clears",
                    Count = 10
                }
            },
            {
                Id = "Eye",
                Name = "Grimwood eye",
                Price = 320,
                Req = {
                    Type = "clear",
                    Dread = 10
                }
            },
            {
                Id = "Grizzle",
                Name = "Grizzle",
                Price = 320,
                Req = {
                    Type = "boss",
                    Id = "OldGrizzle",
                    Count = 15
                }
            },
            {
                Id = "Alpha",
                Name = "Alpha",
                Price = 320,
                Req = {
                    Type = "boss",
                    Id = "AlphasDen",
                    Count = 15
                }
            },
            {
                Id = "Brood",
                Name = "Brood",
                Price = 320,
                Req = {
                    Type = "boss",
                    Id = "MotherSpiderNest",
                    Count = 15
                }
            },
            {
                Id = "Raider",
                Name = "Raider",
                Price = 320,
                Req = {
                    Type = "boss",
                    Id = "RaiderStockade",
                    Count = 15
                }
            },
            {
                Id = "Troll",
                Name = "Troll",
                Price = 320,
                Req = {
                    Type = "boss",
                    Id = "TrollBridge",
                    Count = 15
                }
            },
            {
                Id = "Monarch",
                Name = "Monarch",
                Price = 575,
                Req = {
                    Type = "final",
                    Id = "Hollow Monarch",
                    Dread = 15
                }
            },
            {
                Id = "Greatsword",
                Name = "Greatsword",
                Price = 190,
                Req = {
                    Type = "classLevel",
                    Class = "Berserker",
                    Count = 25
                }
            },
            {
                Id = "Beetle",
                Name = "Beetle",
                Price = 255,
                Req = {
                    Type = "kill",
                    Count = 200,
                    Ids = { "Rockmite" }
                }
            },
            {
                Id = "Knot",
                Name = "Knot",
                Price = 255,
                Req = {
                    Type = "kill",
                    Count = 300,
                    Ids = { "Knurling" }
                }
            },
            {
                Id = "Hex",
                Name = "Hex",
                Price = 255,
                Req = {
                    Type = "kill",
                    Count = 300,
                    Label = "Hedge-Mages",
                    Ids = { "Wizard" }
                }
            },
            {
                Id = "Wheel",
                Name = "Wheel",
                Price = 255,
                Req = {
                    Type = "encounter",
                    Id = "TippedCaravan",
                    Count = 10
                }
            },
            {
                Id = "Cairn",
                Name = "Cairn",
                Price = 320,
                Req = {
                    Type = "slay",
                    Id = "Hrolf",
                    Count = 5
                }
            },
            {
                Id = "Maw",
                Name = "Maw",
                Price = 320,
                Req = {
                    Type = "slay",
                    Id = "Rootmaw",
                    Count = 15
                }
            },
            {
                Id = "Poppet",
                Name = "Poppet",
                Price = 320,
                Req = {
                    Type = "slay",
                    Id = "Wickermother",
                    Count = 15
                }
            },
            {
                Id = "Wyrm",
                Name = "Three heads",
                Price = 320,
                Req = {
                    Type = "slay",
                    Id = "Murkwyrm",
                    Count = 15
                }
            },
            {
                Id = "Gloom",
                Name = "Hanging eye",
                Price = 320,
                Req = {
                    Type = "slay",
                    Id = "Thornseer",
                    Count = 15
                }
            },
            {
                Id = "Ossarch",
                Name = "Bone mask",
                Price = 320,
                Req = {
                    Type = "slay",
                    Id = "The Ossarch",
                    Count = 15
                }
            },
            {
                Id = "Barrow",
                Name = "Barrow crown",
                Price = 320,
                Req = {
                    Type = "slay",
                    Id = "The Barrow King",
                    Count = 15
                }
            },
            {
                Id = "Pick",
                Name = "Foreman\'s pick",
                Price = 320,
                Req = {
                    Type = "slay",
                    Id = "The Rootbound Foreman",
                    Count = 15
                }
            },
            {
                Id = "Knell",
                Name = "Cracked bell",
                Price = 320,
                Req = {
                    Type = "slay",
                    Id = "The Knell",
                    Count = 15
                }
            },
            {
                Id = "Lamp",
                Name = "Sealed lamp",
                Price = 385,
                Req = {
                    Type = "slay",
                    Id = "The Lampless",
                    Count = 5
                }
            },
            {
                Id = "Coil",
                Name = "The Coil",
                Price = 575,
                Req = {
                    Type = "final",
                    Id = "Magister Vael",
                    Dread = 15
                }
            },
            {
                Id = "BlackSun",
                Name = "Black sun",
                Price = 1150,
                Req = {
                    Type = "clear",
                    Dread = 35
                }
            }
        },
        Charm = {
            {
                Id = "None",
                Name = "No charm",
                Price = 0
            },
            {
                Id = "WaxSeal",
                Name = "Wax seal",
                Price = 95,
                Feat = 1
            },
            {
                Id = "GrizzleClaw",
                Name = "Grizzle\'s claw",
                Price = 385,
                Req = {
                    Type = "bossDread",
                    Id = "OldGrizzle",
                    Dread = 12
                }
            },
            {
                Id = "AlphaFang",
                Name = "Alpha fang",
                Price = 385,
                Req = {
                    Type = "bossDread",
                    Id = "AlphasDen",
                    Dread = 12
                }
            },
            {
                Id = "SpiderFang",
                Name = "Brood fang",
                Price = 385,
                Req = {
                    Type = "bossDread",
                    Id = "MotherSpiderNest",
                    Dread = 12
                }
            },
            {
                Id = "TrollTooth",
                Name = "Troll tooth",
                Price = 385,
                Req = {
                    Type = "bossDread",
                    Id = "TrollBridge",
                    Dread = 12
                }
            },
            {
                Id = "RaiderToken",
                Name = "Raider\'s token",
                Price = 385,
                Req = {
                    Type = "bossDread",
                    Id = "RaiderStockade",
                    Dread = 12
                }
            },
            {
                Id = "Runestone",
                Name = "Runestone",
                Price = 510,
                Req = {
                    Type = "oathClasses",
                    Count = 2
                }
            },
            {
                Id = "Heartwood",
                Name = "Heartwood",
                Price = 770,
                Req = {
                    Type = "final",
                    Id = "Hollow Monarch",
                    Dread = 20
                }
            },
            {
                Id = "Bounty",
                Name = "Bounty tag",
                Price = 320,
                Req = {
                    Type = "bounties",
                    Count = 50
                }
            },
            {
                Id = "Spindle",
                Name = "Spindle",
                Price = 385,
                Req = {
                    Type = "final",
                    Id = "Wickermother",
                    Dread = 12
                }
            },
            {
                Id = "MawTooth",
                Name = "Maw tooth",
                Price = 385,
                Req = {
                    Type = "final",
                    Id = "Rootmaw",
                    Dread = 12
                }
            },
            {
                Id = "ElkHorn",
                Name = "Elk horn",
                Price = 385,
                Req = {
                    Type = "encounterDread",
                    Id = "DivineElk",
                    Dread = 12
                }
            },
            {
                Id = "Tally",
                Name = "Hunter\'s tally",
                Price = 510,
                Req = {
                    Type = "bestiaryTop",
                    Count = 15
                }
            },
            {
                Id = "OathRing",
                Name = "Oath ring",
                Price = 575,
                Req = {
                    Type = "final",
                    Id = "Hrolf",
                    Dread = 20
                }
            },
            {
                Id = "MurkScale",
                Name = "Murk scale",
                Price = 385,
                Req = {
                    Type = "final",
                    Id = "Murkwyrm",
                    Dread = 12
                }
            },
            {
                Id = "GloomHook",
                Name = "Gloom hook",
                Price = 385,
                Req = {
                    Type = "final",
                    Id = "Gloomhang",
                    Dread = 12
                }
            },
            {
                Id = "RibBlade",
                Name = "Rib blade",
                Price = 385,
                Req = {
                    Type = "final",
                    Id = "The Ossarch",
                    Dread = 12
                }
            },
            {
                Id = "Barrowlight",
                Name = "Barrowlight",
                Price = 385,
                Req = {
                    Type = "final",
                    Id = "The Barrow King",
                    Dread = 12
                }
            },
            {
                Id = "KnellClapper",
                Name = "Knell clapper",
                Price = 385,
                Req = {
                    Type = "final",
                    Id = "The Knell",
                    Dread = 12
                }
            },
            {
                Id = "AmberShard",
                Name = "Amber shard",
                Price = 320,
                Req = {
                    Type = "kill",
                    Count = 400,
                    Ids = { "Amberback Thrall" }
                }
            },
            {
                Id = "VaelEye",
                Name = "Vael\'s eye",
                Price = 770,
                Req = {
                    Type = "final",
                    Id = "Magister Vael",
                    Dread = 20
                }
            },
            {
                Id = "SealShard",
                Name = "Seal shard",
                Price = 960,
                Req = {
                    Type = "clear",
                    Dread = 30
                }
            }
        },
        Aura = {
            {
                Id = "None",
                Name = "No aura",
                Price = 0
            },
            {
                Id = "Fireflies",
                Name = "Fireflies",
                Price = 255,
                Req = {
                    Type = "runs",
                    Count = 100
                },
                Motes = {
                    Dir = 0,
                    Count = 9,
                    Sway = 4,
                    Blink = true,
                    Colours = { Color3.fromRGB(255, 250, 190), Color3.fromRGB(230, 214, 90), Color3.fromRGB(150, 130, 40) },
                    Life = { 2.4, 3.6 },
                    Travel = { 0, 0 },
                    Start = { 0.15, 0.85 }
                }
            },
            {
                Id = "Spores",
                Name = "Spores",
                Price = 320,
                Req = {
                    Type = "kill",
                    Count = 500,
                    Ids = { "Puffcap" }
                },
                Motes = {
                    Dir = -1,
                    Count = 11,
                    Sway = 2.5,
                    Colours = { Color3.fromRGB(232, 246, 200), Color3.fromRGB(188, 214, 150), Color3.fromRGB(130, 160, 100) },
                    Life = { 3, 4.5 },
                    Travel = { 0.3, 0.5 },
                    Start = { 0.5, 0.98 }
                }
            },
            {
                Id = "Snowfall",
                Name = "Snowfall",
                Price = 385,
                Req = {
                    Type = "classLevel",
                    Class = "Wizard",
                    Count = 31
                },
                Motes = {
                    Dir = 1,
                    Count = 14,
                    Sway = 2,
                    Colours = { Color3.fromRGB(255, 255, 255), Color3.fromRGB(214, 230, 246), Color3.fromRGB(160, 190, 220) },
                    Life = { 2.6, 3.8 },
                    Travel = { 0.5, 0.8 },
                    Start = { 0.02, 0.3 }
                }
            },
            {
                Id = "Wisps",
                Name = "Witch-wisps",
                Price = 575,
                Req = {
                    Type = "encounter",
                    Id = "Hedgewood",
                    Count = 25
                },
                Motes = {
                    Dir = -1,
                    Count = 9,
                    Sway = 3.5,
                    Trail = true,
                    Colours = { Color3.fromRGB(212, 255, 190), Color3.fromRGB(140, 230, 120), Color3.fromRGB(60, 150, 80) },
                    Life = { 2.6, 3.8 },
                    Travel = { 0.35, 0.55 },
                    Start = { 0.5, 0.95 }
                }
            },
            {
                Id = "Embers",
                Name = "Embers",
                Price = 770,
                Req = {
                    Type = "dreadClears",
                    Count = 5,
                    Dread = 20
                },
                Motes = {
                    Dir = -1,
                    Count = 12,
                    Sway = 1.2,
                    Colours = {
                        Color3.fromRGB(255, 232, 180),
                        Color3.fromRGB(255, 168, 72),
                        Color3.fromRGB(232, 92, 34),
                        Color3.fromRGB(168, 36, 20)
                    },
                    Life = { 1.8, 2.8 },
                    Travel = { 0.3, 0.5 },
                    Start = { 0.55, 0.98 }
                }
            },
            {
                Id = "Glowmoths",
                Name = "Glowmoths",
                Price = 385,
                Req = {
                    Type = "kill",
                    Count = 300,
                    Ids = { "Wickmoth" }
                },
                Motes = {
                    Dir = 0,
                    Count = 9,
                    Sway = 4,
                    Blink = true,
                    Colours = { Color3.fromRGB(220, 255, 246), Color3.fromRGB(120, 230, 214), Color3.fromRGB(40, 150, 144) },
                    Life = { 2.4, 3.6 },
                    Travel = { 0, 0 },
                    Start = { 0.15, 0.85 }
                }
            },
            {
                Id = "Mire",
                Name = "Mire bubbles",
                Price = 320,
                Req = {
                    Type = "kill",
                    Label = "Mirethirst Leeches",
                    Count = 300,
                    Ids = { "Mirethirst Leech" }
                },
                Motes = {
                    Dir = -1,
                    Count = 8,
                    Sway = 1,
                    Size = 2,
                    Colours = { Color3.fromRGB(200, 220, 170), Color3.fromRGB(130, 160, 110), Color3.fromRGB(70, 96, 64) },
                    Life = { 3, 4.5 },
                    Travel = { 0.25, 0.45 },
                    Start = { 0.6, 0.98 }
                }
            },
            {
                Id = "Soulfire",
                Name = "Soulfire",
                Price = 960,
                Req = {
                    Type = "dreadClears",
                    Count = 5,
                    Dread = 30
                },
                Motes = {
                    Dir = -1,
                    Count = 8,
                    Sway = 3,
                    Trail = true,
                    Colours = {
                        Color3.fromRGB(255, 255, 255),
                        Color3.fromRGB(214, 196, 255),
                        Color3.fromRGB(150, 110, 240),
                        Color3.fromRGB(80, 50, 170)
                    },
                    Life = { 2.2, 3.2 },
                    Travel = { 0.35, 0.55 },
                    Start = { 0.5, 0.96 }
                }
            },
            {
                Id = "Eclipse",
                Name = "Eclipse",
                Price = 1600,
                Req = {
                    Type = "dreadClears",
                    Count = 5,
                    Dread = 40
                },
                Motes = {
                    Dir = 1,
                    Count = 9,
                    Sway = 2,
                    Trail = true,
                    Size = 2,
                    Colours = {
                        Color3.fromRGB(236, 222, 255),
                        Color3.fromRGB(190, 160, 255),
                        Color3.fromRGB(120, 80, 220),
                        Color3.fromRGB(56, 30, 110)
                    },
                    Life = { 2.6, 3.8 },
                    Travel = { 0.3, 0.5 },
                    Start = { 0.04, 0.45 }
                },
                Corona = {
                    Sprite = "Eclipse",
                    Flicker = { 0.35, 1 },
                    Hold = { 0.06, 0.16 }
                }
            }
        }
    },
    BossNames = {
        Rootmaw = "Rootmaw",
        Hrolf = "Hrolf",
        Wickermother = "the Wickermother",
        DivineElk = "the Divine Elk",
        TippedCaravan = "the Tipped Caravan",
        Hedgewood = "the Hedgewood",
        Murkwyrm = "Murkwyrm",
        Gloomhang = "Gloomhang",
        ["The Ossarch"] = "the Ossarch",
        ["The Barrow King"] = "the Barrow King",
        ["The Rootbound Foreman"] = "the Rootbound Foreman",
        ["The Knell"] = "the Knell",
        ["The Lampless"] = "the Lampless",
        ["Magister Vael"] = "Magister Vael"
    },
    EncounterVerbs = {
        DivineElk = "Save",
        TippedCaravan = "Hold",
        Hedgewood = "Clear"
    }
};
local BestiaryData = script.Parent:FindFirstChild("BestiaryData");
local u2;

if BestiaryData then
    local success, result = pcall(require, BestiaryData);
    u2 = success and result and result or nil;
else
    u2 = nil;
end;

u1.Exclusive = {
    [17050013] = {
        Dye = "Lichbone",
        Pattern = "Phylactery",
        Trim = "Lichfire",
        End = "Tattered",
        Sigil = "HornedSkull",
        Charm = "Phylactery",
        Aura = "SoulWisps"
    }
};
local v3 = #u1.Sheets;
table.insert(u1.Sheets, "rbxassetid://100596258380622");
table.insert(u1.Sheets, "rbxassetid://90892904807461");

for i, v in {
    CharmGlow_Phylactery = { 1, 988, 0, 13, 26 },
    Charm_Phylactery = { 1, 1003, 0, 13, 26 },
    PatternChain_E_Phylactery_1 = { 2, 696, 900, 56, 58, 0, 25 },
    PatternChain_E_Phylactery_10 = { 2, 754, 900, 56, 58, 0, 25 },
    PatternChain_E_Phylactery_11 = { 2, 812, 900, 56, 58, 0, 25 },
    PatternChain_E_Phylactery_2 = { 2, 870, 900, 56, 58, 0, 25 },
    PatternChain_E_Phylactery_3 = { 2, 928, 900, 56, 58, 0, 25 },
    PatternChain_E_Phylactery_4 = { 2, 0, 964, 56, 58, 0, 25 },
    PatternChain_E_Phylactery_5 = { 2, 58, 964, 56, 58, 0, 25 },
    PatternChain_E_Phylactery_6 = { 2, 116, 964, 56, 58, 0, 25 },
    PatternChain_E_Phylactery_7 = { 2, 174, 964, 56, 58, 0, 25 },
    PatternChain_E_Phylactery_8 = { 2, 232, 964, 56, 58, 0, 25 },
    PatternChain_E_Phylactery_9 = { 2, 290, 964, 56, 58, 0, 25 },
    PatternChain_L_Phylactery_1 = { 2, 860, 675, 84, 78, 0, 47 },
    PatternChain_L_Phylactery_10 = { 2, 0, 756, 84, 78, 0, 47 },
    PatternChain_L_Phylactery_11 = { 2, 86, 756, 84, 78, 0, 47 },
    PatternChain_L_Phylactery_2 = { 2, 172, 756, 84, 78, 0, 47 },
    PatternChain_L_Phylactery_3 = { 2, 258, 756, 84, 78, 0, 47 },
    PatternChain_L_Phylactery_4 = { 2, 344, 756, 84, 78, 0, 47 },
    PatternChain_L_Phylactery_5 = { 2, 430, 756, 84, 78, 0, 47 },
    PatternChain_L_Phylactery_6 = { 2, 516, 756, 84, 78, 0, 47 },
    PatternChain_L_Phylactery_7 = { 2, 602, 756, 84, 78, 0, 47 },
    PatternChain_L_Phylactery_8 = { 2, 688, 756, 84, 78, 0, 47 },
    PatternChain_L_Phylactery_9 = { 2, 774, 756, 84, 78, 0, 47 },
    PatternFire_E_Phylactery_1 = { 2, 946, 594, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_10 = { 2, 946, 675, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_11 = { 2, 860, 756, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_12 = { 2, 918, 756, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_13 = { 2, 0, 836, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_14 = { 2, 58, 836, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_15 = { 2, 116, 836, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_16 = { 2, 174, 836, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_17 = { 2, 232, 836, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_18 = { 2, 290, 836, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_19 = { 2, 348, 836, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_2 = { 2, 406, 836, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_20 = { 2, 464, 836, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_21 = { 2, 522, 836, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_22 = { 2, 580, 836, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_23 = { 2, 638, 836, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_24 = { 2, 696, 836, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_25 = { 2, 754, 836, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_26 = { 2, 812, 836, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_27 = { 2, 870, 836, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_28 = { 2, 928, 836, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_29 = { 2, 0, 900, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_3 = { 2, 58, 900, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_30 = { 2, 116, 900, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_31 = { 2, 174, 900, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_32 = { 2, 232, 900, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_33 = { 2, 290, 900, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_4 = { 2, 348, 900, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_5 = { 2, 406, 900, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_6 = { 2, 464, 900, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_7 = { 2, 522, 900, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_8 = { 2, 580, 900, 56, 62, 0, 20 },
    PatternFire_E_Phylactery_9 = { 2, 638, 900, 56, 62, 0, 20 },
    PatternFire_L_Phylactery_1 = { 2, 914, 398, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_10 = { 2, 0, 513, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_11 = { 2, 86, 513, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_12 = { 2, 172, 513, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_13 = { 2, 258, 513, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_14 = { 2, 344, 513, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_15 = { 2, 430, 513, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_16 = { 2, 516, 513, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_17 = { 2, 602, 513, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_18 = { 2, 688, 513, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_19 = { 2, 774, 513, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_2 = { 2, 860, 513, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_20 = { 2, 0, 594, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_21 = { 2, 86, 594, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_22 = { 2, 172, 594, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_23 = { 2, 258, 594, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_24 = { 2, 344, 594, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_25 = { 2, 430, 594, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_26 = { 2, 516, 594, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_27 = { 2, 602, 594, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_28 = { 2, 688, 594, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_29 = { 2, 774, 594, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_3 = { 2, 860, 594, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_30 = { 2, 0, 675, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_31 = { 2, 86, 675, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_32 = { 2, 172, 675, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_33 = { 2, 258, 675, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_4 = { 2, 344, 675, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_5 = { 2, 430, 675, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_6 = { 2, 516, 675, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_7 = { 2, 602, 675, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_8 = { 2, 688, 675, 84, 79, 0, 42 },
    PatternFire_L_Phylactery_9 = { 2, 774, 675, 84, 79, 0, 42 },
    PatternGlow_E_Phylactery_Tattered = { 2, 816, 398, 46, 85, 4, 6 },
    PatternGlow_E_Phylactery_Torn = { 2, 946, 513, 46, 79, 4, 6 },
    PatternGlow_LH_Phylactery_Tattered = { 1, 486, 516, 74, 151, 1, 0 },
    PatternGlow_L_Phylactery_Tattered = { 1, 938, 516, 73, 132, 2, 0 },
    Pattern_E_Phylactery_Tattered = { 2, 766, 398, 48, 91, 3, 2 },
    Pattern_E_Phylactery_Torn = { 2, 864, 398, 48, 85, 3, 2 },
    Pattern_LH_Phylactery_Tattered = { 1, 408, 516, 76, 154 },
    Pattern_L_Phylactery_Tattered = { 2, 0, 149, 76, 132 },
    SigilFlame_HornedSkull_1 = { 1, 0, 985, 16, 16 },
    SigilFlame_HornedSkull_2 = { 1, 18, 985, 16, 16 },
    SigilFlame_HornedSkull_3 = { 1, 36, 985, 16, 16 },
    Sigil_HornedSkull = { 1, 54, 985, 16, 16 },
    TrimEdge_E_Lichfire_Tattered_1 = { 2, 202, 149, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_10 = { 2, 276, 149, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_11 = { 2, 350, 149, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_12 = { 2, 424, 149, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_13 = { 2, 498, 149, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_14 = { 2, 572, 149, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_15 = { 2, 646, 149, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_16 = { 2, 720, 149, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_17 = { 2, 794, 149, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_18 = { 2, 868, 149, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_19 = { 2, 942, 149, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_2 = { 2, 0, 283, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_20 = { 2, 74, 283, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_21 = { 2, 148, 283, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_22 = { 2, 222, 283, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_23 = { 2, 296, 283, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_24 = { 2, 370, 283, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_25 = { 2, 444, 283, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_26 = { 2, 518, 283, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_27 = { 2, 592, 283, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_28 = { 2, 666, 283, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_29 = { 2, 740, 283, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_3 = { 2, 814, 283, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_30 = { 2, 888, 283, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_31 = { 2, 0, 398, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_32 = { 2, 74, 398, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_4 = { 2, 148, 398, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_5 = { 2, 222, 398, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_6 = { 2, 296, 398, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_7 = { 2, 370, 398, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_8 = { 2, 444, 398, 72, 113, -8, -8 },
    TrimEdge_E_Lichfire_Tattered_9 = { 2, 518, 398, 72, 113, -8, -8 },
    TrimEdge_LH_Lichfire_Tattered_1 = { 1, 172, 0, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_10 = { 1, 274, 0, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_11 = { 1, 376, 0, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_12 = { 1, 478, 0, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_13 = { 1, 580, 0, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_14 = { 1, 682, 0, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_15 = { 1, 784, 0, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_16 = { 1, 886, 0, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_17 = { 1, 0, 174, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_18 = { 1, 102, 174, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_19 = { 1, 204, 174, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_2 = { 1, 306, 174, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_20 = { 1, 408, 174, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_21 = { 1, 510, 174, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_22 = { 1, 612, 174, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_23 = { 1, 714, 174, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_24 = { 1, 816, 174, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_25 = { 1, 918, 174, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_26 = { 1, 0, 345, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_27 = { 1, 102, 345, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_28 = { 1, 204, 345, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_29 = { 1, 306, 345, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_3 = { 1, 408, 345, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_30 = { 1, 510, 345, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_31 = { 1, 612, 345, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_32 = { 1, 714, 345, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_4 = { 1, 816, 345, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_5 = { 1, 918, 345, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_6 = { 1, 0, 516, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_7 = { 1, 102, 516, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_8 = { 1, 204, 516, 100, 169, -9, 8 },
    TrimEdge_LH_Lichfire_Tattered_9 = { 1, 306, 516, 100, 169, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_1 = { 1, 734, 516, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_10 = { 1, 836, 516, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_11 = { 1, 0, 687, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_12 = { 1, 102, 687, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_13 = { 1, 204, 687, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_14 = { 1, 306, 687, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_15 = { 1, 408, 687, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_16 = { 1, 510, 687, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_17 = { 1, 612, 687, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_18 = { 1, 714, 687, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_19 = { 1, 816, 687, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_2 = { 1, 918, 687, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_20 = { 1, 0, 836, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_21 = { 1, 102, 836, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_22 = { 1, 204, 836, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_23 = { 1, 306, 836, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_24 = { 1, 408, 836, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_25 = { 1, 510, 836, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_26 = { 1, 612, 836, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_27 = { 1, 714, 836, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_28 = { 1, 816, 836, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_29 = { 1, 918, 836, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_3 = { 2, 0, 0, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_30 = { 2, 102, 0, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_31 = { 2, 204, 0, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_32 = { 2, 306, 0, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_4 = { 2, 408, 0, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_5 = { 2, 510, 0, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_6 = { 2, 612, 0, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_7 = { 2, 714, 0, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_8 = { 2, 816, 0, 100, 147, -9, 8 },
    TrimEdge_L_Lichfire_Tattered_9 = { 2, 918, 0, 100, 147, -9, 8 },
    TrimGlint_E_Lichfire_Tattered = { 2, 962, 283, 56, 100 },
    TrimGlint_E_Lichfire_Torn = { 2, 592, 398, 56, 100 },
    TrimGlint_LH_Lichfire_Tattered = { 1, 0, 0, 84, 172 },
    TrimGlint_L_Lichfire_Tattered = { 1, 562, 516, 84, 150 },
    TrimGlint_T_Lichfire_Tattered = { 2, 78, 149, 60, 126 },
    Trim_E_Lichfire_Tattered = { 2, 650, 398, 56, 100 },
    Trim_E_Lichfire_Torn = { 2, 708, 398, 56, 100 },
    Trim_LH_Lichfire_Tattered = { 1, 86, 0, 84, 172 },
    Trim_L_Lichfire_Tattered = { 1, 648, 516, 84, 150 },
    Trim_T_Lichfire_Tattered = { 2, 140, 149, 60, 126 }
} do
    v[1] = v[1] + v3;
    u1.Sprites[i] = v;
end;

local Dye = u1.Catalog.Dye;
local v4 = {
    Id = "Lichbone",
    Name = "Lichbone",
    Price = 0,
    Hidden = true,
    Only = 17050013,
    Fade = { Color3.fromRGB(255, 250, 232), Color3.fromRGB(26, 36, 30) }
};
table.insert(Dye, v4);
table.insert(u1.Catalog.Pattern, {
    Id = "Phylactery",
    Name = "Soulcracks",
    Price = 0,
    Hidden = true,
    Only = 17050013,
    Glow = true,
    Untinted = true,
    Anim = "Chains"
});
table.insert(u1.Catalog.Trim, {
    Id = "Lichfire",
    Name = "Lichfire",
    Price = 0,
    Hidden = true,
    Only = 17050013,
    Glow = true,
    Anim = "Lich"
});
table.insert(u1.Catalog.Sigil, {
    Id = "HornedSkull",
    Name = "Horned skull",
    Price = 0,
    Hidden = true,
    Only = 17050013,
    Untinted = true,
    Flame = true
});
table.insert(u1.Catalog.Charm, {
    Id = "Phylactery",
    Name = "Phylactery",
    Price = 0,
    Hidden = true,
    Only = 17050013,
    Glow = true
});
local Aura = u1.Catalog.Aura;
local v5 = {
    Id = "SoulWisps",
    Name = "Soul wisps",
    Price = 0,
    Hidden = true,
    Only = 17050013,
    Motes = {
        Dir = -1,
        Count = 10,
        Sway = 3.5,
        Trail = true,
        Colours = { Color3.fromRGB(226, 255, 234), Color3.fromRGB(60, 235, 120), Color3.fromRGB(18, 120, 60) },
        Life = { 2.6, 3.8 },
        Travel = { 0.35, 0.55 },
        Start = { 0.45, 0.95 }
    }
};
table.insert(Aura, v5);
u1.TotalityText = {
    Sunsworn = { "Count 3 Totality marks", "Count 10 Totality marks", "Count 25 Totality marks" },
    CoronaMotes = { "Count 3 Totality marks" },
    RiteBreaker = { "Break the Sun-Eaters\' Rite 5 times", "Break the Sun-Eaters\' Rite 15 times", "Break the Sun-Eaters\' Rite 40 times" }
};
table.insert(u1.Sheets, "rbxassetid://117640410835862");
local v6 = #u1.Sheets;

for i, v in {
    CharmGlow_RiteBreaker = { 0, 506, 13, 26, 0, 0 },
    CharmGlow_RiteBroken = { 14, 506, 13, 26, 0, 0 },
    CharmGlow_RiteShard = { 28, 506, 13, 26, 0, 0 },
    Charm_RiteBreaker = { 42, 506, 13, 26, 0, 0 },
    Charm_RiteBroken = { 56, 506, 13, 26, 0, 0 },
    Charm_RiteShard = { 70, 506, 13, 26, 0, 0 },
    Pattern_E_BlackBezants_Fringe = { 714, 417, 50, 81, 2, 1 },
    Pattern_E_BlackBezants_Pelt = { 867, 417, 50, 80, 2, 1 },
    Pattern_E_BlackBezants_Point = { 948, 291, 50, 88, 2, 1 },
    Pattern_E_BlackBezants_Swallow = { 255, 417, 50, 87, 2, 1 },
    Pattern_E_BlackBezants_Tattered = { 0, 417, 50, 88, 2, 1 },
    Pattern_E_BlackBezants_Torn = { 561, 417, 50, 83, 2, 1 },
    Pattern_E_BlackBezants_Triple = { 306, 417, 50, 87, 2, 1 },
    Pattern_E_SunlessBezants_Fringe = { 765, 417, 50, 81, 2, 1 },
    Pattern_E_SunlessBezants_Pelt = { 918, 417, 50, 80, 2, 1 },
    Pattern_E_SunlessBezants_Point = { 51, 417, 50, 88, 2, 1 },
    Pattern_E_SunlessBezants_Swallow = { 357, 417, 50, 87, 2, 1 },
    Pattern_E_SunlessBezants_Tattered = { 102, 417, 50, 88, 2, 1 },
    Pattern_E_SunlessBezants_Torn = { 612, 417, 50, 83, 2, 1 },
    Pattern_E_SunlessBezants_Triple = { 408, 417, 50, 87, 2, 1 },
    Pattern_E_SunlessLattice_Fringe = { 816, 417, 50, 81, 2, 1 },
    Pattern_E_SunlessLattice_Pelt = { 969, 417, 50, 80, 2, 1 },
    Pattern_E_SunlessLattice_Point = { 153, 417, 50, 88, 2, 1 },
    Pattern_E_SunlessLattice_Swallow = { 459, 417, 50, 87, 2, 1 },
    Pattern_E_SunlessLattice_Tattered = { 204, 417, 50, 88, 2, 1 },
    Pattern_E_SunlessLattice_Torn = { 663, 417, 50, 83, 2, 1 },
    Pattern_E_SunlessLattice_Triple = { 510, 417, 50, 87, 2, 1 },
    Pattern_LH_BlackBezants_Fringe = { 0, 150, 78, 140, -1, 1 },
    Pattern_LH_BlackBezants_Pelt = { 79, 150, 78, 140, -1, 1 },
    Pattern_LH_BlackBezants_Point = { 0, 0, 78, 149, -1, 1 },
    Pattern_LH_BlackBezants_Swallow = { 474, 0, 78, 148, -1, 1 },
    Pattern_LH_BlackBezants_Tattered = { 79, 0, 78, 149, -1, 1 },
    Pattern_LH_BlackBezants_Triple = { 553, 0, 78, 148, -1, 1 },
    Pattern_LH_SunlessBezants_Fringe = { 158, 150, 78, 140, -1, 1 },
    Pattern_LH_SunlessBezants_Pelt = { 237, 150, 78, 140, -1, 1 },
    Pattern_LH_SunlessBezants_Point = { 158, 0, 78, 149, -1, 1 },
    Pattern_LH_SunlessBezants_Swallow = { 632, 0, 78, 148, -1, 1 },
    Pattern_LH_SunlessBezants_Tattered = { 237, 0, 78, 149, -1, 1 },
    Pattern_LH_SunlessBezants_Triple = { 711, 0, 78, 148, -1, 1 },
    Pattern_LH_SunlessLattice_Fringe = { 316, 150, 78, 140, -1, 1 },
    Pattern_LH_SunlessLattice_Pelt = { 395, 150, 78, 140, -1, 1 },
    Pattern_LH_SunlessLattice_Point = { 316, 0, 78, 149, -1, 1 },
    Pattern_LH_SunlessLattice_Swallow = { 790, 0, 78, 148, -1, 1 },
    Pattern_LH_SunlessLattice_Tattered = { 395, 0, 78, 149, -1, 1 },
    Pattern_LH_SunlessLattice_Triple = { 869, 0, 78, 148, -1, 1 },
    Pattern_L_BlackBezants_Fringe = { 474, 291, 78, 118, -1, 1 },
    Pattern_L_BlackBezants_Pelt = { 553, 291, 78, 118, -1, 1 },
    Pattern_L_BlackBezants_Point = { 711, 150, 78, 125, -1, 1 },
    Pattern_L_BlackBezants_Swallow = { 474, 150, 78, 127, -1, 1 },
    Pattern_L_BlackBezants_Tattered = { 237, 291, 78, 124, -1, 1 },
    Pattern_L_BlackBezants_Triple = { 790, 150, 78, 125, -1, 1 },
    Pattern_L_SunlessBezants_Fringe = { 632, 291, 78, 118, -1, 1 },
    Pattern_L_SunlessBezants_Pelt = { 711, 291, 78, 118, -1, 1 },
    Pattern_L_SunlessBezants_Point = { 869, 150, 78, 125, -1, 1 },
    Pattern_L_SunlessBezants_Swallow = { 553, 150, 78, 127, -1, 1 },
    Pattern_L_SunlessBezants_Tattered = { 316, 291, 78, 124, -1, 1 },
    Pattern_L_SunlessBezants_Triple = { 0, 291, 78, 125, -1, 1 },
    Pattern_L_SunlessLattice_Fringe = { 790, 291, 78, 118, -1, 1 },
    Pattern_L_SunlessLattice_Pelt = { 869, 291, 78, 118, -1, 1 },
    Pattern_L_SunlessLattice_Point = { 79, 291, 78, 125, -1, 1 },
    Pattern_L_SunlessLattice_Swallow = { 632, 150, 78, 127, -1, 1 },
    Pattern_L_SunlessLattice_Tattered = { 395, 291, 78, 124, -1, 1 },
    Pattern_L_SunlessLattice_Triple = { 158, 291, 78, 125, -1, 1 }
} do
    u1.Sprites[i] = {
        v6,
        v[1],
        v[2],
        v[3],
        v[4],
        v[5],
        v[6]
    };
end;

local function totality(p7, p8) -- Line: 4581
    return {
        Key = p7,
        Tier = p8
    };
end;

for _, v in {
    { "Pattern", {
            Id = "SunlessLattice",
            Name = "Sunless lattice",
            Price = 0,
            Hidden = true,
            Untinted = true,
            Totality = {
                Key = "Sunsworn",
                Tier = 1
            }
        } },
    { "Pattern", {
            Id = "SunlessBezants",
            Name = "Sunless bezants",
            Price = 0,
            Hidden = true,
            Untinted = true,
            Totality = {
                Key = "Sunsworn",
                Tier = 2
            }
        } },
    { "Pattern", {
            Id = "BlackBezants",
            Name = "Black bezants",
            Price = 0,
            Hidden = true,
            Untinted = true,
            Totality = {
                Key = "Sunsworn",
                Tier = 3
            }
        } },
    { "Charm", {
            Id = "RiteShard",
            Name = "Rite shard",
            Price = 0,
            Hidden = true,
            Totality = {
                Key = "RiteBreaker",
                Tier = 1
            }
        } },
    { "Charm", {
            Id = "RiteBroken",
            Name = "Broken rite",
            Price = 0,
            Hidden = true,
            Totality = {
                Key = "RiteBreaker",
                Tier = 2
            }
        } },
    { "Charm", {
            Id = "RiteBreaker",
            Name = "Rite-breaker",
            Price = 0,
            Hidden = true,
            Totality = {
                Key = "RiteBreaker",
                Tier = 3
            }
        } },
    {
        "Aura",
        {
            Id = "CoronaMotes",
            Name = "Corona motes",
            Price = 0,
            Hidden = true,
            Totality = {
                Key = "CoronaMotes",
                Tier = 1
            },
            Motes = {
                Dir = 0,
                Count = 9,
                Sway = 0,
                Size = 2,
                Colours = {
                    Color3.fromRGB(255, 255, 255),
                    Color3.fromRGB(236, 236, 244),
                    Color3.fromRGB(190, 194, 214),
                    Color3.fromRGB(96, 100, 124)
                },
                Life = { 4.2, 6 },
                Travel = { 0, 0 },
                Start = { 0.3, 0.4 },
                Orbit = {
                    Turn = 0.45,
                    Radius = { 19, 27 }
                }
            }
        }
    }
} do
    table.insert(u1.Catalog[v[1]], v[2]);
end;

table.insert(u1.Sheets, "rbxassetid://92391068651857");
table.insert(u1.Sheets, "rbxassetid://129476367858163");
table.insert(u1.Sheets, "rbxassetid://100299468095971");
table.insert(u1.Sheets, "rbxassetid://137579285777058");
table.insert(u1.Sheets, "rbxassetid://128500224938035");
u1.Index = {};
u1.Catalog.Accent = { {
        Id = "Shade",
        Name = "Shade",
        Price = 0
    } };

for _, v in u1.Catalog.Dye do
    if v.Colour then
        table.insert(u1.Catalog.Accent, v);
    end;
end;

for i, v in u1.Catalog do
    local v9 = i;
    local v10 = {};

    for i2, v2 in v do
        if v9 ~= "Accent" then
            v2.Kind = v9;
            v2.Order = i2;
        end;

        v10[v2.Id] = v2;
    end;

    u1.Index[v9] = v10;
end;

u1.KillNames = {};
local u11 = {};

local function add(p12) -- Line: 4625
    -- upvalues: u11 (copy), u1 (copy)
    if not u11[p12] then
        u11[p12] = true;
        table.insert(u1.KillNames, p12);
    end;
end;

for _, v in u1.Catalog do
    for _, v2 in v do
        local Req = v2.Req;

        if Req and Req.Type == "kill" then
            for _, v7 in Req.Group and u1.KillGroups[Req.Group] or (Req.Ids or {}) do
                if not u11[v7] then
                    u11[v7] = true;
                    table.insert(u1.KillNames, v7);
                end;
            end;
        elseif Req and Req.Type == "slay" then
            local Id = Req.Id;

            if not u11[Id] then
                u11[Id] = true;
                table.insert(u1.KillNames, Id);
            end;
        end;
    end;
end;

local function number(p13) -- Line: 4645
    return type(p13) == "number" and p13 and p13 or 0;
end;

local function tableOf(p14) -- Line: 4649
    return type(p14) == "table" and p14 and p14 or {};
end;

local function plural(p15) -- Line: 4653
    if string.sub(p15, -1) == "y" and string.sub(p15, -2) ~= "ey" then
        return string.sub(p15, 1, -2) .. "ies";
    end;

    return p15 .. "s";
end;

local function joinBosses(p16) -- Line: 4660
    -- upvalues: u1 (copy)
    local v17 = {};

    for _, v in p16 do
        table.insert(v17, u1.Bosses[v] or v);
    end;

    return table.concat(v17, " and ");
end;

function u1.Key(p18, p19) -- Line: 4668
    return p18 .. ":" .. p19;
end;

function u1.Get(p20, p21) -- Line: 4672
    -- upvalues: u1 (copy)
    local v22 = u1.Index[p20];

    return v22 and v22[p21] or nil;
end;

function u1.IsFree(p23) -- Line: 4677
    local v24;

    if p23.Only == nil and (p23.Feat == nil and (p23.Req == nil and p23.Totality == nil)) then
        v24 = (p23.Price or 0) == 0;
    else
        v24 = false;
    end;

    return v24;
end;

function u1.IsListed(p25) -- Line: 4681
    local v26;

    if (p25.Price or 0) > 0 or p25.Feat ~= nil then
        v26 = not p25.Hidden;
    else
        v26 = false;
    end;

    return v26;
end;

function u1.Stats(p27, p28) -- Line: 4685
    -- upvalues: u1 (copy), u2 (ref)
    local Statistics = p27.Statistics;
    local v29 = type(Statistics) == "table" and Statistics and Statistics or {};
    local Vows = p27.Vows;
    local v30 = type(Vows) == "table" and Vows and Vows or {};
    local v31 = {};
    local v32 = p27.ClassData and p27.ClassData.Classes;

    for i, v in type(v32) == "table" and v32 and v32 or {} do
        if type(v) == "table" then
            local Level = v.Level;
            v31[i] = type(Level) == "number" and Level and Level or 0;
        end;
    end;

    local Best = v30.Best;
    local v33 = -1;

    for _, v in type(Best) == "table" and Best and Best or {} do
        if type(v) == "number" then
            v33 = math.max(v33, v);
        end;
    end;

    local Kills = v29.Kills;
    local v34 = type(Kills) == "table" and Kills and Kills or {};
    local v35 = {};

    for _, v in u1.KillNames do
        local v36 = v34[v];
        v35[v] = type(v36) == "number" and v36 and v36 or 0;
    end;

    local v37;

    if u2 and u2.Counts then
        local v38, _, _, v39 = pcall(u2.Counts, v34);
        v37 = v38 and (type(v39) == "number" and v39 and v39 or 0 or 0) or 0;
    else
        v37 = 0;
    end;

    local DreadClears = v29.DreadClears;
    local v40 = {};

    for i, v in type(DreadClears) == "table" and DreadClears and DreadClears or {} do
        if tonumber(i) then
            v40["D" .. tostring(i)] = type(v) == "number" and v and v or 0;
        end;
    end;

    local v41 = {
        Levels = v31
    };
    local Runs = v29.Runs;
    v41.Runs = type(Runs) == "number" and Runs and Runs or 0;
    local Falls = v29.Falls;
    v41.Falls = type(Falls) == "number" and Falls and Falls or 0;
    local Clears = v29.Clears;
    v41.Clears = type(Clears) == "number" and Clears and Clears or 0;
    v41.Best = v33;
    local BestDread = v30.BestDread;
    v41.BestDread = type(BestDread) == "number" and BestDread and BestDread or 0;
    local Bosses = v29.Bosses;
    v41.Bosses = table.clone(type(Bosses) == "table" and Bosses and Bosses or {});
    local BossBest = v29.BossBest;
    v41.BossBest = table.clone(type(BossBest) == "table" and BossBest and BossBest or {});
    local SlainBest = v29.SlainBest;
    v41.Slain = table.clone(type(SlainBest) == "table" and SlainBest and SlainBest or {});
    v41.Kills = v35;
    v41.Oaths = p28 or {};
    local Encounters = v29.Encounters;
    v41.Encounters = table.clone(type(Encounters) == "table" and Encounters and Encounters or {});
    local EncounterBest = v29.EncounterBest;
    v41.EncounterBest = table.clone(type(EncounterBest) == "table" and EncounterBest and EncounterBest or {});
    local Challenge = p27.Challenge;
    local Clears2 = (type(Challenge) == "table" and Challenge and Challenge or {}).Clears;
    v41.Daily = type(Clears2) == "number" and Clears2 and Clears2 or 0;
    local Bounties = v29.Bounties;
    v41.Bounties = type(Bounties) == "number" and Bounties and Bounties or 0;
    v41.BestiaryTop = v37;
    v41.DreadClears = v40;
    local table_clone = table.clone;
    local Cosmetics = p27.Cosmetics;
    local Banner = (type(Cosmetics) == "table" and Cosmetics and Cosmetics or {}).Banner;
    local Unlocked = (type(Banner) == "table" and Banner and Banner or {}).Unlocked;
    v41.BannerUnlocked = table_clone(type(Unlocked) == "table" and Unlocked and Unlocked or {});
    local table_clone2 = table.clone;
    local Totality = p27.Totality;
    local Unlocks = (type(Totality) == "table" and Totality and Totality or {}).Unlocks;
    v41.Totality = table_clone2(type(Unlocks) == "table" and Unlocks and Unlocks or {});

    return v41;
end;

local function maxLevel(p42) -- Line: 4739
    local Levels = p42.Levels;
    local v43 = 0;

    for _, v in type(Levels) == "table" and Levels and Levels or {} do
        v43 = math.max(v43, v);
    end;

    return v43;
end;

local u133 = {
    runs = function(p44, p45) -- Line: 4749
        local Runs = p44.Runs;
        local v46 = type(Runs) == "number" and Runs and Runs or 0;

        return {
            Text = string.format("Finish %d run%s", p45.Count, p45.Count > 1 and "s" or ""),
            Have = math.min(v46, p45.Count),
            Need = p45.Count,
            Done = p45.Count <= v46
        };
    end,

    falls = function(p47, p48) -- Line: 4754
        local Falls = p47.Falls;
        local v49 = type(Falls) == "number" and Falls and Falls or 0;

        return {
            Text = string.format("Fall in %d runs", p48.Count),
            Have = math.min(v49, p48.Count),
            Need = p48.Count,
            Done = p48.Count <= v49
        };
    end,

    level = function(p50, p51) -- Line: 4759
        local Levels = p50.Levels;
        local v52 = 0;

        for _, v in type(Levels) == "table" and Levels and Levels or {} do
            v52 = math.max(v52, v);
        end;

        return {
            Text = string.format("Reach level %d with any class", p51.Count),
            Have = math.min(v52, p51.Count),
            Need = p51.Count,
            Done = p51.Count <= v52
        };
    end,

    levels = function(p53, p54) -- Line: 4764
        local Levels = p53.Levels;
        local v55 = 0;

        for _, v in type(Levels) == "table" and Levels and Levels or {} do
            if p54.Count <= v then
                v55 = v55 + 1;
            end;
        end;

        return {
            Text = string.format("Reach level %d with %d classes", p54.Count, p54.Classes),
            Have = math.min(v55, p54.Classes),
            Need = p54.Classes,
            Done = p54.Classes <= v55
        };
    end,

    classLevel = function(p56, p57) -- Line: 4774
        local Levels = p56.Levels;
        local v58 = (type(Levels) == "table" and Levels and Levels or {})[p57.Class];
        local v59 = type(v58) == "number" and v58 and v58 or 0;

        return {
            Text = string.format("Reach level %d as a %s", p57.Count, p57.Class),
            Have = math.min(v59, p57.Count),
            Need = p57.Count,
            Done = p57.Count <= v59
        };
    end,

    boss = function(p60, p61) -- Line: 4779
        -- upvalues: u1 (copy)
        local Bosses = p60.Bosses;
        local v62 = (type(Bosses) == "table" and Bosses and Bosses or {})[p61.Id];
        local v63 = type(v62) == "number" and v62 and v62 or 0;

        return {
            Text = "Beat " .. (u1.Bosses[p61.Id] or p61.Id) .. (p61.Count > 1 and (string.format(" %d times", p61.Count) or "") or ""),
            Have = math.min(v63, p61.Count),
            Need = p61.Count,
            Done = p61.Count <= v63
        };
    end,

    bossDread = function(p64, p65) -- Line: 4785
        -- upvalues: u1 (copy)
        local BossBest = p64.BossBest;
        local v66 = (type(BossBest) == "table" and BossBest and BossBest or {})[p65.Id];
        local v67;

        if type(v66) == "number" then
            v67 = p65.Dread <= v66;
        else
            v67 = false;
        end;

        return {
            Need = 1,
            Text = string.format("Beat %s at Dread %d or higher", u1.Bosses[p65.Id] or p65.Id, p65.Dread),
            Have = v67 and 1 or 0,
            Done = v67,
            Extra = type(v66) == "number" and (string.format("Best so far: Dread %d", v66) or "Not beaten yet") or "Not beaten yet"
        };
    end,

    clears = function(p68, p69) -- Line: 4791
        local Clears = p68.Clears;
        local v70 = type(Clears) == "number" and Clears and Clears or 0;

        return {
            Text = string.format("Beat the game %d times", p69.Count),
            Have = math.min(v70, p69.Count),
            Need = p69.Count,
            Done = p69.Count <= v70
        };
    end,

    bossListDread = function(p71, p72) -- Line: 4796
        -- upvalues: joinBosses (copy)
        local v73 = 0;

        for _, v in p72.Ids do
            local BossBest = p71.BossBest;
            local v74 = (type(BossBest) == "table" and BossBest and BossBest or {})[v];

            if type(v74) == "number" and p72.Dread <= v74 then
                v73 = v73 + 1;
            end;
        end;

        return {
            Text = string.format("Beat %s at Dread %d or higher", joinBosses(p72.Ids), p72.Dread),
            Have = v73,
            Need = #p72.Ids,
            Done = #p72.Ids <= v73
        };
    end,

    oathClasses = function(p75, p76) -- Line: 4807
        local Oaths = p75.Oaths;
        local v77 = 0;

        for _, v in type(Oaths) == "table" and Oaths and Oaths or {} do
            if v >= 6 then
                v77 = v77 + 1;
            end;
        end;

        return {
            Text = string.format("Swear all six Oaths on %d classes", p76.Count),
            Have = math.min(v77, p76.Count),
            Need = p76.Count,
            Done = p76.Count <= v77
        };
    end,

    bosses = function(p78, p79) -- Line: 4817
        local Bosses = p78.Bosses;
        local v80 = 0;

        for _, v in type(Bosses) == "table" and Bosses and Bosses or {} do
            if (type(v) == "number" and v and v or 0) > 0 then
                v80 = v80 + 1;
            end;
        end;

        return {
            Text = string.format("Beat %d different optional boss%s", p79.Count, p79.Count > 1 and "es" or ""),
            Have = math.min(v80, p79.Count),
            Need = p79.Count,
            Done = p79.Count <= v80
        };
    end,

    bossesAll = function(p81, p82) -- Line: 4827
        -- upvalues: u1 (copy)
        local v83 = 0;

        for i in u1.Bosses do
            if p82.Dread then
                local BossBest = p81.BossBest;
                local v84 = (type(BossBest) == "table" and BossBest and BossBest or {})[i];

                if type(v84) == "number" and p82.Dread <= v84 then
                    v83 = v83 + 1;
                end;
            else
                local Bosses = p81.Bosses;
                local v85 = (type(Bosses) == "table" and Bosses and Bosses or {})[i];

                if (type(v85) == "number" and v85 and v85 or 0) > 0 then
                    v83 = v83 + 1;
                end;
            end;
        end;

        return {
            Need = 5,
            Text = p82.Dread and string.format("Beat all five forest bosses at Dread %d or higher", p82.Dread) or "Beat all five forest bosses",
            Have = v83,
            Done = v83 >= 5
        };
    end,

    kill = function(p86, p87) -- Line: 4843
        -- upvalues: u1 (copy)
        local v88 = 0;

        for _, v in p87.Group and u1.KillGroups[p87.Group] or (p87.Ids or {}) do
            local Kills = p86.Kills;
            local v89 = (type(Kills) == "table" and Kills and Kills or {})[v];
            v88 = v88 + (type(v89) == "number" and v89 and v89 or 0);
        end;

        local v90 = p87.Label or p87.Group and string.lower(p87.Group);

        if not v90 then
            local v91 = p87.Ids[1];

            if string.sub(v91, -1) == "y" and string.sub(v91, -2) ~= "ey" then
                v90 = string.sub(v91, 1, -2) .. "ies";
            else
                v90 = v91 .. "s";
            end;
        end;

        return {
            Text = string.format("Slay %d %s", p87.Count, v90),
            Have = math.min(v88, p87.Count),
            Need = p87.Count,
            Done = p87.Count <= v88
        };
    end,

    clear = function(p92, p93) -- Line: 4852
        local Best = p92.Best;
        local v94 = type(Best) == "number" and Best and Best or 0;
        local v95 = type(p92.Best) ~= "number" and -1 or v94;
        local v96 = (p93.Dread or 0) <= v95;

        return {
            Need = 1,
            Text = p93.Dread and string.format("Beat the game at Dread %d", p93.Dread) or "Beat the game",
            Have = v96 and 1 or 0,
            Done = v96,
            Extra = v95 >= 0 and string.format("Best clear: Dread %d", v95) or "No clear yet"
        };
    end,

    final = function(p97, p98) -- Line: 4861
        -- upvalues: u1 (copy)
        local Slain = p97.Slain;
        local v99 = (type(Slain) == "table" and Slain and Slain or {})[p98.Id];
        local v100;

        if type(v99) == "number" then
            v100 = (p98.Dread or 0) <= v99;
        else
            v100 = false;
        end;

        local v101 = u1.BossNames[p98.Id] or "the " .. p98.Id;

        return {
            Need = 1,
            Text = p98.Dread and string.format("Slay %s at Dread %d", v101, p98.Dread) or "Slay " .. v101,
            Have = v100 and 1 or 0,
            Done = v100,
            Extra = type(v99) == "number" and (string.format("Best: Dread %d", v99) or "Not slain yet") or "Not slain yet"
        };
    end,

    slay = function(p102, p103) -- Line: 4868
        -- upvalues: u1 (copy)
        local Kills = p102.Kills;
        local v104 = (type(Kills) == "table" and Kills and Kills or {})[p103.Id];
        local v105 = type(v104) == "number" and v104 and v104 or 0;

        return {
            Text = string.format("Slay %s %d times", u1.BossNames[p103.Id] or p103.Id, p103.Count),
            Have = math.min(v105, p103.Count),
            Need = p103.Count,
            Done = p103.Count <= v105
        };
    end,

    encounter = function(p106, p107) -- Line: 4874
        -- upvalues: u1 (copy)
        local Encounters = p106.Encounters;
        local v108 = (type(Encounters) == "table" and Encounters and Encounters or {})[p107.Id];
        local v109 = type(v108) == "number" and v108 and v108 or 0;

        return {
            Text = string.format("%s %s %d times", u1.EncounterVerbs[p107.Id] or "Beat", u1.BossNames[p107.Id] or p107.Id, p107.Count),
            Have = math.min(v109, p107.Count),
            Need = p107.Count,
            Done = p107.Count <= v109
        };
    end,

    encounterDread = function(p110, p111) -- Line: 4881
        -- upvalues: u1 (copy)
        local EncounterBest = p110.EncounterBest;
        local v112 = (type(EncounterBest) == "table" and EncounterBest and EncounterBest or {})[p111.Id];
        local v113;

        if type(v112) == "number" then
            v113 = p111.Dread <= v112;
        else
            v113 = false;
        end;

        return {
            Need = 1,
            Text = string.format("%s %s at Dread %d", u1.EncounterVerbs[p111.Id] or "Beat", u1.BossNames[p111.Id] or p111.Id, p111.Dread),
            Have = v113 and 1 or 0,
            Done = v113,
            Extra = type(v112) == "number" and (string.format("Best: Dread %d", v112) or "Not done yet") or "Not done yet"
        };
    end,

    daily = function(p114, p115) -- Line: 4889
        local Daily = p114.Daily;
        local v116 = type(Daily) == "number" and Daily and Daily or 0;

        return {
            Text = string.format("Clear Today\'s Road %d times", p115.Count),
            Have = math.min(v116, p115.Count),
            Need = p115.Count,
            Done = p115.Count <= v116
        };
    end,

    bounties = function(p117, p118) -- Line: 4894
        local Bounties = p117.Bounties;
        local v119 = type(Bounties) == "number" and Bounties and Bounties or 0;

        return {
            Text = string.format("Complete %d bounties", p118.Count),
            Have = math.min(v119, p118.Count),
            Need = p118.Count,
            Done = p118.Count <= v119
        };
    end,

    bestiaryTop = function(p120, p121) -- Line: 4899
        local BestiaryTop = p120.BestiaryTop;
        local v122 = type(BestiaryTop) == "number" and BestiaryTop and BestiaryTop or 0;

        return {
            Text = string.format("Earn the Bane on %d foes", p121.Count),
            Have = math.min(v122, p121.Count),
            Need = p121.Count,
            Done = p121.Count <= v122
        };
    end,

    dreadClears = function(p123, p124) -- Line: 4904
        local DreadClears = p123.DreadClears;
        local v125 = 0;

        for i, v in type(DreadClears) == "table" and DreadClears and DreadClears or {} do
            local string_match = string.match;
            local v126 = tostring(i);
            local v127 = tonumber(string_match(v126, "%d+"));

            if v127 and p124.Dread <= v127 then
                v125 = v125 + (type(v) == "number" and v and v or 0);
            end;
        end;

        return {
            Text = string.format("Beat the game %d times at Dread %d or higher", p124.Count, p124.Dread),
            Have = math.min(v125, p124.Count),
            Need = p124.Count,
            Done = p124.Count <= v125
        };
    end,

    finalList = function(p128, p129) -- Line: 4915
        -- upvalues: joinBosses (copy)
        local Slain = p128.Slain;
        local v130 = type(Slain) == "table" and Slain and Slain or {};
        local v131 = 0;

        for _, v in p129.Ids do
            local v132 = v130[v];

            if type(v132) == "number" and (p129.Dread or 0) <= v132 then
                v131 = v131 + 1;
            end;
        end;

        return {
            Text = string.format("Slay %s at Dread %d", p129.Label or joinBosses(p129.Ids), p129.Dread or 0),
            Have = v131,
            Need = #p129.Ids,
            Done = #p129.Ids <= v131
        };
    end
};

local function unlockedForSale(p134, p135) -- Line: 4927
    -- upvalues: u1 (copy)
    local BannerUnlocked = p134.BannerUnlocked;
    local v136;

    if type(BannerUnlocked) == "table" and (p135.Kind ~= nil and (p135.Price or 0) > 0) then
        v136 = BannerUnlocked[u1.Key(p135.Kind, p135.Id)] == true;
    else
        v136 = false;
    end;

    return v136;
end;

function u1.Check(p137, p138) -- Line: 4932
    -- upvalues: u1 (copy), u133 (copy)
    local v139 = p137 or {};

    if p138.Totality then
        local Totality = v139.Totality;
        local v140 = (type(Totality) == "table" and Totality and Totality or {})[p138.Totality.Key];
        local v141 = v140 == true and 1 or (type(v140) == "number" and v140 and v140 or 0);
        local v142 = p138.Totality.Tier or 1;
        local v143 = v139.All == true and true or v142 <= v141;
        local v144 = u1.TotalityText[p138.Totality.Key] or {};

        return {
            Need = 1,
            Done = v143,
            Text = v144[v142] or (v144[1] or "Totality"),
            Have = v143 and 1 or 0
        };
    end;

    if p138.Feat then
        local v145;

        if v139.All == true then
            v145 = true;
        else
            local BestDread = v139.BestDread;

            if (type(BestDread) == "number" and BestDread and BestDread or 0) >= p138.Feat then
                v145 = true;
            else
                local BannerUnlocked = v139.BannerUnlocked;

                if type(BannerUnlocked) == "table" and (p138.Kind ~= nil and (p138.Price or 0) > 0) then
                    v145 = BannerUnlocked[u1.Key(p138.Kind, p138.Id)] == true;
                else
                    v145 = false;
                end;
            end;
        end;

        return {
            Need = 1,
            Feat = true,
            Done = v145,
            Text = u1.FeatText[p138.Feat],
            Have = v145 and 1 or 0
        };
    end;

    local Req = p138.Req;

    if not Req then
        return {
            Done = true,
            Have = 1,
            Need = 1,
            Text = p138.Only and "Custom piece" or "Free for everyone"
        };
    end;

    local v146 = u133[Req.Type];
    local v147 = v146 and (v146(v139, Req) or {
        Text = "",
        Have = 0,
        Need = 1,
        Done = false
    }) or {
        Text = "",
        Have = 0,
        Need = 1,
        Done = false
    };

    if v139.All == true then
        v147.Done = true;
        v147.Have = v147.Need;
    else
        local BannerUnlocked = v139.BannerUnlocked;
        local v148;

        if type(BannerUnlocked) == "table" and (p138.Kind ~= nil and (p138.Price or 0) > 0) then
            v148 = BannerUnlocked[u1.Key(p138.Kind, p138.Id)] == true;
        else
            v148 = false;
        end;

        if v148 then
            v147.Done = true;
            v147.Have = v147.Need;
        end;
    end;

    return v147;
end;

function u1.Owns(p149, p150, p151, p152) -- Line: 4959
    -- upvalues: u1 (copy)
    if p151 == "Accent" then
        if p152 == "Shade" then
            return true;
        end;

        if not u1.Get("Accent", p152) then
            return false;
        end;

        p151 = "Dye";
    end;

    local v153 = u1.Get(p151, p152);

    if not v153 then
        return false;
    end;

    if u1.IsFree(v153) then
        return true;
    end;

    local v154;

    if type(p149) == "table" then
        v154 = p149[u1.Key(p151, p152)] == true;
    else
        v154 = false;
    end;

    if v153.Totality then
        return v154 or u1.Check(p150, v153).Done;
    end;

    if v153.Feat and (v153.Price or 0) == 0 then
        return v154 or u1.Check(p150, v153).Done;
    end;

    return v154;
end;

function u1.State(p155, p156, p157, p158, p159) -- Line: 4986
    -- upvalues: u1 (copy)
    local v160 = u1.Check(p156, p159);

    if p157 and p157[p158] == p159.Id then
        return "Wear", v160;
    end;

    if u1.Owns(p155, p156, p158, p159.Id) then
        return "Own", v160;
    end;

    if p159.Feat and not v160.Done then
        return "Feat", v160;
    end;

    if v160.Done then
        return "Buy", v160;
    end;

    return "Lock", v160;
end;

function u1.Clean(p161, p162, p163) -- Line: 5003
    -- upvalues: u1 (copy)
    local v164 = type(p161) == "table" and p161 and p161 or {};
    local v165 = {};

    for i, v in u1.Default do
        local v166 = v164[i];

        if type(v166) == "string" and u1.Owns(p162, p163, i, v166) then
            v165[i] = v166;
        else
            v165[i] = v;
        end;
    end;

    return v165;
end;

function u1.Counts(p167, p168, p169) -- Line: 5017
    -- upvalues: u1 (copy)
    local v170 = 0;
    local v171 = 0;
    local v172 = 0;

    for _, v in u1.Catalog[p169] do
        if u1.IsListed(v) then
            v170 = v170 + 1;
            local v173 = u1.State(p167, p168, nil, p169, v);

            if v173 == "Own" then
                v172 = v172 + 1;
            elseif v173 == "Buy" then
                v171 = v171 + 1;
            end;
        end;
    end;

    return v172, v170, v171;
end;

u1.SigilNudge = {
    Alpha = { -1, -0.5 },
    Arrowhead = { 0, 0.5 },
    Barrow = { 0, -0.5 },
    BlackSun = { 0.5, 0.5 },
    Bulwark = { 0, 0.5 },
    Cairn = { 0, 0.5 },
    Coil = { -0.5, 0.5 },
    Daggers = { 0, -0.5 },
    Greatsword = { 0, 0.5 },
    Knell = { -0.5, 0.5 },
    Knuckle = { 0, -0.5 },
    Lamp = { 0, 0.5 },
    Monarch = { 0, 1.5 },
    Moth = { 0, 0.5 },
    Ossarch = { -0.5, 0.5 },
    Poppet = { -0.5, 0 },
    Raider = { 0, 1 },
    Raven = { 0, 0.5 },
    Tome = { -0.5, 1 },
    Troll = { 0, 0.5 },
    Turtle = { 0, 1 },
    Wolf = { 0, 0.5 },
    Wyrm = { -0.5, 0 }
};

return u1;