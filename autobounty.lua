----- Chun Blox Kid | Discord: Coming Soon -----
while true do
	task.wait()
	if not (game:IsLoaded() and game.Players.LocalPlayer:FindFirstChild("DataLoaded")) then
		continue
	end
	break
end
if _G.RJR_HUB_autobounty_Loaded then
	return
end

_G.RJR_HUB_autobounty_Loaded = true
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local VirtualInputManager = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")
local CommF = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")
local CommE = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommE")

local LocalPlayer = Players.LocalPlayer
local Net = ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Net")

local LangEnglish = true

-- Owner webhook: paste your private Discord webhook URL here.
-- This endpoint is intentionally not exposed in the UI or saved user config.
local OWNER_WEBHOOK_URL = "https://discord.com/api/webhooks/1583183753180876851/m3dxsE1ifNfwsS75l4W1fO14v0q3x_eSu6pKUMwgWjoMSdMbDobarSFPnGZaO5yIovTf"

local LangMap = {
    ["画质正在恢复；flag 原值无法读取，需重进游戏恢复"] = "Restoring visuals; the original flag is unavailable, rejoin to reset it",
    ["脚本已在运行中，请勿重复执行！"] = "Script is already running, do not execute again!",
    ["基础版"] = "Basic",
    ["自动赏金"] = "Auto Bounty",
    ["当前目标"] = "Current Target",
    ["剩余时间"] = "Time Left",
    ["设置"] = "Settings",
    ["自己"] = "Self",
    ["已离开服务器"] = "Left the server",
    ["未加载角色"] = "Character not loaded",
    ["缺少 Humanoid/HRP"] = "Missing Humanoid/HRP",
    ["已死亡"] = "Dead",
    ["安全区且未战斗"] = "Safe zone, not in combat",
    ["PVP 已关闭"] = "PvP disabled",
    ["单人竞技场"] = "1v1 arena",
    ["同队海军"] = "Same team (Marines)",
    ["读不到等级"] = "Level unreadable",
    ["等级差 > 700"] = "Level gap > 700",
    ["本地角色未就绪"] = "Local character not ready",
    ["距离 > 30000"] = "Distance > 30000",
    ["锁定时间到"] = "Lock time reached",
    ["信息面板更新异常"] = "Info panel update error",
    ["未知"] = "Unknown",
    ["自动跳服"] = "Server Hop",
    ["没有找到符合区域条件的服务器，稍后重试"] = "No server matched the region filter, retrying later",
    ["传送前检测到赏金危险状态，已中止传送：继续上升等待"] = "Bounty at risk before teleport, aborted: keep ascending",
    ["没有完全符合人数/赏金条件的服务器，已放宽筛选\\n跳到：%s | %d人 | 赏金 %s"] = "No server matched player/bounty filters, relaxed\\nHop to: %s | %d players | bounty %s",
    ["已匹配服务器\\n区域：%s | 人数：%d | 赏金：%s"] = "Server matched\\nRegion: %s | Players: %d | Bounty: %s",
    ["传送前出现目标，已取消传送"] = "Target appeared before teleport, cancelled",
    ["赏金危险状态：禁止跳服，正在上升等待危险解除"] = "Bounty at risk: hop blocked, ascending until it clears",
    ["当前服务器无目标，正在跳服..."] = "No target in this server, hopping...",
    ["跳服途中进入赏金危险状态，已中止传送：继续上升等待"] = "Bounty became at risk during hop, aborted: keep ascending",
    ["危险已解除，继续跳服"] = "Risk cleared, continuing hop",
    ["目标 %s 不符合条件（%s），立刻换人"] = "Target %s no longer valid (%s), switching",
    ["锁定 %s 已达 %.0f 秒（上限 %d 秒），已加入本服黑名单"] = "Lock time reached for %s after %.0f s (limit %d s); blacklisted in this server",
    ["跳服途中出现目标，已立刻中止跳服并前去攻击"] = "Target appeared during hop, aborted and engaging",
    ["已进入新服务器，重新寻找目标"] = "Entered a new server, searching for a target",
    ["自动见闻色"] = "Auto Ken",
    ["本服停留已达 %d 分钟，赏金危险解除后立刻跳服"] = "Server stay reached %d min, hopping as soon as the bounty risk clears",
    ["当前执行器不支持 writefile"] = "This executor does not support writefile",
    ["当前执行器不支持 readfile"] = "This executor does not support readfile",
    ["保存配置失败"] = "Save Config Failed",
    ["\n（设置不会被保存，请检查执行器权限）"] = "\n(settings will not be saved, check executor permissions)",
    ["有标签页挂载自动保存失败，这些页面的改动可能不会写盘：\\n"] = "Failed to hook auto save on some tabs, changes there may not be written:\\n",
    ["；"] = "; ",
    ["已保存到 "] = "Saved to ",
    ["保存失败："] = "Save failed: ",
    ["没有找到配置文件"] = "Config file not found",
    ["读取失败"] = "Read failed",
    ["配置格式错误"] = "Invalid config format",
    ["检测到旧版配置，技能蓄力已统一迁移为 "] = "Old config detected, skill charge unified to ",
    [" 秒"] = " s",
    ["配置已加载并应用"] = "Config loaded and applied",
    ["配置文件已删除"] = "Config file deleted",
    ["没有可删除的配置"] = "No config to delete",
    ["脚本已加载"] = "Script loaded",
    ["WindUI 加载失败：把 windui.lua 放到执行器根目录，或检查网络"] = "WindUI failed to load: put windui.lua in the executor root, or check your network",
    ["自动保存"] = "Auto Save",
    ["界面控件缺失："] = "Missing UI widgets: ",
    ["DC 服务器"] = "DC Server",
    ["点击复制 DC 链接"] = "Click to Copy DC Link",
    ["复制成功"] = "Copied",
    ["已复制 DC 链接"] = "DC link copied",
    ["技能配置"] = "Skill Config",
    ["战斗设置"] = "Combat Settings",
    ["服务器"] = "Server",
    ["控件回调异常："] = "Widget callback error: ",
    ["大于3m"] = "> 3M",
    ["当前赏金"] = "Bounty",
    ["运行时间"] = "Runtime",
    ["随机"] = "Random",
    ["主循环异常（已自动恢复）"] = "Main loop error (auto recovered)",
    ["[ PVP 开启 ]"] = "[ PVP ON ]",
    ["[ PVP 关闭 ]"] = "[ PVP OFF ]",
    ["技能"] = "Skills",
    ["V4 后释放"] = "V4 Only",
    ["开启后，本栏所选技能仅在 V4 变身期间释放"] = "Chỉ sử dụng các kỹ năng đã chọn trong mục này khi đang biến hình V4.",
    [" 蓄力"] = " Charge",
    ["近战"] = "Melee",
    ["剑"] = "Sword",
    ["果实"] = "Blox Fruit",
    ["枪械"] = "Gun",
    ["快速攻击"] = "Fast Attack",
    ["果实m1攻击"] = "Fruit M1",
    ["龙炮攻击"] = "Dragonstorm",
    ["虚空果实m1"] = "Void Fruit M1",
    ["战斗辅助"] = "Combat Assist",
    ["自动开启 PVP"] = "Auto Enable PvP",
    ["自动武装色"] = "Auto Buso",
    ["自动 V3"] = "Auto V3",
    ["自动使用种族 V3 技能"] = "Tự động kích hoạt kỹ năng Race V3.",
    ["自动瞬步"] = "Auto Soru",
    ["自动逃跑"] = "Auto Flee",
    ["逃跑血量阈值(%)"] = "Flee HP Threshold (%)",
    ["启用 ESP"] = "Enable ESP",
    ["显示名称"] = "Show Name",
    ["显示等级"] = "Show Level",
    ["显示血量"] = "Show Health",
    ["显示距离"] = "Show Distance",
    ["显示 PVP 状态"] = "Show PvP State",
    ["字体大小"] = "Font Size",
    ["服务器区域"] = "Server Region",
    ["跳服人数范围"] = "Hop Player Range",
    ["只跳到该人数区间的服务器"] = "Chỉ tham gia máy chủ có số người trong khoảng này.",
    ["跳服赏金范围"] = "Hop Bounty Range",
    ["只跳到该赏金以上的服务器"] = "Chỉ tham gia máy chủ có tổng bounty đạt ít nhất mức này.",
    ["大于5m"] = "> 5M",
    ["大于10m"] = "> 10M",
    ["大于15m"] = "> 15M",
    ["大于25m"] = "> 25M",
    ["大于35m"] = "> 35M",
    ["大于50m"] = "> 50M",
    ["手动跳服"] = "Manual Hop",
    ["当前服务器 ID"] = "Current Server ID",
    ["单服最长停留(秒)"] = "Max Stay Per Server (s)",
    ["锁定玩家时间"] = "Target Lock Time",
    ["手持武器类型"] = "Weapon Type",
    ["选择阵营"] = "Select Team",
    ["执行器不支持 writefile"] = "Executor does not support writefile",
    ["序列化失败："] = "Serialization failed: ",
    [" / 回退也失败："] = " / fallback also failed: ",
    ["水上行走 / 防落水"] = "Water Walk",
    ["加厚水面，并保护追人及瞬步落点"] = "Làm dày mặt nước, đồng thời bảo vệ vị trí tiếp đất khi truy đuổi và dùng Soru.",
    ["性能优化"] = "FPS Boost",
    ["简化地图与特效，分帧处理"] = "Đơn giản hóa bản đồ và hiệu ứng, xử lý theo từng khung hình để cải thiện hiệu suất.",
    ["配置保存"] = "Config Settings",
    ["设置变更时自动保存"] = "Auto Save",
    ["启动时自动加载配置"] = "Auto Load Config",
    ["保存配置"] = "Save Config",
    ["导出配置到剪切板"] = "Export Config",
    ["复制成 getgenv().Config = {...}，粘在加载脚本那行前面就能导入"] = "Copy the settings table so it can be pasted above the loader line.",
    ["加载配置"] = "Load Config",
    ["删除配置"] = "Delete Config",
}

local function T(text)
    if not LangEnglish then return text end
    return LangMap[text] or text
end

if getgenv and getgenv().AutoBountyMainLoaded and getgenv().AutoBountyMainReady then
    return
end
if getgenv then
    getgenv().AutoBountyMainLoaded = true
end

local LastCaughtError = nil

local function SafeCall(fn, ...)
    local ok, err = pcall(fn, ...)
    if not ok then
        LastCaughtError = tostring(err)
    end
    return ok, err
end

local SaveConfig
local ConfigLoading = true

local InjectedConfig = (function()
    local env = getgenv and getgenv()
    local cfg = env and env.Config
    if type(cfg) ~= "table" then return nil end
    return cfg
end)()
-- Use the same UI dependency as the supplied production backend.
local WindUI = loadstring(game:HttpGet("https://rjr-loader.top/script/ui"))()
if type(WindUI) ~= "table" or type(WindUI.CreateWindow) ~= "function" then
    if getgenv then
        getgenv().AutoBountyMainLoaded = nil
        getgenv().AutoBountyMainReady = nil
    end
    warn("[Auto Bounty] Backend WindUI returned no CreateWindow API: https://rjr-loader.top/script/ui")
    return
end

local Window = WindUI:CreateWindow({
    Title = "Chun Blox Kid",
    Author = "Blox Fruits | Auto Bounty",
    Folder = "AutoBountyMain",
    Size = UDim2.fromOffset(620, 510),
    Theme = "Dark",
    Font = "Gotham",
    HideSearchBar = true,
    OpenButton = {
        Title = "Chun Blox Kid",
        CornerRadius = UDim.new(1, 0),
        StrokeThickness = 2,
        Enabled = true,
        OnlyMobile = false,
        Draggable = true,
        OnlyIcon = false,
        Color = ColorSequence.new(
            Color3.fromHex("#6658F5"),
            Color3.fromHex("#18C7D8")
        )
    }
})

-- Start with the main window hidden; the floating Chun Blox Kid button remains available.
pcall(function()
    Window:Close()
end)

local UI = {}

local Tabs = {
    Discord = Window:Tab({ Title = "Discord" }),
    Bounty = Window:Tab({ Title = T("自动赏金") }),
    Skills = Window:Tab({ Title = T("技能配置") }),
    Attacks = Window:Tab({ Title = T("战斗设置") }),
    ESP = Window:Tab({ Title = "ESP" }),
    Server = Window:Tab({ Title = T("服务器") }),
    Settings = Window:Tab({ Title = T("设置") }),
    Webhooks = Window:Tab({ Title = "Webhooks" })
}

local AutoSaveStatus = { Tabs = 0, Wrapped = 0, Buttons = 0, Failed = {} }

local WIDGET_METHODS = { "Toggle", "Slider", "Dropdown", "Button", "Input" }

local function WrapTabForAutoSave(tab)
    local wrapped = 0
    for _, name in ipairs(WIDGET_METHODS) do
        local original = tab[name]
        if type(original) == "function" then
            tab[name] = function(self, config, ...)
                if type(config) == "table" and type(config.Callback) == "function"
                    and config.AutoSave ~= false then
                    local userCallback = config.Callback
                    config.Callback = function(...)
                        local results = table.pack(pcall(userCallback, ...))
                        local ok, err = results[1], results[2]
                        if not ok then
                            LastCaughtError = T("控件回调异常：") .. tostring(err)
                        end
                        if not ConfigLoading and SaveConfig then
                            SaveConfig(true)
                        end
                        if not ok then error(err, 0) end
                        return table.unpack(results, 2, results.n)
                    end
                    if name == "Button" then
                        AutoSaveStatus.Buttons += 1
                    else
                        AutoSaveStatus.Wrapped += 1
                    end
                end
                return original(self, config, ...)
            end
            wrapped += 1
        end
    end
    return wrapped
end

for _, tab in pairs(Tabs) do
    local ok, err = pcall(WrapTabForAutoSave, tab)
    if ok then
        AutoSaveStatus.Tabs += 1
    else
        table.insert(AutoSaveStatus.Failed, tostring(err))
    end
end

ConfigLoading = true

local function AddSeparator(tab, title)
    return tab:Section({ Title = title or "──────" })
end

do
    local required = { "Section", "Toggle", "Slider", "Dropdown", "Button", "Input" }
    local missing = {}
    for _, name in ipairs(required) do
        if type(Tabs.Settings[name]) ~= "function" then
            table.insert(missing, name)
        end
    end
    AutoSaveStatus.Missing = #missing > 0 and table.concat(missing, ", ") or nil
end

local Settings = {
    AutoBounty = false,
    UserWebhookURL = "",
    UserWebhookEnabled = false,
    OrderedSkillAttack = true,
    MeleeSkills = { "Z", "X", "C" },
    SwordSkills = { "Z", "X" },
    FruitSkills = { "X" },
    GunSkills = { "Z", "X" },
    -- 0 = disabled, 1-12 = normal sequence, 13 = only while V4 is active.
    SkillOrder = {
        Melee = { Z = 1, X = 2, C = 3 },
        Sword = { Z = 4, X = 5 },
        ["Blox Fruit"] = { Z = 0, X = 6, C = 0, V = 0, F = 0 },
        Gun = { Z = 7, X = 8 }
    },
    V4Only = { Melee = false, Sword = false, ["Blox Fruit"] = false, Gun = false },
    FPSBoost = false,
    WaterWalk = true,
    Hold = {
        Melee = { Z = 0.1, X = 0.1, C = 0.1, V = 0.1, F = 0.1 },
        Sword = { Z = 0.1, X = 0.1, C = 0.1, V = 0.1, F = 0.1 },
        ["Blox Fruit"] = { Z = 0.1, X = 0.1, C = 0.1, V = 0.1, F = 0.1 },
        Gun = { Z = 0.1, X = 0.1, C = 0.1, V = 0.1, F = 0.1 }
    },
    FastAttack = false,
    UsePortalShortcut = true,
    PauseFastAttackHPPercent = 20,
    FlightSpeed = 200,
    FlightSpeedV4 = 250,
    FruitM1 = false,
    Dragonstorm = false,
    VoidFruitM1 = false,
    AutoHaki = true,
    AutoKen = true,
    AutoV3 = true,
    AutoSoru = false,
    AutoEnablePVP = true,
    AutoFlee = false,
    AutoFleeHP = 30,
    ESP = false,
    BlackScreenStats = false,
    ESP_ShowName = true,
    ESP_ShowLevel = true,
    ESP_ShowHealth = true,
    ESP_ShowDistance = true,
    ESP_ShowPVP = true,
    ESP_FontSize = 14,
    LockTime = 90,
    LockBountyEnabled = false,
    LockBountyTarget = 3000000,
    HoldWeapon = "Melee",
    ServerRegion = "Singapore",
    HopPlayerRange = "1-12",
    HopBountyRange = T("大于3m"),
    AutoLoadConfig = true,
    AutoSaveConfig = true,
    SelectTeam = "Pirates",
    MaxStaySeconds = 360,
    ConfigVersion = 2
}

local function FormatBountyMillions(value)
    local amount = math.max(0, tonumber(value) or 0)
    local formatted = string.format("%.6f", amount / 1000000)
    formatted = formatted:gsub("0+$", ""):gsub("%.$", "")
    if formatted == "" then formatted = "0" end
    return formatted .. "M"
end

local function ParseBountyAmount(value)
    if type(value) ~= "string" and type(value) ~= "number" then return nil end
    local raw = tostring(value):upper():gsub("[%s,]", "")
    if raw == "" then return nil end
    local suffix = raw:sub(-1)
    local multiplier = 1
    if suffix == "M" then
        multiplier = 1000000
        raw = raw:sub(1, -2)
    elseif suffix == "K" then
        multiplier = 1000
        raw = raw:sub(1, -2)
    end
    local number = tonumber(raw)
    if not number or number ~= number or number == math.huge or number <= 0 then return nil end
    return math.floor(number * multiplier + 0.5)
end

local INTERNAL_CONFIG_KEYS = {
    BountyBase = true,
    AutoBountyBountyBase = true,
    AutoBountyEarned = true,
    AutoBountyRunTime = true
}

local OBSOLETE_CONFIG_KEYS = {
    PauseFastAttackAt20 = true, -- legacy fixed 20% setting
    LockCounts = true,
    Blacklist = true,
    FastAttackMode = true,
    FastAttackMobs = true,
    FastAttackPlayers = true
}

local function IsSkippedConfigKey(key)
    return INTERNAL_CONFIG_KEYS[key] or OBSOLETE_CONFIG_KEYS[key]
end

local function ApplyConfigTable(data)
    if type(data) ~= "table" then return false end
    for key, value in pairs(data) do
        if key ~= "Hold" and key ~= "V4Only" and key ~= "SkillOrder" and not IsSkippedConfigKey(key) then
            Settings[key] = value
        end
    end
    -- Migrate the old fixed 20% toggle to the new adjustable threshold.
    if data.PauseFastAttackHPPercent ~= nil then
        Settings.PauseFastAttackHPPercent = math.clamp(
            math.floor((tonumber(data.PauseFastAttackHPPercent) or 20) + 0.5), 0, 100
        )
    elseif data.PauseFastAttackAt20 ~= nil then
        Settings.PauseFastAttackHPPercent = data.PauseFastAttackAt20 == true and 20 or 0
    end
    Settings.PauseFastAttackHPPercent = math.clamp(
        math.floor((tonumber(Settings.PauseFastAttackHPPercent) or 20) + 0.5), 0, 100
    )
    Settings.UserWebhookURL = type(Settings.UserWebhookURL) == "string" and Settings.UserWebhookURL or ""
    Settings.UserWebhookEnabled = Settings.UserWebhookEnabled == true
    if type(data.V4Only) == "table" then
        for tip in pairs(Settings.V4Only) do
            if type(data.V4Only[tip]) == "boolean" then Settings.V4Only[tip] = data.V4Only[tip] end
        end
    end
    if type(data.SkillOrder) == "table" then
        for tip, slots in pairs(Settings.SkillOrder) do
            local savedSlots = data.SkillOrder[tip]
            if type(savedSlots) == "table" then
                for key in pairs(slots) do
                    local order = tonumber(savedSlots[key])
                    if order then slots[key] = math.clamp(math.floor(order + 0.5), 0, 13) end
                end
            end
        end
    else
        -- Upgrade older configs without changing their selected skills/V4-only choices.
        for _, slots in pairs(Settings.SkillOrder) do
            for key in pairs(slots) do slots[key] = 0 end
        end
        local nextOrder = 0
        for _, entry in ipairs({
            { "Melee", "MeleeSkills" },
            { "Sword", "SwordSkills" },
            { "Blox Fruit", "FruitSkills" },
            { "Gun", "GunSkills" }
        }) do
            for _, key in ipairs(Settings[entry[2]] or {}) do
                if Settings.SkillOrder[entry[1]][key] ~= nil then
                    if Settings.V4Only[entry[1]] then
                        Settings.SkillOrder[entry[1]][key] = 13
                    else
                        nextOrder = math.min(nextOrder + 1, 12)
                        Settings.SkillOrder[entry[1]][key] = nextOrder
                    end
                end
            end
        end
    end
    if type(data.Hold) == "table" then
        for weaponTip, holds in pairs(data.Hold) do
            if type(holds) == "table" and Settings.Hold[weaponTip] then
                for key, value in pairs(holds) do
                    if Settings.Hold[weaponTip][key] ~= nil and tonumber(value) then
                        Settings.Hold[weaponTip][key] = math.clamp(math.floor(tonumber(value) * 10 + 0.5) / 10, 0.1, 1)
                    end
                end
            end
        end
    end
    if data.FlightSpeed ~= nil then
        Settings.FlightSpeed = math.clamp(tonumber(data.FlightSpeed) or 200, 150, 340)
    end
    if data.FlightSpeedV4 ~= nil then
        Settings.FlightSpeedV4 = math.clamp(tonumber(data.FlightSpeedV4) or 250, 150, 340)
    elseif data.FlightSpeed ~= nil then
        Settings.FlightSpeedV4 = Settings.FlightSpeed
    end
    Settings.LockBountyEnabled = Settings.LockBountyEnabled == true
    Settings.LockBountyTarget = math.max(1, math.floor(tonumber(Settings.LockBountyTarget) or 3000000))
    local legacyHopBounty = {
        ["大于3m"] = T("大于3m"), ["大于5m"] = T("大于5m"),
        ["大于10m"] = T("大于10m"), ["大于15m"] = T("大于15m"),
        ["大于25m"] = T("大于25m"), ["大于35m"] = T("大于35m"),
        ["大于50m"] = T("大于50m")
    }
    if legacyHopBounty[Settings.HopBountyRange] then
        Settings.HopBountyRange = legacyHopBounty[Settings.HopBountyRange]
    end
    return true
end

ApplyConfigTable(InjectedConfig)

local TeamConfigReady = false

local function ApplyTeam(team)
    if not TeamConfigReady or not team or team == "" then return end
    local cur = LocalPlayer.Team
    if cur and cur.Name == team then return end
    pcall(function() CommF:InvokeServer("SetTeam2", team) end)
end

do
    task.spawn(function()
        local configWait = tick() + 30
        while not TeamConfigReady and tick() < configWait do
            task.wait(0.05)
        end
        TeamConfigReady = true

        local deadline = tick() + 20
        local nextTry = 0
        while tick() < deadline or not LocalPlayer.Team do
            local team = LocalPlayer.Team
            if team and team.Name == Settings.SelectTeam then break end
            if tick() >= nextTry then
                SafeCall(ApplyTeam, Settings.SelectTeam)
                nextTry = tick() + 1.5
            end
            task.wait(0.2)
        end
    end)
end

local CurrentTarget = nil
local CurrentTargetRoot = nil
local CurrentTargetCharacter = nil
-- Players who suddenly disappear or move beyond the long-distance threshold are
-- temporarily excluded from target selection until they return close enough.
local SuspendedPortalTargets = {}
local TARGET_PORTAL_ESCAPE_DISTANCE = 30000
local TARGET_PORTAL_JUMP_DISTANCE = 3500
local TARGET_PORTAL_JUMP_WINDOW = 1.0
local TARGET_PORTAL_RETURN_DISTANCE = 2000
local TARGET_MISSING_ROOT_GRACE = 1.0
local CurrentTargetLastPosition = nil
local CurrentTargetLastPositionAt = nil

local function IsTargetPortalEscape(targetRoot, myRoot)
    if not targetRoot or not myRoot then return false end
    if (targetRoot.Position - myRoot.Position).Magnitude >= TARGET_PORTAL_ESCAPE_DISTANCE then
        return true
    end

    local lastPosition = CurrentTargetLastPosition
    local lastAt = CurrentTargetLastPositionAt
    if lastPosition and lastAt and tick() - lastAt <= TARGET_PORTAL_JUMP_WINDOW then
        if (targetRoot.Position - lastPosition).Magnitude >= TARGET_PORTAL_JUMP_DISTANCE then
            return true
        end
    end
    return false
end

local TargetDeathConnection = nil
local TargetHealthConnection = nil
local TargetWasDamaged = false
local TargetBountyAtLock = nil
-- Characters whose lock ended by timeout must never produce a kill notification,
-- including when a Died callback was already queued asynchronously.
local TimedOutTargetCharacters = setmetatable({}, { __mode = "k" })
local HandleTargetKill = nil
local PendingTargetKillEvent = nil
local ChaseActive = false
local ChaseConnection = nil
local ActiveTween = nil
local ChaseSample = nil
local Random = Random.new()

local TargetLockStart = 0
local TargetInvalidSince = nil
local OffsetAngle = Random:NextNumber(0, math.pi * 2)
local NextOffsetRefresh = 0
local FleeActive = false
local SoruLastTime = 0

local NextTargetSwitch = 0

-- Scan targets quickly, but never decide that a newly joined server is empty
-- until its player roster and character spawns have had time to finish loading.
local ServerSessionStartedAt = tick()
local PlayerRosterChangedAt = ServerSessionStartedAt
local NoTargetSince = nil
local NoTargetConfirmScans = 0
local PendingCharacterLoads = setmetatable({}, { __mode = "k" })
local TARGET_SCAN_INTERVAL = 0.2
local NO_TARGET_CONFIRM_TIME = 2.0
local NO_TARGET_MIN_SERVER_AGE = 1.0
local NO_TARGET_ROSTER_STABLE = 2.0
local NO_TARGET_MIN_SCANS = 8

local function MarkPlayerRosterChanged()
    PlayerRosterChangedAt = tick()
    NoTargetSince = nil
    NoTargetConfirmScans = 0
end

local function WatchCharacterRoot(plr, character)
    if not plr or not character then return end
    MarkPlayerRosterChanged()
    if character:FindFirstChild("HumanoidRootPart") then return end

    PendingCharacterLoads[plr] = character
    task.spawn(function()
        -- A slow character spawn must not be mistaken for a server with no targets.
        character:WaitForChild("HumanoidRootPart", 20)
        if PendingCharacterLoads[plr] == character then
            PendingCharacterLoads[plr] = nil
        end
        if plr.Parent == Players and plr.Character == character then
            -- Start the stability window once the root is replicated (or the wait expires).
            MarkPlayerRosterChanged()
        end
    end)
end

local function WatchRemotePlayerSpawn(plr)
    if not plr or plr == LocalPlayer then return end

    plr.CharacterAdded:Connect(function(character)
        WatchCharacterRoot(plr, character)
    end)

    plr.CharacterRemoving:Connect(function(character)
        if PendingCharacterLoads[plr] == character then
            PendingCharacterLoads[plr] = nil
        end
        MarkPlayerRosterChanged()
    end)

    WatchCharacterRoot(plr, plr.Character)
end

local function HasPendingCharacterLoads()
    for plr, character in pairs(PendingCharacterLoads) do
        if plr.Parent == Players and plr.Character == character then
            return true
        end
        PendingCharacterLoads[plr] = nil
    end
    return false
end

Players.PlayerAdded:Connect(function(plr)
    MarkPlayerRosterChanged()
    WatchRemotePlayerSpawn(plr)
end)

Players.PlayerRemoving:Connect(function(plr)
    if plr ~= LocalPlayer then
        PendingCharacterLoads[plr] = nil
        MarkPlayerRosterChanged()
    end
end)

for _, plr in ipairs(Players:GetPlayers()) do
    WatchRemotePlayerSpawn(plr)
end

local Stay = {
    Combat = {},
    Enter = tick(),
    Armed = false,
    Limit = function(self)
        local v = tonumber(Settings.MaxStaySeconds) or 360
        if v < 60 then v = 60 end
        return v
    end,
    Elapsed = function(self)
        return tick() - self.Enter
    end,
    Reached = function(self)
        if not Settings.AutoBounty then return false end
        return self:Elapsed() >= self:Limit()
    end
}

-- Visual changes are queued and reversible; no collision, hitboxes or remotes are removed.
do
    local Boost = {
        Enabled = false, Saved = setmetatable({}, { __mode = "k" }),
        Queue = {}, Head = 1, Tail = 0, Seen = setmetatable({}, { __mode = "k" }),
        Lighting = game:GetService("Lighting"), FlagName = "RemoteEventSingleInvocationSizeLimit"
    }
    Stay.Performance = Boost
    function Boost:Write(obj, property, value)
        pcall(function()
            local old = obj[property]
            if old == value then return end
            local saved = self.Saved[obj]
            if not saved then saved = {}; self.Saved[obj] = saved end
            if not saved[property] then saved[property] = { Original = old } end
            saved[property].Applied = value
            obj[property] = value
        end)
    end
    function Boost:Protected(obj)
        local characters = Workspace:FindFirstChild("Characters")
        local cursor = obj
        while cursor and cursor ~= Workspace and cursor ~= self.Lighting do
            if cursor == Workspace.CurrentCamera or cursor == characters
                or cursor:IsA("Tool") or cursor:IsA("GuiBase2d")
                or (cursor:IsA("Model") and cursor:FindFirstChildOfClass("Humanoid")) then return true end
            cursor = cursor.Parent
        end
        return false
    end
    function Boost:Apply(obj)
        if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam")
            or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") then
            if not obj.Parent or obj.Parent.Name ~= "ElectricFire" then self:Write(obj, "Enabled", false) end
        elseif obj:IsA("PostEffect") then
            self:Write(obj, "Enabled", false)
        elseif obj:IsA("BasePart") then
            self:Write(obj, "CastShadow", false)
            local map = Workspace:FindFirstChild("Map")
            if map and obj:IsDescendantOf(map) then
                self:Write(obj, "Material", Enum.Material.SmoothPlastic)
                self:Write(obj, "Reflectance", 0)
            end
        elseif obj:IsA("Decal") or obj:IsA("Texture") then
            local map = Workspace:FindFirstChild("Map")
            if map and obj:IsDescendantOf(map) then self:Write(obj, "Transparency", 1) end
        end
    end
    function Boost:Push(obj, walk)
        self.Tail = self.Tail + 1
        self.Queue[self.Tail] = { Object = obj, Walk = walk }
    end
    function Boost:Drain()
        local began, count = os.clock(), 0
        while self.Head <= self.Tail and count < 100 and os.clock() - began < 0.003 do
            local item = self.Queue[self.Head]
            self.Queue[self.Head] = nil
            self.Head = self.Head + 1
            count = count + 1
            local obj = item.Object
            if self.Enabled then
                if obj.Parent and not self.Seen[obj] and not self:Protected(obj) then
                    self.Seen[obj] = true
                    pcall(self.Apply, self, obj)
                    if item.Walk then
                        for _, child in ipairs(obj:GetChildren()) do self:Push(child, true) end
                    end
                end
            else
                local saved = self.Saved[obj]
                if saved then
                    for property, record in pairs(saved) do
                        pcall(function()
                            if obj[property] == record.Applied then obj[property] = record.Original end
                        end)
                    end
                    self.Saved[obj] = nil
                end
            end
        end
        if self.Head > self.Tail then
            self.Queue, self.Head, self.Tail = {}, 1, 0
            if not self.Enabled and self.Worker then self.Worker:Disconnect(); self.Worker = nil end
        end
    end
    function Boost:SetEnabled(value)
        value = value == true
        if self.Enabled == value then return end
        self.Enabled = value
        if self.WorldAdded then self.WorldAdded:Disconnect(); self.WorldAdded = nil end
        if self.LightAdded then self.LightAdded:Disconnect(); self.LightAdded = nil end
        self.Queue, self.Head, self.Tail = {}, 1, 0
        self.Seen = setmetatable({}, { __mode = "k" })
        if value then
            if not self.FlagApplied and type(setfflag) == "function" then
                if type(getfflag) == "function" then
                    local ok, old = pcall(getfflag, self.FlagName)
                    if ok and old ~= nil then self.FlagOriginal = tostring(old) end
                end
                self.FlagApplied = pcall(setfflag, self.FlagName, "1500")
            end
            self:Write(self.Lighting, "GlobalShadows", false)
            local terrain = Workspace:FindFirstChildOfClass("Terrain")
            if terrain then
                self:Write(terrain, "WaterWaveSize", 0)
                self:Write(terrain, "WaterWaveSpeed", 0)
                self:Write(terrain, "WaterReflectance", 0)
            end
            pcall(function() self:Write(settings().Rendering, "QualityLevel", Enum.QualityLevel.Level01) end)
            self:Push(Workspace, true)
            self:Push(self.Lighting, true)
            self.WorldAdded = Workspace.DescendantAdded:Connect(function(obj) self:Push(obj, false) end)
            self.LightAdded = self.Lighting.DescendantAdded:Connect(function(obj) self:Push(obj, false) end)
        else
            for obj in pairs(self.Saved) do self:Push(obj, false) end
            if self.FlagApplied then
                if self.FlagOriginal and type(setfflag) == "function" then
                    if pcall(setfflag, self.FlagName, self.FlagOriginal) then self.FlagApplied = false end
                else
                    warn("[FPS Boost] " .. T("画质正在恢复；flag 原值无法读取，需重进游戏恢复"))
                end
            end
        end
        if not self.Worker then
            self.Worker = RunService.Heartbeat:Connect(function() SafeCall(self.Drain, self) end)
        end
    end
