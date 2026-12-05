local b5ec5fdc50 = game:GetService("Players");
local b96b2ecd = game:GetService("RunService");
local d0bfe805 = game:GetService("UserInputService");
local f854e722 = game:GetService("StarterGui");
local e0fabd6db = b5ec5fdc50.LocalPlayer;
if not e0fabd6db then
    local a9492c29bd = os.clock();
    while not e0fabd6db and os.clock() - a9492c29bd < 12 do
        task.wait(0.2);
        e0fabd6db = b5ec5fdc50.LocalPlayer
    end;
    if not e0fabd6db then
        e0fabd6db = b5ec5fdc50:GetPlayers()[1]
    end
end;
if not e0fabd6db then
    return
end;
local ce408912f5 = {SCRIPT_NAME = "xjhub_wt"};
local fb15c7ba4 = {};
pcall(function()
    if type(getgenv) == "function" then
        local b33c8171 = getgenv();
        if type(b33c8171) == "table" and type(b33c8171.XJHUB_BRAND) == "table" then
            fb15c7ba4 = b33c8171.XJHUB_BRAND
        end
    end
end);
if type(fb15c7ba4) ~= "table" or next(fb15c7ba4) == nil then
    fb15c7ba4 =(type(_G.XJHUB_BRAND) == "table") and _G.XJHUB_BRAND or {}
end;
local a22e1a0a6 = "XJHUB 通缉";
local db902462 = "秋明";
local a6b5c = "";
local c36a78d8 = {"https://xiaodaili.top/nfapi/lib/windui.lua",
    "https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua",
    "https://cdn.jsdelivr.net/gh/Footagesus/WindUI@main/dist/main.lua",
    "https://gh-proxy.com/https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua",
    "https://testingcf.jsdelivr.net/gh/Footagesus/WindUI@main/dist/main.lua",
    "https://fastly.jsdelivr.net/gh/Footagesus/WindUI@main/dist/main.lua"};
local f1576c625 = c36a78d8[1];
local bd604 = {"https://xiaodaili.top/pycard/assets/bg1.jpg", "https://xiaodaili.top/pycard/assets/bg2.jpg",
    "https://xiaodaili.top/pycard/assets/bg3.jpg", "https://xiaodaili.top/pycard/assets/bg4.jpg"};
local function e1260f(e74045ba, a93878) pcall(function() f854e722:SetCore("SendNotification", {Title = a22e1a0a6, Text = tostring(e74045ba), Duration = a93878 or 4}
    )
    end)
end;
local fa06f1c = {slow = false, fps = 60, frames = 0, t0 = os.clock(), lowAt = 0, highAt = 0};
getgenv().__XJHUBPerf = fa06f1c;
getgenv().__XJHUBSlow = false;
b96b2ecd.Heartbeat:Connect(function() fa06f1c.frames = fa06f1c.frames + 1;
    local ca0f5 = os.clock();
    local e53e7d6ba = ca0f5 - fa06f1c.t0;
    if e53e7d6ba >= 1 then
        fa06f1c.fps = math.floor(fa06f1c.frames / e53e7d6ba);
        fa06f1c.frames = 0;
        fa06f1c.t0 = ca0f5;
        if fa06f1c.fps < 26 then
            fa06f1c.lowAt = fa06f1c.lowAt + 1;
            if fa06f1c.lowAt >= 3 and not fa06f1c.slow then
                fa06f1c.slow = true;
                getgenv().__XJHUBSlow = true;
                pcall(function() e1260f("XJHUB：检测到卡顿，已自动降频保护", 6)
                end)
            end
        else
            fa06f1c.lowAt = 0
        end;
        if fa06f1c.fps > 42 then
            fa06f1c.highAt = fa06f1c.highAt + 1;
            if fa06f1c.highAt >= 5 and fa06f1c.slow then
                fa06f1c.slow = false;
                getgenv().__XJHUBSlow = false;
                fa06f1c.highAt = 0;
                pcall(function() e1260f("XJHUB：帧率恢复，已解除降频", 4)
                end)
            end
        else
            fa06f1c.highAt = 0
        end
    end
end);
local e612101b6 = game:GetService("CoreGui");
local function bd93b2(b8f421fe)
    local af6d5b, e2c84, c2f9cb3642 = b8f421fe:ToHSV();
    if c2f9cb3642 < 0.18 and e2c84 < 0.6 then
        af6d5b, e2c84, c2f9cb3642 = 215 / 360, math.min(0.5, e2c84 + 0.24), math.max(0.02, c2f9cb3642 * 0.92)
    elseif e2c84 < 0.15 then
        af6d5b, e2c84 = 215 / 360, 0.09
    elseif(af6d5b >= 346 / 360 or af6d5b <= 4 / 360) and e2c84 > 0.35 and c2f9cb3642 >= 0.78 then
        af6d5b, e2c84 = 187 / 360, math.min(0.55, e2c84)
    elseif af6d5b >= 300 / 360 and af6d5b <= 345 / 360 then
        af6d5b, e2c84 = 187 / 360, math.min(0.85, e2c84)
    elseif af6d5b >= 265 / 360 and af6d5b < 300 / 360 then
        af6d5b, e2c84 = 212 / 360, math.min(0.82, e2c84)
    elseif af6d5b >= 240 / 360 and af6d5b < 265 / 360 then
        af6d5b, e2c84 = 212 / 360, math.min(0.8, e2c84)
    elseif af6d5b >= 90 / 360 and af6d5b < 175 / 360 then
        af6d5b, e2c84 = 158 / 360, math.min(0.82, e2c84)
    elseif af6d5b >= 25 / 360 and af6d5b < 90 / 360 then
        af6d5b, e2c84 = 38 / 360, math.min(1, e2c84 * 0.95)
    end;
    return Color3.fromHSV(af6d5b, e2c84, c2f9cb3642)
end;
local function a0f1786069(ee271)
    if typeof(ee271) ~= "Instance" then
        return
    end;
    if ee271:IsA("GuiObject") then
        pcall(function() ee271.BackgroundColor3 = bd93b2(ee271.BackgroundColor3)
        end)
    end;
    if ee271:IsA("TextLabel") or ee271:IsA("TextButton") or ee271:IsA("TextBox") then
        pcall(function() ee271.TextColor3 = bd93b2(ee271.TextColor3);
            ee271.TextStrokeColor3 = bd93b2(ee271.TextStrokeColor3)
        end)
    end;
    if ee271:IsA("TextBox") then
        pcall(function() ee271.PlaceholderColor3 = bd93b2(ee271.PlaceholderColor3)
        end)
    end;
    if ee271:IsA("ImageLabel") or ee271:IsA("ImageButton") then
        pcall(function() ee271.ImageColor3 = bd93b2(ee271.ImageColor3)
        end)
    end;
    if ee271:IsA("UIStroke") then
        pcall(function() ee271.Color = bd93b2(ee271.Color)
        end)
    end;
    if ee271:IsA("UIGradient") then
        pcall(function()
            local f310db3 = {};
            for a9cc58e, fd1b7c719 in ipairs(ee271.Color.Keypoints) do
                table.insert(f310db3, ColorSequenceKeypoint.new(fd1b7c719.Time, bd93b2(fd1b7c719.Value)))
            end;
            ee271.Color = ColorSequence.new(f310db3)
        end)
    end
end;
local function cbcd4(b516b7c)
    if typeof(b516b7c) ~= "Instance" then
        return
    end;
    for eb6663, ecbf9ccdb6 in ipairs(b516b7c:GetDescendants()) do
        a0f1786069(ecbf9ccdb6)
    end;
    b516b7c.DescendantAdded:Connect(function(e307ce0b) task.defer(function() a0f1786069(e307ce0b)
        end)
    end)
end;
local function e659c65e0(d187bec0)
    local c10908e1d4 = {};
    local ea9ddf5ad, aa93d3f4f = pcall(function()
        return d187bec0:GetChildren()
    end);
    if ea9ddf5ad then
        for f6bb74125e, c364a02 in ipairs(aa93d3f4f) do
            c10908e1d4[c364a02] = true
        end
    end;
    return c10908e1d4
end;
local function b700b(a7e2d8, b2619)
    local cb49649370 = {};
    local ea970f1, f287160914 = pcall(function()
        return a7e2d8:GetChildren()
    end);
    if ea970f1 then
        for f84b6957cb, da489d in ipairs(f287160914) do
            if not b2619[da489d] and(da489d:IsA("LayerCollector") or da489d:IsA("GuiBase2d") or da489d:IsA("Folder")) then
                table.insert(cb49649370, da489d)
            end
        end
    end;
    return cb49649370
