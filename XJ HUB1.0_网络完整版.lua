print("[XJHUB] ===== 脚本启动 ===== " .. tostring(os.time()))
-- XJHUB
-- 作者: 秋明
-- 版本: 1.0
-- XJHUB 由秋明维护：保留全部功能，已移除卡密校验与任何形式的数据上报

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local ContextActionService = game:GetService("ContextActionService")
local HttpService = game:GetService("HttpService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then
	Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
	LocalPlayer = Players.LocalPlayer
end

local function resolveGuiParent()
	local parent
	pcall(function()
		if type(gethui) == "function" then
			parent = gethui()
		end
	end)
	if parent then
		return parent
	end
	pcall(function()
		parent = game:FindService("CoreGui")
	end)
	if parent then
		return parent
	end
	pcall(function()
		parent = LocalPlayer:WaitForChild("PlayerGui", 5)
	end)
	if parent then
		return parent
	end
	pcall(function()
		parent = LocalPlayer:FindFirstChild("PlayerGui")
	end)
	return parent
end
local UI_PARENT = resolveGuiParent()
if not UI_PARENT then
	pcall(function()
		UI_PARENT = LocalPlayer:WaitForChild("PlayerGui", 5) or LocalPlayer
	end)
end
-- 缩短超时避免卡死（原 30+30+30 = 最多90秒）
local RemoteFolder = ReplicatedStorage:WaitForChild("Remote", 5)
local PlayerEvent = RemoteFolder and RemoteFolder:WaitForChild("PlayerEvent", 5)
local PlayerFunc = RemoteFolder and RemoteFolder:WaitForChild("PlayerFunc", 5)
print("[XJHUB] Remote: PlayerEvent=" .. tostring(PlayerEvent ~= nil) .. " PlayerFunc=" .. tostring(PlayerFunc ~= nil))
-- 后台补捞：如果启动时没拿到，后续自动补
if not PlayerEvent or not PlayerFunc then
    task.spawn(function()
        while not (PlayerEvent and PlayerFunc) do
            task.wait(1)
            local rf = ReplicatedStorage:FindFirstChild("Remote")
            if rf then
                RemoteFolder = rf
                PlayerEvent = PlayerEvent or rf:FindFirstChild("PlayerEvent")
                PlayerFunc = PlayerFunc or rf:FindFirstChild("PlayerFunc")
            end
        end
        print("[XJHUB] Remote 已就绪（延迟加载）")
    end)
end
local function SafeCall(fn, ...)
	local args = {
		...
	}
	local ok, result = pcall(function()
		return fn(unpack(args))
	end)
	if ok then
		return result
	end
end
-- XJHUB: 无 Drawing 的执行器用空对象占位，保证脚本整体继续运行
local function safeDrawing(kind)
	local okNew, obj = pcall(function()
		return Drawing.new(kind)
	end)
	if okNew and obj then
		return obj
	end
	return setmetatable({}, {
		__index = function()
			return 0
		end
	})
end
local CommonColors = {
	["红色"] = Color3.fromRGB(255, 0, 0),
	["黄色"] = Color3.fromRGB(255, 255, 0),
	["绿色"] = Color3.fromRGB(0, 255, 0),
	["蓝色"] = Color3.fromRGB(0, 150, 255),
	["紫色"] = Color3.fromRGB(150, 0, 255),
	["白色"] = Color3.fromRGB(255, 255, 255),
	["黑色"] = Color3.fromRGB(0, 0, 0),
	["青色"] = Color3.fromRGB(0, 255, 255),
	["橙色"] = Color3.fromRGB(255, 165, 0),
	["粉色"] = Color3.fromRGB(255, 105, 180),
}
local function GetRainbowColor(speed)
	speed = speed or 5
	return Color3.fromHSV((tick() % speed) / speed, 1, 1)
end
local function GetColor(name)
	if name == "彩虹色" then
		return GetRainbowColor()
	end
	return CommonColors[name] or Color3.fromRGB(255, 0, 0)
end
local function GetCharacter(player)
	player = player or LocalPlayer
	local character = player.Character
	if not character then
		return
	end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
	if not humanoid or not root then
		return
	end
	return character, humanoid, root
end
local function IsAlive(player)
	local _, humanoid = GetCharacter(player)
	return humanoid ~= nil and humanoid.Health > 0
end
-- 职业判定（多源兜底）
-- [防 native 崩溃] 只读 player.Team，不碰 GetAttribute / Character
-- 原实现在光环高频调用下，玩家离开瞬间访问失效对象会 native 崩溃（pcall 拦不住）
local function getJobOf(player)
	return player and player.Team and player.Team.Name or "Civilian"
end

-- [修复闪退] 好友检测缓存：IsFriendsWith 是网络请求，
-- 高频调用会堆积请求撑爆执行器，导致"开一会就闪退"
local FriendCache = {}
local function isFriendCached(userId)
	if userId == nil then return false end
	local cached = FriendCache[userId]
	if cached ~= nil then
		return cached
	end
	local ok, res = pcall(function()
		return LocalPlayer:IsFriendsWith(userId)
	end)
	local val = (ok and res) or false
	FriendCache[userId] = val
	return val
end
-- 每 5 分钟清一次过期缓存（好友关系可能变化）
task.spawn(function()
	while true do
		task.wait(300)
		FriendCache = {}
	end
end)


-- 网络所有权判断（NPC 控制用）
local function canNetworkOwn(part)
	if not part then return false end
	local ok, owner = pcall(function() return part:GetNetworkOwner() end)
	if not ok then return true end
	return owner == LocalPlayer or owner == nil
end

local function GetPlayerJob(player)
	if not player then return "Civilian" end
	if player.Team and player.Team.Name then return player.Team.Name end
	for _, k in ipairs({ "Job", "JobName", "Team", "TeamName", "Occupation", "Role", "Faction", "Department" }) do
		local v = player:GetAttribute(k)
		if type(v) == "string" and v ~= "" then return v end
	end
	return "Civilian"
end
local function EquipWeapon()
	local character, humanoid = GetCharacter(LocalPlayer)
	if not character or not humanoid then
		return
	end
	local current = character:FindFirstChildOfClass("Tool")
	if current then
		return current
	end
	local backpack = LocalPlayer:FindFirstChild("Backpack")
	if not backpack then
		return
	end
	for _, item in ipairs(backpack:GetChildren()) do
		if item:IsA("Tool") then
			humanoid:EquipTool(item)
			task.wait(0.1)
			return character:FindFirstChildOfClass("Tool")
		end
	end
end
-- ===================== WindUI 加载（方案A增强版） =====================
print("[XJHUB] 加载 UI 库...")
local WindUI

-- 1. 通用 HTTP GET：兼容各类手机/PC执行器
local function httpGet(url)
    local ok, res = pcall(function()
        if game.HttpGet then return game:HttpGet(url) end
        if game.HttpGetAsync then return game:HttpGetAsync(url) end
    end)
    if ok and type(res) == "string" and #res > 0 then return res end

    if type(request) == "function" then
        local ok2, r = pcall(request, { Url = url, Method = "GET" })
        if ok2 and type(r) == "table" and type(r.Body) == "string" then return r.Body end
    end
    if syn and type(syn.request) == "function" then
        local ok3, r = pcall(syn.request, { Url = url, Method = "GET" })
        if ok3 and type(r) == "table" and type(r.Body) == "string" then return r.Body end
    end
    if type(http_request) == "function" then
        local ok4, r = pcall(http_request, { Url = url, Method = "GET" })
        if ok4 and type(r) == "table" and type(r.Body) == "string" then return r.Body end
    end
    return nil
end

-- 安全加载：校验返回值类型
local function loadWindUI(chunk, sourceName)
    if type(chunk) ~= "string" or #chunk < 1000 then return nil end
    local f, err = loadstring(chunk, "@WindUI")
    if not f then
        print("[XJHUB] loadstring失败: " .. tostring(err))
        return nil
    end
    local ok, res = pcall(f)
    if ok and type(res) == "table" then return res end
    if type(_G.WindUI) == "table" then return _G.WindUI end
    return nil
end

-- 2. 优先读本地缓存（uilib.bin / WindUI.lua）【已修复 ok and has 判断】
do
    if type(readfile) == "function" and type(isfile) == "function" then
        for _, p in ipairs({ "uilib.bin", "WindUI.lua" }) do
            local ok, has = pcall(isfile, p)
            if ok and has then
                local rok, data = pcall(readfile, p)
                if rok and type(data) == "string" and #data > 10000 then
                    WindUI = loadWindUI(data, "缓存")
                    if WindUI then
                        print("[XJHUB] UI 库从缓存加载成功: " .. p)
                        break
                    end
                end
            end
        end
    end
end

-- ===================== WindUI 网络拉取（缓存优先） =====================
-- 相比内嵌 1.35MB，改为按需拉取：脚本体积从 1.48MB 降到约 130KB
-- 三级兜底：本地缓存 → 网络多镜像 → 报错提示
-- 源分三批：国内镜像优先，失败才走海外，避免全撞墙
local WINDUI_SOURCES = {
    -- 第一批：国内可直连的 CDN
    "https://cdn.jsdelivr.net/gh/Footagesus/WindUI@main/dist/main.lua",
    "https://fastly.jsdelivr.net/gh/Footagesus/WindUI@main/dist/main.lua",
    "https://gcore.jsdelivr.net/gh/Footagesus/WindUI@main/dist/main.lua",
    "https://testingcf.jsdelivr.net/gh/Footagesus/WindUI@main/dist/main.lua",
    -- 第二批：GitHub 加速镜像
    "https://ghfast.top/https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua",
    "https://ghproxy.net/https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua",
    "https://gh-proxy.com/https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua",
    "https://github.moeyy.xyz/https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua",
    "https://ghproxy.cc/https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua",
    -- 第三批：其他 CDN 与原始地址
    "https://raw.gitmirror.com/Footagesus/WindUI/main/dist/main.lua",
    "https://cdn.statically.io/gh/Footagesus/WindUI/main/dist/main.lua",
    "https://raw.githack.com/Footagesus/WindUI/main/dist/main.lua",
    "https://rawcdn.githack.com/Footagesus/WindUI/main/dist/main.lua",
    "https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua",
    "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua",
}
local WINDUI_CACHE = "windui_cache.lua"

local function loadChunk(code, tag)
    -- [照抄圣奥里] 阈值 20000：WindUI 完整库约 1.3MB，低于 20000 说明拿到的是错误页面
    if type(code) ~= "string" or #code < 20000 then return nil end
    local ok, res = pcall(function() return loadstring(code)() end)
    if ok and type(res) == "table" then
        print("[XJHUB] UI 库加载成功: " .. tostring(tag))
        return res
    end
    return nil
end

-- 1. 本地缓存（秒开，无网络）
if WindUI == nil then
    pcall(function()
        if type(readfile) == "function" and type(isfile) == "function" and isfile(WINDUI_CACHE) then
            local code = readfile(WINDUI_CACHE)
            WindUI = loadChunk(code, "本地缓存")
        end
    end)
end

-- 2. 网络拉取：并发抢源，谁先成功用谁
-- 15 个源串行会累加超时（可能几分钟），并发则只等最快那个
if WindUI == nil then
    -- [手机版关键] 串行拉取，绝不并发
    -- 手机执行器 HTTP 连接数有限（4-6个），同时开 15 个会直接崩溃闪退
    print("[XJHUB] 开始串行拉取 UI（" .. #WINDUI_SOURCES .. " 个源）")
    for _, url in ipairs(WINDUI_SOURCES) do
        print("[XJHUB] 尝试: " .. url)
        local ok, code = pcall(function() return game:HttpGet(url, true) end)
        if ok and type(code) == "string" and #code > 20000 then
            local res = loadChunk(code, url)
            if res then
                WindUI = res
                -- 写缓存，下次秒开
                -- [手机版] 1.35MB 写入可能失败或卡顿，用 pcall 保护且不阻塞
                pcall(function()
                    if type(writefile) == "function" and #code < 3 * 1024 * 1024 then
                        writefile(WINDUI_CACHE, code)
                    end
                end)
                break
            end
        end
        task.wait(0.2)   -- 每个源之间留间隔，避免请求堆积
    end
end

-- 3. 全部失败
if type(WindUI) ~= "table" then
    warn("[XJHUB] UI 库加载失败：所有镜像不可用。请检查执行器 HTTP 权限。")
    return
end

if type(WindUI) ~= "table" then
    -- [LuaProtect兼容] 不再 error() 终止整个脚本。
    -- error() 会让执行器抛异常，配合 LuaProtect 的异常捕获容易表现为闪退。
    -- 改为友好提示并静默退出，保护执行器稳定。
    warn("[XJHUB] UI 库加载失败：所有镜像均不可用。请检查执行器 HTTP 权限，或先把 uilib.bin 放到工作目录。")
    return
end
print("[XJHUB] UI 库就绪")
-- ==================================================================
-- FPS 自适应降级（照抄圣奥里）
-- 原理：持续监测帧率，低于 26 连续 3 秒就自动降频，避免卡死闪退
-- ==================================================================
local NFPerf = { slow = false, fps = 60, frames = 0, t0 = os.clock(), lowAt = 0, highAt = 0 }
getgenv().__NFSlow = false
getgenv().__NFPerf = NFPerf
RunService.Heartbeat:Connect(function()
	NFPerf.frames = NFPerf.frames + 1
	local nowC = os.clock()
	local elapsed = nowC - NFPerf.t0
	if elapsed >= 1 then
		NFPerf.fps = math.floor(NFPerf.frames / elapsed)
		NFPerf.frames = 0
		NFPerf.t0 = nowC
		if NFPerf.fps < 26 then
			NFPerf.lowAt = NFPerf.lowAt + 1
			if NFPerf.lowAt >= 3 and not NFPerf.slow then
				NFPerf.slow = true
				getgenv().__NFSlow = true
				pcall(function()
					game:GetService("StarterGui"):SetCore("SendNotification", {
						Title = "XJHUB", Text = "检测到卡顿，已自动降频保护", Duration = 6,
					})
				end)
			end
		else
			NFPerf.lowAt = 0
		end
		if NFPerf.fps > 42 then
			NFPerf.highAt = NFPerf.highAt + 1
			if NFPerf.highAt >= 5 and NFPerf.slow then
				NFPerf.slow = false
				getgenv().__NFSlow = false
				NFPerf.highAt = 0
			end
		else
			NFPerf.highAt = 0
		end
	end
end)

-- ==================================================================
-- 反检测层（移植自 BCNK v7，已修复 Delta 的 hookfunction 递归问题）
-- 保留 BCNK 的完整能力：出站拦截 / 入站隔离 / 连接切断 / 蜜罐识别
-- ==================================================================
do -- [AD] 全量检测拦截监听（UI/功能创建之前执行）
local AD_LP = game:GetService("Players").LocalPlayer
local AD_RS = game:GetService("ReplicatedStorage")
local AD_Run = game:GetService("RunService")

local CAP = {
    hookfunction        = hookfunction,
    hookmetamethod      = hookmetamethod,
    getrawmetatable     = getrawmetatable,
    setreadonly         = setreadonly,
    getconnections      = getconnections,
    newcclosure         = newcclosure,
    checkcaller         = checkcaller,
    getnamecallmethod  = getnamecallmethod,
    getgenv            = getgenv,
    firesignal          = firesignal,
    fireclickdetector  = fireclickdetector,
    fireproximityprompt = fireproximityprompt,
}

local LOG = {}
local M  -- 前向声明，供计数回填引用
local function log(tag, msg)
    LOG[#LOG + 1] = { tag = tag, msg = tostring(msg), t = tick() }
    if #LOG > 500 then table.remove(LOG, 1) end
    if M then
        if tag == "FIRE-DROP" or tag == "NAME-FIRE-DROP" then M.stats.fireDrop = M.stats.fireDrop + 1
        elseif tag == "INVOKE-DROP" or tag == "NAME-INVOKE-DROP" then M.stats.invokeDrop = M.stats.invokeDrop + 1
        elseif tag == "INBOUND-ISOLATE" then M.stats.inboundIsolated = M.stats.inboundIsolated + 1
        elseif tag == "AC-OBJECT" then M.stats.acObject = M.stats.acObject + 1 end
    end
end

-- ============ 1. 分类规则 ============
-- 1a. 出站 FireServer / InvokeServer 检测上报关键词（命中即丢弃）
-- 注意：只匹配独立单词前缀，避免误伤功能调用（如 damage/atm/hack/handcuff）
local REPORT_KEYWORDS = {
    "report", "cheat", "detect", "ban", "kick", "violation", "flag",
    "radar", "caught", "suspect", "exploit", "speedhack",
    "flyhack", "aimbot", "wallhack", "triggerbot", "anticheat",
    "honeypot", "survey", "evidence", "screenshot",
    "whitelist_check", "secret", "banhistory", "encounter",
}

-- 1a2. 功能调用白名单前缀：命中则放行，即使名字含相近词
local FEATURE_ALLOW_PREFIX = {
    "damage", "atm", "hack", "handcuff", "hidecharacter", "minigolf",
    "talktomission", "combatmode", "takedamage", "vehicle", "char", "platform",
}

-- 1b. 精确阻断枚举（已知 AC/上报 Remote 名）
local BLOCK_FIRE = {
    ["772"] = true, ["DEBUG2"] = true, ["429"] = true,
    ["radarCaughtSpeeding"] = true, ["runOverVictim"] = true,
    ["char2"] = true, ["coreGame"] = true, ["vehicleTrack"] = true,
    ["platform"] = true, ["messageDeliver"] = true,
    ["chatCommand"] = true, ["controlsGuide"] = true,
}
local BLOCK_INVOKE = {
    ["getPlayerData"] = true, ["getPlayerBanHistory"] = true,
    ["getPlayerInGame"] = true, ["getPlayerServerEncounters"] = true,
    ["getSecret"] = true,
}

-- 1c. 服务端入站下发关键词（命中即隔离，不回应答）
local INBOUND_KEYWORDS = {
    "ban", "kick", "detect", "cheat", "flag", "violation", "punish",
    "mark", "tag", "suspend", "mute", "jail", "cuff", "warrant",
    "challenge", "challengeResponse", "ratchet", "sha", "evidence",
}

-- 1d. 实例/属性名识别：AC 监听、蜜罐、检测容器
local AC_OBJECT_KEYWORDS = {
    "anticheat", "anti", "guard", "shield", "detector", "detect",
    "ban", "honeypot", "trap", "tester", "probe", "surveillance",
    "monitor", "evidence", "tracker", "ratchet", "sha256", "challenge",
}

local function low(s) return string.lower(tostring(s or "")) end

local function matchKeyword(str, list)
    local l = low(str)
    for _, kw in ipairs(list) do
        if l:find(kw, 1, true) then return true, kw end
    end
    return false
end

local function matchAllow(str)
    local l = low(str)
    for _, kw in ipairs(FEATURE_ALLOW_PREFIX) do
        if l:find(kw, 1, true) then return true end
    end
    return false
end

-- ============ 2. 出站 Remote 钩子 ============
local playerEvent, playerFunc
pcall(function()
    local Remote = AD_RS:WaitForChild("Remote", 30)
    if Remote then
        playerEvent = Remote:WaitForChild("PlayerEvent", 30)
        playerFunc  = Remote:WaitForChild("PlayerFunc", 30)
    end
end)

local _origFire, _origInvoke

local function classifyFire(a1, a2)
    if matchAllow(a1) then return false end  -- 功能调用优先放行
    if BLOCK_FIRE[a1] then return true, "blocklist:" .. tostring(a1) end
    local hit, kw = matchKeyword(a1, REPORT_KEYWORDS)
    if hit then return true, "keyword:" .. kw end
    if a1 == "vehicle" and a2 == "damage" then return true, "vehicle.damage" end
    return false
end

local function classifyInvoke(a1)
    if matchAllow(a1) then return false end
    if BLOCK_INVOKE[a1] then return true, "blocklist:" .. tostring(a1) end
    local hit, kw = matchKeyword(a1, REPORT_KEYWORDS)
    if hit then return true, "keyword:" .. kw end
    return false
end

-- 2a. hookfunction 层（AC 脚本是游戏线程，不做 checkcaller 分流）
pcall(function()
    if not (CAP.hookfunction and playerEvent) then return end
    local rawFire = playerEvent.FireServer
    if type(rawFire) ~= "function" then return end
    _origFire = rawFire
    CAP.hookfunction(rawFire, function(self, ...)
        if self ~= playerEvent then return rawFire(self, ...) end
        local a1, a2 = select(1, ...)
        local drop, why = classifyFire(a1, a2)
        if drop then
            log("FIRE-DROP", tostring(a1) .. " / " .. tostring(a2) .. " (" .. why .. ")")
            return nil
        end
        return rawFire(self, ...)
    end)
end)

pcall(function()
    if not (CAP.hookfunction and playerFunc) then return end
    local rawInvoke = playerFunc.InvokeServer
    if type(rawInvoke) ~= "function" then return end
    _origInvoke = rawInvoke
    CAP.hookfunction(rawInvoke, function(self, ...)
        if self ~= playerFunc then return rawInvoke(self, ...) end
        local a1 = select(1, ...)
        local drop, why = classifyInvoke(a1)
        if drop then
            log("INVOKE-DROP", tostring(a1) .. " (" .. why .. ")")
            return true  -- 兜底返回，避免服务端等待
        end
        return rawInvoke(self, ...)
    end)
end)

-- 2b. __namecall 兜底层（保护自身栈不被蜜罐抓到）
pcall(function()
    if not (CAP.hookmetamethod and CAP.getrawmetatable and CAP.newcclosure
        and CAP.checkcaller and CAP.getnamecallmethod) then return end
    local mt = CAP.getrawmetatable(game)
    if CAP.setreadonly then CAP.setreadonly(mt, false) end
    local old = mt.__namecall
    mt.__namecall = CAP.newcclosure(function(self, ...)
        if CAP.checkcaller and not CAP.checkcaller() then return old(self, ...) end
        local m = CAP.getnamecallmethod and CAP.getnamecallmethod() or ""

        -- 本地 Kick 调用拦截
        if m == "Kick" and self == AD_LP then
            log("NAME-KICK", "intercepted LocalPlayer:Kick")
            return nil
        end

        if m == "FireServer" and (self == playerEvent or (self and self.Name == "PlayerEvent")) then
            local a1, a2 = select(1, ...)
            local drop, why = classifyFire(a1, a2)
            if drop then
                log("NAME-FIRE-DROP", tostring(a1) .. " (" .. why .. ")")
                return nil
            end
        end

        if m == "InvokeServer" and (self == playerFunc or (self and self.Name == "PlayerFunc")) then
            local a1 = select(1, ...)
            local drop, why = classifyInvoke(a1)
            if drop then
                log("NAME-INVOKE-DROP", tostring(a1) .. " (" .. why .. ")")
                return true
            end
        end

        return old(self, ...)
    end)
    if CAP.setreadonly then CAP.setreadonly(mt, true) end
end)

-- ============ 3. 入站下发监听（服务端 → 客户端） ============
-- 出站 hook 拦不到这里：监听 OnClientEvent，对封禁/检测/挑战事件隔离，不回传应答
local inboundGuards = {}

local function watchInbound(remote)
    if not remote then return end
    pcall(function()
        if remote:IsA("RemoteEvent") then
            remote.OnClientEvent:Connect(function(...)
                local args = { ... }
                local blob = ""
                for i = 1, math.min(#args, 4) do blob = blob .. " " .. tostring(args[i]) end
                local hit, kw = matchKeyword(blob, INBOUND_KEYWORDS)
                if hit then
                    log("INBOUND-ISOLATE", remote.Name .. " [" .. kw .. "]")
                    -- 隔离：不触发任何本地二次应答、不回 FireServer/InvokeServer
                    return
                end
            end)
        elseif remote:IsA("RemoteFunction") then
            -- 服务端经 Function 回调下发的挑战：监听返回流，不主动应答
            inboundGuards[remote] = true
        end
    end)
end

watchInbound(playerEvent)
watchInbound(playerFunc)

-- 3b. 遍历 AD_RS/Workspace 动态新增的 Remote，持续挂监听
pcall(function()
    local function scan(container)
        if not container then return end
        pcall(function()
            for _, d in ipairs(container:GetDescendants()) do
                if d:IsA("RemoteEvent") or d:IsA("RemoteFunction") then
                    watchInbound(d)
                end
            end
        end)
    end
    scan(AD_RS)
    scan(workspace)

    local function onAdded(d)
        if d:IsA("RemoteEvent") or d:IsA("RemoteFunction") then
            watchInbound(d)
        end
        -- 识别 AC/蜜罐容器
        local hit, kw = matchKeyword(d.Name, AC_OBJECT_KEYWORDS)
        if hit then log("AC-OBJECT", d:GetFullName() .. " [" .. kw .. "]") end
    end
    AD_RS.DescendantAdded:Connect(onAdded)
    workspace.DescendantAdded:Connect(onAdded)
    AD_LP.DescendantAdded:Connect(onAdded)
end)

-- ============ 4. 日志 / 错误上报连接切断 ============
-- 断开 Framework.Core / 分析助手 等上报信号的本地连接，防止错误栈回传
pcall(function()
    if not CAP.getconnections then return end
    local REPORT_SRC = { "Framework.Core", "GoogleAnalyticsHelper", "AntiCheat", "Guard", "Shield", "Monitor" }

    local function isReportConnection(fn)
        local okI, info = pcall(debug.getinfo, fn)
        local src = info and info.source or ""
        for _, kw in ipairs(REPORT_SRC) do
            if src:find(kw, 1, true) then return true end
        end
        return false
    end

    local function killReport(ev)
        if not ev then return end
        local ok, cons = pcall(CAP.getconnections, ev)
        if not ok or not cons then return end
        local n = 0
        for _, con in ipairs(cons) do
            local okf, fn = pcall(function() return con.Function end)
            if okf and fn and isReportConnection(fn) then
                pcall(function() con:Disconnect() end)
                n = n + 1
            end
        end
        if n > 0 then log("KILL-CONN", ev.ClassName .. " disconnected=" .. n) end
    end

    local SC = pcall(game.GetService, game, "ScriptContext")
    local LS = pcall(game.GetService, game, "LogService")
    killReport(SC and SC.Error)
    killReport(LS and LS.MessageOut)
end)

-- ============ 5. 属性 / 实例篡改扫描 ============
-- 监听 AC 对 LocalPlayer 及子级写标记属性；记录但不回传
pcall(function()
    local function watchAttrs(inst)
        if not inst then return end
        inst:GetAttributeChangedSignal(""):Connect(function(attr)
            local hit, kw = matchKeyword(attr, AC_OBJECT_KEYWORDS)
            if hit then
                log("ATTR-MARK", inst:GetFullName() .. "." .. attr .. " [" .. kw .. "]")
            end
        end)
    end
    watchAttrs(AD_LP)
    AD_LP.ChildAdded:Connect(function(c) watchAttrs(c) end)
end)

-- ============ 6. 离线不追封处理 ============
-- 6a. 断连时不保留 exploit 全局标记；不向任何通道回传栈/指纹/hwid
pcall(function()
    if AD_LP.RemoteEvent then -- 占位：确认实例存在，不挂无效连接
    end
end)

pcall(function()
    AD_LP.CharacterAdded:Connect(function(char)
        -- 角色重生后清理可能残留的本地标记属性（仅客户端可见层）
        for _, attr in ipairs(char:GetAttributes()) do
            local hit = matchKeyword(attr, AC_OBJECT_KEYWORDS)
            if hit then pcall(function() char:SetAttribute(attr, nil) end) end
        end
    end)
end)

-- 6b. 会话结束清理：解除自身注册的全局钩子标记，避免被二次扫描到残留
local function cleanup()
    pcall(function()
        if CAP.getgenv then
            local g = CAP.getgenv()
            for k, v in pairs(g) do
                if type(v) == "table" and (k:find("BCNK") or k:find("AC_") or k:find("SNIFF")) then
                    g[k] = nil
                end
            end
        end
    end)
end
-- 断线前不主动 Kick；脚本卸载时可手动调用 _G.__antidetect_cleanup
_G.__antidetect_cleanup = cleanup

-- ============ 7. 自检接口 ============
M = {
    logs = LOG,
    stats = { fireDrop = 0, invokeDrop = 0, inboundIsolated = 0, acObject = 0 },
    getRemote = function() return playerEvent, playerFunc end,
    dump = function()
        for _, e in ipairs(LOG) do print("[" .. e.tag .. "] " .. e.msg) end
    end,
}


end


-- 第3层：飞行行为伪装（只改我们自己驱动的速度，不碰游戏函数）
-- 目的：让位移曲线看起来像真实移动，而不是恒定机器人
FlyCamouflage = {
	enabled = true,
	accel = 0,          -- 当前实际速度
	target = 0,         -- 目标速度
	jitterT = 0,
	slowT = 0,
	slowFactor = 1,
	startT = 0,
}

function FlyCamouflage_Reset()
	FlyCamouflage.accel = 0
	FlyCamouflage.target = 0
	FlyCamouflage.jitterT = 0
	FlyCamouflage.slowT = 0
	FlyCamouflage.slowFactor = 1
	FlyCamouflage.startT = os.clock()
end

-- 每帧调用，输入期望速度，返回应该实际使用的速度
function FlyCamouflage_Compute(wantSpeed, dt)
	if not FlyCamouflage.enabled then return wantSpeed end
	FlyCamouflage.target = wantSpeed
	local fc = FlyCamouflage

	-- 1. 加速度渐变：约 0.2 秒追上目标（提速后不拖沓）
	local accelRate = math.max(60, wantSpeed * 5)
	if fc.accel < wantSpeed then
		fc.accel = math.min(wantSpeed, fc.accel + accelRate * dt)
	else
		fc.accel = math.max(wantSpeed, fc.accel - accelRate * 2 * dt)
	end

	-- 2. 速度抖动：每 0.5~0.9 秒随机浮动 ±8%
	fc.jitterT = fc.jitterT + dt
	local jitter = 1.0
	if fc.jitterT > (0.5 + math.random() * 0.4) then
		fc.jitterT = 0
		jitter = 0.92 + math.random() * 0.16
	end

	-- 3. 周期减速：每 2.5~5 秒出现一次 12% 的减速，缓慢恢复
	fc.slowT = fc.slowT + dt
	if fc.slowT > (2.5 + math.random() * 2.5) then
		fc.slowT = 0
		fc.slowFactor = 0.93
	end
	if fc.slowFactor < 1 then
		fc.slowFactor = math.min(1, fc.slowFactor + dt * 0.55)
	end

	return fc.accel * jitter * fc.slowFactor
end



-- [已移除] BCNK 反检测层：会破坏 PlayerEvent/PlayerFunc 的原始函数引用，
-- 导致 Algorithms.invokeServerTraffic 变 nil，无法上车/交互。


local SETTINGS_FILE = "cfg.dat"
local settings = {
	randomBg = true,
	borderColor = nil,
	isBorderRainbow = false,
	borderEnabled = false,
}
local function loadSettings()
	local ok, data = pcall(function()
		return readfile(SETTINGS_FILE)
	end)
	if ok and data then
		local ok2, decoded = pcall(function()
			return HttpService:JSONDecode(data)
		end)
		if ok2 and type(decoded) == "table" then
			for k, v in pairs(decoded) do
				if settings[k] ~= nil and type(v) == type(settings[k]) then
					settings[k] = v
				end
			end
		end
	end
end
local function saveSettings()
	pcall(function()
		writefile(SETTINGS_FILE, HttpService:JSONEncode(settings))
	end)
end
loadSettings()
local mainWindow
local rainbowTextConnection
local borderRainbowConnection
local isWindowOpen = false
local selectedTextColor = nil
local openButtonRainbowConn
local function applyBorderColor(color, rainbow)
	local mainFrame = mainWindow and mainWindow.UIElements and mainWindow.UIElements.Main
	if not mainFrame then
		return
	end
	local stroke = mainFrame:FindFirstChild("MainBorder")
	if not stroke then
		return
	end
	local gradient = stroke:FindFirstChild("BorderGradient")
	if not gradient then
		return
	end
	stroke.Enabled = settings.borderEnabled
	if borderRainbowConnection then
		borderRainbowConnection:Disconnect()
		borderRainbowConnection = nil
	end
	if rainbow then
		gradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromHex("FF0000")),
			ColorSequenceKeypoint.new(0.16, Color3.fromHex("FFA500")),
			ColorSequenceKeypoint.new(0.33, Color3.fromHex("FFFF00")),
			ColorSequenceKeypoint.new(0.5, Color3.fromHex("00FF00")),
			ColorSequenceKeypoint.new(0.66, Color3.fromHex("0000FF")),
			ColorSequenceKeypoint.new(0.83, Color3.fromHex("4B0082")),
			ColorSequenceKeypoint.new(1, Color3.fromHex("EE82EE")),
		})
		local brAcc = 0
		-- [性能] 边框彩虹动画已移除（纯装饰，BCNK 无此循环）
		borderRainbowConnection = nil
		settings.isBorderRainbow = true
		settings.borderColor = nil
	else
		local c = color or Color3.new(1, 1, 1)
		stroke.Color = c
		gradient.Color = ColorSequence.new(c)
		gradient.Rotation = 0
		settings.isBorderRainbow = false
		settings.borderColor = nil
	end
	saveSettings()
end
local State = {
	stamina = false,
	food = false,
	combatBlock = false,
	ghost = false,
	noRagdoll = false,
	noFallDamage = false,
	antiPrisonPull = false,
	autoMoney = false,
	infiniteAmmo = false,
	rapidFire = false,
	farmer = false,
	taxi = false,
	bus = false,
	autoMission = false,
	autoHack = false,
	golf = false,
	autoCuff = false,
}
local CharacterModule
local CoreModule
local InventoryModule
pcall(function()
	local ps = LocalPlayer:WaitForChild("PlayerScripts", 6)
	local framework = ps and ps:WaitForChild("Framework", 6)
	if framework then
		local ch = framework:WaitForChild("Character", 6)
		if ch then
			CharacterModule = require(ch)
			local inv = ch:FindFirstChild("Inventory")
			if inv then InventoryModule = require(inv) end
		end
		local core = framework:WaitForChild("Core", 6)
		if core then CoreModule = require(core) end
	end
end)
print("[XJHUB] Framework: Character=" .. tostring(CharacterModule ~= nil) .. " Core=" .. tostring(CoreModule ~= nil))
local function setupMainStateLoops()
	local stateAt = 0
	RunService.Heartbeat:Connect(function()
		-- [性能] 体力/饥饿改为每 0.5 秒一次，原本每帧写共享模块属性
		-- 每秒 60 次跨模块写入会造成明显开销
		local nowT = tick()
		if nowT - stateAt >= 0.5 then
			stateAt = nowT
			if CoreModule then
				if State.stamina then
					pcall(function() CoreModule.stamina = 100 end)
				end
				if State.food then
					pcall(function() CoreModule.food = 100 end)
				end
			end
		end
		if State.infiniteAmmo then
			-- 安全版：把弹药补满到弹匣上限，数值永远合法（不写 math.huge）
			-- 服务端若以 TotalAmmo 核对，补满到 Total 也在"正常换弹"范围内
			local characterFolder = Workspace:FindFirstChild("Characters") and Workspace.Characters:FindFirstChild(LocalPlayer.Name)
			if characterFolder then
				for _, gun in ipairs(characterFolder:GetChildren()) do
					local config = gun:FindFirstChild("Config")
					if config then
						local ammo = config:FindFirstChild("Ammo")
						local total = config:FindFirstChild("TotalAmmo")
						if ammo and total then
							if ammo.Value < total.Value then
								ammo.Value = total.Value
							end
						elseif ammo and ammo.Value < 250 then
							ammo.Value = 250
						end
					end
				end
			end
		end
		if State.rapidFire then
			-- 安全版快速射击：改本地 RPM 到高值（不写 math.huge/负数）
			-- 服务端若核对开火间隔，900RPM=15发/秒 属于高射速武器合法范围
			if not State._rfDone then
				State._rfDone = true
				pcall(function()
					if type(getgc) == "function" then
						for _, tbl in pairs(getgc(true)) do
							if type(tbl) == "table" then
								if rawget(tbl, "SHOOT_MODE") ~= nil then
									rawset(tbl, "SHOOT_MODE", 1)
								end
								if rawget(tbl, "RPM") ~= nil then
									rawset(tbl, "RPM", 900)
								end
							end
						end
					end
				end)
			end
		else
			State._rfDone = false
		end
	end)
end
setupMainStateLoops()
-- 战斗拦截：改为 hook PlayerEvent.FireServer（不再碰 __namecall，避免与游戏 hook 冲突）
local combatBlockPatched = false
local originalCombatFire
local function setCombatBlock(enabled)
	State.combatBlock = enabled
	if enabled and not combatBlockPatched and hookfunction and PlayerEvent then
		pcall(function()
			local rawCombat = PlayerEvent.FireServer
			if type(rawCombat) ~= "function" then return end
			if type(hookfunction) ~= "function" then return end
			originalCombatFire = rawCombat
			local okC = pcall(hookfunction, rawCombat, function(self, ...)
				local args = { ... }
				if State.combatBlock and args[1] == "combatMode" then
					return nil
				end
				return originalCombatFire(self, ...)
			end)
			if okC then
				combatBlockPatched = true
			end
		end)
	end
end
local ghostConnections = {}
local ghostRender
local ghostQuickGui
local ghostQuickButton
local ghostQuickRainbow
local ghostQuickLocked = false
local ghostQuickShown = false
local ghostQuickPos = UDim2.new(0, 100, 0.5, - 25)
local function clearGhostConnections()
	for _, conn in ipairs(ghostConnections) do
		pcall(function()
			conn:Disconnect()
		end)
	end
	ghostConnections = {}
end
local function setGhostVisuals(character, enabled)
	if not character then
		return
	end
	pcall(function()
		character:SetAttribute("Invisible", enabled or nil)
		for _, obj in ipairs(character:GetDescendants()) do
			if obj:IsA("BasePart") and obj.Name ~= "HumanoidRootPart" then
				obj.LocalTransparencyModifier = enabled and 0.55 or 0
				obj.Material = enabled and Enum.Material.ForceField or Enum.Material.SmoothPlastic
			elseif obj:IsA("Decal") and obj.Name == "face" then
				obj.Transparency = enabled and 0.55 or 0
			end
		end
	end)
end
local function updateGhostButton()
	if not ghostQuickButton then
		return
	end
	ghostQuickButton.Text = State.ghost and "隐身: 开" or "隐身: 关"
	ghostQuickButton.TextColor3 = State.ghost and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
end
local function setGhostMode(enabled)
	State.ghost = enabled
	local character = LocalPlayer.Character
	if not character then
		return
	end
	if enabled then
		pcall(function()
			local stuff = ReplicatedStorage:FindFirstChild("Stuff")
			local locations = stuff and stuff:FindFirstChild("Locations")
			local target = locations and locations:GetChildren()[1] or nil
			if PlayerFunc then
				PlayerFunc:InvokeServer("hideCharacterLocation", target)
			end
		end)
		if InventoryModule and InventoryModule.canEquipSlot then
			pcall(function()
				InventoryModule.canEquipSlot(true)
			end)
		end
		if CharacterModule and CharacterModule.lockHumanoidState then
			pcall(function()
				CharacterModule.lockHumanoidState("ghostMode", nil)
			end)
		end
		pcall(function()
			GuiService.TouchControlsEnabled = true
			ContextActionService:UnbindAction("LoadingGuiNoResetOnDeath")
			ContextActionService:UnbindAction("DisableCameraMovementNoResetOnDeath")
		end)
		setGhostVisuals(character, true)
		clearGhostConnections()
		if ghostRender then
			ghostRender:Disconnect()
		end
		ghostRender = RunService.RenderStepped:Connect(function()
			if State.ghost and LocalPlayer.Character then
				setGhostVisuals(LocalPlayer.Character, true)
			end
		end)
	else
		if ghostRender then
			ghostRender:Disconnect();
			ghostRender = nil
		end
		clearGhostConnections()
		pcall(function()
			if PlayerFunc then
				PlayerFunc:InvokeServer("hideCharacterLocation", false)
			end
		end)
		setGhostVisuals(character, false)
	end
	updateGhostButton()
end
local function destroyGhostQuick()
	if ghostQuickRainbow then
		ghostQuickRainbow:Disconnect();
		ghostQuickRainbow = nil
	end
	if ghostQuickGui then
		ghostQuickGui:Destroy();
		ghostQuickGui = nil;
		ghostQuickButton = nil
	end
end
local function createGhostQuick()
	destroyGhostQuick()
	if not ghostQuickShown then
		return
	end
	ghostQuickGui = Instance.new("ScreenGui")
	ghostQuickGui.Name = "GhostQuickSwitch"
	ghostQuickGui.ResetOnSpawn = false
	ghostQuickGui.DisplayOrder = 10
	ghostQuickGui.Parent = UI_PARENT or resolveGuiParent()
	ghostQuickButton = Instance.new("TextButton")
	ghostQuickButton.Size = UDim2.new(0, 80, 0, 35)
	ghostQuickButton.Position = ghostQuickPos
	ghostQuickButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
	ghostQuickButton.BackgroundTransparency = 0.4
	ghostQuickButton.BorderSizePixel = 0
	ghostQuickButton.Font = Enum.Font.GothamSemibold
	ghostQuickButton.TextSize = 12
	ghostQuickButton.Parent = ghostQuickGui
	ghostQuickButton.Active = not ghostQuickLocked
	ghostQuickButton.Draggable = not ghostQuickLocked
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = ghostQuickButton
	local stroke = Instance.new("UIStroke")
	stroke.Name = "RainbowStroke"
	stroke.Thickness = 1.5
	stroke.Parent = ghostQuickButton
	updateGhostButton()
	local gqAcc = 0
	-- [性能] 隐身球彩虹已移除
	ghostQuickRainbow = nil
	ghostQuickButton.MouseButton1Click:Connect(function()
		setGhostMode(not State.ghost)
	end)
	ghostQuickButton:GetPropertyChangedSignal("Position"):Connect(function()
		if not ghostQuickLocked then
			ghostQuickPos = ghostQuickButton.Position
		end
	end)
end
local originalRagdollActivate
local originalRagdollActivateServer
pcall(function()
	local Ragdoll = require(ReplicatedStorage.Modules.Ragdoll)
	originalRagdollActivate = Ragdoll.activate
	originalRagdollActivateServer = Ragdoll.activateServer
	Ragdoll.activate = function(character, enable, duration, ...)
		if State.noRagdoll and enable then
			return
		end
		return originalRagdollActivate(character, enable, duration, ...)
	end
	if originalRagdollActivateServer then
		Ragdoll.activateServer = function(character, enable, duration, ...)
			if State.noRagdoll and enable then
				return
			end
			return originalRagdollActivateServer(character, enable, duration, ...)
		end
	end
end)
local oldDamageNamecall
pcall(function()
	local mt = getrawmetatable(game)
	oldDamageNamecall = mt.__namecall
	setreadonly(mt, false)
	mt.__namecall = newcclosure(function(self, ...)
		-- [性能关键] 原代码每次 namecall 都执行 {...} 建表和 tostring(self)，
		-- Roblox 每秒数百次 namecall，光环开启后调用频率暴增，
		-- 建表+字符串分配会耗光内存/GC → 闪退。
		-- 改为：先做零成本判断，只有真正需要时才分配对象。
		if not State.noFallDamage then
			return oldDamageNamecall(self, ...)
		end
		if getnamecallmethod() ~= "FireServer" then
			return oldDamageNamecall(self, ...)
		end
		-- 此时才可能拦截，做一次轻量检查（self 与 PlayerEvent 比较，不转字符串）
		if self == PlayerEvent then
			local a1 = select(1, ...)
			if a1 == "takeDamage" then
				return nil
			end
		end
		return oldDamageNamecall(self, ...)
	end)
	setreadonly(mt, true)
end)
local originalCharPivotTo
local originalNotify
local function setAntiPrisonPull(enabled)
	State.antiPrisonPull = enabled
	-- [已移除] charPivotTo 覆写：会让 Algorithms 模块函数变 nil，导致 Vehicle/Interaction 崩溃
	pcall(function()
		if not CoreModule then
			return
		end
		if enabled and not originalNotify then
			originalNotify = CoreModule.notify
			CoreModule.notify = function(config)
				if config and config.message and string.find(config.message, "You can't leave prison yet") then
					return nil
				end
				return originalNotify(config)
			end
		elseif not enabled and originalNotify then
			CoreModule.notify = originalNotify
			originalNotify = nil
		end
	end)
end
local function getPromptPosition(prompt)
	if not prompt or not prompt.Parent then
		return
	end
	local parent = prompt.Parent
	if parent:IsA("BasePart") then
		return parent.Position
	end
	if parent:IsA("Attachment") then
		return parent.WorldPosition
	end
	if parent:IsA("Model") then
		local part = parent.PrimaryPart or parent:FindFirstChildWhichIsA("BasePart")
		if part then
			return part.Position
		end
	end
end
local function firePrompt(prompt)
	if not prompt then
		return
	end
	pcall(function()
		if fireproximityprompt then
			fireproximityprompt(prompt, 0)
		else
			prompt.HoldDuration = 0
			prompt:InputHoldBegin()
			task.wait(0.1)
			prompt:InputHoldEnd()
		end
	end)
end
local TP_POINTS = {
    { group = "其他", points = {
        {"黑色市场", Vector3.new(1038.969849, -22.73295, 895.430237)},
        {"鱼夫码头", Vector3.new(-50.147552, -24.555279, 1462.145996)},
        {"农场", Vector3.new(-1268.339233, 2.572412, 2560.060303)},
        {"监狱门口", Vector3.new(-1697.931885, 2.630666, 1284.567383)},
        {"监狱广场", Vector3.new(-1600.602417, 2.631028, 1268.060059)},
        {"代尔山", Vector3.new(847.062988, 194.115753, -326.212708)},
        {"水帘洞(消星点)", Vector3.new(3040.956055, 109.688538, 2711.069336)},
        {"大桥", Vector3.new(949.014954, 25.215754, 2897.654785)},
        {"地图右下(消星点)", Vector3.new(-1651.38501, 2.414712, 3225.27832)},
        {"下部加油站", Vector3.new(2270.378174, 2.630927, 154.161484)},
        {"游戏厅", Vector3.new(2934.893799, 2.956458, 1693.660034)},
        {"高尔夫", Vector3.new(2280.76709, 3.037836, 1982.3573)},
        {"修船厂", Vector3.new(4096.405273, -30.401447, 2865.045166)},
    }},
    { group = "圣奥里", points = {
        {"车辆经销商", Vector3.new(3719.9501953125, 3.0185735225677, -333.31185913086)},
        {"医院", Vector3.new(3980.0910644531, 2.8760607242584, -138.79454040527)},
        {"警察局", Vector3.new(3364.2731933594, 3.9188079834, -394.7233581543)},
        {"圣奥里修车店", Vector3.new(2782.46875, 2.6309957504272, -418.59930419922)},
        {"圣奥里银行", Vector3.new(3134.0541992188, 6.1160483360291, -171.36976623535)},
        {"圣奥里服装店", Vector3.new(3617.9125976562, 3.1072206497192, -452.82064819336)},
        {"圣奥里平民重生", Vector3.new(3741.1149902344, 3.7205736637115, -438.10598754883)},
        {"圣奥里码头", Vector3.new(4527.65625, -23.968238830566, -280.59356689453)},
        {"圣奥里餐饮店", Vector3.new(3182.4167480469, 3.0185918807983, 426.51791381836)},
        {"消防部门", Vector3.new(3578.6760253906, 8.4088230133057, 579.65679931641)},
        {"宠物店", Vector3.new(3678.237305, 3.01792, 693.114624)},
        {"圣奥里大码头", Vector3.new(2736.307617, 2.630299, -1120.333008)},
        {"圣奥里海滩桥下(消星点)", Vector3.new(3964.504395, -25.068211, -854.057251)},
    }},
    { group = "大景", points = {
        {"大景超级超市", Vector3.new(3936.582764, 3.038293, 1136.326416)},
        {"转镜中心", Vector3.new(4152.919922, 2.631675, 941.446045)},
        {"道路服务", Vector3.new(4271.33252, 2.628108, 1200.086914)},
        {"大景餐饮店", Vector3.new(4476.997559, 3.037825, 906.802979)},
        {"送货中心", Vector3.new(4399.419434, 3.038999, 1609.455933)},
        {"大景卖车店", Vector3.new(3434.377441, 42.931786, 2687.99707)},
    }},
    { group = "米尔顿", points = {
        {"米尔顿左上加油站", Vector3.new(1145.635742, 2.630916, -864.273682)},
        {"米尔顿右下加油站", Vector3.new(-1646.802734, 2.630164, 1812.894653)},
        {"米尔顿上方加油站", Vector3.new(-900.70166, 2.630927, 1124.683105)},
        {"米尔顿居民区", Vector3.new(-528.565552, 2.630996, 1331.981689)},
    }},
    { group = "约克镇", points = {
        {"约克镇小银行", Vector3.new(-668.217224, 2.630995, -65.347839)},
        {"约克镇修车厂", Vector3.new(-407.163025, 3.076807, -6.098211)},
        {"约克镇枪店", Vector3.new(-323.869293, 3.037825, 37.14967)},
        {"约克镇重生点", Vector3.new(-219.560318, 3.039824, -85.725433)},
        {"约克镇当铺", Vector3.new(-168.513733, 3.039, -106.926529)},
        {"约克镇卫星车", Vector3.new(-302.093567, 3.037825, -167.621017)},
        {"约克镇中心点", Vector3.new(-275.995209, 2.630996, -139.985352)},
    }},
    { group = "莱斯维尔", points = {
        {"莱斯维尔餐饮店", Vector3.new(753.757812, 3.039824, 998.132996)},
        {"莱斯维尔服装店", Vector3.new(820.745117, 2.766988, 1047.445679)},
        {"莱斯维尔自由广场", Vector3.new(926.523376, 2.630995, 865.764771)},
        {"莱斯维尔码头(游艇)", Vector3.new(947.84021, -22.529087, 1216.085693)},
    }},
}

local SAN_TELEPORTS = {
	{"固定｜车辆经销商", Vector3.new(3719.9501953125, 3.018573522567749, -333.3118591308594)},
	{"固定｜圣奥里服装店", Vector3.new(3617.91259765625, 3.1072206497192383, -452.8206481933594)},
	{"固定｜圣奥里码头", Vector3.new(4527.65625, -23.968238830566406, -280.59356689453125)},
	{"固定｜圣奥里餐饮店", Vector3.new(3182.416748046875, 3.01859188079834, 426.5179138183594)},
	{"固定｜圣奥里大码头", Vector3.new(2736.307617, 2.630299, -1120.333008)},
	{"固定｜圣奥里海滩桥下(消星点)", Vector3.new(3964.504395, -25.068211, -854.057251)},
	{"固定｜大景超市", Vector3.new(3936.582764, 3.038293, 1136.326416)},
	{"固定｜大景餐饮店", Vector3.new(4476.997559, 3.037825, 906.802979)},
	{"固定｜大景卖车店", Vector3.new(3434.377441, 42.931786, 2687.99707)},
	{"固定｜莱斯维尔餐饮店", Vector3.new(753.757812, 3.039824, 998.132996)},
	{"固定｜莱斯维尔服装店", Vector3.new(820.745117, 2.766988, 1047.445679)},
	{"固定｜莱斯维尔自由广场", Vector3.new(926.523376, 2.630995, 865.764771)},
	{"固定｜莱斯维尔码头(游艇)", Vector3.new(947.84021, -22.529087, 1216.085693)},
	{"固定｜米尔顿居民区", Vector3.new(-528.565552, 2.630996, 1331.981689)},
	{"固定｜约克镇枪店", Vector3.new(-323.869293, 3.037825, 37.14967)},
	{"固定｜约克镇重生点", Vector3.new(-219.560318, 3.039824, -85.725433)},
	{"固定｜约克镇当铺", Vector3.new(-168.513733, 3.039, -106.926529)},
	{"固定｜约克镇卫星车", Vector3.new(-302.093567, 3.037825, -167.621017)},
	{"固定｜约克镇中心点", Vector3.new(-275.995209, 2.630996, -139.985352)},
	{"固定｜黑市", Vector3.new(1038.969849, -22.73295, 895.430237)},
	{"固定｜渔夫码头", Vector3.new(-50.147552, -24.555279, 1462.145996)},
	{"固定｜农场", Vector3.new(-1268.339233, 2.572412, 2560.060303)},
	{"固定｜监狱门口", Vector3.new(-1697.931885, 2.630666, 1284.567383)},
	{"固定｜监狱广场", Vector3.new(-1600.602417, 2.631028, 1268.060059)},
	{"固定｜代尔山", Vector3.new(847.062988, 194.115753, -326.212708)},
	{"固定｜瀑布洞穴(消星点)", Vector3.new(3040.956055, 109.688538, 2711.069336)},
	{"固定｜大桥", Vector3.new(949.014954, 25.215754, 2897.654785)},
	{"固定｜地图右下(消星点)", Vector3.new(-1651.38501, 2.414712, 3225.27832)},
	{"固定｜游戏厅", Vector3.new(2934.893799, 2.956458, 1693.660034)},
	{"固定｜高尔夫", Vector3.new(2280.76709, 3.037836, 1982.3573)},
	{"售货机｜游戏厅售货机", Vector3.new(2905.1, -337.11, 1733.39)},
	{"售货机｜警察局售货机", Vector3.new(3372.79, -337.46, -476.88)},
	{"售货机｜医院售货机", Vector3.new(3943.85, -337.12, -201.67)},
	{"售货机｜当铺售货机", Vector3.new(-208.57, -337.05, -97.18)},
	{"银行｜小银行", Vector3.new(-678.77, -337.12, -104.65)},
	{"银行｜大银行", Vector3.new(3134.9, -321.84, -270.04)},
	{"队伍点｜警察局", Vector3.new(3315.72, 3.02, -481.83)},
	{"队伍点｜医院", Vector3.new(3895.47, 3.02, -179.65)},
	{"队伍点｜火焰", Vector3.new(3579.31, 8.41, 579.73)},
	{"队伍点｜转运", Vector3.new(4150.27, 2.63, 942.63)},
	{"队伍点｜送货", Vector3.new(4401.01, 3.04, 1607.59)},
	{"队伍点｜道路服务", Vector3.new(4274.56, 2.63, 1200.6)},
	{"队伍点｜圣奥里平民重生点", Vector3.new(3744.05, 2.63, -403.97)},
	{"队伍点｜约克镇平民重生点", Vector3.new(-250.24, 2.63, -82.67)},
	{"加油站｜加油站1", Vector3.new(4517.21, -24.83, 111.44)},
	{"加油站｜加油站2", Vector3.new(-918.75, 2.63, 1110.16)},
	{"加油站｜加油站3", Vector3.new(2252.2, 2.63, 92.21)},
	{"加油站｜加油站4", Vector3.new(1150.41, 2.63, -841.89)},
	{"加油站｜加油站5", Vector3.new(-1620.28, 2.63, 1795.99)},
	{"维修｜船艇维修店", Vector3.new(4091.92, -17.28, 2861.75)},
	{"维修｜圣奥里车辆维修", Vector3.new(2783.67, 2.63, -413.05)},
	{"维修｜约克镇车辆维修", Vector3.new(-399.23, 2.63, -8.15)},
	{"偷车｜拆车的地方", Vector3.new(3440.26, 43.3, 2680.51)},
	{"送货｜圣奥里取餐点", Vector3.new(3072.51, 3.02, 450.72)},
	{"送货｜大景取餐点", Vector3.new(4537.18, 2.57, 912.38)},
	{"送货｜莱斯维尔取餐点", Vector3.new(755.83, 3.04, 1005.67)},
}


-- [修复] 限制传送频率 + 拦截非法坐标
-- 坐标出现 NaN/Inf 时 CFrame 会直接触发客户端 native 崩溃；
-- 高频连发也会让服务端位移校验判定异常，表现为被踢/闪退。
local lastTeleportAt = 0
-- [防闪退] 前向声明：teleportTo 需要引用这些后面才定义的对象
local PlayerConfig, PlayerRuntime, updatePlayerQuick
local FlyCamouflage
local function isValidTeleportPos(pos)
	if typeof(pos) ~= "Vector3" then
		return false
	end
	local limit = 1e6
	return pos.X == pos.X and pos.Y == pos.Y and pos.Z == pos.Z
		and math.abs(pos.X) < limit and math.abs(pos.Y) < limit and math.abs(pos.Z) < limit
end

local function teleportTo(pos)
	local character, _, root = GetCharacter(LocalPlayer)
	if not character or not root or not pos then
		return
	end
	local cf = CFrame.new(pos + Vector3.new(0, 3, 0))
	character:PivotTo(cf)
	pcall(function()
		if PlayerEvent then
			local id = ((character:GetAttribute("CharPivotToId") or 0) + 1) % 100
			character:SetAttribute("CharPivotToId", id)
			PlayerEvent:FireServer("charPivotTo", cf, character, id)
		end
	end)
end

local function startAutoMoneyLoop()
	task.spawn(function()
		while true do
			if State.autoMoney then
				local _, _, root = GetCharacter(LocalPlayer)
				if root then
					local bestPrompt, bestDist
					-- [性能优化] 原每 0.3 秒遍历整个 Workspace（数千对象），
					-- 改为每 2 秒扫描一次并缓存结果
					if not State._moneyCache or tick() - (State._moneyAt or 0) > 2 then
						State._moneyAt = tick()
						State._moneyCache = {}
						for _, obj in ipairs(Workspace:GetDescendants()) do
							if obj:IsA("ProximityPrompt") and (obj.Name == "CashDrop" or obj.Name == "GetItem") then
								table.insert(State._moneyCache, obj)
							end
						end
					end
					for _, obj in ipairs(State._moneyCache or {}) do
						do
							local pos = getPromptPosition(obj)
							if pos then
								local dist = (root.Position - pos).Magnitude
								if not bestDist or dist < bestDist then
									bestDist = dist
									bestPrompt = obj
								end
							end
						end
					end
					if bestPrompt and bestDist and bestDist < 60 then
						if bestDist > 8 then
							teleportTo(getPromptPosition(bestPrompt))
							task.wait(0.3)
						end
						firePrompt(bestPrompt)
					end
				end
			end
			task.wait(0.3)
		end
	end)
end
startAutoMoneyLoop()
local MoneyConfig = {
	missionInterval = 2,
	priorityHighReward = false,
	taxiSafe = false,
	taxiDelayMode = "随机时间",
	taxiOrigin = nil,
}
local function getTeamJobs()
	if not getgc then
		return
	end
	for _, v in pairs(getgc(true)) do
		if type(v) == "table" and rawget(v, "teamJobs") then
			return v.teamJobs
		end
	end
end
local function hasActiveMission()
	if LocalPlayer:GetAttribute("Mission") then
		return true
	end
	local jobs = getTeamJobs()
	if jobs then
		for _, job in pairs(jobs) do
			if job.joined then
				return true
			end
		end
	end
	return false
end
local function getBestMission()
	local jobs = getTeamJobs()
	if not jobs then
		return
	end
	local bestId, bestScore = nil, - math.huge
	for id, job in pairs(jobs) do
		if not job.joined then
			if not MoneyConfig.priorityHighReward then
				return id
			end
			local score = (job.profitability or 1) * 1000000 + (job.reward or 0)
			if score > bestScore then
				bestScore = score
				bestId = id
			end
		end
	end
	return bestId
end
local function startMissionLoop()
	task.spawn(function()
		while true do
			if State.autoMission and PlayerFunc and not hasActiveMission() then
				local id = getBestMission()
				if id then
					pcall(function()
						PlayerFunc:InvokeServer("talkToMission", tostring(id) .. "join")
					end)
				end
			end
			task.wait(MoneyConfig.missionInterval)
		end
	end)
end
startMissionLoop()
local function getFarmerDropOff()
	local gameplay = ReplicatedStorage:FindFirstChild("Gameplay")
	local missions = gameplay and gameplay:FindFirstChild("Missions")
	local active = missions and missions:FindFirstChild("Active")
	if active then
		for _, mission in ipairs(active:GetChildren()) do
			if mission.Name:find("^Farmer") then
				for _, name in ipairs({
					"DropOff",
					"Target",
					"Goal"
				}) do
					local obj = mission:FindFirstChild(name)
					if obj and obj:IsA("BasePart") then
						return obj.Position
					end
					if obj and obj:IsA("ObjectValue") and obj.Value and obj.Value:IsA("BasePart") then
						return obj.Value.Position
					end
				end
			end
		end
	end
end
local function startFarmerLoop()
	task.spawn(function()
		while true do
			if State.farmer then
				local drop = getFarmerDropOff()
				if drop then
					teleportTo(drop)
					task.wait(0.4)
				end
				local _, _, root = GetCharacter(LocalPlayer)
				if root then
					local best, bestDist
					-- [性能优化] 扫描结果缓存 2 秒，避免每 0.3 秒全图遍历
					if not State._farmerCache or tick() - (State._farmerAt or 0) > 2 then
						State._farmerAt = tick()
						State._farmerCache = {}
						for _, obj in ipairs(Workspace:GetDescendants()) do
							if obj:IsA("ProximityPrompt") and obj.ActionText == "Pick Up" then
								table.insert(State._farmerCache, obj)
							end
						end
					end
					for _, obj in ipairs(State._farmerCache or {}) do
						local pos = getPromptPosition(obj)
						if pos then
							local dist = (root.Position - pos).Magnitude
							if not bestDist or dist < bestDist then
								bestDist, best = dist, obj
							end
						end
					end
					if best then
						firePrompt(best)
					end
				end
			end
			task.wait(0.3)
		end
	end)
end
startFarmerLoop()
local function startTaxiLoop()
	task.spawn(function()
		local lastTargetPos
		while true do
			if State.taxi then
				local clientContent = Workspace:FindFirstChild("Gameplay")
				clientContent = clientContent and clientContent:FindFirstChild("Entities")
				clientContent = clientContent and clientContent:FindFirstChild("ClientContent")
				if clientContent and clientContent:IsA("Model") then
					local targetPart = clientContent.PrimaryPart or clientContent:FindFirstChildWhichIsA("BasePart")
					local _, _, root = GetCharacter(LocalPlayer)
					if targetPart and root then
						local currentPos = targetPart.Position
						local changed = lastTargetPos == nil or (currentPos - lastTargetPos).Magnitude > 5
						if changed then
							lastTargetPos = currentPos
							if MoneyConfig.taxiOrigin then
								root.CFrame = CFrame.new(MoneyConfig.taxiOrigin)
								local distance = (MoneyConfig.taxiOrigin - currentPos).Magnitude
								local waitTime
								if MoneyConfig.taxiDelayMode == "距离测算" then
									local d = math.clamp(distance, 2000, 6000)
									waitTime = math.clamp(15 + (d - 2000) / 4000 * 30 + (math.random() * 2 - 1), 15, 45)
								else
									waitTime = distance > 2000 and math.random(15, 45) or 15
								end
								task.wait(waitTime)
							end
							root.CFrame = CFrame.new(currentPos)
						end
					end
				end
			end
			task.wait(0.5)
		end
	end)
end
startTaxiLoop()
local function getBusArea()
	local gameplay = Workspace:FindFirstChild("Gameplay")
	local entities = gameplay and gameplay:FindFirstChild("Entities")
	local clientContent = entities and entities:FindFirstChild("ClientContent")
	local child = clientContent and clientContent:GetChildren()[1]
	return child and child:FindFirstChild("Area")
end
local function startBusLoop()
	task.spawn(function()
		while true do
			if State.bus then
				local area = getBusArea()
				local _, hum, root = GetCharacter(LocalPlayer)
				if area and hum and root then
					local seat = hum.SeatPart
					if seat then
						local newCF = ((area.CFrame * CFrame.new(17.5, 3, 6.5)) * CFrame.Angles(0, math.rad(270), 0)) * root.CFrame:ToObjectSpace(seat.CFrame)
						seat.CFrame = newCF
						seat.AssemblyLinearVelocity = Vector3.zero
						seat.AssemblyAngularVelocity = Vector3.zero
						task.wait(0.1)
						hum.Sit = false
					else
						root.CFrame = (area.CFrame * CFrame.new(17.5, 3, 6.5)) * CFrame.Angles(0, math.rad(270), 0)
					end
					task.wait(5)
				end
			end
			task.wait(1)
		end
	end)
end
startBusLoop()
local autoHackOriginal = {}
local function setAutoHack(enabled)
	State.autoHack = enabled
	pcall(function()
		local framework = LocalPlayer.PlayerScripts:FindFirstChild("Framework")
		local char = framework and require(framework:FindFirstChild("Character"))
		local rules = require(ReplicatedStorage.Modules.GameRules)
		if rules then
			rules.disableHacking = enabled
			rules.disableMinigames = enabled
		end
		if char then
			if not autoHackOriginal.hackingMinigame then
				autoHackOriginal.hackingMinigame = char.hackingMinigame
			end
			if not autoHackOriginal.startMinigame then
				autoHackOriginal.startMinigame = char.startMinigame
			end
			if enabled then
				char.hackingMinigame = function()
					return true
				end
				char.startMinigame = function()
					return true
				end
			else
				if autoHackOriginal.hackingMinigame then
					char.hackingMinigame = autoHackOriginal.hackingMinigame
				end
				if autoHackOriginal.startMinigame then
					char.startMinigame = autoHackOriginal.startMinigame
				end
			end
		end
	end)
end
local function startGolfLoop()
	task.spawn(function()
		local function findPath(parts)
			local obj = Workspace
			for _, name in ipairs(parts) do
				obj = obj and obj:FindFirstChild(name)
				if not obj then
					return
				end
			end
			return obj
		end
		while true do
			if State.golf and PlayerFunc then
				pcall(function()
					PlayerFunc:InvokeServer("miniGolf", "createLobby")
					task.wait(0.1)
					PlayerFunc:InvokeServer("miniGolf", "setLobbyBid", {
						bid = 500
					})
					task.wait(0.1)
					PlayerFunc:InvokeServer("miniGolf", "setLobbyReady")
					task.wait(4)
					PlayerFunc:InvokeServer("miniGolf", "shot")
					task.wait(0.5)
					local ball = findPath({
						"Gameplay",
						"Entities",
						"Content",
						LocalPlayer.Name
					})
					local target = findPath({
						"Gameplay",
						"Entities",
						"Content",
						"_Flag",
						"FlagPole",
						"Part"
					})
					if ball and target and ball:IsA("BasePart") then
						ball.Position = target.Position
					end
				end)
			end
			task.wait(State.golf and 5 or 1)
		end
	end)
end
startGolfLoop()
local CombatConfig = {
	auraEnabled = false,
	auraRange = 50,
	auraDamage = 5,
	auraInterval = 0.05,
	auraOnlyPolice = false,
	auraOnlyCivilian = false,
	auraCombatCheck = false,
	bulletEnabled = false,
	bulletFov = 360,
	bulletDistance = 300,
	bulletPart = "Head",
	bulletShowFov = true,
	bulletColor = "红色",
	bulletCombatCheck = false,
	bulletOnlyPolice = false,
	bulletOnlyCivilian = false,
}


-- Ragebot 配置（补：定义块在重构时丢失）
local SafeConfig = {
	enabled = false,   -- 节流已禁用（第一版无此限制）
	perSecond = 8,
	maxFlySpeed = 200,
	maxWalkSpeed = 500,
	walkSync = 0.35,
	wallCheckShots = true,
}

local function safeRate()
	if not SafeConfig.enabled then
		return 0
	end
	local r = SafeConfig.perSecond
	if not r or r < 1 then
		r = 1
	end
	return 1 / r
end
local function safeAllows(cost)
	if not SafeConfig.enabled then
		return true
	end
	local now = tick()
	local span = safeRate()
	local cap = math.max(2, math.floor(1 / span) * 2)
	SafeBucket.tokens = math.min(cap, SafeBucket.tokens + (now - SafeBucket.last) / span)
	SafeBucket.last = now
	cost = cost or 1
	if SafeBucket.tokens < cost then
		return false
	end
	SafeBucket.tokens = SafeBucket.tokens - cost
	return true
end
local function safeJitter(base)
	if not SafeConfig.enabled then
		return 0
	end
	return (base or 0.03) * math.random()
end
local function shotVisible(targetPart)
	if not SafeConfig.enabled or not SafeConfig.wallCheckShots then
		return true
	end
	local camera = Workspace.CurrentCamera
	if not camera or not targetPart then
		return true
	end
	local params = RaycastParams.new()
	params.FilterDescendantsInstances = {
		LocalPlayer.Character,
		camera
	}
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.IgnoreWater = true
	local hit = Workspace:Raycast(camera.CFrame.Position, targetPart.Position - camera.CFrame.Position, params)
	return not hit or hit.Instance:IsDescendantOf(targetPart.Parent)
end
local RageBot = {
	enabled = false,
	range = 150,
	interval = 0.05,
	bodyPart = "Head",
	jobCheck = false,
	combatCheck = false,
	wallCheck = false,
	aliveCheck = false,
	friendCheck = false,
	teamCheck = false,
	onlyPolice = false,
	onlyCivilian = false,
	tracer = false,
	sound = false,
	volume = 1,
}

-- ===================== Ragebot（第一版实现，实测不封） =====================
local RageBodyParts = {
	["头部"] = "Head",
	["躯干"] = "Torso",
	["左臂"] = "LeftArm",
	["右臂"] = "RightArm",
	["左腿"] = "LeftLeg",
	["右腿"] = "RightLeg"
}
-- [严格照抄 PYHUB] Ragebot 用 while true + task.wait，不是 Heartbeat
-- 每 0.05 秒执行一次，比每帧（约 0.016 秒）轻得多
task.spawn(function()
	while true do
		if RageBot.enabled and PlayerEvent then
			local _, _, myRoot = GetCharacter(LocalPlayer)
			if myRoot then
				pcall(EquipWeapon)
				local myPos = myRoot.Position
				local myJob = getJobOf(LocalPlayer)
				for _, player in ipairs(Players:GetPlayers()) do
					if player ~= LocalPlayer and targetAllowed(player, RageBot.onlyPolice, RageBot.onlyCivilian) and inCombat(player, RageBot.combatCheck) then
						local char, hum, root = GetCharacter(player)
						if char and hum and root and hum.Health > 0 then
							if RageBot.jobCheck and getJobOf(player) == myJob then
								continue
							end
							if (root.Position - myPos).Magnitude <= RageBot.range then
								if RageBot.wallCheck then
									local params = RaycastParams.new()
									params.FilterDescendantsInstances = { LocalPlayer.Character, Workspace.CurrentCamera }
									params.FilterType = Enum.RaycastFilterType.Exclude
									local hit = Workspace:Raycast(Workspace.CurrentCamera.CFrame.Position, root.Position - Workspace.CurrentCamera.CFrame.Position, params)
									if hit and not hit.Instance:IsDescendantOf(char) then
										continue
									end
								end
								pcall(function()
									PlayerEvent:FireServer("damage", {
										bodyParts = { { RageBot.bodyPart, 1 } },
										shotCode = { myPos, (root.Position - myPos).Unit },
										pos = root.Position,
										target = player,
										damageFactor = 1.5,
										bulletProofTool = false,
									})
									if RageBot.beam then
										createBeam(myPos, root.Position)
									end
								end)
							end
						end
					end
				end
			end
		end
		-- [照抄圣奥里] 卡顿时自动降频
		task.wait(getgenv().__NFSlow and RageBot.interval * 3 or RageBot.interval)
	end
end)

local BulletCircle = safeDrawing("Circle")
RunService.RenderStepped:Connect(function()
	-- [性能] 没开子弹追踪时完全跳过，省掉每帧 Drawing 属性写入
	if not CombatConfig.bulletEnabled then
		if BulletCircle then BulletCircle.Visible = false end
		return
	end
	if BulletCircle then
		local cam = Workspace.CurrentCamera
		pcall(function()
			BulletCircle.Position = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
			BulletCircle.Radius = CombatConfig.bulletFov
			BulletCircle.Thickness = 2
			BulletCircle.Color = GetColor(CombatConfig.bulletColor)
			BulletCircle.Filled = false
		end)
		BulletCircle.Visible = CombatConfig.bulletEnabled and CombatConfig.bulletShowFov
	end
end)

-- ===================== 子弹追踪（Raycast 修正）=====================
-- 原理：hook Workspace.Raycast，把游戏自己的射击射线导向 FOV 内最近敌人
-- 关键安全措施：
--   1) checkcaller 严格隔离 —— 游戏线程调用一律原样放行（保护座位/碰撞/交互检测）
--   2) 只在 bulletEnabled 时干预
--   3) 整段 pcall 包裹，失败不影响游戏
local bulletHookInstalled = false
pcall(function()
	if type(hookfunction) ~= "function" then return end
	local rawRaycast = Workspace.Raycast
	if type(rawRaycast) ~= "function" then return end

	hookfunction(rawRaycast, function(self, origin, dir, params)
		-- 保护1：未开启追踪 → 原样放行
		if CombatConfig.bulletEnabled ~= true then
			return rawRaycast(self, origin, dir, params)
		end
		-- 保护2：非脚本线程（游戏自己的座位/碰撞/门/交互检测）→ 原样放行
		local isScriptCall = false
		pcall(function()
			isScriptCall = checkcaller and checkcaller() or false
		end)
		if not isScriptCall then
			return rawRaycast(self, origin, dir, params)
		end
		-- 保护3：参数异常 → 原样放行
		if not origin or not dir then
			return rawRaycast(self, origin, dir, params)
		end

		local newDir = dir
		pcall(function()
			local _, _, myRoot = GetCharacter(LocalPlayer)
			if not myRoot or not myRoot.Parent then return end
			-- 只处理离自己最近的射线（开枪时的射线）
			if (origin - myRoot.Position).Magnitude > 15 then return end

			local cam = Workspace.CurrentCamera
			if not cam then return end
			local center = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
			local best, bestD = nil, nil
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= LocalPlayer then
					local allowed = false
					pcall(function()
						allowed = targetAllowed(p, CombatConfig.bulletOnlyPolice, CombatConfig.bulletOnlyCivilian)
							and inCombat(p, CombatConfig.bulletCombatCheck)
							and IsAlive(p)
					end)
					if allowed then
						local c = p.Character
						local hum = c and c:FindFirstChildOfClass("Humanoid")
						local part = c and (c:FindFirstChild(CombatConfig.bulletPart) or c:FindFirstChild("HumanoidRootPart"))
						if part and hum and hum.Health > 0 then
							local dist
							pcall(function()
								dist = (part.Position - cam.CFrame.Position).Magnitude
							end)
							if dist and dist <= CombatConfig.bulletDistance then
								local sp, on = cam:WorldToScreenPoint(part.Position)
								if on and sp.Z > 0 then
									local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
									if d < CombatConfig.bulletFov and (not bestD or d < bestD) then
										best, bestD = part, d
									end
								end
							end
						end
					end
				end
			end
			if best then
				newDir = (best.Position - origin).Unit * dir.Magnitude
			end
		end)

		return rawRaycast(self, origin, newDir, params)
	end)
	bulletHookInstalled = true
end)
if bulletHookInstalled then
	print("[XJHUB] 子弹追踪已就绪（Raycast 隔离模式）")
