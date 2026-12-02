-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local ButtonFX = require(script.Parent.ButtonFX);
local SettingsData = require(ReplicatedStorage.Data.SettingsData);
local ScreenScale = require(ReplicatedStorage:WaitForChild("ScreenScale"));
local InputMode = require(ReplicatedStorage:WaitForChild("InputMode"));
local LocalPlayer = Players.LocalPlayer;
local TweenInfo_new_ret = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true);
local TweenInfo_new_ret3 = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local u1 = {
    Road = {
        Title = "Pick a road",
        Sub = "Either path works",
        Lesson = 1,
        Target = "Road",
        Until = "Voting"
    },
    Wave = {
        Title = "More are coming",
        Sub = "A thief and a bear",
        Hold = 3
    },
    YourMove = {
        Title = "Your move",
        Sub = "Pick a skill",
        Lesson = 2,
        Target = "Skill",
        Turn = true
    },
    TapFoe = {
        Title = "Tap a foe",
        Sub = "to use it on them",
        PcTitle = "Click a foe",
        PadTitle = "Pick a foe",
        Lesson = 2,
        Target = "Foe",
        Turn = true
    },
    Overcharge = {
        Title = "Overcharge",
        Sub = "More mana, a bigger spell",
        Target = "Picker",
        Hold = 6
    },
    Bleeding = {
        Title = "Bleeding",
        Sub = "It hurts every turn",
        Lesson = 3,
        Target = "Health",
        Hold = 5
    },
    Guard = {
        Title = "It\'s coming",
        Sub = "Guard to take the blow",
        PhoneSub = "tap Guard",
        Lesson = 4,
        Target = "Guard",
        Turn = true
    },
    Focus = {
        Title = "Out of mana",
        Sub = "Focus to get it back",
        PhoneSub = "tap Focus",
        Lesson = 5,
        Target = "Focus",
        Turn = true
    },
    Drink = {
        Title = "Low health",
        Sub = "Drink from Items",
        PhoneSub = "tap Items",
        Lesson = 6,
        Target = "Items",
        Turn = true
    },
    Victory = {
        Title = "Victory",
        Sub = "The road is clear",
        Hold = 3
    },
    Boon = {
        Title = "Pick one",
        Sub = "Boons last the whole run",
        Lesson = 7,
        Until = "Boons",
        Avoid = "BoonCards"
    },
    Oath = {
        Title = "An oath for the road",
        Sub = "Pick a card",
        Lesson = 9,
        Until = "Voting",
        Avoid = "OathCards"
    },
    BountyTaken = {
        Title = "Bounty taken",
        Sub = "The bear you beat counts",
        Hold = 3
    },
    BountyDone = {
        Title = "Bounty done",
        Sub = "Claim it at the board",
        Hold = 4
    },
    BountyClaimed = {
        Title = "Paid",
        Sub = "Gold, XP and hides",
        Hold = 3
    }
};
local u2 = { {
        Id = "Rested",
        Title = "Camp heals you",
        Sub = "Rest here between fights"
    }, {
        Id = "Points",
        Title = "Points to spend",
        Sub = "Open your bag",
        Target = "Points"
    }, {
        Id = "Craft",
        Title = "Make gear and meals",
        Sub = "Craft at the bench",
        Target = "Craft"
    }, {
        Id = "Stash",
        Title = "Store what you don\'t need",
        Sub = "The stash keeps it safe",
        Target = "Stash"
    }, {
        Id = "Merchant",
        Title = "The Merchant",
        Sub = "Buy, sell, buy back",
        Target = "Trader",
        Needs = "Merchant"
    }, {
        Id = "Bounty",
        Title = "A job for gold",
        Sub = "Take the poster on the board",
        Needs = "Bounty"
    }, {
        Id = "Stations",
        Title = "Camp stations",
        Sub = "Built at the Runekeeper",
        Needs = "Stations"
    }, {
        Id = "Ready",
        Title = "Ready when you are",
        Sub = "Ready up to break camp",
        Target = "Ready"
    } };
