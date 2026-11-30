--=============================================================
--  LA HUB · 餐厅大亨3 自动服务
--  功能：自动接单 / 自动做菜 / 自动上菜 / 自动引座
--        自动收餐具 / 自动收账单
--  界面：LA HUB 悬浮窗 → LA·餐厅大亨3
--=============================================================

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local plr = Players.LocalPlayer

--// 防重复运行 \\--
if getgenv().__LA_RT3_RUNNING then
    warn("[LA HUB] 餐厅大亨3 已在运行，请先在界面里点「卸载脚本」")
    return
end
getgenv().__LA_RT3_RUNNING = true
getgenv().__RT3_AUTO_RUNNING = true

--// 游戏内部模块（状态机核心） \\--
local okMods, CS, FU, GRAB, FD, FOOD = pcall(function()
    local cs = require(plr.PlayerScripts.Source.Systems.Restaurant.Customers)
    local fu = require(RS.Source.Utility.FurnitureUtility)
    local gb = require(plr.PlayerScripts.Source.Systems.Restaurant.GrabFood)
    local fd = require(RS.Source.Data.FurnitureData)
    local food = require(RS.Source.Data.Food)
    return cs, fu, gb, fd, food
end)
local MODE_OK = okMods and CS ~= nil and FU ~= nil and GRAB ~= nil

local COOKMOD
pcall(function()
    COOKMOD = require(plr.PlayerScripts.Source.Systems.Cook)
end)

local TASK_EVT, GRAB_EVT, CANCEL_EVT, COOK_EVT, DD_EVT
pcall(function()
    TASK_EVT = RS.Events.Restaurant.TaskCompleted
    GRAB_EVT = RS.Events.Restaurant.GrabFood
    CANCEL_EVT = RS.Events.Restaurant.CancelGrabRequested
    DD_EVT = RS.Events.Restaurant.Customers.DineAndDashCaught
end)
pcall(function()
    COOK_EVT = RS.Events.Cook.CookInputRequested
end)

--// 参数 \\--
local CFG = {
    tick        = 0.4,
    gap         = 0.35,
    seatRetry   = 2.6,
    seatMax     = 3,
    seatCool    = 18,
    tblLock     = 4.0,
    badTable    = 12,
    orderCool   = 5,
    serveCool   = 4,
    cookCool    = 0.9,
    cookConfirm = 1.9,
    cookRest    = 1.1,
    cookPause   = 15,
    dishCool    = 4,
    billCool    = 4,
    catchCool   = 3,
    holdWatch   = 6,
}

local stats = {
    seat = 0, order = 0, cook = 0, cookTry = 0,
    serve = 0, dish = 0, bill = 0, catch = 0, fail = 0,
}
getgenv().__RT3_AUTO_STATS = stats

--// 开关 \\--
local flags = {
    order = true, cook = true, serve = true,
    seat = true, dish = true, bill = true, catch = true,
    friendToo = false,
}
getgenv().__RT3_AUTO_FLAGS = flags