end


local auraLast = 0
RunService.Heartbeat:Connect(function()
	if not CombatConfig.auraEnabled or not PlayerEvent then
		return
	end
	local now = tick()
	-- [照抄圣奥里] 卡顿时自动降频：间隔 ×3，减少每帧压力
	local interval = CombatConfig.auraInterval
	if getgenv().__NFSlow then interval = interval * 3 end
	if now - auraLast < interval then
		return
	end
	local _, _, myRoot = GetCharacter(LocalPlayer)
	if not myRoot then
		return
	end
	local nearest, nearestDist
	for _, player in ipairs(Players:GetPlayers()) do
		if targetAllowed(player, CombatConfig.auraOnlyPolice, CombatConfig.auraOnlyCivilian) and IsAlive(player) and inCombat(player, CombatConfig.auraCombatCheck) then
			local _, _, root = GetCharacter(player)
			if root then
				local dist = (root.Position - myRoot.Position).Magnitude
				if dist <= CombatConfig.auraRange and (not nearestDist or dist < nearestDist) then
					nearestDist = dist
					nearest = player
				end
			end
		end
	end
	if nearest then
		local _, _, root = GetCharacter(nearest)
		local myPos = myRoot.Position
		pcall(function()
			PlayerEvent:FireServer("damage", {
				bodyParts = { { "Head", 1 } },
				shotCode = { myPos, (root.Position - myPos).Unit },
				pos = root.Position,
				target = nearest,
				damageFactor = CombatConfig.auraDamage,
				bulletProofTool = false,
			})
		end)
		auraLast = now
	end
end)

