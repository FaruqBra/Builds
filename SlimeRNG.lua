-- ====================================================
-- AUTO GENERATED BUILD FILE
-- YOURHUB
-- ====================================================


-- ====================================================
-- FILE: Shared/Constants.lua
-- ====================================================

--[[
    YourHub - Shared/Constants.lua
    Constant values yang tidak berubah.
    Magic numbers WAJIB ada di sini, TIDAK di dalam code.
]]

local Constants = {}

-- ============================================================
-- SCHEDULER INTERVALS (dalam detik)
-- Disesuaikan untuk mobile optimization
-- ============================================================
Constants.Intervals = {
    FAST     = 0.1,   -- untuk time-sensitive tasks
    NORMAL   = 0.25,  -- default untuk combat/farm
    SLOW     = 0.5,   -- untuk non-critical checks
    LAZY     = 1.0,   -- untuk UI update, dll
    VERY_LAZY = 3.0,  -- untuk cache refresh
}

-- ============================================================
-- CACHE REFRESH INTERVAL
-- ============================================================
Constants.CACHE_REFRESH = 3.0  -- detik

-- ============================================================
-- FEATURE DEFAULTS
-- ============================================================
Constants.AutoFarm = {
    DEFAULT_RANGE    = 50,   -- studs
    MAX_RANGE        = 200,  -- studs
    TELEPORT_COOLDOWN = 0.3, -- detik antar teleport
}

Constants.AutoRoll = {
    DEFAULT_DELAY   = 0.15,  -- detik antar roll
    MIN_DELAY       = 0.05,
    MAX_DELAY       = 2.0,
}

Constants.AutoPotion = {
    DEFAULT_DELAY  = 1.0,
    CHECK_INTERVAL = 2.0,
}

Constants.ESP = {
    MAX_DISTANCE  = 500,     -- max render distance ESP
    UPDATE_RATE   = 0.1,     -- update setiap N detik
    BOX_THICKNESS = 2,
}

Constants.Fly = {
    DEFAULT_SPEED = 50,
    MIN_SPEED     = 10,
    MAX_SPEED     = 200,
}

-- ============================================================
-- UI CONSTANTS
-- ============================================================
Constants.UI = {
    WINDOW_WIDTH   = 380,
    WINDOW_HEIGHT  = 480,
    TAB_HEIGHT     = 36,
    COMPONENT_HEIGHT = 34,
    PADDING        = 8,
    CORNER_RADIUS  = 8,
    ANIMATION_TIME = 0.2,  -- minimal tween time (mobile)
}

-- ============================================================
-- NOTIFICATION
-- ============================================================
Constants.Notification = {
    DEFAULT_DURATION = 3.0,
    MAX_VISIBLE      = 3,
    OFFSET_Y         = 60,
}

-- ============================================================
-- COLORS (tambahan di luar Theme)
-- ============================================================
Constants.Colors = {
    SUCCESS = Color3.fromRGB(100, 220, 130),
    ERROR   = Color3.fromRGB(220, 80, 80),
    WARNING = Color3.fromRGB(220, 180, 60),
    INFO    = Color3.fromRGB(80, 160, 220),
}

-- return removed


-- ====================================================
-- FILE: Shared/Globals.lua
-- ====================================================

--[[
    YourHub - Shared/Globals.lua
    Global state dan service references.
    Accessible dari semua module.
]]

local Globals = {}

-- ============================================================
-- SERVICES
-- ============================================================
Globals.Services = {
    Players           = game:GetService("Players"),
    RunService        = game:GetService("RunService"),
    ReplicatedStorage = game:GetService("ReplicatedStorage"),
    UserInputService  = game:GetService("UserInputService"),
    TweenService      = game:GetService("TweenService"),
    Workspace         = game:GetService("Workspace"),
    CoreGui           = game:GetService("CoreGui"),
    TextService       = game:GetService("TextService"),
}

-- ============================================================
-- LOCAL PLAYER (shorthand)
-- ============================================================
Globals.LocalPlayer = Globals.Services.Players.LocalPlayer

-- ============================================================
-- HUB STATE
-- ============================================================
Globals.State = {
    HubOpen    = true,
    CurrentTab = "Main",
    LastError  = nil,
    FPS        = 0,
}

-- ============================================================
-- RUNTIME INFO
-- ============================================================
Globals.Runtime = {
    StartTime  = tick(),
    Platform   = "Mobile",  -- bisa detect otomatis
    IsStudio   = game:GetService("RunService"):IsStudio(),
}

-- Detect platform
local UserInputService = game:GetService("UserInputService")
if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
    Globals.Runtime.Platform = "Mobile"
elseif UserInputService.KeyboardEnabled then
    Globals.Runtime.Platform = "PC"
end

-- return removed


-- ====================================================
-- FILE: Config/Flags.lua
-- ====================================================

--[[
    YourHub - Config/Flags.lua

    SINGLE SOURCE OF TRUTH untuk feature state.
    UI HANYA mengubah nilai di sini.
    Features HANYA membaca nilai dari sini.

    Pattern:
    - UI: toggle → Flags.AutoFarm = true
    - Feature: if Flags.AutoFarm then ... end
]]

local Flags = {}

-- ============================================================
-- UNIVERSAL FEATURES
-- ============================================================
Flags.ESP              = false
Flags.ESP_ShowMobs     = true
Flags.ESP_ShowDrops    = true
Flags.ESP_ShowPlayers  = false
Flags.ESP_MaxDistance  = 500

Flags.Fly              = false
Flags.FlySpeed         = 50

Flags.NoClip           = false

Flags.Teleport         = false  -- TP ke target aktif

-- ============================================================
-- SLIME RNG — FARMING
-- ============================================================
Flags.AutoFarm         = false
Flags.AutoFarm_Range   = 50    -- stud radius
Flags.AutoFarm_UseTP   = true  -- teleport ke mob atau tidak

-- ============================================================
-- SLIME RNG — ROLLING
-- ============================================================
Flags.AutoRoll         = false
Flags.AutoRoll_Delay   = 0.15  -- detik antar roll

-- ============================================================
-- SLIME RNG — POTION
-- ============================================================
Flags.AutoPotion         = false
Flags.AutoPotion_MinHP   = 50   -- persen HP minimal sebelum pakai potion

-- ============================================================
-- SLIME RNG — CRAFT
-- ============================================================
Flags.AutoCraft          = false
Flags.AutoCraft_Target   = "Crafty"  -- nama slime target

-- ============================================================
-- SLIME RNG — UPGRADE
-- ============================================================
Flags.AutoUpgrade        = false
Flags.AutoUpgrade_Target = "Damage"  -- stat yang di-upgrade

-- ============================================================
-- SLIME RNG — PET
-- ============================================================
Flags.AutoEquipBestPet   = false

-- ============================================================
-- SLIME RNG — ZONE
-- ============================================================
Flags.AutoBuyZone        = false
Flags.AutoTeleportZone   = false
Flags.AutoTeleportZone_Target = 1  -- zone number target

-- ============================================================
-- RESET ALL FLAGS
-- ============================================================
function Flags.ResetAll()
    Flags.ESP              = false
    Flags.Fly              = false
    Flags.NoClip           = false
    Flags.Teleport         = false
    Flags.AutoFarm         = false
    Flags.AutoRoll         = false
    Flags.AutoPotion       = false
    Flags.AutoCraft        = false
    Flags.AutoUpgrade      = false
    Flags.AutoEquipBestPet = false
    Flags.AutoBuyZone      = false
    Flags.AutoTeleportZone = false
    print("[Flags] ✓ Semua flags direset.")
end

-- ============================================================
-- CALLBACK SYSTEM (opsional, untuk UI sync)
-- ============================================================
local _callbacks = {}

function Flags.OnChange(flagName, callback)
    if not _callbacks[flagName] then
        _callbacks[flagName] = {}
    end
    table.insert(_callbacks[flagName], callback)
end

function Flags.Set(flagName, value)
    Flags[flagName] = value
    -- Trigger callbacks
    if _callbacks[flagName] then
        for _, cb in ipairs(_callbacks[flagName]) do
            pcall(cb, value)
        end
    end
end

-- return removed


-- ====================================================
-- FILE: Config/Settings.lua
-- ====================================================

--[[
    YourHub - Config/Settings.lua
    User-configurable settings yang bisa diubah dari UI.
    Berbeda dari Flags: ini adalah konfigurasi, bukan on/off toggle.
]]

local Settings = {}

-- ============================================================
-- HUB SETTINGS
-- ============================================================
Settings.Hub = {
    ShowWatermark  = true,
    WatermarkText  = "YourHub v1.0",
    NotifEnabled   = true,
    DebugMode      = false,  -- tampilkan debug info
}

-- ============================================================
-- FARM SETTINGS
-- ============================================================
Settings.Farm = {
    Range           = 50,
    TeleportDelay   = 0.3,  -- cooldown antar teleport
    AttackDelay     = 0.1,
    TargetPriority  = "Nearest",  -- "Nearest" | "Furthest" | "Lowest HP"
}

-- ============================================================
-- ROLL SETTINGS
-- ============================================================
Settings.Roll = {
    Delay       = 0.15,
    StopOnRoll  = "",       -- nama slime yang kalau dapat, stop roll
    UseGamepass = false,
}

-- ============================================================
-- ESP SETTINGS
-- ============================================================
Settings.ESP = {
    BoxColor     = Color3.fromRGB(255, 50, 50),
    TextColor    = Color3.fromRGB(255, 255, 255),
    MaxDistance  = 500,
    ShowName     = true,
    ShowDistance = true,
    ShowHP       = false,
}

-- ============================================================
-- FLY SETTINGS
-- ============================================================
Settings.Fly = {
    Speed    = 50,
    MaxSpeed = 200,
}

-- ============================================================
-- UI SETTINGS
-- ============================================================
Settings.UI = {
    Theme = "Dark",  -- "Dark" | "Light" | "Purple"
    Scale = 1.0,     -- UI scale factor
}

-- return removed


-- ====================================================
-- FILE: Core/Cache.lua
-- ====================================================

--[[
    YourHub - Core/Cache.lua

    Cache system untuk objects di workspace.
    TIDAK scan workspace setiap frame.
    Refresh berkala dengan interval yang sudah ditentukan.

    Fitur:
    - Cache mobs, drops, chests, dll
    - Auto-refresh tiap N detik
    - Lazy refresh (hanya refresh jika diminta dan sudah expired)
    - Memory efficient
]]

local RunService = game:GetService("RunService")
-- require removed

local Cache = {}

-- ============================================================
-- CONFIG
-- ============================================================
local CACHE_REFRESH_INTERVAL = 3.0  -- refresh tiap 3 detik (mobile optimized)

-- ============================================================
-- INTERNAL STATE
-- ============================================================
local _folders    = {}   -- folder references dari game config
local _cache      = {}   -- { folderName = { objects } }
local _lastRefresh = {}  -- { folderName = lastRefreshTime }
local _initialized = false

-- ============================================================
-- INIT
-- ============================================================
function Cache.Init()
    _folders     = {}
    _cache       = {}
    _lastRefresh = {}
    _initialized  = true
    print("[Cache] ✓ Inisialisasi selesai.")
end

-- ============================================================
-- LOAD FOLDERS DARI GAME CONFIG
-- Dipanggil setelah game config di-load
-- ============================================================
function Cache.LoadFolders(folders)
    assert(type(folders) == "table", "[Cache] folders harus table")

    for name, folder in pairs(folders) do
        if folder and folder.Parent then
            _folders[name] = folder
            _cache[name]   = {}
            _lastRefresh[name] = 0
            print("[Cache] ✓ Folder terdaftar: " .. name)
        else
            warn("[Cache] Folder tidak valid: " .. tostring(name))
        end
    end

    -- Register refresh task ke Scheduler
    Scheduler.AddTask("__Cache_Refresh", function()
        Cache.RefreshAll()
    end, CACHE_REFRESH_INTERVAL)
end

-- ============================================================
-- REFRESH SATU FOLDER
-- ============================================================
function Cache.Refresh(folderName)
    local folder = _folders[folderName]
    if not folder or not folder.Parent then
        _cache[folderName] = {}
        -- return removed

    -- GetChildren() lebih ringan dari GetDescendants()
    local objects = folder:GetChildren()
    _cache[folderName] = objects
    _lastRefresh[folderName] = tick()
end

-- ============================================================
-- REFRESH SEMUA FOLDERS
-- ============================================================
function Cache.RefreshAll()
    for name, _ in pairs(_folders) do
        Cache.Refresh(name)
    end
end

-- ============================================================
-- GET CACHED OBJECTS
-- Lazy refresh: jika cache sudah expired, refresh dulu
-- ============================================================
function Cache.Get(folderName)
    if not _cache[folderName] then
        warn("[Cache] Folder tidak ditemukan: " .. tostring(folderName))
        return {}
    end

    -- Lazy refresh jika sudah expired
    local lastRefresh = _lastRefresh[folderName] or 0
    if tick() - lastRefresh > CACHE_REFRESH_INTERVAL then
        Cache.Refresh(folderName)
    end

    -- return removed[folderName] or {}
end

-- ============================================================
-- GET NEAREST OBJECT dari position
-- Berguna untuk AutoFarm targeting
-- ============================================================
function Cache.GetNearest(folderName, position, maxDistance)
    maxDistance = maxDistance or math.huge

    local objects  = Cache.Get(folderName)
    local nearest  = nil
    local nearestDist = maxDistance

    for _, obj in ipairs(objects) do
        -- Support model dengan PrimaryPart atau part biasa
        local part = nil
        if obj:IsA("Model") then
            part = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
        elseif obj:IsA("BasePart") then
            part = obj
        end

        if part then
            local dist = (part.Position - position).Magnitude
            if dist < nearestDist then
                nearestDist = dist
                nearest     = obj
            end
        end
    end

    -- return removed, nearestDist
end

-- ============================================================
-- GET ALL OBJECTS dalam radius
-- ============================================================
function Cache.GetInRadius(folderName, position, radius)
    local objects = Cache.Get(folderName)
    local result  = {}

    for _, obj in ipairs(objects) do
        local part = nil
        if obj:IsA("Model") then
            part = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
        elseif obj:IsA("BasePart") then
            part = obj
        end

        if part then
            local dist = (part.Position - position).Magnitude
            if dist <= radius then
                table.insert(result, obj)
            end
        end
    end

    -- return removed
end