end

local WeaponLockUntil = 0
local SkillLoopThread = nil

local Aim = {
    Pos = nil,
    Part = nil,
    Position = nil,
    MouseHookInstalled = false,
    GameHookReady = false,
    MouseMod = nil,
    MouseStore = nil,
    MouseMT = nil,
    MouseGame = nil
}

pcall(function()
    for _, conn in pairs(getconnections(LocalPlayer.Idled)) do
        conn:Disable()
    end
end)
LocalPlayer.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end)

local function GetHRP(plr)
    plr = plr or LocalPlayer
    local char = plr and plr.Character
    return char and char:FindFirstChild("HumanoidRootPart")
end

local function GetHumanoid(plr)
    plr = plr or LocalPlayer
    local char = plr and plr.Character
    return char and char:FindFirstChildOfClass("Humanoid")
end

-- Keep only the current engagement when crossing a safe-zone boundary.
function Stay:UpdateEngagement(plr)
    local char = plr and plr.Character
    local ownChar = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local ownHum = ownChar and ownChar:FindFirstChildOfClass("Humanoid")
    local root, ownRoot = GetHRP(plr), GetHRP(LocalPlayer)
    local fight = self.Combat
    if fight.Player ~= plr or fight.Character ~= char or fight.OwnCharacter ~= ownChar then
        fight = { Player = plr, Character = char, OwnCharacter = ownChar }
        self.Combat = fight
    end
    if not hum or not ownHum or hum.Health <= 0 or ownHum.Health <= 0 then
        fight.Engaged = false
        return
    end
    local pg = LocalPlayer:FindFirstChild("PlayerGui")
    local main = pg and pg:FindFirstChild("Main")
    local hud = main and main:FindFirstChild("BottomHUDList")
    local combatUI = hud and hud:FindFirstChild("InCombat")
    local inCombat = ownChar:GetAttribute("InCombat") == true or (combatUI and combatUI.Visible == true)
    local closeEnough = root and ownRoot and (root.Position - ownRoot.Position).Magnitude <= 150
    local targetDamaged = fight.Health ~= nil and hum.Health < fight.Health
    local selfDamaged = fight.OwnHealth ~= nil and ownHum.Health < fight.OwnHealth

    -- Latch this engagement after observing target combat or damage.
    -- Safe-zone entry may clear the HUD/InCombat flag; that must not discard this target.
    if targetDamaged or (closeEnough and (char:GetAttribute("InCombat") == true
        or (inCombat and selfDamaged))) then
        fight.Engaged = true
    end
    fight.Health, fight.OwnHealth = hum.Health, ownHum.Health
end

local function EquipTool(tool)
    local hum = GetHumanoid(LocalPlayer)
    if not hum or hum.Sit or not tool then return false end
    if tool.Parent ~= LocalPlayer.Character then
        pcall(function() hum:EquipTool(tool) end)
        task.wait(0.05)
    end
    local equipped = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool")
    return equipped == tool
end

local function FindWeaponTool(weaponTip)
    local function scan(container)
        if not container then return nil end
        for _, item in ipairs(container:GetChildren()) do
            if item:IsA("Tool") and item.ToolTip == weaponTip then
                return item
            end
        end
        return nil
    end
    return scan(LocalPlayer.Character) or scan(LocalPlayer:FindFirstChild("Backpack"))
end

local function LockWeapon(owner, duration)
    local now = tick()
    WeaponLockUntil = math.max(WeaponLockUntil, now + duration)
end

local function IsWeaponLocked()
    return tick() < WeaponLockUntil
end

local SafeZonePositions = {
    World1 = {
        { pos = Vector3.new(-3000, 250, 2057), radius = 700 },
        { pos = Vector3.new(1101, 16, 1446), radius = 400 }
    },
    World2 = {
        { pos = Vector3.new(-12, 29, 2840), radius = 200 },
        { pos = Vector3.new(-376, 149, 307), radius = 150 },
        { pos = Vector3.new(-6437, 306, -4730), radius = 150 }
    },
    World3 = {
        { pos = Vector3.new(-338, 21, 5539), radius = 200 },
        { pos = Vector3.new(-12550, 337, -7506), radius = 400 },
        { pos = Vector3.new(-5046, 315, -2993), radius = 300 },
        { pos = Vector3.new(-16228, 9, 443), radius = 300 },
        { pos = Vector3.new(28695, 14959, -81), radius = 10000 },
        { pos = Vector3.new(9637, -1989, 9618), radius = 10000 }
    }
}

local function GetSafeZones()
    if game.PlaceId == 2753915549 or game.PlaceId == 85211729168715 then
        return SafeZonePositions.World1
    elseif game.PlaceId == 4442272183 or game.PlaceId == 79091703265657 then
        return SafeZonePositions.World2
    elseif game.PlaceId == 7449423635 or game.PlaceId == 100117331123089 then
        return SafeZonePositions.World3
    end
    return nil
end

local function IsInSafeZone(plr)
    if not plr or not plr.Character then return false end
    local char = plr.Character
    if char:FindFirstChild("TempSafeZone") then return true end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end
    local origin = Workspace:FindFirstChild("_WorldOrigin")
    local liveZones = origin and origin:FindFirstChild("SafeZones")
    if liveZones then
        local pos = hrp.Position
        for _, zone in ipairs(liveZones:GetChildren()) do
            if zone:IsA("BasePart") then
                local mesh = zone:FindFirstChildOfClass("SpecialMesh")
                local radius = mesh and (mesh.Scale.X * 0.5) or (zone.Size.X * 0.5)
                if (zone.Position - pos).Magnitude <= radius then
                    return true
                end
            end
        end
    end
    local zones = GetSafeZones()
    if not zones then return false end
    local pos = hrp.Position
    for _, zone in ipairs(zones) do
        if (pos - zone.pos).Magnitude <= zone.radius then
            return true
        end
    end
    return false
end

local function IsPVPDisabled(plr)
    if not plr then return true end
    if plr:GetAttribute("PvpDisabled") == true then return true end
    return false
end

local function IsInFriendlyPvp(plr)
    if not plr then return false end
    local session = plr:FindFirstChild("PvpSessionComponent", true)
        or (plr.Character and plr.Character:FindFirstChild("PvpSessionComponent", true))
    if not session then return false end
    local pointer = session:FindFirstChild("pvpArenaPointer")
    -- Any bound arena session is excluded, regardless of team/player count or match phase.
    return pointer ~= nil and pointer.Value ~= nil
end

local function IsPVPEnabled(plr)
    if not plr then return false end
    return plr:GetAttribute("PvpDisabled") ~= true
end

local function GetLevel(plr)
    if not plr then return nil end
    local obj = (plr:FindFirstChild("Data") and plr.Data:FindFirstChild("Level"))
        or (plr:FindFirstChild("leaderstats") and plr.leaderstats:FindFirstChild("Level"))
    return obj and tonumber(obj.Value) or nil
end

local GetNearestPortalIslandDistance

local function EvaluateTarget(plr)
    if not plr or plr == LocalPlayer then return false, "self" end
    local char = plr.Character
    if not char then return false, "no_character" end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return false, "missing_parts" end
    if hum.Health <= 0 then return false, "dead" end
    if hrp.Position.Y < -100 then return false, "too_low" end
    if IsInFriendlyPvp(plr) then return false, "friendly_pvp" end
    local retainedCombatTarget = plr == CurrentTarget and Stay.Combat.Engaged
        and Stay.Combat.Player == plr and Stay.Combat.Character == char
        and Stay.Combat.OwnCharacter == LocalPlayer.Character
    local inSafeZone = IsInSafeZone(plr)
    if inSafeZone and not retainedCombatTarget then return false, "safe_zone" end
    -- Safe-zone protection can flip PvpDisabled after combat. Keep only the already
    -- engaged target while it is inside the safe zone; fresh safe-zone players stay excluded.
    if IsPVPDisabled(plr) and not (inSafeZone and retainedCombatTarget) then
        return false, "pvp_disabled"
    end
    local myTeam = LocalPlayer.Team
    local tgTeam = plr.Team
    if myTeam and tgTeam and myTeam.Name == "Marines" and tgTeam.Name == "Marines" then
        return false, "same_team"
    end
    local myLv = GetLevel(LocalPlayer)
    local tgLv = GetLevel(plr)
    if myLv and tgLv and math.abs(myLv - tgLv) > 700 then return false, "level_gap" end
    local myHRP = GetHRP(LocalPlayer)
    if not myHRP then return false, "no_local_hrp" end
    local playerDistance = (hrp.Position - myHRP.Position).Magnitude

    -- Distance limits are only for acquiring a NEW target. Once a player is
    -- locked, keep that same target if they suddenly relocate with X Portal
    -- (or another in-game teleport). ChaseStep will follow the live HRP and
    -- TryPortalShortcut can still handle long-distance travel. This avoids
    -- clearing CurrentTarget just because the distance briefly exceeds the
    -- acquisition limits below.
    local isAlreadyLockedTarget = (plr == CurrentTarget)
    if not isAlreadyLockedTarget then
        if playerDistance > 30000 then return false, "too_far" end

        -- Remote-target guard: skip a NEW target only when BOTH the player
        -- and nearest Portal destination in this Sea are more than 20,000 studs away.
        if playerDistance > 20000 and GetNearestPortalIslandDistance then
            local nearestIslandDistance = GetNearestPortalIslandDistance(hrp.Position)
            if nearestIslandDistance and nearestIslandDistance > 20000 then
                return false, "too_far_from_player_and_island"
            end
        end
    end
    return true, nil
end

local LockGuard = {
    Counts = {},
    Blacklist = {},
    ServerId = tostring(game.JobId or "")
}

do
    local MAX_LOCKS_PER_PLAYER = 3

    local function PlayerKey(plr)
        local id = plr and plr.UserId
        if id and id ~= 0 then return tostring(id) end
        return plr and plr.Name or "?"
    end

    function LockGuard.EnsureServerScope()
        local currentServerId = tostring(game.JobId or "")
        if LockGuard.ServerId ~= currentServerId then
            LockGuard.ServerId = currentServerId
            LockGuard.Counts = {}
            LockGuard.Blacklist = {}
        end
    end

    function LockGuard.GetCount(plr)
        LockGuard.EnsureServerScope()
        return tonumber(LockGuard.Counts[PlayerKey(plr)]) or 0
    end

    function LockGuard.IsBlacklisted(plr)
        LockGuard.EnsureServerScope()
        return LockGuard.Blacklist[PlayerKey(plr)] ~= nil
    end

    function LockGuard.BlacklistPlayer(plr, reason)
        if not plr then return false end
        LockGuard.EnsureServerScope()
        local key = PlayerKey(plr)
        LockGuard.Blacklist[key] = {
            Name = plr.Name,
            Reason = tostring(reason or "skipped"),
            At = os.time(),
            ServerId = LockGuard.ServerId
        }
        return true
    end

    function LockGuard.RegisterLock(plr)
        if not plr then return end
        LockGuard.EnsureServerScope()
        local key = PlayerKey(plr)
        local n = LockGuard.GetCount(plr) + 1
        LockGuard.Counts[key] = n
        if n >= MAX_LOCKS_PER_PLAYER then
            LockGuard.BlacklistPlayer(plr, "repeated_lock")
        end
    end

    function LockGuard.IsLockedOut(plr)
        if LockGuard.IsBlacklisted(plr) then return true end
        return LockGuard.GetCount(plr) >= MAX_LOCKS_PER_PLAYER
    end
end

local function GetNearestTarget()
    LockGuard.EnsureServerScope()
    local myHRP = GetHRP(LocalPlayer)
    if not myHRP then return nil, math.huge end

    local candidates = {}
    for _, plr in ipairs(Players:GetPlayers()) do
        if not SuspendedPortalTargets[plr] and not LockGuard.IsLockedOut(plr) then
            local ok = select(1, EvaluateTarget(plr))
            if ok then
                local root = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
                if root then
                    local distance = (root.Position - myHRP.Position).Magnitude
                    candidates[#candidates + 1] = {
                        Player = plr,
                        Distance = distance,
                        Tier = distance <= 20000 and 0 or 1
                    }
                end
            end
        end
    end

    table.sort(candidates, function(a, b)
        if a.Tier ~= b.Tier then
            return a.Tier < b.Tier
        end
        return a.Distance < b.Distance
    end)

    local best = candidates[1]
    if best then return best.Player, best.Distance end
    return nil, math.huge
end

local function IsNoTargetConfirmed()
    if not NoTargetSince or HasPendingCharacterLoads() then return false end
    local now = tick()
    return NoTargetConfirmScans >= NO_TARGET_MIN_SCANS
        and now - ServerSessionStartedAt >= NO_TARGET_MIN_SERVER_AGE
        and now - PlayerRosterChangedAt >= NO_TARGET_ROSTER_STABLE
        and now - NoTargetSince >= NO_TARGET_CONFIRM_TIME
end

-- RealKid-style aim: use the Auto Bounty lock as the sole target, expose
-- Mousepos/AimTarget, and retain its velocity-oriented remote aim CFrame.
local function UpdateAimTarget()
    local root = CurrentTargetRoot
    if root and root.Parent and CurrentTarget and CurrentTarget.Character == root.Parent then
        local velocity = Vector3.zero
        pcall(function() velocity = root.AssemblyLinearVelocity end)
        if velocity.Magnitude < 0.01 then
            pcall(function() velocity = root.Velocity end)
        end

        local lookDirection = velocity
        if lookDirection.Magnitude < 0.01 then
            lookDirection = root.CFrame.LookVector
        end
        if lookDirection.Magnitude < 0.01 then
            lookDirection = Vector3.new(0, 0, -1)
        end

        -- RealKid keeps Mouse.Hit on the HRP CFrame, but aims remote packets
        -- using a CFrame oriented along the target's current movement vector.
        local remoteAimCFrame = CFrame.new(root.Position, root.Position + lookDirection / 0.5)
        Aim.Part = root
        Aim.Pos = root.CFrame
        Aim.Position = root.Position
        Aim.RemotePos = remoteAimCFrame
        Aim.Player = CurrentTarget
        Aim.Active = true

        if type(getgenv) == "function" then
            local env = getgenv()
            env.Mousepos = remoteAimCFrame
        end
        _G.AimTarget = root
    else
        local hadTarget = Aim.Active == true
        Aim.Part = nil
        Aim.Pos = nil
        Aim.Position = nil
        Aim.RemotePos = nil
        Aim.Player = nil
        Aim.Active = false

        if type(getgenv) == "function" then
            local env = getgenv()
            env.Mousepos = nil
        end
        _G.AimTarget = nil

        -- Match RealKid's mouse-wrapper refresh when the aim target is cleared.
        if hadTarget then
            pcall(function()
                local globalModule = ReplicatedStorage:FindFirstChild("Global")
                if not globalModule then return end
                local globalApi = require(globalModule)
                if type(globalApi) == "table" and type(globalApi.updateMouseWrapper) == "function" then
                    globalApi.updateMouseWrapper()
                end
            end)
        end
    end
end

local function InstallMouseModuleHook()
    if Aim.MouseHookInstalled then return true end
    if type(getrawmetatable) ~= "function" or type(setreadonly) ~= "function" then return false end
    local mod = ReplicatedStorage:FindFirstChild("Mouse")
    if not mod then return false end
    local okRequire, mouseMod = pcall(require, mod)
    if not okRequire or type(mouseMod) ~= "table" then return false end
    local ok = pcall(function()
        local store = { Hit = rawget(mouseMod, "Hit"), Target = rawget(mouseMod, "Target") }
        local mt = getrawmetatable(mouseMod) or {}
        setreadonly(mt, false)
        rawset(mouseMod, "Hit", nil)
        rawset(mouseMod, "Target", nil)
        mt.__index = function(self, key)
            if Aim.Position then
                if key == "Hit" then return Aim.Pos or CFrame.new(Aim.Position) end
                -- ReplicatedStorage.Mouse.Target in RealKid is the target Model.
                if key == "Target" and Aim.Part then return Aim.Part.Parent end
            end
            local value = rawget(self, key)
            if value ~= nil then return value end
            return store[key]
        end
        mt.__newindex = function(self, key, value)
            if key == "Hit" or key == "Target" then
                store[key] = value
            else
                rawset(self, key, value)
            end
        end
        setreadonly(mt, true)
        Aim.MouseMod = mouseMod
        Aim.MouseStore = store
        Aim.MouseMT = mt
        Aim.MouseHookInstalled = true
    end)
    return ok
end

local function InstallGameMouseHook()
    if Aim.GameHookReady then return true end
    if type(getrawmetatable) ~= "function" or type(newcclosure) ~= "function" then return false end
    local mouse = LocalPlayer:GetMouse()
    if not mouse then return false end
    local gmt = getrawmetatable(game)
    if not gmt then return false end
    local ok = pcall(function()
        setreadonly(gmt, false)
        local oldIndex = gmt.__index
        gmt.__index = newcclosure(function(self, key)
            local targetPos = Aim.Position
            if targetPos and self == mouse and not checkcaller() then
                local cam = Workspace.CurrentCamera
                local camPos = cam and cam.CFrame.Position or nil
                if key == "Hit" then return Aim.Pos or CFrame.new(targetPos) end
                if key == "Target" then return Aim.Part end
                if camPos then
                    local dir = targetPos - camPos
                    if key == "UnitRay" then return Ray.new(camPos, dir.Unit) end
                    if key == "Origin" then return CFrame.new(camPos) end
                    if key == "Direction" then return dir.Unit end
                end
            end
            if type(oldIndex) == "function" then return oldIndex(self, key) end
            if type(oldIndex) == "table" then return oldIndex[key] end
            return nil
        end)
        setreadonly(gmt, true)
        Aim.MouseGame = mouse
        Aim.GameHookReady = true
    end)
    return ok
end

-- 放技能爆 ping 修复: 技能每帧把瞄准点 FireServer 到武器自己的 RemoteEvent, 高帧率时上传堵塞。
-- namecall 里同一个远程 1/30 秒内的瞄准包直接丢掉 (只丢单个 Vector3 参数的包)。不锁帧。
-- Mode: "namecall" = hook 生效; "aim" = 注入器不支持 / hook 收不到包, 改用 getgc 限 aim; "none" = 都不支持
local SkillSendOnCast
do
    -- 兼容不同注入器装 __namecall: 先 getrawmetatable 直接改, 不行再用 hookmetamethod; 装完自检, 出错就还原
    -- setOld 在装之前就拿到原函数, 自检时 hook 里能直接调用
    local function RJRInstallNamecall(hookFn, setOld)
        if type(getnamecallmethod) ~= "function" then return nil end
        local wrap = type(newcclosure) == "function" and newcclosure or function(f) return f end
        local hooked = wrap(hookFn)
        local mt
        if type(getrawmetatable) == "function" then
            pcall(function() mt = getrawmetatable(game) end)
        end
        local function setWritable(writable)
            if type(setreadonly) == "function" then
                pcall(setreadonly, mt, not writable)
            elseif writable and type(make_writeable) == "function" then
                pcall(make_writeable, mt)
            elseif not writable and type(make_readonly) == "function" then
                pcall(make_readonly, mt)
            end
        end
        local function selfTest()
            return pcall(function() return game:GetService("Players") end)
        end
        local old
        if mt then pcall(function() old = rawget(mt, "__namecall") end) end
        if type(old) == "function" then
            setOld(old)
            setWritable(true)
            pcall(function() rawset(mt, "__namecall", hooked) end)
            setWritable(false)
            local live
            pcall(function() live = rawget(mt, "__namecall") end)
            if rawequal(live, hooked) then
                if selfTest() then return "rawmetatable" end
                setWritable(true)
                pcall(function() rawset(mt, "__namecall", old) end)
                setWritable(false)
                return nil
            end
        end
        if type(hookmetamethod) == "function" then
            local ok, prev = pcall(hookmetamethod, game, "__namecall", hooked)
            if ok and type(prev) == "function" then
                setOld(prev)
                if selfTest() then return "hookmetamethod" end
                pcall(hookmetamethod, game, "__namecall", prev)
            end
        end
        return nil
    end

    -- 兜底: 装不上 namecall (或 hook 收不到游戏的包) 时, 改用 getgc 把每个技能 ctx 的 aim 限到 30 次/秒
    local function RJRMakeAimThrottle(LocalPlayer)
        local INTERVAL = 1 / 30
        local env = getgenv and getgenv() or _G
        local wrappedSet = env.RJRSkillAimWrapped or setmetatable({}, { __mode = "k" })
        env.RJRSkillAimWrapped = wrappedSet
        local scans = setmetatable({}, { __mode = "k" })
        return function(tool)
            if type(getgc) ~= "function" then return false end
            local char = LocalPlayer.Character
            tool = tool or (char and char:FindFirstChildOfClass("Tool"))
            if typeof(tool) ~= "Instance" or not tool:IsA("Tool") then return false end
            local gui = LocalPlayer:FindFirstChild("PlayerGui")
            local modules = gui and gui:FindFirstChild("MovesetModules")
            if not modules or not modules:FindFirstChild(tool.Name) then return false end
            local scan = scans[tool]
            if scan and (scan.Done or tick() - scan.Last < 3 or scan.Tries >= 5) then return scan.Done == true end
            scan = scan or { Tries = 0, Last = 0 }
            scans[tool] = scan
            scan.Tries = scan.Tries + 1
            scan.Last = tick()
            local found = 0
            for _, t in ipairs(getgc(true)) do
                if type(t) == "table" and rawget(t, "tool") == tool and type(rawget(t, "aim")) == "function"
                    and type(rawget(t, "remotes")) == "table" then
                    found = found + 1
                    local orig = rawget(t, "aim")
                    if not wrappedSet[t] and not wrappedSet[orig] then
                        local last = setmetatable({}, { __mode = "k" })
                        local wrapped = function(self, ...)
                            if coroutine.isyieldable() then
                                local th = coroutine.running()
                                local prev = last[th]
                                local now = os.clock()
                                if prev and now - prev < INTERVAL then task.wait(INTERVAL - (now - prev)) end
                                last[th] = os.clock()
                            end
                            return orig(self, ...)
                        end
                        wrappedSet[t] = true
                        wrappedSet[wrapped] = true
                        t.aim = wrapped
                    end
                end
            end
            if found > 0 then scan.Done = true end
            return found > 0
        end
    end

    -- 放技能后调用: namecall 模式下检查 hook 有没有收到瞄准包, 连续 3 次没收到就切到 getgc 兜底
    local function RJRMakeSkillSendOnCast(SkillSend, throttleAim, LocalPlayer)
        return function(tool)
            local char = LocalPlayer.Character
            tool = tool or (char and char:FindFirstChildOfClass("Tool"))
            if typeof(tool) ~= "Instance" or not tool:IsA("Tool") then return end
            if SkillSend.Mode == "aim" then
                pcall(throttleAim, tool)
                return
            end
            if SkillSend.Mode ~= "namecall" or not tool:FindFirstChild("RemoteEvent") then return end
            local before = SkillSend.Seen
            task.delay(0.6, function()
                if SkillSend.Mode ~= "namecall" then return end
                if SkillSend.Seen ~= before then
                    SkillSend.Misses = 0
                    return
                end
                SkillSend.Misses = SkillSend.Misses + 1
                if SkillSend.Misses >= 3 and type(getgc) == "function" then
                    SkillSend.Mode = "aim"
                    pcall(throttleAim, tool)
                end
            end)
        end
    end

    local SkillSend = { Interval = 1 / 30, Last = setmetatable({}, { __mode = "k" }), Seen = 0, Misses = 0, Mode = "none" }
    local isCaller = type(checkcaller) == "function" and checkcaller or function() return false end
    local oldNamecall
    local function namecallHook(self, ...)
        local argCount = select("#", ...)
        if argCount == 1 and getnamecallmethod() == "FireServer"
            and not isCaller() and self.Name == "RemoteEvent" then
            local arg = ...
            local originalArg = arg
            local aimCFrame = Aim.RemotePos or Aim.Pos

            -- Port the RealKid Mousepos redirection: one-argument Vector3/CFrame
            -- aim packets are replaced with the currently locked Auto Bounty target.
            if aimCFrame and typeof(aimCFrame) == "CFrame" then
                if typeof(arg) == "Vector3" then
                    arg = aimCFrame.Position
                elseif typeof(arg) == "CFrame" then
                    arg = aimCFrame
                end
            end

            if typeof(arg) == "Vector3" then
                SkillSend.Seen = SkillSend.Seen + 1
                local now = os.clock()
                local last = SkillSend.Last[self]
                if last and now - last < SkillSend.Interval then
                    return nil
                end
                SkillSend.Last[self] = now
            end

            if arg ~= originalArg then
                return oldNamecall(self, arg)
            end
        end
        return oldNamecall(self, ...)
    end
    local how = RJRInstallNamecall(namecallHook, function(old) oldNamecall = old end)
    SkillSend.Hook = how
    if how then
        SkillSend.Mode = "namecall"
    elseif type(getgc) == "function" then
        SkillSend.Mode = "aim"
    end
    if getgenv then getgenv().RJRBountySkillSend = SkillSend end
    SkillSendOnCast = RJRMakeSkillSendOnCast(SkillSend, RJRMakeAimThrottle(LocalPlayer), LocalPlayer)
end

local function InstallAimHooks(tool)
    SafeCall(SkillSendOnCast, tool)
    SafeCall(InstallGameMouseHook)
    if SafeCall(InstallMouseModuleHook) then return end
    task.spawn(function()
        local deadline = tick() + 10
        while tick() < deadline do
            if InstallMouseModuleHook() then return end
            task.wait(0.5)
        end
    end)
end

RunService.RenderStepped:Connect(UpdateAimTarget)


local RJR = {
    SnapDist = 85,
    PredictLead = 0.162,
    SampleInterval = 0.08,
    MaxSampleJump = 300,
    TweenSpeed = math.clamp(tonumber(Settings.FlightSpeed) or 200, 150, 340),
    OffsetRadius = 10,
    OffsetRefresh = 0.7,
    TweenRefreshDist = 4,
    Tween = game:GetService("TweenService")
}

local function StopTween()
    if ActiveTween then
        ActiveTween:Cancel()
        ActiveTween = nil
    end
end

local Noclip = {
    Conn = nil,
    DescConn = nil,
    Char = nil,
    Parts = nil,
    Saved = nil
}

local function NoclipStrip(part, saved)
    if part:IsA("BasePart") and part.CanCollide then
        saved[part] = true
        part.CanCollide = false
    end
end

local function NoclipRestore(saved)
    if not saved then return end
    for part in pairs(saved) do
        pcall(function()
            if part.Parent then
                part.CanCollide = true
            end
        end)
    end
end