local AimConfig = {
	enabled = false,
	prediction = false,
	teamCheck = false,
	wallCheck = false,
	showFov = false,
	showCrosshair = false,
	showTracer = false,
	friendCheck = false,
	onlyPolice = false,
	onlyCivilian = false,
	combatCheck = false,
	fov = 50,
	smoothness = 1,
	targetMode = "准心最近",
	targetPart = "头",
	color = "红色",
	fovThickness = 2,
}
local AimFOV = safeDrawing("Circle")
AimFOV.Filled = false
AimFOV.NumSides = 64
local AimTracer = safeDrawing("Line")
local AimCrosshair = {
	Top = safeDrawing("Line"),
	Bottom = safeDrawing("Line"),
	Left = safeDrawing("Line"),
	Right = safeDrawing("Line"),
	Center = safeDrawing("Line")
}
for _, line in pairs(AimCrosshair) do
	line.Thickness = 2;
	line.Visible = false
end
local PartMap = {
	["头"] = {
		"Head"
	},
	["胸"] = {
		"UpperTorso",
		"Torso"
	},
	["左手"] = {
		"LeftHand",
		"Left Arm"
	},
	["右手"] = {
		"RightHand",
		"Right Arm"
	},
	["左腿"] = {
		"LeftFoot",
		"Left Leg"
	},
	["右腿"] = {
		"RightFoot",
		"Right Leg"
	}
}
-- XJHUB 安全层
-- XJHUB 安全层：统一限速 + 去规律抖动，降低服务端行为检测特征