-- ============================================================
-- CLEAR CACHE
-- ============================================================
function Cache.Clear()
    _cache       = {}
    _lastRefresh = {}
    _folders     = {}
    print("[Cache] ✓ Cache dibersihkan.")
end

-- ============================================================
-- DEBUG INFO
-- ============================================================
function Cache.GetInfo()
    local info = {}
    for name, objects in pairs(_cache) do
        info[name] = #objects
    end
    -- return removed
end

-- return removed


-- ====================================================
-- FILE: Core/Connections.lua
-- ====================================================

--[[
    YourHub - Core/Connections.lua

    Connection lifecycle manager.
    Semua RBXScriptConnection WAJIB disimpan di sini.
    Auto-cleanup saat hub destroy atau re-execute.

    MENCEGAH:
    - Memory leak
    - Duplicate connections
    - Zombie connections
]]

local Connections = {}

-- ============================================================
-- INTERNAL STATE
-- ============================================================
local _connections = {}  -- { name = RBXScriptConnection }
local _initialized  = false

-- ============================================================
-- INIT
-- ============================================================
function Connections.Init()
    _connections = {}
    _initialized  = true
    print("[Connections] ✓ Inisialisasi selesai.")
end

-- ============================================================
-- ADD CONNECTION
-- name: string identifier (unik per feature/sistem)
-- conn: RBXScriptConnection
-- ============================================================
function Connections.Add(name, conn)
    assert(type(name) == "string", "[Connections] name harus string")
    assert(conn ~= nil,            "[Connections] conn tidak boleh nil")

    -- Disconnect yang lama jika ada nama yang sama
    if _connections[name] then
        local ok = pcall(function()
            _connections[name]:Disconnect()
        end)
        if not ok then
            warn("[Connections] Gagal disconnect lama: " .. name)
        end
    end

    _connections[name] = conn
end

-- ============================================================
-- REMOVE & DISCONNECT SATU CONNECTION
-- ============================================================
function Connections.Remove(name)
    if _connections[name] then
        local ok = pcall(function()
            _connections[name]:Disconnect()
        end)
        if not ok then
            warn("[Connections] Gagal disconnect: " .. name)
        end
        _connections[name] = nil
    end
end

-- ============================================================
-- CLEANUP SEMUA CONNECTIONS
-- Dipanggil saat re-execute atau cleanup
-- ============================================================
function Connections.CleanupAll()
    local count = 0
    for name, conn in pairs(_connections) do
        local ok = pcall(function()
            conn:Disconnect()
        end)
        if ok then
            count = count + 1
        else
            warn("[Connections] Gagal disconnect saat cleanup: " .. name)
        end
    end
    _connections = {}
    print("[Connections] ✓ " .. count .. " connections dibersihkan.")
end

