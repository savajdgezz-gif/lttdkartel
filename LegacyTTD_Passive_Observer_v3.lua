-- Legacy TTD passive observer v3. Read-only, client-visible state only.
-- Run in an authorized test session. No remote calls, hooks or synthetic input.
local Players = game:GetService("Players")
local player = Players.LocalPlayer
if not player then warn("[OBS] LocalPlayer unavailable") return end
local pg = player:WaitForChild("PlayerGui", 15)
if not pg then warn("[OBS] PlayerGui unavailable") return end
local DURATION, POLL, MAX_LINES = 1200, 0.15, 3000
local start, lines = os.clock(), 0
local LOG_FILE = "LegacyTTD_Logs.txt"
local SAVE_INTERVAL = 3
local history = {}
local savedCount = 0
local saveStatus = "TXT: pending"
local statusLabel, countLabel
local writer = type(writefile) == "function" and writefile or nil
local appender = type(appendfile) == "function" and appendfile or nil
local clipboard = type(setclipboard) == "function" and setclipboard
    or type(toclipboard) == "function" and toclipboard
    or type(set_clipboard) == "function" and set_clipboard or nil
local function refreshStatus()
    if countLabel then countLabel.Text = tostring(#history).." lines | "..saveStatus end
end
local function log(tag, msg, force)
    if not force and lines >= MAX_LINES then return end
    if not force then lines = lines + 1 end
    local line = string.format("[OBS %.2f] %s | %s", os.clock()-start, tag, tostring(msg))
    history[#history+1] = line
    print(line)
end
local function allText()
    return table.concat(history, "\n").."\n"
end
local function saveLogs()
    if not writer then
        saveStatus = "TXT unavailable"
        refreshStatus()
        return false
    end
    local target = #history
    if savedCount == target and target > 0 then return true end
    local ok, err
    if savedCount > 0 and appender then
        local batch = {}
        for i = savedCount+1, target do batch[#batch+1] = history[i] end
        ok, err = pcall(appender, LOG_FILE, table.concat(batch,"\n").."\n")
        -- If append fails, rewrite the complete snapshot instead.
        if not ok then appender = nil end
    end
    if not ok then ok, err = pcall(writer, LOG_FILE, allText()) end
    if ok then
        savedCount = target
        saveStatus = "TXT saved"
    else
        saveStatus = "TXT error"
        warn("[OBS] Could not save "..LOG_FILE..": "..tostring(err))
    end
    refreshStatus()
    return ok
end
local function makePanel()
    local old = pg:FindFirstChild("LegacyTTDObserverV3") or pg:FindFirstChild("LegacyTTDObserverV2")
    if old then return false end
    local gui = Instance.new("ScreenGui")
    gui.Name = "LegacyTTDObserverV3"
    gui.ResetOnSpawn = false
    gui.DisplayOrder = 100
    local panel = Instance.new("Frame")
    panel.Name = "LogPanel"
    panel.AnchorPoint = Vector2.new(1,0)
    panel.Position = UDim2.new(1,-10,0,10)
    panel.Size = UDim2.fromOffset(214,92)
    panel.BackgroundColor3 = Color3.fromRGB(25,27,36)
    panel.BorderSizePixel = 0
    panel.Parent = gui
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0,8)
    corner.Parent = panel
    local button = Instance.new("TextButton")
    button.Name = "CopyAllLogs"
    button.Position = UDim2.fromOffset(6,6)
    button.Size = UDim2.new(1,-12,0,40)
    button.BackgroundColor3 = Color3.fromRGB(79,70,170)
    button.TextColor3 = Color3.fromRGB(255,255,255)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    button.Text = "COPY ALL LOGS"
    button.Parent = panel
    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0,6)
    bc.Parent = button
    countLabel = Instance.new("TextLabel")
    countLabel.BackgroundTransparency = 1
    countLabel.Position = UDim2.fromOffset(4,48)
    countLabel.Size = UDim2.new(1,-8,0,18)
    countLabel.TextColor3 = Color3.fromRGB(210,215,230)
    countLabel.TextSize = 12
    countLabel.Parent = panel
    statusLabel = Instance.new("TextLabel")
    statusLabel.BackgroundTransparency = 1
    statusLabel.Position = UDim2.fromOffset(4,67)
    statusLabel.Size = UDim2.new(1,-8,0,18)
    statusLabel.TextColor3 = Color3.fromRGB(185,230,200)
    statusLabel.TextSize = 11
    statusLabel.Text = "Legacy Observer v3"
    statusLabel.Parent = panel
    button.Activated:Connect(function()
        local ok = clipboard and pcall(clipboard,allText())
        local saved = saveLogs()
        if ok then
            statusLabel.Text = "Copied "..#history.." lines!"
        elseif saved then
            statusLabel.Text = "No clipboard; TXT saved"
        else
            statusLabel.Text = "Copy failed; use Console"
        end
    end)
    gui.Parent = pg
    refreshStatus()
    return true
end
-- Avoid two panels/loggers in the same PlayerGui when re-executed.
if pg:FindFirstChild("LegacyTTDObserverV3") or pg:FindFirstChild("LegacyTTDObserverV2") then
    warn("[OBS] Observer v3 panel already exists; use its COPY ALL LOGS button")
    return
end
local panelOK, panelResult = pcall(makePanel)
if not panelOK then warn("[OBS] Copy panel unavailable: "..tostring(panelResult)) end
local function norm(s) return tostring(s or ""):lower():gsub("[^%w]", "") end
local function visible(obj)
    if not obj or not obj:IsDescendantOf(pg) then return false end
    local n = obj
    while n and n ~= pg do
        if n:IsA("GuiObject") and not n.Visible then return false end
        if n:IsA("LayerCollector") and not n.Enabled then return false end
        n = n.Parent
    end
    return true
end
local function vector(v)
    if not v then return "?" end
    return string.format("(%.2f,%.2f,%.2f)", v.X,v.Y,v.Z)
end
local function pos(model)
    local ok,p = pcall(function() return model:GetPivot().Position end)
    return ok and p or nil
end
local function level(model)
    for _,key in ipairs({"Level","level","UpgradeLevel","upgradeLevel"}) do
        local v = tonumber(model:GetAttribute(key))
        if v then return v end
    end
    for _,n in ipairs(model:GetDescendants()) do
        if n:IsA("IntValue") or n:IsA("NumberValue") then
            local key=norm(n.Name)
            if key=="level" or key=="upgradelevel" then return tonumber(n.Value) end
        elseif n:IsA("TextLabel") then
            local v=n.Text:lower():match("level%s*:?%s*(%d+)")
            if v then return tonumber(v) end
        end
    end
end
local function cameraState()
    local c=workspace.CurrentCamera
    return c and c.CFrame or nil
end
local function cameraText()
    local c=cameraState()
    if not c then return "camera=?" end
    return "camera="..vector(c.Position).." look="..vector(c.LookVector)
end
local function cashValue()
    local match=pg:FindFirstChild("Match")
    local money=match and match:FindFirstChild("MoneyFrame")
    local value=money and money:FindFirstChild("GameMoney")
    if value and (value:IsA("TextLabel") or value:IsA("TextButton")) then
        return value.Text:gsub("[\r\n]", " ")
    end
    return "?"
end
local function menuState()
    local match=pg:FindFirstChild("Match")
    local root=match and match:FindFirstChild("InspectMenu", true)
    if not root or not visible(root) then return "closed" end
    local texts={}
    for _,n in ipairs(root:GetDescendants()) do
        if (n:IsA("TextLabel") or n:IsA("TextButton")) and visible(n) then
            local s=n.Text:gsub("[\r\n]", " ")
            if #s>0 and #s<=100 then
                texts[#texts+1]=n.Name.."="..s
                if #texts>=16 then break end
            end
        end
    end
    local button=root:FindFirstChild("UpgradeButton",true)
    return "open upgradeVisible="..tostring(button~=nil and visible(button)).." | "..table.concat(texts,"; ")
end
-- Stable observation tracks, not authoritative server identities.
local troopSeen=setmetatable({}, {__mode="k"})
local records, previewSeen={},{}
local nextId, returns, upgrades=0,0,0
local currentCash, currentMenu="?","closed"
local lastCash, lastMenu, lastCamera, lastCameraAt=nil,nil,nil,0
local lastUpgradeAt, lastSampleAt
local sampleAt, sampleGap=0,0
local POSITION_TOLERANCE=0.15
local function detail()
    return "cash="..currentCash.." | inspect="..(currentMenu=="closed" and "closed" or "open").." | "..cameraText()
end
local function elapsed(t)
    return t and string.format("%.3fs",sampleAt-t) or "n/a"
end
local function observeLevel(rec,lv,p)
    if not lv or lv==rec.lv then return end
    local old=rec.lv
    rec.lv=lv
    local suffix=" | pos="..vector(p).." | "..detail()
    if not old then
        log("LEVEL_DISCOVERED", "#"..rec.id.." "..rec.name.." ? -> "..lv..suffix)
    elseif lv>old then
        upgrades=upgrades+1
        log("LEVEL_CHANGE", "#"..rec.id.." "..rec.name.." "..old.." -> "..lv
            .." | sameUnitInterval="..elapsed(rec.lastUpgradeAt)
            .." | globalInterval="..elapsed(lastUpgradeAt)
            .." | sincePreviousLevelSample="..elapsed(rec.lastLevelAt)
            .." | scanGap="..string.format("%.3fs",sampleGap)..suffix)
        rec.lastUpgradeAt=sampleAt
        lastUpgradeAt=sampleAt
    else
        log("LEVEL_DECREASE_OBSERVED", "#"..rec.id.." "..rec.name.." "..old.." -> "..lv
            .." | identity or replication uncertain"..suffix)
    end
end
local function scanTroops(baseline)
    local root=workspace:FindFirstChild("Troops")
    if not root then return end
    local live, models={},{}
    for _,m in ipairs(root:GetChildren()) do
        if m:IsA("Model") then live[m]=true; models[#models+1]=m end
    end
    -- Mark absent instances before matching replacements.
    for _,rec in ipairs(records) do
        if rec.active and not live[rec.active] then
            rec.active=nil
            rec.missingAt=sampleAt
            log("TROOP_NOT_VISIBLE", "#"..rec.id.." "..rec.name.." lastLv="..tostring(rec.lv or "?").." | not proof of destruction")
        end
    end
    local pending={}
    for _,m in ipairs(models) do
        local p,lv=pos(m),level(m)
        local rec=troopSeen[m]
        if rec and (not rec.active or rec.active==m) and rec.name==m.Name then
            if not rec.active then
                returns=returns+1
                log("TROOP_RETURNED", "#"..rec.id.." "..rec.name.." | match=same_instance | absent="..elapsed(rec.missingAt).." | pos="..vector(p).." | Lv="..tostring(lv or "?"))
            end
            rec.active=m
            rec.position=p or rec.position
            observeLevel(rec,lv,p)
            if lv then rec.lastLevelAt=sampleAt end
        else
            pending[#pending+1]={m=m,p=p,lv=lv}
        end
    end
    -- Match a replacement only if one missing track and one new model agree.
    local claims={}
    for _,item in ipairs(pending) do
        local matches={}
        if item.p then
            for _,rec in ipairs(records) do
                if not rec.active and rec.name==item.m.Name and rec.position
                    and (rec.position-item.p).Magnitude<=POSITION_TOLERANCE
                    and (not item.lv or not rec.lv or item.lv>=rec.lv) then
                    matches[#matches+1]=rec
                end
            end
        end
        item.matches=matches
        if #matches==1 then
            local rec=matches[1]
            claims[rec]=(claims[rec] or 0)+1
        end
    end
    for _,item in ipairs(pending) do
        local m,p,lv=item.m,item.p,item.lv
        local rec=item.matches[1]
        if #item.matches==1 and claims[rec]==1 and not rec.active then
            returns=returns+1
            log("TROOP_RETURNED", "#"..rec.id.." "..rec.name.." | match=position_heuristic | absent="..elapsed(rec.missingAt).." | pos="..vector(p).." | Lv="..tostring(lv or "?").." | identity not proven")
            observeLevel(rec,lv,p)
        else
            nextId=nextId+1
            rec={id=nextId,lv=lv,position=p,name=m.Name}
            records[#records+1]=rec
            log(baseline and "TROOP_BASELINE" or "TROOP_APPEARED", "#"..rec.id.." "..m.Name.." pos="..vector(p).." Lv="..tostring(lv or "?").." | "..detail().." | identity="..(#item.matches>0 and "ambiguous" or "new_track"))
        end
        rec.active=m
        rec.position=p or rec.position
        if lv then rec.lastLevelAt=sampleAt end
        troopSeen[m]=rec
    end
end
local function scanPreviews(baseline)
    local root=workspace:FindFirstChild("PlacingModels")
    local live={}
    if root then
        for _,m in ipairs(root:GetChildren()) do
            if m:IsA("Model") then
                live[m]=true
                if not previewSeen[m] then
                    previewSeen[m]={at=os.clock(),name=m.Name}
                    log(baseline and "PREVIEW_BASELINE" or "PREVIEW_APPEARED",m.Name.." pos="..vector(pos(m)).." | "..detail())
                end
            end
        end
    end
    for m,rec in pairs(previewSeen) do
        if not live[m] then
            log("PREVIEW_NO_LONGER_VISIBLE",rec.name.." duration="..string.format("%.2fs",os.clock()-rec.at).." | "..detail())
            previewSeen[m]=nil
        end
    end
end
local incomeSum,incomeCount,incomeStart,incomeEnd=0,0,nil,nil
local function flushIncome()
    if incomeCount==0 then return end
    log("CASH_INCOME_SUMMARY", "+"..incomeSum.." | changes="..incomeCount.." | from="..string.format("%.3f",incomeStart-start).."s | to="..string.format("%.3f",incomeEnd-start).."s")
    incomeSum,incomeCount,incomeStart,incomeEnd=0,0,nil,nil
end
local function cashNumber(text)
    if not text then return nil end
    local clean=text:gsub("[%s,$]", "")
    if clean:match("^%d+$") then return tonumber(clean) end
    return nil
end
local function sample(baseline)
    sampleAt=os.clock()
    sampleGap=lastSampleAt and sampleAt-lastSampleAt or 0
    lastSampleAt=sampleAt
    currentCash=cashValue()
    currentMenu=menuState()
    if currentCash~=lastCash then
        local before,after=cashNumber(lastCash),cashNumber(currentCash)
        local delta=before and after and after-before
        if delta and delta>0 and delta<100 then
            incomeStart=incomeStart or sampleAt
            incomeEnd=sampleAt
            incomeCount=incomeCount+1
            incomeSum=incomeSum+delta
        else
            flushIncome()
            local tag=delta and (delta<0 and "CASH_SPEND" or "CASH_INCOME") or "CASH"
            log(tag,tostring(lastCash or "?").." -> "..currentCash..(delta and " | delta="..delta or ""))
        end
        lastCash=currentCash
    end
    if incomeStart and sampleAt-incomeStart>=5 then flushIncome() end
    if currentMenu~=lastMenu then
        log("INSPECT",currentMenu)
        lastMenu=currentMenu
    end
    scanPreviews(baseline)
    scanTroops(baseline)
    local c=cameraState()
    if c and (not lastCamera or (os.clock()-lastCameraAt>=0.75 and ((c.Position-lastCamera.Position).Magnitude>=1.5 or c.LookVector:Dot(lastCamera.LookVector)<0.995))) then
        log("CAMERA",cameraText())
        lastCamera,lastCameraAt=c,os.clock()
    end
end
log("READY", "PASSIVE OBSERVER v3 | poll=0.15s | max=1200s | no input/remotes/hooks | TXT + clipboard")
log("LIMITS", "client visibility only; intervals are sample times, not action latency; position matching is heuristic; small cash gains grouped")
local ok,err=pcall(sample,true)
if not ok then log("ERROR",err) end
log("OUTPUT", "file="..LOG_FILE.." | writefile="..tostring(writer~=nil).." | clipboard="..tostring(clipboard~=nil))
saveLogs()
-- Background sampling only inside the running Roblox client; no game modifications.
task.spawn(function()
    local errors=0
    local lastSave=os.clock()
    while os.clock()-start<DURATION and lines<MAX_LINES do
        task.wait(POLL)
        local success,why=pcall(sample,false)
        if os.clock()-lastSave>=SAVE_INTERVAL then
            saveLogs()
            lastSave=os.clock()
        end
        if not success then
            errors=errors+1
            log("SAMPLE_ERROR",why)
            if errors>=5 then break end
        end
    end
    flushIncome()
    log("STOP", string.format("lines=%d | tracks=%d | returns=%d | observed level increases=%d",lines,nextId,returns,upgrades), true)
    saveLogs()
    if statusLabel then statusLabel.Text = "Stopped; logs ready" end
end)