local u3 = {};
u3.__index = u3;

local function shown(p4) -- Line: 58
    -- upvalues: ButtonFX (copy)
    local v5;

    if p4 == nil or p4.Parent == nil then
        v5 = false;
    else
        v5 = ButtonFX.IsShown(p4) and p4.AbsoluteSize.X > 0;
    end;

    return v5;
end;

local function firstShown(p6) -- Line: 62
    -- upvalues: ButtonFX (copy)
    if not p6 then
        return nil;
    end;

    local v7 = nil;

    for _, child in p6:GetChildren() do
        if child:IsA("GuiObject") then
            local v8;

            if child == nil or child.Parent == nil then
                v8 = false;
            else
                v8 = ButtonFX.IsShown(child) and child.AbsoluteSize.X > 0;
            end;

            if v8 and (child.AbsoluteSize.X > 20 and (not v7 or child.AbsolutePosition.X < v7.AbsolutePosition.X)) then
                v7 = child;
            end;
        end;
    end;

    return v7;
end;

function u3.new(p9) -- Line: 75
    -- upvalues: u3 (copy), LocalPlayer (copy), ButtonFX (copy), TweenService (copy), TweenInfo_new_ret2 (copy), ScreenScale (copy), RunService (copy)
    local u10 = setmetatable({}, u3);
    u10.Handler = p9;
    u10.Gui = script.Parent:WaitForChild("TutorialUI");
    u10.Gui.Parent = LocalPlayer:WaitForChild("PlayerGui");
    u10.Plate = u10.Gui.Plate;
    u10.Line = u10.Gui.Line;
    u10.Ring = u10.Gui.Ring;
    u10.Leave = u10.Gui.Leave;
    u10.Reward = u10.Gui.Reward;
    u10.Fx = ButtonFX.new(u10.Gui.Sounds);
    u10.Current = nil;
    u10.Token = 0;
    u10.TapShown = 0;
    u10.OverchargeShown = false;
    u10.LeaveArmed = false;
    u10.Rewarded = false;
    TweenService:Create(u10.Ring.Breath, TweenInfo_new_ret2, {
        Scale = 1.03
    }):Play();
    TweenService:Create(u10.Ring.Halo, TweenInfo_new_ret2, {
        ImageTransparency = 0.7
    }):Play();
    TweenService:Create(u10.Ring.Chevron, TweenInfo_new_ret2, {
        Position = UDim2.new(0.5, 0, 0, -13)
    }):Play();
    u10:SetupButtons();
    u10:Scale();
    p9.MainUI:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 97
        -- upvalues: u10 (copy)
        u10:Scale();
    end);
    LocalPlayer:GetAttributeChangedSignal("SettingHudSize"):Connect(function() -- Line: 100
        -- upvalues: u10 (copy)
        u10:Scale();
    end);
    LocalPlayer:GetAttributeChangedSignal("Tutorial"):Connect(function() -- Line: 103
        -- upvalues: u10 (copy)
        u10:RefreshLeave();
    end);
    ScreenScale.OnInputChanged(function() -- Line: 106
        -- upvalues: u10 (copy)
        u10:Scale();

        if u10.Current then
            u10:Render();
        end;
    end);
    u10:RefreshLeave();
    RunService.Heartbeat:Connect(function() -- Line: 113
        -- upvalues: LocalPlayer (ref), u10 (copy)
        if LocalPlayer:GetAttribute("Tutorial") then
            u10:Tick();
        end;
    end);

    return u10;
end;

function u3.Active(p11) -- Line: 121
    -- upvalues: LocalPlayer (copy)
    return LocalPlayer:GetAttribute("Tutorial") == true;
end;

function u3.Compact(p12) -- Line: 125
    -- upvalues: ScreenScale (copy)
    local AbsoluteSize = p12.Handler.MainUI.AbsoluteSize;

    return ScreenScale.IsTouch() or AbsoluteSize.Y < 560;