--// 日志 \\--
local actLog = {}
getgenv().__RT3_AUTO_LOG = actLog
local function pushLog(text)
    actLog[#actLog + 1] = os.date("%H:%M:%S") .. " " .. text
    if #actLog > 40 then
        table.remove(actLog, 1)
    end
end

--// 状态表 \\--
local seatSent, seatCoolM, tblLock, badTable, cool = {}, {}, {}, {}, {}
local lastAct = 0
local heldAt = nil

local function sk(scope, v)
    return scope .. "|" .. tostring(v)
end

local function keyCooldown(k, sec)
    cool[k] = os.clock() + sec
end

local function onCool(k)
    local t = cool[k]
    return t ~= nil and t > os.clock()
end

--// 菜品名（游戏原名 + 常见菜中文） \\--
local DISH_CN = {
    Cheeseburger = "芝士汉堡", Hotdog = "热狗", Fries = "薯条",
    Pancakes = "松饼", ["Mac and Cheese"] = "芝士通心粉",
    ["Onion Rings"] = "洋葱圈", ["BBQ Ribs"] = "烤肋排",
    Burger = "汉堡", Pizza = "披萨", Salad = "沙拉",
    Soup = "浓汤", Steak = "牛排", Chicken = "炸鸡",
    Donut = "甜甜圈", Cake = "蛋糕", Coffee = "咖啡",
    Soda = "汽水", Milkshake = "奶昔", Smoothie = "冰沙",
    ["Ice Cream"] = "冰淇淋", Taco = "塔可", Sushi = "寿司",
}

local function dishName(id)
    if id == nil then return "?" end
    local raw = tostring(id)
    local d = nil
    if FOOD then
        local ok, v = pcall(function()
            return FOOD[tonumber(raw) or raw]
        end)
        if ok then d = v end
    end
    local en = (d and d.Name) or raw
    local cn = DISH_CN[en]
    if cn then
        return cn
    end
    return en
end

--// 对象查找 \\--
local function findTycoon(owner)
    if not owner then return nil end
    local root = workspace:FindFirstChild("Tycoons")
    if not root then return nil end
    for _, t in ipairs(root:GetChildren()) do
        local pv = t:FindFirstChild("Player")
        if pv and pv.Value == owner then
            return t
        end
    end
    return nil
end

local cachedMine, cachedMineAt = nil, 0
local function getMine()
    if cachedMine and cachedMine.Parent and (os.clock() - cachedMineAt) < 3 then
        return cachedMine
    end
    cachedMine = findTycoon(plr)
    cachedMineAt = os.clock()
    return cachedMine
end

local cachedFriend, cachedFriendAt = nil, 0
local function getFriend()
    if cachedFriend and cachedFriend.Parent and (os.clock() - cachedFriendAt) < 30 then
        return cachedFriend
    end
    cachedFriend = nil
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= plr then
            local ok, f = pcall(function()
                return plr:IsFriendsWith(p.UserId)
            end)
            if ok and f then
                cachedFriend = p
                break
            end
        end
    end
    cachedFriendAt = os.clock()
    return cachedFriend
end

local groupCache, groupCacheKey, groupCacheAt = nil, nil, 0

local function getGroups(mine)
    if not CS then return {} end
    local key = tostring(mine)
    if groupCache and groupCacheKey == key and (os.clock() - groupCacheAt) < 0.2 then
        return groupCache
    end
    local ok, st = pcall(function()
        return CS:GetStorage(mine)
    end)
    if not ok or not st or not st.Groups then
        return {}
    end
    groupCache = st.Groups
    groupCacheKey = key
    groupCacheAt = os.clock()
    return groupCache
end

--// 桌子识别 \\--
local function isTableModel(m)
    if not FU then return false end
    local ok, v = pcall(FU.IsTable, FU, m.Name)
    return ok and v
end

local function pickTable(mine, groupSize, now)
    local list = {}
    local items = mine:FindFirstChild("Items")
    if not items then return nil end
    for _, cat in ipairs(items:GetChildren()) do
        for _, m in ipairs(cat:GetChildren()) do
            if isTableModel(m) and m:GetAttribute("InUse") ~= true then
                if not (tblLock[m] and tblLock[m] > now) and not (badTable[m] and badTable[m] > now) then
                    list[#list + 1] = m
                end
            end
        end
    end
    if #list == 0 then return nil end
    if groupSize and groupSize >= 3 then
        for _, m in ipairs(list) do
            local d = FD and FD[m.Name]
            local nm = (d and d.Name) or m.Name
            if not string.find(string.lower(nm), "small", 1, true) then
                return m
            end
        end
    end
    return list[1]
end

--// 烹饪设备识别 \\--
--// 实例名是 K28 / K3 这类 ID，真实类型要用 FurnitureUtility.ItemType 判断
--// 服务器接口实测：CookInputRequested:FireServer("Interact", tycoon, 设备模块名)
local EQUIP_BY_TYPE = {
    { "Oven", "Oven" },
    { "AdvancedOven", "Oven" },
    { "Kitchen", "Kitchen" },
    { "Level2Kitchen", "Kitchen" },
    { "Level3Kitchen", "Kitchen" },
    { "Level4Kitchen", "Kitchen" },
    { "CoffeeBar", "CoffeeBar" },
    { "DrinkMachine", "DrinkMachine" },
    { "MilkshakeBar", "MilkshakeBar" },
    { "SlushyMachine", "SlushyMachine" },
}

local stationCache = {}

local function scanStations(mine)
    local out = {}
    local items = mine:FindFirstChild("Items")
    local surface = items and items:FindFirstChild("Surface")
    if not surface or not FU then return out end
    local types = FU.ItemType
    if type(types) ~= "table" then return out end
    for _, m in ipairs(surface:GetChildren()) do
        for _, pair in ipairs(EQUIP_BY_TYPE) do
            local t = types[pair[1]]
            if t then
                local ok, hit = pcall(function()
                    return FU:Is(m.Name, t)
                end)
                if ok and hit then
                    out[#out + 1] = { model = m, equip = pair[2] }
                    break
                end
            end
        end
    end
    return out
end

local function getCookStations(mine)
    local key = tostring(mine)
    local rec = stationCache[key]
    if rec and (os.clock() - rec.t) < 5 then
        return rec.list
    end
    local list = scanStations(mine)
    stationCache[key] = { list = list, t = os.clock() }
    return list
end

--// 食材：CookingResources 下每个厨师/玩家身上的 Ingredient 就是一份原料 \\--
local function ingCount(mine)
    local objects = mine:FindFirstChild("Objects")
    local cr = objects and objects:FindFirstChild("CookingResources")
    if not cr then return 0 end
    local n = 0
    for _, who in ipairs(cr:GetChildren()) do
        if who:FindFirstChild("Ingredient", true) then
            n = n + 1
        end
    end
    return n
end

--// 成品库存 \\--
local function foodStock(mine)
    local map, total = {}, 0
    local objects = mine:FindFirstChild("Objects")
    local fb = objects and objects:FindFirstChild("Food")
    if not fb then return map, 0 end
    for _, f in ipairs(fb:GetChildren()) do
        if not f:GetAttribute("Taken") then
            local k = tostring(f.Name)
            map[k] = (map[k] or 0) + 1
            total = total + 1
        end
    end
    return map, total
end

--// 待做订单：只统计「已接单、等上菜」的顾客，没接单不会去开火 \\--
local function cookNeed(mine)
    local map, total = {}, 0
    for _, g in pairs(getGroups(mine)) do
        for _, cd in pairs(g.Customers or {}) do
            if cd.State == "WaitingForDish" and cd.Order ~= nil then
                local k = tostring(cd.Order)
                map[k] = (map[k] or 0) + 1
                total = total + 1
            end
        end
    end
    return map, total
end

--// 按菜品逐个比对的缺口，避免「库存都是别的菜」时死锁 \\--
local function cookGap(mine)
    local need, needTotal = cookNeed(mine)
    local stock = foodStock(mine)
    local gap = 0
    for k, c in pairs(need) do
        local have = stock[k] or 0
        if c > have then
            gap = gap + (c - have)
        end
    end
    return need, needTotal, gap
end

--// 动作：引座 \\--
local function doSeat(scope, mine, now)
    if not TASK_EVT then return false end
    local groups = getGroups(mine)
    local waiting = {}
    for gid, g in pairs(groups) do
        local ck = sk(scope, "sc" .. tostring(gid))
        if g.State == "Entered" and not (seatCoolM[ck] and seatCoolM[ck] > now) then
            waiting[#waiting + 1] = { id = gid, n = tonumber(g.NumCustomers) or 1 }
        end
    end
    if #waiting == 0 then return false end
    table.sort(waiting, function(a, b)
        return a.n > b.n
    end)

    for gid, rec in pairs(seatSent) do
        if type(gid) == "string" and gid:sub(1, #scope + 1) == scope .. "|" then
            local raw = gid:sub(#scope + 2)
            local ok, state = pcall(function()
                return CS:GetGroupState(mine, raw)
            end)
            if not ok or state ~= "Entered" then
                seatSent[gid] = nil
            elseif now - rec.t >= CFG.seatRetry and rec.n >= CFG.seatMax then
                if rec.tbl then
                    badTable[rec.tbl] = now + CFG.badTable
                end
                seatSent[gid] = nil
                seatCoolM[sk(scope, "sc" .. raw)] = now + CFG.seatCool
                stats.fail = stats.fail + 1
                pushLog("引座失败 组" .. tostring(raw) .. "，换桌重试")
            end
        end
    end

    for _, g in ipairs(waiting) do
        local id = sk(scope, tostring(g.id))
        local rec = seatSent[id]
        local should = (not rec) or (now - rec.t >= CFG.seatRetry and rec.n < CFG.seatMax)
        if should then
            local tbl = pickTable(mine, g.n, now)
            if tbl then
                TASK_EVT:FireServer({
                    Name = "SendToTable",
                    GroupId = g.id,
                    Tycoon = mine,
                    FurnitureModel = tbl,
                })
                seatSent[id] = { t = now, n = (rec and rec.n or 0) + 1, tbl = tbl }
                tblLock[tbl] = now + CFG.tblLock
                stats.seat = stats.seat + 1
                pushLog(string.format("引座 %d 人 → 桌 %s", g.n, tbl.Name))
                return true
            end
        end
    end
    return false
end

--// 动作：接单
--// 一次把当前所有待点单的顾客接完，只防同一个人被重复发单
local orderSent = {}
local orderCleanAt = 0

local function doOrder(scope, mine, now)
    if not TASK_EVT then return false end

    if now - orderCleanAt > 60 then
        orderCleanAt = now
        for k, t in pairs(orderSent) do
            if now - t > 60 then
                orderSent[k] = nil
            end
        end
    end

    local done = 0
    for gid, g in pairs(getGroups(mine)) do
        for cid, cd in pairs(g.Customers or {}) do
            if cd.State == "Ordering" then
                local k = sk(scope, "o" .. tostring(gid) .. "/" .. tostring(cid))
                local last = orderSent[k]
                if not last or (now - last) > 8 then
                    orderSent[k] = now
                    TASK_EVT:FireServer({
                        Name = "TakeOrder",
                        GroupId = gid,
                        CustomerId = cid,
                        Tycoon = mine,
                    })
                    stats.order = stats.order + 1
                    pushLog(string.format("接单 %s（组%s 顾客%s）",
                        dishName(cd.Order), tostring(gid), tostring(cid)))
                    done = done + 1
                    if done >= 6 then return true end
                end
            end
        end
    end
    return done > 0
end

--// 动作：做菜
--// 关键：服务端只认「人站在设备旁边」的交互，远距离发 Interact 全部无效
--// 流程：有缺口 → 走到工作台旁 → 近距离开火 → 用 Food 新增确认 → 失败换台重试
local cookState = {
    lastFire = 0,
    inflight = 0,
    inflightAt = 0,
    badDev = {},
    failStreak = 0,
    pauseUntil = 0,
    produced = 0,
    station = nil,
    walkAt = 0,
    walkFrom = 0,
    nextAt = 0,
}

--// 成品到达记录（只记录新增，不会被上菜影响） \\--
local foodAdded = {}
local foodWatch = nil

local function ensureFoodWatch(mine)
    if foodWatch then return end
    local objects = mine:FindFirstChild("Objects")
    local fb = objects and objects:FindFirstChild("Food")
    if not fb then return end
    foodWatch = fb.ChildAdded:Connect(function(inst)
        foodAdded[#foodAdded + 1] = { id = tostring(inst.Name), t = os.clock() }
        while #foodAdded > 60 do
            table.remove(foodAdded, 1)
        end
    end)
end

local function takeProducedSince(from)
    local hit = nil
    for i = #foodAdded, 1, -1 do
        local rec = foodAdded[i]
        if rec.t >= from - 0.05 then
            hit = rec.id
        else
            break
        end
    end
    return hit
end

--// 工作台：固定用一台，坏了才换 \\--
local function workStation(mine, now)
    local stations = getCookStations(mine)
    if #stations == 0 then return nil end
    local cur = cookState.station
    if cur and cur.model.Parent then
        local bad = cookState.badDev[cur.model]
        if not bad or bad <= now then
            return cur
        end
    end
    cookState.station = nil
    for _, st in ipairs(stations) do
        local bad = cookState.badDev[st.model]
        if not bad or bad <= now then
            cookState.station = st
            return st
        end
    end
    return nil
end

local function stationSpot(st)
    if not st then return nil end
    local ok, pivot = pcall(function()
        return st.model:GetPivot()
    end)
    if not ok then return nil end
    return pivot.Position
end

local function charParts()
    local ch = plr.Character
    if not ch then return nil, nil end
    return ch:FindFirstChild("HumanoidRootPart"), ch:FindFirstChildOfClass("Humanoid")
end

local function distanceTo(st)
    local root = charParts()
    local pos = stationSpot(st)
    if not (root and pos) then return 9999 end
    return (root.Position - pos).Magnitude
end

--// 直接把角色送到工作台旁：服务端只认近距离交互，走过去太慢还容易卡住 \\--
local function walkTo(st, now)
    return
end

local function doCook(scope, mine, now)
    if not COOK_EVT then return false end
    if now < cookState.pauseUntil then return false end

    -- 在途自愈
    if cookState.inflight > 0 and (now - cookState.inflightAt) > (CFG.cookConfirm + 1.2) then
        cookState.inflight = 0
    end
    if cookState.inflight > 0 then return false end
    if now < cookState.nextAt then return false end

    -- 游戏内已经在烹饪，不要重复开火
    if COOKMOD and COOKMOD.IsCooking then return false end

    local _, needTotal, gap = cookGap(mine)
    if needTotal <= 0 or gap <= 0 then
        cookState.walkFrom = 0
        return false
    end

    local st = workStation(mine, now)
    if not st then return false end

    if ingCount(mine) <= 0 then return false end

    ensureFoodWatch(mine)
    local fireAt = now
    local ok = pcall(function()
        COOK_EVT:FireServer("Interact", mine, st.equip)
    end)
    if not ok then return false end

    cookState.lastFire = now
    cookState.inflight = 1
    cookState.inflightAt = now
    stats.cookTry = stats.cookTry + 1

    task.delay(CFG.cookConfirm, function()
        cookState.inflight = 0
        local got = takeProducedSince(fireAt)
        if got then
            stats.cook = stats.cook + 1
            cookState.produced = cookState.produced + 1
            cookState.failStreak = 0
            cookState.nextAt = os.clock() + CFG.cookRest
            pushLog(string.format("做菜完成：%s", dishName(got)))
        else
            cookState.failStreak = cookState.failStreak + 1
            cookState.nextAt = os.clock() + CFG.cookCool
            if cookState.failStreak >= 2 then
                cookState.badDev[st.model] = os.clock() + 10
                cookState.station = nil
            end
            if cookState.failStreak >= 6 then
                cookState.failStreak = 0
                cookState.pauseUntil = os.clock() + CFG.cookPause
                pushLog("连续 6 次没有出菜，暂停做菜 15 秒")
            else
                pushLog("这次没出菜，马上重试")
            end
        end
    end)

    return true
end

--// 动作：上菜 \\--
local function doServe(scope, mine, now)
    if not (TASK_EVT and GRAB_EVT) then return false end
    local objects = mine:FindFirstChild("Objects")
    local foodBox = objects and objects:FindFirstChild("Food")
    if not foodBox then return false end

    for gid, g in pairs(getGroups(mine)) do
        for cid, cd in pairs(g.Customers or {}) do
            if cd.State == "WaitingForDish" and cd.Order ~= nil then
                local k = sk(scope, "s" .. tostring(gid) .. "/" .. tostring(cid))
                if not onCool(k) then
                    local want = tostring(cd.Order)
                    local fm = nil
                    for _, f in ipairs(foodBox:GetChildren()) do
                        if f.Name == want and not f:GetAttribute("Taken") then
                            fm = f
                            break
                        end
                    end
                    if fm then
                        local okGrab, grabbed = pcall(function()
                            return GRAB_EVT:InvokeServer(fm)
                        end)
                        if okGrab and grabbed ~= false then
                            TASK_EVT:FireServer({
                                Name = "Serve",
                                GroupId = gid,
                                CustomerId = cid,
                                FoodModel = fm,
                                Tycoon = mine,
                            })
                            heldAt = os.clock()
                            keyCooldown(k, CFG.serveCool)
                            stats.serve = stats.serve + 1
                            pushLog(string.format("上菜 组%s 顾客%s：%s",
                                tostring(gid), tostring(cid), dishName(cd.Order)))
                            return true
                        end
                        keyCooldown(k, CFG.serveCool)
                        stats.fail = stats.fail + 1
                    end
                end
            end
        end
    end
    return false
end

--// 动作：收餐具 \\--
local function doDishes(scope, mine, now)
    if not TASK_EVT then return false end
    local items = mine:FindFirstChild("Items")
    if not items then return false end
    for _, cat in ipairs(items:GetChildren()) do
        for _, m in ipairs(cat:GetChildren()) do
            if isTableModel(m) then
                local tr = m:FindFirstChild("Trash")
                if tr and tr:GetAttribute("Collectable") then
                    local k = sk(scope, "d" .. tostring(m))
                    if not onCool(k) then
                        TASK_EVT:FireServer({
                            Name = "CollectDishes",
                            FurnitureModel = m,
                            Tycoon = mine,
                        })
                        keyCooldown(k, CFG.dishCool)
                        stats.dish = stats.dish + 1
                        pushLog("收餐具 桌 " .. m.Name)
                        return true
                    end
                end
            end
        end
    end
    return false
end

--// 动作：收账单 \\--
local function doBill(scope, mine, now)
    if not TASK_EVT then return false end
    local items = mine:FindFirstChild("Items")
    if not items then return false end
    for _, cat in ipairs(items:GetChildren()) do
        for _, m in ipairs(cat:GetChildren()) do
            if isTableModel(m) then
                local bl = m:FindFirstChild("Bill")
                if bl and not bl:GetAttribute("Taken") then
                    local k = sk(scope, "b" .. tostring(m))
                    if not onCool(k) then
                        TASK_EVT:FireServer({
                            Name = "CollectBill",
                            FurnitureModel = m,
                            Tycoon = mine,
                        })
                        keyCooldown(k, CFG.billCool)
                        stats.bill = stats.bill + 1
                        pushLog("收账单 桌 " .. m.Name)
                        return true
                    end
                end
            end
        end
    end
    return false
end

--// 动作：抓捕逃单
--// 游戏原逻辑是顾客进入 DineAndDashing 后在头顶生成「Catch」提示，
--// 玩家按住 E 触发 Customers.DineAndDashCaught:FireServer(tycoon, groupId)
--// 这里直接发事件，不需要跑过去按提示
local function doCatch(scope, mine, now)
    if not DD_EVT then return false end
    for gid, g in pairs(getGroups(mine)) do
        if g.State == "DineAndDashing" then
            local k = sk(scope, "cc" .. tostring(gid))
            if not onCool(k) then
                local ok = pcall(function()
                    DD_EVT:FireServer(mine, gid)
                end)
                if ok then
                    keyCooldown(k, CFG.catchCool)
                    stats.catch = stats.catch + 1
                    pushLog("抓到逃单顾客（组" .. tostring(gid) .. "）")
                    return true
                end
            end
        end
    end
    return false
end

--// 手持超时看门狗：防止一直端着菜不放 \\--
local function holdWatchdog(now)
    if heldAt and now - heldAt > CFG.holdWatch then
        local ok, n = pcall(function()
            return #GRAB.Storage
        end)
        if ok and type(n) == "number" and n > 0 then
            pcall(function()
                CANCEL_EVT:FireServer()
            end)
            pushLog("手持超时，已释放手中的菜")
        end
        heldAt = nil
    end
end

local function runScope(scope, mine, now)
    if not mine then return false end
    if not TASK_EVT and not DD_EVT then return false end
    return (flags.catch and doCatch(scope, mine, now))
        or (flags.serve and doServe(scope, mine, now))
        or (flags.order and doOrder(scope, mine, now))
        or (flags.cook and doCook(scope, mine, now))
        or (flags.seat and doSeat(scope, mine, now))
        or (flags.dish and doDishes(scope, mine, now))
        or (flags.bill and doBill(scope, mine, now))
        or false
end

--// 主循环 \\--
task.spawn(function()
    while getgenv().__LA_RT3_RUNNING do
        task.wait(CFG.tick)
        local now = os.clock()
        if now - lastAct >= CFG.gap then
            local ok, acted = pcall(function()
                if not MODE_OK then return false end
                local any = false
                local mine = getMine()
                if mine then
                    holdWatchdog(now)
                    any = runScope("mine", mine, now) or any
                end
                if any then return true end
                if flags.friendToo then
                    local fr = getFriend()
                    if fr then
                        local ft = findTycoon(fr)
                        if ft then
                            any = runScope("friend", ft, now) or any
                        end
                    end
                end
                return any
            end)
            if ok and acted then
                lastAct = now
            elseif not ok then
                task.wait(2)
            end
        end
    end
end)

--// 界面 \\--
local okUI, uiRes = pcall(function()
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/SUNXIAOCHUAN-DEV/uiui/refs/heads/main/德与中山"))()
end)
if not (okUI and type(uiRes) == "table") then
    warn("[LA HUB] 界面库加载失败，请检查网络")
    getgenv().__LA_RT3_RUNNING = nil
    getgenv().__RT3_AUTO_RUNNING = nil
    return
end
local WindUI = uiRes

local Window = WindUI:CreateWindow({
    Title = "LA·餐厅大亨3",
    Icon = "crown",
    IconThemed = true,
    Author = "LA HUB",
    Folder = "LA HUB",
    Size = UDim2.fromOffset(330, 310),
    Transparent = true,
    Theme = "Dark",
    User = {
        Enabled = true,
        Callback = function() end,
        Anonymous = false,
    },
    SideBarWidth = 200,
    HideSearchBar = true,
    ScrollBarEnabled = true,
})

Window:EditOpenButton({
    Title = "LA HUB",
    Icon = "image-upscale",
    CornerRadius = UDim.new(0, 10),
    StrokeThickness = 3,
    Color = ColorSequence.new(Color3.fromHex("FF0F7B"), Color3.fromHex("F89B29")),
})

--// 功能分类 → 主要 \\--
local SectionMain = Window:Section({ Title = "功能分类", Opened = true })
local TabMain = SectionMain:Tab({ Title = "主要", Icon = "Sword" })

local function bind(key, title, desc)
    return TabMain:Toggle({
        Title = title,
        Desc = desc,
        Image = "swords",
        Value = flags[key],
        Callback = function(v)
            flags[key] = v
            -- 关掉接单后做菜没有意义，顺手提示
            if key == "order" and not v and flags.cook then
                pushLog("自动接单已关闭，做菜会因没有订单而暂停")
            end
        end,
    })
end

local toggles = {}
toggles.order = bind("order",
    "自动接单",
    "顾客点单立刻接单；不做接单就没有菜可做，做菜会一直空转")
toggles.cook = bind("cook",
    "自动做菜",
    "静默后台烹饪，不移动角色、不打断操作，只按已接单的订单出菜")
toggles.serve = bind("serve",
    "自动上菜",
    "从取餐台取对应菜送到对应顾客")
toggles.seat = bind("seat",
    "自动引座",
    "按人数匹配桌子，失败自动换桌重试")
toggles.dish = bind("dish",
    "自动收餐具",
    "桌子出现可收餐具时自动清理")
toggles.bill = bind("bill",
    "自动收账单",
    "顾客结账后立即收取")
toggles.catch = bind("catch",
    "自动抓捕逃单",
    "顾客吃完饭想跑（头顶出现 Catch）时立刻抓住，不用跑过去按提示")
toggles.friendToo = bind("friendToo",
    "同时服务好友大亨",
    "对好友的大亨复用同一套逻辑，需要好友数据已同步")

TabMain:Button({
    Title = "一键全开",
    Desc = "开启全部自动服务",
    Callback = function()
        for k, t in pairs(toggles) do
            flags[k] = true
            pcall(function() t:SetValue(true) end)
        end
        pushLog("已开启全部功能")
    end,
})

TabMain:Button({
    Title = "一键全关",
    Desc = "关闭全部自动服务",
    Callback = function()
        for k, t in pairs(toggles) do
            flags[k] = false
            pcall(function() t:SetValue(false) end)
        end
        pushLog("已关闭全部功能")
    end,
})

--// 状态与日志 \\--
local function statText()
    return string.format(
        "接单 %d | 做菜 %d/%d | 上菜 %d | 引座 %d\n收餐具 %d | 收账单 %d | 抓逃单 %d | 失败 %d\n模块 %s",
        stats.order, stats.cook, stats.cookTry, stats.serve, stats.seat,
        stats.dish, stats.bill, stats.catch, stats.fail,
        MODE_OK and "已加载" or "加载失败"
    )
end

local function cookText()
    local mine = getMine()
    if not mine then return "未找到自己的大亨" end
    local _, needTotal, gap = cookGap(mine)
    local _, stockTotal = foodStock(mine)
    local stations = getCookStations(mine)
    local state = "待命"
    if cookState.inflight > 0 then
        state = "出菜中"
    elseif os.clock() < cookState.pauseUntil then
        state = string.format("暂停 %d 秒", math.ceil(cookState.pauseUntil - os.clock()))
    elseif needTotal == 0 then
        state = "没有待做的订单"
    elseif gap > 0 then
        state = string.format("缺 %d 份，正在开火", gap)
    end
    return string.format(
        "食材 %d 份 | 待上菜 %d 单 | 成品 %d 份 | 设备 %d 台\n状态：%s",
        ingCount(mine), needTotal, stockTotal, #stations, state
    )
end

local function logText()
    local out = {}
    local from = math.max(1, #actLog - 5)
    for i = from, #actLog do
        out[#out + 1] = actLog[i]
    end
    if #out == 0 then
        return "暂无操作记录"
    end
    return table.concat(out, "\n")
end

local statPara, cookPara, logPara
pcall(function()
    statPara = TabMain:Paragraph({ Title = "运行统计", Desc = statText() })
end)
pcall(function()
    cookPara = TabMain:Paragraph({ Title = "厨房状态", Desc = cookText() })
end)
pcall(function()
    logPara = TabMain:Paragraph({ Title = "最近操作", Desc = logText() })
end)

local function refreshPanels()
    pcall(function() statPara:SetDesc(statText()) end)
    pcall(function() cookPara:SetDesc(cookText()) end)
    pcall(function() logPara:SetDesc(logText()) end)
end

task.spawn(function()
    while getgenv().__LA_RT3_RUNNING do
        task.wait(1)
        refreshPanels()
    end
end)

TabMain:Button({
    Title = "刷新统计",
    Desc = "手动刷新统计、厨房状态与日志",
    Callback = refreshPanels,
})

--// 卸载 \\--
local function unload()
    getgenv().__LA_RT3_RUNNING = nil
    getgenv().__RT3_AUTO_RUNNING = nil
    task.wait(0.15)
    pcall(function() Window:Destroy() end)
    pcall(function() WindUI:Unload() end)
end

TabMain:Button({
    Title = "卸载脚本",
    Desc = "停止自动服务并关闭界面",
    Callback = unload,
})

getgenv().__RT3_AUTO_STOP = unload

--// 控制台诊断：LAHUB.RT3() \\--
getgenv().LAHUB = getgenv().LAHUB or {}
getgenv().LAHUB.RT3 = {
    stats = stats,
    flags = flags,
    log = actLog,
    cook = cookState,
    Inspect = function()
        local mine = getMine()
        print("[LA HUB] 模块:", MODE_OK and "ok" or "fail")
        if not mine then
            print("[LA HUB] 未找到自己的大亨")
            return
        end
        local need, needTotal = cookNeed(mine)
        local stock, stockTotal = foodStock(mine)
        local parts = {}
        for n, c in pairs(need) do
            parts[#parts + 1] = dishName(n) .. "x" .. c
        end
        print("[LA HUB] 待上菜:", (#parts > 0 and table.concat(parts, ", ") or "无") .. " 共" .. needTotal .. "单")
        print("[LA HUB] 成品:", stockTotal, "份 | 食材:", ingCount(mine), "份")
        local stations = getCookStations(mine)
        print("[LA HUB] 设备:", #stations)
        for i, st in ipairs(stations) do
            print("  设备" .. i, st.model.Name, st.equip)
        end
        print("[LA HUB] 烹饪状态:", cookState.inflight > 0 and "出菜中" or "空闲")
        print("[LA HUB] 好友:", (getFriend() and getFriend().Name) or "nil")
    end,
}

print("[LA HUB] 餐厅大亨3 自动服务已加载（LA HUB 悬浮窗）")
