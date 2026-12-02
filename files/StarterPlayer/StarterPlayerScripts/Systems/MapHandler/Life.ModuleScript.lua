-- Decompiled with Potassium's decompiler.

return {
    Start = function() -- Line: 3, Name: Start
        local RunService = game:GetService("RunService");
        local SoundService = game:GetService("SoundService");
        local TweenService = game:GetService("TweenService");
        local u1 = {
            Step = 0.03333333333333333,
            BurpGap = NumberRange.new(4, 9),
            SoundGap = NumberRange.new(3, 6),
            FlashInfo = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            FadeInfo = TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        };
        local Map = workspace:WaitForChild("Map");
        local Random_new_ret = Random.new();
        local u2 = nil;
        local u3 = 0;
        local u4 = 0;
        local u5 = 0;

        local function flickerBase(p6) -- Line: 23
            local Attribute = p6:GetAttribute("LifeBase");

            if not Attribute then
                Attribute = p6.Brightness;
                p6:SetAttribute("LifeBase", Attribute);
            end;

            return Attribute;
        end;

        local function phaseOf(p7) -- Line: 32
            return (p7.X * 0.37 + p7.Z * 0.61) % 6.283185307179586;
        end;

        local function addBob(p8, p9) -- Line: 36
            local v10 = {};

            if p9:IsA("BasePart") then
                table.insert(v10, p9);
            else
                for _, descendant in p9:GetDescendants() do
                    if descendant:IsA("BasePart") then
                        table.insert(v10, descendant);
                    end;
                end;
            end;

            if #v10 == 0 then
                return;
            end;

            local v11 = p9:GetAttribute("LifeHome") or (p9:IsA("Model") and p9:GetPivot() or p9.CFrame);
            p9:SetAttribute("LifeHome", v11);
            local v12 = {
                Parts = v10,
                Base = {},
                Pivot = v11,
                Floats = p9:GetAttribute("LifeFloat") ~= false,
                Amp = p9:GetAttribute("LifeBob")
            };
            local v13 = p9:GetAttribute("LifeSway") or 1;
            v12.Sway = math.rad(v13);
            v12.Speed = p9:GetAttribute("LifeSpeed") or 0.8;
            local Position = v11.Position;
            v12.Phase = (Position.X * 0.37 + Position.Z * 0.61) % 6.283185307179586;

            for i, v in v10 do
                local v14 = v == p9 and v11 and v11 or v:GetAttribute("LifeHome");

                if not v14 then
                    v14 = v.CFrame;
                    v:SetAttribute("LifeHome", v14);
                end;

                v12.Base[i] = v11:ToObjectSpace(v14);
            end;

            table.insert(p8, v12);
        end;

        local function scan(p15) -- Line: 73
            -- upvalues: addBob (copy), Random_new_ret (copy), u1 (copy)
            local v16 = {
                Map = p15,
                Bobs = {},
                Pulses = {},
                Burps = {},
                Flickers = {}
            };

            for _, descendant in p15:GetDescendants() do
                if descendant:GetAttribute("LifeBob") then
                    addBob(v16.Bobs, descendant);
                end;

                if descendant:GetAttribute("LifePulse") and (descendant:IsA("Light") or descendant:IsA("Beam")) then
                    local Pulses = v16.Pulses;
                    local v17 = {
                        Item = descendant,
                        Base = descendant.Brightness,
                        Amp = descendant:GetAttribute("LifePulse"),
                        Speed = descendant:GetAttribute("LifeSpeed") or 0.6,
                        Phase = Random_new_ret:NextNumber(0, 6.283185307179586)
                    };
                    table.insert(Pulses, v17);
                end;

                if descendant:GetAttribute("LifeFlicker") and descendant:IsA("Light") then
                    local Flickers = v16.Flickers;
                    local v18 = {};
                    local Attribute = descendant:GetAttribute("LifeBase");

                    if not Attribute then
                        Attribute = descendant.Brightness;
                        descendant:SetAttribute("LifeBase", Attribute);
                    end;

                    v18.Base = Attribute;
                    v18.Amp = descendant:GetAttribute("LifeFlicker");
                    v18.Seed = Random_new_ret:NextNumber(0, 100);
                    Flickers[descendant] = v18;
                end;

                if descendant:GetAttribute("LifeBurp") and descendant:IsA("BasePart") then
                    local Burps = v16.Burps;
                    local v19 = {
                        Holder = descendant,
                        Next = Random_new_ret:NextNumber(0.5, u1.BurpGap.Max * 2)
                    };
                    table.insert(Burps, v19);
                end;
            end;

            return v16;
        end;

        local function burp(p20) -- Line: 98
            -- upvalues: Random_new_ret (copy), TweenService (copy), u1 (copy), u3 (ref), u5 (ref), SoundService (copy)
            local Holder = p20.Holder;
            local At = Holder:FindFirstChild("At");

            if not At then
                return;
            end;

            local Size = Holder.Size;
            local v21 = Random_new_ret:NextNumber(-0.5, 0.5) * Size.X;
            local v22 = Size.Y / 2;
            local v23 = Random_new_ret:NextNumber(-0.5, 0.5) * Size.Z;
            At.Position = Vector3.new(v21, v22, v23);

            for _, child in At:GetChildren() do
                if child:IsA("ParticleEmitter") then
                    local v24 = child:GetAttribute("Burst") or 1;
                    child:Emit(Random_new_ret:NextInteger(math.max(1, v24 - 2), v24));
                end;
            end;

            local u25 = At:FindFirstChildOfClass("PointLight");

            if u25 then
                local v26 = u25:GetAttribute("Peak") or 1;
                local v27 = TweenService:Create(u25, u1.FlashInfo, {
                    Brightness = v26
                });
                v27.Completed:Once(function() -- Line: 116
                    -- upvalues: TweenService (ref), u25 (copy), u1 (ref)
                    TweenService:Create(u25, u1.FadeInfo, {
                        Brightness = 0
                    }):Play();
                end);
                v27:Play();
            end;

            local Sounds = Holder:FindFirstChild("Sounds");

            if Sounds and (#Sounds:GetChildren() > 0 and u5 <= u3) then
                u5 = u3 + Random_new_ret:NextNumber(u1.SoundGap.Min, u1.SoundGap.Max);
                local Children = Sounds:GetChildren();
                local u28 = Children[Random_new_ret:NextInteger(1, #Children)]:Clone();
                u28.SoundGroup = SoundService:FindFirstChild("Effects");
                u28.PlaybackSpeed = u28.PlaybackSpeed * Random_new_ret:NextNumber(0.9, 1.1);
                u28.Parent = At;
                u28.Ended:Once(function() -- Line: 129
                    -- upvalues: u28 (copy)
                    u28:Destroy();
                end);
                u28:Play();
            end;
        end;

        local function update(p29) -- Line: 136
            -- upvalues: u2 (ref), Map (copy), u3 (ref), Random_new_ret (copy), u1 (copy), burp (copy)
            local v30 = u2;

            if not v30 or v30.Map.Parent ~= Map then
                return;
            end;

            local v31 = v30.Map:GetAttribute("WaterLift") or 0;
            local v32 = {};
            local v33 = {};

            for _, v in v30.Bobs do
                local v34 = u3 * v.Speed + v.Phase;
                local v35 = CFrame.new(0, v.Amp * math.sin(v34), 0) * CFrame.Angles(0, v.Sway * math.sin(v34 * 0.63 + 1.3), 0);
                local v36 = v.Pivot * v35;

                if v.Floats and v31 ~= 0 then
                    v36 = v36 + Vector3.new(0, v31, 0);
                end;

                local v37 = v;

                for i, v2 in v.Parts do
                    table.insert(v32, v2);
                    table.insert(v33, v36 * v37.Base[i]);
                end;
            end;

            if #v32 > 0 then
                workspace:BulkMoveTo(v32, v33, Enum.BulkMoveMode.FireCFrameChanged);
            end;

            for _, v in v30.Pulses do
                local v38 = math.sin(u3 * v.Speed + v.Phase) * 0.7 + math.sin(u3 * v.Speed * 2.3 + v.Phase * 1.7) * 0.3;
                v.Item.Brightness = v.Base * (1 + v.Amp * v38);
            end;

            for i, v in v30.Flickers do
                if i.Parent then
                    local v39 = math.noise(u3 * 5.3, v.Seed) * 1.4 + math.noise(u3 * 13.7, v.Seed + 7.1) * 0.6;
                    i.Brightness = v.Base * (1 + v.Amp * v39);
                else
                    v30.Flickers[i] = nil;
                end;
            end;

            for _, v in v30.Burps do
                v.Next = v.Next - p29;

                if v.Next <= 0 then
                    v.Next = Random_new_ret:NextNumber(u1.BurpGap.Min, u1.BurpGap.Max) * (v.Holder:GetAttribute("LifeBurp") or 1);
                    task.spawn(burp, v);
                end;
            end;
        end;

        local function refresh() -- Line: 179
            -- upvalues: Map (copy), u2 (ref), Random_new_ret (copy), scan (copy)
            local u40 = nil;

            for _, child in Map:GetChildren() do
                if child:IsA("Model") and child.Name ~= "CameraPart" then
                    u40 = child;
                end;
            end;

            if u40 and (not u2 or u2.Map ~= u40) then
                u2 = {
                    Map = u40,
                    Bobs = {},
                    Pulses = {},
                    Burps = {},
                    Flickers = {}
                };
                u40.DescendantAdded:Connect(function(p41) -- Line: 188
                    -- upvalues: u2 (ref), u40 (ref), Random_new_ret (ref)
                    if u2 and (u2.Map == u40 and (p41:IsA("Light") and (p41:GetAttribute("LifeFlicker") and not u2.Flickers[p41]))) then
                        local Flickers = u2.Flickers;
                        local v42 = {};
                        local Attribute = p41:GetAttribute("LifeBase");

                        if not Attribute then
                            Attribute = p41.Brightness;
                            p41:SetAttribute("LifeBase", Attribute);
                        end;

                        v42.Base = Attribute;
                        v42.Amp = p41:GetAttribute("LifeFlicker");
                        v42.Seed = Random_new_ret:NextNumber(0, 100);
                        Flickers[p41] = v42;
                    end;
                end);

                for _, v in { 1, 4 } do
                    task.wait(v);

                    if u40.Parent == Map and (u2 and u2.Map == u40) then
                        u2 = scan(u40);
                    end;
                end;
            elseif not u40 then
                u2 = nil;
            end;
        end;

        Map.ChildAdded:Connect(function() -- Line: 204
            -- upvalues: refresh (copy)
            task.defer(refresh);
        end);
        Map.ChildRemoved:Connect(function() -- Line: 207
            -- upvalues: refresh (copy)
            task.defer(refresh);
        end);
        task.spawn(refresh);
        RunService.Heartbeat:Connect(function(p43) -- Line: 212
            -- upvalues: u3 (ref), u4 (ref), u1 (copy), update (copy)
            u3 = u3 + p43;
            u4 = u4 + p43;

            if u4 < u1.Step then
                return;
            end;

            local v44 = u4;
            u4 = 0;
            update(v44);
        end);
    end
};