end;

function u3.Scale(p13) -- Line: 130
    -- upvalues: SettingsData (copy), LocalPlayer (copy)
    local AbsoluteSize = p13.Handler.MainUI.AbsoluteSize;

    if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
        return;
    end;

    local math_min_ret = math.min(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);
    local v14 = math.clamp(math_min_ret, 0.6, 1.25) * (SettingsData.Get(LocalPlayer, "HudSize") / 100);
    p13.UIScale = v14;
    p13.Plate.HudScale.Scale = v14;
    p13.Line.HudScale.Scale = v14;
    p13.Leave.HudScale.Scale = v14;
    p13:PlaceLeave();
    p13.CardScale = math.min(v14, AbsoluteSize.X * 0.92 / 560, AbsoluteSize.Y * 0.9 / 352);
    p13.Reward.Card.HudScale.Scale = p13.CardScale;
end;

function u3.SetupButtons(u15) -- Line: 143
    local Button = u15.Leave.Button;
    u15.Fx:Attach(Button, {
        Scale = 1.06,
        Frames = { Button.Border }
    });
    Button.Activated:Connect(function() -- Line: 146
        -- upvalues: u15 (copy), Button (copy)
        if u15.LeaveArmed then
            u15:FireLeave();

            return;
        end;

        u15.LeaveArmed = true;
        Button.Label.Text = "LEAVE?";
        task.delay(3, function() -- Line: 150
            -- upvalues: u15 (ref), Button (ref)
            u15.LeaveArmed = false;
            Button.Label.Text = "LEAVE";
        end);
    end);
    local Next = u15.Plate.Buttons.Next;
    u15.Fx:Attach(Next, {
        Frames = { Next.Border }
    });
    Next.Activated:Connect(function() -- Line: 160
        -- upvalues: u15 (copy)
        u15:NextStop();
    end);
    local Home = u15.Reward.Card.Home;
    u15.Fx:Attach(Home, {
        HoverSound = "GildHover",
        Frames = { Home.Border }
    });
    Home.Activated:Connect(function() -- Line: 165
        -- upvalues: u15 (copy)
        u15:FireLeave();
    end);
end;

function u3.FireLeave(u16) -- Line: 170
    if u16.Leaving then
        return;
    end;

    u16.Leaving = true;
    u16.Fx:Play("Click");
    local PlayerClient = u16.Handler.PlayerClient;

    if PlayerClient and PlayerClient.PlayerRequest then
        PlayerClient.PlayerRequest:FireServer("LeaveTutorial");
    end;

    task.delay(8, function() -- Line: 178
        -- upvalues: u16 (copy)
        u16.Leaving = false;
    end);
end;

function u3.RefreshLeave(p17) -- Line: 183
    local Leave = p17.Leave;
    local v18 = p17:Active() and not p17.Rewarded;
    Leave.Visible = v18;
    p17:PlaceLeave();
end;

function u3.PlaceLeave(p19) -- Line: 188
    -- upvalues: ButtonFX (copy)
    local AbsoluteSize = p19.Handler.MainUI.AbsoluteSize;
    local v20 = p19.UIScale or 1;
    local SettingsButton = p19.Handler.MainUI.UI:FindFirstChild("SettingsButton");
    local v21 = AbsoluteSize.X - 22 * v20;
    local v22 = 12 * v20;
    local v23;

    if SettingsButton == nil or SettingsButton.Parent == nil then
        v23 = false;
    else
        v23 = ButtonFX.IsShown(SettingsButton) and SettingsButton.AbsoluteSize.X > 0;
    end;

    if v23 then
        local AbsolutePosition = p19.Gui.AbsolutePosition;
        v21 = SettingsButton.AbsolutePosition.X - AbsolutePosition.X - 10 * v20;
        v22 = SettingsButton.AbsolutePosition.Y - AbsolutePosition.Y;
    end;

    p19.Leave.AnchorPoint = Vector2.new(1, 0);
    p19.Leave.Position = UDim2.fromOffset(math.round(v21), (math.round(v22)));