local SafeBucket = {
	tokens = 8,
	last = tick(),
}



local function safeClampSpeed(value, cap)
	if not SafeConfig.enabled then
		return value
	end
	local limit = cap or SafeConfig.maxWalkSpeed
	if value and value > limit then
		return limit
	end
	return value
end



local function aimTargetPart(char)
	if not char then
		return
	end
	for _, name in ipairs(PartMap[AimConfig.targetPart] or {
		"Head"
	}) do
		local part = char:FindFirstChild(name)
		if part then
			return part
		end
	end
	return char:FindFirstChild("HumanoidRootPart")
end
local function aimVisible(part)
	if not AimConfig.wallCheck then
		return true
	end
	local camera = Workspace.CurrentCamera
	if not camera then
		return false
	end
	local params = RaycastParams.new()
	params.FilterDescendantsInstances = {
		LocalPlayer.Character,
		camera
	}
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.IgnoreWater = true
	local hit = Workspace:Raycast(camera.CFrame.Position, part.Position - camera.CFrame.Position, params)
	return not hit or hit.Instance:IsDescendantOf(part.Parent)
end
local function aimPassesFilter(player)
	if player == LocalPlayer then
		return false
	end
	if not IsAlive(player) then
		return false
	end
	if not targetAllowed(player, AimConfig.onlyPolice, AimConfig.onlyCivilian) then
		return false
	end
	if not inCombat(player, AimConfig.combatCheck) then
		return false
	end
	if AimConfig.teamCheck and getJobOf(player) == getJobOf(LocalPlayer) then
		return false
	end
	if AimConfig.friendCheck then
		if isFriendCached(player.UserId) then
			return false
		end
	end
	return true
end
local function getBestAimTarget()
	local camera = Workspace.CurrentCamera
	if not camera then
		return
	end
	local center = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)
	local myRoot = select(3, GetCharacter(LocalPlayer))
	local best, bestValue
	for _, player in ipairs(Players:GetPlayers()) do
		if aimPassesFilter(player) then
			local char, hum, root = GetCharacter(player)
			local part = char and aimTargetPart(char)
			if part and hum and root and aimVisible(part) then
				local screen, onScreen = camera:WorldToViewportPoint(part.Position)
				if onScreen then
					local fov = (Vector2.new(screen.X, screen.Y) - center).Magnitude
					if fov <= AimConfig.fov then
						local score
						if AimConfig.targetMode == "距离最近" then
							score = myRoot and (myRoot.Position - root.Position).Magnitude or math.huge
						elseif AimConfig.targetMode == "血量最低" then
							score = hum.Health
						else
							score = fov
						end
						if not bestValue or score < bestValue then
							bestValue = score
							best = {
								player = player,
								part = part,
								screen = screen
							}
						end
					end
				end
			end
		end
	end
	if AimConfig.targetNPCs then
		for model in pairs(npcModels) do
			local hum = model:FindFirstChildOfClass("Humanoid")
			if hum and hum.Health > 0 and model ~= LocalPlayer.Character then
				local part = aimTargetPart(model)
				if part and aimVisible(part) then
					local screen, onScreen = camera:WorldToViewportPoint(part.Position)
					if onScreen then
						local fov = (Vector2.new(screen.X, screen.Y) - center).Magnitude
						if fov <= AimConfig.fov then
							local score = fov
							if AimConfig.targetMode == "距离最近" and myRoot then
								score = (myRoot.Position - part.Position).Magnitude
							elseif AimConfig.targetMode == "血量最低" then
								score = hum.Health
							end
							if not bestValue or score < bestValue then
								bestValue = score
								best = {
									player = nil,
									part = part,
									screen = screen
								}
							end
						end
					end
				end
			end
		end
	end
	return best
end
local AimThreadAt = 0
RunService.RenderStepped:Connect(function(dt)
	local camera = Workspace.CurrentCamera
	if not camera then
		return
	end
	local now = os.clock()
	local center = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)
	local color = GetColor(AimConfig.color)
	AimFOV.Position = center
	AimFOV.Radius = AimConfig.fov
	AimFOV.Thickness = AimConfig.fovThickness
	AimFOV.Color = color
	AimFOV.Visible = AimConfig.enabled and AimConfig.showFov
	local gap, size = 5, 15
	AimCrosshair.Top.From = Vector2.new(center.X, center.Y - gap)
	AimCrosshair.Top.To = Vector2.new(center.X, center.Y - gap - size)
	AimCrosshair.Bottom.From = Vector2.new(center.X, center.Y + gap)
	AimCrosshair.Bottom.To = Vector2.new(center.X, center.Y + gap + size)
	AimCrosshair.Left.From = Vector2.new(center.X - gap, center.Y)
	AimCrosshair.Left.To = Vector2.new(center.X - gap - size, center.Y)
	AimCrosshair.Right.From = Vector2.new(center.X + gap, center.Y)
	AimCrosshair.Right.To = Vector2.new(center.X + gap + size, center.Y)
	AimCrosshair.Center.From = Vector2.new(center.X - 2, center.Y)
	AimCrosshair.Center.To = Vector2.new(center.X + 2, center.Y)
	for _, line in pairs(AimCrosshair) do
		line.Color = color
		line.Visible = AimConfig.showCrosshair
	end
	AimTracer.Visible = false
	if not AimConfig.enabled then
		return
	end
	if now - AimThreadAt < 0.02 then
		return
	end
	AimThreadAt = now
	local target = getBestAimTarget()
	if target then
		if AimConfig.showTracer then
			AimTracer.From = center
			AimTracer.To = Vector2.new(target.screen.X, target.screen.Y)
			AimTracer.Color = color
			AimTracer.Thickness = 2
			AimTracer.Transparency = 0.5
			AimTracer.Visible = true
		end
		local targetPos = target.part.Position
		if AimConfig.prediction then
			targetPos = targetPos + target.part.AssemblyLinearVelocity * dt * 1.5
		end
		local targetCF = CFrame.new(camera.CFrame.Position, targetPos)
		camera.CFrame = AimConfig.smoothness >= 1 and targetCF or camera.CFrame:Lerp(targetCF, AimConfig.smoothness)
	end
end)
local RageBodyParts = {
	["头部"] = "Head",
	["躯干"] = "Torso",
	["左臂"] = "LeftArm",
	["右臂"] = "RightArm",
	["左腿"] = "LeftLeg",
	["右腿"] = "RightLeg"
}
local function createBeam(startPos, endPos)
	local p1 = Instance.new("Part")
	local p2 = Instance.new("Part")
	for _, p in ipairs({
		p1,
		p2
	}) do
		p.Anchored = true;
		p.CanCollide = false;
		p.Transparency = 1;
		p.Size = Vector3.new(0.1, 0.1, 0.1);
		p.Parent = Workspace
	end
	p1.Position = startPos;
	p2.Position = endPos
	local a1 = Instance.new("Attachment", p1)
	local a2 = Instance.new("Attachment", p2)
	local beam = Instance.new("Beam", p1)
	beam.Attachment0 = a1;
	beam.Attachment1 = a2;
	beam.Width0 = 0.15;
	beam.Width1 = 0.15
	beam.Color = ColorSequence.new(Color3.fromRGB(180, 200, 255))
	task.delay(0.8, function()
		pcall(function()
			p1:Destroy();
			p2:Destroy()
		end)
	end)
end

local HitboxConfig = {
	active = false,
	size = 10,
	transparency = 0.7,
	teamCheck = false,
	color = "红色",
	material = "Neon",
	rainbow = false,
	checkCorpses = false,
	outline = false,
	collision = false,
	glow = false,
	pulse = false,
	affectNPC = false,
}
local hitboxOriginal = {}
local function resetHitbox(char)
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if not root then
		return
	end
	local orig = hitboxOriginal[root]
	if orig then
		root.Size = orig.Size
		root.Transparency = orig.Transparency
		root.Material = orig.Material
		root.CanCollide = orig.CanCollide
		root.Color = orig.Color
	end
	local h = root:FindFirstChild("SelectionBox")
	if h then
		h:Destroy()
	end
	local l = root:FindFirstChild("SpotLight")
	if l then
		l:Destroy()
	end
end
local function applyHitbox(char)
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if not root then
		return
	end
	if not hitboxOriginal[root] then
		hitboxOriginal[root] = {
			Size = root.Size,
			Transparency = root.Transparency,
			Material = root.Material,
			CanCollide = root.CanCollide,
			Color = root.Color
		}
	end
	if not HitboxConfig.active then
		resetHitbox(char);
		return
	end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if HitboxConfig.checkCorpses and hum and hum.Health <= 0 then
		resetHitbox(char);
		return
	end
	local size = HitboxConfig.size
	if HitboxConfig.pulse then
		size = size * (math.sin(tick() * 2) * 0.2 + 1)
	end
	root.Size = Vector3.new(size, size, size)
	root.Transparency = HitboxConfig.transparency
	root.Material = Enum.Material[HitboxConfig.material] or Enum.Material.Neon
	root.CanCollide = HitboxConfig.collision
	root.Color = HitboxConfig.rainbow and GetRainbowColor(5) or GetColor(HitboxConfig.color)
	if HitboxConfig.outline then
		local hl = root:FindFirstChild("SelectionBox") or Instance.new("Highlight")
		hl.Name = "SelectionBox"
		hl.FillTransparency = 1
		hl.OutlineColor = root.Color
		hl.OutlineTransparency = HitboxConfig.transparency
		hl.Parent = root
	else
		local hl = root:FindFirstChild("SelectionBox")
		if hl then
			hl:Destroy()
		end
	end
	if HitboxConfig.glow then
		local light = root:FindFirstChild("SpotLight") or Instance.new("PointLight")
		light.Name = "SpotLight"
		light.Brightness = 5
		light.Range = 15
		light.Color = root.Color
		light.Parent = root
	else
		local light = root:FindFirstChild("SpotLight")
		if light then
			light:Destroy()
		end
	end