-- ============================================================
-- CLEANUP BERDASARKAN PREFIX
-- Berguna untuk cleanup feature tertentu
-- Contoh: Connections.CleanupByPrefix("ESP_")
-- ============================================================
function Connections.CleanupByPrefix(prefix)
    for name, conn in pairs(_connections) do
        if name:sub(1, #prefix) == prefix then
            pcall(function() conn:Disconnect() end)
            _connections[name] = nil
        end
    end
end

-- ============================================================
-- IS CONNECTED?
-- ============================================================
function Connections.IsConnected(name)
    local conn = _connections[name]
    if conn == nil then -- return removed end
    -- RBXScriptConnection memiliki property .Connected
    local ok, result = pcall(function() -- return removed.Connected end)
    -- return removed and result or false
end

-- ============================================================
-- COUNT (debugging)
-- ============================================================
function Connections.Count()
    local count = 0
    for _ in pairs(_connections) do count = count + 1 end
    -- return removed
end

-- ============================================================
-- GET LIST (debugging)
-- ============================================================
function Connections.GetList()
    local list = {}
    for name in pairs(_connections) do
        table.insert(list, name)
    end
    -- return removed
end

-- return removed


-- ====================================================
-- FILE: Core/Globals.lua
-- ====================================================

--[[
    YourHub - Shared/Globals.lua
    Global state dan service references.
    Accessible dari semua module.
]]

local Globals = {}

-- ============================================================
-- SERVICES
-- ============================================================
Globals.Services = {
    Players           = game:GetService("Players"),
    RunService        = game:GetService("RunService"),
    ReplicatedStorage = game:GetService("ReplicatedStorage"),
    UserInputService  = game:GetService("UserInputService"),
    TweenService      = game:GetService("TweenService"),
    Workspace         = game:GetService("Workspace"),
    CoreGui           = game:GetService("CoreGui"),
    TextService       = game:GetService("TextService"),
}

-- ============================================================
-- LOCAL PLAYER (shorthand)
-- ============================================================
Globals.LocalPlayer = Globals.Services.Players.LocalPlayer

-- ============================================================
-- HUB STATE
-- ============================================================
Globals.State = {
    HubOpen    = true,
    CurrentTab = "Main",
    LastError  = nil,
    FPS        = 0,
}

-- ============================================================
-- RUNTIME INFO
-- ============================================================
Globals.Runtime = {
    StartTime  = tick(),
    Platform   = "Mobile",  -- bisa detect otomatis
    IsStudio   = game:GetService("RunService"):IsStudio(),
}

-- Detect platform
local UserInputService = game:GetService("UserInputService")
if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
    Globals.Runtime.Platform = "Mobile"
elseif UserInputService.KeyboardEnabled then
    Globals.Runtime.Platform = "PC"
end

-- return removed


-- ====================================================
-- FILE: Core/Init.lua
-- ====================================================

--[[
    YourHub - Core/Init.lua
    Bootstrap semua core systems.
    TIDAK mengandung game-specific logic.
]]

local Init = {}

-- Track apakah sudah di-init (re-execute safety)
local _initialized = false

function Init.Init()
    if _initialized then
        warn("[Core/Init] Sudah di-init sebelumnya, skip.")
        -- return removed

    -- Init Connections manager
    -- require removed
    Connections.Init()

    -- Init Remotes manager
    -- require removed
    Remotes.Init()

    -- Init Cache
    -- require removed
    Cache.Init()

    -- Init Scheduler (belum start, hanya setup)
    -- require removed
    Scheduler.Init()

    -- Init Utilities
    -- require removed
    Utilities.Init()

    _initialized = true
    print("[Core/Init] ✓ Semua core systems siap.")
end

function Init.IsInitialized()
    -- return removed
end

function Init.Reset()
    _initialized = false
end

-- return removed


-- ====================================================
-- FILE: Core/Remotes.lua
-- ====================================================

--[[
    YourHub - Core/Remotes.lua

    Remote scan & cache system.
    Scan remote SEKALI SAJA, simpan reference.
    TIDAK FindFirstChild berulang kali.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Remotes = {}

-- ============================================================
-- INTERNAL STATE
-- ============================================================
local _remoteCache = {}  -- { name = RemoteEvent/RemoteFunction }
local _initialized  = false

-- ============================================================
-- INIT
-- ============================================================
function Remotes.Init()
    _remoteCache = {}
    _initialized  = true
    print("[Remotes] ✓ Inisialisasi selesai.")
end

-- ============================================================
-- LOAD DARI GAME CONFIG
-- Config format: { RemoteName = RemoteInstance, ... }
-- ============================================================
function Remotes.LoadFromConfig(remotesConfig)
    assert(type(remotesConfig) == "table", "[Remotes] remotesConfig harus table")

    for name, remote in pairs(remotesConfig) do
        if remote and remote.Parent then
            _remoteCache[name] = remote
            print("[Remotes] ✓ Remote cached: " .. name)
        else
            warn("[Remotes] Remote tidak valid atau tidak ditemukan: " .. tostring(name))
        end
    end
end

-- ============================================================
-- GET REMOTE
-- ============================================================
function Remotes.Get(name)
    local remote = _remoteCache[name]
    if not remote then
        warn("[Remotes] Remote tidak ditemukan di cache: " .. tostring(name))
        -- return removed
    end
    -- return removed
end

-- ============================================================
-- FIRE REMOTE EVENT (safe)
-- ============================================================
function Remotes.Fire(name, ...)
    local remote = Remotes.Get(name)
    if remote and remote:IsA("RemoteEvent") then
        local ok, err = pcall(function()
            remote:FireServer(...)
        end)
        if not ok then
            warn("[Remotes] Gagal fire remote '" .. name .. "': " .. tostring(err))
        end
    else
        warn("[Remotes] Remote '" .. name .. "' bukan RemoteEvent atau tidak ditemukan.")
    end
end

-- ============================================================
-- INVOKE REMOTE FUNCTION (safe, dengan timeout)
-- ============================================================
function Remotes.Invoke(name, ...)
    local remote = Remotes.Get(name)
    if remote and remote:IsA("RemoteFunction") then
        local args = {...}
        local ok, result = pcall(function()
            -- return removed:InvokeServer(table.unpack(args))
        end)
        if ok then
            -- return removed
        else
            warn("[Remotes] Gagal invoke remote '" .. name .. "': " .. tostring(result))
            -- return removed
        end
    else
        warn("[Remotes] Remote '" .. name .. "' bukan RemoteFunction atau tidak ditemukan.")
        -- return removed
    end
end

-- ============================================================
-- SCAN CUSTOM PATH
-- Untuk scan remote yang tidak ada di config
-- ============================================================
function Remotes.ScanPath(parent, name)
    if _remoteCache[name] then
        -- return removed[name]
    end

    local remote = parent:FindFirstChild(name, true)
    if remote then
        _remoteCache[name] = remote
        -- return removed
    end

    -- return removed
end

-- ============================================================
-- CLEAR
-- ============================================================
function Remotes.Clear()
    _remoteCache = {}
end

-- ============================================================
-- GET ALL (debugging)
-- ============================================================
function Remotes.GetAll()
    -- return removed
end

-- return removed


-- ====================================================
-- FILE: Core/Scheduler.lua
-- ====================================================

--[[
    YourHub - Core/Scheduler.lua

    INI JANTUNG HUB.
    SATU Heartbeat untuk semua tasks.
    TIDAK ada while true do di features.
    TIDAK ada spam task.spawn.

    Cara kerja:
    - Feature memanggil Scheduler.AddTask("nama", fn, interval)
    - Scheduler tick semua task berdasarkan interval masing-masing
    - CPU ringan, mobile optimized
]]

local RunService    = game:GetService("RunService")
-- require removed

local Scheduler = {}

-- ============================================================
-- INTERNAL STATE
-- ============================================================
local _tasks       = {}   -- { name, fn, interval, lastRun, enabled }
local _running     = false
local _heartbeatConn = nil

-- ============================================================
-- INIT
-- ============================================================
function Scheduler.Init()
    _tasks = {}
    _running = false
    print("[Scheduler] ✓ Inisialisasi selesai.")
end

-- ============================================================
-- ADD TASK
-- Params:
--   name     : string  - unique task name
--   fn       : function(dt) - callback, dt = delta time
--   interval : number  - interval dalam detik (e.g. 0.1, 0.25, 1.0)
-- ============================================================
function Scheduler.AddTask(name, fn, interval)
    assert(type(name) == "string",    "[Scheduler] Task name harus string")
    assert(type(fn) == "function",    "[Scheduler] Task fn harus function")
    assert(type(interval) == "number","[Scheduler] Task interval harus number")
    assert(interval > 0,              "[Scheduler] Task interval harus > 0")

    -- Jika sudah ada task dengan nama sama, replace
    if _tasks[name] then
        _tasks[name].fn       = fn
        _tasks[name].interval = interval
        print("[Scheduler] ✓ Task diperbarui: " .. name)
        -- return removed

    _tasks[name] = {
        name    = name,
        fn      = fn,
        interval = interval,
        lastRun = 0,
        enabled = true,
    }

    print("[Scheduler] ✓ Task ditambahkan: " .. name .. " (interval: " .. interval .. "s)")
end

-- ============================================================
-- REMOVE TASK
-- ============================================================
function Scheduler.RemoveTask(name)
    if _tasks[name] then
        _tasks[name] = nil
        print("[Scheduler] Task dihapus: " .. name)
    end
end

-- ============================================================
-- SET TASK ENABLED/DISABLED
-- ============================================================
function Scheduler.SetEnabled(name, enabled)
    if _tasks[name] then
        _tasks[name].enabled = enabled
    end
end

-- ============================================================
-- GET TASK LIST (untuk debugging)
-- ============================================================
function Scheduler.GetTasks()
    local list = {}
    for name, task in pairs(_tasks) do
        table.insert(list, {
            name     = name,
            interval = task.interval,
            enabled  = task.enabled,
        })
    end
    -- return removed
end

-- ============================================================
-- START — satu Heartbeat untuk semua tasks
-- ============================================================
function Scheduler.Start()
    if _running then
        warn("[Scheduler] Sudah berjalan, skip Start().")
        -- return removed

    _running = true
    print("[Scheduler] ✓ Scheduler dimulai.")

    -- SATU HEARTBEAT untuk semua tasks
    _heartbeatConn = RunService.Heartbeat:Connect(function(dt)
        if not _running then -- return removed

        local now = tick()

        for name, taskData in pairs(_tasks) do
            if taskData.enabled then
                local elapsed = now - taskData.lastRun
                if elapsed >= taskData.interval then
                    taskData.lastRun = now

                    -- Protected call agar error satu task tidak crash semua
                    local ok, err = pcall(taskData.fn, dt)
                    if not ok then
                        warn("[Scheduler] Error di task '" .. name .. "': " .. tostring(err))
                        -- Opsional: disable task yang error berulang
                        -- taskData.enabled = false
                    end
                end
            end
        end
    end)

    -- Simpan connection ke manager
    Connections.Add("__Scheduler_Heartbeat", _heartbeatConn)
end

-- ============================================================
-- STOP
-- ============================================================
function Scheduler.Stop()
    _running = false

    if _heartbeatConn then
        _heartbeatConn:Disconnect()
        _heartbeatConn = nil
    end

    _tasks = {}
    print("[Scheduler] ✓ Scheduler dihentikan.")
end

-- ============================================================
-- PAUSE / RESUME
-- ============================================================
function Scheduler.Pause()
    _running = false
end

function Scheduler.Resume()
    _running = true
end

-- return removed


-- ====================================================
-- FILE: Core/Utilities.lua
-- ====================================================

--[[
    YourHub - Core/Utilities.lua
    Helper functions yang dipakai di seluruh hub.
    Tidak ada game-specific logic di sini.
]]

local Players    = game:GetService("Players")
local RunService = game:GetService("RunService")

local Utilities = {}

-- ============================================================
-- INIT
-- ============================================================
function Utilities.Init()
    print("[Utilities] ✓ Inisialisasi selesai.")
end

-- ============================================================
-- PLAYER HELPERS
-- ============================================================
function Utilities.GetLocalPlayer()
    -- return removed.LocalPlayer
end

function Utilities.GetCharacter()
    -- return removed.LocalPlayer and Players.LocalPlayer.Character
end

function Utilities.GetRootPart()
    local char = Utilities.GetCharacter()
    -- return removed and char:FindFirstChild("HumanoidRootPart")
end

function Utilities.GetHumanoid()
    local char = Utilities.GetCharacter()
    -- return removed and char:FindFirstChildOfClass("Humanoid")
end

function Utilities.GetPosition()
    local root = Utilities.GetRootPart()
    -- return removed and root.Position or Vector3.new(0, 0, 0)
end

-- ============================================================
-- TELEPORT SAFE
-- ============================================================
function Utilities.Teleport(position, yOffset)
    yOffset = yOffset or 3
    local root = Utilities.GetRootPart()
    if root then
        local target = Vector3.new(position.X, position.Y + yOffset, position.Z)
        root.CFrame = CFrame.new(target)
        -- return removed
    end
    -- return removed
end

function Utilities.TeleportToPart(part, yOffset)
    yOffset = yOffset or 3
    if part and part.Parent then
        -- return removed.Teleport(part.Position, yOffset)
    end
    -- return removed
end

-- ============================================================
-- DISTANCE
-- ============================================================
function Utilities.Distance(a, b)
    if typeof(a) == "Vector3" and typeof(b) == "Vector3" then
        return (a - b).Magnitude
    end
    -- Support instances dengan Position property
    local posA = a and (a.Position or (a.PrimaryPart and a.PrimaryPart.Position))
    local posB = b and (b.Position or (b.PrimaryPart and b.PrimaryPart.Position))
    if posA and posB then
        return (posA - posB).Magnitude
    end
    -- return removed.huge
end

-- ============================================================
-- MATH HELPERS
-- ============================================================
function Utilities.Clamp(value, min, max)
    -- return removed.max(min, math.min(max, value))
end

function Utilities.Round(value, decimals)
    decimals = decimals or 0
    local factor = 10 ^ decimals
    -- return removed.floor(value * factor + 0.5) / factor
end

function Utilities.Lerp(a, b, t)
    -- return removed + (b - a) * t
end

-- ============================================================
-- STRING HELPERS
-- ============================================================
function Utilities.Trim(s)
    -- return removed:match("^%s*(.-)%s*$")
end

function Utilities.Contains(str, pattern)
    -- return removed:lower():find(pattern:lower(), 1, true) ~= nil
end

-- ============================================================
-- TABLE HELPERS
-- ============================================================
function Utilities.TableHas(tbl, value)
    for _, v in ipairs(tbl) do
        if v == value then -- return removed end
    end
    -- return removed
end

function Utilities.TableKeys(tbl)
    local keys = {}
    for k in pairs(tbl) do table.insert(keys, k) end
    -- return removed
end

function Utilities.TableLength(tbl)
    local count = 0
    for _ in pairs(tbl) do count = count + 1 end
    -- return removed
end

-- ============================================================
-- WAIT SAFE (tidak block scheduler)
-- ============================================================
function Utilities.SafeWait(seconds)
    -- Gunakan task.wait yang lebih efisien dari wait()
    task.wait(seconds)
end

-- ============================================================
-- PCALL WRAPPER dengan logging
-- ============================================================
function Utilities.TryCatch(fn, context)
    context = context or "Unknown"
    local ok, err = pcall(fn)
    if not ok then
        warn("[" .. context .. "] Error: " .. tostring(err))
    end
    -- return removed, err
end

-- ============================================================
-- IS ALIVE (character check)
-- ============================================================
function Utilities.IsAlive()
    local humanoid = Utilities.GetHumanoid()
    -- return removed and humanoid.Health > 0
end

-- ============================================================
-- GET MODEL ROOT POSITION
-- ============================================================
function Utilities.GetModelPosition(model)
    if model:IsA("Model") then
        local primary = model.PrimaryPart
        if primary then -- return removed.Position end
        local part = model:FindFirstChildWhichIsA("BasePart")
        if part then -- return removed.Position end
    elseif model:IsA("BasePart") then
        -- return removed.Position
    end
    -- return removed
end

-- return removed


-- ====================================================
-- FILE: Features/Universal/ESP.lua
-- ====================================================

--[[
    YourHub - Features/Universal/ESP.lua

    ESP Universal — bekerja untuk semua game.
    BillboardGui per object.
    Update via Scheduler (TIDAK per Heartbeat frame).
    Max distance filter untuk performa mobile.
]]

local Players   = game:GetService("Players")
local RunService = game:GetService("RunService")

-- require removed
-- require removed
-- require removed
-- require removed
-- require removed
-- require removed
-- require removed

local ESP = {}

-- ============================================================
-- INTERNAL
-- ============================================================
local _espObjects = {}  -- { obj = BillboardGui }
local _initialized = false

-- ============================================================
-- CREATE BILLBOARD
-- ============================================================
local function createBillboard(obj, label)
    -- Hapus billboard lama jika ada
    local existing = obj:FindFirstChild("YH_ESP")
    if existing then existing:Destroy() end

    local T = Settings.ESP

    local billboard = Instance.new("BillboardGui")
    billboard.Name          = "YH_ESP"
    billboard.Size          = UDim2.new(0, 0, 0, 40)
    billboard.StudsOffset   = Vector3.new(0, 2, 0)
    billboard.AlwaysOnTop   = true
    billboard.MaxDistance   = T.MaxDistance or Constants.ESP.MAX_DISTANCE
    billboard.Parent        = obj

    -- Name text
    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size              = UDim2.new(0, 120, 0, 18)
    nameLabel.Position          = UDim2.new(0.5, -60, 0, 0)
    nameLabel.BackgroundColor3  = Color3.fromRGB(0, 0, 0)
    nameLabel.BackgroundTransparency = 0.4
    nameLabel.Text              = label
    nameLabel.Font              = Enum.Font.GothamBold
    nameLabel.TextSize          = 12
    nameLabel.TextColor3        = T.TextColor or Color3.fromRGB(255, 255, 255)
    nameLabel.TextStrokeTransparency = 0.5
    nameLabel.Parent            = billboard
    Instance.new("UICorner", nameLabel).CornerRadius = UDim.new(0, 4)

    -- Distance text
    local distLabel = Instance.new("TextLabel")
    distLabel.Name              = "DistLabel"
    distLabel.Size              = UDim2.new(0, 80, 0, 14)
    distLabel.Position          = UDim2.new(0.5, -40, 0, 20)
    distLabel.BackgroundTransparency = 1
    distLabel.Text              = "?"
    distLabel.Font              = Enum.Font.Gotham
    distLabel.TextSize          = 10
    distLabel.TextColor3        = Color3.fromRGB(180, 180, 180)
    distLabel.Parent            = billboard

    -- return removed
end

-- ============================================================
-- REMOVE BILLBOARD
-- ============================================================
local function removeBillboard(obj)
    local billboard = obj:FindFirstChild("YH_ESP")
    if billboard then billboard:Destroy() end
end

-- ============================================================
-- UPDATE ESP OBJECTS
-- ============================================================
local function updateESP()
    if not Flags.ESP then
        -- Hapus semua ESP jika disabled
        if next(_espObjects) then
            for obj, _ in pairs(_espObjects) do
                pcall(removeBillboard, obj)
            end
            _espObjects = {}
        end
        -- return removed

    local playerPos = Utilities.GetPosition()
    local maxDist   = Constants.ESP.MAX_DISTANCE

    -- ESP untuk Mobs
    if Flags.ESP_ShowMobs then
        local mobs = Cache.Get("Mobs")
        local currentMobs = {}

        for _, mob in ipairs(mobs) do
            if mob and mob.Parent then
                currentMobs[mob] = true
                if not _espObjects[mob] then
                    local name = mob.Name or "Mob"
                    local billboard = createBillboard(mob, name)
                    _espObjects[mob] = billboard
                end

                -- Update distance
                local pos = Utilities.GetModelPosition(mob)
                if pos then
                    local dist = (pos - playerPos).Magnitude
                    if dist <= maxDist then
                        local billboard = _espObjects[mob]
                        if billboard then
                            local distLabel = billboard:FindFirstChild("DistLabel")
                            if distLabel then
                                distLabel.Text = math.floor(dist) .. " studs"
                            end
                        end
                    end
                end
            end
        end

        -- Hapus ESP dari mobs yang sudah tidak ada
        for obj, _ in pairs(_espObjects) do
            if not currentMobs[obj] then
                pcall(removeBillboard, obj)
                _espObjects[obj] = nil
            end
        end
    end

    -- ESP untuk Drops
    if Flags.ESP_ShowDrops then
        local drops = Cache.Get("Drops")
        for _, drop in ipairs(drops) do
            if drop and drop.Parent and not _espObjects[drop] then
                local name = drop.Name or "Drop"
                local billboard = createBillboard(drop, "💎 " .. name)
                _espObjects[drop] = billboard
            end
        end
    end
end

-- ============================================================
-- CLEANUP
-- ============================================================
local function cleanupESP()
    for obj, _ in pairs(_espObjects) do
        pcall(removeBillboard, obj)
    end
    _espObjects = {}
end

-- ============================================================
-- INIT
-- ============================================================
function ESP.Init()
    if _initialized then -- return removed

    -- Register ke scheduler — update setiap 0.1 detik
    -- BUKAN per Heartbeat frame
    Scheduler.AddTask("ESP_Update", function()
        updateESP()
    end, Constants.Intervals and Constants.Intervals.FAST or 0.1)

    _initialized = true
    print("[ESP] ✓ Diinisialisasi.")
end

-- ============================================================
-- DESTROY
-- ============================================================
function ESP.Destroy()
    cleanupESP()
    Scheduler.RemoveTask("ESP_Update")
    _initialized = false
end

-- return removed


-- ====================================================
-- FILE: Features/Universal/Fly.lua
-- ====================================================

--[[
    YourHub - Features/Universal/Fly.lua
    Fly feature universal.
    Mobile-compatible (touch controls).
    Scheduler-based velocity update.
]]

local Players        = game:GetService("Players")
local UserInput      = game:GetService("UserInputService")
local RunService     = game:GetService("RunService")

-- require removed
-- require removed
-- require removed
-- require removed

local Fly = {}

-- ============================================================
-- INTERNAL
-- ============================================================
local _bodyVelocity      = nil
local _bodyGyro          = nil
local _origGravityScale  = nil
local _flyActive         = false
local _initialized       = false

-- ============================================================
-- ENABLE FLY
-- ============================================================
local function enableFly(character)
    if _flyActive then -- return removed
    if not character then -- return removed

    local root     = character:FindFirstChild("HumanoidRootPart")
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not root or not humanoid then -- return removed

    _flyActive = true

    -- Save original walk speed
    _origGravityScale = workspace.Gravity

    -- BodyVelocity untuk movement
    _bodyVelocity = Instance.new("BodyVelocity")
    _bodyVelocity.Velocity       = Vector3.new(0, 0, 0)
    _bodyVelocity.MaxForce       = Vector3.new(1e5, 1e5, 1e5)
    _bodyVelocity.P              = 1e4
    _bodyVelocity.Parent         = root

    -- BodyGyro untuk rotasi stabil
    _bodyGyro = Instance.new("BodyGyro")
    _bodyGyro.MaxTorque          = Vector3.new(1e5, 1e5, 1e5)
    _bodyGyro.P                  = 1e4
    _bodyGyro.D                  = 100
    _bodyGyro.CFrame             = root.CFrame
    _bodyGyro.Parent             = root

    humanoid.PlatformStand = true

    print("[Fly] ✓ Fly aktif.")
end

-- ============================================================
-- DISABLE FLY
-- ============================================================
local function disableFly()
    if not _flyActive then -- return removed

    _flyActive = false

    if _bodyVelocity then
        _bodyVelocity:Destroy()
        _bodyVelocity = nil
    end
    if _bodyGyro then
        _bodyGyro:Destroy()
        _bodyGyro = nil
    end

    local char = Utilities.GetCharacter()
    if char then
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.PlatformStand = false
        end
    end

    print("[Fly] ✗ Fly dinonaktifkan.")
end

-- ============================================================
-- FLY UPDATE (dipanggil Scheduler)
-- ============================================================
local function flyUpdate()
    if not Flags.Fly then
        if _flyActive then disableFly() end
        -- return removed

    local char  = Utilities.GetCharacter()
    local root  = Utilities.GetRootPart()
    if not char or not root then
        if _flyActive then disableFly() end
        -- return removed

    if not _flyActive then
        enableFly(char)
    end

    if not _bodyVelocity or not _bodyGyro then -- return removed

    local speed     = Flags.FlySpeed or 50
    local camera    = workspace.CurrentCamera
    local camCF     = camera.CFrame
    local direction = Vector3.new(0, 0, 0)

    -- PC Controls
    if UserInput:IsKeyDown(Enum.KeyCode.W) then
        direction = direction + Vector3.new(camCF.LookVector.X, 0, camCF.LookVector.Z).Unit
    end
    if UserInput:IsKeyDown(Enum.KeyCode.S) then
        direction = direction - Vector3.new(camCF.LookVector.X, 0, camCF.LookVector.Z).Unit
    end
    if UserInput:IsKeyDown(Enum.KeyCode.A) then
        direction = direction - Vector3.new(camCF.RightVector.X, 0, camCF.RightVector.Z).Unit
    end
    if UserInput:IsKeyDown(Enum.KeyCode.D) then
        direction = direction + Vector3.new(camCF.RightVector.X, 0, camCF.RightVector.Z).Unit
    end
    if UserInput:IsKeyDown(Enum.KeyCode.Space) then
        direction = direction + Vector3.new(0, 1, 0)
    end
    if UserInput:IsKeyDown(Enum.KeyCode.LeftControl) then
        direction = direction - Vector3.new(0, 1, 0)
    end

    -- Normalize agar diagonal tidak lebih cepat
    if direction.Magnitude > 0 then
        direction = direction.Unit
    end

    _bodyVelocity.Velocity = direction * speed

    -- Update gyro
    if direction.Magnitude > 0 then
        _bodyGyro.CFrame = CFrame.new(root.Position, root.Position + direction)
    end
end

-- ============================================================
-- INIT
-- ============================================================
function Fly.Init()
    if _initialized then -- return removed

    -- Register ke scheduler (update setiap 0.05s untuk smooth fly)
    Scheduler.AddTask("Fly_Update", flyUpdate, 0.05)

    -- Cleanup saat karakter respawn
    local player = Players.LocalPlayer
    local conn = player.CharacterAdded:Connect(function()
        disableFly()
    end)
    Connections.Add("Fly_CharAdded", conn)

    _initialized = true
    print("[Fly] ✓ Diinisialisasi.")
end

-- ============================================================
-- DESTROY
-- ============================================================
function Fly.Destroy()
    disableFly()
    Scheduler.RemoveTask("Fly_Update")
    Connections.Remove("Fly_CharAdded")
    _initialized = false
end

-- return removed


-- ====================================================
-- FILE: Features/Universal/NoClip.lua
-- ====================================================

--[[
    YourHub - Features/Universal/NoClip.lua
    NoClip: set CanCollide = false pada character parts.
    Scheduler-based. Ringan.
]]

local Players  = game:GetService("Players")

-- require removed
-- require removed
-- require removed
-- require removed

local NoClip = {}

local _initialized = false

-- ============================================================
-- NOCLIP UPDATE
-- ============================================================
local function noClipUpdate()
    local char = Utilities.GetCharacter()
    if not char then -- return removed

    if Flags.NoClip then
        -- Nonaktifkan collision semua parts
        for _, part in ipairs(char:GetChildren()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    else
        -- Kembalikan collision HumanoidRootPart
        -- Part lain dibiarkan karena HRP yang paling krusial
        local root = char:FindFirstChild("HumanoidRootPart")
        if root then
            root.CanCollide = false  -- HRP tetap false agar tidak stuck
        end
    end
end

-- ============================================================
-- INIT
-- ============================================================
function NoClip.Init()
    if _initialized then -- return removed

    -- Update setiap 0.1 detik
    Scheduler.AddTask("NoClip_Update", noClipUpdate, 0.1)

    -- Re-apply saat respawn
    local conn = Players.LocalPlayer.CharacterAdded:Connect(function()
        -- Reset state
        task.wait(0.5)
        if Flags.NoClip then
            noClipUpdate()
        end
    end)
    Connections.Add("NoClip_CharAdded", conn)

    _initialized = true
    print("[NoClip] ✓ Diinisialisasi.")
end

function NoClip.Destroy()
    Scheduler.RemoveTask("NoClip_Update")
    Connections.Remove("NoClip_CharAdded")
    -- Restore collision
    local char = Utilities.GetCharacter()
    if char then
        for _, part in ipairs(char:GetChildren()) do
            if part:IsA("BasePart") then
                part.CanCollide = true
            end
        end
    end
    _initialized = false
end

-- return removed


-- ====================================================
-- FILE: Features/Universal/Notifications.lua
-- ====================================================

--[[
    YourHub - Features/Universal/Notifications.lua
    In-game notification system.
    Mobile-friendly. Minimal tween.
    Max 3 notif sekaligus.
]]

local TweenService = game:GetService("TweenService")
local CoreGui      = game:GetService("CoreGui")

-- require removed
-- require removed

local Notifications = {}

-- ============================================================
-- INTERNAL STATE
-- ============================================================
local _container   = nil
local _queue       = {}
local _active      = {}  -- notif yang sedang tampil
local _initialized = false

-- ============================================================
-- INIT
-- ============================================================
function Notifications.Init()
    if _initialized then -- return removed

    local T = Theme.Get()

    -- Container untuk semua notif
    _container = Instance.new("ScreenGui")
    _container.Name           = "YourHub_Notifs"
    _container.ResetOnSpawn   = false
    _container.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _container.DisplayOrder   = 1000
    _container.Parent         = CoreGui

    local frame = Instance.new("Frame")
    frame.Name           = "NotifFrame"
    frame.Size           = UDim2.new(0, 280, 1, 0)
    frame.Position       = UDim2.new(1, -290, 0, 0)
    frame.BackgroundTransparency = 1
    frame.Parent         = _container

    local layout = Instance.new("UIListLayout")
    layout.SortOrder      = Enum.SortOrder.LayoutOrder
    layout.Padding        = UDim.new(0, 6)
    layout.HorizontalAlignment = Enum.HorizontalAlignment.Right
    layout.VerticalAlignment   = Enum.VerticalAlignment.Bottom
    layout.Parent         = frame

    -- Padding dari bawah
    local pad = Instance.new("UIPadding")
    pad.PaddingBottom = UDim.new(0, 10)
    pad.PaddingRight  = UDim.new(0, 10)
    pad.Parent        = frame

    _container._frame = frame

    _initialized = true
    print("[Notifications] ✓ Inisialisasi selesai.")
end

-- ============================================================
-- SHOW NOTIFICATION
-- Types: "info", "success", "error", "warning"
-- ============================================================
function Notifications.Show(title, message, notifType, duration)
    if not _initialized then Notifications.Init() end

    notifType = notifType or "info"
    duration  = duration  or Constants.Notification.DEFAULT_DURATION

    -- Max 3 notif aktif
    if #_active >= Constants.Notification.MAX_VISIBLE then
        table.remove(_active, 1):Destroy()
    end

    local T        = Theme.Get()
    local C        = Constants.Colors
    local accentColor = notifType == "success" and C.SUCCESS
                     or notifType == "error"   and C.ERROR
                     or notifType == "warning"  and C.WARNING
                     or C.INFO

    -- Notif frame
    local notif = Instance.new("Frame")
    notif.Name             = "Notif"
    notif.Size             = UDim2.new(1, 0, 0, 60)
    notif.BackgroundColor3 = T.NotifBg
    notif.BorderSizePixel  = 0
    notif.BackgroundTransparency = 0.05
    notif.Parent           = _container._frame
    Instance.new("UICorner", notif).CornerRadius = UDim.new(0, 8)

    -- Accent bar kiri
    local accentBar = Instance.new("Frame")
    accentBar.Size             = UDim2.new(0, 4, 1, 0)
    accentBar.BackgroundColor3 = accentColor
    accentBar.BorderSizePixel  = 0
    accentBar.Parent           = notif
    Instance.new("UICorner", accentBar).CornerRadius = UDim.new(0, 4)

    -- Title
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size             = UDim2.new(1, -16, 0, 22)
    titleLabel.Position         = UDim2.new(0, 12, 0, 6)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text             = title
    titleLabel.Font             = Theme.Fonts.Bold
    titleLabel.TextSize         = Theme.TextSizes.Body
    titleLabel.TextColor3       = accentColor
    titleLabel.TextXAlignment   = Enum.TextXAlignment.Left
    titleLabel.Parent           = notif

    -- Message
    local msgLabel = Instance.new("TextLabel")
    msgLabel.Size               = UDim2.new(1, -16, 0, 20)
    msgLabel.Position           = UDim2.new(0, 12, 0, 28)
    msgLabel.BackgroundTransparency = 1
    msgLabel.Text               = message
    msgLabel.Font               = Theme.Fonts.Regular
    msgLabel.TextSize           = Theme.TextSizes.Small
    msgLabel.TextColor3         = T.TextSecondary
    msgLabel.TextXAlignment     = Enum.TextXAlignment.Left
    msgLabel.TextWrapped        = true
    msgLabel.Parent             = notif

    -- Fade in
    notif.BackgroundTransparency = 1
    TweenService:Create(notif, TweenInfo.new(0.2), {
        BackgroundTransparency = 0.05
    }):Play()

    table.insert(_active, notif)

    -- Auto dismiss
    task.delay(duration, function()
        if notif and notif.Parent then
            TweenService:Create(notif, TweenInfo.new(0.3), {
                BackgroundTransparency = 1
            }):Play()
            task.delay(0.35, function()
                if notif and notif.Parent then
                    notif:Destroy()
                end
            end)
            -- Remove dari active list
            local idx = table.find(_active, notif)
            if idx then table.remove(_active, idx) end
        end
    end)
end

-- ============================================================
-- SHORTHAND METHODS
-- ============================================================
function Notifications.Info(title, msg, duration)
    Notifications.Show(title, msg, "info", duration)
end

function Notifications.Success(title, msg, duration)
    Notifications.Show(title, msg, "success", duration)
end

function Notifications.Error(title, msg, duration)
    Notifications.Show(title, msg, "error", duration)
end

function Notifications.Warning(title, msg, duration)
    Notifications.Show(title, msg, "warning", duration)
end

-- ============================================================
-- DESTROY
-- ============================================================
function Notifications.Destroy()
    if _container then
        _container:Destroy()
        _container   = nil
        _active      = {}
        _initialized = false
    end
end

-- return removed


-- ====================================================
-- FILE: Features/SlimeRNG/AutoBuyZone.lua
-- ====================================================

--[[
    YourHub - Features/SlimeRNG/AutoBuyZone.lua
    AutoBuyZone: otomatis beli zone berikutnya.
    Interval 5 detik.
]]

local Players   = game:GetService("Players")

-- require removed
-- require removed
-- require removed
-- require removed

local AutoBuyZone = {}
local _initialized = false
local _lastBuy = 0

local function buyZoneTick()
    if not Flags.AutoBuyZone then -- return removed

    local now = tick()
    if now - _lastBuy < 5 then -- return removed
    _lastBuy = now

    -- Coba beli zone berikutnya
    local ok = pcall(function()
        Remotes.Fire("BuyZone")
    end)

    if ok then
        Notifications.Info("AutoBuyZone", "Mencoba beli zone baru.", "info", 1.5)
    end
end

function AutoBuyZone.Init()
    if _initialized then -- return removed
    Scheduler.AddTask("AutoBuyZone_Tick", buyZoneTick, 5.0)
    _initialized = true
    print("[AutoBuyZone] ✓ Diinisialisasi.")
end

function AutoBuyZone.Destroy()
    Scheduler.RemoveTask("AutoBuyZone_Tick")
    _initialized = false
end

-- return removed


-- ====================================================
-- FILE: Features/SlimeRNG/AutoCraft.lua
-- ====================================================

--[[
    YourHub - Features/SlimeRNG/AutoCraft.lua

    AutoCraft: fire Craft remote untuk crafting slime.
    Interval 5 detik (crafting tidak perlu cepat).
]]

-- require removed
-- require removed
-- require removed
-- require removed

local AutoCraft = {}
local _initialized = false

local function craftTick()
    if not Flags.AutoCraft then -- return removed

    local target = Flags.AutoCraft_Target or "Crafty"

    local ok = pcall(function()
        Remotes.Fire("Craft", target)
    end)

    if ok then
        Notifications.Info("AutoCraft", "Mencoba craft: " .. target, "info", 1.5)
    end
end

function AutoCraft.Init()
    if _initialized then -- return removed
    Scheduler.AddTask("AutoCraft_Tick", craftTick, 5.0)
    _initialized = true
    print("[AutoCraft] ✓ Diinisialisasi.")
end

function AutoCraft.Destroy()
    Scheduler.RemoveTask("AutoCraft_Tick")
    _initialized = false
end

-- return removed


-- ====================================================
-- FILE: Features/SlimeRNG/AutoEquipBestPet.lua
-- ====================================================

--[[
    YourHub - Features/SlimeRNG/AutoEquipBestPet.lua
    AutoEquipBestPet: auto equip pet dengan stat tertinggi.
    Interval 10 detik (tidak perlu sering).
]]

local Players   = game:GetService("Players")

-- require removed
-- require removed
-- require removed

local AutoEquipBestPet = {}
local _initialized = false

-- ============================================================
-- Cari pet terbaik di inventory player
-- Logic ini perlu disesuaikan dengan struktur data Slime RNG
-- ============================================================
local function findBestPet()
    local player    = Players.LocalPlayer
    local inventory = player:FindFirstChild("Inventory") or player:FindFirstChild("Pets")
    if not inventory then -- return removed end

    local bestPet   = nil
    local bestStat  = -1

    for _, pet in ipairs(inventory:GetChildren()) do
        -- Coba baca stat pet (sesuaikan dengan property di game)
        local statValue = pet:GetAttribute("Power")
                       or pet:GetAttribute("Damage")
                       or pet:GetAttribute("Level")
                       or 0

        if statValue > bestStat then
            bestStat = statValue
            bestPet  = pet
        end
    end

    -- return removed
end

local function equipPetTick()
    if not Flags.AutoEquipBestPet then -- return removed

    local bestPet = findBestPet()
    if not bestPet then -- return removed

    pcall(function()
        Remotes.Fire("EquipPet", bestPet.Name)
    end)
end

function AutoEquipBestPet.Init()
    if _initialized then -- return removed
    Scheduler.AddTask("AutoEquipBestPet_Tick", equipPetTick, 10.0)
    _initialized = true
    print("[AutoEquipBestPet] ✓ Diinisialisasi.")
end

function AutoEquipBestPet.Destroy()
    Scheduler.RemoveTask("AutoEquipBestPet_Tick")
    _initialized = false
end

-- return removed


-- ====================================================
-- FILE: Features/SlimeRNG/AutoFarm.lua
-- ====================================================

--[[
    YourHub - Features/SlimeRNG/AutoFarm.lua

    AutoFarm untuk Slime RNG.
    - Gunakan Cache untuk dapat mob list
    - Target mob terdekat
    - Teleport ke mob (via TP jika Flags.AutoFarm_UseTP)
    - Fire remote Attack
    - Scheduler-based: interval 0.25s
    - TIDAK ada while true do
    - TIDAK ada spam task.spawn
]]

-- require removed
-- require removed
-- require removed
-- require removed
-- require removed
-- require removed
-- require removed
-- require removed

local AutoFarm = {}

-- ============================================================
-- INTERNAL STATE
-- ============================================================
local _initialized    = false
local _lastTeleport   = 0
local _currentTarget  = nil
local _farmCount      = 0

-- ============================================================
-- FARM LOGIC
-- ============================================================
local function farmTick()
    -- Cek flag
    if not Flags.AutoFarm then
        _currentTarget = nil
        -- return removed

    -- Cek karakter
    if not Utilities.IsAlive() then -- return removed

    local playerPos = Utilities.GetPosition()
    local farmRange = Flags.AutoFarm_Range or Constants.AutoFarm.DEFAULT_RANGE

    -- Dapatkan mob terdekat dari cache (TIDAK scan workspace)
    local nearestMob, nearestDist = Cache.GetNearest("Mobs", playerPos, farmRange)

    if not nearestMob then
        -- Tidak ada mob dalam range, coba range lebih besar
        nearestMob, nearestDist = Cache.GetNearest("Mobs", playerPos, math.huge)
        if not nearestMob then
            return  -- Tidak ada mob sama sekali
        end
    end

    -- Cek apakah mob masih valid
    if not nearestMob.Parent then
        _currentTarget = nil
        -- return removed

    _currentTarget = nearestMob

    -- Teleport ke mob (cooldown prevent spam)
    local now = tick()
    if Flags.AutoFarm_UseTP then
        local tpCooldown = Constants.AutoFarm.TELEPORT_COOLDOWN or 0.3
        if now - _lastTeleport >= tpCooldown then
            local mobPos = Utilities.GetModelPosition(nearestMob)
            if mobPos then
                Utilities.Teleport(mobPos, 3)
                _lastTeleport = now
            end
        end
    end

    -- Attack mob via remote
    -- Sesuaikan parameter dengan remote Attack di game
    local attackRemote = Remotes.Get("Attack")
    if attackRemote then
        -- Coba fire attack
        local ok = pcall(function()
            attackRemote:FireServer(nearestMob)
        end)
        if ok then
            _farmCount = _farmCount + 1
            -- Debug setiap 100 hits
            if _farmCount % 100 == 0 then
                print("[AutoFarm] Total hits: " .. _farmCount)
            end
        end
    else
        -- Fallback: HumanoidRootPart touch attack (jika no remote)
        local humanoid = nearestMob:FindFirstChildOfClass("Humanoid")
        if humanoid and humanoid.Health > 0 then
            -- Pastikan sudah dekat
            local mobPos = Utilities.GetModelPosition(nearestMob)
            if mobPos then
                local dist = (playerPos - mobPos).Magnitude
                if dist <= 8 then
                    -- Lakukan basic attack via character tool jika ada
                    local char      = Utilities.GetCharacter()
                    local tool      = char and char:FindFirstChildOfClass("Tool")
                    local toolRemote = tool and tool:FindFirstChildOfClass("RemoteEvent")
                    if toolRemote then
                        pcall(function() toolRemote:FireServer(mobPos) end)
                    end
                end
            end
        end
    end
end

-- ============================================================
-- INIT
-- ============================================================
function AutoFarm.Init()
    if _initialized then -- return removed

    -- Register ke scheduler — 0.25s interval
    Scheduler.AddTask("AutoFarm_Tick", farmTick, 0.25)

    _initialized = true
    Notifications.Info("AutoFarm", "AutoFarm siap digunakan.", "info", 2)
    print("[AutoFarm] ✓ Diinisialisasi.")
end

-- ============================================================
-- GET STATS (untuk debug/UI)
-- ============================================================
function AutoFarm.GetStats()
    return {
        Active  = Flags.AutoFarm,
        Target  = _currentTarget and _currentTarget.Name or "None",
        Hits    = _farmCount,
    }
end

-- ============================================================
-- DESTROY
-- ============================================================
function AutoFarm.Destroy()
    Scheduler.RemoveTask("AutoFarm_Tick")
    _currentTarget = nil
    _farmCount     = 0
    _initialized   = false
end

-- return removed


-- ====================================================
-- FILE: Features/SlimeRNG/AutoPotion.lua
-- ====================================================

--[[
    YourHub - Features/SlimeRNG/AutoPotion.lua

    AutoPotion: pakai potion saat HP di bawah threshold.
    Scheduler-based. Interval 2 detik (tidak perlu cepat).
]]

-- require removed
-- require removed
-- require removed
-- require removed
-- require removed
-- require removed

local AutoPotion = {}

local _initialized = false
local _lastPotion  = 0

-- ============================================================
-- POTION TICK
-- ============================================================
local function potionTick()
    if not Flags.AutoPotion then -- return removed

    local humanoid = Utilities.GetHumanoid()
    if not humanoid then -- return removed

    -- Cek HP
    local hpPercent = (humanoid.Health / humanoid.MaxHealth) * 100
    local threshold = Flags.AutoPotion_MinHP or 50

    if hpPercent <= threshold then
        local now = tick()
        if now - _lastPotion < 1.0 then -- return removed  -- cooldown 1 detik
        _lastPotion = now

        local ok = pcall(function()
            Remotes.Fire("Potion")
        end)

        if ok then
            Notifications.Info(
                "Auto Potion",
                "Potion digunakan! HP: " .. math.floor(hpPercent) .. "%",
                "success",
                2
            )
        end
    end
end

-- ============================================================
-- INIT
-- ============================================================
function AutoPotion.Init()
    if _initialized then -- return removed

    -- Check setiap 2 detik (tidak perlu cepat)
    Scheduler.AddTask("AutoPotion_Tick", potionTick, 2.0)

    _initialized = true
    print("[AutoPotion] ✓ Diinisialisasi.")
end

function AutoPotion.Destroy()
    Scheduler.RemoveTask("AutoPotion_Tick")
    _initialized = false
end

-- return removed


-- ====================================================
-- FILE: Features/SlimeRNG/AutoRoll.lua
-- ====================================================

--[[
    YourHub - Features/SlimeRNG/AutoRoll.lua

    AutoRoll: fire Roll remote berulang.
    Scheduler-based dengan configurable delay.
    Ringan, mobile optimized.
]]

-- require removed
-- require removed
-- require removed
-- require removed
-- require removed

local AutoRoll = {}

-- ============================================================
-- INTERNAL
-- ============================================================
local _initialized = false
local _rollCount   = 0
local _lastRoll    = 0

-- ============================================================
-- ROLL TICK
-- ============================================================
local function rollTick()
    if not Flags.AutoRoll then -- return removed
    if not Utilities.IsAlive() then -- return removed

    local delay = Flags.AutoRoll_Delay or Constants.AutoRoll.DEFAULT_DELAY
    local now   = tick()

    -- Throttle berdasarkan delay yang dikonfigurasi user
    if now - _lastRoll < delay then -- return removed
    _lastRoll = now

    -- Fire Roll remote
    local ok, err = pcall(function()
        Remotes.Fire("Roll")
    end)

    if ok then
        _rollCount = _rollCount + 1
        -- Log setiap 500 rolls
        if _rollCount % 500 == 0 then
            print("[AutoRoll] Total rolls: " .. _rollCount)
        end
    else
        warn("[AutoRoll] Gagal roll: " .. tostring(err))
    end
end

-- ============================================================
-- INIT
-- ============================================================
function AutoRoll.Init()
    if _initialized then -- return removed

    -- Register ke scheduler
    -- Interval scheduler lebih cepat dari delay user agar presisi
    Scheduler.AddTask("AutoRoll_Tick", rollTick, 0.05)

    _initialized = true
    print("[AutoRoll] ✓ Diinisialisasi.")
end

function AutoRoll.GetStats()
    return {
        Active = Flags.AutoRoll,
        Rolls  = _rollCount,
        Delay  = Flags.AutoRoll_Delay,
    }
end

function AutoRoll.Destroy()
    Scheduler.RemoveTask("AutoRoll_Tick")
    _rollCount   = 0
    _initialized = false
end

-- return removed


-- ====================================================
-- FILE: Features/SlimeRNG/AutoTeleportZone.lua
-- ====================================================

--[[
    YourHub - Features/SlimeRNG/AutoTeleportZone.lua
    AutoTeleportZone: teleport ke zone tertentu.
    Interval 3 detik.
]]

local workspace = game:GetService("Workspace")

-- require removed
-- require removed
-- require removed
-- require removed

local AutoTeleportZone = {}
local _initialized = false
local _lastTP = 0

-- ============================================================
-- Cari spawn point zona tertentu
-- ============================================================
local function findZoneSpawn(zoneNumber)
    -- Cari di workspace — sesuaikan dengan struktur map Slime RNG
    local zonesFolder = workspace:FindFirstChild("Zones")
                     or workspace:FindFirstChild("Map")
    if not zonesFolder then -- return removed end

    -- Coba berbagai nama yang mungkin digunakan game
    local zoneName = "Zone" .. zoneNumber
    local zone     = zonesFolder:FindFirstChild(zoneName)
                  or zonesFolder:FindFirstChild("Zone_" .. zoneNumber)

    if zone then
        local spawn = zone:FindFirstChild("SpawnPoint")
                   or zone:FindFirstChild("Spawn")
                   or zone:FindFirstChildWhichIsA("BasePart")
        -- return removed
    end

    -- return removed
end

local function teleportZoneTick()
    if not Flags.AutoTeleportZone then -- return removed

    local now = tick()
    if now - _lastTP < 3 then -- return removed
    _lastTP = now

    local targetZone = Flags.AutoTeleportZone_Target or 1
    local spawnPart  = findZoneSpawn(targetZone)

    if spawnPart then
        local success = Utilities.TeleportToPart(spawnPart, 5)
        if success then
            Notifications.Info(
                "AutoTeleportZone",
                "Teleport ke Zone " .. targetZone,
                "success",
                1.5
            )
        end
    end
end

function AutoTeleportZone.Init()
    if _initialized then -- return removed
    Scheduler.AddTask("AutoTeleportZone_Tick", teleportZoneTick, 3.0)
    _initialized = true
    print("[AutoTeleportZone] ✓ Diinisialisasi.")
end

function AutoTeleportZone.Destroy()
    Scheduler.RemoveTask("AutoTeleportZone_Tick")
    _initialized = false
end

-- return removed


-- ====================================================
-- FILE: Features/SlimeRNG/AutoUpgrade.lua
-- ====================================================

--[[
    YourHub - Features/SlimeRNG/AutoUpgrade.lua
    AutoUpgrade: fire Upgrade remote untuk upgrade stats.
    Interval 3 detik.
]]

-- require removed
-- require removed
-- require removed

local AutoUpgrade = {}
local _initialized = false

local function upgradeTick()
    if not Flags.AutoUpgrade then -- return removed

    local target = Flags.AutoUpgrade_Target or "Damage"
    pcall(function()
        Remotes.Fire("Upgrade", target)
    end)
end

function AutoUpgrade.Init()
    if _initialized then -- return removed
    Scheduler.AddTask("AutoUpgrade_Tick", upgradeTick, 3.0)
    _initialized = true
    print("[AutoUpgrade] ✓ Diinisialisasi.")
end

function AutoUpgrade.Destroy()
    Scheduler.RemoveTask("AutoUpgrade_Tick")
    _initialized = false
end

-- return removed


-- ====================================================
-- FILE: Features/SlimeRNG/Teleport.lua
-- ====================================================

--[[
    YourHub - Features/Universal/Teleport.lua
    Universal teleport utility feature.
    TP ke nearest drop atau ke cursor position.
]]

-- require removed
-- require removed
-- require removed
-- require removed

local Teleport = {}
local _initialized = false

local function teleportTick()
    if not Flags.Teleport then -- return removed

    -- Auto TP ke drop terdekat
    local playerPos = Utilities.GetPosition()
    local nearestDrop, dist = Cache.GetNearest("Drops", playerPos, 100)

    if nearestDrop and dist < 100 then
        local pos = Utilities.GetModelPosition(nearestDrop)
        if pos then
            Utilities.Teleport(pos, 2)
        end
    end
end

function Teleport.Init()
    if _initialized then -- return removed
    Scheduler.AddTask("Teleport_Tick", teleportTick, 0.5)
    _initialized = true
    print("[Teleport] ✓ Diinisialisasi.")
end

function Teleport.Destroy()
    Scheduler.RemoveTask("Teleport_Tick")
    _initialized = false
end

-- return removed


-- ====================================================
-- FILE: UI/Components.lua
-- ====================================================

--[[
    YourHub - UI/Components.lua

    Reusable UI components.
    Toggle, Slider, Dropdown, Label, Button.
    Mobile optimized — minimal tween, no heavy gradient.

    PENTING: Semua komponen HANYA mengubah Flags.
    Logic dijalankan oleh Features, bukan UI.
]]

local TweenService  = game:GetService("TweenService")
local UserInput     = game:GetService("UserInputService")

-- require removed
-- require removed
-- require removed

local Components = {}

-- ============================================================
-- HELPER: Quick Tween (ringan)
-- ============================================================
local function quickTween(instance, props, duration)
    duration = duration or Constants.UI.ANIMATION_TIME
    local info = TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    TweenService:Create(instance, info, props):Play()
end

-- ============================================================
-- HELPER: Create Instance dengan properties
-- ============================================================
local function create(className, props, children)
    local inst = Instance.new(className)
    for k, v in pairs(props or {}) do
        inst[k] = v
    end
    for _, child in ipairs(children or {}) do
        child.Parent = inst
    end
    -- return removed
end

-- ============================================================
-- LABEL
-- ============================================================
function Components.CreateLabel(parent, text, options)
    options = options or {}
    local T = Theme.Get()

    local label = create("TextLabel", {
        Name              = options.Name or "Label",
        Size              = UDim2.new(1, 0, 0, Constants.UI.COMPONENT_HEIGHT),
        BackgroundColor3  = T.ComponentBg,
        BackgroundTransparency = options.Transparent and 1 or 0,
        BorderSizePixel   = 0,
        Text              = text,
        Font              = Theme.Fonts.Medium,
        TextSize          = Theme.TextSizes.Body,
        TextColor3        = T.TextPrimary,
        TextXAlignment    = Enum.TextXAlignment.Left,
        Parent            = parent,
    })

    create("UIPadding", {
        PaddingLeft = UDim.new(0, Constants.UI.PADDING),
    }, {}):Parent = label

    create("UICorner", {
        CornerRadius = Theme.Corner.Component,
    }, {}):Parent = label

    -- return removed
end

-- ============================================================
-- TOGGLE
-- ============================================================
function Components.CreateToggle(parent, text, flagName, callback)
    local T = Theme.Get()
    local currentValue = Flags[flagName] or false

    -- Container
    local container = create("Frame", {
        Name              = "Toggle_" .. flagName,
        Size              = UDim2.new(1, 0, 0, Constants.UI.COMPONENT_HEIGHT),
        BackgroundColor3  = T.ComponentBg,
        BorderSizePixel   = 0,
        Parent            = parent,
    })
    create("UICorner", { CornerRadius = Theme.Corner.Component }):Parent = container

    -- Label
    create("TextLabel", {
        Size              = UDim2.new(1, -60, 1, 0),
        Position          = UDim2.new(0, Constants.UI.PADDING, 0, 0),
        BackgroundTransparency = 1,
        Text              = text,
        Font              = Theme.Fonts.Regular,
        TextSize          = Theme.TextSizes.Body,
        TextColor3        = T.TextPrimary,
        TextXAlignment    = Enum.TextXAlignment.Left,
        Parent            = container,
    })

    -- Toggle Background
    local toggleBg = create("Frame", {
        Name              = "ToggleBg",
        Size              = UDim2.new(0, 40, 0, 20),
        Position          = UDim2.new(1, -Constants.UI.PADDING - 40, 0.5, -10),
        BackgroundColor3  = currentValue and T.ToggleOn or T.ToggleOff,
        BorderSizePixel   = 0,
        Parent            = container,
    })
    create("UICorner", { CornerRadius = Theme.Corner.Toggle }):Parent = toggleBg

    -- Thumb
    local thumb = create("Frame", {
        Name             = "Thumb",
        Size             = UDim2.new(0, 16, 0, 16),
        Position         = currentValue
            and UDim2.new(1, -18, 0.5, -8)
            or  UDim2.new(0, 2, 0.5, -8),
        BackgroundColor3 = T.ToggleThumb,
        BorderSizePixel  = 0,
        Parent           = toggleBg,
    })
    create("UICorner", { CornerRadius = Theme.Corner.Toggle }):Parent = thumb

    -- --------------------------------------------------------
    -- Toggle Button (invisible overlay untuk click)
    -- --------------------------------------------------------
    local button = create("TextButton", {
        Size             = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text             = "",
        Parent           = container,
    })

    button.MouseButton1Click:Connect(function()
        currentValue = not currentValue
        Flags.Set(flagName, currentValue)

        -- Animate toggle
        quickTween(toggleBg, {
            BackgroundColor3 = currentValue and T.ToggleOn or T.ToggleOff
        })
        quickTween(thumb, {
            Position = currentValue
                and UDim2.new(1, -18, 0.5, -8)
                or  UDim2.new(0, 2, 0.5, -8)
        })

        if callback then
            pcall(callback, currentValue)
        end
    end)

    -- Hover effect (ringan)
    button.MouseEnter:Connect(function()
        quickTween(container, { BackgroundColor3 = T.ComponentHover })
    end)
    button.MouseLeave:Connect(function()
        quickTween(container, { BackgroundColor3 = T.ComponentBg })
    end)

    -- Kembalikan referensi untuk update eksternal
    return {
        Container = container,
        SetValue  = function(val)
            currentValue = val
            Flags.Set(flagName, val)
            quickTween(toggleBg, {
                BackgroundColor3 = val and T.ToggleOn or T.ToggleOff
            })
            quickTween(thumb, {
                Position = val
                    and UDim2.new(1, -18, 0.5, -8)
                    or  UDim2.new(0, 2, 0.5, -8)
            })
        end,
    }
end

-- ============================================================
-- SLIDER
-- ============================================================
function Components.CreateSlider(parent, text, flagName, min, max, step, callback)
    local T = Theme.Get()
    step = step or 1

    local currentValue = Flags[flagName] or min
    currentValue = math.clamp(currentValue, min, max)

    -- Container
    local container = create("Frame", {
        Name              = "Slider_" .. flagName,
        Size              = UDim2.new(1, 0, 0, 50),
        BackgroundColor3  = T.ComponentBg,
        BorderSizePixel   = 0,
        Parent            = parent,
    })
    create("UICorner", { CornerRadius = Theme.Corner.Component }):Parent = container

    -- Label + Value
    local valueText = create("TextLabel", {
        Name             = "LabelValue",
        Size             = UDim2.new(1, -Constants.UI.PADDING * 2, 0, 20),
        Position         = UDim2.new(0, Constants.UI.PADDING, 0, 4),
        BackgroundTransparency = 1,
        Text             = text .. ": " .. tostring(currentValue),
        Font             = Theme.Fonts.Regular,
        TextSize         = Theme.TextSizes.Body,
        TextColor3       = T.TextPrimary,
        TextXAlignment   = Enum.TextXAlignment.Left,
        Parent           = container,
    })

    -- Track
    local track = create("Frame", {
        Name             = "Track",
        Size             = UDim2.new(1, -Constants.UI.PADDING * 2, 0, 6),
        Position         = UDim2.new(0, Constants.UI.PADDING, 0, 32),
        BackgroundColor3 = T.SliderTrack,
        BorderSizePixel  = 0,
        Parent           = container,
    })
    create("UICorner", { CornerRadius = UDim.new(1, 0) }):Parent = track

    -- Fill
    local fillRatio = (currentValue - min) / (max - min)
    local fill = create("Frame", {
        Name             = "Fill",
        Size             = UDim2.new(fillRatio, 0, 1, 0),
        BackgroundColor3 = T.SliderFill,
        BorderSizePixel  = 0,
        Parent           = track,
    })
    create("UICorner", { CornerRadius = UDim.new(1, 0) }):Parent = fill

    -- Thumb
    local thumbSize = 14
    local thumb = create("Frame", {
        Name             = "Thumb",
        Size             = UDim2.new(0, thumbSize, 0, thumbSize),
        Position         = UDim2.new(fillRatio, -thumbSize/2, 0.5, -thumbSize/2),
        BackgroundColor3 = T.SliderThumb,
        BorderSizePixel  = 0,
        Parent           = track,
        ZIndex           = 3,
    })
    create("UICorner", { CornerRadius = Theme.Corner.Toggle }):Parent = thumb

    -- --------------------------------------------------------
    -- Drag Logic
    -- --------------------------------------------------------
    local isDragging = false

    local function updateSlider(inputX)
        local trackPos   = track.AbsolutePosition.X
        local trackWidth = track.AbsoluteSize.X
        local relX = math.clamp((inputX - trackPos) / trackWidth, 0, 1)

        local rawValue = min + (max - min) * relX
        -- Snap to step
        local snapped = math.floor((rawValue - min) / step + 0.5) * step + min
        snapped = math.clamp(snapped, min, max)

        currentValue = snapped
        Flags.Set(flagName, snapped)
        valueText.Text = text .. ": " .. tostring(snapped)

        local newRatio = (snapped - min) / (max - min)
        fill.Size = UDim2.new(newRatio, 0, 1, 0)
        thumb.Position = UDim2.new(newRatio, -thumbSize/2, 0.5, -thumbSize/2)

        if callback then pcall(callback, snapped) end
    end

    local sliderBtn = create("TextButton", {
        Size             = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text             = "",
        ZIndex           = 5,
        Parent           = track,
    })

    sliderBtn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            isDragging = true
            updateSlider(input.Position.X)
        end
    end)

    sliderBtn.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            isDragging = false
        end
    end)

    game:GetService("UserInputService").InputChanged:Connect(function(input)
        if isDragging then
            if input.UserInputType == Enum.UserInputType.Touch
            or input.UserInputType == Enum.UserInputType.MouseMove then
                updateSlider(input.Position.X)
            end
        end
    end)

    return {
        Container = container,
        SetValue  = function(val)
            currentValue = math.clamp(val, min, max)
            Flags.Set(flagName, currentValue)
            local ratio = (currentValue - min) / (max - min)
            fill.Size = UDim2.new(ratio, 0, 1, 0)
            thumb.Position = UDim2.new(ratio, -thumbSize/2, 0.5, -thumbSize/2)
            valueText.Text = text .. ": " .. tostring(currentValue)
        end,
    }
end

-- ============================================================
-- DROPDOWN
-- ============================================================
function Components.CreateDropdown(parent, text, flagName, options, callback)
    local T = Theme.Get()
    local currentValue = Flags[flagName] or options[1]
    local isOpen = false
    local dropItems = {}

    -- Container
    local container = create("Frame", {
        Name             = "Dropdown_" .. flagName,
        Size             = UDim2.new(1, 0, 0, Constants.UI.COMPONENT_HEIGHT),
        BackgroundColor3 = T.ComponentBg,
        BorderSizePixel  = 0,
        ClipsDescendants = true,
        Parent           = parent,
        ZIndex           = 5,
    })
    create("UICorner", { CornerRadius = Theme.Corner.Component }):Parent = container

    -- Header button
    local headerBtn = create("TextButton", {
        Size             = UDim2.new(1, 0, 0, Constants.UI.COMPONENT_HEIGHT),
        BackgroundTransparency = 1,
        Text             = "",
        ZIndex           = 6,
        Parent           = container,
    })

    -- Label
    create("TextLabel", {
        Size             = UDim2.new(0.5, 0, 1, 0),
        Position         = UDim2.new(0, Constants.UI.PADDING, 0, 0),
        BackgroundTransparency = 1,
        Text             = text,
        Font             = Theme.Fonts.Regular,
        TextSize         = Theme.TextSizes.Body,
        TextColor3       = T.TextPrimary,
        TextXAlignment   = Enum.TextXAlignment.Left,
        ZIndex           = 7,
        Parent           = container,
    })

    -- Current value text
    local valueLabel = create("TextLabel", {
        Size             = UDim2.new(0.5, -Constants.UI.PADDING * 2, 1, 0),
        Position         = UDim2.new(0.5, 0, 0, 0),
        BackgroundTransparency = 1,
        Text             = tostring(currentValue) .. " ▾",
        Font             = Theme.Fonts.Regular,
        TextSize         = Theme.TextSizes.Body,
        TextColor3       = T.TextAccent,
        TextXAlignment   = Enum.TextXAlignment.Right,
        ZIndex           = 7,
        Parent           = container,
    })

    -- Dropdown items
    local itemsFrame = create("Frame", {
        Name             = "Items",
        Size             = UDim2.new(1, 0, 0, #options * 28),
        Position         = UDim2.new(0, 0, 0, Constants.UI.COMPONENT_HEIGHT),
        BackgroundColor3 = T.BackgroundAlt,
        BorderSizePixel  = 0,
        ZIndex           = 8,
        Parent           = container,
    })
    create("UICorner", { CornerRadius = Theme.Corner.Component }):Parent = itemsFrame
    create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2) }):Parent = itemsFrame

    for i, option in ipairs(options) do
        local itemBtn = create("TextButton", {
            Name             = "Option_" .. tostring(option),
            Size             = UDim2.new(1, 0, 0, 26),
            BackgroundColor3 = T.ComponentBg,
            BorderSizePixel  = 0,
            Text             = "  " .. tostring(option),
            Font             = Theme.Fonts.Regular,
            TextSize         = Theme.TextSizes.Body,
            TextColor3       = T.TextSecondary,
            TextXAlignment   = Enum.TextXAlignment.Left,
            ZIndex           = 9,
            LayoutOrder      = i,
            Parent           = itemsFrame,
        })
        create("UICorner", { CornerRadius = Theme.Corner.Component }):Parent = itemBtn

        itemBtn.MouseButton1Click:Connect(function()
            currentValue = option
            Flags.Set(flagName, option)
            valueLabel.Text = tostring(option) .. " ▾"
            -- Tutup dropdown
            isOpen = false
            quickTween(container, { Size = UDim2.new(1, 0, 0, Constants.UI.COMPONENT_HEIGHT) })
            if callback then pcall(callback, option) end
        end)

        table.insert(dropItems, itemBtn)
    end

    -- Toggle open/close
    headerBtn.MouseButton1Click:Connect(function()
        isOpen = not isOpen
        local targetHeight = isOpen
            and (Constants.UI.COMPONENT_HEIGHT + #options * 28 + 4)
            or   Constants.UI.COMPONENT_HEIGHT
        quickTween(container, { Size = UDim2.new(1, 0, 0, targetHeight) })
        valueLabel.Text = tostring(currentValue) .. (isOpen and " ▴" or " ▾")
    end)

    return {
        Container = container,
        SetValue  = function(val)
            currentValue = val
            Flags.Set(flagName, val)
            valueLabel.Text = tostring(val) .. " ▾"
        end,
    }
end

-- ============================================================
-- BUTTON
-- ============================================================
function Components.CreateButton(parent, text, callback)
    local T = Theme.Get()

    local btn = create("TextButton", {
        Name             = "Button_" .. text,
        Size             = UDim2.new(1, 0, 0, Constants.UI.COMPONENT_HEIGHT),
        BackgroundColor3 = T.Accent,
        BorderSizePixel  = 0,
        Text             = text,
        Font             = Theme.Fonts.Bold,
        TextSize         = Theme.TextSizes.Body,
        TextColor3       = Color3.fromRGB(255, 255, 255),
        Parent           = parent,
    })
    create("UICorner", { CornerRadius = Theme.Corner.Button }):Parent = btn

    btn.MouseButton1Click:Connect(function()
        -- Click feedback
        quickTween(btn, { BackgroundColor3 = T.AccentLight }, 0.1)
        task.delay(0.1, function()
            quickTween(btn, { BackgroundColor3 = T.Accent }, 0.1)
        end)
        if callback then pcall(callback) end
    end)

    -- return removed
end

-- ============================================================
-- SEPARATOR
-- ============================================================
function Components.CreateSeparator(parent)
    local T = Theme.Get()
    -- return removed("Frame", {
        Name             = "Separator",
        Size             = UDim2.new(1, -Constants.UI.PADDING * 2, 0, 1),
        Position         = UDim2.new(0, Constants.UI.PADDING, 0, 0),
        BackgroundColor3 = T.Separator,
        BorderSizePixel  = 0,
        Parent           = parent,
    })
end

-- ============================================================
-- SECTION HEADER
-- ============================================================
function Components.CreateSection(parent, title)
    local T = Theme.Get()
    local frame = create("Frame", {
        Name             = "Section_" .. title,
        Size             = UDim2.new(1, 0, 0, 24),
        BackgroundTransparency = 1,
        Parent           = parent,
    })

    create("TextLabel", {
        Size             = UDim2.new(1, -Constants.UI.PADDING * 2, 1, 0),
        Position         = UDim2.new(0, Constants.UI.PADDING, 0, 0),
        BackgroundTransparency = 1,
        Text             = title:upper(),
        Font             = Theme.Fonts.Bold,
        TextSize         = Theme.TextSizes.Small,
        TextColor3       = T.TextAccent,
        TextXAlignment   = Enum.TextXAlignment.Left,
        Parent           = frame,
    })

    -- return removed
end

-- return removed


-- ====================================================
-- FILE: UI/Tabs.lua
-- ====================================================

--[[
    YourHub - UI/Tabs.lua
    Tab navigation system.
    Build tabs dari gameConfig.UITabs.
    Setiap tab punya scrollable content area.
]]

local TweenService = game:GetService("TweenService")

-- require removed
-- require removed
-- require removed
-- require removed
-- require removed

local Tabs = {}

-- ============================================================
-- BUILD TABS
-- ============================================================
function Tabs.Build(parent, gameConfig)
    local T       = Theme.Get()
    local tabs    = gameConfig.UITabs or {}
    local tabCount = #tabs

    if tabCount == 0 then
        warn("[Tabs] Tidak ada tab untuk ditampilkan.")
        -- return removed

    -- --------------------------------------------------------
    -- TAB BAR
    -- --------------------------------------------------------
    local tabBar = Instance.new("Frame")
    tabBar.Name             = "TabBar"
    tabBar.Size             = UDim2.new(1, 0, 0, Constants.UI.TAB_HEIGHT)
    tabBar.BackgroundColor3 = T.TabBackground
    tabBar.BorderSizePixel  = 0
    tabBar.Parent           = parent

    local tabBarLayout = Instance.new("UIListLayout")
    tabBarLayout.FillDirection  = Enum.FillDirection.Horizontal
    tabBarLayout.SortOrder      = Enum.SortOrder.LayoutOrder
    tabBarLayout.Padding        = UDim.new(0, 2)
    tabBarLayout.Parent         = tabBar

    Instance.new("UIPadding", tabBar).PaddingLeft  = UDim.new(0, 4)
    Instance.new("UIPadding", tabBar).PaddingRight = UDim.new(0, 4)

    -- --------------------------------------------------------
    -- CONTENT PANELS
    -- --------------------------------------------------------
    local contentArea = Instance.new("Frame")
    contentArea.Name             = "ContentArea"
    contentArea.Size             = UDim2.new(1, 0, 1, -Constants.UI.TAB_HEIGHT)
    contentArea.Position         = UDim2.new(0, 0, 0, Constants.UI.TAB_HEIGHT)
    contentArea.BackgroundColor3 = T.BackgroundAlt
    contentArea.BorderSizePixel  = 0
    contentArea.Parent           = parent

    Instance.new("UICorner", contentArea).CornerRadius = UDim.new(0, 8)

    -- --------------------------------------------------------
    -- BUILD SETIAP TAB
    -- --------------------------------------------------------
    local tabButtons  = {}
    local tabPanels   = {}
    local activeIndex = 1

    for i, tabInfo in ipairs(tabs) do
        -- Tab Button
        local tabBtn = Instance.new("TextButton")
        tabBtn.Name             = "Tab_" .. tabInfo.Name
        tabBtn.Size             = UDim2.new(1/tabCount, -4, 0.85, 0)
        tabBtn.BackgroundColor3 = (i == activeIndex) and T.TabActive or T.TabBackground
        tabBtn.BorderSizePixel  = 0
        tabBtn.Text             = tabInfo.Icon .. " " .. tabInfo.Name
        tabBtn.Font             = Theme.Fonts.Medium
        tabBtn.TextSize         = Theme.TextSizes.Small
        tabBtn.TextColor3       = (i == activeIndex) and T.TabTextActive or T.TabText
        tabBtn.LayoutOrder      = i
        tabBtn.Parent           = tabBar
        Instance.new("UICorner", tabBtn).CornerRadius = UDim.new(0, 6)

        table.insert(tabButtons, tabBtn)

        -- Tab Panel (scrollable)
        local panel = Instance.new("ScrollingFrame")
        panel.Name             = "Panel_" .. tabInfo.Name
        panel.Size             = UDim2.new(1, 0, 1, 0)
        panel.BackgroundTransparency = 1
        panel.BorderSizePixel  = 0
        panel.ScrollBarThickness = 3
        panel.ScrollBarImageColor3 = T.ScrollBar
        panel.CanvasSize       = UDim2.new(0, 0, 0, 0)
        panel.AutomaticCanvasSize = Enum.AutomaticSize.Y
        panel.Visible          = (i == activeIndex)
        panel.Parent           = contentArea

        local panelLayout = Instance.new("UIListLayout")
        panelLayout.SortOrder = Enum.SortOrder.LayoutOrder
        panelLayout.Padding   = UDim.new(0, 4)
        panelLayout.Parent    = panel

        local panelPad = Instance.new("UIPadding")
        panelPad.PaddingLeft   = UDim.new(0, Constants.UI.PADDING)
        panelPad.PaddingRight  = UDim.new(0, Constants.UI.PADDING)
        panelPad.PaddingTop    = UDim.new(0, Constants.UI.PADDING)
        panelPad.PaddingBottom = UDim.new(0, Constants.UI.PADDING)
        panelPad.Parent        = panel

        -- Populate panel dengan feature components
        Tabs.PopulatePanel(panel, tabInfo.Features, gameConfig)

        table.insert(tabPanels, panel)

        -- Tab Switch Logic
        tabBtn.MouseButton1Click:Connect(function()
            -- Update active state
            for j, btn in ipairs(tabButtons) do
                local isActive = (j == i)
                TweenService:Create(btn, TweenInfo.new(0.15), {
                    BackgroundColor3 = isActive and T.TabActive or T.TabBackground,
                    TextColor3       = isActive and T.TabTextActive or T.TabText,
                }):Play()
                tabPanels[j].Visible = isActive
            end
            activeIndex = i
        end)
    end

    -- return removed, tabPanels
end

-- ============================================================
-- POPULATE PANEL
-- Isi setiap tab dengan komponen sesuai feature yang ada
-- ============================================================
function Tabs.PopulatePanel(panel, features, gameConfig)
    local T = Theme.Get()

    for _, featureName in ipairs(features) do
        -- Setiap feature punya layout berbeda di UI
        Tabs.BuildFeatureUI(panel, featureName)
    end
end

-- ============================================================
-- BUILD FEATURE UI
-- Mapping feature name → UI components
-- ============================================================
function Tabs.BuildFeatureUI(panel, featureName)
    -- Import Components
    -- (Sudah di-require di atas)

    if featureName == "AutoFarm" then
        Components.CreateSection(panel, "Auto Farm")
        Components.CreateToggle(panel, "Auto Farm", "AutoFarm")
        Components.CreateToggle(panel, "Teleport ke Mob", "AutoFarm_UseTP")
        Components.CreateSlider(panel, "Farm Range", "AutoFarm_Range", 10, 200, 5)

    elseif featureName == "AutoRoll" then
        Components.CreateSection(panel, "Auto Roll")
        Components.CreateToggle(panel, "Auto Roll", "AutoRoll")
        Components.CreateSlider(panel, "Roll Delay (s)", "AutoRoll_Delay", 0.05, 2.0, 0.05)

    elseif featureName == "AutoPotion" then
        Components.CreateSection(panel, "Auto Potion")
        Components.CreateToggle(panel, "Auto Potion", "AutoPotion")
        Components.CreateSlider(panel, "Min HP %", "AutoPotion_MinHP", 10, 90, 5)

    elseif featureName == "AutoCraft" then
        Components.CreateSection(panel, "Auto Craft")
        Components.CreateToggle(panel, "Auto Craft", "AutoCraft")
        Components.CreateDropdown(panel, "Target Slime", "AutoCraft_Target",
            {"Crafty", "Thorn", "Geode"})

    elseif featureName == "AutoUpgrade" then
        Components.CreateSection(panel, "Auto Upgrade")
        Components.CreateToggle(panel, "Auto Upgrade", "AutoUpgrade")
        Components.CreateDropdown(panel, "Upgrade Target", "AutoUpgrade_Target",
            {"Damage", "Speed", "Luck"})

    elseif featureName == "AutoEquipBestPet" then
        Components.CreateSection(panel, "Pet Manager")
        Components.CreateToggle(panel, "Auto Equip Best Pet", "AutoEquipBestPet")

    elseif featureName == "AutoBuyZone" then
        Components.CreateSection(panel, "Zone Manager")
        Components.CreateToggle(panel, "Auto Buy Zone", "AutoBuyZone")

    elseif featureName == "AutoTeleportZone" then
        Components.CreateToggle(panel, "Auto Teleport Zone", "AutoTeleportZone")
        Components.CreateSlider(panel, "Target Zone", "AutoTeleportZone_Target", 1, 21, 1)

    elseif featureName == "ESP" then
        Components.CreateSection(panel, "ESP Settings")
        Components.CreateToggle(panel, "ESP", "ESP")
        Components.CreateToggle(panel, "Show Mobs", "ESP_ShowMobs")
        Components.CreateToggle(panel, "Show Drops", "ESP_ShowDrops")
        Components.CreateSlider(panel, "Max Distance", "ESP_MaxDistance", 50, 500, 50)

    elseif featureName == "Fly" then
        Components.CreateSection(panel, "Fly Settings")
        Components.CreateToggle(panel, "Fly", "Fly")
        Components.CreateSlider(panel, "Fly Speed", "FlySpeed", 10, 200, 5)

    elseif featureName == "NoClip" then
        Components.CreateSection(panel, "No Clip")
        Components.CreateToggle(panel, "No Clip", "NoClip")

    elseif featureName == "Teleport" then
        Components.CreateSection(panel, "Teleport")
        Components.CreateToggle(panel, "Auto Teleport", "Teleport")

    else
        -- Generic toggle untuk feature yang belum ada layout khusus
        Components.CreateToggle(panel, featureName, featureName)
    end

    Components.CreateSeparator(panel)
end

-- return removed


-- ====================================================
-- FILE: UI/Theme.lua
-- ====================================================

--[[
    YourHub - UI/Theme.lua
    Color palette & style definitions.
    Semua warna UI diambil dari sini.
    Mobile-optimized: minimal glow/gradient/tween.
]]

local Theme = {}

-- ============================================================
-- ACTIVE THEME
-- ============================================================
Theme.Active = "Dark"

-- ============================================================
-- PALETTES
-- ============================================================
Theme.Palettes = {

    Dark = {
        -- Window
        Background       = Color3.fromRGB(18, 18, 22),
        BackgroundAlt    = Color3.fromRGB(24, 24, 30),

        -- Header / Titlebar
        Header           = Color3.fromRGB(13, 13, 17),
        HeaderText       = Color3.fromRGB(240, 240, 255),

        -- Tabs
        TabBackground    = Color3.fromRGB(22, 22, 28),
        TabActive        = Color3.fromRGB(90, 60, 200),
        TabText          = Color3.fromRGB(160, 160, 180),
        TabTextActive    = Color3.fromRGB(255, 255, 255),

        -- Components
        ComponentBg      = Color3.fromRGB(28, 28, 35),
        ComponentBorder  = Color3.fromRGB(45, 45, 58),
        ComponentHover   = Color3.fromRGB(35, 35, 45),

        -- Toggle
        ToggleOff        = Color3.fromRGB(50, 50, 65),
        ToggleOn         = Color3.fromRGB(90, 60, 200),
        ToggleThumb      = Color3.fromRGB(255, 255, 255),

        -- Slider
        SliderTrack      = Color3.fromRGB(40, 40, 55),
        SliderFill       = Color3.fromRGB(90, 60, 200),
        SliderThumb      = Color3.fromRGB(220, 210, 255),

        -- Text
        TextPrimary      = Color3.fromRGB(230, 230, 245),
        TextSecondary    = Color3.fromRGB(140, 140, 165),
        TextDisabled     = Color3.fromRGB(80, 80, 100),
        TextAccent       = Color3.fromRGB(150, 110, 255),

        -- Accent
        Accent           = Color3.fromRGB(90, 60, 200),
        AccentLight      = Color3.fromRGB(130, 100, 230),

        -- Scrollbar
        ScrollBar        = Color3.fromRGB(50, 50, 70),

        -- Separator
        Separator        = Color3.fromRGB(35, 35, 48),

        -- Notification
        NotifBg          = Color3.fromRGB(22, 22, 30),
        NotifBorder      = Color3.fromRGB(90, 60, 200),
    },

    Purple = {
        Background       = Color3.fromRGB(15, 10, 25),
        BackgroundAlt    = Color3.fromRGB(20, 14, 35),
        Header           = Color3.fromRGB(10, 8, 20),
        HeaderText       = Color3.fromRGB(240, 225, 255),
        TabBackground    = Color3.fromRGB(18, 12, 30),
        TabActive        = Color3.fromRGB(120, 60, 220),
        TabText          = Color3.fromRGB(160, 140, 200),
        TabTextActive    = Color3.fromRGB(255, 240, 255),
        ComponentBg      = Color3.fromRGB(25, 16, 40),
        ComponentBorder  = Color3.fromRGB(60, 40, 90),
        ComponentHover   = Color3.fromRGB(32, 20, 50),
        ToggleOff        = Color3.fromRGB(50, 35, 75),
        ToggleOn         = Color3.fromRGB(120, 60, 220),
        ToggleThumb      = Color3.fromRGB(255, 240, 255),
        SliderTrack      = Color3.fromRGB(40, 28, 65),
        SliderFill       = Color3.fromRGB(120, 60, 220),
        SliderThumb      = Color3.fromRGB(210, 180, 255),
        TextPrimary      = Color3.fromRGB(240, 225, 255),
        TextSecondary    = Color3.fromRGB(160, 135, 210),
        TextDisabled     = Color3.fromRGB(80, 65, 110),
        TextAccent       = Color3.fromRGB(180, 120, 255),
        Accent           = Color3.fromRGB(120, 60, 220),
        AccentLight      = Color3.fromRGB(160, 100, 240),
        ScrollBar        = Color3.fromRGB(55, 38, 85),
        Separator        = Color3.fromRGB(38, 26, 62),
        NotifBg          = Color3.fromRGB(18, 12, 30),
        NotifBorder      = Color3.fromRGB(120, 60, 220),
    },
}

-- ============================================================
-- GET CURRENT PALETTE
-- ============================================================
function Theme.Get()
    -- return removed.Palettes[Theme.Active] or Theme.Palettes.Dark
end

function Theme.GetColor(colorName)
    local palette = Theme.Get()
    -- return removed[colorName] or Color3.fromRGB(255, 255, 255)
end

-- ============================================================
-- SET THEME
-- ============================================================
function Theme.SetTheme(themeName)
    if Theme.Palettes[themeName] then
        Theme.Active = themeName
        -- return removed
    end
    warn("[Theme] Theme tidak ditemukan: " .. tostring(themeName))
    -- return removed
end

-- ============================================================
-- FONT (Roblox built-in, mobile safe)
-- ============================================================
Theme.Fonts = {
    Regular  = Enum.Font.Gotham,
    Bold     = Enum.Font.GothamBold,
    Medium   = Enum.Font.GothamMedium,
    Mono     = Enum.Font.Code,
}

-- ============================================================
-- SIZES
-- ============================================================
Theme.TextSizes = {
    Title     = 15,
    Subtitle  = 13,
    Body      = 12,
    Small     = 11,
}

-- ============================================================
-- CORNER RADIUS
-- ============================================================
Theme.Corner = {
    Window    = UDim.new(0, 10),
    Component = UDim.new(0, 6),
    Button    = UDim.new(0, 6),
    Toggle    = UDim.new(1, 0),  -- fully rounded
}

-- return removed


-- ====================================================
-- FILE: UI/Window.lua
-- ====================================================

--[[
    YourHub - UI/Window.lua

    Main window. Clean, modern, mobile-optimized.
    Draggable. Minimal glow/gradient.
    Tabs system terintegrasi.
]]

local TweenService  = game:GetService("TweenService")
local UserInput     = game:GetService("UserInputService")
local CoreGui       = game:GetService("CoreGui")

-- require removed
-- require removed
-- require removed
-- require removed
-- require removed
-- require removed

local Window = {}

-- ============================================================
-- INTERNAL
-- ============================================================
local _gui         = nil
local _mainFrame   = nil
local _isOpen      = true

-- ============================================================
-- CREATE
-- ============================================================
function Window.Create(gameConfig)
    local T = Theme.Get()

    -- Cleanup GUI lama jika ada (re-execute safe)
    local oldGui = CoreGui:FindFirstChild("YourHub_GUI")
    if oldGui then oldGui:Destroy() end

    -- --------------------------------------------------------
    -- SCREEN GUI
    -- --------------------------------------------------------
    _gui = Instance.new("ScreenGui")
    _gui.Name             = "YourHub_GUI"
    _gui.ResetOnSpawn     = false
    _gui.ZIndexBehavior   = Enum.ZIndexBehavior.Sibling
    _gui.DisplayOrder     = 999
    _gui.Parent           = CoreGui

    -- --------------------------------------------------------
    -- MAIN FRAME
    -- --------------------------------------------------------
    _mainFrame = Instance.new("Frame")
    _mainFrame.Name             = "MainFrame"
    _mainFrame.Size             = UDim2.new(0, Constants.UI.WINDOW_WIDTH, 0, Constants.UI.WINDOW_HEIGHT)
    _mainFrame.Position         = UDim2.new(0.5, -Constants.UI.WINDOW_WIDTH/2, 0.5, -Constants.UI.WINDOW_HEIGHT/2)
    _mainFrame.BackgroundColor3 = T.Background
    _mainFrame.BorderSizePixel  = 0
    _mainFrame.Parent           = _gui

    Instance.new("UICorner", _mainFrame).CornerRadius = Theme.Corner.Window

    -- Subtle drop shadow (sangat ringan untuk mobile)
    local shadow = Instance.new("ImageLabel")
    shadow.Name                = "Shadow"
    shadow.Size                = UDim2.new(1, 20, 1, 20)
    shadow.Position            = UDim2.new(0, -10, 0, -10)
    shadow.BackgroundTransparency = 1
    shadow.Image               = "rbxassetid://6014261993"  -- blur image
    shadow.ImageColor3         = Color3.fromRGB(0, 0, 0)
    shadow.ImageTransparency   = 0.7
    shadow.ScaleType           = Enum.ScaleType.Slice
    shadow.SliceCenter         = Rect.new(49, 49, 450, 450)
    shadow.ZIndex              = 0
    shadow.Parent              = _mainFrame

    -- --------------------------------------------------------
    -- TITLEBAR
    -- --------------------------------------------------------
    local titleBar = Instance.new("Frame")
    titleBar.Name             = "TitleBar"
    titleBar.Size             = UDim2.new(1, 0, 0, 42)
    titleBar.BackgroundColor3 = T.Header
    titleBar.BorderSizePixel  = 0
    titleBar.ZIndex           = 2
    titleBar.Parent           = _mainFrame

    Instance.new("UICorner", titleBar).CornerRadius = Theme.Corner.Window

    -- Fix bottom corners titlebar
    local titleFix = Instance.new("Frame")
    titleFix.Size             = UDim2.new(1, 0, 0, 10)
    titleFix.Position         = UDim2.new(0, 0, 1, -10)
    titleFix.BackgroundColor3 = T.Header
    titleFix.BorderSizePixel  = 0
    titleFix.Parent           = titleBar

    -- Hub Name
    local hubName = Instance.new("TextLabel")
    hubName.Name              = "HubName"
    hubName.Size              = UDim2.new(0.6, 0, 1, 0)
    hubName.Position          = UDim2.new(0, 12, 0, 0)
    hubName.BackgroundTransparency = 1
    hubName.Text              = "✦ YourHub  •  " .. (gameConfig.Name or "Unknown")
    hubName.Font              = Theme.Fonts.Bold
    hubName.TextSize          = Theme.TextSizes.Title
    hubName.TextColor3        = T.HeaderText
    hubName.TextXAlignment    = Enum.TextXAlignment.Left
    hubName.ZIndex            = 3
    hubName.Parent            = titleBar

    -- Close Button
    local closeBtn = Instance.new("TextButton")
    closeBtn.Name             = "CloseBtn"
    closeBtn.Size             = UDim2.new(0, 30, 0, 30)
    closeBtn.Position         = UDim2.new(1, -38, 0.5, -15)
    closeBtn.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
    closeBtn.BorderSizePixel  = 0
    closeBtn.Text             = "×"
    closeBtn.Font             = Theme.Fonts.Bold
    closeBtn.TextSize         = 18
    closeBtn.TextColor3       = Color3.fromRGB(255, 255, 255)
    closeBtn.ZIndex           = 4
    closeBtn.Parent           = titleBar
    Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)

    -- Minimize Button
    local minBtn = Instance.new("TextButton")
    minBtn.Name               = "MinBtn"
    minBtn.Size               = UDim2.new(0, 30, 0, 30)
    minBtn.Position           = UDim2.new(1, -74, 0.5, -15)
    minBtn.BackgroundColor3   = Color3.fromRGB(220, 160, 30)
    minBtn.BorderSizePixel    = 0
    minBtn.Text               = "–"
    minBtn.Font               = Theme.Fonts.Bold
    minBtn.TextSize           = 18
    minBtn.TextColor3         = Color3.fromRGB(255, 255, 255)
    minBtn.ZIndex             = 4
    minBtn.Parent             = titleBar
    Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 6)

    -- --------------------------------------------------------
    -- DRAG SYSTEM (mobile touch friendly)
    -- --------------------------------------------------------
    local dragging     = false
    local dragStartPos = nil
    local frameStartPos = nil

    local dragInput = titleBar

    dragInput.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging      = true
            dragStartPos  = input.Position
            frameStartPos = _mainFrame.Position
        end
    end)

    dragInput.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)

    UserInput.InputChanged:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.Touch or
            input.UserInputType == Enum.UserInputType.MouseMovement
        ) then
            local delta = input.Position - dragStartPos
            _mainFrame.Position = UDim2.new(
                frameStartPos.X.Scale,
                frameStartPos.X.Offset + delta.X,
                frameStartPos.Y.Scale,
                frameStartPos.Y.Offset + delta.Y
            )
        end
    end)

    -- --------------------------------------------------------
    -- CLOSE & MINIMIZE ACTIONS
    -- --------------------------------------------------------
    closeBtn.MouseButton1Click:Connect(function()
        Window.Destroy()
    end)

    minBtn.MouseButton1Click:Connect(function()
        Window.Toggle()
    end)

    -- --------------------------------------------------------
    -- CONTENT AREA
    -- --------------------------------------------------------
    local contentFrame = Instance.new("Frame")
    contentFrame.Name             = "Content"
    contentFrame.Size             = UDim2.new(1, 0, 1, -42)
    contentFrame.Position         = UDim2.new(0, 0, 0, 42)
    contentFrame.BackgroundTransparency = 1
    contentFrame.Parent           = _mainFrame

    -- --------------------------------------------------------
    -- BUILD TABS dari gameConfig.UITabs
    -- --------------------------------------------------------
    Tabs.Build(contentFrame, gameConfig)

    -- --------------------------------------------------------
    -- WATERMARK
    -- --------------------------------------------------------
    local watermark = Instance.new("TextLabel")
    watermark.Name              = "Watermark"
    watermark.Size              = UDim2.new(0, 200, 0, 20)
    watermark.Position          = UDim2.new(0, 5, 1, -25)
    watermark.BackgroundTransparency = 1
    watermark.Text              = "YourHub v1.0 | SlimeRNG"
    watermark.Font              = Theme.Fonts.Regular
    watermark.TextSize          = Theme.TextSizes.Small
    watermark.TextColor3        = T.TextDisabled
    watermark.TextXAlignment    = Enum.TextXAlignment.Left
    watermark.ZIndex            = 2
    watermark.Parent            = _mainFrame

    print("[Window] ✓ UI berhasil dibuat.")
    -- return removed