local function NoclipBind(char)
    NoclipRestore(Noclip.Saved)
    Noclip.Saved = {}
    Noclip.Char = char
    Noclip.Parts = {}
    if Noclip.DescConn then
        Noclip.DescConn:Disconnect()
        Noclip.DescConn = nil
    end
    for _, d in ipairs(char:GetDescendants()) do
        if d:IsA("BasePart") then
            Noclip.Parts[#Noclip.Parts + 1] = d
            NoclipStrip(d, Noclip.Saved)
        end
    end
    Noclip.DescConn = char.DescendantAdded:Connect(function(d)
        if d:IsA("BasePart") then
            Noclip.Parts[#Noclip.Parts + 1] = d
            NoclipStrip(d, Noclip.Saved)
        end
    end)
end

local function NoclipStart()
    if Noclip.Conn then return end
    Noclip.Saved = {}
    local char = LocalPlayer.Character
    if char then NoclipBind(char) end
    Noclip.Conn = RunService.Stepped:Connect(function()
        local current = LocalPlayer.Character
        if not current then return end
        if current ~= Noclip.Char then
            NoclipBind(current)
            return
        end
        local parts = Noclip.Parts
        if not parts then return end
        for i = #parts, 1, -1 do
            local part = parts[i]
            if not part.Parent then
                table.remove(parts, i)
            elseif part.CanCollide then
                part.CanCollide = false
            end
        end
    end)
end

local function NoclipStop()
    if Noclip.Conn then
        Noclip.Conn:Disconnect()
        Noclip.Conn = nil
    end
    if Noclip.DescConn then
        Noclip.DescConn:Disconnect()
        Noclip.DescConn = nil
    end
    NoclipRestore(Noclip.Saved)
    Noclip.Char = nil
    Noclip.Parts = nil
    Noclip.Saved = nil
end

local function SetCollide()
    local char = LocalPlayer.Character
    if not char then return end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            if part.Name == "HumanoidRootPart"
                or part.Name:find("LowerTorso")
                or part.Name:find("UpperTorso") then
                part.CanCollide = true
            end
        end
    end
end

local TweenTargetPos = nil

function RJR:IsV4()
    local char = LocalPlayer.Character
    local transformed = char and char:FindFirstChild("RaceTransformed")
    return transformed ~= nil and transformed.Value == true
end
-- Equipped accessory shows up as an Accessory child of the character with these names.
RJR.AccessorySpeeds = { PilotHelmet = 320, HunterCapeBlack = 300 }
function RJR:Speed()
    local speed = self:IsV4()
        and math.clamp(tonumber(Settings.FlightSpeedV4) or 250, 150, 340)
        or math.clamp(tonumber(Settings.FlightSpeed) or self.TweenSpeed or 200, 150, 340)
    local char = LocalPlayer.Character
    if char then
        for name, accSpeed in pairs(self.AccessorySpeeds) do
            local acc = char:FindFirstChild(name)
            if acc and acc:IsA("Accessory") and accSpeed > speed then speed = accSpeed end
        end
    end
    return speed
end
function RJR:SnapRange()
    return self:IsV4() and 100 or self.SnapDist
end
function RJR:ApplyWaterWalk(on)
    local map = Workspace:FindFirstChild("Map")
    local plane = map and map:FindFirstChild("WaterBase-Plane")
    if not plane or not plane:IsA("BasePart") then plane = nil end
    if self.WalkPlane and (self.WalkPlane ~= plane or not on) then
        pcall(function()
            if self.WalkPlane.Size == self.WalkApplied then self.WalkPlane.Size = self.WalkOriginal end
        end)
        self.WalkPlane, self.WalkOriginal, self.WalkApplied = nil, nil, nil
        self.WaterCheckedAt, self.WaterSample = nil, nil
    end
    if on and plane then
        if self.WalkPlane ~= plane then
            self.WalkPlane, self.WalkOriginal = plane, plane.Size
            self.WalkApplied = Vector3.new(plane.Size.X, plane.Size.Y + 32, plane.Size.Z)
            self.WaterCheckedAt, self.WaterSample = nil, nil
        end
        if plane.Size ~= self.WalkApplied then plane.Size = self.WalkApplied end
    end
end

task.spawn(function()
    while true do
        SafeCall(RJR.ApplyWaterWalk, RJR, Settings.WaterWalk)
        task.wait(0.2)
    end
end)

-- Use the map's actual water plane; keep underground/interior locations on their own level.
function RJR:WaterSurface()
    if self.WaterCheckedAt and tick() - self.WaterCheckedAt < 1 then return self.WaterY, self.WaterPlane end
    self.WaterCheckedAt = tick()
    local map = Workspace:FindFirstChild("Map")
    local plane = map and map:FindFirstChild("WaterBase-Plane")
    self.WaterPlane = plane and plane:IsA("BasePart") and plane or nil
    self.WaterY = self.WaterPlane and self.WaterPlane.Position.Y + self.WaterPlane.Size.Y * 0.5 or nil
    return self.WaterY, self.WaterPlane
end
function RJR:WaterFloor(pos)
    local surface, plane = self:WaterSurface()
    if surface and pos.Y < surface - 80 then return nil end
    if self.WaterSample and tick() - self.WaterSample.At < 0.15
        and (Vector3.new(pos.X, 0, pos.Z) - self.WaterSample.Pos).Magnitude < 12 then
        return self.WaterSample.Floor
    end
    if not self.WaterParams then
        self.WaterParams = RaycastParams.new()
        self.WaterParams.FilterType = Enum.RaycastFilterType.Exclude
        self.WaterParams.IgnoreWater = false
    end
    local excluded = {}
    for _, obj in pairs({ LocalPlayer.Character, Workspace:FindFirstChild("Characters"),
        Workspace.CurrentCamera, Workspace:FindFirstChild("_WorldOrigin") }) do
        excluded[#excluded + 1] = obj
    end
    self.WaterParams.FilterDescendantsInstances = excluded
    local top = math.max(pos.Y, surface or pos.Y) + 32
    local hit = Workspace:Raycast(Vector3.new(pos.X, top, pos.Z), Vector3.new(0, -160, 0), self.WaterParams)
    local floor
    if hit and (hit.Material == Enum.Material.Water or hit.Instance == plane) then floor = hit.Position.Y + 12 end
    self.WaterSample = { At = tick(), Pos = Vector3.new(pos.X, 0, pos.Z), Floor = floor }
    return floor
end
function RJR:SafeGoal(cf, cruise)
    if not Settings.WaterWalk then return cf end
    local surface = self:WaterSurface()
    local floor
    if cruise and surface and cf.Position.Y >= surface - 80 then floor = surface + 12
    elseif not surface or cf.Position.Y < surface + 12 then floor = self:WaterFloor(cf.Position) end
    if floor and cf.Position.Y < floor then return cf + Vector3.new(0, floor - cf.Position.Y, 0) end
    return cf
end

RJR.Mover = { MaxDt = 0.1, PullbackDist = 10 }
function RJR.Mover:GetPart()
    local part = self.Part
    if part and part.Parent == Workspace then return part end
    part = Instance.new("Part")
    part.Name = "RJRBountyTweenPart"
    part.Size = Vector3.new(1, 1, 1)
    part.Anchored = true
    part.CanCollide = false
    part.CanTouch = false
    part.CanQuery = false
    part.CastShadow = false
    part.Transparency = 1
    part.Parent = Workspace
    self.Part = part
    return part
end
function RJR.Mover:Step(deltaTime)
    local tween = self.Tween
    if not tween or tween.PlaybackState ~= Enum.PlaybackState.Playing then return end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hrp or char ~= self.Char or not hum or hum.Health <= 0 then
        tween:Cancel()
        return
    end
    local part = self:GetPart()
    if self.LastSet and (hrp.Position - self.LastSet).Magnitude > self.PullbackDist then
        part.CFrame = hrp.CFrame
    end
    local goal = self.Goal
    local cur = part.Position
    local delta = goal.Position - cur
    local dist = delta.Magnitude
    local step = self.Speed * math.min(deltaTime or (1 / 60), self.MaxDt)
    local arrived = dist <= step
    if arrived then
        part.CFrame = goal
    else
        part.CFrame = CFrame.new(cur + delta.Unit * step) * goal.Rotation
    end
    hrp.CFrame = part.CFrame
    hrp.AssemblyLinearVelocity = Vector3.zero
    hrp.AssemblyAngularVelocity = Vector3.zero
    self.LastSet = part.Position
    if arrived then
        tween.PlaybackState = Enum.PlaybackState.Completed
        tween:Cancel()
    end
end
function RJR.Mover:Start(hrp, cf, speed)
    local mover = self
    local tween = { PlaybackState = Enum.PlaybackState.Playing }
    function tween:Cancel()
        if self.PlaybackState == Enum.PlaybackState.Playing then
            self.PlaybackState = Enum.PlaybackState.Cancelled
        end
        if mover.Tween == self then
            mover.Tween = nil
            if mover.Conn then
                mover.Conn:Disconnect()
                mover.Conn = nil
            end
        end
    end
    self.Tween = tween
    self.Char = LocalPlayer.Character
    self.Goal = cf
    self.Speed = speed
    self.LastSet = nil
    self:GetPart().CFrame = hrp.CFrame
    if not self.Conn then
        self.Conn = RunService.Stepped:Connect(function(_, deltaTime)
            SafeCall(mover.Step, mover, deltaTime)
        end)
    end
    return tween
end

local function MoveTo(cf, speed)
    local hrp = GetHRP(LocalPlayer)
    local hum = GetHumanoid(LocalPlayer)
    if not hrp or not hum then return end
    speed = math.max(tonumber(speed) or RJR:Speed(), 1)
    cf = RJR:SafeGoal(cf, (cf.Position - hrp.Position).Magnitude > RJR:SnapRange())
    local mover = RJR.Mover
    if ActiveTween and ActiveTween == mover.Tween and ActiveTween.PlaybackState == Enum.PlaybackState.Playing then
        mover.Goal = cf
        mover.Speed = speed
        TweenTargetPos = cf.Position
        RJR.ActiveTweenSpeed = speed
        return
    end
    StopTween()
    ActiveTween = mover:Start(hrp, cf, speed)
    TweenTargetPos = cf.Position
    RJR.ActiveTweenSpeed = speed
    NoclipStart()
end

-- Combat approach is intentionally centered on the target HumanoidRootPart;
-- no random ring offset, so melee and skill casts start from the target's middle.
local function RandomOffset()
    return Vector3.zero
end

local HopActive
local ClearFlightComponents

-- Portal C destination catalog copied from the RealKid reference's Sea1/Sea2/Sea3
-- destination-position tables. These names are the Gateway ScrollingFrame button names.
-- Keep this list explicit: names are matched against RealKid Gateway button names.
local PortalIslandPositions = {
    Sea1 = {
        ["Colosseum"] = Vector3.new(-2143.413330078125, 152.07432556152344, -3025.546142578125),
        ["Desert"] = Vector3.new(1330.6829833984375, 103.55368041992188, 4489.30615234375),
        ["Fountain"] = Vector3.new(5420.33642578125, 431.0406799316406, 4396.38720703125),
        ["Jungle"] = Vector3.new(-1340.219482421875, 136.02053833007812, -101.37421417236328),
        ["Marine Fortress"] = Vector3.new(-5180.23828125, 281.34344482421875, 4383.03173828125),
        ["Middle Town"] = Vector3.new(-703.16748046875, 9.551887512207031, 1575.1864013671875),
        ["Pirate Village"] = Vector3.new(-807.662109375, 27.802051544189453, 4119.30126953125),
        ["Prison"] = Vector3.new(5270.5693359375, 163.5084686279297, 844.7282104492188),
        ["Sky"] = Vector3.new(-4808.76904296875, 721.3263549804688, -2668.81787109375),
        ["Snow"] = Vector3.new(1394.4639892578125, 39.04488754272461, -1321.6390380859375),
        ["Starter Island"] = Vector3.new(1038.2996826171875, 112.13650512695312, 1287.83447265625),
        ["Starter Marine"] = Vector3.new(-3096.519287109375, 231.4435577392578, 2087.519287109375),
        ["Underwater"] = Vector3.new(61147.9765625, 20.57084083557129, 1366.098388671875),
        ["Upper Sky"] = Vector3.new(-7950.03662109375, 5815.6845703125, -1968.33740234375),
        ["Volcano"] = Vector3.new(-5513.978515625, 64.49431610107422, 8577.400390625)
    },
    Sea2 = {
        ["Cafe"] = Vector3.new(-382, 74, 356),
        ["Colosseum"] = Vector3.new(-1836, 46, 1642),
        ["Dark Arena"] = Vector3.new(3948, 13, -3479),
        ["Docks 1"] = Vector3.new(-923, 8, 1810),
        ["Docks 2"] = Vector3.new(-13, 39, 2708),
        ["Docks 3"] = Vector3.new(-1944, 9, -2594),
        ["Docks 4"] = Vector3.new(-5798, 1, -5021),
        ["Doghouse"] = Vector3.new(-1984, 125, -82),
        ["Graveyard"] = Vector3.new(-5710, 126, -775),
        ["Haunted Ship"] = Vector3.new(937, 125, 32879),
        ["Lab"] = Vector3.new(-5542, 335, -5924),
        ["Lava"] = Vector3.new(-5280, 7, -5618),
        ["Mansion"] = Vector3.new(-494, 339, 593),
        ["Raid"] = Vector3.new(-6503, 251, -4495),
        ["Remote"] = Vector3.new(4766, 8, 2911),
        ["Skull"] = Vector3.new(-2956.243408203125, 123.39932250976562, -9981.0693359375),
        ["Snow"] = Vector3.new(1210, 429, -4663),
        ["Winter Castle"] = Vector3.new(5544.7177734375, 60.13938522338867, -6359.0888671875)
    },
    Sea3 = {
        ["Cake Land"] = Vector3.new(-2098.970458984375, 76.39494323730469, -12128.359375),
        ["Chocolate Land"] = Vector3.new(379.1396179199219, 130.20599365234375, -12720.83984375),
        ["Great Tree"] = Vector3.new(4345.09375, 575.0524291992188, -6159.00439453125),
        ["Haunted Castle"] = Vector3.new(-9515.0009765625, 149.1887664794922, 5534.05029296875),
        ["Hydra Arena"] = Vector3.new(5020.94580078125, 174.08645629882812, -2011.18505859375),
        ["Hydra Town"] = Vector3.new(5288.62158203125, 1011.6527709960938, 392.4296875),
        ["Ice Cream Land"] = Vector3.new(-917.5485229492188, 63.36414337158203, -10858.6962890625),
        ["Peanut Land"] = Vector3.new(-2037.8001708984375, 13.651118278503418, -9948.2021484375),
        ["Port"] = Vector3.new(-342.4343566894531, 23.8315486907959, 5547.345703125),
        ["Sea Castle"] = Vector3.new(-5502.1787109375, 323.6708984375, -2863.461669921875),
        ["Tiki Outpost"] = Vector3.new(-16456.462890625, 530.251953125, 436.2318115234375),
        ["Turtle Center"] = Vector3.new(-12007.9794921875, 339.1554870605469, -9178.580078125),
        ["Turtle Entrance"] = Vector3.new(-10163.96484375, 340.290283203125, -8320.767578125),
        ["Turtle Mansion"] = Vector3.new(-12538.421875, 339.3935852050781, -7817.07080078125),
        ["Turtle Mountain"] = Vector3.new(-12856.61328125, 852.7536010742188, -10715.23046875)
    }
}

local function GetPortalSeaKey()
    local placeId = game.PlaceId
    if placeId == 2753915549 or placeId == 85211729168715 then
        return "Sea1"
    elseif placeId == 4442272183 or placeId == 79091703265657 then
        return "Sea2"
    elseif placeId == 7449423635 or placeId == 100117331123089 then
        return "Sea3"
    end
    return nil
end

GetNearestPortalIslandDistance = function(position)
    if typeof(position) ~= "Vector3" then return nil end
    local seaKey = GetPortalSeaKey()
    local islands = seaKey and PortalIslandPositions[seaKey]
    if not islands then return nil end

    local bestDistance = math.huge
    local bestName = nil
    for islandName, islandPosition in pairs(islands) do
        local distance = (position - islandPosition).Magnitude
        if distance < bestDistance then
            bestDistance = distance
            bestName = islandName
        end
    end
    if bestDistance == math.huge then return nil end
    return bestDistance, bestName
end

local PortalTravel = {
    Active = false,
    WaitingForCooldown = false,
    WaitingTarget = nil,
    WaitingRoot = nil,
    WaitingCharacter = nil,
    EquipPending = false,
    WaitToken = 0,
    NextCooldownCheck = 0,
    DestinationName = nil,
    SavedMovement = nil,
    LockConnection = nil,
    LastStatus = "Idle",
    LastLogAt = 0,
    InputAttempts = 0
}

PortalTravel.SetStatus = function(message)
    PortalTravel.LastStatus = tostring(message)
    if PortalTravel.LastLoggedStatus ~= PortalTravel.LastStatus
        or tick() - (PortalTravel.LastLogAt or 0) >= 3 then
        PortalTravel.LastLoggedStatus = PortalTravel.LastStatus
        PortalTravel.LastLogAt = tick()
        warn("[Auto Bounty Portal] " .. PortalTravel.LastStatus)
    end
end

-- Keep implementation helpers scoped so the large main chunk does not gain
-- extra long-lived locals beyond the original Auto Bounty script.
local TryPortalShortcut
do
local function GetPortalTool()
    local char = LocalPlayer.Character
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    local tool = char and char:FindFirstChild("Portal-Portal")
    if tool and tool:IsA("Tool") then return tool end
    tool = backpack and backpack:FindFirstChild("Portal-Portal")
    if tool and tool:IsA("Tool") then return tool end
    return nil
end

-- Use the same UI discovery and readiness rules as Auto Bounty's normal
-- skill rotation. This supports both the classic Main.Skills layout and the
-- newer Main.SkillsLayer layout, which only displays the currently equipped tool.
local PortalSkillHeldTool = nil
local PortalSkillHeldAt = 0

local function GetPortalSkillUI()
    local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
        or LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local main = playerGui and playerGui:FindFirstChild("Main")
    return main and (main:FindFirstChild("Skills") or main:FindFirstChild("SkillsLayer"))
end

local function GetPortalSkillHolder(ui, tool)
    if not ui or not tool then return nil end

    if ui.Name == "SkillsLayer" then
        local char = LocalPlayer.Character
        local held = char and char:FindFirstChildOfClass("Tool")
        if PortalSkillHeldTool ~= held then
            PortalSkillHeldTool = held
            PortalSkillHeldAt = tick()
        end
        -- Match Auto Bounty's 0.15s UI refresh grace after equipping a tool.
        if held ~= tool or tick() - PortalSkillHeldAt < 0.15 then
            return nil
        end
        local panel = ui:FindFirstChild("Panel")
        return panel and panel:FindFirstChild("SkillList") or nil
    end

    local holder = ui:FindFirstChild(tool.Name)
    if holder then return holder end

    -- Same ToolTip-based lookup and partial-name fallback as FindSkillHolder().
    local char = LocalPlayer.Character
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    local loose = nil
    for _, child in ipairs(ui:GetChildren()) do
        local name = child.Name
        local item = (char and char:FindFirstChild(name))
            or (backpack and backpack:FindFirstChild(name))
        if item and item:IsA("Tool") and item.ToolTip == tool.ToolTip then
            return child
        end
        if not loose and #name >= 4
            and (string.find(tool.Name, name, 1, true)
                or string.find(name, tool.Name, 1, true)) then
            loose = child
        end
    end
    return loose
end

local function GetPortalCSkillFrame()
    local portalTool = GetPortalTool()
    if not portalTool then return nil end
    local ui = GetPortalSkillUI()
    if not ui then return nil end
    local holder = GetPortalSkillHolder(ui, portalTool)
    if not holder then return nil end
    local frame = holder:FindFirstChild("C")
    if frame and frame:IsA("Frame") then return frame end
    return nil
end

local function GetPortalCCooldown()
    local cSkill = GetPortalCSkillFrame()
    return cSkill and cSkill:FindFirstChild("Cooldown") or nil
end

local function IsPortalCReady()
    local cSkill = GetPortalCSkillFrame()
    if not cSkill then return false end

    -- Keep this byte-for-byte equivalent in behavior to SkillFrameReady()
    -- used by GetSkillState() for the configured Auto Bounty skills.
    local title = cSkill:FindFirstChild("Title")
    local cooldown = cSkill:FindFirstChild("Cooldown")
    if not title or not cooldown then return false end
    local titleWhite = title.TextColor3 == Color3.new(1, 1, 1)
    local cooldownEmpty = cooldown.Size == UDim2.new(0, 0, 1, -1)
        or cooldown.Size == UDim2.new(1, 0, 1, -1)
    return titleWhite and cooldownEmpty
end

local function ClearPortalCooldownWait()
    if not PortalTravel.WaitingForCooldown and not PortalTravel.EquipPending then return end
    PortalTravel.WaitToken += 1
    PortalTravel.WaitingForCooldown = false
    PortalTravel.WaitingTarget = nil
    PortalTravel.WaitingRoot = nil
    PortalTravel.WaitingCharacter = nil
    PortalTravel.EquipPending = false
    PortalTravel.NextCooldownCheck = 0
end
PortalTravel.ClearCooldownWait = ClearPortalCooldownWait

local function GetPortalGatewayUI()
    local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
        or LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local main = playerGui and playerGui:FindFirstChild("Main")
    local gateway = main and main:FindFirstChild("Gateway")
    local content = gateway and gateway:FindFirstChild("MainContent")
    local scrolling = content and content:FindFirstChild("ScrollingFrame")
    return gateway, scrolling
end

local IsPortalJobCurrent

local function WaitForPortalGatewayUI(targetPlayer, targetRoot, character, timeout)
    -- Before the C key, RealKid only needs the Gateway frame itself. The
    -- MainContent/ScrollingFrame can be populated after Gateway becomes visible.
    local deadline = tick() + (timeout or 3)
    repeat
        if not IsPortalJobCurrent(targetPlayer, targetRoot, character) then
            return nil, nil
        end
        local gateway, scrolling = GetPortalGatewayUI()
        if gateway then return gateway, scrolling end
        task.wait(0.05)
    until tick() >= deadline
    return nil, nil
end

-- Match RealKid's actual input path (VirtualInputManager + KeyCode.C), but
-- always release the key and fall back to executor key input if VIM errors.
local function SendPortalCInput()
    local key = Enum.KeyCode.C
    local pressed = false
    local ok, err = pcall(function()
        VirtualInputManager:SendKeyEvent(true, key, false, game)
        pressed = true
        task.wait(0.08)
        VirtualInputManager:SendKeyEvent(false, key, false, game)
        pressed = false
    end)
    if pressed then
        pcall(function() VirtualInputManager:SendKeyEvent(false, key, false, game) end)
    end
    if ok then return true end

    local fallbackOk = false
    if type(keypress) == "function" and type(keyrelease) == "function" then
        fallbackOk = pcall(function()
            keypress(0x43)
            task.wait(0.08)
            keyrelease(0x43)
        end)
        pcall(keyrelease, 0x43)
    end
    if fallbackOk then return true end
    return false, tostring(err)
end

local function FindPortalGatewayButton(scrolling, destinationName)
    if not scrolling then return nil end
    local direct = scrolling:FindFirstChild(destinationName, true)
    if direct and direct:IsA("GuiButton") then return direct end
    -- Some Gateway revisions wrap buttons in extra frames or rename the
    -- button while retaining the destination in its visible TextLabel.
    for _, item in ipairs(scrolling:GetDescendants()) do
        if item:IsA("GuiButton") then
            if item.Name == destinationName then return item end
            for _, child in ipairs(item:GetDescendants()) do
                if child:IsA("TextLabel") and child.Text == destinationName then
                    return item
                end
            end
        end
    end
    return nil
end

local function SetPortalMovementLock(enabled)
    if enabled then
        if PortalTravel.SavedMovement then return true end
        local char = LocalPlayer.Character
        local hum = GetHumanoid(LocalPlayer)
        if not char or not hum then return false end

        PortalTravel.SavedMovement = {
            Character = char,
            Humanoid = hum,
            WalkSpeed = hum.WalkSpeed,
            JumpPower = hum.JumpPower,
            JumpHeight = hum.JumpHeight,
            AutoRotate = hum.AutoRotate
        }

        local function holdStill()
            if not PortalTravel.Active then return end
            if LocalPlayer.Character ~= char or not hum.Parent or hum.Health <= 0 then return end
            pcall(function()
                hum.WalkSpeed = 0
                hum.JumpPower = 0
                hum.JumpHeight = 0
                hum.AutoRotate = false
                hum:Move(Vector3.zero, false)
            end)
            local root = GetHRP(LocalPlayer)
            if root then
                root.AssemblyLinearVelocity = Vector3.zero
                root.AssemblyAngularVelocity = Vector3.zero
            end
        end

        holdStill()
        if PortalTravel.LockConnection then
            PortalTravel.LockConnection:Disconnect()
            PortalTravel.LockConnection = nil
        end
        PortalTravel.LockConnection = RunService.Heartbeat:Connect(holdStill)
        return true
    end

    if PortalTravel.LockConnection then
        PortalTravel.LockConnection:Disconnect()
        PortalTravel.LockConnection = nil
    end
    local saved = PortalTravel.SavedMovement
    PortalTravel.SavedMovement = nil
    if saved and saved.Character == LocalPlayer.Character
        and saved.Humanoid and saved.Humanoid.Parent then
        pcall(function()
            saved.Humanoid.WalkSpeed = saved.WalkSpeed
            saved.Humanoid.JumpPower = saved.JumpPower
            saved.Humanoid.JumpHeight = saved.JumpHeight
            saved.Humanoid.AutoRotate = saved.AutoRotate
        end)
    end
    return true
end

IsPortalJobCurrent = function(targetPlayer, targetRoot, character)
    local myRoot = GetHRP(LocalPlayer)
    return Settings.AutoBounty
        and CurrentTarget == targetPlayer
        and targetPlayer ~= nil
        and targetPlayer.Parent == Players
        and targetPlayer.Character == character
        and targetRoot ~= nil
        and targetRoot.Parent == character
        and myRoot ~= nil
        and not IsTargetPortalEscape(targetRoot, myRoot)
end

local function ActivateGatewayButton(button)
    if not button or not button:IsA("GuiButton") then return false end

    -- RealKid fires every MouseButton1Click connection's Function directly.
    -- Keep that as the primary path, with Activated/firesignal fallbacks.
    local activated = false
    local signals = { button.MouseButton1Click, button.Activated }
    if type(getconnections) == "function" then
        for _, signal in ipairs(signals) do
            local ok, connections = pcall(getconnections, signal)
            if ok and type(connections) == "table" then
                for _, connection in pairs(connections) do
                    if type(connection.Function) == "function" then
                        local callOk = pcall(connection.Function)
                        activated = activated or callOk
                    end
                end
            end
        end
    end

    if not activated and type(firesignal) == "function" then
        for _, signal in ipairs(signals) do
            local ok = pcall(firesignal, signal)
            activated = activated or ok
            if activated then break end
        end
    end
    if not activated then
        local ok = pcall(function() button:Activate() end)
        activated = ok
    end
    return activated
end

TryPortalShortcut = function(targetRoot)
    if not Settings.UsePortalShortcut or PortalTravel.Active then
        if not Settings.UsePortalShortcut and PortalTravel.WaitingForCooldown then
            ClearPortalCooldownWait()
        end
        return false
    end

    local myRoot = GetHRP(LocalPlayer)
    local targetPlayer = CurrentTarget
    local targetCharacter = targetPlayer and targetPlayer.Character
    if not myRoot or not targetPlayer or not targetCharacter
        or not targetRoot or targetRoot.Parent ~= targetCharacter then
        ClearPortalCooldownWait()
        return false
    end

    local sameWaitingJob = PortalTravel.WaitingForCooldown
        and PortalTravel.WaitingTarget == targetPlayer
        and PortalTravel.WaitingRoot == targetRoot
        and PortalTravel.WaitingCharacter == targetCharacter

    local directDistance = (targetRoot.Position - myRoot.Position).Magnitude
    -- Never start C Portal if the current player has just used a long teleport.
    if IsTargetPortalEscape(targetRoot, myRoot) then
        ClearPortalCooldownWait()
        return false
    end

    -- Portal C is only useful while the target is beyond the shortcut threshold.
    -- If Auto Flee interrupted an existing cooldown wait and we are now back
    -- within 2,000 studs, cancel that stale wait so combat/equipment can resume.
    if directDistance <= 2000 then
        if PortalTravel.WaitingForCooldown or PortalTravel.EquipPending then
            ClearPortalCooldownWait()
            PortalTravel.SetStatus("Target is within 2,000 studs; cancelling Portal wait and resuming combat")
        end
        return false
    end

    local seaKey = GetPortalSeaKey()
    local islandPositions = seaKey and PortalIslandPositions[seaKey]
    if not islandPositions then
        ClearPortalCooldownWait()
        PortalTravel.SetStatus("Not started: could not identify current Sea")
        return false
    end

    local candidates = {}
    local targetPosition = targetRoot.Position
    for islandName, position in pairs(islandPositions) do
        local remaining = (targetPosition - position).Magnitude
        if remaining + 200 < directDistance or sameWaitingJob then
            candidates[#candidates + 1] = {
                Name = islandName,
                Position = position,
                Remaining = remaining
            }
        end
    end
    if #candidates == 0 then
        ClearPortalCooldownWait()
        PortalTravel.SetStatus("Not started: no listed island shortens the route enough")
        return false
    end

    table.sort(candidates, function(a, b)
        return a.Remaining < b.Remaining
    end)

    local portalTool = GetPortalTool()
    if not portalTool then
        ClearPortalCooldownWait()
        PortalTravel.SetStatus("Not started: Portal-Portal tool not found in Character/Backpack")
        return false
    end

    if not sameWaitingJob then
        ClearPortalCooldownWait()
        PortalTravel.WaitToken += 1
        PortalTravel.WaitingForCooldown = true
        PortalTravel.WaitingTarget = targetPlayer
        PortalTravel.WaitingRoot = targetRoot
        PortalTravel.WaitingCharacter = targetCharacter
        PortalTravel.NextCooldownCheck = 0
        PortalTravel.SetStatus("Holding Portal; approaching target while checking C cooldown")
    end

    -- Equip Portal as soon as a long-distance target is selected. While C is
    -- cooling down, ChaseStep continues its normal flight toward the target.
    if portalTool.Parent ~= LocalPlayer.Character then
        if not PortalTravel.EquipPending then
            PortalTravel.EquipPending = true
            local waitToken = PortalTravel.WaitToken
            task.spawn(function()
                local hum = GetHumanoid(LocalPlayer)
                if hum and hum.Health > 0 and portalTool.Parent ~= LocalPlayer.Character then
                    pcall(function() hum:EquipTool(portalTool) end)
                end

                local equipDeadline = tick() + 1.5
                while tick() < equipDeadline
                    and waitToken == PortalTravel.WaitToken
                    and PortalTravel.WaitingForCooldown
                    and PortalTravel.WaitingTarget == targetPlayer
                    and portalTool.Parent ~= LocalPlayer.Character do
                    task.wait(0.05)
                end

                if waitToken == PortalTravel.WaitToken then
                    PortalTravel.EquipPending = false
                    if portalTool.Parent ~= LocalPlayer.Character then
                        PortalTravel.SetStatus("Portal equip pending; continuing toward target")
                    end
                end
            end)
        end
        return false
    end

    -- No fixed post-use delay: the game's own C cooldown UI is the only gate.
    if tick() < PortalTravel.NextCooldownCheck then return false end
    PortalTravel.NextCooldownCheck = tick() + 0.12
    if not IsPortalCReady() then
        return false
    end

    ClearPortalCooldownWait()
    PortalTravel.Active = true
    PortalTravel.DestinationName = nil
    PortalTravel.InputAttempts = 0
    PortalTravel.SetStatus(string.format("Preparing C Portal (%s, %.0f studs)", seaKey, directDistance))
    StopTween()
    NoclipStop()
    SetCollide()

    -- Do not set WalkSpeed/JumpPower to zero before sending C. RealKid's
    -- sequence first stops its mover, equips Portal, then sends C; the hard
    -- movement lock is applied only after Gateway has opened successfully.
    task.spawn(function()
        local gateway = nil
        local chosen = nil
        local arrived = false
        local lockApplied = false
        local ok, err = pcall(function()
            if not IsPortalJobCurrent(targetPlayer, targetRoot, targetCharacter) then
                PortalTravel.SetStatus("Cancelled: target changed before Portal input")
                return
            end

            local hum = GetHumanoid(LocalPlayer)
            if not hum or hum.Health <= 0 then
                PortalTravel.SetStatus("Cancelled: local Humanoid unavailable")
                return
            end

            -- RealKid equips the Portal tool before sending C and gives the
            -- equip operation a short settle time. Mirror that exact order.
            if portalTool.Parent ~= LocalPlayer.Character then
                hum:EquipTool(portalTool)
                local equipDeadline = tick() + 1.5
                while tick() < equipDeadline and portalTool.Parent ~= LocalPlayer.Character do
                    if not IsPortalJobCurrent(targetPlayer, targetRoot, targetCharacter) then
                        PortalTravel.SetStatus("Cancelled while equipping Portal")
                        return
                    end
                    task.wait(0.05)
                end
            end
            if portalTool.Parent ~= LocalPlayer.Character then
                PortalTravel.SetStatus("Failed: Portal tool did not equip")
                return
            end
            task.wait(0.15)

            -- Match RealKid's order: resolve Gateway first, tap C, wait for
            -- Gateway.Visible, and only then resolve MainContent/ScrollingFrame.
            local scrolling
            gateway, scrolling = WaitForPortalGatewayUI(
                targetPlayer, targetRoot, targetCharacter, 3
            )
            if not gateway then
                PortalTravel.SetStatus("Failed: PlayerGui.Main.Gateway frame missing before C input")
                return
            end

            local cooldownWidget = GetPortalCCooldown()
            if not cooldownWidget then
                PortalTravel.SetStatus("Portal C UI was not found after equipping; attempting the skill only after UI refresh")
                local uiDeadline = tick() + 1.0
                repeat
                    task.wait(0.05)
                    cooldownWidget = GetPortalCCooldown()
                until cooldownWidget or tick() >= uiDeadline
            end
            if not cooldownWidget then
                PortalTravel.SetStatus("Failed: Portal C slot not detected in Skills/SkillsLayer")
                return
            end

            -- The skill UI is the single source of truth for C readiness.
            -- The key is sent only after the same ready-state test as Auto Bounty skills.
            -- The old build interpreted Cooldown.Size.X as a hard block and
            -- returned without pressing C. RealKid does not gate Fn_gate this
            -- way. Attempt the actual C key and use Gateway.Visible as proof.
            local gatewayWasOpen = gateway.Visible == true
            if not gatewayWasOpen then
                local attempt = 0
                local maxAttempts = 3
                local inputDeadline = tick() + 2.5
                repeat
                    if not IsPortalJobCurrent(targetPlayer, targetRoot, targetCharacter) then
                        PortalTravel.SetStatus("Cancelled while waiting for Gateway")
                        return
                    end

                    attempt += 1
                    PortalTravel.InputAttempts = attempt
                    local inputOk, inputErr = SendPortalCInput()
                    if not inputOk then
                        PortalTravel.SetStatus("C input API failed: " .. tostring(inputErr))
                    else
                        PortalTravel.SetStatus(string.format("C key sent (%d/%d); waiting for Gateway", attempt, maxAttempts))
                    end

                    local confirmDeadline = math.min(tick() + 0.5, inputDeadline)
                    repeat
                        if gateway.Visible then break end
                        if not IsPortalJobCurrent(targetPlayer, targetRoot, targetCharacter) then
                            PortalTravel.SetStatus("Cancelled while Gateway was opening")
                            return
                        end
                        task.wait(0.05)
                        local latestGateway, latestScrolling = GetPortalGatewayUI()
                        if latestGateway then gateway = latestGateway end
                        if latestScrolling then scrolling = latestScrolling end
                    until tick() >= confirmDeadline

                    if gateway.Visible then break end
                until attempt >= maxAttempts or tick() >= inputDeadline
            end

            if not gateway or not gateway.Visible then
                PortalTravel.SetStatus("Failed: C was sent but Gateway did not open; check C mastery/cooldown")
                return
            end

            local scrollingDeadline = tick() + 3
            repeat
                local latestGateway, latestScrolling = GetPortalGatewayUI()
                if latestGateway then gateway = latestGateway end
                if latestScrolling then scrolling = latestScrolling end
                if scrolling then break end
                if not IsPortalJobCurrent(targetPlayer, targetRoot, targetCharacter) then
                    PortalTravel.SetStatus("Cancelled while Gateway list was loading")
                    return
                end
                task.wait(0.05)
            until tick() >= scrollingDeadline
            if not scrolling then
                PortalTravel.SetStatus("Failed: Gateway opened, but MainContent.ScrollingFrame did not load")
                return
            end

            -- Now freeze the character for the entire island selection/warp.
            if not SetPortalMovementLock(true) then
                PortalTravel.SetStatus("Failed: could not apply movement lock")
                return
            end
            lockApplied = true
            PortalTravel.SetStatus("Gateway opened; selecting nearest useful island")

            -- Re-resolve the scrolling frame after opening, as Gateway may
            -- rebuild its contents when it becomes visible.
            local latestGateway, latestScrolling = GetPortalGatewayUI()
            if latestGateway then gateway = latestGateway end
            if latestScrolling then scrolling = latestScrolling end

            local listDeadline = tick() + 2.5
            while tick() < listDeadline and not chosen do
                if not IsPortalJobCurrent(targetPlayer, targetRoot, targetCharacter) then
                    PortalTravel.SetStatus("Cancelled while selecting island")
                    return
                end
                if not scrolling or not scrolling.Parent then
                    local g, sc = GetPortalGatewayUI()
                    if g then gateway = g end
                    if sc then scrolling = sc end
                end
                if scrolling then
                    for _, candidate in ipairs(candidates) do
                        local button = FindPortalGatewayButton(scrolling, candidate.Name)
                        if button and ActivateGatewayButton(button) then
                            chosen = candidate
                            break
                        end
                    end
                end
                if not chosen then task.wait(0.05) end
            end
            if not chosen then
                PortalTravel.SetStatus("Failed: Gateway opened but no matching island button was found")
                return
            end

            PortalTravel.DestinationName = chosen.Name
            PortalTravel.SetStatus("Selected island: " .. chosen.Name .. "; waiting for arrival")

            -- Keep the movement lock active until the character is actually
            -- at the selected island; only then resume target chase.
            local arrivalDeadline = tick() + 20
            while tick() < arrivalDeadline do
                if not IsPortalJobCurrent(targetPlayer, targetRoot, targetCharacter) then
                    PortalTravel.SetStatus("Cancelled during island teleport")
                    return
                end
                local currentRoot = GetHRP(LocalPlayer)
                if currentRoot then
                    local delta = currentRoot.Position - chosen.Position
                    local horizontal = Vector3.new(delta.X, 0, delta.Z).Magnitude
                    if horizontal <= 250 and math.abs(delta.Y) <= 700 then
                        arrived = true
                        PortalTravel.SetStatus("Arrived at " .. chosen.Name .. "; resuming target chase")
                        break
                    end
                end
                task.wait(0.1)
            end
            if not arrived then
                PortalTravel.SetStatus("Timed out waiting to arrive at " .. chosen.Name)
            end
        end)

        if lockApplied or PortalTravel.SavedMovement then
            PortalTravel.SetMovementLock(false)
        end
        PortalTravel.Active = false
        PortalTravel.DestinationName = nil
        if not ok then
            PortalTravel.SetStatus("Runtime error: " .. tostring(err))
            LastCaughtError = "[Portal C] " .. tostring(err)
        end
        ChaseSample = nil
    end)

    return true
end

PortalTravel.SetMovementLock = SetPortalMovementLock
end

local function ChaseStep()
    local myHRP = GetHRP(LocalPlayer)
    local myHum = GetHumanoid(LocalPlayer)
    if not myHRP or not myHum or myHum.Health <= 0 then
        StopTween()
        NoclipStop()
        return
    end

    local targetCharacter = CurrentTarget and CurrentTarget.Character
    local targetRoot = targetCharacter
        and targetCharacter:FindFirstChild("HumanoidRootPart")
    if not targetRoot and CurrentTargetRoot
        and CurrentTargetRoot.Parent == targetCharacter then
        targetRoot = CurrentTargetRoot
    end
    if not targetRoot or not targetRoot.Parent then
        if PortalTravel.WaitingForCooldown then
            PortalTravel.ClearCooldownWait()
        end
        StopTween()
        NoclipStop()
        ChaseSample = nil
        return
    end
    CurrentTargetRoot = targetRoot
    CurrentTargetCharacter = targetRoot.Parent
    Aim.Part = targetRoot
    Aim.Pos = targetRoot.CFrame

    -- Stop chasing a target immediately after a large position jump.
    if IsTargetPortalEscape(targetRoot, myHRP) then
        if PortalTravel.WaitingForCooldown then
            PortalTravel.ClearCooldownWait()
        end
        StopTween()
        NoclipStop()
        ChaseSample = nil
        return
    end

    if Aim.SoruActive then return end

    if PortalTravel.Active then
        StopTween()
        NoclipStop()
        return
    end

    if FleeActive or RJR.VEscapeActive or HopActive() then
        StopTween()
        NoclipStop()
        return
    end

    local targetPos = targetRoot.Position
    local now = tick()
    if not ChaseSample or now - ChaseSample.t >= RJR.SampleInterval then
        ChaseSample = { pos = targetPos, t = now }
    end

    if TryPortalShortcut(targetRoot) then return end
    -- Move to the live HumanoidRootPart center, not a ring/side offset or a lead point.
    local centerGoal = CFrame.new(targetPos) * targetRoot.CFrame.Rotation
    MoveTo(centerGoal + RandomOffset(), RJR:Speed())
end

local function StartChase()
    if ChaseActive then return end
    ChaseActive = true
    ChaseConnection = RunService.Stepped:Connect(function()
        if not Settings.AutoBounty or not ChaseActive then return end
        SafeCall(ChaseStep)
    end)
end

local function StopChase()
    ChaseActive = false
    if ChaseConnection then
        ChaseConnection:Disconnect()
        ChaseConnection = nil
    end
    StopTween()
    NoclipStop()
    SetCollide()
    ChaseSample = nil
end

local function DisconnectTargetDeathWatcher()
    if TargetDeathConnection then
        pcall(function() TargetDeathConnection:Disconnect() end)
        TargetDeathConnection = nil
    end
    if TargetHealthConnection then
        pcall(function() TargetHealthConnection:Disconnect() end)
        TargetHealthConnection = nil
    end
end

local function BindTargetDeathWatcher(plr)
    DisconnectTargetDeathWatcher()
    TargetWasDamaged = false
    local character = plr and plr.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end

    local lastHealth = humanoid.Health
    TargetHealthConnection = humanoid.HealthChanged:Connect(function(newHealth)
        newHealth = tonumber(newHealth) or lastHealth
        if newHealth < lastHealth then
            TargetWasDamaged = true
        end
        lastHealth = newHealth
    end)

    local fired = false
    TargetDeathConnection = humanoid.Died:Connect(function()
        if fired or CurrentTarget ~= plr then return end
        if plr.Parent ~= Players or plr.Character ~= character then return end
        if TimedOutTargetCharacters[character] then return end

        local lockElapsed = math.max(0, tick() - TargetLockStart)
        local lockLimit = tonumber(Settings.LockTime)
        if lockLimit and lockLimit > 0 and lockElapsed >= lockLimit then
            TimedOutTargetCharacters[character] = true
            return
        end

        -- A combat/engagement flag alone is not proof of a kill. Require an
        -- observed health reduction on this exact target character.
        if not TargetWasDamaged then return end

        fired = true
        local event = {
            Name = tostring(plr.Name),
            UserId = tonumber(plr.UserId) or 0,
            Character = character,
            BountyBefore = TargetBountyAtLock,
            LockElapsed = lockElapsed,
            LockLimit = lockLimit,
            At = tick()
        }
        if type(HandleTargetKill) == "function" then
            SafeCall(HandleTargetKill, event)
        else
            PendingTargetKillEvent = event
        end
    end)
end

local function ResetTarget()
    DisconnectTargetDeathWatcher()
    TargetWasDamaged = false
    TargetBountyAtLock = nil
    Stay.Combat = {}
    CurrentTarget = nil
    CurrentTargetRoot = nil
    CurrentTargetCharacter = nil
    CurrentTargetLastPosition = nil
    CurrentTargetLastPositionAt = nil
    UpdateAimTarget()
    ChaseSample = nil
    StopTween()
end

local function SetTarget(plr, restoreState)
    LockGuard.EnsureServerScope()
    local restoring = type(restoreState) == "table" and restoreState.Player == plr
    if not plr or (not restoring and LockGuard.IsBlacklisted(plr)) then return false end
    DisconnectTargetDeathWatcher()
    CurrentTarget = plr
    CurrentTargetCharacter = plr.Character
    local initialRoot = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
    CurrentTargetLastPosition = initialRoot and initialRoot.Position or nil
    CurrentTargetLastPositionAt = CurrentTargetLastPosition and tick() or nil
    if restoring then
        -- Restoring an X-Portal-escaped target is the same lock, not a new lock.
        -- Preserve its timer and kill evidence so target switching cannot bypass LockTime.
        TargetWasDamaged = restoreState.TargetWasDamaged == true
        TargetBountyAtLock = restoreState.TargetBountyAtLock
        TargetLockStart = tonumber(restoreState.TargetLockStart) or tick()
    else
        TargetWasDamaged = false
        LockGuard.RegisterLock(plr)
        local ownStats = LocalPlayer:FindFirstChild("leaderstats")
        local ownBounty = ownStats and ownStats:FindFirstChild("Bounty/Honor")
        TargetBountyAtLock = ownBounty and tonumber(ownBounty.Value) or nil
        TargetLockStart = tick()
    end
    Stay.Combat = {}
    Stay:UpdateEngagement(plr)
    CurrentTargetRoot = plr.Character
        and plr.Character:FindFirstChild("HumanoidRootPart") or nil
    BindTargetDeathWatcher(plr)
    ChaseSample = nil
    TargetInvalidSince = nil
    NoTargetSince = nil
    NoTargetConfirmScans = 0
    StopTween()
    return true
end

local function SuspendCurrentTarget(reason)
    local plr = CurrentTarget
    if not plr then return false end

    if not SuspendedPortalTargets[plr] then
        SuspendedPortalTargets[plr] = {
            Player = plr,
            Character = CurrentTargetCharacter or plr.Character,
            TargetWasDamaged = TargetWasDamaged,
            TargetBountyAtLock = TargetBountyAtLock,
            TargetLockStart = TargetLockStart,
            SuspendedAt = tick(),
            Reason = tostring(reason or "portal_escape")
        }
    end

    if PortalTravel.WaitingForCooldown then
        PortalTravel.ClearCooldownWait()
    end
    ResetTarget()
    TargetInvalidSince = nil
    NextTargetSwitch = 0
    return true
end

local function TryRestoreSuspendedPortalTarget()
    if PortalTravel.Active then return false end
    local myRoot = GetHRP(LocalPlayer)
    if not myRoot then return false end

    local bestPlayer, bestRecord
    local bestDistance = math.huge

    for plr, record in pairs(SuspendedPortalTargets) do
        if not plr or plr.Parent ~= Players then
            SuspendedPortalTargets[plr] = nil
        else
            local character = plr.Character
            -- If the old character died and the player respawned, do not restore
            -- the previous life as though it were the same PvP engagement.
            if character and record.Character and character ~= record.Character then
                SuspendedPortalTargets[plr] = nil
            elseif character then
                local humanoid = character:FindFirstChildOfClass("Humanoid")
                if humanoid and humanoid.Health <= 0 then
                    SuspendedPortalTargets[plr] = nil
                else
                    local root = character:FindFirstChild("HumanoidRootPart")
                    if root then
                        local distance = (root.Position - myRoot.Position).Magnitude
                        if distance <= TARGET_PORTAL_RETURN_DISTANCE
                            and distance < bestDistance
                            and select(1, EvaluateTarget(plr)) then
                            bestPlayer = plr
                            bestRecord = record
                            bestDistance = distance
                        end
                    end
                end
            end
        end
    end

    if not bestPlayer then return false end

    SuspendedPortalTargets[bestPlayer] = nil
    if PortalTravel.WaitingForCooldown then
        PortalTravel.ClearCooldownWait()
    end
    if CurrentTarget then
        ResetTarget()
    end

    local restored = SetTarget(bestPlayer, bestRecord)
    if not restored then
        SuspendedPortalTargets[bestPlayer] = bestRecord
    end
    return restored
end


local Flight = {
    Speed = 350,
    Attachment = nil,
    Velocity = nil,
    Force = nil,
    DescentTime = 0,
    DescentLastY = nil,
    DescentLastClock = nil,
    DescentHRP = nil
}
local DESCENT_ACCEL_TIME = 1.2

local function SetCharNoclip(char, enabled)
    if not char then return end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            part.CanCollide = not enabled
        end
    end
end

function ClearFlightComponents()
    for _, key in ipairs({ "Velocity", "Force", "Attachment" }) do
        local obj = Flight[key]
        if obj then
            pcall(function() obj:Destroy() end)
            Flight[key] = nil
        end
    end
    Flight.DescentTime = 0
    Flight.DescentLastY = nil
    Flight.DescentLastClock = nil
    Flight.DescentHRP = nil
end

local function SetupFlightComponents(hrp)
    if Flight.Velocity and Flight.Velocity.Parent == hrp
        and Flight.Attachment and Flight.Attachment.Parent == hrp then
        return
    end

    ClearFlightComponents()

    local att = Instance.new("Attachment")
    att.Name = "AutoBounty_FlightAttachment"
    att.Parent = hrp
    Flight.Attachment = att

    local lv = Instance.new("LinearVelocity")
    lv.Name = "AutoBounty_FlightVelocity"
    lv.MaxForce = math.huge
    lv.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
    lv.VectorVelocity = Vector3.zero
    lv.Attachment0 = att
    lv.Parent = hrp
    Flight.Velocity = lv

    local totalMass = 0
    local char = hrp.Parent
    if char then
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") and not part.Massless then
                totalMass = totalMass + part:GetMass()
            end
        end
    end

    local vf = Instance.new("VectorForce")
    vf.Name = "AutoBounty_AntiGravity"
    vf.ApplyAtCenterOfMass = true
    vf.Attachment0 = att
    vf.Force = Vector3.new(0, totalMass * Workspace.Gravity, 0)
    vf.Parent = hrp
    Flight.Force = vf
end

local function ResetDescentState()
    Flight.DescentTime = 0
    Flight.DescentLastY = nil
    Flight.DescentLastClock = nil
end

local function UpdateDescentState(hrp, descending)
    local now = os.clock()

    if not hrp then
        ResetDescentState()
        return 1
    end

    if Flight.DescentHRP ~= hrp then
        Flight.DescentHRP = hrp
        ResetDescentState()
        return 1
    end

    local lastY = Flight.DescentLastY
    local lastClock = Flight.DescentLastClock
    Flight.DescentLastY = hrp.Position.Y
    Flight.DescentLastClock = now

    if not lastY or not lastClock then return 1 end

    local dt = now - lastClock
    if dt <= 0 then return 1 end

    local dropRate = (lastY - hrp.Position.Y) / dt
    if descending and dropRate >= 5 then
        Flight.DescentTime = math.min(Flight.DescentTime + dt, DESCENT_ACCEL_TIME)
    else
        Flight.DescentTime = 0
    end

    local progress = Flight.DescentTime / DESCENT_ACCEL_TIME
    return 1 + (2.0 - 1) * (progress * progress)
end

local function FlyMoveTo(pos)
    if not pos then return end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    SetupFlightComponents(hrp)

    local dir = pos - hrp.Position
    if dir.Magnitude > 0.1 then
        local mult = UpdateDescentState(hrp, dir.Y < 0)
        if Flight.Velocity then
            Flight.Velocity.VectorVelocity = dir.Unit * Flight.Speed * mult
        end
    else
        if Flight.Velocity then
            Flight.Velocity.VectorVelocity = Vector3.zero
        end
        ResetDescentState()
    end
end

local function FlyStop()
    ResetDescentState()
    if Flight.Velocity then
        Flight.Velocity.VectorVelocity = Vector3.zero
    end
end

local function FleeUpLogic()
    pcall(function()
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not hum or not hrp or hum.Health <= 0 then return end

        SetCharNoclip(char, true)
        FlyMoveTo(hrp.Position + Vector3.new(0, 100, 0))
    end)
end

local function IsMarineTeam()
    local ok, teamName = pcall(function()
        return LocalPlayer.Team and LocalPlayer.Team.Name
    end)
    if ok and teamName == "Marines" then return true end

    local okData, dataTeam = pcall(function()
        local data = LocalPlayer:FindFirstChild("Data")
        local teamVal = data and data:FindFirstChild("Team")
        return teamVal and teamVal.Value
    end)
    return okData and dataTeam == "Marines"
end

local function IsMarineBountyRiskUI()
    local mainUI = LocalPlayer:FindFirstChild("PlayerGui") and LocalPlayer.PlayerGui:FindFirstChild("Main")
    local bottomHUD = mainUI and mainUI:FindFirstChild("BottomHUDList")
    if not bottomHUD then return false end

    local function IsActive(obj)
        if not obj then return false end
        return (not obj:IsA("GuiObject")) or obj.Visible
    end

    if IsActive(bottomHUD:FindFirstChild("CampBounty")) then return true end
    if IsActive(bottomHUD:FindFirstChild("initHonor")) then return true end

    local inCombatUI = bottomHUD:FindFirstChild("InCombat")
    local nestedHonor = inCombatUI and inCombatUI:FindFirstChild("initHonor")
    if IsActive(nestedHonor) then return true end

    return false
end

local GetCombatStatus
do
    -- The game's own signal: CommE fires ("InCombat", inCombat, noRisk) and PlayerScripts.Comm
    -- shows "⚔️In Combat⚔️" (noRisk) or "⚔️In Combat - Bounty/Honor at risk!⚔️".
    -- Plain combat must not block hopping; only bounty/honor at risk does.
    local CombatEvent = nil
    pcall(function()
        CommE.OnClientEvent:Connect(function(kind, inCombat, noRisk)
            if kind == "InCombat" then
                CombatEvent = { InCombat = inCombat == true, Risk = inCombat == true and not noRisk }
            end
        end)
    end)

    -- Fallback before the first event (script loaded mid-combat): read the label.
    -- HUD text is translated ("⚔️战斗中 - 荣誉有风险！⚔️" on zh-cn), so use the English source too.
    local Localizer = nil
    task.spawn(function()
        pcall(function() Localizer = require(ReplicatedStorage.Localization.AutoLocalizer) end)
    end)
    local RISK_WORDS = { "at risk", "风险", "風險", "リスク", "risco", "riesgo" }
    local function LabelHasRisk(label)
        local texts = { label.Text }
        if Localizer and Localizer.getSource then
            local ok, src = pcall(Localizer.getSource, label)
            if ok and type(src) == "string" then texts[2] = src end
        end
        -- Both must agree when available, so a stale source can't flag plain combat.
        local risky = true
        for _, text in ipairs(texts) do
            local lower, hit = string.lower(text), false
            for _, w in ipairs(RISK_WORDS) do
                if string.find(lower, w, 1, true) then hit = true break end
            end
            risky = risky and hit
        end
        return risky
    end

    function GetCombatStatus()
        local mainUI = LocalPlayer:FindFirstChild("PlayerGui") and LocalPlayer.PlayerGui:FindFirstChild("Main")
        local bottomHUD = mainUI and mainUI:FindFirstChild("BottomHUDList")
        local inCombatUI = bottomHUD and bottomHUD:FindFirstChild("InCombat")
        local inCombat, risk
        if CombatEvent then
            inCombat, risk = CombatEvent.InCombat, CombatEvent.Risk
        else
            inCombat = inCombatUI ~= nil and inCombatUI.Visible
            local label = inCombat and (inCombatUI:IsA("TextLabel") and inCombatUI
                or inCombatUI:FindFirstChildWhichIsA("TextLabel", true))
            risk = label and LabelHasRisk(label) or false
        end
        if risk then return "BountyAtRisk" end
        if IsMarineTeam() and IsMarineBountyRiskUI() then return "BountyAtRisk" end
        return inCombat and "InCombatNoRisk" or "NotInCombat"
    end
end

local CombatCache, CombatCacheTime = "NotInCombat", 0
local function IsBountyAtRisk()
    local now = os.clock()
    if now - CombatCacheTime >= 0.5 then
        CombatCacheTime = now
        CombatCache = GetCombatStatus()
    end
    return CombatCache == "BountyAtRisk"
end

local LockBountyKickStarted = false
local function ReadPlayerBounty()
    local stats = LocalPlayer:FindFirstChild("leaderstats")
    local value = stats and stats:FindFirstChild("Bounty/Honor")
    return value and tonumber(value.Value) or nil
end

-- Read the current game state without the 0.5s display/cache delay.
-- When the status cannot be read, fail closed and keep waiting instead of kicking early.
local function IsBountyAtRiskFresh()
    local ok, status = pcall(GetCombatStatus)
    if not ok then return true end
    return status == "BountyAtRisk"
end

local LOCK_BOUNTY_MIN_ASCEND = 2.5
local LOCK_BOUNTY_CLEAR_STABLE = 1.0

local function TriggerLockBountyKick()
    if LockBountyKickStarted or not Settings.LockBountyEnabled then return end
    LockBountyKickStarted = true

    -- Stop attacking/chasing once the configured bounty threshold is reached.
    -- Stay airborne until Honor At Risk has cleared continuously, then disconnect.
    Settings.AutoBounty = false
    StopChase()
    ResetTarget()
    StopTween()

    pcall(function()
        WindUI:Notify({
            Title = "Lock Bounty",
            Content = "Bounty target reached. Ascending and waiting for Honor At Risk to clear before disconnecting.",
            Duration = 4,
            CanClose = false
        })
    end)

    task.spawn(function()
        local ascendStarted = tick()
        local riskClearSince = nil

        while true do
            local hum = GetHumanoid(LocalPlayer)
            if hum and hum.Health > 0 then
                SafeCall(FleeUpLogic)
            end

            local atRisk = IsBountyAtRiskFresh()
            local minimumAscentDone = (tick() - ascendStarted) >= LOCK_BOUNTY_MIN_ASCEND

            if minimumAscentDone and not atRisk then
                riskClearSince = riskClearSince or tick()
                if tick() - riskClearSince >= LOCK_BOUNTY_CLEAR_STABLE then
                    break
                end
            else
                riskClearSince = nil
            end

            task.wait(0.1)
        end

        FlyStop()
        ClearFlightComponents()
        local char = LocalPlayer.Character
        if char then SetCharNoclip(char, false) end

        pcall(function()
            WindUI:Notify({
                Title = "Lock Bounty",
                Content = "Honor At Risk cleared. Disconnecting now.",
                Duration = 1,
                CanClose = false
            })
        end)
        task.wait(0.15)
        pcall(function() LocalPlayer:Kick("Bounty target reached. Honor At Risk cleared.") end)
    end)
end

task.spawn(function()
    while true do
        task.wait(0.2)
        if Settings.LockBountyEnabled and not LockBountyKickStarted then
            local currentBounty = ReadPlayerBounty()
            local targetBounty = math.max(1, tonumber(Settings.LockBountyTarget) or 3000000)
            -- At Risk alone must never trigger a kick. It is only a wait condition
            -- after the configured bounty target has actually been reached.
            if currentBounty and currentBounty >= targetBounty then
                TriggerLockBountyKick()
            end
        end
    end
end)

local HopMinPlayers, HopMaxPlayers = 1, 12
local function ApplyPlayerRange(label)
    local a, b = tostring(label):match("(%d+)%-(%d+)")
    HopMinPlayers = tonumber(a) or 1
    HopMaxPlayers = tonumber(b) or 12
end
ApplyPlayerRange(Settings.HopPlayerRange)

local HopMinBounty, HopMaxBounty = 0, 999999999
local function ApplyBountyRange(label)
    local numText = tostring(label):match("([%d%.]+%s*[Mm]?)")
    if numText then
        local num, unit = numText:match("([%d%.]+)%s*([Mm]?)")
        local value = tonumber(num) or 0
        if unit and unit:lower() == "m" then value = value * 1000000 end
        HopMinBounty = value + 1
        HopMaxBounty = 999999999
    else
        HopMinBounty = 0
        HopMaxBounty = 999999999
    end
end
ApplyBountyRange(Settings.HopBountyRange)

local function FormatNumber(n)
    local s = tostring(math.floor(tonumber(n) or 0))
    local left, num, right = s:match("^([^%d]*%d)(%d*)(.-)$")
    return left .. (num:reverse():gsub("(%d%d%d)", "%1,"):reverse()) .. right
end

local HUD = {}
local DoServerHop
local RequestManualHop
-- Forward-declare the hop state so the HUD can display it before the hop worker is defined.
local HopPhase = "idle"
local HudNoticeText = nil
local HudNoticeUntil = 0

do
local function SetupHUD()
local RE_EXECUTE_URL = "https://raw.githubusercontent.com/chunbloxkid/ChunBloxKid/refs/heads/main/autobounty.lua"
local SCRIPT_START_TICK = tick()
local envAtStart = type(getgenv) == "function" and getgenv() or nil
local StatsHttpService = game:GetService("HttpService")
local STATS_FOLDER = "AutoBountyMain"
local function SafeAccountPart(value)
    return tostring(value or "unknown"):gsub("[^%w_%-]", "_")
end
local ACCOUNT_STATS_TAG = SafeAccountPart(LocalPlayer.Name) .. "_" .. tostring(LocalPlayer.UserId or 0)
local STATS_FILE = STATS_FOLDER .. "/stats_" .. ACCOUNT_STATS_TAG .. ".json"
local STATS_FALLBACK_FILE = "AutoBountyMain_stats_" .. ACCOUNT_STATS_TAG .. ".json"

local function EnsureStatsFolder()
    if type(isfolder) == "function" and type(makefolder) == "function" then
        local ok, exists = pcall(isfolder, STATS_FOLDER)
        if not ok or not exists then pcall(makefolder, STATS_FOLDER) end
    end
end

local function ReadPersistentStats()
    if type(readfile) ~= "function" then return {} end
    local candidates = { STATS_FILE, STATS_FALLBACK_FILE }
    for _, path in ipairs(candidates) do
        local canRead = true
        if type(isfile) == "function" then
            local ok, exists = pcall(isfile, path)
            canRead = ok and exists == true
        end
        if canRead then
            local ok, raw = pcall(readfile, path)
            if ok and type(raw) == "string" and raw ~= "" then
                local decodedOk, data = pcall(function() return StatsHttpService:JSONDecode(raw) end)
                if decodedOk and type(data) == "table" then return data end
            end
        end
    end
    return {}
end

local SavedStats = ReadPersistentStats()
local envStatsAt = tonumber(envAtStart and envAtStart.AutoBountyStatsSavedAt) or 0
local fileStatsAt = tonumber(SavedStats.SavedAt) or 0
local PreferEnvStats = envStatsAt > fileStatsAt

local function PickStoredNumber(envKey, fileKey, defaultValue)
    local envValue = tonumber(envAtStart and envAtStart[envKey])
    local fileValue = tonumber(SavedStats[fileKey])
    if PreferEnvStats and envValue ~= nil then return envValue end
    if fileValue ~= nil then return fileValue end
    if envValue ~= nil then return envValue end
    return defaultValue
end

local RunTimeCarry = math.max(0, PickStoredNumber("AutoBountyRunTime", "TotalRunTime", 0))
local EarnedCarry = math.max(0, PickStoredNumber("AutoBountyEarned", "TotalEarned", 0))
local BountyBase = PickStoredNumber("AutoBountyBountyBase", "StartingBounty", nil)
local BountyPending = nil
local LastObservedBounty = PickStoredNumber("AutoBountyLastObservedBounty", "LastObservedBounty", nil)
local LastEarned = EarnedCarry
local TotalKillCount = math.max(0, math.floor(PickStoredNumber("AutoBountyTotalKills", "TotalKills", 0)))

local function GetMyBounty()
    local stats = LocalPlayer:FindFirstChild("leaderstats")
    local value = stats and stats:FindFirstChild("Bounty/Honor")
    return value and tonumber(value.Value) or nil
end

local function GetRunTime()
    return RunTimeCarry + (tick() - SCRIPT_START_TICK)
end

local function SyncStatsToEnvironment()
    if type(envAtStart) ~= "table" then return end
    envAtStart.AutoBountyRunTime = GetRunTime()
    envAtStart.AutoBountyEarned = LastEarned
    envAtStart.AutoBountyBountyBase = BountyBase
    envAtStart.AutoBountyLastObservedBounty = LastObservedBounty
    envAtStart.AutoBountyTotalKills = TotalKillCount
    envAtStart.AutoBountyStatsSavedAt = os.time()
end

local function GetBountyBase()
    local current = GetMyBounty()
    if BountyBase ~= nil then
        if LastObservedBounty == nil and current ~= nil then LastObservedBounty = current end
        return BountyBase
    end
    if not current then return nil end
    if BountyPending == current then
        BountyBase = current
        LastObservedBounty = current
        SyncStatsToEnvironment()
    else
        BountyPending = current
        return nil
    end
    return BountyBase
end

-- Track net bounty: gains add to the total, while bounty lost on death is subtracted.
local function GetEarnedBounty()
    local current = GetMyBounty()
    if not current then
        SyncStatsToEnvironment()
        return LastEarned
    end
    local base = GetBountyBase()
    if base == nil then
        SyncStatsToEnvironment()
        return LastEarned
    end

    if LastObservedBounty == nil then
        LastObservedBounty = current
    elseif current ~= LastObservedBounty then
        LastEarned = math.max(0, LastEarned + (current - LastObservedBounty))
    end
    LastObservedBounty = current
    SyncStatsToEnvironment()
    return LastEarned
end

local function PersistStats()
    SyncStatsToEnvironment()
    if type(writefile) ~= "function" then return false end
    EnsureStatsFolder()
    local payload = {
        Version = 1,
        TotalRunTime = GetRunTime(),
        TotalEarned = LastEarned,
        StartingBounty = BountyBase,
        LastObservedBounty = LastObservedBounty,
        TotalKills = TotalKillCount,
        SavedAt = os.time()
    }
    local ok, encoded = pcall(function() return StatsHttpService:JSONEncode(payload) end)
    if not ok then return false end

    local writeOk = pcall(writefile, STATS_FILE, encoded)
    if not writeOk then
        writeOk = pcall(writefile, STATS_FALLBACK_FILE, encoded)
    end
    return writeOk == true
end

local function ResetStats()
    -- Restart the carried timer and clear the accumulated net bounty.
    RunTimeCarry = 0
    SCRIPT_START_TICK = tick()
    LastEarned = 0

    -- Rebase the bounty tracker at the current in-game bounty so the next
    -- polling pass does not count pre-reset gains/losses a second time.
    local current = GetMyBounty()
    BountyBase = current
    BountyPending = current
    LastObservedBounty = current

    SyncStatsToEnvironment()
    return PersistStats()
end

local function FormatCompactBounty(value)
    value = tonumber(value) or 0
    local absolute = math.abs(value)
    local sign = value < 0 and "-" or ""
    if absolute >= 1000000 then
        return sign .. FormatBountyMillions(absolute)
    elseif absolute >= 1000 then
        return sign .. string.format("%.1fK", absolute / 1000)
    end
    return sign .. FormatNumber(absolute)
end

local function FormatRunTime(seconds)
    seconds = math.max(math.floor(tonumber(seconds) or 0), 0)
    local h = math.floor(seconds / 3600)
    local m = math.floor(seconds % 3600 / 60)
    local s = seconds % 60
    return string.format("%02d:%02d:%02d", h, m, s)
end

local function IsDiscordWebhookURL(url)
    if type(url) ~= "string" then return false end
    url = url:match("^%s*(.-)%s*$") or ""
    if #url < 40 or #url > 500 then return false end
    return url:match("^https://discord%.com/api/webhooks/") ~= nil
        or url:match("^https://discordapp%.com/api/webhooks/") ~= nil
end

local function GetWebhookRequestFunction()
    if type(request) == "function" then return request end
    if type(http_request) == "function" then return http_request end
    if type(syn) == "table" and type(syn.request) == "function" then return syn.request end
    if type(http) == "table" and type(http.request) == "function" then return http.request end
    if type(fluxus) == "table" and type(fluxus.request) == "function" then return fluxus.request end
    return nil
end

local function SendDiscordWebhook(url, payload)
    url = type(url) == "string" and (url:match("^%s*(.-)%s*$") or "") or ""
    if not IsDiscordWebhookURL(url) then
        return false, "Webhook URL không hợp lệ. Hãy nhập URL Discord webhook đầy đủ."
    end

    local requestFunction = GetWebhookRequestFunction()
    if type(requestFunction) ~= "function" then
        return false, "Executor không hỗ trợ request/http_request/syn.request."
    end

    local encodedOK, body = pcall(function()
        return StatsHttpService:JSONEncode(payload)
    end)
    if not encodedOK then return false, "Không thể tạo JSON: " .. tostring(body) end

    local requestOK, response = pcall(requestFunction, {
        Url = url,
        Method = "POST",
        Headers = { ["Content-Type"] = "application/json" },
        Body = body
    })
    if not requestOK then return false, tostring(response) end
    if type(response) == "table" then
        if response.Success == false then
            return false, tostring(response.StatusMessage or response.Body or "Discord webhook request failed")
        end
        local status = tonumber(response.StatusCode or response.status_code or response.Status)
        if status and (status < 200 or status >= 300) then
            return false, "HTTP " .. tostring(status) .. ": " .. tostring(response.Body or response.StatusMessage or "")
        end
    end
    return true
end

local function MakeWebhookTimestamp()
    return os.date("!%Y-%m-%dT%H:%M:%SZ")
end

local function FormatWebhookBounty(value)
    value = tonumber(value) or 0
    local absolute = math.abs(value)
    local sign = value < 0 and "-" or ""
    if absolute >= 1000000 then
        return sign .. string.format("%.1fM", absolute / 1000000)
    elseif absolute >= 1000 then
        return sign .. string.format("%.1fK", absolute / 1000)
    end
    return sign .. FormatNumber(absolute)
end

local function WebhookCodeBlock(value)
    local safe = tostring(value == nil and "-" or value)
    return "```\n" .. safe .. "\n```"
end

local function BuildKillWebhookPayload(event, bountyEarned)
    local currentBounty = GetMyBounty() or 0
    local totalEarned = GetEarnedBounty()
    local embed = {
        title = "Chun Blox Kid",
        color = 0x6658F5,
        fields = {
            { name = "Target", value = WebhookCodeBlock(event.Name or "Unknown"), inline = false },
            { name = "Bounty Earned", value = WebhookCodeBlock(FormatWebhookBounty(bountyEarned)), inline = true },
            { name = "Total Earned", value = WebhookCodeBlock(FormatWebhookBounty(totalEarned)), inline = true },
            { name = "Current Bounty", value = WebhookCodeBlock(FormatWebhookBounty(currentBounty)), inline = true },
            { name = "Total Kill", value = WebhookCodeBlock(TotalKillCount), inline = true },
            { name = "Hunter", value = WebhookCodeBlock(LocalPlayer.Name), inline = false }
        },
        footer = { text = "Chun Blox Kid | " .. os.date("%H:%M:%S %d/%m/%Y") },
        timestamp = MakeWebhookTimestamp()
    }
    return {
        username = "Chun Blox Kid",
        allowed_mentions = { parse = {} },
        embeds = { embed }
    }
end

-- Deduplicate by the actual character model, not only by player name: the same
-- character can trigger more than one Died callback, while a later respawn is a new kill.
local ProcessedKillCharacters = setmetatable({}, { __mode = "k" })
local LastFallbackKillByUser = {}

local function HandleConfirmedTargetKill(event)
    if type(event) ~= "table" or event.IsTest == true then return end
    if event.LockElapsed and event.LockLimit and event.LockElapsed >= event.LockLimit then return end

    local character = event.Character
    if character then
        if TimedOutTargetCharacters[character] or ProcessedKillCharacters[character] then return end
        ProcessedKillCharacters[character] = true
    else
        local userKey = tostring(event.UserId or event.Name or "unknown")
        local now = tick()
        local previous = LastFallbackKillByUser[userKey]
        if previous and now - previous < 3 then return end
        LastFallbackKillByUser[userKey] = now
    end

    task.spawn(function()
        -- Give Blox Fruits time to replicate the bounty reward after Humanoid.Died.
        local afterBounty = GetMyBounty()
        for _ = 1, 10 do
            if event.BountyBefore and afterBounty and afterBounty > event.BountyBefore then break end
            task.wait(0.3)
            afterBounty = GetMyBounty()
        end

        -- A target can time out while the bounty reward is still replicating.
        -- Re-check the timeout marker after the wait to prevent a delayed false alert.
        if character and TimedOutTargetCharacters[character] then return end
        if event.LockElapsed and event.LockLimit and event.LockElapsed >= event.LockLimit then return end

        -- Do not count disconnects, despawns, timeouts, or deaths without a
        -- replicated bounty increase as a confirmed bounty kill.
        if not event.BountyBefore or not afterBounty or afterBounty <= event.BountyBefore then
            return
        end
        local bountyEarned = afterBounty - event.BountyBefore
        if bountyEarned <= 0 then return end

        TotalKillCount += 1
        GetEarnedBounty()
        PersistStats()
        local payload = BuildKillWebhookPayload(event, bountyEarned)

        -- Owner notifications do not depend on the user's toggle or webhook URL.
        if IsDiscordWebhookURL(OWNER_WEBHOOK_URL) then
            local ownerOK, ownerErr = SendDiscordWebhook(OWNER_WEBHOOK_URL, payload)
            if not ownerOK then warn("[Chun Blox Kid] Owner webhook failed: " .. tostring(ownerErr)) end
        end

        -- User webhook is independently controlled from the Webhooks tab.
        local userURL = type(Settings.UserWebhookURL) == "string"
            and (Settings.UserWebhookURL:match("^%s*(.-)%s*$") or "") or ""
        local ownerURL = type(OWNER_WEBHOOK_URL) == "string"
            and (OWNER_WEBHOOK_URL:match("^%s*(.-)%s*$") or "") or ""
        if Settings.UserWebhookEnabled == true and IsDiscordWebhookURL(userURL)
            and userURL ~= ownerURL then
            local userOK, userErr = SendDiscordWebhook(userURL, payload)
            if not userOK then warn("[Chun Blox Kid] User webhook failed: " .. tostring(userErr)) end
        end
    end)
end

HandleTargetKill = HandleConfirmedTargetKill
if PendingTargetKillEvent then
    local pending = PendingTargetKillEvent
    PendingTargetKillEvent = nil
    HandleConfirmedTargetKill(pending)
end

function HUD.SendTestWebhook()
    local url = Settings.UserWebhookURL
    if not IsDiscordWebhookURL(url) then
        pcall(function()
            WindUI:Notify({
                Title = "Chun Blox Kid",
                Content = "Hãy nhập URL Discord webhook hợp lệ trước khi test.",
                Duration = 4
            })
        end)
        return false
    end

    task.spawn(function()
        local payload = {
            username = "Chun Blox Kid",
            allowed_mentions = { parse = {} },
            embeds = {{
                title = "Chun Blox Kid",
                description = WebhookCodeBlock("Webhook hoạt động bình thường."),
                color = 0x6658F5,
                footer = { text = "Chun Blox Kid | Webhook Test" },
                timestamp = MakeWebhookTimestamp()
            }}
        }
        local ok, err = SendDiscordWebhook(url, payload)
        pcall(function()
            WindUI:Notify({
                Title = "Chun Blox Kid",
                Content = ok and "Webhook hoạt động bình thường." or ("Test webhook thất bại: " .. tostring(err)),
                Duration = 4
            })
        end)
    end)
    return true
end

local function GetInfoPanelParent()
    local parent
    pcall(function()
        if type(gethui) == "function" then parent = gethui() end
    end)
    if parent then return parent end
    local ok, core = pcall(function() return game:GetService("CoreGui") end)
    if ok and core then return core end
    return LocalPlayer:FindFirstChild("PlayerGui")
end

local function CreateInfoPanel()
    local parent = GetInfoPanelParent()
    if not parent then return nil end
    local existing = parent:FindFirstChild("AutoBountyInfoPanel")
    if existing then existing:Destroy() end

    local gui = Instance.new("ScreenGui")
    gui.Name = "AutoBountyInfoPanel"
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.DisplayOrder = 100
    gui.Parent = parent

    local bar = Instance.new("Frame")
    bar.Name = "Bar"
    bar.AnchorPoint = Vector2.new(0.5, 0)
    bar.Position = UDim2.new(0.5, 0, 0, 10)
    bar.Size = UDim2.new(0, 500, 0, 112)
    local viewport = Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize
    local compactScale = viewport and math.clamp((viewport.X - 16) / 500, 0.58, 1) or 1
    local barScale = Instance.new("UIScale")
    barScale.Scale = compactScale
    barScale.Parent = bar
    bar.BackgroundColor3 = Color3.fromRGB(14, 18, 28)
    bar.BackgroundTransparency = 0.035
    bar.BorderSizePixel = 0
    bar.Parent = gui
    Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 14)

    local stroke = Instance.new("UIStroke", bar)
    stroke.Thickness = 1.2
    stroke.Color = Color3.fromRGB(78, 103, 150)
    stroke.Transparency = 0.12

    local backgroundGradient = Instance.new("UIGradient", bar)
    backgroundGradient.Rotation = 0
    backgroundGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(17, 24, 39)),
        ColorSequenceKeypoint.new(0.52, Color3.fromRGB(23, 30, 47)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(16, 22, 36))
    })

    local accent = Instance.new("Frame")
    accent.Name = "Accent"
    accent.BorderSizePixel = 0
    accent.Position = UDim2.new(0, 12, 0, 0)
    accent.Size = UDim2.new(1, -24, 0, 2)
    accent.BackgroundColor3 = Color3.fromRGB(68, 139, 255)
    accent.Parent = bar
    local accentGradient = Instance.new("UIGradient", accent)
    accentGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(54, 130, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 214, 198))
    })

    local labels = {}

    -- Full-width activity row: always shows what the automation is doing and its target.
    local activityBack = Instance.new("Frame")
    activityBack.Name = "ActivityBack"
    activityBack.Position = UDim2.new(0, 12, 0, 7)
    activityBack.Size = UDim2.new(1, -24, 0, 21)
    activityBack.BackgroundColor3 = Color3.fromRGB(30, 40, 59)
    activityBack.BackgroundTransparency = 0.18
    activityBack.BorderSizePixel = 0
    activityBack.Parent = bar
    activityBack.ZIndex = 2
    Instance.new("UICorner", activityBack).CornerRadius = UDim.new(0, 7)

    local activityDot = Instance.new("Frame")
    activityDot.Name = "ActivityDot"
    activityDot.Position = UDim2.new(0, 8, 0.5, -3.5)
    activityDot.Size = UDim2.new(0, 7, 0, 7)
    activityDot.BackgroundColor3 = Color3.fromRGB(57, 206, 164)
    activityDot.BorderSizePixel = 0
    activityDot.ZIndex = 3
    activityDot.Parent = activityBack
    Instance.new("UICorner", activityDot).CornerRadius = UDim.new(1, 0)

    local activity = Instance.new("TextLabel")
    activity.Name = "Activity"
    activity.BackgroundTransparency = 1
    activity.Position = UDim2.new(0, 23, 0, 0)
    activity.Size = UDim2.new(1, -104, 1, 0)
    activity.Font = Enum.Font.GothamBold
    activity.Text = "SEARCHING FOR TARGET..."
    activity.TextSize = 10
    activity.TextColor3 = Color3.fromRGB(225, 235, 250)
    activity.TextXAlignment = Enum.TextXAlignment.Left
    activity.TextTruncate = Enum.TextTruncate.AtEnd
    activity.ZIndex = 3
    activity.Parent = activityBack
    labels.Activity = activity
    labels.ActivityDot = activityDot

    local resetStatsButton = Instance.new("TextButton")
    resetStatsButton.Name = "ResetStatsButton"
    resetStatsButton.AnchorPoint = Vector2.new(1, 0.5)
    resetStatsButton.Position = UDim2.new(1, -1, 0.5, 0)
    resetStatsButton.Size = UDim2.new(0, 59, 0, 17)
    resetStatsButton.BackgroundColor3 = Color3.fromRGB(111, 83, 65)
    resetStatsButton.BorderSizePixel = 0
    resetStatsButton.AutoButtonColor = true
    resetStatsButton.Active = true
    resetStatsButton.Selectable = true
    resetStatsButton.Font = Enum.Font.GothamBold
    resetStatsButton.Text = "RESET"
    resetStatsButton.TextSize = 8
    resetStatsButton.TextColor3 = Color3.fromRGB(255, 244, 230)
    resetStatsButton.ZIndex = 4
    resetStatsButton.Parent = activityBack
    Instance.new("UICorner", resetStatsButton).CornerRadius = UDim.new(0, 5)
    resetStatsButton.Activated:Connect(function()
        local ok, saved = pcall(ResetStats)
        if not ok then
            LastCaughtError = "HUD button ResetStatsButton: " .. tostring(saved)
            HudNoticeText = "STATS RESET FAILED"
        else
            HudNoticeText = saved and "STATS RESET: TIME + TOTAL BOUNTY CLEARED"
                or "STATS RESET: CLEARED IN MEMORY (FILE SAVE UNAVAILABLE)"
        end
        HudNoticeUntil = tick() + 3
    end)

    local earnedTitle = Instance.new("TextLabel")
    earnedTitle.Name = "EarnedTitle"
    earnedTitle.BackgroundTransparency = 1
    earnedTitle.Position = UDim2.new(0, 12, 0, 31)
    earnedTitle.Size = UDim2.new(1, -24, 0, 11)
    earnedTitle.Font = Enum.Font.GothamMedium
    earnedTitle.Text = "TOTAL BOUNTY EARNED"
    earnedTitle.TextSize = 8
    earnedTitle.TextColor3 = Color3.fromRGB(139, 157, 184)
    earnedTitle.TextXAlignment = Enum.TextXAlignment.Center
    earnedTitle.ZIndex = 2
    earnedTitle.Parent = bar

    local earnedValue = Instance.new("TextLabel")
    earnedValue.Name = "EarnedValue"
    earnedValue.BackgroundTransparency = 1
    earnedValue.Position = UDim2.new(0, 12, 0, 41)
    earnedValue.Size = UDim2.new(1, -24, 0, 26)
    earnedValue.Font = Enum.Font.GothamBlack
    earnedValue.Text = "0"
    earnedValue.TextSize = 21
    earnedValue.TextColor3 = Color3.fromRGB(103, 225, 203)
    earnedValue.TextXAlignment = Enum.TextXAlignment.Center
    earnedValue.TextYAlignment = Enum.TextYAlignment.Center
    earnedValue.ZIndex = 2
    earnedValue.Parent = bar
    labels.Earned = earnedValue

    local divider = Instance.new("Frame")
    divider.Name = "BottomDivider"
    divider.Position = UDim2.new(0, 12, 0, 72)
    divider.Size = UDim2.new(1, -24, 0, 1)
    divider.BackgroundColor3 = Color3.fromRGB(73, 88, 113)
    divider.BackgroundTransparency = 0.58
    divider.BorderSizePixel = 0
    divider.ZIndex = 2
    divider.Parent = bar

    local function MakeMiniStat(name, x, width)
        local label = Instance.new("TextLabel")
        label.Name = name
        label.BackgroundTransparency = 1
        label.Position = UDim2.new(0, x, 0, 81)
        label.Size = UDim2.new(0, width, 0, 17)
        label.Font = Enum.Font.GothamSemibold
        label.Text = name .. ": -"
        label.TextSize = 8
        label.TextColor3 = Color3.fromRGB(153, 170, 196)
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.TextTruncate = Enum.TextTruncate.AtEnd
        label.ZIndex = 3
        label.Parent = bar
        labels[name] = label
        return label
    end

    MakeMiniStat("Bounty", 14, 86)
    MakeMiniStat("Runtime", 106, 82)
    MakeMiniStat("Lock", 198, 68)

    local function MakeActionButton(name, title, x, width, colorA, colorB, callback)
        local button = Instance.new("TextButton")
        button.Name = name
        button.Position = UDim2.new(0, x, 0, 78)
        button.Size = UDim2.new(0, width, 0, 25)
        button.BackgroundColor3 = colorA
        button.BorderSizePixel = 0
        button.AutoButtonColor = true
        button.Active = true
        button.Selectable = true
        button.Font = Enum.Font.GothamBold
        button.Text = title
        button.TextSize = 9
        button.TextColor3 = Color3.fromRGB(250, 253, 255)
        button.ZIndex = 4
        button.Parent = bar
        Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

        local buttonStroke = Instance.new("UIStroke", button)
        buttonStroke.Thickness = 1
        buttonStroke.Color = Color3.fromRGB(220, 235, 255)
        buttonStroke.Transparency = 0.72

        local buttonGradient = Instance.new("UIGradient", button)
        buttonGradient.Rotation = 0
        buttonGradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, colorA),
            ColorSequenceKeypoint.new(1, colorB)
        })

        button.Activated:Connect(function()
            local ok, err = pcall(callback)
            if not ok then
                LastCaughtError = "HUD button " .. name .. ": " .. tostring(err)
            end
        end)
        return button
    end

    MakeActionButton(
        "SkipTargetButton", "SKIP TARGET", 277, 94,
        Color3.fromRGB(170, 83, 101), Color3.fromRGB(119, 66, 123),
        function()
            if not CurrentTarget then
                HudNoticeText = "SKIP TARGET: NO ACTIVE TARGET"
                HudNoticeUntil = tick() + 2
                return
            end
            local skipped = CurrentTarget
            LockGuard.BlacklistPlayer(skipped, "manual_skip")
            ResetTarget()
            TargetInvalidSince = nil
            NextTargetSwitch = 0
            HudNoticeText = "SKIPPED TARGET: " .. tostring(skipped.Name)
            HudNoticeUntil = tick() + 2
        end
    )

    MakeActionButton(
        "HopServerButton", "HOP SERVER", 378, 105,
        Color3.fromRGB(47, 130, 190), Color3.fromRGB(40, 174, 169),
        function()
            if type(RequestManualHop) == "function" then
                RequestManualHop()
                HudNoticeText = "SERVER HOP: REQUESTED"
                HudNoticeUntil = tick() + 2
            end
        end
    )

    return gui, labels
