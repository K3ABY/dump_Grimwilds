-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local ContextActionService = game:GetService("ContextActionService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");

return {
    Start = function() -- Line: 10, Name: Start
        -- upvalues: Players (copy), ReplicatedStorage (copy), RunService (copy), ContextActionService (copy)
        local LocalPlayer = Players.LocalPlayer;
        local u1 = false;

        local function onDrop(p2, p3) -- Line: 14
            -- upvalues: ReplicatedStorage (ref)
            if p3 == Enum.UserInputState.Begin then
                local Remotes = ReplicatedStorage:FindFirstChild("Remotes");

                if Remotes then
                    Remotes = Remotes:FindFirstChild("PlayerRequest");
                end;

                if Remotes then
                    Remotes:FireServer("DropTorch");
                end;
            end;

            return Enum.ContextActionResult.Sink;
        end;

        local GatherData = require(ReplicatedStorage.Data.GatherData);
        local u4 = nil;

        local function showClock(p5) -- Line: 28
            -- upvalues: ReplicatedStorage (ref), u4 (ref), LocalPlayer (copy), GatherData (copy)
            if p5 then
                p5 = p5:GetAttribute("TimeLeft");
            end;

            local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");

            if type(p5) ~= "number" or (not GameFolder or GameFolder:GetAttribute("GatherActive") ~= true) then
                u4 = nil;

                return;
            end;

            local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui");

            if PlayerGui then
                PlayerGui = PlayerGui:FindFirstChild("MainUI");
            end;

            local v6 = PlayerGui and PlayerGui:FindFirstChild("UI") and PlayerGui.UI:FindFirstChild("Gather");
            local v7 = v6 and v6:FindFirstChild("Stage") and v6.Stage:FindFirstChild("Tablet");
            local v8 = v7 and v7:FindFirstChild("StageName") and v7.StageName:FindFirstChild("Label");

            if not v8 then
                return;
            end;

            local Stages = GatherData.For(GameFolder:GetAttribute("GatherKind")).Stages;
            local v9 = Stages[GameFolder:GetAttribute("GatherStage") or 1] or Stages[1];
            local math_ceil_ret = math.ceil(p5);
            local string_format_ret = string.format("%s  ·  %d:%02d", v9.Name, math_ceil_ret // 60, math_ceil_ret % 60);

            if v8.Text ~= string_format_ret or u4 ~= string_format_ret then
                u4 = string_format_ret;
                v8.Text = string_format_ret;
            end;
        end;

        local function gateWall(p10) -- Line: 51
            -- upvalues: LocalPlayer (copy)
            if p10 then
                p10 = p10:FindFirstChild("SecretWall");
            end;

            if p10 then
                p10 = p10:FindFirstChild("WallPrompt");
            end;

            if not p10 then
                return;
            end;

            local v11 = p10:GetAttribute("Allowed") or "";
            local v12 = table.find(string.split(v11, ","), (tostring(LocalPlayer.UserId))) ~= nil and p10:GetAttribute("Broken") ~= true;

            if p10.Enabled ~= v12 then
                p10.Enabled = v12;
            end;
        end;

        RunService.Heartbeat:Connect(function() -- Line: 65
            -- upvalues: gateWall (copy), showClock (copy), LocalPlayer (copy), u1 (ref), ContextActionService (ref), onDrop (copy)
            local Interactables = workspace:FindFirstChild("Interactables");
            gateWall(Interactables);

            if Interactables then
                Interactables = Interactables:FindFirstChild("Torch");
            end;

            showClock(Interactables);
            local v13;

            if Interactables == nil then
                v13 = false;
            else
                v13 = Interactables:GetAttribute("HolderId") == LocalPlayer.UserId;
            end;

            if not v13 or u1 then
                if not v13 and u1 then
                    u1 = false;
                    ContextActionService:UnbindAction("DropTorch");
                end;

                return;
            end;

            u1 = true;
            ContextActionService:BindActionAtPriority("DropTorch", onDrop, true, Enum.ContextActionPriority.High.Value + 10, Enum.KeyCode.G, Enum.KeyCode.ButtonX);
            ContextActionService:SetTitle("DropTorch", "Drop");
            ContextActionService:SetPosition("DropTorch", UDim2.new(1, -170, 1, -210));
        end);
    end
};