end

-- ============================================================
-- TOGGLE (minimize/restore)
-- ============================================================
function Window.Toggle()
    if not _mainFrame then -- return removed
    _isOpen = not _isOpen
    local info = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    if _isOpen then
        TweenService:Create(_mainFrame, info, {
            Size = UDim2.new(0, Constants.UI.WINDOW_WIDTH, 0, Constants.UI.WINDOW_HEIGHT)
        }):Play()
    else
        TweenService:Create(_mainFrame, info, {
            Size = UDim2.new(0, Constants.UI.WINDOW_WIDTH, 0, 42)
        }):Play()
    end
end

-- ============================================================
-- DESTROY
-- ============================================================
function Window.Destroy()
    if _gui then
        _gui:Destroy()
        _gui       = nil
        _mainFrame = nil
    end
    print("[Window] UI dihancurkan.")
end

-- ============================================================
-- GET GUI (untuk referensi luar)
-- ============================================================
function Window.GetGui()
    -- return removed
end

-- return removed


-- ====================================================
-- FILE: Games/SlimeRNG.lua
-- ====================================================

--[[
    YourHub - Games/SlimeRNG.lua

    Game config untuk Slime RNG.
    HANYA berisi:
    - Info game
    - Remote references
    - Folder references
    - Feature list
    - Game configuration

    JANGAN masukkan logic, loop, atau autofarm di sini.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players           = game:GetService("Players")

-- ============================================================
-- SAFE WAIT HELPER (digunakan saat load config)
-- ============================================================
local function safeWaitForChild(parent, name, timeout)
    timeout = timeout or 10
    local child = parent:WaitForChild(name, timeout)
    if not child then
        warn("[SlimeRNG] WaitForChild timeout: " .. name)
    end
    -- return removed
end

-- ============================================================
-- GAME CONFIG
-- ============================================================
local SlimeRNG = {

    -- ========================================================
    -- IDENTITAS GAME
    -- ========================================================
    Name      = "Slime RNG",
    PlaceId   = 92416421522960,
    Developer = "Stouts Studio",
    Version   = "2026",

    -- ========================================================
    -- FEATURE LIST
    -- Hanya feature yang AKTIF di game ini
    -- ========================================================
    Features = {
        -- Universal
        "ESP",
        "Fly",
        "NoClip",
        "Teleport",

        -- Game Specific
        "AutoFarm",
        "AutoRoll",
        "AutoPotion",
        "AutoCraft",
        "AutoUpgrade",
        "AutoEquipBestPet",
        "AutoBuyZone",
        "AutoTeleportZone",
    },

    -- ========================================================
    -- WORKSPACE FOLDERS
    -- Cache system akan watch folder-folder ini
    -- ========================================================
    Folders = {
        -- Folder utama dimana mobs berada
        Mobs  = workspace:WaitForChild("Mobs",  10),

        -- Folder drops/loot
        Drops = workspace:WaitForChild("Drops", 10),

        -- Tambah folder lain yang diperlukan:
        -- Chests  = workspace:WaitForChild("Chests", 10),
        -- Zones   = workspace:WaitForChild("Zones",  10),
    },

    -- ========================================================
    -- REMOTE EVENTS / FUNCTIONS
    -- Scan sekali, cache selamanya
    -- Sesuaikan nama dengan nama actual di game
    -- ========================================================
    Remotes = {
        -- Main game remotes (sesuaikan dengan RemoteEvent name di game)
        Roll    = safeWaitForChild(ReplicatedStorage, "Roll",    10),
        Attack  = safeWaitForChild(ReplicatedStorage, "Attack",  10),
        BuyZone = safeWaitForChild(ReplicatedStorage, "BuyZone", 10),
        Upgrade = safeWaitForChild(ReplicatedStorage, "Upgrade", 10),
        Potion  = safeWaitForChild(ReplicatedStorage, "Potion",  10),
        Craft   = safeWaitForChild(ReplicatedStorage, "Craft",   10),
        EquipPet = safeWaitForChild(ReplicatedStorage, "EquipPet", 10),
        -- Tambah remotes lain sesuai kebutuhan
    },

    -- ========================================================
    -- GAME-SPECIFIC CONFIGURATION
    -- Data yang hanya relevan untuk Slime RNG
    -- ========================================================
    Config = {
        -- Zone info
        MaxZone     = 21,
        StartZone   = 1,

        -- Crafting slimes yang bisa di-auto
        CraftableSlimes = {
            "Crafty",
            "Thorn",
            "Geode",
        },

        -- Upgrade stats
        UpgradeStats = {
            "Damage",
            "Speed",
            "Luck",
        },

        -- HP threshold untuk auto potion (dalam %)
        PotionThreshold = 50,
    },

    -- ========================================================
    -- TAB LAYOUT UNTUK UI
    -- ========================================================
    UITabs = {
        { Name = "Farm",     Icon = "⚔️",  Features = {"AutoFarm", "AutoRoll"} },
        { Name = "Items",    Icon = "🧪",  Features = {"AutoPotion", "AutoCraft", "AutoUpgrade"} },
        { Name = "Pets",     Icon = "🐾",  Features = {"AutoEquipBestPet"} },
        { Name = "World",    Icon = "🌍",  Features = {"AutoBuyZone", "AutoTeleportZone"} },
        { Name = "Visual",   Icon = "👁️",  Features = {"ESP"} },
        { Name = "Movement", Icon = "✈️",  Features = {"Fly", "NoClip", "Teleport"} },
    },
}

-- return removed