end

local InfoPanel, InfoLabels = CreateInfoPanel()

local function SetLabelText(label, text)
    if not label or label.Text == text then return end
    pcall(function() label.Text = text end)
end

local BlackScreenGui = nil
local BlackScreenLabels = nil

local function CreateBlackScreen()
    local parent = GetInfoPanelParent()
    if not parent then return nil, nil end
    local existing = parent:FindFirstChild("AutoBountyBlackScreen")
    if existing then existing:Destroy() end

    local gui = Instance.new("ScreenGui")
    gui.Name = "AutoBountyBlackScreen"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.DisplayOrder = 10000
    gui.Enabled = false
    gui.Parent = parent

    local blackout = Instance.new("Frame")
    blackout.Name = "Blackout"
    blackout.Size = UDim2.fromScale(1, 1)
    blackout.Position = UDim2.fromScale(0, 0)
    blackout.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    blackout.BackgroundTransparency = 0
    blackout.BorderSizePixel = 0
    blackout.ZIndex = 1
    blackout.Parent = gui

    local function MakeOverlayLabel(name, position, size, text, font, textSize, color, bold)
        local label = Instance.new("TextLabel")
        label.Name = name
        label.BackgroundTransparency = 1
        label.Position = position
        label.Size = size
        label.Font = font
        label.Text = text
        label.TextSize = textSize
        label.TextColor3 = color
        label.TextXAlignment = Enum.TextXAlignment.Center
        label.TextYAlignment = Enum.TextYAlignment.Center
        label.TextWrapped = false
        label.ZIndex = 3
        label.Parent = blackout
        return label
    end

    local stats = {}
    stats.EarnedTitle = MakeOverlayLabel(
        "EarnedTitle", UDim2.new(0.1, 0, 0.5, -78), UDim2.new(0.8, 0, 0, 16),
        "TOTAL BOUNTY EARNED", Enum.Font.GothamMedium, 12,
        Color3.fromRGB(142, 157, 180), true
    )
    stats.Earned = MakeOverlayLabel(
        "Earned", UDim2.new(0.08, 0, 0.5, -54), UDim2.new(0.84, 0, 0, 48),
        "0", Enum.Font.GothamBlack, 38,
        Color3.fromRGB(103, 225, 203), true
    )
    stats.Starting = MakeOverlayLabel(
        "StartingBounty", UDim2.new(0.1, 0, 0.5, 3), UDim2.new(0.8, 0, 0, 26),
        "START BOUNTY  -", Enum.Font.GothamSemibold, 16,
        Color3.fromRGB(224, 231, 243), true
    )
    stats.Runtime = MakeOverlayLabel(
        "ScriptRuntime", UDim2.new(0.1, 0, 0.5, 34), UDim2.new(0.8, 0, 0, 26),
        "SCRIPT TIME  00:00:00", Enum.Font.GothamSemibold, 16,
        Color3.fromRGB(224, 231, 243), true
    )

    local toggle = Instance.new("TextButton")
    toggle.Name = "ReturnToGameButton"
    toggle.AnchorPoint = Vector2.new(1, 0)
    toggle.Position = UDim2.new(1, -16, 0, 16)
    toggle.Size = UDim2.new(0, 116, 0, 34)
    toggle.BackgroundColor3 = Color3.fromRGB(47, 130, 190)
    toggle.BorderSizePixel = 0
    toggle.AutoButtonColor = true
    toggle.Active = true
    toggle.Selectable = true
    toggle.Font = Enum.Font.GothamBold
    toggle.Text = "SHOW HUD"
    toggle.TextSize = 11
    toggle.TextColor3 = Color3.fromRGB(250, 253, 255)
    toggle.ZIndex = 5
    toggle.Parent = blackout
    Instance.new("UICorner", toggle).CornerRadius = UDim.new(0, 9)
    local toggleStroke = Instance.new("UIStroke", toggle)
    toggleStroke.Thickness = 1
    toggleStroke.Color = Color3.fromRGB(220, 235, 255)
    toggleStroke.Transparency = 0.68
    local toggleGradient = Instance.new("UIGradient", toggle)
    toggleGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(47, 130, 190)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 174, 169))
    })

    toggle.Activated:Connect(function()
        if HUD.SetBlackScreenMode then HUD.SetBlackScreenMode(false, false) end
    end)

    return gui, stats