end;
function InstallGameKit(f3a7a, c682d7) pcall(function()
        if not f3a7a or type(f3a7a.Tab) ~= "function" then
            return
        end;
        local b3b61bf = tostring((ce408912f5 and ce408912f5.SCRIPT_NAME) or "xjhub_wt");
        local fbc10b8ef2 = b5ec5fdc50.LocalPlayer;
        local f957b = workspace.CurrentCamera;
        local a79c725 = nil;
        pcall(function() a79c725 = game:GetService("VirtualInputManager")
        end);
        local ba933 = {xjhub_wt = {"XJHUB 通缉", "star", {{"spd",
            "移动速度"}, {"jmp", "跳跃高度"}, {"god", "无敌锁血"}, {"heal", "残血回满"}, {"sit", "导航到奥菲的价值兑换", {p = {- 2907.688, 37.1, 1444.748}}}, {"sit", "导航到绿洲银行", {p = {- 431.537,
            39.611, - 1400.083}}}, {"sit", "导航到绿洲城警察", {p = {2578.024, 119.169, - 718.58}}}, {"sit", "导航到金库", {p = {- 400.492, 163.152, - 1242.726}}}, {"sit",
            "导航到犯罪基地", {p = {- 5981.506, 37.268, 1245.22}}}, {"sit", "导航到烈焰要塞", {p = {- 1494.585, 41.165, 3364.561}}}, {"prm", "自动拾取金条宝石", {"gold", "bar", "ingot",
            "sapphire", "gift", "present"}}, {"prm2", "自动捡现金袋", {"cash", "bag", "money"}}, {"clk", "自动点按物件"}, {"btn", "自动收银/ATM", {"atm", "register", "cash", "bank",
            "collect"}}, {"bank", "自动抢银行（走到钱堆按E）"}, {"reg", "自动收银机（找收银台按E）"}, {"btn2", "自动存钱", {"atm", "deposit", "bank"}}, {"btn3", "自动买武器", {"gun", "weapon",
            "ammo", "buy"}}, {"btn4", "自动买载具", {"car", "vehicle", "buy"}}, {"btn5", "自动领警察工资", {"salary", "paycheck", "claim"}}, {"btn6", "自动领任务奖励", {"reward",
            "mission", "claim"}}, {"itm", "钱袋描边", {"cash", "bag", "money"}}, {"itm2", "载具描边", {"car", "vehicle", "bike"}}, {"itm3", "商店描边", {"shop", "store",
            "jewelry", "mall"}}, {"mon", "警察/罪犯描边"}, {"vis", "玩家描边"}, {"aim", "视角对准最近敌人"}, {"rad", "雷达"}, {"tpo", "传到最近商店", {"shop", "store", "mall"}}, {"tpo2",
            "传到最近载具", {"car", "vehicle"}}, {"tpo3", "传到珠宝店", {"jewelry", "diamond"}}, {"dmg", "武器伤害拉满"}, {"atk", "自动开火"}, {"noc", "穿墙"}, {"night", "夜视"}, {"pull",
            "把最近载具拉过来"}, {"slow", "锁住速度"}, {"anti", "防摔保护"}, {"invis", "隐身"}, {"infjump", "自动跳（防卡）"}, {"hop", "跳到人少的服务器"}, {"save", "记点/回点"}, {"re", "重进本服"}, {"upd",
            "查看更新内容"}, {"nm", "玩家名字"}, {"fly", "飞行"}, {"tpp", "传送到随机玩家"}, {"fps", "帧率显示"}, {"alert", "危险靠近提醒"}, {"nomad", "自动漫游防挂机"}, {"afk", "反挂机微动（3~6分钟）"}, {
            "hitter", "自动反击（被打自动还手）"}, {"hitinfo", "受击提示"}, {"env", "环境信息（注入器/账号/服务器）"}, {"cosHat", "装饰·发光帽子"}, {"cosTrail", "装饰·拖尾"}, {"cosGlow", "装饰·角色光"}, {
            "cosRing", "装饰·脚下光圈"}}}};
        local d85c2 = ba933.xjhub_wt;
        local bedece90 = d85c2[3];
        local a75763ada = f3a7a:Tab({Title = d85c2[1], Icon = d85c2[2], Locked = false});
        local ec685d7 = {a75763ada};
        pcall(function() a75763ada:Paragraph({Title = "通缉提示", Desc = "固定点已改成自动寻路走过去，路上卡住就点一下跳跃", Image = "triangle-exclamation", ImageSize = 26}
            )
        end);
        local bfbe906 = math.ceil(# d85c2[3] / 60);
        for cf653bc = 2, bfbe906 do
            pcall(function() ec685d7[cf653bc] = f3a7a:Tab({Title = d85c2[1] .. " · " .. tostring(cf653bc), Icon =(cf653bc == bfbe906) and "cog" or "star",
                Locked = false})
            end)
        end;
        local function a70ab74(b419adbf)
            local d85b84 = math.floor((b419adbf - 1) / 60) + 1;
            return ec685d7[d85b84] or ec685d7[# ec685d7] or a75763ada
        end;
        local d346b398 = {};
        local fb230 = true;
        local e260dcb8 = 3;
        local d6c414e3a7 = 0;
        local eeae394d90 = true;
        local e854332f9 = true;
        local f796b0f02 = {};
        local bca8bddd = 0;
        local e87c7de1 = true;
        local b65b4 = 140;
        local e1c33d = {t = 0, list = {}};
        local aa16f23e72 = {t = 0, list = {}};
        local b23e99b02e = "";
        local b98f1c3 = 0;
        local f1836f13f = 0;
        local df5293 = 0;
        local a6fe9158bf = false;
        local cfbc1b = {};
        local f6a7a7ae9 = false;
        local eef8c = nil;
        local cf39c01c = nil;
        local a40e14 = true;
        local fc05af = 420;
        local c6f3ae2a = true;
        local function fbeb774fa(ba7d5426, a97d2)
            for a209213 = 1, ba7d5426 do
                local e071c492c = pcall(a97d2);
                if e071c492c then
                    return true
                end;
                task.wait(0.25)
            end;
            return false
        end;
        local d8b19 = true;
        local fa9a73 = 0;
        local function ab176b1(b8cb70ca) task.wait(b8cb70ca +(fb230 and math.random() * 0.22 or 0))
        end;
        local function bafbd6db()
            if e260dcb8 > 0 and(os.clock() - d6c414e3a7) < e260dcb8 then
                return false
            end;
            d6c414e3a7 = os.clock();
            return true
        end;
        local function a139b()
            return "XJHUB/resume_" .. tostring(game.PlaceId) .. ".txt"
        end;
        local function d21a1fa86() pcall(function()
                if not e854332f9 then
                    return
                end;
                if not isfolder("XJHUB") then
                    makefolder("XJHUB")
                end;
                local cc5668987 = {};
                for d738b465f, e1e9a16 in pairs(d346b398) do
                    if type(d738b465f) == "number" then
                        if e1e9a16 == true or e1e9a16 == false then
                            cc5668987[# cc5668987 + 1] = "#" .. tostring(d738b465f) .. "|" ..(e1e9a16 and "1" or "0")
                        end
                    elseif d738b465f ~= "spdVal" and d738b465f ~= "followKws" then
                        if e1e9a16 == true or e1e9a16 == false then
                            cc5668987[# cc5668987 + 1] = tostring(d738b465f) .. "|" ..(e1e9a16 and "1" or "0")
                        end
                    end
                end;
                writefile(a139b(), table.concat(cc5668987, "\n"))
            end)
        end;
        local function c92f2e() pcall(function()
                if not isfile(a139b()) then
                    return
                end;
                local b57f0645fc = readfile(a139b());
                for a4a90 in string.gmatch(b57f0645fc, "[^\n]+") do
                    local e206367, bd061 = string.match(a4a90, "^([^|]+)|(.+)$");
                    if e206367 and bd061 then
                        f796b0f02[e206367] =(bd061 == "1")
                    end
                end
            end)
        end;
        pcall(c92f2e);
        local function cd50a04e79() pcall(function()
                local e71c69038 = workspace.CurrentCamera;
                if e71c69038 then
                    e71c69038.CFrame = e71c69038.CFrame * CFrame.Angles(0, math.rad(math.random(- 14, 14)), 0)
                end
            end);
            pcall(function()
                local bc2ed = charParts();
                if bc2ed then
                    bc2ed:Move(Vector3.new(math.random(- 1, 1), 0, math.random(- 1, 1)), false);
                    task.wait(0.26);
                    bc2ed:Move(Vector3.zero, false)
                end
            end)
        end;
        local function aea20d3166() pcall(function()
                local e54fc = game:GetService("Players").LocalPlayer;
                local ab1f9fb74 = e54fc.Character;
                if not ab1f9fb74 then
                    return
                end;
                for b7361b2, fa3affc in ipairs(ab1f9fb74:GetDescendants()) do
                    if fa3affc:IsA("BillboardGui") or fa3affc:IsA("TextLabel") and fa3affc.Parent and fa3affc.Parent:IsA("BillboardGui") then
                        pcall(function() fa3affc.Enabled = false
                        end)
                    end
                end
            end)
        end;
        local b128239a0 = nil;
        local dc6b20a26c = nil;
        local c802302d49 = nil;
        local d18e577000 = nil;
        local e72f4 = nil;
        local c7b7c20bc = nil;
        local f79d6b7c6f = 0;
        local c419eee2b5 = 0;
        local c5e21 = 0;
        local a5ba677bbc = nil;
        local e675ec16c = 0;
        local f7cebd2 = nil;
        local abac7e3e = nil;
        local bb959047 = false;
        local b4d8763aa = false;
        local e407d455d = nil;
        local e5023b8 = nil;
        local function d5185cd()
            local c52921070 = fbc10b8ef2.Character;
            if not c52921070 then
                return nil
            end;
            local fac97a = c52921070:FindFirstChildOfClass("Humanoid");
            local fec13d4 = c52921070:FindFirstChild("HumanoidRootPart");
            if fac97a and fec13d4 then
                return fac97a, fec13d4
            end;
            return nil
        end;
        local cb3fc = setmetatable({}, {__mode = "k"});
        local dcb962d9b = {};
        local abadc7fa03 = 0;
        local function e58e1(db5db8d077, fb8ae74)
            if not fb8ae74 or # fb8ae74 == 0 then
                return true
            end;
            local cc4989223b = dcb962d9b[db5db8d077];
            if not cc4989223b then
                cc4989223b = string.lower(tostring(db5db8d077));
                if abadc7fa03 > 900 then
                    dcb962d9b = {};
                    abadc7fa03 = 0
                end;
                dcb962d9b[db5db8d077] = cc4989223b;
                abadc7fa03 = abadc7fa03 + 1
            end;
            local f7526247 = cb3fc[fb8ae74];
            if not f7526247 then
                f7526247 = {};
                for fd58a57c6 = 1, # fb8ae74 do
                    f7526247[fd58a57c6] = string.lower(fb8ae74[fd58a57c6])
                end;
                cb3fc[fb8ae74] = f7526247
            end;
            for f4374d = 1, # f7526247 do
                if string.find(cc4989223b, f7526247[f4374d], 1, true) then
                    return true
                end
            end;
            return false
        end;
        local function cfbbbd6ed(f65c634c34)
            return "XJHUBK_" .. tostring(f65c634c34)
        end;
        local fcda1d = {};
        local function f55b87f5(c5b67e27a7)
            if fcda1d[c5b67e27a7] then
                pcall(function() fcda1d[c5b67e27a7]:Destroy()
                end);
                fcda1d[c5b67e27a7] = nil
            end
        end;
        local function d96cd5f78() pcall(function()
                local dc30eff = fbc10b8ef2.Character;
                local ac00eb5c51 = dc30eff and dc30eff:FindFirstChild("HumanoidRootPart");
                local b88118 = dc30eff and dc30eff:FindFirstChild("Head");
                if not dc30eff or not ac00eb5c51 then
                    return
                end;
                if d346b398.cosHat and b88118 then
                    if fcda1d.hat and fcda1d.hat.Parent ~= dc30eff then
                        f55b87f5("hat")
                    end;
                    if not fcda1d.hat then
                        local d66ce54d6 = Instance.new("Part");
                        d66ce54d6.Name = "XJHUBHat";
                        d66ce54d6.Size = Vector3.new(2.2, 0.4, 2.2);
                        d66ce54d6.Color = Color3.fromHSV(math.random(), 0.7, 1);
                        d66ce54d6.Material = Enum.Material.Neon;
                        d66ce54d6.CanCollide = false;
                        d66ce54d6.Massless = true;
                        d66ce54d6.TopSurface = Enum.SurfaceType.Smooth;
                        d66ce54d6.BottomSurface = Enum.SurfaceType.Smooth;
                        d66ce54d6.Parent = dc30eff;
                        d66ce54d6.CFrame = b88118.CFrame * CFrame.new(0, 1.1, 0);
                        local e5940d = Instance.new("WeldConstraint");
                        e5940d.Part0 = d66ce54d6;
                        e5940d.Part1 = b88118;
                        e5940d.Parent = d66ce54d6;
                        fcda1d.hat = d66ce54d6
                    end
                else
                    f55b87f5("hat")
                end;
                if d346b398.cosRing then
                    if fcda1d.ring and fcda1d.ring.Parent ~= dc30eff then
                        f55b87f5("ring")
                    end;
                    if not fcda1d.ring then
                        local da781bb9 = Instance.new("Part");
                        da781bb9.Name = "XJHUBRing";
                        da781bb9.Shape = Enum.PartType.Cylinder;
                        da781bb9.Size = Vector3.new(0.12, 7, 7);
                        da781bb9.Color = Color3.fromRGB(120, 210, 255);
                        da781bb9.Material = Enum.Material.Neon;
                        da781bb9.Transparency = 0.35;
                        da781bb9.CanCollide = false;
                        da781bb9.Massless = true;
                        da781bb9.Parent = dc30eff;
                        da781bb9.CFrame = ac00eb5c51.CFrame * CFrame.new(0, - 3, 0) * CFrame.Angles(0, 0, math.rad(90));
                        local a089fc0 = Instance.new("WeldConstraint");
                        a089fc0.Part0 = da781bb9;
                        a089fc0.Part1 = ac00eb5c51;
                        a089fc0.Parent = da781bb9;
                        fcda1d.ring = da781bb9
                    end
                else
                    f55b87f5("ring")
                end;
                if d346b398.cosGlow then
                    if fcda1d.glow and fcda1d.glow.Parent ~= ac00eb5c51 then
                        f55b87f5("glow")
                    end;
                    if not fcda1d.glow then
                        local a4dffec24b = Instance.new("PointLight");
                        a4dffec24b.Name = "XJHUBGlow";
                        a4dffec24b.Color = Color3.fromRGB(120, 210, 255);
                        a4dffec24b.Range = 14;
                        a4dffec24b.Brightness = 1.6;
                        a4dffec24b.Parent = ac00eb5c51;
                        fcda1d.glow = a4dffec24b
                    end
                else
                    f55b87f5("glow")
                end;
                if d346b398.cosTrail then
                    if fcda1d.trail and fcda1d.trail.Parent ~= ac00eb5c51 then
                        f55b87f5("trail");
                        f55b87f5("tr1");
                        f55b87f5("tr2")
                    end;
                    if not fcda1d.trail then
                        local a22fb11af = Instance.new("Attachment");
                        a22fb11af.Name = "XJHUBTr0";
                        a22fb11af.Position = Vector3.new(0, 0.9, 0);
                        a22fb11af.Parent = ac00eb5c51;
                        local c78e51 = Instance.new("Attachment");
                        c78e51.Name = "XJHUBTr1";
                        c78e51.Position = Vector3.new(0, - 0.9, 0);
                        c78e51.Parent = ac00eb5c51;
                        local aa840d2f = Instance.new("Trail");
                        aa840d2f.Name = "XJHUBTrail";
                        aa840d2f.Attachment0 = a22fb11af;
                        aa840d2f.Attachment1 = c78e51;
                        aa840d2f.Lifetime = 0.55;
                        aa840d2f.MinLength = 0.1;
                        aa840d2f.LightEmission = 0.6;
                        aa840d2f.Color = ColorSequence.new(Color3.fromRGB(120, 210, 255), Color3.fromRGB(210, 120, 255));
                        aa840d2f.Parent = ac00eb5c51;
                        fcda1d.trail = aa840d2f;
                        fcda1d.tr1 = a22fb11af;
                        fcda1d.tr2 = c78e51
                    end
                else
                    f55b87f5("trail");
                    f55b87f5("tr1");
                    f55b87f5("tr2")
                end
            end)
        end;
        local e72c96b78 = setmetatable({}, {__mode = "k"});
        local function abba38e3(bb9d3)
            local c7f86b8 = fbc10b8ef2.Character;
            local a480961fb = c7f86b8 and c7f86b8:FindFirstChild("HumanoidRootPart");
            if not a480961fb or not bb9d3.Parent then
                return false
            end;
            local d28cd, c878cba2f = pcall(function()
                return bb9d3.Position
            end);
            if not d28cd or not c878cba2f then
                return false
            end;
            return(c878cba2f - a480961fb.Position).Magnitude > fc05af
        end;
        local function f45696c84e(ed56b6d, dee6c95, c442596948)
            if abba38e3(ed56b6d) then
                local c463b58d = ed56b6d:FindFirstChild(c442596948);
                if c463b58d then
                    c463b58d:Destroy()
                end;
                return
            end;
            if ed56b6d:FindFirstChild(c442596948) then
                return
            end;
            local d8bdebed = Instance.new("Highlight");
            d8bdebed.Name = c442596948;
            d8bdebed.FillColor = dee6c95;
            d8bdebed.FillTransparency = 0.5;
            d8bdebed.OutlineColor = dee6c95;
            d8bdebed.Parent = ed56b6d;
            e72c96b78[ed56b6d] = c442596948
        end;
        local function d9d61e()
            for f4d77ea, c39963 in pairs(e72c96b78) do
                if not f4d77ea.Parent then
                    e72c96b78[f4d77ea] = nil
                elseif abba38e3(f4d77ea) then
                    local d83b0c = f4d77ea:FindFirstChild(c39963);
                    if d83b0c then
                        d83b0c:Destroy()
                    end;
                    e72c96b78[f4d77ea] = nil
                end
            end
        end;
        local function ae4592(ed0a367, eb1c0d)
            local aa9dcc0 = ed0a367:FindFirstChild(eb1c0d);
            if aa9dcc0 then
                aa9dcc0:Destroy()
            end
        end;
        local function d58c8(aadc36)
            return aadc36.Character
        end;
        local b2b3822a8 = {};
        local function e26c628c(df757072, ecc2f979)
            local d0730a6d3f = b2b3822a8[df757072];
            if d0730a6d3f then
                pcall(function() d0730a6d3f:Disconnect()
                end);
                b2b3822a8[df757072] = nil
            end;
            local function c22c16()
                for dee67, b4ca5123c in ipairs(b5ec5fdc50:GetPlayers()) do
                    pcall(function()
                        local df3c35b30 = b4ca5123c.Character;
                        local f5d7804fc5 = df3c35b30 and(df3c35b30:FindFirstChild("Head") or df3c35b30:FindFirstChild("HumanoidRootPart"));
                        if f5d7804fc5 then
                            local c567f = f5d7804fc5:FindFirstChild(df757072);
                            if c567f then
                                c567f:Destroy()
                            end
                        end
                    end)
                end
            end;
            if not ecc2f979 then
                c22c16();
                return
            end;
            local e661e90a = 0;
            local function c36c2fdec()
                for d00e3e38, bdec2c7c75 in ipairs(b5ec5fdc50:GetPlayers()) do
                    if bdec2c7c75 ~= fbc10b8ef2 then
                        pcall(function()
                            local dc0f1a51 = bdec2c7c75.Character;
                            if not dc0f1a51 then
                                return
                            end;
                            local a0ea3 = dc0f1a51:FindFirstChild("Head") or dc0f1a51:FindFirstChild("HumanoidRootPart");
                            if not a0ea3 then
                                return
                            end;
                            local f049a = a0ea3:FindFirstChild(df757072);
                            if not f049a then
                                f049a = Instance.new("BillboardGui");
                                f049a.Name = df757072;
                                f049a.Size = UDim2.new(0, 170, 0, 34);
                                f049a.StudsOffset = Vector3.new(0, 2.2, 0);
                                f049a.AlwaysOnTop = true;
                                f049a.Parent = a0ea3;
                                local b9b3ccabb8 = Instance.new("TextLabel");
                                b9b3ccabb8.Size = UDim2.new(1, 0, 1, 0);
                                b9b3ccabb8.BackgroundTransparency = 1;
                                b9b3ccabb8.TextColor3 = Color3.fromRGB(140, 230, 255);
                                b9b3ccabb8.TextStrokeTransparency = 0.55;
                                b9b3ccabb8.TextScaled = true;
                                b9b3ccabb8.Font = Enum.Font.GothamBold;
                                b9b3ccabb8.Parent = f049a
                            end;
                            local d2289b775 = f049a:FindFirstChildOfClass("TextLabel");
                            if not d2289b775 then
                                return
                            end;
                            local e53ad33 = dc0f1a51:FindFirstChildOfClass("Humanoid");
                            local f6c90 = bdec2c7c75.Team and bdec2c7c75.Team.Name or "无队伍";
                            local cb603e = e53ad33 and math.floor(e53ad33.Health) or 0;
                            local c2b7fd6c = fbc10b8ef2.Character and fbc10b8ef2.Character:FindFirstChild("HumanoidRootPart");
                            local de0fab7 = c2b7fd6c and math.floor((c2b7fd6c.Position - a0ea3.Position).Magnitude) or 0;
                            d2289b775.Text = f6c90 .. " | " .. cb603e .. "% | " .. de0fab7 .. "m"
                        end)
                    end
                end
            end;
            c36c2fdec();
            b2b3822a8[df757072] = b96b2ecd.Heartbeat:Connect(function()
                if os.clock() - e661e90a < 0.5 then
                    return
                end;
                e661e90a = os.clock();
                c36c2fdec()
            end)
        end;
        local function c02c6()
            if os.clock() - e1c33d.t > 3 or # e1c33d.list == 0 then
                e1c33d.t = os.clock();
                local f608f = {};
                local de486f2303 = 0;
                for dd5a8f8455, e47ff in ipairs(workspace:GetDescendants()) do
                    de486f2303 = de486f2303 + 1;
                    if de486f2303 > 2200 then
                        break
                    end;
                    f608f[# f608f + 1] = e47ff
                end;
                e1c33d.list = f608f
            end;
            return e1c33d.list
        end;
        local function e39358()
            if e87c7de1 then
                local f76165f27 = # bedece90;
                if f76165f27 == 0 then
                    return
                end;
                local ee7a1e86 = 0;
                while ee7a1e86 < 2 do
                    b98f1c3 =(b98f1c3 % f76165f27) + 1;
                    ee7a1e86 = ee7a1e86 + 1;
                    local d5fbaa6e = bedece90[b98f1c3];
                    local aed2af1 = b98f1c3;
                    local db61359188 = d5fbaa6e[1];
                    if db61359188 ~= "vis" and db61359188 ~= "nm" and db61359188 ~= "mon" and db61359188 ~= "itm" and db61359188 ~= "itm2" and db61359188 ~= "itm3" and db61359188 ~= "itm4" and db61359188 ~= "itm5" then
                        local fc68b5e = false;
                        for d0386 = 1, f76165f27 do
                            if d0386 ~= aed2af1 then
                                local a382cb4ec9 = bedece90[d0386][1];
                                if a382cb4ec9 == "vis" or a382cb4ec9 == "nm" or a382cb4ec9 == "mon" or a382cb4ec9 == "itm" or a382cb4ec9 == "itm2" or a382cb4ec9 == "itm3" or a382cb4ec9 == "itm4" or a382cb4ec9 == "itm5" then
                                    fc68b5e = true;
                                    break
                                end
                            end
                        end;
                        if not fc68b5e then
                            return
                        end
                    else
                        local a61dad20da = d5fbaa6e[3];
                        local c168e83b = cfbbbd6ed(aed2af1);
                        local b39a729 = d346b398[aed2af1];
                        local e95921378 = 0;
                        if db61359188 == "vis" or db61359188 == "nm" then
                            for bc32e1dde, a7a26 in ipairs(b5ec5fdc50:GetPlayers()) do
                                if a7a26 ~= fbc10b8ef2 and e95921378 < b65b4 then
                                    e95921378 = e95921378 + 1;
                                    pcall(function()
                                        local aa0ce5 = d58c8(a7a26);
                                        if not aa0ce5 then
                                            return
                                        end;
                                        if db61359188 == "vis" then
                                            if b39a729 then
                                                f45696c84e(aa0ce5, Color3.fromRGB(255, 70, 90), c168e83b)
                                            else
                                                ae4592(aa0ce5, c168e83b)
                                            end
                                        else
                                            local b1f8c843b = aa0ce5:FindFirstChild("Head") or aa0ce5:FindFirstChild("HumanoidRootPart");
                                            if b1f8c843b then
                                                local e4c96 = b1f8c843b:FindFirstChild(c168e83b);
                                                if b39a729 and not e4c96 then
                                                    local a658b0 = Instance.new("BillboardGui");
                                                    a658b0.Name = c168e83b;
                                                    a658b0.Size = UDim2.new(0, 120, 0, 28);
                                                    a658b0.StudsOffset = Vector3.new(0, 2, 0);
                                                    a658b0.AlwaysOnTop = true;
                                                    a658b0.Parent = b1f8c843b;
                                                    local b55149f5ed = Instance.new("TextLabel");
                                                    b55149f5ed.Size = UDim2.new(1, 0, 1, 0);
                                                    b55149f5ed.BackgroundTransparency = 1;
                                                    b55149f5ed.Text = a7a26.Name;
                                                    b55149f5ed.TextColor3 = Color3.fromRGB(120, 230, 255);
                                                    b55149f5ed.TextStrokeTransparency = 0.6;
                                                    b55149f5ed.TextScaled = true;
                                                    b55149f5ed.Font = Enum.Font.GothamBold;
                                                    b55149f5ed.Parent = a658b0
                                                elseif not b39a729 and e4c96 then
                                                    e4c96:Destroy()
                                                end
                                            end
                                        end
                                    end)
                                end
                            end
                        else
                            pcall(function()
                                for f77f5a5a, e8384 in ipairs(c02c6()) do
                                    if e95921378 >= b65b4 then
                                        break
                                    end;
                                    if db61359188 == "mon" then
                                        if e8384:IsA("Model") and e8384:FindFirstChildOfClass("Humanoid") then
                                            if b5ec5fdc50:GetPlayerFromCharacter(e8384) == nil then
                                                e95921378 = e95921378 + 1;
                                                if b39a729 then
                                                    f45696c84e(e8384, Color3.fromRGB(120, 220, 255), c168e83b)
                                                else
                                                    ae4592(e8384, c168e83b)
                                                end
                                            end
                                        end
                                    elseif e8384:IsA("BasePart") and e58e1(e8384.Name, a61dad20da) then
                                        e95921378 = e95921378 + 1;
                                        if b39a729 then
                                            f45696c84e(e8384, Color3.fromRGB(255, 215, 90), c168e83b)
                                        else
                                            ae4592(e8384, c168e83b)
                                        end
                                    end
                                end
                            end)
                        end
                    end
                end;
                return
            end;
            for ca2dcd, ea8fcc in ipairs(bedece90) do
                local a7311 = ea8fcc[1];
                local bbb41328f6 = ea8fcc[3];
                local f3db8f76 = cfbbbd6ed(ca2dcd);
                local eecbc580 = d346b398[ca2dcd];
                if a7311 == "vis" or a7311 == "nm" then
                    for d5616, ea602a03ef in ipairs(b5ec5fdc50:GetPlayers()) do
                        if ea602a03ef ~= fbc10b8ef2 then
                            pcall(function()
                                local d80200 = d58c8(ea602a03ef);
                                if not d80200 then
                                    return
                                end;
                                if a7311 == "vis" then
                                    if eecbc580 then
                                        f45696c84e(d80200, Color3.fromRGB(255, 70, 90), f3db8f76)
                                    else
                                        ae4592(d80200, f3db8f76)
                                    end
                                else
                                    local f55ae2 = d80200:FindFirstChild("Head") or d80200:FindFirstChild("HumanoidRootPart");
                                    if f55ae2 then
                                        local b2ae13 = f55ae2:FindFirstChild(f3db8f76);
                                        if eecbc580 and not b2ae13 then
                                            local f91089 = Instance.new("BillboardGui");
                                            f91089.Name = f3db8f76;
                                            f91089.Size = UDim2.new(0, 120, 0, 28);
                                            f91089.StudsOffset = Vector3.new(0, 2, 0);
                                            f91089.AlwaysOnTop = true;
                                            f91089.Parent = f55ae2;
                                            local d64a022f = Instance.new("TextLabel");
                                            d64a022f.Size = UDim2.new(1, 0, 1, 0);
                                            d64a022f.BackgroundTransparency = 1;
                                            d64a022f.Text = ea602a03ef.Name;
                                            d64a022f.TextColor3 = Color3.fromRGB(120, 230, 255);
                                            d64a022f.TextStrokeTransparency = 0.6;
                                            d64a022f.TextScaled = true;
                                            d64a022f.Font = Enum.Font.GothamBold;
                                            d64a022f.Parent = f91089
                                        elseif not eecbc580 and b2ae13 then
                                            b2ae13:Destroy()
                                        end
                                    end
                                end
                            end)
                        end
                    end
                elseif a7311 == "mon" or a7311 == "itm" or a7311 == "itm2" or a7311 == "itm3" or a7311 == "itm4" or a7311 == "itm5" then
                    pcall(function()
                        local a139b95b7 = 0;
                        for fd04661, e85093bb in ipairs(c02c6()) do
                            a139b95b7 = a139b95b7 + 1;
                            if a139b95b7 > 2600 then
                                break
                            end;
                            if a7311 == "mon" then
                                if e85093bb:IsA("Model") and e85093bb:FindFirstChildOfClass("Humanoid") then
                                    if b5ec5fdc50:GetPlayerFromCharacter(e85093bb) == nil then
                                        if eecbc580 then
                                            f45696c84e(e85093bb, Color3.fromRGB(120, 220, 255), f3db8f76)
                                        else
                                            ae4592(e85093bb, f3db8f76)
                                        end
                                    end
                                end
                            elseif a7311 == "itm" or a7311 == "itm2" or a7311 == "itm3" or a7311 == "itm4" or a7311 == "itm5" then
                                if e85093bb:IsA("BasePart") and e58e1(e85093bb.Name, bbb41328f6) then
                                    if eecbc580 then
                                        f45696c84e(e85093bb, Color3.fromRGB(255, 215, 90), f3db8f76)
                                    else
                                        ae4592(e85093bb, f3db8f76)
                                    end
                                end
                            end
                        end
                    end)
                end
            end
        end;
        local function a8dd0()
            for bcddb5, e31b8095a in pairs(e72c96b78) do
                pcall(function()
                    local d4ef15a38 = bcddb5:FindFirstChild(e31b8095a);
                    if d4ef15a38 then
                        d4ef15a38:Destroy()
                    end
                end);
                e72c96b78[bcddb5] = nil
            end
        end;
        local function bb5be9f() pcall(function()
                for bac235cd5, f7038a0a0c in ipairs(workspace:GetDescendants()) do
                    for eff1b19b08 = 1, # bedece90 do
                        ae4592(f7038a0a0c, cfbbbd6ed(eff1b19b08))
                    end
                end
            end);
            for d83256a, e1af2 in ipairs(b5ec5fdc50:GetPlayers()) do
                pcall(function()
                    local b925482bf = e1af2.Character;
                    if b925482bf then
                        for ddcd65d = 1, # bedece90 do
                            ae4592(b925482bf, cfbbbd6ed(ddcd65d))
                        end;
                        local a628fc9ef6 = b925482bf:FindFirstChild("Head") or b925482bf:FindFirstChild("HumanoidRootPart");
                        if a628fc9ef6 then
                            for e352648416 = 1, # bedece90 do
                                local a007925d = a628fc9ef6:FindFirstChild(cfbbbd6ed(e352648416));
                                if a007925d and a007925d:IsA("BillboardGui") then
                                    a007925d:Destroy()
                                end
                            end
                        end
                    end
                end)
            end
        end;
        local function d74da10(ede093d89)
            local e627e, b9505b96 = d5185cd();
            if not b9505b96 then
                return nil
            end;
            local f028d1d335, d7563ce9 = nil, 9999;
            local c7804e = 0;
            for b5344, c3b15 in ipairs(workspace:GetDescendants()) do
                c7804e = c7804e + 1;
                if c7804e > 2600 then
                    break
                end;
                if c3b15:IsA("BasePart") and e58e1(c3b15.Name, ede093d89) then
                    local e135fb7 =(c3b15.Position - b9505b96.Position).Magnitude;
                    if e135fb7 < d7563ce9 then
                        f028d1d335, d7563ce9 = c3b15, e135fb7
                    end
                end
            end;
            return f028d1d335
        end;
        local function d68001(f34e81)
            if not f34e81 then
                return
            end;
            local a38697 = false;
            pcall(function()
                if type(firesignal) == "function" and f34e81.MouseButton1Click then
                    firesignal(f34e81.MouseButton1Click);
                    a38697 = true
                end
            end);
            if a38697 then
                return
            end;
            if not a79c725 then
                return
            end;
            local a5b08 = f34e81.AbsolutePosition + f34e81.AbsoluteSize * 0.5;
            pcall(function() a79c725:SendMouseButtonEvent(math.floor(a5b08.X), math.floor(a5b08.Y), 0, true, game, 1);
                task.wait(0.03);
                a79c725:SendMouseButtonEvent(math.floor(a5b08.X), math.floor(a5b08.Y), 0, false, game, 1)
            end)
        end;
        local function e7f2d(fec9138)
            local c2fb1 = fec9138.Parent;
            while c2fb1 do
                if c2fb1:IsA("GuiObject") and not c2fb1.Visible then
                    return false
                end;
                c2fb1 = c2fb1.Parent
            end;
            return true
        end;
        local function f0c2f9b()
            if not cfbc1b.btn then
                return
            end;
            local fef0d018 = {};
            for c7696, e0af303 in ipairs(bedece90) do
                if string.sub(e0af303[1], 1, 3) == "btn" and d346b398[c7696] then
                    fef0d018[# fef0d018 + 1] = e0af303[3]
                end
            end;
            if # fef0d018 == 0 then
                return
            end;
            local f092d = fbc10b8ef2:FindFirstChildOfClass("PlayerGui");
            if not f092d then
                return
            end;
            if os.clock() - aa16f23e72.t > 1.2 or # aa16f23e72.list == 0 then
                aa16f23e72.t = os.clock();
                local bc914576 = {};
                local f31ebde55f = 0;
                for d9d27, b47c86d83 in ipairs(f092d:GetDescendants()) do
                    f31ebde55f = f31ebde55f + 1;
                    if f31ebde55f > 1600 then
                        break
                    end;
                    bc914576[# bc914576 + 1] = b47c86d83
                end;
                aa16f23e72.list = bc914576
            end;
            for ed1575, e1284aecf9 in ipairs(aa16f23e72.list) do
                if(e1284aecf9:IsA("TextButton") or e1284aecf9:IsA("ImageButton")) and e7f2d(e1284aecf9) then
                    local ac86f = e1284aecf9.Text or e1284aecf9.Name or "";
                    for beca4518 = 1, # fef0d018 do
                        if e58e1(ac86f, fef0d018[beca4518]) then
                            d68001(e1284aecf9);
                            break
                        end
                    end
                end
            end
        end;
        local c9fb4 = {};
        local function c4512(fa6350)
            local a60524a = fa6350.Parent;
            if a60524a and a60524a:IsA("BasePart") then
                return a60524a
            end;
            if a60524a and a60524a:IsA("Attachment") and a60524a.Parent and a60524a.Parent:IsA("BasePart") then
                return a60524a.Parent
            end;
            if a60524a and a60524a:IsA("Model") then
                return a60524a.PrimaryPart or a60524a:FindFirstChildWhichIsA("BasePart")
            end;
            return nil
        end;
        local function d71f8f7(b2c71)
            local c322cfcdbd = c4512(b2c71);
            if c322cfcdbd then
                return c322cfcdbd.Position
            end;
            local ec5c242858 = b2c71.Parent;
            if ec5c242858 and ec5c242858:IsA("Attachment") then
                return ec5c242858.WorldPosition
            end;
            return nil
        end;
        local function ac3037(d90e384)
            local d5834ae56 = c4512(d90e384);
            local a4274 = d5834ae56 and d5834ae56.Name or "";
            local e91c3db9a = d90e384.Parent;
            if e91c3db9a and e91c3db9a:IsA("Model") then
                a4274 = a4274 .. " " .. e91c3db9a.Name
            end;
            if e91c3db9a and e91c3db9a:IsA("Attachment") and e91c3db9a.Parent then
                a4274 = a4274 .. " " .. e91c3db9a.Parent.Name
            end;
            if a4274 == "" then
                a4274 = d90e384.Name
            end;
            return a4274
        end;
        local function e32a302cd()
            if not cfbc1b.prm then
                return
            end;
            local ffba0b13 = false;
            for e876e3a, ea1932358 in ipairs(bedece90) do
                if string.sub(ea1932358[1], 1, 3) == "prm" and d346b398[e876e3a] then
                    ffba0b13 = true;
                    break
                end
            end;
            if not ffba0b13 then
                return
            end;
            pcall(function()
                local b01f74, feafd367ee = d5185cd();
                if not feafd367ee then
                    return
                end;
                local dbc3d8046, a082ee = nil, 80;
                for aaa0cab0, c1ca6 in ipairs(c02c6()) do
                    if c1ca6:IsA("ProximityPrompt") and c1ca6.Enabled then
                        local e49083b54 = d71f8f7(c1ca6);
                        if e49083b54 and not(c9fb4[c1ca6] and os.clock() - c9fb4[c1ca6] < 0.6) then
                            local c7dedb69 =(e49083b54 - feafd367ee.Position).Magnitude;
                            if c7dedb69 < a082ee then
                                local f54ce = ac3037(c1ca6);
                                for c563419afc, d64177cbc8 in ipairs(bedece90) do
                                    if string.sub(d64177cbc8[1], 1, 3) == "prm" and d346b398[c563419afc] and e58e1(f54ce, d64177cbc8[3]) then
                                        dbc3d8046, a082ee = c1ca6, c7dedb69;
                                        break
                                    end
                                end
                            end
                        end
                    end
                end;
                if dbc3d8046 then
                    c9fb4[dbc3d8046] = os.clock();
                    local f70eb1641 = tonumber(dbc3d8046.HoldDuration) or 0;
                    dbc3d8046:InputHoldBegin();
                    task.delay(math.max(0.12, f70eb1641 + 0.08), function() pcall(function() dbc3d8046:InputHoldEnd()
                        end)
                    end)
                end
            end)
        end;
        local function bd2eda3808()
            if not cfbc1b.clk then
                return
            end;
            local a847e7917 = false;
            for b49a82c, cb544e92a in ipairs(bedece90) do
                if cb544e92a[1] == "clk" and d346b398[b49a82c] then
                    a847e7917 = true;
                    break
                end
            end;
            if not a847e7917 then
                return
            end;
            pcall(function()
                local adb8f, bc5dfe175c = d5185cd();
                if not bc5dfe175c then
                    return
                end;
                for e4ea6032fe, feacb6 in ipairs(c02c6()) do
                    if feacb6:IsA("ClickDetector") then
                        local cf6687e0 = feacb6.Parent;
                        if cf6687e0 and cf6687e0:IsA("BasePart") then
                            for b5c05cfd, c10a770c in ipairs(bedece90) do
                                if c10a770c[1] == "clk" and d346b398[b5c05cfd] then
                                    if e58e1(cf6687e0.Name, c10a770c[3]) then
                                        pcall(function()
                                            if type(fireclickdetector) == "function" then
                                                fireclickdetector(feacb6)
                                            end
                                        end)
                                    end
                                end
                            end
                        end
                    end
                end
            end)
        end;
        local function da474c2fb() pcall(function()
                local cc4ccb = fbc10b8ef2:FindFirstChildOfClass("PlayerGui");
                if not cc4ccb then
                    return
                end;
                for d4f000f4e, b9018 in ipairs(cc4ccb:GetDescendants()) do
                    if b9018.Name == "Arrow" then
                        local d00fd0 = b9018.Parent;
                        local c87bb7a1f1 = d00fd0 and d00fd0:FindFirstChild("Medium");
                        if c87bb7a1f1 then
                            local c2a20c = d00fd0:FindFirstChild("TextButton") or d00fd0:FindFirstChildWhichIsA("TextButton");
                            local d97d06f76 = math.abs((c87bb7a1f1.Rotation - b9018.Rotation + 180) % 360 - 180);
                            if c2a20c and d97d06f76 <= 26 then
                                d68001(c2a20c)
                            end
                        end
                    end
                end
            end)
        end;
        local function c7bf77ef23(e5e41) fbeb774fa(3, function() fbc10b8ef2:RequestStreamAroundAsync(e5e41, 5)
            end)
        end;
        local function aa3ec909(b4ae2) task.spawn(function()
                local edc87, ecc9e, ef58e71b50 = d5185cd();
                if not ecc9e or not ef58e71b50 then
                    return
                end;
                local ba109b, c185faafe = pcall(function()
                    local e70f2b6 = game:GetService("PathfindingService");
                    local ec90243c4 = e70f2b6:CreatePath({AgentRadius = 2, AgentHeight = 5, AgentCanJump = true, AgentJumpHeight = 7, AgentMaxSlope = 45});
                    ec90243c4:ComputeAsync(ef58e71b50.Position, b4ae2);
                    return ec90243c4
                end);
                if ba109b and c185faafe and c185faafe.Status == Enum.PathStatus.Success then
                    for a6127, d432e9 in ipairs(c185faafe:GetWaypoints()) do
                        if not ef58e71b50.Parent or not ecc9e.Parent then
                            break
                        end;
                        ecc9e:MoveTo(d432e9.Position);
                        if d432e9.Action == Enum.PathWaypointAction.Jump then
                            ecc9e.Jump = true
                        end;
                        local b10800ed = os.clock();
                        while os.clock() - b10800ed < 1.2 do
                            if not ef58e71b50.Parent or(ef58e71b50.Position - d432e9.Position).Magnitude < 4 then
                                break
                            end;
                            task.wait(0.1)
                        end
                    end;
                    if ef58e71b50.Parent then
                        ecc9e:MoveTo(b4ae2)
                    end
                else
                    ecc9e:MoveTo(b4ae2)
                end
            end)
        end;
        local function ca1375(b834514252) a40e14 = b834514252;
            if eef8c then
                eef8c.Enabled = b834514252
            end
        end;
        local function c111b0() pcall(function() eef8c = Instance.new("ScreenGui");
                eef8c.Name = "WTKitHud";
                eef8c.ResetOnSpawn = false;
                eef8c.IgnoreGuiInset = true;
                eef8c.Parent =(type(gethui) == "function" and gethui()) or game:GetService("CoreGui");
                cf39c01c = Instance.new("TextLabel");
                cf39c01c.Size = UDim2.new(0, 240, 0, 22);
                cf39c01c.Position = UDim2.new(0, 10, 1, - 32);
                cf39c01c.BackgroundColor3 = Color3.fromRGB(10, 16, 26);
                cf39c01c.BackgroundTransparency = 0.35;
                cf39c01c.BorderSizePixel = 0;
                cf39c01c.Font = Enum.Font.Code;
                cf39c01c.TextSize = 13;
                cf39c01c.TextColor3 = Color3.fromRGB(120, 210, 255);
                cf39c01c.TextXAlignment = Enum.TextXAlignment.Left;
                cf39c01c.Text = "XJHUB | FPS -- | 内存 -- | 报错 0";
                cf39c01c.Parent = eef8c;
                eef8c.Enabled = a40e14
            end)
        end;
        local function b7a65c() cfbc1b.prm =(type(fireproximityprompt) == "function") or(type(getconnections) == "function");
            cfbc1b.clk =(type(getconnections) == "function");
            cfbc1b.btn =(type(firesignal) == "function") or(type(getconnections) == "function");
            if not f6a7a7ae9 then
                f6a7a7ae9 = true;
                local ff50a5cd = {};
                if not cfbc1b.clk then
                    table.insert(ff50a5cd, "自动点按钮")
                end;
                if not cfbc1b.prm then
                    table.insert(ff50a5cd, "自动对话抓取")
                end;
                if not cfbc1b.btn then
                    table.insert(ff50a5cd, "自动按界面键")
                end;
                if # ff50a5cd > 0 then
                    e1260f("当前执行器缺能力，已自动跳过：" .. table.concat(ff50a5cd, "、"), 8)
                end
            end
        end;
        local function ae4535() e87c7de1 = true;
            b65b4 = 70;
            fc05af = 220;
            pcall(a8dd0)
        end;
        local function caea16b95() b65b4 = 140;
            fc05af = 420
        end;
        local function a160dd1()
            local b4b48, d2cb3a1f = pcall(function()
                return game:HttpGet("https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?sortOrder=Asc&limit=100")
            end);
            local ad21ff98c = {};
            if b4b48 and type(d2cb3a1f) == "string" then
                local b80029328e, d46b6 = pcall(function()
                    return game:GetService("HttpService"):JSONDecode(d2cb3a1f)
                end);
                if b80029328e and type(d46b6) == "table" and type(d46b6.data) == "table" then
                    for b8477c1, f903aae in ipairs(d46b6.data) do
                        if type(f903aae) == "table" and f903aae.id and f903aae.playing and f903aae.maxPlayers and f903aae.playing < f903aae.maxPlayers - 2 then
                            table.insert(ad21ff98c, f903aae)
                        end
                    end
                end
            end;
            if # ad21ff98c > 0 then
                table.sort(ad21ff98c, function(c289c1, ad2615)
                    return(c289c1.playing or 0) <(ad2615.playing or 0)
                end);
                pcall(function() game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, ad21ff98c[1].id, fbc10b8ef2)
                end);
                return
            end;
            pcall(function() game:GetService("TeleportService"):Teleport(game.PlaceId, fbc10b8ef2)
            end)
        end;
        local function bea2c9cfc6()
            local cf47d431e, c5839e = d5185cd();
            if not c5839e then
                return
            end;
            local a5757d, a767d1 = nil, 400;
            local ad6acc = 0;
            for d41adff, d8785bd in ipairs(workspace:GetDescendants()) do
                ad6acc = ad6acc + 1;
                if ad6acc > 2600 then
                    break
                end;
                if d8785bd:IsA("Model") and(d8785bd:FindFirstChildOfClass("VehicleSeat") or e58e1(d8785bd.Name, {"car", "vehicle", "truck", "bike", "boat"}))
                    then
                    local fbe63f6cd = d8785bd.PrimaryPart or d8785bd:FindFirstChildWhichIsA("BasePart");
                    if fbe63f6cd then
                        local e68852942 =(fbe63f6cd.Position - c5839e.Position).Magnitude;
                        if e68852942 < a767d1 then
                            a5757d, a767d1 = d8785bd, e68852942
                        end
                    end
                end
            end;
            if a5757d then
                local e9541fe3 = c5839e.CFrame * CFrame.new(0, 1, - 14);
                pcall(function() a5757d:PivotTo(e9541fe3)
                end)
            end
        end;
        local function f2e5dbd110(f8ecc8dd)
            local e78812cf48 = {fbc10b8ef2.Character, fbc10b8ef2:FindFirstChildOfClass("Backpack")};
            for e45bb43, ce041380 in ipairs(e78812cf48) do
                if ce041380 then
                    for fda64a, cb1e13d in ipairs(ce041380:GetChildren()) do
                        if cb1e13d:IsA("Tool") then
                            for e67a34b9c, fe41d6febb in ipairs(cb1e13d:GetDescendants()) do
                                pcall(function()
                                    if fe41d6febb:IsA("NumberValue") then
                                        local bedab8928c = string.lower(fe41d6febb.Name);
                                        if f8ecc8dd == "dmg" then
                                            if string.find(bedab8928c, "damage", 1, true) or string.find(bedab8928c, "dmg", 1, true) then
                                                fe41d6febb.Value = 9999
                                            end
                                        elseif string.find(bedab8928c, "firerate", 1, true) or string.find(bedab8928c, "cooldown", 1, true) or string.find(bedab8928c,
                                            "rate", 1, true) or string.find(bedab8928c, "reload", 1, true) then
                                            fe41d6febb.Value = 0.01
                                        end
                                    end
                                end)
                            end
                        end
                    end
                end
            end
        end;
        local function fe0f7f()
            local d9411e7 = fbc10b8ef2.Character;
            local b44ebb1 = d9411e7 and d9411e7:FindFirstChildOfClass("Tool");
            if b44ebb1 then
                pcall(function() b44ebb1:Activate()
                end)
            end
        end;
        local function e4ff5844(b1541)
            local b5a25a9b1b, df65dd218 = d5185cd();
            if not df65dd218 then
                return nil
            end;
            local c1d54520a, b1b3e917 = nil, b1541;
            for c302fd0cc1, b5d656 in ipairs(b5ec5fdc50:GetPlayers()) do
                if b5d656 ~= fbc10b8ef2 then
                    local baa8b0f8ad = b5d656.Character;
                    local fd6abfcba = baa8b0f8ad and baa8b0f8ad:FindFirstChildOfClass("Humanoid");
                    local fe428e8b2 = baa8b0f8ad and baa8b0f8ad:FindFirstChild("HumanoidRootPart");
                    if fd6abfcba and fe428e8b2 and fd6abfcba.Health > 0 then
                        local be7bb8 =(fe428e8b2.Position - df65dd218.Position).Magnitude;
                        if be7bb8 < b1b3e917 then
                            c1d54520a, b1b3e917 = fe428e8b2, be7bb8
                        end
                    end
                end
            end;
            return c1d54520a
        end;
        local function b5b10671()
            local bc8cdad1, eb3afe60a = d5185cd();
            if not eb3afe60a then
                return
            end;
            local d977ee297 = e4ff5844(32);
            if not d977ee297 then
                return
            end;
            pcall(function() eb3afe60a.CFrame = CFrame.new(eb3afe60a.Position, Vector3.new(d977ee297.Position.X, eb3afe60a.Position.Y, d977ee297.Position.Z))
            end);
            pcall(fe0f7f);
            if a79c725 then
                pcall(function() a79c725:SendMouseButtonEvent(0, 0, 0, true, game, 1);
                    a79c725:SendMouseButtonEvent(0, 0, 0, false, game, 1)
                end)
            end
        end;
        local function f2867b()
            local a0e6c, dada0e728 = d5185cd();
            if not dada0e728 then
                return
            end;
            local d986c7f39 = e4ff5844(26);
            if not d986c7f39 then
                return
            end;
            pcall(function()
                if b128239a0 then
                    dada0e728.CFrame = b128239a0
                else
                    dada0e728.CFrame = dada0e728.CFrame + Vector3.new(math.random(- 80, 80), 6, math.random(- 80, 80))
                end;
                dada0e728.AssemblyLinearVelocity = Vector3.zero
            end)
        end;
        local function fc3a2e7() pcall(function()
                local b3ddbd = fbc10b8ef2:FindFirstChildOfClass("PlayerGui");
                if not b3ddbd then
                    return
                end;
                if os.clock() - aa16f23e72.t > 1.2 or # aa16f23e72.list == 0 then
                    aa16f23e72.t = os.clock();
                    local af4f9dc = {};
                    local af171f4809 = 0;
                    for c29a408, d8e578c618 in ipairs(b3ddbd:GetDescendants()) do
                        af171f4809 = af171f4809 + 1;
                        if af171f4809 > 1600 then
                            break
                        end;
                        af4f9dc[# af4f9dc + 1] = d8e578c618
                    end;
                    aa16f23e72.list = af4f9dc
                end;
                for bf8d5, c077771c79 in ipairs(aa16f23e72.list) do
                    if(c077771c79:IsA("TextLabel") or c077771c79:IsA("TextButton")) and e7f2d(c077771c79) then
                        local bb95f, b5bcd0 = pcall(function()
                            return c077771c79.Text
                        end);
                        if bb95f and type(b5bcd0) == "string" and string.find(b5bcd0, "+20", 1, true) then
                            d68001(c077771c79);
                            return
                        end
                    end
                end
            end)
        end;
        local function e6718d507(ba9c77eab2) pcall(function()
                for ab151067, fb93d5a5fe in ipairs(workspace:GetDescendants()) do
                    if fb93d5a5fe:IsA("Model") and e58e1(fb93d5a5fe.Name, {"animal", "pet"}) then
                        local e1cb177 = fb93d5a5fe:FindFirstChild("XJHUBKA");
                        if ba9c77eab2 and not e1cb177 then
                            local b89fc8 = Instance.new("BillboardGui");
                            b89fc8.Name = "XJHUBKA";
                            b89fc8.Size = UDim2.new(0, 130, 0, 26);
                            b89fc8.StudsOffset = Vector3.new(0, 4, 0);
                            b89fc8.AlwaysOnTop = true;
                            b89fc8.Parent = fb93d5a5fe;
                            local d48a9 = Instance.new("TextLabel");
                            d48a9.Size = UDim2.new(1, 0, 1, 0);
                            d48a9.BackgroundTransparency = 1;
                            d48a9.Text = fb93d5a5fe.Name;
                            d48a9.TextColor3 = Color3.fromRGB(255, 215, 90);
                            d48a9.TextStrokeTransparency = 0.6;
                            d48a9.TextScaled = true;
                            d48a9.Font = Enum.Font.GothamBold;
                            d48a9.Parent = b89fc8
                        elseif not ba9c77eab2 and e1cb177 then
                            e1cb177:Destroy()
                        end
                    end
                end
            end)
        end;
        local function b0605d2063() end;
        local function ffe61675f() pcall(function()
                local c45f89f9, f2cb0e67cd = d5185cd();
                if not f2cb0e67cd then
                    return
                end;
                for c88c87, d9f77bff58 in ipairs(b5ec5fdc50:GetPlayers()) do
                    if d9f77bff58 ~= fbc10b8ef2 then
                        local df8440c = d9f77bff58.Character and d9f77bff58.Character:FindFirstChild("HumanoidRootPart");
                        if df8440c and(df8440c.Position - f2cb0e67cd.Position).Magnitude < 22 then
                            e1260f("有人靠近：" .. tostring(d9f77bff58.Name), 3);
                            return
                        end
                    end
                end
            end)
        end;
        local function c4958fdedd() pcall(function()
                local a688350e = game:GetService("TextChatService");
                local e16afe9f6 = a688350e:FindFirstChild("TextChannels");
                local c441ad94 = e16afe9f6 and e16afe9f6:FindFirstChild("RBXGeneral");
                if c441ad94 then
                    c441ad94:SendAsync("Selling rare pets, dm me")
                end
            end)
        end;
        local function bd01ac2(a8c162b8)
            if a8c162b8 and not e72f4 then
                pcall(function() e72f4 = Instance.new("ScreenGui");
                    e72f4.Name = "XJHUBKitFps";
                    e72f4.ResetOnSpawn = false;
                    e72f4.Parent =(type(gethui) == "function" and gethui()) or game:GetService("CoreGui");
                    c7b7c20bc = Instance.new("TextLabel");
                    c7b7c20bc.Size = UDim2.new(0, 150, 0, 24);
                    c7b7c20bc.Position = UDim2.new(0, 8, 0, 8);
                    c7b7c20bc.BackgroundColor3 = Color3.fromRGB(11, 20, 33);
                    c7b7c20bc.BackgroundTransparency = 0.3;
                    c7b7c20bc.TextColor3 = Color3.fromRGB(140, 230, 255);
                    c7b7c20bc.TextSize = 12;
                    c7b7c20bc.Font = Enum.Font.Code;
                    c7b7c20bc.Text = "FPS --";
                    c7b7c20bc.Parent = e72f4;
                    local ef008b2 = Instance.new("UICorner");
                    ef008b2.CornerRadius = UDim.new(0, 6);
                    ef008b2.Parent = c7b7c20bc;
                    a5ba677bbc = game:GetService("RunService").Heartbeat:Connect(function(bac8055770) f79d6b7c6f = f79d6b7c6f + 1;
                        c419eee2b5 = c419eee2b5 + bac8055770;
                        if c419eee2b5 >= 0.5 then
                            c5e21 = math.floor(f79d6b7c6f / c419eee2b5);
                            f79d6b7c6f, c419eee2b5 = 0, 0
                        end
                    end)
                end);
                task.spawn(function()
                    while e72f4 and c7b7c20bc do
                        task.wait(0.5);
                        pcall(function()
                            local b3a1e = game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValueString();
                            c7b7c20bc.Text = string.format("FPS %d   %s", c5e21, tostring(b3a1e))
                        end)
                    end
                end)
            elseif not a8c162b8 and e72f4 then
                pcall(function()
                    if a5ba677bbc then
                        a5ba677bbc:Disconnect();
                        a5ba677bbc = nil
                    end
                end);
                e72f4:Destroy();
                e72f4 = nil;
                c7b7c20bc = nil
            end
        end;
        local function d3b2f7b() pcall(function()
                if os.time() - e675ec16c < 60 then
                    return
                end;
                e675ec16c = os.time();
                local f0e4e1824d = game:GetService("Lighting");
                local c979a3718 = tonumber(f0e4e1824d.ClockTime) or 12;
                if c979a3718 >= 18 or c979a3718 < 6 then
                    e1260f("现在是游戏内夜晚，稀有蛋容易在这个时段刷", 5)
                end
            end)
        end;
        local function e782c8174()
            if not b4d8763aa or not e5023b8 then
                return
            end;
            pcall(function()
                local a6350b66b, d5cecc16 = d5185cd();
                if not d5cecc16 then
                    return
                end;
                local dad9fc2 = {};
                for e5bbbda65, e7a9cd2fe in ipairs(b5ec5fdc50:GetPlayers()) do
                    if e7a9cd2fe ~= fbc10b8ef2 then
                        local e66461ef7 = e7a9cd2fe.Character and e7a9cd2fe.Character:FindFirstChild("HumanoidRootPart");
                        if e66461ef7 then
                            local dd7e55 = e66461ef7.Position - d5cecc16.Position;
                            table.insert(dad9fc2, {name = e7a9cd2fe.Name, d = dd7e55.Magnitude, v = dd7e55})
                        end
                    end
                end;
                table.sort(dad9fc2, function(a0224a9b1, b6eee0d)
                    return a0224a9b1.d < b6eee0d.d
                end);
                local c952a = {};
                for d3af36d421 = 1, math.min(6, # dad9fc2) do
                    local c97a874bf = dad9fc2[d3af36d421];
                    local c88380f = 0;
                    pcall(function() c88380f = math.deg(math.atan2(c97a874bf.v.X, c97a874bf.v.Z))
                    end);
                    table.insert(c952a, string.format("%s  %dm  %d°", string.sub(c97a874bf.name, 1, 9), math.floor(c97a874bf.d), math.floor(c88380f)))
                end;
                e5023b8.Text = "附近玩家\n" ..(# c952a > 0 and table.concat(c952a, "\n") or "没人")
            end)
        end;
        local function c7e43e39()
            if not bb959047 then
                return
            end;
            pcall(function()
                local c5e2187f2d, d8a23a0237 = nil, 9999;
                for a3e7b45a, b6057b in ipairs(b5ec5fdc50:GetPlayers()) do
                    if b6057b ~= fbc10b8ef2 then
                        local bb4cd6eb = b6057b.Character;
                        local cc6208447d = bb4cd6eb and(bb4cd6eb:FindFirstChild("Head") or bb4cd6eb:FindFirstChild("HumanoidRootPart"));
                        if cc6208447d then
                            local c7797ab822 =(cc6208447d.Position - f957b.CFrame.Position).Magnitude;
                            if c7797ab822 < d8a23a0237 then
                                c5e2187f2d, d8a23a0237 = cc6208447d, c7797ab822
                            end
                        end
                    end
                end;
                if c5e2187f2d then
                    f957b.CFrame = CFrame.new(f957b.CFrame.Position, c5e2187f2d.Position)
                end
            end)
        end;
        task.spawn(function()
            while true do
                ab176b1(d346b398.padapt and 0.05 or 0.22);
                if d346b398.power then
                    pcall(fc3a2e7)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.1);
                if d346b398.scan then
                    pcall(function() f957b.CFrame = f957b.CFrame * CFrame.Angles(0, math.rad(5), 0)
                    end)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.5);
                if d346b398.invis then
                    pcall(function()
                        local edd006fd21 = fbc10b8ef2.Character;
                        if edd006fd21 then
                            for f97cb, bd98b in ipairs(edd006fd21:GetDescendants()) do
                                if bd98b:IsA("BasePart") and bd98b.Name ~= "HumanoidRootPart" then
                                    bd98b.Transparency = 1
                                end
                            end
                        end
                    end)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(20);
                if d346b398.afk then
                    pcall(function()
                        local abd904 = d5185cd();
                        if abd904 then
                            abd904:ChangeState(Enum.HumanoidStateType.Jumping)
                        end
                    end)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(2.5);
                if d346b398.anm then
                    pcall(e6718d507, true)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(1.2);
                if d346b398.alert then
                    pcall(ffe61675f)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(25);
                if d346b398.chat then
                    pcall(c4958fdedd)
                end;
                if d346b398.shout and not d346b398.chat then
                    pcall(c4958fdedd)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(30);
                if d346b398.nomad then
                    pcall(d3b2f7b)
                end
            end
        end);
        local a4d78 = - 1;
        task.spawn(function()
            while true do
                task.wait(30);
                if d346b398.follow and d346b398.followKws then
                    pcall(function()
                        local d21f0, b085f41 = d5185cd();
                        if d21f0 and b085f41 then
                            local d272d8e44 = d74da10(d346b398.followKws);
                            if d272d8e44 then
                                d21f0:MoveTo(d272d8e44.Position)
                            end
                        end
                    end)
                end;
                if d346b398.luck then
                    local d94fcea = math.floor(os.time() / 900);
                    if d94fcea ~= a4d78 then
                        a4d78 = d94fcea;
                        pcall(function() e1260f("幸运小时窗口：接下来约 3 分钟双倍运气", 5)
                        end)
                    end
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.08);
                if d346b398.atk then
                    pcall(fe0f7f)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.6);
                if d346b398.dmg then
                    pcall(f2e5dbd110, "dmg")
                end;
                if d346b398.rate then
                    pcall(f2e5dbd110, "rate")
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.25);
                local a9266c, d1e61fd9a0 = d5185cd();
                if d346b398.noc and a9266c and d1e61fd9a0 then
                    pcall(function()
                        for f8a4f, b0321dd79 in ipairs(fbc10b8ef2.Character:GetDescendants()) do
                            if b0321dd79:IsA("BasePart") then
                                b0321dd79.CanCollide = false
                            end
                        end
                    end)
                end;
                if d346b398.god and a9266c then
                    pcall(function() a9266c.Health = a9266c.MaxHealth
                    end)
                end;
                if e854332f9 and os.clock() - bca8bddd > 20 then
                    bca8bddd = os.clock();
                    d21a1fa86()
                end;
                if d8b19 and os.clock() >= fa9a73 then
                    fa9a73 = os.clock() + math.random(180, 360);
                    task.spawn(cd50a04e79)
                end;
                if d346b398.slow and a9266c then
                    pcall(function() a9266c.WalkSpeed = d346b398.spdVal or 16
                    end)
                end;
                if d346b398.anti and d1e61fd9a0 then
                    if dc6b20a26c == nil then
                        dc6b20a26c = d1e61fd9a0.Position.Y;
                        c802302d49 = d1e61fd9a0.CFrame
                    elseif d1e61fd9a0.Position.Y < dc6b20a26c - 30 then
                        pcall(function() d1e61fd9a0.CFrame = c802302d49;
                            d1e61fd9a0.AssemblyLinearVelocity = Vector3.zero
                        end)
                    else
                        dc6b20a26c = d1e61fd9a0.Position.Y;
                        c802302d49 = d1e61fd9a0.CFrame
                    end
                end;
                if d346b398.heal and a9266c and a9266c.Health < a9266c.MaxHealth * 0.6 then
                    pcall(function() a9266c.Health = a9266c.MaxHealth
                    end)
                end;
                if d346b398.inf and a9266c then
                    pcall(function() a9266c.UseJumpPower = true;
                        a9266c.JumpPower = 999
                    end)
                end;
                if d346b398.fly and f7cebd2 and f7cebd2.Parent then
                    pcall(function() f7cebd2.Velocity = f957b.CFrame.LookVector * 25
                    end)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(e87c7de1 and 0.2 or 0.12);
                pcall(c7e43e39)
            end
        end);
        task.spawn(function()
            while true do
                task.wait(e87c7de1 and 0.2 or 0.1);
                if d346b398.aura then
                    pcall(b5b10671)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(1.2);
                if d346b398.dodge then
                    pcall(f2867b)
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(e87c7de1 and 0.9 or 0.6);
                pcall(e782c8174)
            end
        end);
        task.spawn(function()
            while true do
                task.wait(e87c7de1 and 1 or 2.2);
                local be4b95558, bf12f88b4 = pcall(e39358);
                if not be4b95558 then
                    f1836f13f = f1836f13f + 1;
                    df5293 = os.clock();
                    if f1836f13f >= 3 and not e87c7de1 then
                        e87c7de1 = true;
                        pcall(ae4535);
                        pcall(function() e1260f("连续报错，已自动切低配稳住", 4)
                        end)
                    end
                end
            end
        end);
        task.spawn(function()
            while true do
                task.wait(2.5);
                pcall(d9d61e)
            end
        end);
        task.spawn(function()
            while true do
                task.wait(0.6);
                if d346b398.cosHat or d346b398.cosTrail or d346b398.cosGlow or d346b398.cosRing then
                    pcall(d96cd5f78)
                end
            end
        end);
        task.spawn(function()
            while true do
                ab176b1(e87c7de1 and 2.4 or 1.4);
                pcall(e32a302cd)
            end
        end);
        task.spawn(function()
            while true do
                ab176b1(e87c7de1 and 2.6 or 1.6);
                pcall(bd2eda3808)
            end
        end);
        task.spawn(function()
            while true do
                ab176b1(e87c7de1 and 2.8 or 1.8);
                pcall(f0c2f9b)
            end
        end);
        task.spawn(function()
            while true do
                ab176b1(d346b398.qte and 0.06 or 0.18);
                if d346b398.qte then
                    da474c2fb()
                end
            end
        end);
        local function ab0f0805()
            if not bafbd6db() then
                return
            end;
            local e98af, dfa779b4c1 = d5185cd();
            if not dfa779b4c1 then
                return
            end;
            local e91b64f5 = {};
            for e6dc8d73e, bdd01 in ipairs(b5ec5fdc50:GetPlayers()) do
                if bdd01 ~= fbc10b8ef2 then
                    local c8f99aa34e = bdd01.Character and bdd01.Character:FindFirstChild("HumanoidRootPart");
                    if c8f99aa34e then
                        table.insert(e91b64f5, c8f99aa34e)
                    end
                end
            end;
            if # e91b64f5 == 0 then
                dfa779b4c1.CFrame = CFrame.new(0, 90, 0);
                return
            end;
            local c36097d3d = e91b64f5[math.random(1, # e91b64f5)];
            c7bf77ef23(c36097d3d.Position);
            dfa779b4c1.CFrame = c36097d3d.CFrame * CFrame.new(0, 3, 5)
        end;
        local function ed467() pcall(function() game:GetService("TeleportService"):Teleport(game.PlaceId, fbc10b8ef2)
            end)
        end;
        local function c3092(abee136fa) b4d8763aa = abee136fa;
            if abee136fa and not e407d455d then
                e407d455d = Instance.new("ScreenGui");
                e407d455d.Name = "XJHUBKitRadar";
                e407d455d.ResetOnSpawn = false;
                pcall(function() e407d455d.Parent =(type(gethui) == "function" and gethui()) or game:GetService("CoreGui")
                end);
                e5023b8 = Instance.new("TextLabel");
                e5023b8.Size = UDim2.new(0, 200, 0, 140);
                e5023b8.Position = UDim2.new(1, - 212, 0, 96);
                e5023b8.BackgroundColor3 = Color3.fromRGB(11, 20, 33);
                e5023b8.BackgroundTransparency = 0.22;
                e5023b8.TextColor3 = Color3.fromRGB(140, 230, 255);
                e5023b8.TextSize = 12;
                e5023b8.TextXAlignment = Enum.TextXAlignment.Left;
                e5023b8.TextYAlignment = Enum.TextYAlignment.Top;
                e5023b8.Font = Enum.Font.Code;
                e5023b8.Text = "附近玩家";
                e5023b8.Parent = e407d455d;
                local fe2f8 = Instance.new("UICorner");
                fe2f8.CornerRadius = UDim.new(0, 8);
                fe2f8.Parent = e5023b8
            elseif not abee136fa and e407d455d then
                e407d455d:Destroy();
                e407d455d = nil;
                e5023b8 = nil
            end
        end;
        local function a053c2b(f634f17, faad3, a9bb2a9f04) d346b398[faad3] = a9bb2a9f04;
            d346b398[f634f17[1]] = a9bb2a9f04;
            if f634f17[1] == "follow" then
                d346b398.followKws = f634f17[3]
            end;
            if f634f17[1] == "rad" then
                pcall(c3092, a9bb2a9f04)
            end;
            if f634f17[1] == "fps" then
                pcall(bd01ac2, a9bb2a9f04)
            end;
            if f634f17[1] == "aim" then
                bb959047 = a9bb2a9f04
            end;
            if f634f17[1] == "pinfo" then
                pcall(e26c628c, cfbbbd6ed(faad3), a9bb2a9f04)
            end;
            if f634f17[1] == "vis" or f634f17[1] == "nm" or f634f17[1] == "mon" or f634f17[1] == "itm" or f634f17[1] == "itm2" or f634f17[1] == "itm3" or f634f17[1] == "itm4" or f634f17[1] == "itm5" then
                pcall(e39358)
            end;
            if f634f17[1] == "fly" and a9bb2a9f04 then
                pcall(function()
                    local d82d4f10, ece7e44 = d5185cd();
                    if ece7e44 then
                        f7cebd2 = Instance.new("BodyVelocity");
                        f7cebd2.MaxForce = Vector3.new(1000000000, 1000000000, 1000000000);
                        f7cebd2.Velocity = Vector3.zero;
                        f7cebd2.Parent = ece7e44
                    end
                end)
            end
        end;
        local function fc43dc(d09a3, fc96227808)
            local de1b22954 =(f796b0f02[d09a3[1]] == true) or(f796b0f02["#" .. tostring(fc96227808)] == true);
            if d09a3[1] == "anti" then
                de1b22954 = true
            end;
            pcall(function() a70ab74(fc96227808):Toggle({Title = d09a3[2], Value = de1b22954, Callback = function(c6b3c03a) d346b398[fc96227808] = c6b3c03a;
                    if d09a3[1] == "dmg" or d09a3[1] == "rate" or d09a3[1] == "atk" or d09a3[1] == "anti" or d09a3[1] == "slow" or d09a3[1] == "follow" or d09a3[1] == "luck" or d09a3[1] == "power" or d09a3[1] == "afk" or d09a3[1] == "scan" or d09a3[1] == "anm" or d09a3[1] == "invis" or d09a3[1] == "infjump" or d09a3[1] == "alert" or d09a3[1] == "chat" or d09a3[1] == "fps" or d09a3[1] == "nomad" or d09a3[1] == "aura" or d09a3[1] == "dodge" or d09a3[1] == "noc" or d09a3[1] == "god" or d09a3[1] == "heal" or d09a3[1] == "qte" or d09a3[1] == "fly" then
                        d346b398[d09a3[1]] = c6b3c03a
                    end;
                    if d09a3[1] == "infjump" then
                        d346b398.inf = c6b3c03a
                    end;
                    if d09a3[1] == "hitter" or d09a3[1] == "hitinfo" then
                        d346b398[d09a3[1]] = c6b3c03a
                    end;
                    if d09a3[1] == "follow" then
                        d346b398.followKws = d09a3[3]
                    end;
                    if d09a3[1] == "fps" then
                        pcall(bd01ac2, c6b3c03a)
                    end;
                    if d09a3[1] == "rad" then
                        c3092(c6b3c03a)
                    end;
                    if d09a3[1] == "aim" then
                        bb959047 = c6b3c03a
                    end;
                    if d09a3[1] == "noc" and not c6b3c03a then
                        pcall(function()
                            local c5e1a = fbc10b8ef2.Character;
                            if c5e1a then
                                for f149f11d, a50b8359 in ipairs(c5e1a:GetDescendants()) do
                                    if a50b8359:IsA("BasePart") then
                                        a50b8359.CanCollide = true
                                    end
                                end
                            end
                        end)
                    end;
                    if d09a3[1] == "night" then
                        local c8d07d = game:GetService("Lighting");
                        if c6b3c03a then
                            abac7e3e = {B = c8d07d.Brightness, C = c8d07d.ClockTime, A = c8d07d.Ambient};
                            c8d07d.Brightness = 3;
                            c8d07d.ClockTime = 14;
                            c8d07d.Ambient = Color3.fromRGB(150, 150, 150)
                        elseif abac7e3e then
                            c8d07d.Brightness = abac7e3e.B;
                            c8d07d.ClockTime = abac7e3e.C;
                            c8d07d.Ambient = abac7e3e.A;
                            abac7e3e = nil
                        end
                    end;
                    if d09a3[1] == "fly" then
                        local f2bd5cf31b, a5711 = d5185cd();
                        if c6b3c03a and a5711 then
                            if f7cebd2 then
                                f7cebd2:Destroy()
                            end;
                            f7cebd2 = Instance.new("BodyVelocity");
                            f7cebd2.MaxForce = Vector3.new(1000000000, 1000000000, 1000000000);
                            f7cebd2.Velocity = Vector3.zero;
                            f7cebd2.Parent = a5711
                        elseif f7cebd2 then
                            f7cebd2:Destroy();
                            f7cebd2 = nil
                        end
                    end;
                    if d09a3[1] == "vis" or d09a3[1] == "nm" or d09a3[1] == "mon" or d09a3[1] == "itm" or d09a3[1] == "itm2" or d09a3[1] == "itm3" or d09a3[1] == "itm4" or d09a3[1] == "itm5" then
                        e39358()
                    end
                end})
            end);
            if de1b22954 then
                pcall(a053c2b, d09a3, fc96227808, true)
            end
        end;
        for a473551, cfb307 in ipairs(bedece90) do
            local a0c6dc0 = cfb307[1];
            if a0c6dc0 == "spd" then
                pcall(function() a70ab74(a473551):Slider({Title = cfb307[2], Value = 16, Min = 16, Max = 160, Callback = function(a8d7ff7) d346b398.spdVal = a8d7ff7;
                        local e2c3ce4cb8 = d5185cd();
                        if e2c3ce4cb8 then
                            e2c3ce4cb8.WalkSpeed = a8d7ff7
                        end
                    end})
                end)
            elseif a0c6dc0 == "jmp" then
                pcall(function() a70ab74(a473551):Slider({Title = cfb307[2], Value = 50, Min = 30, Max = 200, Callback = function(b7504)
                        local a1b087 = d5185cd();
                        if a1b087 then
                            a1b087.UseJumpPower = true;
                            a1b087.JumpPower = b7504
                        end
                    end})
                end)
            elseif a0c6dc0 == "tpp" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = ab0f0805})
                end)
            elseif a0c6dc0 == "tpo" or a0c6dc0 == "tpo2" or a0c6dc0 == "tpo3" or a0c6dc0 == "tpo4" or a0c6dc0 == "tpo5" or a0c6dc0 == "tpo6" or a0c6dc0 == "tpo7" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = function()
                        if not bafbd6db() then
                            return
                        end;
                        local d977b26 = d74da10(cfb307[3]);
                        local cb1b07226, fe44606cb = d5185cd();
                        if d977b26 and fe44606cb then
                            c7bf77ef23(d977b26.Position);
                            fe44606cb.CFrame = CFrame.new(d977b26.Position + Vector3.new(0, 4, 0))
                        end
                    end})
                end)
            elseif a0c6dc0 == "save" then
                pcall(function() a70ab74(a473551):Button({Title = "记住当前位置", Callback = function()
                        local c0e0d122a, a443f = d5185cd();
                        if a443f then
                            b128239a0 = a443f.CFrame
                        end
                    end});
                    a70ab74(a473551):Button({Title = "回到记住的点", Callback = function()
                        local b7f50c, e2bfb0db = d5185cd();
                        if e2bfb0db and b128239a0 then
                            e2bfb0db.CFrame = b128239a0
                        end
                    end})
                end)
            elseif a0c6dc0 == "bank" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = function() task.spawn(function()
                            local d95cc = workspace:FindFirstChild("Local");
                            d95cc = d95cc and d95cc:FindFirstChild("Gizmos");
                            d95cc = d95cc and d95cc:FindFirstChild("White");
                            local c8cd1 = d95cc and d95cc:FindFirstChild("MainBankCash");
                            local e4aae24d9 = c8cd1 and(c8cd1.PrimaryPart or c8cd1:FindFirstChildWhichIsA("BasePart", true));
                            if not e4aae24d9 then
                                e1260f("没找到银行钱堆，可能已经被人拿走了", 4);
                                return
                            end;
                            aa3ec909(e4aae24d9.Position);
                            local bd82099bdf = os.clock();
                            while os.clock() - bd82099bdf < 20 do
                                local c3510d27, f5f0211a6, f6daa231 = d5185cd();
                                if not f6daa231 or not e4aae24d9.Parent then
                                    break
                                end;
                                if(f6daa231.Position - e4aae24d9.Position).Magnitude < 10 and a79c725 then
                                    pcall(function() a79c725:SendKeyEvent(true, Enum.KeyCode.E, false, game);
                                        task.wait(0.06);
                                        a79c725:SendKeyEvent(false, Enum.KeyCode.E, false, game)
                                    end)
                                end;
                                task.wait(0.5)
                            end
                        end)
                    end})
                end)
            elseif a0c6dc0 == "reg" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = function() task.spawn(function()
                            local ba2a61d = workspace:FindFirstChild("Local");
                            ba2a61d = ba2a61d and ba2a61d:FindFirstChild("Gizmos");
                            ba2a61d = ba2a61d and ba2a61d:FindFirstChild("White");
                            if not ba2a61d then
                                e1260f("没找到收银机目录", 4);
                                return
                            end;
                            local function b8c8d3cd(b9eee)
                                if b9eee:IsA("BasePart") then
                                    return b9eee
                                end;
                                return b9eee:FindFirstChildWhichIsA("BasePart", true)
                            end;
                            for f003208953 = 1, 12 do
                                local f0ec7f918, d5e1089a, d2d0d2d = d5185cd();
                                if not d2d0d2d then
                                    break
                                end;
                                local d2dadd4, c640f71ef = nil, math.huge;
                                for ca3e2323, e509663 in ipairs(ba2a61d:GetChildren()) do
                                    if e509663:GetAttribute("gizmoType") == "Register" then
                                        local f0900859b5 = b8c8d3cd(e509663);
                                        if f0900859b5 then
                                            local de66ab =(d2d0d2d.Position - f0900859b5.Position).Magnitude;
                                            if de66ab < c640f71ef then
                                                d2dadd4, c640f71ef = f0900859b5, de66ab
                                            end
                                        end
                                    end
                                end;
                                if not d2dadd4 then
                                    break
                                end;
                                aa3ec909(d2dadd4.Position);
                                local d3285 = os.clock();
                                while os.clock() - d3285 < 6 do
                                    local b066e3, fd26e0200, a708c = d5185cd();
                                    if not a708c or not d2dadd4.Parent then
                                        break
                                    end;
                                    if(a708c.Position - d2dadd4.Position).Magnitude < 10 and a79c725 then
                                        pcall(function() a79c725:SendKeyEvent(true, Enum.KeyCode.E, false, game);
                                            task.wait(0.06);
                                            a79c725:SendKeyEvent(false, Enum.KeyCode.E, false, game)
                                        end)
                                    end;
                                    if d2dadd4:GetAttribute("gizmoType") ~= "Register" then
                                        break
                                    end;
                                    task.wait(0.5)
                                end
                            end
                        end)
                    end})
                end)
            elseif a0c6dc0 == "sit" then
                pcall(function()
                    local e0a53b64 = cfb307[3] and cfb307[3].p;
                    a70ab74(a473551):Button({Title = cfb307[2], Callback = function()
                        if not bafbd6db() then
                            return
                        end;
                        local fdbdd2e7, c0f32d9a0 = d5185cd();
                        if c0f32d9a0 and e0a53b64 then
                            aa3ec909(Vector3.new(e0a53b64[1], e0a53b64[2], e0a53b64[3]))
                        end
                    end})
                end)
            elseif a0c6dc0 == "qte" or a0c6dc0 == "hop" then
                pcall(function() a70ab74(a473551):Toggle({Title = cfb307[2], Value = false, Callback = function(bfbadc2e) d346b398[a473551] = bfbadc2e;
                        if cfb307[1] == "hop" and bfbadc2e then
                            a160dd1();
                            d346b398[a473551] = false
                        end
                    end})
                end)
            elseif a0c6dc0 == "cosHat" or a0c6dc0 == "cosTrail" or a0c6dc0 == "cosGlow" or a0c6dc0 == "cosRing" then
                pcall(function() a70ab74(a473551):Toggle({Title = cfb307[2], Value = false, Callback = function(de8dd3910) d346b398[cfb307[1]] = de8dd3910;
                        d346b398[a473551] = de8dd3910;
                        d96cd5f78()
                    end})
                end)
            elseif a0c6dc0 == "env" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = function()
                        local ff379c = "未知";
                        pcall(function()
                            if type(identifyexecutor) == "function" then
                                ff379c = tostring(identifyexecutor())
                            end
                        end);
                        local f96ec6 = tonumber(fbc10b8ef2.AccountAge);
                        e1260f("注入器：" .. ff379c .. " | 账号：" .. tostring(f96ec6 or "?") .. " 天 | 服：" .. string.sub(tostring(game.JobId), 1, 8) .. " | 在线：" .. tostring(# b5ec5fdc50:GetPlayers()
                            ), 8)
                    end})
                end)
            elseif a0c6dc0 == "upd" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = b0605d2063})
                end)
            elseif a0c6dc0 == "pull" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = bea2c9cfc6})
                end)
            elseif a0c6dc0 == "re" then
                pcall(function() a70ab74(a473551):Button({Title = cfb307[2], Callback = ed467})
                end)
            else
                fc43dc(cfb307, a473551)
            end
        end;
        pcall(function() a75763ada:Button({Title = "全部关掉（恢复原样）", Callback = function()
                for d6b807 = 1, # bedece90 do
                    d346b398[d6b807] = false
                end;
                bb959047 = false;
                c3092(false);
                if f7cebd2 then
                    f7cebd2:Destroy();
                    f7cebd2 = nil
                end;
                bb5be9f();
                pcall(e6718d507, false)
            end})
        end);
        local function becb335() pcall(function()
                for b60416, f16c0ca in ipairs({d18e577000, e72f4, e407d455d}) do
                    if f16c0ca then
                        f16c0ca.Name = "S" .. tostring(math.random(100000, 999999))
                    end
                end;
                local c9ea1df62c = fbc10b8ef2:FindFirstChildOfClass("PlayerGui");
                if c9ea1df62c then
                    for dd8bd4432d, ed2ec8300b in ipairs(c9ea1df62c:GetChildren()) do
                        if ed2ec8300b:IsA("ScreenGui") and string.sub(ed2ec8300b.Name, 1, 5) == "XJHUB" then
                            ed2ec8300b.Name = "S" .. tostring(math.random(100000, 999999))
                        end
                    end
                end
            end);
            e1260f("界面名称已随机化", 3)
        end;
        local function cd67114e2() d8b19 = false;
            local b44285 = {};
            for b2fb0ed in pairs(d346b398) do
                b44285[# b44285 + 1] = b2fb0ed
            end;
            for f75ca52, cb6477d52e in ipairs(b44285) do
                if type(cb6477d52e) == "number" then
                    d346b398[cb6477d52e] = false
                elseif cb6477d52e ~= "spdVal" and cb6477d52e ~= "followKws" then
                    d346b398[cb6477d52e] = false
                end
            end;
            if f7cebd2 then
                f7cebd2:Destroy();
                f7cebd2 = nil
            end;
            pcall(bb5be9f);
            pcall(e6718d507, false);
            c3092(false);
            bb959047 = false;
            pcall(function()
                if e72f4 then
                    bd01ac2(false)
                end
            end);
            pcall(function()
                local f1a7d = d5185cd();
                if f1a7d then
                    f1a7d.WalkSpeed = 16;
                    f1a7d.UseJumpPower = true;
                    f1a7d.JumpPower = 50
                end
            end);
            e1260f("安全模式：高风险功能已全部关闭", 4)
        end;
        b23e99b02e = "";
        pcall(function() game:GetService("GuiService").ErrorMessageChanged:Connect(function() pcall(function() b23e99b02e = tostring(game:GetService("GuiService")
            .ErrorMessage)
                end);
                if eeae394d90 then
                    d21a1fa86();
                    pcall(function()
                        local a89aa97 = game:GetService("TeleportService");
                        local fd3a5f = pcall(function() a89aa97:TeleportToPlaceInstance(game.PlaceId, game.JobId, fbc10b8ef2)
                        end);
                        if not fd3a5f then
                            a89aa97:Teleport(game.PlaceId, fbc10b8ef2)
                        end
                    end)
                end
            end)
        end);
        task.spawn(function()
            local e3b8e076, e7b44589 = nil, 0;
            while true do
                task.wait(0.2);
                local a863d27d8 = d5185cd();
                if a863d27d8 then
                    if e3b8e076 and a863d27d8.Health < e3b8e076 - 1 then
                        local a0b144e1 = math.floor(e3b8e076 - a863d27d8.Health);
                        if d346b398.hitinfo then
                            pcall(function() e1260f("被打了，掉了 " .. tostring(a0b144e1) .. " 血", 3)
                            end)
                        end;
                        if d346b398.hitter and os.clock() - e7b44589 > 1 then
                            e7b44589 = os.clock();
                            pcall(function()
                                local d23743, adc503 = d5185cd();
                                if not adc503 then
                                    return
                                end;
                                local f66ea3, f25b910 = nil, 15;
                                for cb28837a, b464205 in ipairs(b5ec5fdc50:GetPlayers()) do
                                    if b464205 ~= fbc10b8ef2 and b464205.Character then
                                        local ddda2dc1ef = b464205.Character:FindFirstChild("HumanoidRootPart");
                                        if ddda2dc1ef then
                                            local ed2ce =(ddda2dc1ef.Position - adc503.Position).Magnitude;
                                            if ed2ce < f25b910 then
                                                f66ea3, f25b910 = ddda2dc1ef, ed2ce
                                            end
                                        end
                                    end
                                end;
                                if f66ea3 then
                                    f957b.CFrame = CFrame.lookAt(f957b.CFrame.Position, f66ea3.Position);
                                    local cd2cc7b = fbc10b8ef2.Character and fbc10b8ef2.Character:FindFirstChildOfClass("Tool");
                                    if cd2cc7b then
                                        cd2cc7b:Activate()
                                    end
                                end
                            end)
                        end
                    end;
                    e3b8e076 = a863d27d8.Health
                else
                    e3b8e076 = nil
                end
            end
        end);
        pcall(function() b7a65c();
            c111b0()
        end);
        task.spawn(function()
            local e926f0b = 0;
            pcall(function() game:GetService("RunService").RenderStepped:Connect(function() e926f0b = e926f0b + 1
                end)
            end);
            local ae526, d3a9602 = 0, 0;
            while true do
                task.wait(1);
                c5e21 = e926f0b;
                e926f0b = 0;
                if c6f3ae2a and c5e21 < 28 then
                    ae526 = ae526 + 1;
                    d3a9602 = 0
                elseif c5e21 > 48 then
                    d3a9602 = d3a9602 + 1;
                    ae526 = 0
                else
                    ae526, d3a9602 = 0, 0
                end;
                if ae526 >= 3 and not a6fe9158bf then
                    a6fe9158bf = true;
                    pcall(ae4535);
                    pcall(function() e1260f("帧率掉到 " .. tostring(c5e21) .. "，已只保留近处描边，功能全开没关", 5)
                    end)
                elseif d3a9602 >= 6 and a6fe9158bf then
                    a6fe9158bf = false;
                    pcall(caea16b95);
                    pcall(function() e1260f("帧率回来了，画质已调回标准", 4)
                    end)
                end;
                if df5293 > 0 and(os.clock() - df5293) > 45 then
                    f1836f13f = 0;
                    df5293 = 0
                end;
                if cf39c01c then
                    pcall(function()
                        local d532dfd = "?";
                        pcall(function() d532dfd = tostring(math.floor(game:GetService("Stats"):GetTotalMemoryUsageMb()))
                        end);
                        cf39c01c.Text = "XJHUB | FPS " .. tostring(c5e21) .. " | 内存 " .. d532dfd .. "MB | 报错 " .. tostring(f1836f13f)
                    end)
                end
            end
        end);
        local b44e0 = nil;
        pcall(function() b44e0 = f3a7a:Tab({Title = "防护", Icon = "shield", Locked = false})
        end);
        if b44e0 then
            pcall(function() b44e0:Toggle({Title = "操作随机抖动", Value = true, Callback = function(d97c9079) fb230 = d97c9079
                end});
                b44e0:Toggle({Title = "传送冷却（3 秒）", Value = true, Callback = function(ad8d09) e260dcb8 = ad8d09 and 3 or 0
                end});
                b44e0:Toggle({Title = "稳定模式（省性能防卡）", Value = true, Callback = function(c630a2) e87c7de1 = c630a2;
                    e1260f(c630a2 and "稳定模式已开，扫描降频，低配也顺" or "稳定模式已关，扫描拉满，性能好的机器用", 4)
                end});
                b44e0:Button({Title = "低配模式（只留描边）", Callback = function() pcall(ae4535);
                    e1260f("低配模式：已关闭多余描边，只留玩家描边", 4)
                end});
                b44e0:Toggle({Title = "帧率守护（低于28帧自动降画质）", Value = true, Callback = function(d11dfd9cdc) c6f3ae2a = d11dfd9cdc;
                    if not d11dfd9cdc then
                        a6fe9158bf = false;
                        pcall(caea16b95)
                    end
                end});
                b44e0:Toggle({Title = "性能监视（左下角显示FPS内存报错）", Value = true, Callback = function(b2c6bd) ca1375(b2c6bd)
                end});
                b44e0:Button({Title = "回到标准画质", Callback = function() a6fe9158bf = false;
                    pcall(caea16b95);
                    e1260f("已恢复标准画质", 3)
                end});
                b44e0:Button({Title = "隐藏界面名称", Callback = becb335});
                b44e0:Toggle({Title = "断线自动重连", Value = true, Callback = function(f9d76c) eeae394d90 = f9d76c
                end});
                b44e0:Toggle({Title = "反挂机微动（3~6 分钟）", Value = true, Callback = function(d6eb2714) d8b19 = d6eb2714
                end});
                b44e0:Toggle({Title = "掉线自动续做任务", Value = true, Callback = function(a23d4) e854332f9 = a23d4;
                    if a23d4 then
                        d21a1fa86()
                    end
                end});
                b44e0:Button({Title = "保存当前任务", Callback = d21a1fa86});
                b44e0:Button({Title = "隐藏自身名字", Callback = aea20d3166});
                b44e0:Button({Title = "现在微动一下", Callback = function() fa9a73 = os.clock() + math.random(180, 360);
                    cd50a04e79()
                end});
                b44e0:Button({Title = "安全模式（关掉高风险）", Callback = cd67114e2});
                b44e0:Paragraph({Title = "说明", Desc = "这里做的是行为层防护：随机抖动、传送冷却、界面改名、防挂机、掉线重连和续做任务，用来降低被游戏脚本和管理员判定异常的概率。客户端反作弊在执行器层，脚本没有权限，做不了绕过。", Image = "info",
                    ImageSize = 28})
            end)
        end;
        pcall(function() a75763ada:Paragraph({Title = "说明", Desc = "上面这些就是《通缉》的全部功能；点下面这个按钮可以一键全部关掉恢复原样。", Image = "info", ImageSize = 28})
        end)
    end)
