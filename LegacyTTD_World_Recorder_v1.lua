-- Legacy TTD world-space observation recorder v1.
-- For authorized test sessions. Records replicated state only, not commands.
-- No remotes, hooks, virtual input, camera manipulation or code downloads.
local Players=game:GetService("Players")
local HttpService=game:GetService("HttpService")
local player=Players.LocalPlayer
if not player then warn("[REC] LocalPlayer unavailable") return end
local pg=player:WaitForChild("PlayerGui",15)
if not pg then warn("[REC] PlayerGui unavailable") return end
local GUI_NAME="LegacyTTDWorldRecorderV1"
if pg:FindFirstChild(GUI_NAME) then warn("[REC] Recorder already open") return end
local POLL=0.15
local FILE="LegacyTTD_Macro.json"
local writer=type(writefile)=="function" and writefile or nil
local clipboard=type(setclipboard)=="function" and setclipboard
    or type(toclipboard)=="function" and toclipboard
    or type(set_clipboard)=="function" and set_clipboard or nil
local running,started=false,false
local startTime,lastSave,lastSample,lastWave,waveStart,lastCash
local records,actions,notes,baseline={}, {}, {}, {}
local seen=setmetatable({}, {__mode="k"})
local nextId,sampleId,returns=0,0,0
local status,count,startButton
local function say(s)
    print("[REC] "..tostring(s))
    if status then status.Text=tostring(s) end
end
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
local function cashValue()
    local match=pg:FindFirstChild("Match")
    local money=match and match:FindFirstChild("MoneyFrame")
    local value=money and money:FindFirstChild("GameMoney")
    if value and (value:IsA("TextLabel") or value:IsA("TextButton")) then
        return value.Text:gsub("[\r\n]", " ")
    end
    return "?"
end

local function money()
    local text=cashValue():gsub("[%s,$]", "")
    if text:match("^%d+$") then return tonumber(text) end
end
local function wave()
    local match=pg:FindFirstChild("Match")
    if not match then return nil end
    local found
    for _,n in ipairs(match:GetDescendants()) do
        if (n:IsA("TextLabel") or n:IsA("TextButton")) and visible(n) then
            local name=norm(n.Name)
            if name=="wave" or name=="wavetext" or name=="wavelabel" or name=="wavenumber" or name=="currentwave" then
                local text=n.Text:lower()
                local v=tonumber(text:match("^%s*wave%s*:?%s*(%d+)") or text:match("^%s*(%d+)%s*/%s*%d+%s*$") or text:match("^%s*(%d+)%s*$"))
                if v then
                    if found and found~=v then return nil end
                    found=v
                end
            end
        end
    end
    return found
