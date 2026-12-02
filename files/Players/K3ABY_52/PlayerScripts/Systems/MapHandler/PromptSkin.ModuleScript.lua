-- Decompiled with Potassium's decompiler.

return {
    Start = function() -- Line: 3, Name: Start
        local Players = game:GetService("Players");
        local ReplicatedStorage = game:GetService("ReplicatedStorage");
        local LocalPlayer = Players.LocalPlayer;
        local u1 = setmetatable({}, {
            __mode = "k"
        });

        local function promptUI() -- Line: 9
            -- upvalues: LocalPlayer (copy)
            local Handlers = LocalPlayer:WaitForChild("PlayerScripts"):FindFirstChild("Handlers");

            if Handlers then
                Handlers = Handlers:FindFirstChild("ClientHandler");
            end;

            if not Handlers then
                return nil;
            end;

            local success, result = pcall(require, Handlers);

            return success and (result and (result.UIHandler and result.UIHandler.Prompt)) or nil;
        end;

        local function textFor(p2) -- Line: 17
            local Attribute = p2:GetAttribute("InteractText");

            if type(Attribute) == "string" and Attribute ~= "" then
                return Attribute;
            end;

            return p2.ActionText == "" and "Interact" or p2.ActionText;
        end;

        local CollectionService = game:GetService("CollectionService");

        local function hook(u3) -- Line: 24
            -- upvalues: u1 (copy), ReplicatedStorage (copy), promptUI (copy)
            if u1[u3] or (not u3:IsA("ProximityPrompt") or u3.Style ~= Enum.ProximityPromptStyle.Default) then
                return;
            end;

            u1[u3] = true;
            u3.Style = Enum.ProximityPromptStyle.Custom;
            local u4 = u3:FindFirstAncestorOfClass("Model");
            u3.PromptShown:Connect(function() -- Line: 29
                -- upvalues: ReplicatedStorage (ref), u4 (copy), promptUI (ref), u3 (copy)
                local InteractionHighlight = ReplicatedStorage:FindFirstChild("InteractionHighlight");

                if InteractionHighlight and u4 then
                    InteractionHighlight.Adornee = u4;
                end;

                local v5 = promptUI();

                if v5 then
                    local v6 = u3;
                    local Attribute = v6:GetAttribute("InteractText");

                    if type(Attribute) ~= "string" or Attribute == "" then
                        Attribute = v6.ActionText == "" and "Interact" or v6.ActionText;
                    end;

                    v5:Show(u3, Attribute);
                end;
            end);
            u3.PromptHidden:Connect(function() -- Line: 39
                -- upvalues: ReplicatedStorage (ref), u4 (copy), promptUI (ref), u3 (copy)
                local InteractionHighlight = ReplicatedStorage:FindFirstChild("InteractionHighlight");

                if InteractionHighlight and InteractionHighlight.Adornee == u4 then
                    InteractionHighlight.Adornee = nil;
                end;

                local v7 = promptUI();

                if v7 then
                    v7:Hide(u3);
                end;
            end);
            u3:GetPropertyChangedSignal("ActionText"):Connect(function() -- Line: 49
                -- upvalues: promptUI (ref), u3 (copy)
                local v8 = promptUI();

                if v8 then
                    local v9 = u3;
                    local Attribute = v9:GetAttribute("InteractText");

                    if type(Attribute) ~= "string" or Attribute == "" then
                        Attribute = v9.ActionText == "" and "Interact" or v9.ActionText;
                    end;

                    v8:SetText(u3, Attribute);
                end;
            end);
        end;

        for _, v in CollectionService:GetTagged("PromptSkin") do
            hook(v);
        end;

        CollectionService:GetInstanceAddedSignal("PromptSkin"):Connect(hook);

        for _, descendant in workspace:GetDescendants() do
            if descendant:IsA("ProximityPrompt") then
                hook(descendant);
            end;
        end;

        workspace.DescendantAdded:Connect(function(p10) -- Line: 67
            -- upvalues: hook (copy)
            if p10:IsA("ProximityPrompt") then
                task.defer(hook, p10);
            end;
        end);
    end
};