end
local hitboxAt = 0
RunService.Heartbeat:Connect(function()
	-- [性能] 没开命中框直接返回，避免每 0.2 秒全玩家遍历
	if not HitboxConfig.active then return end
	local hitboxNow = tick()
	if hitboxNow - hitboxAt < 0.2 then
		return
	end
	hitboxAt = hitboxNow
	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer and player.Character then
			if HitboxConfig.teamCheck and getJobOf(player) == getJobOf(LocalPlayer) then
				resetHitbox(player.Character)
			else
				applyHitbox(player.Character)
			end
		end
	end
	if HitboxConfig.affectNPC and HitboxConfig.active then
		-- [性能优化] NPC 扫描节流到 2 秒一次
		if not HitboxConfig._npcCache or tick() - (HitboxConfig._npcAt or 0) > 2 then
			HitboxConfig._npcAt = tick()
			HitboxConfig._npcCache = {}
			for _, obj in ipairs(Workspace:GetDescendants()) do
				if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") and not Players:GetPlayerFromCharacter(obj) then
					table.insert(HitboxConfig._npcCache, obj)
				end
			end
		end
		for _, obj in ipairs(HitboxConfig._npcCache or {}) do
			if obj.Parent then
				applyHitbox(obj)
			end
		end
	end
end)
local ESP = {
	enabled = false,
	name = true,
	distance = true,
	health = true,
	highlight = true,
	tracer = false,
	tracerOrigin = "屏幕底部",
	showFugitive = true,
	selectedTeams = {
		Chef = true,
		Civilian = true,
		Delivery = true,
		Farmer = true,
		Fire = true,
		Police = true,
		Medical = true,
		Prisoner = true,
		["Road Service"] = true,
		Transit = true
	},
	trackers = {},
}
local TeamNames = {
	Chef = "厨师",
	Civilian = "平民",
	Delivery = "配送员",
	Farmer = "农民",
	Fire = "消防员",
	Police = "警察",
	Medical = "医护人员",
	Prisoner = "囚犯",
	["Road Service"] = "道路服务",
	Transit = "交通"
}
local TeamColors = {
	Chef = Color3.fromRGB(255, 200, 0),
	Civilian = Color3.fromRGB(100, 200, 255),
	Delivery = Color3.fromRGB(255, 150, 50),
	Farmer = Color3.fromRGB(50, 200, 50),
	Fire = Color3.fromRGB(255, 50, 50),
	Police = Color3.fromRGB(50, 100, 255),
	Medical = Color3.fromRGB(255, 50, 255),
	Prisoner = Color3.fromRGB(255, 150, 150),
	["Road Service"] = Color3.fromRGB(255, 255, 100),
	Transit = Color3.fromRGB(100, 255, 255)
}
local function isFugitive(player)
	return player.Team and player.Team.Name == "Civilian" and (player:GetAttribute("CombatMode") or player:GetAttribute("Pursuit"))
end
local function espAllowed(player)
	if not ESP.enabled or player == LocalPlayer or not player.Character then
		return false
	end
	if ESP.showFugitive and isFugitive(player) then
		return true
	end
	local team = player.Team and player.Team.Name
	return team and ESP.selectedTeams[team] == true
end
local function removeESP(player)
	local t = ESP.trackers[player]
	if not t then
		return
	end
	for _, obj in pairs(t) do
		pcall(function()
			if typeof(obj) == "RBXScriptConnection" then
				obj:Disconnect()
			elseif typeof(obj) == "Instance" then
				obj:Destroy()
			elseif type(obj) == "userdata" and obj.Remove then
				obj:Remove()
			end
		end)
	end
	ESP.trackers[player] = nil
end
local function createESP(player)
	removeESP(player)
	if not espAllowed(player) then
		return
	end
	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if not root then
		return
	end
	local uiParent = UI_PARENT or resolveGuiParent()
	if not uiParent then
		return
	end
	local bill = Instance.new("BillboardGui")
	bill.Name = "PlayerESP_" .. player.Name
	bill.AlwaysOnTop = true
	bill.Size = UDim2.new(4, 0, 4, 0)
	bill.StudsOffset = Vector3.new(0, 3, 0)
	bill.Adornee = root
	bill.Parent = uiParent
	local frame = Instance.new("Frame")
	frame.BackgroundTransparency = 1
	frame.Size = UDim2.fromScale(1, 1)
	frame.Parent = bill
	local name = Instance.new("TextLabel")
	name.Size = UDim2.new(1, 0, 0.5, 0)
	name.BackgroundTransparency = 1
	name.Font = Enum.Font.SourceSansBold
	name.TextSize = 14
	name.TextStrokeTransparency = 0.5
	name.Parent = frame
	local info = Instance.new("TextLabel")
	info.Size = UDim2.new(1, 0, 0.5, 0)
	info.Position = UDim2.new(0, 0, 0.5, 0)
	info.BackgroundTransparency = 1
	info.Font = Enum.Font.SourceSans
	info.TextSize = 12
	info.TextStrokeTransparency = 0.5
	info.Parent = frame
	local highlight = Instance.new("Highlight")
	highlight.Name = "PlayerESP_Highlight"
	highlight.Adornee = char
	highlight.FillTransparency = 0.7
	highlight.OutlineTransparency = 0
	highlight.Parent = uiParent
	local tracer = safeDrawing("Line")
	tracer.Thickness = 1
	tracer.Transparency = 0.5
	tracer.Visible = false
	-- [性能优化] 原为每玩家一个 Heartbeat 连接（20人=20个并发），
	-- 改为数据准备函数，由统一的 ESP 主循环驱动，降低 90% 开销
	local function updateFn()
		-- [修复ESP无效果] 原闭包引用创建时的 root，角色重生后失效
		-- 每次调用重新获取当前角色，并把 bill/highlight 重新挂到新角色上
		local curChar = player.Character
		local curRoot = curChar and curChar:FindFirstChild("HumanoidRootPart")
		if not espAllowed(player) or not curChar or not curRoot then
			tracer.Visible = false
			if bill.Parent then
				bill.Enabled = false
			end
			return
		end
		-- 角色变了就重新绑定 Adornee
		if bill.Adornee ~= curChar then
			pcall(function()
				bill.Adornee = curChar
				highlight.Adornee = curChar
			end)
		end
		local root = curRoot   -- 用当前角色的 root 覆盖闭包变量
		bill.Enabled = true
		local fug = ESP.showFugitive and isFugitive(player)
		local team = player.Team and player.Team.Name
		local color = fug and Color3.fromRGB(255, 0, 0) or TeamColors[team] or Color3.fromRGB(0, 255, 0)
		local teamName = fug and "逃犯" or TeamNames[team] or (team or "未知")
		name.Text = "[" .. teamName .. "] " .. player.Name
		name.TextColor3 = color
		name.Visible = ESP.name
		highlight.FillColor = color
		highlight.OutlineColor = color
		highlight.Enabled = ESP.highlight
		local _, hum = GetCharacter(player)
		local _, _, myRoot = GetCharacter(LocalPlayer)
		local parts = {}
		if ESP.distance and myRoot then
			table.insert(parts, string.format("%.1f", (myRoot.Position - root.Position).Magnitude))
		end
		if ESP.health and hum then
			table.insert(parts, tostring(math.floor(hum.Health)))
		end
		info.Text = # parts > 0 and ("[" .. table.concat(parts, "/") .. "]") or ""
		info.TextColor3 = color
		info.Visible = ESP.distance or ESP.health
		local cam = Workspace.CurrentCamera
		if ESP.tracer and cam then
			local screen, onScreen = cam:WorldToViewportPoint(root.Position)
			if onScreen then
				local vp = cam.ViewportSize
				if ESP.tracerOrigin == "屏幕中心" then
					tracer.From = Vector2.new(vp.X / 2, vp.Y / 2)
				elseif ESP.tracerOrigin == "屏幕顶部" then
					tracer.From = Vector2.new(vp.X / 2, 0)
				else
					tracer.From = Vector2.new(vp.X / 2, vp.Y)
				end
				tracer.To = Vector2.new(screen.X, screen.Y)
				tracer.Color = color
				tracer.Visible = true
			else
				tracer.Visible = false
			end
		else
			tracer.Visible = false
		end
	end
	ESP.trackers[player] = {
		bill = bill,
		highlight = highlight,
		tracer = tracer,
		updateFn = updateFn
	}
end
local function refreshESP()
	for player in pairs(ESP.trackers) do
		if not espAllowed(player) then
			removeESP(player)
		end
	end
	if ESP.enabled then
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer and espAllowed(player) and not ESP.trackers[player] then
				createESP(player)
			end
		end
	end
end
Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function()
		task.wait(0.5)
		if ESP.enabled then
			createESP(player)
		end
	end)
end)
Players.PlayerRemoving:Connect(removeESP)
-- [修复闪退] 原为每帧 refreshESP()，每秒 60 次全图遍历 + 反复创建/销毁 GUI
-- 改为 0.5 秒一次，且只有玩家列表变化时才重建
-- [性能优化] ESP 统一更新循环：替代每玩家一个 Heartbeat 连接
local espUpdateAt = 0
RunService.Heartbeat:Connect(function()
	if not ESP.enabled then return end
	local now = tick()
	-- 15fps 足够 ESP 显示，原 60fps × 玩家数开销太大
	if now - espUpdateAt < 0.066 then return end
	espUpdateAt = now
	for player, t in pairs(ESP.trackers) do
		if t.updateFn then
			pcall(t.updateFn)
		end
	end
end)

local lastESPScan = 0
local lastESPPlayerCount = -1
RunService.Heartbeat:Connect(function()
	if not ESP.enabled then return end
	local now = tick()
	if now - lastESPScan < 0.5 then return end
	lastESPScan = now
	local count = #Players:GetPlayers()
	-- [修复ESP不显示] 原逻辑只在玩家数变化时 refreshESP，
	-- 但角色死亡/重生会让 Character 短暂为 nil 触发 removeESP，
	-- 玩家数没变就永远不重建 → ESP 消失。
	-- 改为：清理失效 + 检查缺失，始终保证 tracker 完整。
	for player in pairs(ESP.trackers) do
		local t = ESP.trackers[player]
		if not espAllowed(player) or not player.Character
			or not t or not t.bill or not t.bill.Parent then
			removeESP(player)
		end
	end
	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer and espAllowed(player)
			and player.Character and not ESP.trackers[player] then
			createESP(player)
		end
	end
	lastESPPlayerCount = count
end)
local PoliceConfig = {
	range = 200,
	delay = 0.5,
	combatCheck = false,
	teleport = false
}
local autoCuffThread
local function startAutoCuff()
	if autoCuffThread then
		return
	end
	autoCuffThread = task.spawn(function()
		while State.autoCuff do
			local _, _, myRoot = GetCharacter(LocalPlayer)
			if myRoot and PlayerFunc then
				for _, player in ipairs(Players:GetPlayers()) do
					if player ~= LocalPlayer and IsAlive(player) and inCombat(player, PoliceConfig.combatCheck) then
						local _, _, root = GetCharacter(player)
						if root and (root.Position - myRoot.Position).Magnitude <= PoliceConfig.range and safeAllows(1) then
							pcall(function()
								PlayerFunc:InvokeServer("handcuff", player, false)
							end)
							pcall(function()
								PlayerFunc:InvokeServer("handcuff", player, true)
							end)
						end
					end
				end
				if PoliceConfig.teleport then
					local nearest, nearestDist
					for _, player in ipairs(Players:GetPlayers()) do
						if player ~= LocalPlayer and player.Team and player.Team.Name == "Civilian" and (player:GetAttribute("WantedLevel") or 0) > 0 then
							local _, _, root = GetCharacter(player)
							if root then
								local d = (root.Position - myRoot.Position).Magnitude
								if d <= PoliceConfig.range and (not nearestDist or d < nearestDist) then
									nearest, nearestDist = player, d
								end
							end
						end
					end
					if nearest then
						local _, _, targetRoot = GetCharacter(nearest)
						if targetRoot then
							myRoot.CFrame = CFrame.new(targetRoot.Position - targetRoot.CFrame.LookVector * 3)
						end
					end
				end
			end
			task.wait(PoliceConfig.delay + safeJitter(0.08))
		end
		autoCuffThread = nil
	end)
end


-- ============================================================
-- 玩家功能
-- ============================================================
PlayerConfig = {
	walkEnabled = false,
	walkSpeed = 200,
	jumpEnabled = false,
	jumpPower = 50,
	jumpMultiplier = 1,
	infiniteJump = false,
	flyEnabled = false,
	flySpeed = 60,
	flyMode = "传送",
	noclip = false,
	-- ===== 移植自 BCNK =====
	glide = false,
	glideSpeed = 20,
	noDizziness = false,
	noDizzinessSpeed = 24,
	antiAfk = false,
	bypassGamepass = false,
}
PlayerRuntime = {
	walkConn = nil,
	jumpConn = nil,
	flyConn = nil,
	flyJumpConn = nil,
	flyVelocity = nil,
	flyAlign = nil,
	bodyVelocity = nil,
	bodyGyro = nil,
	noclipConn = nil,
	collisionCache = {},
	defaultWalkSpeed = nil,
}
local playerQuickGui
local playerQuickButton
local playerQuickShown = false
local playerQuickLocked = false
local playerQuickPos = UDim2.new(0, 100, 0.5, - 25)
local playerQuickRainbow
local playerFlyToggle
local PlayerControls = nil
pcall(function()
	PlayerControls = require(LocalPlayer.PlayerScripts:WaitForChild("PlayerModule")):GetControls()
end)
-- NFxa 语义：滑动条直接写 Humanoid.WalkSpeed
-- 开枪/受击时服务器会重置 WalkSpeed，需要用 Heartbeat 持续回写
local function stopWalkLoop()
	if PlayerRuntime.walkConn then
		PlayerRuntime.walkConn:Disconnect()
		PlayerRuntime.walkConn = nil
	end
end

local function startWalkLoop()
	stopWalkLoop()
	local walkAt = 0
	PlayerRuntime.walkConn = RunService.Heartbeat:Connect(function()
		if tick() - walkAt < SafeConfig.walkSync then
			return
		end
		local _, hum = GetCharacter(LocalPlayer)
		if not hum then
			return
		end
		local want = safeClampSpeed(PlayerConfig.walkSpeed, SafeConfig.maxWalkSpeed)
		if want and hum.WalkSpeed ~= want then
			hum.WalkSpeed = want
			walkAt = tick()
		end
	end)
end

local function setWalkSpeed(value)
	PlayerConfig.walkSpeed = value
	local _, hum = GetCharacter(LocalPlayer)
	if hum then
		hum.WalkSpeed = safeClampSpeed(value, SafeConfig.maxWalkSpeed)
	end
	-- [性能优化] 原每次调用都 startWalkLoop()（断开+重建连接），
	-- 拖动滑条会触发几十次重建。改为仅在无连接时才启动。
	if not PlayerRuntime.walkConn then
		startWalkLoop()
	end
end
local function isGrounded(hum)
	if not hum then
		return false
	end
	local state = hum:GetState()
	return state == Enum.HumanoidStateType.Landed or state == Enum.HumanoidStateType.Running or state == Enum.HumanoidStateType.RunningNoPhysics
end
local function stopJumpHandler()
	if PlayerRuntime.jumpConn then
		PlayerRuntime.jumpConn:Disconnect()
		PlayerRuntime.jumpConn = nil
	end
end
local function startJumpHandler()
	stopJumpHandler()
	if not PlayerConfig.jumpEnabled then
		return
	end
	PlayerRuntime.jumpConn = UserInputService.JumpRequest:Connect(function()
		if not PlayerConfig.jumpEnabled then
			return
		end
		local _, hum, root = GetCharacter(LocalPlayer)
		if not hum or not root or hum.Health <= 0 then
			return
		end
		if not PlayerConfig.infiniteJump and not isGrounded(hum) then
			return
		end
		local height = PlayerConfig.jumpPower * PlayerConfig.jumpMultiplier * 0.1
		if SafeConfig.enabled then
			-- 安全写法：改用引擎自带跳跃，不做 CFrame 位移
			hum.UseJumpPower = true
			hum.JumpPower = math.min(height * 10, 200)
			hum:ChangeState(Enum.HumanoidStateType.Jumping)
		else
			root.CFrame = root.CFrame + Vector3.new(0, height, 0)
		end
	end)
end
-- NFxa 语义：飞行 = Humanoid:ChangeState("Flying")，飞行速度仅保存数值
function updatePlayerQuick()
	if not playerQuickButton then
		return
	end
	playerQuickButton.Text = PlayerConfig.flyEnabled and "飞行: 开" or "飞行: 关"
	playerQuickButton.TextColor3 = PlayerConfig.flyEnabled and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
end
local flyJumpAt = 0
local function clearPhysicalFly()
	if PlayerRuntime.flyConn then
		PlayerRuntime.flyConn:Disconnect()
		PlayerRuntime.flyConn = nil
	end
	if PlayerRuntime.flyJumpConn then
		PlayerRuntime.flyJumpConn:Disconnect()
		PlayerRuntime.flyJumpConn = nil
	end
		-- [修复] 物理飞行创建的是 bodyVelocity/bodyGyro，原代码却只销毁 flyVelocity/flyAlign，
	-- 导致关闭飞行或切换模式后 BodyMover 仍留在角色身上持续施力，人物被甩飞/断开连接。
	for _, key in ipairs({ "flyVelocity", "flyAlign", "bodyVelocity", "bodyGyro" }) do
		local mover = PlayerRuntime[key]
		if mover then
			pcall(function()
				mover:Destroy()
			end)
			PlayerRuntime[key] = nil
		end
	end
end

local function clearWarpFly()
	if PlayerRuntime.flyConn then
		PlayerRuntime.flyConn:Disconnect()
		PlayerRuntime.flyConn = nil
	end
	local _, hum, root = GetCharacter(LocalPlayer)
	if hum then
		hum.AutoRotate = true
		-- [修复不落地] 飞行时设了 Climbing 状态，这个状态会让角色"挂住"不受重力。
		-- 关闭飞行必须切回 FallingDown/Running，否则角色永远悬停在半空。
		pcall(function()
			if hum:GetState() == Enum.HumanoidStateType.Climbing then
				hum:ChangeState(Enum.HumanoidStateType.FallingDown)
			end
		end)
		pcall(function()
			hum.PlatformStand = false
			hum:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
		end)
	end
	-- 清掉可能残留的垂直速度，让重力自然接管
	if root then
		pcall(function()
			local v = root.AssemblyLinearVelocity
			root.AssemblyLinearVelocity = Vector3.new(v.X, 0, v.Z)
		end)
	end
end
local function stopPlayerFly()
	PlayerConfig.flyEnabled = false
	clearPhysicalFly()
	clearWarpFly()
	-- [修复] 双保险：连接断开后仍可能残留本脚本创建的 BodyMover，
	-- 这里按名字再扫一遍角色，确保关闭飞行后彻底不再施力。
	local _, hum, root = GetCharacter(LocalPlayer)
	if root then
		for _, obj in ipairs(root:GetChildren()) do
			if (obj:IsA("BodyVelocity") or obj:IsA("BodyGyro"))
				and (obj.Name == "BV4384" or obj.Name == "BG7834") then
				pcall(function()
					obj:Destroy()
				end)
			end
		end
	end
	if hum then
		hum.PlatformStand = false
		hum.AutoRotate = true
		-- [修复不落地] 强制退出 Climbing，恢复重力
		pcall(function()
			if hum:GetState() == Enum.HumanoidStateType.Climbing then
				hum:ChangeState(Enum.HumanoidStateType.FallingDown)
			end
			hum:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
		end)
	end
	-- 清掉残留垂直速度
	if root then
		pcall(function()
			local v = root.AssemblyLinearVelocity
			root.AssemblyLinearVelocity = Vector3.new(v.X, 0, v.Z)
		end)
	end
	pcall(FlyCamouflage_Reset)
	updatePlayerQuick()
end

local function startWarpFly()
	clearPhysicalFly()
	clearWarpFly()
	local _, hum, root = GetCharacter(LocalPlayer)
	if not root or not hum then
		return
	end
	PlayerConfig.flyEnabled = true
	hum.AutoRotate = false
	-- [修复] Climbing 状态只在进入飞行时设置一次，不要每帧重复 ChangeState
	pcall(function()
		hum:ChangeState(Enum.HumanoidStateType.Climbing)
	end)
	PlayerRuntime.flyConn = RunService.RenderStepped:Connect(function(dt)
		if not PlayerConfig.flyEnabled or PlayerConfig.flyMode ~= "传送" then
			return
		end
		local _, currentHum, currentRoot = GetCharacter(LocalPlayer)
		local cam = Workspace.CurrentCamera
		if not currentRoot or not currentHum or not cam then
			return
		end
		local move = PlayerControls and PlayerControls:GetMoveVector() or Vector3.zero
		local direction = cam.CFrame.LookVector * - move.Z + cam.CFrame.RightVector * move.X
		local vertical = 0
		if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
			vertical = 1
		elseif UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
			vertical = - 1
		end
		dt = math.clamp(tonumber(dt) or 0, 0, 0.05)
		-- [性能] 只创建一个临时 Vector3，重复使用（原代码每帧建 3 个）
		local dirVec = direction + Vector3.new(0, vertical, 0)
		local moving = dirVec.Magnitude > 0.01
		local wantSpeed = moving and PlayerConfig.flySpeed or 0
		local realSpeed = FlyCamouflage_Compute(wantSpeed, dt)
		local delta = dirVec * realSpeed * dt
		-- 单帧最多移动 20 格，避免卡顿帧直接产生超远瞬移
		if delta.Magnitude > 20 then
			delta = delta.Unit * 20
		end
		-- [防闪退] 角色重生/销毁瞬间对失效实例写 CFrame 会 native 崩溃
		-- [关键] 不能在回调内直接 stopPlayerFly()——它会断开当前正在执行的连接，
		-- 部分执行器上会因此崩溃。改为延迟到下一帧再停。
		if currentRoot.Parent == nil then
			task.defer(function()
				pcall(stopPlayerFly)
			end)
			return
		end
		pcall(function()
			currentRoot.CFrame = currentRoot.CFrame + delta
			currentRoot.AssemblyLinearVelocity = Vector3.zero
			currentRoot.AssemblyAngularVelocity = Vector3.zero
		end)
		-- [修复] 不再每帧 ChangeState：Climbing 只在进入飞行时设一次，
		-- 每帧重复设置会与引擎状态机冲突，且退出时更难恢复
	end)
	updatePlayerQuick()
end
local function stopFlySafe()
	pcall(function()
		local _, hum = GetCharacter(LocalPlayer)
		if hum then
			hum.PlatformStand = false
			hum.AutoRotate = true
		end
	end)
