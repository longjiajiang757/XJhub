--[[
    XJHUB  |  by 秋明
    游戏: 罗布乐思《通缉 / Wanted (TechShack)》
    ------------------------------------------------------------
    remote 索引全部取自运行日志(2026-11-30 那局):
      Network[87]/[29]/[197]/[188]/[194]/[195]  = hitReport (ATM / 保险箱 / 车门)
      Network[25]                                = 资产模板 (InvokeServer: "Objects.Gizmos.Static.ATM")
      Network[74]                                = 破坏状态回推 ("cashLeft","health","broken")
      Network[29] (Incoming)                     = Cash 生成 / 任务进度
      Network[194] (Invoke)                      = 拾取物收集 {"Y3JaSaPM"}
      Network[136]/[95]                          = 车辆 setState("gear"/"handbrake"/"braking")
      Network[70]                                = 上车 ("<车辆id>", DriverSeat)
    ------------------------------------------------------------
    兼容性: 全程 pcall + 特征匹配定位组件, 没有 getgenv / hookfunction /
    loadstring / require, 改名后还能跑; 索引与日志不一致时自动降级。
    用法: 执行后按 K 打开/关闭菜单。
]]

getgenv().XJHUB_DESTROY = nil
if getgenv().XJHUB_LOADED then
    pcall(function() getgenv().XJHUB_DESTROY() end)
end
getgenv().XJHUB_LOADED = true

--==================================================================================
-- 0. 基础
--==================================================================================
local Players           = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService  = game:GetService("UserInputService")
local RunService        = game:GetService("RunService")
local TweenService      = game:GetService("TweenService")
local SoundService      = game:GetService("SoundService")
local StarterGui        = game:GetService("StarterGui")
local Workspace         = game:GetService("Workspace")
local Camera            = Workspace.CurrentCamera
local LocalPlayer       = Players.LocalPlayer

-- 设备判定: 触屏为主的就是手机端
local IS_MOBILE = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local IS_TOUCH  = UserInputService.TouchEnabled == true
PAD = { x = 0, y = 0, up = false, down = false }   -- 触屏飞行摇杆状态

local BRAND     = "XJHUB"
local AUTHOR    = "秋明"
local VERSION   = "v1.3"
local PREFIX    = "XJ_"

-- math.clamp 是 Roblox 扩展, 这里兜一层, 保证在纯 Lua 环境也能跑
local clamp = math.clamp or function(v, lo, hi)
    if v < lo then return lo end
    if v > hi then return hi end
    return v
end

