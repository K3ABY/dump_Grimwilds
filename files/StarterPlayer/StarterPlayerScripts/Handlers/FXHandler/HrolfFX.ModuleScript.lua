-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Color3_fromRGB_ret = Color3.fromRGB(255, 96, 72);
local Color3_fromRGB_ret2 = Color3.fromRGB(214, 48, 48);

return {
    HrolfMarkOn = function(p1, p2) -- Line: 11, Name: HrolfMarkOn
        -- upvalues: Color3_fromRGB_ret (copy), TweenService (copy), GameSpeed (copy), Color3_fromRGB_ret2 (copy)
        local Head = p2:FindFirstChild("Head");

        if not Head then
            return nil;
        end;

        local BillboardGui = Instance.new("BillboardGui");
        BillboardGui.Name = "HrolfQuarryMark";
        BillboardGui.Size = UDim2.fromScale(2.6, 2.6);
        BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, 2.7, 0);
        BillboardGui.LightInfluence = 0;
        BillboardGui.AlwaysOnTop = false;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
        ImageLabel.Size = UDim2.fromScale(0.2, 0.2);
        ImageLabel.Image = "rbxassetid://91309238879881";
        ImageLabel.ImageColor3 = Color3_fromRGB_ret;
        ImageLabel.ImageTransparency = 1;
        ImageLabel.Parent = BillboardGui;
        BillboardGui.Parent = Head;
        TweenService:Create(ImageLabel, GameSpeed.TweenInfo(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            ImageTransparency = 0.05,
            Size = UDim2.fromScale(1, 1),
            ImageColor3 = Color3_fromRGB_ret2
        }):Play();

        return {
            Clock = 0,
            Gui = BillboardGui,
            Image = ImageLabel
        };
    end,

    HrolfMarkOff = function(p3, p4) -- Line: 34, Name: HrolfMarkOff
        -- upvalues: TweenService (copy)
        if not (p4 and p4.Gui.Parent) then
            return;
        end;

        TweenService:Create(p4.Image, TweenInfo.new(0.25), {
            ImageTransparency = 1,
            Size = UDim2.fromScale(1.4, 1.4)
        }):Play();
        game.Debris:AddItem(p4.Gui, 0.3);
    end,

    HrolfWatch = function(p5) -- Line: 40, Name: HrolfWatch
        -- upvalues: RunService (copy), GameSpeed (copy)
        local u6 = {};
        RunService.Heartbeat:Connect(function(p7) -- Line: 42
            -- upvalues: GameSpeed (ref), u6 (copy)
            local v8 = p7 * GameSpeed.Get();

            for _, v in pairs(u6) do
                if v.Image.Parent then
                    v.Clock = v.Clock + v8;
                    local v9 = math.sin(v.Clock * 4) * 0.08 + 1;
                    v.Image.Size = UDim2.fromScale(v9, v9);
                end;
            end;
        end);

        while true do
            local v10 = {};
            local Players = workspace:FindFirstChild("Players");

            if Players then
                for _, child in ipairs(Players:GetChildren()) do
                    if child:GetAttribute("HrolfQuarry") and not child:GetAttribute("Dead") then
                        v10[child] = true;

                        if not u6[child] then
                            u6[child] = p5:HrolfMarkOn(child);
                        end;
                    end;
                end;
            end;

            for i, v in pairs(u6) do
                if not v10[i] then
                    p5:HrolfMarkOff(v);
                    u6[i] = nil;
                end;
            end;

            task.wait(0.15);
        end;
    end
};