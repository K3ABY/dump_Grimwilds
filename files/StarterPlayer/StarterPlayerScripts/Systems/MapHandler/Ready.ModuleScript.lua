-- Decompiled with Potassium's decompiler.

return {
    Start = function() -- Line: 3, Name: Start
        local u1 = {
            Poll = 0.2,
            Limit = 60,
            Folders = { "Parts", "Colliders", "Bounds" }
        };
        local PlayerRequest = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("PlayerRequest");
        local Map = workspace:WaitForChild("Map");
        local u2 = 0;
        local u3 = {};

        local function solids(p4) -- Line: 17
            -- upvalues: u1 (copy)
            local v5 = 0;

            for _, v in u1.Folders do
                local v6 = p4:FindFirstChild(v);

                if v6 then
                    for _, descendant in v6:GetDescendants() do
                        if descendant:IsA("BasePart") and descendant.CanCollide then
                            v5 = v5 + 1;
                        end;
                    end;
                end;
            end;

            return v5;
        end;

        local function prewarm(p7) -- Line: 32
            for _, descendant in p7:GetDescendants() do
                if descendant:IsA("ParticleEmitter") and type(descendant:GetAttribute("Prewarm")) == "number" then
                    descendant:Emit(descendant:GetAttribute("Prewarm"));
                end;
            end;
        end;

        local function watch(u8) -- Line: 40
            -- upvalues: u3 (copy), u2 (ref), u1 (copy), Map (copy), solids (copy), prewarm (copy), PlayerRequest (copy)
            local Attribute = u8:GetAttribute("MapToken");

            if u3[u8] or (type(Attribute) ~= "number" or Attribute <= u2) then
                return;
            end;

            u3[u8] = true;
            task.spawn(function() -- Line: 46
                -- upvalues: u8 (copy), u1 (ref), Map (ref), solids (ref), u3 (ref), prewarm (ref), Attribute (copy), u2 (ref), PlayerRequest (ref)
                local v9 = u8:GetAttribute("SolidCount") or 0;
                local v10 = os.clock() + u1.Limit;

                while u8.Parent == Map and (solids(u8) < v9 and os.clock() < v10) do
                    task.wait(u1.Poll);
                end;

                u3[u8] = nil;

                if u8.Parent == Map then
                    prewarm(u8);
                end;

                if u8.Parent == Map and u2 < Attribute then
                    u2 = Attribute;
                    PlayerRequest:FireServer("MapReady", Attribute);
                end;
            end);
        end;

        Map.ChildAdded:Connect(watch);

        for _, child in Map:GetChildren() do
            watch(child);
        end;
    end
};