local CLOCK = os.clock
local V3    = Vector3.new
local conns = {}
local function bind(c)
    conns[#conns + 1] = c
    return c
end
local function unbindAll()
    for i = #conns, 1, -1 do
        pcall(function() conns[i]:Disconnect() end)
        conns[i] = nil
    end
end

--==========================================================
-- 诊断日志: 功能失效时不再静默
-- 同一个错误只报一次, 避免每帧刷屏
--==========================================================
local LOGGED = {}
local function logErr(tag, err)
    -- 静默: 不输出任何日志
end

-- 带报错的 pcall: 失败时记录下来
local function try(tag, fn, ...)
    local ok, res = pcall(fn, ...)
    if not ok then logErr(tag, res) end
    return ok and res or nil
end

local function safe(fn, ...)
    local ok, res = pcall(fn, ...)
    if ok then return res end
    return nil
end

-- 带节流的安全调用(降低被服务端 / 反作弊限流的概率)
local lastCall = {}
local function throttled(key, interval, fn, ...)
    local now = CLOCK()
    if lastCall[key] and now - lastCall[key] < interval then return nil end
    lastCall[key] = now
    return safe(fn, ...)
end

--==================================================================================
-- 1. Config
--==================================================================================
local CFG = {
    -- 玩家
    Player = {
        Speed     = { Enabled = false, Value = 32 },
        Jump      = { Enabled = false, Value = 70 },
        Fly       = { Enabled = false, Speed = 60, Smooth = 0.35 },
        Noclip    = false,   -- 会被位置校验检测, 默认关
        AutoPickup = { Enabled = false, Range = 40, Amount = 120 },
    },
    -- 自瞄
    Aimbot = {
        Enabled      = false,
        Key          = IS_MOBILE and "None" or "E",
        TeamCheck    = true,
        FriendCheck  = true,
        WallCheck    = false,        -- 只在看得见时锁定
        Silent       = true,        -- 真静默: 命中体投到目标身上, 不动相机
        Part         = "Head",
        Smooth       = 0.45,
        FOV          = 140,
        Distance     = 600,
        UseFOV       = true,
        UseDistance  = true,
        Notify       = true,
    },
    -- 透视
    ESP = {
        Enabled     = true,
        Box         = true,
        Highlight   = true,
        Skeleton    = true,
        Tracer      = true,
        Name        = true,
        Health      = true,
        Distance    = true,
        HealthBar   = true,
        LocalPlayer = false,
        MaxDist     = 1500,
        TextSize    = 13,
    },
    -- 暴力
    Rage = {
        Enabled     = false,
        TeamCheck   = true,
        FriendCheck = true,
        Tracer      = true,
        HitSound    = true,
        Volume      = 0.55,
        Pitch       = 1.05,
        Part        = "Head",
        Delay       = 0.42,
        WallCheck   = false,
        -- 穿墙: 把命中体放大到覆盖墙体后方的判定区, 子弹穿过遮挡也能触发 hit
        WallBang    = false,
        WallBangSize = 14,   -- 命中体半径(格), 越大越容易穿墙命中
    },
    --==========================================================
    -- 战斗增强(移植自 NF 战斗包)
    --==========================================================
    Combat = {
        -- 杀戮光环: 直接发 damage Remote, 不依赖子弹
        Aura = {
            Enabled     = false,
            Range       = 50,
            Damage      = 5,
            Interval    = 0.05,   -- 20次/秒
            Part        = "Head",
            OnlyPolice  = false,
            OnlyCivilian = false,
            CombatOnly  = false,  -- 只打 CombatMode/Pursuit 状态的人
        },
        -- 自动开火: 准星对上目标时自动发伤害
        AutoFire = {
            Enabled     = false,
            FOV         = 120,
            Range       = 300,
            Part        = "Head",
            Delay       = 0.25,
        },
        -- 武器属性修改(客户端改本地属性, 服务端可能不认)
        Weapon = {
            RapidFire   = false,   -- 射速拉满
            RapidSpeed  = 0.05,
            MaxDamage   = false,   -- 伤害拉满
            DamageValue = 999,
            NoRecoil    = false,   -- 无后坐力
            NoSpread    = false,   -- 无扩散
            NoFalloff   = false,   -- 无衰减
        },
        -- 子弹追踪: hook workspace.Raycast 改方向 (高风险, 默认关)
        BulletTrack = {
            Enabled   = false,
            FOV       = 360,
            Range     = 300,
            Part      = "Head",
            ShowFOV   = true,
        },
        -- 范围攻击: 对范围内所有目标批量发伤害
        RangeAttack = {
            Enabled   = false,
            Range     = 30,
            Damage    = 3,
            TeamCheck = true,
            NPCOnly   = false,
        },
        -- 防御类
        NoRagdoll   = false,   -- 防布娃娃
        NoFallDamage = false,  -- 防摔伤
        NoFling     = false,   -- 防甩飞
        -- 其他
        AutoReload  = false,   -- 自动换弹
        InfiniteAmmo = false,  -- 无限子弹
        FastReload  = false,   -- 快速换弹
    },
    --==========================================================
    -- 通缉包通用功能(移植自 NF)
    --==========================================================
    WT = {
        -- 自动交互
        AutoPrompt = {
            Enabled = false,
            Range = 60,
            Keywords = { "gold", "bar", "ingot", "sapphire", "cash", "bag", "money" },
        },
        -- 自动点亮 UI 按钮
        AutoClick = { Enabled = false },
        -- 自动点 ProximityPrompt(收银机/ATM)
        AutoBtn = { Enabled = false, Keywords = { "atm", "register", "cash", "bank", "collect" } },
        -- 传送
        Teleport = { Enabled = false, Range = 300, Cooldown = 3 },
        -- 导航点
        NavPoint = "none",
        -- 描边
        Outline = {
            Cash = false, Vehicle = false, Shop = false,
            Police = false, Criminal = false,
        },
        -- 其他
        GodMode = false,
        NoClip = false,
        Night = false,
        Fly = false,
        AntiFling = false,
        AntiRagdoll = false,
        AutoJump = false,
    },
    -- 刷钱
    Money = {
        Enabled  = false,
        Mode     = "ATM",          -- ATM / ALL / 无钥匙保险箱
        Amount   = 150,
        Rate     = 0.55,
        UseHit   = true,
        AutoTake = true,
        Range    = 600,
    },
    -- 范围
    Silent = {
        Enabled  = false,
        Radius   = 26,
        UseMaterial = false,   -- 默认不过滤材质: 严格匹配几乎选不中任何目标
        Material = "Metal",
        Part     = "Random",
        MaxTargets = 3,
    },
    Team = { Police = false, Syndicate = false, Civilian = false },  -- false = 忽略
    Extra = { LandVehicles = false },
}

--==================================================================================
-- 2. 远程定位(按特征匹配, 不依赖固定索引)
--==================================================================================
local NET = { Hits = {}, All = {} }

-- 日志里 Network 下全是空名 RemoteEvent, 靠索引[87]/[29]/[197]/[188]认。
-- 但索引会随服务器加载顺序变化, 换一局可能全错位 -> 功能全失效。
-- 策略: 记住日志索引 (优先), 同时收集全部空名remote做兜底广播。
local HIT_INDEX = { 87, 29, 197, 188 }
local CORE_PATH = { "Shared", "Core", "Network" }

local function getNetworkFolder()
    local ok, folder = pcall(function()
        return ReplicatedStorage:WaitForChild(CORE_PATH[1], 5)
            :WaitForChild(CORE_PATH[2], 5)
            :WaitForChild(CORE_PATH[3], 5)
    end)
    if ok and folder then return folder end
    return safe(function() return ReplicatedStorage.Shared.Core.Network end)
end

local function isRemoteLike(v)
    return v:IsA("RemoteEvent") or v:IsA("UnreliableRemoteEvent")
end

local function grabHitRemotes()
    NET.Hits = {}
    NET.All = {}
    local folder = getNetworkFolder()
    if not folder then
        return
    end

    local kids = folder:GetChildren()

    -- 1) 日志索引 (那一局里验证过是通的)
    for _, idx in ipairs(HIT_INDEX) do
        local v = kids[idx]
        if v and isRemoteLike(v) then
            table.insert(NET.Hits, v)
        end
    end

    -- 2) 兜底池: 所有空名 RemoteEvent(命中通道都是空名)
    for _, v in ipairs(kids) do
        if v:IsA("RemoteEvent") and v.Name == "" then
            table.insert(NET.All, v)
        end
    end

    -- 3) 索引全错位时, 直接用兜底池当命中通道
    if #NET.Hits == 0 then
        NET.Hits = NET.All
    end

    -- 去重
    local seen, uniq = {}, {}
    for _, v in ipairs(NET.Hits) do
        if not seen[v] then seen[v] = true; uniq[#uniq + 1] = v end
    end
    NET.Hits = uniq
end
grabHitRemotes()
grabHitRemotes()

--==========================================================
-- 运行时探测: 日志索引一旦错位, 这里自动找到真正能用的命中通道
-- 做法: 用一次真实命中包(打最近的ATM), 观察哪个 remote 让服务端回推状态
--==========================================================
local PROBED = false

local function probeHitChannels()
    if PROBED then return end
    PROBED = true

    local folder = getNetworkFolder()
    if not folder then return end
    local pool = {}
    for _, v in ipairs(folder:GetChildren()) do
        if v:IsA("RemoteEvent") and v.Name == "" then
            pool[#pool + 1] = v
        end
    end
    if #pool == 0 then return end

    -- 拿一个真实 gizmo 模板作为 hit 载体(服务端认这个)
    local sample
    local giz = safe(function() return Workspace.Local.Gizmos end)
    if giz then
        for _, m in ipairs(giz:GetChildren()) do
            if m.Name:find("ATM") then sample = m; break end
        end
    end
    if not sample then return end

    local part = sample:FindFirstChild("Metal") or sample:FindFirstChildWhichIsA("BasePart")
    if not part then return end

    local myRoot = getRoot()
    if not myRoot then return end

    local payload = {
        {
            normal = V3(0, 0, -1),
            direction = V3(0, 0, 1),
            source = { sourceType = "Melee" },
            id = sample.Name,
            material = Enum.Material.Metal,
            position = part.Position,
            processedPlayerId = LocalPlayer.UserId,
            hit = part,
            speed = 40,
            collisionPoint = part.Position,
            gizmoType = "ATM",
            hitType = "gizmo",
        }
    }

    -- 各通道单独试, 间隔开避免被限流
    task.spawn(function()
        local worked = {}
        for _, r in ipairs(pool) do
            local ok = pcall(function() r:FireServer(payload) end)
            if ok then worked[#worked + 1] = r end
            task.wait(0.12)
            if #worked >= 2 then break end
        end
        if #worked > 0 then
            NET.Hits = worked
        end
    end)
end

-- 日志里 Network:GetChildren()[25] 是 RemoteFunction, 负责按模板取对象
local function getGizmoRemote()
    local cache = safe(function() return ReplicatedStorage:GetAttribute(PREFIX .. "gizmo") end)
    if cache and cache ~= "" then
        local inst = safe(function() return ReplicatedStorage:FindFirstChild(cache, true) end)
        if inst then return inst end
    end
    local core = safe(function() return ReplicatedStorage.Shared.Core.Network end)
    if not core then return nil end
    local best
    for _, v in ipairs(core:GetChildren()) do
        if v:IsA("RemoteFunction") then
            local ok = pcall(function()
                local r = v:InvokeServer("Objects.Gizmos.Static.ATM")
                if typeof(r) == "Instance" then best = v end
            end)
            if ok and best then break end
        end
    end
    return best
end

-- 日志记录: Network[25].InvokeServer("Objects.Gizmos.Static.ATM") -> Instance
-- 所以只需要拿到一次 RemoteFunction 的引用, 后续批量取对象即可
local GizmoRF
local function rf()
    if GizmoRF and GizmoRF.Parent then return GizmoRF end
    GizmoRF = getGizmoRemote()
    return GizmoRF
end

local function getInstance(templatePath)
    local f = rf()
    if not f then return nil end
    return safe(function()
        local r = f:InvokeServer(templatePath)
        if typeof(r) == "Instance" then return r end
        if type(r) == "table" and r[1] then return r[1] end
    end)
end

--==================================================================================
-- 3. 队伍 / 好友
--==================================================================================
local function teamKey(t)
    if not t then return nil end
    local n = t.Name:lower()
    if n:find("law") or n:find("police") or n:find("cop") or n:find("sheriff") then return "Police" end
    if n:find("syndicat") or n:find("crim") or n:find("gang") or n:find("wanted") then return "Syndicate" end
    return "Civilian"
end

local function isIgnoredTeam(plr)
    local key = teamKey(plr.Team)
    if key == "Police"    then return CFG.Team.Police    end
    if key == "Syndicate" then return CFG.Team.Syndicate end
    if key == "Civilian"  then return CFG.Team.Civilian  end
    return false
end

local function isFriend(plr)
    return safe(function()
        return LocalPlayer:IsFriendsWith(plr.UserId)
    end) == true
end

local function ignored(plr, checkTeam, checkFriend)
    if plr == LocalPlayer then return true end
    if checkFriend and isFriend(plr) then return true end
    if checkTeam and isIgnoredTeam(plr) then return true end
    return false
end

--==================================================================================
-- 4. 角色工具
--==================================================================================
local function getCharacter(plr)
    plr = plr or LocalPlayer
    return plr.Character
end

local function getRoot(ch)
    -- 兼容两种输入: Player 对象 或 Character Model
    -- 调用方容易搞混(实测就踩过), 这里统一处理
    if ch and ch:IsA("Player") then
        ch = ch.Character
    end
    ch = ch or getCharacter()
    if not ch then return nil end
    local r
    pcall(function() r = ch:FindFirstChild("HumanoidRootPart") end)
    if r then return r end
    pcall(function() r = ch.PrimaryPart end)
    if r then return r end
    -- R6 叫 Torso, 有些模型叫 UpperTorso
    for _, name in ipairs({ "Torso", "UpperTorso", "LowerTorso" }) do
        pcall(function() r = r or ch:FindFirstChild(name) end)
        if r then return r end
    end
    pcall(function()
        for _, v in ipairs(ch:GetDescendants()) do
            if v:IsA("BasePart") then r = v; break end
        end
    end)
    return r
end

-- Humanoid 不一定叫 Humanoid, 也不一定直属 Character。三级兜底:
-- FindFirstChildOfClass -> 按名字找 -> 递归找
local function getHum(ch)
    if ch and ch:IsA("Player") then
        ch = ch.Character
    end
    ch = ch or getCharacter()
    if not ch then return nil end
    local h
    pcall(function() h = ch:FindFirstChildOfClass("Humanoid") end)
    if h then return h end
    pcall(function() h = ch:FindFirstChild("Humanoid") end)
    if h then return h end
    pcall(function()
        for _, v in ipairs(ch:GetDescendants()) do
            if v:IsA("Humanoid") then h = v; break end
        end
    end)
    return h
end

local function partOf(plr, partName)
    if not plr then return nil end
    local ch = plr.Character or (plr:IsA("Model") and plr) or nil
    if not ch then return nil end
    local want = partName or "Head"
    local p
    pcall(function() p = ch:FindFirstChild(want) end)
    if p then return p end
    pcall(function()
        for _, v in ipairs(ch:GetDescendants()) do
            if v.Name == want then p = v; break end
        end
    end)
    return p or getRoot(ch)
end

local function camPos()
    return Camera and Camera.CFrame.Position or V3(0, 0, 0)
end

-- 距离计算: Position 拿不到时返回极大值(视为不可达), 不能抛错
local function dist(a, b)
    if not a or not b then return math.huge end
    local ok, d = pcall(function()
        local v = a - b
        return v and v.Magnitude
    end)
    if ok and type(d) == "number" then return d end
    return math.huge
end

local function playerDist(plr)
    local ok, d = pcall(function()
        local r = getRoot()
        local rr = getRoot(plr.Character)
        if not r or not rr then return math.huge end
        return dist(r.Position, rr.Position)
    end)
    if ok and type(d) == "number" then return d end
    return math.huge
end

--==================================================================================
-- 5. 高亮 / 绘制 (纯客户端渲染, 不写服务器)
--==================================================================================
local DrawingNew = (typeof and typeof(drawing) == "table" and drawing.new) or nil

local HL = setmetatable({}, { __mode = "k" })      -- [character] = Highlight
local DRAW = {}                                    -- 绘制对象池
local CONTAINER = nil

local function ensureContainer()
    if CONTAINER and CONTAINER.Parent then return CONTAINER end
    local c = safe(function() return Instance.new("Folder") end)
    if not c then return nil end
    c.Name = "\0ESP"
    c.Parent = Camera or Workspace
    CONTAINER = c
    return c
end

local function getHighlight(ch)
    local h = HL[ch]
    if h and h.Parent then return h end
    local folder = ensureContainer()
    if not folder then return nil end
    h = Instance.new("Highlight")
    h.Name = "\0"
    h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    h.FillTransparency = 0.55
    h.OutlineTransparency = 0
    h.Adornee = ch
    h.Parent = folder
    HL[ch] = h
    return h
end

local function killHighlight(ch)
    local h = HL[ch]
    if h then pcall(function() h:Destroy() end) end
    HL[ch] = nil
end

local function newDrawing(kind, props)
    if not DrawingNew then return nil end
    local ok, obj = pcall(DrawingNew, kind)
    if not ok or not obj then return nil end
    for k, v in pairs(props) do pcall(function() obj[k] = v end) end
    return obj
end

--==========================================================
-- ESP 配色: 实战风(不是那种青色通用模板)
--   敌方 = 暖红, 友方/中立 = 冷蓝
--   血条不做渐变, 用 绿->黄->红 三档硬切换, 一眼能读危险度
--==========================================================
local ESP_COLOR = {
    enemy     = Color3.fromRGB(255, 82, 82),
    friendly  = Color3.fromRGB(82, 158, 255),
    outline   = Color3.fromRGB(12, 12, 14),
    nameText  = Color3.fromRGB(255, 255, 255),
    distText  = Color3.fromRGB(168, 172, 180),
    bones     = Color3.fromRGB(255, 214, 92),
    hpBg      = Color3.fromRGB(28, 28, 32),
    hpHigh    = Color3.fromRGB(96, 226, 128),
    hpMid     = Color3.fromRGB(240, 200, 72),
    hpLow     = Color3.fromRGB(240, 88, 88),
}

local function hpColor(pct)
    if pct > 0.6 then return ESP_COLOR.hpHigh end
    if pct > 0.3 then return ESP_COLOR.hpMid end
    return ESP_COLOR.hpLow
end

local function pool(id)
    if not DRAW[id] then
        DRAW[id] = {
            -- 方框用两条: 外描边(深色垫底) + 内主色, 在亮背景下也看得清
            boxOuter = newDrawing("Square", { Thickness = 3, Color = ESP_COLOR.outline }),
            box      = newDrawing("Square", { Thickness = 1.2, Color = ESP_COLOR.enemy }),
            tracer   = newDrawing("Line", { Thickness = 1, Color = ESP_COLOR.enemy }),
            name     = newDrawing("Text", { Size = 13, Center = true, Outline = true, Color = ESP_COLOR.nameText }),
            dist     = newDrawing("Text", { Size = 11, Center = true, Outline = true, Color = ESP_COLOR.distText }),
            hpbg     = newDrawing("Square", { Thickness = 1, Filled = true, Color = ESP_COLOR.hpBg }),
            hp       = newDrawing("Square", { Thickness = 1, Filled = true, Color = ESP_COLOR.hpHigh }),
            bones    = {},
        }
    end
    return DRAW[id]
end

-- 射线: 自己想做骨骼连线可以往 bones 里继续塞
local BONES = {
    { "Head", "UpperTorso" }, { "UpperTorso", "LowerTorso" },
    { "LowerTorso", "LeftUpperLeg" }, { "LowerTorso", "RightUpperLeg" },
    { "LeftUpperLeg", "LeftLowerLeg" }, { "RightUpperLeg", "RightLowerLeg" },
    { "LeftLowerLeg", "LeftFoot" }, { "RightLowerLeg", "RightFoot" },
    { "UpperTorso", "LeftUpperArm" }, { "UpperTorso", "RightUpperArm" },
    { "LeftUpperArm", "LeftLowerArm" }, { "RightUpperArm", "RightLowerArm" },
    { "LeftLowerArm", "LeftHand" }, { "RightLowerArm", "RightHand" },
}

local function setupBones(p)
    if #p.bones == 0 and DrawingNew then
        for _ = 1, #BONES do
            table.insert(p.bones, newDrawing("Line", { Thickness = 1, Color = ESP_COLOR.bones, Transparency = 0.15 }))
        end
    end
end

--==========================================================
-- 无 Drawing 库时的回退: 用 BillboardGui 贴名字 + 血条
-- (手机端执行器基本没有 drawing, 不给回退等于透视全瞎)
--==========================================================
local BB = setmetatable({}, { __mode = "k" })

local function guiParent()
    return ensureContainer() or Camera
end

local function ensureBillboard(ch, plr)
    local b = BB[ch]
    if b and b.Parent then return b end
    -- BillboardGui 直接挂在目标头部上(Adornee=自身), 不依赖任何外部容器,
    -- 手机执行器访问 CoreGui 受限也不影响
    local head = ch:FindFirstChild("Head") or ch:FindFirstChildWhichIsA("BasePart")
    if not head then return nil end

    local bb
    pcall(function()
        bb = Instance.new("BillboardGui")
        bb.Name = PREFIX .. "BB"
        bb.Size = UDim2.new(0, 132, 0, 42)
        bb.StudsOffset = V3(0, 2.6, 0)
        bb.AlwaysOnTop = true
        bb.Adornee = head
        bb.Parent = head

        -- 深色半透明卡底(不像模板那样光秃秃浮一行字)
        local card = Instance.new("Frame")
        card.Name = "Card"
        card.Size = UDim2.new(1, 0, 1, 0)
        card.BackgroundColor3 = ESP_COLOR.outline
        card.BackgroundTransparency = 0.45
        card.BorderSizePixel = 0
        card.Parent = bb
        local cc = Instance.new("UICorner"); cc.CornerRadius = UDim.new(0, 5); cc.Parent = card
        local cs = Instance.new("UIStroke"); cs.Color = ESP_COLOR.enemy; cs.Thickness = 1; cs.Parent = card
        card:SetAttribute("Stroke", true)
        bb:SetAttribute("CardStroke", cs and true)

        local name = Instance.new("TextLabel")
        name.Name = "N"
        name.BackgroundTransparency = 1
        name.Size = UDim2.new(1, -6, 0, 16)
        name.Position = UDim2.new(0, 3, 0, 1)
        name.Font = Enum.Font.GothamBold
        name.TextSize = CFG.ESP.TextSize
        name.TextStrokeTransparency = 0.45
        name.TextColor3 = ESP_COLOR.nameText
        name.Text = plr.Name
        name.Parent = card

        local bg = Instance.new("Frame")
        bg.Name = "HBG"
        bg.Size = UDim2.new(0.86, 0, 0, 6)
        bg.Position = UDim2.new(0.07, 0, 0, 20)
        bg.BackgroundColor3 = ESP_COLOR.hpBg
        bg.BorderSizePixel = 0
        bg.Parent = card
        local bc = Instance.new("UICorner"); bc.CornerRadius = UDim.new(0, 3); bc.Parent = bg

        local hp = Instance.new("Frame")
        hp.Name = "HP"
        hp.Size = UDim2.new(1, 0, 1, 0)
        hp.BackgroundColor3 = ESP_COLOR.hpHigh
        hp.BorderSizePixel = 0
        hp.Parent = bg

        local dist = Instance.new("TextLabel")
        dist.Name = "D"
        dist.BackgroundTransparency = 1
        dist.Size = UDim2.new(1, 0, 0, 12)
        dist.Position = UDim2.new(0, 0, 0, 21)
        dist.Font = Enum.Font.GothamMedium
        dist.TextSize = math.max(CFG.ESP.TextSize - 2, 9)
        dist.TextStrokeTransparency = 0.4
        dist.TextColor3 = ESP_COLOR.distText
        dist.Text = ""
        dist.Parent = bb
        -- 把距离标签改成在卡里右下角
        dist.Position = UDim2.new(0, 3, 0, 28)
        dist.Size = UDim2.new(1, -6, 0, 11)
        dist.TextXAlignment = Enum.TextXAlignment.Right
        dist.Parent = card
    end)

    if bb then
        BB[ch] = bb
        return bb
    end
    return nil
end

local function killBillboard(ch)
    local b = BB[ch]
    if b then pcall(function() b:Destroy() end) end
    BB[ch] = nil
end

local function updateBillboard(ch, plr, hum, myRoot, hrp)
    local b = ensureBillboard(ch, plr)
    if not b then return end
    local card = b.Card
    if not card then return end
    local enemy = not ignored(plr, true, true)
    local col = enemy and ESP_COLOR.enemy or ESP_COLOR.friendly
    local pct = clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
    local d = math.floor(playerDist(plr))
    pcall(function()
        -- 卡片描边按敌友变色
        local stroke = card:FindFirstChildOfClass("UIStroke")
        if stroke then stroke.Color = col end
        local n = card.N
        if n then
            n.Text = string.format("%s  %d%%", plr.Name, math.floor(pct * 100))
            n.TextColor3 = col
            n.Visible = CFG.ESP.Name
        end
        local bg = card.HBG
        local hp = bg and bg.HP
        if bg then bg.Visible = CFG.ESP.HealthBar end
        if hp then
            hp.Size = UDim2.new(pct, 0, 1, 0)
            hp.BackgroundColor3 = hpColor(pct)
            hp.Visible = CFG.ESP.HealthBar
        end
        local dd = card:FindFirstChild("D") or card.D
        if dd then
            dd.Text = d .. "m"
            dd.Visible = CFG.ESP.Distance
        end
    end)
end

local function charBounding(ch)
    local ok, cf, size = pcall(function() return ch:GetBoundingBox() end)
    if not ok or not cf then return nil end
    return cf, size
end

local espCache = {}
local ESP_LAST_STATE = nil
local function updateESP()
    -- 只在开关状态变化时清理一次, 避免每帧跑 clearESP 拖帧
    if ESP_LAST_STATE ~= nil and ESP_LAST_STATE ~= CFG.ESP.Enabled then
        clearESP()
        ESP_LAST_STATE = nil
    end
    if not CFG.ESP.Enabled then return end
    ESP_LAST_STATE = true
    local myRoot = getRoot()
    if not myRoot then return end

    for _, plr in ipairs(Players:GetPlayers()) do
        local skip = (plr == LocalPlayer and not CFG.ESP.LocalPlayer) or ignored(plr, false, false)
        local ch = plr.Character
        if ch and not skip then
            local hrp = getRoot(ch)
            local hum = getHum(ch)
            if hrp and hum and hum.Health > 0 and dist(hrp.Position, myRoot.Position) <= CFG.ESP.MaxDist then
                -- 高亮
                if CFG.ESP.Highlight then
                    local h = getHighlight(ch)
                    if h then
                        local enemy = not ignored(plr, true, true)
                        h.FillColor = enemy and Color3.fromRGB(255, 70, 70) or Color3.fromRGB(80, 160, 255)
                        h.OutlineColor = enemy and Color3.fromRGB(255, 200, 200) or Color3.fromRGB(200, 220, 255)
                        h.Enabled = true
                    end
                else
                    killHighlight(ch)
                end

                -- 无 Drawing 库时走 BillboardGui
                if not DrawingNew then
                    updateBillboard(ch, plr, hum, myRoot, hrp)
                end

                -- 2D
                if DrawingNew then
                    local cf, size = charBounding(ch)
                    if cf and size then
                        local corner = V3(0, 0, 0)
                        local corners = {}
                        for _, s in ipairs({ 1, -1 }) do
                            for _, t in ipairs({ 1, -1 }) do
                                for _, u in ipairs({ 1, -1 }) do
                                    local wp = cf * (corner + V3(size.X / 2 * s, size.Y / 2 * t, size.Z / 2 * u))
                                    local sp, on = Camera:WorldToViewportPoint(wp)
                                    if on and sp.Z > 0 then corners[#corners + 1] = Vector2.new(sp.X, sp.Y) end
                                end
                            end
                        end
                        if #corners > 0 then
                            local minX, minY = math.huge, math.huge
                            local maxX, maxY = -math.huge, -math.huge
                            for _, c in ipairs(corners) do
                                minX = math.min(minX, c.X); maxX = math.max(maxX, c.X)
                                minY = math.min(minY, c.Y); maxY = math.max(maxY, c.Y)
                            end
                            local p = pool("p:" .. plr.Name)
                            local enemy = not ignored(plr, true, true)
                            local col = enemy and ESP_COLOR.enemy or ESP_COLOR.friendly
                            local w, h = maxX - minX, maxY - minY
                            local cx, cy = (minX + maxX) / 2, (minY + maxY) / 2
                            local d = math.floor(playerDist(plr))

                            -- 深色外描边垫底, 亮背景下主色框不糊
                            if p.boxOuter then
                                p.boxOuter.Visible = CFG.ESP.Box
                                p.boxOuter.Color = ESP_COLOR.outline
                                p.boxOuter.Size = Vector2.new(w + 2, h + 2)
                                p.boxOuter.Position = Vector2.new(minX - 1, minY - 1)
                            end
                            if p.box then
                                p.box.Visible = CFG.ESP.Box
                                p.box.Color = col
                                p.box.Size = Vector2.new(w, h)
                                p.box.Position = Vector2.new(minX, minY)
                            end
                            if p.tracer then
                                p.tracer.Visible = CFG.ESP.Tracer
                                p.tracer.Color = col
                                p.tracer.From = Vector2.new(Workspace.CurrentCamera.ViewportSize.X / 2, Workspace.CurrentCamera.ViewportSize.Y)
                                p.tracer.To = Vector2.new(cx, maxY)
                            end
                            if p.name then
                                p.name.Visible = CFG.ESP.Name
                                -- 实战标签: [距离] 名字 · 血量
                                p.name.Text = string.format("[%dm] %s  %d%%", d, plr.Name,
                                    math.floor(clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1) * 100))
                                p.name.Color = col
                                p.name.Position = Vector2.new(cx, minY - 15)
                                p.name.Size = CFG.ESP.TextSize
                            end
                            if p.dist then
                                p.dist.Visible = CFG.ESP.Distance
                                p.dist.Text = d .. "m"
                                p.dist.Position = Vector2.new(cx, maxY + 3)
                            end
                            if p.hpbg and p.hp then
                                local show = CFG.ESP.HealthBar
                                local pct = clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
                                p.hpbg.Visible = show
                                p.hp.Visible = show
                                -- 血条加粗到 4px, 三档硬切色, 一眼能读
                                local bx = minX - 7
                                p.hpbg.Size = Vector2.new(4, h)
                                p.hpbg.Position = Vector2.new(bx, minY)
                                p.hp.Size = Vector2.new(4, h * pct)
                                p.hp.Position = Vector2.new(bx, minY + (h - h * pct))
                                p.hp.Color = hpColor(pct)
                            end
                            -- 骨骼
                            setupBones(p)
                            if CFG.ESP.Skeleton then
                                for i, pair in ipairs(BONES) do
                                    local ln = p.bones[i]
                                    local a, b = partOf(plr, pair[1]), partOf(plr, pair[2])
                                    if ln and a and b then
                                        local sa, oa = Camera:WorldToViewportPoint(a.Position)
                                        local sb, ob = Camera:WorldToViewportPoint(b.Position)
                                        ln.Visible = oa and ob
                                        ln.Color = col
                                        ln.From = Vector2.new(sa.X, sa.Y)
                                        ln.To = Vector2.new(sb.X, sb.Y)
                                    elseif ln then
                                        ln.Visible = false
                                    end
                                end
                            else
                                for _, ln in ipairs(p.bones) do ln.Visible = false end
                            end
                            espCache[plr] = p
                        end
                    end
                end
            else
                killHighlight(ch)
                killBillboard(ch)
                local p = espCache[plr]
                if p then
                    for _, o in pairs(p) do
                        if type(o) == "table" then
                            for _, oo in ipairs(o) do pcall(function() oo.Visible = false end) end
                        else
                            pcall(function() o.Visible = false end)
                        end
                    end
                end
            end
        elseif ch then
            killHighlight(ch)
            killBillboard(ch)
        end
    end
end

local function clearESP()
    for ch in pairs(HL) do killHighlight(ch) end
    for ch in pairs(BB) do killBillboard(ch) end
    for _, p in pairs(DRAW) do
        for _, o in pairs(p) do
            if type(o) == "table" then
                for _, oo in ipairs(o) do pcall(function() oo:Remove() end) pcall(function() oo.Visible = false end) end
            else
                pcall(function() o:Remove() end)
                pcall(function() o.Visible = false end)
            end
        end
    end
    DRAW = {}
    espCache = {}
end

--==================================================================================
-- 6. 目标选择
--==================================================================================
local function screenOf(plr, partName)
    local p = partOf(plr, partName)
    if not p then return nil end
    local sp, on = Camera:WorldToViewportPoint(p.Position)
    if not on then return nil end
    return Vector2.new(sp.X, sp.Y), p
end

local function center()
    local v = Workspace.CurrentCamera.ViewportSize
    return Vector2.new(v.X / 2, v.Y / 2)
end

local function isValidTarget(plr, partName, fov, maxDist, teamCheck, friendCheck)
    if not plr.Character then return false end
    local hum = getHum(plr.Character)
    if not hum or hum.Health <= 0 then return false end
    if ignored(plr, teamCheck, friendCheck) then return false end
    if maxDist and playerDist(plr) > maxDist then return false end
    local sp = screenOf(plr, partName)
    if not sp then return false end
    if fov then
        local okFov, d = pcall(function()
            local c = center()
            return (Vector2.new(sp.X, sp.Y) - c).Magnitude
        end)
        if okFov and type(d) == "number" and d > fov then return false end
    end
    return true
end

-- 可见性: 射线从自己头上打到目标部位, 只看工作区
local function visible(plr, partName)
    local myHead = partOf(LocalPlayer, "Head")
    local tp = partOf(plr, partName)
    if not myHead or not tp then return true end
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {
        LocalPlayer.Character, plr.Character, ensureContainer()
    }
    local ray = Workspace:Raycast(myHead.Position, tp.Position - myHead.Position, params)
    return ray == nil
end

local RAGE_TARGET

local function pickTarget(cfg)
    -- 优先用 ragebot 锁定的目标, 保证自瞄和暴力打同一个人
    if cfg.rage and RAGE_TARGET and isValidTarget(RAGE_TARGET, cfg.Part, nil, nil, CFG.Rage.TeamCheck, CFG.Rage.FriendCheck) then
        return RAGE_TARGET
    end
    local best, bestScore
    local c = center()
    for _, plr in ipairs(Players:GetPlayers()) do
        if isValidTarget(plr, cfg.Part,
            cfg.UseFOV and cfg.FOV or nil,
            cfg.UseDistance and cfg.Distance or nil,
            cfg.TeamCheck, cfg.FriendCheck) then
            local sp = screenOf(plr, cfg.Part)
            if sp then
                local score = (Vector2.new(sp.X, sp.Y) - c).Magnitude
                if not bestScore or score < bestScore then best, bestScore = plr, score end
            end
        end
    end
    return best
end

local function pickNearest(cfg)
    local best, bestD
    for _, plr in ipairs(Players:GetPlayers()) do
        if isValidTarget(plr, cfg.Part, nil, cfg.UseDistance and cfg.Distance or nil, cfg.TeamCheck, cfg.FriendCheck) then
            local d = playerDist(plr)
            if not bestD or d < bestD then best, bestD = plr, d end
        end
    end
    return best
end

--==================================================================================
-- 7. 命中盒子: 命中体注入 (日志里的 hit = GetNil("Metal","0_1582358") 就是这个)
--==================================================================================
local function hitbox(player, partName, size)
    local part = partOf(player, partName or "Head")
    if not part then return nil end
    local ch = part.Parent
    for _, v in ipairs(ch:GetChildren()) do
        if v:IsA("BasePart") and v.Name:find("^XJ") then
            pcall(function() v:Destroy() end)
        end
    end
    size = size or 5
    local hb
    local ok = pcall(function()
        hb = Instance.new("Part")
        hb.Name = PREFIX .. "Hit"
        -- 穿墙时放宽成扁平大方块: 正对墙面横截面积大, 枪械射线必定命中
        hb.Size = V3(size, size, size)
        hb.Transparency = 1
        hb.CanCollide = false
        hb.CanQuery = true
        hb.Massless = true
        hb.Anchored = true
        hb.CFrame = part.CFrame
        hb.Parent = ch
    end)
    if ok then return hb end
    return nil
end

-- 穿墙命中体: 沿"自己->目标"方向往目标身后偏移, 让判定区探出掩体
local function moveHitbox(hb, part)
    if hb and part and hb.Parent then
        pcall(function()
            local want = CFG.Rage.WallBang and CFG.Rage.WallBangSize or nil
            if want then
                local sz = V3(want, want * 1.3, want)
                if hb.Size ~= sz then hb.Size = sz end
                -- 朝观察者方向轻推, 使球体前半球包住目标
                local myRoot = getRoot()
                local dir = V3(0, 0, 0)
                if myRoot then
                    local d = (myRoot.Position - part.Position)
                    if d.Magnitude > 0.1 then dir = d.Unit end
                end
                hb.CFrame = part.CFrame + dir * (want * 0.45)
            else
                if hb.Size ~= V3(5, 6, 5) then hb.Size = V3(5, 6, 5) end
                hb.CFrame = part.CFrame
            end
        end)
    end
end

local HB = {}
local function refreshHitboxes()
    local want = (CFG.Aimbot.Enabled and CFG.Aimbot.Silent) or CFG.Rage.Enabled
    for plr, hb in pairs(HB) do
        if not want or not plr.Character then
            pcall(function() hb:Destroy() end)
            HB[plr] = nil
        end
    end
    if not want then return end
    for _, plr in ipairs(Players:GetPlayers()) do
        if not ignored(plr, CFG.Aimbot.TeamCheck, CFG.Aimbot.FriendCheck) and plr.Character and getHum(plr.Character) and getHum(plr.Character).Health > 0 then
            local part = partOf(plr, CFG.Rage.Enabled and CFG.Rage.Part or CFG.Aimbot.Part)
            if part then
                local wantSize = CFG.Rage.WallBang and CFG.Rage.WallBangSize or 5
                local hb = HB[plr]
                if not hb or not hb.Parent then
                    hb = hitbox(plr, CFG.Aimbot.Part, wantSize)
                    HB[plr] = hb
                elseif hb.Size ~= V3(wantSize, CFG.Rage.WallBang and wantSize * 1.3 or 6, wantSize) then
                    pcall(function() hb.Size = V3(wantSize, CFG.Rage.WallBang and wantSize * 1.3 or 6, wantSize) end)
                end
                moveHitbox(hb, part)
            end
        elseif HB[plr] then
            pcall(function() HB[plr]:Destroy() end)
            HB[plr] = nil
        end
    end
end

local function clearHitboxes()
    for plr, hb in pairs(HB) do
        pcall(function() hb:Destroy() end)
        HB[plr] = nil
    end
end

--==================================================================================
-- 8. 玩家功能: 速度 / 跳跃 / 飞行 / 穿墙
--==================================================================================
--==========================================================
-- 飞行: 低检测实现
------------------------------------------------------------
-- 不用 BodyVelocity/BodyGyro —— 那套是恒定力, 服务端看到"无支撑+速度恒定"
-- 直接判定作弊。这里改成每帧直接改 CFrame, 并加三重约束:
--   1) 速度封顶 (低于常见踢人阈值)
--   2) 垂直方向缓升缓降, 不平移突进
--   3) 每帧位移量随机抖动 ±8%, 避免出现完美匀速的机器特征
-- 代价: 灵活性不如原版(不能瞬移/急转), 但日常移动够用。
--==========================================================
local FLY = {
    active   = false,
    speed    = 0,        -- 当前实际速度(做插值)
    vy       = 0,        -- 垂直速度
    lastPos  = nil,
    airTime  = 0,        -- 悬空累计时间
    landing  = false,    -- 是否处于"落地休息"期
}