end;

function u3.Target(p24, p25) -- Line: 203
    -- upvalues: firstShown (copy), ButtonFX (copy)
    local UI = p24.Handler.MainUI.UI;
    local Game = UI:FindFirstChild("Game");
    local v26;

    if Game then
        v26 = Game:FindFirstChild("Deck");
    else
        v26 = Game;
    end;

    local v27;

    if v26 then
        v27 = v26.CommandsCard.Commands;
    else
        v27 = v26;
    end;

    local Dock = UI.Camp:FindFirstChild("Dock");

    if p25 == "Road" then
        local Path1 = UI.Voting.Stage.Paths.Cards:FindFirstChild("Path1");

        if Path1 then
            Path1 = Path1:FindFirstChild("Vote");
        end;

        return Path1;
    end;

    if p25 == "Skill" then
        if v26 then
            v26 = firstShown(v26.SkillsCard:FindFirstChild("Skills"));
        end;

        return v26;
    end;

    if p25 == "Foe" then
        if Game then
            Game = firstShown(Game:FindFirstChild("Foes"));
        end;

        return Game;
    end;

    if p25 == "Health" then
        if v26 then
            v26 = v26.Vitals:FindFirstChild("Health");
        end;

        return v26;
    end;

    if p25 == "Picker" then
        local SummonPicker = p24.Handler.SummonPicker;
        local v28 = SummonPicker and SummonPicker.Frame;

        if v28 then
            v26 = v28;
        elseif v26 then
            v26 = v26:FindFirstChild("SummonPicker");
        end;

        return v26;
    end;

    if p25 == "Guard" or (p25 == "Focus" or p25 == "Items") then
        if v27 then
            v27 = v27:FindFirstChild(p25);
        end;

        return v27;
    end;

    if p25 ~= "Points" then
        if p25 == "Craft" or (p25 == "Stash" or p25 == "Trader") then
            if Dock then
                Dock = Dock.Stations:FindFirstChild(p25);
            end;

            return Dock;
        end;

        if p25 ~= "Ready" then
            return nil;
        end;

        if Dock then
            Dock = Dock:FindFirstChild("Ready");
        end;

        return Dock;
    end;

    local v29;

    if Dock then
        v29 = Dock:FindFirstChild("Points");
    else
        v29 = Dock;
    end;

    local v30;

    if v29 == nil or v29.Parent == nil then
        v30 = false;
    else
        v30 = ButtonFX.IsShown(v29) and v29.AbsoluteSize.X > 0;
    end;

    if v30 then
        return v29;
    end;

    if Dock then
        Dock = Dock.Stations:FindFirstChild("Bag");
    end;

    return Dock;
end;