end
local function xyz(p) return p and {p.X,p.Y,p.Z} or nil end
local function updateCount()
    if count then count.Text=string.format("Actions: %d | Tracks: %d",#actions,nextId) end
end
local function snapshot()
    local units={}
    for _,rec in ipairs(records) do
        units[#units+1]={Key=rec.key,Name=rec.name,Pos=xyz(rec.position),LastLevel=rec.lv,WasBaseline=rec.baseline,CurrentlyObserved=rec.active~=nil}
    end
    return {Version=1,Format="LegacyTTDWorldObservation",PlaceId=game.PlaceId,GameId=game.GameId,
        RecordedSeconds=startTime and (lastSample or os.clock())-startTime or 0,
        PollSeconds=POLL,Complete=started and not running,Actions=actions,Units=units,Baseline=baseline,Notes=notes,
        Limitations={"Only client-observed changes; not exact user input or server commands.","Record in solo: ownership is not verified.","Disappearance is not a sale.","Cost and wave timing are observations, not guaranteed game values.","Actions in the same sample have uncertain ordering."}}
end
local function export()
    local ok,json=pcall(function() return HttpService:JSONEncode(snapshot()) end)
    if not ok then say("JSON error: "..tostring(json)) return nil end
    return json
end
local function save(quiet)
    if not started then return false end
    local json=export()
    if not json then return false end
    if not writer then if not quiet then say("No TXT access; use COPY JSON") end return false end
    local ok,err=pcall(writer,FILE,json)
    if not ok then say("Save error: "..tostring(err)) else if not quiet then say("Saved "..FILE) end end
    return ok
end
local function note(kind,rec,at,detail)
    notes[#notes+1]={Kind=kind,Key=rec and rec.key,Time=at-startTime,Detail=detail}
end
local function action(kind,rec,p,lv,old,at,w,cashNow,gap,identity)
    local a={Kind=kind,Key=rec.key,Name=rec.name,Pos=xyz(p),Time=at-startTime,Sample=sampleId,
        Wave=w,WaveTime=w and waveStart and at-waveStart or nil,WaveTimeEstimated=true,
        CashAfter=cashNow,Level=lv,FromLevel=old,SampleGap=gap,Identity=identity}
    actions[#actions+1]=a
    print(string.format("[REC %.2f] %s %s %s Lv=%s",a.Time,kind,rec.key,rec.name,tostring(lv or "?")))
    if kind=="Place" then rec.place=a end
    return a
end
local function readLevel(rec,lv,p,at,w,cashNow,gap,identity)
    if not lv or rec.lv==lv then return end
    local old=rec.lv
    rec.lv=lv
    if not old then
        -- First visible level is not proof of an upgrade.
        if rec.place then rec.place.FirstObservedLevel=lv end
        if lv~=1 then note("LEVEL_FIRST_SEEN",rec,at,"Initial level was unknown; no upgrade inferred") end
    elseif lv>old then
        action("Upgrade",rec,p,lv,old,at,w,cashNow,gap,identity)
        if lv-old>1 then note("LEVEL_JUMP",rec,at,"Intermediate actions may be missing") end
    else
        note("LEVEL_DECREASE",rec,at,"Identity or replication uncertain")
    end
end
local function scan(isBaseline)
    local root=workspace:FindFirstChild("Troops")
    if not root then return false end
    local at=os.clock()
    local gap=lastSample and at-lastSample or 0
    lastSample=at
    sampleId=sampleId+1
    local w,cashNow=wave(),money()
    if w~=lastWave then waveStart=w and at or nil; lastWave=w end
    local firstAction=#actions+1
    local live,pending={},{}
    for _,m in ipairs(root:GetChildren()) do if m:IsA("Model") then live[m]=true end end
    for _,rec in ipairs(records) do
        if rec.active and not live[rec.active] then rec.active=nil; rec.missingAt=at end
    end
    -- Keep identities of returning instances; never treat missing models as sales.
    for _,m in ipairs(root:GetChildren()) do
        if live[m] then
            local p,lv=pos(m),level(m)
            local rec=seen[m]
            if rec and (not rec.active or rec.active==m) and rec.name==m.Name then
                if not rec.active then returns=returns+1 end
                rec.active=m; rec.position=p or rec.position
                if not isBaseline then readLevel(rec,lv,rec.position,at,w,cashNow,gap,"same_instance") end
            elseif p then
                pending[#pending+1]={model=m,p=p,lv=lv}
            else
                note("POSITION_UNAVAILABLE",nil,at,m.Name)
            end
        end
    end
    local claims={}
    for _,item in ipairs(pending) do
        item.matches={}
        for _,rec in ipairs(records) do
            if not rec.active and rec.name==item.model.Name and rec.position and (rec.position-item.p).Magnitude<=0.15
                and (not item.lv or not rec.lv or item.lv>=rec.lv) then
                item.matches[#item.matches+1]=rec
            end
        end
        if #item.matches==1 then local rec=item.matches[1]; claims[rec]=(claims[rec] or 0)+1 end
    end
    for _,item in ipairs(pending) do
        local m,p,lv=item.model,item.p,item.lv
        local rec=item.matches[1]
        if #item.matches==1 and claims[rec]==1 and not rec.active then
            returns=returns+1
            note("POSITION_MATCH",rec,at,"Heuristic replacement; identity not proven")
            readLevel(rec,lv,p,at,w,cashNow,gap,"position_heuristic")
        else
            nextId=nextId+1
            rec={key="T"..nextId,name=m.Name,position=p,lv=lv,baseline=isBaseline}
            records[#records+1]=rec
            if isBaseline then
                baseline[#baseline+1]={Key=rec.key,Name=rec.name,Pos=xyz(p),Level=lv}
            else
                local a=action("Place",rec,p,lv,nil,at,w,cashNow,gap,#item.matches>0 and "ambiguous" or "new_track")
                local ok,pivot=pcall(function() return {m:GetPivot():GetComponents()} end)
                if ok then a.Pivot=pivot end
                if #item.matches>0 or (lv and lv>1) then note("PLACE_UNCERTAIN",rec,at,"New track may be an existing unit") end
            end
        end
        rec.active=m; rec.position=p; seen[m]=rec
    end
    -- Cash deltas are evidence, not definitive prices; never split a combined debit.
    if cashNow and lastCash and cashNow<lastCash then
        local debit=lastCash-cashNow
        if #actions==firstAction then
            actions[firstAction].ObservedDebit=debit
            actions[firstAction].CashBefore=lastCash
        else
            notes[#notes+1]={Kind="UNASSIGNED_DEBIT",Time=at-startTime,Amount=debit,Sample=sampleId}
        end
    end
    lastCash=cashNow
    updateCount()
    return true
end
local function start()
    if started then say("Already recorded; copy JSON or rejoin to reset") return end
    if not workspace:FindFirstChild("Troops") then say("Enter a match first") return end
    startTime=os.clock(); started=true; running=true
    local ok,err=pcall(scan,true)
    if not ok or not err then started=false; running=false; say("Baseline failed: "..tostring(err)); return end
    lastSave=os.clock()
    startButton.Text="STOP + SAVE"
    say(#baseline>0 and "Recording; existing units excluded" or "Recording: play normally")
    task.spawn(function()
        local errors=0
        while running do
            task.wait(POLL)
            if not running then break end
            local ok,why=pcall(scan,false)
            if not ok then errors=errors+1; note("SCAN_ERROR",nil,os.clock(),tostring(why)) end
            if os.clock()-lastSave>=3 then save(true); lastSave=os.clock() end
            if errors>=5 then running=false; note("STOP_ERRORS",nil,os.clock(),"Repeated scan errors") end
        end
        save(true)
        startButton.Text="RECORDING DONE"
        updateCount()
    end)
end
local gui=Instance.new("ScreenGui")
gui.Name=GUI_NAME; gui.ResetOnSpawn=false; gui.DisplayOrder=100
local frame=Instance.new("Frame")
frame.AnchorPoint=Vector2.new(1,0); frame.Position=UDim2.new(1,-10,0,10)
frame.Size=UDim2.fromOffset(224,146); frame.BackgroundColor3=Color3.fromRGB(25,27,36); frame.BorderSizePixel=0; frame.Parent=gui
local function label(y,h,text)
    local n=Instance.new("TextLabel"); n.Position=UDim2.fromOffset(5,y); n.Size=UDim2.new(1,-10,0,h)
    n.Text=text; n.TextColor3=Color3.fromRGB(230,235,245); n.BackgroundTransparency=1; n.TextSize=12; n.TextWrapped=true; n.Parent=frame; return n
end
local function button(y,text,callback)
    local b=Instance.new("TextButton"); b.Position=UDim2.fromOffset(5,y); b.Size=UDim2.new(1,-10,0,35)
    b.Text=text; b.Font=Enum.Font.GothamBold; b.TextSize=14; b.BackgroundColor3=Color3.fromRGB(79,70,170); b.TextColor3=Color3.new(1,1,1); b.Parent=frame
    b.Activated:Connect(callback); return b
end
label(2,18,"WORLD RECORDER v1")
startButton=button(22,"START RECORDING",function()
    if running then running=false; startButton.Text="RECORDING DONE"; save(false); updateCount() else start() end
end)
button(60,"COPY JSON",function()
    if not started then say("Start recording first") return end
    local json=export(); if not json then return end
    local ok=clipboard and pcall(clipboard,json)
    local saved=save(true)
    say(ok and "JSON copied!" or (saved and "Saved JSON file" or "Clipboard/file unavailable"))
end)
count=label(98,18,"Actions: 0 | Tracks: 0")
status=label(117,26,"Start in solo before placing units")
gui.Parent=pg
print("[REC] READY | START RECORDING before first placement | COPY JSON after STOP | output="..FILE)
