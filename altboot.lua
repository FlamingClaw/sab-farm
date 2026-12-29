--[[ SAB alt boot v2: safe as the autoexec line of every account (six clients starting together).
  loadstring(game:HttpGet("https://raw.githubusercontent.com/FlamingClaw/sab-farm/dev/altboot.lua"))()
  Loads the bridge at once, then CHURN and team.lua:
   - one boot at a time per client (autoexec + the line run by hand);
   - the accounts start 5 s apart, the main first (the alts hand it their Limiteds);
   - the newest commit is looked up once for all clients on this PC (SAB/boot_ref.txt, 90 s): the GitHub API
     allows 60 calls an hour without a token;
   - every file: 4 tries, 30 s each, must compile; the last good copy (SAB/cache/) when GitHub is down.
]]
local MAIN = "o_oFlame3"
local ORDER = { o_oFlame3 = 0, FlamedYou2 = 1, Lightning_God121 = 2, trashgame6o9 = 3, PINKYSAYSG = 4, Trashgame6o9o = 5 }
local STEP = 5
local BRANCH = "dev"
local G = getgenv()
if type(G.SAB_BOOTING) == "number" and os.clock() - G.SAB_BOOTING < 240 then print("SAB altboot: already starting here") return end
G.SAB_BOOTING = os.clock()
pcall(function() -- (a sign that Real attached here: T.unattachedStep gives such a window longer to bring the farm up)
  pcall(makefolder, "SAB") pcall(makefolder, "SAB/closer")
  local pid = getpid and tonumber(getpid())
  if pid then writefile("SAB/closer/boot_" .. pid .. ".txt", ("pid=%d\nt=%d\n"):format(pid, os.time())) end
end)
-- (Dec 29 01:07: a reopened account was sent away at once, "Server is full - Please rejoin": its old self still counted
-- in the server of six places. The farm never came up there, so nobody asked for another try.) Until team.lua runs, this
-- watches for Roblox's "Disconnected" box and has "CHURN closer" end the window; Real opens it again. Only when the
-- reopening is armed, at most 6 times an hour, never after a ban or when the account was opened somewhere else.
task.spawn(function()
  local function boxText()
    local txt
    pcall(function()
      local ov = game:GetService("CoreGui"):FindFirstChild("RobloxPromptGui")
      ov = ov and ov:FindFirstChild("promptOverlay")
      for _, c in ipairs(ov and ov:GetChildren() or {}) do
        if tostring(c.Name):lower():find("errorprompt", 1, true) and c.Visible ~= false then
          local L = {}
          for _, d in ipairs(c:GetDescendants()) do if d:IsA("TextLabel") and tostring(d.Text) ~= "" then L[#L + 1] = tostring(d.Text) end end
          txt = table.concat(L, " | ")
        end
      end
    end)
    return txt
  end
  local function read(f) local ok, b = pcall(readfile, f) return tostring(ok and b or "") end
  local since, t0 = nil, os.clock()
  while os.clock() - t0 < 900 and not (type(G.SAB_TEAM) == "table" and G.SAB_TEAM.reopenLoop) do
    task.wait(3)
    local txt = boxText()
    local low = (txt or ""):lower() .. " "
    local code = tonumber(low:match("error code:%s*(%d+)"))
    local bad = code == 264 or code == 273
    for _, w in ipairs({ "different device", "another device", "banned", "ban ", "exploit", "cheat", "suspicious", "terminated" }) do if low:find(w, 1, true) then bad = true end end
    local full = low:find("server is full", 1, true) ~= nil
    if not txt or bad or not (full or (code and code >= 256 and code < 300)) then since = nil
    else
      since = since or os.clock()
      local pid = getpid and tonumber(getpid())
      local ht = tonumber(read("SAB/closer/helper.txt"):match("t=(%d+)"))
      if os.clock() - since >= (full and 12 or 45) and pid and ht and math.abs(os.time() - ht) < 30 and read("SAB/team_reopen.txt"):find("on=1", 1, true) then
        local me = game:GetService("Players").LocalPlayer
        local lf = "SAB/closer/early_" .. tostring(me and me.Name or "unknown") .. ".txt"
        local keep, n = {}, 0
        for t in read(lf):gmatch("%d+") do if os.time() - tonumber(t) < 3600 then n = n + 1 keep[n] = t end end
        if n < 6 then
          keep[n + 1] = tostring(os.time())
          if pcall(writefile, lf, table.concat(keep, ",")) then
            pcall(writefile, "SAB/closer/close_" .. pid .. ".txt", ("pid=%d\nacct=%s\nt=%d\nwhy=sent away before the farm started: %s\n"):format(pid, tostring(me and me.Name), os.time(), (txt:gsub("[\r\n]", " ")):sub(1, 90)))
          end
        end
        since = os.clock() + 60
      end
    end
  end
end)
if not game:IsLoaded() then game.Loaded:Wait() end
local SAB_PLACES = { [80959592833753] = true, [97201694246494] = true }
if not SAB_PLACES[game.PlaceId] and game.GameId ~= 10638886777 then G.SAB_BOOTING = nil print("SAB altboot: not Stack A Butter Squishy - stopped") return end
local Players = game:GetService("Players")
while not Players.LocalPlayer do task.wait(0.2) end
local LP = Players.LocalPlayer
local function get(u, secs) -- HttpGet with a time limit (it can hang)
  local done, ok, body = false, false, nil
  task.spawn(function() ok, body = pcall(function() return game:HttpGet(u) end) done = true end)
  local t0 = os.clock()
  while not done and os.clock() - t0 < (secs or 30) do task.wait(0.2) end
  return (done and ok and type(body) == "string") and body or nil
end
pcall(makefolder, "SAB") pcall(makefolder, "SAB/cache")
local REFF = "SAB/boot_ref.txt"
local function findRef()
  local okR, t = pcall(readfile, REFF)
  local sha, at = tostring(okR and t or ""):match("^(%x+) (%d+)")
  if sha and #sha == 40 and math.abs(os.time() - tonumber(at)) < 90 then return sha end
  local body = get("https://api.github.com/repos/FlamingClaw/sab-farm/commits/" .. BRANCH .. "?t=" .. os.time(), 15)
  local new = body and body:match('"sha"%s*:%s*"(%x+)"')
  if new and #new == 40 then pcall(writefile, REFF, new .. " " .. os.time()) return new end
  return BRANCH
end
local REF = BRANCH
local function load(file, minSize) -- -> the compiled file, or nil
  local cache = "SAB/cache/" .. file
  for try = 1, 4 do
    local ref = try <= 2 and REF or BRANCH
    local src = get("https://raw.githubusercontent.com/FlamingClaw/sab-farm/" .. ref .. "/" .. file .. "?t=" .. os.time() .. try, 30)
    if src and #src >= minSize then
      local f = loadstring(src)
      if f then pcall(writefile, cache, src) return f end
    end
    task.wait(3 * try + math.random() * 2)
  end
  local okC, src = pcall(readfile, cache)
  local f = okC and type(src) == "string" and #src >= minSize and loadstring(src) or nil
  warn("SAB altboot: " .. file .. (f and " from the last good copy (GitHub did not answer)" or " could not be loaded"))
  return f
end
task.wait((ORDER[LP.Name] or 6) * STEP)
-- (the autoexec folder also has the bridge's own file: it gets a moment to come up, so it is not loaded twice)
do local t0 = os.clock() while not (G.SAB_BRIDGE and G.SAB_BRIDGE.alive) and os.clock() - t0 < 12 do task.wait(0.5) end end
REF = findRef()
if not (G.SAB_BRIDGE and G.SAB_BRIDGE.alive) then local f = load("bridge.lua", 5000) if f then task.spawn(f) end end
local function alive() return G.SAB and G.SAB.CFG and G.SAB.S and G.SAB.S.alive ~= false end
for _ = 1, 2 do -- (a second round when CHURN did not come up)
  if alive() then break end
  local f = load("SAB_Farm.lua", 100000)
  if f then task.spawn(f) end
  local t0 = os.clock()
  while f and not alive() and os.clock() - t0 < 90 do task.wait(1) end
end
local SAB = G.SAB
if not alive() then G.SAB_BOOTING = nil warn("altboot: CHURN did not load") return end
local CFG, S, HX, PF = SAB.CFG, SAB.S, SAB.HX, SAB.PF
CFG.Rejoin = false
S.rejoining = true
CFG.Help = true
CFG.Quests = true
CFG.MemLimit = 1600 -- (the user's cap, Dec 5: was 1200; helps pause at 90% = 1440 MB)
-- pets: every account's four role teams under the same names (the main's saved teams are called
-- this; the alts' are made by AUTO BUILD the first time they have pets for them). The whole pet side
-- (plan, buying, fusing, building, switching) works only with these set.
CFG.TeamNormal, CFG.TeamFull, CFG.TeamGlaze, CFG.TeamWax = "farm", "full", "glaze", "wax"
CFG.Teams, CFG.AutoBuild = true, true
CFG.PetBuy, CFG.PetWish = true, true
CFG.SnapGlaze, CFG.Collect, CFG.SellJunk, CFG.AutoStart = true, true, true, true
CFG.GhostHelps = false     -- (GHOST: FULL is team.lua's, on every account)
CFG.Shower = true          -- (the user, Dec 12: grab the admin showers)
if LP.Name == MAIN then
  -- as the phone's "dotonbori sushi" config had it
  CFG.Every = 600          -- collect every 10 min (stays at the campfire longer)
  CFG.AutoFuse = true      -- the Fuse Pass: 3 copies a fuse
  CFG.HelpGuild = false
  CFG.AutoIndex = false
  CFG.Best = 0
else
  CFG.Every = 120          -- the alts need their cash for upgrades sooner
  CFG.AutoFuse = false     -- 7 copies without the pass: the copies wait for the main to fuse them
  CFG.HelpGuild = false
  CFG.AutoIndex = true     -- every index row is +1% income; quest pulls and gifts fill it
  CFG.Best = 0
  CFG.BestCrate = false
  CFG.AutoRoll = false     -- no Auto Roll pass on the alts
end
-- six game clients on one PC: everything that saves CPU / GPU / memory (each is a switch in SETUP)
CFG.Lite, CFG.Calm, CFG.NoRender = true, true, true
CFG.HideHud = LP.Name ~= MAIN -- (Dec 12: hidden on the alts, visible on the main)
CFG.HideBases, CFG.HideMine = true, true
CFG.FpsCap = 15
CFG.MainAccount = MAIN
if LP.Name == MAIN then CFG.AutoFuse, CFG.PetBuy, CFG.PetWish = true, true, true end
local SI = require(game:GetService("ReplicatedStorage").Modules.SquishyInfo)
local function k(n) return (n:lower():gsub("butter$", "")) end
if LP.Name == MAIN then
  CFG.AutoRoll = true
  CFG.BestCrate = true
end
-- help pause at 72% of the memory limit (the live build still has a fixed 900 MB)
if not HX._due0 then HX._due0 = HX.due end
HX.due = function()
  local m = PF.mem
  -- helps pause at 90% of the limit on the PC (the phone's 72% would stop the main at 864 MB)
  local cap = (CFG.MemLimit or 0) > 0 and math.floor(CFG.MemLimit * 0.9) or 900
  if m and m <= cap then PF.mem = 0 end
  local ok, r = pcall(HX._due0)
  PF.mem = m
  return ok and r or false
end
pcall(SAB.IX.compute); pcall(SAB.IX.sync, true)
pcall(SAB.PF.applyAll)
-- saved as this account's own config, loaded on launch (CHURN starts with all of this even before
-- altboot runs; the autoload choice is per account)
if SAB.saveConfig then
  local name = "acct_" .. LP.Name
  pcall(SAB.saveConfig, name)
  pcall(SAB.setAutoload, name)
end
-- the team module: shared status between the accounts, the main's Sushi feeder, the alts' rules
for _ = 1, 2 do
  local f = load("team.lua", 100000)
  if f then pcall(f) end
  if G.SAB_TEAM and G.SAB_TEAM.alive then break end
end
if not (G.SAB_TEAM and G.SAB_TEAM.alive) then warn("altboot: team.lua did not load") end
G.SAB_ALT_BOOT = os.time()
G.SAB_ALT_REF = REF
G.SAB_BOOTING = nil
print("altboot: " .. LP.Name .. (LP.Name == MAIN and " (main)" or " (alt)") .. " ready")