function u3.CardsBox(p31, p32) -- Line: 235
    -- upvalues: ButtonFX (copy)
    local UI = p31.Handler.MainUI.UI;
    local v33 = nil;

    if p32 == "BoonCards" then
        local Boons = UI:FindFirstChild("Boons");
        v33 = Boons and Boons.Stage:FindFirstChild("Cards");
    elseif p32 == "OathCards" then
        local Oaths = UI.Voting.Stage:FindFirstChild("Oaths");
        v33 = Oaths and Oaths:FindFirstChild("Cards");
    end;

    local v34;

    if v33 == nil or v33.Parent == nil then
        v34 = false;
    else
        v34 = ButtonFX.IsShown(v33) and v33.AbsoluteSize.X > 0;
    end;

    if not v34 then
        return nil;
    end;

    local u35 = nil;
    local u36 = nil;

    local function add(p37) -- Line: 247
        -- upvalues: u35 (ref), u36 (ref)
        local AbsolutePosition = p37.AbsolutePosition;
        local v38 = p37.AbsolutePosition + p37.AbsoluteSize;

        if u35 then
            AbsolutePosition = Vector2.new(math.min(u35.X, AbsolutePosition.X), (math.min(u35.Y, AbsolutePosition.Y))) or AbsolutePosition;
        end;

        u35 = AbsolutePosition;

        if u36 then
            v38 = Vector2.new(math.max(u36.X, v38.X), (math.max(u36.Y, v38.Y))) or v38;
        end;

        u36 = v38;
    end;

    for _, child in v33:GetChildren() do
        if child:IsA("GuiObject") then
            local v39;

            if child == nil or child.Parent == nil then
                v39 = false;
            else
                v39 = ButtonFX.IsShown(child) and child.AbsoluteSize.X > 0;
            end;

            if v39 and (child.AbsoluteSize.X > 60 and child.AbsoluteSize.Y > 60) then
                add(child);

                for _, child2 in child:GetChildren() do
                    if child2:IsA("GuiButton") and child2.Name ~= "Button" then
                        local v40;

                        if child2 == nil or child2.Parent == nil then
                            v40 = false;
                        else
                            v40 = ButtonFX.IsShown(child2) and child2.AbsoluteSize.X > 0;
                        end;

                        if v40 then
                            add(child2);

                            for _, child3 in child2:GetChildren() do
                                if child3:IsA("GuiObject") and child3.Visible then
                                    add(child3);
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;

    if u35 then
        return u35, u36;
    end;

    return nil;
end;

function u3.Until(p41, p42) -- Line: 271
    return p41.Handler.MainUI.UI:FindFirstChild(p42);
end;

function u3.Show(u43, p44) -- Line: 276
    u43.Token = u43.Token + 1;
    local Token = u43.Token;
    u43.Current = p44;
    u43.Shown = os.clock();
    u43.Fx:Play("Pop");
    u43:Render(true);

    if p44.Hold then
        task.delay(p44.Hold, function() -- Line: 284
            -- upvalues: u43 (copy), Token (copy)
            if u43.Token == Token then
                u43:Hide();
            end;
        end);
    end;
end;

function u3.Finish(p45) -- Line: 292
    p45.Fx:Play("Done");
    p45:Hide();
end;

function u3.Hide(p46) -- Line: 297
    p46.Token = p46.Token + 1;
    p46.Current = nil;
    p46.Tour = nil;
    p46.Plate.Visible = false;
    p46.Line.Visible = false;
    p46.Ring.Visible = false;
end;

