-- CHURN v46 | butter farm for Stack A Butter Squishy | Delta (phone) and Real (PC, several accounts)
-- It buys ONLY the butters ticked in the BUTTERS tab (or what Auto Index / Best butter want), and it
-- checks what is actually in your hands before waxing anything, so a butter someone gifts you is never
-- placed. It never spends Robux: every Robux prompt is dropped while it runs. Limited butters are waxed
-- only on CFG.MainAccount. With team.lua (loaded by altboot.lua) several accounts work as one team.
local VERSION = "v46"
local Players = game:GetService("Players")
local plr = Players.LocalPlayer or Players.PlayerAdded:Wait()
local function toast(msg)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", { Title = "Churn " .. VERSION, Text = msg, Duration = 6 })
    end)
end
toast("Starting")

local function main()
local RS = game:GetService("ReplicatedStorage")
local WS = game:GetService("Workspace")
local UIS = game:GetService("UserInputService")
local genv = (type(getgenv) == "function" and getgenv()) or _G
if type(genv.SAB_KILL) == "function" then pcall(genv.SAB_KILL) end -- replace an older instance
local now = (type(tick) == "function") and tick or os.clock
local VU = (function() local ok, v = pcall(function() return game:GetService("VirtualUser") end) return ok and v or nil end)()
local CFG = {
    Targets = { applepie = true }, -- set of key(name) -> true. Only these are bought and waxed.
    Collect = true, Every = 60,
    SellJunk = true,               -- anything else in hand gets sold, never waxed
    NoWax = false,                 -- never wax on this account: hold what it buys (the team module gives it away)
    WaxOk = nil,                   -- with NoWax: these butters (keys) may still be waxed here (the team module: Sushi while the alts are full)
    MainAccount = "o_oFlame3",     -- Limited butters (Pecan Pie...) are waxed on this account only; any other
                                   -- account holds one (never waxed, never sold) for the team module to hand over
    Crates = true,                 -- master switch: open the crates ticked in the CRATES tab
    -- (v38, Dec 7: empty - the old picniccrate default kept Auto Roll stopping on Picnic Crates long after
    -- Picnic stopped being the top rarity; BEST CRATE picks the best crate by itself)
    CrateTicks = {}, -- set of crate keys; anything not ticked is left alone
    Rejoin = true,                 -- come back by myself after a disconnect or a restart
    AutoStart = true,              -- start farming as soon as the script loads, with no tap
    AutoRoll = false,              -- keep the game's Auto Roll pass switched on (it resets to off on join)
    ARrules = "", ARstop = "",     -- your Auto Roll choices, put back after a rejoin
    Confirm = 0.35,                -- match must hold this long before buying
    BuyGap = 1.2, PlaceTries = 3, PadDwell = 0.7,
    PetBuy = false, PetWish = false, -- PETS tab master switches
    Pets = {},                     -- Pets[PetName] = { b = adopt it, g = Big only, w = keep a wish on it, f = Big goal }
    AutoFuse = false,              -- fuse copies into Bigs as soon as a pet's goal can use them
    AutoBuild = false,             -- work the role teams out again from your pets after fuses / new pets
    Teams = false,                 -- TEAMS tab: switch saved pet teams by itself
    TeamNormal = "", TeamFull = "", TeamGlaze = "", TeamWax = "", GlazeLead = 45,
    DreamAllHuge = true, -- the plan: every team of Huges (the user, Nov 29: with six accounts the copies a Big saves do not matter)
    HugeFirst = true,    -- real teams: of two pets that score the same (a capped boost) the bigger one goes in, and a team is rebuilt for it
    Lite = false, HideHud = false, NoRender = false, FpsCap = 0, -- SETUP tab: smoother running
    RenderBlack = true,            -- STOP 3D shows black instead of Roblox's white
    -- (v35, Dec 5) no __namecall hook: on Real any one slowly breaks the game (every game script's
    -- method call ends in "C stack overflow" after 30-70 min - measured: hook removed 807 -> 6 errors
    -- in 10 s). Robux stays blocked without it: every purchase prompt is closed the moment it opens and
    -- Roblox's purchase window is kept hidden. Crates / Auto Roll replay what was learned before (saved).
    NcHook = genv.SAB_NCHOOK == true,
    -- (v36, Dec 5) how much wax speed counts in the farm team (worn between placements, so its speed
    -- pets work on every running wax): 0.1 = luck first. The team module sets 1 on the alts (the user:
    -- a Huge Snail in their farm team, less luck is fine).
    FarmSpeed = 0.1, -- (getgenv().SAB_NCHOOK = true before loading: the hook back on)
    Calm = false,                  -- NO ANIMATIONS: switch off the game's own per-frame eye candy (stack squish, glaze rainbow...)
    HideBases = false,             -- don't draw other players' bases (they are still there: helping works)
    HideMine = false,              -- ... and your own base and stack tower too (the farm still works there)
    MemLimit = 1250,               -- MB; above it for 20 s -> rejoin this same server (0 = never)
    Help = false,                  -- step over to other players' waxes in this server and help them
    HelpGuild = false,             -- answer guildmates' "Need help with a wax" calls from here
    -- (v37, Dec 7) the team module may spend this account's guild points on Guild XP gifts in the guild
    -- shop (+300 / +1000 XP); off = it buys none (the user: off on every alt for now)
    GuildXpBuy = false,
    Campfire = true,               -- sit at the event campfire (+50% cash per camper) whenever a seat is free
    Ghost = false,                 -- FULL ghost: wait inside the ground between jobs, help from inside the butter
    GhostHelps = false,            -- HELPS-only ghost: hidden helps, but you stay free to walk around between jobs
    Quests = true,                 -- claim finished event quests; pull the lever / collect faster for quests that ask
    AutoIndex = false,             -- buy + wax once every butter not in your Index yet (a running wax of it counts)
    Best = 0,                      -- 1-3: buy the game's top 1-3 butters by income instead of the BUTTERS ticks (0 = off)
                                   -- 4 UPGRADES: the top one + anything that beats the weakest butter in your full stack
    BestCrate = false,             -- open the game's dearest crate (a new one counts the moment the game has it)
    Shower = true,                 -- admin shower: grab the butters that fall on the map
    SnapGlaze = true,              -- admin snap (every wax finishes at once): wear the glaze team for it
}
local S = {
    alive = true, running = false, busy = false, busyText = "", holding = false,
    bought = 0, placed = 0, collected = 0, sold = 0, rolls = 0, gifts = 0,
    placeFails = 0, cashFails = 0, sellFails = 0,
    capHit = false, capMsg = "", uiErrs = 0, lastBuyAt = 0, lastCollect = 0, noCashUntil = 0,
    matchSince = nil, boot = now(), plot = nil, reason = "starting", level = "wait",
    lastCarryDesc = "", padSearchAt = -100, padPart = nil, padCands = {}, manualPad = nil,
    sellSpot = nil, sellSearchAt = -100, noSellSpot = false, catAt = 0,
    crates = 0, crateFails = 0, tapWay = nil, capAt = 0, carrySrc = nil, carryBlind = 0, attrStale = 0,
    config = "default", autoload = nil, selfPath = nil, rejoining = false, winPos = nil, togPos = nil, hidden = false,
    winSize = "Normal",             -- the window: Compact, Normal or Large (Settings)
}
local EV = { name = nil, rar = nil, at = now(), seq = 0, init = nil, initAt = 0, gift = nil, giftAt = 0 }
-- waiting: a crate has landed on your stand (CrateUpdate(data, false)).
-- on:      its window is open on screen        (CrateUpdate(data, true)).
-- Both clear on CrateUpdate(nil, false), when it is opened or discarded.
-- The game's Auto Roll pass. Learned by watching AutoRollAction, like the crate call.
local AR = { rec = { rules = {} }, replaying = false, busy = false, msg = "", lastCheck = 0 }
local CRATE = { on = false, waiting = false, data = nil, at = 0, title = "crate", lastFail = 0,
    rolled = nil, rolledAt = 0, prompt = nil, summonFails = 0, ignoreUntil = 0, scanAt = 0,
    ours = false, byYou = false, openedAt = 0, win = nil }
local PX, TM, PF, FU, HX, CF, QX = {}, {}, {}, {}, {}, {}, {} -- pets, teams, smooth + ghost, fusing, helping, campfire, quests
local IX, SH = {}, {} -- index / best butter / best crate, admin shower
local KILLED = {}
local conns, logs, logAll, evAll = {}, {}, {}, {}
---------------------------------------------------------------- utils
local function track(c) conns[#conns + 1] = c return c end
local function nap(t)
    task.wait(t)
    if not S.alive then error(KILLED, 0) end
end
local function note(s)
    s = os.date("%H:%M:%S") .. " " .. tostring(s)
    table.insert(logs, 1, s)
    if #logs > 6 then table.remove(logs) end
    S.logN = (S.logN or 0) + 1
    logAll[#logAll + 1] = s
    if #logAll > 80 then table.remove(logAll, 1) end
end
local function norm(s)
    if type(s) ~= "string" then return "" end
    return (s:lower():gsub("[^%w]", ""))
end
local function key(s) -- "Tiramisu Butter" / "TiramisuButter" / "tiramisu" -> "tiramisu"
    local n = norm(s)
    local b = n:gsub("butter$", "")
    if b == "" then b = n end
    return b
end
-- a butter counts as a target only if its own tick box is on
-- (or, with AUTO INDEX / BEST BUTTER on, if those want it: IX.want)
local function isTarget(s)
    if type(s) ~= "string" then return false end
    local k = key(s)
    if k == "" then return false end
    -- a Limited is a target on the main account only (anywhere else it is held for the main)
    if IX.isLimited and IX.isLimited(s) then return IX.limitedHere() end
    if IX.want then return IX.want(k) end
    return CFG.Targets[k] == true
end
local function butterish(n)
    n = n:lower()
    return n:find("squishy", 1, true) ~= nil or n:match("butter$") ~= nil or n:match("butter[^%a]") ~= nil
end
local SUF = { "", "K", "M", "B", "T", "Qa", "Qi", "Sx", "Sp", "Oc", "No", "Dc" }
local function fmt(n)
    if type(n) ~= "number" then return "?" end
    local i = 1
    while math.abs(n) >= 1000 and i < #SUF do n = n / 1000 i = i + 1 end
    local s = string.format("%.2f", n):gsub("%.?0+$", "")
    return s .. SUF[i]
end
local function parseMoney(s)
    if type(s) ~= "string" then return nil end
    local num, suf = s:gsub(",", ""):match("([%d%.]+)%s*(%a*)")
    local n = tonumber(num)
    if not n then return nil end
    if suf == "" then return n end
    local alias = { qd = "qa", qn = "qi" } -- the game's own spelling of 1e15 / 1e18
    suf = alias[suf:lower()] or suf
    for i, x in ipairs(SUF) do if x:lower() == suf:lower() then return n * 1000 ^ (i - 1) end end
    return nil
end
local function cash()
    -- the wallet itself first: BoardValueMoney is what the board shows and can run ahead of it
    local mv = plr:FindFirstChild("MoneyValue")
    if mv and type(mv.Value) == "number" then return mv.Value end
    local v = plr:GetAttribute("BoardValueMoney")
    if type(v) == "number" then return v end
    local ls = plr:FindFirstChild("leaderstats")
    if ls then
        for _, n in ipairs({ "Cash", "Money", "Coins" }) do
            local x = ls:FindFirstChild(n)
            if x and type(x.Value) == "number" then return x.Value end
        end
    end
end
local function relPath(i)
    local s = i:GetFullName()
    if S.plot then
        local base = S.plot:GetFullName()
        if s:sub(1, #base) == base then return s:sub(#base + 2) end
    end
    return s
end
---------------------------------------------------------------- world helpers
local function char()
    local c = plr.Character
    if c and c:FindFirstChild("HumanoidRootPart") then
        local h = c:FindFirstChildOfClass("Humanoid")
        if h and h.Health > 0 then return c end
    end
end
local function findPlot()
    local plots = WS:FindFirstChild("Plots")
    if not plots then return nil end
    local function mine(p)
        local plate = p:FindFirstChild("Plate")
        return plate ~= nil and plate:FindFirstChild("EditStackAttachment", true) ~= nil
    end
    local n = plr:GetAttribute("PlotNumber")
    if n ~= nil then
        local p = plots:FindFirstChild(tostring(n))
        if p and mine(p) then return p end
    end
    for _, p in ipairs(plots:GetChildren()) do
        if mine(p) then return p end
    end
end
local function partOf(inst) -- BasePart that physically holds this prompt / attachment
    local p = inst and inst.Parent
    for _ = 1, 6 do
        if not p then return nil end
        if p:IsA("BasePart") then return p end
        if p:IsA("Model") then return p.PrimaryPart or p:FindFirstChildWhichIsA("BasePart", true) end
        p = p.Parent
    end
end
local function posOf(prompt)
    local par = prompt.Parent
    if par and par:IsA("Attachment") then return par.WorldPosition end
    local p = partOf(prompt)
    return p and p.Position
end
local function plateCenter()
    local pl = S.plot and S.plot:FindFirstChild("Plate")
    if not pl then return nil end
    if pl:IsA("BasePart") then return pl.Position end
    if pl:IsA("Model") then return pl:GetPivot().Position end
    local b = pl:FindFirstChildWhichIsA("BasePart", true)
    return b and b.Position
end
local function stationPrompts()
    local out = {}
    local ws = S.plot and S.plot:FindFirstChild("WaxStations")
    if ws then
        for _, st in ipairs(ws:GetChildren()) do
            local h = st:FindFirstChild("SquishyPlaceHolder")
            local p = h and h:FindFirstChild("PlacePrompt")
            if p and p:IsA("ProximityPrompt") then out[#out + 1] = p end
        end
    end
    return out
end
local function freeCount()
    local ps, free = stationPrompts(), 0
    for _, p in ipairs(ps) do if p.Enabled then free = free + 1 end end
    local total = #ps
    local a = plr:GetAttribute("WaxStations")
    if type(a) == "number" and a > total then total = a end
    return free, total
end
local function nearestFree()
    local c = char()
    local hp = c and c.HumanoidRootPart.Position
    local best, bd
    for _, p in ipairs(stationPrompts()) do
        if p.Enabled then
            local pos = posOf(p)
            local d = (pos and hp) and (pos - hp).Magnitude or 1e9
            if not best or d < bd then best, bd = p, d end
        end
    end
    return best
end
-- Only ever the ROLLED holder's prompt. The Limited holder is never referenced.
local function buyPrompt()
    local h = S.plot and S.plot:FindFirstChild("RolledSquishyPlaceHolder")
    if not h then return nil end
    local a = h:FindFirstChild("BuyPromptAttachment")
    local p = (a and a:FindFirstChild("BuyPrompt")) or h:FindFirstChild("BuyPrompt", true)
    if p and p:IsA("ProximityPrompt") and p:IsDescendantOf(h) then return p end
end
---------------------------------------------------------------- catalog + ordering
-- Every butter in the game, grouped by rarity, worst first. Three sources, best first:
--   1. crate contents seen live (CrateUpdate): drop chance descending = worst to best. Exact.
--   2. a cache of 1. saved from earlier sessions.
--   3. the built-in lists below, used until the game tells us otherwise.
-- Rarity order comes from crate prices the same way, so a new rarity sorts itself.
local BASE_RAR = { "Common", "Rare", "Epic", "Legendary", "Mythic", "Celestial", "Divine", "Dream", "Sugar Rush", "Picnic" }
local BASE_ORDER = {
    ["Sugar Rush"] = { "CherryButter", "StrawberryCrepeButter", "CreamPuffButter", "CheesecakeButter", "TiramisuButter" },
    ["Picnic"] = { "CantaloupeButter", "CinnamonRollButter", "StrawberryShortcakeButter", "BreakfastButter", "ApplePieButter" },
}
local LEARN = { order = {}, price = {}, dirty = false }
local CR = { seen = {}, at = 0, boxes = {}, built = 0 } -- crates; filled in below
local CAT = { rar = {}, pretty = {}, members = {}, rarOrder = {}, n = 0, at = 0 }
local ORDFILE = "SAB_order.txt"
-- Tiny line format, so this never depends on HttpService being reachable:
--   P|<rarity>|<crate price>
--   O|<rarity>|<butter>,<butter>,...
local function saveLearn()
    if not LEARN.dirty or type(writefile) ~= "function" then return end
    local L = {}
    for r, p in pairs(LEARN.price) do L[#L + 1] = "P|" .. r .. "|" .. string.format("%.0f", p) end
    for r, o in pairs(LEARN.order) do L[#L + 1] = "O|" .. r .. "|" .. table.concat(o, ",") end
    if CRATE.learned and CRATE.enc then
        L[#L + 1] = "M|mode|" .. tostring(CRATE.learned.mode or "")
        for i, c in ipairs(CRATE.learned.seq) do
            local enc = {}
            for j = 1, c.n do enc[j] = CRATE.enc(c.args[j]) end
            L[#L + 1] = ("A|%d|%s|%d|%s"):format(i, c.m, c.n, table.concat(enc, ";"))
        end
    end
    local function arLine(kind, i, c)
        local enc = {}
        for j = 1, c.n do enc[j] = CRATE.enc(c.args[j]) end
        L[#L + 1] = ("R|%d|%s|%s|%d|%s"):format(i, kind, c.m, c.n, table.concat(enc, ";"))
    end
    if CRATE.enc then
        for i, c in ipairs(AR.rec.rules) do arLine("rules", i, c) end
        if AR.rec.on then arLine("on", 0, AR.rec.on) end
        if AR.rec.off then arLine("off", 0, AR.rec.off) end
    end
    for _, e in pairs(CR.seen) do
        L[#L + 1] = ("K|%s|%s|%s|%s"):format(e.name, e.title or "", e.rar or "", e.price and string.format("%.0f", e.price) or "")
    end
    if pcall(writefile, ORDFILE, table.concat(L, "\n")) then LEARN.dirty = false end
end
local function loadLearn()
    if type(isfile) ~= "function" or type(readfile) ~= "function" then return end
    local ok, has = pcall(isfile, ORDFILE)
    if not (ok and has) then return end
    local ok2, raw = pcall(readfile, ORDFILE)
    if not (ok2 and type(raw) == "string") then return end
    for line in raw:gmatch("[^\n]+") do
        local kind, rar, rest = line:match("^(%a)|([^|]+)|(.*)$")
        if kind == "P" then
            LEARN.price[rar] = tonumber(rest)
        elseif kind == "M" then
            CRATE.loadMode = (rest ~= "" and rest ~= "nil") and rest or nil
        elseif kind == "A" and CRATE.dec then
            local i = tonumber(rar)
            local m, n, enc = rest:match("^([^|]+)|(%d+)|(.*)$")
            if i and m then
                n = tonumber(n)
                local args, j = {}, 0
                for e in (enc .. ";"):gmatch("([^;]*);") do
                    j = j + 1
                    if j <= n then args[j] = CRATE.dec(e) end
                end
                CRATE.loadSeq = CRATE.loadSeq or {}
                CRATE.loadSeq[i] = { m = m, n = n, args = args }
            end
        elseif kind == "R" and CRATE.dec then
            local i = tonumber(rar)
            local what, m, n, enc = rest:match("^([^|]+)|([^|]+)|(%d+)|(.*)$")
            if i and what then
                n = tonumber(n)
                local args, j = {}, 0
                for e in (enc .. ";"):gmatch("([^;]*);") do
                    j = j + 1
                    if j <= n then args[j] = CRATE.dec(e) end
                end
                local c = { m = m, n = n, args = args }
                if what == "rules" then AR.rec.rules[i] = c
                elseif what == "on" then AR.rec.on = c
                elseif what == "off" then AR.rec.off = c end
            end
        elseif kind == "K" then
            local title, rr, pr = rest:match("^([^|]*)|([^|]*)|(.*)$")
            CR.seen[CR.key(rar)] = { name = rar, title = title ~= "" and title or nil,
                rar = rr ~= "" and rr or nil, price = tonumber(pr) }
        elseif kind == "O" and rest ~= "" then
            local list = {}
            for nm in rest:gmatch("[^,]+") do list[#list + 1] = nm end
            if #list > 0 then LEARN.order[rar] = list end
        end
    end
end
-- a crate tells us the whole rarity: {contents={{butter=,chance=},...}, price=, rarity=}
local function learnCrate(d)
    if type(d) ~= "table" then return end
    local rar, c = d.rarity, d.contents
    if type(rar) ~= "string" or rar == "" or type(c) ~= "table" then return end
    local list = {}
    for _, e in ipairs(c) do
        if type(e) == "table" and type(e.butter) == "string" then
            list[#list + 1] = { n = e.butter, ch = tonumber(e.chance) or 0 }
        end
    end
    if #list == 0 then return end
    table.sort(list, function(a, b) return a.ch > b.ch end) -- most common first = worst first
    local order, changed = {}, false
    for i, e in ipairs(list) do order[i] = e.n end
    local was = LEARN.order[rar]
    if not was or #was ~= #order then changed = true end
    if not changed then
        for i = 1, #order do if was[i] ~= order[i] then changed = true break end end
    end
    LEARN.order[rar] = order
    local pr = tonumber(d.price)
    if pr and LEARN.price[rar] ~= pr then LEARN.price[rar] = pr changed = true end
    if changed then
        LEARN.dirty = true
        CAT.at = 0 -- rebuild
        note("learned the " .. rar .. " order from its crate")
    end
end
local function deepText(m, n)
    local l = m:FindFirstChild(n, true)
    local ok, t = pcall(function() return l.Text end)
    return (ok and type(t) == "string" and t ~= "") and t or nil
end
local function prettyOf(k) return CAT.pretty[k] or k end
-- Every crate: the ten the game has today (one per rarity, as in its Auto Roll menu), anything
-- CrateUpdate tells us about, and a guessed "<Rarity>Crate" for any rarity with no crate yet.
CR.base = {
    { "SnackCrate", "Snack Crate", "Common" }, { "BerryCrate", "Berry Crate", "Rare" },
    { "BakeryCrate", "Bakery Crate", "Epic" }, { "GourmetCrate", "Gourmet Crate", "Legendary" },
    { "RoyalCrate", "Royal Crate", "Mythic" }, { "CelestialCrate", "Celestial Crate", "Celestial" },
    { "DivineCrate", "Divine Crate", "Divine" }, { "DreamCrate", "Dream Crate", "Dream" },
    { "SugarRushCrate", "Sugar Rush Crate", "Sugar Rush" }, { "PicnicCrate", "Picnic Crate", "Picnic" } }
function CR.key(n) return norm(n or "") end -- "Picnic Crate" and "PicnicCrate" are the same crate
function CR.learn(d)
    if type(d) ~= "table" or type(d.name) ~= "string" then return end
    local k = CR.key(d.name)
    local e = CR.seen[k] or {}
    local changed = (CR.seen[k] == nil) or (tonumber(d.price) and e.price ~= tonumber(d.price))
    e.name, e.title = d.name, d.title or e.title
    e.rar, e.price = d.rarity or e.rar, tonumber(d.price) or e.price
    CR.seen[k] = e
    if changed then CR.at, LEARN.dirty = now(), true end
end
function CR.wanted(n)
    if n == nil then return false end
    local k = CR.key(n)
    return CFG.CrateTicks[k] == true or (CFG.BestCrate and IX.bestCrate ~= nil and (k == IX.bestCrate or k == IX.bestCrateTitle))
end
function CR.list() -- every known crate, cheapest (worst) first
    local all = {}
    for i, b in ipairs(CR.base) do all[CR.key(b[1])] = { name = b[1], title = b[2], rar = b[3], i = i } end
    for _, r in ipairs(CAT.rarOrder) do -- a rarity with no crate we know of: guess its name
        local covered = false
        for _, a in pairs(all) do if a.rar == r then covered = true break end end
        if not covered and r ~= "?" then
            local nm = r:gsub("[^%w]", "") .. "Crate"
            all[CR.key(nm)] = { name = nm, title = r .. " Crate", rar = r, i = 50, guess = true }
        end
    end
    for k, e in pairs(CR.seen) do
        local a = all[k] or { i = 100 }
        a.name, a.title, a.rar = e.name or a.name, e.title or a.title, e.rar or a.rar
        a.price, a.guess = e.price or a.price, nil
        all[k] = a
    end
    local rank, out = {}, {}
    for i, r in ipairs(BASE_RAR) do rank[r] = i end
    for i, r in ipairs(CAT.rarOrder) do rank[r] = rank[r] or (20 + i) end
    for k, a in pairs(all) do
        a.k = k
        a.price = a.price or LEARN.price[a.rar or ""]
        out[#out + 1] = a
    end
    table.sort(out, function(x, y)
        if x.price and y.price and x.price ~= y.price then return x.price < y.price end
        local rx, ry = rank[x.rar or ""] or 99, rank[y.rar or ""] or 99
        if rx ~= ry then return rx < ry end
        if (x.i or 100) ~= (y.i or 100) then return (x.i or 100) < (y.i or 100) end
        return x.k < y.k
    end)
    return out
end

-- read every squishy asset, group by its own RarityText, then sort worst to best
local function buildCat()
    local a = RS:FindFirstChild("Assets")
    local sq = a and a:FindFirstChild("Squishies")
    if not sq then return false end
    local rar, pretty, mem = {}, {}, {}
    local n = 0
    for _, m in ipairs(sq:GetChildren()) do
        local k = key(m.Name)
        if k ~= "" and not rar[k] then
            local r = deepText(m, "RarityText") or "?"
            rar[k] = r
            pretty[k] = deepText(m, "NameText") or m.Name
            mem[r] = mem[r] or {}
            table.insert(mem[r], k)
            n = n + 1
        end
    end
    if n == 0 then return false end
    -- butters inside a rarity: the ones the crate named first, in that order, then the rest A-Z
    for r, list in pairs(mem) do
        local want = LEARN.order[r] or BASE_ORDER[r]
        local rank = {}
        if want then for i, nm in ipairs(want) do rank[key(nm)] = i end end
        table.sort(list, function(x, y)
            local rx, ry = rank[x], rank[y]
            if rx and ry then return rx < ry end
            if rx then return true end
            if ry then return false end
            return prettyOf(x) < prettyOf(y)
        end)
    end
    -- rarities: by crate price when we have seen the crates, else the built-in order, else A-Z
    local base = {}
    for i, r in ipairs(BASE_RAR) do base[r] = i end
    local rl, rk = {}, {}
    for r in pairs(mem) do rl[#rl + 1] = r end
    pcall(function() for i, r in ipairs(require(RS.Modules.SquishyRNG).Keys) do rk[r] = i end end) -- the game's own order
    table.sort(rl, function(x, y)
        if rk[x] and rk[y] and rk[x] ~= rk[y] then return rk[x] < rk[y] end
        local px, py = LEARN.price[x], LEARN.price[y]
        if px and py and px ~= py then return px < py end
        local bx, by = base[x], base[y]
        if bx and by then return bx < by end
        if bx then return true end
        if by then return false end
        return x < y
    end)
    CAT.rar, CAT.pretty, CAT.members, CAT.rarOrder, CAT.n, CAT.at = rar, pretty, mem, rl, n, now()
    return true
end
local function catReady()
    if CAT.at == 0 or (now() - CAT.at) > 120 then pcall(buildCat) end
    return CAT.n > 0
end
local function rarityOf(name)
    local k = key(name)
    return CAT.rar[k] or (EV.name and key(EV.name) == k and EV.rar) or "?"
end
local function targetNames()
    local out = {}
    local list = ((CFG.Best or 0) > 0 and next(IX.best or {})) and IX.best or CFG.Targets
    for k, on in pairs(list) do if on then out[#out + 1] = prettyOf(k) end end
    table.sort(out)
    return out
end

---------------------------------------------------------------- files, configs, autoexec, rejoin
-- autoload is per account (several accounts on one PC share one executor workspace); the old shared
-- SAB/autoload.txt is still read when an account has none of its own
local F = { dir = "SAB", cfg = "SAB/configs", auto = "SAB/autoload_" .. plr.Name .. ".txt", autoOld = "SAB/autoload.txt",
    exec = "autoexec/SAB_autoload.lua" }
local function canWrite() return type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function" end
local function ensureDir(d)
    if type(makefolder) ~= "function" then return end
    local ok, there = pcall(isfolder, d)
    if not (ok and there) then pcall(makefolder, d) end
end
local function readIf(p)
    if type(isfile) ~= "function" or type(readfile) ~= "function" then return nil end
    local ok, there = pcall(isfile, p)
    if not (ok and there) then return nil end
    local ok2, raw = pcall(readfile, p)
    return ok2 and raw or nil
end
local function writeTo(p, body)
    if type(writefile) ~= "function" then return false end
    return (pcall(writefile, p, body))
end
local function listIn(dir)
    local out = {}
    if type(listfiles) ~= "function" then return out end
    local ok, fs = pcall(listfiles, dir)
    if not ok or type(fs) ~= "table" then return out end
    for _, f in ipairs(fs) do out[#out + 1] = tostring(f) end
    return out
end
local function listConfigs()
    local out = {}
    for _, f in ipairs(listIn(F.cfg)) do
        local n = f:match("([^/\\]+)%.txt$")
        if n then out[#out + 1] = n end
    end
    table.sort(out)
    return out
end
-- settings are kept as plain lines so nothing depends on HttpService
local function configText()
    local L = { "V|1" }
    L[#L + 1] = "N|Every|" .. tostring(CFG.Every)
    L[#L + 1] = "N|GlazeLead|" .. tostring(CFG.GlazeLead)
    L[#L + 1] = "N|FpsCap|" .. tostring(CFG.FpsCap)
    L[#L + 1] = "N|MemLimit|" .. tostring(CFG.MemLimit)
    L[#L + 1] = "N|Best|" .. tostring(CFG.Best or 0)
    for _, k in ipairs({ "TeamNormal", "TeamFull", "TeamGlaze", "TeamWax" }) do L[#L + 1] = "S|" .. k .. "|" .. CFG[k] end
    do
        local t = {}
        for n, w in pairs(CFG.Pets) do
            local f = (w.b and "b" or "") .. (w.g and "g" or "") .. (w.w and "w" or "") .. (tonumber(w.f) == -1 and "k" or "") -- k = KEEP
            if f ~= "" then t[#t + 1] = n .. "|" .. f end
        end
        table.sort(t)
        L[#L + 1] = "P|-"
        for _, x in ipairs(t) do L[#L + 1] = "P|" .. x end
    end
    for _, k in ipairs({ "Collect", "SellJunk", "Crates", "Rejoin", "AutoStart", "AutoRoll", "PetBuy", "PetWish", "Teams", "Lite", "HideHud", "NoRender", "AutoFuse", "AutoBuild", "Help", "HelpGuild", "GuildXpBuy", "Campfire", "Ghost", "GhostHelps", "Quests", "HideBases", "HideMine", "AutoIndex", "BestCrate", "Shower", "Calm", "SnapGlaze" }) do
        L[#L + 1] = "B|" .. k .. "|" .. (CFG[k] and "1" or "0")
    end
    -- your Auto Roll choices as the game holds them right now (if any), else what we had
    local gr = plr:GetAttribute("AutoRollRules")
    if type(gr) == "string" and gr ~= "" then CFG.ARrules, CFG.ARstop = gr, tostring(plr:GetAttribute("AutoRollStop") or "") end
    if CFG.ARrules ~= "" then
        L[#L + 1] = "S|rules|" .. CFG.ARrules
        L[#L + 1] = "S|stop|" .. CFG.ARstop
    end
    L[#L + 1] = "S|WinSize|" .. S.winSize
    if S.winPos then L[#L + 1] = ("W|%d|%d"):format(S.winPos[1], S.winPos[2]) end
    if S.togPos then L[#L + 1] = ("G|%d|%d"):format(S.togPos[1], S.togPos[2]) end
    -- "-" marks the list as present, so a config saved with nothing ticked loads as nothing ticked
    for _, pair in ipairs({ { "T", CFG.Targets }, { "K", CFG.CrateTicks } }) do
        local t = {}
        for k, on in pairs(pair[2]) do if on then t[#t + 1] = k end end
        table.sort(t)
        L[#L + 1] = pair[1] .. "|-"
        for _, k in ipairs(t) do L[#L + 1] = pair[1] .. "|" .. k end
    end
    return table.concat(L, "\n")
end
local function applyConfig(raw)
    if type(raw) ~= "string" or raw == "" then return false end
    local tg, got, kt, gotK, pets = {}, false, {}, false, nil
    local oldPlaces = not raw:find("S|WinSize|", 1, true) -- (a file of v44 or older: its places had crept up the screen)
    for line in raw:gmatch("[^\n]+") do
        local a, b, c = line:match("^(%a)|([^|]*)|?(.*)$")
        if a == "N" and b == "Every" then
            local n = tonumber(c)
            if n and n >= 1 then CFG.Every = math.floor(n) end
        elseif a == "N" and (b == "FpsCap" or b == "MemLimit") then
            local n = tonumber(c)
            if n and n >= 0 then CFG[b] = math.floor(n) end
        elseif a == "N" and b == "Best" then
            local n = tonumber(c)
            if n and n >= 0 and n <= 4 then CFG.Best = math.floor(n) end
        elseif a == "N" and b == "GlazeLead" then
            local n = tonumber(c)
            if n and n >= 5 and n <= 600 then CFG.GlazeLead = math.floor(n) end
        elseif a == "S" and (b == "TeamNormal" or b == "TeamFull" or b == "TeamGlaze" or b == "TeamWax") then
            CFG[b] = c
        elseif a == "P" and b ~= "" then
            if not pets then pets = {} end
            if b ~= "-" and c ~= "" then
                -- (an old Big goal number is dropped: fusing follows the plan now; k = KEEP, never fused)
                pets[b] = { b = c:find("b", 1, true) and true or nil, g = c:find("g", 1, true) and true or nil,
                    w = c:find("w", 1, true) and true or nil, f = c:find("k", 1, true) and -1 or nil }
            end
        elseif a == "B" then
            if CFG[b] ~= nil then CFG[b] = (c == "1") end
        elseif a == "S" and b == "WinSize" then
            if c == "Compact" or c == "Normal" or c == "Large" then S.winSize = c end
        elseif a == "S" and b == "rules" then
            CFG.ARrules = c
        elseif a == "S" and b == "stop" then
            CFG.ARstop = c
        elseif a == "W" and not oldPlaces then
            S.winPos = { tonumber(b) or 10, tonumber(c) or 44 }
        elseif a == "G" and not oldPlaces then
            S.togPos = { tonumber(b) or 10, tonumber(c) or 300 }
        elseif a == "T" and b ~= "" then
            if b ~= "-" then tg[b] = true end
            got = true
        elseif a == "K" and b ~= "" then
            if b ~= "-" then kt[b] = true end
            gotK = true
        end
    end
    if got then CFG.Targets = tg end
    if gotK then CFG.CrateTicks = kt end -- an older config without crates keeps the default
    if pets then CFG.Pets = pets end
    return true
end
local function saveConfig(name)
    if not canWrite() then return false, "this executor cannot write files" end
    name = (name or "default"):gsub("[^%w_%- ]", ""):gsub("^%s+", ""):gsub("%s+$", "")
    if name == "" then return false, "give the config a name" end
    ensureDir(F.dir)
    ensureDir(F.cfg)
    if not writeTo(F.cfg .. "/" .. name .. ".txt", configText()) then return false, "could not write the file" end
    S.config = name
    return true, name
end
local function loadConfig(name)
    local raw = readIf(F.cfg .. "/" .. name .. ".txt")
    if not raw then return false, "no config called " .. tostring(name) end
    if not applyConfig(raw) then return false, "that config looks empty" end
    S.config = name
    return true, name
end
local function setAutoload(name)
    ensureDir(F.dir)
    -- off = an empty file of its own (not deleted: the old shared file must not take over again)
    writeTo(F.auto, name or "")
    S.autoload = name
end
-- where this script is saved, so it can be started again after a rejoin
local function findSelfPath()
    if S.selfPath then return S.selfPath end
    local best
    for _, d in ipairs({ "", "scripts", "Scripts", "Delta", "Delta/Scripts", F.dir }) do
        for _, f in ipairs(listIn(d)) do
            local low = f:lower()
            if low:sub(-4) == ".lua" and (low:find("sab_farm", 1, true) or low:find("sab farm", 1, true)) then
                best = best or f
            end
        end
    end
    S.selfPath = best
    return best
end
F.stub = [[
-- SAB autoloader v2: loads the newest SAB farm from GitHub on every join (a saved copy if GitHub is down).
task.spawn(function()
    task.wait(6)
    local G = (type(getgenv) == "function" and getgenv()) or _G
    if type(G.SAB) == "table" and type(G.SAB.S) == "table" and G.SAB.S.alive then return end -- already running
    local url, cache, src = "https://raw.githubusercontent.com/FlamingClaw/sab-farm/main/SAB_Farm.lua", "SAB/SAB_Farm_cache.lua", nil
    for _ = 1, 3 do
        local ok, s = pcall(function() return game:HttpGet(url .. "?t=" .. tostring(tick())) end)
        if ok and type(s) == "string" and #s > 1000 and s:find("SAB_KILL", 1, true) then src = s break end
        task.wait(3)
    end
    if src then
        pcall(function() if type(makefolder) == "function" then pcall(makefolder, "SAB") end writefile(cache, src) end)
    else
        local ok, s = pcall(readfile, cache)
        if ok and type(s) == "string" and #s > 1000 then src = s end
    end
    if not src and type(listfiles) == "function" then -- an older setup: a copy saved by hand
        for _, d in ipairs({ "", "scripts", "Scripts", "Delta", "Delta/Scripts", "SAB" }) do
            local ok, fs = pcall(listfiles, d)
            if ok and type(fs) == "table" then
                for _, f in ipairs(fs) do
                    local low = tostring(f):lower()
                    if not src and low:sub(-4) == ".lua" and low:find("sab_farm", 1, true) and not low:find("autoload", 1, true) then
                        local okr, s = pcall(readfile, tostring(f))
                        if okr and type(s) == "string" and #s > 1000 then src = s end
                    end
                end
            end
        end
    end
    if src then
        local fn = loadstring(src)
        if fn then pcall(fn) end
    end
end)
]]
local function installAutoexec()
    if not canWrite() then return false, "this executor cannot write files" end
    ensureDir("autoexec")
    if not writeTo(F.exec, F.stub) then return false, "could not write to the autoexec folder" end
    return true, "it loads the newest version from GitHub on every join"
end
-- rejoining after a disconnect or a server restart
local TPS = (function() local ok, v = pcall(function() return game:GetService("TeleportService") end) return ok and v or nil end)()
local function queueSelf()
    if type(queueonteleport) ~= "function" and type(queue_on_teleport) ~= "function" then return false end
    local q = queueonteleport or queue_on_teleport
    return (pcall(q, F.stub)) -- the same loader: newest from GitHub, the saved copy if GitHub is down
end
local function rejoin(why)
    if S.rejoining then return end
    S.rejoining = true
    note("REJOIN (" .. why .. ")")
    pcall(saveLearn)
    if S.autoload then pcall(saveConfig, S.autoload) end
    local queued = queueSelf()
    note(queued and "queued the script for the new server" or "this executor cannot queue scripts - set up autoexec for a clean restart")
    task.spawn(function()
        for _ = 1, 30 do
            if not TPS then break end
            pcall(function() TPS:Teleport(game.PlaceId, plr) end)
            task.wait(10)
        end
    end)
end
local function watchDisconnect()
    local okG, GS = pcall(function() return game:GetService("GuiService") end)
    if okG and GS then
        pcall(function()
            track(GS.ErrorMessageChanged:Connect(function()
                if CFG.Rejoin then rejoin("roblox error message") end
            end))
        end)
    end
    pcall(function()
        local cg = game:GetService("CoreGui")
        local gui = cg and cg:WaitForChild("RobloxPromptGui", 15)
        local ov = gui and gui:WaitForChild("promptOverlay", 15)
        if ov then
            track(ov.ChildAdded:Connect(function(c)
                if CFG.Rejoin and tostring(c.Name):lower():find("errorprompt", 1, true) then rejoin("disconnect prompt") end
            end))
        end
    end)
    -- (no queueing on every teleport any more: the farm only comes back by itself after a rejoin it
    -- started; otherwise it loads when you run it or when Delta's autoexecute runs it)
    if TPS then
        pcall(function()
            track(TPS.TeleportInitFailed:Connect(function()
                S.rejoining = false
                if CFG.Rejoin then task.delay(5, function() rejoin("teleport retry") end) end
            end))
        end)
    end
end

---------------------------------------------------------------- what is on the pad / in my hands
-- plot.RolledSquishy holds the model that was just rolled; its name IS the butter.
-- plot.SquishyEquipped holds what the character is carrying. Both are empty when idle.
local function holderChild(name)
    local h = S.plot and S.plot:FindFirstChild(name)
    if not h then return nil, false end
    for _, d in ipairs(h:GetChildren()) do
        if d:IsA("Model") or d:IsA("BasePart") then return d, true end
    end
    return nil, true -- holder exists and is empty: that is a real answer, not a missing holder
end
local function padInfo()
    local m = holderChild("RolledSquishy")
    if not m then return nil end
    return { model = m, name = m.Name, pretty = deepText(m, "NameText") or prettyOf(key(m.Name)),
        rar = deepText(m, "RarityText") or rarityOf(m.Name), price = deepText(m, "PriceText") }
end
-- What is in my hands, by name. Three sources, because the plot's SquishyEquipped model stays
-- empty while you carry: the butter is attached to the character and the server records the
-- name on the SquishyEquipped attribute, which it clears again when you put the butter down.
local function knownButter(n)
    return type(n) == "string" and (CAT.rar[key(n)] ~= nil or butterish(n))
end
local function carriedName()
    local m = holderChild("SquishyEquipped")
    if m then S.carrySrc, CRATE.heldAt = "model", now() return m.Name, m end
    local c = plr.Character
    if c then
        for _, d in ipairs(c:GetDescendants()) do
            if (d:IsA("Model") or d:IsA("Tool")) and knownButter(d.Name) then
                S.carrySrc, CRATE.heldAt = "character", now()
                return d.Name, d
            end
        end
    end
    local a = plr:GetAttribute("SquishyEquipped")
    if type(a) == "string" and a ~= "" and knownButter(a) and now() >= (S.carryBlind or 0) then
        S.carrySrc = "attribute"
        return a, nil
    end
    S.carrySrc = nil
end
local function carried() local _, inst = carriedName() return inst end
-- price shown on the pad vs cash. Only a clear shortfall counts.
-- Short = cash below the price. A buy the server refuses for money opens a Robux "buy cash" prompt,
-- so the farm never presses Buy without the money: a price it cannot read counts as short too.
local function cashShort()
    local pi = padInfo()
    local price = pi and parseMoney(pi.price)
    local have = cash()
    if price and have and have < price then return have, price end
    if pi and type(pi.price) == "string" and pi.price:find("%d") and not price then return have or 0, math.huge end
end

---------------------------------------------------------------- remote events
local function evlog(s)
    evAll[#evAll + 1] = os.date("%H:%M:%S") .. " " .. s
    if #evAll > 40 then table.remove(evAll, 1) end
end
local function onRoll(name, rarity)
    if type(name) ~= "string" then return end
    evlog(("Roll(%s,%s)"):format(name, tostring(rarity)))
    if name:lower():find("crate", 1, true) then
        CRATE.rolled, CRATE.rolledAt = name, now()
        return
    end
    EV.seq = EV.seq + 1
    EV.name, EV.at = name, now()
    EV.rar = type(rarity) == "string" and rarity or nil
    S.rolls = S.rolls + 1
    if isTarget(name) then note(("ROLL %s [%s] = TARGET"):format(name, tostring(rarity))) end
end
local function onGift(d) -- someone sent you a butter: remember it so the log explains the odd one out
    if type(d) ~= "table" then return end
    local b = d.butter or d.itemName
    if type(b) ~= "string" then return end
    S.gifts = S.gifts + 1
    EV.gift, EV.giftAt = b, now()
    if type(d.giftId) == "string" then -- the game sends thanks back with the gift id
        local R = RS:FindFirstChild("Remotes")
        local th = R and R:FindFirstChild("GiftThanks")
        if th then pcall(function() th:FireServer(d.giftId) end) end
    end
    evlog("Gift(" .. b .. " from " .. tostring(d.fromName) .. ")")
    note(("GIFT from %s: %s - it will not be waxed"):format(tostring(d.fromName), b))
end
local function hookRemotes()
    local R = RS:WaitForChild("Remotes", 30)
    if not S.alive then return end
    if not R then note("Remotes folder missing - no roll events") return end
    track(plr:GetAttributeChangedSignal("SquishyEquipped"):Connect(function()
        local a = plr:GetAttribute("SquishyEquipped")
        if type(a) == "string" and a ~= "" then CRATE.heldAt = now() end
    end))
    local map = {
        SquishyRollAnimation = onRoll,
        InitSquishy = function(m) EV.init, EV.initAt = tostring(m), now() evlog("Init(" .. tostring(m) .. ")") end,
        CrateUpdate = function(d, shown)
            pcall(learnCrate, d)
            pcall(CR.learn, d)
            if type(d) == "table" then
                -- a closed-window update only means "waiting on YOUR stand" if you just rolled a crate;
                -- otherwise it is just crate data (which still teaches the order)
                local mine = shown == true or (CRATE.rolled ~= nil and now() - CRATE.rolledAt < 15) or CRATE.waiting
                if not mine then return end
                local first = not CRATE.waiting
                local wasOn = CRATE.on
                CRATE.waiting, CRATE.data, CRATE.at = true, d, now()
                CRATE.on = (shown == true)
                CRATE.title = tostring(d.title or d.name or "crate")
                if CRATE.on and not wasOn then
                    CRATE.openedAt, CRATE.byYou = now(), not CRATE.ours
                    if CRATE.onShow then task.spawn(CRATE.onShow) end
                end
                if CRATE.on then evlog("CrateWindow open(" .. CRATE.title .. ")")
                elseif first then
                    evlog("Crate waiting(" .. CRATE.title .. ")")
                    note(CRATE.title .. " is waiting on your stand")
                end
            else
                if CRATE.waiting then evlog("Crate gone") end
                CRATE.on, CRATE.waiting, CRATE.data, CRATE.prompt = false, false, nil, nil
                local yours = CRATE.byYou
                CRATE.summonFails, CRATE.ours, CRATE.byYou = 0, false, false
                if CRATE.onGone then task.spawn(CRATE.onGone, yours) end
                if CRATE.classify then
                    local at = now()
                    task.spawn(function() pcall(CRATE.classify, at) end)
                end
            end
        end,
        GiftReceived = onGift,
    }
    for name, fn in pairs(map) do
        local r = R:FindFirstChild(name)
        if r and r:IsA("RemoteEvent") then track(r.OnClientEvent:Connect(fn))
        elseif name ~= "CrateUpdate" and name ~= "GiftReceived" then note("remote " .. name .. " missing") end
    end
end

---------------------------------------------------------------- identity of what is on the pad
local function identity()
    local pi = padInfo()
    if pi then
        if isTarget(pi.name) then
            return { state = "match", shown = pi.pretty, src = "pad", info = pi }
        end
        return { state = "skip", info = pi, level = "idle",
            text = ("on pad: %s [%s] - not ticked"):format(pi.pretty, tostring(pi.rar)) }
    end
    -- the pad holder is empty. A roll event in the last few seconds still tells us what landed.
    if EV.name and (now() - EV.at) < 4 then
        if isTarget(EV.name) then
            return { state = "match", shown = prettyOf(key(EV.name)), src = "roll event" }
        end
        return { state = "skip", level = "idle",
            text = ("rolled %s [%s] - not ticked"):format(prettyOf(key(EV.name)), tostring(EV.rar)) }
    end
    return { state = "none", level = "wait", text = "no result on pad (auto-roll running)" }
end
---------------------------------------------------------------- movement + prompt activation
local function groundPos(x, y, z, ignore)
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    local list = { plr.Character }
    for _, i in ipairs(ignore or {}) do list[#list + 1] = i end
    rp.FilterDescendantsInstances = list
    pcall(function() rp.RespectCanCollide = true end)
    local r = WS:Raycast(Vector3.new(x, y + 4, z), Vector3.new(0, -30, 0), rp)
    return r and r.Position or nil
end
local function hipH(c)
    local hum = c:FindFirstChildOfClass("Humanoid")
    return ((hum and hum.HipHeight) or 2) + c.HumanoidRootPart.Size.Y / 2 + 0.2
end
local function grounded(c, secs)
    local hum = c:FindFirstChildOfClass("Humanoid")
    local t0 = now()
    while now() - t0 < secs do
        if hum and (hum.FloorMaterial ~= Enum.Material.Air or hum.SeatPart) then return true end -- seated: no floor to wait for
        nap(0.05)
    end
    return false
end
local function teleport(c, pos, lookAt)
    local hrp = c.HumanoidRootPart
    hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
    hrp.CFrame = lookAt and CFrame.new(pos, Vector3.new(lookAt.X, pos.Y, lookAt.Z)) or CFrame.new(pos)
end
-- Stand ~3 studs HORIZONTALLY from the part, on real ground, never inside / on top of it.
local function standNear(part, prompt)
    local c = char()
    if not c or not part then return false end
    local pp = part.Position
    local off = math.clamp(math.max(part.Size.X, part.Size.Z) / 2 + 2.2, 3, 7)
    local md = (prompt and prompt.MaxActivationDistance) or 10
    if off > md - 2 then off = math.max(2.5, md - 2) end
    local dirs = {}
    local function add(v)
        v = Vector3.new(v.X, 0, v.Z)
        if v.Magnitude > 0.05 then dirs[#dirs + 1] = v.Unit end
    end
    local pc = plateCenter()
    if pc then add(pc - pp) end
    add(part.CFrame.LookVector) add(-part.CFrame.LookVector)
    add(part.CFrame.RightVector) add(-part.CFrame.RightVector)
    add(c.HumanoidRootPart.Position - pp)
    if #dirs == 0 then add(Vector3.new(0, 0, 1)) end
    local h, ok = hipH(c), false
    for _, d in ipairs(dirs) do
        local p = pp + d * off
        local g = groundPos(p.X, pp.Y, p.Z, { part })
        if g and math.abs(g.Y - pp.Y) < 14 then
            teleport(c, Vector3.new(p.X, g.Y + h, p.Z), pp)
            if grounded(c, 0.7) then ok = true break end
        end
    end
    if not ok then
        teleport(c, pp + dirs[1] * off + Vector3.new(0, 3, 0), pp)
        ok = grounded(c, 1)
    end
    nap(0.12)
    return ok
end
local function holdFire(p)
    if not p.Parent or not p.Enabled then return false end
    pcall(function() p:InputHoldBegin() end)
    nap(math.max(p.HoldDuration, 0) + 0.08)
    pcall(function() p:InputHoldEnd() end)
    return true
end
local function waitFor(cond, timeout)
    local t0 = now()
    while now() - t0 < timeout do
        if cond() then return true end
        nap(0.05)
    end
    return cond()
end
-- done(): effect observed. guard(): still safe to try the second method. skip2: do not try it at all.
-- Remembers which method works so later calls start with it.
-- (v46, Dec 29: one memory for all buttons made every buy start with the way that works on a station and the other
-- way round: 1.2 s lost each time. Now each kind of button has its own.)
local function activate(p, done, guard, skip2, kind)
    S.zap = S.zap or {}
    kind = kind or "any"
    local order = S.zap[kind] and { "zap", "hold" } or { "hold", "zap" }
    for i, m in ipairs(order) do
        if i == 2 and (skip2 or not (p.Parent and p.Enabled and (not guard or guard()))) then break end
        local fired
        if m == "hold" then fired = holdFire(p)
        else fired = type(fireproximityprompt) == "function" and p.Parent ~= nil and p.Enabled and pcall(fireproximityprompt, p) end
        if fired and waitFor(done, 1.2) then
            S.zap[kind] = (m == "zap")
            return true, m
        end
    end
    return false
end
---------------------------------------------------------------- actions
local function doBuy(forced)
    local bp = buyPrompt()
    if not bp or not bp.Enabled then note("buy: nothing on the pad") return false end
    do -- never without the money (the server answers a short buy with a Robux prompt)
        local have, price = cashShort()
        if have then
            S.cashFails = (S.cashFails or 0) + 1
            S.noCashUntil = now() + math.min(8 * 2 ^ (S.cashFails - 1), 60)
            note(("not buying: have $%s, price %s"):format(fmt(have), price == math.huge and "unreadable" or ("$" .. fmt(price))))
            return false
        end
    end
    local part = partOf(bp)
    if not part then note("buy: pad part missing") return false end
    S.lastBuyAt = now()
    local seq0, cash0 = EV.seq, cash()
    local c0 = char()
    local far = c0 and (c0.HumanoidRootPart.Position - part.Position).Magnitude > 12
    standNear(part, bp)
    -- just arrived from the campfire / a help: the server still has us where we were for a moment and
    -- ignores the press (that was the "first buy fails" on Sushi), so let it catch up first
    if far then nap(0.4) end
    if not bp.Enabled then note("buy aborted: pad emptied") return false end
    local id = identity()
    if not forced and id.state ~= "match" then
        note("buy aborted: " .. (id.text or "pad changed"))
        S.matchSince = nil
        return false
    end
    local want = id.info and id.info.name or (id.state == "match" and EV.name) or nil
    local function safe()
        return bp.Enabled and carriedName() == nil and (forced or identity().state == "match")
    end
    local ok, how = activate(bp, function()
        return carriedName() ~= nil or ((not bp.Enabled) and (forced or EV.seq == seq0))
    end, safe, cashShort() ~= nil, "buy")
    if ok then
        waitFor(function() return carriedName() ~= nil end, 0.8)
        local got = carriedName()
        local c1 = cash()
        S.holding, S.bought, S.cashFails, S.buyMiss = true, S.bought + 1, 0, 0
        S.matchSince = nil
        EV.name, EV.rar, EV.at = nil, nil, now()
        note(("BOUGHT %s%s via %s"):format(got and prettyOf(key(got)) or (id.shown or "?"),
            (cash0 and c1) and (" for $" .. fmt(cash0 - c1)) or "", how))
        if got and want and key(got) ~= key(want) then
            note(("note: picked up %s, not %s"):format(got, want))
        end
        return true
    end
    local pi = padInfo()
    if cashShort() then -- really short: back off longer each time
        S.cashFails = S.cashFails + 1
        S.noCashUntil = now() + math.min(8 * 2 ^ (S.cashFails - 1), 60)
        note(("BUY REFUSED: cash short - have $%s, price %s"):format(fmt(cash()), (pi and pi.price) or "?"))
    else -- enough cash: the server just did not take that press; go again in a moment, standing still
        S.buyMiss = (S.buyMiss or 0) + 1
        S.noCashUntil = now() + (S.buyMiss <= 3 and 1 or 6)
        note(("buy did not go through (%s, try %d) - again in %ds"):format(pi and pi.price or "?", S.buyMiss, S.buyMiss <= 3 and 1 or 6))
    end
    return false
end

-- Nothing is ever waxed without checking the name in your hands first.
local function doPlace()
    local held = carriedName()
    if not held then
        S.holding = false
        note("place: hands are empty")
        return false
    end
    if not isTarget(held) then
        note(("REFUSED TO WAX %s - it is not ticked"):format(prettyOf(key(held))))
        return false
    end
    for attempt = 1, CFG.PlaceTries do
        local pp = nearestFree()
        if not pp then note("place: no free station") break end
        local part = partOf(pp)
        if part then
            local c0 = char()
            local far = c0 and (c0.HumanoidRootPart.Position - part.Position).Magnitude > 12
            standNear(part, pp)
            if far then nap(0.4) end -- (as at the pad: the server still has us at the old place and ignores the first press)
            local still = carriedName()
            if not still then S.holding = false note("place: hands emptied on the way") return false end
            if not isTarget(still) then note("place: what I carry changed, not waxing it") return false end
            if pp.Enabled then
                local ok, how = activate(pp, function() return not pp.Enabled end, function() return pp.Enabled end, false, "place")
                if ok then
                    S.holding, S.placed, S.placeFails = false, S.placed + 1, 0
                    S.carryBlind, S.attrStale = now() + 2.5, 0
                    EV.name, EV.rar, EV.at = nil, nil, now()
                    note(("WAXED %s #%d at %s via %s"):format(prettyOf(key(held)), S.placed, pp.Parent.Parent.Name, how))
                    if IX.placed then pcall(IX.placed, held) end
                    return true
                end
            end
        end
        nap(0.25)
    end
    S.placeFails = S.placeFails + 1
    if carriedName() == nil then S.holding = false end
    note("PLACE FAILED (" .. S.placeFails .. ")")
    if S.placeFails >= 2 then
        S.capHit, S.running, S.capAt = true, false, now()
        S.capMsg = ("STOPPED: waxing %s failed twice with free stations (plate full at 100?)"):format(
            tostring(carriedName()))
        note(S.capMsg)
    end
    return false
end

-- placing with the WAX team on: head starts ("X% of waxes start half done") are decided the moment a
-- butter is placed. Wax speed is not: it follows whatever you wear afterwards.
function TM.place()
    local tw = now()
    while S.alive and TM.editing and now() - tw < 25 do nap(0.2) end -- a team rebuild in progress
    if CFG.Teams and TM.placeTeam() ~= "" then
        TM.placing = true
        local t0 = now()
        local worn = TM.current(nil, TM.placeTeam()) == TM.placeTeam() -- (on since before the buy: nothing to wait for)
        while S.alive and TM.current(nil, TM.placeTeam()) ~= TM.placeTeam() and now() - t0 < 5 do nap(0.1) end
        if TM.current(nil, TM.placeTeam()) == TM.placeTeam() then
            if not (worn and genv.SAB_EARLYWAX ~= false) then nap(0.3) end
        else
            note("wax team did not come on in time - placing anyway")
        end
    end
    local ok, res = pcall(doPlace)
    TM.placing = false
    if not ok then error(res, 0) end
    return res
end
-- Crates. The game opens the crate window by itself about two seconds after one is rolled;
-- this presses Open! when a ticked butter can come out of it, and Discard when none can.
local function isCrateName(n)
    return type(n) == "string" and n:lower():find("crate", 1, true) ~= nil
end
local MINE = { SABFarmGui = 1, SABToggle = 1, SABError = 1 }
local function onScreen(g) -- visible, every ancestor visible, and not one of our own windows
    local o = g
    while o do
        if MINE[o.Name] then return false end
        if o:IsA("ScreenGui") then
            local ok, en = pcall(function() return o.Enabled end)
            return (not ok) or en ~= false
        end
        if o:IsA("GuiObject") and not o.Visible then return false end
        o = o.Parent
    end
    return false
end
-- What a button says to a player. Styled game buttons are often an ImageButton with the words
-- in a TextLabel inside it, so look there too, and fall back to the button's own name.
local function btnWords(g)
    local t = ""
    pcall(function() if g:IsA("TextButton") then t = g.Text end end)
    if not t:find("%a") then
        for _, d in ipairs(g:GetDescendants()) do
            if (d:IsA("TextLabel") or d:IsA("TextButton")) and d.Text:find("%a") then t = d.Text break end
        end
    end
    if not t:find("%a") then t = g.Name end
    return (t:lower():gsub("[^%a]", ""))
end
local function crateButtons()
    local open, disc
    local gui = plr:FindFirstChildOfClass("PlayerGui")
    if not gui then return nil, nil end
    for _, g in ipairs(gui:GetDescendants()) do
        if g:IsA("GuiButton") and onScreen(g) then
            local t = btnWords(g)
            if t:sub(1, 4) == "open" and not t:find("shop", 1, true) then open = open or g end
            if t:sub(1, 7) == "discard" then disc = disc or g end
        end
    end
    -- only trust a pair: Open on its own could be some other menu
    if open and disc then return open, disc end
    if CRATE.on then return open, disc end
    return nil, nil
end
-- press a button that belongs to the game's own window. Executors differ, so try each way.
local VIM = (function() local ok, v = pcall(function() return game:GetService("VirtualInputManager") end) return ok and v or nil end)()
local function tapGui(b, done)
    local ways = {}
    local function add(n) ways[#ways + 1] = n end
    if S.tapWay then add(S.tapWay) end
    for _, n in ipairs({ "touch", "conn", "signal" }) do
        if n ~= S.tapWay then add(n) end
    end
    -- Each way presses the button the way ONE tap would: a single signal, each handler once,
    -- and never MouseButton1Down on its own. Firing Down with no Up leaves the game thinking the
    -- button is still held, which wedges its window open (and its X) - that was the stuck window.
    local function fireSig(sig, ...)
        local ok, cons = pcall(getconnections, sig)
        if not (ok and type(cons) == "table" and #cons > 0) then return false end
        local any, args, n = false, { ... }, select("#", ...)
        for _, c in ipairs(cons) do
            if pcall(function() c:Fire(table.unpack(args, 1, n)) end) then any = true end
        end
        return any
    end
    -- Activated normally comes with the tap that caused it. Game handlers often read where you
    -- tapped; firing it with nothing leaves them half done and jams the window, so pass a stand-in.
    local function fakeTap()
        local pos = Vector3.new(0, 0, 0)
        pcall(function()
            local p, sz = b.AbsolutePosition, b.AbsoluteSize
            pos = Vector3.new(p.X + sz.X / 2, p.Y + sz.Y / 2, 0)
        end)
        local t = { Position = pos, Delta = Vector3.new(0, 0, 0), KeyCode = Enum.KeyCode.Unknown }
        pcall(function() t.UserInputType = Enum.UserInputType.Touch end)
        pcall(function() t.UserInputState = Enum.UserInputState.End end)
        return t
    end
    for _, way in ipairs(ways) do
        local fired = false
        if way == "conn" and type(getconnections) == "function" then
            -- Click first; Activated only if Click changed nothing, so the action never runs twice
            if fireSig(b.MouseButton1Click) then
                fired = true
                if waitFor(done, 1.5) then S.tapWay = way return true, way end
            end
            fired = fireSig(b.Activated, fakeTap(), 1)
        elseif way == "signal" and type(firesignal) == "function" then
            if pcall(firesignal, b.MouseButton1Click) then
                if waitFor(done, 1.5) then S.tapWay = way return true, way end
            end
            fired = pcall(firesignal, b.Activated, fakeTap(), 1)
        elseif way == "touch" and VIM then
            fired = pcall(function()
                local p, sz = b.AbsolutePosition, b.AbsoluteSize
                local inset = 0
                local top = b:FindFirstAncestorWhichIsA("ScreenGui")
                local okIg, ignores = pcall(function() return top and top.IgnoreGuiInset end)
                if not (okIg and ignores) then
                    pcall(function() inset = game:GetService("GuiService"):GetGuiInset().Y end)
                end
                local x, y = p.X + sz.X / 2, p.Y + sz.Y / 2 + inset
                VIM:SendMouseButtonEvent(x, y, 0, true, game, 1)
                task.wait(0.06)
                VIM:SendMouseButtonEvent(x, y, 0, false, game, 1)
            end)
        end
        if fired and waitFor(done, 1.5) then
            S.tapWay = way
            return true, way
        end
    end
    return false
end
CRATE.NOT = { LimitedSquishyPlaceHolder = 1, Lever = 1, WaxStations = 1, RolledSquishyPlaceHolder = 1, SquishyStack = 1 }
local function safePrompt(d)
    local o = d.Parent
    while o and o ~= S.plot do
        if CRATE.NOT[o.Name] then return false end
        o = o.Parent
    end
    local a = (d.ActionText or ""):lower()
    if a:find("roll", 1, true) or a:find("place", 1, true) or a:find("sell", 1, true) then return false end
    return true
end
-- The prompt that opens a waiting crate's window: on the CrateStand first, then anything
-- in the plot that names a crate.
local function findCratePrompt()
    if CRATE.prompt and CRATE.prompt.Parent and CRATE.prompt.Enabled then return CRATE.prompt end
    if not S.plot then return nil end
    local stand = S.plot:FindFirstChild("CrateStand")
    local best
    if stand then
        for _, d in ipairs(stand:GetDescendants()) do
            if d:IsA("ProximityPrompt") and d.Enabled and safePrompt(d) then best = d break end
        end
    end
    if not best then
        for _, d in ipairs(S.plot:GetDescendants()) do
            if d:IsA("ProximityPrompt") and d.Enabled and safePrompt(d) then
                local m = d:FindFirstAncestorWhichIsA("Model")
                local words = ((d.ActionText or "") .. " " .. (d.ObjectText or "") .. " " .. d.Name .. " " ..
                    (m and m.Name or "")):lower()
                if words:find("crate", 1, true) then best = d break end
            end
        end
    end
    CRATE.prompt = best
    return best
end
-- Gets the crate window onto the screen. It never decides anything; the window branch does.
local function summonCrate()
    if CRATE.on then return true end
    local cp = findCratePrompt()
    if not cp then
        CRATE.summonFails = CRATE.summonFails + 1
        CRATE.lastFail = now()
        note("crate: cannot find where to open " .. CRATE.title .. " - open it once by hand")
        return false
    end
    local part = partOf(cp)
    if part then standNear(part, cp) end
    CRATE.ours = true -- the window that comes up now is ours, so it is kept out of sight
    activate(cp, function() return CRATE.on end)
    if waitFor(function() return CRATE.on end, 3) then
        CRATE.summonFails = 0
        return true
    end
    CRATE.ours = false
    CRATE.summonFails = CRATE.summonFails + 1
    CRATE.lastFail = now()
    note("crate: pressed " .. relPath(cp) .. " but no window came up")
    return false
end
do -- crate window helpers, kept in their own scope
-- The crate window: the smallest frame that holds Open, Discard and the crate's own words.
local function crateWindowOf(btn)
    local o = btn.Parent
    while o and o:IsA("GuiObject") do
        local disc, words = false, false
        for _, d in ipairs(o:GetDescendants()) do
            if d ~= btn and d:IsA("GuiButton") and btnWords(d):sub(1, 7) == "discard" then disc = true end
            if d:IsA("TextLabel") then
                local t = d.Text:lower()
                if t:find("crate", 1, true) or t:find("can contain", 1, true) or t:find("cost", 1, true) then words = true end
            end
            if disc and words then return o end
        end
        o = o.Parent
    end
end
function CRATE.findWin()
    if CRATE.win and CRATE.win.Parent then return CRATE.win end
    local gui = plr:FindFirstChildOfClass("PlayerGui")
    if not gui then return nil end
    for _, g in ipairs(gui:GetDescendants()) do
        if g:IsA("GuiButton") and not g:FindFirstAncestor("SABFarmGui") and btnWords(g):sub(1, 4) == "open" then
            local w = crateWindowOf(g)
            if w then CRATE.win = w return w end
        end
    end
end
local function closeBtnOf(win)
    for _, d in ipairs(win:GetDescendants()) do
        if d:IsA("GuiButton") then
            local w, n = btnWords(d), d.Name:lower()
            if w == "x" or w == "close" or n == "x" or n:find("close", 1, true) or n:find("exit", 1, true) then return d end
        end
    end
end
-- The window belongs to the game. Hiding it behind the game's back leaves its menu system
-- thinking it is still open (dark blurred screen that eats your touches, buttons that ignore
-- presses), so the script never changes its visibility. It only presses the game's buttons.
CRATE.onShow = function()
    CRATE.win = nil -- found fresh each time
    CRATE.findWin()
end
-- The crate is gone. If the game left its window up, close it the game's own way: its X.
CRATE.onGone = function(yours)
    task.wait(yours and 4 or 1.2)
    if CRATE.on or CRATE.waiting then return end -- another crate already arrived
    local w = CRATE.findWin()
    if not w or not onScreen(w) then return end
    local x = closeBtnOf(w)
    if x and tapGui(x, function() return not onScreen(w) end) then return end
    note("the crate window is still open - tap its X")
end
end
local function doCrate(open)
    if not summonCrate() then return false end
    local age = now() - (CRATE.openedAt or 0)
    if age < 0.6 then nap(0.6 - age) end -- let its open animation finish; game buttons often ignore early taps
    local title = CRATE.title
    local ob, db = crateButtons()
    local b = open and ob or db
    if not b then
        CRATE.lastFail = now()
        S.crateFails = S.crateFails + 1
        note(("crate: no %s button found in %s"):format(open and "Open" or "Discard", title))
        return false
    end
    local held0 = carriedName()
    local ok, how = tapGui(b, function()
        return (not CRATE.on) or (carriedName() ~= nil and carriedName() ~= held0)
    end)
    if not ok then
        CRATE.lastFail = now()
        S.crateFails = S.crateFails + 1
        note("crate: could not press " .. (open and "Open" or "Discard") .. " (no working tap method)")
        return false
    end
    S.crateFails = 0
    if open then
        S.crates = S.crates + 1
        waitFor(function() return carriedName() ~= nil end, 1.5)
        local got = carriedName()
        note(("OPENED %s -> %s"):format(title, got and prettyOf(key(got)) or "?"))
    else
        note("discarded " .. title .. " (nothing ticked in it)")
    end
    return true
end

-- ---- opening a crate straight on the server, with no window at all
-- The game's Open! button sends CrateAction to the server. The script watches for that the first
-- time a crate opens (whether you tapped Open or the script pressed it), keeps it, and from then on
-- sends the same thing itself - so the game's window never comes up and cannot get stuck. A crate's
-- own name, title or rarity inside that message is swapped for the next crate's.
CRATE.calls = {}
function CRATE.saw(method, ...) -- called from the namecall hook for every CrateAction call
    local n = select("#", ...)
    CRATE.calls[#CRATE.calls + 1] = { t = now(), m = method, n = n, args = { ... }, data = CRATE.data,
        crate = CRATE.data and CRATE.data.name, title = CRATE.title, rar = CRATE.data and CRATE.data.rarity }
    if #CRATE.calls > 12 then table.remove(CRATE.calls, 1) end
end
function CRATE.slot(v, c)
    local t = type(v)
    if (t == "string" or t == "number") and type(c.data) == "table" then
        for fk, fv in pairs(c.data) do
            if fv == v and type(fk) == "string" and (type(fv) == "string" or type(fv) == "number") then
                return { __slot = "f:" .. fk }
            end
        end
    end
    if t == "string" then
        if c.crate and v == c.crate then return { __slot = "crate" } end
        if c.title and v == c.title then return { __slot = "title" } end
        if c.rar and v == c.rar then return { __slot = "rarity" } end
        return v
    end
    if t == "number" or t == "boolean" or t == "nil" then return v end
    if t == "table" then
        local o = {}
        for k, x in pairs(v) do
            if type(x) == "table" then return nil, "nested table" end
            local y, err = CRATE.slot(x, c)
            if err then return nil, err end
            o[k] = y
        end
        return o
    end
    local ok, inst = pcall(function() return v:IsA("Instance") end)
    if ok and inst then
        if v == plr then return { __slot = "player" } end
        if S.plot and v == S.plot then return { __slot = "plot" } end
        local stand = S.plot and S.plot:FindFirstChild("CrateStand")
        if stand and v == stand then return { __slot = "stand" } end
        if stand and v.Parent == stand then return { __slot = "model" } end
    end
    return nil, "a value it cannot rebuild (" .. t .. ")"
end
function CRATE.resolve(v)
    if type(v) ~= "table" then return v end
    local s = v.__slot
    if s and s:sub(1, 2) == "f:" then return CRATE.data and CRATE.data[s:sub(3)] end
    if s == "crate" then return CRATE.data and CRATE.data.name end
    if s == "title" then return (CRATE.data and CRATE.data.title) or CRATE.title end
    if s == "rarity" then return CRATE.data and CRATE.data.rarity end
    if s == "player" then return plr end
    if s == "plot" then return S.plot end
    if s == "stand" or s == "model" then
        local stand = S.plot and S.plot:FindFirstChild("CrateStand")
        if s == "stand" or not stand then return stand end
        for _, m in ipairs(stand:GetChildren()) do if isCrateName(m.Name) then return m end end
        return nil
    end
    local o = {}
    for k, x in pairs(v) do o[k] = CRATE.resolve(x) end
    return o
end
-- after a crate went: if a butter landed in hand, the calls made just before were "open"
function CRATE.classify(goneAt)
    if CRATE.directOff then return end
    local seq = {}
    for _, c in ipairs(CRATE.calls) do
        if c.t <= goneAt + 0.05 and goneAt - c.t <= 6 then seq[#seq + 1] = c end
    end
    if #seq == 0 then return end
    -- a butter landing in hand around then means it was opened (no butter = discarded). Judged from
    -- the game's own pickup signal, which cannot be missed even if the butter is sold a moment later.
    if not waitFor(function() return (CRATE.heldAt or 0) >= goneAt - 1 end, 2.5) then return end
    local out = {}
    for _, c in ipairs(seq) do
        local args = {}
        for i = 1, c.n do
            local v, err = CRATE.slot(c.args[i], c)
            if err then
                note("crate call has " .. err .. " - keeping the button method")
                return
            end
            args[i] = v
        end
        out[#out + 1] = { m = c.m, n = c.n, args = args }
    end
    local was = CRATE.learned
    CRATE.learned = { seq = out, mode = was and was.mode or nil }
    LEARN.dirty = true
    if not was then note(("learned how to open crates directly (%d call%s)"):format(#out, #out == 1 and "" or "s")) end
end
function CRATE.replay()
    local L = CRATE.learned
    local R = RS:FindFirstChild("Remotes")
    local r = R and R:FindFirstChild("CrateAction")
    if not (L and r) then return false end
    local unpack_ = table.unpack or unpack
    CRATE.replaying = true
    for _, c in ipairs(L.seq) do
        local args = {}
        for i = 1, c.n do args[i] = CRATE.resolve(c.args[i]) end
        -- InvokeServer waits for the server's answer; never let that freeze the farm
        task.spawn(function()
            pcall(function()
                if c.m == "InvokeServer" then r:InvokeServer(unpack_(args, 1, c.n))
                else r:FireServer(unpack_(args, 1, c.n)) end
            end)
        end)
        task.wait(0.2)
    end
    CRATE.replaying = false
    return true
end
-- line format for keeping it: one "A" line per call, "M" for the mode
function CRATE.esc(x) return (x:gsub("[%%|;=,\n]", function(ch) return ("%%%02X"):format(ch:byte()) end)) end
function CRATE.enc(v)
    local t = type(v)
    if t == "string" then return "s" .. CRATE.esc(v) end
    if t == "number" then return "n" .. tostring(v) end
    if t == "boolean" then return v and "b1" or "b0" end
    if t == "nil" then return "z" end
    if v.__slot then return "k" .. v.__slot end
    local parts = {}
    for k, x in pairs(v) do parts[#parts + 1] = CRATE.enc(k) .. "=" .. CRATE.enc(x) end
    return "t" .. table.concat(parts, ",")
end
function CRATE.dec(e)
    local c, rest = e:sub(1, 1), e:sub(2)
    local function un(x) return (x:gsub("%%(%x%x)", function(h) return string.char(tonumber(h, 16)) end)) end
    if c == "s" then return un(rest) end
    if c == "n" then return tonumber(rest) end
    if c == "b" then return rest == "1" end
    if c == "k" then return { __slot = rest } end
    if c == "t" then
        local o = {}
        for item in rest:gmatch("[^,]+") do
            local a, b = item:match("^(.-)=(.*)$")
            if a then
                local kk = CRATE.dec(a)
                if kk ~= nil then o[kk] = CRATE.dec(b) end
            end
        end
        return o
    end
    return nil
end
-- open the waiting crate the best way we know: directly, or with its window up, or by its button
function CRATE.goneOrNew(held0)
    return function()
        if not CRATE.waiting then return true end
        local h = carriedName()
        return h ~= nil and h ~= held0
    end
end
-- ---- opening a crate without its window (since the Nov update the server only accepts "open"
-- from someone standing at the crate): step next to the stand, send CrateAction "open" ourselves,
-- read the server's answer { ok, prize | reason }, and step back to where we were. No window, no taps.
function CRATE.near()
    local rem = RS:FindFirstChild("Remotes")
    local r = rem and rem:FindFirstChild("CrateAction")
    local c = char()
    local stand = S.plot and S.plot:FindFirstChild("CrateStand")
    local spot = stand and stand:FindFirstChild("Spot")
    if not (r and c and spot) then
        note(("crate: cannot open %s right now (%s)"):format(tostring(CRATE.title),
            not r and "no CrateAction remote" or not c and "no character (respawning?)" or "no crate stand"))
        return false, "no crate stand or remote"
    end
    local hrp = c.HumanoidRootPart
    local back = hrp.CFrame
    local title, why = CRATE.title, "no answer"
    local held0 = carriedName()
    local holder = stand:FindFirstChild("Holder")
    local function live() -- the crate's model sits in CrateStand.Holder while it waits
        if not holder then return CRATE.waiting or CRATE.on end
        for _, m in ipairs(holder:GetChildren()) do if m:IsA("Model") then return true end end
        return false
    end
    for attempt = 1, 3 do
        if not (CRATE.waiting or CRATE.on) or not live() then
            CRATE.waiting, CRATE.on, CRATE.quietUntil = false, false, now() + 4
            return true, "already gone"
        end
        if (hrp.Position - spot.Position).Magnitude > 8 then standNear(spot, CRATE.prompt) end
        nap(0.12 + 0.15 * attempt) -- let the server see where we now stand
        local box = {}
        CRATE.replaying = true
        task.spawn(function()
            box.ok, box.v = pcall(function() return r:InvokeServer("open") end)
            box.done = true
        end)
        waitFor(function() return box.done end, 6)
        CRATE.replaying = false
        local v = box.v
        if box.done and box.ok and type(v) == "table" and v.ok then
            S.crates, CRATE.fails, CRATE.nearFails = S.crates + 1, 0, 0
            CRATE.waiting, CRATE.on, CRATE.quietUntil = false, false, now() + 4
            note(("OPENED %s -> %s (no window)"):format(title, v.prize and prettyOf(key(tostring(v.prize))) or "?"))
            waitFor(function() local h = carriedName() return h ~= nil and h ~= held0 end, 1.5)
            if (hrp.Position - back.Position).Magnitude > 8 then pcall(function() teleport(c, back.Position, back.Position + back.LookVector) end) end
            return true, "opened"
        end
        why = (box.done and box.ok and type(v) == "table") and tostring(v.reason or "refused, no reason given")
            or (box.done and ("error: " .. tostring(v)) or "no answer in 6s")
        nap(0.3)
        if not live() then -- someone (you, or the game) opened it meanwhile
            CRATE.waiting, CRATE.on, CRATE.quietUntil = false, false, now() + 4
            return true, "already gone"
        end
    end
    CRATE.nearFails = (CRATE.nearFails or 0) + 1
    note(("crate: the server would not open %s next to the stand (%s)"):format(title, why))
    return false, why
end
CRATE.GIVEUP = 600
function CRATE.drop() -- last resort for a crate that would not open in 10 min: the game's own Discard
    local rem = RS:FindFirstChild("Remotes")
    local r = rem and rem:FindFirstChild("CrateAction")
    local stand = S.plot and S.plot:FindFirstChild("CrateStand")
    local spot = stand and stand:FindFirstChild("Spot")
    local c = char()
    if spot and c and (c.HumanoidRootPart.Position - spot.Position).Magnitude > 8 then standNear(spot, CRATE.prompt) nap(0.3) end
    local ok, v = false, nil
    if r then ok, v = pcall(function() return r:InvokeServer("discard") end) end
    note(("DISCARDED %s after %d min of failed opens (%s)"):format(tostring(CRATE.title), math.floor(CRATE.GIVEUP / 60),
        (ok and type(v) == "table" and v.ok) and "done" or ("answer: " .. tostring(type(v) == "table" and (v.reason or v.ok) or v))))
    CRATE.waiting, CRATE.on, CRATE.quietUntil = false, false, now() + 4
    CRATE.summonFails, CRATE.nearFails, CRATE.lastFail, CRATE.at, CRATE.prompt = 0, 0, 0, nil, nil
    if not (ok and type(v) == "table" and v.ok) then doCrate(false) end -- the window's Discard button, if that is what works
end
function CRATE.smart()
    local title = CRATE.title
    if (CRATE.nearFails or 0) < 3 then
        local ok = CRATE.near()
        if ok then return true end
        if CRATE.nearFails >= 3 then note("opening next to the stand failed 3 times - trying the older ways") end
    end
    local L = CRATE.learned
    if L then
        local held0 = carriedName()
        if CRATE.on then -- its window is already up: send the call rather than tap the button
            CRATE.replay()
            if waitFor(CRATE.goneOrNew(held0), 3.5) then
                S.crates = S.crates + 1
                note("OPENED " .. title .. " (direct)")
                return true
            end
        else
            if L.mode ~= "window" then
                CRATE.replay()
                if waitFor(CRATE.goneOrNew(held0), 3.5) then
                    S.crates, CRATE.fails = S.crates + 1, 0
                    if L.mode ~= "direct" then
                        L.mode, LEARN.dirty = "direct", true
                        note("crates now open directly - the window never comes up")
                    end
                    note("OPENED " .. title .. " (direct, no window)")
                    return true
                end
            end
            -- the server wants the window up first: bring it up, then send the call
            if summonCrate() then
                CRATE.replay()
                if waitFor(CRATE.goneOrNew(held0), 3.5) then
                    S.crates, CRATE.fails = S.crates + 1, 0
                    if L.mode ~= "window" then
                        L.mode, LEARN.dirty = "window", true
                        note("crates need their window up first - it shows briefly")
                    end
                    note("OPENED " .. title .. " (direct, window up)")
                    return true
                end
            end
        end
        CRATE.fails = (CRATE.fails or 0) + 1
        CRATE.lastBad, CRATE.learned, LEARN.dirty = L, nil, true
        if CRATE.fails >= 3 then
            CRATE.directOff = true
            note("direct crate opening failed 3 times - using the button for now")
        else
            note("the learned crate call did not work - back to pressing Open")
        end
    end
    return doCrate(true) -- by the button; this is also where the call gets learned
end

-- ---- the game's Auto Roll pass
-- On every join the game resets it: AutoRollOn false, no choices. The script watches what the
-- game's own Auto Roll menu sends (AutoRollAction) and what each message changes, so it learns
-- how to put your choices back and how to switch it on and off, then does that after a rejoin.
function AR.snap()
    return { rules = plr:GetAttribute("AutoRollRules"), stop = plr:GetAttribute("AutoRollStop"),
        on = plr:GetAttribute("AutoRollOn"), main = plr:GetAttribute("AutoRoll") }
end
-- AR.cache mirrors those four flags, updated by the game's own change events. The namecall hook
-- must read THIS, never call GetAttribute: any method call made inside the hook replaces the call
-- in progress, so the game's own AutoRollAction would never reach the server (that was v23's bug).
AR.cache = {}
function AR.watchCache()
    AR.cache = AR.snap()
    for key, attr in pairs({ rules = "AutoRollRules", stop = "AutoRollStop", on = "AutoRollOn", main = "AutoRoll" }) do
        track(plr:GetAttributeChangedSignal(attr):Connect(function() AR.cache[key] = plr:GetAttribute(attr) end))
    end
end
function AR.isOn() return plr:GetAttribute("AutoRollOn") == true end
function AR.saw(m, ...) -- runs INSIDE the namecall hook: no method calls allowed here
    local c = AR.cache
    local rec = { m = m, n = select("#", ...), args = { ... },
        before = { rules = c.rules, stop = c.stop, on = c.on, main = c.main } }
    task.delay(1.5, function()
        if S.alive then pcall(AR.learnOne, rec) end
    end)
end
function AR.learnOne(rec)
    local a, b = AR.snap(), rec.before
    local ruleCh = (a.rules ~= b.rules) or (a.stop ~= b.stop)
    local powCh = (a.on ~= b.on) or (a.main ~= b.main)
    if not ruleCh and not powCh then return end -- no visible effect: nothing to learn
    local args = {}
    for i = 1, rec.n do
        local v = rec.args[i]
        local t = type(v)
        if t == "string" and v ~= "" and v == a.rules then v = { __slot = "rules" }
        elseif t == "string" and v ~= "" and ruleCh and v == a.stop and a.stop ~= b.stop then v = { __slot = "stop" }
        elseif t == "table" then
            local o = {}
            for k, x in pairs(v) do
                if type(x) == "table" or (type(x) == "userdata") then
                    AR.msg = "Auto Roll sends something I cannot repeat" return
                end
                o[k] = (type(x) == "string" and x ~= "" and x == a.rules) and { __slot = "rules" } or x
            end
            v = o
        elseif t ~= "string" and t ~= "number" and t ~= "boolean" and t ~= "nil" then
            if v == plr then v = { __slot = "player" } else AR.msg = "Auto Roll sends something I cannot repeat" return end
        end
        args[i] = v
    end
    local call = { m = rec.m, n = rec.n, args = args }
    if ruleCh then
        local whole = false
        for i = 1, call.n do
            local x = call.args[i]
            if type(x) == "table" and x.__slot == "rules" then whole = true end
            if type(x) == "table" and not x.__slot then
                for _, y in pairs(x) do if type(y) == "table" and y.__slot == "rules" then whole = true end end
            end
        end
        if whole then AR.rec.rules = { call } -- one message sets every choice at once
        else
            table.insert(AR.rec.rules, call) -- choice by choice: keep them in order
            if #AR.rec.rules > 60 then table.remove(AR.rec.rules, 1) end
        end
    end
    if powCh then
        if a.on == true then AR.rec.on = call else AR.rec.off = call end
        CFG.AutoRoll = (a.on == true) -- the switch follows what you did in the game
    end
    if a.rules and a.rules ~= "" then CFG.ARrules, CFG.ARstop = a.rules, a.stop or "" end
    LEARN.dirty = true
    AR.msg = ""
    note(("learned an Auto Roll %s message"):format(ruleCh and "choices" or (a.on and "on" or "off")))
end
function AR.resolve(v)
    if type(v) ~= "table" then return v end
    if v.__slot == "rules" then return CFG.ARrules ~= "" and CFG.ARrules or plr:GetAttribute("AutoRollRules") end
    if v.__slot == "stop" then return CFG.ARstop ~= "" and CFG.ARstop or plr:GetAttribute("AutoRollStop") end
    if v.__slot == "player" then return plr end
    local o = {}
    for k, x in pairs(v) do o[k] = AR.resolve(x) end
    return o
end
function AR.replay(r, list)
    local unpack_ = table.unpack or unpack
    for _, c in ipairs(list) do
        local args = {}
        for i = 1, c.n do args[i] = AR.resolve(c.args[i]) end
        AR.replaying = true
        pcall(function()
            if c.m == "InvokeServer" then
                task.spawn(function() pcall(function() r:InvokeServer(unpack_(args, 1, c.n)) end) end)
            else r:FireServer(unpack_(args, 1, c.n)) end
        end)
        AR.replaying = false
        task.wait(0.25)
    end
end
-- Put the game's Auto Roll the way your settings say. forceOff: also switch it OFF if you asked.
function AR.apply(why, forceOff)
    if AR.busy or not S.alive then return end
    AR.busy = true
    pcall(function()
        local R = RS:FindFirstChild("Remotes")
        local r = R and R:FindFirstChild("AutoRollAction")
        if not r then AR.msg = "this game has no AutoRollAction" return end
        local want = CFG.AutoRoll
        if want and CFG.ARrules ~= "" and plr:GetAttribute("AutoRollRules") ~= CFG.ARrules then
            if #AR.rec.rules == 0 then
                AR.msg = "pick your Auto Roll choices once in the game's menu so I can learn them"
                note(AR.msg)
            else
                AR.replay(r, AR.rec.rules)
                if waitFor(function() return plr:GetAttribute("AutoRollRules") == CFG.ARrules end, 4) then
                    note("Auto Roll choices put back")
                else
                    AR.msg = "Auto Roll choices did not come out the same - set them in the game, then SAVE"
                    note(AR.msg)
                end
            end
        end
        if want == AR.isOn() or (not want and not forceOff) then return end
        local call = want and AR.rec.on or AR.rec.off
        if not call then -- a plain "toggle" message (no true/false in it) works both ways; it is checked below
            local other = want and AR.rec.off or AR.rec.on
            local plain = other ~= nil
            for j = 1, other and other.n or 0 do
                if type(other.args[j]) == "boolean" then plain = false end
            end
            if plain then call = other end
        end
        if not call then
            AR.msg = ("switch Auto Roll %s once in the game's menu so I can learn it"):format(want and "on" or "off")
            note(AR.msg)
            return
        end
        AR.replay(r, { call })
        if waitFor(function() return AR.isOn() == want end, 4) then
            AR.msg = ""
            note(("Auto Roll switched %s%s"):format(want and "ON" or "OFF", why and (" (" .. why .. ")") or ""))
        else
            AR.msg = "Auto Roll did not switch - do it once in the game so I can relearn it"
            note(AR.msg)
        end
    end)
    AR.busy = false
end

-- Selling an unwanted butter. A capture of the real game shows the client sends
-- SellSquishy:FireServer() with no arguments at all, so that is the first thing tried.
-- ---- pets: adopt ticked pets from Biscuit's pen and keep wishes running for them.
-- Both go straight to the server (PetRequest), from anywhere on the map. The pen lives in
-- ReplicatedStorage.PetMeadowSpawns: one child per pet in the pen (attributes Pet, Variant,
-- ExpiresAt, and A_<userId> once that player adopted it - every player may adopt each pen pet once).
-- Its "Wishes" attribute is JSON { PetName = serverTimeItEnds }: one wish per pet per server, 20 min.
PX.HS = game:GetService("HttpService")
PX.uid = (function() local ok, id = pcall(function() return plr.UserId end) return ok and id or 0 end)()
PX.buyMsg, PX.wishMsg, PX.wishN = "", "", 0
function PX.info()
    if PX.I then return PX.I end
    local ok, I = pcall(function() return require(RS:WaitForChild("Modules", 5):WaitForChild("PetInfo", 5)) end)
    if ok and type(I) == "table" and type(I.Pets) == "table" then PX.I = I end
    return PX.I
end
function PX.order() -- every pet, worst first: by rarity, then price
    if PX.list then return PX.list end
    local I = PX.info()
    if not I then return {} end
    local t = {}
    if type(I.Order) == "table" and #I.Order > 0 then
        for _, n in ipairs(I.Order) do if I.Pets[n] then t[#t + 1] = n end end
    else
        for n in pairs(I.Pets) do t[#t + 1] = n end
        table.sort(t, function(a, b) return (I.Pets[a].price or 0) < (I.Pets[b].price or 0) end)
    end
    PX.list = t
    return t
end
function PX.nice(name, var)
    local I = PX.info()
    local p = I and I.Pets[name]
    return ((var and var ~= "") and (var .. " ") or "") .. (p and p.displayName or tostring(name))
end
function PX.data() -- read-only: decoded again only when the game changes it (the team loop asks 4x a second)
    local raw = plr:GetAttribute("PetsData")
    if type(raw) ~= "string" then return nil end
    if raw == PX.rawD then return PX.lastD end
    local ok, d = pcall(function() return PX.HS:JSONDecode(raw) end)
    d = (ok and type(d) == "table") and d or nil
    PX.rawD, PX.lastD = raw, d
    return d
end
function PX.pen() return RS:FindFirstChild("PetMeadowSpawns") end
function PX.srv() return WS:GetServerTimeNow() end
function PX.money()
    local mv = plr:FindFirstChild("MoneyValue")
    if mv and type(mv.Value) == "number" then return mv.Value end
    return cash() or 0
end
function PX.wishes() -- running wishes in this server: name -> seconds left
    local pen = PX.pen()
    local raw = pen and pen:GetAttribute("Wishes")
    local out, t = {}, PX.srv()
    if type(raw) ~= "string" then return out end
    local ok, w = pcall(function() return PX.HS:JSONDecode(raw) end)
    if ok and type(w) == "table" then
        for k, v in pairs(w) do if type(v) == "number" and v > t then out[k] = v - t end end
    end
    return out
end
function PX.call(...) -- PetRequest:InvokeServer, never waiting more than 6 s for the answer
    local rem = RS:FindFirstChild("Remotes")
    local r = rem and rem:FindFirstChild("PetRequest")
    if not r then return nil end
    local a = table.pack(...)
    local box = {}
    task.spawn(function()
        box.ok, box.v = pcall(function() return r:InvokeServer(table.unpack(a, 1, a.n)) end)
        box.done = true
    end)
    local t0 = now()
    while not box.done and now() - t0 < 6 do task.wait(0.05) end
    if box.done and box.ok then return box.v end
    return nil
end
function PX.want(name) return CFG.Pets[name] end
-- After an adopt the game shows its card for ~2.6 s, then opens "Name your pet" with the keyboard up and
-- leaves it there. For pets adopted here it is shut the way the game's own Later button does it
-- (Naming.close), so it never sits on the screen; name them any time from the pet menu.
function PX.closeNaming(g)
    local ok = pcall(function()
        local ps = plr:FindFirstChild("PlayerScripts")
        local m = ps and ps:FindFirstChild("Naming", true)
        require(m).close()
    end)
    nap(0.5) -- its close tween is 0.15 s
    if g.Visible then
        pcall(function() local b = g:FindFirstChild("NameBox", true) if b then b:ReleaseFocus() end end)
        g.Visible = false
        ok = false
    end
    return ok
end
function PX.skipNaming()
    -- a burst of adopts opens one window (for the last pet); one close per burst, within 10 s of it
    PX.namingUntil = now() + 10
    if PX.namingOn then return end
    PX.namingOn = true
    task.spawn(function()
        while S.alive and now() < PX.namingUntil do
            local pg = plr:FindFirstChildOfClass("PlayerGui")
            local mg = pg and pg:FindFirstChild("MainGui")
            local g = mg and mg:FindFirstChild("PetNameGui")
            if g and g.Visible then
                nap(0.4) -- let it finish opening first
                if g.Visible then
                    PX.namingShut = (PX.namingShut or 0) + 1
                    pcall(PX.closeNaming, g)
                    break
                end
            end
            nap(0.25)
        end
        PX.namingOn = false
    end)
end
function PX.buyTick()
    if not CFG.PetBuy then PX.buyMsg = "auto adopt is off" return end
    local I, pen, d = PX.info(), PX.pen(), PX.data()
    if not (I and pen and d) then PX.buyMsg = "pet data not loaded yet" return end
    PX.tryAt = PX.tryAt or {}
    local owned, maxOwned = #(d.pets or {}), tonumber(d.maxOwned) or 60
    local t, seen, msg = PX.srv(), {}, nil
    for _, s in ipairs(pen:GetChildren()) do
        seen[s.Name] = true
        local name, var = s:GetAttribute("Pet"), s:GetAttribute("Variant") or ""
        local w = name and PX.want(name)
        if w and w.b and I.Pets[name] and (not w.g or var == "Big") and FU.wantMore(name, var, d) and not s:GetAttribute("A_" .. PX.uid)
            and (tonumber(s:GetAttribute("ExpiresAt")) or 0) > t + 1 and now() >= (PX.tryAt[s.Name] or 0) then
            local nice, price = PX.nice(name, var), I.Pets[name].price or 0
            if owned >= maxOwned then
                msg = ("%s is in the pen, but you have %d/%d pets"):format(nice, owned, maxOwned)
                PX.tryAt[s.Name] = now() + 15
            elseif PX.money() < price then
                msg = ("%s is in the pen - need $%s"):format(nice, fmt(price))
                PX.tryAt[s.Name] = now() + 5
            else
                PX.tryAt[s.Name] = now() + 8
                local r = PX.call("adopt", s.Name)
                if type(r) == "table" and r.ok then
                    owned = owned + 1
                    PX.buys = (PX.buys or 0) + 1
                    PX.recent = PX.recent or {}
                    local got = type(r.pet) == "table" and r.pet or {}
                    table.insert(PX.recent, { id = tostring(got.id or ("?" .. now())), name = name, variant = var, at = now() })
                    if #PX.recent > 30 then table.remove(PX.recent, 1) end
                    note("ADOPTED " .. nice)
                    PX.skipNaming()
                    msg = "adopted " .. nice
                else
                    local why = type(r) == "table" and tostring(r.reason or "no reason given") or "no answer"
                    note(("adopt %s failed: %s"):format(nice, why))
                    msg = "adopt failed: " .. why
                    if type(r) == "table" and r.bagFull then PX.tryAt[s.Name] = now() + 60 end
                end
            end
        end
    end
    for k in pairs(PX.tryAt) do if not seen[k] then PX.tryAt[k] = nil end end
    PX.buyMsg = msg or ("watching the pen (%d/%d pets)"):format(owned, maxOwned)
end
function PX.stacks() -- wishes stacked on each pet in this server (the pen's WishStacks), 1 when not stacked
    local pen = PX.pen()
    local raw = pen and pen:GetAttribute("WishStacks")
    local ok, t = pcall(function() return PX.HS:JSONDecode(raw) end)
    return (ok and type(t) == "table") and t or {}
end
-- Wishing again on a running wish stacks it (measured Nov 22: x2 on Eagle, timer back to 20 min): each
-- stack adds x9 to that pet's share of the pen (x10 for one wish, x46 at the 5 stacks the game allows),
-- for 3x the price of the last. Even 5 stacks of a Star Whale are 0.003% of your cash, so the farm keeps
-- every wished pet at full stacks while the plan wants more of it.
function PX.stackTick(w, dd)
    local I = PX.info()
    local max = (type(I.Wish) == "table" and tonumber(I.Wish.maxStacks)) or 1
    if max <= 1 then return end
    local st = PX.stacks()
    PX.stackTry = PX.stackTry or {}
    for _, name in ipairs(PX.order()) do
        local want = PX.want(name)
        local n = tonumber(st[name]) or 1
        if want and want.w and w[name] and n < max and FU.wantMore(name, "", dd) and now() >= (PX.stackTry[name] or 0) then
            local ok, price = pcall(I.wishPrice, name, n + 1)
            price = ok and tonumber(price) or ((I.Pets[name].price or 0) * 2 * 3 ^ n)
            PX.stackTry[name] = now() + 5
            if price <= PX.money() * 0.01 then
                local r = PX.call("wish", name)
                if type(r) == "table" and r.ok then
                    PX.wishN = PX.wishN + 1
                    note(("WISH x%d on %s ($%s)"):format(n + 1, PX.nice(name), fmt(price)))
                else
                    PX.stackTry[name] = now() + 60
                end
                return -- one at a time
            end
        end
    end
end
function PX.wishTick()
    if not CFG.PetWish then PX.wishMsg = "auto wish is off" return end
    local I = PX.info()
    if not (I and PX.pen()) then PX.wishMsg = "pet data not loaded yet" return end
    PX.wishTry, PX.wishWhy = PX.wishTry or {}, PX.wishWhy or {}
    local w, mine, msg = PX.wishes(), 0, nil
    local share = (type(I.Wish) == "table" and I.Wish.cashShare) or 2
    local dd = PX.data()
    for _, name in ipairs(PX.order()) do
        local want = PX.want(name)
        if want and want.w and FU.wantMore(name, "", dd) then -- a Big goal that is covered needs no more wishes
            mine = mine + 1
            if not w[name] and now() >= (PX.wishTry[name] or 0) then
                local credits = tonumber(plr:GetAttribute("PetWishCredits")) or 0
                local price = math.floor((I.Pets[name].price or 0) * share)
                if credits <= 0 and PX.money() < price then
                    PX.wishTry[name] = now() + 10
                    msg = ("need $%s to wish for %s"):format(fmt(price), PX.nice(name))
                    PX.wishWhy[name] = msg
                else
                    PX.wishTry[name] = now() + 3
                    local how = credits > 0 and "wishCredit" or "wish"
                    local r = PX.call(how, name)
                    if type(r) == "table" and r.ok then
                        PX.wishN, PX.wishWhy[name] = PX.wishN + 1, nil
                        note(("WISHED for %s (%s)"):format(PX.nice(name), credits > 0 and "free wish" or ("$" .. fmt(price))))
                    else
                        local why = type(r) == "table" and tostring(r.reason or "no reason given") or "no answer"
                        -- someone else's wish beat us to it: it shows up in Wishes, so just look again soon
                        if why:lower():find("already", 1, true) then PX.wishTry[name] = now() + 2
                        else note(("wish %s failed: %s"):format(PX.nice(name), why)) msg = "wish failed: " .. why end
                    end
                end
            end
        end
    end
    pcall(PX.stackTick, w, dd)
    if not msg then
        for _, name in ipairs(PX.order()) do
            local want = PX.want(name)
            if want and want.w and not w[name] and PX.wishWhy[name] then msg = PX.wishWhy[name] break end
        end
    end
    if not msg then
        local run = {}
        for _, name in ipairs(PX.order()) do
            local want = PX.want(name)
            local n = tonumber(PX.stacks()[name]) or 1
            if want and want.w and w[name] then run[#run + 1] = ("%s%s %dm"):format(PX.nice(name), n > 1 and (" x" .. n) or "", math.ceil(w[name] / 60)) end
        end
        local soon
        for _, name in ipairs(PX.order()) do
            local want = PX.want(name)
            if want and want.w and w[name] and (not soon or w[name] < soon) then soon = w[name] end
        end
        msg = mine == 0 and "no pet has WISH ticked" or (#run == 0 and "running: none yet")
            or (#run <= 3 and ("running: " .. table.concat(run, ", ")))
            or ("%d running, the next one ends in %dm"):format(#run, math.ceil((soon or 0) / 60))
    end
    PX.wishMsg = msg
end

-- ---- pet teams: the saved loadouts from the game's Teams page, switched with PetRequest("teamEquip", n)
-- Every running wax goes at the speed of the pets worn right now; head starts are decided when a butter
-- is placed and the glaze is rolled the moment a wax finishes. So: WAX team (head starts) while placing,
-- GLAZE team from GlazeLead s before a wax finishes until it has, FULL (money + wax speed) while every
-- station is busy, NORMAL the rest of the time. A help never leaves a wax under 60 s, so 45 s is safe.
TM.switches, TM.glazed, TM.finished = 0, 0, 0
TM.done, TM.doneN, TM.later = {}, 0, {}
function TM.teams()
    local d = PX.data()
    return (d and d.teams) or {}, d
end
function TM.current(d, prefer) -- prefer: the team asked about - two saved teams can hold the same pets (Dec 24:
    -- "farm" and "full" were the same on an alt, only the first was ever found, and it was put on again every second)
    d = d or PX.data()
    if not d then return "" end
    local first
    local eq = {}
    for _, id in ipairs(d.equipped or {}) do eq[tostring(id)] = true end
    for _, t in ipairs(d.teams or {}) do
        local pets = t.pets or {}
        local same = #pets == #(d.equipped or {})
        if same then for _, id in ipairs(pets) do if not eq[tostring(id)] then same = false break end end end
        if same then
            if prefer == nil or t.name == prefer then return t.name end
            first = first or t.name
        end
    end
    return first or ""
end
function TM.equip(name)
    local list, d = TM.teams()
    local idx
    for i, t in ipairs(list) do if t.name == name then idx = i break end end
    if not idx then TM.msg = "no saved team called " .. tostring(name) return false end
    if TM.current(d, name) == name then return true end
    for _ = 1, 4 do
        local r = PX.call("teamEquip", idx)
        if type(r) == "table" and r.ok then
            TM.switches = TM.switches + 1
            return true
        end
        task.wait(0.4) -- the server allows about one switch a second
    end
    return false
end
-- A running wax speeds up and slows down with the pets you wear RIGHT NOW (measured Nov 17: switching
-- to the wax team cut every station's time by x1.71 at once). PourEnd is only the guess made when the
-- butter was placed and goes stale after any team change, so the time left is read from the station's
-- own countdown, which the server writes ("103:44"; "0-1:59" once done).
function TM.left(st)
    local ph = st:FindFirstChild("SquishyPlaceHolder")
    local tg = ph and ph:FindFirstChild("TimerGui")
    local tl = tg and tg:FindFirstChildWhichIsA("TextLabel", true)
    local s = tl and tl.Text
    if type(s) ~= "string" or s:find("-", 1, true) then return nil end
    local a, b, c = s:match("^%s*(%d+):(%d+):?(%d*)%s*$")
    if not a then return nil end
    local v = c ~= "" and (tonumber(a) * 3600 + tonumber(b) * 60 + tonumber(c)) or (tonumber(a) * 60 + tonumber(b))
    return v > 0 and v or nil -- 0 or a leftover "done" text: not a time to act on
end
function TM.waxes() -- your running waxes, soonest first
    local out = {}
    local ws = S.plot and S.plot:FindFirstChild("WaxStations")
    if not ws then return out end
    local t = PX.srv()
    for _, st in ipairs(ws:GetChildren()) do
        local e = tonumber(st:GetAttribute("PourEnd"))
        local own = st:GetAttribute("PourOwner")
        if st:GetAttribute("HasSquishy") and st:GetAttribute("PourId") and (own == nil or own == PX.uid) then
            local l = TM.left(st)
            local ends = l and (t + l) or ((e and e > t) and e or nil) -- no countdown yet (just placed): the placing guess
            if ends then
                local ph, nm = st:FindFirstChild("SquishyPlaceHolder"), "?"
                if ph then for _, c in ipairs(ph:GetChildren()) do if c:IsA("Model") then nm = c.Name break end end end
                local helpers = tostring(st:GetAttribute("Helpers") or "")
                local nh = 0
                for _ in helpers:gmatch("%d+") do nh = nh + 1 end
                out[#out + 1] = { st = st, ends = ends, sure = l ~= nil, id = st:GetAttribute("PourId"), name = nm, helps = nh,
                    long = st:GetAttribute("PourLong") == true }
            end
        end
    end
    table.sort(out, function(a, b) return a.ends < b.ends end)
    return out
end
function TM.glazeCount()
    local rem = RS:FindFirstChild("Remotes")
    local r = rem and rem:FindFirstChild("EditStack")
    if not r then return nil end
    local ok, v = pcall(function() return r:InvokeServer("State", nil) end)
    if not (ok and type(v) == "table" and type(v.state) == "table") then return nil end
    local n, g = 0, {}
    for _, e in ipairs(v.state.entries or {}) do
        if e.glaze and e.glaze ~= "" then n = n + 1 g[e.glaze] = (g[e.glaze] or 0) + 1 end
    end
    return n, g, #(v.state.entries or {}), v.state.capacity
end
function TM.finishedOne(w, before)
    TM.finished = TM.finished + 1
    task.wait(6) -- (the butter lands ~3.7 s after; read after 2 s, a glazed one was logged as "no glaze" - Dec 25)
    local n, g, cnt, cap = TM.glazeCount()
    -- (two finishes close together: the first one's glaze is not counted again for the second)
    if before and TM.gSeen and TM.gSeen > before then before = TM.gSeen end
    if n then TM.gSeen = n end
    if n and before and n > before then
        TM.glazed = TM.glazed + 1
        local kinds = {}
        for k, v in pairs(g) do kinds[#kinds + 1] = k .. " " .. v end
        note(("GLAZED! %s on station %s finished glazed (%s glazed now: %s)"):format(prettyOf(key(w.name)), w.st.Name, n, table.concat(kinds, ", ")))
    else
        note(("wax done on station %s: %s, no glaze%s"):format(w.st.Name, prettyOf(key(w.name)),
            cnt and (" (stack " .. cnt .. "/" .. tostring(cap) .. ")") or ""))
    end
end
-- The glaze is rolled ~3 s AFTER the station clears, when the butter lands on the stack (Dec 25, 151 short waxes on
-- Trashgame6o9o: glaze team on 3 s after the finish 28 of 78 glazed, off then 2 of 73; on while placing but off at the
-- landing 0 of 31; on at the finish but off at the landing 1 of 20). A help never takes a wax under 60 s
-- (ClanConfig.help.leftSeconds). The team put on only once the station had cleared still made it (7 of 19), so 4 s of
-- lead is plenty (a look every 0.25 s, the switch ~0.3 s), and the farm team (money, luck, find) stays on longer.
-- getgenv().SAB_GLAZELEAD = n for another cap (20 = as before), false = the setting as it is (45).
-- getgenv().SAB_GLAZEPLACE = true: the glaze team while placing instead of the wax team (does nothing: above).
function TM.tail() return tonumber(genv.SAB_GLAZETAIL) or 7 end
function TM.placeTeam()
    if genv.SAB_GLAZEPLACE == true and CFG.TeamGlaze ~= "" then return CFG.TeamGlaze end
    return CFG.TeamWax
end
function TM.lead()
    local cap = genv.SAB_GLAZELEAD
    if cap == false then return CFG.GlazeLead end
    return math.min(CFG.GlazeLead, tonumber(cap) or 4)
end
function TM.tick()
    TM.list = TM.waxes()
    if TM.editing and now() - (TM.editingSince or now()) > 120 then TM.editing = false end -- never stuck paused
    if TM.editing then TM.msg = "rebuilding teams..." return end
    if not CFG.Teams then TM.want, TM.msg = "", "auto teams is off" return end
    local t = PX.srv()
    -- the wax we are covering with the glaze team: hold it until its station has been cleared
    local g = TM.glazeFor
    if g then
        local st = g.st
        local still = st.Parent and st:GetAttribute("HasSquishy") and st:GetAttribute("PourId") == g.id
        local l = still and TM.left(st)
        if l then g.ends = t + l end -- the glaze team's own speed, helps included
        if not still then
            -- (Dec 25, measured with 59 short waxes: the glaze is rolled when the butter LANDS ON THE STACK, ~3.7 s
            -- after the station clears - glaze team on right then 14 of 30 glazed, off 1 of 29. It came off after
            -- 1.5 s, so nearly every roll was missed since Update 11.) Old: getgenv().SAB_GLAZETAIL = 1.5
            TM.glazeFor, TM.afterUntil = nil, now() + TM.tail()
            if not TM.done[g.id or "?"] then -- each wax is counted once
                TM.done[g.id or "?"], TM.doneN = true, TM.doneN + 1
                if TM.doneN > 400 then TM.done, TM.doneN = { [g.id or "?"] = true }, 1 end
                local before = g.before
                task.spawn(function() pcall(TM.finishedOne, g, before) end)
            end
        elseif g.ends - t > TM.lead() * 3 + 60 or t > g.ends + 90 then
            -- it is not finishing after all (or its countdown stopped): let it go, look again in 2 min
            TM.glazeFor, TM.afterUntil = nil, now() + 1.5
            TM.later[g.id or "?"] = now() + 120
            note(("station %s is not finishing yet (%s left) - glaze team off again"):format(st.Name, TM.clock(g.ends - t)))
        end
    end
    -- a wax nobody was covering has finished (no countdown to read, two at once): its butter is still on the way.
    -- Off: getgenv().SAB_GLAZEANY = false.
    if CFG.TeamGlaze ~= "" and genv.SAB_GLAZEANY ~= false then
        local run = {}
        for _, w in ipairs(TM.list) do run[w.id or "?"] = w.st end
        for id, st in pairs(TM.running or {}) do
            if not run[id] and st.Parent and st:GetAttribute("PourId") == id then
                run[id] = st -- still running, only its countdown cannot be read just now
            elseif not run[id] and st.Parent then
                TM.afterUntil = math.max(TM.afterUntil or 0, now() + TM.tail())
            end
        end
        TM.running = run
    end
    if CFG.TeamGlaze ~= "" and not TM.glazeFor then
        local r = TM.speedRatio(CFG.TeamGlaze)
        for _, w in ipairs(TM.list) do
            -- the lead is in glaze-team time: a wax with 30 s left on fast pets has ~50 s once they come off
            if w.sure and (w.ends - t) * r[w.long and 2 or 1] <= TM.lead() and now() >= (TM.later[w.id or "?"] or 0)
                and not TM.done[w.id or "?"] then
                TM.glazeFor = w
                task.spawn(function() w.before = TM.glazeCount() end)
                break
            end
        end
    end
    -- 1 glaze at a finish, 2 wax while placing (or holding a ticked butter with a station free),
    -- 3 FULL while every station is busy (money + the wax speed every running wax goes at), 4 NORMAL
    local want, why = "", ""
    local snap = CFG.SnapGlaze ~= false and IX.snapAt and (IX.snapAt - t) -- the admin's snap finishes every wax at once: glaze rolls then
    if snap and snap < -8 then IX.snapAt, snap = nil, nil end
    if CFG.TeamGlaze ~= "" and snap and snap <= 20 then
        want, why = CFG.TeamGlaze, (" - the admin snap finishes every wax in %ds"):format(math.max(0, math.floor(snap)))
    elseif CFG.TeamGlaze ~= "" and (TM.glazeFor or now() < (TM.afterUntil or 0)) then
        want, why = CFG.TeamGlaze, TM.glazeFor and (" - station " .. TM.glazeFor.st.Name .. " finishes soon") or ""
    elseif TM.placeTeam() ~= "" and (TM.placing or TM.aboutToPlace()) then
        want, why = TM.placeTeam(), " - placing a butter"
    elseif CFG.TeamFull ~= "" and TM.allBusy() then
        want, why = CFG.TeamFull, " - every station is busy"
    else
        want = CFG.TeamNormal
    end
    TM.want = want
    local cur = TM.current(nil, want ~= "" and want or nil)
    TM.cur = cur
    if want ~= "" and cur ~= want and now() >= (TM.nextTry or 0) then
        TM.nextTry = now() + 1.1
        if TM.equip(want) then
            note("team: " .. want .. why)
        else
            TM.nextTry = now() + 3
        end
    end
    local nx = TM.list[1]
    TM.msg = ("on: %s%s | next wax done %s"):format(cur ~= "" and cur or "(not a saved team)",
        (want ~= "" and want ~= cur) and (" -> " .. want) or "",
        nx and ("in " .. TM.clock(nx.ends - t) .. " (st " .. nx.st.Name .. ")") or "- none running")
end
function TM.clock(s)
    s = math.max(0, math.floor(s))
    if s >= 3600 then return ("%d:%02d:%02d"):format(math.floor(s / 3600), math.floor((s % 3600) / 60), s % 60) end
    return ("%d:%02d"):format(math.floor(s / 60), s % 60)
end
function TM.allBusy()
    local free, total = freeCount()
    return total > 0 and free == 0
end
function TM.aboutToPlace() -- a ticked butter in hand and somewhere to put it: put the wax team on already
    if not S.running then return false end
    local held = carriedName()
    -- (Dec 24) a butter about to be bought (it is on the pad, Buy is on, rolling has stopped for it): the wax team
    -- goes on during the buy, not after it - measured ~0.7 s of each ~6 s a best butter stops the rolling.
    -- Off: getgenv().SAB_EARLYWAX = false.
    if not held and S.matchSince and genv.SAB_EARLYWAX ~= false then
        local pi = padInfo()
        held = pi and pi.name or nil
    end
    if not (held and isTarget(held)) then return false end
    -- held to be given away (NoWax) or held for the main (a Limited off it): nothing is placed here
    if (CFG.NoWax and not IX.isLimited(held) and not (type(CFG.WaxOk) == "table" and CFG.WaxOk[key(held)])) or (IX.isLimited(held) and not IX.limitedHere()) then return false end
    local free = freeCount()
    return free > 0
end
function TM.mult(ws, lw, so) return { (1 + ws) * (1 + so), (1 + ws + lw) * (1 + so) } end -- short wax, long wax
function TM.speedNow()
    local function a(k) return tonumber(plr:GetAttribute(k)) or 0 end
    return TM.mult(a("PetWaxSpeed"), a("PetLongWax"), a("PetSocialWax"))
end
function TM.speedOf(name) -- the wax speed a saved team gives, from its pets
    local list, d = TM.teams()
    if not d then return nil end
    for _, tm in ipairs(list) do
        if tm.name == name then
            local pets = {}
            for _, id in ipairs(tm.pets or {}) do
                for _, p in ipairs(d.pets or {}) do if tostring(p.id) == tostring(id) then pets[#pets + 1] = p break end end
            end
            local c = FU.caps()
            local s, soc = FU.stats(pets)
            return TM.mult(math.min(s.waxSpeed or 0, c.waxSpeed or 0.25), math.min(s.longWax or 0, c.longWax or 0.3), soc.socialWax or 0)
        end
    end
    return nil
end
function TM.speedRatio(name) -- time left now x this = time left once that team is on
    local a, b = TM.speedNow(), TM.speedOf(name)
    if not b then return { 1, 1 } end
    return { a[1] / b[1], a[2] / b[2] }
end
function TM.glazeSoon() -- placing waits while the glaze team is covering a finish
    return CFG.Teams and CFG.TeamGlaze ~= "" and (TM.glazeFor ~= nil or now() < (TM.afterUntil or 0))
end
-- ---- fusing, Huges and team building
-- The game's rules (Modules.PetInfo, read Nov 22):
--   fuseNeed: copies per fuse - 3 with the Fuse Pass (or Fuse Pass 4), 5 with Fuse Pass 5, else 7. The
--     same number of Bigs fuses into a Huge (recipe "Ladder"), all by PetRequest("fuse", { ids = {...} }).
--   Big = x1.5 boost (counted boosts at least +1), Huge = x1.75 (at least +2, and one more than a Big).
--   Wearing a Huge raises the limit of its boost kind (HugeCaps): income 50% -> 60%, luck +3 -> +4 (lucky
--     pulls count as luck), Eagle find x3 -> x3.5, roll speed 40% -> 50%, glaze 25% -> 30%, glaze-up
--     50% -> 60%, head start 40% -> 50%, wax speed 25% -> 30%, long wax 30% -> 40%, cash gifts 9 -> 11 s
--     a minute, stirs 30 -> 36 s a minute. A Star Whale (Cosmic) may also go 10% past the roll-speed limit.
-- THE PLAN: the best team for each role if you owned every pet in every size (FU.dream). Buying and
-- wishing go on while you own fewer copies than that plan needs (a Big = 3 copies, a Huge = 9 with the
-- pass), plus one fuse's worth of slack.
-- FUSING never weakens a team: a fuse (regulars -> Big, or Bigs -> Huge) happens only when it moves
-- toward the plan AND the best team you can wear for every role is at least as good afterwards
-- (FU.noLoss). Until then the copies wait, and more are bought. Spare copies are used first, and a fuse
-- that takes a pet from a team waits for a quiet moment (no wax finishing soon).
-- After a fuse the teams are worked out again from everything you own, one role at a time:
--   farm  (stations free)      money and Apple Pie supply (luck, social luck, Eagle), then wax speed
--   full  (every station busy) money and wax speed: every running wax goes at the speed worn right now
--   glaze (at a finish)        the glaze gain per finish, money to break ties
--   wax   (while placing)      head starts (decided at the drop), then money
FU.CAPS = { income = 0.5, price = 0.25, waxSpeed = 0.25, offline = 1, luck = 3, waxStirPerMinute = 30, cratePulls = 4,
    glaze = 0.25, glazeUp = 0.5, headStart = 0.4, cashGiftPerMinute = 9, newFind = 2, longWax = 0.3 }
FU.ROUND = { luck = true, luckyPull = true, crate = true, waxStir = true, socialLuck = true, cashGift = true }
FU.buildMsg, FU.fuseMsg, FU.fused, FU.builds = "", "", 0, 0
function FU.needFor(variant) -- copies per fuse: the game's own fuseNeed (Fuse Pass tiers)
    local I = PX.info()
    if I and type(I.fuseNeed) == "function" then
        local ok, n = pcall(I.fuseNeed, plr, variant or "")
        if ok and tonumber(n) and tonumber(n) >= 2 then return tonumber(n) end
    end
    if plr:GetAttribute("FusePass") == true or plr:GetAttribute("FusePass4") == true then return 3 end
    if plr:GetAttribute("FusePass5") == true then return 5 end
    return 7
end
function FU.need() return FU.needFor("") end
function FU.unit(variant) -- a pet in copies: Big = need, Huge = need x need
    if variant == "Huge" then return FU.needFor("") * FU.needFor("Big") end
    if variant == "Big" then return FU.needFor("") end
    return 1
end
function FU.nextOf(v) return (v == "" and "Big") or (v == "Big" and "Huge") or nil end
FU.HCAPS = { income = 0.6, price = 0.3, waxSpeed = 0.3, offline = 1.25, luck = 4, waxStirPerMinute = 36, cratePulls = 3, glaze = 0.3,
    glazeUp = 0.6, headStart = 0.5, cashGiftPerMinute = 11, newFind = 2.5, longWax = 0.4, rollSpeed = 0.5 }
FU.CAPKEY = { luckyPull = "luck", waxStir = "waxStirPerMinute", cashGift = "cashGiftPerMinute", crate = "cratePulls" }
function FU.hcaps() local I = PX.info() return (I and type(I.HugeCaps) == "table") and I.HugeCaps or FU.HCAPS end
function FU.cosmic() local I = PX.info() return (I and type(I.CosmicCaps) == "table") and I.CosmicCaps or { StarWhale = 0.1 } end
function FU.slots()
    local d = PX.data()
    return tonumber(d and d.slots) or (3 + (tonumber(plr:GetAttribute("PetEquipBought")) or 0))
end
function FU.caps()
    local I = PX.info()
    return (I and type(I.Caps) == "table") and I.Caps or FU.CAPS
end
function FU.value(name, variant) -- this pet's boost kind, value (Big included) and period
    local I = PX.info()
    local p = I and I.Pets[name]
    if not (p and type(p.boost) == "table") then return nil end
    local v
    if type(I.boostValue) == "function" then
        local ok, x = pcall(I.boostValue, name, (variant ~= "" and variant) or nil)
        v = ok and tonumber(x) or nil
    end
    if not v then -- (the game's boostValue, by hand)
        local v0 = p.boost.value or 0
        v = v0
        if variant == "Big" or variant == "Huge" then
            local b = v0 * (variant == "Huge" and 1.75 or 1.5)
            v = FU.ROUND[p.boost.kind] and math.max(v0 + (variant == "Huge" and 2 or 1), math.floor(b + 0.5)) or b
            if variant == "Huge" and FU.ROUND[p.boost.kind] then v = math.max(v, math.max(v0 + 1, math.floor(v0 * 1.5 + 0.5)) + 1) end
        end
    end
    return p.boost.kind, v, p.boost.every
end
function FU.stats(list) -- totals by kind, socials (best one only), the limits raised by a Huge, Cosmic shares
    local s, soc, hk, cos = {}, {}, {}, {}
    local cosmic = FU.cosmic()
    for _, p in ipairs(list) do
        local kind, v, every = FU.value(p.name, p.variant or "")
        if kind then
            if p.variant == "Huge" then hk[FU.CAPKEY[kind] or kind] = true end
            if kind:sub(1, 6) == "social" then soc[kind] = math.max(soc[kind] or 0, v) -- only the best one counts
            elseif kind == "waxStir" or kind == "cashGift" then s[kind] = (s[kind] or 0) + v * 60 / (every or 60)
            elseif kind == "luckyPull" then s.luckyPull = (s.luckyPull or 0) + v / (every or 10)
            else
                s[kind] = (s[kind] or 0) + v
                if cosmic[p.name] then cos[kind] = cos[kind] or {} cos[kind][p.name] = (cos[kind][p.name] or 0) + v end
            end
        end
    end
    return s, soc, hk, cos
end
function FU.glazeGain(bonus, up) -- the game's GlazeOdds: worth of one finish, in plain-butter incomes
    local base, mult, order = { 0.003, 0.0005, 0.0002 }, { 1.5, 2, 2.5 }, nil
    local total = base[1] + base[2] + base[3]
    local guild = tonumber(plr:GetAttribute("GuildUpGlaze")) or 0
    local b = {}
    for i = 1, 3 do b[i] = base[i] + bonus * base[i] / total + (i == 1 and guild or 0) end
    local f = { b[1] * (1 - up), b[2] * (1 - up) + b[1] * up, b[3] + b[2] * up }
    return f[1] * (mult[1] - 1) + f[2] * (mult[2] - 1) + f[3] * (mult[3] - 1)
end
function FU.score(role, list)
    local c, hc, cosmic = FU.caps(), FU.hcaps(), FU.cosmic()
    local s, soc, hk, cos = FU.stats(list)
    local function lim(k) return (hk[k] and hc[k]) or c[k] or math.huge end
    local function cap(k) -- the game's applyCap: up to the limit (a Huge's if one is worn), + the Cosmic share past it
        local tot, l = s[k] or 0, lim(k)
        local v = math.min(tot, l)
        if cos[k] and tot > l then
            local room = 0
            for n, x in pairs(cos[k]) do room = room + math.min(x, cosmic[n] or 0) end
            v = v + math.min(tot - l, room)
        end
        return v
    end
    local money = (1 + cap("income")) * (1 + (soc.socialIncome or 0)) * (1 + math.min(s.cashGift or 0, lim("cashGiftPerMinute")) / 60)
    local rolls = 1 + cap("luck") + (s.luckyPull or 0) + (soc.socialLuck or 0)
    local pie = rolls * (1 + cap("newFind")) * (1 + cap("rollSpeed")) -- rollSpeed (Ostrich, Star Whale): more rolls a minute
    local lm = math.log(money)
    local st = math.max(tonumber(plr:GetAttribute("WaxStations")) or 18, 1)
    -- a stir pet works on one wax at a time: +30 s a minute is ~3% more speed spread over 18 stations
    local speed = (1 + cap("waxSpeed") + cap("longWax")) * (1 + (soc.socialWax or 0))
        + math.min(s.waxStir or 0, lim("waxStirPerMinute")) / 60 / st
    local hs = 1 - (1 - cap("headStart")) * (1 - (soc.socialHeadStart or 0))
    -- weights: with the stack full of Apple Pie a finish only pays through its glaze: ~0.085% more income
    -- for good per finish with the glaze team. With every station busy, x1.71 speed is ~3.6 more finishes
    -- an hour, which over ~3 days of farming is worth about as much as +20% money: so speed counts 0.4
    -- of money there. While stations wait for Apple Pies, luck fills them and speed only brings the
    -- glaze sooner, so it counts a little.
    if role == "farm" then return lm + 0.7 * math.log(pie) + (tonumber(CFG.FarmSpeed) or 0.1) * math.log(speed) end
    if role == "full" then return lm + 0.4 * math.log(speed) + 0.02 * math.log(pie) end
    if role == "glaze" then return FU.glazeGain(cap("glaze"), cap("glazeUp")) + 0.001 * lm end
    if role == "wax" then return -math.log(1 - 0.5 * hs) + 0.001 * lm + 0.001 * math.log(speed) end
    return lm
end
function FU.kinds(pets) -- your pets as kinds (name + size) with how many of each
    local by, list = {}, {}
    for _, p in ipairs(pets) do
        local k = p.name .. "|" .. (p.variant or "")
        local e = by[k]
        if not e then
            e = { name = p.name, variant = p.variant or "", n = 0, ids = {} }
            by[k] = e
            list[#list + 1] = e
        end
        e.n = e.n + 1
        e.ids[#e.ids + 1] = p.id
    end
    return list
end
FU.SIZE = { [""] = 0, Big = 1, Huge = 2 }
function FU.sizeSum(list) local n = 0 for _, p in ipairs(list) do n = n + (FU.SIZE[p.variant or ""] or 0) end return n end
function FU.bestKinds(role, kinds, slots, keepN, thrifty) -- greedy fill, then swaps until nothing improves (counts respected)
    local chosen, used = {}, {}
    local huge = not thrifty and CFG.HugeFirst ~= false
    local function sc(idx)
        local l, c = {}, {}
        for i, k in ipairs(idx) do l[i] = kinds[k] c[k] = (c[k] or 0) + 1 end
        local v = FU.score(role, l)
        if keepN then for k, n in pairs(c) do v = v + 1e-7 * math.min(n, keepN[k] or 0) end end -- ties: stay as you are
        -- ...but a Huge before a Big before a regular first (the user, Nov 29: a capped boost made a Huge
        -- score no better than the Big already worn, so the Big stayed)
        if huge then for k, n in pairs(c) do v = v + 3e-7 * n * (FU.SIZE[kinds[k].variant] or 0) end end
        if thrifty then for k, n in pairs(c) do v = v - 1e-8 * n * thrifty[kinds[k].variant] end end -- ties: fewer copies to find
        return v
    end
    for _ = 1, slots do
        local bi, bs
        for k = 1, #kinds do
            if (used[k] or 0) < kinds[k].n then
                chosen[#chosen + 1] = k
                local v = sc(chosen)
                chosen[#chosen] = nil
                if not bs or v > bs + 1e-12 then bi, bs = k, v end
            end
        end
        if not bi then break end
        used[bi] = (used[bi] or 0) + 1
        chosen[#chosen + 1] = bi
        if #kinds > 40 then task.wait() end
    end
    for _ = 1, 6 do
        task.wait() -- spread the search over frames
        local improved, cur = false, sc(chosen)
        for a = 1, #chosen do
            for k = 1, #kinds do
                local old = chosen[a]
                if k ~= old and (used[k] or 0) < kinds[k].n then
                    chosen[a] = k
                    local v = sc(chosen)
                    if v > cur + 1e-9 then used[old], used[k], cur, improved = used[old] - 1, (used[k] or 0) + 1, v, true
                    else chosen[a] = old end
                end
            end
        end
        if not improved then break end
    end
    local l = {}
    for i, k in ipairs(chosen) do l[i] = kinds[k] end
    return chosen, FU.score(role, l)
end
function FU.best(role, pets, slots, keep) -- the best team from these pets: their ids and its score
    keep = keep or {}
    local kinds = FU.kinds(pets)
    local keepN = {}
    for k, e in ipairs(kinds) do for _, id in ipairs(e.ids) do if keep[tostring(id)] then keepN[k] = (keepN[k] or 0) + 1 end end end
    local chosen, score = FU.bestKinds(role, kinds, slots, keepN)
    local taken, ids = {}, {}
    for _, k in ipairs(chosen) do -- the pets you already wear for it first
        local e, pick = kinds[k], nil
        for _, id in ipairs(e.ids) do if keep[tostring(id)] and not taken[id] then pick = id break end end
        if not pick then for _, id in ipairs(e.ids) do if not taken[id] then pick = id break end end end
        taken[pick] = true
        ids[#ids + 1] = tostring(pick)
    end
    return ids, score
end
function FU.dream() -- the plan: the best team for each role if you owned every pet in every size
    local I = PX.info()
    if not (I and type(I.Pets) == "table") then return nil end
    local slots = FU.slots()
    local sig = FU.needFor("") .. "|" .. FU.needFor("Big") .. "|" .. slots .. "|" .. CFG.TeamNormal .. CFG.TeamFull .. CFG.TeamGlaze .. CFG.TeamWax .. tostring(CFG.DreamAllHuge) .. "|" .. tostring(CFG.FarmSpeed)
    if FU.dreamSig == sig and FU.dreamT then return FU.dreamT end
    if FU.dreaming then return FU.dreamT end
    FU.dreaming = true
    local ok = pcall(function()
        local kinds = {}
        for _, name in ipairs(PX.order()) do
            for _, v in ipairs(CFG.DreamAllHuge ~= false and { "Huge" } or { "", "Big", "Huge" }) do kinds[#kinds + 1] = { name = name, variant = v, n = slots, ids = {} } end
        end
        local want, teams = {}, {}
        for _, r in ipairs(FU.ROLES) do
            if CFG[r[1]] ~= "" then
                local chosen, sc = FU.bestKinds(r[2], kinds, slots, nil, { [""] = 1, Big = FU.unit("Big"), Huge = FU.unit("Huge") })
                local cnt, names = {}, {}
                for _, k in ipairs(chosen) do cnt[k] = (cnt[k] or 0) + 1 end
                for k, c in pairs(cnt) do
                    local e = kinds[k]
                    want[e.name] = want[e.name] or { [""] = 0, Big = 0, Huge = 0 }
                    want[e.name][e.variant] = math.max(want[e.name][e.variant], c)
                    names[#names + 1] = (c > 1 and (c .. "x ") or "") .. PX.nice(e.name, e.variant)
                end
                table.sort(names)
                teams[#teams + 1] = { role = r[2], team = CFG[r[1]], names = names, score = sc }
            end
        end
        FU.dreamT, FU.dreamTeams, FU.dreamSig = want, teams, sig
    end)
    FU.dreaming = false
    if not ok then FU.dreamSig = nil end
    return FU.dreamT
end
function FU.owned(d) -- your pets (not the ones still arriving), as { id, name, variant, named }
    local arriving, out = {}, {}
    for _, id in ipairs(d and d.arriving or {}) do arriving[tostring(id)] = true end
    for _, p in ipairs(d and d.pets or {}) do
        if not arriving[tostring(p.id)] then
            out[#out + 1] = { id = tostring(p.id), name = p.name, variant = p.variant or "", named = p.named or p.locked or (p.nickname and p.nickname ~= "") }
        end
    end
    return out
end
function FU.have(name, d, withRecent) -- how many of each size you own, and that in copies
    local h = { [""] = 0, Big = 0, Huge = 0 }
    local seen = {}
    for _, p in ipairs(FU.owned(d)) do
        seen[p.id] = true
        if p.name == name and h[p.variant] then h[p.variant] = h[p.variant] + 1 end
    end
    if withRecent then -- pets adopted a moment ago that your pet list does not show yet still count
        for _, a in ipairs(PX.recent or {}) do
            if a.name == name and not seen[a.id] and now() - a.at < 20 and h[a.variant or ""] then h[a.variant or ""] = h[a.variant or ""] + 1 end
        end
    end
    return h, h[""] + h.Big * FU.unit("Big") + h.Huge * FU.unit("Huge")
end
function FU.goal(name) -- the plan for this pet: { [""] = n, Big = n, Huge = n } and that in copies (nil: no plan)
    local w = CFG.Pets[name]
    if w and tonumber(w.f) == -1 then return nil, 0 end -- KEEP: never fused, bought as ticked
    local plan = FU.dream()
    local g = plan and plan[name]
    if not g then return nil, 0 end
    return g, g[""] + g.Big * FU.unit("Big") + g.Huge * FU.unit("Huge")
end
function FU.wantMore(name, variant, d) -- smart buying: only what the plan still needs
    if not d then return true end
    local w = CFG.Pets[name]
    if w and (tonumber(w.f) == -1 or w.s) then return true end -- KEEP, or a stock pet (the team module's Exotic / Cosmic)
    local g, need = FU.goal(name)
    if not g then return true end -- (in no best team: bought as you ticked it)
    local _, have = FU.have(name, d, true)
    return have < need + FU.need() -- (one fuse's worth of slack: a fuse may have to wait for an extra copy)
end
function FU.status(name, d)
    if not d then return nil end
    local w = CFG.Pets[name]
    if w and tonumber(w.f) == -1 then return "KEEP: never fused" end
    local g, need = FU.goal(name)
    if not g then return FU.dream() and "in no best team: bought as ticked" or nil end
    local h, have = FU.have(name, d)
    local parts = {}
    if g.Huge > 0 then parts[#parts + 1] = ("Huge %d/%d"):format(h.Huge, g.Huge) end
    if g.Big > 0 then parts[#parts + 1] = ("Big %d/%d"):format(h.Big, g.Big) end
    if g[""] > 0 then parts[#parts + 1] = ("plain %d/%d"):format(h[""], g[""]) end
    local tail = FU.blocked and FU.blocked[name] and (" | " .. FU.blocked[name]) or ""
    return ("%s | %d/%d copies%s"):format(table.concat(parts, " "), math.min(have, need), need, tail)
end
function FU.wear(ids) -- put on exactly these pets
    local want = {}
    for _, id in ipairs(ids) do want[tostring(id)] = true end
    for _ = 1, 3 do
        local d = PX.data()
        if not d then return false end
        for _, id in ipairs(d.equipped or {}) do
            if not want[tostring(id)] then PX.call("unequip", id) task.wait(0.3) end
        end
        d = PX.data()
        local have = {}
        for _, id in ipairs(d.equipped or {}) do have[tostring(id)] = true end
        for _, id in ipairs(ids) do
            if not have[tostring(id)] then PX.call("equip", id) task.wait(0.3) end
        end
        task.wait(0.4)
        d = PX.data()
        local n, ok = 0, true
        for _, id in ipairs(d.equipped or {}) do n = n + 1 if not want[tostring(id)] then ok = false end end
        if ok and n == #ids then return true end
    end
    return false
end
function FU.saveTeam(name, ids)
    if not FU.wear(ids) then return false, "could not put the pets on" end
    local list = TM.teams()
    local idx
    for i, t in ipairs(list) do if t.name == name then idx = i break end end
    local r
    if idx then
        r = PX.call("teamSave", idx)
    else
        r = PX.call("teamNew")
        if type(r) == "table" and r.ok and r.index then
            idx = r.index
            task.wait(0.3)
            PX.call("teamRename", { index = idx, name = name })
        end
    end
    task.wait(0.4)
    local d = PX.data()
    local t = d and d.teams and idx and d.teams[idx]
    if not t then return false, "the game did not save it" end
    local got = {}
    for _, id in ipairs(t.pets or {}) do got[tostring(id)] = true end
    for _, id in ipairs(ids) do if not got[tostring(id)] then return false, "saved, but not with these pets" end end
    return true
end
FU.ROLES = { { "TeamNormal", "farm" }, { "TeamFull", "full" }, { "TeamGlaze", "glaze" }, { "TeamWax", "wax" } }
function FU.quiet() -- nothing about to finish, nothing being placed: a rebuild takes ~15 s
    if TM.placing or TM.glazeSoon() then return false end
    local t = PX.srv()
    for _, w in ipairs(TM.list or {}) do if w.ends - t < (CFG.GlazeLead or 45) + 90 then return false end end
    return true
end
function FU.plan() -- which of your role teams would change, and to what
    local d = PX.data()
    if not d then return {} end
    local arriving = {}
    for _, id in ipairs(d.arriving or {}) do arriving[tostring(id)] = true end
    local pets = {}
    for _, p in ipairs(d.pets or {}) do
        if not arriving[tostring(p.id)] then pets[#pets + 1] = { id = tostring(p.id), name = p.name, variant = p.variant or "" } end
    end
    local byId = {}
    for _, p in ipairs(pets) do byId[p.id] = p end
    local slots = tonumber(d.slots) or 3
    local out, seen = {}, {}
    for _, r in ipairs(FU.ROLES) do
        local name = CFG[r[1]]
        if name ~= "" and not seen[name] then
            seen[name] = true
            local cur, curList, broken = {}, {}, false
            for _, t in ipairs(d.teams or {}) do
                if t.name == name then
                    for _, id in ipairs(t.pets or {}) do
                        local p = byId[tostring(id)]
                        if p then cur[p.id] = true curList[#curList + 1] = p else broken = true end
                    end
                end
            end
            local ids, best = FU.best(r[2], pets, slots, cur)
            local now0 = FU.score(r[2], curList)
            local same = #ids == #curList
            for _, id in ipairs(ids) do if not cur[id] then same = false end end
            local newList = {}
            for _, id in ipairs(ids) do newList[#newList + 1] = byId[tostring(id)] end
            local bigger = CFG.HugeFirst ~= false and FU.sizeSum(newList) > FU.sizeSum(curList) and best >= now0 - 1e-6
            if not same and (broken or #curList < math.min(slots, #pets) or best > now0 + 1e-4 or bigger) then
                out[#out + 1] = { team = name, role = r[2], ids = ids, gain = best - now0 }
            end
        end
    end
    return out
end
function FU.rebuild(why)
    local changes = FU.plan()
    if #changes == 0 then FU.buildMsg = "teams are already the best your pets allow" return true end
    if not FU.quiet() then FU.buildMsg = "a wax finishes soon - rebuilding the teams after it" return false end
    TM.editing, TM.editingSince = true, now()
    local okAll = true
    local okRun, errRun = pcall(function()
    for _, ch in ipairs(changes) do
        local ok, err = FU.saveTeam(ch.team, ch.ids)
        local d = PX.data()
        local names = {}
        for _, id in ipairs(ch.ids) do
            for _, p in ipairs(d and d.pets or {}) do
                if tostring(p.id) == id then names[#names + 1] = PX.nice(p.name, p.variant) end
            end
        end
        if ok then note(("TEAM %s rebuilt (%s): %s"):format(ch.team, why or "pets changed", table.concat(names, ", ")))
        else okAll = false note(("TEAM %s: %s"):format(ch.team, tostring(err))) end
    end
    end)
    TM.editing, TM.nextTry = false, 0 -- always handed back, even after an error
    if not okRun then okAll = false note("TEAM BUILD ERR " .. tostring(errRun)) end
    FU.builds = FU.builds + 1
    FU.buildMsg = okAll and ("teams rebuilt " .. os.date("%H:%M")) or "a team could not be saved - see the log"
    return okAll
end
function FU.roleScores(pets) -- the best score each role can reach with these pets (cached per pet list)
    local sig = {}
    for _, p in ipairs(pets) do sig[#sig + 1] = p.name .. p.variant end
    table.sort(sig)
    sig = table.concat(sig, ",")
    FU.rsCache = FU.rsCache or {}
    if FU.rsCache[sig] then return FU.rsCache[sig] end
    local kinds, slots, out = FU.kinds(pets), FU.slots(), {}
    for _, r in ipairs(FU.ROLES) do
        if CFG[r[1]] ~= "" then
            local _, v = FU.bestKinds(r[2], kinds, slots)
            out[r[2]] = v
        end
    end
    FU.rsN = (FU.rsN or 0) + 1
    if FU.rsN > 40 then FU.rsCache, FU.rsN = {}, 0 end
    FU.rsCache[sig] = out
    return out
end
function FU.noLoss(pets, ids, name, newVar) -- after this fuse, is every role's best team at least as good?
    local gone, after = {}, {}
    for _, id in ipairs(ids) do gone[id] = true end
    for _, p in ipairs(pets) do if not gone[p.id] then after[#after + 1] = p end end
    after[#after + 1] = { id = "new", name = name, variant = newVar }
    local b, a = FU.roleScores(pets), FU.roleScores(after)
    local gain = false
    for role, v in pairs(b) do
        if (a[role] or -math.huge) < v - 1e-6 then return false, role end
        if (a[role] or 0) > v + 1e-6 then gain = true end
    end
    return true, gain
end
FU.ROLENAME = { farm = "farm", full = "full", glaze = "glaze", wax = "wax" }
function FU.fuseTick()
    if not CFG.AutoFuse or TM.editing then return end
    local d = PX.data()
    if not d then return end
    local pets = FU.owned(d)
    local inTeam, eq = {}, {}
    for _, t in ipairs(d.teams or {}) do for _, id in ipairs(t.pets or {}) do inTeam[tostring(id)] = true end end
    for _, id in ipairs(d.equipped or {}) do eq[tostring(id)] = true end
    FU.failUntil, FU.blocked = FU.failUntil or {}, {}
    for _, name in ipairs(PX.order()) do
        local g = FU.goal(name)
        if g then
            local h = FU.have(name, d)
            for _, v in ipairs({ "Big", "" }) do -- Bigs -> Huge first, then regulars -> Big
                local nv, need = FU.nextOf(v), FU.needFor(v)
                -- toward the plan: a Huge it still wants, or a Big it wants (or needs for a Huge)
                local toward = (v == "Big" and h.Huge < g.Huge)
                    or (v == "" and h.Big < g.Big + FU.needFor("Big") * math.max(0, g.Huge - h.Huge))
                local copies = {}
                for _, p in ipairs(pets) do if p.name == name and p.variant == v then copies[#copies + 1] = p end end
                if toward and #copies >= need and now() >= (FU.failUntil[name .. v] or 0) then
                    -- spare copies first: not worn, not in a team, not one you named
                    table.sort(copies, function(a, b)
                        local ra = (eq[a.id] and 4 or 0) + (inTeam[a.id] and 2 or 0) + (a.named and 1 or 0)
                        local rb = (eq[b.id] and 4 or 0) + (inTeam[b.id] and 2 or 0) + (b.named and 1 or 0)
                        if ra ~= rb then return ra < rb end
                        return a.id < b.id
                    end)
                    local ids, worn, busy = {}, {}, false
                    for k = 1, need do
                        ids[k] = copies[k].id
                        if eq[ids[k]] then worn[#worn + 1] = ids[k] end
                        if eq[ids[k]] or inTeam[ids[k]] then busy = true end
                    end
                    local ok, why = FU.noLoss(pets, ids, name, nv)
                    if not ok then
                        FU.blocked[name] = ("%s waits: it would weaken the %s team now"):format(nv, FU.ROLENAME[why] or tostring(why))
                    elseif busy and not FU.quiet() then
                        FU.blocked[name] = nv .. " fuse waits for a quiet moment"
                        FU.fuseMsg = ("%s %s waits: a wax finishes soon"):format(nv, PX.nice(name))
                        return
                    else
                        TM.editing, TM.editingSince = true, now()
                        for _, id in ipairs(worn) do PX.call("unequip", id) task.wait(0.3) end
                        local r = PX.call("fuse", { ids = ids })
                        TM.editing, TM.nextTry = false, 0
                        if type(r) == "table" and r.ok then
                            FU.fused = FU.fused + 1
                            FU.dirtyAt = now()
                            note(("FUSED %d %s -> %s"):format(need, PX.nice(name, v), PX.nice(name, nv)))
                            FU.fuseMsg = ("fused a %s %s"):format(PX.nice(name, nv), os.date("%H:%M"))
                        else
                            FU.failUntil[name .. v] = now() + 120
                            note(("fuse %s failed: %s"):format(PX.nice(name, v), type(r) == "table" and tostring(r.reason or "no reason given") or "no answer"))
                        end
                        return -- one fuse at a time; the pet list changes under us
                    end
                end
            end
        end
    end
end
function FU.tick()
    pcall(FU.fuseTick)
    if not CFG.AutoBuild or not CFG.Teams then return end
    local d = PX.data()
    if not d then return end
    local sig = {}
    for _, p in ipairs(d.pets or {}) do sig[#sig + 1] = tostring(p.id) end
    table.sort(sig)
    sig = table.concat(sig, ",")
    if sig ~= FU.sig then FU.sig, FU.dirtyAt = sig, now() end
    local due = (FU.dirtyAt and now() - FU.dirtyAt > 8) or now() - (FU.lastBuild or 0) > 900
    if due and not TM.editing then
        local ok = FU.rebuild(FU.dirtyAt and "pets changed" or "check")
        if ok then FU.dirtyAt, FU.lastBuild = nil, now() end
    end
end
-- ---- smoother overnight running
-- Measured on your phone (Nov 17): about 22 fps with the game's own Performance Mode already on.
-- Switching the 3D view off did not raise fps (the phone is busy with the game's per-frame scripts),
-- but turning the floating labels off did (+5 fps), and hiding the game's screens did (+3 fps).
-- Everything here is client-side and undone when switched off or when the script is killed.
PF.bb, PF.fx, PF.post, PF.hud = setmetatable({}, { __mode = "k" }), setmetatable({}, { __mode = "k" }), {}, {}
PF.watch = setmetatable({}, { __mode = "k" })
PF.mem, PF.memPeak, PF.fps = 0, 0, 0
function PF.isFx(d)
    return d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Beam") or d:IsA("Fire") or d:IsA("Smoke")
        or d:IsA("Sparkles") or d:IsA("Light")
end
-- Every label and effect is watched, not only the ones showing right now: the game switches a wax
-- station's timer on when a wax starts, so a timer that was off when LITE began must stay off too.
-- PF.bb / PF.fx remember what the game wants each one to be, so switching LITE off puts that back.
-- (no watcher per label: with bases streaming in and out that was thousands of connections, each
-- keeping its label alive after the game had dropped it. PF.sweep turns them off again instead.)
function PF.muteOne(d)
    if not CFG.Lite or not d.Parent then return end
    local store = (d:IsA("BillboardGui") and PF.bb) or (PF.isFx(d) and PF.fx) or nil
    if not store or store[d] ~= nil then return end
    if store == PF.fx and PF.gameLow and not d:IsA("Beam") then return end -- the game's own Low graphics mutes these
    store[d] = d.Enabled
    if d.Enabled then d.Enabled = false end
end
function PF.sweep() -- once a second: anything the game switched back on goes off again
    if PF.sweeping then return end
    PF.sweeping = true
    pcall(PF.sweepRun)
    PF.sweeping = false
end
function PF.sweepRun()
    local list = {}
    for _, store in ipairs({ PF.bb, PF.fx }) do for d in pairs(store) do list[#list + 1] = d end end
    local t0 = os.clock()
    for i, d in ipairs(list) do
        if CFG.Lite and d.Parent and d.Enabled then
            local store = PF.bb[d] ~= nil and PF.bb or PF.fx
            store[d] = true
            d.Enabled = false
        end
        if i % 200 == 0 and os.clock() - t0 > 0.002 then task.wait() t0 = os.clock() end
    end
end
function PF.lite(on)
    CFG.Lite = on
    if on then
        task.spawn(function()
            for i, d in ipairs(WS:GetDescendants()) do
                if not CFG.Lite then return end
                pcall(PF.muteOne, d)
                if i % 600 == 0 then task.wait() end -- spread over frames, never one long freeze
            end
        end)
        if not PF.addConn then
            PF.queue, PF.muteI = {}, 1
            PF.addConn = track(WS.DescendantAdded:Connect(function(d)
                if CFG.Lite and (d:IsA("BillboardGui") or PF.isFx(d)) then PF.queue[#PF.queue + 1] = d end
            end))
        end
        local L = game:GetService("Lighting")
        for _, e in ipairs(L:GetChildren()) do
            if e:IsA("PostEffect") and e.Enabled and PF.post[e] == nil then PF.post[e] = true e.Enabled = false end
        end
        pcall(function() PF.oldShadows = PF.oldShadows == nil and L.GlobalShadows or PF.oldShadows L.GlobalShadows = false end)
        pcall(function() PF.oldDeco = PF.oldDeco == nil and WS.Terrain.Decoration or PF.oldDeco WS.Terrain.Decoration = false end)
        task.spawn(PF.extras, true)
    else
        PF.extras(false)
        for _, c in pairs(PF.watch) do pcall(function() c:Disconnect() end) end
        for d, want in pairs(PF.bb) do pcall(function() if d.Parent then d.Enabled = want end end) end
        for d, want in pairs(PF.fx) do pcall(function() if d.Parent then d.Enabled = want end end) end
        for d in pairs(PF.post) do pcall(function() if d.Parent then d.Enabled = true end end) end
        PF.bb, PF.fx = setmetatable({}, { __mode = "k" }), setmetatable({}, { __mode = "k" })
        PF.watch, PF.post, PF.queue, PF.muteI = setmetatable({}, { __mode = "k" }), {}, {}, 1
        local L = game:GetService("Lighting")
        if PF.oldShadows ~= nil then pcall(function() L.GlobalShadows = PF.oldShadows end) PF.oldShadows = nil end
        if PF.oldDeco ~= nil then pcall(function() WS.Terrain.Decoration = PF.oldDeco end) PF.oldDeco = nil end
    end
end
-- LITE also stops the game's heaviest extras. Measured on your phone Nov 22 (25 s each):
--   fireworks for every roll in the server: ~100 every 25 s, and each one shakes the camera
--   the topping culler: whenever you or the farm move between floors or bases it re-adds thousands of
--     topping parts (petals, sugar, rays...). Frozen with every stack drawn plain, nothing churns:
--     worst frame 692 ms -> 138 ms, frames over 100 ms 13 -> 5, fireworks 105 -> 0
--   fairy lights (put back whenever the camera nears a base) and the leaderboard screens (rebuilt
--     by the server ~300 pieces a second)
-- All of it is put back when LITE is switched off or on KILL.
function PF.fxPatch(on) -- the game's Fireworks / Confetti effects do nothing while LITE is on
    local ok, ce = pcall(function() return require(RS:FindFirstChild("Packages"):FindFirstChild("ClientEffects")) end)
    if not ok or type(ce) ~= "table" then return end
    if on and not PF.ceOld then
        PF.ceOld = {}
        for _, k in ipairs({ "Fireworks", "Confetti" }) do
            local m = ce[k]
            if type(m) == "table" and type(m.Play) == "function" then
                PF.ceOld[k] = m.Play
                pcall(function() m.Play = function() return { Pieces = {}, Destroyed = true, Destroy = function() end } end end)
            end
        end
    elseif not on and PF.ceOld then
        for k, f in pairs(PF.ceOld) do pcall(function() ce[k].Play = f end) end
        PF.ceOld = nil
    end
end
function PF.topsFind() -- the game's ToppingCullHandler: its poll (every 0.25 s) and retarget
    if PF.tc then return PF.tc end
    if type(getgc) ~= "function" or type(hookfunction) ~= "function" then return nil end
    local poll, re
    for _, f in ipairs(getgc(false)) do
        if type(f) == "function" and (type(islclosure) ~= "function" or islclosure(f)) then
            local ok, src, nm = pcall(debug.info, f, "sn")
            if ok and type(src) == "string" and src:find("ToppingCullHandler", 1, true) then
                if nm == "poll" then poll = f elseif nm == "retarget" then re = f end
            end
        end
    end
    if not (poll and re) then return nil end
    local ok, ups = pcall(debug.getupvalues, re)
    local tf = ok and type(ups) == "table" and ups[3]
    if type(tf) ~= "function" or debug.info(tf, "n") ~= "targetFor" or (ups[1] ~= nil and type(ups[1]) ~= "number") then return nil end
    PF.tc = { poll = poll, re = re }
    return PF.tc
end
function PF.tops(on)
    local tc = PF.topsFind()
    if not tc then return false end
    if on and not tc.old then
        local ok, old = pcall(hookfunction, tc.poll, function() end)
        if not ok then return false end
        tc.old = old
        pcall(debug.setupvalue, tc.re, 1, -1000) -- a floor far below every stack: every butter drawn plain
        pcall(tc.re)
    elseif not on and tc.old then
        local r = type(restorefunction) == "function" and pcall(restorefunction, tc.poll)
        if not r then pcall(hookfunction, tc.poll, tc.old) end
        tc.old = nil
        pcall(tc.poll) -- (it sees where you are and puts the toppings back)
    end
    return true
end
PF.lit, PF.boardsOff = {}, {}
function PF.lights(on) -- fairy lights: every bulb and wire taken out while LITE is on
    local plots = WS:FindFirstChild("Plots")
    local t0 = os.clock()
    if on then
        for _, pl in ipairs(plots and plots:GetChildren() or {}) do
            local sp = pl:FindFirstChild("SkinProps")
            local fl = sp and sp:FindFirstChild("FairyLights")
            for _, f in ipairs(fl and fl:GetChildren() or {}) do
                for _, d in ipairs(f:GetChildren()) do
                    if d:IsA("BasePart") and (d.Name == "Bulb" or d.Name == "Wire") then PF.lit[d] = f d.Parent = nil end
                end
                if os.clock() - t0 > 0.002 then task.wait() t0 = os.clock() end
            end
        end
        for _, nm in ipairs({ "Leaderboards", "ClanBoard" }) do -- and the leaderboards: out of the world
            local f = WS:FindFirstChild(nm)
            if f then PF.boardsOff[f] = true f.Parent = nil end
        end
    else
        for d, f in pairs(PF.lit) do pcall(function() if f.Parent then d.Parent = f end end) end
        for f in pairs(PF.boardsOff) do pcall(function() if not f.Parent then f.Parent = WS end end) end
        PF.lit, PF.boardsOff = {}, {}
    end
end
-- The roll reel: for every roll the game clones 20-30 whole butters (hundreds of parts each) into
-- your plot's SquishyShadows for a second, then plays the rarity reveal (fireworks, Dotonbori / Dream
-- reveals). 44 butters every 15 s with Auto Roll on. Purely a show (SquishyHandler.squishyRollAnimation,
-- no remotes): the rolled butter still lands on your pad from the server, and the farm's own roll
-- listener stays on.
PF.reel = {}
function PF.rollFx(on)
    if on then
        local R = RS:FindFirstChild("Remotes")
        if not R or type(getconnections) ~= "function" then return end
        -- (Dec 24: and CountSquishyStack - every few seconds the game squishes each butter of your stack and
        -- pops a "+$" over it. Only a show: the cash is the server's.)
        for _, nm in ipairs({ "SquishyRollAnimation", "CountSquishyStack" }) do
            local ev = R:FindFirstChild(nm)
            local ok, cs = false, nil
            if ev then ok, cs = pcall(getconnections, ev.OnClientEvent) end
            for _, c in ipairs(ok and cs or {}) do
                local src = ""
                pcall(function() src = debug.info(c.Function, "s") end)
                if type(src) == "string" and src:find("SquishyHandler", 1, true) and not PF.reel[c] then
                    if pcall(function() c:Disable() end) then PF.reel[c] = true end
                end
            end
        end
    else
        for c in pairs(PF.reel) do pcall(function() c:Enable() end) end
        PF.reel = {}
    end
end
-- Other players' bases: when one streams in (you walk near it) the game builds toppings for every
-- butter on its stack and stations (LocalToppingsHandler) and re-fits them (ToppingCullHandler). With
-- other bases hidden that is all wasted: those listeners are paused for other bases only.
-- Measured walking about Nov 22 (30 s): 62,600 parts added -> 9,800, frames over 100 ms 41 -> 7.
PF.quiet = {}
function PF.quietPlots(on)
    if not on then
        for _, c in pairs(PF.quiet) do pcall(function() c:Enable() end) end
        PF.quiet = {}
        return
    end
    if type(getconnections) ~= "function" then return end
    local function off(sig, pat)
        local ok, list = pcall(getconnections, sig)
        for _, c in ipairs(ok and list or {}) do
            local src = ""
            pcall(function() src = debug.info(c.Function, "s") end)
            local fn = c.Function
            if fn and type(src) == "string" and src:find(pat, 1, true) and not PF.quiet[fn] then
                if pcall(function() c:Disable() end) then PF.quiet[fn] = c end
            end
        end
    end
    local plots = WS:FindFirstChild("Plots")
    for _, pl in ipairs(plots and plots:GetChildren() or {}) do
        if pl ~= S.plot then
            off(pl:GetAttributeChangedSignal("StackBandScale"), "ToppingCullHandler")
            local ws, ss = pl:FindFirstChild("WaxStations"), pl:FindFirstChild("SquishyStack")
            if ws then off(ws.DescendantAdded, "LocalToppingsHandler") end
            if ss then off(ss.ChildAdded, "LocalToppingsHandler") end
        end
    end
end
function PF.litPrune() -- held bulbs whose base has left the world are dropped, not kept forever
    for d, f in pairs(PF.lit) do
        if not f:IsDescendantOf(game) then PF.lit[d] = nil pcall(function() d:Destroy() end) end
    end
end
-- ---- your game passes: what each one changes and what the farm does with it (player attributes)
function PF.passText()
    local A = function(k) return plr:GetAttribute(k) end
    local L = {}
    local function row(on, text) L[#L + 1] = (on and "[x] " or "[  ] ") .. text end
    row(A("VIP") == true, "VIP: money x1.5, offline +50%")
    row(A("AutoRoll") == true, "Auto Roll: the farm sets what it stops on" .. (A("AutoRoll") == true and "" or " (without it nothing rolls: the farm never pulls)"))
    local fast = A("SuperFastWax") == true and "Super Fast Wax: waxes take half the time"
        or (A("FastWax") == true and "Fast Wax: waxes take 2/3 of the time") or "Fast Wax / Super Fast Wax: no"
    row(A("FastWax") == true or A("SuperFastWax") == true, fast .. " (the farm times by the game's own timers)")
    local tier = (A("FusePass") == true and "Fuse Pass") or (A("FusePass4") == true and "Fuse Pass 4") or (A("FusePass5") == true and "Fuse Pass 5") or nil
    row(tier ~= nil, ("%s: %d per fuse, %d Bigs -> Huge"):format(tier or "Fuse pass", FU.needFor(""), FU.needFor("Big")))
    local d = PX.data()
    local bag = tonumber(d and d.maxOwned) or 60
    row(A("PetInventory50") == true or A("PetInventory100") == true, ("Pet bag: %d / %d pets%s"):format(d and #(d.pets or {}) or 0, bag,
        (A("PetInventory50") == true and A("PetInventory100") == true) and " (both bag passes)" or ""))
    local eqb = tonumber(A("PetEquipBought")) or 0
    row(eqb > 0, ("Pet slots: %d worn (%d of 3 extra slots bought)"):format(FU.slots(), eqb))
    local cr = tonumber(A("PetWishCredits")) or 0
    if cr > 0 then row(true, ("%d free wishes: used before cash"):format(cr)) end
    local fa = tonumber(A("FinishAllCredits")) or 0
    if fa > 0 then row(true, ("%d finish-all credits (yours to use)"):format(fa)) end
    return table.concat(L, "\n")
end
function PF.extras(on)
    pcall(PF.quietPlots, on and S.plot ~= nil)
    pcall(PF.fxPatch, on)
    pcall(PF.tops, on)
    pcall(PF.lights, on)
end
PF.MINE = { SABFarmGui = true, SABToggle = true, SABError = true, SAB_Bridge = true, SABBlack = true }
function PF.hideHud(on)
    CFG.HideHud = on
    local pgui = plr:FindFirstChildOfClass("PlayerGui")
    if not pgui then return end
    if on then
        for _, g in ipairs(pgui:GetChildren()) do
            if g:IsA("ScreenGui") and not PF.MINE[g.Name] and g.Enabled then PF.hud[g] = true g.Enabled = false end
        end
        if not PF.hudConn then
            PF.hudConn = track(pgui.ChildAdded:Connect(function(g)
                if CFG.HideHud and g:IsA("ScreenGui") and not PF.MINE[g.Name] then
                    task.defer(function() if CFG.HideHud and g.Enabled then PF.hud[g] = true g.Enabled = false end end)
                end
            end))
        end
    else
        for g in pairs(PF.hud) do pcall(function() if g.Parent then g.Enabled = true end end) end
        PF.hud = {}
    end
end
PF.CAPS = { 0, 30, 15, 10 } -- 0 = leave the game's own limit alone
function PF.cap(n)
    CFG.FpsCap = n
    local f = (type(setfpscap) == "function" and setfpscap) or (type(set_fps_cap) == "function" and set_fps_cap)
    if not f then return false end
    return pcall(f, n == 0 and 60 or n)
end
-- Other players' bases, stacks and butters, made see-through on THIS screen only: fully see-through
-- parts are not drawn, so the phone has far less to draw. Nothing is removed, so helping their waxes,
-- reading their stations and walking about all work as before; new things that appear there (a new
-- butter on a stack) are hidden as they come. Switching it off puts every value back.
PF.unseen = setmetatable({}, { __mode = "k" })
function PF.hideOne(d)
    if d:IsA("BasePart") or d:IsA("Decal") or d:IsA("Texture") then
        if d.Transparency < 1 then PF.unseen[d] = d.Transparency d.Transparency = 1 end
    elseif d:IsA("BillboardGui") or d:IsA("SurfaceGui") or d:IsA("ParticleEmitter") or d:IsA("Beam")
        or d:IsA("Trail") or d:IsA("Light") or d:IsA("Fire") or d:IsA("Smoke") or d:IsA("Sparkles") then
        if d.Enabled then PF.unseen[d] = true d.Enabled = false end
    end
end
function PF.notMine(d) return CFG.HideMine or (S.plot and not d:IsDescendantOf(S.plot)) end
PF.hideQ, PF.hideI = {}, 1
-- Other players' stacks: 6,000-12,000 parts each (43,700 across a full server), drawn by nobody while
-- their bases are hidden, yet they fill the phone's memory. Roblox then streams whole bases out and
-- back in about once a minute (seen Nov 22: 67k -> 30k -> 65k instances, 0-3 fps each time, and the
-- app was killed). So while other bases are hidden, the butters in their stacks are dropped from this
-- phone a few seconds after they arrive (after the game has set them up, so its own scripts let go
-- cleanly). Nothing changes for anyone else; they come back with a rejoin.
PF.dropQ, PF.dropI, PF.dropped, PF.dropSeen = {}, 1, 0, setmetatable({}, { __mode = "k" })
function PF.dropIt(d) -- queue a butter from someone else's stack
    local st = d.Parent
    local pl = st and st.Name == "SquishyStack" and st.Parent
    if pl and pl ~= S.plot and S.plot and pl.Parent == S.plot.Parent and not PF.dropSeen[d] then
        PF.dropSeen[d] = true
        PF.dropQ[#PF.dropQ + 1] = { d, now() + 3 }
    end
end
function PF.dropScan() -- (every 5 s: what arrived before your base was known, or slipped past)
    local plots = S.plot and S.plot.Parent
    if not (CFG.HideBases and plots) then return end
    for _, pl in ipairs(plots:GetChildren()) do
        local st = pl ~= S.plot and pl:FindFirstChild("SquishyStack")
        for _, b in ipairs(st and st:GetChildren() or {}) do PF.dropIt(b) end
    end
end
function PF.dropStep(t0)
    local q = PF.dropQ
    while PF.dropI <= #q and os.clock() - t0 < 0.003 do
        local e = q[PF.dropI]
        if e[2] > now() then break end
        PF.dropI = PF.dropI + 1
        if CFG.HideBases and e[1].Parent then
            pcall(function() e[1]:Destroy() end)
            PF.dropped = PF.dropped + 1
        end
    end
    if PF.dropI > #q then PF.dropQ, PF.dropI = {}, 1 end
end
function PF.hideStep() -- every frame: hide queued parts, mute queued effects, for up to 2 ms in all
    local t0 = os.clock()
    local m = PF.queue
    if CFG.Lite and m and #m > 0 then
        PF.muteI = PF.muteI or 1
        while PF.muteI <= #m and os.clock() - t0 < 0.0015 do
            pcall(PF.muteOne, m[PF.muteI])
            PF.muteI = PF.muteI + 1
        end
        if PF.muteI > #m then PF.queue, PF.muteI = {}, 1 end
    end
    if PF.dropI <= #PF.dropQ then pcall(PF.dropStep, t0) end
    local q = PF.hideQ
    if PF.hideI > #q then return end
    while PF.hideI <= #q and os.clock() - t0 < 0.004 do
        local d = q[PF.hideI]
        PF.hideI = PF.hideI + 1
        if CFG.HideBases and d.Parent and PF.notMine(d) then pcall(PF.hideOne, d) end
    end
    if PF.hideI > #q then PF.hideQ, PF.hideI = {}, 1 end
end
PF.BASES = { [0] = "BASES: ALL DRAWN", "BASES: OTHERS HIDDEN", "BASES: ALL HIDDEN" }
function PF.basesMode() return CFG.HideBases and (CFG.HideMine and 2 or 1) or 0 end
function PF.setBases(m) -- 0 draw everything, 1 hide other players' bases, 2 hide yours too
    if CFG.HideBases then PF.bases(false) end -- put everything back, then hide the new set
    CFG.HideMine = m == 2
    if m > 0 then PF.bases(true) end
end
function PF.bases(on)
    CFG.HideBases = on
    local plots = WS:FindFirstChild("Plots")
    if not plots then return end
    if on then
        task.spawn(function()
            local n = 0
            for _, pl in ipairs(plots:GetChildren()) do
                local st = pl ~= S.plot and S.plot and pl:FindFirstChild("SquishyStack")
                for _, b in ipairs(st and st:GetChildren() or {}) do PF.dropIt(b) end
                if pl ~= S.plot or CFG.HideMine then
                    for _, d in ipairs(pl:GetDescendants()) do
                        if not CFG.HideBases then return end
                        pcall(PF.hideOne, d)
                        n = n + 1
                        if n % 600 == 0 then task.wait() end -- spread over frames, no freeze
                    end
                end
            end
        end)
        if not PF.basesConn then
            -- a base streaming in brings thousands of parts in one frame: queue them and hide them a
            -- couple of milliseconds' worth per frame (PF.hideStep), never thousands of threads at once
            PF.basesConn = track(plots.DescendantAdded:Connect(function(d)
                if CFG.HideBases and PF.notMine(d) then
                    pcall(PF.hideOne, d)
                    PF.hideQ[#PF.hideQ + 1] = d -- (a second look later: the game may show it again)
                    if d.Parent and d.Parent.Name == "SquishyStack" then PF.dropIt(d) end
                end
            end))
        end
    else
        for d, v in pairs(PF.unseen) do
            pcall(function()
                if not d.Parent then return end
                if type(v) == "number" then d.Transparency = v else d.Enabled = true end
            end)
        end
        PF.unseen = setmetatable({}, { __mode = "k" })
    end
end
-- STOP 3D: the game draws no 3D at all (the big saving). Roblox leaves that view white; a plain black
-- panel (the user, Nov 29) costs nothing that counts and is easier on six windows. It sits under
-- everything: the game's own UI (its lowest is -1) and CHURN's window draw over it.
-- CFG.RenderBlack = false: the white view as before.
function PF.blackOn(on)
    local pgui = plr:FindFirstChildOfClass("PlayerGui")
    local g = pgui and pgui:FindFirstChild("SABBlack")
    if not on then if g then g:Destroy() end return end
    if g then return end
    g = Instance.new("ScreenGui")
    g.Name, g.ResetOnSpawn, g.IgnoreGuiInset, g.DisplayOrder = "SABBlack", false, true, -1000
    local f = Instance.new("Frame")
    f.Name, f.Size, f.BorderSizePixel = "Black", UDim2.fromScale(1, 1), 0
    f.BackgroundColor3, f.BackgroundTransparency = Color3.new(0, 0, 0), 0
    f.Parent = g
    g.Parent = pgui
end
function PF.render(off)
    CFG.NoRender = off
    pcall(function() game:GetService("RunService"):Set3dRenderingEnabled(not off) end)
    pcall(PF.blackOn, off and CFG.RenderBlack ~= false)
end
-- ---- NO ANIMATIONS: the game's own per-frame work that only changes what you see. Measured on your
-- phone Nov 22 (uncapped): ~36 fps with all of it, 48-55 fps with any one of the big ones off.
-- Read from the game's code before switching anything off; all of these only animate:
--   SquishyHandler   the stack's squish/rise animation (every butter, every frame)
--   GlazeHandler     the rainbow colour cycle on glazed butters
--   ConveyorHandler  the conveyor texture scroll and push
--   DeckHandler      bounce pads, deck fading
--   PetHandler       pets walking after you, the pen pets wandering (adopting is server-side)
--   SignDodge, Cannon, TeleportPads   sign and base-skin animations
-- The stairs gate (it changes collisions) and anything that runs the farm's prompts stays on.
PF.CALM = { "LocalScript.SquishyHandler", "LocalScript.GlazeHandler", "LocalScript.ConveyorHandler", "LocalScript.DeckHandler",
    "PetHandler.Walker", "PetHandler.Animator", "PetHandler.Meadow", "FloorTeleportHandler.SignDodge", "BaseSkinHandler.Cannon", "BaseSkinHandler.TeleportPads" }
PF.calmed, PF.calmedF = {}, setmetatable({}, { __mode = "k" })
function PF.calmScan() -- (again every 20 s: the game makes new ones after a respawn)
    if not CFG.Calm or type(getconnections) ~= "function" then return 0 end
    local RunS = game:GetService("RunService")
    local n = 0
    for _, nm in ipairs({ "RenderStepped", "PreRender", "Heartbeat", "Stepped" }) do -- (PreRender: the pet animator)
        local okS, sig = pcall(function() return RunS[nm] end)
        local ok, cs = false, nil
        if okS and sig then ok, cs = pcall(getconnections, sig) end
        if ok and type(cs) == "table" then
            for _, c in ipairs(cs) do
                local src = ""
                pcall(function() local sc = getfenv(c.Function).script src = sc and sc:GetFullName() or "" end)
                if src ~= "" then
                    for _, pat in ipairs(PF.CALM) do
                        if src:find(pat, 1, true) then
                            local fn = c.Function
                            if fn and not PF.calmedF[fn] and pcall(function() c:Disable() end) then
                                PF.calmedF[fn] = true
                                PF.calmed[#PF.calmed + 1] = c
                                n = n + 1
                            end
                            break
                        end
                    end
                end
            end
        end
    end
    if #PF.calmed > 200 then -- the same ones again and again: keep the list short
        local keep = {} for i = #PF.calmed - 49, #PF.calmed do keep[#keep + 1] = PF.calmed[i] end PF.calmed = keep
    end
    return n
end
-- Pets: one frame loop of the game (PetHandler.Walker) moves every pet, and NO ANIMATIONS stops it.
-- But a pet adopted from the pen WALKS to its owner's base and is only handed over when it arrives,
-- so with the walker stopped every adoption in the server stayed frozen at the pen, sparkling every
-- 0.35 s (Nov 22: 124 pet models, 91 of them adoptions on their way). So while NO ANIMATIONS is on,
-- a pet's walk ends at once: it is put at its goal and the game's "arrived" step runs (the owner's base
-- takes it in, or the game clears it 6 s later). Walks already stuck are cleared.
function PF.walker()
    local ok, Wk = pcall(function() return require(plr.PlayerScripts.LocalScript.PetHandler.Walker) end)
    return (ok and type(Wk) == "table" and type(Wk.walkTo) == "function") and Wk or nil
end
function PF.walkers(Wk) -- every pet the walker knows (its own lists, read from its destroy())
    local out = {}
    local ok, ups = pcall(debug.getupvalues, Wk.destroy)
    for _, u in ipairs(ok and ups or {}) do
        if type(u) == "table" then
            for k in pairs(u) do if type(k) == "table" and rawget(k, "model") ~= nil and rawget(k, "position") ~= nil then out[k] = true end end
        end
    end
    return out
end
function PF.walkPatch(on)
    local Wk = PF.walker()
    if not Wk then return 0 end
    if on and not PF.wkOld then
        local old = Wk.walkTo
        PF.wkOld = old
        Wk.walkTo = function(self, target, speed, onArrive)
            local okT = target ~= nil and pcall(function() return target.X + target.Z end)
            if not CFG.Calm or not okT then return old(self, target, speed, onArrive) end
            self.target, self.onArrive = nil, nil
            pcall(function() self:teleport(target) self:render(0) end)
            if onArrive then task.spawn(onArrive) end
        end
    elseif not on then
        if PF.wkOld then Wk.walkTo, PF.wkOld = PF.wkOld, nil end
        return 0
    end
    local n = 0
    for w in pairs(PF.walkers(Wk)) do
        if w.target and not w.destroyed then
            local bb = w.model and w.model:FindFirstChild("Body") and w.model.Body:FindFirstChild("PetBillboard")
            local tl = bb and bb:FindFirstChild("TimerLabel", true)
            if tl and tostring(tl.Text):find("'s plot!", 1, true) then
                -- an adoption stuck on its way: its owner has the pet already, this is only the walk
                pcall(function() w:destroy() end)
                pcall(function() w.model:Destroy() end)
            else -- a pet stopped mid-step: put it where it was going
                local t, cb = w.target, w.onArrive
                w.target, w.onArrive = nil, nil
                pcall(function() w:teleport(t) w:render(0) end)
                if cb then task.spawn(cb) end
            end
            n = n + 1
        end
    end
    return n
end
function PF.calm(on)
    CFG.Calm = on
    if on then
        local n = PF.calmScan()
        local w = 0
        pcall(function() w = PF.walkPatch(true) end)
        note(("NO ANIMATIONS: %d of the game's animation loops switched off%s"):format(n, w > 0 and (", " .. w .. " stuck pet walks cleared") or ""))
    else
        for _, c in ipairs(PF.calmed) do pcall(function() c:Enable() end) end
        PF.calmed, PF.calmedF = {}, setmetatable({}, { __mode = "k" })
        pcall(PF.walkPatch, false)
    end
end
function PF.restoreAll() -- KILL puts the game back exactly as it was
    pcall(PF.unpin)
    pcall(PF.calm, false)
    if CFG.HideBases then pcall(PF.bases, false) end
    if QX.arPaused then pcall(QX.resume, "script stopped") end
    pcall(PF.lite, false)
    pcall(PF.hideHud, false)
    pcall(function() game:GetService("RunService"):Set3dRenderingEnabled(true) end)
    pcall(PF.blackOn, false)
    if (CFG.FpsCap or 0) ~= 0 then pcall(PF.cap, 0) end
end
function PF.rejoinSame(why) -- back into this same server, so its wishes and helpers stay
    if S.rejoining then return end
    note("REJOIN this server (" .. why .. ")")
    pcall(saveLearn)
    if S.autoload then pcall(saveConfig, S.autoload) end
    queueSelf()
    local ok = pcall(function()
        game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, plr)
    end)
    task.delay(25, function() if S.alive then rejoin(why .. ", same server failed") end end)
    return ok
end
function PF.tick() -- once a second: fps, memory, queued labels, the watchdog
    if CFG.Lite then task.spawn(PF.sweep) end
    if CFG.HideBases and now() - (PF.dropAt or 0) > 5 then PF.dropAt = now() pcall(PF.dropScan) end
    if CFG.Lite and now() - (PF.extraAt or 0) > 5 then
        PF.extraAt = now()
        PF.gameLow = plr:GetAttribute("GraphicsLow") == true
        pcall(PF.litPrune)
        pcall(PF.lights, true)
        pcall(PF.fxPatch, true)
        if S.plot then pcall(PF.quietPlots, true) end
        if not next(PF.reel) then pcall(PF.rollFx, true) end
        if not (PF.tc and PF.tc.old) and now() - (PF.topsTry or -100) > 60 then PF.topsTry = now() pcall(PF.tops, true) end
    end
    -- (the queued labels and effects are muted by PF.hideStep, a little every frame)
    -- the station timers once more, by hand: one was seen on near a finish (18 lookups a second)
    local ws = CFG.Lite and S.plot and S.plot:FindFirstChild("WaxStations")
    if ws then
        for _, st in ipairs(ws:GetChildren()) do
            local ph = st:FindFirstChild("SquishyPlaceHolder")
            local tg = ph and ph:FindFirstChild("TimerGui")
            if tg and tg:IsA("BillboardGui") then
                if PF.bb[tg] == nil then pcall(PF.muteOne, tg)
                elseif tg.Enabled then PF.bb[tg] = true tg.Enabled = false end
            end
        end
    end
    local ok, mb = pcall(function() return game:GetService("Stats"):GetTotalMemoryUsageMb() end)
    if ok and type(mb) == "number" then
        PF.mem = mb
        PF.memPeak = math.max(PF.memPeak, mb)
        -- (Dec 27) that total stops at 768 on the PC client. What the game really holds is the sum of its parts:
        -- shown in Settings and in the health line, never acted on (the limits below keep PF.mem).
        if now() - (PF.memRealAt or -100) >= 30 then
            PF.memRealAt = now()
            pcall(function()
                local st, sum = game:GetService("Stats"), 0
                for _, tag in ipairs(Enum.DeveloperMemoryTag:GetEnumItems()) do sum = sum + st:GetMemoryUsageMbForTag(tag) end
                if sum > 0 then PF.memReal = sum end
            end)
        end
        -- Nov 22 on your phone: Roblox starts dropping whole bases at ~1 GB and the app was killed
        -- in the swings that follow; a rejoin of this same server starts again at ~570 MB.
        -- Far above the limit (+250 MB) it goes straight away, not after 20 s.
        if (CFG.MemLimit or 0) > 0 and mb > CFG.MemLimit then
            PF.over = (PF.over or 0) + ((mb > CFG.MemLimit + 250) and 20 or 1)
            if PF.over >= 20 and not S.busy then -- over the limit for 20 s straight
                PF.over = -600 -- one try, then wait 10 min before another
                PF.rejoinSame(("memory %d MB > %d MB"):format(mb, CFG.MemLimit))
            end
        elseif (PF.over or 0) > 0 then
            PF.over = 0
        end
    end
    if now() - (PF.noteAt or 0) > 1800 then -- a line in the log every 30 min, to see the night afterwards
        PF.noteAt = now()
        note(("health: %d fps, %d MB (peak %d)%s"):format(math.floor(PF.fps + 0.5), PF.mem, PF.memPeak, PF.memReal and (", really %.1f GB"):format(PF.memReal / 1024) or ""))
    end
end
S.sellWords = { "sell", "trash", "discard", "dispose", "bin" }
local function sellish(t)
    if type(t) ~= "string" then return false end
    t = t:lower()
    for _, w in ipairs(S.sellWords) do if t:find(w, 1, true) then return true end end
    return false
end
local function sellRemoteCall()
    local R = RS:FindFirstChild("Remotes")
    local r = R and R:FindFirstChild("SellSquishy")
    if not (r and r:IsA("RemoteEvent")) then return false end
    if not pcall(function() r:FireServer() end) then return false end
    return waitFor(function() return carriedName() == nil end, 1.5)
end
local function findSellSpot() -- backup: a prompt that says it sells
    if S.sellSpot and S.sellSpot.Parent then return S.sellSpot end
    if now() - S.sellSearchAt < 20 then return nil end
    S.sellSearchAt = now()
    local c = char()
    local hp = c and c.HumanoidRootPart.Position
    local best, bd
    for _, d in ipairs((S.plot or WS):GetDescendants()) do
        if d:IsA("ProximityPrompt") and (sellish(d.ActionText) or sellish(d.ObjectText) or sellish(d.Name)) then
            local pos = posOf(d)
            local dist = (pos and hp) and (pos - hp).Magnitude or 1e9
            if dist <= 400 and (not best or dist < bd) then best, bd = d, dist end
        end
    end
    S.sellSpot = best
    S.noSellSpot = (best == nil)
    return best
end
local function doSell()
    local held = carriedName()
    if not held then S.holding = false return false end
    if isTarget(held) then return false end -- never sell something you ticked
    if IX.isLimited(held) then return false end -- nor a Limited (it goes to the main account)
    local nice = prettyOf(key(held))
    if sellRemoteCall() then
        S.sold, S.holding, S.sellFails = S.sold + 1, false, 0
        S.carryBlind, S.attrStale = now() + 2.5, 0
        note("SOLD " .. nice)
        return true
    end
    local sp = findSellSpot()
    if sp then
        local part = partOf(sp)
        if part then
            standNear(part, sp)
            local still = carriedName()
            if still and not isTarget(still) then
                local ok, how = activate(sp, function() return carriedName() == nil end, function() return sp.Enabled end)
                if ok then
                    S.sold, S.holding, S.sellFails = S.sold + 1, false, 0
                    note(("SOLD %s at %s via %s"):format(nice, relPath(sp), how))
                    return true
                end
            end
        end
    end
    S.sellFails = S.sellFails + 1
    note("could not sell " .. nice .. " (" .. S.sellFails .. ")")
    return false
end

---- money collect
local PAD_BAD = { "bounce", "lift", "lever", "wheel", "holder", "waxstation", "squishystack", "shadow", "crate", "skin" }
local function scorePad(part)
    local path = relPath(part):lower()
    for _, b in ipairs(PAD_BAD) do if path:find(b, 1, true) then return 0 end end
    local nm, s = part.Name:lower(), 0
    local function has(str, w) return str:find(w, 1, true) ~= nil end
    if has(nm, "collect") then s = s + 60 end
    if has(nm, "cash") or has(nm, "money") then s = s + 45 end
    if has(nm, "income") or has(nm, "claim") then s = s + 35 end
    if has(nm, "coin") or has(nm, "earn") or has(nm, "green") then s = s + 20 end
    if nm == "pad" or nm == "touch" then s = s + 25 end
    if s == 0 and (has(path, "collect") or has(path, "cash") or has(path, "money")) then s = 25 end
    if s == 0 then return 0 end
    local c = part.Color
    if c.G > 0.5 and c.G > c.R * 1.4 and c.G > c.B * 1.4 then s = s + 15 end
    if math.min(part.Size.X, part.Size.Y, part.Size.Z) < 2 then s = s + 5 end
    return s
end
local function findPad()
    if S.padPart and S.padPart.Parent then return S.padPart end
    if not S.plot or now() - S.padSearchAt < 20 then return nil end
    S.padSearchAt = now()
    local cands, best, bs = {}, nil, 29
    for _, d in ipairs(S.plot:GetDescendants()) do
        if d:IsA("BasePart") then
            local s = scorePad(d)
            if s > 0 then
                cands[#cands + 1] = { s = s, p = d }
                if s > bs then best, bs = d, s end
            end
        end
    end
    table.sort(cands, function(a, b) return a.s > b.s end)
    S.padCands, S.padPart = cands, best
    if best then note("collect pad: " .. relPath(best) .. " (score " .. bs .. ")") end
    return best
end
local PAD_FILE = "SAB_pad_v1.txt"
local function savePad(cf)
    if type(writefile) == "function" then pcall(writefile, PAD_FILE, table.concat({ cf:GetComponents() }, ",")) end
end
local function loadPad()
    if type(isfile) ~= "function" or type(readfile) ~= "function" then return nil end
    local ok, s = pcall(function() if isfile(PAD_FILE) then return readfile(PAD_FILE) end end)
    if not ok or type(s) ~= "string" then return nil end
    local n = {}
    for x in s:gmatch("[^,]+") do n[#n + 1] = tonumber(x) end
    if #n == 12 then return CFrame.new(unpack(n)) end
end
local function stepOff(c, from, radius)
    local h = hipH(c)
    local hp = S.plot and S.plot:FindFirstChild("RolledSquishyPlaceHolder")
    local base = (hp and hp:IsA("BasePart")) and (hp.Position - from) or Vector3.new(1, 0, 0)
    base = Vector3.new(base.X, 0, base.Z)
    if base.Magnitude < 0.05 then base = Vector3.new(1, 0, 0) end
    base = base.Unit
    for i = 0, 7 do
        local a = i * math.pi / 4
        local d = Vector3.new(base.X * math.cos(a) - base.Z * math.sin(a), 0, base.X * math.sin(a) + base.Z * math.cos(a))
        local p = from + d * (radius + 5)
        local g = groundPos(p.X, from.Y, p.Z)
        if g and math.abs(g.Y - from.Y) < 8 then
            teleport(c, Vector3.new(p.X, g.Y + h, p.Z))
            if grounded(c, 0.7) then return true end
        end
    end
    return false
end
local function doCollect()
    S.lastCollect = now()
    local c = char()
    if not c then return end
    local hrp, h = c.HumanoidRootPart, hipH(c)
    local target, radius, touchPart, label = nil, 4, nil, "?"
    local holder = S.plot and S.plot:FindFirstChild("RolledSquishyPlaceHolder")
    if S.manualPad and holder and holder:IsA("BasePart") then
        target, label = (holder.CFrame * S.manualPad).Position, "manual pad"
    else
        local p = findPad()
        if p then
            target = Vector3.new(p.Position.X, p.Position.Y + p.Size.Y / 2 + h, p.Position.Z)
            radius, touchPart, label = math.max(p.Size.X, p.Size.Z) / 2, p, p.Name
        end
    end
    if not target then note("COLLECT: pad not found - stand on it and tap SET PAD") return end
    local cash0 = cash()
    teleport(c, target)
    if touchPart and type(firetouchinterest) == "function" then pcall(firetouchinterest, hrp, touchPart, 0) end
    nap(CFG.PadDwell)
    if touchPart and type(firetouchinterest) == "function" then pcall(firetouchinterest, hrp, touchPart, 1) end
    nap(0.5)
    S.collected = S.collected + 1
    local c1 = cash()
    note(("COLLECTED (%s) %s"):format(label, (cash0 and c1 and c1 > cash0) and ("+$" .. fmt(c1 - cash0)) or "no cash change seen"))
    stepOff(c, target, radius) -- leave the pad so the next visit is a fresh touch
end

---------------------------------------------------------------- index, best butter, best crate, admin show
-- AUTO INDEX: a butter only counts in your Index once a wax of it has FINISHED. So every butter you
-- have never finished is bought once and waxed, and not bought again while that wax runs.
-- BEST BUTTER: the game's top 1-3 butters by income are bought instead of the BUTTERS tab's ticks
-- (an update's new best takes over by itself). BEST CRATE: the dearest crate is opened.
-- All three read the game's own tables (SquishyInfo, AutoRollRules, CrateInfo), so new butters,
-- rarities and crates count as soon as the game has them, and the game's Auto Roll is set to stop on
-- exactly what is wanted.
IX.disc, IX.need, IX.best, IX.waxing, IX.order, IX.placedAt = nil, {}, {}, {}, {}, {}
IX.discAt, IX.modAt, IX.sentAt, IX.msg, IX.nNeed, IX.nWax, IX.fails = -100, -100, -100, "", 0, 0, 0
function IX.on() return CFG.AutoIndex or (CFG.Best or 0) > 0 or CFG.BestCrate end
-- Limited (Robux / event / pass reward): by the game's own catalogue, or CHURN's - and, should
-- neither be read yet, by name: the event's own free and paid butters (its *Config modules'
-- freeButter / paidButter, read with the catalogue) and the ones known by heart. A pass reward
-- lands straight in your hand: this must never miss one (Nov 26).
IX.limNames = { pecanpie = true, turkey = true }
function IX.isLimited(name)
    if type(name) ~= "string" then return false end
    local k = key(name)
    if IX.limNames[k] or CAT.rar[k] == "Limited" then return true end
    pcall(IX.mods)
    for n, e in pairs(IX.si or {}) do
        if type(e) == "table" and e.rarity == "Limited" and key(n) == k then return true end
    end
    return false
end
function IX.limitedHere() -- this is the account Limited butters belong to
    local m = CFG.MainAccount
    return type(m) ~= "string" or m == "" or m:lower() == plr.Name:lower()
end
function IX.mods()
    if IX.si and now() - IX.modAt < 120 then return true end
    local M = RS:FindFirstChild("Modules")
    if not M then return false end
    local function req(n)
        local m = M:FindFirstChild(n)
        if not m then return nil end
        local ok, v = pcall(require, m)
        return (ok and type(v) == "table") and v or nil
    end
    IX.si, IX.arm, IX.ci = req("SquishyInfo"), req("AutoRollRules"), req("CrateInfo")
    IX.modAt = now()
    pcall(function() -- an event's free / paid butter (ThanksgivingConfig.freeButter = "PecanPieButter"...)
        for _, m in ipairs(M:GetChildren()) do
            if m:IsA("ModuleScript") and m.Name:match("^%u%a+Config$") then
                local c = req(m.Name)
                for _, f in ipairs({ "freeButter", "paidButter" }) do
                    if c and type(c[f]) == "string" and c[f] ~= "" then IX.limNames[key(c[f])] = true end
                end
            end
        end
    end)
    if not IX.si then return false end
    local roll = {} -- what Auto Roll can stop on: every rarity of the roll table but the first
    if IX.arm and type(IX.arm.tierOf) == "table" then
        for n in pairs(IX.arm.tierOf) do
            local e = IX.si[n]
            -- never a Limited (Robux / event-only), even if an update puts one in the roll table
            if type(e) == "table" and e.rarity ~= "Limited" and not e.incomeType and not e.hiddenAfter then roll[key(n)] = n end
        end
    end
    IX.roll = roll
    local list = {} -- plain $ income only (the "x% of your best" Limiteds are never rolled)
    for k, n in pairs(roll) do
        local e = IX.si[n]
        if type(e) == "table" and type(e.income) == "number" and not e.incomeType then
            list[#list + 1] = { k = k, inc = e.income, pr = tonumber(e.price) or 0 }
        end
    end
    table.sort(list, function(a, b) if a.inc ~= b.inc then return a.inc > b.inc end return a.pr > b.pr end)
    IX.order = list
    local bc, bp, bt
    local crates = (IX.ci and type(IX.ci.crates) == "table") and IX.ci.crates or {}
    for n, e in pairs(crates) do
        local pr = type(e) == "table" and tonumber(e.price)
        if pr and (not bp or pr > bp) then bc, bp, bt = n, pr, e.title end
    end
    IX.bestCrate, IX.bestCrateName = bc and CR.key(bc), bc
    IX.bestCrateTitle = bt and CR.key(bt) or nil
    return true
end
function IX.rank(r) -- rarity position in the game's roll table (higher = rarer)
    local ok, v = pcall(function() return IX.arm.rankOf(r) end)
    return (ok and tonumber(v)) or 0
end
function IX.loadDisc(t)
    if type(t) ~= "table" then return end
    local d = {}
    for n, v in pairs(t) do if v then d[key(tostring(n))] = true end end
    IX.disc, IX.discAt = d, now()
end
function IX.fetch()
    IX.discAt = now()
    local R = RS:FindFirstChild("Remotes")
    local f = R and R:FindFirstChild("GetSquishiesDiscovered")
    if not f then return end
    local ok, t = pcall(function() return f:InvokeServer() end)
    if ok then IX.loadDisc(t) end
end
function IX.scanWax() -- what your own stations are waxing right now
    local w = {}
    local ws = S.plot and S.plot:FindFirstChild("WaxStations")
    if ws then
        for _, st in ipairs(ws:GetChildren()) do
            local ph = st:FindFirstChild("SquishyPlaceHolder")
            if ph and st:GetAttribute("HasSquishy") then
                for _, c in ipairs(ph:GetChildren()) do if c:IsA("Model") then w[key(c.Name)] = true end end
            end
        end
    end
    for k, t in pairs(IX.placedAt) do -- just placed: the station may not show it yet
        if now() - t < 20 then w[k] = true else IX.placedAt[k] = nil end
    end
    IX.waxing = w
end
function IX.compute()
    local need, n, w = {}, 0, 0
    if IX.disc then
        for k in pairs(IX.roll or {}) do
            if not IX.disc[k] then
                if IX.waxing[k] then w = w + 1 else need[k], n = true, n + 1 end
            end
        end
    end
    IX.need, IX.nNeed, IX.nWax = need, n, w
    local b, mode = {}, CFG.Best or 0
    -- UPGRADES: anything that earns more than the weakest butter in your stack (it fills a new slot or
    -- replaces that one); stations are what is short, so nothing weaker takes one
    local floor = (mode == 4) and IX.stackMin or nil
    for i, e in ipairs(IX.order) do
        -- (a full stack waits for a real upgrade: nothing equal is bought, so stations stay free)
        if (floor and e.inc > floor) or (not floor and i <= (mode == 4 and 1 or mode)) then b[e.k] = true end
    end
    IX.best = b
end
function IX.readStack() -- the weakest butter in your stack (by its plain income) and whether it is full
    IX.stackAt = now()
    local R = RS:FindFirstChild("Remotes")
    local r = R and R:FindFirstChild("EditStack")
    if not r then return end
    local ok, v = pcall(function() return r:InvokeServer("State", nil) end)
    if not (ok and type(v) == "table" and type(v.state) == "table" and type(v.state.entries) == "table") then return end
    local lo
    for _, e in ipairs(v.state.entries) do
        local i = type(e) == "table" and IX.si and IX.si[tostring(e.name)]
        if type(i) == "table" and type(i.income) == "number" and not i.incomeType and (not lo or i.income < lo) then lo = i.income end
    end
    IX.stackMin = lo
    IX.stackFull = #v.state.entries >= (tonumber(v.state.capacity) or 100)
end
function IX.want(k)
    if (CFG.Best or 0) > 0 and (next(IX.best) or (CFG.Best == 4 and IX.stackMin)) then
        if IX.best[k] then return true end
    elseif CFG.Targets[k] then
        return true
    end
    return CFG.AutoIndex == true and IX.need[k] == true
end
function IX.any()
    return next(CFG.Targets) ~= nil or ((CFG.Best or 0) > 0 and next(IX.best) ~= nil) or (CFG.AutoIndex and next(IX.need) ~= nil)
        or CFG.Best == 4 -- UPGRADES waiting for something better than the stack: a fine state
end
function IX.placed(held)
    local k = key(held)
    IX.placedAt[k], IX.waxing[k] = now(), true
    if IX.need[k] then
        IX.need[k], IX.nNeed, IX.nWax = nil, math.max(0, IX.nNeed - 1), IX.nWax + 1
        note(("INDEX: %s is waxing - it counts once it finishes, not buying it again"):format(prettyOf(k)))
        if IX.on() then task.spawn(pcall, IX.sync, true) end
    end
end
function IX.rulesNow() -- the game's Auto Roll choices for what is wanted right now
    local bt, cr = {}, {}
    for k, n in pairs(IX.roll or {}) do if IX.want(k) then bt[n] = true end end
    -- on a campfire log nobody can walk to the crate stand: a crate landing there stops the Auto Roll until the
    -- fire is out (Dec 24: 7:00:18 to 7:08, every hour). So crates are rolled past while seated; the best butter
    -- still stops it. Off: getgenv().SAB_CAMP_CRATES = true.
    local g = type(getgenv) == "function" and getgenv() or _G
    local seated = CFG.Campfire and next(bt) ~= nil and g.SAB_CAMP_CRATES ~= true and CF.seat() ~= nil
    for n, e in pairs((not seated and IX.ci and type(IX.ci.crates) == "table") and IX.ci.crates or {}) do
        if CR.wanted(n) or (type(e) == "table" and type(e.title) == "string" and CR.wanted(e.title)) then cr[n] = true end
    end
    if not next(bt) and not next(cr) then return nil end
    if IX.arm and type(IX.arm.encode) == "function" then
        local ok, s = pcall(IX.arm.encode, { rarities = {}, butters = bt, crates = cr, index = false })
        if ok and type(s) == "string" then return s end
    end
    local function list(t) local o = {} for n in pairs(t) do o[#o + 1] = n end table.sort(o) return table.concat(o, ",") end
    local s = "adv:"
    if next(bt) then s = s .. ";butters:" .. list(bt) end
    if next(cr) then s = s .. ";crates:" .. list(cr) end
    return s
end
function IX.canon(s) -- same choices in any order compare equal
    local t = {}
    for part in tostring(s or ""):gmatch("[^;]+") do
        local head, rest = part:match("^(%a+):(.*)$")
        if not head then head, rest = "r", part:gsub("^adv:", "") end
        for x in rest:gmatch("[^,]+") do t[#t + 1] = head .. "=" .. x end
    end
    table.sort(t)
    return table.concat(t, "|")
end
function IX.sync(force)
    if plr:GetAttribute("AutoRoll") ~= true then return end -- no Auto Roll pass: nothing to set
    if now() < (IX.pauseUntil or 0) then return end
    local s = IX.rulesNow()
    if not s or #s > 1900 then return end
    if IX.canon(plr:GetAttribute("AutoRollRules")) == IX.canon(s) then IX.fails = 0 return end
    if not force and now() - IX.sentAt < 4 then return end
    local R = RS:FindFirstChild("Remotes")
    local r = R and R:FindFirstChild("AutoRollAction")
    if not r then return end
    IX.fails = IX.fails + 1
    if IX.fails > 4 then
        IX.fails, IX.pauseUntil = 0, now() + 300
        note("the game did not take the Auto Roll choices - trying again in 5 min")
        return
    end
    IX.sentAt = now()
    AR.replaying = true
    pcall(function() r:FireServer("Rules", s) end)
    AR.replaying = false
    CFG.ARrules = s
    local nb, nc = 0, 0
    for x in (s:match("butters:([^;]*)") or ""):gmatch("[^,]+") do nb = nb + 1 end
    for x in (s:match("crates:([^;]*)") or ""):gmatch("[^,]+") do nc = nc + 1 end
    local tag = nb .. "/" .. nc
    if IX.told ~= tag then IX.told = tag note(("auto roll now stops on %d butters and %d crates"):format(nb, nc)) end
end
function IX.tick()
    if not IX.mods() then IX.msg = "index: the game's butter list cannot be read" return end
    if now() - IX.discAt > 30 then IX.fetch() end
    IX.scanWax()
    if CFG.Best == 4 and now() - (IX.stackAt or -100) > 60 then IX.readStack() end
    IX.compute()
    if IX.on() then IX.sync(false) end
    local parts = {}
    if CFG.AutoIndex then
        parts[#parts + 1] = not IX.disc and "index: reading..." or (IX.nNeed + IX.nWax == 0 and "index: complete"
            or ("index: %d to get, %d waxing"):format(IX.nNeed, IX.nWax))
    end
    if CFG.Best == 4 then
        local n = 0 for _ in pairs(IX.best) do n = n + 1 end
        parts[#parts + 1] = n == 0 and "upgrades: none better than your stack - stations kept free"
            or ("upgrades: %d butter%s"):format(n, n == 1 and "" or "s")
    elseif (CFG.Best or 0) > 0 and IX.order[1] then parts[#parts + 1] = "best: " .. prettyOf(IX.order[1].k) end
    if CFG.BestCrate and IX.bestCrateName then parts[#parts + 1] = "crate: " .. IX.bestCrateName:gsub("(%l)(%u)", "%1 %2") end
    if SH.got > 0 then parts[#parts + 1] = "shower: " .. SH.got end
    IX.msg = #parts > 0 and table.concat(parts, " | ") or "index / best: off"
end
IX.heard = {}
IX.feed = {}
function IX.feedAdd(s)
    IX.feed[#IX.feed + 1] = os.date("%H:%M ") .. s
    if #IX.feed > 40 then table.remove(IX.feed, 1) end
end
function IX.admin(kind, name, d) -- the AdminShow remote: ("Effect", name, data), ("Say", text), ...
    if kind ~= "Effect" then
        IX.feedAdd(tostring(kind) .. (name ~= nil and (": " .. tostring(name):sub(1, 80)) or ""))
        return
    end
    if name ~= "ShowerTaken" and name ~= "GoalPoint" then IX.feedAdd(tostring(name)) end
    if name == "Shower" then SH.add(d) return end
    if name == "ShowerTaken" then SH.gone(d) return end
    if name == "ShowerClear" then SH.drops = {} return end
    if name == "WaxGlow" then
        local t = type(d) == "table" and tonumber(d.SnapAt)
        if t then
            IX.snapAt = t
            note(("ADMIN: every wax finishes in %ds%s"):format(math.floor(t - PX.srv()),
                (CFG.SnapGlaze ~= false and CFG.Teams and CFG.TeamGlaze ~= "") and " - glaze team on for it" or ""))
        end
        return
    end
    name = tostring(name)
    evlog("Admin " .. name)
    if name ~= "GoalPoint" and now() - (IX.heard[name] or -100) > 30 then
        IX.heard[name] = now()
        note("ADMIN: " .. name)
    end
end
-- ---- admin shower: butters fall, land, pop into pieces; standing on a piece takes it (server-side)
SH.drops, SH.tried, SH.got, SH.miss = {}, {}, 0, 0
function SH.add(d)
    if type(d) ~= "table" or type(d.Pieces) ~= "table" then return end
    for _, p in pairs(d.Pieces) do
        if type(p) == "table" and p.Id ~= nil and p.Position ~= nil then
            SH.drops[p.Id] = { id = p.Id, butter = tostring(p.Butter or "?"), rar = tostring(p.Rarity or "?"), star = p.Star == true,
                pos = p.Position, opens = tonumber(p.OpensAt) or 0, ends = tonumber(p.ExpiresAt) or 0 }
        end
    end
end
function SH.gone(d)
    if type(d) ~= "table" or d.Id == nil then return end
    SH.drops[d.Id] = nil
    if tonumber(d.UserId) == PX.uid then SH.mine = d.Id end
end
function SH.pick()
    local t = PX.srv()
    local best, bs
    for id, p in pairs(SH.drops) do
        if t >= p.ends - 0.3 then
            SH.drops[id] = nil
        elseif t >= p.opens - 0.2 and (SH.tried[id] or 0) < 3 then
            local sc = (isTarget(p.butter) and 1e6 or 0) + (p.star and 1e5 or 0) + IX.rank(p.rar) * 100 - (p.ends - t)
            if not best or sc > bs then best, bs = p, sc end
        end
    end
    return best
end
function SH.due()
    return CFG.Shower and S.running and next(SH.drops) ~= nil and not carriedName() and SH.pick() ~= nil
end
function SH.grab()
    local p, c = SH.pick(), char()
    if not (p and c) then return end
    SH.tried[p.id] = (SH.tried[p.id] or 0) + 1
    if PF.hold then pcall(PF.unpin, true) end
    teleport(c, p.pos + Vector3.new(0, hipH(c) + 0.5, 0))
    waitFor(function() return SH.mine == p.id or carriedName() ~= nil or not SH.drops[p.id] end, 1.5)
    if SH.mine == p.id or carriedName() then
        SH.got, SH.drops[p.id] = SH.got + 1, nil
        note(("GRABBED %s [%s]%s from the admin shower"):format(prettyOf(key(p.butter)), p.rar, p.star and " (star)" or ""))
    elseif not SH.drops[p.id] then
        SH.miss = SH.miss + 1 -- someone else got there first
    end
end

---------------------------------------------------------------- decision
local setRunning -- defined below; decide() needs it for the unattended retry
local function decide()
    if S.capHit then
        -- left alone with auto start on, try again now and then instead of staying stopped for ever
        if CFG.AutoStart and now() - (S.capAt or 0) > 300 then
            S.capHit, S.placeFails = false, 0
            note("trying again after being stopped for 5 minutes")
            setRunning(true, true)
        else
            return nil, S.capMsg, "bad"
        end
    end
    if S.busy then return nil, S.busyText, "ok" end
    if not char() then return nil, "waiting for character", "wait" end
    if not S.plot or not S.plot.Parent then
        S.plot, S.padPart, S.sellSpot = findPlot(), nil, nil
        if not S.plot then return nil, "own plot not found yet", "wait" end
    end
    if not IX.any() then
        return nil, "nothing ticked - pick a butter in the BUTTERS tab", "bad"
    end
    local free, total = freeCount()
    local held = carriedName()
    if held then
        local nice = prettyOf(key(held))
        -- a Limited off the main account: held as it is (the team module takes it to the main)
        if IX.isLimited(held) and not IX.limitedHere() then
            return nil, ("holding %s - Limited butters go to %s, never waxed or sold here"):format(nice, CFG.MainAccount), "wait"
        end
        -- on the main a Limited is always kept and waxed, ticked or not
        if not isTarget(held) and not IX.isLimited(held) then -- bought by someone else, gifted, or left over: never wax it
            local why = (EV.gift and key(EV.gift) == key(held) and now() - EV.giftAt < 600) and "gift" or "not ticked"
            if not CFG.SellJunk then return nil, ("holding %s (%s) - selling is off"):format(nice, why), "bad" end
            if S.sellFails >= 3 then
                return nil, ("holding %s (%s) - selling is not working, tap SELL"):format(nice, why), "bad"
            end
            return "sell", ("selling %s (%s)"):format(nice, why), "warn"
        end
        -- NoWax (set by the team module on the main): what it buys goes to the other accounts, so it
        -- is held, never put on this account's own stations (a gift cooldown can be in the way)
        if CFG.NoWax and not (type(CFG.WaxOk) == "table" and CFG.WaxOk[key(held)]) then return nil, ("holding %s - no waxing on this account (it is given away)"):format(nice), "wait" end
        if free < 1 then return nil, ("holding %s - 0 free stations"):format(nice), "wait" end
        if TM.glazeSoon() then return nil, ("holding %s - glaze team is on for a wax that is finishing, placing right after"):format(nice), "wait" end
        return "place", ("waxing %s (%d free)"):format(nice, free), "ok"
    end
    S.holding = false
    -- A crate already waiting on your stand (e.g. it landed before the script started): the game
    -- switches on CrateStand.Spot's CratePrompt while one is there, titled with the crate's name.
    if CFG.Crates and not CRATE.waiting and now() - (CRATE.scanAt or 0) > 1 and now() > (CRATE.quietUntil or 0) then
        CRATE.scanAt = now()
        local stand = S.plot:FindFirstChild("CrateStand")
        if stand then
            for _, d in ipairs(stand:GetDescendants()) do
                if d:IsA("ProximityPrompt") and d.Enabled and safePrompt(d) then
                    local title = d.ObjectText
                    if title == "" then title = deepText(stand, "TitleLabel") or "" end
                    if title ~= "" and CR.wanted(title) then
                        local base = norm(title):gsub("crate$", "")
                        local rar
                        for r in pairs(CAT.members) do if norm(r) == base then rar = r end end
                        CRATE.waiting, CRATE.at, CRATE.title, CRATE.prompt = true, now(), title, d
                        CRATE.data = { name = (title:gsub("%s", "")), rarity = rar, title = title }
                        note(title .. " found waiting on your stand")
                    end
                    break
                end
            end
        end
    end
    -- Crates. One lands on your stand ~2s after it is rolled and waits there, with the pad's Buy
    -- prompt switched off, until someone opens its window. That blocks the roll loop, so deal with it.
    -- only crates ticked in the CRATES tab are touched; any other crate is left for the game to clear
    local cticked = CR.wanted(CRATE.data and CRATE.data.name) or CR.wanted(CRATE.title)
    if CFG.Crates and (CRATE.on or CRATE.waiting) and cticked then
        local title = CRATE.title
        if now() < (CRATE.ignoreUntil or 0) then -- keep saying so; the crate still blocks rolling
            return nil, ("%s - its buttons do not respond to me, press Open yourself"):format(title), "bad"
        end
        if CRATE.on then
            if S.crateFails >= 3 then -- this window is not one we can work: leave it to you
                CRATE.ignoreUntil, S.crateFails = now() + 120, 0
                note("could not press the " .. title .. " buttons 3 times - leaving it to you for 2 min")
                return nil, ("%s window open - press Open yourself"):format(title), "bad"
            end
            if now() - CRATE.lastFail < 8 then
                return nil, ("%s window open - could not press its buttons"):format(title), "bad"
            end
            if CRATE.byYou and now() - CRATE.openedAt < 60 then
                return nil, ("%s window is yours - tap Open or Discard (I step in after %ds)"):format(
                    title, math.ceil(60 - (now() - CRATE.openedAt))), "idle"
            end
            return "cratesmart", ("opening %s"):format(title), "ok"
        end
        if CRATE.at and now() - CRATE.at > CRATE.GIVEUP then -- 10 min of tries: it blocks every roll, let it go
            return "cratedrop", ("%s could not be opened for %d min - discarding it so rolling goes on"):format(title,
                math.floor(CRATE.GIVEUP / 60)), "bad"
        end
        if CRATE.summonFails >= 3 then
            if now() - CRATE.lastFail < 45 then
                return nil, ("%s waiting - could not open it (trying again in %ds)"):format(title,
                    math.ceil(45 - (now() - CRATE.lastFail))), "bad"
            end
            CRATE.summonFails, CRATE.nearFails, CRATE.prompt = 0, 0, nil -- start over by itself
            note("trying the " .. title .. " again")
        end
        if now() - CRATE.lastFail < 8 then
            return nil, ("%s waiting - retrying shortly"):format(title), "wait"
        end
        return "cratesmart", ("%s waiting - opening it%s"):format(title,
            (CRATE.learned and CRATE.learned.mode ~= "window") and " directly" or ""), "ok"
    end
    if (CRATE.on or CRATE.waiting) and not cticked then
        local tag = CRATE.title .. tostring(CRATE.rolledAt)
        if CRATE.told ~= tag then
            CRATE.told = tag
            note(CRATE.title .. " is not ticked - leaving it to the game")
        end
    end
    if CRATE.rolled and not CRATE.waiting and now() - CRATE.rolledAt < 6 and CR.wanted(CRATE.rolled) then
        return nil, CRATE.rolled .. " rolled - waiting for it to land", "wait"
    end
    if free < 1 then
        S.matchSince = nil
        return nil, ("0 free stations (%d/%d busy) - waiting for wax"):format(total, total), "wait"
    end
    local bp = buyPrompt()
    if not bp then return nil, "BuyPrompt of RolledSquishyPlaceHolder missing", "bad" end
    local pcr = padInfo()
    if pcr and isCrateName(pcr.name) then
        S.matchSince = nil
        if not CFG.Crates then return nil, ("%s on the pad - crate opening is off"):format(pcr.name), "idle" end
        if now() - CRATE.lastFail < 8 then return nil, ("%s on the pad - could not open it"):format(pcr.name), "bad" end
        -- it shows on the pad a moment before it lands on the stand; until the stand has it there is
        -- nothing to press, and that is not a failure (the v26 overnight stall counted these)
        if not findCratePrompt() then return nil, ("%s rolled - waiting for it to land on the stand"):format(pcr.name), "wait" end
        return "cratewin", ("%s on the pad - opening its window"):format(pcr.name), "ok"
    end
    local id = identity()
    if id.state ~= "match" then
        S.matchSince = nil
        if id.state == "skip" and not bp.Enabled then return nil, id.text .. " (sold out)", "idle" end
        return nil, id.text, id.level
    end
    if not bp.Enabled then S.matchSince = nil return nil, "target on pad but Buy is off", "wait" end
    local t = now()
    if t < S.noCashUntil then
        local have, price = cashShort()
        if have then return nil, ("cash short: have $%s, price ~$%s"):format(fmt(have), fmt(price)), "bad" end
        return nil, (cashShort() and "cash short - have $%s, retry in %ds" or "buy did not go through - have $%s, again in %ds"):format(
            fmt(cash()), math.ceil(S.noCashUntil - t)), cashShort() and "bad" or "wait"
    end
    if t - S.lastBuyAt < CFG.BuyGap then return nil, "cooldown after last buy", "wait" end
    do -- not even a first try without the money
        local have, price = cashShort()
        if have then
            S.noCashUntil = t + 8
            return nil, ("cash short: have $%s, price %s - not buying"):format(fmt(have), price == math.huge and "unreadable" or ("~$" .. fmt(price))), "bad"
        end
    end
    S.matchSince = S.matchSince or t
    local w = t - S.matchSince
    if w < CFG.Confirm then return nil, ("confirming %s (%.2fs)"):format(id.shown, w), "ok" end
    return "buy", ("buying %s via %s"):format(id.shown, id.src), "ok"
end
-- ---- ghost: out of sight
-- Only your position reaches the other players (your client owns your character's physics), so this
-- is what can be hidden. Between jobs the character waits inside the solid ground under your base
-- (the map's 500-stud baseplate, whatever floor your plot is on: "under the floor" left you hanging
-- in the air under raised floors). Helps are sent from INSIDE the waxing butter: its solid 24x6x6
-- body hides a whole character and its middle is 0 studs from the station (measured Nov 19).
-- Name tags (VipTag, ClanTag), the leaderboard and the name over your head are the server's and each
-- viewer's own: hiding them here would only hide them on your screen. Your camera goes under too.
PF.DEPTH = 11
function PF.pinTick() -- every frame: hold the pin, no collisions while under
    local cf = PF.hold
    if not cf then return end
    local c = plr.Character
    local hrp = c and c:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    hrp.CFrame = cf
    hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
    for _, d in ipairs(c:GetChildren()) do
        if d:IsA("BasePart") and d.CanCollide then PF.noclip[d] = true d.CanCollide = false end
    end
end
PF.noclip = setmetatable({}, { __mode = "k" })
function PF.pin(cf, surface)
    PF.hold = cf
    if surface then PF.surface = surface end
end
function PF.unpin(stay) -- back to the surface spot it went under from (stay: leave it where it is)
    if not PF.hold then return end
    PF.hold = nil
    for d in pairs(PF.noclip) do pcall(function() if d.Parent then d.CanCollide = true end end) end
    PF.noclip = setmetatable({}, { __mode = "k" })
    local c = char()
    if c and PF.surface and not stay then
        teleport(c, PF.surface.Position, PF.surface.Position + PF.surface.LookVector)
        nap(0.1)
    end
end
-- Home for a ghost: always the same spot, beside your own pad on the ground (seen live: parking
-- under wherever it last stood once left it hanging under a neighbour's raised deck, in plain view)
function PF.home()
    local h, c = S.plot and S.plot:FindFirstChild("RolledSquishyPlaceHolder"), char()
    if not (h and h:IsA("BasePart") and c) then return nil end
    local pc = plateCenter() or h.Position
    local d = Vector3.new(pc.X - h.Position.X, 0, pc.Z - h.Position.Z)
    d = d.Magnitude > 0.1 and d.Unit or Vector3.new(0, 0, 1)
    local p = h.Position + d * 6
    local g = groundPos(p.X, h.Position.Y, p.Z, { h })
    return CFrame.new(p.X, (g and g.Y or h.Position.Y) + hipH(c), p.Z)
end
function PF.ground(x, y, z) -- top of the LAST solid straight down (the map's ground, not a floor or deck)
    local list, last = { plr.Character }, nil
    for _ = 1, 12 do
        local rp = RaycastParams.new()
        rp.FilterType = Enum.RaycastFilterType.Exclude
        rp.FilterDescendantsInstances = list
        local r = WS:Raycast(Vector3.new(x, y, z), Vector3.new(0, -2000, 0), rp)
        if not r then break end
        last, y = r, r.Position.Y - 0.05
        list[#list + 1] = r.Instance
    end
    return last and last.Position.Y
end
function PF.parkHome()
    local hm = PF.home()
    if not hm then return false end
    local p = hm.Position
    local g = PF.ground(p.X, p.Y + 300, p.Z) or (p.Y - 3)
    PF.pin(CFrame.new(p.X, g - 8, p.Z), hm) -- inside the ground under your base
    return true
end
-- three settings, one button: OFF (plain teleports, you can walk around), HELPS (helps are sent from
-- inside the butter, then you are put back where you were), FULL (also waits inside the ground)
PF.GHOST = { [0] = { "GHOST: OFF", "G: OFF" }, { "GHOST: HELPS ONLY", "G: HELP" }, { "GHOST: FULL", "G: FULL" } }
function PF.ghostMode() return CFG.Ghost and 2 or (CFG.GhostHelps and 1 or 0) end
function PF.setGhost(m)
    CFG.Ghost, CFG.GhostHelps = m == 2, m == 1
    if m < 2 then -- come up from the ground (after the job in hand, if any)
        task.spawn(function()
            while S.busy do nap(0.1) end
            if PF.ghostMode() < 2 and PF.hold and not HX.home then pcall(PF.unpin) end
        end)
    end
    PF.paintGhost()
    note("ghost: " .. PF.GHOST[m][1]:sub(8):lower())
end
function PF.cycleGhost() PF.setGhost((PF.ghostMode() + 1) % 3) end
function PF.parkTick() -- called by the main loop when the farm is idle
    if not (CFG.Ghost and S.running) or PF.hold or S.busy then return end
    local c = char()
    if not c or CF.seat() then return end -- seated at the campfire: stay on the log
    PF.parkHome()
end

-- ---- the event campfire
-- While a weather event runs the server puts a campfire with 6 log seats near spawn (NightSeats).
-- Sitting on one (its prompt) gives +50% cash for every camper by the fire, you included
-- (CampfireBoost; 4 campers = +200%, seen Nov 19; 5 = +250% on Nov 22).
-- Nov 22: the logs are plain Parts now, run by the game's SitService: a taken log has the attribute
-- Occupant = that player's UserId (you: SitServiceSeated = true), and the seat HOLDS you - a teleport
-- snaps straight back. So while seated, jobs that need walking wait (the money waits in the
-- collector; pets, wishes and teams go on), and the crate give-up clock stops. Far from spawn the logs
-- are not loaded on the phone at all (streaming): the farm walks over to load them first.
CF.n, CF.fails, CF.nextAt, CF.msg, CF.lost = 0, 0, 0, "no campfire right now", 0
function CF.uid() local ok, id = pcall(function() return plr.UserId end) return ok and id or 0 end
function CF.seat()
    local ns = WS:FindFirstChild("NightSeats")
    if ns then
        for _, st in ipairs(ns:GetChildren()) do
            if st.Name == "LogSeat" and st:GetAttribute("Occupant") == CF.uid() then return st end
        end
    end
    local c = plr.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    local sp = h and h.SeatPart
    return (sp and sp.Name == "LogSeat") and sp or nil
end
function CF.logs() -- the log seats loaded on this phone: all, and the free ones
    local ns = WS:FindFirstChild("NightSeats")
    local all, free = {}, {}
    for _, st in ipairs(ns and ns:GetChildren() or {}) do
        local p = st.Name == "LogSeat" and st:FindFirstChildOfClass("ProximityPrompt")
        if p then
            all[#all + 1] = st
            local occ = st:GetAttribute("Occupant")
            local taken = (occ ~= nil and occ ~= 0 and occ ~= "") or (st:IsA("Seat") and st.Occupant ~= nil)
            if not taken and p.Enabled then free[#free + 1] = { st = st, p = p } end
        end
    end
    return all, free
end
function CF.due()
    if not (CFG.Campfire and S.running) or now() < CF.nextAt then return false end
    local ns = WS:FindFirstChild("NightSeats")
    if not ns then
        if CF.wasOn then CF.wasOn, CF.fails, CF.lost = false, 0, 0 end
        CF.msg = "no campfire now (weather events)"
        return false
    end
    CF.wasOn = true
    if CF.seat() then
        CF.sitAt = CF.sitAt or now()
        CF.msg = ("at the campfire: +%s%% cash (jobs that walk wait)"):format(tostring(plr:GetAttribute("CampfireBoost") or "?"))
        return false
    end
    if CF.sitAt then -- we were sitting and are not any more
        CF.lost, CF.sitAt = CF.lost + 1, nil
        if CF.lost >= 4 then
            CF.nextAt, CF.msg = now() + 600, "kept losing the seat - leaving the campfire for 10 min"
            note(CF.msg)
            return false
        end
    end
    return true
end
function CF.sit()
    local ns, c = WS:FindFirstChild("NightSeats"), char()
    if not ns or not c then return end
    local all, free = CF.logs()
    if #all == 0 then -- not loaded on this phone (too far from spawn): go over so they stream in
        local fire = WS:FindFirstChild("NightCampfire")
        local okP, fp = pcall(function() return fire:GetPivot().Position end)
        if not okP then CF.nextAt, CF.msg = now() + 10, "the campfire is not loaded yet" return end
        PF.unpin(true)
        pcall(function() plr:RequestStreamAroundAsync(fp, 3) end)
        teleport(c, fp + Vector3.new(0, 3, 9), fp)
        waitFor(function() all, free = CF.logs() return #all > 0 end, 6)
        if #all == 0 then CF.nextAt, CF.msg = now() + 15, "the campfire's logs did not load - trying again soon" return end
    end
    local pos = c.HumanoidRootPart.Position
    if #free == 0 then CF.nextAt, CF.msg = now() + 10, "the campfire is full - waiting for a log" return end
    table.sort(free, function(a, b) return (a.st.Position - pos).Magnitude < (b.st.Position - pos).Magnitude end)
    local st, p = free[1].st, free[1].p
    PF.unpin(true)
    local cf = st:IsA("BasePart") and st.CFrame or CFrame.new(st:GetPivot().Position)
    teleport(c, cf.Position + cf.LookVector * 2 + Vector3.new(0, 2.5, 0), cf.Position)
    nap(0.25)
    local ok = activate(p, function() return CF.seat() ~= nil end)
    if not ok then -- prompt did nothing: sit down on it directly
        teleport(c, cf.Position + Vector3.new(0, 2, 0), cf.Position + cf.LookVector)
        waitFor(function() return CF.seat() ~= nil end, 1.5)
    end
    if CF.seat() then
        CF.n, CF.fails, CF.sitAt = CF.n + 1, 0, now()
        note(("SAT at the campfire (+%s%% cash)"):format(tostring(plr:GetAttribute("CampfireBoost") or "?")))
    else
        CF.fails = CF.fails + 1
        CF.nextAt = now() + (CF.fails >= 3 and 60 or 5)
        CF.msg = "could not sit at the campfire" .. (CF.fails >= 3 and " - trying again in a minute" or "")
        if CF.fails <= 3 then note(CF.msg) end
    end
end

-- ---- quests: guild tasks and the event's season pass quests
-- Read Nov 19. Guild tasks (ClanRequest "state" -> data.tasks.list) count by themselves and need no claim.
-- Event quests (<Event>Action "state" -> quests, while live) are claimed one by one ("claimQuest", id)
-- plus the day's bonus ("claimBonus"); the pass's own rank rewards are never touched. The farm's own
-- work already covers buy / wax / stack / help / rare quests. What it does extra:
--   pull  "Pull the lever N times": Auto Roll's pulls do not count, so Auto Roll is paused, the farm
--         pulls the lever itself (the game's own lever prompt), one pull at a time between its own
--         jobs, and switches Auto Roll back on when the quests are done. A butter the game would ask
--         about ("Roll away your ...?") is never rolled away: the pulling stops for 10 min instead.
--   collect  "Collect your cash N times": collects every 15 s while such a quest is open.
QX.msg, QX.nextAt, QX.at, QX.pulls, QX.claims, QX.pullLeft, QX.collectLeft, QX.events = "", 0, 0, 0, 0, 0, 0, {}
function QX.refresh()
    QX.at = now()
    local R = RS:FindFirstChild("Remotes")
    if not R then return end
    local pull, coll, open = 0, 0, {}
    local ok, st = pcall(function() return R.ClanRequest:InvokeServer("state") end)
    -- the reply is { ok, data = { tasks = ... } } (seen Nov 26; the bare { tasks } form is read too)
    if ok and type(st) == "table" and type(st.data) == "table" then st = st.data end
    local tk = ok and type(st) == "table" and st.tasks
    for _, q in ipairs(tk and tk.list or {}) do
        if not q.done and q.kind == "pull" then pull = math.max(pull, (q.goal or 0) - (q.progress or 0)) end
        if not q.done then open[#open + 1] = ("%s %d/%d"):format(tostring(q.text), q.progress or 0, q.goal or 0) end
    end
    QX.events = {}
    for _, r in ipairs(R:GetChildren()) do
        if r:IsA("RemoteFunction") and r.Name:match("^%u%a+Action$") and r.Name ~= "CrateAction" and r.Name ~= "AutoRollAction" then
            local ok2, v = pcall(function() return r:InvokeServer("state") end)
            if ok2 and type(v) == "table" and v.live == true and type(v.quests) == "table" then
                QX.events[#QX.events + 1] = { r = r, st = v }
                for _, q in ipairs(v.quests) do
                    if not q.done and q.kind == "pull" then pull = math.max(pull, (q.goal or 0) - (q.progress or 0)) end
                    if not q.done and q.kind == "collect" then coll = math.max(coll, (q.goal or 0) - (q.progress or 0)) end
                    if not q.done then open[#open + 1] = ("%s %d/%d"):format(tostring(q.text), q.progress or 0, q.goal or 0) end
                end
            end
        end
    end
    QX.pullLeft, QX.collectLeft = pull, coll
    QX.msg = #open > 0 and ("open: " .. table.concat(open, ", ")) or "all quests done for today"
end
function QX.claim() -- finished event quests and the day's bonus: the same calls as the game's CLAIM buttons
    for _, e in ipairs(QX.events) do
        local name = e.r.Name:gsub("Action$", "")
        for _, q in ipairs(e.st.quests) do
            if q.done and not q.claimed then
                local ok, v = pcall(function() return e.r:InvokeServer("claimQuest", q.id) end)
                if ok and not (type(v) == "table" and v.ok == false) then
                    QX.claims = QX.claims + 1
                    note(("CLAIMED %s quest: %s (+%s)"):format(name, tostring(q.text), tostring(q.points or q.treats or "?")))
                end
                nap(0.4)
            end
        end
        if e.st.bonusReady == true then
            local ok = pcall(function() return e.r:InvokeServer("claimBonus") end)
            if ok then note(("CLAIMED %s daily quest bonus"):format(name)) end
            nap(0.4)
        end
    end
end
function QX.tick() -- every few seconds from the main loop
    if not (CFG.Quests and S.running) then
        if QX.arPaused then QX.resume("quests switched off") end
        return
    end
    if now() - QX.at < (QX.pullLeft > 0 and 20 or 90) then return end
    QX.refresh()
    pcall(QX.claim)
    if QX.pullLeft <= 0 and QX.arPaused then QX.resume("lever quests done") end
end
function QX.pullDue()
    return CFG.Quests and S.running and QX.pullLeft > 0 and now() >= QX.nextAt and not AR.busy
end
function QX.lever()
    local lv = S.plot and S.plot:FindFirstChild("Lever")
    local w = lv and lv:FindFirstChild("Wheel")
    return w and w:FindFirstChildWhichIsA("ProximityPrompt"), w
end
function QX.resume(why) -- Auto Roll back the way it was
    QX.arPaused = false
    if QX.arWas then
        QX.arWas = false
        CFG.AutoRoll = true
        task.spawn(AR.apply, why)
    end
end
function QX.pull()
    local p, w = QX.lever()
    if not p or not w or not w:IsA("BasePart") then QX.nextAt, QX.msg = now() + 300, "your lever was not found" return end
    if not QX.arPaused then
        QX.arPaused = true
        QX.arWas = CFG.AutoRoll
        if CFG.AutoRoll then
            CFG.AutoRoll = false -- so nothing switches it back on meanwhile
            AR.apply("pulling the lever for a quest", true)
            if AR.isOn() then QX.nextAt = now() + 30 return end
        end
        note(("QUEST: pulling the lever %d times (Auto Roll's own pulls do not count)"):format(QX.pullLeft))
    end
    if not p.Enabled then QX.nextAt = now() + 1 return end
    standNear(w, p)
    QX.asked = nil
    -- the executor's own trigger first: a held prompt does not register in a Roblox window that is
    -- not in front (PC, several accounts - seen Nov 25), the trigger always does; holding is the fallback
    if not (type(fireproximityprompt) == "function" and pcall(fireproximityprompt, p)) then holdFire(p) end
    QX.pulls = QX.pulls + 1
    QX.pullLeft = QX.pullLeft - 1 -- the next refresh corrects it
    nap(0.6)
    if QX.asked then
        QX.nextAt = now() + 600
        note(("QUEST: the game asks before rolling away your %s - not pulling for 10 min"):format(tostring(QX.asked)))
        QX.resume("a butter the game wants kept is on the pad")
        return
    end
    QX.nextAt = now() + 2.5 -- give the roll time to land and the farm a look at it
    if QX.pullLeft <= 0 then QX.at = 0 end -- check the quests again straight away
end

-- ---- helping other players' waxes
-- The game's own Help button (ClanHandler.Prompts) sends ClanRequest("help", owner, station). The
-- server only takes it from someone standing at the station ("Walk up to the wax station to help!",
-- range 18 studs, tested Nov 18), so the farm steps next to one wax at a time, between its own jobs,
-- and goes back where it was when none is left. A help takes 10% of their wax's full time off. The
-- game's rules for its Help prompt are kept: long waxes only, not one you helped, under 6 helpers,
-- over a minute left, not their 30% cap (PourFull), and not someone who turned helping off.
-- Guildmates' "Need help with a wax" calls are answered with the game's own callHelp, from anywhere.
HX.skip, HX.skipN, HX.n, HX.calls, HX.fails, HX.nextAt, HX.msg, HX.tries = {}, 0, 0, 0, 0, 0, "off", {}
function HX.can(st, t)
    local o = st:GetAttribute("PourOwner")
    if type(o) ~= "number" or o == PX.uid or not st:GetAttribute("HasSquishy") then return false end
    if st:GetAttribute("PourLong") ~= true or st:GetAttribute("PourFull") == true then return false end
    local id = st:GetAttribute("PourId")
    if id == nil or HX.skip[id] then return false end
    local hs, n, me = st:GetAttribute("Helpers"), 0, tostring(PX.uid)
    if type(hs) == "string" then
        for u in hs:gmatch("[^,%s]+") do
            n = n + 1
            if u == me then return false end
        end
    end
    if n >= 6 then return false end
    local left = TM.left(st)
    if not left then
        local e = tonumber(st:GetAttribute("PourEnd"))
        left = e and (e - t)
    end
    if not left or left <= 75 then return false end
    local p = game:GetService("Players"):GetPlayerByUserId(o)
    if not p or p:GetAttribute("WaxHelpOff") == true then return false end
    return true, p, id
end
function HX.list()
    local out, t = {}, PX.srv()
    local plots = WS:FindFirstChild("Plots")
    for _, plot in ipairs(plots and plots:GetChildren() or {}) do
        local ws = plot ~= S.plot and plot:FindFirstChild("WaxStations")
        for _, st in ipairs(ws and ws:GetChildren() or {}) do
            local ok, p, id = HX.can(st, t)
            local ph = ok and st:FindFirstChild("SquishyPlaceHolder")
            if ph and ph:IsA("BasePart") then out[#out + 1] = { st = st, p = p, id = id, part = ph } end
        end
    end
    return out
end
function HX.due() -- (not while memory is high: each help visit loads that whole base onto the device)
    -- the pause sits at 72% of the rejoin limit: 900 MB with the phone's 1250, higher on a PC
    local cap = (CFG.MemLimit or 0) > 0 and math.floor(CFG.MemLimit * 0.72) or 900
    if CFG.Help and S.running and now() >= HX.nextAt and (PF.mem or 0) > cap then
        HX.nextAt, HX.msg = now() + 30, ("paused - memory %d MB > %d MB (helps load other bases)"):format(PF.mem, cap)
        return false
    end
    return CFG.Help and S.running and now() >= HX.nextAt
end
function HX.skipIt(id, why)
    HX.skip[id], HX.skipN = why, HX.skipN + 1
    if HX.skipN > 600 then HX.skip, HX.skipN, HX.tries = { [id] = why }, 1, {} end
end
function HX.goHome()
    local c, h = char(), HX.home
    HX.home = nil
    if not (c and h) then return end -- no round was running: stay where you are (under or up)
    if CFG.Ghost and not CF.seat() then -- straight back under home, never up at their base
        PF.unpin(true)
        if not PF.parkHome() then pcall(teleport, c, h.Position, h.Position + h.LookVector) end
    elseif PF.hold or (c.HumanoidRootPart.Position - h.Position).Magnitude > 20 then
        PF.unpin(true)
        pcall(teleport, c, h.Position, h.Position + h.LookVector)
    end
end
function HX.step()
    local list, c = HX.list(), char()
    if #list == 0 or not c then
        HX.nextAt = now() + 15
        HX.msg = ("helped %d waxes here%s | none to help right now"):format(HX.n, HX.calls > 0 and (", " .. HX.calls .. " for the guild") or "")
        HX.goHome()
        return
    end
    local hrp = c.HumanoidRootPart
    local pos = hrp.Position
    table.sort(list, function(a, b) return (a.part.Position - pos).Magnitude < (b.part.Position - pos).Magnitude end)
    local w = list[1]
    HX.home = HX.home or (PF.hold and PF.surface) or hrp.CFrame -- where to go back to when the round is done
    local ph = w.part
    local mid = (ph.Position + w.st:GetPivot().Position) / 2 -- between the butter and the station's own centre
    local tries = HX.tries[w.id] or 0
    if (CFG.Ghost or CFG.GhostHelps) and tries == 0 and not CF.seat() then
        PF.pin(ph.CFrame, HX.home) -- inside their butter: hidden, and right at the station
    else
        PF.unpin(true)
        local g = tries == 0 and groundPos(mid.X, ph.Position.Y, mid.Z, { ph })
        if g and math.abs(g.Y - ph.Position.Y) < 8 then
            teleport(c, Vector3.new(mid.X, g.Y + hipH(c), mid.Z), ph.Position)
        else
            teleport(c, ph.Position + Vector3.new(0, ph.Size.Y / 2 + 3, 0), mid) -- on top of it: always in reach
        end
    end
    nap(0.3)
    local r = RS:FindFirstChild("Remotes")
    r = r and r:FindFirstChild("ClanRequest")
    if not r then HX.nextAt, HX.msg = now() + 60, "the game's help remote is missing" return end
    local ok, v = pcall(function() return r:InvokeServer("help", w.st:GetAttribute("PourOwner"), tonumber(w.st.Name)) end)
    if ok and type(v) == "table" and v.ok then
        HX.n, HX.fails = HX.n + 1, 0
        HX.skipIt(w.id, "helped")
        note(("HELPED %s's wax (station %s)"):format(w.p.DisplayName, w.st.Name))
        HX.msg = ("helped %d waxes here%s"):format(HX.n, HX.calls > 0 and (", " .. HX.calls .. " for the guild") or "")
    elseif ok and type(v) == "table" and tostring(v.reason or ""):lower():find("walk up", 1, true) and tries < 2 then
        HX.tries[w.id] = tries + 1 -- too far after all: next try from closer (on top of it)
        HX.nextAt = now() + 0.3
    elseif ok and type(v) == "table" and tostring(v.reason or ""):lower():find("moment", 1, true) then
        -- "One moment!": the server's pace limit (about one help a second and a half, seen live). Not
        -- a no for this wax: wait a little and ask again
        HX.waits = (HX.waits or 0) + 1
        HX.nextAt = now() + 1.6
    else
        local why = (ok and type(v) == "table" and tostring(v.reason or "refused")) or ("error: " .. tostring(v))
        HX.skipIt(w.id, why)
        HX.fails = HX.fails + 1
        if HX.fails <= 3 then note(("help refused for %s's wax: %s"):format(w.p.DisplayName, why)) end
        if HX.fails >= 5 then -- something is off: wait a minute, go home
            HX.fails, HX.nextAt, HX.msg = 0, now() + 60, "the server keeps refusing helps - trying again in a minute"
            HX.goHome()
        end
    end
    HX.nextAt = math.max(HX.nextAt, now() + 1.2)
end
function HX.onCall(c) -- ClanEvent("call", { p = preset, u = userId, n = name, ... })
    if not CFG.HelpGuild or type(c) ~= "table" or c.p ~= "help" or c.mine or c.u == PX.uid or not c.u then return end
    task.delay(1 + math.random() * 2, function()
        if not (S.alive and CFG.HelpGuild) then return end
        local r = RS:FindFirstChild("Remotes")
        r = r and r:FindFirstChild("ClanRequest")
        if not r then return end
        local ok, v = pcall(function() return r:InvokeServer("callHelp", c.u) end)
        local who = tostring(c.n or c.un or c.u)
        if ok and type(v) == "table" and v.ok then
            HX.calls = HX.calls + 1
            note(("HELPED guildmate %s's wax from here (their call)"):format(who))
        else
            note(("guild call from %s: %s"):format(who, (ok and type(v) == "table" and tostring(v.reason or "refused")) or tostring(v)))
        end
    end)
end
local function runAction(label, fn, ...)
    if S.busy then return end
    S.busy, S.busyText = true, label
    if PF.hold and fn ~= HX.step then pcall(PF.unpin) end -- up to the surface first: jobs need you there
    local my = S.gen
    local ok, e = pcall(fn, ...)
    if S.gen ~= my then return end -- (this job hung and the loop was started again without it)
    S.busy, S.busyText = false, ""
    if not ok and e ~= KILLED then note("ERR " .. tostring(e)) end
end
local function step()
    if CFG.Campfire and CF.seat() then -- the log holds you: walking jobs wait, the crate clock stops
        if CRATE.at and CF.tickAt then CRATE.at = CRATE.at + (now() - CF.tickAt) end
        CF.tickAt = now()
        CF.due() -- (keeps its message fresh)
        S.reason, S.level = CF.msg, "ok"
        return
    end
    CF.tickAt = nil
    local act, txt, lvl = decide()
    S.reason, S.level = txt, lvl
    if act == "place" then runAction("waxing...", TM.place)
    elseif act == "crate" then runAction("opening crate...", doCrate, true)
    elseif act == "cratesmart" then runAction("opening crate...", CRATE.smart)
    elseif act == "cratewin" then runAction("opening the crate window...", summonCrate)
    elseif act == "nocrate" then runAction("discarding crate...", doCrate, false)
    elseif act == "cratedrop" then runAction("discarding a crate that would not open...", CRATE.drop)
    elseif act == "sell" then runAction("selling...", doSell)
    elseif act == "buy" then runAction("buying...", doBuy, false)
    elseif not act and not S.matchSince and SH.due() then
        runAction("grabbing a butter from the admin shower...", SH.grab)
    elseif not act and not S.matchSince and CF.due() then
        runAction("sitting at the campfire...", CF.sit)
    elseif not act and not S.matchSince and QX.pullDue() and not carriedName() and not (padInfo() and isTarget(padInfo().name)) then
        runAction("pulling the lever for a quest...", QX.pull)
    elseif CFG.Collect and not S.matchSince and now() - S.lastCollect >= (QX.collectLeft > 0 and CFG.Quests and math.min(CFG.Every, 15) or CFG.Every) then
        runAction("collecting money...", doCollect)
    elseif not act and not S.matchSince and HX.due() then
        runAction("helping a wax...", HX.step) -- only when the farm has nothing of its own to do
    elseif HX.home and not CFG.Help then
        runAction("coming back...", HX.goHome) -- HELP was switched off mid-round
    elseif not S.busy then
        PF.parkTick()
    end
end
function setRunning(v, quiet)
    if v == S.running then return end
    S.running = v
    if not quiet then CFG.AutoStart = v end -- so saving the config remembers this
    if v then
        S.capHit, S.placeFails, S.cashFails, S.sellFails, S.crateFails = false, 0, 0, 0, 0
        CRATE.lastFail, CRATE.summonFails, CRATE.ignoreUntil = 0, 0, 0
        S.noCashUntil, S.matchSince = 0, nil
        S.lastCollect = now()
        S.plot = findPlot() or S.plot
        note("START")
    else
        S.reason = "stopped"
        note("STOP")
    end
end

-- a config marked "load on launch" is applied before the window is built, so it opens where you left it
do
    local nm = readIf(F.auto)
    if nm == nil then nm = readIf(F.autoOld) end
    if type(nm) == "string" then
        nm = nm:gsub("%s+$", "")
        if nm ~= "" then
            S.autoload = nm
            local ok = loadConfig(nm)
            note(ok and ("loaded config " .. nm) or ("config " .. nm .. " could not be loaded"))
        end
    end
end

---------------------------------------------------------------- GUI (built before anything touches the game)
-- CHURN - the window (v45, redesigned Dec 27). Warm graphite surfaces, butter yellow only for the open tab's
-- icon, Start, progress and the logo. A sidebar with names, eight pages, three window sizes and a phone layout.
-- Rules the rest of this section keeps to:
--  * CFG is the truth. A switch keeps its hidden "NAME: VALUE" text (tests and probes read it) and draws itself
--    from it; U.def says how that text comes out of CFG and what a tap does, so a setting that something else
--    changed shows right at the next repaint of its page.
--  * Only the open page exists. Its named controls (U.helpT, U.pfFps ...) are listed in U.names; asking for one
--    builds its page, leaving a page takes its instances away. Texts that tests and probes read but no single
--    label shows any more (U.reason, U.log, U.tmList ...) are plain tables with a Text field.
--  * Only the open page is painted (once a second, and at once after a tap), nothing while the window is hidden, the mini bar every 1.5 s.
--    Everything a repaint writes goes through U.put / U.prop, which write only what changed.
--  * New helpers go into U: the main function has room for few more locals.
local function rgb(r, g, b) return Color3.fromRGB(r, g, b) end
local C = {
    win = rgb(28, 27, 25), side = rgb(22, 21, 19), surf = rgb(40, 39, 35), ctl = rgb(54, 52, 47), ctl2 = rgb(68, 65, 57),
    well = rgb(23, 22, 20), hair = rgb(49, 47, 43), t1 = rgb(246, 243, 236), t2 = rgb(185, 180, 168), t3 = rgb(151, 146, 134),
    butter = rgb(255, 214, 90), butterLow = rgb(233, 188, 63), slice = rgb(255, 231, 154), sliceLow = rgb(241, 205, 103),
    ink = rgb(43, 33, 6), cream = rgb(168, 159, 137), other = rgb(104, 99, 87), good = rgb(143, 214, 160), warn = rgb(245, 174, 99),
    bad = rgb(247, 138, 123), black = rgb(0, 0, 0), markOn = rgb(169, 134, 42), markOff = rgb(74, 71, 63), none = rgb(185, 190, 201),
}
-- (the old names: add-ons draw with these)
C.bg, C.panel, C.panel2, C.raise, C.lit, C.line = C.win, C.surf, C.ctl, C.ctl, C.ctl2, C.hair
C.text, C.dim, C.faint, C.accent, C.accent2, C.info, C.white = C.t1, C.t2, C.t3, C.butter, C.cream, C.cream, C.t1
local RC = { -- a colour per rarity (small squares only, never whole names)
    Common = C.none, Rare = rgb(106, 169, 255), Epic = rgb(185, 137, 255), Legendary = rgb(255, 201, 74),
    Mythic = rgb(255, 111, 165), Celestial = rgb(147, 169, 255), Divine = rgb(255, 155, 87), Dream = rgb(232, 213, 142),
    Limited = rgb(255, 107, 114), Exotic = rgb(95, 224, 203), Cosmic = rgb(160, 143, 255), ["Sugar Rush"] = rgb(255, 118, 216),
    Picnic = rgb(255, 108, 96), Dotonbori = rgb(80, 226, 255), ["Night Market"] = rgb(80, 226, 255),
    Bakery = rgb(240, 178, 122), ["Bake Shop"] = rgb(240, 178, 122), Carnival = rgb(255, 128, 72), ["Cat Cafe"] = rgb(214, 168, 255), ["Cat Café"] = rgb(214, 168, 255),
    Sleepover = rgb(122, 162, 255), ["Snack Run"] = rgb(255, 92, 72),
}
local FT = { x = Enum.Font.GothamBold, b = Enum.Font.GothamBold, m = Enum.Font.GothamMedium, r = Enum.Font.Gotham, mono = Enum.Font.Code }
local U = { shown = setmetatable({}, { __mode = "k" }), was = setmetatable({}, { __mode = "k" }), sw = setmetatable({}, { __mode = "k" }),
    ord = setmetatable({}, { __mode = "k" }), nameOf = setmetatable({}, { __mode = "k" }), ic = setmetatable({}, { __mode = "k" }), kit = 45, small = 0, tabsAll = {},
    built = {}, conns = {}, locks = {}, lazy = {}, def = {}, pages = {}, paint = {}, gone = {}, lit = {}, tab = "farm" }
-- Roblox's TextSize is the height of the whole line, so these are bigger than they look (Builder Sans at 17 is
-- about as wide as a web font at 14). Without Builder Sans: Gotham, which runs wider, at smaller sizes.
U.KIND = { title = { "b", 24 }, num = { "b", 26 }, now = { "b", 19 }, sec = { "b", 18 }, bodyb = { "b", 17 }, body = { "m", 17 },
    smallb = { "b", 16 }, smallm = { "m", 16 }, small = { "r", 16 }, tinym = { "m", 15 }, tiny = { "r", 15 } }
U.face = "BuilderSans"
if not pcall(function() -- Roblox's own modern face where the client has it
    local x, b, m, r = Enum.Font.BuilderSansExtraBold, Enum.Font.BuilderSansBold, Enum.Font.BuilderSansMedium, Enum.Font.BuilderSans
    if not (x and b and m and r) then error("none") end
    FT.x, FT.b, FT.m, FT.r = x, b, m, r
end) then
    U.face = "Gotham"
    for _, k in pairs(U.KIND) do k[2] = math.max(12, math.floor(k[2] * 0.83 + 0.5)) end
end
pcall(function() local f = Enum.Font.RobotoMono if f then FT.mono = f end end)
pcall(function() -- the game client's own icon font (checked live: icons_verified)
    local p = "rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"
    U.iconR, U.iconB = Font.new(p, Enum.FontWeight.Regular), Font.new(p, Enum.FontWeight.Bold)
end)
pcall(function() U.TS = game:GetService("TweenService") end)
local function mk(class, props, parent)
    local ok, o = pcall(Instance.new, class)
    if not ok then S.uiErrs = S.uiErrs + 1 return nil end
    for k, v in pairs(props) do
        if not pcall(function() o[k] = v end) then S.uiErrs = S.uiErrs + 1 end
    end
    o.Parent = parent
    return o
end
-- ---- writing only what changed: setting a property again makes Roblox lay the thing out again
function U.put(o, t)
    if not o or U.shown[o] == t then return end
    U.shown[o] = t
    o.Text = t
    if U.sw[o] then U.skin(o) end
end
function U.prop(o, k, v, id) -- id: what to compare instead of the value (a UDim2 is a new object each time)
    if not o then return end
    local w = U.was[o]
    if not w then w = {} U.was[o] = w end
    if id == nil then id = v end
    if w[k] == id then return end
    w[k] = id
    if U.anim and U.anim > 0 and U.TS and (k == "Position" or k == "BackgroundTransparency") then -- (only while a tap is handled, two things at most)
        U.anim = U.anim - 1
        local ok = pcall(function() U.TS:Create(o, TweenInfo.new(0.12), { [k] = v }):Play() end)
        if ok then return end
    end
    o[k] = v
end
-- ---- connections: the frame's go into conns, a page's into U.conns[page] (cut when the page goes)
-- (a list that is built again and again inside a page has a scope of its own: U.fresh cuts the old rows' connections)
function U.fresh(scope)
    for _, c in ipairs(U.conns[scope] or {}) do pcall(function() c:Disconnect() end) end
    U.conns[scope] = {}
end
function U.on(sig, fn)
    local c = sig:Connect(fn)
    if U.scope then table.insert(U.conns[U.scope], c) else track(c) end
    return c
end
function U.lockOf(b) local n = U.nameOf[b] return n and U.locks[n] or nil end
local function click(b, fn) -- a tap; on a control the team manages it only says why nothing happens
    U.on(b.MouseButton1Click, function()
        local why = U.lockOf(b)
        if why then U.toast(why, "lock") return end
        fn()
    end)
end
-- ---- layout values for this screen and size setting
U.SIZES = { Compact = { 640, 460 }, Normal = { 760, 540 }, Large = { 760, 540 } }
local cam = WS.CurrentCamera
local function viewport()
    local ok, vp = pcall(function() return cam and cam.ViewportSize end)
    if ok and vp and vp.X > 50 and vp.Y > 50 then return vp end
end
function U.measure()
    local vp = viewport() or { X = 1280, Y = 800 }
    local L = { vw = vp.X, vh = vp.Y, scale = 1, phone = vp.X < 900 or vp.Y < 500 }
    if L.phone then
        L.w = math.min(math.clamp(math.floor(vp.X * 0.75), math.min(420, vp.X - 16), 640), vp.X - 16)
        L.h = math.clamp(vp.Y - 16, 200, 480)
        L.side, L.top, L.pad, L.spad, L.gap, L.icons, L.nav = 52, 48, 14, 14, 10, true, 8
    else
        local z = U.SIZES[S.winSize] or U.SIZES.Normal
        L.w, L.h = math.min(z[1], vp.X - 24), math.min(z[2], vp.Y - 24)
        if S.winSize == "Large" then
            L.scale = math.clamp(math.min((vp.X - 24) / L.w, (vp.Y - 24) / L.h), 1, 1.2)
        end
        L.icons = S.winSize == "Compact"
        L.side, L.top, L.pad, L.spad, L.gap, L.nav = L.icons and 52 or 176, 56, 20, 16, 12, 12
    end
    L.inner = L.w - L.side - 2 * L.pad
    L.sinner = L.inner - 2 * L.spad
    U.KIND.title[2], U.KIND.num[2] = L.phone and 22 or 24, L.phone and 23 or 26
    U.L = L
    return L
end
-- (the width of each letter from the space to "~", in hundredths of the text size: fitted to what the client measured)
U.ADV = "2326425455845527313144572639263155355253565253485353262757575745836056626151506363234958487764655465555555636085595954313131403929485249525032535121214721755151525233462951497047494737293757"
function U.wide(t, kind) -- how wide a text is, 1-2% over, so controls can be placed without asking Roblox
    local k, n = U.KIND[kind] or U.KIND.body, 0
    for i = 1, #t do
        local c = t:byte(i) - 32
        n = n + ((c >= 0 and c < 95) and tonumber(U.ADV:sub(2 * c + 1, 2 * c + 2)) or 50) / 100
    end
    return math.ceil(n * k[2] * (k[1] == "b" and 1.03 or 1) * (U.face == "Gotham" and 1.32 or 1))
end
-- ---- the smallest pieces
local function round(o, r) mk("UICorner", { CornerRadius = UDim.new(0, r or 9) }, o) return o end
function U.edge(o) return mk("UIStroke", { Color = C.black, Thickness = 1, Transparency = 0.65, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, o) end
function U.pad(o, l, t, r, b)
    return mk("UIPadding", { PaddingLeft = UDim.new(0, l or 0), PaddingTop = UDim.new(0, t or 0),
        PaddingRight = UDim.new(0, r or l or 0), PaddingBottom = UDim.new(0, b or t or 0) }, o)
end
function U.list(o, gap)
    return mk("UIListLayout", { Padding = UDim.new(0, gap or 0), SortOrder = Enum.SortOrder.LayoutOrder,
        FillDirection = Enum.FillDirection.Vertical }, o)
end
function U.nextIn(parent) local n = (U.ord[parent] or 0) + 1 U.ord[parent] = n return n end
function U.box(parent, x, y, w, h, col, r) -- a plain frame at a fixed place; w / h may be a UDim2 size's {scale, offset}
    local f = mk("Frame", { Position = UDim2.new(0, x, 0, y), Size = UDim2.new(type(w) == "table" and w[1] or 0, type(w) == "table" and w[2] or w,
        type(h) == "table" and h[1] or 0, type(h) == "table" and h[2] or h), BackgroundColor3 = col or C.surf,
        BackgroundTransparency = col and 0 or 1, BorderSizePixel = 0 }, parent)
    if r then round(f, r) end
    return f
end
function U.tx(parent, text, kind, col, pos, size, right) -- a text on one line, cut with dots when it does not fit
    local k = U.KIND[kind]
    return mk("TextLabel", { Text = text or "", Font = FT[k[1]], TextSize = k[2], TextColor3 = col or C.t1, BackgroundTransparency = 1,
        BorderSizePixel = 0, Position = pos or UDim2.new(0, 0, 0, 0), Size = size or UDim2.new(1, 0, 1, 0), TextWrapped = false,
        TextTruncate = Enum.TextTruncate.AtEnd, TextYAlignment = Enum.TextYAlignment.Center,
        TextXAlignment = right and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left }, parent)
end
function U.rich(o) if o then o.RichText = true end return o end
function U.part(t, kind, col) -- a piece of a rich text in another size and colour
    local k = U.KIND[kind]
    return ('<font face="%s%s" size="%d" color="rgb(%d,%d,%d)">%s</font>'):format(U.face, k[1] == "b" and "Bold" or (k[1] == "m" and "Medium" or ""), k[2],
        math.floor(col.R * 255 + 0.5), math.floor(col.G * 255 + 0.5), math.floor(col.B * 255 + 0.5), t)
end
function U.icon(parent, name, px, col, pos, bold)
    local o = mk("TextLabel", { Text = name, TextSize = px, TextColor3 = col, BackgroundTransparency = 1, BorderSizePixel = 0,
        Position = pos, Size = UDim2.new(0, px, 0, px), Visible = false }, parent)
    if o and U.iconR then o.Visible = pcall(function() o.FontFace = bold and U.iconB or U.iconR end) end
    return o
end
function U.dotAt(parent, x, y, px, col) return U.box(parent, x, y, px or 8, px or 8, col or C.t3, math.ceil((px or 8) / 2)) end
function U.logo(parent, x, y, big) -- a stick of butter with the first slice cut
    local h = big and 22 or 16
    U.box(parent, x, y, big and 19 or 14, h, C.butter, big and 5 or 4)
    U.box(parent, x + (big and 21 or 16), y, big and 7 or 5, h, C.butter, big and 3 or 2)
end
-- a button. o: kind "main" | "danger" | "text" | nil, small, big, icon, w (fixed width). Second result: its width
function U.btn(parent, text, o)
    o = o or {}
    local kind = o.small and "smallb" or "bodyb"
    local side = o.big and 20 or (o.small and 12 or 14)
    local w = o.w or (U.wide(text, kind) + 2 * side + (o.icon and 26 or 0))
    local h = o.big and 44 or (o.small and 32 or 36)
    local b = mk("TextButton", { Text = text, Font = FT.b, TextSize = U.KIND[kind][2], AutoButtonColor = true, BorderSizePixel = 0,
        BackgroundColor3 = o.kind == "main" and C.butter or C.ctl, BackgroundTransparency = o.kind == "text" and 1 or 0,
        TextColor3 = (o.kind == "main" and C.ink) or (o.kind == "danger" and C.bad) or (o.kind == "text" and C.t2) or C.t1,
        Size = UDim2.new(0, w, 0, h) }, parent)
    round(b, o.big and 11 or 9)
    if o.icon then
        b.TextXAlignment = Enum.TextXAlignment.Left
        U.pad(b, side + 26, 0, 0, 0)
        U.ic[b] = U.icon(b, o.icon, 18, b.TextColor3, UDim2.new(0, -26, 0.5, -9))
    end
    return b, w, h
end
function U.iconBtn(parent, name, x, y, back) -- 32 x 32
    local b = mk("TextButton", { Text = U.iconR and "" or (name == "x" and "X" or (name == "minus" and "-" or "o")), Font = FT.b, TextSize = 16, TextColor3 = C.t2,
        Position = UDim2.new(1, x, 0, y), Size = UDim2.new(0, 32, 0, 32), BackgroundColor3 = C.ctl, BackgroundTransparency = back and 0 or 1,
        BorderSizePixel = 0, AutoButtonColor = true }, parent)
    round(b, 8)
    U.ic[b] = U.icon(b, name, 18, back and C.t1 or C.t2, UDim2.new(0, 7, 0, 7))
    return b
end
-- a text field. unit: small text at its right end
function U.field(parent, text, hint, w, unit)
    local b = mk("TextBox", { Text = text, PlaceholderText = hint or "", Size = UDim2.new(0, w, 0, 36), BackgroundColor3 = C.well, BorderSizePixel = 0,
        Font = FT.m, TextSize = U.KIND.body[2], TextColor3 = C.t1, PlaceholderColor3 = C.t3, ClearTextOnFocus = false, TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Left }, parent)
    round(b, 9)
    U.pad(b, 12, 0, 12, 0)
    if unit then U.tx(b, unit, "small", C.t3, nil, nil, true) end
    return b
end
function U.put2(box, t) -- a field shows what counts, but never while someone types in it
    local ok, f = pcall(function() return box:IsFocused() end)
    if not (ok and f) then U.put(box, t) end
end
-- leaving a field sets it. take(text) -> true, or false + why: then it flashes and shows the old value again
function U.commit(box, take, old)
    U.on(box.FocusLost, function()
        if U.lockOf(box) then U.shown[box] = nil U.put(box, old()) return end -- (locked while it was being typed in)
        local good, why = take(box.Text)
        U.shown[box] = nil
        if good then U.put(box, old()) U.saveSoon() return end
        U.toast(why or "That is not a number I can use", "warn")
        box.TextColor3 = C.bad
        task.delay(0.8, function()
            if S.alive and box.Parent then box.TextColor3 = C.t1 U.shown[box] = nil U.put(box, old()) end
        end)
    end)
end
-- ---- groups and rows
function U.sect(parent, title, note2) -- a heading over a group; returns the small text at its right end
    local f = mk("Frame", { Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = U.nextIn(parent) }, parent)
    local w = U.wide(title, "sec") + 8
    U.tx(f, title, "sec", C.t1, UDim2.new(0, 0, 0, 7), UDim2.new(0, w, 0, 19))
    if note2 then return U.tx(f, note2, "tiny", C.t2, UDim2.new(0, w, 0, 9), UDim2.new(1, -w, 0, 16), true) end
end
function U.surf(parent, pv, gap) -- a rounded group, as tall as what is in it
    local f = mk("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = C.surf, BorderSizePixel = 0,
        LayoutOrder = U.nextIn(parent) }, parent)
    round(f, 12)
    U.list(f, gap)
    U.pad(f, U.L.spad, pv or 4)
    return f
end
function U.plain(parent, h, col) -- a row of a page, h high; col: a rounded panel
    local f = mk("Frame", { Size = UDim2.new(1, 0, 0, h), BackgroundColor3 = col or C.win, BackgroundTransparency = col and 0 or 1, BorderSizePixel = 0,
        LayoutOrder = U.nextIn(parent) }, parent)
    if col then round(f, 12) end
    return f
end
function U.hair(row, n) if n > 1 then U.box(row, 0, 0, { 1, 0 }, 1, C.hair) end end
function U.note(parent, text, icon, col) -- a line of small text on the page itself; returns label, dot or icon
    local f = U.plain(parent, 18)
    local d = icon and U.icon(f, icon, 16, C.t3, UDim2.new(0, U.L.spad, 0, 1)) or U.dotAt(f, U.L.spad, 5, 8, col or C.t3)
    return U.tx(f, text, "small", C.t2, UDim2.new(0, U.L.spad + 17 + (icon and 8 or 0), 0, 0), UDim2.new(1, -(2 * U.L.spad + 17), 1, 0)), d
end
function U.kvRow(surf, label, lw) -- "label   value": the value wraps, the row grows with it. Returns value, label
    local n = U.nextIn(surf)
    local f = mk("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, BorderSizePixel = 0,
        LayoutOrder = n }, surf)
    U.hair(f, n)
    lw = lw or 104
    local a = lw > 0 and U.tx(f, label, "smallm", C.t1, UDim2.new(0, 0, 0, 9), UDim2.new(0, lw, 0, 16)) or nil
    if not a then lw = -12 end -- (no label: the text alone)
    local v = U.tx(f, "", "small", C.t2, UDim2.new(0, lw + 12, 0, 0), UDim2.new(1, -(lw + 12), 0, 34))
    v.AutomaticSize, v.TextWrapped, v.TextTruncate, v.TextYAlignment = Enum.AutomaticSize.Y, true, Enum.TextTruncate.None, Enum.TextYAlignment.Top
    U.pad(v, 0, 9, 0, 9)
    return v, a
end
function U.empty(parent, text) -- what will appear here, or what to do
    local f = U.surf(parent, 14)
    local l = U.tx(f, text, "small", C.t2, nil, UDim2.new(1, 0, 0, 16))
    l.TextWrapped, l.TextTruncate, l.AutomaticSize = true, Enum.TextTruncate.None, Enum.AutomaticSize.Y
    return l, f
end
function U.stats(parent, heads, foot) -- three numbers straight on the page; returns { { v, f }, ... }
    local L = U.L
    local f = U.plain(parent, foot and 70 or 50)
    local out, x = {}, { 0, 0.355, 0.73 }
    for i, h in ipairs(heads) do
        local w = ((x[i + 1] or 1) - x[i])
        local px, sz = UDim2.new(x[i], L.spad * (1 - x[i]), 0, 0), nil
        sz = function(hh) return UDim2.new(w, -(i == 3 and L.spad * 0.27 or 12), 0, hh) end
        local function at(y) return UDim2.new(px.X.Scale, px.X.Offset, 0, y) end
        local c = { k = U.tx(f, h, "small", C.t2, at(2), sz(16)), v = U.rich(U.tx(f, "-", "num", C.t1, at(20), sz(28))) }
        c.v.TextTruncate = Enum.TextTruncate.None
        if foot then c.f = U.tx(f, "", "tiny", C.t2, at(51), sz(16)) end
        out[i] = c
    end
    return out
end
-- ---- a setting: title, one plain sentence, the control at the right. The whole row is the button.
function U.srow(surf, title, sub, o)
    o = o or {}
    local n = U.nextIn(surf)
    local b = mk("TextButton", { Name = "Row", Text = "", TextTransparency = 1, TextSize = 8, Font = FT.r, Size = UDim2.new(1, 0, 0, 56),
        BackgroundColor3 = C.surf, BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, LayoutOrder = n }, surf)
    U.hair(b, n)
    local s = { b = b, page = U.scope, ctl = {}, wide = o.wide == true and U.L.phone, grow = o.grow ~= false, subText = sub, subCol = C.t2 }
    s.title = U.tx(b, title, "body", C.t1)
    U.sw[b] = s
    return s
end
function U.add(s, o, w, h) s.ctl[#s.ctl + 1] = { o, w, h } return o end -- a control of the row, left to right
function U.geo(s) -- puts the row's texts and controls in place (again when it is locked or unlocked)
    local total, n, gap = 0, #s.ctl, s.wide and 8 or 16
    for i, c in ipairs(s.ctl) do total = total + c[2] + (i > 1 and gap or 0) end
    local room = (s.wide or n == 0) and U.L.sinner or U.L.sinner - total - 16
    local text = s.locked or s.subText
    local ind = s.locked and U.iconR and 20 or 0
    local lines = (text and s.grow and U.wide(text, "tiny") > room - ind) and 2 or 1
    local block = text and (20 + 16 * lines) or 19
    local h = s.wide and (block + 20 + (n > 0 and 44 or 0)) or math.max(56, block + 20)
    local y = s.wide and 10 or math.floor((h - block) / 2)
    s.b.Size = UDim2.new(1, 0, 0, h)
    s.title.Position, s.title.Size = UDim2.new(0, 0, 0, y), UDim2.new(0, room, 0, 19)
    if text and not s.sub then s.sub = U.tx(s.b, "", "tiny", C.t2) end
    if s.sub then
        s.sub.Visible = text ~= nil
        s.sub.Position, s.sub.Size = UDim2.new(0, ind, 0, y + 20), UDim2.new(0, room - ind, 0, 16 * lines)
        s.sub.TextWrapped, s.sub.TextYAlignment = lines > 1, lines > 1 and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center
        U.put(s.sub, text or "")
        U.prop(s.sub, "TextColor3", s.locked and C.t2 or s.subCol)
    end
    if s.locked and not s.lockI then s.lockI = U.icon(s.b, "lock-closed", 14, C.t2, UDim2.new(0, 0, 0, y + 21)) end
    if s.lockI then s.lockI.Visible, s.lockI.Position = s.locked ~= nil and U.iconR ~= nil, UDim2.new(0, 0, 0, y + 21) end
    local x = s.wide and 0 or -total
    for _, c in ipairs(s.ctl) do
        c[1].Position = s.wide and UDim2.new(0, x, 0, y + block + 8 + math.floor((36 - c[3]) / 2)) or UDim2.new(1, x, 0.5, -math.floor(c[3] / 2))
        x = x + c[2] + gap
    end
    return s.b
end
function U.sub(s, text, col) -- change a row's sentence
    if not s then return end
    if s.subText == text and s.subCol == (col or C.t2) then return end
    if s.locked or (s.subText == nil) ~= (text == nil) then s.subText, s.subCol = text, col or C.t2 U.geo(s) return end
    s.subText, s.subCol = text, col or C.t2
    U.put(s.sub, text)
    U.prop(s.sub, "TextColor3", s.subCol)
end
U.OFF = { OFF = true, GAME = true, ["ALL DRAWN"] = true }
function U.skin(b) -- a switch or a choice paints itself from its own "NAME: VALUE" text
    local s = U.sw[b]
    if not s then return end
    local v = tostring(b.Text or ""):match(":%s*(.-)%s*$") or ""
    local dim = s.locked and 0.45 or 0
    if s.pill then
        local on = v ~= "" and not U.OFF[v]
        U.prop(s.pill, "BackgroundColor3", on and C.t1 or C.ctl)
        U.prop(s.knob, "BackgroundColor3", on and C.win or C.t3)
        U.prop(s.knob, "Position", UDim2.new(0, on and 19 or 3, 0, 3), on)
        U.prop(s.pill, "BackgroundTransparency", dim)
        U.prop(s.knob, "BackgroundTransparency", dim)
    end
    if s.opts then
        U.prop(s.track, "BackgroundTransparency", dim)
        for val, o in pairs(s.opts) do
            local on = val == v
            U.prop(o, "BackgroundTransparency", on and dim or 1)
            U.prop(o, "TextColor3", on and C.t1 or C.t2)
            U.prop(o, "TextTransparency", dim)
        end
    end
    if s.box then
        U.prop(s.box, "BackgroundTransparency", dim)
        U.prop(s.box, "TextTransparency", dim)
        pcall(function() s.box.TextEditable = s.locked == nil end)
    end
    U.prop(s.title, "TextColor3", s.locked and C.t2 or C.t1)
end
function U.switch(parent, text, title, sub, o) -- on / off; o.pre(s) adds controls before the switch
    local s = U.srow(parent, title, sub, o)
    if o and o.pre then o.pre(s) end
    s.pill = U.add(s, round(U.box(s.b, 0, 0, 40, 24, C.ctl), 12), 40, 24)
    s.knob = round(U.box(s.pill, 3, 3, 18, 18, C.t3), 9)
    U.geo(s)
    U.put(s.b, text)
    return s.b
end
function U.segs(parent, text, title, sub, opts, set, o) -- more than two values: opts = { { shown, value }, ... }, a tap sets it
    local s = U.srow(parent, title, sub, o)
    local x = 3
    s.track, s.opts = round(U.box(s.b, 0, 0, 10, 34, C.well), 9), {}
    for i, op in ipairs(opts) do
        local w = U.wide(op[1], "smallm") + 22
        local b = mk("TextButton", { Text = op[1], Font = FT.m, TextSize = U.KIND.smallm[2], TextColor3 = C.t2, BackgroundColor3 = C.ctl2,
            BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = true, Position = UDim2.new(0, x, 0, 3), Size = UDim2.new(0, w, 0, 28) }, s.track)
        round(b, 7)
        s.opts[op[2]] = b
        x = x + w
        U.on(b.MouseButton1Click, function()
            local why = U.lockOf(s.b)
            if why then U.toast(why, "lock") return end
            U.did(function() set(i, op[2]) end)
        end)
    end
    s.track.Size = UDim2.new(0, x + 3, 0, 34)
    U.add(s, s.track, x + 3, 34)
    U.geo(s)
    U.put(s.b, text)
    return s.b
end
function U.chip(parent, text, x, w) -- a filter chip, 32 high
    local b = mk("TextButton", { Text = text, Font = FT.m, TextSize = U.KIND.smallm[2], TextColor3 = C.t2, BackgroundColor3 = C.surf, BorderSizePixel = 0,
        AutoButtonColor = true, Position = UDim2.new(1, x, 0, 2), Size = UDim2.new(0, w, 0, 32) }, parent)
    round(b, 8)
    return b
end
function U.lit2(b, on) -- a chip that is chosen
    U.prop(b, "BackgroundColor3", on and C.ctl2 or C.surf)
    U.prop(b, "TextColor3", on and C.t1 or C.t2)
end
-- ---- settings: what each switch shows and does (filled in by the pages below)
-- U.def[name] = { get = function() return "NAME: VALUE" end, act = function() end }
function U.sync(name)
    local d, b = U.def[name], rawget(U, name)
    if d and b then U.put(b, d.get()) end
end
function U.syncPage(key) for _, n in ipairs(U.names[key] or {}) do if U.def[n] then U.sync(n) end end end
function U.syncAll() for k in pairs(U.built) do U.syncPage(k) end end
function U.did(fn) -- a setting was tapped: do it, show it (with the short slide), save it a moment later
    U.anim = 2
    local ok, e = pcall(fn)
    if ok then pcall(U.syncAll) end
    U.anim = nil
    if not ok then note("UI ERR " .. tostring(e)) end
    if U.paintNow then pcall(U.paintNow) end
    U.saveSoon()
end
-- A tap is kept: the config this account loads at launch is written 2.5 s after the last one. With the team
-- module its own housekeeping does the writing (it leaves the Derby ticks out of the file). Without a config
-- that loads at launch nothing is written by itself: there would be nothing to bring it back.
function U.saveSoon()
    S.saveDue = now() + 2.5
    if S.savePend then return end
    S.savePend = true
    task.spawn(function()
        while S.alive and now() < S.saveDue do task.wait(0.3) end
        S.savePend = false
        if not S.alive or not S.autoload or S.autoload == "" then return end
        local t = U.tm()
        if t and not U.stopped(t) and type(t.hk) == "table" and t.hk.saveAt then t.hk.saveAt = 0 return end
        -- (after Stop the module's housekeeping rests, so it is written here - with "start when it loads" as the
        -- file has it: Stop is for now, only a tap on that switch itself is for good)
        local c, a = S.config, CFG.AutoStart
        if a == false and not S.autoTap then
            local old = (readIf(F.cfg .. "/" .. S.autoload .. ".txt") or ""):match("B|AutoStart|(%d)")
            CFG.AutoStart = old ~= "0"
        end
        if t and type(t.uiSave) == "function" then pcall(t.uiSave, S.autoload) else pcall(saveConfig, S.autoload) end
        CFG.AutoStart, S.config = a, c
    end)
end
-- ---- controls the team module decides about
-- U.managed(control or its name, reason): the row goes quiet, shows a lock and the reason, and a tap only says it
-- again. nil unlocks. The module's own T.managedUI(U) is called when it starts, stops or is replaced.
function U.managed(b, reason)
    local name = type(b) == "string" and b or U.nameOf[b]
    if not name then return false end
    if U.locks[name] == reason then return true end
    U.locks[name] = reason
    U.lockShow(name)
    return true
end
function U.lockShow(name)
    local b = rawget(U, name)
    local s = b and U.sw[b]
    if s and s.locked ~= U.locks[name] then s.locked = U.locks[name] U.geo(s) U.skin(s.b) end
end
function U.tm() -- the team module, while it runs
    local t = genv.SAB_TEAM
    return type(t) == "table" and t.alive == true and t or nil
end
function U.stopped(t) -- the user's Stop, as the module sees it: it then leaves the ghost, the frame rate ... alone
    if not t or type(t.userStop) ~= "function" then return false end
    local ok, r = pcall(t.userStop)
    return ok and r == true
end
function U.isOn() -- farming. A job of the team module sets S.running off for a moment: that is not a Stop.
    return S.running or (CFG.AutoStart and not S.capHit and U.tm() ~= nil)
end
function U.toggleRun() -- Start / Stop
    S.autoTap = nil
    if not U.isOn() then S.stopAsk = nil setRunning(true)
    else
        S.stopAsk = true -- (pressed during such a job, which switches the farm back on when it ends: U.holdStop)
        if S.running then setRunning(false) else CFG.AutoStart, S.reason = false, "stopped" note("STOP") end
    end
    if U.paintNow then pcall(U.paintNow) end
end
function U.holdStop()
    if not S.stopAsk then return end
    if CFG.AutoStart then S.stopAsk = nil elseif S.running then setRunning(false) end
end
function U.teamSync()
    local t = U.tm()
    local stop = U.stopped(t)
    if t == U.teamSeen and stop == U.stopSeen then return end
    U.teamSeen, U.stopSeen = t, stop
    for _, n in ipairs(U.copyKeys(U.locks)) do U.managed(n, nil) end
    if t and type(t.managedUI) == "function" then pcall(t.managedUI, U) end
end
function U.copyKeys(t) local o = {} for k in pairs(t) do o[#o + 1] = k end return o end
-- ---- numbers and times as people write them
function U.money(n, short) -- 5.52e23 -> "552 Sp"
    if type(n) ~= "number" then return "-" end
    local i = 1
    while math.abs(n) >= 1000 and i < #SUF do n, i = n / 1000, i + 1 end
    local s = string.format(short and (n >= 100 and "%.0f" or "%.1f") or "%.2f", n)
    if s:find(".", 1, true) then s = s:gsub("%.?0+$", "") end
    if s == "1000" and i < #SUF then s, i = "1", i + 1 end -- (999.96 rounded up)
    return s .. (i > 1 and ((i > 4 and " " or "") .. SUF[i]) or "")
end
function U.dur(s) -- 3840 -> "1 h 4 min"
    s = math.max(0, math.floor(tonumber(s) or 0))
    if s >= 86400 then return ("%d d %d h"):format(math.floor(s / 86400), math.floor(s % 86400 / 3600)) end
    if s >= 3600 then return ("%d h %d min"):format(math.floor(s / 3600), math.floor(s % 3600 / 60)) end
    if s >= 60 then return ("%d min"):format(math.floor(s / 60)) end
    return s .. " s"
end
function U.bare(n) return (tostring(n):gsub("%s*Butter$", "")) end -- "Blossom Butter" -> "Blossom"
function U.nice(k) return ((U.bare(prettyOf(k)):gsub("(%l)(%u)", "%1 %2"))) end
-- ---- plain words: the farm's own status and log lines stay as they are (tests, probes and the team module read
-- them); only what is drawn goes through these
U.WORDS = {
    { "^pulling the lever.*", "Pulling the lever" }, { "^helping a wax.*", "Helping with a wax" }, { "^collecting money.*", "Collecting cash" },
    { "^selling%.+$", "Selling" }, { "^selling (.-) %(gift%)$", "Selling %1, a gift" }, { "^selling (.-) %(.-%)$", "Selling %1" },
    { "^waxing%.+$", "Waxing" }, { "^waxing (.-) %(.-free%)$", "Waxing %1" }, { "^waxing %(manual%).*", "Waxing" }, { "^buying%.+$", "Buying" },
    { "^buying %(manual%).*", "Buying" }, { "^buying (.-) via .*", "Buying %1" }, { "^confirming (.-) %(.*", "Checking %1" },
    { "^opening crate%.*$", "Opening a crate" }, { "^opening the crate window.*", "Opening a crate" }, { "^coming back.*", "Coming back" },
    { "^grabbing a butter.*", "Grabbing a butter from the shower" }, { "^sitting at the campfire.*", "Going to the campfire" },
    { "^at the campfire: %+?([^%s]+) cash.*", "At the campfire, %1 more cash" },
    { "^holding (.-) %- Limited butters go to ([^,]+).*", "Holding %1 for %2" }, { "^holding (.-) %- 0 free stations", "Holding %1, every station is busy" },
    { "^holding (.-) %- glaze team.*", "Holding %1 until a wax has finished" }, { "^holding (.-) %- no waxing.*", "Holding %1 to give to another account" },
    { "^holding (.-) %(.-%) %- selling is off", "Holding %1, selling is off" }, { "^holding (.-) %(.-%) %- selling is not.*", "Could not sell %1: try Sell on the Autofarm page" },
    { "^0 free stations.*", "Every station is busy, waiting for a wax" }, { "^BuyPrompt of.*", "Cannot find the buy button on your plot" },
    { "^nothing ticked.*", "Nothing is ticked, pick butters on the Butters page" }, { "^target on pad.*", "The butter is there, waiting for the Buy button" },
    { "^on pad: (.-) %[.*sold out%)", "%1 is not wanted" }, { "^on pad: (.-) %[.*", "%1 is not wanted" }, { "^rolled (.-) %[.*", "Rolled %1, not wanted" },
    { "^no result on pad.*", "Waiting for the next roll" }, { "^cash short.-have %$([^,%s]+).*", "Short of cash, you have $%1" },
    { "^buy did not go through.*", "The buy did not go through, trying again" }, { "^cooldown after.*", "Just bought one" },
    { "^waiting for character", "Waiting for your character" }, { "^own plot not found yet", "Looking for your plot" }, { "^starting$", "Starting" },
    { "^(.-) on the pad %- opening its window", "Opening %1" }, { "^(.-) waiting %- opening it.*", "Opening %1" },
    { "^(.-) rolled %- waiting for it to land.*", "%1 rolled, waiting for it to land" }, { "^(.-) window is yours.*", "Open or discard the %1 yourself" },
    { "^(.-) %- its buttons do not respond.*", "Open the %1 yourself, its buttons do not react" }, { "^(.-) window open %- .*", "Open the %1 yourself" },
    { "^(.-) waiting %- .*", "%1: could not open it, trying again soon" }, { "^the Derby comes first.*", "Skipped, the Derby comes first" },
    -- what each part says
    { "^helped (%d+) waxes here, (%d+) for the guild | none.*", "Helped %1 waxes, %2 for the guild. Nobody needs help right now." },
    { "^helped (%d+) waxes here | none.*", "Helped %1 waxes. Nobody needs help right now." }, { "^helped (%d+) waxes here, (%d+) for the guild$", "Helped %1 waxes, %2 for the guild" },
    { "^helped (%d+) waxes here$", "Helped %1 waxes" }, { "^looking for waxes to help", "Looking for waxes to help" }, { "^helping is off", "Off" },
    { "^paused %- memory (%d+) MB.*", "Paused, memory is high (%1 MB)" }, { "^the server keeps refusing helps.*", "The server refuses helps, trying again in a minute" },
    { "^the game's help remote is missing", "The game's help call is missing" }, { "^no campfire now.*", "No campfire right now" },
    { "^the campfire is full.*", "Full, waiting for a free log" }, { "^the campfire is not loaded yet", "Not loaded yet" }, { "^campfire is off", "Off" },
    { "^kept losing the seat.*", "Kept losing the seat, trying again in 10 min" }, { "^all quests done for today", "All done for today" }, { "^open: (.*)", "Open: %1" },
    { "^switch Auto Roll (%a+) once.*", "Switch Auto Roll %1 once in the game so it can be copied" }, { "^pick your Auto Roll choices.*", "Pick your Auto Roll choices once in the game" },
    { "^auto roll  running.*", "Running" }, { "^auto roll  stopped.*", "Stopped" }, { "^index / best: off", "Off" }, { "^index: complete$", "Complete" },
    { "^watching the pen.*", "Watching the pen." }, { "^auto adopt is off", "Buys pets marked Adopt when they show up." }, { "^pet data not loaded yet", "The pets have not loaded yet." },
    { "^auto wish is off", "Keeps a wish going for pets marked Wish." }, { "^no pet has WISH ticked", "No pet has Wish on." }, { "^running: none yet", "Starting a wish." },
    { "^running: (.*)", function(l) return "Wishing for " .. l:gsub(" (%d+)m", ", %1 min") .. "." end }, { "^(%d+) running, the next one ends in (%d+)m", "%1 wishes running, the next ends in %2 min." },
    { "^need %$(%S+) to wish for (.*)", "Needs $%1 to wish for %2." }, { "^teams are already the best.*", "Already the best you can have." },
    { "^a wax finishes soon.*", "Waits: a wax finishes soon." }, { "^teams rebuilt (%S+)", "Rebuilt at %1." }, { "^building%.+", "Working on it." },
    { "^auto teams is off", "Off: you keep the pets you wear." }, { "^rebuilding teams.*", "Rebuilding the teams." },
}
function U.say(s)
    s = tostring(s or ""):gsub("^%[stopped%] ?", ""):gsub("%.%.%.$", "")
    for _, w in ipairs(U.WORDS) do
        if s:find(w[1]) then s = s:gsub(w[1], w[2], 1) break end
    end
    return U.tidy(s)
end
function U.tidy(s) -- a line nobody wrote words for: at least a capital, no dashes, bars or shouting
    s = tostring(s):gsub(" %- ", ", "):gsub(" | ", ". "):gsub("%s%s+", " "):gsub("%f[%u](%u%u%u%u+)%f[%A]", function(w) return w:lower() end)
    return (s:gsub("^%l", string.upper))
end
function U.sayIndex(s) -- "index: 2 to get, 1 waxing | crate: Picnic Crate"
    local out = {}
    for part in (tostring(s) .. " | "):gmatch("(.-) | ") do
        part = part:gsub("^index: complete", "Complete"):gsub("^index: (%d+) to get, (%d+) waxing", "%1 missing, %2 on the way")
            :gsub("^index / best: off", "Off"):gsub("^upgrades: none better.*", "Nothing beats your stack"):gsub("^upgrades: (%d+) butters?", "%1 butters beat your stack")
            :gsub("^best: ", "Best butter "):gsub("^crate: ", "Best crate "):gsub("^shower: (%d+)", "%1 caught in the shower")
        out[#out + 1] = U.tidy(part)
    end
    return table.concat(out, ". ") .. "."
end
U.LOGS = {
    { "^HELPED guildmate (.-)'s wax.*", "Helped guildmate %1's wax" }, { "^HELPED (.-)'s wax %(station (%w+)%)", "Helped %1's wax at station %2" },
    { "^BOUGHT (.-) via .*", "Bought %1" }, { "^WAXED (.-) #%d+ at (%w+) via .*", "Waxed %1 at station %2" }, { "^SOLD (.-) at .*", "Sold %1" },
    { "^COLLECTED %(.-%) %+?(%$%S+)", "Collected %1" }, { "^COLLECTED %(.-%) no cash.*", "Collected, but the cash did not change" },
    { "^ROLL (.-) %[.-%] = TARGET", "Rolled %1, a wanted one" }, { "^GIFT from (.-): (.-) %- .*", "%1 gave you %2" },
    { "^OPENED (.-) %-> (.-) %(.*", "Opened %1: %2" }, { "^OPENED (.-) %-> (.*)", "Opened %1: %2" }, { "^OPENED (.-) %(.*", "Opened %1" },
    { "^(.-) is waiting on your stand", "A %1 is waiting on your stand" }, { "^(.-) is not ticked %- leaving it.*", "%1 is not ticked, left on the stand" },
    { "^REFUSED TO WAX (.-) %- .*", "%1 is not ticked, so it was not waxed" }, { "^place: hands are empty", "Nothing in your hands to wax" },
    { "^place: no free station", "No free wax station" }, { "^buy: nothing on the pad", "There is nothing on the pad to buy" },
    { "^not buying: have %$(%S-), .*", "Not enough cash, you have $%1" }, { "^GLAZED! (.-) on station (%w+).*", "%1 at station %2 came out glazed" },
    { "^wax done on station (%w+): (.-), no glaze.*", "%2 at station %1 is done" }, { "^team: (.-) %(.*", "Pets on: %1" }, { "^team: (.*)", "Pets on: %1" },
    { "^ADOPTED (.*)", "Adopted %1" }, { "^WISHED for (.-) %(.*", "Wished for %1" }, { "^FUSED (%d+) (.-) %-> (.*)", "Fused %1 %2 into a %3" },
    { "^TEAM (%w+) rebuilt.*", "Team %1 rebuilt" }, { "^SAT at the campfire.*", "Sat down at the campfire" }, { "^GRABBED (.-) %[.*", "Caught %1 from the shower" },
    { "^health: (%d+) fps.*really (%S+ GB)", "Running at %1 fps, %2 of memory in use" }, { "^health: (%d+) fps.*", "Running at %1 fps" }, { "^START$", "Started" }, { "^STOP$", "Stopped" }, { "^v%d+ loaded", "Churn is ready" },
    { "^started by itself", "Started by itself" }, { "^ghost: off", "Your character is visible again" }, { "^ghost: helps only", "Your character hides while helping" },
    { "^ghost: full", "Your character stays hidden" }, { "^ROBUX PROMPT BLOCKED.*", "Closed a Robux prompt" }, { "^INDEX: (.-) is in your Index now.*", "%1 is in your Index now" },
    { "^CLAIMED (.-) quest: (.-) %(.*", "Claimed: %2" }, { "^QUEST: pulling the lever (%d+) times.*", "Pulling the lever %1 times for a quest" },
    { "^catalog: (%d+) butters in (%d+) rarities", "Read %1 butters in %2 rarities" }, { "^loaded config (.*)", "Loaded the setup %1" },
    { "^REJOIN .*", "Rejoining" }, { "^collect every (%d+)s", "Collecting every %1 s" }, { "^could not sell (.-) %(.*", "Could not sell %1" },
    { "^gave up waiting to start.*", "Could not start by itself, tap Start" }, { "^COLLECT: pad not found.*", "Cannot find the collector: stand on it and save the spot" },
}
function U.sayLog(line) -- "15:32:03 BOUGHT X via Y" -> "15:32:03", "Bought X"
    local at, s = tostring(line):match("^(%d%d:%d%d:%d%d) (.*)$")
    s = s or tostring(line)
    for _, w in ipairs(U.LOGS) do
        if s:find(w[1]) then return at or "", (s:gsub(w[1], w[2], 1)) end
    end
    return at or "", U.tidy(s)
end
-- ---- which named controls live on which page (asking for one builds its page)
U.names = {
    farm = { "startB", "sBought", "sPlaced", "sSold", "sColl" },
    run = { "colT", "secB", "sellT", "arT", "questT", "buyB", "plB", "sellB", "crateB", "padB" },
    but = { "ixT", "bestT", "butList" },
    crt = { "crateT", "bcT", "crtList", "crtInfo" },
    pet = { "pbT", "pwT", "pfT", "petList" },
    team = { "tmT", "tmBuild", "tmBuildNow", "teamList" },
    srv = { "helpT", "helpGT", "gxpT", "srvHelp", "campT", "srvCamp", "ghostT", "srvGhost" },
    adm = { "admBig", "admSub", "shT", "snapT", "admStat" },
    set = { "startT", "rejT", "rejB", "autoB", "pfCalm", "pfLite", "pfBases", "pfHud", "pfRender", "pfFps", "pfMem", "pfInfo",
        "cfgName", "cfgPick", "cfgLoad", "cfgSave", "cfgAuto", "killAsk", "killB" },
    alt = { "altNote" },
}
for page, list in pairs(U.names) do for _, n in ipairs(list) do U.lazy[n] = page end end
for _, n in ipairs({ "reason", "tgt", "info", "log", "helpL", "campL", "questL", "arL", "ixL", "sFree", "padL", "butInfo", "pInfo", "planInfo",
    "tmInfo", "tmList", "admBoost", "admFeed", "cfgMsg", "autoMsg", "rejMsg", "passInfo", "tmLead" }) do U[n] = { Text = "" } end
U.reason.Text = "starting"
setmetatable(U, { __index = function(t, k)
    local page = rawget(t, "lazy")[k]
    if page and not rawget(t, "built")[page] and S.alive then
        U.build(page)
        return rawget(t, k)
    end
end })
function U.build(page)
    if U.built[page] or not U.pages[page] then return end
    U.built[page], U.conns[page] = true, U.conns[page] or {}
    local was, anim = U.scope, U.anim
    U.scope, U.anim = page, nil
    local ok, e = pcall(U.pages[page], U[page])
    if not ok then S.uiErrs = S.uiErrs + 1 note("UI ERR " .. page .. ": " .. tostring(e)) end
    for _, n in ipairs(U.names[page] or {}) do
        local b = rawget(U, n)
        if b then
            U.nameOf[b] = n
            local d = U.def[n]
            if d then
                U.put(b, d.get())
                if d.act then U.on(b.MouseButton1Click, function()
                    local why = U.locks[n]
                    if why then U.toast(why, "lock") return end
                    U.did(d.act)
                end) end
            end
            U.lockShow(n)
        end
    end
    U.scope, U.anim = was, anim
end
function U.evict(page) -- the page's instances, connections and names go; it is built again when it is next opened
    if not U.built[page] then return end
    U.built[page] = nil
    for _, c in ipairs(U.conns[page] or {}) do pcall(function() c:Disconnect() end) end
    U.conns[page] = nil
    U.fresh(page .. "List")
    for _, n in ipairs(U.names[page] or {}) do rawset(U, n, nil) end
    -- (a row's entry holds the row itself: Luau's weak keys do not free such a pair, so it is taken out here)
    for b, s in pairs(U.sw) do if s.page == page then U.sw[b] = nil end end
    if U.gone[page] then U.gone[page]() end
    for _, o in ipairs(U[page]:GetChildren()) do if o:IsA("GuiObject") then o:Destroy() end end
    U.ord[U[page]] = nil
end
-- ---- the frame
local pg = plr:FindFirstChildOfClass("PlayerGui") or plr:WaitForChild("PlayerGui")
for _, n in ipairs({ "SABFarmGui", "SABToggle" }) do local o = pg:FindFirstChild(n) if o then o:Destroy() end end
local sg = mk("ScreenGui", { Name = "SABFarmGui", ResetOnSpawn = false, DisplayOrder = 999, IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, pg)
local tg = mk("ScreenGui", { Name = "SABToggle", ResetOnSpawn = false, DisplayOrder = 1000, IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, pg)
U.measure()
-- Places are kept as the offsets that are put back (frame.Position). AbsolutePosition is NOT that: Roblox counts it
-- from under its own top bar (58 px here), and window and button climbed by that much at every save (until v44).
function U.spot(frame)
    local p, vp = frame.Position, viewport() or { X = 1280, Y = 800 }
    return math.floor(p.X.Scale * vp.X + p.X.Offset + 0.5), math.floor(p.Y.Scale * vp.Y + p.Y.Offset + 0.5)
end
local function clampIn(frame, whole) -- pulled back when it is off the screen (a phone turned, a smaller window)
    local vp = viewport()
    if not (vp and frame and frame.Parent) then return end
    return pcall(function()
        local px, py = U.spot(frame)
        local as = frame.AbsoluteSize
        local keep = whole and math.max(as.X, as.Y) or 70 -- always leave this much of it reachable
        local x = math.clamp(px, math.min(0, keep - as.X), math.max(0, vp.X - math.min(as.X, keep)))
        local y = math.clamp(py, 0, math.max(0, vp.Y - math.min(as.Y, keep)))
        if x ~= px or y ~= py then frame.Position = UDim2.new(0, x, 0, y) end
    end)
end
local function remember(frame) return { U.spot(frame) } end
local dragging = {}
S.dragMoved = {} -- how far the last press on each handle travelled (a tap is < 8 px)
-- handle = the object your finger actually lands on. A button covering a frame takes the touch, so
-- for a button the button itself has to be the handle (the frame under it never hears the touch).
local function makeDraggable(handle, target, onDrop)
    track(handle.InputBegan:Connect(function(i)
        if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then return end
        local d = { start = i.Position, from = target.Position, moved = 0, target = target, input = i, onDrop = onDrop }
        dragging[handle], S.dragMoved[handle] = d, 0
        local cn
        cn = i.Changed:Connect(function()
            if i.UserInputState == Enum.UserInputState.End and dragging[handle] == d then
                dragging[handle] = nil
                if cn then cn:Disconnect() end
                if onDrop then onDrop(d.moved) end
            end
        end)
    end))
end
track(UIS.InputChanged:Connect(function(i)
    if i.UserInputType ~= Enum.UserInputType.MouseMovement and i.UserInputType ~= Enum.UserInputType.Touch then return end
    for h, d in pairs(dragging) do
        local tgt = d.target
        if tgt and tgt.Parent then
            local dx, dy = i.Position.X - d.start.X, i.Position.Y - d.start.Y
            d.moved = math.max(d.moved, math.abs(dx) + math.abs(dy))
            S.dragMoved[h] = d.moved
            tgt.Position = UDim2.new(d.from.X.Scale, d.from.X.Offset + dx, d.from.Y.Scale, d.from.Y.Offset + dy)
        end
    end
end))
track(UIS.InputEnded:Connect(function(i) -- backup: a release the input object itself never reported
    if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then return end
    for h, d in pairs(dragging) do
        if d.input == i or i.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging[h] = nil
            if d.onDrop then d.onDrop(d.moved) end
        end
    end
end))
do
    local L = U.L
    local x, y = math.floor((L.vw - L.w * L.scale) / 2), math.floor((L.vh - L.h * L.scale) / 2)
    if S.winPos then x, y = S.winPos[1], S.winPos[2] end
    -- the root is only the holder (place, size, scale); the window and its shadow are in it
    U.root = mk("Frame", { Name = "Root", Size = UDim2.new(0, L.w, 0, L.h), Position = UDim2.new(0, x, 0, y), BackgroundTransparency = 1,
        BorderSizePixel = 0 }, sg)
    U.scaler = mk("UIScale", { Scale = L.scale }, U.root)
    for _, s in ipairs({ { 10, 10, 0.93, 26 }, { 4, 6, 0.90, 20 } }) do
        local f = mk("Frame", { Position = UDim2.new(0, -s[1], 0, s[2] - s[1]), Size = UDim2.new(1, 2 * s[1], 1, 2 * s[1]), BackgroundColor3 = C.black,
            BackgroundTransparency = s[3], BorderSizePixel = 0 }, U.root)
        round(f, s[4])
    end
    U.body = mk("Frame", { Name = "Window", Position = UDim2.new(0, 0, 0, 0), Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = C.win, BorderSizePixel = 0, Active = true, ZIndex = 2 }, U.root)
    round(U.body, 16)
    U.edge(U.body)
end
-- the sidebar: groups of tabs, Settings and the account at the bottom
U.railBg = mk("Frame", { Size = UDim2.new(0, U.L.side, 1, 0), BackgroundColor3 = C.side, BorderSizePixel = 0 }, U.body)
round(U.railBg, 16)
mk("Frame", { Size = UDim2.new(0, 16, 1, 0), Position = UDim2.new(1, -16, 0, 0), BackgroundColor3 = C.side, BorderSizePixel = 0 }, U.railBg)
-- the top strip drags the window (under the tabs and buttons, which take their own taps)
U.title = mk("Frame", { Size = UDim2.new(1, 0, 0, U.L.top), BackgroundTransparency = 1, BorderSizePixel = 0, Active = true }, U.body)
U.brand = U.box(U.railBg, 18, 16, 140, 28)
U.logo(U.brand, 0, 6)
U.brandL = U.tx(U.brand, "Churn", "now", C.t1, UDim2.new(0, 31, 0, 0), UDim2.new(1, -31, 1, 0))
U.tabs = U.railBg
local function railBtn(page, icon, name)
    local b = mk("TextButton", { Text = "", Font = FT.b, TextSize = 17, TextColor3 = C.t2, BackgroundColor3 = C.ctl, BackgroundTransparency = 1,
        BorderSizePixel = 0, AutoButtonColor = false }, U.railBg)
    round(b, 9)
    local t = { b = b, page = page, name = name, icon = U.icon(b, icon, 18, C.t2, UDim2.new(0, 11, 0.5, -9)) }
    t.l = U.tx(b, name, "body", C.t2, UDim2.new(0, 40, 0, 0), UDim2.new(1, -44, 1, 0))
    U.tabsAll[#U.tabsAll + 1] = t
    return b
end
U.tabFarm = railBtn("farm", "house", "Home")
U.tabAlt = railBtn("alt", "three-people", "Accounts")
U.tabRun = railBtn("run", "arrow-rotate-right", "Autofarm")
U.tabBut = railBtn("but", "shopping-basket", "Butters")
U.tabPet = railBtn("pet", "heart", "Pets")
U.tabSrv = railBtn("srv", "two-people", "Server")
U.tabAdm = railBtn("adm", "star", "Events")
U.tabSet = railBtn("set", "gear", "Settings")
U.PARENT = { crt = "but", team = "pet" } -- (these two share a tab: their names stand side by side in the top bar)
U.TITLE = { farm = "Home", alt = "Accounts", run = "Autofarm", but = "Butters", crt = "Crates", pet = "Pets", team = "Teams", srv = "Server", adm = "Events", set = "Settings" }
do -- the account and what it is doing, on every page; a tap goes Home
    U.who = mk("TextButton", { Text = "", BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false }, U.railBg)
    U.tx(U.who, plr.Name, "smallb", C.t1, UDim2.new(0, 0, 0, 6), UDim2.new(1, 0, 0, 17))
    U.sideDot = U.dotAt(U.who, 0, 29, 8)
    U.sideL = U.tx(U.who, "", "tiny", C.t2, UDim2.new(0, 15, 0, 25), UDim2.new(1, -15, 0, 16))
end
-- the top bar: page name(s), on a phone what it is doing, minimise, hide
local function titleBtn(text)
    return mk("TextButton", { Text = text, Font = FT.b, TextSize = U.KIND.title[2], TextColor3 = C.t1, BackgroundTransparency = 1, BorderSizePixel = 0,
        AutoButtonColor = false, TextXAlignment = Enum.TextXAlignment.Left, Visible = false }, U.body)
end
U.head, U.tabCrt, U.tabTeam = titleBtn("Home"), titleBtn("Crates"), titleBtn("Teams")
U.head.Visible = true
U.topDot = U.dotAt(U.body, 0, 0, 8)
U.topL = U.tx(U.body, "", "small", C.t2)
U.minB = U.iconBtn(U.body, "minus", -76, 12)
U.xB = U.iconBtn(U.body, "x", -44, 12)
local function pane()
    local f = mk("ScrollingFrame", { BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 4, ScrollBarImageColor3 = C.ctl2,
        ScrollBarImageTransparency = 0, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y, Visible = false }, U.body)
    if not f then error("the window could not be made: no ScrollingFrame") end
    U.lit[f] = { U.list(f, 12), U.pad(f, 20, 0, 14, 20) }
    return f
end
U.farm, U.run, U.but, U.crt, U.pet = pane(), pane(), pane(), pane(), pane()
U.team, U.srv, U.adm, U.set, U.alt = pane(), pane(), pane(), pane(), pane()
U.tabKeys = { "farm", "alt", "run", "but", "crt", "pet", "team", "srv", "adm", "set" }
function U.layout() -- sizes and places of the frame for this screen (again when the size setting or the screen changes)
    local L = U.L
    U.root.Size, U.scaler.Scale = UDim2.new(0, L.w, 0, L.h), L.scale
    U.railBg.Size = UDim2.new(0, L.side, 1, 0)
    -- (on a phone the first tab sits at that height: the strip starts beside the sidebar)
    U.title.Position, U.title.Size = UDim2.new(0, L.phone and L.side or 0, 0, 0), UDim2.new(1, L.phone and -L.side or 0, 0, L.top)
    U.brand.Visible, U.brandL.Visible = not L.phone, not L.icons
    U.brand.Size = UDim2.new(0, L.icons and 24 or 140, 0, 28)
    if L.icons then U.brand.Position = UDim2.new(0, 16, 0, 14) else U.brand.Position = UDim2.new(0, 18, 0, 16) end
    U.who.Visible = not L.icons
    U.who.Position, U.who.Size = UDim2.new(0, 18, 1, -58), UDim2.new(1, -28, 0, 48)
    local x = L.icons and 6 or 10
    local y = L.phone and 8 or 60
    local h = (L.phone and L.h < 330) and math.max(26, math.floor((L.h - 16 - 3 * L.nav) / 8)) or 36
    for i, t in ipairs(U.tabsAll) do
        if i == 3 or i == 6 or (i == 8 and L.phone) then y = y + L.nav end
        t.b.Position = (i == 8 and not L.phone) and UDim2.new(0, x, 1, L.icons and -46 or -95) or UDim2.new(0, x, 0, y)
        t.b.Size = UDim2.new(1, -2 * x, 0, h)
        t.l.Visible = not L.icons
        t.b.Text = (L.icons and not U.iconR) and t.name:sub(1, 1) or ""
        y = y + h
    end
    for _, b in ipairs({ U.head, U.tabCrt, U.tabTeam }) do b.TextSize = U.KIND.title[2] end
    U.minB.Position = UDim2.new(1, L.phone and -72 or -76, 0, L.phone and 8 or 12)
    U.xB.Position = UDim2.new(1, L.phone and -40 or -44, 0, L.phone and 8 or 12)
    for _, k in ipairs(U.tabKeys) do
        local f = U[k]
        f.Position, f.Size = UDim2.new(0, L.side, 0, L.top), UDim2.new(1, -(L.side + (L.phone and 4 or 6)), 1, -L.top - 1)
        U.lit[f][1].Padding = UDim.new(0, L.gap)
        local p = U.lit[f][2]
        p.PaddingLeft, p.PaddingRight, p.PaddingBottom = UDim.new(0, L.pad), UDim.new(0, L.pad - (L.phone and 4 or 6)), UDim.new(0, L.pad)
    end
end
-- ---- the floating button: hides and brings back the window, drag it anywhere. Under it: the ghost setting.
do
    local x, y = U.L.phone and 20 or 24, math.floor(U.L.vh * 0.45 - 20)
    if S.togPos then x, y = S.togPos[1], S.togPos[2] end
    U.tgRoot = mk("Frame", { Size = UDim2.new(0, 52, 0, 52), Position = UDim2.new(0, x, 0, y), BackgroundColor3 = C.win, BorderSizePixel = 0, Active = true }, tg)
    round(U.tgRoot, 16)
    U.edge(U.tgRoot)
    U.logo(U.tgRoot, 12, 15, true)
    U.tgBtn = mk("TextButton", { Text = "", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 2 }, U.tgRoot)
    local ring = U.dotAt(U.tgRoot, 40, -4, 16, C.win)
    U.tgDot = U.dotAt(ring, 3, 3, 10)
    U.tgGhost = mk("TextButton", { Text = "G: OFF", TextTransparency = 1, TextSize = 8, Size = UDim2.new(0, 84, 0, 26), Position = UDim2.new(0.5, -42, 1, 6),
        BackgroundColor3 = C.win, AutoButtonColor = true, BorderSizePixel = 0 }, U.tgRoot)
    round(U.tgGhost, 9)
    U.edge(U.tgGhost)
    U.ghostL = U.tx(U.tgGhost, "Ghost off", "tinym", C.t2)
    U.ghostL.TextXAlignment = Enum.TextXAlignment.Center
    U.nameOf[U.tgGhost] = "ghostT" -- (locked together with the setting)
end
click(U.tgGhost, function() U.did(PF.cycleGhost) end)
function U.chipPlace() -- the little label stays on the screen when the button is at its edge
    local x = U.spot(U.tgRoot)
    local off = math.clamp(-16, -x + 4, math.max(-x + 4, U.L.vw - x - 88))
    U.prop(U.tgGhost, "Position", UDim2.new(0, off, 1, 6), off)
end
function PF.paintGhost() -- (here, after the colours exist)
    local m = PF.ghostMode()
    U.sync("ghostT")
    U.put(U.tgGhost, PF.GHOST[m][2])
    U.put(U.ghostL, m == 2 and "Ghost on" or (m == 1 and "Ghost helps" or "Ghost off"))
    U.prop(U.ghostL, "TextColor3", m > 0 and C.t1 or C.t2)
end
-- ---- the mini bar (the minus): what it does and the two numbers that matter, Stop / Start
do
    U.mini = mk("Frame", { Name = "Mini", Size = UDim2.new(0, math.min(380, U.L.vw - 16), 0, 52), BackgroundColor3 = C.win, BorderSizePixel = 0, Active = true, Visible = false }, sg)
    round(U.mini, 14)
    U.edge(U.mini)
    U.logo(U.mini, 14, 18)
    U.miniL = U.tx(U.mini, "", "smallm", C.t1, UDim2.new(0, 47, 0, 9), UDim2.new(1, -140, 0, 17))
    U.miniS = U.tx(U.mini, "", "tiny", C.t2, UDim2.new(0, 47, 0, 27), UDim2.new(1, -140, 0, 16))
    U.miniB = U.iconBtn(U.mini, "stop-small", -84, 10, true)
    U.miniO = U.iconBtn(U.mini, "two-stacked-squares", -44, 10)
end
-- ---- one line that comes and goes
function U.bubble(parent, text, icon, col, most) -- 40 high, more when the text takes 2 or 3 lines; returns the frame and its size
    local side = 28 + (icon and 28 or 0)
    local w, h = U.wide(text, "smallm") + side, 40
    if most and w > most then
        local lines = math.min(3, math.ceil((w - side) * 1.08 / (most - side)))
        w, h = most, 22 + 17 * lines
    end
    local f = mk("Frame", { Name = "Bubble", Size = UDim2.new(0, w, 0, h), BackgroundColor3 = C.ctl2, BorderSizePixel = 0, ZIndex = 20 }, parent)
    round(f, 11)
    if icon then U.icon(f, icon, 18, col, UDim2.new(0, 14, 0, 11)) end
    local l = U.tx(f, text, "smallm", C.t1, UDim2.new(0, icon and 42 or 14, 0, 0), UDim2.new(1, icon and -56 or -28, 1, 0))
    l.TextWrapped = h > 40
    return f, w, h
end
function U.hint(text) -- beside the floating button, for when the window is away
    if U.hintF then U.hintF:Destroy() U.hintF = nil end
    local x = U.spot(U.tgRoot)
    local f, w = U.bubble(U.tgRoot, text, nil, nil, math.min(420, math.max(x - 20, U.L.vw - x - 72)))
    if not f then return end
    f.BackgroundColor3 = C.win
    U.edge(f)
    local left = x + 62 + w > U.L.vw
    f.Position = UDim2.new(0, left and -(w + 10) or 62, 0, 6)
    U.hintF = f
    task.delay(4, function() if U.hintF == f then U.hintF = nil f:Destroy() end end)
end
U.TOAST = { good = { "circle-check", C.good }, warn = { "triangle-exclamation", C.warn }, lock = { "lock-closed", C.t2 } }
function U.toast(text, kind) -- at the bottom of the window for 3 s, one at a time
    U.toastText = text
    if S.hidden or U.isMini then U.hint(text) return end
    if U.toastF then U.toastF:Destroy() U.toastF = nil end
    local t, L = U.TOAST[kind or "good"] or U.TOAST.good, U.L
    local f, w, h = U.bubble(U.body, text, t[1], t[2], math.min(440, L.w - L.side - 32))
    if not f then return end
    f.Position = UDim2.new(0, L.side + math.floor((L.w - L.side - w) / 2), 1, -16 - h)
    U.toastF = f
    task.delay(h > 40 and 6 or 3, function() if U.toastF == f then U.toastF = nil f:Destroy() end end)
end
-- ---- a list under a field or chip: items = { text, ... }, take(i, text)
-- It closes with a tap anywhere else (the game too), when the page is scrolled and when another page is opened.
function U.menuOff()
    if not U.menuF then return end
    U.fresh("menu")
    U.menuF:Destroy()
    U.menuF = nil
end
function U.menu(anchor, items, cur, take, width)
    U.menuOff()
    if #items == 0 then return end
    local L, m = U.L, 8
    local cover = mk("TextButton", { Name = "Menu", Text = "", BackgroundTransparency = 1, AutoButtonColor = false, Size = UDim2.new(1, 0, 1, 0), BorderSizePixel = 0, ZIndex = 15 }, U.body)
    U.menuF = cover
    U.conns.menu = {}
    local function on(sig, fn) table.insert(U.conns.menu, sig:Connect(fn)) end
    on(cover.MouseButton1Click, U.menuOff)
    pcall(function() on(U[U.tab]:GetPropertyChangedSignal("CanvasPosition"), U.menuOff) end)
    on(UIS.InputBegan, function(i) -- a press outside the window
        if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then return end
        local p, o, q = i.Position, U.body.AbsolutePosition, U.body.AbsoluteSize
        if p.X < o.X or p.Y < o.Y or p.X > o.X + q.X or p.Y > o.Y + q.Y then U.menuOff() end
    end)
    local a, b, z = anchor.AbsolutePosition, U.body.AbsolutePosition, anchor.AbsoluteSize
    local x, y, w = (a.X - b.X) / L.scale, (a.Y - b.Y) / L.scale, math.max(width or 0, z.X / L.scale)
    local h = math.min(#items * 36 + 8, 8 * 36 + 8, L.h - 2 * m)
    local below = y + z.Y / L.scale + 4
    if below + h > L.h - m then below = math.max(m, y - h - 4) end
    x = math.clamp(x, m, math.max(m, L.w - w - m))
    local f = mk("Frame", { Position = UDim2.new(0, x, 0, below), Size = UDim2.new(0, w, 0, h), BackgroundColor3 = C.ctl2, BorderSizePixel = 0, Active = true }, cover)
    round(f, 9)
    local s = mk("ScrollingFrame", { Position = UDim2.new(0, 0, 0, 4), Size = UDim2.new(1, -4, 1, -8), BackgroundTransparency = 1, BorderSizePixel = 0,
        ScrollBarThickness = 4, ScrollBarImageColor3 = C.t3, CanvasSize = UDim2.new(0, 0, 0, #items * 36) }, f)
    for i, t in ipairs(items) do
        local r = mk("TextButton", { Text = "", BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, Position = UDim2.new(0, 0, 0, (i - 1) * 36),
            Size = UDim2.new(1, 0, 0, 36) }, s)
        U.tx(r, t, i == cur and "smallb" or "small", i == cur and C.t1 or C.t2, UDim2.new(0, 12, 0, 0), UDim2.new(1, -20, 1, 0))
        on(r.MouseButton1Click, function() U.menuOff() take(i, t) end)
    end
end
-- a second tap within 4 s does it; the button says so meanwhile
function U.twice(b, ask, fn)
    if U.armed == b and now() < (U.armedTill or 0) then U.armed = nil fn() return end
    local was = b.Text
    U.armed, U.armedTill = b, now() + 4
    b.Text = ask
    task.delay(4, function() if S.alive and b.Parent and b.Text == ask then b.Text = was end if U.armed == b then U.armed = nil end end)
end
-- ---- moving between pages
function U.vis() for _, k in ipairs(U.tabKeys) do U[k].Visible = k == U.tab and not S.hidden and not U.isMini end end
function U.heads() -- the names in the top bar
    local L, main = U.L, U.PARENT[U.tab] or U.tab
    local pair = (main == "but" and U.tabCrt) or (main == "pet" and U.tabTeam) or nil
    local second = U.PARENT[U.tab] ~= nil
    local h, x = L.phone and 48 or 56, L.side + L.pad
    local w = U.wide(U.TITLE[main], "title") + 4
    U.put(U.head, U.TITLE[main])
    U.head.Position, U.head.Size = UDim2.new(0, x, 0, math.floor(h / 2) - 20), UDim2.new(0, w, 0, 40)
    U.head.TextColor3 = second and C.t3 or C.t1
    U.tabCrt.Visible, U.tabTeam.Visible = pair == U.tabCrt, pair == U.tabTeam
    x = x + w
    if pair then
        local w2 = U.wide(pair.Text, "title") + 4
        pair.Position, pair.Size = UDim2.new(0, x + 14, 0, math.floor(h / 2) - 20), UDim2.new(0, w2, 0, 40)
        pair.TextColor3 = second and C.t1 or C.t3
        x = x + 14 + w2
    end
    local st = L.icons and U.tab ~= "farm" -- (without the account block: what it is doing, beside the name)
    U.topDot.Visible, U.topL.Visible = st, st
    U.topDot.Position = UDim2.new(0, x + 12, 0, math.floor(h / 2) - 4)
    U.topL.Position, U.topL.Size = UDim2.new(0, x + 28, 0, math.floor(h / 2) - 9), UDim2.new(1, -(x + 28 + 84), 0, 18)
end
local function showTab(which)
    U.menuOff()
    for _, k in ipairs(U.tabKeys) do if k ~= which then U.evict(k) end end
    U.tab = which
    U.build(which)
    U.syncPage(which)
    U.anim = U.tapped
    local main = U.PARENT[which] or which
    for _, t in ipairs(U.tabsAll) do
        local on = t.page == main
        U.prop(t.b, "BackgroundTransparency", on and 0 or 1)
        U.prop(t.icon, "TextColor3", on and C.butter or C.t2)
        U.prop(t.b, "TextColor3", on and C.butter or C.t2)
        U.prop(t.l, "TextColor3", on and C.t1 or C.t2)
        U.prop(t.l, "Font", on and FT.b or FT.m)
        if t.icon and U.iconR and t.on ~= on then t.on = on pcall(function() t.icon.FontFace = on and U.iconB or U.iconR end) end
    end
    U.anim = nil
    U.heads()
    U.vis()
    pcall(function() U[which].CanvasPosition = Vector2.new(0, 0) end)
    if which == "alt" then
        local t = U.tm()
        local fn = U.altShown or (t and t.paint)
        if type(fn) == "function" then pcall(fn) end
    end
    if U.paintNow then pcall(U.paintNow) end
end
function U.go(which) U.tapped = 2 showTab(which) U.tapped = nil end
function U.restyle() -- the size setting or the screen changed: measure, place, build the open page again
    U.menuOff()
    U.measure()
    U.layout()
    for _, k in ipairs(U.tabKeys) do U.evict(k) end
    showTab(U.tab)
end
click(U.tabFarm, function() U.go("farm") end)
click(U.tabRun, function() U.go("run") end)
click(U.tabSrv, function() U.go("srv") end)
click(U.tabAdm, function() U.go("adm") end)
click(U.tabBut, function() U.go("but") end)
click(U.tabSet, function() U.go("set") end)
click(U.tabCrt, function() U.go("crt") end)
click(U.tabPet, function() U.go("pet") end)
click(U.tabTeam, function() U.go("team") end)
click(U.tabAlt, function() U.go("alt") end)
click(U.head, function() local p = U.PARENT[U.tab] if p then U.go(p) end end)
click(U.who, function() U.go("farm") end)
-- ---- what the switches show and do
local function onoff(name, cfg, after) -- a plain on / off setting
    return { get = function() return name .. (CFG[cfg] and ": ON" or ": OFF") end,
        act = function() CFG[cfg] = not CFG[cfg] if after then after() end end }
end
U.def.colT = onoff("COLLECT", "Collect", function() S.lastCollect = now() end)
U.def.sellT = onoff("SELL THEM", "SellJunk")
U.def.arT = onoff("AUTO ROLL", "AutoRoll", function() task.spawn(AR.apply, "you asked", true) end)
U.def.questT = onoff("QUESTS", "Quests", function() QX.at = 0 end)
U.def.crateT = onoff("OPEN CRATES", "Crates")
U.def.helpT = onoff("HELP WAXES", "Help", function() HX.nextAt, HX.msg = 0, CFG.Help and "looking for waxes to help" or "off" end)
U.def.helpGT = onoff("GUILD CALLS", "HelpGuild")
U.def.gxpT = onoff("GUILD XP BUYS", "GuildXpBuy")
U.def.campT = onoff("CAMPFIRE", "Campfire", function() CF.nextAt, CF.fails, CF.lost = 0, 0, 0 end)
U.def.shT = onoff("GRAB SHOWER", "Shower")
U.def.snapT = { get = function() return "SNAP GLAZE: " .. (CFG.SnapGlaze ~= false and "ON" or "OFF") end, act = function() CFG.SnapGlaze = CFG.SnapGlaze == false end }
U.def.pbT, U.def.pwT, U.def.pfT = onoff("AUTO ADOPT", "PetBuy"), onoff("AUTO WISH", "PetWish"), onoff("AUTO FUSE", "AutoFuse")
U.def.ghostT = { get = function() return PF.GHOST[PF.ghostMode()][1] end, act = PF.cycleGhost }
U.def.startT = onoff("START FARMING ON LOAD", "AutoStart", function() S.autoTap, S.stopAsk = true, nil end)
U.def.rejT = onoff("AUTO REJOIN", "Rejoin")
U.def.pfCalm = { get = function() return "NO ANIMATIONS: " .. (CFG.Calm and "ON" or "OFF") end, act = function() PF.calm(not CFG.Calm) end }
U.def.pfLite = { get = function() return "LITE MODE: " .. (CFG.Lite and "ON" or "OFF") end, act = function() PF.lite(not CFG.Lite) end }
U.def.pfHud = { get = function() return "HIDE GAME HUD: " .. (CFG.HideHud and "ON" or "OFF") end, act = function() PF.hideHud(not CFG.HideHud) end }
U.def.pfRender = { get = function() return "STOP 3D: " .. (CFG.NoRender and "ON" or "OFF") end, act = function() PF.render(not CFG.NoRender) end }
U.def.pfBases = { get = function() return PF.BASES[PF.basesMode()] end, act = function() PF.setBases((PF.basesMode() + 1) % 3) end }
function U.setFps(n) if not PF.cap(n) and n ~= 0 then note("this executor cannot cap fps") U.toast("This executor cannot limit the frame rate", "warn") end end
U.def.pfFps = { get = function() return "FPS CAP: " .. ((CFG.FpsCap or 0) ~= 0 and tostring(CFG.FpsCap) or "GAME") end,
    act = function() U.setFps(PF.CAPS[((table.find(PF.CAPS, CFG.FpsCap or 0) or 1) % #PF.CAPS) + 1]) end }
U.def.tmT = onoff("AUTO TEAMS", "Teams", function()
    if CFG.Teams and CFG.TeamNormal == "" then CFG.TeamNormal = TM.current() end -- start from what you wear now
end)
U.def.tmBuild = onoff("AUTO BUILD TEAMS", "AutoBuild")
-- index, best butter, best crate: after a change it is worked out again at once, and your own choices are put
-- back when all three are off
function IX.changed(wasOn)
    task.spawn(function()
        pcall(IX.tick)
        if wasOn and not IX.on() then IX.fails, IX.pauseUntil = 0, 0 pcall(IX.sync, true) end
    end)
    IX.paint()
end
U.def.ixT = { get = function() return "AUTO INDEX: " .. (CFG.AutoIndex and "ON" or "OFF") end, act = function()
    local was = IX.on()
    CFG.AutoIndex = not CFG.AutoIndex
    IX.discAt = -100 -- read the Index again
    IX.changed(was)
end }
function U.setBest(n)
    local was = IX.on()
    CFG.Best = n
    IX.stackAt = -100
    IX.changed(was)
end
U.def.bestT = { get = function()
    local n = CFG.Best or 0
    return n == 0 and "BEST BUTTER: OFF" or (n == 4 and "BEST: UPGRADES" or ("BEST: TOP " .. n))
end, act = function() U.setBest(((CFG.Best or 0) + 1) % 5) end } -- off -> top 1 -> top 2 -> top 3 -> upgrades -> off
U.def.bcT = { get = function() return "BEST CRATE: " .. (CFG.BestCrate and "ON" or "OFF") end, act = function()
    local was = IX.on()
    CFG.BestCrate = not CFG.BestCrate
    IX.changed(was)
end }
function IX.paint() for _, n in ipairs({ "snapT", "ixT", "bestT", "bcT", "shT" }) do U.sync(n) end end
function PF.paint() -- (the team module calls this after it changed one)
    for _, n in ipairs({ "pfLite", "pfCalm", "pfHud", "pfRender", "pfBases", "pfFps" }) do U.sync(n) end
    if rawget(U, "pfMem") then U.put2(U.pfMem, tostring(CFG.MemLimit)) end
end
function PF.applyAll() -- after a config load: put every switch into effect
    if CFG.Lite then PF.lite(true) end
    if CFG.Calm then PF.calm(true) end
    if CFG.HideHud then PF.hideHud(true) end
    if CFG.NoRender then PF.render(true) end
    if CFG.HideBases then PF.bases(true) end
    if (CFG.FpsCap or 0) ~= 0 then PF.cap(CFG.FpsCap) end
    PF.paint()
end

-- ---- HOME: what it is doing, the stick of best butters, income, Derby, cash, the wax stations, today
U.pages.farm = function(P)
    local L, H = U.L, {}
    U.lit.home = H
    local pn = U.plain(P, 72, C.surf)
    H.panel = pn
    H.dot = U.dotAt(pn, L.spad, 21, 8)
    H.now = U.tx(pn, "", "now", C.t1, UDim2.new(0, L.spad + 17, 0, 14), UDim2.new(1, -(2 * L.spad + 17 + 118), 0, 22))
    H.sub = U.tx(pn, "", "small", C.t2, UDim2.new(0, L.spad + 17, 0, 39), UDim2.new(1, -(2 * L.spad + 17 + 118), 0, 18))
    U.startB = U.btn(pn, "Start", { big = true, icon = "play-small", w = 106 })
    U.startB.Position = UDim2.new(1, -(L.spad + 106), 0, 14)
    click(U.startB, U.toggleRun)
    -- the stick: the best butters in your stack against its room, with the marks of a butter wrapper
    local st = U.box(pn, L.spad, 74, { 1, -2 * L.spad }, 84)
    H.stick = st
    H.stickL = U.tx(st, "", "body", C.t1, nil, UDim2.new(0.65, 0, 0, 18))
    H.stickN = U.rich(U.tx(st, "", "small", C.t2, UDim2.new(0.65, 0, 0, 0), UDim2.new(0.35, 0, 0, 18), true))
    local tr = round(U.box(st, 0, 26, { 1, 0 }, 34, C.well), 9)
    H.fill = U.box(tr, 0, 0, 10, { 1, 0 })
    round(U.box(H.fill, 0, 0, { 1, 0 }, { 1, 0 }, C.butterLow), 9)
    mk("Frame", { Position = UDim2.new(1, -8, 0, 0), Size = UDim2.new(0, 8, 1, 0), BackgroundColor3 = C.butterLow, BorderSizePixel = 0 }, H.fill)
    round(U.box(H.fill, 0, 0, { 1, 0 }, { 1, -7 }, C.butter), 9)
    mk("Frame", { Position = UDim2.new(1, -8, 0, 0), Size = UDim2.new(0, 8, 1, -7), BackgroundColor3 = C.butter, BorderSizePixel = 0 }, H.fill)
    U.box(H.fill, 0, 12, { 1, 0 }, { 1, -19 }, C.butter)
    H.slice = round(U.box(tr, 0, 0, 7, { 1, 0 }, C.sliceLow), 3)
    U.box(H.slice, 0, 0, { 1, 0 }, { 1, -7 }, C.slice)
    H.track, H.marks, H.nums = tr, {}, {}
    H.stats = U.stats(P, { "Income", "Guild Derby", "Cash" }, true)
    -- the stations and the day, side by side
    local two = U.plain(P, 162)
    H.two = two
    local a = round(U.box(two, 0, 0, { 0.5, -L.gap / 2 }, { 1, 0 }, C.surf), 12)
    U.tx(a, "Wax stations", "sec", C.t1, UDim2.new(0, L.spad, 0, 13), UDim2.new(0.6, 0, 0, 19))
    H.busy = U.tx(a, "", "tiny", C.t2, UDim2.new(0.4, 0, 0, 15), UDim2.new(0.6, -L.spad, 0, 16), true)
    H.cells, H.cell = U.box(a, L.spad, 45, { 1, 4 - 2 * L.spad }, 44), {}
    H.keys = {}
    for i, col in ipairs({ C.butter, C.cream, C.other, C.ctl2 }) do
        H.keys[i] = { d = round(U.box(a, L.spad, 104, 8, 8, col), 3), l = U.tx(a, "", "tiny", C.t2, UDim2.new(0, 0, 0, 100), UDim2.new(0, 10, 0, 16)) }
    end
    H.next = U.tx(a, "", "tiny", C.t2, UDim2.new(0, L.spad, 0, 128), UDim2.new(1, -2 * L.spad, 0, 16))
    local b = round(U.box(two, 0, 0, { 0.5, -L.gap / 2 }, { 1, 0 }, C.surf), 12)
    b.Position = UDim2.new(0.5, L.gap / 2, 0, 0)
    U.tx(b, "Today", "sec", C.t1, UDim2.new(0, L.spad, 0, 13), UDim2.new(0.35, 0, 0, 19))
    H.reset = U.tx(b, "", "tiny", C.t2, UDim2.new(0.3, 0, 0, 15), UDim2.new(0.7, -L.spad, 0, 16), true)
    H.day = {}
    for i = 1, 4 do
        local y = 42 + (i - 1) * 27
        H.day[i] = { i = U.icon(b, "circle", 18, C.t2, UDim2.new(0, L.spad, 0, y)), l = U.tx(b, "", "small", C.t1, UDim2.new(0, L.spad + 27, 0, y), UDim2.new(0.62, -L.spad - 27, 0, 18)),
            v = U.tx(b, "", "tiny", C.t2, UDim2.new(0.5, 0, 0, y + 1), UDim2.new(0.5, -L.spad, 0, 16), true) }
    end
    -- counters
    U.sect(P, "Since it started")
    local kv, cells = U.plain(P, 116, C.surf), {}
    for i, cap in ipairs({ "bought", "waxed", "sold", "cash pickups", "rolls", "gifts", "crates opened", "in your hands" }) do
        local cx, cy = ((i - 1) % 4) / 4, 14 + math.floor((i - 1) / 4) * 48
        local off = L.spad * (1 - 2 * cx)
        cells[i] = U.tx(kv, "0", "sec", C.t1, UDim2.new(cx, off, 0, cy), UDim2.new(0.25, -12, 0, 19))
        U.tx(kv, cap, "tiny", C.t2, UDim2.new(cx, off, 0, cy + 20), UDim2.new(0.25, -8, 0, 16))
    end
    U.sBought, U.sPlaced, U.sSold, U.sColl = cells[1], cells[2], cells[3], cells[4]
    H.rolls, H.gifts, H.crates, H.hands = cells[5], cells[6], cells[7], cells[8]
    U.sect(P, "What each part is doing")
    local ps = U.surf(P, 0)
    H.parts = {}
    for i, n in ipairs({ "Helping", "Campfire", "Quests", "Auto Roll", "Index" }) do H.parts[i] = U.kvRow(ps, n) end
    U.sect(P, "Activity")
    H.log = U.logRows(P, 6)
end
function U.logRows(parent, n) -- "15:32:03   Bought Blossom Butter" lines; returns a painter: set({ { time, text }, ... })
    local f, rows = U.surf(parent, 11), {}
    local function row(i)
        local r = mk("Frame", { Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = i }, f)
        rows[i] = { f = r, a = U.tx(r, "", "tiny", C.t3, nil, UDim2.new(0, 62, 1, 0)), b = U.tx(r, "", "small", C.t1, UDim2.new(0, 66, 0, 0), UDim2.new(1, -66, 1, 0)) }
        return rows[i]
    end
    row(1)
    return function(list, none)
        for i = 1, math.max(#rows, math.min(#list, n)) do
            local e = list[i]
            local r = rows[i] or (e and row(i))
            if i == 1 and not e then e = { "", none or "Nothing yet." } end
            if r then
                U.prop(r.f, "Visible", e ~= nil)
                if e then
                    local late = e[1] ~= ""
                    U.put(r.a, e[1])
                    U.put(r.b, e[2])
                    U.prop(r.b, "TextColor3", late and C.t1 or C.t2)
                    U.prop(r.b, "Position", UDim2.new(0, late and 66 or 0, 0, 0), late)
                end
            end
        end
    end
end
function U.stickSet(H, n, cap) -- n best butters of cap
    if H.cap ~= cap then -- the wrapper's marks: one every 10, a number at 0, a third, two thirds and the end
        H.cap = cap
        for _, m in ipairs(H.marks) do m.f:Destroy() end
        for _, m in ipairs(H.nums) do m:Destroy() end
        H.marks, H.nums = {}, {}
        for k = 10, cap - 1, math.max(10, math.ceil(cap / 200) * 10) do
            H.marks[#H.marks + 1] = { x = k / cap, f = mk("Frame", { Position = UDim2.new(k / cap, 0, 0, 0), Size = UDim2.new(0, 1, 0, 10), BackgroundColor3 = C.markOff,
                BorderSizePixel = 0, ZIndex = 3 }, H.track) }
        end
        for i = 0, 3 do
            local l = U.tx(H.stick, tostring(math.floor(cap * i / 3 + 0.5)), "tiny", C.t3, UDim2.new(i / 3, i == 0 and 0 or (i == 3 and -40 or -20), 0, 66), UDim2.new(0, 40, 0, 16))
            l.TextXAlignment = (i == 0 and Enum.TextXAlignment.Left) or (i == 3 and Enum.TextXAlignment.Right) or Enum.TextXAlignment.Center
            H.nums[i + 1] = l
        end
    end
    if H.fillN == n then return end
    H.fillN = n
    local p = math.clamp(n / math.max(1, cap), 0, 1)
    H.fill.Visible, H.slice.Visible = p >= 0.04, p > 0 and p < 1
    H.fill.Size = UDim2.new(p, p < 1 and -9 or 0, 1, 0)
    H.slice.Position = p < 0.04 and UDim2.new(0, 0, 0, 0) or UDim2.new(p, -7, 0, 0)
    for _, m in ipairs(H.marks) do
        m.f.Visible = math.abs(m.x - p) > 0.017
        m.f.BackgroundColor3 = m.x < p and C.markOn or C.markOff
    end
end
function U.meter(H, L, best, derby, other, free, plain) -- a square per station: best butter, Derby, anything else, free
    local n = best + derby + other + free
    if #H.cell ~= n then
        for _, c in ipairs(H.cell) do c:Destroy() end
        H.cell = {}
        local tall = n > 24 and 13 or 20
        for i = 1, n do
            local c = round(U.box(H.cells, 0, 0, { 1 / 12, -4 }, tall, C.ctl), n > 24 and 4 or 5)
            c.Position = UDim2.new(((i - 1) % 12) / 12, 0, 0, math.floor((i - 1) / 12) * (tall + 4))
            H.cell[i] = c
        end
    end
    for i, c in ipairs(H.cell) do
        U.prop(c, "BackgroundColor3", i <= best and C.butter or (i <= best + derby and C.cream or (i <= best + derby + other and C.other or C.ctl)))
    end
    -- the legend under it: only what there is, on a second line when one is too short
    local rows = math.ceil(n / 12)
    local top = 52 + math.max(2, rows) * (n > 24 and 17 or 24)
    if n > 24 and rows < 3 then top = 100 end
    local x, y, room = L.spad, top, (L.inner - L.gap) / 2 - L.spad
    for i, k in ipairs({ { best, " best" }, { derby, plain and " busy" or " Derby" }, { other, " other" }, { free, " free" } }) do
        local e = H.keys[i]
        local on = k[1] > 0
        U.prop(e.d, "Visible", on) U.prop(e.l, "Visible", on)
        if on then
            local t = k[1] .. k[2]
            local w = U.wide(t, "tiny") + 1
            if x + 13 + w > room then x, y = L.spad, y + 18 end
            U.put(e.l, t)
            U.prop(e.d, "Position", UDim2.new(0, x, 0, y + 4), x .. ":" .. y)
            U.prop(e.l, "Position", UDim2.new(0, x + 13, 0, y), x .. ":" .. y)
            U.prop(e.l, "Size", UDim2.new(0, w, 0, 16), w)
            x = x + 13 + w + 9
        end
    end
    local ny = y + (y > top and 22 or 28)
    U.prop(H.next, "Position", UDim2.new(0, L.spad, 0, ny), ny)
    local h = math.max(162, ny + 34)
    U.prop(H.two, "Size", UDim2.new(1, 0, 0, h), h)
end

-- ---- AUTOFARM: the loop, and the things you can do by hand
U.pages.run = function(P)
    local f = U.surf(P)
    U.colT = U.switch(f, "COLLECT: ON", "Collect cash", "Steps on the collector by itself.", { pre = function(s)
        local w = U.wide("every", "small") + 2
        U.add(s, U.tx(s.b, "every", "small", C.t2, nil, UDim2.new(0, w, 0, 20)), w, 20)
        U.secB = U.add(s, U.field(s.b, tostring(CFG.Every), "60", 92, "s"), 92, 36)
    end })
    U.commit(U.secB, function(t)
        local n = tonumber(t:match("^%s*(%d+)%s*$"))
        if not n or n < 1 then note("interval must be a whole number >= 1") return false, "Use whole seconds, 1 or more" end
        if n ~= CFG.Every then CFG.Every, S.lastCollect = n, now() note("collect every " .. n .. "s") end
        return true
    end, function() return tostring(CFG.Every) end)
    U.sellT = U.switch(f, "SELL THEM: ON", "Sell the rest", "Butters you did not tick are sold, never waxed.")
    U.arT = U.switch(f, "AUTO ROLL: OFF", "Auto Roll", "Keeps the game's Auto Roll pass running.")
    U.questT = U.switch(f, "QUESTS: OFF", "Event quests", "Claims them, and pulls or collects when a quest asks.")
    U.sect(P, "Do it once")
    f = U.surf(P)
    local function hand(title, sub, buttons, o) -- a row with its own buttons
        local s, out = U.srow(f, title, sub, o), {}
        for i, t in ipairs(buttons) do
            local b, w, h = U.btn(s.b, t, { small = true })
            out[i] = U.add(s, b, w, h)
        end
        U.geo(s)
        return s, out[1], out[2]
    end
    local H = {}
    U.lit.run = H
    H.pad, U.buyB = hand("Butter on the pad", "Nothing right now", { "Buy" }, { grow = false })
    H.held, U.plB, U.sellB = hand("What you are holding", "Nothing right now", { "Wax", "Sell" }, { grow = false })
    H.crate, U.crateB = hand("Crate on your stand", "None right now", { "Open" }, { grow = false })
    H.spot, U.padB = hand("Collector spot", "Found by itself", { "Use where I stand" }, { grow = false })
    U.byHand(U.buyB, "buying (manual)...", doBuy, function()
        local bp = buyPrompt()
        if not (bp and bp.Enabled) then return "There is nothing on the pad to buy" end
        if cashShort() then return "Not enough cash for this one" end
    end, function() return S.bought end, "Bought it", "The buy did not go through", true)
    U.byHand(U.plB, "waxing (manual)...", doPlace, function()
        local h = carriedName()
        if not h then return "There is nothing in your hands" end
        if not isTarget(h) then return U.nice(key(h)) .. " is not ticked, so it is not waxed" end
        if freeCount() < 1 then return "Every wax station is busy" end
    end, function() return S.placed end, "Waxed it", "Could not wax it")
    U.byHand(U.sellB, "selling...", doSell, function()
        local h = carriedName()
        if not h then return "There is nothing in your hands" end
        if IX.isLimited(h) then return "A Limited butter is never sold" end
        if isTarget(h) then return U.nice(key(h)) .. " is ticked, so it is not sold" end
    end, function() return S.sold end, "Sold it", "Could not sell it")
    U.byHand(U.crateB, "opening crate...", doCrate, function()
        if not (CRATE.on or CRATE.waiting) then return "There is no crate on your stand" end
    end, function() return S.crates end, "Opened it", nil, true)
    click(U.padB, function()
        S.plot = findPlot() or S.plot
        local c, h = char(), S.plot and S.plot:FindFirstChild("RolledSquishyPlaceHolder")
        if not (c and h and h:IsA("BasePart")) then note("SET PAD: need character and plot") U.toast("Your character or plot has not loaded yet", "warn") return end
        if PF.hold then U.toast(U.lockOf(U.tgGhost) and "You are hidden under the ground. Tap Stop, switch the ghost off, then stand on the spot" or "You are hidden under the ground: switch the ghost off first", "warn") return end
        S.manualPad = h.CFrame:ToObjectSpace(c.HumanoidRootPart.CFrame)
        savePad(S.manualPad)
        note("collect pad saved at your position")
        U.toast("Saved: cash is collected here from now on")
    end)
end
-- one of the by-hand buttons: says why when nothing can happen, and how it went (the farm's own checks still decide)
function U.byHand(b, label, fn, why, count, done, failed, arg)
    click(b, function()
        S.plot = findPlot() or S.plot
        if S.busy then U.toast("Busy right now: " .. U.say(S.busyText):gsub("^%u", string.lower) .. ". Try again in a moment", "warn") return end
        local ok, no = pcall(why)
        local n = count()
        if fn == doSell then S.sellFails = 0 end
        if fn == doCrate then CRATE.lastFail, CRATE.summonFails, CRATE.ignoreUntil, S.crateFails = 0, 0, 0, 0 end
        if ok and no then U.toast(no, "warn") end
        task.spawn(function()
            runAction(label, fn, arg)
            if S.alive and not (ok and no) then 
                local good = count() > n
                if good or failed then U.toast(good and done or failed, good and "good" or "warn") end
            end
        end)
    end)
end

-- ---- BUTTERS: the two strategies, then every butter by rarity, best first. A group's rows exist only while it is open.
local LST = { at = 0, open = {}, rows = {}, heads = {}, view = "all", rar = nil, q = "" }
U.LST = LST
function U.tickBox(parent, x, y) -- 20 x 20; the mark is made when it is first ticked
    return round(U.box(parent, x, y, 20, 20, C.ctl2), 6)
end
function U.tickShow(r, on) -- r = { b = row button, box = , l = label or nil }
    if r.on == on then return end
    r.on = on
    r.box.BackgroundColor3 = on and C.t1 or C.ctl2
    if on and not r.mark then
        r.mark = U.icon(r.box, "check", 14, C.win, UDim2.new(0, 3, 0, 3), true)
        if r.mark and not U.iconR then r.mark.Visible, r.mark.Text, r.mark.Font = true, "x", FT.b end
    end
    if r.mark then r.mark.Visible = on end
    local l = r.l or r.b
    l.TextColor3 = on and C.t1 or C.t2
end
function U.searchBar(P, hint, chips, more) -- a search field with chips at its right. chips = { text, ... }
    local f = U.plain(P, 36)
    local x, out = 0, {}
    if more then x = -32 out.more = U.iconBtn(f, "arrow-rotate-right", x, 2) x = x - 4 end
    for i = #chips, 1, -1 do
        local w = U.wide(chips[i], "smallm") + 24
        x = x - w
        out[i] = U.chip(f, chips[i], x, w)
        x = x - 8
    end
    local s = U.field(f, "", hint, 10)
    s.Size = UDim2.new(1, x, 0, 36)
    s:FindFirstChildOfClass("UIPadding").PaddingLeft = UDim.new(0, U.iconR and 36 or 12)
    U.icon(s, "magnifying-glass", 16, C.t3, UDim2.new(0, -24, 0.5, -8))
    out.box = s
    return out
end
U.pages.but = function(P)
    local f = U.surf(P)
    U.ixT = U.switch(f, "AUTO INDEX: OFF", "Fill the Index", "Waxes every butter your Index is missing.")
    U.bestT = U.segs(f, "BEST BUTTER: OFF", "Best butters", "The top ones, or any that beat your stack.",
        { { "Off", "OFF" }, { "Top 1", "TOP 1" }, { "Top 2", "TOP 2" }, { "Top 3", "TOP 3" }, { "Upgrades", "UPGRADES" } }, function(i) U.setBest(i - 1) end, { wide = true })
    if U.tm() then U.note(P, "The team picks butters too, so ticks can change by themselves.", "lock-closed") end
    local bar = U.searchBar(P, "Search butters", { "All", "Ticked 00", "Any rarity   " }, true)
    bar[3].TextXAlignment = Enum.TextXAlignment.Left
    U.pad(bar[3], 12, 0, 0, 0)
    U.icon(bar[3], "chevron-small-down", 14, C.t3, UDim2.new(1, -22, 0, 9))
    LST.bar, LST.view, LST.rar, LST.q = bar, "all", nil, ""
    U.on(bar.box:GetPropertyChangedSignal("Text"), function()
        local q = norm(bar.box.Text)
        if q == LST.q then return end
        LST.q = q
        task.delay(0.25, function() if S.alive and LST.bar == bar and LST.q == q then U.butRender() end end)
    end)
    click(bar[1], function() LST.view, LST.rar = "all", nil U.butRender() end)
    click(bar[2], function() LST.view = LST.view == "ticked" and "all" or "ticked" U.butRender() end)
    click(bar[3], function()
        local list, cur = { "Any rarity" }, 1
        for i = #CAT.rarOrder, 1, -1 do
            list[#list + 1] = U.rarName(CAT.rarOrder[i])
            if CAT.rarOrder[i] == LST.rar then cur = #list end
        end
        U.menu(bar[3], list, cur, function(i) LST.rar = i > 1 and CAT.rarOrder[#CAT.rarOrder - i + 2] or nil U.butRender() end, 170)
    end)
    click(bar.more, function() CAT.at = 0 catReady() U.butRender() U.toast("Read the butters again: " .. CAT.n .. " found") end)
    U.butList = mk("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, BorderSizePixel = 0,
        LayoutOrder = U.nextIn(P) }, P)
    U.list(U.butList, 6)
    if catReady() then -- open at the start: the groups that hold a tick
        LST.open = {}
        for r, list in pairs(CAT.members) do for _, k in ipairs(list) do if CFG.Targets[k] then LST.open[r] = true break end end end
        if not next(LST.open) then LST.open[CAT.rarOrder[#CAT.rarOrder] or ""] = true end
    end
    U.butRender()
end
U.gone.but = function() LST.rows, LST.heads, LST.bar, LST.at, LST.q, LST.view, LST.rar = {}, {}, nil, 0, "", "all", nil end
function U.rarName(r) return r == "?" and "New" or r end
function U.setTick(k, on)
    CFG.Targets[k] = on or nil
    if LST.rows[k] then U.tickShow(LST.rows[k], on == true) end
end
function U.butRender() -- the groups for what is searched and filtered
    if not U.built.but or not rawget(U, "butList") then return end
    local was = U.scope
    U.fresh("butList")
    U.scope = "butList"
    for _, ch in ipairs(U.butList:GetChildren()) do if ch:IsA("GuiObject") then ch:Destroy() end end
    U.ord[U.butList] = nil
    LST.rows, LST.heads = {}, {}
    if not catReady() then
        U.empty(U.butList, "The butters have not loaded yet. They appear here in a moment.")
        LST.at = 0
        U.scope = was
        return
    end
    LST.at = CAT.at
    local shown = 0
    if LST.view == "ticked" then
        local r = U.plain(U.butList, 32)
        U.tx(r, "Everything that is ticked", "small", C.t2, nil, UDim2.new(1, -120, 1, 0))
        local cl = U.btn(r, "Untick all", { small = true, kind = "text", w = 96 })
        cl.Position = UDim2.new(1, -96, 0, 0)
        U.on(cl.MouseButton1Click, function() U.twice(cl, "Tap again", function()
            for k in pairs(CFG.Targets) do CFG.Targets[k] = nil end
            U.butRender()
            U.saveSoon()
        end) end)
    end
    for i = #CAT.rarOrder, 1, -1 do
        local r = CAT.rarOrder[i]
        local list = {}
        for _, k in ipairs(CAT.members[r] or {}) do
            if (LST.q == "" or norm(prettyOf(k)):find(LST.q, 1, true)) and (LST.view ~= "ticked" or CFG.Targets[k]) then list[#list + 1] = k end
        end
        if #list > 0 and (not LST.rar or LST.rar == r) then shown = shown + 1 U.butGroup(r, list) end
    end
    if shown == 0 then U.empty(U.butList, LST.view == "ticked" and "Nothing is ticked. Tap All and pick what to buy and wax." or "No butter by that name.") end
    U.scope = was
    U.paint.but()
end
function U.butGroup(r, list)
    local open = LST.open[r] or LST.q ~= "" or LST.view == "ticked" or LST.rar == r
    local h = mk("TextButton", { Text = "", BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, Size = UDim2.new(1, 0, 0, 34),
        LayoutOrder = U.nextIn(U.butList) }, U.butList)
    round(U.box(h, 0, 12, 10, 10, RC[r] or C.none), 3)
    local w = U.wide(U.rarName(r), "bodyb") + 4
    U.tx(h, U.rarName(r), "bodyb", C.t1, UDim2.new(0, 19, 0, 7), UDim2.new(0, w, 0, 20))
    local e = { list = list, n = U.tx(h, "", "tiny", C.t2, UDim2.new(0, 19 + w + 6, 0, 9), UDim2.new(1, -(19 + w + 6 + 112), 0, 17)), btn = h, rar = r }
    e.all = U.btn(h, "Tick all", { small = true, kind = "text", w = 84 })
    e.all.Position = UDim2.new(1, -84 - 22, 0, 1)
    e.arrow = U.icon(h, open and "chevron-small-down" or "chevron-small-right", 16, C.t3, UDim2.new(1, -20, 0, 9))
    LST.heads[r] = e
    U.on(h.MouseButton1Click, function() LST.open[r] = not open U.butRender() end)
    U.on(e.all.MouseButton1Click, function()
        local off = false
        for _, k in ipairs(list) do if not CFG.Targets[k] then off = true break end end
        for _, k in ipairs(list) do U.setTick(k, off) end
        U.paint.but()
        U.saveSoon()
    end)
    if not open then return end
    local g = U.plain(U.butList, math.ceil(#list / 2) * 36 + 12, C.surf)
    for i, k in ipairs(list) do
        local col = (i - 1) % 2
        local b = mk("TextButton", { Text = U.nice(k), Font = FT.m, TextSize = U.KIND.body[2], TextColor3 = C.t2, BackgroundTransparency = 1, BorderSizePixel = 0,
            AutoButtonColor = false, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
            Position = UDim2.new(col / 2, col == 0 and U.L.spad or 6, 0, 6 + math.floor((i - 1) / 2) * 36), Size = UDim2.new(0.5, -(U.L.spad + 6), 0, 36) }, g)
        U.pad(b, 31, 0, 0, 0)
        local row = { b = b, on = false, box = U.tickBox(b, -31, 8) }
        LST.rows[k] = row
        U.tickShow(row, CFG.Targets[k] == true)
        U.on(b.MouseButton1Click, function() U.setTick(k, not CFG.Targets[k]) U.paint.but() U.saveSoon() end)
    end
end
local function buildList() if catReady() then U.butRender() end end -- (the old name: probes call it)

-- ---- CRATES: the dearest first. The game's own name and the built-in one of the same crate are one row.
function U.crateRows()
    local by, out, rank = {}, {}, {}
    for i, r in ipairs(CAT.rarOrder) do rank[r] = i end
    for _, c in ipairs(CR.list()) do
        local id = norm(c.title or c.name)
        local e = by[id]
        if not e then e = { ks = {}, title = c.title or c.name, rar = c.rar } by[id] = e out[#out + 1] = e end
        e.ks[#e.ks + 1] = c.k
        if tonumber(c.price) and c.price > 0 and not c.guess then e.price = math.max(e.price or 0, c.price) end
        if CR.seen[c.k] then e.rar = c.rar or e.rar end
        e.i = #out
    end
    table.sort(out, function(a, b) -- by price; those without one by the game's order of rarities (an unknown one is new, so above them)
        if (a.price or 0) ~= (b.price or 0) then return (a.price or 0) > (b.price or 0) end
        local x, y = rank[a.rar or ""] or 1000, rank[b.rar or ""] or 1000
        if x ~= y then return x > y end
        return a.i > b.i
    end)
    return out
end
function U.crateOn(e) for _, k in ipairs(e.ks) do if CFG.CrateTicks[k] then return true end end return false end
U.pages.crt = function(P)
    local f = U.surf(P)
    U.crateT = U.switch(f, "OPEN CRATES: ON", "Open the crates you tick", "The others stay on your stand.")
    U.bcT = U.switch(f, "BEST CRATE: OFF", "Best crate too", "The game's most expensive one, also when a new one comes out.")
    local bar = U.plain(P, 32)
    U.crtInfo = U.tx(bar, "", "small", C.t2, UDim2.new(0, 0, 0, 0), UDim2.new(1, -150, 1, 0))
    local cl = U.btn(bar, "Untick all", { small = true, kind = "text", w = 96 })
    cl.Position = UDim2.new(1, -132, 0, 0)
    U.on(cl.MouseButton1Click, function() U.twice(cl, "Tap again", function() CFG.CrateTicks = {} CR.paint() U.saveSoon() end) end)
    click(U.iconBtn(bar, "arrow-rotate-right", -32, 0), function() CR.build() U.toast("Read the crates again") end)
    U.crtList = U.plain(P, 10, C.surf)
    CR.build()
end
U.gone.crt = function() CR.boxes, CR.rows, CR.built = {}, {}, 0 end
function CR.paint()
    local n, t = 0, 0
    for _, r in ipairs(CR.rows or {}) do
        local on = U.crateOn(r.e)
        n, t = n + 1, t + (on and 1 or 0)
        U.tickShow(r, on)
    end
    if rawget(U, "crtInfo") then U.put(U.crtInfo, ("%d crates, %d ticked"):format(n, t)) end
    U.sync("crateT")
end
function CR.build()
    if not rawget(U, "crtList") then return end
    local was = U.scope
    U.fresh("crtList")
    U.scope = "crtList"
    for _, ch in ipairs(U.crtList:GetChildren()) do if ch:IsA("GuiObject") then ch:Destroy() end end
    CR.boxes, CR.rows = {}, {}
    local list = U.crateRows()
    U.crtList.Size = UDim2.new(1, 0, 0, #list * 40 + 12)
    for i, e in ipairs(list) do
        local b = mk("TextButton", { Text = "", BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false,
            Position = UDim2.new(0, U.L.spad, 0, 6 + (i - 1) * 40), Size = UDim2.new(1, -2 * U.L.spad, 0, 40) }, U.crtList)
        local r = { b = b, e = e, on = false, box = U.tickBox(b, 0, 10), l = U.tx(b, e.title, "body", C.t2, UDim2.new(0, 50, 0, 0), UDim2.new(1, -190, 1, 0)) }
        round(U.box(b, 31, 15, 10, 10, RC[e.rar or ""] or C.none), 3)
        U.tx(b, e.price and ("$" .. U.money(e.price)) or "price unknown", "small", C.t2, UDim2.new(1, -140, 0, 0), UDim2.new(0, 140, 1, 0), true)
        CR.rows[i] = r
        for _, k in ipairs(e.ks) do CR.boxes[k] = b end
        U.on(b.MouseButton1Click, function()
            local on = not U.crateOn(e)
            for j, k in ipairs(e.ks) do CFG.CrateTicks[k] = (on and j == #e.ks) or nil end
            CR.paint()
            U.saveSoon()
        end)
    end
    CR.built = CR.at
    U.scope = was
    CR.paint()
end

-- ---- PETS: three switches, the plan, then every pet, best first, with its three chips
U.ROLES = { farm = "Everyday", full = "All busy", glaze = "Glazing", wax = "Placing wax" }
U.pages.pet = function(P)
    local f, H = U.surf(P), {}
    U.lit.pet = H
    U.pbT = U.switch(f, "AUTO ADOPT: OFF", "Adopt pets", "Buys pets marked Adopt when they show up.")
    U.pwT = U.switch(f, "AUTO WISH: OFF", "Make wishes", "Keeps a wish going for pets marked Wish.")
    U.pfT = U.switch(f, "AUTO FUSE: OFF", "Fuse into Bigs and Huges", "Only when no team gets weaker.")
    H.togo = U.sect(P, "Your best teams", " ")
    f = U.surf(P, 0)
    H.team = {}
    for i, k in ipairs({ "farm", "full", "glaze", "wax" }) do H.team[k] = U.kvRow(f, U.ROLES[k]) end
    H.fuse = U.note(P, "")
    H.note, H.noteI = U.note(P, "The team picks what to adopt and wish for. Keep one to set it yourself.", "lock-closed")
    H.note.Parent.Visible = false
    local bar = U.searchBar(P, "Search pets", { "All", "In a team", "Turned on" })
    H.bar, H.q, H.view = bar, "", 1
    U.on(bar.box:GetPropertyChangedSignal("Text"), function()
        local q = norm(bar.box.Text)
        if q == H.q then return end
        H.q = q
        task.delay(0.25, function() if S.alive and U.lit.pet == H and H.q == q then PX.build() end end)
    end)
    for i = 1, 3 do click(bar[i], function() H.view = i PX.build() end) end
    U.petList = mk("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, BorderSizePixel = 0,
        LayoutOrder = U.nextIn(P) }, P)
    U.list(U.petList, 6)
    PX.build()
end
U.gone.pet = function() PX.rows, PX.built, U.lit.pet = {}, false, nil end
PX.RC = RC
function PX.state(name) -- what the three chips say: adopt "" / "ANY" / "BIG", wish, keep
    local w = CFG.Pets[name] or {}
    return w.b and (w.g and "BIG" or "ANY") or "", w.w == true, tonumber(w.f) == -1
end
function PX.paintRow(name)
    local r = PX.rows and PX.rows[name]
    if not r then return end
    local a, w, k = PX.state(name)
    r.st = { b = a, w = w, f = k and "KEEP" or "AUTO" }
    U.put(r.b, a == "" and "Adopt" or (a == "BIG" and "Big only" or "Any size"))
    local dim = (U.petLocked(name) and 0.45) or 0
    for b, on in pairs({ [r.b] = a ~= "", [r.w] = w, [r.f] = k }) do
        local d = b ~= r.f and dim or 0
        U.prop(b, "BackgroundTransparency", on and d or 1)
        U.prop(b, "TextColor3", on and C.t1 or C.t2)
        U.prop(b, "TextTransparency", d)
    end
end
-- (with the team module both chips are set from its wanted list every minute, but for a pet marked Keep)
function U.petLocked(name) return U.tm() ~= nil and tonumber((CFG.Pets[name] or {}).f) ~= -1 end
function PX.flag(name, f) -- b: off -> any size -> Big only -> off; w: wish; f: keep (never fuse) or as the plan says
    if f ~= "f" and U.petLocked(name) then U.toast("The team sets this one. Tap Keep first to set it yourself", "lock") return end
    local w = CFG.Pets[name] or {}
    if f == "f" then w.f = tonumber(w.f) ~= -1 and -1 or nil
    elseif f == "b" then
        if not w.b then w.b, w.g = true, nil elseif not w.g then w.g = true else w.b, w.g = nil, nil end
    elseif w[f] then w[f] = nil else w[f] = true end
    CFG.Pets[name] = (w.b or w.g or w.w or w.f) and w or nil
    PX.paintRow(name)
    PX.liveAt = 0
    U.saveSoon()
end
function PX.paintAll()
    for n in pairs(PX.rows or {}) do PX.paintRow(n) end
    for _, n in ipairs({ "pbT", "pwT", "pfT" }) do U.sync(n) end
end
function FU.planText(d) -- the plan in words (only what is worked out already: never waits here)
    local plan = FU.dreamT
    if not plan then return "working the plan out..." end
    local nb, nh = FU.needFor(""), FU.needFor("Big")
    local L = { ("%d copies make a Big, %d Bigs a Huge | %d pets worn"):format(nb, nh, FU.slots()) }
    for _, t in ipairs(FU.dreamTeams or {}) do L[#L + 1] = t.team:upper() .. ": " .. table.concat(t.names, ", ") end
    local hg, bg, cp = FU.toGo(d)
    L[#L + 1] = (hg + bg + cp == 0) and "every planned pet is there"
        or ("to go: %d Huge, %d Big | %d more copies to find"):format(hg, bg, cp)
    if FU.fuseMsg ~= "" then L[#L + 1] = FU.fuseMsg end
    return table.concat(L, "\n")
end
function FU.toGo(d) -- what the plan still misses: Huges, Bigs, copies
    local hg, bg, cp = 0, 0, 0
    for name, g in pairs(FU.dreamT or {}) do
        local h, have = FU.have(name, d)
        local _, need = FU.goal(name)
        hg = hg + math.max(0, g.Huge - h.Huge)
        bg = bg + math.max(0, g.Big - h.Big)
        cp = cp + math.max(0, need - have)
    end
    return hg, bg, cp
end
function U.petStatus(name, d) -- the few words after a pet's name; true when it is complete
    if not d then return "" end
    local g, need = FU.goal(name)
    if not g then return "" end
    local h, have = FU.have(name, d)
    local v = (g.Huge > 0 and "Huge") or (g.Big > 0 and "Big") or ""
    local got, want = h[v] or 0, g[v] or 0
    if v == "" then return ("%d of %d"):format(math.min(got, want), want), have >= need end
    if have >= need and got >= want then return ("%s %d of %d"):format(v, want, want), true end
    return ("%s %d of %d"):format(v, math.min(got, want), want), false, ("%d/%d copies"):format(math.min(have, need), need)
end
function PX.live() -- once a second while the page is open: wish timers and status lines
    if not PX.built then PX.build() return end
    if now() - (PX.liveAt or 0) < 1 then return end
    PX.liveAt = now()
    local w, d, H = PX.wishes(), PX.data(), U.lit.pet
    local fresh = d ~= PX.liveD or now() - (PX.liveFull or 0) > 5 -- (the counts: only when the pets changed)
    PX.liveD = d
    if fresh then PX.liveFull = now() end
    for n, r in pairs(PX.rows) do
        if fresh then r.stat = FU.status(n, d) r.word, r.full, r.more = U.petStatus(n, d) end
        if fresh then PX.paintRow(n) end -- (what the team module changed)
        local mins = w[n] and math.ceil(w[n] / 60)
        r.desc.Text = (mins and ("wishing %dm | "):format(mins) or "") .. (r.stat and (r.stat .. " | ") or "") .. r.boostText
        -- the size first, then the wish, the copies only where there is room
        local tail = r.word or ""
        if mins then tail = (tail ~= "" and tail .. ", " or "") .. ("wish %d min"):format(mins) end
        if r.more and U.wide(r.nice .. "  ", "body") + U.wide(tail .. ", " .. r.more, "tiny") <= U.L.sinner - 194 then tail = tail .. ", " .. r.more end
        U.put(r.name, tail == "" and r.nice or (r.nice .. "  " .. U.part(tail, "tiny", (r.full and not mins) and C.good or C.t2)))
    end
    if not H then return end
    U.prop(H.note.Parent, "Visible", U.tm() ~= nil)
    local buy, wish = PX.buyMsg or "", PX.wishMsg or ""
    local n, max = d and #(d.pets or {}) or 0, d and tonumber(d.maxOwned) or 60
    local cr = tonumber(plr:GetAttribute("PetWishCredits")) or 0
    U.pInfo.Text = ("pets %d/%d | cash $%s%s\nadopt: %s\nwish: %s"):format(n, max, fmt(PX.money()), cr > 0 and (" | free wishes " .. cr) or "",
        buy ~= "" and buy or "-", wish ~= "" and wish or "-")
    U.sub(U.sw[U.pbT], (buy ~= "" and U.stop(U.say(buy)) or "Watching the pen.") .. (" %d of %d pets."):format(n, max))
    U.sub(U.sw[U.pwT], (wish ~= "" and U.stop(U.say(wish)) or "Looking for what to wish for.") .. (cr > 0 and (" %d free wishes."):format(cr) or ""))
    if not fresh then return end
    U.planInfo.Text = FU.planText(d)
    for _, v in pairs(H.team) do U.put(v, FU.dreamT and "None" or "Working it out.") end
    for _, t in ipairs(FU.dreamT and FU.dreamTeams or {}) do
        local v = H.team[t.team] or H.team[tostring(t.team):lower()]
        if v then U.put(v, (table.concat(t.names, ", "):gsub("(%d)x ", "%1 "))) end
    end
    if FU.dreamT then
        local hg, bg, cp = FU.toGo(d)
        local L = {}
        if hg > 0 then L[#L + 1] = hg .. " Huge" end
        if bg > 0 then L[#L + 1] = bg .. " Big" end
        if cp > 0 then L[#L + 1] = cp .. " copies" end
        U.put(H.togo, #L == 0 and "You have every pet they need" or (table.concat(L, ", ") .. " to go"))
    end
    U.put(H.fuse, ("%d copies fuse into a Big, %d Bigs into a Huge.%s"):format(FU.needFor(""), FU.needFor("Big"), FU.fuseMsg ~= "" and (" " .. U.tidy(FU.fuseMsg) .. ".") or ""))
end
function U.stop(s) return (s:gsub("[%.%s]+$", "")) .. "." end -- ends with one full stop
function PX.build()
    if not rawget(U, "petList") then PX.built = false return end
    local I, H, was = PX.info(), U.lit.pet or {}, U.scope
    U.fresh("petList")
    U.scope = "petList"
    for _, ch in ipairs(U.petList:GetChildren()) do if ch:IsA("GuiObject") then ch:Destroy() end end
    U.ord[U.petList] = nil
    PX.rows, PX.liveAt, PX.liveFull = {}, 0, 0
    if H.bar then for i = 1, 3 do U.lit2(H.bar[i], H.view == i) end end
    if not I then
        U.empty(U.petList, "The pets have not loaded yet. They appear here in a moment.")
        PX.built, U.scope = false, was
        return
    end
    local byR, all = {}, PX.order()
    for i = #all, 1, -1 do
        local n = all[i]
        local a, w, k = PX.state(n)
        local hit = (H.q or "") == "" or norm(PX.nice(n)):find(H.q, 1, true)
        if hit and (H.view ~= 2 or FU.goal(n)) and (H.view ~= 3 or a ~= "" or w or k) then
            local r = I.Pets[n].rarity or "?"
            byR[r] = byR[r] or {}
            table.insert(byR[r], n)
        end
    end
    local rars = {}
    for r in pairs(byR) do if not table.find(I.Rarities or {}, r) then rars[#rars + 1] = r end end
    for i = #(I.Rarities or {}), 1, -1 do if byR[I.Rarities[i]] then rars[#rars + 1] = I.Rarities[i] end end
    for _, r in ipairs(rars) do
        local h = U.plain(U.petList, 32)
        round(U.box(h, 0, 13, 10, 10, RC[r] or C.none), 3)
        U.tx(h, U.rarName(r), "bodyb", C.t1, UDim2.new(0, 19, 0, 8), UDim2.new(1, -19, 0, 20))
        local g = U.plain(U.petList, #byR[r] * 56, C.surf)
        for i, n in ipairs(byR[r]) do
            local f = U.box(g, U.L.spad, (i - 1) * 56, { 1, -2 * U.L.spad }, 56)
            U.hair(f, i)
            local ok, ds = pcall(function() return I.describe(n) end)
            local x, chips = 0, {}
            for _, c in ipairs({ { "f", "Keep", 52 }, { "w", "Wish", 52 }, { "b", "Adopt", 78 } }) do
                x = x - c[3]
                local b = mk("TextButton", { Text = c[2], Font = FT.m, TextSize = U.KIND.tinym[2], TextColor3 = C.t2, BackgroundColor3 = C.ctl2, BackgroundTransparency = 1,
                    BorderSizePixel = 0, AutoButtonColor = true, Position = UDim2.new(1, x, 0, 13), Size = UDim2.new(0, c[3], 0, 30) }, f)
                round(b, 8)
                U.on(b.MouseButton1Click, function() PX.flag(n, c[1]) end)
                chips[c[1]] = b
                x = x - 4
            end
            local bt = ok and tostring(ds) or ""
            PX.rows[n] = { b = chips.b, w = chips.w, f = chips.f, nice = PX.nice(n), boostText = bt, row = f, desc = { Text = bt },
                name = U.rich(U.tx(f, PX.nice(n), "body", C.t1, UDim2.new(0, 0, 0, 10), UDim2.new(1, x - 4, 0, 19))) }
            U.tx(f, U.tidy(bt), "tiny", C.t2, UDim2.new(0, 0, 0, 30), UDim2.new(1, x - 4, 0, 16))
        end
    end
    if #rars == 0 then U.empty(U.petList, H.view == 3 and "No pet has Adopt, Wish or Keep on." or (H.view == 2 and "No team is worked out yet." or "No pet by that name.")) end
    PX.built = true
    U.scope = was
    PX.paintAll()
end

-- ---- TEAMS: which saved team is worn when, and your waxes
function TM.names()
    local t = { "(none)" }
    for _, tm in ipairs((TM.teams())) do t[#t + 1] = tm.name end
    return t
end
function TM.cycle(k, dir)
    local opts = TM.names()
    local i = table.find(opts, CFG[k] ~= "" and CFG[k] or "(none)") or 1
    TM.choose(k, opts[((i - 1 + dir) % #opts) + 1])
end
function TM.choose(k, name)
    CFG[k] = name == "(none)" and "" or name
    TM.paint()
    U.saveSoon()
end
U.pages.team = function(P)
    U.teamList = P
    TM.build()
end
U.gone.team = function() TM.built, TM.pick, U.lit.team = false, {}, nil end
function TM.build()
    local P = rawget(U, "teamList")
    if not P then return end
    local f, H = U.surf(P), { wax = {} }
    U.lit.team = H
    TM.pick = {}
    U.tmT = U.switch(f, "AUTO TEAMS: OFF", "Switch teams by itself", "The right saved team for each moment.")
    U.tmBuild = U.switch(f, "AUTO BUILD TEAMS: OFF", "Rebuild teams", "Again after new pets or fuses.", { pre = function(s)
        local b, w, h = U.btn(s.b, "Rebuild now", { small = true })
        U.tmBuildNow = U.add(s, b, w, h)
    end })
    click(U.tmBuildNow, function()
        if TM.editing then U.toast("Already working on the teams", "warn") return end
        FU.buildMsg = "building..."
        TM.paint()
        task.spawn(function() local ok, e = pcall(FU.rebuild, "you asked") if not ok then note("BUILD ERR " .. tostring(e)) end end)
    end)
    U.sect(P, "Which team when")
    f = U.surf(P)
    local function picker(k, title, sub) -- a tap takes the next team, the arrow opens the list
        local s = U.srow(f, title, sub)
        local b = mk("TextButton", { Text = "", Font = FT.m, TextSize = U.KIND.body[2], TextColor3 = C.t1, BackgroundColor3 = C.well, BorderSizePixel = 0, AutoButtonColor = true,
            TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Size = UDim2.new(0, 148, 0, 36) }, s.b)
        round(b, 9)
        U.pad(b, 12, 0, 34, 0)
        local a = mk("TextButton", { Text = U.iconR and "" or "v", Font = FT.b, TextSize = 15, TextColor3 = C.t3, BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false,
            Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(0, 34, 1, 0) }, b)
        U.icon(a, "chevron-small-down", 16, C.t3, UDim2.new(0, 8, 0.5, -8))
        U.add(s, b, 148, 36)
        U.geo(s)
        click(b, function() TM.cycle(k, 1) end)
        click(a, function()
            local opts = TM.names()
            local seen = {}
            for i, n in ipairs(opts) do seen[i] = n == "(none)" and "None" or n end
            U.menu(b, seen, table.find(opts, CFG[k] ~= "" and CFG[k] or "(none)"), function(i) TM.choose(k, opts[i]) end)
        end)
        TM.pick[k] = b
    end
    picker("TeamNormal", "Everyday", "Money and luck, most of the time.")
    picker("TeamFull", "All stations busy", "Money and wax speed.")
    picker("TeamGlaze", "Glazing", ("Goes on %d s before a wax finishes."):format(TM.lead()))
    picker("TeamWax", "Placing wax", "Gives new waxes a head start.")
    H.count = U.sect(P, "Your waxes", " ")
    H.surf = U.surf(P, 0)
    H.none = U.kvRow(H.surf, "", 0)
    U.put(H.none, "Waxes appear here with the time they have left.")
    TM.built = true
    TM.paint()
end
function TM.paint()
    if not TM.built then return end
    for _, n in ipairs({ "tmT", "tmBuild" }) do U.sync(n) end
    local H, have = U.lit.team, {}
    for _, tm in ipairs((TM.teams())) do have[tm.name] = true end
    for k, b in pairs(TM.pick) do
        local v = CFG[k]
        U.put(b, v == "" and "None" or (have[v] and v or (v .. ", missing")))
        U.prop(b, "TextColor3", (v ~= "" and not have[v]) and C.bad or (v == "" and C.t2 or C.t1))
    end
    U.tmLead.Text = tostring(CFG.GlazeLead)
    U.tmInfo.Text = (TM.msg or "") .. ("\nswitches %d | finished %d | glazed %d | fused %d"):format(TM.switches, TM.finished, TM.glazed, FU.fused)
        .. (FU.buildMsg ~= "" and ("\n" .. FU.buildMsg) or "")
    local t, L, list = PX.srv(), {}, TM.list or {}
    for _, w in ipairs(list) do
        L[#L + 1] = ("st %-2s %-22s %9s  helps %d"):format(w.st.Name, prettyOf(key(w.name)):sub(1, 22), TM.clock(w.ends - t), w.helps)
    end
    U.tmList.Text = #L > 0 and table.concat(L, "\n") or "no waxes running"
    if not H then return end
    local on = tostring(TM.msg or ""):match("^on: (.-) | ") or tostring(TM.msg or ""):match("^on: ([^>|]+)")
    local nxt = list[1] and ("Next wax done in %s."):format(U.dur(list[1].ends - t)) or "No wax is running."
    U.sub(U.sw[U.tmT], (CFG.Teams and on) and ("Wearing %s. %s"):format((on:gsub(" %->.*", "")), nxt) or (CFG.Teams and U.stop(U.say(TM.msg)) or "Off: you keep the pets you wear."))
    U.sub(U.sw[U.tmBuild], FU.buildMsg ~= "" and U.stop(U.say(FU.buildMsg)) or "Again after new pets or fuses.")
    U.put(H.count, ("%d team switches, %d finished, %d glazed, %d fused"):format(TM.switches, TM.finished, TM.glazed, FU.fused))
    U.prop(H.none.Parent, "Visible", #list == 0)
    for i = 1, math.max(#list, #H.wax) do
        local w, r = list[i], H.wax[i]
        if w and not r then
            local row = mk("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = 10 + i }, H.surf)
            U.hair(row, i)
            r = { f = row, a = U.tx(row, "", "smallm", C.t1, UDim2.new(0, 0, 0, 0), UDim2.new(0, 90, 1, 0)), b = U.tx(row, "", "small", C.t1, UDim2.new(0, 96, 0, 0), UDim2.new(1, -96 - 184, 1, 0)),
                h = U.tx(row, "", "small", C.t2, UDim2.new(1, -180, 0, 0), UDim2.new(0, 80, 1, 0), true), t = U.tx(row, "", "small", C.t2, UDim2.new(1, -96, 0, 0), UDim2.new(0, 96, 1, 0), true) }
            H.wax[i] = r
        end
        if r then U.prop(r.f, "Visible", w ~= nil) end
        if w then
            U.put(r.a, "Station " .. w.st.Name)
            U.put(r.b, U.nice(key(w.name)))
            U.put(r.h, w.helps .. (w.helps == 1 and " help" or " helps"))
            U.put(r.t, U.dur(w.ends - t))
        end
    end
end

-- ---- SERVER: other players, the campfire, staying hidden
U.pages.srv = function(P)
    local f = U.surf(P)
    U.helpT = U.switch(f, "HELP WAXES: OFF", "Help with waxes", "Finishes other players' waxes: this earns Derby points.")
    U.helpGT = U.switch(f, "GUILD CALLS: OFF", "Answer guild calls", "When a guildmate asks for help.")
    U.gxpT = U.switch(f, "GUILD XP BUYS: OFF", "Buy Guild XP gifts", "Spends your Guild Points in the guild shop.")
    U.srvHelp = U.note(P, "")
    U.sect(P, "Campfire")
    U.campT = U.switch(U.surf(P), "CAMPFIRE: OFF", "Sit at the campfire", "50% more cash for each player sitting there.")
    U.srvCamp = U.note(P, "")
    U.sect(P, "Ghost")
    U.ghostT = U.segs(U.surf(P), "GHOST: OFF", "Hide your character", "Fully means under the ground all the time.",
        { { "Off", "OFF" }, { "While helping", "HELPS ONLY" }, { "Fully", "FULL" } }, function(i) PF.setGhost(i - 1) end, { wide = true })
    U.srvGhost = U.note(P, "")
end

-- ---- EVENTS: the admin show - when, what is boosted, the shower and the snap
U.pages.adm = function(P)
    local L = U.L
    local H = {}
    U.lit.adm = H
    local pn = U.plain(P, 94, C.surf)
    H.dot = U.dotAt(pn, L.spad, 17, 8, C.good)
    H.dot.Visible = false
    H.head = U.tx(pn, "Next admin show", "small", C.t2, UDim2.new(0, L.spad, 0, 12), UDim2.new(1, -2 * L.spad, 0, 18))
    U.admBig = U.tx(pn, "-", "num", C.t1, UDim2.new(0, L.spad, 0, 32), UDim2.new(1, -2 * L.spad, 0, 28))
    U.admSub = U.tx(pn, "", "small", C.t2, UDim2.new(0, L.spad, 0, 63), UDim2.new(1, -2 * L.spad, 0, 18))
    U.sect(P, "During a show")
    local f = U.surf(P)
    U.shT = U.switch(f, "GRAB SHOWER: ON", "Catch the butter shower", "Wanted butters first, then the rarest.")
    U.snapT = U.switch(f, "SNAP GLAZE: ON", "Glaze team for the snap", "For the moment every wax finishes at once.")
    U.admStat = U.note(P, "")
    U.sect(P, "Boosts right now")
    H.boost = U.surf(P, 0)
    H.none = U.kvRow(H.boost, "", 0)
    U.put(H.none, "No admin boost is running.")
    H.rows = {}
    U.sect(P, "Show feed")
    H.feed = U.logRows(P, 8)
end
function IX.admPaint()
    local H, t = U.lit.adm, PX.srv()
    if not (H and U.built.adm) then return end
    local st
    pcall(function()
        IX.aac = IX.aac or require(RS:FindFirstChild("AdminAbuseClient"))
        st = IX.aac:GetState()
    end)
    local big, sub, live = "Nothing planned", "The game has not announced one.", false
    if type(st) == "table" then
        local ph, sa, ea = tostring(st.Phase or ""), tonumber(st.StartsAt), tonumber(st.EndsAt)
        if sa and sa < 1e9 then sa = nil end -- (0 = the game has nothing set)
        if ea and ea < 1e9 then ea = nil end
        if ph == "Countdown" and sa then
            big, sub = "Starts in " .. TM.clock(sa - t), os.date("%A %H:%M", math.floor(sa)) .. ", your time"
        elseif ph == "Live" and ea then
            big, sub, live = TM.clock(ea - t) .. " left", "The farm is grabbing, waxing and glazing through it", true
        elseif ph ~= "" and ph ~= "Idle" and ea and ea > t then
            big, sub = U.tidy(ph) .. ", " .. TM.clock(ea - t) .. " left", "After the show"
        elseif sa and sa > t then
            big, sub = os.date("%A %H:%M", math.floor(sa)), "In " .. U.dur(sa - t) .. ", your time"
        elseif sa then
            sub = "The last one was " .. os.date("%a %d %b, %H:%M", math.floor(sa)) .. ", your time"
        end
        local na = tonumber(st.NextStartsAt)
        if na and na > t and big == "Nothing planned" then big, sub = os.date("%A %H:%M", math.floor(na)), "In " .. U.dur(na - t) .. ", your time." end
        if type(st.Kind) == "string" and st.Kind ~= "" then sub = U.stop(sub) .. " " .. U.tidy(st.Kind) end
    end
    U.put(U.admBig, big)
    U.put(U.admSub, sub)
    U.put(H.head, live and "The show is on" or "Next admin show")
    U.prop(H.dot, "Visible", live)
    U.prop(H.head, "Position", UDim2.new(0, U.L.spad + (live and 17 or 0), 0, 12), live)
    local L, f = {}, RS:FindFirstChild("AdminShow")
    if f then
        local ok, at = pcall(function() return f:GetAttributes() end)
        for k, v in pairs(ok and at or {}) do
            local nm = type(k) == "string" and k:match("^(.-)Mult$")
            local untilT = nm and tonumber(f:GetAttribute(nm .. "Until"))
            if nm and type(v) == "number" and v ~= 1 and v ~= 0 and untilT and untilT > t then
                L[#L + 1] = { (nm:gsub("(%l)(%u)", "%1 %2")), ("%s times, %s left"):format((v % 1 == 0) and tostring(v) or ("%.2f"):format(v), TM.clock(untilT - t)) }
            end
        end
    end
    table.sort(L, function(a, b) return a[1] < b[1] end)
    local raw = {}
    for _, e in ipairs(L) do raw[#raw + 1] = e[1] .. "  " .. e[2] end
    U.admBoost.Text = #raw > 0 and table.concat(raw, "\n") or "no admin boost running right now"
    U.prop(H.none.Parent, "Visible", #L == 0)
    for i = 1, math.max(#L, #H.rows) do
        if L[i] and not H.rows[i] then
            local was = U.scope
            U.scope = "adm"
            H.rows[i] = { U.kvRow(H.boost, "", 160) }
            U.scope = was
        end
        local r = H.rows[i]
        U.prop(r[1].Parent, "Visible", L[i] ~= nil)
        if L[i] then U.put(r[2], L[i][1]) U.put(r[1], L[i][2]) end
    end
    local pieces = 0
    for _ in pairs(SH.drops) do pieces = pieces + 1 end
    local snap = IX.snapAt and (IX.snapAt - t)
    U.put(U.admStat, ("%d caught, %d missed%s. %s"):format(SH.got, SH.miss, pieces > 0 and (", " .. pieces .. " falling") or "",
        snap and snap > 0 and ("The snap comes in " .. U.dur(snap) .. ".") or "No snap coming."))
    U.admFeed.Text = #IX.feed > 0 and table.concat(IX.feed, "\n", math.max(1, #IX.feed - 6)) or "nothing yet"
    if U.lit.feedN ~= #IX.feed or not H.fed then
        H.fed, U.lit.feedN = true, #IX.feed
        local out = {}
        for i = #IX.feed, math.max(1, #IX.feed - 7), -1 do
            local at, s = tostring(IX.feed[i]):match("^(%d%d:%d%d) (.*)$")
            out[#out + 1] = { at or "", (tostring(s or IX.feed[i]):gsub("(%l)(%u)", "%1 %2")) }
        end
        H.feed(out, "What the show does appears here as it happens.")
    end
end

-- ---- SETTINGS: the window, starting, performance, setups, passes, shutting down
U.pages.set = function(P)
    local L, H = U.L, {}
    U.lit.set = H
    local f = U.surf(P)
    if not L.phone then
        H.size = U.segs(f, "WINDOW: " .. (S.winSize or "Normal"), "Window size", nil, { { "Compact", "Compact" }, { "Normal", "Normal" }, { "Large", "Large" } }, function(_, v)
            if v == S.winSize then return end
            S.winSize = v
            task.defer(function()
                U.restyle()
                clampIn(U.root, true)
                S.winPos = remember(U.root)
            end)
        end)
    end
    U.startT = U.switch(f, "START FARMING ON LOAD: ON", "Start farming when it loads", "Start and Stop change this too.")
    U.rejT = U.switch(f, "AUTO REJOIN: ON", "Rejoin after a disconnect", "Comes back by itself, also after a server restart.", { pre = function(s)
        local b, w, h = U.btn(s.b, "Rejoin now", { small = true })
        U.rejB = U.add(s, b, w, h)
    end })
    click(U.rejB, function()
        if S.rejoining then
            U.toast(U.tm() and "Rejoin from Roblox yourself: from here it would be a public server" or "Already rejoining", "warn")
            return
        end
        U.toast("Rejoining")
        rejoin("you asked")
    end)
    local s = U.srow(f, "Load by itself", "Runs Churn every time you join the game.", { grow = false })
    local b, w, h = U.btn(s.b, "Install", { small = true, w = U.wide("Installed", "smallb") + 24 })
    U.autoB = U.add(s, b, w, h)
    U.geo(s)
    H.auto = s
    click(U.autoB, function()
        if U.booted() then U.toast("Already installed: your accounts start by themselves") return end
        local ok, msg = installAutoexec()
        U.autoMsg.Text = ok and ("installed. " .. msg) or ("failed: " .. msg)
        note(U.autoMsg.Text)
        U.toast(ok and "Installed: it starts every time you join" or U.tidy(msg), ok and "good" or "warn")
        U.paint.set()
    end)
    U.pfInfo = U.sect(P, "Performance", " ")
    f = U.surf(P)
    U.pfCalm = U.switch(f, "NO ANIMATIONS: OFF", "No animations", "Stack wobble, rainbows and walking pets.")
    U.pfLite = U.switch(f, "LITE MODE: OFF", "Lite mode", "Skips the roll show, fireworks, toppings and labels.")
    U.pfBases = U.segs(f, "BASES: ALL DRAWN", "Hide bases", "Hidden bases also leave memory.", { { "Off", "ALL DRAWN" }, { "Others'", "OTHERS HIDDEN" }, { "All", "ALL HIDDEN" } },
        function(i) PF.setBases(i - 1) end)
    U.pfHud = U.switch(f, "HIDE GAME HUD: OFF", "Hide the game's menus")
    U.pfRender = U.switch(f, "STOP 3D: OFF", "Turn off 3D", "Blanks the world behind this window: saves the most.")
    U.pfFps = U.segs(f, "FPS CAP: GAME", "Frame rate limit", "Lower keeps the computer cooler.", { { "Off", "GAME" }, { "30", "30" }, { "15", "15" }, { "10", "10" } }, function(i) U.setFps(PF.CAPS[i]) end)
    s = U.srow(f, "Rejoin when memory passes", "Helping pauses before that. 0 means never.")
    H.mem = s
    U.pfMem = U.add(s, U.field(s.b, tostring(CFG.MemLimit), "1250", 104, "MB"), 104, 36)
    s.box = U.pfMem
    U.sw[U.pfMem] = s
    U.geo(s)
    U.commit(U.pfMem, function(t)
        local n = tonumber(t)
        if not (n and n >= 0) then return false, "Use a number of MB, or 0 for never" end
        CFG.MemLimit = math.floor(n)
        return true
    end, function() return tostring(CFG.MemLimit) end)
    -- setups (the config files)
    U.sect(P, "Saved setups")
    f = U.surf(P)
    s = U.srow(f, "Setup", "All settings of this window.", { wide = true, grow = false })
    H.setup = s
    U.cfgName = U.add(s, U.field(s.b, S.config or "default", "Name", 190), 190, 36)
    U.cfgName:FindFirstChildOfClass("UIPadding").PaddingRight = UDim.new(0, 34)
    U.cfgPick = mk("TextButton", { Text = U.iconR and "" or "v", Font = FT.b, TextSize = 15, TextColor3 = C.t3, BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false,
        Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(0, 34, 1, 0) }, U.cfgName)
    U.icon(U.cfgPick, "chevron-small-down", 16, C.t3, UDim2.new(0, 8, 0.5, -8))
    b, w, h = U.btn(s.b, "Load", { small = true })
    U.cfgLoad = U.add(s, b, w, h)
    b, w, h = U.btn(s.b, "Save", { small = true })
    U.cfgSave = U.add(s, b, w, h)
    U.geo(s)
    U.cfgAuto = U.switch(f, "LOAD IT ON LAUNCH: OFF", "Load this setup at launch", "Off", { grow = false })
    U.cfgWire()
    -- passes
    U.sect(P, "Your game passes")
    f = U.surf(P, 0)
    H.pass = {}
    for i, n in ipairs({ "VIP", "Auto Roll", "Fast Wax", "Fuse Pass", "Pet bag", "Pet slots", "Free wishes" }) do
        local v = U.kvRow(f, n)
        v.Size = UDim2.new(1, -(116 + 112), 0, 34)
        H.pass[i] = { v, U.tx(v.Parent, "", "small", C.t2, UDim2.new(1, -108, 0, 0), UDim2.new(0, 108, 0, 34), true) }
    end
    -- shutting down: the first tap asks, the second is U.killB itself
    U.sect(P, "Shut down")
    s = U.srow(U.surf(P), "Shut down Churn", "Stops the farm and removes this window.")
    local w2 = U.wide("Tap again to shut down", "smallb") + 24
    U.killB = U.btn(s.b, "Tap again to shut down", { small = true, kind = "danger", w = w2 })
    U.killB.Position, U.killB.Visible = UDim2.new(1, -w2, 0.5, -16), false
    b, w, h = U.btn(s.b, "Shut down", { small = true, kind = "danger" })
    U.killAsk = U.add(s, b, w, h)
    U.geo(s)
    click(U.killAsk, function()
        U.killAsk.Visible, U.killB.Visible = false, true
        local a, k = U.killAsk, U.killB
        task.delay(4, function() if S.alive and a.Parent then a.Visible, k.Visible = true, false end end)
    end)
    click(U.killB, function() U.kill() end)
    U.tx(U.plain(P, 18), ("Churn %s for Stack A Butter Squishy. Drag the window by its top edge."):format(VERSION), "tiny", C.t2, UDim2.new(0, L.spad, 0, 0), UDim2.new(1, -L.spad, 1, 0))
end
function U.booted() return genv.SAB_ALT_BOOT ~= nil or genv.SAB_BOOTING ~= nil or U.tm() ~= nil end -- (altboot started this: its own line is the loader)
U.def.cfgAuto = { get = function() return "LOAD IT ON LAUNCH: " .. ((S.autoload and S.autoload ~= "") and S.autoload or "OFF") end }
function U.passes() -- { { what it does, "Yes" / "No" ... }, ... } in the page's order
    local A = function(k) return plr:GetAttribute(k) end
    local yes = function(on) return on and "Yes" or "No" end
    local d = PX.data()
    local tier = (A("FusePass") == true and "Yes") or (A("FusePass4") == true and "Fuse Pass 4") or (A("FusePass5") == true and "Fuse Pass 5") or "No"
    local eqb, cr = tonumber(A("PetEquipBought")) or 0, tonumber(A("PetWishCredits")) or 0
    return { { "1.5 times the money, 50% more while away", yes(A("VIP") == true) },
        { A("AutoRoll") == true and "The farm sets what it stops on" or "Not needed: the lever is pulled for it", yes(A("AutoRoll") == true) },
        { A("SuperFastWax") == true and "Waxes take half the time" or (A("FastWax") == true and "Waxes take two thirds of the time" or "Shorter waxes"),
            A("SuperFastWax") == true and "Super Fast" or yes(A("FastWax") == true) },
        { ("%d copies per fuse"):format(FU.needFor("")), tier },
        { ("%d of %d pets"):format(d and #(d.pets or {}) or 0, tonumber(d and d.maxOwned) or 60),
            (A("PetInventory50") == true and A("PetInventory100") == true) and "Both passes" or ((A("PetInventory50") == true or A("PetInventory100") == true) and "Bigger" or "Standard") },
        { ("%d worn"):format(FU.slots()), ("%d of 3 extra"):format(eqb) },
        cr > 0 and { "Used before cash", tostring(cr) } or false }
end

-- ---- ACCOUNTS: drawn from what the team module hands over (U.altPaint); a note without it
U.pages.alt = function(P)
    local cd = U.surf(P, 0)
    local r = U.plain(cd, 62)
    U.altNote = U.tx(r, "The team module is not running on this account. Load the farm with altboot.lua to see all accounts here.", "small", C.t2, UDim2.new(0, 0, 0, 13), UDim2.new(1, 0, 0, 36))
    U.altNote.TextWrapped, U.altNote.TextTruncate = true, Enum.TextTruncate.None
end
U.gone.alt = function() U.lit.alt = nil end
function U.altBuild(v)
    local P, L, H = U.alt, U.L, { rows = {} }
    U.build("alt")
    U.altNote.Parent.Parent.Visible = false
    local was = U.scope
    U.scope = "alt"
    U.lit.alt = H
    H.stats = U.stats(P, { "Connected", "Together", "Derby this week" })
    H.table = U.surf(P, 0)
    local cols = L.phone and { { "Best of 150", 104, 248 }, { "Income /s", 62, 134 }, { "", 0, 0 }, { "Derby /h", 62, 62 } }
        or { { "Best butters of 150", 122, 346 }, { "Income /s", 66, 212 }, { "Stations", 60, 134 }, { "Derby /h", 64, 64 } }
    H.cols = cols
    local h = U.plain(H.table, 32)
    U.tx(h, "Account", "tiny", C.t3, UDim2.new(0, 19, 0, 0), UDim2.new(0.4, 0, 1, 0))
    H.heads = {}
    for i, c in ipairs(cols) do H.heads[i] = U.tx(h, c[1], "tiny", C.t3, UDim2.new(1, -c[3], 0, 0), UDim2.new(0, c[2], 1, 0), i > 1) end
    H.off = U.srow(U.surf(P), "Closing the laptop?", "Every account finishes what it is doing and saves first.", { grow = false })
    local b, ww, hh = U.btn(H.off.b, "Get ready", { icon = "moon" })
    H.offB = U.add(H.off, b, ww, hh)
    U.geo(H.off)
    H.sNext = U.sect(P, "Coming up", " ")
    H.next = U.surf(P, 0)
    H.nextRows = {}
    H.sMe = U.sect(P, "This account", " ")
    H.me = U.surf(P, 0)
    H.meRows = {}
    if v.feed then
        U.sect(P, "Main account only")
        H.feedB = U.switch(U.surf(P), "SHARE: ON", "Share best butters", v.feed.sub)
        click(H.feedB, function() if H.v.feed.act then U.anim = 2 pcall(H.v.feed.act) U.anim = nil end end)
    end
    U.sect(P, "Team activity")
    H.log = U.logRows(P, 8)
    click(H.offB, function() if H.v.off.act then pcall(H.v.off.act) end end)
    U.scope = was
    return H
end
function U.altRow(H, i) -- a line of the table; a tap says the whole problem
    local L, c = U.L, H.cols
    local b = mk("TextButton", { Text = "", BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, Size = UDim2.new(1, 0, 0, 50), LayoutOrder = 10 + i }, H.table)
    U.box(b, 0, 0, { 1, 0 }, 1, C.hair)
    local r = { b = b, dot = U.dotAt(b, 0, 21, 8) }
    r.name = U.tx(b, "", "body", C.t1, UDim2.new(0, 19, 0, 7), UDim2.new(1, -(c[1][3] + 19), 0, 19))
    r.sub = U.tx(b, "", "tiny", C.t2, UDim2.new(0, 19, 0, 27), UDim2.new(1, -(c[1][3] + 19), 0, 16))
    r.track = round(U.box(b, 0, 0, c[1][2] - 38, 6, C.well), 3)
    r.track.Position = UDim2.new(1, -c[1][3], 0, 22)
    r.bar = round(U.box(r.track, 0, 0, 10, { 1, 0 }, C.butter), 3)
    for k, n in ipairs({ "best", "inc", "st", "dph" }) do
        r[n] = U.tx(b, "", "body", C.t1, UDim2.new(1, -c[k][3], 0, 0), UDim2.new(0, c[k][2], 1, 0), true)
        if c[k][2] == 0 then r[n].Visible = false end
    end
    U.on(b.MouseButton1Click, function() if r.why then U.toast(r.why, "warn") end end)
    H.rows[i] = r
    return r
end
function U.kvRows(surf, rows, list) -- info rows for { { label, value }, ... }, made as they are needed
    for i = 1, math.max(#list, #rows) do
        local e, r = list[i], rows[i]
        if e and not r then r = { U.kvRow(surf, e[1]) } rows[i] = r end
        U.prop(r[1].Parent, "Visible", e ~= nil)
        if e then U.put(r[2], e[1]) U.put(r[1], e[2]) end
    end
end
-- v = { connected, together, derby, rows = { { name, sub, state, why, best, cap, inc, stations, dph } }, off = { title, sub, ready, act },
--       next = { { label, text } }, who, me = { { label, text } }, feed = { on, sub, act } or nil, log = { { time, text } } }
function U.altPaint(v)
    if S.hidden or U.isMini or U.tab ~= "alt" then return end
    local H = U.lit.alt
    if not H or not H.table.Parent or (v.feed ~= nil) ~= (H.feedB ~= nil) then U.evict("alt") H = U.altBuild(v) end
    H.v = v
    local was = U.scope
    U.scope = "alt"
    U.put(H.stats[1].v, v.connected)
    U.put(H.stats[2].v, "$" .. v.together .. " " .. U.part("a second", "small", C.t2))
    U.put(H.stats[3].v, v.derby .. " " .. U.part("points", "small", C.t2))
    local cap = nil
    for _, r in ipairs(v.rows) do cap = cap or r.cap end
    U.put(H.heads[1], (U.L.phone and "Best of " or "Best butters of ") .. tostring(cap or 150))
    for i = 1, math.max(#H.rows, #v.rows) do
        local e, r = v.rows[i], H.rows[i]
        if e and not r then r = U.altRow(H, i) end
        U.prop(r.b, "Visible", e ~= nil)
        if e then
            local col = (e.state == "gone" and C.bad) or (e.state ~= "ok" and C.warn) or C.good
            U.prop(r.dot, "BackgroundColor3", col)
            U.put(r.name, e.name)
            U.prop(r.name, "Font", e.me and FT.b or FT.m) -- (this window's own account)
            U.put(r.sub, e.sub)
            U.prop(r.sub, "TextColor3", e.state ~= "ok" and (e.state == "gone" and C.bad or C.warn) or C.t2)
            r.why = e.why
            local n = tonumber(e.best)
            U.put(r.best, n and tostring(n) or "-")
            local p = n and math.clamp(n / (e.cap or 150), 0, 1) or 0
            U.prop(r.bar, "Visible", p > 0)
            U.prop(r.bar, "Size", UDim2.new(p, 0, 1, 0), p)
            U.put(r.inc, e.inc) U.put(r.st, e.stations) U.put(r.dph, e.dph)
        end
    end
    U.sub(H.off, v.off.sub)
    if H.offB.Text ~= v.off.title then
        H.offB.Text = v.off.title
        local w = U.wide(v.off.title, "bodyb") + 28 + 26
        H.off.ctl[1][2] = w
        H.offB.Size = UDim2.new(0, w, 0, 36)
        U.geo(H.off)
    end
    U.prop(H.offB, "TextColor3", v.off.ready and C.good or C.t1)
    U.kvRows(H.next, H.nextRows, v.next)
    U.put(H.sMe, v.who)
    U.kvRows(H.me, H.meRows, v.me)
    if H.feedB then U.put(H.feedB, v.feed.on and "SHARE: ON" or "SHARE: OFF") U.sub(U.sw[H.feedB], v.feed.sub) end
    H.log(v.log)
    U.scope = was
end
-- ---- painting: once per tick, only the open page
U.paint.farm = function(txt, lvl)
    local H, t = U.lit.home, U.tm()
    if not H then return end
    local L = U.L
    local on, tn = U.isOn(), targetNames()
    -- what it is doing
    U.put(H.now, S.capHit and U.say(txt) or (on and U.say(txt) or "Stopped"))
    U.prop(H.dot, "BackgroundColor3", (S.capHit and C.bad) or (not on and C.t3) or (lvl == "bad" and C.warn) or C.good)
    U.tgt.Text = (#tn == 0) and "nothing ticked - pick butters in the Butters tab"
        or ("buying: " .. ((#tn <= 3) and table.concat(tn, ", ") or (#tn .. " butters ticked")))
    local nxt = (on and CFG.Collect) and math.max(0, math.ceil((CFG.Every - (now() - S.lastCollect)) / 5) * 5) or nil -- (in steps of 5 s)
    local sub
    if #tn == 0 and not IX.any() then sub = "Nothing is ticked. Pick butters on the Butters page."
    elseif S.capHit then sub = "It tries again by itself, or tap Start."
    elseif not on then sub = "Nothing is bought, waxed or collected until you start."
    else
        for i, n in ipairs(tn) do if i <= 2 then tn[i] = U.bare(n) end end
        sub = (#tn == 0 and "Buying what the Index needs." or (#tn <= 2 and "Buying " .. table.concat(tn, " and ") .. "." or "Buying " .. #tn .. " kinds of butter."))
            .. (nxt and ((L.phone and " Next cash in " or " Next cash pickup in ") .. (nxt < 120 and nxt .. " s" or U.dur(nxt)) .. ".") or " Cash pickup is off.")
    end
    if U.wide(sub, "small") > L.inner - 2 * L.spad - 135 then sub = sub:gsub("^Buying .- and .-%.", "Buying 2 kinds of butter.") end
    U.put(H.sub, sub)
    U.prop(H.sub, "TextColor3", (#tn == 0 and not IX.any()) and C.warn or C.t2)
    U.put(U.startB, on and "Stop" or "Start")
    U.put(U.ic[U.startB], on and "stop-small" or "play-small")
    U.prop(U.startB, "BackgroundColor3", on and C.ctl or C.butter)
    U.prop(U.startB, "TextColor3", on and C.t1 or C.ink)
    U.prop(U.ic[U.startB], "TextColor3", on and C.t1 or C.ink)
    -- the stick (known only with the team module, once it has read the stack)
    local fill = t and type(t.fill) == "table" and tonumber(t.fill.at) and t.fill.at > -1e8 and t.fill or nil
    U.prop(H.stick, "Visible", fill ~= nil)
    U.prop(H.panel, "Size", UDim2.new(1, 0, 0, fill and 170 or 72), fill ~= nil)
    if fill then
        local n, cap = tonumber(fill.best) or 0, tonumber(fill.cap) or 150
        U.stickSet(H, n, cap)
        U.put(H.stickL, (t.BESTNAME and U.nice(key(t.BESTNAME)) or "Best butters") .. " in the stack")
        U.put(H.stickN, U.part(tostring(n), "smallb", C.t1) .. " of " .. cap)
    end
    -- counters
    U.put(U.sBought, tostring(S.bought)) U.put(U.sPlaced, tostring(S.placed)) U.put(U.sSold, tostring(S.sold)) U.put(U.sColl, tostring(S.collected))
    U.put(H.rolls, tostring(S.rolls)) U.put(H.gifts, tostring(S.gifts)) U.put(H.crates, tostring(S.crates))
    local held = carriedName()
    U.put(H.hands, held and U.nice(key(held)) or "Nothing")
    U.info.Text = ("cash $%s | rolls %d | gifts %d | crates %d\nin hands: %s%s\nnext collect: %s"):format(fmt(cash()), S.rolls, S.gifts, S.crates,
        held and prettyOf(key(held)) or "nothing", CRATE.on and ("   [" .. CRATE.title .. " window open]") or "", nxt and ("in " .. nxt .. "s") or "off")
    -- what each part is doing: the raw line (for tests and probes) and the plain one
    local help = (CFG.Help or CFG.HelpGuild) and HX.msg or "off"
    local camp = CFG.Campfire and CF.msg or (U.campOff(t) and "the Derby comes first" or "off")
    local quest = CFG.Quests and (QX.msg ~= "" and QX.msg or "checking...") or "off"
    local learned = (AR.rec.on and "on" or "") .. (AR.rec.off and ((AR.rec.on and "/" or "") .. "off") or "")
    U.helpL.Text = "help  " .. help
    U.campL.Text = "camp  " .. camp .. (PF.ghostMode() > 0 and (PF.hold and " | ghost: hidden" or " | ghost: up") or "")
    U.questL.Text = "quests  " .. quest
    U.ixL.Text = IX.msg or ""
    U.arL.Text = AR.msg ~= "" and AR.msg or ("auto roll  %s | knows %s%s"):format(AR.isOn() and "running" or "stopped",
        learned ~= "" and learned or "nothing yet", #AR.rec.rules > 0 and " + choices" or "")
    for i, v in ipairs({ U.say(help), U.say(camp), U.say(quest), U.say(U.arL.Text), U.sayIndex(U.ixL.Text) }) do U.put(H.parts[i], U.stop(v)) end
    U.prop(H.parts[4], "TextColor3", AR.msg ~= "" and C.warn or C.t2)
    if H.logN ~= S.logN then
        H.logN = S.logN
        local out = {}
        for i, l in ipairs(logs) do out[i] = { U.sayLog(l) } end
        H.log(out)
    end
    U.homeStats(H, t)
    U.homeStations(H, t)
    U.homeDay(H, t)
end
function U.campOff(t) -- the team module keeps everyone off the campfire while the Derby share runs
    if t == nil or now() - (U.campAt or 0) < 3 then return t ~= nil and U.campNo == true end
    U.campAt = now()
    local ok, r = pcall(function() return (type(t.dm) == "table" and t.dm.on == true) or (type(t.campSkip) == "function" and t.campSkip()) end)
    U.campNo = ok and r and true or false
    return U.campNo
end
function U.homeStats(H, t)
    local inc = tonumber(plr:GetAttribute("IncomePerSecond"))
    U.put(H.stats[1].v, inc and ("$" .. U.money(inc, true) .. " " .. U.part("a second", "small", C.t2)) or "-")
    local rt = t and type(t.rates) == "table" and t.rates or {}
    local hrs, x = tostring(rt.text or ""):match("^(%d+)h: income x([%d%.]+)")
    U.put(H.stats[1].f, x and ("%sx in the last %s h"):format((x:gsub("(%.%d)%d+$", "%1")), hrs) or "")
    local Cn = t and type(t.clan) == "table" and t.clan or nil
    if Cn then
        local dph, mine = tonumber(rt.dph), tonumber(Cn.derbyMine)
        U.put(H.stats[2].k, "Guild Derby")
        U.put(H.stats[2].v, dph and (("%d "):format(math.floor(dph / 60 + 0.5)) .. U.part("points a minute", "small", C.t2)) or "-")
        local place, rows = 1, type(Cn.derby) == "table" and type(Cn.derby.standings) == "table" and Cn.derby.standings or {}
        local own
        for _, r in ipairs(rows) do if type(r) == "table" and r.me then own = tonumber(r.s) end end
        for _, r in ipairs(rows) do if own and type(r) == "table" and not r.me and (tonumber(r.s) or 0) > own then place = place + 1 end end
        U.put(H.stats[2].f, (mine and (U.money(mine, true) .. " this week") or "") .. (own and ((mine and ", " or "") .. "guild " .. place .. ((place == 1 and "st") or (place == 2 and "nd") or (place == 3 and "rd") or "th")) or ""))
    else -- (without the team module the Derby is not read: rolls instead of a number nobody measured)
        U.put(H.stats[2].k, "Rolls")
        U.put(H.stats[2].v, tostring(S.rolls))
        U.put(H.stats[2].f, "since it started")
    end
    local d = PX.data()
    U.put(H.stats[3].v, "$" .. U.money(cash()))
    U.put(H.stats[3].f, d and ("%d of %d pets"):format(#(d.pets or {}), tonumber(d.maxOwned) or 60) or "")
end
function U.homeStations(H, t)
    local free, total = freeCount()
    U.sFree.Text = free .. "/" .. total
    local list = TM.list
    if not list then
        if now() - (H.waxAt or 0) > 3 then H.waxAt, H.waxes = now(), TM.waxes() end
        list = H.waxes or {}
    end
    local busy, best, derby = math.max(0, total - free), 0, 0
    for _, w in ipairs(list) do
        if t and t.BEST and key(w.name) == t.BEST then best = best + 1
        elseif t and type(t.isDerbyWax) == "function" then
            local ok, r = pcall(t.isDerbyWax, w.name)
            if ok and r then derby = derby + 1 end
        end
    end
    -- (the list above only holds the waxes the glaze team waits for: the short Derby ones are counted by the team module)
    if t and type(t.dw) == "table" then derby = math.max(derby, tonumber(t.dw.live) or 0) end
    best = math.min(best, busy)
    derby = math.min(derby, busy - best)
    if t then U.meter(H, U.L, best, derby, busy - best - derby, free)
    else U.meter(H, U.L, 0, busy, 0, free, true) end -- (what they wax is not sorted without the team module: all busy ones alike)
    U.put(H.busy, ("%d of %d busy"):format(busy, total))
    local z = list[1]
    U.put(H.next, z and ("Next one done in " .. U.dur(z.ends - PX.srv())) or (busy > 0 and "Reading the times" or "Nothing is waxing"))
end
function U.homeDay(H, t)
    local s, out = PX.srv(), {}
    U.put(H.reset, "resets in " .. U.dur((math.floor(s / 86400) + 1) * 86400 - s))
    local Cn = t and type(t.clan) == "table" and t.clan or nil
    if Cn and Cn.inClan and (tonumber(Cn.n) or 0) > 0 then out[#out + 1] = { "Guild quests", ("%d of %d"):format(Cn.done, Cn.n), Cn.done >= Cn.n and "circle-check" or "circle" } end
    local n, done = 0, 0
    for _, e in ipairs(QX.events or {}) do
        for _, q in ipairs(type(e.st) == "table" and e.st.quests or {}) do n, done = n + 1, done + (q.done and 1 or 0) end
    end
    if not CFG.Quests then out[#out + 1] = { "Event quests", "off", "circle" }
    elseif n > 0 then out[#out + 1] = { "Event quests", done >= n and "done" or ("%d of %d"):format(done, n), done >= n and "circle-check" or "circle" } end
    local p = t and type(t.pass) == "table" and t.pass or nil
    if p and p.live and p.rank then out[#out + 1] = { "Event pass", "rank " .. tostring(p.rank), (tonumber(p.rank) or 0) >= 20 and "circle-check" or "circle" } end
    if WS:FindFirstChild("NightSeats") then out[#out + 1] = { "Campfire", U.campOff(t) and "on, skipped" or "on now", "clock" }
    elseif t then out[#out + 1] = { "Campfire", "in " .. U.dur((math.floor(s / 3600) + 1) * 3600 - s), "clock" } end
    if #out == 0 then out[1] = { "No quests found yet", "", "circle" } end
    for i, r in ipairs(H.day) do
        local e = out[i]
        U.prop(r.l, "Visible", e ~= nil) U.prop(r.v, "Visible", e ~= nil) U.prop(r.i, "Visible", e ~= nil and U.iconR ~= nil)
        if e then
            U.put(r.i, e[3]) U.put(r.l, e[1]) U.put(r.v, e[2])
            U.prop(r.i, "TextColor3", e[3] == "circle-check" and C.t2 or C.t3)
        end
    end
end
U.paint.run = function()
    local H = U.lit.run
    U.put2(U.secB, tostring(CFG.Every))
    local bp, pi, held = buyPrompt(), padInfo(), carriedName()
    U.sub(U.sw[H.pad.b], (pi and pi.name) and (U.nice(key(pi.name)) .. ((bp and bp.Enabled) and "" or ", sold out")) or "Nothing right now")
    U.sub(U.sw[H.held.b], held and U.nice(key(held)) or "Nothing right now")
    U.sub(U.sw[H.crate.b], (CRATE.on or CRATE.waiting) and tostring(CRATE.title) or "None right now")
    U.padL.Text = S.manualPad and "pad: saved" or (S.padPart and ("auto: " .. S.padPart.Name) or "pad: not found")
    U.sub(U.sw[H.spot.b], S.manualPad and "Saved by you. To change it, stand on the pad first."
        or (S.padPart and "Found by itself. To change it, stand on the pad first." or "Not found yet: stand on the pad and save the spot."))
end
U.paint.but = function()
    if not LST.bar then return end
    local n = 0
    for _, on in pairs(CFG.Targets) do if on then n = n + 1 end end
    local sig = CAT.n .. ":" .. #CAT.rarOrder
    if (LST.at == 0 and CAT.n > 0) or (LST.at ~= 0 and LST.sig ~= sig) or (LST.view == "ticked" and LST.ticked ~= n) then
        LST.sig, LST.ticked = sig, n
        U.butRender()
        return
    end
    LST.sig, LST.ticked = sig, n
    U.prop(LST.bar.box, "PlaceholderText", CAT.n > 0 and ("Search %d butters"):format(CAT.n) or "Search butters")
    U.butInfo.Text = ("%d butters, %d rarities\n%d ticked"):format(CAT.n, #CAT.rarOrder, n)
    U.put(LST.bar[2], "Ticked " .. n)
    U.put(LST.bar[3], LST.rar and U.rarName(LST.rar) or "Any rarity")
    U.lit2(LST.bar[1], LST.view == "all" and not LST.rar)
    U.lit2(LST.bar[2], LST.view == "ticked")
    U.lit2(LST.bar[3], LST.rar ~= nil)
    for k, r in pairs(LST.rows) do U.tickShow(r, CFG.Targets[k] == true) end
    for r, e in pairs(LST.heads) do
        local all, c = CAT.members[r] or {}, 0
        for _, k in ipairs(all) do if CFG.Targets[k] then c = c + 1 end end
        local every = true
        for _, k in ipairs(e.list) do if not CFG.Targets[k] then every = false break end end
        U.put(e.n, (r == "?" and "not in a rarity yet, " or "") .. ("%d of %d ticked"):format(c, #all))
        U.put(e.all, every and "Untick all" or "Tick all")
    end
end
U.paint.crt = function() if CR.built ~= CR.at then CR.build() else CR.paint() end end
U.paint.pet = function() PX.live() end
U.paint.team = function() TM.paint() end
U.paint.srv = function()
    local t = U.tm()
    U.put(U.srvHelp, (CFG.Help or CFG.HelpGuild) and U.stop(U.say(HX.msg or "looking for waxes to help")) or "Helping is off.")
    U.put(U.srvCamp, CFG.Campfire and U.stop(U.say(CF.msg or "no campfire now")) or (U.campOff(t) and "Skipped right now, the Derby comes first." or "The campfire is off."))
    U.put(U.srvGhost, PF.ghostMode() > 0 and (PF.hold and "You are hidden right now." or "You are visible right now.") or "Everybody can see you.")
end
U.paint.adm = function() IX.admPaint() end
U.paint.set = function()
    local H = U.lit.set
    if not H then return end
    U.put(U.pfInfo, ("%d fps, %s in use"):format(math.floor(PF.fps + 0.5), PF.memReal and ("%.1f GB"):format(PF.memReal / 1024) or "memory not read yet"))
    U.put2(U.pfMem, tostring(CFG.MemLimit))
    U.put(H.mem.title, (S.rejoining or U.tm()) and "Pause helping when memory passes" or "Rejoin when memory passes")
    if H.size then U.put(H.size, "WINDOW: " .. (S.winSize or "Normal")) end
    local there = U.booted() or U.execThere == true
    U.put(U.autoB, there and "Installed" or "Install")
    U.prop(U.autoB, "TextColor3", there and C.t2 or C.t1)
    U.sub(H.auto, (U.booted() and "Your accounts already start by themselves.") or (U.execThere and "Installed: it starts every time you join." or "Starts Churn every time you join the game."))
    U.sub(H.setup, S.config == U.cfgName.Text and (S.autoload == S.config and "In use, saved by itself." or "In use.") or "Tap Load to use it.")
    U.sub(U.sw[U.cfgAuto], (S.autoload and S.autoload ~= "") and S.autoload or "Off: it starts with the built-in settings.")
    if now() - (H.slow or 0) < 1 then return end
    H.slow = now()
    U.passInfo.Text = PF.passText()
    for i, e in ipairs(U.passes()) do
        U.prop(H.pass[i][1].Parent, "Visible", e ~= false)
        if e then U.put(H.pass[i][1], e[1]) U.put(H.pass[i][2], e[2]) end
    end
end

-- ---- what a loaded setup changes: every control shows it, the switches that do something at once do it
local function applyLoaded()
    PF.paintGhost()
    if not CFG.Ghost then task.spawn(function() while S.busy do nap(0.1) end if not HX.home then pcall(PF.unpin) end end) end
    if CFG.AutoStart ~= S.running then setRunning(CFG.AutoStart, true) end -- a loaded config that was running starts again
    if U.sized ~= S.winSize then U.sized = S.winSize U.restyle() end
    if S.winPos then U.root.Position = UDim2.new(0, S.winPos[1], 0, S.winPos[2]) end
    if S.togPos then U.tgRoot.Position = UDim2.new(0, S.togPos[1], 0, S.togPos[2]) end
    clampIn(U.root)
    clampIn(U.tgRoot)
    U.chipPlace()
    S.lastCollect = now()
    U.syncAll()
    if rawget(U, "secB") then U.put(U.secB, tostring(CFG.Every)) end
    CR.paint()
    pcall(PX.paintAll)
    pcall(TM.paint)
    pcall(PF.applyAll)
end
-- ---- setups: the name in the field wins; the arrow lists the saved ones
function U.cfgSay(raw, good, shown)
    U.cfgMsg.Text = raw
    U.toast(shown or U.tidy(raw), good and "good" or "warn")
end
function U.cfgWire()
    local function named() return (U.cfgName.Text:gsub("^%s+", ""):gsub("%s+$", "")) end
    click(U.cfgSave, function()
        S.winPos, S.togPos = remember(U.root), remember(U.tgRoot)
        local ok, msg = saveConfig(named())
        U.cfgSay(ok and ("saved as " .. msg) or ("could not save: " .. msg), ok)
        note(U.cfgMsg.Text)
    end)
    click(U.cfgLoad, function()
        local name = named()
        local ok, msg = loadConfig(name)
        U.cfgSay(ok and ("loaded " .. msg) or ("could not load: " .. msg), ok)
        if ok then
            applyLoaded()
            task.spawn(AR.apply, "config " .. name)
        end
        note(U.cfgMsg.Text)
    end)
    click(U.cfgPick, function()
        local list = listConfigs()
        if #list == 0 then U.toast("No setup is saved yet", "warn") return end
        U.menu(U.cfgName, list, table.find(list, named()), function(_, n) if rawget(U, "cfgName") then U.cfgName.Text = n U.paint.set() end end)
    end)
    click(U.cfgAuto, function()
        if S.autoload and S.autoload ~= "" then
            setAutoload(nil)
            U.cfgSay("it will not load a config on launch", true, "No setup is loaded at launch any more")
        else
            local n = named()
            local known = table.find(listConfigs(), n) ~= nil
            local ok = known or saveConfig(n) -- never overwrite a config you already saved
            if ok and n ~= "" then
                setAutoload(n)
                U.cfgSay(n .. " will load every time the script starts", true, n .. " is loaded at every launch")
            else
                U.cfgSay("name the config and save it first", false, "Give the setup a name first")
            end
        end
        U.anim = 2
        U.sync("cfgAuto")
        U.anim = nil
        U.paint.set()
    end)
end
-- the kit, for add-ons that draw into a page (the team module). The old calls keep working with their small pixel
-- sizes brought up to what is readable here; a module written for this kit hands its numbers to U.altPaint.
U.mk, U.round, U.C, U.FT, U.click, U.RC = mk, round, C, FT, click, RC
function U.row(parent, h)
    return mk("Frame", { Size = UDim2.new(1, 0, 0, h < 20 and 20 or math.max(h, h < 32 and 32 or 0)), BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = U.nextIn(parent) }, parent)
end
function U.lbl(parent, text, ts, col, bold, pos, size)
    local l = U.tx(parent, text, bold and "tinym" or "tiny", col, pos, size)
    l.TextSize = math.max(ts or 15, U.KIND.tiny[2])
    return l
end
function U.card(parent, title, note2)
    local f = U.surf(parent, 12, 6)
    if title then
        local r = U.row(f, 20)
        U.tx(r, title, "sec", C.t1, nil, UDim2.new(0.6, 0, 1, 0))
        if note2 then U.tx(r, note2, "tiny", C.t2, UDim2.new(0.4, 0, 0, 0), UDim2.new(0.6, 0, 1, 0), true) end
    end
    return f
end
function U.line(parent, col)
    local f = U.row(parent, 20)
    local d = U.dotAt(f, 0, 6, 8, col or C.t3)
    return U.tx(f, "", "tiny", C.t2, UDim2.new(0, 16, 0, 0), UDim2.new(1, -16, 1, 0)), d
end
function U.grow(parent, ts, col) -- as tall as its text, gone without one
    local l = U.tx(parent, "", "tiny", col or C.t2, nil, UDim2.new(1, 0, 0, 0))
    l.AutomaticSize, l.TextWrapped, l.TextTruncate, l.TextYAlignment = Enum.AutomaticSize.Y, true, Enum.TextTruncate.None, Enum.TextYAlignment.Top
    l.Visible, l.LayoutOrder = false, U.nextIn(parent)
    U.on(l:GetPropertyChangedSignal("Text"), function() l.Visible = l.Text ~= "" end)
    return l
end
function U.button(parent, text, col, ts, pos, size)
    local b = mk("TextButton", { Text = text, Position = pos, Size = size, BackgroundColor3 = col, BorderSizePixel = 0, Font = FT.b,
        TextSize = math.max(ts or 15, U.KIND.tiny[2]), TextColor3 = col == C.ctl and C.t1 or C.ink, AutoButtonColor = true, TextTruncate = Enum.TextTruncate.AtEnd }, parent)
    round(b, 9)
    return b
end

-- ---- window, mini bar and floating button: which of them is there
function U.view()
    U.menuOff()
    U.root.Visible = not S.hidden and not U.isMini
    U.mini.Visible = not S.hidden and U.isMini == true
    U.vis()
    if U.paintNow then pcall(U.paintNow) end
end
local function setHidden(v)
    S.hidden = v
    U.view()
    if v and not S.hinted then
        S.hinted = true
        U.hint((U.isOn() and "Still farming. " or "") .. "Tap the butter button to open the window.")
    elseif not v and U.hintF then U.hintF:Destroy() U.hintF = nil end
end
makeDraggable(U.tgBtn, U.tgRoot, function(moved)
    clampIn(U.tgRoot)
    U.chipPlace()
    S.togPos = remember(U.tgRoot)
    if (moved or 0) >= 8 then U.saveSoon() end
end)
click(U.tgBtn, function() -- the button's own tap; ignored when the press was really a drag
    if (S.dragMoved[U.tgBtn] or 0) < 8 then setHidden(not S.hidden) end
    S.dragMoved[U.tgBtn] = 0
end)
click(U.xB, function() setHidden(true) end) -- (hides: the farm goes on. Shutting down is at the end of Settings.)
click(U.minB, function()
    U.isMini = true
    U.mini.Position = UDim2.new(0, (U.spot(U.root)), 0, (select(2, U.spot(U.root))))
    clampIn(U.mini, true)
    U.view()
end)
click(U.miniO, function() U.isMini = nil U.view() end)
click(U.miniB, U.toggleRun)
makeDraggable(U.mini, U.mini, function() clampIn(U.mini) end)
-- drag the window by its top strip, and remember where you left it
makeDraggable(U.title, U.root, function(moved)
    clampIn(U.root)
    S.winPos = remember(U.root)
    if (moved or 0) >= 8 then U.saveSoon() end
end)
-- KILL: stops both loops and any action in progress, disconnects every event, removes the window
local function kill()
    if not S.alive then return end
    S.alive, S.running = false, false
    pcall(PF.restoreAll)
    pcall(saveLearn)
    for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
    for _, list in pairs(U.conns) do for _, c in ipairs(list) do pcall(function() c:Disconnect() end) end end
    -- (the one __namecall hook stays for the session: only this CHURN's handler is taken out)
    pcall(function() if type(genv.SAB_NC) == "table" and genv.SAB_NC.h == S.ncH then genv.SAB_NC.h = nil end end)
    if S.hidPurchaseApp then pcall(function() S.hidPurchaseApp.Enabled = true end) end
    pcall(function() sg:Destroy() end)
    pcall(function() tg:Destroy() end)
    if genv.SAB_KILL == kill then genv.SAB_KILL = nil end
end
genv.SAB_KILL = kill
U.kill = kill

---------------------------------------------------------------- loops (the window already exists at this point)
local function refresh()
    local txt, lvl = S.reason, S.level
    if S.busy then
        txt, lvl = S.busyText, "ok"
    elseif not S.running then
        local _, t2, l2 = decide()
        if S.capHit then txt, lvl = t2, "bad" else txt, lvl = "[stopped] " .. t2, (l2 == "bad") and "bad" or "idle" end
        S.reason, S.level = txt, lvl
    end
    U.holdStop()
    U.reason.Text = txt
    local on, t = U.isOn(), U.tm()
    if on and not S.running and not S.busy then -- (a job of the team module: say what that is)
        local ok, w = pcall(function() return t.modeWords(t.mode) end)
        txt, lvl = (ok and type(w) == "string" and w ~= "") and w:match("^[^%.]+") or "Working for the team", "ok"
    end
    if U.logN ~= S.logN then U.logN = S.logN U.log.Text = table.concat(logs, "\n") end
    local col = (S.capHit and C.bad) or (on and (lvl == "bad" and C.warn or C.good)) or C.t3
    U.prop(U.tgDot, "BackgroundColor3", col)
    U.teamSync()
    if S.hidden then return end -- window away: only the little button's dot matters
    if U.isMini then
        local inc = tonumber(plr:GetAttribute("IncomePerSecond"))
        local f = t and type(t.fill) == "table" and (tonumber(t.fill.at) or -1e9) > -1e8 and t.fill or nil
        U.put(U.miniL, on and U.say(txt) or (S.capHit and U.say(txt) or "Stopped"))
        U.put(U.miniS, (inc and ("$" .. U.money(inc, true) .. " a second") or ("$" .. U.money(cash()))) .. (f and (", %s of %s"):format(tostring(f.best), tostring(f.cap or 150)) or ""))
        U.put(U.iconR and U.ic[U.miniB] or U.miniB, U.iconR and (on and "stop-small" or "play-small") or (on and "II" or ">"))
        return
    end
    U.prop(U.sideDot, "BackgroundColor3", col)
    U.prop(U.topDot, "BackgroundColor3", col)
    local say = on and U.say(txt) or (S.capHit and "Blocked" or "Stopped")
    U.put(U.sideL, U.tab == "farm" and (on and "Farming" or say) or say)
    U.put(U.topL, say)
    PF.paintGhost()
    U.syncPage(U.tab)
    if U.paint[U.tab] then
        U.scope = U.tab
        local ok, e = pcall(U.paint[U.tab], txt, lvl)
        U.scope = nil
        if not ok then error(e, 0) end
    end
end
U.paintNow = refresh
genv.SAB = { S = S, CFG = CFG, EV = EV, U = U, sg = sg, CAT = CAT, LEARN = LEARN, buildList = buildList,
    logAll = logAll, evAll = evAll, AR = AR, CR = CR, PF = PF,
    PX = PX, TM = TM, CRATE = CRATE, FU = FU, HX = HX, CF = CF, QX = QX, IX = IX, SH = SH,
    saveConfig = saveConfig, loadConfig = loadConfig, setAutoload = setAutoload } -- (the last three: for altboot)
note(VERSION .. " loaded")
U.sized = S.winSize
U.layout()
showTab("farm")
if S.uiErrs > 0 then note("UI: " .. S.uiErrs .. " properties skipped") end
clampIn(U.root, not S.winPos)
clampIn(U.tgRoot)
U.chipPlace()
if cam then
    pcall(function()
        track(cam:GetPropertyChangedSignal("ViewportSize"):Connect(function()
            task.wait(0.2) -- let the new size settle before measuring
            if not S.alive then return end
            local a, L = U.L, U.measure()
            if a.phone ~= L.phone or a.w ~= L.w or a.h ~= L.h or a.scale ~= L.scale then U.restyle() end
            clampIn(U.root)
            clampIn(U.tgRoot)
            U.chipPlace()
            clampIn(U.mini)
        end))
    end)
end
PF.paintGhost()
pcall(PF.applyAll) -- a config loaded at launch brings its smoother-running switches with it
pcall(refresh)
task.spawn(function()
    local p = findSelfPath()
    U.rejMsg.Text = "after a rejoin it restarts with the newest version from GitHub" .. (p and ("\n(backup: " .. p .. ")") or "")
    local cur = readIf(F.exec)
    if cur and not cur:find("SAB autoloader v2", 1, true) then -- an older loader that looked for a saved file only
        writeTo(F.exec, F.stub)
        note("autoexec updated: it now loads the newest version from GitHub")
    end
    U.execThere = readIf(F.exec) ~= nil
    U.autoMsg.Text = U.execThere and "autoexec loader is installed (loads from GitHub)" or "not installed yet"
    pcall(watchDisconnect)
end)
task.spawn(function()
    while S.alive do
        local ok, e = pcall(refresh)
        if not ok and U.lastErr ~= tostring(e) then U.lastErr = tostring(e) note("UI ERR " .. tostring(e)) end
        task.wait((S.hidden or U.isMini) and 1.5 or 1) -- a hidden window needs far fewer redraws
    end
end)
task.spawn(function()
    local ok, e = pcall(hookRemotes)
    if not ok then note("HOOK ERR " .. tostring(e)) end
end)
task.spawn(function()
    pcall(loadLearn)
    if CRATE.loadSeq and not CRATE.learned then
        local seq = {}
        for i = 1, 20 do if CRATE.loadSeq[i] then seq[#seq + 1] = CRATE.loadSeq[i] end end
        if #seq > 0 then
            CRATE.learned = { seq = seq, mode = CRATE.loadMode }
            note("remembered how to open crates directly")
        end
    end
    if catReady() then note(("catalog: %d butters in %d rarities"):format(CAT.n, #CAT.rarOrder)) end
    local ok, cf = pcall(loadPad)
    if ok and cf and S.alive and not S.manualPad then S.manualPad = cf end
end)
task.spawn(function() -- pets: adopt from the pen and keep wishes going
    while S.alive do
        local ok, e = pcall(PX.buyTick)
        if not ok then note("PET ERR " .. tostring(e)) task.wait(5) end
        ok, e = pcall(PX.wishTick)
        if not ok then note("WISH ERR " .. tostring(e)) task.wait(5) end
        task.wait(0.75)
    end
end)
task.spawn(function() -- smoother running: fps, memory watchdog, labels added since
    local frames, t0 = 0, now()
    track(game:GetService("RunService").Heartbeat:Connect(function() frames = frames + 1 if PF.hideI <= #PF.hideQ or PF.dropI <= #PF.dropQ or (PF.queue and #PF.queue > 0) then pcall(PF.hideStep) end end))
    track(game:GetService("RunService").Heartbeat:Connect(function() if PF.hold then pcall(PF.pinTick) end end))
    PF.noteAt = now()
    while S.alive do
        task.wait(1)
        local t = now()
        PF.fps, frames, t0 = frames / math.max(t - t0, 0.001), 0, t
        local ok, e = pcall(PF.tick)
        if not ok then note("PERF ERR " .. tostring(e)) task.wait(5) end
    end
end)
task.spawn(function() -- fusing and team building
    task.wait(10)
    while S.alive do
        local ok, e = pcall(FU.tick)
        if not ok then note("FUSE ERR " .. tostring(e)) task.wait(10) end
        task.wait(4)
    end
end)
task.spawn(function() -- pet teams
    while S.alive do
        local ok, e = pcall(TM.tick)
        if not ok then note("TEAM ERR " .. tostring(e)) task.wait(3) end
        task.wait(0.25)
    end
end)
task.spawn(function() -- guildmates' "Need help with a wax" calls
    local r = RS:WaitForChild("Remotes", 30)
    local e = r and r:WaitForChild("ClanEvent", 30)
    if e and S.alive then
        track(e.OnClientEvent:Connect(function(k, a) if k == "call" then pcall(HX.onCall, a) end end))
    end
    local ask = r and r:FindFirstChild("RollConfirmAsk")
    if ask and S.alive then track(ask.OnClientEvent:Connect(function(n) QX.asked = n or "butter" end)) end
end)
task.spawn(function() -- NO ANIMATIONS: catch the loops the game starts again after a respawn
    while S.alive do
        task.wait(20)
        if CFG.Calm then pcall(PF.calmScan) pcall(PF.walkPatch, true) end
    end
end)
task.spawn(function() -- index / best butter / best crate, and the admin show
    local r = RS:WaitForChild("Remotes", 30)
    if not (r and S.alive) then return end
    local function on(n, fn)
        local e = r:FindFirstChild(n)
        if e and e:IsA("RemoteEvent") then track(e.OnClientEvent:Connect(function(...) pcall(fn, ...) end)) end
    end
    on("NewSquishyDiscovered", function(n, glaze)
        if type(n) ~= "string" then return end
        IX.disc = IX.disc or {}
        IX.disc[key(n)] = true
        note(("INDEX: %s%s is in your Index now"):format(prettyOf(key(n)), glaze and (" (" .. tostring(glaze) .. ")") or ""))
    end)
    on("IndexRefresh", IX.loadDisc)
    on("IndexRowComplete", function(row) note("INDEX: the whole " .. tostring(row) .. " row is complete") end)
    on("AdminShow", IX.admin)
    local sync = r:FindFirstChild("AdminShowSync") -- shower butters already out when we joined
    if sync then
        local ok, list = pcall(function() return sync:InvokeServer() end)
        if ok and type(list) == "table" then for _, d in pairs(list) do pcall(SH.add, d) end end
    end
    while S.alive do
        local ok, e = pcall(IX.tick)
        if not ok then IX.msg = "index error: " .. tostring(e) task.wait(10) end
        task.wait(2)
    end
end)
task.spawn(function() -- quests: claims and what they ask for
    task.wait(8)
    while S.alive do
        local ok, e = pcall(QX.tick)
        if not ok then note("QUEST ERR " .. tostring(e)) task.wait(30) end
        task.wait(3)
    end
end)
task.spawn(function() -- keep what the crates taught us
    while S.alive do
        task.wait(20)
        pcall(saveLearn)
    end
end)
pcall(AR.watchCache)
-- ONE __namecall hook per game session (v34, Dec 5): the executor (Real) now overflows the C stack
-- for every game script once two __namecall hooks are stacked (measured: one hook 0 errors, two
-- stacked 5000 in 10 s - the game froze). So the hook is installed once, kept in getgenv().SAB_NC,
-- and calls whatever handler the running CHURN put in SAB_NC.h; a reload swaps the handler, KILL
-- clears it (the hook then only passes calls on). Both jobs live in that one handler: the crate /
-- Auto Roll recorder below and the Robux guard further down.
-- Rule for the handler: before the game's call is passed on, nothing in it may call a method (no
-- :GetAttribute, :FindFirstChild, ...). A method call replaces the call in progress, and the game's
-- own message would be lost. Reading .Name and plain tables is fine.
S.ncRec = function(self, m, ...) -- the crate / Auto Roll recorder
    if S.alive and (m == "InvokeServer" or m == "FireServer") then
        local ok, nm = pcall(function() return self.Name end)
        if ok and nm == "CrateAction" and not CRATE.replaying then pcall(CRATE.saw, m, ...)
        elseif ok and nm == "AutoRollAction" and not AR.replaying then pcall(AR.saw, m, ...) end
    end
end
function S.ncInstall()
    local G = (type(getgenv) == "function" and getgenv()) or _G
    if type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then return false end
    local NC = G.SAB_NC
    if type(NC) == "table" and NC.old then return true end
    NC = { BLOCK = {} }
    G.SAB_NC = NC
    local ok = pcall(function()
        local wrap = (type(newcclosure) == "function") and newcclosure or function(f) return f end
        local setNC = (type(setnamecallmethod) == "function") and setnamecallmethod or nil
        NC.old = hookmetamethod(game, "__namecall", wrap(function(self, ...)
            local h = NC.h
            if h then
                local m = getnamecallmethod()
                local okH, r = pcall(h, self, m, ...)
                if okH and r == NC.BLOCK then return nil end
                if setNC then setNC(m) end -- belt and braces: make sure the game's call is the one that goes
            end
            return NC.old(self, ...)
        end))
    end)
    if not ok then G.SAB_NC = nil end
    return ok
end
if CFG.NcHook then pcall(S.ncInstall) end
pcall(function() -- the recorder alone until the Robux guard below puts in the full handler
    local G = (type(getgenv) == "function" and getgenv()) or _G
    if type(G.SAB_NC) == "table" then
        G.SAB_NC.h = function(self, m, ...) if S.alive then pcall(S.ncRec, self, m, ...) end return nil end
        S.ncH = G.SAB_NC.h
    end
end)
-- NO ROBUX PROMPTS. The farm never buys with Robux, and on a PC executor every Robux prompt opens a
-- confirmation window outside the game (it can stall the client). So, for as long as the farm runs
-- (part of the one __namecall handler above, S.ncInstall; KILL takes the handler out):
--  * every MarketplaceService "Prompt..." call is dropped, whoever makes it (the game's own buttons too:
--    the Auto Roll pass on an account without it, an empty golden pull, the shop...);
--  * the remotes that ask the server to open one (Prompt*, FinishWaxOffer, the guild's paid quest Refresh
--    and Robux guild making) are not sent;
--  * a prompt the server opens anyway is closed at once.
-- S.robuxBlocked counts them (shown in the log). (A function of its own: its locals stay out of the main chunk.)
pcall(function()
    local G = getgenv and getgenv() or _G
    S.robuxBlocked = 0
    G.SAB_NOROBUX = G.SAB_NOROBUX or { n = 0, last = "" }
    if type(hookmetamethod) == "function" and type(getnamecallmethod) == "function" then
        local NR = G.SAB_NOROBUX
        local MPS = game:GetService("MarketplaceService")
        local BLOCK = { PromptGift = true, PromptLimitedSquishy = true, PromptMultMoneyGamepass = true, PromptServerLuck = true,
            PromptShopCrate = true, PromptTimeSkip = true, PromptDoubleOfflineEarnings = true, FinishWaxOffer = true }
        pcall(function()
            local NC = G.SAB_NC
            if type(NC) ~= "table" then return end
            -- the one handler (see S.ncInstall): the recorder, then the guard; NC.BLOCK = the call is dropped
            NC.h = function(self, m, ...)
                if not S.alive then return nil end
                pcall(S.ncRec, self, m, ...)
                if self == MPS and type(m) == "string" and m:sub(1, 6) == "Prompt" then
                    NR.n, NR.last = NR.n + 1, m
                    return NC.BLOCK
                end
                if m == "FireServer" or m == "InvokeServer" then
                    local ok, nm = pcall(function() return self.Name end)
                    -- the guild's paid buttons: "Refresh" quests and making a guild with Robux (read Nov 26)
                    local a1, _, a3 = ...
                    if ok and nm == "ClanRequest" and (a1 == "refresh" or (a1 == "create" and a3 == "robux")) then nm = "ClanRequest " .. a1 end
                    if ok and nm == "DiceAction" and a1 == "buy" then nm = "ClanRequest refresh" end -- (Dec 24: dice packs are Robux)
                    if ok and (BLOCK[nm] or nm == "ClanRequest refresh" or nm == "ClanRequest create") and S.alive then
                        NR.n, NR.last = NR.n + 1, nm
                        return NC.BLOCK
                    end
                end
                return nil
            end
            S.ncH = NC.h
        end)
        -- opened by the server anyway: close it before the store window comes up
        -- (Dec 24: these events need thread identity 3+, and Real runs this script at 2 - every Connect failed
        -- without a word, so no closer was on. Each now goes on from its own thread at 8, and says if it can't.)
        NR.on, NR.err = 0, nil
        local setId = setthreadidentity or setidentity
        local function closer(ev, finish)
            task.spawn(function()
                if setId then pcall(setId, 8) end
                local ok, e = pcall(function()
                    track(MPS[ev]:Connect(function(a, b)
                        NR.n, NR.last = NR.n + 1, ev .. (b ~= nil and (" #" .. tostring(b)) or "") -- (which product, for the log)
                        pcall(finish, a, b)
                    end))
                end)
                if ok then NR.on = NR.on + 1 else NR.err = ev .. ": " .. tostring(e) end
            end)
        end
        closer("PromptProductPurchaseRequested", function(a, b)
            MPS:SignalPromptProductPurchaseFinished(typeof(a) == "Instance" and a.UserId or a, b, false)
        end)
        closer("PromptGamePassPurchaseRequested", function(a, b) MPS:SignalPromptGamePassPurchaseFinished(a, b, false) end)
        closer("PromptPurchaseRequested", function(a, b) MPS:SignalPromptPurchaseFinished(a, b, false) end)
        closer("PromptBundlePurchaseRequested", function(a, b) MPS:SignalPromptBundlePurchaseFinished(a, b, false) end)
        closer("PromptPremiumPurchaseRequested", function() MPS:SignalPromptPremiumPurchaseFinished(false) end)
    end
    -- last line: Roblox's own purchase window stays hidden while the farm runs (back on at KILL);
    -- checked again every 5 s (Roblox can switch it back on)
    local function hidePurchaseApp()
        local ok, err = pcall(function()
            local g = game:GetService("CoreGui"):FindFirstChild("PurchasePromptApp")
            if g and g:IsA("ScreenGui") then
                S.hidPurchaseApp = g
                if g.Enabled then g.Enabled = false end
            end
        end)
        if not ok then S.hideErr = tostring(err) end
    end
    task.spawn(function() -- the log says when one was stopped
        local setId = setthreadidentity or setidentity
        if setId then pcall(setId, 8) end -- (CoreGui: see the closers above)
        hidePurchaseApp()
        local seen = G.SAB_NOROBUX.n
        task.delay(20, function() if S.alive and G.SAB_NOROBUX.err then note("ROBUX GUARD: a purchase event is not watched - " .. G.SAB_NOROBUX.err:sub(1, 100)) end end)
        while S.alive do
            task.wait(5)
            hidePurchaseApp()
            local NR = G.SAB_NOROBUX
            if NR and NR.n > seen then
                S.robuxBlocked, seen = NR.n, NR.n
                note(("ROBUX PROMPT BLOCKED (%s) - %d so far"):format(NR.last, NR.n))
            end
        end
    end)
end)
if VU then
    track(plr.Idled:Connect(function() pcall(function() VU:CaptureController() VU:ClickButton2(Vector2.new()) end) end))
end
task.spawn(function() -- the game's Auto Roll: back on after a join, and kept on
    for _ = 1, 90 do -- wait for the game to hand us our Auto Roll state
        if not S.alive then return end
        if plr:GetAttribute("AutoRollOn") ~= nil and char() and (S.plot or findPlot()) then break end
        task.wait(1)
    end
    task.wait(2)
    if CFG.AutoRoll then AR.apply("joined") end
    while S.alive do
        task.wait(30)
        -- the game switched it off on its own: switch it back, but never while something is on the
        -- pad, in your hands or in a crate, so nothing you want is rolled away
        local pad = padInfo()
        -- with AUTO INDEX / BEST on, what is on the pad can stop being wanted (its index wax just
        -- started): that one may be rolled away
        if pad and IX.on() and not isTarget(pad.name) then pad = nil end
        if S.alive and CFG.AutoRoll and S.running and not AR.isOn() and not pad and not carriedName()
            and not CRATE.waiting and not CRATE.on and not S.busy then
            AR.apply("it was off")
        end
    end
end)
task.spawn(function() -- start by myself, once the character and the plot exist
    if not CFG.AutoStart then return end
    S.reason, S.level = "waiting for the game to load, then starting", "wait"
    for _ = 1, 120 do
        if not S.alive then return end
        if S.running then return end -- you got there first
        S.plot = S.plot or findPlot()
        if char() and S.plot and IX.any() then
            setRunning(true, true)
            note("started by itself")
            return
        end
        task.wait(1)
    end
    if S.alive and not S.running then note("gave up waiting to start - tap START") end
end)
-- (Dec 24) a server call that never answers inside a job (a help, a discard) held this loop for good with
-- S.busy on: S.running stays true, so nothing noticed. A loop silent for 4 min is replaced; the stuck one
-- ends by itself if it ever wakes. Off: getgenv().SAB_LOOPDOG = false.
function S.farmLoop()
    S.gen = (S.gen or 0) + 1
    local my = S.gen
    while S.alive and S.gen == my do
        S.loopAt = now()
        if S.running then
            local ok, e = pcall(step)
            if not ok and e ~= KILLED then note("LOOP ERR " .. tostring(e)) end
        end
        task.wait(0.1)
    end
end
task.spawn(function() -- the farm loop
    S.plot = findPlot()
    S.lastCollect = now()
    S.farmLoop()
end)
task.spawn(function()
    while S.alive do
        task.wait(10)
        if S.alive and S.loopAt and now() - S.loopAt > 240 and genv.SAB_LOOPDOG ~= false then
            S.hangs = (S.hangs or 0) + 1
            note(("the farm loop hung in \"%s\" for 4 min - started again"):format(S.busyText ~= "" and S.busyText or "a step"))
            S.busy, S.busyText = false, ""
            task.spawn(S.farmLoop)
        end
    end
end)
toast("Ready. The butter button hides and shows the window.")
end -- main

local okMain, errMain = xpcall(main, function(e) return tostring(e) .. "\n" .. debug.traceback() end)
if not okMain then
    pcall(function() warn("SAB " .. VERSION .. " ERROR: " .. tostring(errMain)) end)
    toast("It could not start: see the red box")
    pcall(function() setclipboard("SAB " .. VERSION .. " ERROR: " .. tostring(errMain)) end)
    pcall(function()
        local genv = (type(getgenv) == "function" and getgenv()) or _G
        if type(genv.SAB_KILL) == "function" then genv.SAB_KILL() end
        for _, n in ipairs({ "SABFarmGui", "SABToggle" }) do
            local half = plr.PlayerGui:FindFirstChild(n)
            if half then half:Destroy() end
        end
    end)
    pcall(function()
        local g = Instance.new("ScreenGui")
        g.Name = "SABError"
        g.ResetOnSpawn = false
        g.DisplayOrder = 1000
        local b = Instance.new("TextBox")
        b.Size = UDim2.new(0, 340, 0, 170)
        b.Position = UDim2.new(0, 10, 0, 50)
        b.BackgroundColor3 = Color3.fromRGB(90, 20, 20)
        b.TextColor3 = Color3.new(1, 1, 1)
        b.TextSize = 11
        b.TextWrapped = true
        b.ClearTextOnFocus = false
        b.TextXAlignment = Enum.TextXAlignment.Left
        b.TextYAlignment = Enum.TextYAlignment.Top
        b.Text = "SAB " .. VERSION .. " failed to start. Send this text:\n" .. tostring(errMain)
        b.Parent = g
        g.Parent = plr:WaitForChild("PlayerGui")
    end)
end
-- END OF SCRIPT (if this line is missing after pasting, the paste was cut off)