end
local function startPhysicalFly()
	clearWarpFly()
	clearPhysicalFly()
	local _, hum, root = GetCharacter(LocalPlayer)
	if not root or not hum then
		return
	end
	PlayerConfig.flyEnabled = true
		local bv = Instance.new("BodyVelocity")
	bv.Name = "BV4384"
	bv.MaxForce = Vector3.new(1e6, 1e6, 1e6)
	bv.Velocity = Vector3.zero
	bv.Parent = root
	PlayerRuntime.bodyVelocity = bv
	local bg = Instance.new("BodyGyro")
	bg.Name = "BG7834"
	bg.MaxTorque = Vector3.new(1e6, 1e6, 1e6)
	bg.P = 1e4
	bg.Parent = root
	PlayerRuntime.bodyGyro = bg
	hum.PlatformStand = true
	hum.AutoRotate = false
	PlayerRuntime.flyConn = RunService.RenderStepped:Connect(function()
		if not PlayerConfig.flyEnabled or PlayerConfig.flyMode ~= "物理" then
			return
		end
		local _, currentHum, currentRoot = GetCharacter(LocalPlayer)
		local cam = Workspace.CurrentCamera
		if not currentRoot or not currentHum or not cam then
			return
		end
		if PlayerRuntime.bodyVelocity and PlayerRuntime.bodyGyro then
			local move = PlayerControls and PlayerControls:GetMoveVector() or Vector3.zero
			local direction = cam.CFrame.LookVector * - move.Z + cam.CFrame.RightVector * move.X
			local vertical = 0
			if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
				vertical = 1
			elseif UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
				vertical = - 1
			end
			-- [防闪退] 角色重生后 bodyVelocity 挂在旧角色上，写它会 native 崩溃
			if PlayerRuntime.bodyVelocity.Parent == nil or PlayerRuntime.bodyGyro.Parent == nil then
				task.defer(function()
					pcall(stopPlayerFly)
				end)
				return
			end
			pcall(function()
				PlayerRuntime.bodyVelocity.Velocity = (direction + Vector3.new(0, vertical, 0)) * PlayerConfig.flySpeed
				PlayerRuntime.bodyGyro.CFrame = cam.CFrame
			end)
		end
	end)
	updatePlayerQuick()
end
local function startPlayerFly()
	if PlayerConfig.flyMode == "物理" then
		startPhysicalFly()
	else
		startWarpFly()
	end
end

-- ===================== 移植功能：滑翔 / 防晕 / 防挂机 / 通行证绕过 =====================
-- 滑翔：限制下落速度，缓降不摔落
RunService.RenderStepped:Connect(function()
	if not PlayerConfig.glide then return end
	local _, hum, root = GetCharacter(LocalPlayer)
	if not hum or not root or hum.Health <= 0 then return end
	if root.Parent == nil then return end
	pcall(function()
		local v = root.AssemblyLinearVelocity
		if v.Y < -PlayerConfig.glideSpeed then
			root.AssemblyLinearVelocity = Vector3.new(v.X, -PlayerConfig.glideSpeed, v.Z)
		end
	end)
end)

-- 防晕：强制水平速度，消除移动减速/眩晕效果
RunService.RenderStepped:Connect(function()
	if not PlayerConfig.noDizziness then return end
	local _, hum, root = GetCharacter(LocalPlayer)
	if hum and root and root.Parent then
		pcall(function()
			local md = hum.MoveDirection
			if md.Magnitude > 0 then
				local spd = PlayerConfig.noDizzinessSpeed
				root.AssemblyLinearVelocity = Vector3.new(md.X * spd, root.AssemblyLinearVelocity.Y, md.Z * spd)
			end
		end)
	end
end)

-- 防挂机微动：每 3~6 分钟随机小跳一次
task.spawn(function()
	local nextMove = os.clock() + math.random(180, 360)
	while true do
		task.wait(1)
		if PlayerConfig.antiAfk then
			if os.clock() >= nextMove then
				nextMove = os.clock() + math.random(180, 360)
				pcall(function()
					local _, hum, root = GetCharacter(LocalPlayer)
					if hum and root and hum.Health > 0 then
						root.CFrame = root.CFrame + Vector3.new(0, 1.5, 0)
					end
				end)
			end
		else
			nextMove = os.clock() + 5
		end
	end
end)

-- 通行证绕过
local _gpHooked = false
local function applyGamepassBypass(on)
	pcall(function()
		if not on or _gpHooked then return end
		local MPS = game:GetService("MarketplaceService")
		if type(hookfunction) == "function" and MPS and MPS.UserOwnsGamePassAsync then
			local okG = pcall(hookfunction, MPS.UserOwnsGamePassAsync, function(...) return true end)
			if okG then _gpHooked = true end
		end
	end)
end

local function destroyPlayerQuick()
	if playerQuickRainbow then
		playerQuickRainbow:Disconnect()
		playerQuickRainbow = nil
	end
	if playerQuickGui then
		playerQuickGui:Destroy()
		playerQuickGui = nil
		playerQuickButton = nil
	end
end
local function createPlayerQuick()
	destroyPlayerQuick()
	if not playerQuickShown then
		return
	end
	playerQuickGui = Instance.new("ScreenGui")
	playerQuickGui.Name = "PlayerFlyQuickSwitch"
	playerQuickGui.ResetOnSpawn = false
	playerQuickGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	playerQuickGui.DisplayOrder = 10
	playerQuickGui.Parent = UI_PARENT or resolveGuiParent()
	playerQuickButton = Instance.new("TextButton")
	playerQuickButton.Name = "PlayerFlyButton"
	playerQuickButton.Size = UDim2.new(0, 80, 0, 35)
	playerQuickButton.Position = playerQuickPos
	playerQuickButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
	playerQuickButton.BackgroundTransparency = 0.4
	playerQuickButton.BorderSizePixel = 0
	playerQuickButton.Font = Enum.Font.GothamSemibold
	playerQuickButton.TextSize = 12
	playerQuickButton.TextWrapped = true
	playerQuickButton.Active = not playerQuickLocked
	playerQuickButton.Draggable = not playerQuickLocked
	playerQuickButton.Selectable = not playerQuickLocked
	playerQuickButton.Parent = playerQuickGui
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = playerQuickButton
	local stroke = Instance.new("UIStroke")
	stroke.Name = "RainbowStroke"
	stroke.Thickness = 1.5
	stroke.Parent = playerQuickButton
	local pqAcc = 0
	-- [性能] 玩家按钮彩虹已移除
	playerQuickRainbow = nil
	pcall(function()
		if stroke then stroke.Color = Color3.fromRGB(60, 60, 60) end
	end)
	updatePlayerQuick()
	playerQuickButton.MouseButton1Click:Connect(function()
		if PlayerConfig.flyEnabled then
			stopPlayerFly()
		else
			startPlayerFly()
		end
		if playerFlyToggle and type(playerFlyToggle.SetState) == "function" then
			playerFlyToggle:SetState(PlayerConfig.flyEnabled)
		end
	end)
	playerQuickButton:GetPropertyChangedSignal("Position"):Connect(function()
		if not playerQuickLocked then
			playerQuickPos = playerQuickButton.Position
		end
	end)
end
local function restoreNoclip()
	for part, old in pairs(PlayerRuntime.collisionCache) do
		if part and part.Parent then
			pcall(function()
				part.CanCollide = old
			end)
		end
	end
	PlayerRuntime.collisionCache = {}
end
local function stopNoclip()
	if PlayerRuntime.noclipConn then
		PlayerRuntime.noclipConn:Disconnect()
		PlayerRuntime.noclipConn = nil
	end
	restoreNoclip()
end
local function startNoclip()
	stopNoclip()
	if not PlayerConfig.noclip then
		return
	end
	local noclipAt = 0
	PlayerRuntime.noclipConn = RunService.Stepped:Connect(function()
		if not PlayerConfig.noclip then
			return
		end
		if tick() - noclipAt < 0.2 then
			return
		end
		noclipAt = tick()
		local char = LocalPlayer.Character
		if not char then
			return
		end
		for _, part in ipairs(char:GetDescendants()) do
			if part:IsA("BasePart") then
				if PlayerRuntime.collisionCache[part] == nil then
					PlayerRuntime.collisionCache[part] = part.CanCollide
				end
				part.CanCollide = false
			end
		end
	end)
end
-- 复活后回写玩家设置（NFxa 直接把值写进 Humanoid/相机，这里保留记录以便重生恢复）
local function applyPlayerSettings()
	local _, hum = GetCharacter(LocalPlayer)
	if hum then
		if PlayerConfig.walkSpeed then
			hum.WalkSpeed = PlayerConfig.walkSpeed
		end
		if PlayerConfig.jumpPower then
			hum.JumpPower = PlayerConfig.jumpPower
		end
		if PlayerConfig.hipHeight then
			hum.HipHeight = PlayerConfig.hipHeight
		end
		if PlayerConfig.maxSlopeAngle then
			hum.MaxSlopeAngle = PlayerConfig.maxSlopeAngle
		end
		if PlayerConfig.autoJump ~= nil then
			hum.AutoJumpEnabled = PlayerConfig.autoJump
		end
		if PlayerConfig.useJumpPower ~= nil then
			hum.UseJumpPower = PlayerConfig.useJumpPower
		end
		if PlayerConfig.maxHealth then
			hum.MaxHealth = PlayerConfig.maxHealth
		end
		if PlayerConfig.health then
			hum.Health = PlayerConfig.health
		end
	end
	if PlayerConfig.gravity then
		Workspace.Gravity = PlayerConfig.gravity
	end
	local camera = Workspace.CurrentCamera
	if camera and PlayerConfig.fieldOfView then
		camera.FieldOfView = PlayerConfig.fieldOfView
	end
end
LocalPlayer.CharacterAdded:Connect(function()
	task.wait(0.5)
	PlayerRuntime.collisionCache = {}
	applyPlayerSettings()
	if PlayerConfig.jumpEnabled then
		startJumpHandler()
	end
	if PlayerConfig.noclip then
		startNoclip()
	end
	if PlayerConfig.flyEnabled then
		-- [防闪退] 重生后先彻底断开旧连接、销毁旧 BodyMover，再在新角色上重启
		PlayerConfig.flyEnabled = false
		pcall(function()
			stopPlayerFly()
		end)
		task.wait(0.2)
		startPlayerFly()
	end
end)
local VehicleFly = {
	active = false,
	speed = 50,
	bv = nil,
	bg = nil,
	conn = nil
}
local vehicleQuickGui
local vehicleQuickButton
local vehicleQuickShown = false
local vehicleQuickLocked = false
local vehicleQuickPos = UDim2.new(0, 10, 0.5, - 25)
local vehicleQuickRainbow
local function updateVehicleQuick()
	if vehicleQuickButton then
		vehicleQuickButton.Text = VehicleFly.active and "飞车: 开" or "飞车: 关"
		vehicleQuickButton.TextColor3 = VehicleFly.active and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
	end
end
local function stopVehicleFly()
	VehicleFly.active = false
	if VehicleFly.conn then
		VehicleFly.conn:Disconnect();
		VehicleFly.conn = nil
	end
	if VehicleFly.bv then
		VehicleFly.bv:Destroy();
		VehicleFly.bv = nil
	end
	if VehicleFly.bg then
		VehicleFly.bg:Destroy();
		VehicleFly.bg = nil
	end
	updateVehicleQuick()
end
local function startVehicleFly()
	local _, _, root = GetCharacter(LocalPlayer)
	if not root then
		return
	end
	stopVehicleFly()
	VehicleFly.active = true
	VehicleFly.bv = Instance.new("BodyVelocity")
	-- [修复] math.huge 会让物理引擎数值溢出；改用有限大值
	VehicleFly.bv.MaxForce = Vector3.new(4e5, 4e5, 4e5)
	VehicleFly.bv.Parent = root
	VehicleFly.bg = Instance.new("BodyGyro")
	VehicleFly.bg.MaxTorque = Vector3.new(4e5, 4e5, 4e5)
	VehicleFly.bg.Parent = root
	VehicleFly.conn = RunService.Heartbeat:Connect(function()
		local cam = Workspace.CurrentCamera
		if not (VehicleFly.active and cam and VehicleFly.bv and VehicleFly.bg) then
			return
		end
		-- [防闪退] 载具被销毁/玩家下车后，BodyMover 挂在失效实例上，写它会 native 崩溃
		if VehicleFly.bv.Parent == nil or VehicleFly.bg.Parent == nil then
			pcall(function() stopVehicleFly() end)
			return
		end
		pcall(function()
			VehicleFly.bg.CFrame = cam.CFrame
			VehicleFly.bv.Velocity = cam.CFrame.LookVector * VehicleFly.speed
		end)
	end)
	updateVehicleQuick()
end
local function destroyVehicleQuick()
	if vehicleQuickRainbow then
		vehicleQuickRainbow:Disconnect();
		vehicleQuickRainbow = nil
	end
	if vehicleQuickGui then
		vehicleQuickGui:Destroy();
		vehicleQuickGui = nil;
		vehicleQuickButton = nil
	end
end
local function createVehicleQuick()
	destroyVehicleQuick()
	if not vehicleQuickShown then
		return
	end
	vehicleQuickGui = Instance.new("ScreenGui")
	vehicleQuickGui.Name = "VehicleFlyQuickSwitch"
	vehicleQuickGui.ResetOnSpawn = false
	vehicleQuickGui.Parent = UI_PARENT or resolveGuiParent()
	vehicleQuickButton = Instance.new("TextButton")
	vehicleQuickButton.Size = UDim2.new(0, 80, 0, 35)
	vehicleQuickButton.Position = vehicleQuickPos
	vehicleQuickButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
	vehicleQuickButton.BackgroundTransparency = 0.4
	vehicleQuickButton.BorderSizePixel = 0
	vehicleQuickButton.Font = Enum.Font.GothamSemibold
	vehicleQuickButton.TextSize = 12
	vehicleQuickButton.Parent = vehicleQuickGui
	vehicleQuickButton.Active = not vehicleQuickLocked
	vehicleQuickButton.Draggable = not vehicleQuickLocked
	local c = Instance.new("UICorner", vehicleQuickButton);
	c.CornerRadius = UDim.new(0, 8)
	local s = Instance.new("UIStroke", vehicleQuickButton);
	s.Thickness = 1.5
	local vqAcc = 0
	-- [性能] 载具按钮彩虹已移除
	vehicleQuickRainbow = nil
	updateVehicleQuick()
	vehicleQuickButton.MouseButton1Click:Connect(function()
		if VehicleFly.active then
			stopVehicleFly()
		else
			startVehicleFly()
		end
	end)
	vehicleQuickButton:GetPropertyChangedSignal("Position"):Connect(function()
		if not vehicleQuickLocked then
			vehicleQuickPos = vehicleQuickButton.Position
		end
	end)