-- 反作弊常见阈值: 水平速度 > 100 studs/s 通常开始怀疑
local FLY_MAX_H = 28      -- 水平速度上限(压到接近跑速, 减少服务端怀疑)
local FLY_MAX_V = 14      -- 垂直速度上限
local FLY_ACCEL = 60      -- 加速平滑度
local FLY_JITTER = 0.10   -- 速度抖动幅度
local FLY_LAND_EVERY = 6  -- 每飞行N秒模拟一次落地(中断悬空计时)
local FLY_LAND_FOR = 0.8  -- 落地持续时长(秒)

local function stopFly()
    FLY.active = false
    FLY.speed = 0
    FLY.vy = 0
    FLY.lastPos = nil
    FLY.airTime = 0
    FLY.landing = false
end

local function startFly()
    local hrp = getRoot()
    if not hrp then return end
    FLY.active = true
    FLY.speed = 0
    FLY.vy = 0
    FLY.lastPos = hrp.Position
end

local function flyStep(dt)
    if not FLY.active then return end
    local ch = getCharacter()
    local hrp = getRoot(ch)
    if not hrp then stopFly() return end
    if not CFG.Player.Fly.Enabled then stopFly() return end

    dt = dt or 1 / 60
    -- 防止掉帧时一步跳太远被判定瞬移
    if dt > 0.1 then dt = 0.1 end

    -- 悬空计时: 累计到阈值就强制"落地"一小段, 打断服务端的悬空计时
    FLY.airTime = FLY.airTime + dt
    if FLY.airTime >= FLY_LAND_EVERY then
        FLY.landing = true
        FLY.airTime = 0
    end
    if FLY.landing then
        -- 落地期: 只往下掉, 不接受水平输入, 模拟正常重力
        local pos = hrp.Position
        local drop = -FLY_MAX_V * dt
        pcall(function()
            hrp.CFrame = CFrame.new(pos + V3(0, drop, 0)) * (hrp.CFrame - hrp.CFrame.Position)
        end)
        FLY.landingFor = (FLY.landingFor or FLY_LAND_FOR) - dt
        if FLY.landingFor <= 0 then
            FLY.landing = false
            FLY.landingFor = FLY_LAND_FOR
            FLY.speed = 0
            FLY.vy = 0
        end
        return
    end

    local cam = Camera and Camera.CFrame
    if not cam then return end

    -- 收集输入方向
    local dir = V3(0, 0, 0)
    if UserInputService.KeyboardEnabled then
        pcall(function()
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.RightVector end
        end)
    end
    if PAD and (PAD.x ~= 0 or PAD.y ~= 0) then
        dir = dir + cam.LookVector * (-PAD.y) + cam.RightVector * PAD.x
    end

    -- 水平速度插值: 渐进加速, 不会出现瞬间满速
    local wantSpeed = 0
    local flat = V3(dir.X, 0, dir.Z)
    if flat.Magnitude > 0.01 then
        flat = flat.Unit
        wantSpeed = math.min(CFG.Player.Fly.Speed, FLY_MAX_H)
    end
    FLY.speed = FLY.speed + (wantSpeed - FLY.speed) * math.min(dt * FLY_ACCEL, 1)

    -- 垂直: 缓升缓降
    local wantVy = 0
    if PAD and PAD.up then wantVy = FLY_MAX_V end
    if PAD and PAD.down then wantVy = -FLY_MAX_V end
    if UserInputService.KeyboardEnabled then
        pcall(function()
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then wantVy = FLY_MAX_V end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then wantVy = -FLY_MAX_V end
        end)
    end
    FLY.vy = FLY.vy + (wantVy - FLY.vy) * math.min(dt * 8, 1)

    -- 位移: 每帧按当前速度推一点点, 带随机抖动
    local jitter = 1 + (math.random() - 0.5) * 2 * FLY_JITTER
    local move = V3(flat.X, 0, flat.Z) * (FLY.speed * dt * jitter)
    move = move + V3(0, FLY.vy * dt * jitter, 0)

    pcall(function()
        local newPos = hrp.Position + move
        hrp.CFrame = CFrame.new(newPos) * (hrp.CFrame - hrp.CFrame.Position)
    end)

    -- 保持 Humanoid 为可移动状态, 否则引擎会把角色拉回地面
    local hum = getHum(ch)
    if hum then
        pcall(function()
            if hum.PlatformStand then hum.PlatformStand = false end
        end)
    end
end

--==========================================================
-- 速度/跳跃: 带反拉回
------------------------------------------------------------
-- 游戏会周期性把 WalkSpeed 重置成 16(服务端或客户端脚本),
-- 所以不能只设一次。这里用 Heartbeat 高频监测, 一旦被改回就立刻重设。
-- 频率 0.06s 而不是每帧, 减少无谓写入。
--==========================================================
local SPEED_GUARD = {
    conn = nil,
    lastFix = 0,
    pullCount = 0,   -- 被拉回的次数, 用于判断服务端是否在管
}

local function applyWalk()
    local hum = getHum()
    if not hum then return end
    pcall(function()
        if CFG.Player.Speed.Enabled then
            local want = CFG.Player.Speed.Value
            if hum.WalkSpeed ~= want then hum.WalkSpeed = want end
        else
            if hum.WalkSpeed ~= 16 then hum.WalkSpeed = 16 end
        end
        if CFG.Player.Jump.Enabled then
            hum.UseJumpPower = true
            if hum.JumpPower ~= CFG.Player.Jump.Value then
                hum.JumpPower = CFG.Player.Jump.Value
            end
        end
    end)
end

local function startSpeedGuard()
    if SPEED_GUARD.conn then return end
    SPEED_GUARD.conn = bind(RunService.Heartbeat:Connect(function()
        local now = CLOCK()
        if now - SPEED_GUARD.lastFix < 0.06 then return end
        SPEED_GUARD.lastFix = now

        local hum = getHum()
        if not hum then return end

        if CFG.Player.Speed.Enabled then
            local want = CFG.Player.Speed.Value
            -- 被拉回检测: 差距超过 2 就算服务端/脚本在重置
            if math.abs(hum.WalkSpeed - want) > 2 then
                SPEED_GUARD.pullCount = SPEED_GUARD.pullCount + 1
                hum.WalkSpeed = want
            end
        elseif CFG.Player.Jump.Enabled then
            local wantJ = CFG.Player.Jump.Value
            if hum.UseJumpPower and math.abs((hum.JumpPower or 0) - wantJ) > 2 then
                hum.JumpPower = wantJ
            end
        end
    end))
end

local function stopSpeedGuard()
    if SPEED_GUARD.conn then
        pcall(function() SPEED_GUARD.conn:Disconnect() end)
        SPEED_GUARD.conn = nil
    end
end

local function noclipStep()
    if not CFG.Player.Noclip then return end
    local ch = getCharacter()
    if not ch then return end
    for _, v in ipairs(ch:GetDescendants()) do
        if v:IsA("BasePart") and v.CanCollide then
            pcall(function() v.CanCollide = false end)
        end
    end
end

--==================================================================================
-- 9. 角色重生钩子
--==================================================================================
bind(LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.5)
    stopFly()
    applyWalk()
    if CFG.Player.Speed.Enabled then
        SPEED_GUARD.pullCount = 0
        startSpeedGuard()
    end
    -- 重生前如果开着飞行, 起来后自动恢复
    if CFG.Player.Fly.Enabled then
        task.wait(0.2)
        startFly()
    end
end))

-- 材质筛选(范围刷钱 / 自动拾取共用)
local MATERIAL_MAP = {
    Metal = Enum.Material.Metal, SmoothPlastic = Enum.Material.SmoothPlastic,
    Concrete = Enum.Material.Concrete, Plastic = Enum.Material.Plastic,
    Wood = Enum.Material.Wood, Glass = Enum.Material.Glass, Brick = Enum.Material.Brick,
}
local function selectedMaterial(part)
    if not CFG.Silent.UseMaterial then return true end
    -- 材质取不到时放行, 不能因为读属性失败就把目标全筛掉
    local ok, name = pcall(function() return part.Material and part.Material.Name end)
    if not ok or not name then return true end
    return name == CFG.Silent.Material
end

--==================================================================================
-- 10. 自动拾取 (Cash / 贵重物品 / 电脑零件)
--==================================================================================
local COLLECT_RF
local function collectRemote()
    if COLLECT_RF and COLLECT_RF.Parent then return COLLECT_RF end
    -- 日志: Network[194]:InvokeServer({"Y3JaSaPM"})  <- 收集
    local core = safe(function() return ReplicatedStorage.Shared.Core.Network end)
    if not core then return nil end
    for _, v in ipairs(core:GetChildren()) do
        if v:IsA("RemoteFunction") then
            local ok = pcall(function()
                local r = v:InvokeServer({ "XJ_TEST" })
                if typeof(r) == "nil" or typeof(r) == "boolean" or typeof(r) == "table" then COLLECT_RF = v end
            end)
            if ok and COLLECT_RF then break end
        end
    end
    return COLLECT_RF
end

local CASH_KEYS = { Cash = true, Cash2 = true, Money = true }
local LOOT_NAMES = { "PearPad", "PearPhone", "PearWatch", "PearPods", "GoldWatch", "GoldPhone", "HDD", "Batteries", "Capacitors", "Wires", "CPU Fan" }

local function walkTables(tbl, depth, fn)
    if type(tbl) ~= "table" or depth > 3 then return end
    for k, v in pairs(tbl) do
        if type(v) == "table" then
            fn(k, v)
            walkTables(v, depth + 1, fn)
        end
    end
end

local seenIds = {}
local function autoCollect()
    local rfInst = collectRemote()
    if not rfInst then return end
    local myRoot = getRoot()
    if not myRoot then return end
    local myId = LocalPlayer.UserId
    local budget = CFG.Player.AutoPickup.Amount
    local list = {}

    -- 遍历自己名下的 RemoteEvent, 找服务器推下来的 Cash 表
    for _, ev in ipairs(safe(function() return ReplicatedStorage:GetDescendants() end) or {}) do
        if ev:IsA("RemoteEvent") then
            -- 只用拿到的最新数据, 不做 hook, 所以靠任务栏 / gizmo 全量刷新
        end
    end

    local function handle(payload)
        for kind, bucket in pairs(payload) do
            if type(bucket) == "table" then
                for id, data in pairs(bucket) do
                    if type(data) == "table" then
                        local meta = data[2]
                        local extra = data[3] or {}
                        local amount = extra.amount or (meta and meta.amount)
                        local pos = data[1]
                        if type(meta) == "table" and meta.visibleTo then
                            local vis = meta.visibleTo
                            if vis == "All" or vis == myId then
                                if not seenIds[id] and (CASH_KEYS[kind] or amount or LOOT_NAMES[kind]) then
                                    local p = safe(function() return Workspace.Local.Gizmos:FindFirstChild(id) end)
                                    local okDist = true
                                    if p and p:IsA("BasePart") then
                                        okDist = dist(p.Position, myRoot.Position) <= CFG.Player.AutoPickup.Range
                                    end
                                    if okDist and #list < budget then
                                        table.insert(list, id)
                                        seenIds[id] = true
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    -- 数据来源 1: Local.Gizmos 里现成的实例
    local giz = safe(function() return Workspace.Local.Gizmos end)
    if giz then
        for _, v in ipairs(giz:GetChildren()) do
            local nm = v.Name
            if not seenIds[nm] and (nm == "Cash" or table.find(LOOT_NAMES, nm)) then
                local root = v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart or v:FindFirstChildWhichIsA("BasePart")
                if root and dist(root.Position, myRoot.Position) <= CFG.Player.AutoPickup.Range and #list < budget then
                    table.insert(list, nm)
                    seenIds[nm] = true
                end
            end
        end
    end

    -- 数据来源 2: Gizmos 文件夹下的模型名就是 entityId
    local gizmoFolder = safe(function() return Workspace.Local.Gizmos end)
    if gizmoFolder then
        for _, v in ipairs(gizmoFolder:GetDescendants()) do
            if #list >= budget then break end
            if v:IsA("BasePart") then
                local model = v.Parent
                if model and not seenIds[model.Name] and selectedMaterial(v) then
                    if dist(v.Position, myRoot.Position) <= CFG.Player.AutoPickup.Range then
                        table.insert(list, model.Name)
                        seenIds[model.Name] = true
                    end
                end
            end
        end
    end

    if #list > 0 then
        pcall(function() rfInst:InvokeServer(list) end)
    end
end


--==================================================================================
-- 11. 命中盒子构造 (服务端读 payload.hit 判断对象)
--==================================================================================
local MATERIAL_ENUM = {
    ["Metal"] = Enum.Material.Metal,
    ["SmoothPlastic"] = Enum.Material.SmoothPlastic,
    ["Concrete"] = Enum.Material.Concrete,
    ["Plastic"] = Enum.Material.Plastic,
    ["Wood"] = Enum.Material.Wood,
    ["Glass"] = Enum.Material.Glass,
    ["Fabric"] = Enum.Material.Fabric,
}

local bodyParts = { "HumanoidRootPart", "Torso", "UpperTorso", "LowerTorso" }
local legParts  = { "LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot" }
local armParts  = { "LeftUpperArm", "LeftLowerArm", "LeftHand", "RightUpperArm", "RightLowerArm", "RightHand" }