function u3.Eyebrow(p47, p48) -- Line: 306
    if p47.Tour then
        return string.format("CAMP  ·  %d OF %d", p47.TourIndex, #p47.Tour);
    end;

    return not p48.Lesson and "FIRST STEPS" or string.format("FIRST STEPS  ·  %d OF %d", p48.Lesson, 9);
end;

function u3.Render(p49, p50) -- Line: 316
    -- upvalues: InputMode (copy), ScreenScale (copy), TweenService (copy), TweenInfo_new_ret (copy)
    local Current = p49.Current;

    if not Current then
        return;
    end;

    local v51;

    if p49:Compact() or Current.Avoid ~= nil then
        v51 = not p49.Tour;
    else
        v51 = false;
    end;

    local v52 = InputMode.IsGamepad() and (Current.PadTitle or Current.Title) or (not ScreenScale.IsTouch() and Current.PcTitle or Current.Title);

    if v51 then
        p49.Plate.Visible = false;
        p49.Line.Row.Title.Text = v52;
        local v53 = Current.PhoneSub or Current.Sub;
        p49.Line.Row.Sub.Text = v53 and "·  " .. v53 or "";
        p49.Line.Visible = true;
    else
        p49.Line.Visible = false;
        local Plate = p49.Plate;
        Plate.Eyebrow.Label.Text = p49:Eyebrow(Current);
        Plate.Title.Text = v52;
        Plate.Sub.Text = Current.Sub or "";
        Plate.Buttons.Visible = p49.Tour ~= nil;

        if p49.Tour then
            Plate.Buttons.Next.Label.Text = p49.TourIndex >= #p49.Tour and "GOT IT" or "NEXT";
        end;

        Plate.Size = UDim2.fromOffset(400, p49.Tour and 178 or 132);
        Plate.Visible = true;

        if p50 then
            local v54 = p49.UIScale or 1;
            Plate.HudScale.Scale = v54 * 0.92;
            TweenService:Create(Plate.HudScale, TweenInfo_new_ret, {
                Scale = v54
            }):Play();
        end;
    end;

    p49:Place();
end;

function u3.Place(p55) -- Line: 348
    -- upvalues: ButtonFX (copy)
    local Current = p55.Current;

    if not Current then
        return;
    end;

    local AbsoluteSize = p55.Handler.MainUI.AbsoluteSize;
    local v56 = p55.UIScale or 1;
    local AbsolutePosition = p55.Gui.AbsolutePosition;
    local v57 = Current.Target and p55:Target(Current.Target);

    if v57 then
        local v58;

        if v57 == nil or v57.Parent == nil then
            v58 = false;
        else
            v58 = ButtonFX.IsShown(v57) and v57.AbsoluteSize.X > 0;
        end;

        if not v58 then
            v57 = nil;
        end;
    end;

    if v57 then
        local AbsoluteSize2 = v57.AbsoluteSize;
        local v59 = v57.AbsolutePosition - AbsolutePosition + AbsoluteSize2 / 2;
        local v60 = 20 * v56;
        local v61 = AbsoluteSize2.X + v60;
        local v62 = AbsoluteSize2.Y + v60;
        p55.Ring.Chevron.Fit.Scale = v56;
        p55.Ring.Position = UDim2.fromOffset(math.round(v59.X), (math.round(v59.Y)));
        p55.Ring.Size = UDim2.fromOffset(math.round(v61), (math.round(v62)));
        p55.Ring.Visible = true;
    else
        p55.Ring.Visible = false;
    end;

    if not p55.Line.Visible then
        local Plate = p55.Plate;
        local v63 = 400 * v56;
        local v64 = Plate.Size.Y.Offset * v56;
        local v65 = false;
        local v66, v67;

        if v57 then
            local v68 = v57.AbsolutePosition - AbsolutePosition;
            local AbsoluteSize2 = v57.AbsoluteSize;
            local v69 = AbsoluteSize2.Y + 20 * v56 + 30 * v56;
            v66 = v68.X + AbsoluteSize2.X / 2;
            v67 = v68.Y + AbsoluteSize2.Y / 2 - v69 / 2 - 20 * v56;

            if v67 - v64 < 8 then
                v67 = v68.Y + AbsoluteSize2.Y / 2 + v69 / 2 + 20 * v56 + v64;
                v65 = true;
            end;
        else
            v66 = AbsoluteSize.X / 2;
            v67 = AbsoluteSize.Y * 0.64;
        end;

        local math_max_ret = math.max(12, AbsoluteSize.X - v63 - 12);
        local math_clamp_ret = math.clamp(v66 - v63 / 2, 12, math_max_ret);
        Plate.Position = UDim2.fromOffset(math.round(math_clamp_ret + v63 / 2), (math.round(v67)));
        local v70;

        if v57 == nil then
            v70 = false;
        else
            v70 = not v65;
        end;

        Plate.Pointer.Visible = v70;

        if v57 then
            Plate.Pointer.Position = UDim2.new(0.5, math.round((v66 - math_clamp_ret - v63 / 2) / v56), 1, -3);
        end;

        return;
    end;

    local v71 = p55.Handler.MainUI.UI:FindFirstChild("Game") and p55.Handler.MainUI.UI.Game:FindFirstChild("TurnOrder");
    local v72 = 42 * v56;
    local v73;

    if v71 == nil or v71.Parent == nil then
        v73 = false;
    else
        v73 = ButtonFX.IsShown(v71) and v71.AbsoluteSize.X > 0;
    end;

    if v73 then
        v72 = v71.AbsolutePosition.Y - AbsolutePosition.Y + v71.AbsoluteSize.Y + 4 * v56;
    end;

    local v74 = AbsoluteSize.X / 2;
    local v75, v76;

    if Current.Avoid then
        v75, v76 = p55:CardsBox(Current.Avoid);
    else
        v75 = nil;
        v76 = nil;
    end;

    if v75 then
        v74 = (v75.X + v76.X) / 2 - AbsolutePosition.X;
        v72 = math.min(v76.Y - AbsolutePosition.Y + 14 * v56, AbsoluteSize.Y - 54 * v56);
    end;

    local Line = p55.Line;
    local UDim2_fromOffset = UDim2.fromOffset;
    local math_round_ret = math.round(p55.Line.Row.UIListLayout.AbsoluteContentSize.X / v56 + 36);
    Line.Size = UDim2_fromOffset(math.max(160, math_round_ret), 46);
    p55.Line.Position = UDim2.fromOffset(math.round(v74), (math.round(v72)));
end;

function u3.Tick(p77) -- Line: 417
    -- upvalues: u1 (copy), ButtonFX (copy)
    local Current = p77.Current;
    local Handler = p77.Handler;
    local v78 = Handler.IsMyTurn and Handler:IsMyTurn();

    if p77.Leave.Visible then
        p77:PlaceLeave();
    end;

    if Current then
        if Current.Turn and (not v78 and os.clock() - (p77.Shown or 0) > 0.5) then
            p77:Finish();

            return;
        end;

        if Current.Until and os.clock() - (p77.Shown or 0) > 1 then
            local v79 = p77:Until(Current.Until);

            if v79 and not v79.Visible then
                p77:Finish();

                return;
            end;
        end;

        if p77.Tour then
            if Handler.MainUI.UI.Camp.Visible then
                p77.CampSeen = true;
            elseif p77.CampSeen then
                p77:Hide();

                return;
            end;
        end;

        p77:Place();
    end;

    local Selected = Handler.Selected;

    if Selected then
        if Handler.Selected.SelectionType == "Action" then
            Selected = Handler.Selected.Selection;
        else
            Selected = false;
        end;
    end;

    if v78 and (Selected and (p77.TapShown < 2 and (not Current or Current == u1.YourMove))) then
        p77.TapShown = p77.TapShown + 1;
        p77:Show(u1.TapFoe);
    elseif Current == u1.TapFoe and not Selected then
        p77:Hide();
    end;

    local SummonPicker = Handler.SummonPicker;

    if not p77.OverchargeShown and (SummonPicker and (SummonPicker.Open and SummonPicker.Mode == "Overcharge")) then
        local Frame = SummonPicker.Frame;
        local v80;

        if Frame == nil or Frame.Parent == nil then
            v80 = false;
        else
            v80 = ButtonFX.IsShown(Frame) and Frame.AbsoluteSize.X > 0;
        end;

        if v80 then
            p77.OverchargeShown = true;
            p77:Show(u1.Overcharge);

            return;
        end;
    end;

    if Current == u1.Overcharge and (SummonPicker and not SummonPicker.Open) then
        p77:Hide();
    end;
end;

function u3.StartTour(p81, p82) -- Line: 462
    -- upvalues: u2 (copy)
    local v83 = type(p82) == "table" and p82 and p82 or {};
    local v84 = {};

    for _, v in u2 do
        local Needs = v.Needs;
        local v85;

        if Needs == nil or Needs == "Stations" and (type(v83.Stations) == "table" and #v83.Stations > 0) then
            v85 = true;
        elseif Needs == "Stations" then
            v85 = false;
        else
            v85 = v83[Needs] ~= nil;
        end;

        if v85 then
            table.insert(v84, v);
        end;
    end;

    if #v84 == 0 then
        return;
    end;

    p81.Tour = v84;
    p81.TourIndex = 1;
    p81.CampSeen = false;
    p81.Queued = nil;
    p81:ShowStop();
end;

function u3.ShowStop(p86) -- Line: 480
    local v87 = p86.Tour and p86.Tour[p86.TourIndex];

    if not v87 then
        p86:Hide();

        return;
    end;

    local Tour = p86.Tour;
    local TourIndex = p86.TourIndex;
    p86:Show(v87);
    p86.Tour = Tour;
    p86.TourIndex = TourIndex;
    p86:Render();
end;

function u3.NextStop(p88) -- Line: 492
    if not p88.Tour then
        return;
    end;

    if p88.TourIndex < #p88.Tour then
        p88.TourIndex = p88.TourIndex + 1;
        p88:ShowStop();

        return;
    end;

    local Queued = p88.Queued;
    p88.Queued = nil;
    p88.Fx:Play("Done");
    p88:Hide();

    if Queued then
        p88:Show(Queued);
    end;
end;

function u3.Step(p89, p90, p91) -- Line: 508
    -- upvalues: u1 (copy)
    if not p89:Active() or p89.Rewarded then
        return;
    end;

    if p90 == "Camp" then
        p89:StartTour(p91);

        return;
    end;

    if p90 == "Reward" or p90 == "Fight" then
        return;
    end;

    local v92 = u1[p90];

    if not v92 then
        return;
    end;

    if p89.Tour and v92.Hold then
        p89.Queued = v92;

        return;
    end;

    p89:Show(v92);
end;

function u3.Complete(u93, p94) -- Line: 526
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy)
    if u93.Rewarded then
        return;
    end;

    u93.Rewarded = true;
    u93:Hide();
    u93:RefreshLeave();
    local u95 = type(p94) == "table" and (tonumber(p94.Runes) or 0) or 0;
    local Card = u93.Reward.Card;
    local Value = Card.Runes.Value;
    Card.Sub.Text = u95 > 0 and "You know the road now." or "You know the road now. No runes on a replay.";
    Value.Text = "+0";
    u93.Reward.Visible = true;
    local v96 = u93.CardScale or 1;
    Card.HudScale.Scale = v96 * 0.9;
    TweenService:Create(Card.HudScale, TweenInfo_new_ret, {
        Scale = v96
    }):Play();
    u93.Fx:Play("Stamp");
    task.spawn(function() -- Line: 541
        -- upvalues: u95 (copy), u93 (copy), Value (copy), Card (copy)
        task.wait(0.5);
        local v97 = 0;

        while v97 < u95 and u93.Reward.Visible do
            v97 = math.min(u95, v97 + 5);
            Value.Text = "+" .. v97;
            u93:Burst(Card.Runes);
            task.wait(0.05);
        end;

        u93.Fx:Play("AttributePoint");
    end);
end;

function u3.Burst(p98, p99) -- Line: 554
    -- upvalues: TweenService (copy), TweenInfo_new_ret3 (copy)
    local Burst = p99:FindFirstChild("Burst");

    if not Burst then
        return;
    end;

    local u100 = Burst:Clone();
    u100.Name = "Spark";
    u100.Position = UDim2.fromOffset(Burst.Position.X.Offset + math.random(-30, 30), Burst.Position.Y.Offset);
    u100.Visible = true;
    u100.Parent = p99;
    TweenService:Create(u100, TweenInfo_new_ret3, {
        TextTransparency = 1,
        Position = u100.Position - UDim2.fromOffset(0, 34)
    }):Play();
    local v101 = u100:FindFirstChildOfClass("UIStroke");

    if v101 then
        TweenService:Create(v101, TweenInfo_new_ret3, {
            Transparency = 1
        }):Play();
    end;

    task.delay(0.7, function() -- Line: 567
        -- upvalues: u100 (copy)
        u100:Destroy();
    end);
end;

return u3;