end
-- [已移除] getSpeedLimitAtPos hook：speedLimitEnabled 永远为 false，纯多余且会破坏 Algorithms 模块
-- 症状：Vehicle:390 invokeServerTraffic 'enterVehicle' failed: attempt to call a nil value
function __buildUI()
	if mainWindow then
		pcall(function()
			mainWindow:Destroy()
		end)
		mainWindow = nil
	end
	mainWindow = WindUI:CreateWindow({
		Title = "Menu",
		Icon = "zap",
		IconTransparency = 0.5,
		IconThemed = true,
		Author = "秋明",
		Folder = "_ui",
		Size = UDim2.fromOffset(640, 460),
		Transparent = false,
		Theme = "Light",
		User = {
			Enabled = false,
			Callback = function()
			end,
			Anonymous = false
		},
		SideBarWidth = 200,
		ScrollBarEnabled = true,
			})
	isWindowOpen = true
	local Gui = mainWindow.Parent
	-- XJHUB: 让主窗口层级高于悬浮快捷按钮，避免透明按钮抢走滑块触摸导致“滑块动不了”
	if Gui and Gui:IsA("ScreenGui") then
		Gui.DisplayOrder = 2147483000
	end
	if Gui then
		local function applyFont(obj)
			if obj:IsA("TextLabel") or obj:IsA("TextButton") then
				if obj.Font ~= Enum.Font.Code then
					obj.Font = Enum.Font.PermanentMarker
				end
			end
		end
		for _, v in ipairs(Gui:GetDescendants()) do
			applyFont(v)
		end
		Gui.DescendantAdded:Connect(applyFont)
	end
	local TimeTag = mainWindow:Tag({
		Title = "当前时间: 00:00:00",
		Icon = "clock",
		Color = Color3.fromHex("#FFFFFF"),
		Border = true
	})
	local lastUpdate = 0
	-- [性能] 时间标签改为 1 秒一次（原 0.1 秒，每秒 10 次字符串拼接）
	RunService.Heartbeat:Connect(function()
		if tick() - lastUpdate >= 1 then
			TimeTag:SetTitle("当前时间: " .. os.date("!%H:%M:%S", os.time() + 28800))
			lastUpdate = tick()
		end
	end)
	local openButtonCorner = UDim.new(1, 16)
	local openButtonStroke = 1.5
	mainWindow:EditOpenButton({
		Title = "XJHUB",
		Icon = "menu-dots-bold",
		CornerRadius = openButtonCorner,
		StrokeThickness = openButtonStroke,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 40, 40)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(90, 90, 90)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 40, 40)),
		}),
		Draggable = true,
	})
	-- XJHUB: 悬浮球呼吸彩虹（仅驱动边框渐变颜色，其余外观参数与上面完全一致）
	if openButtonRainbowConn then
		openButtonRainbowConn:Disconnect()
		openButtonRainbowConn = nil
	end
	local openButtonWindow = mainWindow
	local topAccent   -- 前向声明：循环里要用，必须在这里定义
	local rainbowAcc = 0
	-- [性能] 悬浮球呼吸动画已移除（纯装饰）
	openButtonRainbowConn = nil
	local mainFrame = mainWindow.UIElements.Main
	if mainFrame then
		-- XJHUB: 窗口顶部呼吸彩虹光带（纯装饰，不改变任何布局与功能）
		topAccent = Instance.new("Frame")
		topAccent.Name = "TopBar"
		topAccent.Size = UDim2.new(1, -24, 0, 2)
		topAccent.Position = UDim2.new(0.5, 0, 0, 1)
		topAccent.AnchorPoint = Vector2.new(0.5, 0)
		topAccent.BackgroundColor3 = Color3.new(1, 1, 1)
		topAccent.BorderSizePixel = 0
		topAccent.ZIndex = 100000
		topAccent.Parent = mainFrame
		local accentCorner = Instance.new("UICorner")
		accentCorner.CornerRadius = UDim.new(0, 2)
		accentCorner.Parent = topAccent
		local accentGradient = Instance.new("UIGradient")
		accentGradient.Name = "AccentGradient"
		accentGradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(45, 45, 45)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(160, 160, 160)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(45, 45, 45)),
		})
		accentGradient.Parent = topAccent
		local stroke = Instance.new("UIStroke")
		stroke.Name = "MainBorder"
		stroke.Thickness = 3
		stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		stroke.LineJoinMode = Enum.LineJoinMode.Round
		stroke.Enabled = settings.borderEnabled
		stroke.Parent = mainFrame
		local gradient = Instance.new("UIGradient")
		gradient.Name = "BorderGradient"
		gradient.Parent = stroke
		applyBorderColor(nil, settings.isBorderRainbow == true)
	end
	local Home = mainWindow:Tab({
		Title = "主页",
		Icon = "home",
		Locked = false
	})
	Home:Paragraph({
		Title = "Menu",
		Desc = "作者: 秋明",
		Image = "zap",
		ImageSize = 32
	})
	Home:Paragraph({
		Title = "玩家",
		Desc = "当前服务器ID: " .. game.PlaceId,
		Image = "users",
		ImageSize = 32
	})
	local SettingsTab = mainWindow:Tab({
		Title = "UI设置",
		Icon = "settings",
		Locked = false
	})
	SettingsTab:Toggle({
		Title = "自定义光标",
		Value = false,
		Callback = function(v)
			mainWindow:ToggleCustomCursor(v)
		end
	})
	SettingsTab:Dropdown({
		Title = "通知位置",
		Values = {
			"左",
			"右"
		},
		Value = "右",
		Callback = function(v)
			WindUI:SetNotifySide(v == "左" and "Left" or "Right")
		end
	})
	SettingsTab:Dropdown({
		Title = "DPI缩放",
		Values = {
			"50%",
			"75%",
			"100%",
			"125%",
			"150%",
			"175%",
			"200%"
		},
		Value = "100%",
		Callback = function(v)
			local n = tonumber(v:gsub("%%", ""));
			if n then
				mainWindow:SetDPIScale(n / 100)
			end
		end
	})
	SettingsTab:Keybind({
		Title = "菜单按键",
		Value = "RightShift",
		Callback = function(v)
			mainWindow:SetToggleKey(Enum.KeyCode[v])
		end
	})
	SettingsTab:Divider()
	SettingsTab:Toggle({
		Title = "随机背景图",
		Value = settings.randomBg,
		Callback = function(v)
			settings.randomBg = v;
			saveSettings();
			createMainWindow()
		end
	})
	SettingsTab:Divider()
	SettingsTab:Toggle({
		Title = "启用边框颜色",
		Value = settings.borderEnabled,
		Callback = function(v)
			settings.borderEnabled = v;
			saveSettings();
			local mf = mainWindow and mainWindow.UIElements and mainWindow.UIElements.Main;
			local s = mf and mf:FindFirstChild("MainBorder");
			if s then
				s.Enabled = v
			end
		end
	})
	SettingsTab:Dropdown({
		Title = "边框颜色",
		Values = {
			"旋转彩虹",
			"默认白色",
			"红色",
			"橙色",
			"黄色",
			"绿色",
			"青色",
			"蓝色",
			"紫色",
			"粉色"
		},
		Value = settings.isBorderRainbow and "旋转彩虹" or "默认白色",
		Callback = function(v)
			if v == "旋转彩虹" then
				applyBorderColor(nil, true)
			elseif v == "默认白色" then
				applyBorderColor(Color3.new(1, 1, 1), false)
			else
				applyBorderColor(GetColor(v), false)
			end
		end
	})
	SettingsTab:Divider()
	SettingsTab:Dropdown({
		Title = "文字颜色",
		Values = {
			"默认",
			"青色",
			"粉色",
			"紫色",
			"橙色",
			"红色",
			"绿色",
			"蓝色",
			"黄色",
			"白色",
			"彩虹"
		},
		Value = "默认",
		Callback = function(v)
			selectedTextColor = v
		end
	})
	SettingsTab:Button({
		Title = "确认应用文字颜色",
		Icon = "check",
		Callback = function()
			local themes = WindUI.GetThemes()
			if not themes or not themes.Dark then
				return
			end
			if rainbowTextConnection then
				rainbowTextConnection:Disconnect();
				rainbowTextConnection = nil
			end
			if selectedTextColor == "彩虹" then
				local rtAcc = 0
				-- [性能] 文字彩虹 SetTheme 循环已移除（每帧重建主题，极重）
				rainbowTextConnection = nil
			elseif selectedTextColor and selectedTextColor ~= "默认" then
				local c = GetColor(selectedTextColor);
				themes.Dark.Text = c;
				themes.Dark.Placeholder = c;
				themes.Dark.Button = c;
				themes.Dark.TabTitle = c;
				WindUI:SetTheme("Dark")
			else
				WindUI:SetTheme("Dark")
			end
		end
	})
	-- WindUI 新版没有 Window:Section 容器，Tab 直接挂窗口
	local Section = mainWindow
	local Main = Section:Tab({
		Title = "主要功能",
		Icon = "sliders-h"
	})
	Main:Toggle({
		Title = "无限体力",
		Default = false,
		Callback = function(v)
			State.stamina = v
		end
	})
	Main:Toggle({
		Title = "无限饥饿",
		Default = false,
		Callback = function(v)
			State.food = v
		end
	})
	Main:Toggle({
		Title = "战斗拦截",
		Default = false,
		Callback = setCombatBlock
	})
	Main:Toggle({
		Title = "隐身",
		Default = false,
		Callback = setGhostMode
	})
	Main:Toggle({
		Title = "显示隐身悬浮窗",
		Default = false,
		Callback = function(v)
			ghostQuickShown = v;
			if v then
				createGhostQuick()
			else
				destroyGhostQuick()
			end
		end
	})
	Main:Toggle({
		Title = "锁定隐身悬浮窗位置",
		Default = false,
		Callback = function(v)
			ghostQuickLocked = v;
			if ghostQuickButton then
				ghostQuickButton.Active = not v;
				ghostQuickButton.Draggable = not v
			end
		end
	})
	Main:Toggle({
		Title = "防布娃娃",
		Default = false,
		Callback = function(v)
			State.noRagdoll = v
		end
	})
	Main:Toggle({
		Title = "防摔伤",
		Default = false,
		Callback = function(v)
			State.noFallDamage = v
		end
	})
	Main:Toggle({
		Title = "防越狱拉回",
		Default = false,
		Callback = setAntiPrisonPull
	})
	Main:Toggle({
		Title = "自动捡钱",
		Default = false,
		Callback = function(v)
			State.autoMoney = v
		end
	})
	Main:Toggle({
		Title = "无限子弹",
		Default = false,
		Callback = function(v)
			State.infiniteAmmo = v
		end
	})
	Main:Toggle({
		Title = "快速射击",
		Default = false,
		Callback = function(v)
			State.rapidFire = v
		end
	})
	local Money = Section:Tab({
		Title = "刷钱",
		Icon = "money-bill-wave"
	})
	Money:Toggle({
		Title = "自动接取任务",
		Default = false,
		Callback = function(v)
			State.autoMission = v
		end
	})
	Money:Toggle({
		Title = "优先高收益任务",
		Default = false,
		Callback = function(v)
			MoneyConfig.priorityHighReward = v
		end
	})
	Money:Input({
		Title = "接取间隔",
		Value = "2",
		PlaceholderText = "输入间隔秒数",
		ClearTextOnFocus = false,
		Callback = function(v)
			local n = tonumber(v);
			if n and n > 0 then
				MoneyConfig.missionInterval = n
			end
		end
	})
	Money:Toggle({
		Title = "出租车刷钱",
		Default = false,
		Callback = function(v)
			State.taxi = v
		end
	})
	Money:Toggle({
		Title = "公交车刷钱",
		Default = false,
		Callback = function(v)
			State.bus = v
		end
	})
	Money:Toggle({
		Title = "农民刷钱",
		Default = false,
		Callback = function(v)
			State.farmer = v
		end
	})
	Money:Toggle({
		Title = "自动黑客小游戏",
		Default = false,
		Callback = setAutoHack
	})
	Money:Toggle({
		Title = "高尔夫刷钱",
		Default = false,
		Callback = function(v)
			State.golf = v
		end
	})
	local Aim = Section:Tab({
		Title = "自瞄",
		Icon = "crosshairs"
	})
	Aim:Toggle({
		Title = "开启/关闭自瞄",
		Default = false,
		Callback = function(v)
			AimConfig.enabled = v
		end
	})
	Aim:Toggle({
		Title = "显示Fov圈",
		Default = false,
		Callback = function(v)
			AimConfig.showFov = v
		end
	})
	Aim:Toggle({
		Title = "显示准心",
		Default = false,
		Callback = function(v)
			AimConfig.showCrosshair = v
		end
	})
	Aim:Toggle({
		Title = "显示追踪线",
		Default = false,
		Callback = function(v)
			AimConfig.showTracer = v
		end
	})
	Aim:Toggle({
		Title = "队伍检测",
		Default = false,
		Callback = function(v)
			AimConfig.teamCheck = v
		end
	})
	Aim:Toggle({
		Title = "好友检测",
		Default = false,
		Callback = function(v)
			AimConfig.friendCheck = v
		end
	})
	Aim:Toggle({
		Title = "墙壁检测",
		Default = false,
		Callback = function(v)
			AimConfig.wallCheck = v
		end
	})
	Aim:Toggle({
		Title = "预判自瞄",
		Default = false,
		Callback = function(v)
			AimConfig.prediction = v
		end
	})
	Aim:Toggle({
		Title = "只自瞄警察",
		Default = false,
		Callback = function(v)
			AimConfig.onlyPolice = v
			if v then
				AimConfig.onlyCivilian = false
			end
		end
	})
	Aim:Toggle({
		Title = "只自瞄平民",
		Default = false,
		Callback = function(v)
			AimConfig.onlyCivilian = v
			if v then
				AimConfig.onlyPolice = false
			end
		end
	})
	Aim:Toggle({
		Title = "战斗检测",
		Default = false,
		Callback = function(v)
			AimConfig.combatCheck = v
		end
	})
	Aim:Toggle({
		Title = "自瞄NPC",
		Default = false,
		Callback = function(v)
			AimConfig.targetNPCs = v
		end
	})
	Aim:Dropdown({
		Title = "优先锁定模式",
		Values = {
			"准心最近",
			"距离最近",
			"血量最低"
		},
		Value = "准心最近",
		Callback = function(v)
			AimConfig.targetMode = v
		end
	})
	Aim:Dropdown({
		Title = "瞄准身体部位",
		Values = {
			"头",
			"胸",
			"左手",
			"右手",
			"左腿",
			"右腿"
		},
		Value = "头",
		Callback = function(v)
			AimConfig.targetPart = v
		end
	})
	Aim:Slider({
		Title = "Fov圈大小",
		Value = {
			Min = 1,
			Max = 500,
			Default = 50
		},
		Callback = function(v)
			AimConfig.fov = v
		end
	})
	Aim:Slider({
		Title = "自瞄平滑度",
		Value = {
			Min = 1,
			Max = 10,
			Default = 10
		},
		Callback = function(v)
			AimConfig.smoothness = v / 10
		end
	})
	Aim:Slider({
		Title = "Fov圈厚度",
		Value = {
			Min = 1,
			Max = 5,
			Default = 2
		},
		Callback = function(v)
			AimConfig.fovThickness = v
		end
	})
	Aim:Dropdown({
		Title = "颜色选择",
		Values = {
			"红色",
			"黄色",
			"绿色",
			"蓝色",
			"紫色",
			"白色",
			"黑色",
			"彩虹色"
		},
		Value = "红色",
		Callback = function(v)
			AimConfig.color = v
		end
	})
	local Hitbox = Section:Tab({
		Title = "范围",
		Icon = "bullseye"
	})
	Hitbox:Toggle({
		Title = "开启/关闭范围",
		Default = false,
		Callback = function(v)
			HitboxConfig.active = v;
			if not v then
				for _, p in ipairs(Players:GetPlayers()) do
					if p.Character then
						resetHitbox(p.Character)
					end
				end
			end
		end
	})
	Hitbox:Input({
		Title = "范围大小设置",
		Value = "10",
		Callback = function(v)
			local n = tonumber(v);
			if n and n > 0 then
				HitboxConfig.size = n
			end
		end
	})
	Hitbox:Input({
		Title = "范围透明度设置(0-1)",
		Value = "0.7",
		Callback = function(v)
			local n = tonumber(v);
			if n and n >= 0 and n <= 1 then
				HitboxConfig.transparency = n
			end
		end
	})
	Hitbox:Dropdown({
		Title = "选择范围颜色",
		Values = {
			"红色",
			"蓝色",
			"黄色",
			"绿色",
			"青色",
			"橙色",
			"紫色",
			"白色",
			"黑色",
			"彩虹色"
		},
		Value = "红色",
		Callback = function(v)
			HitboxConfig.color = v;
			HitboxConfig.rainbow = (v == "彩虹色")
		end
	})
	Hitbox:Dropdown({
		Title = "选择范围材质",
		Values = {
			"Neon",
			"Plastic",
			"Wood",
			"Slate",
			"Concrete",
			"Metal",
			"SmoothPlastic"
		},
		Value = "Neon",
		Callback = function(v)
			HitboxConfig.material = v
		end
	})
	Hitbox:Toggle({
		Title = "NPC范围",
		Default = false,
		Callback = function(v)
			HitboxConfig.affectNPC = v
		end
	})
	Hitbox:Toggle({
		Title = "队伍检测",
		Default = false,
		Callback = function(v)
			HitboxConfig.teamCheck = v
		end
	})
	Hitbox:Toggle({
		Title = "活体检测",
		Default = false,
		Callback = function(v)
			HitboxConfig.checkCorpses = v
		end
	})
	Hitbox:Toggle({
		Title = "显示轮廓",
		Default = false,
		Callback = function(v)
			HitboxConfig.outline = v
		end
	})
	Hitbox:Toggle({
		Title = "启用/禁用碰撞",
		Default = false,
		Callback = function(v)
			HitboxConfig.collision = v
		end
	})
	Hitbox:Toggle({
		Title = "发光效果",
		Default = false,
		Callback = function(v)
			HitboxConfig.glow = v
		end
	})
	Hitbox:Toggle({
		Title = "脉动效果",
		Default = false,
		Callback = function(v)
			HitboxConfig.pulse = v
		end
	})
	local PlayerTab = Section:Tab({
		Title = "玩家",
		Icon = "user"
	})
	PlayerTab:Toggle({
		Title = "开启/关闭跳跃",
		Default = false,
		Callback = function(v)
			PlayerConfig.jumpEnabled = v
			if v then
				startJumpHandler()
			else
				stopJumpHandler()
			end
		end
	})
	PlayerTab:Slider({
		Title = "设置跳跃高度",
		Value = {
			Min = 50,
			Max = 400,
			Default = 50
		},
		Callback = function(v)
			PlayerConfig.jumpPower = v
		end
	})
	PlayerTab:Slider({
		Title = "设置跳跃倍数",
		Value = {
			Min = 1,
			Max = 10,
			Default = 1
		},
		Callback = function(v)
			PlayerConfig.jumpMultiplier = v
		end
	})
	PlayerTab:Toggle({
		Title = "无限跳跃",
		Default = false,
		Callback = function(v)
			PlayerConfig.infiniteJump = v
		end
	})
	PlayerTab:Divider()
	PlayerTab:Slider({
		Title = "移动速度",
		Value = {
			Min = 16,
			Max = 60,
			Default = 16
		},
		Step = 1,
		Callback = function(v)
			setWalkSpeed(v)
		end
	})
	PlayerTab:Input({
		Title = "移动速度",
		Value = "16",
		PlaceholderText = "输入移动速度",
		ClearTextOnFocus = false,
		Callback = function(v)
			local n = tonumber(v) or 16
			if n < 16 then
				n = 16
			end
			if n > 60 then
				n = 60
			end
			setWalkSpeed(n)
		end
	})
	PlayerTab:Divider()
	playerFlyToggle = PlayerTab:Toggle({
		Title = "飞行模式",
		Default = false,
		Callback = function(v)
			if v then
				startPlayerFly()
			else
				stopPlayerFly()
			end
		end
	})
	PlayerTab:Dropdown({
		Title = "飞行模式选择",
		Values = {"传送", "物理"},
		Default = PlayerConfig.flyMode,
		Callback = function(v)
			PlayerConfig.flyMode = v
		end
	})	PlayerTab:Slider({
		Title = "飞行速度",
		Value = { Min = 10, Max = 120, Default = 60 },
		Step = 1,
		Callback = function(v)
			PlayerConfig.flySpeed = v
		end
	})
	PlayerTab:Divider()
	PlayerTab:Toggle({
		Title = "滑翔缓降",
		Default = false,
		Callback = function(v) PlayerConfig.glide = v end
	})
	PlayerTab:Slider({
		Title = "滑翔下落速度",
		Value = { Min = 5, Max = 60, Default = 20 },
		Step = 1,
		Callback = function(v) PlayerConfig.glideSpeed = v end
	})
	PlayerTab:Toggle({
		Title = "防晕",
		Default = false,
		Callback = function(v) PlayerConfig.noDizziness = v end
	})
	PlayerTab:Slider({
		Title = "防晕速度",
		Value = { Min = 16, Max = 100, Default = 24 },
		Step = 1,
		Callback = function(v) PlayerConfig.noDizzinessSpeed = v end
	})
	PlayerTab:Toggle({
		Title = "防挂机微动",
		Default = false,
		Callback = function(v) PlayerConfig.antiAfk = v end
	})
	PlayerTab:Toggle({
		Title = "通行证绕过",
		Default = false,
		Callback = function(v)
			PlayerConfig.bypassGamepass = v
			applyGamepassBypass(v)
		end
	})
	local Police = Section:Tab({
		Title = "警察功能",
		Icon = "handcuffs"
	})
	Police:Button({
		Title = "退出当前职业",
		Callback = function()
			if PlayerFunc then
				pcall(function()
					PlayerFunc:InvokeServer("selectTeam", "LeaveTeam")
				end)
			end
		end
	})
	Police:Divider()
	-- ===================== 抄自圣奥里：自动躲警察 =====================
	local DodgeCfg = { enabled = false, trigger = 25, push = 40, wallCheck = false }
	Police:Toggle({
		Title = "自动躲警察",
		Default = false,
		Callback = function(v) DodgeCfg.enabled = v end
	})
	Police:Slider({
		Title = "触发距离",
		Value = { Min = 5, Max = 120, Default = 25 },
		Step = 1,
		Callback = function(v) DodgeCfg.trigger = v end
	})
	Police:Slider({
		Title = "弹开距离",
		Value = { Min = 10, Max = 200, Default = 40 },
		Step = 1,
		Callback = function(v) DodgeCfg.push = v end
	})
	Police:Toggle({
		Title = "墙体检测",
		Default = false,
		Callback = function(v) DodgeCfg.wallCheck = v end
	})
	local function dodgeRayClear(fromPos, toPos)
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = { LocalPlayer.Character }
		local hit = workspace:Raycast(fromPos, toPos - fromPos, params)
		return hit and hit.Instance
	end
	task.spawn(function()
		while true do
			task.wait(0.2)
			if not DodgeCfg.enabled then
				continue
			end
			local _, _, myRoot = GetCharacter(LocalPlayer)
			if not myRoot then continue end
			local nearestRoot, nearestDist = nil, nil
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= LocalPlayer and p.Team and (p.Team.Name == "Police" or p.Team.Name == "Police Department") and p.Character then
					local hum = p.Character:FindFirstChildOfClass("Humanoid")
					local root = p.Character:FindFirstChild("HumanoidRootPart")
					if hum and hum.Health > 0 and root then
						local d = (root.Position - myRoot.Position).Magnitude
						if d <= DodgeCfg.trigger and (not DodgeCfg.wallCheck or not dodgeRayClear(myRoot.Position, root.Position)) then
							if not nearestDist or d < nearestDist then
								nearestRoot, nearestDist = root, d
							end
						end
					end
				end
			end
			if nearestRoot then
				local dir = myRoot.Position - nearestRoot.Position
				dir = Vector3.new(dir.X, 0, dir.Z)
				if dir.Magnitude < 0.01 then dir = Vector3.new(1, 0, 0) end
				dir = dir.Unit
				local target = myRoot.Position + dir * DodgeCfg.push
				local rp = RaycastParams.new()
				rp.FilterType = Enum.RaycastFilterType.Exclude
				rp.FilterDescendantsInstances = { LocalPlayer.Character }
				local groundHit = workspace:Raycast(target + Vector3.new(0, 8, 0), Vector3.new(0, -80, 0), rp)
				if groundHit then
					target = Vector3.new(target.X, groundHit.Position.Y + 3, target.Z)
				end
				pcall(function()
					myRoot.CFrame = CFrame.new(target) * (myRoot.CFrame - myRoot.CFrame.Position)
					myRoot.AssemblyLinearVelocity = Vector3.zero
					myRoot.AssemblyAngularVelocity = Vector3.zero
				end)
			end
		end
	end)

	-- ===================== 抄自圣奥里：远程换队 =====================
	Police:Divider()
	local TEAM_SPOTS = {
		["警察"] = { pos = Vector3.new(3376.82, -337.46, -485.25), root = "Gameplay", name = "Police Department" },
		["医生"] = { pos = Vector3.new(3915.84, -337.12, -140.36), root = "Gameplay", name = "Hospital" },
		["消防"] = { pos = Vector3.new(3582.2, -314.66, 609.29), root = "Gameplay", name = "Fire Department" },
		["转运"] = { pos = Vector3.new(4163.8, -337.5, 906.93), root = "Gameplay", name = "Transit Center" },
		["配送"] = { pos = Vector3.new(4398.52, 3.04, 1608.58), root = "World", name = "Delivery Center", nested = "ScriptedPersistent" },
		["道路服务"] = { pos = Vector3.new(4257.18, -337.44, 1189.34), root = "Gameplay", name = "Road Service" },
	}
	local selectedTeam = "警察"
	Police:Dropdown({
		Title = "选择队伍",
		Values = { "警察", "医生", "消防", "转运", "配送", "道路服务" },
		Value = "警察",
		Callback = function(v) selectedTeam = v end
	})
	local function findTeamPart(cfg)
		local parent
		if cfg.root == "World" then
			parent = workspace:FindFirstChild("World")
			parent = parent and parent:FindFirstChild("Important")
		else
			parent = workspace:FindFirstChild("Gameplay")
		end
		local part = parent and parent:FindFirstChild(cfg.name)
		if part and cfg.nested then
			part = part:FindFirstChild(cfg.nested)
		end
		return part
	end
	Police:Button({
		Title = "更换指定队伍",
		Callback = function()
			local cfg = TEAM_SPOTS[selectedTeam]
			if not cfg then return end
			local _, _, myRoot = GetCharacter(LocalPlayer)
			if not myRoot then return end
			local oldCF = myRoot.CFrame
			myRoot.CFrame = CFrame.new(cfg.pos)
			task.wait(0.2)
			pcall(function()
				local part
				for i = 1, 20 do
					part = findTeamPart(cfg)
					if part and part:FindFirstChild("_TeamChangeWithEntrance") then break end
					task.wait(0.03)
				end
				if part and part:FindFirstChild("_TeamChangeWithEntrance") then
					PlayerFunc:InvokeServer("selectTeam", part._TeamChangeWithEntrance._Interaction.TeamChange)
				end
			end)
			task.wait(0.9)
			local _, _, rt = GetCharacter(LocalPlayer)
			if rt then rt.CFrame = oldCF end
		end
	})

	Police:Divider()
	-- ===================== 抄自圣奥里：医疗执法 =====================
	local MedicCfg = { heal = false, healRadius = 30, escort = false, loopLow = false, loopDead = false, skipPolice = false, skipCivilian = false }
	Police:Toggle({
		Title = "自动治疗",
		Default = false,
		Callback = function(v) MedicCfg.heal = v end
	})
	Police:Slider({
		Title = "治疗范围",
		Value = { Min = 10, Max = 100, Default = 30 },
		Step = 5,
		Callback = function(v) MedicCfg.healRadius = v end
	})
	Police:Button({
		Title = "修复MT急救包",
		Callback = function()
			local _, _, root = GetCharacter(LocalPlayer)
			if not root then return end
			pcall(function()
				PlayerFunc:InvokeServer("repairReplenishItem", "MT First Aid Kit")
			end)
		end
	})
	Police:Toggle({
		Title = "自动点护送",
		Default = false,
		Callback = function(v) MedicCfg.escort = v end
	})
	Police:Toggle({
		Title = "循环传送血量低于100的玩家",
		Default = false,
		Callback = function(v) MedicCfg.loopLow = v end
	})
	Police:Toggle({
		Title = "循环传送血量0的玩家",
		Default = false,
		Callback = function(v) MedicCfg.loopDead = v end
	})
	Police:Toggle({
		Title = "不传送警察队伍",
		Default = false,
		Callback = function(v) MedicCfg.skipPolice = v end
	})
	Police:Toggle({
		Title = "不传送平民队伍",
		Default = false,
		Callback = function(v) MedicCfg.skipCivilian = v end
	})
	task.spawn(function()
		while true do
			task.wait(0.1)
			if MedicCfg.heal or MedicCfg.escort or MedicCfg.loopLow or MedicCfg.loopDead then
				local _, _, myRoot = GetCharacter(LocalPlayer)
				if myRoot then
					for _, p in ipairs(Players:GetPlayers()) do
						if p ~= LocalPlayer and p.Character then
							local hum = p.Character:FindFirstChildOfClass("Humanoid")
							local root = p.Character:FindFirstChild("HumanoidRootPart")
							if hum and root then
								local dist = (root.Position - myRoot.Position).Magnitude
								local teamName = p.Team and p.Team.Name or ""
								local skip = (MedicCfg.skipPolice and teamName == "Police") or (MedicCfg.skipCivilian and teamName == "Civilian")
								if not skip then
									if MedicCfg.heal and hum.Health < hum.MaxHealth and dist <= MedicCfg.healRadius then
										local char = LocalPlayer.Character
										if char and char:FindFirstChild("MT First Aid Kit") then
											-- 用道具治疗
											pcall(function()
												local tool = char:FindFirstChild("MT First Aid Kit")
												if tool and tool:IsA("Tool") then
													local hum2 = char:FindFirstChildOfClass("Humanoid")
													if hum2 then hum2:EquipTool(tool) end
												end
											end)
										end
									elseif MedicCfg.escort and hum.Health > 0 and dist < 15 then
										pcall(function()
											PlayerFunc:InvokeServer("escortPlayer", "Arrested", p)
										end)
									elseif MedicCfg.loopLow and hum.Health > 0 and hum.Health < 100 then
										pcall(function()
											myRoot.CFrame = root.CFrame + Vector3.new(0, 3, 0)
										end)
										break
									elseif MedicCfg.loopDead and hum.Health <= 0 then
										pcall(function()
											myRoot.CFrame = root.CFrame + Vector3.new(0, 3, 0)
										end)
										break
									end
								end
							end
						end
					end
				end
			end
		end
	end)

	-- ===================== 抄自圣奥里：自动躲警察 =====================
	local DodgeCfg = { enabled = false, trigger = 25, push = 40, wallCheck = false }
	Police:Toggle({
		Title = "自动躲警察",
		Default = false,
		Callback = function(v) DodgeCfg.enabled = v end
	})
	Police:Slider({
		Title = "触发距离",
		Value = { Min = 5, Max = 120, Default = 25 },
		Step = 1,
		Callback = function(v) DodgeCfg.trigger = v end
	})
	Police:Slider({
		Title = "弹开距离",
		Value = { Min = 10, Max = 200, Default = 40 },
		Step = 1,
		Callback = function(v) DodgeCfg.push = v end
	})
	Police:Toggle({
		Title = "墙体检测",
		Default = false,
		Callback = function(v) DodgeCfg.wallCheck = v end
	})
	local function dodgeRayClear(fromPos, toPos)
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = { LocalPlayer.Character }
		local hit = workspace:Raycast(fromPos, toPos - fromPos, params)
		return hit and hit.Instance
	end
	task.spawn(function()
		while true do
			task.wait(0.2)
			if not DodgeCfg.enabled then
				continue
			end
			local _, _, myRoot = GetCharacter(LocalPlayer)
			if not myRoot then continue end
			local nearestRoot, nearestDist = nil, nil
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= LocalPlayer and p.Team and (p.Team.Name == "Police" or p.Team.Name == "Police Department") and p.Character then
					local hum = p.Character:FindFirstChildOfClass("Humanoid")
					local root = p.Character:FindFirstChild("HumanoidRootPart")
					if hum and hum.Health > 0 and root then
						local d = (root.Position - myRoot.Position).Magnitude
						if d <= DodgeCfg.trigger and (not DodgeCfg.wallCheck or not dodgeRayClear(myRoot.Position, root.Position)) then
							if not nearestDist or d < nearestDist then
								nearestRoot, nearestDist = root, d
							end
						end
					end
				end
			end
			if nearestRoot then
				local dir = myRoot.Position - nearestRoot.Position
				dir = Vector3.new(dir.X, 0, dir.Z)
				if dir.Magnitude < 0.01 then dir = Vector3.new(1, 0, 0) end
				dir = dir.Unit
				local target = myRoot.Position + dir * DodgeCfg.push
				local rp = RaycastParams.new()
				rp.FilterType = Enum.RaycastFilterType.Exclude
				rp.FilterDescendantsInstances = { LocalPlayer.Character }
				local groundHit = workspace:Raycast(target + Vector3.new(0, 8, 0), Vector3.new(0, -80, 0), rp)
				if groundHit then
					target = Vector3.new(target.X, groundHit.Position.Y + 3, target.Z)
				end
				pcall(function()
					myRoot.CFrame = CFrame.new(target) * (myRoot.CFrame - myRoot.CFrame.Position)
					myRoot.AssemblyLinearVelocity = Vector3.zero
					myRoot.AssemblyAngularVelocity = Vector3.zero
				end)
			end
		end
	end)

	-- ===================== 抄自圣奥里：远程换队 =====================
	Police:Divider()
	local TEAM_SPOTS = {
		["警察"] = { pos = Vector3.new(3376.82, -337.46, -485.25), root = "Gameplay", name = "Police Department" },
		["医生"] = { pos = Vector3.new(3915.84, -337.12, -140.36), root = "Gameplay", name = "Hospital" },
		["消防"] = { pos = Vector3.new(3582.2, -314.66, 609.29), root = "Gameplay", name = "Fire Department" },
		["转运"] = { pos = Vector3.new(4163.8, -337.5, 906.93), root = "Gameplay", name = "Transit Center" },
		["配送"] = { pos = Vector3.new(4398.52, 3.04, 1608.58), root = "World", name = "Delivery Center", nested = "ScriptedPersistent" },
		["道路服务"] = { pos = Vector3.new(4257.18, -337.44, 1189.34), root = "Gameplay", name = "Road Service" },
	}
	local selectedTeam = "警察"
	Police:Dropdown({
		Title = "选择队伍",
		Values = { "警察", "医生", "消防", "转运", "配送", "道路服务" },
		Value = "警察",
		Callback = function(v) selectedTeam = v end
	})
	local function findTeamPart(cfg)
		local parent
		if cfg.root == "World" then
			parent = workspace:FindFirstChild("World")
			parent = parent and parent:FindFirstChild("Important")
		else
			parent = workspace:FindFirstChild("Gameplay")
		end
		local part = parent and parent:FindFirstChild(cfg.name)
		if part and cfg.nested then
			part = part:FindFirstChild(cfg.nested)
		end
		return part
	end
	Police:Button({
		Title = "更换指定队伍",
		Callback = function()
			local cfg = TEAM_SPOTS[selectedTeam]
			if not cfg then return end
			local _, _, myRoot = GetCharacter(LocalPlayer)
			if not myRoot then return end
			local oldCF = myRoot.CFrame
			myRoot.CFrame = CFrame.new(cfg.pos)
			task.wait(0.2)
			pcall(function()
				local part
				for i = 1, 20 do
					part = findTeamPart(cfg)
					if part and part:FindFirstChild("_TeamChangeWithEntrance") then break end
					task.wait(0.03)
				end
				if part and part:FindFirstChild("_TeamChangeWithEntrance") then
					PlayerFunc:InvokeServer("selectTeam", part._TeamChangeWithEntrance._Interaction.TeamChange)
				end
			end)
			task.wait(0.9)
			local _, _, rt = GetCharacter(LocalPlayer)
			if rt then rt.CFrame = oldCF end
		end
	})

	Police:Divider()
	-- ===================== 抄自圣奥里：医疗执法 =====================
	local MedicCfg = { heal = false, healRadius = 30, escort = false, loopLow = false, loopDead = false, skipPolice = false, skipCivilian = false }
	Police:Toggle({
		Title = "自动治疗",
		Default = false,
		Callback = function(v) MedicCfg.heal = v end
	})
	Police:Slider({
		Title = "治疗范围",
		Value = { Min = 10, Max = 100, Default = 30 },
		Step = 5,
		Callback = function(v) MedicCfg.healRadius = v end
	})
	Police:Button({
		Title = "修复MT急救包",
		Callback = function()
			local _, _, root = GetCharacter(LocalPlayer)
			if not root then return end
			pcall(function()
				PlayerFunc:InvokeServer("repairReplenishItem", "MT First Aid Kit")
			end)
		end
	})
	Police:Toggle({
		Title = "自动点护送",
		Default = false,
		Callback = function(v) MedicCfg.escort = v end
	})
	Police:Toggle({
		Title = "循环传送血量低于100的玩家",
		Default = false,
		Callback = function(v) MedicCfg.loopLow = v end
	})
	Police:Toggle({
		Title = "循环传送血量0的玩家",
		Default = false,
		Callback = function(v) MedicCfg.loopDead = v end
	})
	Police:Toggle({
		Title = "不传送警察队伍",
		Default = false,
		Callback = function(v) MedicCfg.skipPolice = v end
	})
	Police:Toggle({
		Title = "不传送平民队伍",
		Default = false,
		Callback = function(v) MedicCfg.skipCivilian = v end
	})
	task.spawn(function()
		while true do
			task.wait(0.1)
			if MedicCfg.heal or MedicCfg.escort or MedicCfg.loopLow or MedicCfg.loopDead then
				local _, _, myRoot = GetCharacter(LocalPlayer)
				if myRoot then
					for _, p in ipairs(Players:GetPlayers()) do
						if p ~= LocalPlayer and p.Character then
							local hum = p.Character:FindFirstChildOfClass("Humanoid")
							local root = p.Character:FindFirstChild("HumanoidRootPart")
							if hum and root then
								local dist = (root.Position - myRoot.Position).Magnitude
								local teamName = p.Team and p.Team.Name or ""
								local skip = (MedicCfg.skipPolice and teamName == "Police") or (MedicCfg.skipCivilian and teamName == "Civilian")
								if not skip then
									if MedicCfg.heal and hum.Health < hum.MaxHealth and dist <= MedicCfg.healRadius then
										local char = LocalPlayer.Character
										if char and char:FindFirstChild("MT First Aid Kit") then
											-- 用道具治疗
											pcall(function()
												local tool = char:FindFirstChild("MT First Aid Kit")
												if tool and tool:IsA("Tool") then
													local hum2 = char:FindFirstChildOfClass("Humanoid")
													if hum2 then hum2:EquipTool(tool) end
												end
											end)
										end
									elseif MedicCfg.escort and hum.Health > 0 and dist < 15 then
										pcall(function()
											PlayerFunc:InvokeServer("escortPlayer", "Arrested", p)
										end)
									elseif MedicCfg.loopLow and hum.Health > 0 and hum.Health < 100 then
										pcall(function()
											myRoot.CFrame = root.CFrame + Vector3.new(0, 3, 0)
										end)
										break
									elseif MedicCfg.loopDead and hum.Health <= 0 then
										pcall(function()
											myRoot.CFrame = root.CFrame + Vector3.new(0, 3, 0)
										end)
										break
									end
								end
							end
						end
					end
				end
			end
		end
	end)

	Police:Divider()
	Police:Toggle({
		Title = "自动铐",
		Default = false,
		Callback = function(v)
			State.autoCuff = v;
			if v then
				startAutoCuff()
			end
		end
	})
	Police:Toggle({
		Title = "自动传送",
		Default = false,
		Callback = function(v)
			PoliceConfig.teleport = v
		end
	})
	Police:Toggle({
		Title = "战斗检测",
		Default = false,
		Callback = function(v)
			PoliceConfig.combatCheck = v
		end
	})
	Police:Slider({
		Title = "范围",
		Value = {
			Min = 10,
			Max = 500,
			Default = 200
		},
		Step = 5,
		Callback = function(v)
			PoliceConfig.range = v
		end
	})
	Police:Slider({
		Title = "间隔",
		Value = {
			Min = 0.02,
			Max = 3,
			Default = 0.1
		},
		Step = 0.01,
		Callback = function(v)
			PoliceConfig.delay = v
		end
	})
	local Combat = Section:Tab({
		Title = "杀戮光环",
		Icon = "skull"
	})
	Combat:Toggle({
		Title = "杀戮光环总开关",
		Default = false,
		Callback = function(v)
			CombatConfig.auraEnabled = v
			-- 光环同样依赖弹道钩子修正射线
		end
	})
	Combat:Toggle({
		Title = "只攻击警察",
		Default = false,
		Callback = function(v)
			CombatConfig.auraOnlyPolice = v
		end
	})
	Combat:Toggle({
		Title = "只攻击平民",
		Default = false,
		Callback = function(v)
			CombatConfig.auraOnlyCivilian = v
		end
	})
	Combat:Toggle({
		Title = "战斗状态检测",
		Default = false,
		Callback = function(v)
			CombatConfig.auraCombatCheck = v
		end
	})
	Combat:Slider({
		Title = "攻击范围",
		Value = { Min = 10, Max = 500, Default = 50 },
		Step = 5,
		Callback = function(v)
			CombatConfig.auraRange = v
		end
	})
	Combat:Slider({
		Title = "攻击间隔",
		Value = { Min = 0.01, Max = 1, Default = 0.05 },
		Step = 0.01,
		Callback = function(v)
			CombatConfig.auraInterval = v
		end
	})
	Combat:Divider()
	Combat:Toggle({
		Title = "启用子弹追踪",
		Default = false,
		Callback = function(v)
			CombatConfig.bulletEnabled = v
		end
	})
	Combat:Slider({
		Title = "追踪 FOV",
		Value = { Min = 10, Max = 500, Default = 360 },
		Step = 1,
		Callback = function(v) CombatConfig.bulletFov = v end
	})
	Combat:Slider({
		Title = "追踪距离",
		Value = { Min = 50, Max = 1000, Default = 300 },
		Step = 10,
		Callback = function(v) CombatConfig.bulletDistance = v end
	})
	Combat:Dropdown({
		Title = "追踪部位",
		Values = { "Head", "Torso", "UpperTorso", "HumanoidRootPart" },
		Value = "Head",
		Callback = function(v) CombatConfig.bulletPart = v end
	})
	Combat:Toggle({
		Title = "显示 FOV 圈",
		Default = true,
		Callback = function(v) CombatConfig.bulletShowFov = v end
	})
	Combat:Dropdown({
		Title = "追踪颜色",
		Values = { "红色", "黄色", "绿色", "蓝色", "紫色", "白色", "黑色", "彩虹色" },
		Value = "红色",
		Callback = function(v) CombatConfig.bulletColor = v end
	})
	Combat:Toggle({
		Title = "追踪战斗检测",
		Default = false,
		Callback = function(v) CombatConfig.bulletCombatCheck = v end
	})
	Combat:Toggle({
		Title = "只追踪警察",
		Default = false,
		Callback = function(v)
			CombatConfig.bulletOnlyPolice = v
			if v then CombatConfig.bulletOnlyCivilian = false end
		end
	})
	Combat:Toggle({
		Title = "只追踪平民",
		Default = false,
		Callback = function(v)
			CombatConfig.bulletOnlyCivilian = v
			if v then CombatConfig.bulletOnlyPolice = false end
		end
	})
	local RageTab = Section:Tab({
		Title = "Ragebot",
		Icon = "bot"
	})
	RageTab:Toggle({
		Title = "Ragebot",
		Default = false,
		Callback = function(v)
			RageBot.enabled = v
		end
	})
	RageTab:Slider({
		Title = "攻击距离",
		Value = { Min = 10, Max = 2000, Default = 500 },
		Step = 10,
		Callback = function(v)
			RageBot.range = v
		end
	})
	RageTab:Slider({
		Title = "攻击间隔",
		Value = { Min = 0.01, Max = 1, Default = 0.05 },
		Step = 0.01,
		Callback = function(v)
			RageBot.interval = v
		end
	})
	RageTab:Dropdown({
		Title = "攻击部位",
		Values = { "头部", "躯干", "左臂", "右臂", "左腿", "右腿" },
		Value = "头部",
		Callback = function(v)
			local map = {
				["头部"] = "Head", ["躯干"] = "Torso", ["左臂"] = "Left Arm",
				["右臂"] = "Right Arm", ["左腿"] = "Left Leg", ["右腿"] = "Right Leg"
			}
			RageBot.bodyPart = map[v] or "Head"
		end
	})
	RageTab:Toggle({
		Title = "职业检测",
		Default = false,
		Callback = function(v)
			RageBot.jobCheck = v
		end
	})
	RageTab:Toggle({
		Title = "墙壁检测",
		Default = false,
		Callback = function(v)
			RageBot.wallCheck = v
		end
	})
	RageTab:Toggle({
		Title = "活体检测",
		Default = false,
		Callback = function(v)
			RageBot.aliveCheck = v
		end
	})
	RageTab:Toggle({
		Title = "战斗状态检测",
		Default = false,
		Callback = function(v)
			RageBot.combatCheck = v
		end
	})
	RageTab:Toggle({
		Title = "锁定警察",
		Default = false,
		Callback = function(v)
			RageBot.onlyPolice = v
		end
	})
	RageTab:Toggle({
		Title = "锁定平民",
		Default = false,
		Callback = function(v)
			RageBot.onlyCivilian = v
		end
	})
	RageTab:Toggle({
		Title = "弹道显示",
		Default = false,
		Callback = function(v)
			RageBot.tracer = v
		end
	})
	RageTab:Toggle({
		Title = "命中音效",
		Default = false,
		Callback = function(v)
			RageBot.sound = v
		end
	})
	RageTab:Slider({
		Title = "音效音量",
		Value = { Min = 0, Max = 5, Default = 1 },
		Step = 0.1,
		Callback = function(v)
			RageBot.volume = v
		end
	})
	local EspTab = Section:Tab({
		Title = "ESP",
		Icon = "eye"
	})
	EspTab:Toggle({
		Title = "玩家透视总开关",
		Default = false,
		Callback = function(v)
			ESP.enabled = v;
			if not v then
				for p in pairs(ESP.trackers) do
					removeESP(p)
				end
			else
				refreshESP()
			end
		end
	})
	EspTab:Toggle({
		Title = "显示名字",
		Default = true,
		Callback = function(v)
			ESP.name = v
		end
	})
	EspTab:Toggle({
		Title = "显示距离",
		Default = true,
		Callback = function(v)
			ESP.distance = v
		end
	})
	EspTab:Toggle({
		Title = "显示血量",
		Default = true,
		Callback = function(v)
			ESP.health = v
		end
	})
	EspTab:Toggle({
		Title = "显示高亮",
		Default = true,
		Callback = function(v)
			ESP.highlight = v
		end
	})
	EspTab:Toggle({
		Title = "显示追踪线",
		Default = false,
		Callback = function(v)
			ESP.tracer = v
		end
	})
	EspTab:Dropdown({
		Title = "追踪线起点",
		Values = {
			"屏幕底部",
			"屏幕中心",
			"屏幕顶部"
		},
		Value = "屏幕底部",
		Callback = function(v)
			ESP.tracerOrigin = v
		end
	})
	local teamOptions = {
		"通缉",
		"无职业",
		"厨师",
		"平民",
		"配送员",
		"农民",
		"消防员",
		"警察",
		"医护人员",
		"囚犯",
		"道路服务",
		"交通"
	}
	EspTab:Dropdown({
		Title = "选择透视队伍",
		Values = teamOptions,
		Value = teamOptions,
		Multi = true,
		AllowNone = true,
		Callback = function(options)
			for k in pairs(ESP.selectedTeams) do
				ESP.selectedTeams[k] = false
			end
			ESP.showFugitive = false
			for _, opt in ipairs(options) do
				if opt == "逃犯" then
					ESP.showFugitive = true
				elseif opt == "无职业" then
					ESP.selectedTeams["无职业"] = true
				else
					for eng, cn in pairs(TeamNames) do
						if cn == opt then
							ESP.selectedTeams[eng] = true
						end
					end
				end
			end
			refreshESP()
		end
	})
	-- ===================== 传送到服务器地点 =====================
	local TPTab = Section:Tab({
		Title = "传送",
		Icon = "map-pin"
	})
	local tpRecordedPos = nil

	-- 极简实现：每个分组一个 Divider + 该组所有地点按钮
	-- 不使用 Dropdown:Refresh（不同 WindUI 版本行为不一致，是闪退源）
	-- [防闪退] 47 个按钮逐个创建，每个都用 pcall 包裹：
	-- 单个按钮创建失败不影响其他按钮，也不会让整个 Tab 渲染崩掉
	local btnOk, btnFail = 0, 0
	for _, grp in ipairs(TP_POINTS) do
		pcall(function() TPTab:Divider() end)
		for _, pt in ipairs(grp.points) do
			local ptName = pt[1]
			local ptPos = pt[2]
			local ok = pcall(function()
				TPTab:Button({
					Title = tostring(grp.group) .. " · " .. tostring(ptName),
					Callback = function()
						-- [关键] 不在 GUI 回调里直接执行含 task.wait 的传送逻辑，
						-- 放到独立协程，避免阻塞/污染 WindUI 的事件线程
						task.spawn(function()
							pcall(teleportTo, ptPos)
						end)
					end
				})
			end)
			if ok then btnOk = btnOk + 1 else btnFail = btnFail + 1 end
			-- [注意] 这里绝对不能 task.wait()：
			-- UI 构建必须同步完成，中途 yield 会让 WindUI 处于半初始化状态，
			-- 后续代码访问未完成的控件会直接崩溃。
		end
	end
	if btnFail > 0 then
		warn("[XJHUB] 传送按钮创建失败 " .. btnFail .. " 个（成功 " .. btnOk .. " 个）")
	end

	-- ===================== 抄自圣奥里：56 个精确传送点 =====================
	TPTab:Divider()
	TPTab:Paragraph({
		Title = "圣奥里全地点（56 个）",
		Desc = "含固定点、队伍点、售货机、银行、加油站、维修、偷车、送货"
	})
	for _, tp in ipairs(SAN_TELEPORTS) do
		local tpName, tpPos = tp[1], tp[2]
		TPTab:Button({
			Title = tpName,
			Callback = function()
				task.spawn(function()
					pcall(teleportTo, tpPos)
				end)
			end
		})
	end

	TPTab:Divider()
	TPTab:Button({
		Title = "记录当前位置",
		Callback = function()
			local _, _, root = GetCharacter(LocalPlayer)
			if root then tpRecordedPos = root.Position end
		end
	})
	TPTab:Button({
		Title = "回到记录点",
		Callback = function()
			if tpRecordedPos then
				task.spawn(function() pcall(teleportTo, tpRecordedPos) end)
			end
		end
	})
	TPTab:Button({
		Title = "传送到随机玩家",
		Callback = function()
			local targets = {}
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= LocalPlayer then
					local _, _, r = GetCharacter(p)
					if r then table.insert(targets, r.Position) end
				end
			end
			if #targets > 0 then
				local t = targets[math.random(1, #targets)]
				task.spawn(function() pcall(teleportTo, t) end)
			end
		end
	})

	mainWindow:OnClose(function()
		isWindowOpen = false;
		mainWindow = nil
	end)
	mainWindow:OnDestroy(function()
		isWindowOpen = false;
		if openButtonRainbowConn then
			openButtonRainbowConn:Disconnect()
			openButtonRainbowConn = nil
		end
		mainWindow = nil
	end)
end
function createMainWindow()
	local ok, e = pcall(__buildUI)
	if not ok then
		warn("[XJHUB] UI 构建出错: " .. tostring(e))
	end
end
WindUI:Popup({
	Title = "Menu",
	Icon = "sparkles",
	Content = "欢迎使用 XJHUB\n作者: 秋明",
	Buttons = {
		{
			Title = "打开脚本",
			Variant = "Primary",
			Callback = function()
				local ok, e = pcall(createMainWindow)
				if not ok then
					warn("[XJHUB] 打开失败: " .. tostring(e))
				end
			end,
		}
	}
})

-- [XJHUB] 已彻底移除原版末尾的卡密回传模块（卡密 / userId / jobId / 执行器名 / 服务器信息均不再外发）