end

local function SetBlackScreenMode(enabled, fromSettingsWidget)
    enabled = enabled == true
    Settings.BlackScreenStats = enabled
    if enabled then
        if not BlackScreenGui or not BlackScreenGui.Parent then
            BlackScreenGui, BlackScreenLabels = CreateBlackScreen()
        end
        if BlackScreenGui then BlackScreenGui.Enabled = true end
    elseif BlackScreenGui then
        BlackScreenGui.Enabled = false
    end

    if not fromSettingsWidget then
        local widget = UI["BlackScreenStats"]
        if widget and type(widget.Set) == "function" then
            pcall(function() widget:Set(enabled) end)
        end
        if SaveConfig then pcall(SaveConfig, true) end
    end
end

HUD.SetBlackScreenMode = SetBlackScreenMode
if Settings.BlackScreenStats == true then
    SetBlackScreenMode(true, true)
end

local function GetActivityText()
    if HudNoticeText and tick() < HudNoticeUntil then
        return HudNoticeText, Color3.fromRGB(108, 195, 255)
    end
    HudNoticeText = nil

    if LockBountyKickStarted then
        return "LOCK BOUNTY: ASCENDING — WAITING FOR HONOR AT RISK TO CLEAR", Color3.fromRGB(255, 190, 92)
    end
    if HopPhase == "preparing" then
        if IsBountyAtRiskFresh() then
            return "SERVER HOP: ASCENDING — WAITING FOR HONOR AT RISK TO CLEAR", Color3.fromRGB(255, 190, 92)
        end
        return "SERVER HOP: PREPARING", Color3.fromRGB(108, 195, 255)
    elseif HopPhase == "waiting" then
        return "SERVER HOP: READY — SEARCHING FOR A SERVER", Color3.fromRGB(108, 195, 255)
    elseif HopPhase == "matching" then
        return "SERVER HOP: FINDING A SERVER...", Color3.fromRGB(108, 195, 255)
    elseif HopPhase == "teleporting" then
        return "SERVER HOP: CONNECTING...", Color3.fromRGB(108, 195, 255)
    end

    local targetPlayer = CurrentTarget
    if targetPlayer and targetPlayer.Parent == Players then
        local targetText = "HUNTING: " .. tostring(targetPlayer.Name)
        local targetRoot = CurrentTargetRoot
            or (targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart"))
        local myRoot = GetHRP(LocalPlayer)
        if targetRoot and targetRoot.Parent and myRoot then
            local distance = (targetRoot.Position - myRoot.Position).Magnitude
            targetText = string.format("HUNTING: %s  •  %.0f STUDS", targetPlayer.Name, distance)
        end
        return targetText, Color3.fromRGB(75, 218, 174)
    elseif Settings.AutoBounty then
        return "AUTO BOUNTY: SEARCHING FOR TARGET...", Color3.fromRGB(75, 218, 174)
    end
    return "AUTO BOUNTY: OFF", Color3.fromRGB(139, 153, 177)
end

local NextPersistentStatsSave = tick() + 5

task.spawn(function()
    while true do
        task.wait(0.5)
        pcall(function()
            GetEarnedBounty()
            if tick() >= NextPersistentStatsSave then
                PersistStats()
                NextPersistentStatsSave = tick() + 5
            end
        end)
    end
end)

task.spawn(function()
    while true do
        task.wait(0.5)
        local ok = pcall(function()
            if not InfoLabels then
                InfoPanel, InfoLabels = CreateInfoPanel()
                if not InfoLabels then return end
            end

            local current = GetMyBounty()
            local earned = GetEarnedBounty()
            local runtime = GetRunTime()
            local startBounty = GetBountyBase()

            SetLabelText(InfoLabels.Bounty, "BOUNTY  " .. (current and FormatCompactBounty(current) or "-"))
            SetLabelText(InfoLabels.Runtime, "TIME  " .. FormatRunTime(runtime))
            SetLabelText(InfoLabels.Lock, "LOCK  " .. (CurrentTarget and Settings.AutoBounty and tostring(math.max(0, math.ceil((tonumber(Settings.LockTime) or 0) - (tick() - TargetLockStart)))) .. "s" or "-"))
            SetLabelText(InfoLabels.Earned, FormatCompactBounty(earned))

            local activityText, activityColor = GetActivityText()
            SetLabelText(InfoLabels.Activity, activityText)
            if InfoLabels.ActivityDot then
                InfoLabels.ActivityDot.BackgroundColor3 = activityColor
            end

            if BlackScreenLabels then
                SetLabelText(BlackScreenLabels.Earned, FormatCompactBounty(earned))
                SetLabelText(BlackScreenLabels.Starting, "START BOUNTY  " .. (startBounty and FormatCompactBounty(startBounty) or "WAITING..."))
                SetLabelText(BlackScreenLabels.Runtime, "SCRIPT TIME  " .. FormatRunTime(runtime))
            end

        end)
        if not ok then
            LastCaughtError = T("信息面板更新异常")
        end
    end
end)

local function BuildReExecuteScript()
    GetEarnedBounty()
    PersistStats()
    local env = getgenv and getgenv()
    local lang = type(env) == "table" and (env.Language or env.language) or nil
    local parts = { "repeat wait() until game:IsLoaded() and game.Players.LocalPlayer", "task.wait(7)", "getgenv().AutoBountyMainLoaded = nil" }
    if type(lang) == "string" and lang ~= "" then
        parts[#parts + 1] = string.format("getgenv().Language = %q", lang)
    end
    parts[#parts + 1] = string.format("getgenv().AutoBountyRunTime = %.0f", GetRunTime())
    parts[#parts + 1] = string.format("getgenv().AutoBountyEarned = %.0f", LastEarned)
    if BountyBase ~= nil then
        parts[#parts + 1] = string.format("getgenv().AutoBountyBountyBase = %.0f", BountyBase)
    end
    if LastObservedBounty ~= nil then
        parts[#parts + 1] = string.format("getgenv().AutoBountyLastObservedBounty = %.0f", LastObservedBounty)
    end
    parts[#parts + 1] = string.format("getgenv().AutoBountyStatsSavedAt = %d", os.time())
    parts[#parts + 1] = string.format('loadstring(game:HttpGet("%s"))()', RE_EXECUTE_URL)
    return table.concat(parts, "\n") .. "\n"
end

local QueuedReExecuteJob = nil

local function QueueAutoReExecute()
    if QueuedReExecuteJob == game.JobId then return true end
    local source = BuildReExecuteScript()
    local queued = false
    if type(queue_on_teleport) == "function" then
        queued = select(1, pcall(queue_on_teleport, source))
    elseif type(queueonteleport) == "function" then
        queued = select(1, pcall(queueonteleport, source))
    elseif type(syn) == "table" and type(syn.queue_on_teleport) == "function" then
        queued = select(1, pcall(syn.queue_on_teleport, source))
    end
    if queued then QueuedReExecuteJob = game.JobId end
    return queued
end

HUD.GetPanelParent = GetInfoPanelParent
HUD.GetRunTime = GetRunTime
HUD.GetEarnedBounty = GetEarnedBounty
HUD.QueueAutoReExecute = QueueAutoReExecute
end

SetupHUD()
end

local ServerHopCache = { List = nil, Fetching = false }

-- 游戏自带的服务器列表: "list" 一次返回全部, 3 秒内重复要会返回 nil, 所以等一下再要
local function FetchServerList(timeout)
    local browser = ReplicatedStorage:FindFirstChild("__ServerBrowser")
    if not browser then return nil end
    local deadline = tick() + (timeout or 20)
    repeat
        local ok, result = pcall(function() return browser:InvokeServer("list") end)
        if ok and type(result) == "table" and next(result) then
            local servers = {}
            for job, info in pairs(result) do
                local count = type(info) == "table" and tonumber(info.Count) or 0
                -- 满员的服进不去
                if type(info) == "table" and count < Players.MaxPlayers then
                    servers[tostring(job)] = {
                        Region = tostring(info.Region or "Unknown"),
                        Count = count,
                        Bounty = tonumber(info.Bounty) or 0,
                    }
                end
            end
            return servers
        end
        task.wait(3.2)
    until tick() > deadline
    return nil
end

local function GetServerList()
    if ServerHopCache.List then return ServerHopCache.List end
    if ServerHopCache.Fetching then
        local deadline = tick() + 25
        while ServerHopCache.Fetching and tick() < deadline do task.wait(0.1) end
        return ServerHopCache.List
    end
    ServerHopCache.Fetching = true
    local ok, servers = pcall(FetchServerList, 20)
    ServerHopCache.Fetching = false
    if ok and type(servers) == "table" and next(servers) then
        ServerHopCache.List = servers
    end
    return ServerHopCache.List
end

local function MatchRegion(info)
    if not info then return false end
    local want = tostring(Settings.ServerRegion or "")
    if want == "" or want == T("随机") or want == "Random" then return true end
    return tostring(info.Region or ""):lower():find(want:lower(), 1, true) ~= nil
end

local function MatchServer(info)
    if not info then return false end
    if not MatchRegion(info) then return false end
    local count = tonumber(info.Count) or 0
    if count < HopMinPlayers or count > HopMaxPlayers then return false end
    local bounty = tonumber(info.Bounty) or 0
    return bounty >= HopMinBounty and bounty <= HopMaxBounty
end

local function MatchServerRelaxed(info)
    return MatchRegion(info)
end

local function CollectMatches(servers, predicate)
    local matches = {}
    if type(servers) ~= "table" then return matches end
    for job, info in pairs(servers) do
        if job ~= game.JobId and predicate(info) then
            table.insert(matches, { Job = job, Region = info.Region, Count = info.Count, Bounty = info.Bounty })
        end
    end
    return matches
end

local function PickServer(servers)
    local matches = CollectMatches(servers, MatchServer)
    if #matches > 0 then
        return matches[math.random(1, #matches)], false
    end
    local relaxed = CollectMatches(servers, MatchServerRelaxed)
    if #relaxed > 0 then
        return relaxed[math.random(1, #relaxed)], true
    end
    return nil, false
end

HopPhase = "idle"
local HopPending = false
local HopMatchSerial = 0
local HopRiskClearSince = nil
local HOP_RISK_CLEAR_STABLE = 1.0

function HopActive()
    return HopPhase ~= "idle"
end

local HopAscendThread = nil
local HopAscendRequested = false
local function StartHopAscend()
    if HopAscendThread then return end
    HopAscendThread = task.spawn(function()
        -- Keep ascending while the pending hop is waiting for Honor At Risk to clear.
        while HopActive() and HopAscendRequested do
            local hrp = GetHRP(LocalPlayer)
            if hrp then
                SafeCall(FleeUpLogic)
            end
            task.wait(0.1)
        end
        FlyStop()
        ClearFlightComponents()
        local char = LocalPlayer.Character
        if char then SetCharNoclip(char, false) end
        HopAscendThread = nil
    end)
end

local HopInterruptedByDanger = false
local HOP_LANDING_GRACE = 5
local HOP_DELAY = 0 -- Search for a new server as soon as ascent starts.
local HopCooldownUntil = 0
local HopWaitUntil = 0

local function SetHopWaitingForRisk()
    -- Invalidate any server-list request started before the risk appeared.
    HopMatchSerial += 1
    StopChase()
    HopPhase = "preparing"
    HopInterruptedByDanger = true
    HopRiskClearSince = nil
    HopPending = true
    HopAscendRequested = true
    StartHopAscend()
end

local function BeginHopMatch()
    if not HopPending then return end
    if IsBountyAtRiskFresh() then
        SetHopWaitingForRisk()
        return
    end

    HopMatchSerial += 1
    local matchToken = HopMatchSerial
    HopPhase = "matching"
    task.spawn(function()
        -- A stale match worker must never teleport after a risk interruption.
        if matchToken ~= HopMatchSerial or HopPhase ~= "matching" or not HopPending then return end

        -- Do not even start server discovery while Honor At Risk is active.
        if IsBountyAtRiskFresh() then
            SetHopWaitingForRisk()
            return
        end

        local servers = GetServerList()
        local target = PickServer(servers)
        if not target then
            ServerHopCache.List = nil
            servers = GetServerList()
            target = PickServer(servers)
        end

        if matchToken ~= HopMatchSerial or HopPhase ~= "matching" or not HopPending then return end

        -- Risk may have started while the server list was downloading.
        if IsBountyAtRiskFresh() then
            SetHopWaitingForRisk()
            return
        end

        if not target then
            HopPending = false
            HopAscendRequested = false
            task.wait(3)
            if HopPhase == "matching" and matchToken == HopMatchSerial then HopPhase = "idle" end
            HopCooldownUntil = tick() + HOP_LANDING_GRACE
            return
        end

        local browser = ReplicatedStorage:FindFirstChild("__ServerBrowser")
        if browser then
            -- Final fresh check immediately before the teleport request.
            if IsBountyAtRiskFresh() then
                SetHopWaitingForRisk()
                return
            end
            if matchToken ~= HopMatchSerial or HopPhase ~= "matching" or not HopPending
                or (Settings.AutoBounty and CurrentTarget and not Stay.Armed) then
                HopPending = false
                HopAscendRequested = false
                HopMatchSerial += 1
                HopPhase = "idle"
                return
            end

            -- Last-moment gate: if risk flips during the checks above, keep the hop pending.
            if IsBountyAtRiskFresh() then
                SetHopWaitingForRisk()
                return
            end

            HopPending = false
            HopAscendRequested = false
            FlyStop()
            HUD.QueueAutoReExecute()
            -- Mark the request before InvokeServer yields, so a late combat event
            -- cannot turn an already-issued teleport into a second pending hop.
            HopPhase = "teleporting"
            local hopOK = pcall(function()
                browser:InvokeServer("teleport", target.Job)
            end)
            if not hopOK then
                HopPhase = "idle"
                return
            end
        else
            HopPending = false
            HopAscendRequested = false
            HopPhase = "idle"
            return
        end

        task.wait(5)
        if HopPhase == "matching" or HopPhase == "teleporting" then
            HopPhase = "idle"
        end
    end)
end

DoServerHop = function()
    if HopActive() then
        if IsBountyAtRiskFresh() then SetHopWaitingForRisk() end
        return
    end

    HopPending = true
    HopRiskClearSince = nil
    HopPhase = "preparing"
    StopChase()
    ResetTarget()
    HopAscendRequested = true
    StartHopAscend()

    if IsBountyAtRiskFresh() then
        SetHopWaitingForRisk()
        return
    end

    HopInterruptedByDanger = false
    HopPhase = "waiting"
    HopWaitUntil = tick() + HOP_DELAY
end

RequestManualHop = function()
    ServerHopCache.List = nil
    if HopActive() then
        if IsBountyAtRiskFresh() then SetHopWaitingForRisk() end
        return
    end
    DoServerHop()
end

task.spawn(function()
    while true do
        task.wait(0.2)
        if HopPhase == "waiting" then
            if IsBountyAtRiskFresh() then
                SetHopWaitingForRisk()
            elseif tick() >= HopWaitUntil then
                BeginHopMatch()
            end
        elseif HopPhase == "matching" and IsBountyAtRiskFresh() then
            SetHopWaitingForRisk()
        elseif HopPhase == "preparing" then
            if IsBountyAtRiskFresh() then
                HopRiskClearSince = nil
            else
                HopRiskClearSince = HopRiskClearSince or tick()
                if tick() - HopRiskClearSince >= HOP_RISK_CLEAR_STABLE then
                    HopInterruptedByDanger = false
                    HopRiskClearSince = nil
                    if Settings.AutoBounty and CurrentTarget and not Stay.Armed then
                        -- A new target appeared; cancel automatic hopping and resume combat.
                        HopPending = false
                        HopAscendRequested = false
                        HopMatchSerial += 1
                        HopPhase = "idle"
                    elseif HopPending then
                        -- Resume both automatic and manually requested hops after risk clears.
                        HopPhase = "waiting"
                        HopWaitUntil = tick() + HOP_DELAY
                    else
                        HopAscendRequested = false
                        HopPhase = "idle"
                    end
                end
            end
        end
    end
end)

do
    local function ArmForcedHop()
        Stay.Armed = true
        if CurrentTarget then ResetTarget() end
    end

    task.spawn(function()
        while true do
            task.wait(0.5)
            if Stay:Reached() then
                if not Stay.Armed then ArmForcedHop() end
                if not HopActive() and tick() >= HopCooldownUntil then
                    DoServerHop()
                end
            elseif Stay.Armed then
                Stay.Armed = false
            end
        end
    end)
end

do
    local DEATH_HOP_LIMIT = 2
    local DeathCount = 0
    local DeathBound = nil

    local function OnDeath()
        if HopActive() then return end
        DeathCount += 1
        if DeathCount < DEATH_HOP_LIMIT then return end
        DeathCount = 0
        SafeCall(DoServerHop)
    end

    local function BindDeathHop()
        local hum = GetHumanoid(LocalPlayer)
        if not hum or hum == DeathBound then return end
        DeathBound = hum
        hum.Died:Connect(OnDeath)
    end

    BindDeathHop()

    LocalPlayer.CharacterAdded:Connect(function()
        DeathBound = nil
        task.wait(0.2)
        BindDeathHop()
    end)

    task.spawn(function()
        while true do
            task.wait(0.5)
            if GetHumanoid(LocalPlayer) ~= DeathBound then BindDeathHop() end
        end
    end)
end

task.spawn(function()
    while true do
        task.wait(1)
        if Settings.AutoEnablePVP then
            pcall(function() CommF:InvokeServer("EnablePvp") end)
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(2)
        if Settings.AutoHaki then
            local char = LocalPlayer.Character
            if char and not char:FindFirstChild("HasBuso") then
                pcall(function() CommF:InvokeServer("Buso") end)
            end
        end
    end
end)

local function StartAutoKenLoop()
-- RealKid hidden Auto Ken: request Ken through CommE only when the player is
-- alive, Ken is inactive, and the server reports remaining observation dodges.
-- This deliberately does not send the visible E-key input.
local KEN_REMOTE_GAP = 0.65
local KEN_DISABLE_LOCK = 5.5
local KenNextAt, KenLockUntil = 0, 0
local KenDisableBound = false
local KenStatus = "off"

local function KenChar()
    local char = LocalPlayer.Character
    if not char or not char.Parent then return nil end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return nil end
    return char
end

local function BindKenDisable()
    if KenDisableBound then return end
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local disable = remotes and remotes:FindFirstChild("DisableKen")
    if not disable then return end
    KenDisableBound = true
    pcall(function()
        disable.OnClientEvent:Connect(function()
            KenLockUntil = os.clock() + KEN_DISABLE_LOCK
        end)
    end)
end

local function KenStep()
    if not Settings.AutoKen then
        KenNextAt = 0
        KenStatus = "off"
        return KenStatus
    end

    BindKenDisable()
    local char = KenChar()
    local now = os.clock()
    if not char then
        KenStatus = "no_char"
        return KenStatus
    end

    local kenActive = LocalPlayer:GetAttribute("KenActive") == true
    local dodgesLeft = tonumber(LocalPlayer:GetAttribute("KenDodgesLeft")) or 0
    if kenActive then
        KenNextAt = 0
        KenStatus = "on"
    elseif char:FindFirstChild("KenDisabled") then
        KenStatus = "blocked"
    elseif now < KenLockUntil then
        KenStatus = "locked"
    elseif dodgesLeft <= 0 then
        KenStatus = "no_dodges"
    elseif now >= KenNextAt then
        local ok, err = pcall(function()
            CommE:FireServer("Ken", true)
        end)
        KenNextAt = os.clock() + KEN_REMOTE_GAP
        KenStatus = ok and "trying_hidden" or ("remote_error: " .. tostring(err))
    else
        KenStatus = "wait"
    end
    return KenStatus
end

task.spawn(function()
    while true do
        task.wait(0.35)
        pcall(KenStep)
    end
end)
end

StartAutoKenLoop()

task.spawn(function()
    while true do
        task.wait(2)
        local team = LocalPlayer.Team
        if not team or team.Name ~= Settings.SelectTeam then
            ApplyTeam(Settings.SelectTeam)
        end
    end
end)

do
local function StartV3Loop()
local AUTO_V3_RANGE = 150
local AUTO_V3_COOLDOWN = 1.5

local function ConsiderEnemy(hrp, myPos, best, myHRP)
    if not hrp or hrp == myHRP then return best end
    local dist = (hrp.Position - myPos).Magnitude
    if not best or dist < best then return dist end
    return best
end

local function GetNearestEnemyDistance(limit)
    local myHRP = GetHRP(LocalPlayer)
    if not myHRP then return nil end
    local myPos = myHRP.Position
    local best = nil
    if CurrentTarget and CurrentTarget ~= LocalPlayer then
        best = ConsiderEnemy(GetHRP(CurrentTarget), myPos, best, myHRP)
    end
    if not best or not limit or best > limit then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer then
                local hum = GetHumanoid(plr)
                if hum and hum.Health > 0 then
                    best = ConsiderEnemy(GetHRP(plr), myPos, best, myHRP)
                end
            end
        end
    end
    if best and limit and best <= limit then return best end
    local enemies = Workspace:FindFirstChild("Enemies")
    if enemies then
        for _, model in ipairs(enemies:GetChildren()) do
            local hum = model:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                best = ConsiderEnemy(model:FindFirstChild("HumanoidRootPart"), myPos, best, myHRP)
                if best and limit and best <= limit then break end
            end
        end
    end
    return best
end

local function V3Ready()
    local char = LocalPlayer.Character
    if not char then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    local transformed = char:FindFirstChild("RaceTransformed")
    if transformed and transformed.Value then return false end
    return true
end

local function V3Wanted()
    local char = LocalPlayer.Character
    if char and char:GetAttribute("InCombat") == true then return true end
    local myHRP = GetHRP(LocalPlayer)
    if myHRP and CurrentTarget and CurrentTarget ~= LocalPlayer then
        local targetHRP = GetHRP(CurrentTarget)
        if targetHRP and (targetHRP.Position - myHRP.Position).Magnitude <= AUTO_V3_RANGE then
            return true
        end
    end
    local dist = GetNearestEnemyDistance(AUTO_V3_RANGE)
    return dist ~= nil and dist <= AUTO_V3_RANGE
end

local V3NextAt = 0

local function V3Step()
    if not Settings.AutoV3 then return "off" end
    if not GetHRP(LocalPlayer) then return "no_char" end
    if not V3Ready() then return "busy" end
    if tick() < V3NextAt then return "wait" end
    if not V3Wanted() then return "no_enemy" end
    pcall(function() CommE:FireServer("ActivateAbility") end)
    V3NextAt = tick() + AUTO_V3_COOLDOWN
    return "fired"
end

task.spawn(function()
    while not GetHRP(LocalPlayer) do
        task.wait(0.5)
    end
    while true do
        task.wait(0.5)
        pcall(V3Step)
    end
end)
end

StartV3Loop()
end

do
local function GetAwakeningRemote()
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    local awakening = backpack and backpack:FindFirstChild("Awakening")
    if awakening and awakening:FindFirstChild("RemoteFunction") then
        return awakening.RemoteFunction
    end
    local char = LocalPlayer.Character
    local charAwakening = char and char:FindFirstChild("Awakening")
    if charAwakening and charAwakening:FindFirstChild("RemoteFunction") then
        return charAwakening.RemoteFunction
    end
    return nil
end

task.spawn(function()
    while true do
        task.wait(0.5)
        local char = LocalPlayer.Character
        local energy = char and char:FindFirstChild("RaceEnergy")
        local transformed = char and char:FindFirstChild("RaceTransformed")
        if energy and transformed and energy.Value >= 1 and not transformed.Value then
            local remote = GetAwakeningRemote()
            if remote then
                pcall(function() remote:InvokeServer(true) end)
            end
        end
        task.wait(1)
    end
end)
end

local SORU_COOLDOWN = 10
local SORU_RETRY_GAP = 0.9
local SORU_MIN_DISTANCE = 30
local SORU_MAX_DISTANCE = 300
local SoruNextTryAt = 0

local function SoruToTarget()
    local now = tick()
    if now - SoruLastTime < SORU_COOLDOWN or now < SoruNextTryAt then return end
    if FleeActive or Aim.SoruActive or PortalTravel.Active or HopActive() then return end

    local targetRoot = CurrentTargetRoot
    local myRoot = GetHRP(LocalPlayer)
    local myHum = GetHumanoid(LocalPlayer)
    if not targetRoot or not targetRoot.Parent or not myRoot or not myHum or myHum.Health <= 0 then return end

    local distance = (targetRoot.Position - myRoot.Position).Magnitude
    if distance < SORU_MIN_DISTANCE or distance > SORU_MAX_DISTANCE then return end

    -- Use the real R input so the game's own Soru controller performs its
    -- checks and cooldown handling. The old direct remote call ignored errors
    -- and marked Soru as used even when the server rejected it.
    StopTween()
    Aim.Part = targetRoot
    Aim.Pos = targetRoot.CFrame
    Aim.Position = targetRoot.Position
    Aim.Active = true
    InstallAimHooks()

    local flatTarget = Vector3.new(targetRoot.Position.X, myRoot.Position.Y, targetRoot.Position.Z)
    if (flatTarget - myRoot.Position).Magnitude > 0.1 then
        pcall(function() myRoot.CFrame = CFrame.lookAt(myRoot.Position, flatTarget) end)
    end

    local startPosition = myRoot.Position
    Aim.SoruActive = true
    local inputOk = pcall(function()
        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.R, false, game)
        task.wait(0.06)
        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.R, false, game)
    end)
    -- Always attempt to release R, including when the press call errors.
    pcall(function() VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.R, false, game) end)
    task.wait(0.3)
    Aim.SoruActive = false

    local latestRoot = GetHRP(LocalPlayer)
    local progress = 0
    if latestRoot and targetRoot.Parent then
        local towardTarget = targetRoot.Position - startPosition
        if towardTarget.Magnitude > 0.1 then
            progress = (latestRoot.Position - startPosition):Dot(towardTarget.Unit)
        end
    end
    if inputOk and progress >= 12 then
        SoruLastTime = tick()
        SoruNextTryAt = SoruLastTime + SORU_COOLDOWN
    else
        -- No confirmed dash: keep Soru pending and retry without advancing
        -- the full Soru cooldown.
        SoruNextTryAt = tick() + SORU_RETRY_GAP
    end
end

task.spawn(function()
    while true do
        task.wait(0.2)
        if Settings.AutoSoru and Settings.AutoBounty and not PortalTravel.Active
            and not FleeActive and not RJR.VEscapeActive and not HopActive() then
            SafeCall(SoruToTarget)
        end
    end
end)

do
    -- Keep the original single Auto Flee flow: one toggle, one HP threshold,
    -- ascend while low, wait airborne, then return to the saved position.
    local FLEE_ASCEND = 1500
    local FLEE_PLAYER_RANGE = 1500
    local FLEE_RESUME_BUFFER = 2000

    local FleeReturnPos = nil
    local FleeStartY = nil

    local function ResetFleeSkillSequence()
        if type(Aim.ResetSkillSequence) == "function" then
            Aim.ResetSkillSequence()
        end
    end

    local function PlayersWithinRange(range)
        local myHRP = GetHRP(LocalPlayer)
        if not myHRP then return 0 end
        local myPos = myHRP.Position
        local count = 0
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer then
                local hum = GetHumanoid(plr)
                local hrp = GetHRP(plr)
                if hum and hrp and hum.Health > 0
                    and (hrp.Position - myPos).Magnitude <= range then
                    count = count + 1
                end
            end
        end
        return count
    end

    local function ClearFleeState()
        FleeActive = false
        FleeReturnPos = nil
        FleeStartY = nil
    end

    local function StopFleeFly()
        FlyStop()
        ClearFlightComponents()
        local char = LocalPlayer.Character
        if char then SetCharNoclip(char, false) end
    end

    task.spawn(function()
        while true do
            task.wait(0.1)
            if PortalTravel.Active then
                FlyStop()
                continue
            end
            if RJR.VEscapeActive or not Settings.AutoFlee or not Settings.AutoBounty then
                if FleeActive then StopFleeFly() end
                ClearFleeState()
                continue
            end

            local hum = GetHumanoid(LocalPlayer)
            local hrp = GetHRP(LocalPlayer)
            if not hum or hum.Health <= 0 then
                if FleeActive then StopFleeFly() end
                ClearFleeState()
                continue
            end
            if not hrp or hum.MaxHealth <= 0 then continue end

            -- Use the same HP-percent setting as before. The only change is
            -- the hidden +2,000 HP recovery buffer before returning to combat.
            local triggerHealth = hum.MaxHealth
                * (math.clamp(tonumber(Settings.AutoFleeHP) or 30, 1, 100) / 100)
            local resumeHealth = math.min(hum.MaxHealth, triggerHealth + FLEE_RESUME_BUFFER)

            if not FleeActive and hum.Health <= triggerHealth then
                FleeActive = true
                FleeReturnPos = hrp.CFrame
                FleeStartY = hrp.Position.Y
                StopTween()
                ResetFleeSkillSequence()
            end

            if not FleeActive then continue end

            if hum.Health >= resumeHealth then
                -- End the flee state cleanly and hand movement back to ChaseStep.
                -- Moving to the saved pre-flee CFrame here can be overwritten by
                -- ChaseStep on the next frame and leave an old Portal cooldown wait
                -- holding the Portal tool even after combat should have resumed.
                StopFleeFly()
                ClearFleeState()
                ResetFleeSkillSequence()
                ChaseSample = nil
                PortalTravel.NextCooldownCheck = 0
                NextTargetSwitch = 0
            else
                -- Preserve the original ascent/wait behavior; do not create
                -- separate ascending/waiting/descending modes or extra UI.
                local climbed = hrp.Position.Y - (FleeStartY or hrp.Position.Y)
                if climbed < FLEE_ASCEND or PlayersWithinRange(FLEE_PLAYER_RANGE) > 0 then
                    SafeCall(FleeUpLogic)
                else
                    FlyStop()
                end
            end
        end
    end)
end

do
    local ESCAPE_SPEED = 200

    local function GetVArena(hrp)
        local origin = Workspace:FindFirstChild("_WorldOrigin")
        local arena = origin and origin:FindFirstChild("VArenaDimension")
        if not arena or not hrp then return nil end
        local center = arena:GetPivot().Position
        local offset = hrp.Position - center
        if math.abs(offset.Y) > 600 or Vector2.new(offset.X, offset.Z).Magnitude > 1100 then return nil end
        return arena, center
    end

    local function IsOwnDimension(char)
        return char:GetAttribute("DimensionSpawned") == true and char:GetAttribute("DimensionCancel") == false
    end

    local EscapeConn = nil
    local function StopEscape()
        if EscapeConn then EscapeConn:Disconnect() EscapeConn = nil end
        if RJR.VEscapeActive then
            RJR.VEscapeActive = false
            local char = LocalPlayer.Character
            if char then SetCharNoclip(char, false) end
        end
    end

    task.spawn(function()
        while true do
            task.wait(0.15)
            if PortalTravel.Active then
                StopEscape()
                continue
            end
            local char = LocalPlayer.Character
            local hum = GetHumanoid(LocalPlayer)
            local hrp = GetHRP(LocalPlayer)
            local arena = hrp and hum and hum.Health > 0 and GetVArena(hrp)
            if not arena or IsOwnDimension(char) then
                StopEscape()
                continue
            end
            if not RJR.VEscapeActive then
                RJR.VEscapeActive = true
                StopTween()
                NoclipStop()
                FlyStop()
                ClearFlightComponents()
                pcall(function() hum:ChangeState(Enum.HumanoidStateType.Physics) end)
            end
            if not EscapeConn then
                EscapeConn = RunService.Heartbeat:Connect(function(dt)
                    local root = GetHRP(LocalPlayer)
                    local a, center = GetVArena(root)
                    if not a then return end
                    local eye = a:FindFirstChild("PortalEye")
                    local goal = eye and eye.Position or center + Vector3.new(0, 192, 0)
                    local dir = goal - root.Position
                    if dir.Magnitude > 0.5 then
                        root.CFrame = CFrame.new(root.Position + dir.Unit * math.min(dir.Magnitude, ESCAPE_SPEED * dt))
                    end
                    root.AssemblyLinearVelocity = Vector3.zero
                    root.AssemblyAngularVelocity = Vector3.zero
                    SetCharNoclip(root.Parent, true)
                end)
            end
        end
    end)
end

do
    local function GetSkillUI()
        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        local main = pg and pg:FindFirstChild("Main")
        return main and (main:FindFirstChild("Skills") or main:FindFirstChild("SkillsLayer"))
    end

    local function SkillList(weaponTip)
        local slots = Settings.SkillOrder[weaponTip]
        if type(slots) ~= "table" then return {} end
        local char = LocalPlayer.Character
        local v4 = char and char:FindFirstChild("RaceTransformed")
        local transformed = v4 ~= nil and v4.Value == true
        local selected = {}
        for key, order in pairs(slots) do
            order = tonumber(order) or 0
            if (order >= 1 and order <= 12) or (order == 13 and transformed) then
                selected[#selected + 1] = key
            end
        end
        table.sort(selected, function(a, b)
            local orderA = tonumber(slots[a]) or 0
            local orderB = tonumber(slots[b]) or 0
            if orderA ~= orderB then return orderA < orderB end
            return a < b
        end)
        return selected
    end

    local DEFAULT_SKILL_HOLD = 0.1

    local function HoldTime(weaponTip, key)
        local holds = Settings.Hold[weaponTip]
        if holds and tonumber(holds[key]) then
            return holds[key]
        end
        return DEFAULT_SKILL_HOLD
    end

    local function SkillFrameReady(frame)
        local title = frame:FindFirstChild("Title")
        local cd = frame:FindFirstChild("Cooldown")
        if not title or not cd then return false end
        local white = title.TextColor3 == Color3.new(1, 1, 1)
        local empty = cd.Size == UDim2.new(0, 0, 1, -1) or cd.Size == UDim2.new(1, 0, 1, -1)
        return white and empty
    end

    local SkillHeld, SkillHeldAt = nil, 0

    local function FindSkillHolder(ui, tool)
        if ui.Name == "SkillsLayer" then
            -- 新版技能栏只显示手上的武器, 刚换武器时还是上一把的, 等它刷新再读
            local char = LocalPlayer.Character
            local held = char and char:FindFirstChildOfClass("Tool")
            if SkillHeld ~= held then SkillHeld, SkillHeldAt = held, tick() end
            if held ~= tool or tick() - SkillHeldAt < 0.15 then return nil end
            local panel = ui:FindFirstChild("Panel")
            return panel and panel:FindFirstChild("SkillList")
        end
        local holder = ui:FindFirstChild(tool.Name)
        if holder then return holder end
        local char = LocalPlayer.Character
        local backpack = LocalPlayer:FindFirstChild("Backpack")
        local loose = nil
        for _, child in ipairs(ui:GetChildren()) do
            local name = child.Name
            local item = (char and char:FindFirstChild(name))
                or (backpack and backpack:FindFirstChild(name))
            if item and item:IsA("Tool") and item.ToolTip == tool.ToolTip then
                return child
            end
            if not loose and #name >= 4
                and (string.find(tool.Name, name, 1, true) or string.find(name, tool.Name, 1, true)) then
                loose = child
            end
        end
        return loose
    end

    local TransformGuard = { Gap = 12, Last = { } }

    -- Read the exact skill slot from the currently equipped tool. This is used
    -- to confirm a cast from the game's cooldown UI, not from an Animation object.
    local function GetSkillState(weaponTip, tool, key)
        if not tool then return nil, false, false end
        local ui = GetSkillUI()
        if not ui then return nil, false, false end
        local holder = FindSkillHolder(ui, tool)
        if not holder then return nil, false, false end
        local frame = holder:FindFirstChild(key)
        if not frame or not frame:IsA("Frame") then return nil, false, false end

        local title = frame:FindFirstChild("Title")
        local titleText = title and title.Text
        local isTransform = (type(titleText) == "string" and string.find(titleText, "Transformation") ~= nil)
            or string.find(frame.Name, "Transformation") ~= nil
        if isTransform then
            local lastAt = TransformGuard.Last[weaponTip .. key]
            if lastAt and tick() - lastAt < TransformGuard.Gap then
                return frame, false, true
            end
        end
        return frame, SkillFrameReady(frame), isTransform == true
    end

    local function SendSkillKey(key, hold)
        local code = Enum.KeyCode[string.upper(key)]
        if not code then return false end
        VirtualInputManager:SendKeyEvent(true, code, false, game)
        task.wait(math.clamp(tonumber(hold) or DEFAULT_SKILL_HOLD, 0.1, 1))
        VirtualInputManager:SendKeyEvent(false, code, false, game)
        return true
    end

    local SkillCastToken = 0
    Aim.LastSkillCastTime = 0

    local function CastSkill(weaponTip, key, tool)
        if not Settings.AutoBounty or not table.find(SkillList(weaponTip), key) then return false end
        local root = CurrentTargetRoot
        if not root or not root.Parent then return false end
        local hold = HoldTime(weaponTip, key)
        SkillCastToken += 1
        local token = SkillCastToken
        Aim.LastSkillCastTime = tick()
        LockWeapon("skill", hold + 0.12)
        Aim.Part = root
        Aim.Pos = root.CFrame
        InstallAimHooks(tool)
        local ok = SendSkillKey(key, hold)
        task.delay(0.35, function()
            if SkillCastToken == token then
                Aim.Pos = nil
                Aim.Part = nil
            end
        end)
        return ok
    end

    local SkillRotation = {
        Index = 1,
        Signature = nil,
        Awaiting = nil,
        RetryInterval = 0.1,
        Slots = {
            { "Melee", "Z" }, { "Melee", "X" }, { "Melee", "C" },
            { "Sword", "Z" }, { "Sword", "X" },
            { "Blox Fruit", "Z" }, { "Blox Fruit", "X" }, { "Blox Fruit", "C" },
            { "Blox Fruit", "V" }, { "Blox Fruit", "F" },
            { "Gun", "Z" }, { "Gun", "X" }
        }
    }

    Aim.ResetSkillSequence = function()
        SkillRotation.Index = 1
        SkillRotation.Signature = nil
        SkillRotation.Awaiting = nil
    end

    local function GetActiveSkillSequence()
        local char = LocalPlayer.Character
        local v4 = char and char:FindFirstChild("RaceTransformed")
        local transformed = v4 ~= nil and v4.Value == true
        local active, signatureParts = {}, {}
        for index, slot in ipairs(SkillRotation.Slots) do
            local order = tonumber(Settings.SkillOrder[slot[1]][slot[2]]) or 0
            if (order >= 1 and order <= 12) or (order == 13 and transformed) then
                active[#active + 1] = { Tip = slot[1], Key = slot[2], Order = order, Slot = index }
            end
        end
        table.sort(active, function(a, b)
            if a.Order ~= b.Order then return a.Order < b.Order end
            return a.Slot < b.Slot
        end)
        for _, item in ipairs(active) do
            signatureParts[#signatureParts + 1] = item.Tip .. ":" .. item.Key .. ":" .. tostring(item.Order)
        end
        local signature = table.concat(signatureParts, "|")
        if signature ~= SkillRotation.Signature then
            SkillRotation.Signature = signature
            SkillRotation.Index = 1
            SkillRotation.Awaiting = nil
        end
        return active
    end

    local function AdvanceSkillSequence(active)
        SkillRotation.Awaiting = nil
        SkillRotation.Index = SkillRotation.Index + 1
        if SkillRotation.Index > #active then SkillRotation.Index = 1 end
    end

    local function AutoSkillStep()
        if PortalTravel.Active or PortalTravel.WaitingForCooldown or FleeActive or Aim.SoruActive then return end
        local root = CurrentTargetRoot
        local myRoot = GetHRP(LocalPlayer)
        if not root or not root.Parent or not myRoot then return end
        if (root.Position - myRoot.Position).Magnitude > 120 then return end

        local targetPlayer = CurrentTarget
        local active = GetActiveSkillSequence()
        if #active == 0 then return end
        if SkillRotation.Index > #active then SkillRotation.Index = 1 end
        local pending = active[SkillRotation.Index]
        local weaponTip, key = pending.Tip, pending.Key
        local orderedMode = Settings.OrderedSkillAttack == true
        local tool = FindWeaponTool(weaponTip)
        if not tool then
            if orderedMode then AdvanceSkillSequence(active) end
            return
        end

        LockWeapon("skill-prep", 0.4)
        if not EquipTool(tool) then
            if orderedMode then AdvanceSkillSequence(active) end
            return
        end

        local frame, ready, isTransform = GetSkillState(weaponTip, tool, key)
        local tries = 0
        while not frame and tries < 10 do
            task.wait(0.05)
            frame, ready, isTransform = GetSkillState(weaponTip, tool, key)
            tries += 1
        end
        if not frame then
            if orderedMode then AdvanceSkillSequence(active) end
            return
        end

        if SkillRotation.Awaiting then
            if not ready then
                if isTransform then TransformGuard.Last[weaponTip .. key] = tick() end
                AdvanceSkillSequence(active)
                return
            elseif orderedMode and tick() - (SkillRotation.Awaiting.At or tick()) >= 0.45 then
                -- If the cooldown UI never changed after a cast, do not stall
                -- the whole sequence on this one skill.
                AdvanceSkillSequence(active)
                return
            else
                return
            end
        elseif not ready then
            -- In ordered mode, skip a skill that is still on cooldown and
            -- inspect the next configured skill on the following loop tick.
            if orderedMode then AdvanceSkillSequence(active) end
            return
        end

        if not Settings.AutoBounty or CurrentTarget ~= targetPlayer
            or not CurrentTargetRoot or not CurrentTargetRoot.Parent
            or PortalTravel.Active then return end

        local ok = CastSkill(weaponTip, key, tool)
        if ok then
            SkillRotation.Awaiting = { Tip = weaponTip, Key = key, At = tick() }
        elseif orderedMode then
            AdvanceSkillSequence(active)
        end
    end

    Aim.StartSkillLoop = function()
        if SkillLoopThread then return end
        SkillLoopThread = task.spawn(function()
            while true do
                if Settings.AutoBounty then
                    SafeCall(AutoSkillStep)
                end
                task.wait(SkillRotation.RetryInterval)
            end
        end)
    end
end

task.spawn(function()
    while true do
        task.wait(0.5)
        if Settings.AutoBounty and not PortalTravel.Active and not PortalTravel.WaitingForCooldown
            and not IsWeaponLocked() and (tick() - Aim.LastSkillCastTime) > 1.5 then
            local char = LocalPlayer.Character
            if char then
                local equipped = char:FindFirstChildOfClass("Tool")
                if not equipped or equipped.ToolTip ~= Settings.HoldWeapon then
                    local tool = FindWeaponTool(Settings.HoldWeapon)
                    if tool then
                        SafeCall(EquipTool, tool)
                    end
                end
            end
        end
    end
end)

local AttackState = {
    FoundRemote = nil,
    FoundRemoteId = nil
}

task.spawn(function()
    local folders = {
        ReplicatedStorage:FindFirstChild("Util"),
        ReplicatedStorage:FindFirstChild("Common"),
        ReplicatedStorage:FindFirstChild("Remotes"),
        ReplicatedStorage:FindFirstChild("Assets"),
        ReplicatedStorage:FindFirstChild("FX")
    }
    local function checkChild(child)
        if child:IsA("RemoteEvent") and child:GetAttribute("Id") then
            AttackState.FoundRemoteId = child:GetAttribute("Id")
            AttackState.FoundRemote = child
        end
    end
    for _, folder in ipairs(folders) do
        if folder then
            for _, child in ipairs(folder:GetChildren()) do checkChild(child) end
            folder.ChildAdded:Connect(checkChild)
        end
    end
end)

local M1_RANGE = 500

local function AddAttackTarget(list, seen, model, myPos)
    if not model or seen[model] then return end
    local root = model:FindFirstChild("HumanoidRootPart")
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not root or not hum or hum.Health <= 0 then return end
    if (root.Position - myPos).Magnitude > M1_RANGE then return end
    seen[model] = true
    list[#list + 1] = { Model = model, Root = root, Head = model:FindFirstChild("Head") or root }
end

local function GetAttackTargets()
    local myRoot = GetHRP(LocalPlayer)
    if not myRoot then return {} end
    local myPos = myRoot.Position
    local myChar = LocalPlayer.Character
    local targets, seen = {}, {}
    if CurrentTargetRoot and CurrentTargetRoot.Parent then
        AddAttackTarget(targets, seen, CurrentTarget and CurrentTarget.Character, myPos)
    end
    for _, model in ipairs((Workspace:FindFirstChild("Enemies") or Workspace):GetChildren()) do
        if model ~= myChar then
            AddAttackTarget(targets, seen, model, myPos)
        end
    end
    for _, model in ipairs((Workspace:FindFirstChild("Characters") or Workspace):GetChildren()) do
        if model ~= myChar then
            AddAttackTarget(targets, seen, model, myPos)
        end
    end
    return targets
end

do
local function PerformFastAttack()
    if PortalTravel.Active then return end
    local pauseAttackPercent = math.clamp(
        tonumber(Settings.PauseFastAttackHPPercent) or 20, 0, 100
    )
    -- 0% disables the pause; 100% pauses immediately even at full target HP.
    if pauseAttackPercent > 0 and CurrentTarget then
        local targetHumanoid = GetHumanoid(CurrentTarget)
        if targetHumanoid and targetHumanoid.MaxHealth > 0
            and (targetHumanoid.Health / targetHumanoid.MaxHealth) <= (pauseAttackPercent / 100) then
            return
        end
    end
    local char = LocalPlayer.Character
    if not char then return end
    if not (char:FindFirstChildOfClass("Tool") or char:FindFirstChild("EquippedWeapon")) then return end
    local targets = GetAttackTargets()
    if #targets == 0 then return end
    if not AttackState.AttackRemote then
        AttackState.AttackRemote = Net:WaitForChild("RE/RegisterAttack")
        AttackState.HitRemote = Net:WaitForChild("RE/RegisterHit")
        AttackState.Seed = Net:FindFirstChild("seed")
    end
    local mainTarget = targets[1]
    local hitList = {}
    for _, target in ipairs(targets) do
        table.insert(hitList, { target.Model, target.Root })
    end
    pcall(function()
        AttackState.AttackRemote:FireServer(0)
        AttackState.HitRemote:FireServer(mainTarget.Head, hitList)
    end)
    if AttackState.FoundRemote and AttackState.FoundRemoteId then
        pcall(function()
            local seedValue = AttackState.Seed and AttackState.Seed:InvokeServer() or 1
            local encryptedId = bit32.bxor(AttackState.FoundRemoteId + 909090, seedValue * 2)
            local rawName = "RE/RegisterHit"
            local timestamp = math.floor(Workspace:GetServerTimeNow() / 10 % 10) + 1
            local encryptedName = string.gsub(rawName, ".", function(c)
                return string.char(bit32.bxor(string.byte(c), timestamp))
            end)
            AttackState.FoundRemote:FireServer(encryptedName, encryptedId, mainTarget.Head, hitList)
        end)
    end
end

task.spawn(function()
    while true do
        if not Settings.FastAttack then
            task.wait(0.2)
            continue
        end
        local startTime = tick()
        SafeCall(PerformFastAttack)
        local elapsed = tick() - startTime
        task.wait(math.max(0.05 - elapsed, 0.001))
    end
end)
end

local function GetPlayerFruit()
    local char = LocalPlayer.Character
    if char then
        for _, tool in ipairs(char:GetChildren()) do
            if tool:IsA("Tool") and tool.ToolTip == "Blox Fruit" then
                return tool
            end
        end
    end
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    if backpack then
        for _, tool in ipairs(backpack:GetChildren()) do
            if tool:IsA("Tool") and tool.ToolTip == "Blox Fruit" then
                return tool
            end
        end
    end
    return nil
end

local function GetMaxCombo(tool)
    if not tool then return 5 end
    local n = tool.Name
    if n == "T-Rex-T-Rex" then return 4 end
    if n == "Blade-Blade" then return 2 end
    if n == "Pain-Pain" then return 4 end
    if n == "Control-Control" then return 4 end
    if n == "Gas-Gas" then return 5 end
    if n == "Dragon-Dragon" then
        local char = LocalPlayer.Character
        return (char and char:FindFirstChild("DragonHybrid")) and 5 or 3
    end
    return 5
end

task.spawn(function()
    while true do
        task.wait(0.1)
        if not Settings.FruitM1 or PortalTravel.Active then continue end
        local fruit = GetPlayerFruit()
        local remote = fruit and fruit:FindFirstChild("LeftClickRemote")
        if not remote then continue end
        local myRoot = GetHRP(LocalPlayer)
        if not myRoot then continue end
        local myChar = LocalPlayer.Character
        local function hit(model)
            if not model or model == myChar then return end
            local root = model:FindFirstChild("HumanoidRootPart")
            local hum = model:FindFirstChildOfClass("Humanoid")
            if not root or not hum or hum.Health <= 0 then return end
            if (root.Position - myRoot.Position).Magnitude > M1_RANGE then return end
            local dir = (root.Position - myRoot.Position).Unit
            pcall(function()
                remote:FireServer(Vector3.new(dir.X, dir.Y, dir.Z), 1, true)
            end)
        end
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer then hit(plr.Character) end
        end
        local enemies = Workspace:FindFirstChild("Enemies")
        if enemies then
            for _, npc in ipairs(enemies:GetChildren()) do hit(npc) end
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(0.1)
        if not Settings.VoidFruitM1 or PortalTravel.Active then continue end
        local fruit = GetPlayerFruit()
        local remote = fruit and fruit:FindFirstChild("LeftClickRemote")
        if not remote then continue end
        local maxCombo = GetMaxCombo(fruit)
        pcall(function()
            remote:FireServer(Vector3.new(9e30, 9e30, 9e30), maxCombo, true)
        end)
    end
end)

local Dragon = {
    Ready = false,
    ShootFunc = nil,
    Index = nil,
    Limbs = {
        "Head", "UpperTorso", "LowerTorso",
        "LeftUpperArm", "RightUpperArm", "LeftLowerArm", "RightLowerArm",
        "LeftUpperLeg", "RightUpperLeg", "LeftLowerLeg", "RightLowerLeg",
        "HumanoidRootPart"
    }
}

local function InitDragon()
    if Dragon.Ready then return end
    if type(debug) ~= "table" or type(debug.getupvalues) ~= "function" then return end
    local ok = pcall(function()
        local controller = require(ReplicatedStorage:WaitForChild("Controllers"):WaitForChild("CombatController"))
        for _, value in ipairs(debug.getupvalues(controller.Attack)) do
            if type(value) == "function" then
                for i, upvalue in ipairs(debug.getupvalues(value)) do
                    if upvalue == 727595 then
                        Dragon.ShootFunc = value
                        Dragon.Index = { u25 = i - 3, u21 = i - 2, u24 = i - 1, u20 = i, u22 = i + 1, u23 = i + 2, u26 = i + 3 }
                        break
                    end
                end
                if Dragon.ShootFunc then break end
            end
        end
    end)
    if ok and Dragon.ShootFunc then
        Dragon.Ready = true
    end
end

do
local function FireDragonShot(pos, hit)
    if not Dragon.ShootFunc or not Dragon.Index then return end
    local idx = Dragon.Index
    local u20 = debug.getupvalue(Dragon.ShootFunc, idx.u20)
    local u21 = debug.getupvalue(Dragon.ShootFunc, idx.u21)
    local u22 = debug.getupvalue(Dragon.ShootFunc, idx.u22)
    local u23 = debug.getupvalue(Dragon.ShootFunc, idx.u23)
    local u24 = debug.getupvalue(Dragon.ShootFunc, idx.u24)
    local u25 = debug.getupvalue(Dragon.ShootFunc, idx.u25)
    local u26 = debug.getupvalue(Dragon.ShootFunc, idx.u26)
    local u79 = u25 * u21
    local u80 = (u24 * u21 + u25 * u20) % u22
    u80 = (u80 * u22 + u79) % u23
    u24 = math.floor(u80 / u22)
    u25 = u80 - u24 * u22
    u26 += 1
    debug.setupvalue(Dragon.ShootFunc, idx.u24, u24)
    debug.setupvalue(Dragon.ShootFunc, idx.u25, u25)
    debug.setupvalue(Dragon.ShootFunc, idx.u26, u26)
    ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Validator2"):FireServer(math.floor(u80 / u23 * 16777215), u26)
    Net:WaitForChild("RE/ShootGunEvent"):FireServer(pos, { hit })
end

task.spawn(function()
    while not Dragon.Ready do
        InitDragon()
        task.wait(1)
    end
    while true do
        task.wait()
        if not Settings.Dragonstorm or PortalTravel.Active or IsWeaponLocked() then continue end
        local char = LocalPlayer.Character
        local tool = char and char:FindFirstChildOfClass("Tool")
        if not tool or tool.Name ~= "Dragonstorm" then continue end
        local targetRoot = CurrentTargetRoot
        local myRoot = GetHRP(LocalPlayer)
        if not targetRoot or not targetRoot.Parent or not myRoot then continue end
        if (targetRoot.Position - myRoot.Position).Magnitude > 450 then continue end
        FireDragonShot(targetRoot.Position, targetRoot)
    end
end)

task.spawn(function()
    while true do
        task.wait(0.1)
        local loopOk = pcall(function()
        if not Settings.AutoBounty then
            if CurrentTarget then ResetTarget() end
            return
        end

        if HopActive() then
            if ChaseActive then StopChase() end
        elseif not ChaseActive then
            StartChase()
        end

        if CurrentTarget then
            local trackedTarget = CurrentTarget
            Stay:UpdateEngagement(trackedTarget)
            local gone = trackedTarget.Parent ~= Players
            local targetCharacter = trackedTarget.Character
            local targetRoot = targetCharacter
                and targetCharacter:FindFirstChild("HumanoidRootPart")

            if gone then
                SuspendedPortalTargets[trackedTarget] = nil
                ResetTarget()
                TargetInvalidSince = nil
            elseif not targetCharacter or not targetRoot then
                -- A short replication gap is normal; only suspend after the root
                -- has remained missing long enough to resemble an X Portal escape.
                TargetInvalidSince = TargetInvalidSince or tick()
                if tick() - TargetInvalidSince >= TARGET_MISSING_ROOT_GRACE then
                    SuspendCurrentTarget("missing_character_or_root")
                end
            else
                TargetInvalidSince = nil
                CurrentTargetCharacter = targetCharacter
                CurrentTargetRoot = targetRoot
                local ownRoot = GetHRP(LocalPlayer)
                if ownRoot then
                    if IsTargetPortalEscape(targetRoot, ownRoot) then
                        SuspendCurrentTarget("portal_or_extreme_distance")
                    else
                        -- Keep a short rolling anchor so a multi-frame X Portal
                        -- movement is detected across the whole sampling window.
                        if not CurrentTargetLastPositionAt
                            or tick() - CurrentTargetLastPositionAt > TARGET_PORTAL_JUMP_WINDOW then
                            CurrentTargetLastPosition = targetRoot.Position
                            CurrentTargetLastPositionAt = tick()
                        end
                        local valid = EvaluateTarget(trackedTarget)
                        if not valid then
                            ResetTarget()
                            TargetInvalidSince = nil
                        end
                    end
                end
            end
        end

        -- A suspended target gets priority again as soon as it returns within
        -- direct-combat range. Otherwise the script keeps the nearest other target.
        TryRestoreSuspendedPortalTarget()

        if CurrentTarget and TargetLockStart > 0
            and tick() - TargetLockStart >= Settings.LockTime then
            local timedOutTarget = CurrentTarget
            local timedOutCharacter = timedOutTarget and timedOutTarget.Character
            if timedOutCharacter then
                TimedOutTargetCharacters[timedOutCharacter] = true
            end
            LockGuard.BlacklistPlayer(timedOutTarget, "timeout")
            warn("[Auto Bounty] " .. tostring(timedOutTarget.Name) .. " timed out and was blacklisted for this server session")
            ResetTarget()
            TargetInvalidSince = nil
            NextTargetSwitch = 0
        end

        -- Pause target acquisition while a hop is pending/in progress. Otherwise a
        -- fresh target can cancel the hop while we are correctly waiting out At Risk.
        if not CurrentTarget and not Stay.Armed and not HopActive() then
            if tick() >= NextTargetSwitch then
                NextTargetSwitch = tick() + TARGET_SCAN_INTERVAL
                local nearest = GetNearestTarget()
                if nearest then
                    NoTargetSince = nil
                    NoTargetConfirmScans = 0
                    SetTarget(nearest)
                else
                    local ownHum = GetHumanoid(LocalPlayer)
                    local ownRoot = GetHRP(LocalPlayer)
                    if ownHum and ownRoot and ownHum.Health > 0 then
                        NoTargetSince = NoTargetSince or tick()
                        NoTargetConfirmScans += 1
                    else
                        -- A missing local character/root is a loading state, not an empty server.
                        NoTargetSince = nil
                        NoTargetConfirmScans = 0
                    end
                end
            end
        end

        if CurrentTarget and HopActive() and not Stay.Armed and not HopInterruptedByDanger then
            HopPending = false
            HopAscendRequested = false
            HopPhase = "idle"
        end

        -- A single empty scan is not proof that the server has no target.
        -- Require a minimum server age, stable player roster, and repeated fast scans.
        if not CurrentTarget and next(SuspendedPortalTargets) == nil and IsNoTargetConfirmed() then
            if IsBountyAtRisk() then
                HopInterruptedByDanger = true
                if not HopActive() then
                    DoServerHop()
                end
            elseif not HopActive() and tick() >= HopCooldownUntil then
                DoServerHop()
            end
        end

        UpdateAimTarget()
        end)
        if not loopOk then
            LastCaughtError = T("主循环异常（已自动恢复）")
        end
    end
end)

LocalPlayer.CharacterAdded:Connect(function()
    if PortalTravel.Active then
        PortalTravel.Active = false
        PortalTravel.SetMovementLock(false)
    end
    if PortalTravel.WaitingForCooldown then
        PortalTravel.ClearCooldownWait()
    end
    task.wait(0.2)
    ChaseSample = nil
    StopTween()
    NoclipStop()
    SetCollide()
    local hum = GetHumanoid(LocalPlayer)
    if hum then
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
    end
    UpdateAimTarget()
    local team = LocalPlayer.Team
    if not team or team.Name ~= Settings.SelectTeam then
        ApplyTeam(Settings.SelectTeam)
    end
    if HopPending then
        -- Preserve a requested hop across a respawn; resume the same risk wait.
        HopPhase = "preparing"
        HopRiskClearSince = nil
        HopAscendRequested = true
        StartHopAscend()
        if IsBountyAtRiskFresh() then
            SetHopWaitingForRisk()
        else
            HopPhase = "waiting"
            HopWaitUntil = tick() + HOP_DELAY
        end
    elseif HopActive() then
        HopPhase = "idle"
        HopPending = false
        HopAscendRequested = false
        ServerHopCache.List = nil
        TargetLockStart = tick()
        HopCooldownUntil = tick() + HOP_LANDING_GRACE
    end
end)
end

do
local function StartAntiSit()
local AntiSitBound = nil

local function UnsitNow()
    local hum = GetHumanoid(LocalPlayer)
    if not hum or not hum.Sit then return false end
    pcall(function() hum.Sit = false end)
    pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
    return true
end

local function BindAntiSit()
    local hum = GetHumanoid(LocalPlayer)
    if not hum or hum == AntiSitBound then return end
    AntiSitBound = hum
    hum:GetPropertyChangedSignal("Sit"):Connect(function()
        if hum.Sit then UnsitNow() end
    end)
    hum.StateChanged:Connect(function(_, newState)
        if newState == Enum.HumanoidStateType.Seated then UnsitNow() end
    end)
end

BindAntiSit()

LocalPlayer.CharacterAdded:Connect(function()
    AntiSitBound = nil
    task.wait(0.2)
    BindAntiSit()
end)

task.spawn(function()
    while true do
        task.wait(0.25)
        if GetHumanoid(LocalPlayer) ~= AntiSitBound then BindAntiSit() end
        UnsitNow()
    end
end)
end

StartAntiSit()

do
    local function CheckAndDestroyLava(v)
        if not v then return end
        local name = v.Name
        if name == "Lava" then
            pcall(function() v:Destroy() end)
        elseif name == "LavaParts" then
            local parent = v.Parent
            if parent then
                local pName = parent.Name
                if pName == "CircleIsland" or pName == "GhostShipInterior" then
                    local grandParent = parent.Parent
                    if grandParent and grandParent.Name == "Map" then
                        pcall(function() v:Destroy() end)
                    end
                end
            end
        end
    end

    local function SweepLava(container)
        if not container then return end
        pcall(function()
            for _, v in ipairs(container:GetDescendants()) do
                CheckAndDestroyLava(v)
            end
        end)
    end

    SweepLava(Workspace)
    SweepLava(ReplicatedStorage)

    pcall(function()
        Workspace.DescendantAdded:Connect(CheckAndDestroyLava)
        ReplicatedStorage.DescendantAdded:Connect(CheckAndDestroyLava)
    end)

    task.spawn(function()
        while true do
            task.wait(Settings.FPSBoost and 60 or 10)
            SweepLava(Workspace)
        end
    end)
end

Players.PlayerRemoving:Connect(function(plr)
    if plr == CurrentTarget then
        ResetTarget()
    end
end)
end

local ESPObjects = {}

local function RemoveESP(p)
    local objs = ESPObjects[p]
    if objs then
        if objs.Highlight and objs.Highlight.Parent then objs.Highlight:Destroy() end
        if objs.Billboard and objs.Billboard.Parent then objs.Billboard:Destroy() end
        ESPObjects[p] = nil
    end
    if p and p.Character then
        local h = p.Character:FindFirstChild("ESP_Highlight")
        if h then h:Destroy() end
        local head = p.Character:FindFirstChild("Head")
        if head then
            local bill = head:FindFirstChild("ESP_Billboard")
            if bill then bill:Destroy() end
        end
    end
end

local function CreateESP(p)
    if p == LocalPlayer then return end
    local char = p.Character
    if not char then return end
    local head = char:FindFirstChild("Head")
    if not head then return end

    local objs = ESPObjects[p] or {}
    ESPObjects[p] = objs

    if not objs.Highlight or not objs.Highlight.Parent then
        local h = char:FindFirstChild("ESP_Highlight")
        if not h then
            h = Instance.new("Highlight")
            h.Name = "ESP_Highlight"
            h.FillColor = Color3.fromRGB(255, 80, 80)
            h.OutlineColor = Color3.fromRGB(255, 255, 255)
            h.FillTransparency = 0.6
            h.OutlineTransparency = 0.1
            h.Adornee = char
            h.Parent = char
        end
        objs.Highlight = h
    end

    if not objs.Billboard or not objs.Billboard.Parent then
        local bill = head:FindFirstChild("ESP_Billboard")
        if not bill then
            bill = Instance.new("BillboardGui")
            bill.Name = "ESP_Billboard"
            bill.AlwaysOnTop = true
            bill.Size = UDim2.new(0, 200, 0, 110)
            bill.StudsOffset = Vector3.new(0, 4.5, 0)
            -- The game's localizer reruns on every text change; with many players that kills fps.
            bill.AutoLocalize = false
            bill.Adornee = head
            bill.Parent = head

            local info = Instance.new("TextLabel", bill)
            info.Name = "InfoLabel"
            info.AutoLocalize = false
            info.Size = UDim2.new(1, 0, 0, 80)
            info.BackgroundTransparency = 1
            info.TextStrokeTransparency = 0.1
            info.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            info.Font = Enum.Font.GothamBold
            info.TextSize = Settings.ESP_FontSize
            info.TextColor3 = Color3.fromRGB(255, 255, 255)
            info.RichText = true
            info.TextYAlignment = Enum.TextYAlignment.Bottom

            local barBG = Instance.new("Frame", bill)
            barBG.Name = "HealthBarBG"
            barBG.Size = UDim2.new(0, 110, 0, 5)
            barBG.Position = UDim2.new(0.5, -55, 0, 92)
            barBG.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
            barBG.BorderSizePixel = 0
            local c1 = Instance.new("UICorner", barBG)
            c1.CornerRadius = UDim.new(1, 0)

            local barFG = Instance.new("Frame", barBG)
            barFG.Name = "HealthBarFG"
            barFG.Size = UDim2.new(1, 0, 1, 0)
            barFG.BackgroundColor3 = Color3.fromRGB(0, 255, 130)
            barFG.BorderSizePixel = 0
            local c2 = Instance.new("UICorner", barFG)
            c2.CornerRadius = UDim.new(1, 0)
        end
        objs.Billboard = bill
        objs.Info = bill:FindFirstChild("InfoLabel")
        objs.BarBG = bill:FindFirstChild("HealthBarBG")
        objs.BarFG = objs.BarBG and objs.BarBG:FindFirstChild("HealthBarFG")
        objs.Text, objs.TextSize, objs.BarPct, objs.BarShown = nil, nil, nil, nil
    end
end

-- Only touch GUI properties when the value actually changed.
do
local function UpdateESPText(p, objs, hum, hrp, myHRP)
    local info, barBG, barFG = objs.Info, objs.BarBG, objs.BarFG
    if info then
        local parts = {}
        if Settings.ESP_ShowName then
            parts[#parts + 1] = "<b>" .. p.Name .. "</b>"
        end
        if Settings.ESP_ShowLevel then
            parts[#parts + 1] = '<font color="#FFFFFF">Lv. ' .. tostring(GetLevel(p) or "???") .. '</font>'
        end
        if Settings.ESP_ShowPVP then
            if IsPVPEnabled(p) then
                parts[#parts + 1] = '<font color="#00FF88">' .. T("[ PVP 开启 ]") .. '</font>'
            else
                parts[#parts + 1] = '<font color="#FF4D4D">' .. T("[ PVP 关闭 ]") .. '</font>'
            end
        end
        local line = ""
        if Settings.ESP_ShowHealth then
            line = '<font color="#FFFFFF">HP: ' .. math.floor(hum.Health) .. "/" .. math.floor(hum.MaxHealth) .. '</font> '
        end
        if Settings.ESP_ShowDistance and myHRP then
            line = line .. '<font color="#FFFFFF">[' .. math.floor((myHRP.Position - hrp.Position).Magnitude) .. 'm]</font>'
        end
        if line ~= "" then parts[#parts + 1] = line end
        local display = table.concat(parts, "\n")
        if objs.Text ~= display then
            objs.Text = display
            info.Text = display
        end
        if objs.TextSize ~= Settings.ESP_FontSize then
            objs.TextSize = Settings.ESP_FontSize
            info.TextSize = Settings.ESP_FontSize
        end
    end
    if barBG and barFG then
        local shown = Settings.ESP_ShowHealth
        if objs.BarShown ~= shown then
            objs.BarShown = shown
            barBG.Visible = shown
        end
        if shown then
            local pct = math.floor(math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1) * 100 + 0.5) / 100
            if objs.BarPct ~= pct then
                objs.BarPct = pct
                barFG.Size = UDim2.fromScale(pct, 1)
                if pct > 0.5 then
                    barFG.BackgroundColor3 = Color3.fromRGB(255 * (1 - pct) * 2, 255, 50)
                else
                    barFG.BackgroundColor3 = Color3.fromRGB(255, 255 * pct * 2, 50)
                end
            end
        end
    end
end

task.spawn(function()
    while true do
        task.wait(0.2)
        if Settings.ESP then
            local myHRP = GetHRP(LocalPlayer)
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer then
                    local char = p.Character
                    local head = char and char:FindFirstChild("Head")
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                    local hum = char and char:FindFirstChildOfClass("Humanoid")
                    if head and hrp and hum and hum.Health > 0 then
                        CreateESP(p)
                        local objs = ESPObjects[p]
                        if objs and objs.Billboard then
                            UpdateESPText(p, objs, hum, hrp, myHRP)
                        end
                    elseif ESPObjects[p] then
                        RemoveESP(p)
                    end
                end
            end
        end
    end
end)

Players.PlayerRemoving:Connect(function(p)
    RemoveESP(p)
end)

UI["AutoBounty"] = Tabs.Bounty:Toggle({
    Title = T("自动赏金"),
    Desc = "Tự động tìm người chơi đủ điều kiện săn bounty và tấn công mục tiêu.",
    Value = Settings.AutoBounty,
    Callback = function(value)
        Settings.AutoBounty = value
        if value then
            TargetLockStart = tick()
            StartChase()
            Aim.StartSkillLoop()
            InstallAimHooks()
        else
            StopChase()
            ResetTarget()
        end
    end
})

end

AddSeparator(Tabs.Skills, "Skill Rotation")

UI["OrderedSkillAttack"] = Tabs.Skills:Toggle({
    Title = "Đánh theo thứ tự",
    Desc = "Lần lượt dùng skill theo Order. Nếu chiêu đang hồi, thiếu vũ khí hoặc chưa sẵn sàng thì tự bỏ qua và chuyển sang chiêu kế tiếp.",
    Value = Settings.OrderedSkillAttack,
    Callback = function(value)
        Settings.OrderedSkillAttack = value == true
        if Aim.ResetSkillSequence then Aim.ResetSkillSequence() end
    end
})

do
    local function AddSkillConfig(weaponTip, title, idxPrefix)
        for key in pairs(Settings.SkillOrder[weaponTip]) do
            local skillKey = key
            UI["SkillOrder_" .. weaponTip .. "_" .. skillKey] = Tabs.Skills:Slider({
                Title = title .. " " .. skillKey .. " Order",
                Desc = "0 = disabled | 1-12 = normal sequence | 13 = only while V4 is active.",
                Value = { Min = 0, Max = 13, Default = Settings.SkillOrder[weaponTip][skillKey] or 0 },
                Step = 1,
                IsTextbox = true,
                Callback = function(value)
                    Settings.SkillOrder[weaponTip][skillKey] = math.clamp(math.floor((tonumber(value) or 0) + 0.5), 0, 13)
                end
            })
            UI[idxPrefix .. "Hold" .. skillKey] = Tabs.Skills:Slider({
                Title = title .. " " .. skillKey .. T(" 蓄力"),
                Desc = "Thiết lập thời gian giữ phím kỹ năng trước khi thả.",
                Value = { Min = 0.1, Max = 1, Default = Settings.Hold[weaponTip][skillKey] or 0.1 },
                Step = 0.1,
                IsTextbox = true,
                Callback = function(value)
                    Settings.Hold[weaponTip][skillKey] = math.clamp(math.floor((tonumber(value) or 0.1) * 10 + 0.5) / 10, 0.1, 1)
                end
            })
        end
    end

    AddSkillConfig("Melee", T("近战"), "Melee")
    AddSkillConfig("Sword", T("剑"), "Sword")
    AddSkillConfig("Blox Fruit", T("果实"), "Fruit")
    AddSkillConfig("Gun", T("枪械"), "Gun")
end

UI["FastAttack"] = Tabs.Attacks:Toggle({
    Title = T("快速攻击"),
    Desc = "Tự động dùng đòn đánh nhanh khi đang tấn công mục tiêu.",
    Value = Settings.FastAttack,
    Callback = function(value)
        Settings.FastAttack = value
    end
})

UI["UsePortalShortcut"] = Tabs.Attacks:Toggle({
    Title = "Portal C Shortcut",
    Desc = "Dùng Portal C khi mục tiêu cách xa hơn 2.000 studs và chọn cổng dịch chuyển của hòn đảo gần nhất.",
    Value = Settings.UsePortalShortcut,
    Callback = function(value)
        Settings.UsePortalShortcut = value == true
    end
})

UI["PauseFastAttackHPPercent"] = Tabs.Attacks:Slider({
    Title = "Pause Fast Attack at HP (%)",
    Desc = "Chọn ngưỡng máu mục tiêu để tạm dừng Fast Attack. 0% = tắt; 100% = tạm dừng ngay cả khi mục tiêu còn đầy máu.",
    Value = { Min = 0, Max = 100, Default = Settings.PauseFastAttackHPPercent },
    Step = 1,
    IsTextbox = true,
    Callback = function(value)
        Settings.PauseFastAttackHPPercent = math.clamp(
            math.floor((tonumber(value) or 20) + 0.5), 0, 100
        )
    end
})

UI["FlightSpeed"] = Tabs.Attacks:Slider({
    Title = "Flight Speed",
    Desc = "Điều chỉnh tốc độ bay và di chuyển. Tốc độ cộng thêm từ phụ kiện vẫn được giữ.",
    Value = { Min = 150, Max = 340, Default = Settings.FlightSpeed },
    Step = 5,
    IsTextbox = true,
    Callback = function(value)
        local speed = math.clamp(tonumber(value) or 200, 150, 340)
        Settings.FlightSpeed = speed
        Settings.FlightSpeedV4 = speed
        RJR.TweenSpeed = speed
    end
})

UI["FruitM1"] = Tabs.Attacks:Toggle({
    Title = T("果实m1攻击"),
    Desc = "Bật đòn đánh M1 cơ bản của trái ác quỷ trong khi chiến đấu.",
    Value = false,
    Callback = function(value)
        Settings.FruitM1 = value
    end
})

UI["Dragonstorm"] = Tabs.Attacks:Toggle({
    Title = T("龙炮攻击"),
    Desc = "Tự động bắn Dragonstorm khi mục tiêu ở trong phạm vi.",
    Value = false,
    Callback = function(value)
        Settings.Dragonstorm = value
    end
})

UI["VoidFruitM1"] = Tabs.Attacks:Toggle({
    Title = T("虚空果实m1"),
    Desc = "Bật đòn đánh M1 cơ bản của Void Fruit trong khi chiến đấu.",
    Value = false,
    Callback = function(value)
        Settings.VoidFruitM1 = value
    end
})

AddSeparator(Tabs.Attacks, T("战斗辅助"))

UI["AutoEnablePVP"] = Tabs.Attacks:Toggle({
    Title = T("自动开启 PVP"),
    Desc = "Tự động bật PvP khi có thể.",
    Value = Settings.AutoEnablePVP,
    Callback = function(v)
        Settings.AutoEnablePVP = v
    end
})

UI["AutoHaki"] = Tabs.Attacks:Toggle({
    Title = T("自动武装色"),
    Desc = "Tự động duy trì Buso Haki.",
    Value = Settings.AutoHaki,
    Callback = function(v)
        Settings.AutoHaki = v
    end
})

UI["AutoKen"] = Tabs.Attacks:Toggle({
    Title = "Auto Ken",
    Desc = "Tự bật Ken khi Ken đang tắt và vẫn còn lượt né. Không gửi thao tác nhấn phím E.",
    Value = Settings.AutoKen,
    Callback = function(v)
        Settings.AutoKen = v == true
    end
})

UI["AutoV3"] = Tabs.Attacks:Toggle({
    Title = T("自动 V3"),
    Desc = T("自动使用种族 V3 技能"),
    Value = Settings.AutoV3,
    Callback = function(v)
        Settings.AutoV3 = v
    end
})

UI["AutoSoru"] = Tabs.Attacks:Toggle({
    Title = T("自动瞬步"),
    Desc = "Tự động nhấn R để dùng Soru khi mục tiêu cách khoảng 30–300 studs; chỉ tính là đã dùng khi nhân vật thực sự dịch chuyển.",
    Value = Settings.AutoSoru,
    Callback = function(v)
        Settings.AutoSoru = v
    end
})

UI["AutoFlee"] = Tabs.Attacks:Toggle({
    Title = T("自动逃跑"),
    Desc = "Bay lên khi máu chạm ngưỡng; chỉ bắt đầu bay xuống khi hồi thêm 2.000 HP.",
    Value = Settings.AutoFlee,
    Callback = function(v)
        Settings.AutoFlee = v
    end
})

UI["AutoFleeHP"] = Tabs.Attacks:Slider({
    Title = T("逃跑血量阈值(%)"),
    Desc = "Phần trăm máu kích hoạt bay lên; bay xuống khi hồi thêm 2.000 HP (không vượt Max HP).",
    Value = { Min = 1, Max = 100, Default = Settings.AutoFleeHP },
    Step = 1,
    IsTextbox = true,
    Callback = function(v)
        Settings.AutoFleeHP = v
    end
})

UI["ESP"] = Tabs.ESP:Toggle({
    Title = T("启用 ESP"),
    Desc = "Hiển thị thông tin ESP của người chơi khác.",
    Value = Settings.ESP,
    Callback = function(v)
        Settings.ESP = v
        if not v then
            for _, p in ipairs(Players:GetPlayers()) do RemoveESP(p) end
        end
    end
})

UI["ESP_ShowName"] = Tabs.ESP:Toggle({
    Title = T("显示名称"),
    Desc = "Hiển thị tên người chơi phía trên nhân vật.",
    Value = Settings.ESP_ShowName,
    Callback = function(v) Settings.ESP_ShowName = v end
})

UI["ESP_ShowLevel"] = Tabs.ESP:Toggle({
    Title = T("显示等级"),
    Desc = "Hiển thị cấp độ của người chơi trong ESP.",
    Value = Settings.ESP_ShowLevel,
    Callback = function(v) Settings.ESP_ShowLevel = v end
})

UI["ESP_ShowHealth"] = Tabs.ESP:Toggle({
    Title = T("显示血量"),
    Desc = "Hiển thị máu của người chơi trong ESP.",
    Value = Settings.ESP_ShowHealth,
    Callback = function(v) Settings.ESP_ShowHealth = v end
})

UI["ESP_ShowDistance"] = Tabs.ESP:Toggle({
    Title = T("显示距离"),
    Desc = "Hiển thị khoảng cách đến từng người chơi trong ESP.",
    Value = Settings.ESP_ShowDistance,
    Callback = function(v) Settings.ESP_ShowDistance = v end
})

UI["ESP_ShowPVP"] = Tabs.ESP:Toggle({
    Title = T("显示 PVP 状态"),
    Desc = "Hiển thị trạng thái PvP của từng người chơi trong ESP.",
    Value = Settings.ESP_ShowPVP,
    Callback = function(v) Settings.ESP_ShowPVP = v end
})

UI["ESP_FontSize"] = Tabs.ESP:Slider({
    Title = T("字体大小"),
    Desc = "Điều chỉnh kích thước chữ ESP.",
    Value = { Min = 8, Max = 28, Default = Settings.ESP_FontSize },
    Step = 1,
    IsTextbox = true,
    Callback = function(v) Settings.ESP_FontSize = v end
})

UI["ServerRegion"] = Tabs.Server:Dropdown({
    Title = T("服务器区域"),
    Desc = "Chọn khu vực máy chủ khi chuyển server.",
    Values = { T("随机"), "Oregon", "Florida", "Texas", "California", "Hong Kong", "Germany", "Brazil", "Singapore" },
    Multi = false,
    Value = Settings.ServerRegion,
    Callback = function(v) Settings.ServerRegion = v end
})

UI["HopPlayerRange"] = Tabs.Server:Dropdown({
    Title = T("跳服人数范围"),
    Desc = T("只跳到该人数区间的服务器"),
    Values = { "1-12", "3-12", "5-12", "7-12", "9-12" },
    Multi = false,
    Value = Settings.HopPlayerRange,
    Callback = function(v)
        Settings.HopPlayerRange = v
        ApplyPlayerRange(v)
    end
})

UI["HopBountyRange"] = Tabs.Server:Dropdown({
    Title = T("跳服赏金范围"),
    Desc = T("只跳到该赏金以上的服务器"),
    Values = { T("大于3m"), T("大于5m"), T("大于10m"), T("大于15m"), T("大于25m"), T("大于35m"), T("大于50m") },
    Multi = false,
    Value = Settings.HopBountyRange,
    Callback = function(v)
        Settings.HopBountyRange = v
        ApplyBountyRange(v)
    end
})

Tabs.Server:Button({
    Title = T("手动跳服"),
    Desc = "Tìm và tham gia một máy chủ mới ngay bây giờ.",
    Callback = function()
        RequestManualHop()
    end
})

Tabs.Server:Section({
    Title = T("当前服务器 ID"),
    Desc = game.JobId
})

UI["MaxStaySeconds"] = Tabs.Server:Slider({
    Title = T("单服最长停留(秒)"),
    Desc = "Tự động chuyển server khi thời gian ở máy chủ hiện tại đạt giới hạn này.",
    Value = { Min = 60, Max = 1800, Default = Settings.MaxStaySeconds },
    Step = 30,
    IsTextbox = true,
    Callback = function(v)
        Settings.MaxStaySeconds = v
    end
})

UI["LockTimeBounty"] = Tabs.Bounty:Slider({
    Title = T("锁定玩家时间"),
    Desc = "Tự đưa mục tiêu vào blacklist của server khi hết thời gian khóa.",
    Value = { Min = 60, Max = 150, Default = Settings.LockTime },
    Step = 1,
    IsTextbox = true,
    Callback = function(value)
        Settings.LockTime = value
    end
})

UI["HoldWeapon"] = Tabs.Bounty:Dropdown({
    Title = T("手持武器类型"),
    Desc = "Chọn loại vũ khí sẽ trang bị khi săn bounty.",
    Values = { "Melee", "Sword", "Blox Fruit", "Gun" },
    Multi = false,
    Value = Settings.HoldWeapon,
    Callback = function(v) Settings.HoldWeapon = v end
})

UI["SelectTeam"] = Tabs.Bounty:Dropdown({
    Title = T("选择阵营"),
    Desc = "Chọn phe Pirates hoặc Marines.",
    Values = { "Pirates", "Marines" },
    Multi = false,
    Value = Settings.SelectTeam,
    Callback = function(v)
        Settings.SelectTeam = v
        if not ConfigLoading then
            ApplyTeam(v)
        end
    end
})

local HttpService = game:GetService("HttpService")
local CONFIG_FOLDER = "AutoBountyMain"
local LEGACY_CONFIG_FILE = CONFIG_FOLDER .. "/config.json"

local function GetAccountTag()
    local name = "unknown"
    local id = "0"
    if LocalPlayer then
        name = tostring(LocalPlayer.Name or name)
        if LocalPlayer.UserId then id = tostring(LocalPlayer.UserId) end
    end
    name = name:gsub("[^%w_%-]", "_")
    return name .. "_" .. id
end

local ACCOUNT_TAG = GetAccountTag()
local CONFIG_FILE = CONFIG_FOLDER .. "/config_" .. ACCOUNT_TAG .. ".json"
local CONFIG_FALLBACK_FILE = "AutoBountyMain_config_" .. ACCOUNT_TAG .. ".json"

local function EnsureConfigFolder()
    if type(isfolder) == "function" and type(makefolder) == "function" then
        if not isfolder(CONFIG_FOLDER) then
            pcall(makefolder, CONFIG_FOLDER)
        end
        return true
    end
    return false
end

local SYNC_ITEMS = {
    { "AutoBounty", "toggle", function() return Settings.AutoBounty end },
    { "FPSBoost", "toggle", function() return Settings.FPSBoost end },
    { "WaterWalk", "toggle", function() return Settings.WaterWalk end },
    { "LockBountyEnabled", "toggle", function() return Settings.LockBountyEnabled end },
    { "BlackScreenStats", "toggle", function() return Settings.BlackScreenStats end },
    { "LockBountyAmount", "value", function() return FormatBountyMillions(Settings.LockBountyTarget) end },
    { "FastAttack", "toggle", function() return Settings.FastAttack end },
    { "UsePortalShortcut", "toggle", function() return Settings.UsePortalShortcut end },
    { "PauseFastAttackHPPercent", "value", function() return Settings.PauseFastAttackHPPercent end },
    { "FlightSpeed", "value", function() return Settings.FlightSpeed end },
    { "FruitM1", "toggle", function() return Settings.FruitM1 end },
    { "Dragonstorm", "toggle", function() return Settings.Dragonstorm end },
    { "VoidFruitM1", "toggle", function() return Settings.VoidFruitM1 end },
    { "AutoEnablePVP", "toggle", function() return Settings.AutoEnablePVP end },
    { "AutoHaki", "toggle", function() return Settings.AutoHaki end },
    { "AutoKen", "toggle", function() return Settings.AutoKen end },
    { "AutoV3", "toggle", function() return Settings.AutoV3 end },
    { "AutoSoru", "toggle", function() return Settings.AutoSoru end },
    { "OrderedSkillAttack", "toggle", function() return Settings.OrderedSkillAttack end },
    { "AutoFlee", "toggle", function() return Settings.AutoFlee end },
    { "AutoFleeHP", "value", function() return Settings.AutoFleeHP end },
    { "HoldWeapon", "dropdown", function() return Settings.HoldWeapon end },
    { "SelectTeam", "dropdown", function() return Settings.SelectTeam end },
    { "ESP", "toggle", function() return Settings.ESP end },
    { "ESP_ShowName", "toggle", function() return Settings.ESP_ShowName end },
    { "ESP_ShowLevel", "toggle", function() return Settings.ESP_ShowLevel end },
    { "ESP_ShowHealth", "toggle", function() return Settings.ESP_ShowHealth end },
    { "ESP_ShowDistance", "toggle", function() return Settings.ESP_ShowDistance end },
    { "ESP_ShowPVP", "toggle", function() return Settings.ESP_ShowPVP end },
    { "ESP_FontSize", "value", function() return Settings.ESP_FontSize end },
    { "ServerRegion", "dropdown", function() return Settings.ServerRegion end },
    { "HopPlayerRange", "dropdown", function() return Settings.HopPlayerRange end },
    { "HopBountyRange", "dropdown", function() return Settings.HopBountyRange end },
    { "LockTimeBounty", "value", function() return Settings.LockTime end },
    { "MaxStaySeconds", "value", function() return Settings.MaxStaySeconds end },
    { "AutoLoadConfig", "toggle", function() return Settings.AutoLoadConfig end },
    { "AutoSaveConfig", "toggle", function() return Settings.AutoSaveConfig end },
    { "UserWebhookURL", "value", function() return Settings.UserWebhookURL end },
    { "UserWebhookEnabled", "toggle", function() return Settings.UserWebhookEnabled end }
}

for weaponTip, slots in pairs(Settings.SkillOrder) do
    local prefix = weaponTip == "Blox Fruit" and "Fruit" or weaponTip
    for key in pairs(slots) do
        local currentTip, currentKey = weaponTip, key
        local orderId = "SkillOrder_" .. currentTip .. "_" .. currentKey
        table.insert(SYNC_ITEMS, { orderId, "value", function()
            return Settings.SkillOrder[currentTip][currentKey] or 0
        end })
        local holdId = prefix .. "Hold" .. currentKey
        table.insert(SYNC_ITEMS, { holdId, "value", function()
            return Settings.Hold[currentTip][currentKey] or 0.1
        end })
    end
end

local function SetWidgetValue(widget, kind, value)
    local preferSelect = (kind == "dropdown" or kind == "multi")
    local order = preferSelect and { "Select", "Set" } or { "Set", "Select" }
    for _, name in ipairs(order) do
        local fn = widget[name]
        if type(fn) == "function" then
            if select(1, pcall(fn, widget, value)) then return true end
        end
    end
    return false
end

local function SyncUITo()
    for _, item in ipairs(SYNC_ITEMS) do
        local id, kind, getter = item[1], item[2], item[3]
        local widget = UI[id]
        if widget then
            local value = getter()
            if kind == "toggle" then
                value = value == true
            elseif type(value) == "table" then
                local list = {}
                for key, on in pairs(value) do
                    if on then list[#list + 1] = key end
                end
                value = list
            end
            SetWidgetValue(widget, kind, value)
        end
    end
end

local LastSaveError = nil
local LastSaveOk = false

function SaveConfig(silent)
    if type(writefile) ~= "function" then
        LastSaveError = T("执行器不支持 writefile")
        LastSaveOk = false
        return false
    end
    EnsureConfigFolder()
    for _, key in ipairs({ "BountyBase", "AutoBountyBountyBase", "AutoBountyEarned", "AutoBountyRunTime" }) do
        Settings[key] = nil
    end
    local ok, encoded = pcall(function() return HttpService:JSONEncode(Settings) end)
    if not ok then
        LastSaveError = T("序列化失败：") .. tostring(encoded)
        LastSaveOk = false
        return false
    end

    local ok2, err = pcall(writefile, CONFIG_FILE, encoded)
    if not ok2 then
        local ok3, err3 = pcall(writefile, CONFIG_FALLBACK_FILE, encoded)
        if ok3 then
            CONFIG_FILE = CONFIG_FALLBACK_FILE
            ok2, err = true, nil
        else
            err = tostring(err) .. T(" / 回退也失败：") .. tostring(err3)
        end
    end

    if ok2 then
        LastSaveError = nil
        LastSaveOk = true
    else
        LastSaveError = tostring(err)
        LastSaveOk = false
    end

    return ok2 == true
end

local function LoadConfig(silent)
    if type(isfile) ~= "function" or type(readfile) ~= "function" then
        return false
    end
    local source = CONFIG_FILE
    if not isfile(CONFIG_FILE) then
        if type(isfile) == "function" and isfile(CONFIG_FALLBACK_FILE) then
            source = CONFIG_FALLBACK_FILE
        elseif isfile(LEGACY_CONFIG_FILE) then
            source = LEGACY_CONFIG_FILE
        else
            return false
        end
    end
    local ok, raw = pcall(readfile, source)
    if not ok or type(raw) ~= "string" or raw == "" then
        return false
    end
    local ok2, data = pcall(function() return HttpService:JSONDecode(raw) end)
    if not ok2 or type(data) ~= "table" then
        return false
    end

    ApplyConfigTable(data)

    ApplyPlayerRange(Settings.HopPlayerRange)
    ApplyBountyRange(Settings.HopBountyRange)

    local loadedVersion = tonumber(data.ConfigVersion) or 1
    if loadedVersion < 2 then
        for _, holds in pairs(Settings.Hold) do
            for key in pairs(holds) do
                holds[key] = DEFAULT_SKILL_HOLD
            end
        end
        Settings.ConfigVersion = 2
    end
    ConfigLoading = true
    SyncUITo()
    ConfigLoading = false
    if HUD.SetBlackScreenMode then
        HUD.SetBlackScreenMode(Settings.BlackScreenStats == true, true)
    end
    if source ~= CONFIG_FILE then
        SaveConfig(true)
    end
    return true
end

AddSeparator(Tabs.Webhooks, "Discord Webhook")

Tabs.Webhooks:Paragraph({
    Title = "Webhook dành cho Owner",
    Desc = "Webhook owner được khai báo riêng trong source và luôn nhận thông báo kill khi đã điền OWNER_WEBHOOK_URL. Công tắc bên dưới chỉ điều khiển webhook của người dùng."
})

UI["UserWebhookURL"] = Tabs.Webhooks:Input({
    Title = "Webhook cá nhân",
    Desc = "Dán Discord webhook cá nhân. URL được lưu trong cấu hình của bạn.",
    Value = Settings.UserWebhookURL,
    Placeholder = "https://discord.com/api/webhooks/...",
    Type = "Input",
    Callback = function(value)
        Settings.UserWebhookURL = tostring(value or "")
    end
})

UI["UserWebhookEnabled"] = Tabs.Webhooks:Toggle({
    Title = "Bật Webhook cá nhân",
    Desc = "Bật để gửi thông báo kill tới webhook cá nhân. Tắt không ảnh hưởng webhook owner.",
    Value = Settings.UserWebhookEnabled,
    Callback = function(value)
        Settings.UserWebhookEnabled = value == true
    end
})

Tabs.Webhooks:Button({
    Title = "Kiểm tra Webhook",
    Desc = "Gửi thử thông báo Chun Blox Kid — Webhook hoạt động bình thường.",
    AutoSave = false,
    Callback = function()
        if HUD.SendTestWebhook then HUD.SendTestWebhook() end
    end
})

AddSeparator(Tabs.Settings, "Bounty Lock")

UI["LockBountyEnabled"] = Tabs.Settings:Toggle({
    Title = "Lock Bounty",
    Desc = "Kick khi đạt mức bounty mục tiêu hoặc khi phát hiện Bounty At Risk.",
    Value = Settings.LockBountyEnabled,
    Callback = function(value)
        Settings.LockBountyEnabled = value == true
    end
})

local PendingLockBountyInput = FormatBountyMillions(Settings.LockBountyTarget)
UI["LockBountyAmount"] = Tabs.Settings:Input({
    Title = "Bounty Target",
    Desc = "Nhập số bounty. Sau khi áp dụng, giá trị sẽ hiển thị theo dạng M.",
    Value = PendingLockBountyInput,
    Placeholder = "3000000 hoặc 3M",
    Type = "Input",
    AutoSave = false,
    Callback = function(value)
        PendingLockBountyInput = tostring(value or "")
    end
})

UI["ApplyLockBountyAmount"] = Tabs.Settings:Button({
    Title = "Apply Bounty Target",
    Desc = "Lưu ngưỡng bounty được sử dụng bởi Lock Bounty.",
    Callback = function()
        local parsed = ParseBountyAmount(PendingLockBountyInput)
        if not parsed then
            pcall(function()
                WindUI:Notify({ Title = "Invalid Bounty", Content = "Hãy nhập số bounty, ví dụ 3000000 hoặc 3M.", Duration = 3 })
            end)
            return
        end
        Settings.LockBountyTarget = parsed
        PendingLockBountyInput = FormatBountyMillions(parsed)
        local inputWidget = UI["LockBountyAmount"]
        if inputWidget and type(inputWidget.Set) == "function" then
            pcall(function() inputWidget:Set(PendingLockBountyInput) end)
        end
    end
})

AddSeparator(Tabs.Settings, "Display")

UI["BlackScreenStats"] = Tabs.Settings:Toggle({
    Title = "Black Screen Stats",
    Desc = "Che màn hình bằng nền đen, chỉ hiện bounty tổng, bounty ban đầu và thời gian chạy. Có nút SHOW HUD để tắt nhanh.",
    Value = Settings.BlackScreenStats,
    Callback = function(value)
        Settings.BlackScreenStats = value == true
        if HUD.SetBlackScreenMode then
            HUD.SetBlackScreenMode(Settings.BlackScreenStats, true)
        end
    end
})

AddSeparator(Tabs.Settings, "Movement & Performance")

UI["WaterWalk"] = Tabs.Settings:Toggle({
    Title = T("水上行走 / 防落水"),
    Desc = T("加厚水面，并保护追人及瞬步落点"),
    Value = Settings.WaterWalk,
    Callback = function(value)
        Settings.WaterWalk = value == true
        RJR:ApplyWaterWalk(Settings.WaterWalk)
    end
})

UI["FPSBoost"] = Tabs.Settings:Toggle({
    Title = T("性能优化"),
    Desc = T("简化地图与特效，分帧处理"),
    Value = Settings.FPSBoost,
    Callback = function(value)
        Settings.FPSBoost = value == true
        Stay.Performance:SetEnabled(Settings.FPSBoost)
    end
})
Stay.Performance:SetEnabled(Settings.FPSBoost)

AddSeparator(Tabs.Settings, T("配置保存"))

UI["AutoSaveConfig"] = Tabs.Settings:Toggle({
    Title = T("设置变更时自动保存"),
    Desc = "Tự động lưu mỗi khi thay đổi cài đặt.",
    Value = Settings.AutoSaveConfig,
    Callback = function(v)
        Settings.AutoSaveConfig = v
    end
})

UI["AutoLoadConfig"] = Tabs.Settings:Toggle({
    Title = T("启动时自动加载配置"),
    Desc = "Tự động tải cấu hình đã lưu khi script khởi chạy.",
    Value = Settings.AutoLoadConfig,
    Callback = function(v)
        Settings.AutoLoadConfig = v
    end
})

Tabs.Settings:Button({
    Title = T("保存配置"),
    Desc = "Lưu các cài đặt hiện tại vào tệp cấu hình.",
    Callback = function() SaveConfig(false) end
})

local ConfigExport = {}

do
    local KEYWORDS = {
        ["and"] = true, ["break"] = true, ["do"] = true, ["else"] = true, ["elseif"] = true,
        ["end"] = true, ["false"] = true, ["for"] = true, ["function"] = true, ["if"] = true,
        ["in"] = true, ["local"] = true, ["nil"] = true, ["not"] = true, ["or"] = true,
        ["repeat"] = true, ["return"] = true, ["then"] = true, ["true"] = true,
        ["until"] = true, ["while"] = true
    }

    local function IsIdentifierKey(key)
        return type(key) == "string"
            and key:match("^[%a_][%w_]*$") ~= nil
            and not KEYWORDS[key]
    end

    local function Quote(text)
        local escaped = text:gsub("\\", "\\\\"):gsub("\"", "\\\"")
        escaped = escaped:gsub("%c", function(c)
            if c == "\n" then return "\\n" end
            if c == "\r" then return "\\r" end
            if c == "\t" then return "\\t" end
            return string.format("\\%d", string.byte(c))
        end)
        return "\"" .. escaped .. "\""
    end

    local function KeyToLua(key)
        if IsIdentifierKey(key) then return key end
        if type(key) == "number" and key == math.floor(key) then
            return "[" .. string.format("%d", key) .. "]"
        end
        return "[" .. Quote(tostring(key)) .. "]"
    end

    local ToLua

    ToLua = function(value, indent)
        local kind = type(value)
        if kind == "number" then
            if value ~= value or value == math.huge or value == -math.huge then return "0" end
            if value == math.floor(value) and math.abs(value) < 1e15 then
                return string.format("%d", value)
            end
            return string.format("%.14g", value)
        elseif kind == "boolean" then
            return value and "true" or "false"
        elseif kind == "string" then
            return Quote(value)
        elseif kind == "table" then
            local pad = string.rep("    ", indent)
            local inner = string.rep("    ", indent + 1)
            local parts = {}
            local arrayLen = #value
            for i = 1, arrayLen do
                parts[#parts + 1] = inner .. ToLua(value[i], indent + 1)
            end
            local keys = {}
            for key in pairs(value) do
                local isArrayIndex = type(key) == "number" and key >= 1 and key <= arrayLen
                    and key == math.floor(key)
                if not isArrayIndex then
                    keys[#keys + 1] = key
                end
            end
            table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
            for _, key in ipairs(keys) do
                parts[#parts + 1] = inner .. KeyToLua(key) .. " = " .. ToLua(value[key], indent + 1)
            end
            if #parts == 0 then return "{}" end
            return "{\n" .. table.concat(parts, ",\n") .. ",\n" .. pad .. "}"
        end
        return "nil"
    end

    function ConfigExport.Text(data)
        local clean = {}
        for key, value in pairs(data or {}) do
            if not IsSkippedConfigKey(key) and key ~= "UserWebhookURL" then
                clean[key] = value
            end
        end
        return "getgenv().Config = " .. ToLua(clean, 0)
    end
end

local function CopyToClipboard(text)
    if type(text) ~= "string" then return false end
    local writers = {
        setclipboard,
        toclipboard,
        writeclipboard,
        type(syn) == "table" and syn.write_clipboard or nil
    }
    for _, writer in ipairs(writers) do
        if type(writer) == "function" then
            if select(1, pcall(writer, text)) then return true end
        end
    end
    return false
end

-- ═══════════════════════════════════════════════════════════════
-- Discord 标签页（排在标签栏最上方）
-- ═══════════════════════════════════════════════════════════════
Tabs.Discord:Paragraph({
    Title = "Coming Soon",
    Desc = "Cộng đồng Discord của Chun Blox Kid sẽ ra mắt sau."
})

Tabs.Settings:Button({
    Title = T("导出配置到剪切板"),
    Desc = "Sao chép bảng cài đặt để dán vào phía trên dòng loader.",
    AutoSave = false,
    Callback = function()
        CopyToClipboard(ConfigExport.Text(Settings))
    end
})

Tabs.Settings:Button({
    Title = T("加载配置"),
    Desc = "Tải cấu hình đã lưu cho tài khoản này.",
    Callback = function() LoadConfig(false) end
})

Tabs.Settings:Button({
    Title = T("删除配置"),
    Desc = "Xóa tệp cấu hình đã lưu cho tài khoản này.",
    AutoSave = false,
    Callback = function()
        if type(delfile) == "function" and type(isfile) == "function" and isfile(CONFIG_FILE) then
            pcall(delfile, CONFIG_FILE)
        end
    end
})

local LastSavedSnapshot = nil
task.spawn(function()
    while true do
        task.wait(1)
        if Settings.AutoSaveConfig and type(writefile) == "function" and not ConfigLoading then
            local ok, snapshot = pcall(function() return HttpService:JSONEncode(Settings) end)
            if ok and snapshot then
                if snapshot ~= LastSavedSnapshot then
                    SaveConfig(true)
                    LastSavedSnapshot = snapshot
                end
            end
        end
    end
end)

Window:SelectTab(Tabs.Bounty.Index)

if Settings.AutoLoadConfig then
    task.spawn(function()
        task.wait(0.5)
        LoadConfig(true)
        if InjectedConfig then
            ConfigLoading = true
            ApplyConfigTable(InjectedConfig)
            SyncUITo()
            ConfigLoading = false
            if HUD.SetBlackScreenMode then
                HUD.SetBlackScreenMode(Settings.BlackScreenStats == true, true)
            end
            if Settings.AutoSaveConfig then
                SaveConfig(true)
            end
        end
        ConfigLoading = false
        TeamConfigReady = true
        local ok, snapshot = pcall(function() return HttpService:JSONEncode(Settings) end)
        if ok then LastSavedSnapshot = snapshot end
    end)
else
    ConfigLoading = false
    if InjectedConfig then
        ApplyConfigTable(InjectedConfig)
        SyncUITo()
        if HUD.SetBlackScreenMode then
            HUD.SetBlackScreenMode(Settings.BlackScreenStats == true, true)
        end
    end
    TeamConfigReady = true
    if Settings.AutoSaveConfig then
        SaveConfig(true)
        local ok, snapshot = pcall(function() return HttpService:JSONEncode(Settings) end)
        if ok then LastSavedSnapshot = snapshot end
    end
end


if getgenv then getgenv().AutoBountyMainReady = true end