end;
function InstallWantedTab(f81a9, f7b677e2b)
    local e76b9 =(type(getgenv) == "function" and getgenv()) or _G;
    local f43ec = game:GetService("Players");
    local f7f0f5b3e5 = game:GetService("HttpService");
    local e8e271b61 = "";
    local f5f33 = "";
    pcall(function() f5f33 = tostring(game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name)
    end);
    local function fbdc88(c97670, fa0fba1)
        return nil
    end;
    local function bdef6f3a(c64c6f7, a33e935) pcall(function()
            if type(c64c6f7.SetDesc) == "function" then
                c64c6f7:SetDesc(a33e935);
                return
            end;
            if type(c64c6f7.Set) == "function" then
                c64c6f7:Set({Desc = a33e935})
            end
        end)
    end;
    if not(tostring(game.PlaceId) == "14438406081" or string.find(tostring(f5f33), "通缉") or string.find(string.lower(tostring(f5f33)), "wanted")) then
        return
    end;
    local ba1b8 = f81a9:Tab({Title = "地图与计时", Icon = "map", Locked = false});
    ba1b8:Paragraph({Title = "当前游戏", Desc = tostring(f5f33 ~= "" and f5f33 or "未知") .. "  |  PlaceId " .. tostring(game.PlaceId), Image = "gamepad-2", ImageSize = 30}
        );
    local c2ed1 = ba1b8:Paragraph({Title = "服务器", Desc = "读取中...", Image = "users", ImageSize = 28});
    local d71e7 = ba1b8:Paragraph({Title = "同脚本在线", Desc = "点下面刷新", Image = "radar", ImageSize = 28});
    local b3934 = ba1b8:Paragraph({Title = "最新公告", Desc = "暂无", Image = "megaphone", ImageSize = 28});
    local function eea36e02bf()
        local a438fdde = 0;
        for dfeb82dd72, ee44c567e in ipairs(f43ec:GetPlayers()) do
            a438fdde = a438fdde + 1
        end;
        local ab74c0c5 = f43ec.LocalPlayer;
        local ef7bbe = ab74c0c5 and tostring(ab74c0c5.Name) or "?";
        bdef6f3a(c2ed1, "玩家 " .. tostring(a438fdde) .. " 人 | 我是 " .. ef7bbe);
        bdef6f3a(d71e7, "本服只有你一个");
        bdef6f3a(b3934, "暂无")
    end;
    ba1b8:Button({Title = "刷新服务器信息", Icon = "refresh-cw", Callback = function() eea36e02bf();
        e1260f("已刷新")
    end});
    ba1b8:Toggle({Title = "每 30 秒自动刷新", Default = true, Callback = function(d9a516) e76b9.__XJHUB_WT_AUTO = d9a516
    end});
    ba1b8:Divider();
    ba1b8:Paragraph({Title = "开局兑换码", Desc = "WANTED 送开局资金 | DEVV 送开局资金 | UZI 送初始武器", Image = "gift", ImageSize = 28});
    ba1b8:Button({Title = "复制兑换码", Icon = "copy", Callback = function()
        local b2e223ac1 = pcall(function() setclipboard("WANTED DEVV UZI")
        end);
        e1260f(b2e223ac1 and "兑换码已复制，进游戏按顺序兑" or "复制失败")
    end});
    ba1b8:Paragraph({Title = "最快赚钱路线", Desc = "C4 炸小银行和 ATM → B先生卖赃 → 黑市买电锯 → 普通银行电梯口放 C4 → 拿三个黄金 → 码头买钻机 → B先生再卖 → 珠宝店放钻机 → 写字楼 → 回珠宝店收钻机 → 抽奖 → 回 B先生卖 → 循环",
        Image = "banknote", ImageSize = 28});
    ba1b8:Paragraph({Title = "四个阵营", Desc = "平民：不能被打 | 罪犯：犯罪升星，三星被通缉 | 警察：抓人拿赏金，每 8 分钟发工资 | 辛迪加：帮派互殴，警察照样能抓", Image = "shield", ImageSize = 28});
    ba1b8:Paragraph({Title = "钻机提醒", Desc = "钻机放好后按下面计时，到点会弹通知，别白等", Image = "timer", ImageSize = 28});
    local f21f566579 = ba1b8:Paragraph({Title = "计时器", Desc = "未启动", Image = "timer", ImageSize = 28});
    local function d59daea5(b9f8a, b605ec72) e76b9.__XJHUB_WT_TIMER = b605ec72 .. tostring(math.random(1, 999));
        local db423c = e76b9.__XJHUB_WT_TIMER;
        task.spawn(function()
            local d5400 = b9f8a;
            while d5400 > 0 and e76b9.__XJHUB_WT_TIMER == db423c do
                bdef6f3a(f21f566579, b605ec72 .. " 剩 " .. string.format("%d:%02d", math.floor(d5400 / 60), d5400 % 60));
                task.wait(1);
                d5400 = d5400 - 1
            end;
            if e76b9.__XJHUB_WT_TIMER == db423c then
                e76b9.__XJHUB_WT_TIMER = nil;
                bdef6f3a(f21f566579, b605ec72 .. " 到点");
                e1260f(b605ec72 .. " 到点了", 8)
            end
        end)
    end;
    ba1b8:Button({Title = "开始钻机计时 3 分钟", Icon = "timer", Callback = function() d59daea5(180, "钻机")
    end});
    ba1b8:Button({Title = "开始警察工资计时 8 分钟", Icon = "banknote", Callback = function() d59daea5(480, "发工资")
    end});
    ba1b8:Button({Title = "停止计时", Icon = "square", Callback = function() e76b9.__XJHUB_WT_TIMER = nil;
        bdef6f3a(f21f566579, "已停止")
    end});
    ba1b8:Divider();
    ba1b8:Button({Title = "复制本服链接（发给队友）", Icon = "link", Callback = function()
        local d389b8 = pcall(function() setclipboard("https://www.roblox.com/games/" .. tostring(game.PlaceId))
        end);
        e1260f(d389b8 and "链接已复制" or "复制失败")
    end});
    ba1b8:Button({Title = "性能优化", Icon = "zap", Callback = function() pcall(function()
            local c43d41fac9 = game:GetService("Lighting");
            c43d41fac9.GlobalShadows = false;
            local fe9147 = settings();
            fe9147.Rendering.QualityLevel = Enum.QualityLevel.Level01;
            fe9147.Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
        end);
        e1260f("已切低画质")
    end});
    ba1b8:Button({Title = "恢复默认画质", Icon = "rotate-ccw", Callback = function() pcall(function()
            local df63def067 = game:GetService("Lighting");
            df63def067.GlobalShadows = true;
            local e4e720 = settings();
            e4e720.Rendering.QualityLevel = Enum.QualityLevel.Level07
        end);
        e1260f("已恢复")
    end});
    ba1b8:Paragraph({Title = "说明", Desc = "本脚本只针对《通缉》。上一个页面是全部功能开关，这一页是地图路线、计时器和常用增强", Image = "info", ImageSize = 26});
    ba1b8:Divider();
    ba1b8:Button({Title = "列出玩家与阵营", Icon = "user", Callback = function()
        local d93104773 = e0fabd6db.Character;
        local ba16bd84df = d93104773 and d93104773:FindFirstChild("HumanoidRootPart");
        local b9cbbe = {};
        for ba4d1, a4c3d2 in ipairs(b5ec5fdc50:GetPlayers()) do
            local a5f100d = "-";
            pcall(function() a5f100d = tostring(a4c3d2.Team and a4c3d2.Team.Name or "-")
            end);
            local a526f = - 1;
            local fbc78 = a4c3d2.Character and a4c3d2.Character:FindFirstChild("HumanoidRootPart");
            if ba16bd84df and fbc78 then
                a526f = math.floor((fbc78.Position - ba16bd84df.Position).Magnitude)
            end;
            b9cbbe[# b9cbbe + 1] =(a4c3d2 == e0fabd6db and "[我] " or "") .. a4c3d2.Name .. "｜" .. a5f100d .. "｜" .. a526f .. "米"
        end;
        e1260f(table.concat(b9cbbe, "\n"), 9)
    end});
    ba1b8:Button({Title = "传送到最近通缉玩家", Icon = "crosshairs", Callback = function()
        local f38e9e = e0fabd6db.Character;
        local e795cede8 = f38e9e and f38e9e:FindFirstChild("HumanoidRootPart");
        if not e795cede8 then
            return
        end;
        local ec998adee, b7d440fdf = nil, math.huge;
        for e1f7b, dc3c8 in ipairs(b5ec5fdc50:GetPlayers()) do
            if dc3c8 ~= e0fabd6db and dc3c8.Character then
                local e591066 = 0;
                pcall(function() e591066 = tonumber(dc3c8:GetAttribute("WantedLevel") or dc3c8:GetAttribute("Wanted") or 0) or 0
                end);
                local e8342 = dc3c8.Character:FindFirstChild("HumanoidRootPart");
                if e591066 > 0 and e8342 then
                    local f46c5ad5 =(e8342.Position - e795cede8.Position).Magnitude;
                    if f46c5ad5 < b7d440fdf then
                        ec998adee, b7d440fdf = e8342, f46c5ad5
                    end
                end
            end
        end;
        if ec998adee then
            if tick() -(e76b9.__XJHUB_WT_CD or 0) < 0.6 then
                return
            end;
            e76b9.__XJHUB_WT_CD = tick();
            e795cede8.CFrame = ec998adee.CFrame + Vector3.new(0, 4, 0);
            e1260f("已到最近通缉玩家 " .. math.floor(b7d440fdf) .. " 米", 4)
        else
            e1260f("当前没人被通缉", 4)
        end
    end});
    ba1b8:Button({Title = "传送到最近警察", Icon = "shield", Callback = function()
        local ee86801 = e0fabd6db.Character;
        local e6e0da936a = ee86801 and ee86801:FindFirstChild("HumanoidRootPart");
        if not e6e0da936a then
            return
        end;
        local d11ed4e, cb4e5 = nil, math.huge;
        for f6b269, c4f4b32eb in ipairs(b5ec5fdc50:GetPlayers()) do
            if c4f4b32eb ~= e0fabd6db and c4f4b32eb.Character then
                local f6c7d6bc2 = "";
                pcall(function() f6c7d6bc2 = string.lower(tostring(c4f4b32eb.Team and c4f4b32eb.Team.Name or ""))
                end);
                if string.find(f6c7d6bc2, "police") or string.find(f6c7d6bc2, "cop") or string.find(f6c7d6bc2, "sheriff") then
                    local d0f3583 = c4f4b32eb.Character:FindFirstChild("HumanoidRootPart");
                    if d0f3583 then
                        local b860b637c =(d0f3583.Position - e6e0da936a.Position).Magnitude;
                        if b860b637c < cb4e5 then
                            d11ed4e, cb4e5 = d0f3583, b860b637c
                        end
                    end
                end
            end
        end;
        if d11ed4e then
            if tick() -(e76b9.__XJHUB_WT_CD or 0) < 0.6 then
                return
            end;
            e76b9.__XJHUB_WT_CD = tick();
            e6e0da936a.CFrame = d11ed4e.CFrame + Vector3.new(0, 4, 0);
            e1260f("已到最近警察 " .. math.floor(cb4e5) .. " 米", 4)
        else
            e1260f("本局没找到警察队", 4)
        end
    end});
    ba1b8:Button({Title = "记录当前点到点A", Icon = "tag", Callback = function()
        local f7f03 = e0fabd6db.Character;
        local c54f16c = f7f03 and f7f03:FindFirstChild("HumanoidRootPart");
        if c54f16c then
            e76b9.__XJHUB_WT_A = c54f16c.CFrame;
            e1260f("已记录点A", 3)
        end
    end});
    ba1b8:Button({Title = "回到点A", Icon = "rotate-ccw", Callback = function()
        local aca4200e = e0fabd6db.Character;
        local dbd6330 = aca4200e and aca4200e:FindFirstChild("HumanoidRootPart");
        if dbd6330 and e76b9.__XJHUB_WT_A then
            dbd6330.CFrame = e76b9.__XJHUB_WT_A;
            e1260f("已回点A", 3)
        else
            e1260f("还没记录点A", 3)
        end
    end});
    ba1b8:Button({Title = "下面这三项是通用增强", Icon = "sparkles", Callback = function() e1260f("往下滑：视野、移动、重生", 3)
    end});
    ba1b8:Slider({Title = "视距 FOV", Value = {Min = 70, Max = 120, Default = 70}, Step = 1, Callback = function(ef2a85) pcall(function() workspace.CurrentCamera.FieldOfView = ef2a85
        end)
    end});
    ba1b8:Slider({Title = "亮度", Value = {Min = 0, Max = 3, Default = 1}, Step = 0.1, Callback = function(f4cf7) pcall(function() game:GetService("Lighting").Brightness = f4cf7
        end)
    end});
    ba1b8:Toggle({Title = "自动重生", Default = false, Callback = function(b1aa02b4) e76b9.__XJHUB_WT_RESPAWN = b1aa02b4;
        if b1aa02b4 and not e76b9.__XJHUB_WT_RESPAWN_LOOP then
            e76b9.__XJHUB_WT_RESPAWN_LOOP = true;
            task.spawn(function()
                while e76b9.__XJHUB_WT_RESPAWN_LOOP do
                    task.wait(1);
                    if e76b9.__XJHUB_WT_RESPAWN then
                        local a3791, c4eac5d = pcall(function()
                            local ee650ba077 = e0fabd6db.Character;
                            return ee650ba077 and ee650ba077:FindFirstChildOfClass("Humanoid")
                        end);
                        if not c4eac5d or c4eac5d.Health <= 0 then
                            pcall(function() e0fabd6db:LoadCharacter()
                            end)
                        end
                    end
                end
            end)
        end
    end});
    e76b9.__XJHUB_WT_AUTO = true;
    e76b9.__XJHUB_WT_LOOP = true;
    task.spawn(function()
        while e76b9.__XJHUB_WT_LOOP do
            if e76b9.__XJHUB_WT_AUTO then
                pcall(eea36e02bf)
            end;
            task.wait(30)
        end
    end);
    eea36e02bf()
end;
local e95b8f;
do
    local e201de3 = game:GetService("Players");
    local ff50cbc351 = game:GetService("HttpService");
    local b1411b4e = "";
    local fd7616e = tostring(game.PlaceId);
    local d7762e8 = "";
    pcall(function() d7762e8 = tostring(game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name)
    end);
    local function c527e9569b(ece4e1fd, a0a90)
        return nil
    end;
    e95b8f = {};
    e95b8f.place = tostring(game.PlaceId);
    e95b8f.placeName = "";
    e95b8f.post = function() return nil end;
    e95b8f.route = function() return false end;
    e95b8f.loop = function() end
end;
cbf80cdfb1 = function()
    local ff0f7fd6e0 =(type(getgenv) == "function" and getgenv()) or _G;
    if ff0f7fd6e0.__XJHUBMERGED then
        local f9old = ff0f7fd6e0.__XJHUBWIN;
        local f9ok = pcall(function()
            if type(f9old) == "table" and type(f9old.Open) == "function" then
                f9old:Open()
                return
            end;
            if type(f9old) == "table" and type(f9old.Toggle) == "function" then
                f9old:Toggle()
            end
        end);
        if not f9ok or type(f9old) ~= "table" then
            ff0f7fd6e0.__XJHUBMERGED = false;
            ff0f7fd6e0.__XJHUBWIN = nil
        else
            e1260f("面板已重新打开");
            return
        end
    end;
    ff0f7fd6e0.__XJHUBMERGED = true;
    local d2ab34d9a = tostring((ce408912f5 and ce408912f5.SCRIPT_NAME) or "");
    if tostring(game.PlaceId) ~= "14438406081" then
        e1260f("本脚本只支持《通缉》，当前 PlaceId " .. tostring(game.PlaceId), 8);
        return
    end;
    local a4896 = nil;
    pcall(function()
        local a2716483b = Instance.new("ScreenGui");
        a2716483b.Name = "WTLoadSplash";
        a2716483b.IgnoreGuiInset = true;
        a2716483b.ResetOnSpawn = false;
        local aec8f8 = Instance.new("Frame");
        aec8f8.Size = UDim2.new(0, 210, 0, 34);
        aec8f8.Position = UDim2.new(1, - 226, 1, - 50);
        aec8f8.BackgroundColor3 = Color3.fromRGB(11, 20, 33);
        aec8f8.BackgroundTransparency = 0.15;
        aec8f8.BorderSizePixel = 0;
        local d5256a8eb8 = Instance.new("UICorner");
        d5256a8eb8.CornerRadius = UDim.new(0, 8);
        d5256a8eb8.Parent = aec8f8;
        local a36aaaa = Instance.new("TextLabel");
        a36aaaa.Size = UDim2.new(1, - 16, 1, 0);
        a36aaaa.Position = UDim2.new(0, 8, 0, 0);
        a36aaaa.BackgroundTransparency = 1;
        a36aaaa.TextColor3 = Color3.fromRGB(116, 229, 244);
        a36aaaa.Font = Enum.Font.GothamBold;
        a36aaaa.TextSize = 14;
        a36aaaa.TextXAlignment = Enum.TextXAlignment.Left;
        a36aaaa.Text = "XJHUB 正在加载…";
        a36aaaa.Parent = aec8f8;
        aec8f8.Parent = a2716483b;
        local f8f0e1f0 = nil;
        pcall(function()
            if type(gethui) == "function" then
                f8f0e1f0 = gethui()
            end
        end);
        a2716483b.Parent = f8f0e1f0 or game:GetService("CoreGui");
        a4896 = a2716483b
    end);
    local d29a6c6, aa7a2fcecd = false, nil;
    local d9aac4ef = "XJHUB/cache/windui.lua";
    local f4c3be1 = nil;
    pcall(function()
        if isfile and isfile(d9aac4ef) and readfile then
            local b3d5e8571, b1892812 = pcall(readfile, d9aac4ef);
            if b3d5e8571 and type(b1892812) == "string" and # b1892812 > 20000 then
                f4c3be1 = b1892812
            end
        end
    end);
    if not f4c3be1 then
        local e14675, dc9bb9d5 = {}, {};
        for e9d9f85 = 1, 4 do
            task.spawn(function()
                local e466d5, aaa8ca24 = pcall(function()
                    return game:HttpGet("https://xiaodaili.top/nfapi/lib/windui_p" .. tostring(e9d9f85) .. ".lua", true)
                end);
                if e466d5 and type(aaa8ca24) == "string" and # aaa8ca24 > 1000 then
                    e14675[e9d9f85] = aaa8ca24
                end;
                dc9bb9d5[e9d9f85] = true
            end)
        end;
        local e160c7 = os.clock();
        while os.clock() - e160c7 < 22 do
            local cc740ff5ed = true;
            for d790c8d204 = 1, 4 do
                if not dc9bb9d5[d790c8d204] then
                    cc740ff5ed = false
                end
            end;
            if cc740ff5ed then
                break
            end;
            task.wait(0.04)
        end;
        local ebd099 = true;
        for fccc3d90c9 = 1, 4 do
            if type(e14675[fccc3d90c9]) ~= "string" then
                ebd099 = false
            end
        end;
        if ebd099 then
            f4c3be1 = e14675[1] .. e14675[2] .. e14675[3] .. e14675[4]
        end;
        if not f4c3be1 then
            local eb6b066, d0624 = pcall(function()
                return game:HttpGet(c36a78d8[1], true)
            end);
            if eb6b066 and type(d0624) == "string" and # d0624 > 20000 then
                f4c3be1 = d0624
            end
        end;
        if f4c3be1 then
            pcall(function()
                if writefile then
                    if isfolder and not isfolder("XJHUB/cache") then
                        makefolder("XJHUB/cache")
                    end;
                    writefile(d9aac4ef, f4c3be1)
                end
            end)
        end
    end;
    if type(f4c3be1) == "string" and # f4c3be1 > 20000 then
        local c7b49, d67882b = pcall(function()
            return loadstring(f4c3be1)()
        end);
        if c7b49 and type(d67882b) == "table" then
            d29a6c6, aa7a2fcecd = true, d67882b;
            f1576c625 = "local-cache"
        end
    end;
    if not d29a6c6 then
        for ad695, e4e96 in ipairs(c36a78d8) do
            local b14a2640, ead34402 = pcall(function()
                return game:HttpGet(e4e96, true)
            end);
            if b14a2640 and type(ead34402) == "string" and # ead34402 > 20000 then
                local f27344b2, ce847 = pcall(function()
                    return loadstring(ead34402)()
                end);
                if f27344b2 and type(ce847) == "table" then
                    d29a6c6, aa7a2fcecd = true, ce847;
                    f1576c625 = e4e96;
                    break
                end
            end
        end
    end;
    if not d29a6c6 or type(aa7a2fcecd) ~= "table" then
        ff0f7fd6e0.__XJHUBMERGED = false;
        e1260f("界面库加载失败，检查网络后重新执行");
        return
    end;
    local f0bffbc3;
    local c392f2d3 = {e612101b6, e0fabd6db:WaitForChild("PlayerGui")};
    pcall(function()
        if type(gethui) == "function" then
            local bbeed45 = gethui();
            if typeof(bbeed45) == "Instance" and bbeed45 ~= e612101b6 and bbeed45 ~= e0fabd6db:WaitForChild("PlayerGui") then
                table.insert(c392f2d3, bbeed45)
            end
        end
    end);
    local ed542 = {};
    for f86bdd, f84d751de2 in ipairs(c392f2d3) do
        table.insert(ed542, e659c65e0(f84d751de2))
    end;
    local f9cam = workspace.CurrentCamera;
    local f9vp = (f9cam and f9cam.ViewportSize) or Vector2.new(1280, 720);
    if f9vp.X < 1 or f9vp.Y < 1 then
        f9vp = Vector2.new(1280, 720)
    end;
    local f9touch = false;
    pcall(function() f9touch = (d0bfe805.TouchEnabled and not d0bfe805.KeyboardEnabled) end);
    local f9pad = f9touch and 10 or 40;
    local f9w = math.floor(math.clamp(f9vp.X - f9pad * 2, 320, 1600));
    local f9h = math.floor(math.clamp(f9vp.Y - f9pad * 2, 260, 1000));
    local f9side = math.floor(math.clamp(f9w * 0.28, 132, 200));
    local e56a68a9, bd2a3ac7 = pcall(function() f0bffbc3 = aa7a2fcecd:CreateWindow({Title = a22e1a0a6, Icon = "zap", IconTransparency = 0.5, IconThemed = true,
        Author = db902462, Folder = "XJHUB", Size = UDim2.fromOffset(f9w, f9h), MinSize = Vector2.new(280, 240), MaxSize = Vector2.new(1800, 1100),
        AutoScale = false, Transparent = true, Theme = "Dark", OpenButton = {Title = tostring(a22e1a0a6), Icon = "zap", OnlyIcon = false,
            Scale = (f9touch and math.clamp(f9vp.X / 480, 1.15, 1.7) or 1), Position = UDim2.new(0.5, 0, 1, -56),
            CornerRadius = UDim.new(1, 0), StrokeThickness = 2, Draggable = true}, User = {Enabled = false, Callback = function()
        end, Anonymous = false}, SideBarWidth = f9side, ScrollBarEnabled = true, Background =(a6b5c ~= "" and a6b5c) or bd604[math.random(1, # bd604)],
            BackgroundImageTransparency =(function()
            if f9touch then
                return 0.93
            end;
            return 0.72
        end)()})
    end);
    if not e56a68a9 or not f0bffbc3 then
        ff0f7fd6e0.__XJHUBMERGED = false;
        pcall(function()
            if a4896 then
                a4896:Destroy()
            end
        end);
        e1260f("窗口创建失败: " .. tostring(bd2a3ac7));
        return
    end;
    pcall(function()
        if a4896 then
            a4896:Destroy()
        end;
        a4896 = nil
    end);
    ff0f7fd6e0.__XJHUBWIN = f0bffbc3;
    pcall(function()
        local f9main = f0bffbc3.UIElements and f0bffbc3.UIElements.Main;
        -- 主框架 AnchorPoint 已是 (0.5,0.5) + Position 居中，
        -- 所以只要把尺寸控制在视口内，窗口就自然居中且不会跑出屏幕。
        local function f9fit()
            local cam = workspace.CurrentCamera;
            local vp = cam and cam.ViewportSize or Vector2.new(1280, 720);
            if not vp or vp.X < 1 or vp.Y < 1 then
                return
            end;
            local pad = f9touch and 12 or 40;
            local w = math.floor(math.clamp(vp.X - pad * 2, 260, 1500));
            local h = math.floor(math.clamp(vp.Y - pad * 2, 200, 950));
            local sz = UDim2.fromOffset(w, h);
            -- 直接写尺寸，绕开 SetSize 的 Tween（窗口刚建好时 Tween 可能被丢掉）
            pcall(function() f0bffbc3.Size = sz end);
            local m = f9main or (f0bffbc3.UIElements and f0bffbc3.UIElements.Main);
            if m then
                f9main = m;
                pcall(function() m.Size = sz end);
                pcall(function()
                    m.Position = UDim2.new(0.5, 0, 0.5, 0);
                    m.AnchorPoint = Vector2.new(0.5, 0.5)
                end)
            end
        end;
        f9fit();
        -- WindUI 的 ScreenGui 默认 DisplayOrder=-99999，手机上会被游戏 UI 盖住，
        -- 这里提到最顶层，并把编辑器用的 FreecamGui 之外的东西压下去。
        task.spawn(function()
            for f9i = 1, 6 do
                task.wait(0.12);
                pcall(f9fit)
            end
        end);
        local function f9raise()
            local found = nil;
            pcall(function()
                found = aa7a2fcecd.ScreenGui
            end);
            if not found then
                pcall(function()
                    found = aa7a2fcecd.WindUI and aa7a2fcecd.WindUI.ScreenGui
                end)
            end;
            if not found then
                local parents = {game:GetService("CoreGui")};
                pcall(function()
                    if type(gethui) == "function" then
                        table.insert(parents, gethui())
                    end
                end);
                table.insert(parents, e0fabd6db:FindFirstChild("PlayerGui"));
                for _, p in ipairs(parents) do
                    if p then
                        local ok, kids = pcall(function() return p:GetChildren() end);
                        if ok and kids then
                            for _, obj in ipairs(kids) do
                                if obj.Name == "WindUI" then
                                    found = obj;
                                    break
                                end
                            end
                        end
                    end;
                    if found then
                        break
                    end
                end
            end;
            if found then
                pcall(function() found.DisplayOrder = 999999 end);
                pcall(function() found.IgnoreGuiInset = true end);
                pcall(function() found.Enabled = true end);
                pcall(function() found.ScreenInsets = Enum.ScreenInsets.None end);
                pcall(function() found.ResetOnSpawn = false end);
                return true
            end;
            return false
        end;
        f9raise();
        task.spawn(function()
            for f9i = 1, 8 do
                task.wait(0.2);
                pcall(f9raise)
            end
        end);
        local cam = workspace.CurrentCamera;
        if cam then
            cam:GetPropertyChangedSignal("ViewportSize"):Connect(function() pcall(f9fit) end)
        end;
    end);
    local f776aa96b4 = {};
    for d303c5, a28fc in ipairs(c392f2d3) do
        for cd9d048a6b, a1e9db3 in ipairs(b700b(a28fc, ed542[d303c5])) do
            table.insert(f776aa96b4, a1e9db3)
        end
    end;
    if typeof(f0bffbc3) == "Instance" then
        table.insert(f776aa96b4, f0bffbc3)
    end;
    for f72040c, a5718fd44 in ipairs(f776aa96b4) do
        cbcd4(a5718fd44)
    end;
    pcall(function() InstallGameKit(f0bffbc3, aa7a2fcecd)
    end);
    pcall(function() InstallWantedTab(f0bffbc3, aa7a2fcecd)
    end);
    e1260f("XJHUB 已就绪 | 秋明");
    task.spawn(function()
        if type(cd78895d) == "table" and # cd78895d > 0 then
            task.wait(1.2);
            for cc6c9f9, bedbf in ipairs(cd78895d) do
                pcall(function() e1260f("本定制专属功能：" .. tostring(bedbf), 6)
                end);
                task.wait(0.9)
            end
        end
    end);
    if ff0f7fd6e0.__XJHUB_XA_AUTO then
        task.defer(function()
            local f63bc05d = ff0f7fd6e0.__XJHUB_XA_LAUNCH;
            if type(f63bc05d) == "function" then
                f63bc05d()
            end
        end)
    end
end;
task.spawn(function() cbf80cdfb1()
end);