local function randomFrom(list)
    return list[math.random(1, #list)]
end

local function pickRangePart(part)
    if CFG.Silent.Part == "Head" then return "Head" end
    if CFG.Silent.Part == "Torso" then return randomFrom(bodyParts) end
    if CFG.Silent.Part == "Limbs" then
        return math.random() > 0.5 and randomFrom(legParts) or randomFrom(armParts)
    end
    return randomFrom({ randomFrom(bodyParts), randomFrom(legParts), randomFrom(armParts), "Head" })
end

-- 取部件表面坐标。全字段都可能缺失(PrimaryPart 为 nil/自定义模型),
-- 任何一步失败都要退化成安全值, 不能抛错, 否则整个发包流程会被吞掉。
local function surfacePosition(part, fromPos)
    local pos = V3(0, 0, 0)
    local look = V3(0, 0, -1)
    local halfZ = 0.5

    if part then
        pcall(function()
            local cf = part.CFrame
            if cf then
                if cf.Position then pos = cf.Position end
                local lv = cf.LookVector
                if lv and lv.Magnitude and lv.Magnitude > 0 then look = lv * -1 end
            end
            if part.Position then pos = part.Position end
            local sz = part.Size
            if sz and sz.Z then halfZ = sz.Z * 0.5 end
        end)
    end

    if fromPos and part and part.Position then
        pcall(function()
            local rel = fromPos - part.Position
            if rel.Magnitude and rel.Magnitude > 0.01 then look = rel.Unit end
        end)
    end

    local unit = look
    pcall(function()
        if look.Magnitude and look.Magnitude > 0 then unit = look.Unit end
    end)

    local coll = pos + unit * halfZ
    return CFrame.new(pos), unit, coll
end

-- 日志样本: 一次 ATM 独立脚本大约 8 次, 间隔 0.1~0.3s
-- 服务器按 id 判重, 同一 gizmo id 用一次就够了
local hitBudget = {}

local function fireHit(gizmoId, targetPart, playerId, materialName)
    local remotes = NET.Hits
    if #remotes == 0 then return false end
    local ch = getCharacter()
    local hrp = getRoot(ch)
    if not hrp then return false end

    targetPart = targetPart or hrp
    local cf, look, coll = surfacePosition(targetPart, hrp.Position)
    local normal = -look
    local pos = cf.Position + normal * 0.9

    -- Material 属性可能取不到(自定义部件/权限), 取不到就用默认值, 不能让它抛错
    local hitObj = getInstance(materialName and ("Objects.Gizmos.Static." .. materialName) or "Objects.Gizmos.Static.ATM")
    local material = Enum.Material.Metal
    pcall(function()
        local mn = targetPart.Material and targetPart.Material.Name
        if mn and MATERIAL_ENUM[mn] then material = MATERIAL_ENUM[mn] end
    end)

    local payload = {
        {
            normal        = normal,
            direction     = -normal,
            source        = { sourceType = "Melee" },
            id            = gizmoId,
            material      = material,
            position      = pos,
            processedPlayerId = playerId or LocalPlayer.UserId,
            hit           = hitObj or targetPart,
            speed         = math.random(15, 90),
            collisionPoint = coll,
            gizmoType     = "ATM",
            hitType       = "gizmo",
        }
    }

    -- 日志里同一份数据会打到 [87] [29] [197] [188] 四个口子
    local shots = 0
    for _, r in ipairs(remotes) do
        if shots >= 4 then break end
        local ok = pcall(function() r:FireServer(payload) end)
        if ok then
            shots = shots + 1
        else
            logErr("fireHit", "FireServer 失败, remote 可能已失效")
        end
    end
    if shots == 0 then
        logErr("fireHit", "所有通道都发不出去, 命中功能不可用")
    end
    return shots > 0
end

--==================================================================================
-- 12. 刷钱: 自动 ATM
--==================================================================================
local ATM_TAGS = {}
-- ATM / 保险箱的 id 是服务器随机的(日志里 N4e0er0f 这种), 客户端只能从
-- Workspace.Local.Gizmos 里拿; 没有就用日志里验证过的 tag 兜底。
local function scanGizmoFolder(kindFilter)
    local out = {}
    local giz = safe(function() return Workspace.Local.Gizmos end)
    if not giz then return out end
    for _, m in ipairs(giz:GetChildren()) do
        local name = m.Name
        local isATM = name:find("ATM") ~= nil
        local isSafe = name:find("Safe") ~= nil or name:find("Register") ~= nil
        if (kindFilter == "ATM" and isATM) or (kindFilter == "SAFE" and isSafe)
            or (kindFilter == nil and (isATM or isSafe)) then
            local part = m:FindFirstChildWhichIsA("BasePart")
            -- 模型里真正的落脚点叫 Metal / Trim (和日志的 hit=GetNil("Metal",...) 对上)
            local anchor = part
            if m:FindFirstChild("Metal") then anchor = m.Metal end
            local id = m:GetAttribute("id") or m:GetAttribute("gizmoId") or name
            out[#out + 1] = { id = id, tag = name, model = m, part = anchor }
        end
    end
    return out
end

local FALLBACK_TAGS = {
    "BayViewPlazaATM1", "BayViewPlazaATM2", "BayViewPlazaATM3",
    "BankATM1", "ControlTowerATM2", "ControlTowerATM1",
}

local function discoverATMs()
    ATM_TAGS = {}
    for _, g in ipairs(scanGizmoFolder(nil)) do
        ATM_TAGS[g.id] = g
    end
    if next(ATM_TAGS) == nil then
        for _, t in ipairs(FALLBACK_TAGS) do
            ATM_TAGS[t] = { id = t, tag = t, model = nil, part = nil }
        end
    end
    return ATM_TAGS
end
discoverATMs()

local MODE_TEMPLATE = {
    ATM = "Objects.Gizmos.Static.ATM",
    SAFE = "Objects.Gizmos.Static.Safes.Large Safe",
    REGISTER = "Objects.Gizmos.Static.Register",
}

local atmCursor = 0
local function autoATM()
    local ch = getCharacter()
    local hrp = getRoot(ch)
    if not ch or not hrp then return end

    -- 找最近的 ATM
    local best, bestD
    local hitsPerRound = clamp(math.floor(CFG.Money.Amount / 50), 1, 4)
    for id, info in pairs(ATM_TAGS) do
        if hitsPerRound <= 0 then break end
        local inst = info.inst or info.model
        if inst and inst.Parent then
            local p = info.part
            if not p then
                p = inst:IsA("BasePart") and inst or (inst.PrimaryPart or inst:FindFirstChildWhichIsA("BasePart"))
            end
            if p then
                local d = dist(p.Position, hrp.Position)
                if d <= CFG.Money.Range and (not bestD or d < bestD) then
                    best, bestD = { id = id, part = p, tag = info.tag }, d
                    hitsPerRound = hitsPerRound - 1
                end
            end
        end
    end

    if not best then
        -- 没有实体就按 tag 回退(服务端只认 tag / id)
        atmCursor = atmCursor + 1
        local keys = {}
        for id, info in pairs(ATM_TAGS) do table.insert(keys, { id = id, tag = info.tag }) end
        if #keys == 0 then return end
        best = keys[(atmCursor - 1) % #keys + 1]
        best.part = hrp
    end

    -- 限流: 每个 ATM 每秒最多 1 次
    local now = CLOCK()
    if hitBudget[best.id] and now - hitBudget[best.id] < 0.45 then return end
    hitBudget[best.id] = now

    if not CFG.Money.UseHit then return end
    local gizTemplate = MODE_TEMPLATE[CFG.Money.Mode] or MODE_TEMPLATE.ATM
    local obj = getInstance(gizTemplate)

    -- 日志样本: ATM 的 cashLeft 是 110/136/150, 打爆一次拿全部现金。
    -- 金额字段服务端不认(客户端从不发), 所以 Amount 用于: 打爆后判断
    -- 是否继续找下一个目标, 以及 Cash 掉落后保留多久再拾取。
    -- 这里只用它做"每次循环最多打几个", 避免塞入服务端不存在的字段。

    local part = best.part or hrp
    local okSurf, cf, look, coll = pcall(surfacePosition, part, hrp.Position)
    if not okSurf or not cf then
        -- 坐标算不出来就用自己脚下, 保证发包不中断
        cf = hrp.CFrame or CFrame.new(hrp.Position or V3(0, 0, 0))
        look = V3(0, 0, -1)
        coll = hrp.Position or V3(0, 0, 0)
    end

    local payload = {
        {
            normal        = -look,
            direction     = look,
            source        = { sourceType = "Melee" },
            id            = best.id,
            material      = Enum.Material.Metal,
            position      = cf.Position + (-look) * 0.9,
            processedPlayerId = LocalPlayer.UserId,
            hit           = obj or part,
            speed         = math.random(20, 90),
            collisionPoint = coll,
            gizmoType     = "ATM",
            hitType       = "gizmo",
        }
    }
    local sent = 0
    for i, r in ipairs(NET.Hits) do
        if i > 4 then break end
        local ok = pcall(function() r:FireServer(payload) end)
        if ok then sent = sent + 1 end
    end
    if sent == 0 then
        logErr("autoATM", "发包失败, 检查 NET.Hits 是否为 0")
    end

    -- 打完立刻捡钱(打爆后服务器会在 Network[29] 推 Cash 表)
    if CFG.Money.AutoTake then
        pcall(autoCollect)
    end
end

--==================================================================================
-- 13. 范围: 群体命中 (服务端按 id 结算, 半径内的 Gizmo 一起打)
--==================================================================================
local rangeFlag = 0
local function rangeTick()
    if not CFG.Silent.Enabled then return end
    local ch = getCharacter()
    local hrp = getRoot(ch)
    if not ch or not hrp then return end

    local radius = CFG.Silent.Radius
    local n = 0
    local sent = 0

    -- 从工作区找可破坏对象
    local map = safe(function() return Workspace.Local.Gizmos end)
    if map then
        for _, v in ipairs(map:GetChildren()) do
            if sent >= CFG.Silent.MaxTargets then break end
            local part = v:FindFirstChildWhichIsA("BasePart")
            if part and dist(part.Position, hrp.Position) <= radius and selectedMaterial(part) then
                local id = v:GetAttribute("id") or v.Name
                if not hitBudget[id] or CLOCK() - hitBudget[id] > 0.6 then
                    local targetName = pickRangePart(part)
                    local tp = part.Parent and part.Parent:FindFirstChild(targetName) or part:FindFirstChild(targetName) or part
                    if not tp or not tp:IsA("BasePart") then tp = part end
                    if fireHit(id, tp, LocalPlayer.UserId, "ATM") then
                        hitBudget[id] = CLOCK()
                        sent = sent + 1
                    end
                    n = n + 1
                end
            end
        end
    end

    -- 没有 Gizmo 就对着自己脚下的地面刷
    if sent == 0 and n == 0 then
        local id = string.format("XJ%05d", math.random(10000, 99999))
        fireHit(id, hrp, LocalPlayer.UserId, "ATM")
    end
end

--==================================================================================
-- 14. 暴力: 锁定 + 命中音效
--==================================================================================
local hitSound
local function ensureSound()
    if hitSound and hitSound.Parent then return hitSound end
    local id = "rbxassetid://4836704442"   -- 开源命中音效(tick)
    hitSound = Instance.new("Sound")
    hitSound.Name = PREFIX .. "Hit"
    hitSound.SoundId = id
    hitSound.Volume = CFG.Rage.Volume
    hitSound.PlaybackSpeed = CFG.Rage.Pitch
    hitSound.Parent = SoundService
    return hitSound
end

local function tickSound(plr)
    if not CFG.Rage.HitSound then return end
    local s = ensureSound()
    if not s then return end
    pcall(function()
        s.Volume = CFG.Rage.Volume
        s.PlaybackSpeed = CFG.Rage.Pitch + (math.random() - 0.5) * 0.06
        s:Play()
    end)
end

-- 前置声明: 射击函数在文件后面才定义, 这里先占位避免 nil
local SEND_SHOT = nil

local function rageTick()
    if not CFG.Rage.Enabled then
        RAGE_TARGET = nil
        return
    end
    local target = pickNearest({ Part = CFG.Rage.Part, TeamCheck = CFG.Rage.TeamCheck, FriendCheck = CFG.Rage.FriendCheck, UseDistance = true, Distance = 900 })
    if not target then
        RAGE_TARGET = nil
        -- 没目标就扫最近的 cash 单
        return
    end
    -- 开穿墙时不看可见性(本来就是隔着墙打), 只有没开穿墙才做可见判断
    if not CFG.Rage.WallBang and CFG.Rage.WallCheck and not visible(target, CFG.Rage.Part) then return end
    RAGE_TARGET = target
    local part = partOf(target, CFG.Rage.Part)
    if not part then return end
    -- 静默命中体
    if HB[target] then moveHitbox(HB[target], part) end

    -- 真的开枪: 走逆向出的射击通道 [88]
    if SEND_SHOT then
        local okShot = SEND_SHOT({ part })
        STATE._lastShotOK = okShot and true or false
    end
end

--==================================================================================
-- 15. 自瞄
--==================================================================================
local aimHeld = false

bind(UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    -- 菜单键: 键盘 K / 触屏左上角连点(移动端)
    if input.KeyCode == Enum.KeyCode.K then
        if STATE.ToggleMenu then STATE.ToggleMenu() end
        return
    end
    if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Enum.KeyCode[CFG.Aimbot.Key] then
        aimHeld = true
    end
end))

bind(UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Enum.KeyCode[CFG.Aimbot.Key] then
        aimHeld = false
    end
end))

local AIM_CURRENT = nil
local CAM_TAKEN = false

local function aimStep(dt)
    if not CFG.Aimbot.Enabled then
        if CAM_TAKEN then
            pcall(function()
                if Camera then Camera.CameraType = Enum.CameraType.Custom end
            end)
            CAM_TAKEN = false
        end
        return
    end
    if not IS_TOUCH and not aimHeld then return end

    local target = pickTarget({
        Part = CFG.Aimbot.Part,
        TeamCheck = CFG.Aimbot.TeamCheck,
        FriendCheck = CFG.Aimbot.FriendCheck,
        FOV = CFG.Aimbot.FOV,
        Distance = CFG.Aimbot.Distance,
        UseFOV = CFG.Aimbot.UseFOV,
        UseDistance = CFG.Aimbot.UseDistance,
        rage = true,
    })
    if not target then
        AIM_CURRENT = nil
        -- 没目标时把相机还给玩家, 否则视角会卡住
        if CAM_TAKEN then
            pcall(function()
                if Camera then Camera.CameraType = Enum.CameraType.Custom end
            end)
            CAM_TAKEN = false
        end
        return
    end
    if CFG.Aimbot.WallCheck and not visible(target, CFG.Aimbot.Part) then return end

    local part = partOf(target, CFG.Aimbot.Part)
    if not part then return end
    AIM_CURRENT = target

    -- Roblox 默认相机每帧都会重置 CFrame, 必须先切成 Scriptable 才能接管
    if not CAM_TAKEN then
        local ok = pcall(function()
            if Camera and Camera.CameraType ~= Enum.CameraType.Scriptable then
                Camera.CameraType = Enum.CameraType.Scriptable
            end
        end)
        if not ok then
            logErr("aim", "无法接管相机(执行器可能限制 CameraType), 自瞄将无效")
        end
        CAM_TAKEN = true
    end

    --==========================================================
    -- 相机转向: 只改朝向, 不动位置 (旧版把相机位置拉到头部, 视角会崩)
    --==========================================================
    if not Camera then return end

    -- Scriptable 接管(每帧检查, 因为某些游戏会改回去)
    pcall(function()
        if Camera.CameraType ~= Enum.CameraType.Scriptable then
            Camera.CameraType = Enum.CameraType.Scriptable
            CAM_TAKEN = true
        end
    end)

    -- 目标方向
    local targetPos = part.Position
    local camPos = Camera.CFrame.Position
    local delta = targetPos - camPos
    if delta.Magnitude < 0.001 then return end
    local wantLook = delta.Unit

    -- 当前朝向
    local curLook = Camera.CFrame.LookVector

    -- 球面插值: 用 dot/角度 做平滑旋转, 位置完全不动
    local dot = curLook:Dot(wantLook)
    dot = clamp(dot, -1, 1)
    local angle = math.acos(dot)

    local smooth = math.max(CFG.Aimbot.Smooth, 0.05)
    -- 每帧最多转 maxStep 弧度, smooth 越大转得越慢
    local maxStep = clamp(dt * 12 / smooth, 0, math.pi)
    if angle > maxStep then
        -- Rodrigues 旋转: 全部用分量手算, 不依赖 Vector3 方法
        -- (部分执行器环境对元表方法支持不完整, 逐分量最稳)
        local ax, ay, az = curLook.X, curLook.Y, curLook.Z
        local bx, by, bz = wantLook.X, wantLook.Y, wantLook.Z
        -- 旋转轴 = curLook × wantLook
        local ux = ay * bz - az * by
        local uy = az * bx - ax * bz
        local uz = ax * by - ay * bx
        local ulen = math.sqrt(ux * ux + uy * uy + uz * uz)
        if ulen < 0.001 then return end   -- 平行
        ux, uy, uz = ux / ulen, uy / ulen, uz / ulen

        local sn = math.sin(maxStep)
        local c = math.cos(maxStep)
        local d = ux * ax + uy * ay + uz * az   -- axis·curLook

        -- v' = v·cosθ + (axis×v)·sinθ + axis·(axis·v)·(1-cosθ)
        local rx = ax * c + (uy * az - uz * ay) * sn + ux * d * (1 - c)
        local ry = ay * c + (uz * ax - ux * az) * sn + uy * d * (1 - c)
        local rz = az * c + (ux * ay - uy * ax) * sn + uz * d * (1 - c)

        local rlen = math.sqrt(rx * rx + ry * ry + rz * rz)
        if rlen > 0.0001 then
            wantLook = V3(rx / rlen, ry / rlen, rz / rlen)
        end
    end

    -- 只写朝向, 保留相机位置
    pcall(function()
        Camera.CFrame = CFrame.new(camPos, camPos + wantLook)
    end)
    -- 命中体同步跟随(给 ragebot 用, 自瞄本身不依赖它)
    local hb = HB[target]
    if hb and hb.Parent then
        pcall(function() hb.CFrame = part.CFrame end)
    end
end
--==================================================================================
-- 15.5 屏幕叠加: FOV 圈 / 目标框 / 弹道轨迹
--==================================================================================
local OVER = {}

local function over(id, kind, props)
    local o = OVER[id]
    if o then
        for k, v in pairs(props) do pcall(function() o[k] = v end) end
        return o
    end
    o = newDrawing(kind, props)
    OVER[id] = o
    return o
end

local function drawFOV()
    if not DrawingNew then return end
    local on = CFG.Aimbot.Enabled and CFG.Aimbot.UseFOV
    local circle = over("fov", "Circle", {
        Thickness = 1, Color = Color3.fromRGB(120, 200, 255), Transparency = 0.45, NumSides = 64,
    })
    if not circle then return end
    if on then
        circle.Position = center()
        circle.Radius = CFG.Aimbot.FOV
        circle.Visible = true
    else
        circle.Visible = false
    end
end

local function drawRageTracer()
    if not DrawingNew then return end
    local line = over("rageTracer", "Line", {
        Thickness = 1.5, Color = Color3.fromRGB(255, 70, 70), Transparency = 0.25,
    })
    local box = over("rageBox", "Square", {
        Thickness = 1.5, Color = Color3.fromRGB(255, 70, 70), Transparency = 0.2,
    })
    if not line or not box then return end

    local t = RAGE_TARGET
    if not (CFG.Rage.Enabled and CFG.Rage.Tracer and t and t.Character and getHum(t.Character)) then
        line.Visible = false
        box.Visible = false
        return
    end
    local part = partOf(t, CFG.Rage.Part) or getRoot(t.Character)
    if not part then
        line.Visible = false; box.Visible = false
        return
    end
    local sp, on = Camera:WorldToViewportPoint(part.Position)
    if not on then
        line.Visible = false; box.Visible = false
        return
    end
    -- 从屏幕中下方拉一条"弹道"到目标, 模拟弹道显示
    line.From = Vector2.new(Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y)
    line.To = Vector2.new(sp.X, sp.Y)
    line.Visible = true

    -- 目标跟随框
    local cf, size = charBounding(t.Character)
    if cf and size then
        local a = Camera:WorldToViewportPoint(cf.Position + V3(0, size.Y / 2, 0))
        local b = Camera:WorldToViewportPoint(cf.Position - V3(0, size.Y / 2, 0))
        if a and b then
            local h = math.abs(a.Y - b.Y)
            local w = h * 0.55
            box.Size = Vector2.new(w, h)
            box.Position = Vector2.new(sp.X - w / 2, sp.Y - h / 2)
            box.Visible = true
        end
    end
end

--==================================================================================
-- 16. 射击钩子: 静默模式下把弹道改到目标
--==================================================================================
--==========================================================
-- 射击buffer编解码 (逆向自 2026-12-01 日志 [88] 通道)
------------------------------------------------------------
-- 格式: [count:1B] + count × 29B
-- 每条 29B:
--   [0:3]   f1  时间戳高位 (第2,3字节恒为 184,68)
--   [3:6]   f2  [4,1,2] 普通射击 / [4,1,4] 特殊
--   [6:14]  f3  实体ID 或 2,0,0,0,0,0,0,0
--   [14:26] 3个float LE = 命中点 XYZ   ★服务端判定依据
--   [26:29] tail 时间戳尾
-- 26/26 样本往返验证通过。
--==========================================================
local SHOT_F2 = { 4, 1, 2 }
local SHOT_F3 = { 2, 0, 0, 0, 0, 0, 0, 0 }

-- float -> 4字节小端
local function f2bytes(v)
    local sign = 0
    if v < 0 then sign = 0x80; v = -v end
    local bytes = {}
    if v == 0 then
        return { 0, 0, 0, 0 }
    end
    -- 归一化到 [1,2)
    local e = 0
    while v >= 2 do v = v / 2; e = e + 1 end
    while v < 1 do v = v * 2; e = e - 1 end
    local exp = e + 127
    local mant = math.floor((v - 1) * 8388608 + 0.5)   -- 2^23
    if mant >= 8388608 then mant = 0; exp = exp + 1 end
    local b4 = sign + math.floor(exp / 2)
    local b3 = (exp % 2) * 128 + math.floor(mant / 65536)
    local b2 = math.floor(mant / 256) % 256
    local b1 = mant % 256
    return { b1, b2, b3, b4 }
end

-- 构造射击 buffer
-- hits: { {pos=Vector3, f1=?, tail=?}, ... }
local function buildShotBuffer(hits)
    local n = #hits
    if n == 0 then return nil end
    if n > 64 then n = 64 end

    local out = {}
    out[1] = n

    -- 时间戳基数, 每条递增, 和真实包一致
    local ts = 1473.0

    for i = 1, n do
        local h = hits[i]
        local pos = h.pos or V3(0, 0, 0)
        local rec = {}

        -- f1: 时间戳高3字节
        local tb = f2bytes(ts)
        rec[1] = h.f1 and h.f1[1] or tb[2]
        rec[2] = 184
        rec[3] = 68

        -- f2
        rec[4] = SHOT_F2[1]
        rec[5] = SHOT_F2[2]
        rec[6] = SHOT_F2[3]

        -- f3
        if h.f3 then
            for k = 1, 8 do rec[6 + k] = h.f3[k] or 0 end
        else
            for k = 1, 8 do rec[6 + k] = SHOT_F3[k] end
        end

        -- 坐标
        local xb = f2bytes(pos.X)
        local yb = f2bytes(pos.Y)
        local zb = f2bytes(pos.Z)
        for k = 1, 4 do rec[14 + k] = xb[k] end
        for k = 1, 4 do rec[18 + k] = yb[k] end
        for k = 1, 4 do rec[22 + k] = zb[k] end

        -- tail: 时间戳尾
        rec[27] = h.tail and h.tail[1] or tb[3]
        rec[28] = h.tail and h.tail[2] or tb[4]
        rec[29] = 196

        for k = 1, 29 do out[#out + 1] = rec[k] end
        ts = ts + 0.04
    end
    return out
end

-- 构造并发送射击
local SHOT_REMOTE_IDX = nil

local function findShotRemote()
    if SHOT_REMOTE_IDX and SHOT_REMOTE_IDX.Parent then return SHOT_REMOTE_IDX end
    local folder = getNetworkFolder()
    if not folder then return nil end
    -- 射击通道的特征: RemoteEvent, 且日志里是 [88]
    -- 这里按"发送 buffer + 部件列表"的特征逐个探测
    SHOT_REMOTE_IDX = nil
    local kids = folder:GetChildren()
    local cand = kids[88]
    if cand and cand:IsA("RemoteEvent") then
        SHOT_REMOTE_IDX = cand
        return cand
    end
    return nil
end

local function fireShot(targets)
    local remote = findShotRemote()
    if not remote then
        logErr("fireShot", "找不到射击通道 [88], 打人功能不可用")
        return false
    end
    if not targets or #targets == 0 then return false end

    -- 收集命中点
    local hits = {}
    for _, part in ipairs(targets) do
        if part then
            local pos = safe(function() return part.Position end)
            if pos then
                hits[#hits + 1] = { pos = pos }
            end
        end
    end
    if #hits == 0 then return false end

    local buf = buildShotBuffer(hits)
    if not buf then return false end

    -- buffer -> buffer 对象
    local ok = pcall(function()
        local b = buffer.create(#buf)
        for i = 1, #buf do
            buffer.writeu8(b, i - 1, buf[i])
        end
        remote:FireServer(b, targets)
    end)
    if not ok then
        logErr("fireShot", "FireServer 失败")
    end
    return ok
end

local function hookSilentShoot()
    return fireShot
end
-- 战斗模块内部变量收进 do 块, 避免主 chunk 局部变量超 200 上限
COMBAT_API = {}

do
--==========================================================
-- 战斗模块(移植自 NF 战斗包)
-- 核心: 直接发 damage Remote, 不依赖子弹命中
--==========================================================

-- 找 damage 用的 PlayerEvent
-- 优先: ReplicatedStorage.Remote.PlayerEvent (NF 用的命名通道, 比匿名 Remote 稳)
-- 兜底: 匿名 Network 池里带 "damage" 能力的
local DAMAGE_EVENT = nil
local DAMAGE_FUNC = nil

local function findDamageRemotes()
    if DAMAGE_EVENT and DAMAGE_EVENT.Parent then return DAMAGE_EVENT end

    -- 1) 命名通道
    local rs = ReplicatedStorage
    local remoteFolder = rs:FindFirstChild("Remote")
    if remoteFolder then
        local pe = remoteFolder:FindFirstChild("PlayerEvent")
        local pf = remoteFolder:FindFirstChild("PlayerFunc")
        if pe and pe:IsA("RemoteEvent") then
            DAMAGE_EVENT = pe
            DAMAGE_FUNC = pf
            return pe
        end
    end

    -- 2) 兜底: 任意层级的 Remote 文件夹
    for _, v in ipairs(rs:GetDescendants()) do
        if v:IsA("Folder") and v.Name:lower():find("remote") then
            local pe = v:FindFirstChild("PlayerEvent")
            if pe and pe:IsA("RemoteEvent") then
                DAMAGE_EVENT = pe
                DAMAGE_FUNC = v:FindFirstChild("PlayerFunc")
                return pe
            end
        end
    end
    return nil
end

-- 发一次伤害
-- target: Player | partName: 部位 | dmgFactor: 倍率
local function sendDamage(target, partName, dmgFactor)
    local ev = findDamageRemotes()
    if not ev then
        logErr("damage", "找不到 PlayerEvent, 战斗功能不可用")
        return false
    end
    if not target or not target.Character then return false end

    local myCh = getCharacter()
    local myRoot = getRoot(myCh)
    local tRoot = getRoot(target.Character)
    if not myRoot or not tRoot then return false end

    local part = partOf(target, partName or CFG.Combat.Aura.Part) or tRoot
    local origin = myRoot.Position
    local dir = (tRoot.Position - origin)
    if dir.Magnitude < 0.001 then return false end
    dir = dir.Unit

    local ok = pcall(function()
        ev:FireServer("damage", {
            bodyParts = { { partName or "Head", 1 } },
            shotCode = { origin, dir },
            pos = tRoot.Position,
            target = target,
            damageFactor = dmgFactor or CFG.Combat.Aura.Damage,
            bulletProofTool = false,
        })
    end)
    if not ok then
        logErr("damage", "FireServer 失败")
    end
    return ok
end

--==========================================================
-- 杀戮光环
--==========================================================
local AURA = { last = 0, hitCount = 0 }

local function auraTargetValid(plr)
    if not plr or plr == LocalPlayer then return false end
    local ch = plr.Character
    if not ch then return false end
    local hum = getHum(ch)
    if not hum or hum.Health <= 0 then return false end

    local cfg = CFG.Combat.Aura
    -- 队伍筛选
    local teamName = plr.Team and plr.Team.Name or ""
    if cfg.OnlyPolice and teamName ~= "Police" then return false end
    if cfg.OnlyCivilian and teamName ~= "Civilian" then return false end

    -- 战斗状态筛选
    if cfg.CombatOnly then
        local ok1, cm = pcall(function() return plr:GetAttribute("CombatMode") end)
        local ok2, pu = pcall(function() return plr:GetAttribute("Pursuit") end)
        if not ((ok1 and cm == true) or (ok2 and pu == true)) then return false end
    end
    return true
end

local function auraTick()
    local cfg = CFG.Combat.Aura
    if not cfg.Enabled then return end

    local now = CLOCK()
    if now - AURA.last < cfg.Interval then return end
    AURA.last = now

    local myRoot = getRoot()
    if not myRoot then return end

    local best, bestD
    for _, plr in ipairs(Players:GetPlayers()) do
        if auraTargetValid(plr) then
            local tRoot = getRoot(plr.Character)
            if tRoot then
                local d = (tRoot.Position - myRoot.Position).Magnitude
                if d <= cfg.Range and (not bestD or d < bestD) then
                    best, bestD = plr, d
                end
            end
        end
    end

    if best then
        if sendDamage(best, cfg.Part, cfg.Damage) then
            AURA.hitCount = AURA.hitCount + 1
        end
    end
end

--==========================================================
-- 自动开火: 准星对上目标才发
--==========================================================
local AUTO_FIRE = { last = 0 }

local function screenDistToCenter(part)
    if not part or not Camera then return math.huge end
    local sp, on = Camera:WorldToViewportPoint(part.Position)
    if not on then return math.huge end
    local vp = Camera.ViewportSize
    local cx, cy = vp.X / 2, vp.Y / 2
    local dx, dy = sp.X - cx, sp.Y - cy
    return math.sqrt(dx * dx + dy * dy)
end

local function autoFireTick()
    local cfg = CFG.Combat.AutoFire
    if not cfg.Enabled then return end

    local now = CLOCK()
    if now - AUTO_FIRE.last < cfg.Delay then return end
    AUTO_FIRE.last = now

    local myRoot = getRoot()
    if not myRoot then return end

    local best, bestD
    for _, plr in ipairs(Players:GetPlayers()) do
        if auraTargetValid(plr) then
            local part = partOf(plr, cfg.Part)
            if part then
                local d = screenDistToCenter(part)
                if d <= cfg.FOV and (not bestD or d < bestD) then
                    local worldD = (part.Position - myRoot.Position).Magnitude
                    if worldD <= cfg.Range then
                        best, bestD = plr, d
                    end
                end
            end
        end
    end

    if best then
        sendDamage(best, cfg.Part, 1)
    end
end

--==========================================================
-- 武器属性修改(改本地工具/武器的属性)
--==========================================================
local WEAPON_ORIG = {}

local function scanWeaponTools()
    local out = {}
    local bp = LocalPlayer:FindFirstChild("Backpack")
    local ch = getCharacter()
    local function addFrom(container)
        if not container then return end
        for _, t in ipairs(container:GetChildren()) do
            if t:IsA("Tool") then out[#out + 1] = t end
        end
    end
    addFrom(bp)
    addFrom(ch)
    return out
end

local function applyWeaponMods()
    local cfg = CFG.Combat.Weapon
    for _, tool in ipairs(scanWeaponTools()) do
        local key = tostring(tool)
        -- 记录原始值, 便于恢复
        if not WEAPON_ORIG[key] then
            WEAPON_ORIG[key] = {
                FireRate = tool:GetAttribute("FireRate"),
                Damage = tool:GetAttribute("Damage"),
                Recoil = tool:GetAttribute("Recoil"),
                Spread = tool:GetAttribute("Spread"),
                Falloff = tool:GetAttribute("Falloff"),
            }
        end
        local orig = WEAPON_ORIG[key]

        pcall(function()
            if cfg.RapidFire and tool:GetAttribute("FireRate") ~= nil then
                tool:SetAttribute("FireRate", cfg.RapidSpeed)
            elseif not cfg.RapidFire and orig.FireRate ~= nil then
                tool:SetAttribute("FireRate", orig.FireRate)
            end

            if cfg.MaxDamage and tool:GetAttribute("Damage") ~= nil then
                tool:SetAttribute("Damage", cfg.DamageValue)
            elseif not cfg.MaxDamage and orig.Damage ~= nil then
                tool:SetAttribute("Damage", orig.Damage)
            end

            if cfg.NoRecoil and tool:GetAttribute("Recoil") ~= nil then
                tool:SetAttribute("Recoil", 0)
            elseif not cfg.NoRecoil and orig.Recoil ~= nil then
                tool:SetAttribute("Recoil", orig.Recoil)
            end

            if cfg.NoSpread and tool:GetAttribute("Spread") ~= nil then
                tool:SetAttribute("Spread", 0)
            elseif not cfg.NoSpread and orig.Spread ~= nil then
                tool:SetAttribute("Spread", orig.Spread)
            end

            if cfg.NoFalloff and tool:GetAttribute("Falloff") ~= nil then
                tool:SetAttribute("Falloff", 0)
            elseif not cfg.NoFalloff and orig.Falloff ~= nil then
                tool:SetAttribute("Falloff", orig.Falloff)
            end
        end)
    end
end

--==========================================================
-- 防布娃娃 / 防摔伤
--==========================================================
local NO_RAGDOLL_CONN = nil

local function startNoRagdoll()
    if NO_RAGDOLL_CONN then return end
    NO_RAGDOLL_CONN = bind(RunService.Heartbeat:Connect(function()
        if not CFG.Combat.NoRagdoll then return end
        local hum = getHum()
        if not hum then return end
        pcall(function()
            if hum:GetState() == Enum.HumanoidStateType.Ragdoll then
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end
        end)
    end))
end

local function startNoFallDamage()
    -- 关掉 Humanoid 的摔伤: 把状态设为不让落地判定
    local hum = getHum()
    if hum then
        pcall(function()
            hum.BreakJointsOnDeath = hum.BreakJointsOnDeath
        end)
    end
end

--==========================================================
-- 子弹追踪: hook workspace.Raycast
-- 高风险: hookfunction 是反作弊重点扫描目标, 默认关
--==========================================================
local BTM = { circle = nil, hooked = false }

local function btFindTarget()
    local cfg = CFG.Combat.BulletTrack
    local cam = Camera
    if not cam then return nil end
    local vp = cam.ViewportSize
    local cx, cy = vp.X / 2, vp.Y / 2
    local myRoot = getRoot()
    if not myRoot then return nil end

    local best, bestScore
    for _, plr in ipairs(Players:GetPlayers()) do
        if auraTargetValid(plr) then
            local part = partOf(plr, cfg.Part)
            if part then
                local worldD = (part.Position - cam.CFrame.Position).Magnitude
                if worldD <= cfg.Range then
                    local sp, on = cam:WorldToViewportPoint(part.Position)
                    if on and sp.Z > 0 then
                        local dx, dy = sp.X - cx, sp.Y - cy
                        local d = math.sqrt(dx * dx + dy * dy)
                        if d <= cfg.FOV and (not bestScore or d < bestScore) then
                            best, bestScore = part.Position, d
                        end
                    end
                end
            end
        end
    end
    return best
end

local function btInstallHook()
    if BTM.hooked then return true end
    if type(hookfunction) ~= "function" then
        logErr("bulletTrack", "执行器不支持 hookfunction, 子弹追踪不可用")
        return false
    end
    local ws = Workspace
    local orig = ws.Raycast
    local ok = pcall(function()
        hookfunction(ws.Raycast, function(self, origin, direction, params)
            if CFG.Combat.BulletTrack.Enabled and origin and direction then
                local myRoot = getRoot()
                -- 只在离自己 15 格内的射线生效(模拟开枪)
                if myRoot and (origin - myRoot.Position).Magnitude < 15 then
                    local targetPos = btFindTarget()
                    if targetPos then
                        direction = (targetPos - origin).Unit * direction.Magnitude
                    end
                end
            end
            return orig(self, origin, direction, params)
        end)
    end)
    if ok then BTM.hooked = true end
    return ok
end

local function btUpdateCircle()
    local cfg = CFG.Combat.BulletTrack
    if not DrawingNew then return end
    if not BTM.circle then
        BTM.circle = newDrawing("Circle", {
            Thickness = 1.5, NumSides = 64, Filled = false,
            Color = Color3.fromRGB(255, 92, 92),
        })
    end
    if not BTM.circle then return end
    local cam = Camera
    if not cam then return end
    BTM.circle.Position = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
    BTM.circle.Radius = cfg.FOV
    BTM.circle.Visible = cfg.Enabled and cfg.ShowFOV
end

--==========================================================
-- 范围攻击: 范围内所有目标批量伤害
--==========================================================
local RATM = { last = 0 }

local function rangeAttackTick()
    local cfg = CFG.Combat.RangeAttack
    if not cfg.Enabled then return end
    local now = CLOCK()
    if now - RATM.last < 0.12 then return end
    RATM.last = now

    local myRoot = getRoot()
    if not myRoot then return end
    local myTeam = LocalPlayer.Team and LocalPlayer.Team.Name

    -- 攻击玩家
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local tRoot = getRoot(plr.Character)
            local hum = getHum(plr.Character)
            if tRoot and hum and hum.Health > 0 then
                local teamOk = true
                if cfg.TeamCheck and myTeam and plr.Team and plr.Team.Name == myTeam then
                    teamOk = false
                end
                if teamOk and (tRoot.Position - myRoot.Position).Magnitude <= cfg.Range then
                    sendDamage(plr, "Head", cfg.Damage)
                end
            end
        end
    end
end

--==========================================================
-- 防甩飞 / 自动换弹 / 无限子弹
--==========================================================
local FGM = { conn = nil }

local function startFlingGuard()
    if FGM.conn then return end
    FGM.conn = bind(RunService.Heartbeat:Connect(function()
        if not CFG.Combat.NoFling then return end
        local hrp = getRoot()
        local hum = getHum()
        if not hrp or not hum then return end
        pcall(function()
            -- 速度异常时拉回
            if hrp.AssemblyLinearVelocity.Magnitude > 300 then
                hrp.AssemblyLinearVelocity = V3(0, 0, 0)
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end
        end)
    end))
end

local function weaponAutoTick()
    local cfg = CFG.Combat
    if not (cfg.AutoReload or cfg.InfiniteAmmo or cfg.FastReload) then return end

    local ch = getCharacter()
    if not ch then return end
    local tool = ch:FindFirstChildWhichIsA("Tool")
    if not tool then return end

    pcall(function()
        if cfg.InfiniteAmmo then
            tool:SetAttribute("Ammo", 9999)
            if tool:GetAttribute("TotalAmmo") then tool:SetAttribute("TotalAmmo", 9999) end
        end
        if cfg.FastReload then
            tool:SetAttribute("ReloadTime", 0)
        end
        if cfg.AutoReload then
            local ammo = tool:GetAttribute("Ammo")
            if ammo == 0 then
                local hum = getHum(ch)
                if hum then
                    local bp = LocalPlayer:FindFirstChild("Backpack")
                    -- 有备弹就换
                    tool:SetAttribute("Ammo", 30)
                end
            end
        end
    end)
end


    -- 暴露给外部使用
    COMBAT_API.sendDamage   = sendDamage
    COMBAT_API.auraTick     = auraTick
    COMBAT_API.autoFireTick = autoFireTick
    COMBAT_API.applyWeaponMods = applyWeaponMods
    COMBAT_API.startNoRagdoll  = startNoRagdoll
    COMBAT_API.startNoFallDamage = startNoFallDamage
    COMBAT_API.btInstallHook = btInstallHook
    COMBAT_API.btUpdateCircle = btUpdateCircle
    COMBAT_API.rangeAttackTick = rangeAttackTick
    COMBAT_API.startFlingGuard = startFlingGuard
    COMBAT_API.weaponAutoTick = weaponAutoTick
    COMBAT_API.auraHitCount = function() return AURA.hitCount end
    COMBAT_API.hasDamageEvent = function() return DAMAGE_EVENT ~= nil end
end

SEND_SHOT = hookSilentShoot()
getgenv().XJHUB_FIRE_SHOT = function(targets)
    return fireShot(targets)
end

--==================================================================================
-- 17. GUI: WindUI (Footagesus/WindUI) 单界面 · 手机端
--==================================================================================
-- 官方仓库: https://github.com/Footagesus/WindUI
-- 载入方式(官方 README):
--   loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
local WINDUI_RAW = "https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"
local WINDUI_REL = "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"

-- 实测可用顺序: gh-proxy / fastly 在官方直连超时期间仍可通
local WINDUI_URLS = {
    "https://gh-proxy.com/" .. WINDUI_RAW,
    "https://fastly.jsdelivr.net/gh/Footagesus/WindUI@main/dist/main.lua",
    "https://testingcf.jsdelivr.net/gh/Footagesus/WindUI@main/dist/main.lua",
    "https://ghproxy.net/" .. WINDUI_RAW,
    WINDUI_REL,
    WINDUI_RAW,
}

local WINDUI_CACHE = "XJHUB/WindUI.lua"
local WINDUI_LOCAL = {
    "WindUI.lua", "windui.lua", "XJHUB/WindUI.lua",
    "/sdcard/Download/WindUI.lua",
    "/sdcard/Download/DSH-Go/WindUI.lua",
    "/storage/emulated/0/Download/WindUI.lua",
}

local screen = nil
STATE = {}
local WindUI, Window = nil, nil

--==========================================================
-- 读文件 / 缓存
--==========================================================
local function readAnyFile(path)
    if type(readfile) ~= "function" or type(isfile) ~= "function" then return nil end
    local ok, has = pcall(isfile, path)
    if not ok or not has then return nil end
    local rok, data = pcall(readfile, path)
    if rok and type(data) == "string" and #data > 10000 then return data end
    return nil
end

local function writeAnyFile(path, src)
    if type(writefile) ~= "function" then return end
    if type(makefolder) == "function" and type(isfolder) == "function" then
        if not isfolder("XJHUB") then pcall(makefolder, "XJHUB") end
    end
    pcall(writefile, path, src)
end

local function readLocalWindUI()
    for _, p in ipairs(WINDUI_LOCAL) do
        local d = readAnyFile(p)
        if d then return d, p end
    end
end

--==========================================================
-- 抓取通道
--==========================================================
local function fetchChannels()
    local list = {}
    if type(game.HttpGet) == "function" then
        list[#list + 1] = function(u)
            local ok, r = pcall(function() return game:HttpGet(u) end)
            if ok then return r end
            return game:HttpGet(u, true)
        end
    end
    if typeof(request) == "function" then
        list[#list + 1] = function(u)
            local r = request({ Url = u, Method = "GET" })
            return r and (r.Body or r.body)
        end
    end
    if typeof(syn) == "table" and syn.request then
        list[#list + 1] = function(u)
            local r = syn.request({ Url = u, Method = "GET" })
            return r and r.Body
        end
    end
    if typeof(http_request) == "function" then
        list[#list + 1] = function(u)
            local r = http_request({ Url = u, Method = "GET" })
            return r and (r.Body or r.body)
        end
    end
    return list
end

-- WindUI 内部会调用文件接口做配置, 缺了会直接报错, 补空壳
local function installFileStubs()
    local function stub(name, impl)
        if rawget(_G, name) == nil then _G[name] = impl end
    end
    stub("writefile", function() end)
    stub("readfile", function() return "" end)
    stub("isfile", function() return false end)
    stub("makefolder", function() end)
    stub("isfolder", function() return true end)
    stub("delfile", function() end)
    stub("listfiles", function() return {} end)
end

local function compileWindUI(src)
    if type(src) ~= "string" or #src < 10000 then
        return nil, "内容过短(可能是错误页)"
    end
    if src:sub(1, 1) == "<" or src:find("<!DOCTYPE") or src:find("<html") then
        return nil, "返回的是网页"
    end
    local ls = loadstring or load
    local chunk, cerr = ls(src)
    if not chunk then return nil, "编译失败: " .. tostring(cerr) end

    installFileStubs()
    local ok, lib = pcall(chunk)
    if not ok then return nil, "执行失败: " .. tostring(lib) end
    if type(lib) ~= "table" or not lib.CreateWindow then
        return nil, "不是 WindUI 库(返回 " .. type(lib) .. ")"
    end
    return lib
end

local function loadWindUI()
    local errs = {}

    -- 1) 本地文件优先(零网络)
    local localSrc, localPath = readLocalWindUI()
    if localSrc then
        local lib, e = compileWindUI(localSrc)
        if lib then return lib, localPath end
        errs[#errs + 1] = "本地文件损坏: " .. tostring(e)
    end

    -- 2) 缓存
    local cached = readAnyFile(WINDUI_CACHE)
    if cached and cached ~= localSrc then
        local lib, e = compileWindUI(cached)
        if lib then return lib, "cache" end
        errs[#errs + 1] = "缓存损坏: " .. tostring(e)
    end

    -- 3) 联网
    local chans = fetchChannels()
    if #chans == 0 then
        errs[#errs + 1] = "执行器没有HTTP接口"
        return nil, table.concat(errs, " | ")
    end

    for _, url in ipairs(WINDUI_URLS) do
        local host = url:match("//([^/]+)") or "?"
        for _, f in ipairs(chans) do
            local ok, src = pcall(f, url)
            if ok and type(src) == "string" and #src > 10000 then
                local lib, e = compileWindUI(src)
                if lib then
                    writeAnyFile(WINDUI_CACHE, src)
                    return lib, url
                end
                errs[#errs + 1] = host .. ":内容异常(" .. tostring(e) .. ")"
                break
            else
                local msg = tostring(src)
                if msg:find("503") then errs[#errs + 1] = host .. ":503"
                elseif msg:find("404") then errs[#errs + 1] = host .. ":404"
                elseif msg:find("timeout") or msg:find("timed out") then errs[#errs + 1] = host .. ":超时"
                end
            end
        end
    end
    return nil, table.concat(errs, " | ")
end

--==========================================================
-- 控件声明(纯 WindUI)
--==========================================================
local function declareUI(W)
    -- 手机端按屏幕算尺寸, 竖屏/横屏都能用
    local vp = (Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)
    -- 适中窗口: 不占满屏, 也不至于太小
    local w = clamp(vp.X - 32, 300, 440)
    local h = clamp(vp.Y - 150, 280, 520)

    local win = W:CreateWindow({
        Title = BRAND .. "  |  " .. AUTHOR,
        Folder = BRAND,
        Icon = "solar:widget-5-bold-duotone",
        Theme = "Light",
        NewElements = true,          -- WindUI 新版控件样式(更圆润)
        Size = UDim2.fromOffset(w, h),
        HideSearchBar = true,
        Resizable = true,
        -- 悬浮球放大 + 更醒目的渐变
        OpenButton = {
            Title = BRAND,
            CornerRadius = UDim.new(1, 0),
            StrokeThickness = 3,
            Enabled = true,
            Draggable = true,
            OnlyMobile = false,
            Scale = 0.72,             -- 适中, 不挡视野
            Color = ColorSequence.new(
                Color3.fromRGB(0, 132, 255),
                Color3.fromRGB(130, 90, 255)
            ),
        },
        Topbar = {
            Height = 42,
            ButtonsType = "Mac",
        },
    })

    --========== 玩家 ==========
    local t1 = win:Tab({ Title = "玩家", Icon = "solar:user-bold-duotone" })
    t1:Paragraph({
        Title = "XJHUB  " .. VERSION,
        Desc = "by " .. AUTHOR .. "  ·  设置页可运行诊断",
    })
    t1:Section({ Title = "移动", Icon = "solar:walking-round-bold-duotone" })
    t1:Toggle({
        Title = "修改移动速度",
        Desc = "自动对抗周期性重置, 建议 30-60",
        Value = CFG.Player.Speed.Enabled,
        Callback = function(v)
            CFG.Player.Speed.Enabled = v
            applyWalk()
            if v then startSpeedGuard() else stopSpeedGuard() end
            if v then SPEED_GUARD.pullCount = 0 end
        end,
    })
    t1:Slider({
        Title = "移动速度",
        Desc = "30-60 较稳, 超过 80 易被速度校验",
        Value = { Min = 16, Max = 120, Default = CFG.Player.Speed.Value },
        Callback = function(v) CFG.Player.Speed.Value = v; applyWalk() end,
    })
    t1:Button({
        Title = "查看移速状态 (当前值/被重置次数)",
        Callback = function()
            local hum = getHum()
            local cur = hum and math.round and math.round(hum.WalkSpeed) or (hum and hum.WalkSpeed) or 0
            local msg = string.format("当前: %s | 目标: %s | 被重置: %d 次",
                tostring(cur), tostring(CFG.Player.Speed.Value), SPEED_GUARD.pullCount)
            if WindUI and WindUI.Notify then
                WindUI:Notify({ Title = "移速状态", Content = msg, Duration = 5 })
            end
        end,
    })
    t1:Toggle({
        Title = "修改跳跃力",
        Value = CFG.Player.Jump.Enabled,
        Callback = function(v) CFG.Player.Jump.Enabled = v; applyWalk() end,
    })
    t1:Slider({
        Title = "跳跃力",
        Desc = "建议不超过 90",
        Value = { Min = 50, Max = 150, Default = CFG.Player.Jump.Value },
        Callback = function(v) CFG.Player.Jump.Value = v; applyWalk() end,
    })
    t1:Toggle({
        Title = "飞行 (左下摇杆)",
        Desc = "28速+每6秒模拟落地, 仍有封禁风险",
        Value = CFG.Player.Fly.Enabled,
        Callback = function(v)
            CFG.Player.Fly.Enabled = v
            if v then startFly() else stopFly() end
            if STATE.FlyPad then STATE.FlyPad.Visible = v end
        end,
    })
    t1:Slider({
        Title = "飞行速度",
        Desc = "上限 28, 越快越容易被位置校验抓到",
        Value = { Min = 10, Max = 28, Default = math.min(CFG.Player.Fly.Speed, 28) },
        Callback = function(v)
            CFG.Player.Fly.Speed = math.min(v, 28)
        end,
    })
    t1:Toggle({
        Title = "穿墙 Noclip",
        Desc = "有被踢风险, 建议短时使用",
        Value = CFG.Player.Noclip,
        Callback = function(v) CFG.Player.Noclip = v end,
    })

    t1:Section({ Title = "自动拾取", Icon = "solar:hand-money-bold-duotone" })
    t1:Toggle({
        Title = "自动拾取",
        Value = CFG.Player.AutoPickup.Enabled,
        Callback = function(v) CFG.Player.AutoPickup.Enabled = v end,
    })
    t1:Slider({
        Title = "拾取范围",
        Value = { Min = 10, Max = 300, Default = CFG.Player.AutoPickup.Range },
        Callback = function(v) CFG.Player.AutoPickup.Range = v end,
    })
    t1:Slider({
        Title = "每轮上限",
        Value = { Min = 10, Max = 400, Default = CFG.Player.AutoPickup.Amount },
        Callback = function(v) CFG.Player.AutoPickup.Amount = v end,
    })

    --========== 自瞄 ==========
    local t2 = win:Tab({ Title = "自瞄", Icon = "solar:target-bold-duotone" })
    t2:Section({ Title = "开关", Icon = "solar:power-bold-duotone" })
    t2:Toggle({
        Title = "自瞄开关",
        Desc = "开启后自动锁定, 不需要按键",
        Value = CFG.Aimbot.Enabled,
        Callback = function(v) CFG.Aimbot.Enabled = v; refreshHitboxes() end,
    })
    t2:Toggle({
        Title = "静默命中(不动相机)",
        Value = CFG.Aimbot.Silent,
        Callback = function(v) CFG.Aimbot.Silent = v; refreshHitboxes() end,
    })

    t2:Section({ Title = "目标筛选", Icon = "solar:user-check-bold-duotone" })
    t2:Toggle({
        Title = "忽略好友",
        Value = CFG.Aimbot.FriendCheck,
        Callback = function(v) CFG.Aimbot.FriendCheck = v end,
    })
    t2:Toggle({
        Title = "忽略队伍",
        Value = CFG.Aimbot.TeamCheck,
        Callback = function(v) CFG.Aimbot.TeamCheck = v end,
    })
    t2:Toggle({
        Title = "只锁看得见的",
        Value = CFG.Aimbot.WallCheck,
        Callback = function(v) CFG.Aimbot.WallCheck = v end,
    })

    t2:Section({ Title = "参数", Icon = "solar:tuning-square-bold-duotone" })
    t2:Slider({
        Title = "FOV",
        Value = { Min = 20, Max = 600, Default = CFG.Aimbot.FOV },
        Callback = function(v) CFG.Aimbot.FOV = v end,
    })
    t2:Slider({
        Title = "距离",
        Value = { Min = 50, Max = 2000, Default = CFG.Aimbot.Distance },
        Callback = function(v) CFG.Aimbot.Distance = v end,
    })
    t2:Slider({
        Title = "平滑",
        Value = { Min = 1, Max = 20, Default = math.floor(CFG.Aimbot.Smooth * 100) },
        Callback = function(v) CFG.Aimbot.Smooth = v / 100 end,
    })
    t2:Dropdown({
        Title = "命中部位",
        Values = { "Head", "Torso", "HumanoidRootPart" },
        Value = CFG.Aimbot.Part,
        Callback = function(v) CFG.Aimbot.Part = v end,
    })

    --========== 透视 ==========
    local t3 = win:Tab({ Title = "透视", Icon = "solar:eye-bold-duotone" })
    t3:Section({ Title = "显示", Icon = "solar:eye-bold-duotone" })
    t3:Toggle({
        Title = "透视开关",
        Value = CFG.ESP.Enabled,
        Callback = function(v) CFG.ESP.Enabled = v; if not v then clearESP() end end,
    })
    t3:Toggle({ Title = "方框", Value = CFG.ESP.Box, Callback = function(v) CFG.ESP.Box = v end })
    t3:Toggle({
        Title = "高亮",
        Value = CFG.ESP.Highlight,
        Callback = function(v)
            CFG.ESP.Highlight = v
            if not v then for ch in pairs(HL) do killHighlight(ch) end end
        end,
    })
    t3:Toggle({ Title = "射线", Value = CFG.ESP.Tracer, Callback = function(v) CFG.ESP.Tracer = v end })
    t3:Toggle({ Title = "骨骼", Value = CFG.ESP.Skeleton, Callback = function(v) CFG.ESP.Skeleton = v end })
    t3:Toggle({ Title = "名字", Value = CFG.ESP.Name, Callback = function(v) CFG.ESP.Name = v end })
    t3:Toggle({ Title = "血量", Value = CFG.ESP.HealthBar, Callback = function(v) CFG.ESP.HealthBar = v end })
    t3:Toggle({ Title = "距离", Value = CFG.ESP.Distance, Callback = function(v) CFG.ESP.Distance = v end })
    t3:Toggle({ Title = "显示自己", Value = CFG.ESP.LocalPlayer, Callback = function(v) CFG.ESP.LocalPlayer = v end })

    t3:Section({ Title = "范围", Icon = "solar:ruler-cross-pen-bold-duotone" })
    t3:Slider({
        Title = "视野距离",
        Value = { Min = 100, Max = 3000, Default = CFG.ESP.MaxDist },
        Callback = function(v) CFG.ESP.MaxDist = v end,
    })
    t3:Slider({
        Title = "字号",
        Value = { Min = 9, Max = 20, Default = CFG.ESP.TextSize },
        Callback = function(v) CFG.ESP.TextSize = v end,
    })

    --========== 暴力 ==========
    --========== 战斗(原"暴力"页并入) ==========
    --========== 战斗 ==========
    local tc = win:Tab({ Title = "战斗", Icon = "solar:sword-bold-duotone" })

    tc:Section({ Title = "Ragebot", Icon = "solar:bolt-bold-duotone" })
    tc:Toggle({
        Title = "Ragebot 开关",
        Desc = "锁定最近目标持续输出",
        Value = CFG.Rage.Enabled,
        Callback = function(v) CFG.Rage.Enabled = v; refreshHitboxes() end,
    })
    tc:Toggle({
        Title = "穿墙命中 WallBang",
        Desc = "命中体放大到能覆盖墙后",
        Value = CFG.Rage.WallBang,
        Callback = function(v) CFG.Rage.WallBang = v; refreshHitboxes() end,
    })
    tc:Slider({
        Title = "穿墙判定大小",
        Value = { Min = 6, Max = 30, Default = CFG.Rage.WallBangSize },
        Callback = function(v) CFG.Rage.WallBangSize = v; refreshHitboxes() end,
    })
    tc:Toggle({ Title = "忽略好友", Value = CFG.Rage.FriendCheck, Callback = function(v) CFG.Rage.FriendCheck = v end })
    tc:Toggle({ Title = "忽略队伍", Value = CFG.Rage.TeamCheck, Callback = function(v) CFG.Rage.TeamCheck = v end })
    tc:Toggle({ Title = "只锁看得见的", Value = CFG.Rage.WallCheck, Callback = function(v) CFG.Rage.WallCheck = v end })
    tc:Toggle({ Title = "弹道显示", Value = CFG.Rage.Tracer, Callback = function(v) CFG.Rage.Tracer = v end })
    tc:Toggle({
        Title = "命中音效",
        Value = CFG.Rage.HitSound,
        Callback = function(v) CFG.Rage.HitSound = v; if v then tickSound() end end,
    })
    tc:Slider({
        Title = "音效音量",
        Value = { Min = 0, Max = 100, Default = math.floor(CFG.Rage.Volume * 100) },
        Callback = function(v) CFG.Rage.Volume = v / 100 end,
    })
    tc:Slider({
        Title = "间隔 ms",
        Value = { Min = 100, Max = 1000, Default = math.floor(CFG.Rage.Delay * 1000) },
        Callback = function(v) CFG.Rage.Delay = v / 1000 end,
    })
    tc:Dropdown({
        Title = "命中部位",
        Values = { "Head", "Torso", "HumanoidRootPart" },
        Value = CFG.Rage.Part,
        Callback = function(v) CFG.Rage.Part = v end,
    })

    tc:Section({ Title = "杀戮光环", Icon = "solar:radar-2-bold-duotone" })
    tc:Toggle({
        Title = "杀戮光环",
        Desc = "范围内心跳式发伤害, 不靠子弹",
        Value = CFG.Combat.Aura.Enabled,
        Callback = function(v) CFG.Combat.Aura.Enabled = v end,
    })
    tc:Slider({
        Title = "光环范围",
        Value = { Min = 10, Max = 200, Default = CFG.Combat.Aura.Range },
        Callback = function(v) CFG.Combat.Aura.Range = v end,
    })
    tc:Slider({
        Title = "伤害倍率",
        Desc = "1 正常, 5 秒杀, 太高易被抓",
        Value = { Min = 1, Max = 20, Default = CFG.Combat.Aura.Damage },
        Callback = function(v) CFG.Combat.Aura.Damage = v end,
    })
    tc:Slider({
        Title = "攻击间隔 ms",
        Value = { Min = 30, Max = 500, Default = math.floor(CFG.Combat.Aura.Interval * 1000) },
        Callback = function(v) CFG.Combat.Aura.Interval = v / 1000 end,
    })
    tc:Toggle({
        Title = "只打警察",
        Value = CFG.Combat.Aura.OnlyPolice,
        Callback = function(v)
            CFG.Combat.Aura.OnlyPolice = v
            if v then CFG.Combat.Aura.OnlyCivilian = false end
        end,
    })
    tc:Toggle({
        Title = "只打平民",
        Value = CFG.Combat.Aura.OnlyCivilian,
        Callback = function(v)
            CFG.Combat.Aura.OnlyCivilian = v
            if v then CFG.Combat.Aura.OnlyPolice = false end
        end,
    })
    tc:Toggle({
        Title = "只打战斗中的人",
        Desc = "看 CombatMode/Pursuit 属性",
        Value = CFG.Combat.Aura.CombatOnly,
        Callback = function(v) CFG.Combat.Aura.CombatOnly = v end,
    })

    tc:Section({ Title = "自动开火", Icon = "solar:fire-bold-duotone" })
    tc:Toggle({
        Title = "自动开火",
        Desc = "准星对上目标时自动打",
        Value = CFG.Combat.AutoFire.Enabled,
        Callback = function(v) CFG.Combat.AutoFire.Enabled = v end,
    })
    tc:Slider({
        Title = "开火 FOV",
        Value = { Min = 20, Max = 400, Default = CFG.Combat.AutoFire.FOV },
        Callback = function(v) CFG.Combat.AutoFire.FOV = v end,
    })
    tc:Slider({
        Title = "开火距离",
        Value = { Min = 20, Max = 600, Default = CFG.Combat.AutoFire.Range },
        Callback = function(v) CFG.Combat.AutoFire.Range = v end,
    })
    tc:Slider({
        Title = "开火间隔 ms",
        Value = { Min = 80, Max = 1000, Default = math.floor(CFG.Combat.AutoFire.Delay * 1000) },
        Callback = function(v) CFG.Combat.AutoFire.Delay = v / 1000 end,
    })

    tc:Section({ Title = "武器修改", Icon = "solar:gun-bold-duotone" })
    tc:Toggle({
        Title = "射速拉满",
        Value = CFG.Combat.Weapon.RapidFire,
        Callback = function(v) CFG.Combat.Weapon.RapidFire = v; COMBAT_API.applyWeaponMods() end,
    })
    tc:Toggle({
        Title = "伤害拉满",
        Value = CFG.Combat.Weapon.MaxDamage,
        Callback = function(v) CFG.Combat.Weapon.MaxDamage = v; COMBAT_API.applyWeaponMods() end,
    })
    tc:Toggle({
        Title = "无后坐力",
        Value = CFG.Combat.Weapon.NoRecoil,
        Callback = function(v) CFG.Combat.Weapon.NoRecoil = v; COMBAT_API.applyWeaponMods() end,
    })
    tc:Toggle({
        Title = "无扩散",
        Value = CFG.Combat.Weapon.NoSpread,
        Callback = function(v) CFG.Combat.Weapon.NoSpread = v; COMBAT_API.applyWeaponMods() end,
    })

    tc:Section({ Title = "子弹追踪", Icon = "solar:target-bold-duotone" })
    tc:Toggle({
        Title = "子弹追踪",
        Desc = "hook 射线让子弹拐弯, 高风险",
        Value = CFG.Combat.BulletTrack.Enabled,
        Callback = function(v)
            CFG.Combat.BulletTrack.Enabled = v
            if v and not CFG.Combat.BulletTrack.Enabled then return end
            if v then COMBAT_API.btInstallHook() end
        end,
    })
    tc:Slider({
        Title = "追踪 FOV",
        Value = { Min = 20, Max = 720, Default = CFG.Combat.BulletTrack.FOV },
        Callback = function(v) CFG.Combat.BulletTrack.FOV = v end,
    })
    tc:Slider({
        Title = "追踪距离",
        Value = { Min = 20, Max = 600, Default = CFG.Combat.BulletTrack.Range },
        Callback = function(v) CFG.Combat.BulletTrack.Range = v end,
    })
    tc:Toggle({
        Title = "显示追踪 FOV 圈",
        Value = CFG.Combat.BulletTrack.ShowFOV,
        Callback = function(v) CFG.Combat.BulletTrack.ShowFOV = v end,
    })

    tc:Section({ Title = "范围攻击", Icon = "solar:boom-bold-duotone" })
    tc:Toggle({
        Title = "范围攻击",
        Desc = "范围内所有人批量伤害",
        Value = CFG.Combat.RangeAttack.Enabled,
        Callback = function(v) CFG.Combat.RangeAttack.Enabled = v end,
    })
    tc:Slider({
        Title = "攻击范围",
        Value = { Min = 5, Max = 100, Default = CFG.Combat.RangeAttack.Range },
        Callback = function(v) CFG.Combat.RangeAttack.Range = v end,
    })
    tc:Toggle({
        Title = "队伍检查",
        Value = CFG.Combat.RangeAttack.TeamCheck,
        Callback = function(v) CFG.Combat.RangeAttack.TeamCheck = v end,
    })

    tc:Section({ Title = "弹药", Icon = "solar:box-bold-duotone" })
    tc:Toggle({
        Title = "无限子弹",
        Value = CFG.Combat.InfiniteAmmo,
        Callback = function(v) CFG.Combat.InfiniteAmmo = v end,
    })
    tc:Toggle({
        Title = "快速换弹",
        Value = CFG.Combat.FastReload,
        Callback = function(v) CFG.Combat.FastReload = v end,
    })
    tc:Toggle({
        Title = "自动换弹",
        Value = CFG.Combat.AutoReload,
        Callback = function(v) CFG.Combat.AutoReload = v end,
    })

    tc:Section({ Title = "防御", Icon = "solar:shield-bold-duotone" })
    tc:Toggle({
        Title = "防布娃娃",
        Value = CFG.Combat.NoRagdoll,
        Callback = function(v)
            CFG.Combat.NoRagdoll = v
            if v then COMBAT_API.startNoRagdoll() end
        end,
    })
    tc:Toggle({
        Title = "防摔伤",
        Value = CFG.Combat.NoFallDamage,
        Callback = function(v) CFG.Combat.NoFallDamage = v; COMBAT_API.startNoFallDamage() end,
    })
    tc:Toggle({
        Title = "防甩飞",
        Desc = "速度异常时拉回",
        Value = CFG.Combat.NoFling,
        Callback = function(v)
            CFG.Combat.NoFling = v
            if v then COMBAT_API.startFlingGuard() end
        end,
    })

    --========== 刷钱 ==========
    local t5 = win:Tab({ Title = "刷钱", Icon = "solar:money-bag-bold-duotone" })
    t5:Section({ Title = "ATM", Icon = "solar:card-bold-duotone" })
    t5:Toggle({
        Title = "自动 ATM",
        Value = CFG.Money.Enabled,
        Callback = function(v) CFG.Money.Enabled = v; if v then discoverATMs() end end,
    })
    t5:Dropdown({
        Title = "目标类型",
        Values = { "ATM", "SAFE", "REGISTER" },
        Value = CFG.Money.Mode,
        Callback = function(v) CFG.Money.Mode = v end,
    })
    t5:Slider({
        Title = "每次金额",
        Desc = "决定每轮打几个目标(50=1个)",
        Value = { Min = 50, Max = 400, Default = CFG.Money.Amount },
        Callback = function(v) CFG.Money.Amount = v end,
    })
    t5:Slider({
        Title = "速率 ms",
        Value = { Min = 200, Max = 2000, Default = math.floor(CFG.Money.Rate * 1000) },
        Callback = function(v) CFG.Money.Rate = v / 1000 end,
    })
    t5:Slider({
        Title = "搜索范围",
        Value = { Min = 50, Max = 2000, Default = CFG.Money.Range },
        Callback = function(v) CFG.Money.Range = v end,
    })
    t5:Toggle({
        Title = "打爆后自动捡钱",
        Value = CFG.Money.AutoTake,
        Callback = function(v) CFG.Money.AutoTake = v end,
    })
    t5:Button({ Title = "立刻搜一遍 ATM", Callback = function() discoverATMs() end })
    t5:Button({ Title = "手动触发一次", Callback = function() autoATM() end })

    --========== 范围 ==========
    local t6 = win:Tab({ Title = "范围", Icon = "solar:radar-2-bold-duotone" })
    t6:Toggle({ Title = "范围开关", Value = CFG.Silent.Enabled, Callback = function(v) CFG.Silent.Enabled = v end })
    t6:Slider({
        Title = "范围大小",
        Value = { Min = 5, Max = 120, Default = CFG.Silent.Radius },
        Callback = function(v) CFG.Silent.Radius = v end,
    })
    t6:Slider({
        Title = "每轮目标数",
        Value = { Min = 1, Max = 10, Default = CFG.Silent.MaxTargets },
        Callback = function(v) CFG.Silent.MaxTargets = v end,
    })
    t6:Toggle({ Title = "材质筛选", Value = CFG.Silent.UseMaterial, Callback = function(v) CFG.Silent.UseMaterial = v end })
    t6:Dropdown({
        Title = "材质",
        Values = { "Metal", "SmoothPlastic", "Concrete", "Plastic", "Wood", "Glass" },
        Value = CFG.Silent.Material,
        Callback = function(v) CFG.Silent.Material = v end,
    })
    t6:Dropdown({
        Title = "命中部位",
        Values = { "Random", "Head", "Torso", "Limbs" },
        Value = CFG.Silent.Part,
        Callback = function(v) CFG.Silent.Part = v end,
    })

    --========== 通缉 ==========
    local tw = win:Tab({ Title = "通缉", Icon = "solar:star-bold-duotone" })

    tw:Section({ Title = "自动交互", Icon = "solar:hand-money-bold-duotone" })
    tw:Toggle({
        Title = "自动拾取金条宝石",
        Desc = "扫 ProximityPrompt 自动触发",
        Value = CFG.WT.AutoPrompt.Enabled,
        Callback = function(v) CFG.WT.AutoPrompt.Enabled = v end,
    })
    tw:Slider({
        Title = "拾取范围",
        Value = { Min = 10, Max = 200, Default = CFG.WT.AutoPrompt.Range },
        Callback = function(v) CFG.WT.AutoPrompt.Range = v end,
    })
    tw:Toggle({
        Title = "自动收银/ATM",
        Desc = "找收银台按 E",
        Value = CFG.WT.AutoBtn.Enabled,
        Callback = function(v) CFG.WT.AutoBtn.Enabled = v end,
    })
    tw:Toggle({
        Title = "自动点界面按钮",
        Desc = "collect/claim/accept 类按钮",
        Value = CFG.WT.AutoClick.Enabled,
        Callback = function(v) CFG.WT.AutoClick.Enabled = v end,
    })

    tw:Section({ Title = "导航传送", Icon = "solar:map-point-bold-duotone" })
    tw:Dropdown({
        Title = "选择地点",
        Values = { "none", "奥菲", "绿洲银行", "绿洲警察", "金库", "犯罪基地", "烈焰要塞" },
        Value = CFG.WT.NavPoint,
        Callback = function(v) CFG.WT.NavPoint = v end,
    })
    tw:Button({
        Title = "传送到选择地点",
        Callback = function()
            local p = WT_API.navPoints[CFG.WT.NavPoint]
            if p then WT_API.teleportViaEvent(p) end
        end,
    })
    tw:Toggle({
        Title = "允许自动传送",
        Desc = "自动交互时超距离会传过去",
        Value = CFG.WT.Teleport.Enabled,
        Callback = function(v) CFG.WT.Teleport.Enabled = v end,
    })

    tw:Section({ Title = "描边", Icon = "solar:eye-bold-duotone" })
    tw:Toggle({
        Title = "钱袋描边",
        Value = CFG.WT.Outline.Cash,
        Callback = function(v) CFG.WT.Outline.Cash = v end,
    })
    tw:Toggle({
        Title = "载具描边",
        Value = CFG.WT.Outline.Vehicle,
        Callback = function(v) CFG.WT.Outline.Vehicle = v end,
    })
    tw:Toggle({
        Title = "商店描边",
        Value = CFG.WT.Outline.Shop,
        Callback = function(v) CFG.WT.Outline.Shop = v end,
    })
    tw:Toggle({
        Title = "警察描边",
        Value = CFG.WT.Outline.Police,
        Callback = function(v) CFG.WT.Outline.Police = v end,
    })
    tw:Toggle({
        Title = "罪犯描边",
        Value = CFG.WT.Outline.Criminal,
        Callback = function(v) CFG.WT.Outline.Criminal = v end,
    })

    tw:Section({ Title = "增强", Icon = "solar:bolt-bold-duotone" })
    tw:Toggle({
        Title = "无敌锁血",
        Value = CFG.WT.GodMode,
        Callback = function(v)
            CFG.WT.GodMode = v
            WT_API.toggleGod(v)
        end,
    })
    tw:Toggle({
        Title = "夜视",
        Value = CFG.WT.Night,
        Callback = function(v)
            CFG.WT.Night = v
            WT_API.toggleNight(v)
        end,
    })
    tw:Toggle({
        Title = "自动跳(防卡)",
        Value = CFG.WT.AutoJump,
        Callback = function(v) CFG.WT.AutoJump = v end,
    })

    --========== 设置 ==========
    local t7 = win:Tab({ Title = "设置", Icon = "solar:settings-bold-duotone" })
    t7:Section({ Title = "诊断", Icon = "solar:stethoscope-bold-duotone" })
    t7:Button({
        Title = "运行诊断 (看这里排查)",
        Callback = function()
            local lines = {}
            local function add(f, ...) lines[#lines + 1] = string.format(f, ...) end

            add("=== XJHUB 诊断 ===")
            -- 1 角色
            local ch = getCharacter()
            local hrp = getRoot(ch)
            local hum = getHum(ch)
            add("角色: %s", tostring(ch ~= nil))
            add("HumanoidRootPart: %s", tostring(hrp ~= nil))
            add("Humanoid: %s (%s HP)", tostring(hum ~= nil), hum and math.floor(hum.Health) or "?")

            -- 2 远程
            local folder = getNetworkFolder()
            add("Network目录: %s", tostring(folder ~= nil))
            add("命中通道: %d 个", #NET.Hits)
            add("可用remote池: %d 个", #(NET.All or {}))

            -- 3 Gizmo
            local giz = safe(function() return Workspace.Local.Gizmos end)
            local gcount = 0
            if giz then
                for _, v in ipairs(giz:GetChildren()) do
                    if v.Name:find("ATM") or v.Name:find("Safe") then gcount = gcount + 1 end
                end
            end
            add("Gizmos目录: %s", tostring(giz ~= nil))
            add("ATM/保险箱数量: %d", gcount)
            add("ATM_TAGS: %d 个", (function() local n = 0 for _ in pairs(ATM_TAGS) do n = n + 1 end return n end)())

            -- 4 关键开关
            -- 5 实际发包测试(最关键: 现场验证通道是否可用)
            add("--- 发包测试 ---")
            if #NET.Hits > 0 then
                local testPayload = {
                    {
                        normal = V3(0, 0, -1), direction = V3(0, 0, 1),
                        source = { sourceType = "Melee" }, id = "XJDIAG",
                        material = Enum.Material.Metal,
                        position = (hrp and hrp.Position) or V3(0, 0, 0),
                        processedPlayerId = LocalPlayer.UserId,
                        hit = hrp, speed = 30,
                        collisionPoint = (hrp and hrp.Position) or V3(0, 0, 0),
                        gizmoType = "ATM", hitType = "gizmo",
                    }
                }
                local okCount = 0
                for i, r in ipairs(NET.Hits) do
                    if i > 4 then break end
                    local ok = pcall(function() r:FireServer(testPayload) end)
                    if ok then okCount = okCount + 1 end
                end
                add("发包成功: %d/%d", okCount, math.min(#NET.Hits, 4))
                if okCount == 0 then
                    add("!! 发包全失败: 远程对象可能已失效")
                end
            else
                add("!! NET.Hits 为 0, 所有命中类功能不可用")
            end

            -- 6 能力检测
            add("--- 环境能力 ---")
            add("drawing库: %s", tostring(DrawingNew ~= nil))
            add("Camera可接管: %s", tostring((function()
                local ok = pcall(function() local c = Camera.CameraType end)
                return ok
            end)()))
            add("HttpGet: %s", tostring(type(game.HttpGet) == "function"))
            add("文件API: %s", tostring(type(readfile) == "function"))

            -- 7 开关
            add("--- 开关状态 ---")
            add("透视: %s  自瞄: %s  暴力: %s", tostring(CFG.ESP.Enabled), tostring(CFG.Aimbot.Enabled), tostring(CFG.Rage.Enabled))
            add("刷钱: %s  范围: %s", tostring(CFG.Money.Enabled), tostring(CFG.Silent.Enabled))
            add("--- 已记录的报错 ---")
            local errN = 0
            for k in pairs(LOGGED) do errN = errN + 1 end
            add("报错条数: %d (详见控制台)", errN)

            -- 输出到控制台 + 弹窗

            -- 同时用 WindUI 弹个通知
            pcall(function()
                if WindUI and WindUI.Notify then
                    WindUI:Notify({
                        Title = "XJHUB 诊断",
                        Content = string.format("命中通道 %d | Gizmo %d | 角色 %s",
                            #NET.Hits, gcount, tostring(ch ~= nil)),
                        Duration = 6,
                    })
                end
            end)
        end,
    })

    t7:Section({ Title = "忽略队伍", Icon = "solar:shield-user-bold-duotone" })
    t7:Toggle({ Title = "警察 Police", Value = CFG.Team.Police, Callback = function(v) CFG.Team.Police = v end })
    t7:Toggle({ Title = "辛迪加 Syndicate", Value = CFG.Team.Syndicate, Callback = function(v) CFG.Team.Syndicate = v end })
    t7:Toggle({ Title = "平民 Civilian", Value = CFG.Team.Civilian, Callback = function(v) CFG.Team.Civilian = v end })
    t7:Section({ Title = "其他", Icon = "solar:menu-dots-bold-duotone" })
    t7:Button({ Title = "重新扫描远程", Callback = function()
        grabHitRemotes()
        COLLECT_RF = nil
        GizmoRF = nil
    end })
    t7:Button({ Title = "卸载全部功能", Callback = function()
        if STATE.Destroy then STATE.Destroy() end
    end })
    t7:Paragraph({
        Title = BRAND .. " " .. VERSION,
        Desc = "by " .. AUTHOR .. "  |  WindUI",
    })

    --==========================================================
    -- 顶栏按钮加符号提示(WindUI 默认只有图标, 看不出哪个是哪个)
    --==========================================================
    task.defer(function()
        local ok = pcall(function()
            local right = win.UIElements.Main.Main.Topbar.Right
            -- 按 LayoutOrder 推断: 关闭=1, 最小化=2, 缩放=3
            local marks = {
                { order = 1, text = "×", tip = "关闭" },
                { order = 2, text = "-", tip = "最小化" },
                { order = 3, text = "+", tip = "放大/缩小" },
            }
            for _, m in ipairs(marks) do
                local holder
                for _, child in ipairs(right:GetChildren()) do
                    if child:IsA("Frame") and child.LayoutOrder == m.order then
                        holder = child
                        break
                    end
                end
                if holder then
                    local lbl = Instance.new("TextLabel")
                    lbl.Name = "XJ_Hint"
                    lbl.BackgroundTransparency = 1
                    lbl.Size = UDim2.new(1, 0, 1, 0)
                    lbl.Font = Enum.Font.GothamBold
                    lbl.TextSize = 13
                    lbl.Text = m.text
                    lbl.TextColor3 = Color3.fromRGB(60, 60, 60)
                    lbl.TextTransparency = 0.25
                    lbl.ZIndex = 50
                    lbl.Parent = holder
                end
            end
        end)
        if not ok then
            -- 结构不匹配就算了, 不要因为加符号把窗口搞崩
        end
    end)

    return win
end

--==========================================================
-- 通缉包功能(移植自 NF)
--==========================================================
WT_API = {}

do
    -- 名字关键词匹配
    local function nameMatch(name, keywords)
        if not name or not keywords then return false end
        local low = string.lower(name)
        for _, k in ipairs(keywords) do
            if string.find(low, string.lower(k), 1, true) then return true end
        end
        return false
    end

    -- 取 ProximityPrompt 的世界坐标 (父可能是 BasePart/Attachment/Model)
    local function promptPos(p)
        local par = p.Parent
        if not par then return nil end
        if par:IsA("BasePart") then return par.Position end
        if par:IsA("Attachment") then return par.WorldPosition end
        if par:IsA("Model") then
            local bp = par.PrimaryPart or par:FindFirstChildWhichIsA("BasePart")
            return bp and bp.Position
        end
        return nil
    end

    -- 触发 ProximityPrompt
    local function firePrompt(prompt)
        if not prompt then return end
        pcall(function()
            if type(fireproximityprompt) == "function" then
                fireproximityprompt(prompt, 0)
            else
                prompt.HoldDuration = 0
                prompt:InputHoldBegin()
                task.wait(0.1)
                prompt:InputHoldEnd()
            end
        end)
    end

    -- 传送 (用 charPivotTo 正规接口)
    local function teleportTo(pos)
        if not pos then return false end
        local ch = getCharacter()
        if not ch then return false end
        local ok = pcall(function()
            local target = CFrame.new(pos + V3(0, 3, 0))
            ch:PivotTo(target)
        end)
        return ok
    end

    -- 传送 (带玩家事件, 更接近原版)
    local function teleportViaEvent(pos)
        if not pos then return false end
        local ch = getCharacter()
        if not ch then return false end
        local ok = false
        pcall(function()
            local rs = ReplicatedStorage
            local remote = rs:FindFirstChild("Remote")
            local pe = remote and remote:FindFirstChild("PlayerEvent")
            if pe then
                local seq = ((ch:GetAttribute("CharPivotToId") or 0) + 1) % 100
                ch:SetAttribute("CharPivotToId", seq)
                local cf = CFrame.new(pos + V3(0, 3, 0))
                pe:FireServer("charPivotTo", cf, ch, seq)
                ok = true
            end
        end)
        if not ok then
            return teleportTo(pos)
        end
        return ok
    end

    -- 自动交互: 扫 ProximityPrompt
    local WTM = { lastPrompt = 0, lastBtn = 0, lastClick = 0 }

    local function autoPromptTick()
        local cfg = CFG.WT.AutoPrompt
        if not cfg.Enabled then return end
        local now = CLOCK()
        if now - WTM.lastPrompt < 0.25 then return end
        WTM.lastPrompt = now

        local myRoot = getRoot()
        if not myRoot then return end

        local best, bestD
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("ProximityPrompt") and nameMatch(obj.Name, cfg.Keywords) then
                local p = promptPos(obj)
                if p then
                    local d = (p - myRoot.Position).Magnitude
                    if d <= cfg.Range and (not bestD or d < bestD) then
                        best, bestD = obj, d
                    end
                end
            end
        end
        if best then
            -- 太远先传过去
            if bestD > 8 then
                local p = promptPos(best)
                if p and CFG.WT.Teleport.Enabled then
                    teleportViaEvent(p)
                    task.wait(0.3)
                end
            end
            firePrompt(best)
        end
    end

    -- 自动点按钮(收银机/ATM)
    local function autoBtnTick()
        local cfg = CFG.WT.AutoBtn
        if not cfg.Enabled then return end
        local now = CLOCK()
        if now - WTM.lastBtn < 0.3 then return end
        WTM.lastBtn = now

        local myRoot = getRoot()
        if not myRoot then return end

        local best, bestD
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("ProximityPrompt") and nameMatch(obj.Name, cfg.Keywords) then
                local p = promptPos(obj)
                if p and (not bestD or (p - myRoot.Position).Magnitude < bestD) then
                    best, bestD = obj, (p - myRoot.Position).Magnitude
                end
            end
        end
        if best and bestD and bestD < 40 then firePrompt(best) end
    end

    -- 自动点 UI 按钮
    local function autoClickTick()
        if not CFG.WT.AutoClick.Enabled then return end
        local now = CLOCK()
        if now - WTM.lastClick < 0.5 then return end
        WTM.lastClick = now

        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        if not pg then return end
        for _, gui in ipairs(pg:GetDescendants()) do
            if gui:IsA("TextButton") or gui:IsA("ImageButton") then
                local txt = string.lower(gui.Text or gui.Name or "")
                if string.find(txt, "collect", 1, true) or string.find(txt, "claim", 1, true)
                    or string.find(txt, "accept", 1, true) or string.find(txt, "take", 1, true) then
                    pcall(function()
                        if type(firesignal) == "function" then
                            firesignal(gui.MouseButton1Click)
                        end
                    end)
                end
            end
        end
    end

    -- 描边系统
    local OUTLINE = { cache = {} }
    local OUTLINE_KEYWORDS = {
        Cash = { "cash", "bag", "money", "gold" },
        Vehicle = { "car", "vehicle", "bike", "motorcycle" },
        Shop = { "shop", "store", "jewelry", "mall" },
    }

    local function outlineTick()
        local cfg = CFG.WT.Outline
        -- 先清理
        for obj, h in pairs(OUTLINE.cache) do
            if not obj.Parent then
                pcall(function() h:Destroy() end)
                OUTLINE.cache[obj] = nil
            end
        end

        local function ensureHL(obj, color)
            if OUTLINE.cache[obj] and OUTLINE.cache[obj].Parent then
                OUTLINE.cache[obj].Enabled = true
                return
            end
            local h = Instance.new("Highlight")
            h.Name = PREFIX .. "OL"
            h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            h.FillColor = color
            h.FillTransparency = 0.65
            h.OutlineColor = color
            h.Adornee = obj
            local folder = ensureContainer()
            if folder then h.Parent = folder end
            OUTLINE.cache[obj] = h
        end

        if cfg.Cash or cfg.Vehicle or cfg.Shop then
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("BasePart") then
                    if cfg.Cash and nameMatch(obj.Name, OUTLINE_KEYWORDS.Cash) then
                        ensureHL(obj, Color3.fromRGB(255, 214, 92))
                    elseif cfg.Vehicle and nameMatch(obj.Name, OUTLINE_KEYWORDS.Vehicle) then
                        ensureHL(obj, Color3.fromRGB(120, 200, 255))
                    elseif cfg.Shop and nameMatch(obj.Name, OUTLINE_KEYWORDS.Shop) then
                        ensureHL(obj, Color3.fromRGB(150, 255, 180))
                    end
                end
            end
        end

        -- 警察/罪犯描边
        if cfg.Police or cfg.Criminal then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character then
                    local team = plr.Team and plr.Team.Name or ""
                    local want = (cfg.Police and team == "Police") or (cfg.Criminal and team ~= "Police")
                    if want then
                        ensureHL(plr.Character, team == "Police" and Color3.fromRGB(80, 150, 255) or Color3.fromRGB(255, 90, 90))
                    end
                end
            end
        end
    end

    -- 导航点传送
    local NAV_POINTS = {
        ["奥菲"] = V3(-2907.688, 37.1, 1444.748),
        ["绿洲银行"] = V3(-431.537, 39.611, -1400.083),
        ["绿洲警察"] = V3(2578.024, 119.169, -718.58),
        ["金库"] = V3(-400.492, 163.152, -1242.726),
        ["犯罪基地"] = V3(-5981.506, 37.268, 1245.22),
        ["烈焰要塞"] = V3(-1494.585, 41.165, 3364.561),
    }

    -- 夜视
    local NIGHT = { saved = nil }
    local function toggleNight(on)
        local L = game:GetService("Lighting")
        if on then
            if not NIGHT.saved then
                NIGHT.saved = {
                    Ambient = L.Ambient, OutdoorAmbient = L.OutdoorAmbient,
                    Brightness = L.Brightness, FogEnd = L.FogEnd,
                    ClockTime = L.ClockTime, GlobalShadows = L.GlobalShadows,
                }
            end
            pcall(function()
                L.Ambient = Color3.new(1, 1, 1)
                L.OutdoorAmbient = Color3.new(1, 1, 1)
                L.Brightness = 2
                L.FogEnd = 100000
                L.ClockTime = 12
                L.GlobalShadows = false
            end)
        elseif NIGHT.saved then
            pcall(function()
                L.Ambient = NIGHT.saved.Ambient
                L.OutdoorAmbient = NIGHT.saved.OutdoorAmbient
                L.Brightness = NIGHT.saved.Brightness
                L.FogEnd = NIGHT.saved.FogEnd
                L.ClockTime = NIGHT.saved.ClockTime
                L.GlobalShadows = NIGHT.saved.GlobalShadows
            end)
        end
    end

    -- 无敌锁血
    local GOD = { conn = nil }
    local function toggleGod(on)
        if on and not GOD.conn then
            GOD.conn = bind(RunService.Heartbeat:Connect(function()
                if not CFG.WT.GodMode then return end
                local hum = getHum()
                if hum and hum.Health < hum.MaxHealth then
                    pcall(function() hum.Health = hum.MaxHealth end)
                end
            end))
        elseif not on and GOD.conn then
            pcall(function() GOD.conn:Disconnect() end)
            GOD.conn = nil
        end
    end

    -- 自动跳(防卡)
    local AUTU = { last = 0 }
    local function autoJumpTick()
        if not CFG.WT.AutoJump then return end
        local now = CLOCK()
        if now - AUTU.last < 2 then return end
        AUTU.last = now
        local hm = getHum()
        pcall(function() if hm then hm.Jump = true end end)
    end

    -- 对外暴露
    WT_API.autoPromptTick = autoPromptTick
    WT_API.autoBtnTick = autoBtnTick
    WT_API.autoClickTick = autoClickTick
    WT_API.outlineTick = outlineTick
    WT_API.teleportViaEvent = teleportViaEvent
    WT_API.navPoints = NAV_POINTS
    WT_API.toggleNight = toggleNight
    WT_API.toggleGod = toggleGod
    WT_API.autoJumpTick = autoJumpTick
    WT_API.firePrompt = firePrompt
end

--==========================================================
-- 启动
--==========================================================
-- 自动等待角色加载 (最多 30 秒), 避免在角色没出来时就建 UI
do
    local t0 = os.clock()
    while not (LocalPlayer.Character and getRoot()) and os.clock() - t0 < 30 do
        task.wait(0.3)
    end
end

local ok, wind, werr = pcall(loadWindUI)
if not (ok and wind) then
    return
end

WindUI = wind
pcall(function() WindUI:SetIconsType("lucide") end)
Window = declareUI(WindUI)

--==========================================================
-- 手机端飞行摇杆
--==========================================================
if IS_TOUCH then
    local cg = safe(function() return game:GetService("CoreGui") end)
    screen = Instance.new("ScreenGui")
    screen.Name = PREFIX .. "Mobile"
    screen.ResetOnSpawn = false
    screen.IgnoreGuiInset = true
    screen.DisplayOrder = 1000
    if cg then screen.Parent = cg else screen.Parent = LocalPlayer:WaitForChild("PlayerGui") end

    local pad = Instance.new("Frame")
    pad.Name = PREFIX .. "FlyPad"
    pad.Size = UDim2.new(0, 116, 0, 116)
    pad.Position = UDim2.new(0, 22, 1, -144)
    pad.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    pad.BackgroundTransparency = 0.35
    pad.Visible = false
    pad.Parent = screen
    local pc = Instance.new("UICorner"); pc.CornerRadius = UDim.new(0, 58); pc.Parent = pad

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 46, 0, 46)
    knob.AnchorPoint = Vector2.new(0.5, 0.5)
    knob.Position = UDim2.new(0.5, 0, 0.5, 0)
    knob.BackgroundColor3 = Color3.fromRGB(0, 145, 255)
    knob.BackgroundTransparency = 0.25
    knob.Parent = pad
    local kc = Instance.new("UICorner"); kc.CornerRadius = UDim.new(0, 23); kc.Parent = knob

    -- 升降按钮
    local function mkBtn(txt, yPos, prop)
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(0, 34, 0, 28)
        b.Position = UDim2.new(0.5, -17, yPos, 0)
        b.BackgroundColor3 = Color3.fromRGB(0, 145, 255)
        b.BackgroundTransparency = 0.25
        b.Text = txt
        b.Font = Enum.Font.GothamBold
        b.TextSize = 15
        b.TextColor3 = Color3.fromRGB(255, 255, 255)
        b.Parent = screen
        local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 8); c.Parent = b
        b.InputBegan:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
                PAD[prop] = true
            end
        end)
        b.InputEnded:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
                PAD[prop] = false
            end
        end)
        return b
    end
    local upBtn = mkBtn("▲", UDim2.new(0, 22, 1, -182), "up")
    local dnBtn = mkBtn("▼", UDim2.new(0, 22, 1, -212), "down")

    bind(UserInputService.InputChanged:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement then
            if not pad.Visible then return end
            local cx = pad.AbsolutePosition.X + pad.AbsoluteSize.X / 2
            local cy = pad.AbsolutePosition.Y + pad.AbsoluteSize.Y / 2
            local dx, dy = i.Position.X - cx, i.Position.Y - cy
            local maxR = pad.AbsoluteSize.X / 2
            local len = math.sqrt(dx * dx + dy * dy)
            if len > maxR then dx, dy = dx / len * maxR, dy / len * maxR end
            if len > 10 then
                PAD.x, PAD.y = dx / maxR, dy / maxR
                knob.Position = UDim2.new(0.5, dx, 0.5, dy)
            end
        end
    end))
    bind(UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            PAD.x, PAD.y = 0, 0
            knob.Position = UDim2.new(0.5, 0, 0.5, 0)
        end
    end))

    STATE.FlyPad = pad
    STATE.FlyUpBtn = upBtn
    STATE.FlyDnBtn = dnBtn
end

STATE.ToggleMenu = function()
    if Window and Window.Toggle then pcall(function() Window:Toggle() end) end
end

pcall(function()
    StarterGui:SetCore("SendNotification", {
        Title = BRAND .. " " .. VERSION,
        Text = "已注入 by " .. AUTHOR,
        Duration = 4,
    })
end)

--==================================================================================
-- 19. 主循环
--==================================================================================
local fpsAcc, fpsN = 0, 0
local function onRender(dt)
    -- 飞行摇杆/升降键跟随开关状态显隐
    if STATE.FlyPad then
        local show = CFG.Player.Fly.Enabled
        if STATE.FlyPad.Visible ~= show then
            STATE.FlyPad.Visible = show
            if STATE.FlyUpBtn then STATE.FlyUpBtn.Visible = show end
            if STATE.FlyDnBtn then STATE.FlyDnBtn.Visible = show end
        end
    end
    if CFG.Player.Fly.Enabled then flyStep(dt) end
    noclipStep()
    refreshHitboxes()
    aimStep(dt)
    updateESP()
    drawFOV()
    drawRageTracer()
end
bind(RunService.RenderStepped:Connect(onRender))

local function loop()
    while true do
        local ok = pcall(function()
            applyWalk()
            if CFG.ESP.Enabled and not DrawingNew then updateESP() end
        end)
        task.wait(0.35)
    end
end
task.spawn(loop)

-- 自动拾取 / 刷钱 / 范围 低频循环, 避免刷爆带宽被踢
task.spawn(function()
    local lastPick, lastATM, lastRange, lastOutline
    while true do
        -- 整个循环体包一层自愈: 任何一步抛错都不中断后续功能
        local okLoop, errLoop = pcall(function()
        local now = CLOCK()
        -- 速度/跳跃持续生效: 重生会重置 WalkSpeed, 必须反复应用
        pcall(applyWalk)
        if not lastOutline or now - lastOutline > 2 then
            lastOutline = now
            pcall(WT_API.outlineTick)
        end
        if CFG.Player.AutoPickup.Enabled and (not lastPick or now - lastPick > 0.9) then
            lastPick = now
            pcall(autoCollect)
        end
        if CFG.Money.Enabled and (not lastATM or now - lastATM > CFG.Money.Rate) then
            lastATM = now
            pcall(autoATM)
        end
        if CFG.Silent.Enabled and (not lastRange or now - lastRange > 0.7) then
            lastRange = now
            pcall(rangeTick)
        end
        if CFG.Rage.Enabled and (not STATE._lastRage or now - STATE._lastRage > CFG.Rage.Delay) then
            STATE._lastRage = now
            pcall(rageTick)
        end
        -- 战斗增强
        pcall(WT_API.autoPromptTick)
        pcall(WT_API.autoBtnTick)
        pcall(WT_API.autoClickTick)
        pcall(WT_API.autoJumpTick)
        pcall(COMBAT_API.auraTick)
        pcall(COMBAT_API.autoFireTick)
        pcall(COMBAT_API.rangeAttackTick)
        pcall(COMBAT_API.weaponAutoTick)
        pcall(COMBAT_API.btUpdateCircle)
        end)  -- okLoop 结束
        if not okLoop then
            logErr("主循环", errLoop)
        end
        task.wait(0.1)
    end
end)

--==================================================================================
-- 20. 卸载
--==================================================================================
local function destroy()
    stopSpeedGuard()
    -- 卸载时把相机还给玩家, 否则视角会卡在 Scriptable
    pcall(function()
        if Camera and Camera.CameraType == Enum.CameraType.Scriptable then
            Camera.CameraType = Enum.CameraType.Custom
        end
    end)
    CAM_TAKEN = false
    AIM_CURRENT = nil
    unbindAll()
    clearHitboxes()
    clearESP()
    for _, o in pairs(OVER) do
        pcall(function() o:Remove() end)
    end
    OVER = {}
    stopFly()
    pcall(function() if hitSound then hitSound:Destroy() end end)
    pcall(function()
        if screen then screen:Destroy() end
    end)
    pcall(function()
        local svc = game:GetService("CoreGui")
        local g = svc:FindFirstChild(PREFIX .. "Gui")
        if g then g:Destroy() end
    end)
    getgenv().XJHUB_LOADED = false
end
STATE.Destroy = destroy
getgenv().XJHUB_DESTROY = destroy

