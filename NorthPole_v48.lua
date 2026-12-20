local FARM=[========[-- NORTHPOLE v48 | AUTO SKIP + PLAY AGAIN
-- Wait 30 seconds from the first match HUD before checking Auto Skip.
-- The countdown never blocks placements. Only a confirmed RED permits a press.
-- Recheck the exact button before each press and wait for observed green.
-- The status below STOP reports the observed state or the pending input.
-- Viewport input is verified against the live inset, clipped hit stack and camera.
-- STOP restores the captured Roblox controls. No permanent autorun files.
-- Temporary upgrade failures enter a round-local recovery queue; other units keep progressing.
-- Temporary missing/sleeping models wait without spending retry budget.
-- Explicit sleeping flags only; temporary visibility is not proof of sleep.
-- Default slots auto-arm; valid saved custom slots override defaults.
-- Match readiness, verified balances and unit levels drive every purchase.
-- Delays below only pace input, confirmation, diagnostics and error recovery.
-- T7 Lv3 before T6 Lv6, T9 Lv3 before T6 Lv7. Keep every recorded UTC dependency.
-- Clear stale menus on verified empty ground. A transient missing farm can
-- rejoin its original queue before the T7 Lv4 -> T9 Lv3 spending lock.
-- No guessed server commands, no hooks, no recorded screen pixels.
-- Use only where automation is permitted. Not tested in Roblox/Delta.
-- Record contains no slots, no ground surface ray and no map label.
-- Verify saved slots and recorded map before executing. SOLO only.
local setSessionResume,transitionBusy,Input = ...
local HttpService=game:GetService("HttpService")
local actions=HttpService:JSONDecode([==[[{"Kind":"Place","Key":"T1","Name":"PumpkinFarmer","Pos":[-75.27851867675781,13.128976821899414,-320.2524108886719],"CostEstimate":200,"Pivot":[-75.27851867675781,13.128976821899414,-320.2524108886719,1,0,0,0,1,0,0,0,1]},{"Kind":"Place","Key":"T2","Name":"PumpkinFarmer","Pos":[-76.10868835449219,13.128969192504883,-335.82598876953125],"CostEstimate":200,"Pivot":[-76.10868835449219,13.128969192504883,-335.82598876953125,1,0,0,0,1,0,0,0,1]},{"Kind":"Place","Key":"T3","Name":"PumpkinFarmer","Pos":[-60.9339714050293,13.128976821899414,-233.85629272460938],"CostEstimate":200,"Pivot":[-60.9339714050293,13.128976821899414,-233.85629272460938,1,0,0,0,1,0,0,0,1]},{"Kind":"Place","Key":"T4","Name":"PumpkinFarmer","Pos":[-43.29868698120117,13.128973007202148,-184.49716186523438],"CostEstimate":200,"Pivot":[-43.29868698120117,13.128973007202148,-184.49716186523438,1,0,0,0,1,0,0,0,1]},{"Kind":"Place","Key":"T5","Name":"PumpkinFarmer","Pos":[-57.15621566772461,13.128976821899414,-302.3467102050781],"CostEstimate":200,"Pivot":[-57.15621566772461,13.128976821899414,-302.3467102050781,1,0,0,0,1,0,0,0,1]},{"Kind":"Place","Key":"T6","Name":"ScientistTVMan","Pos":[-110.73404693603516,13.39871883392334,-299.9179992675781],"CostEstimate":200,"Pivot":[-110.73404693603516,13.39871883392334,-299.9179992675781,1,0,0,0,1,0,0,0,1]},{"Kind":"Upgrade","Key":"T6","Name":"ScientistTVMan","Pos":[-110.73404693603516,13.39871883392334,-299.9179992675781],"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T1","Name":"PumpkinFarmer","Pos":[-75.27851867675781,13.128976821899414,-320.2524108886719],"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T2","Name":"PumpkinFarmer","Pos":[-76.10868835449219,13.128969192504883,-335.82598876953125],"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T5","Name":"PumpkinFarmer","Pos":[-57.15621566772461,13.128976821899414,-302.3467102050781],"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T3","Name":"PumpkinFarmer","Pos":[-60.9339714050293,13.128976821899414,-233.85629272460938],"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T4","Name":"PumpkinFarmer","Pos":[-43.29868698120117,13.128973007202148,-184.49716186523438],"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T6","Name":"ScientistTVMan","Pos":[-110.73404693603516,13.39871883392334,-299.9179992675781],"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T1","Name":"PumpkinFarmer","Pos":[-75.27851867675781,13.128976821899414,-320.2524108886719],"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T2","Name":"PumpkinFarmer","Pos":[-76.10868835449219,13.128969192504883,-335.82598876953125],"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T5","Name":"PumpkinFarmer","Pos":[-57.15621566772461,13.128976821899414,-302.3467102050781],"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T3","Name":"PumpkinFarmer","Pos":[-60.9339714050293,13.128976821899414,-233.85629272460938],"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T4","Name":"PumpkinFarmer","Pos":[-43.29868698120117,13.128973007202148,-184.49716186523438],"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T6","Name":"ScientistTVMan","Pos":[-110.73404693603516,13.39871883392334,-299.9179992675781],"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T1","Name":"PumpkinFarmer","Pos":[-75.27851867675781,13.128976821899414,-320.2524108886719],"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T6","Name":"ScientistTVMan","Pos":[-110.73404693603516,13.39871883392334,-299.9179992675781],"FromLevel":4,"Level":5},{"Kind":"Upgrade","Key":"T1","Name":"PumpkinFarmer","Pos":[-75.27851867675781,13.128976821899414,-320.2524108886719],"FromLevel":4,"Level":5},{"Kind":"Upgrade","Key":"T2","Name":"PumpkinFarmer","Pos":[-76.10868835449219,13.128969192504883,-335.82598876953125],"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T5","Name":"PumpkinFarmer","Pos":[-57.15621566772461,13.128976821899414,-302.3467102050781],"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T2","Name":"PumpkinFarmer","Pos":[-76.10868835449219,13.128969192504883,-335.82598876953125],"FromLevel":4,"Level":5},{"Kind":"Upgrade","Key":"T6","Name":"ScientistTVMan","Pos":[-110.73404693603516,13.39871883392334,-299.9179992675781],"FromLevel":5,"Level":6},{"Kind":"Upgrade","Key":"T5","Name":"PumpkinFarmer","Pos":[-57.15621566772461,13.128976821899414,-302.3467102050781],"FromLevel":4,"Level":5},{"Kind":"Upgrade","Key":"T3","Name":"PumpkinFarmer","Pos":[-60.9339714050293,13.128976821899414,-233.85629272460938],"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T3","Name":"PumpkinFarmer","Pos":[-60.9339714050293,13.128976821899414,-233.85629272460938],"FromLevel":4,"Level":5},{"Kind":"Upgrade","Key":"T4","Name":"PumpkinFarmer","Pos":[-43.29868698120117,13.128973007202148,-184.49716186523438],"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T4","Name":"PumpkinFarmer","Pos":[-43.29868698120117,13.128973007202148,-184.49716186523438],"FromLevel":4,"Level":5},{"Kind":"Place","Key":"T7","Name":"UpgradedTitanCameraman","Pos":[-92.9710693359375,19.116941452026367,-278.9793395996094],"CostEstimate":1500,"Pivot":[-92.9710693359375,19.116941452026367,-278.9793395996094,1,0,0,0,1,0,0,0,1]},{"Kind":"Upgrade","Key":"T7","Name":"UpgradedTitanCameraman","Pos":[-92.9710693359375,19.116941452026367,-278.9793395996094],"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T7","Name":"UpgradedTitanCameraman","Pos":[-92.9710693359375,19.116941452026367,-278.9793395996094],"FromLevel":2,"Level":3},{"Kind":"Place","Key":"T8","Name":"MedicCameraman","Pos":[-89.4378662109375,13.127859115600586,-282.9404602050781],"CostEstimate":300,"Pivot":[-89.4378662109375,13.127859115600586,-282.9404602050781,1,0,0,0,1,0,0,0,1]},{"Kind":"Upgrade","Key":"T8","Name":"MedicCameraman","Pos":[-89.4378662109375,13.127859115600586,-282.9404602050781],"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T8","Name":"MedicCameraman","Pos":[-89.4378662109375,13.127859115600586,-282.9404602050781],"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T7","Name":"UpgradedTitanCameraman","Pos":[-92.9710693359375,19.116941452026367,-278.9793395996094],"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T7","Name":"UpgradedTitanCameraman","Pos":[-92.9710693359375,19.116941452026367,-278.9793395996094],"FromLevel":4,"Level":5},{"Kind":"Upgrade","Key":"T6","Name":"ScientistTVMan","Pos":[-110.73404693603516,13.39871883392334,-299.9179992675781],"FromLevel":6,"Level":7},{"Kind":"Upgrade","Key":"T7","Name":"UpgradedTitanCameraman","Pos":[-92.9710693359375,19.116941452026367,-278.9793395996094],"FromLevel":5,"Level":6},{"Kind":"Place","Key":"T9","Name":"UpgradedTitanCameraman","Pos":[-92.98621368408203,19.116939544677734,-294.22039794921875],"CostEstimate":1500,"Pivot":[-92.98621368408203,19.116939544677734,-294.22039794921875,1,0,0,0,1,0,0,0,1]},{"Kind":"Upgrade","Key":"T9","Name":"UpgradedTitanCameraman","Pos":[-92.98621368408203,19.116939544677734,-294.22039794921875],"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T9","Name":"UpgradedTitanCameraman","Pos":[-92.98621368408203,19.116939544677734,-294.22039794921875],"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T8","Name":"MedicCameraman","Pos":[-89.4378662109375,13.127859115600586,-282.9404602050781],"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T9","Name":"UpgradedTitanCameraman","Pos":[-92.98621368408203,19.116939544677734,-294.22039794921875],"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T9","Name":"UpgradedTitanCameraman","Pos":[-92.98621368408203,19.116939544677734,-294.22039794921875],"FromLevel":4,"Level":5},{"Kind":"Upgrade","Key":"T9","Name":"UpgradedTitanCameraman","Pos":[-92.98621368408203,19.116939544677734,-294.22039794921875],"FromLevel":5,"Level":6},{"Kind":"Place","Key":"T10","Name":"UpgradedTitanCameraman","Pos":[-89.57887268066406,19.116943359375,-307.957275390625],"CostEstimate":1500,"Pivot":[-89.57887268066406,19.116943359375,-307.957275390625,1,0,0,0,1,0,0,0,1]},{"Kind":"Upgrade","Key":"T10","Name":"UpgradedTitanCameraman","Pos":[-89.57887268066406,19.116943359375,-307.957275390625],"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T10","Name":"UpgradedTitanCameraman","Pos":[-89.57887268066406,19.116943359375,-307.957275390625],"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T10","Name":"UpgradedTitanCameraman","Pos":[-89.57887268066406,19.116943359375,-307.957275390625],"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T10","Name":"UpgradedTitanCameraman","Pos":[-89.57887268066406,19.116943359375,-307.957275390625],"FromLevel":4,"Level":5},{"Kind":"Upgrade","Key":"T10","Name":"UpgradedTitanCameraman","Pos":[-89.57887268066406,19.116943359375,-307.957275390625],"FromLevel":5,"Level":6},{"Kind":"Place","Key":"T11","Name":"MedicCameraman","Pos":[-86.55386352539062,13.127862930297852,-298.62677001953125],"CostEstimate":300,"Pivot":[-86.55386352539062,13.127862930297852,-298.62677001953125,1,0,0,0,1,0,0,0,1]},{"Kind":"Upgrade","Key":"T11","Name":"MedicCameraman","Pos":[-86.55386352539062,13.127862930297852,-298.62677001953125],"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T11","Name":"MedicCameraman","Pos":[-86.55386352539062,13.127862930297852,-298.62677001953125],"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T11","Name":"MedicCameraman","Pos":[-86.55386352539062,13.127862930297852,-298.62677001953125],"FromLevel":3,"Level":4},{"Kind":"Place","Key":"T12","Name":"UpgradedTitanCameraman","Pos":[-72.55491638183594,19.116943359375,-297.4478454589844],"CostEstimate":1500,"Pivot":[-72.55491638183594,19.116943359375,-297.4478454589844,1,0,0,0,1,0,0,0,1]},{"Kind":"Upgrade","Key":"T12","Name":"UpgradedTitanCameraman","Pos":[-72.55491638183594,19.116943359375,-297.4478454589844],"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T12","Name":"UpgradedTitanCameraman","Pos":[-72.55491638183594,19.116943359375,-297.4478454589844],"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T12","Name":"UpgradedTitanCameraman","Pos":[-72.55491638183594,19.116943359375,-297.4478454589844],"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T12","Name":"UpgradedTitanCameraman","Pos":[-72.55491638183594,19.116943359375,-297.4478454589844],"FromLevel":4,"Level":5},{"Kind":"Upgrade","Key":"T12","Name":"UpgradedTitanCameraman","Pos":[-72.55491638183594,19.116943359375,-297.4478454589844],"FromLevel":5,"Level":6},{"Kind":"Place","Key":"T13","Name":"UpgradedTitanCameraman","Pos":[-101.28736877441406,19.116943359375,-258.2791748046875],"CostEstimate":1500,"Pivot":[-101.28736877441406,19.116943359375,-258.2791748046875,1,0,0,0,1,0,0,0,1]},{"Kind":"Upgrade","Key":"T13","Name":"UpgradedTitanCameraman","Pos":[-101.28736877441406,19.116943359375,-258.2791748046875],"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T13","Name":"UpgradedTitanCameraman","Pos":[-101.28736877441406,19.116943359375,-258.2791748046875],"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T13","Name":"UpgradedTitanCameraman","Pos":[-101.28736877441406,19.116943359375,-258.2791748046875],"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T13","Name":"UpgradedTitanCameraman","Pos":[-101.28736877441406,19.116943359375,-258.2791748046875],"FromLevel":4,"Level":5},{"Kind":"Upgrade","Key":"T13","Name":"UpgradedTitanCameraman","Pos":[-101.28736877441406,19.116943359375,-258.2791748046875],"FromLevel":5,"Level":6},{"Kind":"Place","Key":"T14","Name":"UpgradedTitanCameraman","Pos":[-104.39833068847656,19.116939544677734,-307.42156982421875],"CostEstimate":1500,"Pivot":[-104.39833068847656,19.116939544677734,-307.42156982421875,1,0,0,0,1,0,0,0,1]},{"Kind":"Upgrade","Key":"T14","Name":"UpgradedTitanCameraman","Pos":[-104.39833068847656,19.116939544677734,-307.42156982421875],"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T14","Name":"UpgradedTitanCameraman","Pos":[-104.39833068847656,19.116939544677734,-307.42156982421875],"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T14","Name":"UpgradedTitanCameraman","Pos":[-104.39833068847656,19.116939544677734,-307.42156982421875],"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T14","Name":"UpgradedTitanCameraman","Pos":[-104.39833068847656,19.116939544677734,-307.42156982421875],"FromLevel":4,"Level":5},{"Kind":"Upgrade","Key":"T14","Name":"UpgradedTitanCameraman","Pos":[-104.39833068847656,19.116939544677734,-307.42156982421875],"FromLevel":5,"Level":6}]]==])
local PLACE_ID=131703399727686
if game.PlaceId~=PLACE_ID then warn("[WORLD] Enter the recorded match place first; no teleport attempted") return end
local Players=game:GetService("Players")
local UIS=game:GetService("UserInputService")
-- Preserve the longer v31 delays on a retry and on slow clients.
local Pace={slowUntil=0,lastWrite=-math.huge}
function Pace.pause(fast,normal)
    local dt=task.wait(os.clock()<Pace.slowUntil and normal or fast)
    if type(dt)=="number" and dt>normal+.04 then Pace.slowUntil=os.clock()+2 end
end
function Pace.backoff()
    Pace.slowUntil=os.clock()+1.5
end
local player=Players.LocalPlayer
local pg=player:WaitForChild("PlayerGui")
local VIM
pcall(function() VIM=game:GetService("VirtualInputManager") end)
if not VIM then warn("[WORLD] Native input unavailable (VirtualInputManager)") return end
local old=pg:FindFirstChild("LegacyWorldReplayV27") or pg:FindFirstChild("LegacyWorldReplayV26") or pg:FindFirstChild("LegacyWorldReplayV25") or pg:FindFirstChild("LegacyWorldReplayV24") or pg:FindFirstChild("LegacyWorldReplayV23") or pg:FindFirstChild("LegacyWorldReplayV22") or pg:FindFirstChild("LegacyWorldReplayV21") or pg:FindFirstChild("LegacyWorldReplayV20") or pg:FindFirstChild("LegacyWorldReplayV19") or pg:FindFirstChild("LegacyWorldReplayV18") or pg:FindFirstChild("LegacyWorldReplayV17") or pg:FindFirstChild("LegacyWorldReplayV16") or pg:FindFirstChild("LegacyWorldReplayV15") or pg:FindFirstChild("LegacyWorldReplayV14") or pg:FindFirstChild("LegacyWorldReplayV13") or pg:FindFirstChild("LegacyWorldReplayV12") or pg:FindFirstChild("LegacyWorldReplayV11") or pg:FindFirstChild("LegacyWorldReplayV10") or pg:FindFirstChild("LegacyWorldReplayV9") or pg:FindFirstChild("LegacyWorldReplayV4") or pg:FindFirstChild("LegacyWorldReplayV3") or pg:FindFirstChild("LegacyWorldReplayV2") or pg:FindFirstChild("LegacyWorldReplayV1")
if old then warn("[WORLD] Already running; use existing panel") return end
local names={"UpgradedTitanCameraman","ScientistTVMan","PumpkinFarmer","MedicCameraman"}
local function defaultSlots()
    return {UpgradedTitanCameraman=1,ScientistTVMan=2,PumpkinFarmer=3,MedicCameraman=4}
end
local slot=defaultSlots()
local file="LegacyWorldReplay_slots_v1.json"
local function validSlots()
    local seen={}
    for _,n in ipairs(names) do local v=slot[n]; if type(v)~="number" or v%1~=0 or v<1 or v>5 or seen[v] then return false end; seen[v]=true end
    return true
end
if type(readfile)=="function" then pcall(function() slot=HttpService:JSONDecode(readfile(file)) end) end
if type(slot)~="table" then slot=defaultSlots() end
if not validSlots() then slot=defaultSlots() end
local gui=Instance.new("ScreenGui"); gui.Name="LegacyWorldReplayV27"; gui.ResetOnSpawn=false; gui.IgnoreGuiInset=true; gui.Parent=pg
local panel=Instance.new("Frame",gui); panel.Size=UDim2.fromOffset(248,246); panel.Position=UDim2.new(1,-8,0,45); panel.AnchorPoint=Vector2.new(1,0); panel.BackgroundColor3=Color3.fromRGB(20,24,39); panel.BorderSizePixel=0
local scale=Instance.new("UIScale",panel)
local corner=Instance.new("UICorner",panel); corner.CornerRadius=UDim.new(0,8)
local function label(text,y,h)
    local l=Instance.new("TextLabel",panel); l.Size=UDim2.new(1,-12,0,h); l.Position=UDim2.fromOffset(6,y); l.BackgroundTransparency=1; l.TextColor3=Color3.fromRGB(235,240,255); l.TextSize=12; l.TextWrapped=true; l.Text=text; return l
end
local function button(text,x,y,w)
    local b=Instance.new("TextButton",panel); b.Size=UDim2.fromOffset(w,27); b.Position=UDim2.fromOffset(x,y); b.Text=text; b.TextColor3=Color3.new(1,1,1); b.TextSize=12; b.BackgroundColor3=Color3.fromRGB(60,73,125); b.BorderSizePixel=0; Instance.new("UICorner",b).CornerRadius=UDim.new(0,5); return b
end
local titleLabel=label("NORTHPOLE v48 | REJOIN",4,22)
local status=label("Set actual hotbar slots; SOLO, correct map",28,32)
local stopped=true; local running=false; local armed=false; local replayEnabled=true; local logLines={}; local roundCount=0
local function log(s)
    local text=string.format("[WORLD %.2f] %s",os.clock(),tostring(s)); print(text); logLines[#logLines+1]=text
    if tostring(s):sub(1,9)=="AUTOSKIP " then Input.lastSkipLog=text end
    if #logLines>3000 then
        local recent={};table.move(logLines,502,#logLines,1,recent);logLines=recent
    end
    if status.Parent and status.Visible then status.Text=tostring(s) end
    if type(writefile)=="function" then
        local force=s:find("ROUND SUMMARY",1,true) or s:find("ERROR",1,true)
            or s:find("STOPPED",1,true) or s:find("PLACE SKIP",1,true) or s:find("MATCH RESULT",1,true)
            or s:find("PLAY AGAIN |",1,true) or s:find("AUTOSKIP WAIT",1,true)
        if force or os.clock()-Pace.lastWrite>=2 then
            Pace.lastWrite=os.clock()
            pcall(writefile,"LegacyTTD_v48_diagnostic.txt",table.concat(logLines,"\n"))
        end
    end
end
Input.report=log
local slotButtons={}
for i,n in ipairs(names) do
    local b=button(n..": "..tostring(slot[n] or "?"),6,62+(i-1)*29,236); slotButtons[n]=b
    b.Activated:Connect(function()
        if running or armed then return end
        local v=tonumber(slot[n]) or 0; slot[n]=(v%5)+1; b.Text=n..": "..slot[n]
    end)
end
local start=button("START / ARM",6,180,115)
local stop=button("STOP",127,180,115)
stop.Name="StopReplay";stop.BackgroundColor3=Color3.fromRGB(164,43,47)
-- Keep this label inside STOP's existing footprint so it cannot cover more HUD.
local skipBadge=Instance.new("TextLabel",stop)
skipBadge.Name="AutoSkipStatus";skipBadge.Visible=false;skipBadge.Active=false
skipBadge.Position=UDim2.fromScale(0,.55);skipBadge.Size=UDim2.fromScale(1,.45)
skipBadge.BackgroundColor3=Color3.fromRGB(20,24,39);skipBadge.BorderSizePixel=0
skipBadge.TextScaled=true;skipBadge.ZIndex=stop.ZIndex+1
function Input.skipStatus(code)
    if Input.skipCode==code and Input.badgeWidth==Input.stopWidth then return end
    Input.skipCode=code;Input.badgeWidth=Input.stopWidth
    skipBadge.Text=((Input.stopWidth or 78)<48 and "48 " or "v48 AS ")..code
    skipBadge.TextColor3=code=="ON" and Color3.fromRGB(118,255,158) or Color3.fromRGB(255,221,146)
end
gui.DisplayOrder=5000
local copy=button("COPY LOGS",6,211,115)
local toggle=button("REPLAY: ON",127,211,115)
local function layout()
    local c=workspace.CurrentCamera;if not c then return end
    local v=c.ViewportSize
    local small=Input.small(v)
    local compact=not stopped and (armed or running or replayEnabled)
    local inset=Input.origin or Vector2.new(0,0)
    if Input.compactMode==compact and Input.panelSize==v and Input.panelRunning==running
        and Input.panelInset==inset then return end
    Input.panelInset=inset
    Input.panelSize=v;Input.panelRunning=running
    Input.compactMode=compact
    skipBadge.Visible=compact
    titleLabel.Visible=not compact;status.Visible=not compact
    for _,b in pairs(slotButtons) do b.Visible=not compact and not running end
    start.Visible=not compact and not running;copy.Visible=start.Visible;toggle.Visible=start.Visible
    if compact then
        -- Keep a single reachable stop control even in a tall strip.
        local width=math.max(10,math.min(78,math.floor(v.X*.36),math.floor(v.Y*.30)))
        local height=math.max(10,math.min(30,math.floor((v.Y-inset.Y)*.13)))
        local portrait=UIS.TouchEnabled and v.X<v.Y
        local y=math.max(inset.Y+2,math.min(v.Y*(portrait and .262 or .135),v.Y-height-2))
        local x=math.min(v.X-width/2-2,v.X*(Input.leftDock and .292 or (portrait and .60 or .704)))
        scale.Scale=1;panel.AnchorPoint=Vector2.new(.5,0)
        panel.Position=UDim2.fromOffset(math.floor(x),math.floor(y))
        panel.Size=UDim2.fromOffset(width,height)
        stop.Text=width<40 and "■" or "STOP"
        stop.TextYAlignment=Enum.TextYAlignment.Top
        stop.TextSize=math.max(5,math.min(14,width-3,math.floor((height-2)*.52)))
        Input.stopWidth=width;Input.skipStatus(Input.skipCode or "WAIT")
        stop.Position=UDim2.fromOffset(1,1);stop.Size=UDim2.fromOffset(width-2,height-2)
    else
        stop.Text="STOP";stop.TextSize=12;stop.TextYAlignment=Enum.TextYAlignment.Center
        local pad=small and 3 or 8
        panel.AnchorPoint=Vector2.new(1,0);panel.Position=UDim2.new(1,-pad,0,inset.Y+pad)
        scale.Scale=math.max(.02,math.min(1,(v.Y-inset.Y-2*pad)/246,(v.X-2*pad)/248))
        panel.Size=UDim2.fromOffset(248,running and 60 or 246)
        stop.Position=UDim2.fromOffset(127,running and 30 or 180);stop.Size=UDim2.fromOffset(115,running and 24 or 27)
        status.Size=running and UDim2.fromOffset(117,32) or UDim2.new(1,-12,0,32)
    end
end
-- If a live game button shares the STOP position, move only our own panel.
-- The hit stack is still checked after the layout has taken effect.
function Input.makeRoom(b)
    if not Input.compactMode or not panel.Parent then return end
    local a,bp=panel.AbsolutePosition,b.AbsolutePosition
    local z,bz=a+panel.AbsoluteSize,bp+b.AbsoluteSize
    if a.X<bz.X and bp.X<z.X and a.Y<bz.Y and bp.Y<z.Y then
        local viewport=workspace.CurrentCamera.ViewportSize
        local left=Input.guiPoint(b).X>viewport.X*.5
        if (Input.leftDock==true)~=left then
            Input.leftDock=left;Input.panelSize=nil;layout()
        end
    end
end
copy.Activated:Connect(function()
    if type(setclipboard)~="function" then return end
    local header="NORTHPOLE v48 | "..(Input.lastSkipLog or "Auto Skip waiting for match")
    pcall(setclipboard,header.."\n"..table.concat(logLines,"\n"))
end)
toggle.Activated:Connect(function() replayEnabled=not replayEnabled; toggle.Text=replayEnabled and "REPLAY: ON" or "REPLAY: OFF" end)
local function norm(v) return tostring(v or ""):lower():gsub("<[^>]*>",""):gsub("[^%w]","") end
local function txt(n) return (n:IsA("TextLabel") or n:IsA("TextButton")) and n.Text or "" end
local function visible(n)
    if not n or not n:IsDescendantOf(pg) then return false end
    while n and n~=pg do
        if n:IsA("GuiObject") and not n.Visible then return false end
        if n:IsA("CanvasGroup") and n.GroupTransparency>=.99 then return false end
        if n:IsA("LayerCollector") and not n.Enabled then return false end
        n=n.Parent
    end
    return true
end
-- GUI position is derived from the current layout, not recorded pixels.
local function guiPoint(b) return Input.guiPoint(b) end
local function midpoint(n) return n.AbsolutePosition+n.AbsoluteSize/2 end
local function onScreen(n)
    return n:IsA("GuiObject") and visible(n) and Input.rect(n,false)~=nil
end
-- A re-created HUD can have the same name as a hidden previous instance.
local function shownChild(parent,name)
    if not parent then return nil end
    local first=parent:FindFirstChild(name)
    if not first or visible(first) then return first end
    for _,other in ipairs(parent:GetChildren()) do
        if other~=first and other.Name==name and visible(other) then return other end
    end
    return nil
end
local function parseMoney(t)
    local v,s=tostring(t):gsub("%s",""):match("%$([%d,%.]+)([kKmMbB]?)")
    if not v then return nil end
    local n=tonumber((v:gsub(",",""))); if not n then return nil end
    return math.floor(n*(({k=1e3,m=1e6,b=1e9})[s:lower()] or 1)+.5)
end
local function cash()
    local match=shownChild(pg,"Match")
    if not match then return end
    local n=Input.moneyLabel
    if not n or not visible(n) or not n:IsDescendantOf(match) or n.Name~="GameMoney" or n.Parent.Name~="MoneyFrame" then
        local f=match:FindFirstChild("MoneyFrame")
        n=f and f:FindFirstChild("GameMoney")
        if not n or not visible(n) then
            n=nil
            -- The phone HUD can place MoneyFrame inside a layout container.
            -- Only read the balance label. Never use a price or a reward label.
            for _,label in ipairs(match:GetDescendants()) do
                if label.Name=="GameMoney" and label.Parent and label.Parent.Name=="MoneyFrame" and visible(label) then
                    if n then return nil end
                    n=label
                end
            end
        end
        Input.moneyLabel=n
    end
    if not n then return nil end
    local text=txt(n):gsub("<[^>]*>","")
    return parseMoney(text) or tonumber((text:gsub("[%s,$]","")))
end
local function usableButton(b)
    return b and b:IsA("GuiButton") and b.Active and b.Interactable~=false and onScreen(b)
end
local function genericButton(key)
    return key=="button" or key=="imagebutton" or key=="textbutton" or key=="interactivebutton"
        or key=="hitbox" or key=="btn"
end
local Replay={}
function Replay.named(key)
    return key=="playagain" or key=="playagainbutton" or key=="replay" or key=="replaybutton"
end
local replayLabels={
    ["Игратьснова"]=true,["игратьснова"]=true,["ИГРАТЬСНОВА"]=true,
    ["Ещёраз"]=true,["Ещераз"]=true,["ЕЩЁРАЗ"]=true,["ЕЩЕРАЗ"]=true,
    ["Сыгратьещёраз"]=true,["Сыгратьещераз"]=true,["Повторить"]=true,["ПОВТОРИТЬ"]=true,
}
function Replay.caption(s)
    s=s:gsub("<[^>]*>",""):gsub("\194\160",""):gsub("[%s!%.]","")
    local votes=tonumber(s:match("(%d+)/%d+%)?$")) or 0
    s=s:gsub("%(?%d+/%d+%)?$","")
    local key=s:lower()
    if key=="playagain" or key=="replay" or replayLabels[s] then
        return true,votes>0
    end
    return false,(key=="" and votes>0) or key=="cancel" or key=="lobby" or key=="waiting"
        or key=="voted" or key=="teleporting" or key=="next" or key=="nextlevel" or key=="returntolobby"
end
-- The caption may sit on the button, inside it, or on a sibling covering it.
-- Limit that last case to the same card and require actual overlap.
function Replay.candidate(b,f)
    if not b:IsA("GuiButton") or not onScreen(b) then return end
    local key=norm(b.Name)
    if key=="lobby" or key=="lobbybutton" or key=="cancel" or key=="cancelbutton" then return end
    local named=Replay.named(key)
    local card=b.Parent
    while card and card~=f and not Replay.named(norm(card.Name)) do card=card.Parent end
    local inCard=card and card~=f
    local label,blocked=Replay.caption(txt(b))
    local function read(n,statusOnly)
        if not n:IsA("TextLabel") or n.TextTransparency>=.85 or not onScreen(n) then return end
        local hit,wait=Replay.caption(n.Text)
        if not statusOnly then label=label or hit end
        blocked=blocked or wait
    end
    for _,n in ipairs(b:GetDescendants()) do read(n) end
    if b.Parent and (genericButton(key) or named or inCard) then
        local lo=b.AbsolutePosition
        local hi=lo+b.AbsoluteSize
        local neighbors=inCard and card:GetDescendants() or b.Parent:GetChildren()
        for _,n in ipairs(neighbors) do
            if n:IsA("TextLabel") and not n:IsDescendantOf(b) then
                local p=midpoint(n)
                if p.X>=lo.X and p.X<=hi.X and p.Y>=lo.Y and p.Y<=hi.Y then read(n)
                elseif inCard then read(n,true) end -- vote count above the button
            end
        end
    end
    if not (named or label or (inCard and genericButton(key))) then return end
    -- An inactive PlayAgainButton is still the target. Never substitute a
    -- lower-ranked sibling while the game is counting votes or loading.
    local rank=key=="playagainbutton" and 4 or named and 3 or label and 2 or 1
    return rank,not blocked and usableButton(b)
end
function Replay.scan(f)
    if not visible(f) then return nil,false end
    local finished=f.Name=="MatchFinishFrame" and onScreen(f)
    local best,rank,tied=nil,0,false
    for _,b in ipairs(f:GetDescendants()) do
        local score,ready=Replay.candidate(b,f)
        if score then
            finished=true
            if score>rank then best,rank,tied=ready and b or nil,score,false
            elseif score==rank then tied=true end
        elseif (b.Name=="MatchFinishFrame" or b.Name=="EndOptions") and onScreen(b) then finished=true end
    end
    if tied then return nil,true,"multiple Play Again controls" end
    return best,finished,"waiting for enabled Play Again"
end
function Replay.lookup(parent,nested)
    if not parent then return nil,false end
    local f=parent:FindFirstChild("MatchFinish") or parent:FindFirstChild("MatchFinishFrame")
    if not f and nested then
        f=parent:FindFirstChild("MatchFinish",true) or parent:FindFirstChild("MatchFinishFrame",true)
    end
    if not f then return nil,false end
    local b,done,reason=Replay.scan(f)
    if done then return b,true,reason,f end
    -- A previous container may still exist with a hidden frame inside it.
    for _,other in ipairs(f.Parent:GetChildren()) do
        if other~=f and (other.Name=="MatchFinish" or other.Name=="MatchFinishFrame") then
            b,done,reason=Replay.scan(other)
            if done then return b,true,reason,other end
        end
    end
    return nil,false
end
local function resultButton()
    local b,done,reason,f=Replay.lookup(shownChild(pg,"Match"),true)
    if done then return b,true,reason,f end
    return Replay.lookup(pg,false)
end
-- Count only an unambiguous end-screen label. Completing purchases is
-- independent of the result, and a missing result breaks a verified streak.
local outcomes={last=-1,wins=0,losses=0,unknown=0,streak=0}
local function recordOutcome(finish)
    if not finish or outcomes.last==roundCount or roundCount==0 then return end
    local won,lost=false,false
    for _,node in ipairs(finish:GetDescendants()) do
        if node:IsA("TextLabel") and visible(node) then
            local raw=txt(node):gsub("<[^>]*>",""):gsub("[%s!%.]","")
            local text=raw:lower()
            if text=="victory" or text=="youwon"
                or text=="youwin" or raw=="Победа" or raw=="ПОБЕДА" then won=true end
            if text=="defeat" or text=="youlost" or text=="youlose"
                or raw=="Поражение" or raw=="ПОРАЖЕНИЕ" then lost=true end
        end
    end
    local result="UNKNOWN"
    if won and not lost then
        result="VICTORY";outcomes.wins+=1;outcomes.streak+=1
    else
        outcomes.streak=0
        if lost and not won then result="DEFEAT";outcomes.losses+=1 else outcomes.unknown+=1 end
    end
    outcomes.last=roundCount
    log("MATCH RESULT | "..result.." | round="..roundCount.." | wins="..outcomes.wins
        .." | losses="..outcomes.losses.." | unknown="..outcomes.unknown.." | streak="..outcomes.streak)
end
local function active()
    if stopped or not gui.Parent then return false end
    local _,done=resultButton()
    -- A manual replay can close the result before the next outer-loop tick.
    if done and running then Replay.ended=true end
    return not done
end
local FAST_POLL=.025
local ensureSkip
local function waitFor(sec,fn,ignoreStop)
    local untilAt=os.clock()+sec
    repeat
        if not ignoreStop and not active() then return nil end
        local a,b=fn(); if a then return a,b end
        if not ignoreStop then ensureSkip() end
        task.wait(FAST_POLL)
    until os.clock()>=untilAt
end
local function tap(x,y,method,stillSafe)
    local c=workspace.CurrentCamera; if not c then return false end
    local v=c.ViewportSize; x=math.floor(x+.5); y=math.floor(y+.5)
    local q=Vector2.new(x,y)
    if not Input.world(c,q) or not active() then return Input.block("world point covered") end
    local touch=method=="TOUCH"
    local pressed=false
    local ok,err=pcall(function()
        if not touch then VIM:SendMouseMoveEvent(x,y,game); Pace.pause(.015,.04) end
        if not active() or not Input.world(c,q) or c.ViewportSize~=v or not stillSafe or not stillSafe() then
            return Input.block("world target changed")
        end
        pressed=true
        if touch then VIM:SendTouchEvent(1,0,x,y);VIM:SendTouchEvent(1,2,x,y)
        else VIM:SendMouseButtonEvent(x,y,0,true,game,0);VIM:SendMouseButtonEvent(x,y,0,false,game,0) end
        pressed=false
        -- The caller waits for the actual menu or dismissal, not a fixed animation.
        Pace.pause(.015,touch and .12 or .10)
        return true
    end)
    if not ok then
        if pressed then pcall(function() if touch then VIM:SendTouchEvent(1,2,x,y) else VIM:SendMouseButtonEvent(x,y,0,false,game,0) end end) end
        log("INPUT ERROR | "..tostring(err))
    end
    return ok and err==true
end
local function tapButton(b,method,verify)
    if stopped or not gui.Parent then return false end
    return Input.button(b,method or (UIS.TouchEnabled and "TOUCH" or "VIM"),function()
        return not stopped and gui.Parent and (not verify or verify())
    end,Pace.pause)
end
-- Resolve the live selector by identity. A collapsed empty slot, a UI template,
-- or the hidden desktop version is not a missing equipped troop.
local Bar={}
function Bar.slot(b,root)
    local n=b.Parent
    while n and n~=root do
        local key=norm(n.Name)
        local k=key:match("^troop([1-5])$") or key:match("^slot([1-5])$") or key:match("^troopslot([1-5])$")
        if k then return tonumber(k) end
        n=n.Parent
    end
    return nil
end
function Bar.anonymous(buttons)
    -- Accept an explicit 1..N order even on a wrapped layout.
    local ordered={}
    for _,b in ipairs(buttons) do
        local i=b.Parent:IsA("GuiObject") and b.Parent.LayoutOrder
        if type(i)~="number" or i<1 or i>#buttons or ordered[i] then ordered=nil;break end
        ordered[i]=b
    end
    if ordered then return ordered end
    -- Without slot IDs an unambiguous single row or column is required.
    local row,column=true,true
    for i,b in ipairs(buttons) do
        for j=1,i-1 do
            local other=buttons[j]
            local gap=midpoint(other)-midpoint(b)
            local size=(b.AbsoluteSize+other.AbsoluteSize)*.5
            if math.abs(gap.X)<size.X*.90 or math.abs(gap.Y)>size.Y*.40 then row=false end
            if math.abs(gap.Y)<size.Y*.90 or math.abs(gap.X)>size.X*.40 then column=false end
        end
    end
    if not row and not column then return end
    table.sort(buttons,function(a,b)
        if row then return midpoint(a).X<midpoint(b).X end
        return midpoint(a).Y<midpoint(b).Y
    end)
    return buttons
end
-- Some clients keep a fixed-size selector when the window is tiled. Only
-- fit a single known selector with all equipped slots present. Revert our
-- own changes on resize, STOP or exit without overwriting a game-side edit.
function Input.resetBar()
    local saved=Bar.fit
    Bar.fit=nil;Bar.pending=nil
    if not saved then return end
    pcall(function()
        if saved.position and saved.root.Position==saved.position then
            saved.root.Position=saved.before
        end
    end)
    pcall(function()
        if saved.created then saved.scale:Destroy()
        elseif saved.scale and saved.scale.Parent==saved.root and saved.scale.Scale==saved.applied then
            saved.scale.Scale=saved.original
        end
    end)
end
function Bar.adapt(root)
    if Bar.fit or not Input.ready() or not root:IsA("GuiObject") or not root.Parent then return end
    if not (root.Parent:IsA("GuiObject") or root.Parent:IsA("ScreenGui")) then return end
    local v=Input.size
    local offset=Input.origin
    local parentSize=root.Parent.AbsoluteSize
    if not parentSize or parentSize.X<=0 or parentSize.Y<=0 or not root.AnchorPoint then return end
    local slots={}
    for _,b in ipairs(root:GetDescendants()) do
        if b.Name=="InteractiveButton" and b:IsA("GuiButton") and visible(b) then
            local i=Bar.slot(b,root)
            if i then
                if slots[i] then return end
                slots[i]=b
            end
        end
    end
    local l,t,r,d=math.huge,math.huge,-math.huge,-math.huge
    local minDim=math.huge
    for _,name in ipairs(names) do
        local b=slots[slot[name]]
        if not b or b.Active==false or b.Interactable==false then return end
        local p=b.AbsolutePosition+offset;local size=b.AbsoluteSize
        if size.X<=2 or size.Y<=2 then return end
        minDim=math.min(minDim,size.X,size.Y)
        l=math.min(l,p.X);t=math.min(t,p.Y)
        r=math.max(r,p.X+size.X);d=math.max(d,p.Y+size.Y)
    end
    if r<=0 or d<=0 or l>=v.X or t>=v.Y then return end
    local pos=root.AbsolutePosition+offset
    local hint=Bar.pending
    if not hint or hint.root~=root or hint.pos~=pos or hint.size~=root.AbsoluteSize then
        Bar.pending={root=root,pos=pos,size=root.AbsoluteSize,at=os.clock()}
        return
    end
    if os.clock()-hint.at<.18 then return end
    local left=math.max(offset.X+3,v.X*.15)
    local right=v.X*.82
    local bottom=math.min(v.Y-3,v.Y*.965)
    local height=math.min(bottom-offset.Y-4,math.max(10,v.Y*.15))
    local factor=math.min(1,(right-left)/(r-l),height/(d-t))
    if factor<=0 or minDim*factor<=2 then return end
    local existing
    for _,child in ipairs(root:GetChildren()) do
        if child:IsA("UIScale") then
            if existing then return end
            existing=child
        end
    end
    local pivot=pos+Vector2.new(root.AbsoluteSize.X*root.AnchorPoint.X,root.AbsoluteSize.Y*root.AnchorPoint.Y)
    local dx=(left+right)*.5-(pivot.X+((l+r)*.5-pivot.X)*factor)
    local dy=bottom-(pivot.Y+(d-pivot.Y)*factor)
    local before=root.Position
    local saved={root=root,before=before}
    Bar.fit=saved
    local ok=pcall(function()
        if factor<1 then
            saved.scale=existing or Instance.new("UIScale",root)
            saved.created=not existing
            saved.original=saved.scale.Scale
            saved.scale.Scale=saved.original*factor
            saved.applied=saved.scale.Scale
        end
        root.Position=UDim2.new(before.X.Scale+dx/parentSize.X,before.X.Offset,
            before.Y.Scale+dy/parentSize.Y,before.Y.Offset)
        saved.position=root.Position
    end)
    if not ok then Input.resetBar();return end
    Input.settle=os.clock()+.18
    log(string.format("HOTBAR FIT | factor=%.3f | view=%dx%d | checking live buttons",factor,v.X,v.Y))
end
function Bar.map(root)
    local indexed,buttons={},{}
    local total,named=0,0
    for _,b in ipairs(root:GetDescendants()) do
        if b.Name=="InteractiveButton" and b:IsA("GuiButton") then
            total+=1
            if onScreen(b) then
                buttons[#buttons+1]=b
                local i=Bar.slot(b,root)
                if i then
                    if indexed[i] then return nil,"duplicate slot "..i end
                    indexed[i]=b;named+=1
                end
            end
        end
    end
    if named==0 then
        if total~=#buttons or (total~=4 and total~=5) then return nil,"unidentified row ("..#buttons.."/"..total..")" end
        indexed=Bar.anonymous(buttons)
        if not indexed then return nil,"ambiguous row or grid" end
    end
    for _,name in ipairs(names) do
        local b=indexed[slot[name]]
        if not b then return nil,"missing "..name.." in slot "..slot[name] end
        if type(firesignal)~="function" then
            local l,t,r,d=Input.rect(b,true)
            local v=workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
            if not l or not v or not (Input.physical(Vector2.new(math.floor((l+r)/2),math.floor((t+d)/2)),v)
                or Input.physical(Vector2.new(l,t),v) or Input.physical(Vector2.new(r,t),v)
                or Input.physical(Vector2.new(l,d),v) or Input.physical(Vector2.new(r,d),v)) then
                return nil,"slot "..slot[name].." outside input area"
            end
        end
    end
    return indexed
end
local function hotbar(mayFit)
    local match=shownChild(pg,"Match")
    local found,reason,only
    local total=0
    if match then
        local function collect(nodes)
            for _,root in ipairs(nodes) do
                if root.Name=="TroopsSelector" and visible(root) then
                    total+=1;only=root
                    local buttons,why=Bar.map(root)
                    if buttons then
                        if found then found=nil;reason="multiple active selectors";return end
                        found=buttons
                    end
                    reason=why
                end
            end
        end
        collect(match:GetDescendants())
        if not found and not reason then collect(pg:GetDescendants()) end
    end
    if mayFit and total==1 then
        if Bar.fit and Bar.fit.root~=only then Input.resetBar() end
        if not found then Bar.adapt(only) else Bar.pending=nil end
    end
    Input.slotReason=not found and (reason or "selector missing") or nil
    return found or {}
end
-- All HUD input stays on the main coroutine. Also service the switch inside
-- long waits, but never between a cursor move and the corresponding click.
local Skip={startDelay=30,nextAt=0,notBefore=0,lastInfo=-math.huge,method=1,sends=0,grace=3}
function Skip.show(code,reason)
    if Input.skipStatus then Input.skipStatus(code) end
    local now=os.clock()
    if reason and (now-Skip.lastInfo>=5 or (Skip.lastCode~=code and now-Skip.lastInfo>=1)) then
        Skip.lastInfo=now;Skip.lastCode=code
        if code=="FIND" or code=="COLOR" then
            local match=shownChild(pg,"Match")
            local details={}
            if match then
                for _,node in ipairs(match:GetDescendants()) do
                    local key=norm(node.Name)
                    if node:IsA("GuiObject") and (key=="onandoff" or key=="autoskip" or key=="autoskipbutton") then
                        details[#details+1]=Skip.detail(node).." visible="..tostring(visible(node))
                            .." active="..tostring(node.Active).." interactive="..tostring(node.Interactable)
                        if #details>=3 then break end
                    end
                end
            end
            if #details>0 then reason=reason.." | "..table.concat(details," | ") end
        end
        log("AUTOSKIP WAIT | "..code.." | "..reason)
    end
end
-- Input.rect is a pointer hitbox with a minimum size and edge margin.
-- A small HUD indicator can be drawn even when no such hitbox exists.
function Skip.drawn(n,at)
    if not n:IsA("GuiObject") or not visible(n) then return false end
    local camera=workspace.CurrentCamera
    if not camera then return false end
    local v=camera.ViewportSize
    local origin=Input.origin or Vector2.new(0,0)
    local lo=n.AbsolutePosition
    local hi=lo+n.AbsoluteSize
    local yMin=-origin.Y
    -- During a safe-area change the HUD can already have its new origin
    -- while the reported inset is still zero. Trust only a named switch
    -- within a TopFrame that itself crosses the viewport's upper edge.
    if hi.Y<=yMin then
        local item,anchored=n,false
        while item and item~=pg do
            if norm(item.Name)=="autoskip" then anchored=true end
            if item.Name=="TopFrame" and anchored and item:IsA("GuiObject") then
                local y=item.AbsolutePosition.Y
                if y<yMin and y+item.AbsoluteSize.Y>yMin then yMin=y end
                break
            end
            item=item.Parent
        end
    end
    local left,top=math.max(lo.X,-origin.X),math.max(lo.Y,yMin)
    local right,bottom=math.min(hi.X,v.X-origin.X),math.min(hi.Y,v.Y-origin.Y)
    local parent=n.Parent
    while parent and parent~=pg do
        if parent:IsA("GuiObject") then
            if parent.Interactable==false and n:IsA("GuiButton") then return false end
            if parent.ClipsDescendants then
                local a=parent.AbsolutePosition
                local z=a+parent.AbsoluteSize
                left,top=math.max(left,a.X),math.max(top,a.Y)
                right,bottom=math.min(right,z.X),math.min(bottom,z.Y)
            end
        end
        parent=parent.Parent
    end
    if right<=left or bottom<=top then return false end
    if at then return at.X>=left and at.X<right and at.Y>=top and at.Y<bottom end
    return true
end
function Skip.enabled(b)
    return b:IsA("GuiButton") and b.Active and b.Interactable~=false and Skip.drawn(b)
end
function Skip.detail(b)
    local p,s=b.AbsolutePosition,b.AbsoluteSize
    local function rgb(c)
        return string.format("%d/%d/%d",math.round(c.R*255),math.round(c.G*255),math.round(c.B*255))
    end
    local image=(b:IsA("ImageButton") or b:IsA("ImageLabel")) and (" image="..rgb(b.ImageColor3)) or ""
    return string.format("%s [%s] xy=%.1f,%.1f size=%.1fx%.1f bg=%s alpha=%.2f%s",
        b:GetFullName(),b.ClassName,p.X,p.Y,s.X,s.Y,rgb(b.BackgroundColor3),1-b.BackgroundTransparency,image)
end
function Skip.color(c)
    if not c then return nil end
    if c.G>.36 and c.G>c.R*1.35 and c.G>c.B*1.25 then return "GREEN" end
    if c.R>.38 and c.R>c.G*1.4 and c.R>c.B*1.25 then return "RED" end
    return nil
end
function Skip.text(s)
    local label=s:gsub("<[^>]*>",""):lower():gsub("[%s:%.%-]",""):gsub("^autoskip","")
        :gsub("^Автопропуск",""):gsub("^автопропуск",""):gsub("^АВТОПРОПУСК","")
    if label=="on" or label=="вкл" or label=="Вкл" or label=="ВКЛ" then return "GREEN" end
    if label=="off" or label=="выкл" or label=="Выкл" or label=="ВЫКЛ" then return "RED" end
    return nil
end
function Skip.state(scope,button,group)
    local found,conflict,rank=nil,false,0
    local function add(state,weight)
        if not state then return end
        if weight<rank then return end
        if weight>rank then rank,found,conflict=weight,nil,false end
        if found and found~=state then conflict=true end
        found=state
    end
    local function read(n)
        if not Skip.drawn(n) then return end
        -- The switch face outranks decorative children. Equally strong
        -- contradictory evidence during an animation means wait.
        local weight=(n==scope and norm(n.Name)=="onandoff" or n==button) and 4 or 2
        local function tint(c,priority)
            local gradient=n:FindFirstChildWhichIsA("UIGradient")
            if gradient and gradient.Enabled then
                for _,point in ipairs(gradient.Color.Keypoints) do
                    local v=point.Value
                    add(Skip.color(Color3.new(v.R*c.R,v.G*c.G,v.B*c.B)),priority)
                end
            else add(Skip.color(c),priority) end
        end
        if n.BackgroundTransparency<.85 then tint(n.BackgroundColor3,weight) end
        if (n:IsA("ImageButton") or n:IsA("ImageLabel")) and n.Image~="" and n.ImageTransparency<.85 then
            tint(n.ImageColor3,weight)
        end
        if (n:IsA("TextButton") or n:IsA("TextLabel")) and n.TextTransparency<.85 and n.Text~="" then
            add(Skip.text(n.Text),4)
            tint(n.TextColor3,1)
        end
        if n==scope or n==button then
            local border=n:FindFirstChildWhichIsA("UIStroke")
            if border and border.Enabled and border.Transparency<.85 then add(Skip.color(border.Color),.5) end
        end
    end
    read(scope)
    for _,n in ipairs(scope:GetDescendants()) do read(n) end
    -- On some layouts the input is transparent and the visible square is
    -- behind it. Only use the face in the same AutoSkip group as a fallback.
    if not found and group and group~=scope then
        local center=midpoint(button)
        local function face(n)
            if not n:IsA("GuiObject") or (n~=button and n:IsA("GuiButton")) then return end
            local lo=n.AbsolutePosition
            local hi=lo+n.AbsoluteSize
            if center.X>=lo.X and center.X<=hi.X and center.Y>=lo.Y and center.Y<=hi.Y then read(n) end
        end
        face(group)
        for _,n in ipairs(group:GetDescendants()) do
            if n~=scope and not n:IsDescendantOf(scope) then face(n) end
        end
    end
    -- Paired images can contain their colors in the asset itself.
    if not found then
        for _,pair in ipairs({{"On","Off"},{"Green","Red"},{"ON","OFF"}}) do
            local yes=scope:FindFirstChild(pair[1],true)
            local no=scope:FindFirstChild(pair[2],true)
            if yes and no and yes.Parent==no.Parent and yes:IsA("ImageLabel") and no:IsA("ImageLabel") then
                local function shown(icon)
                    return Skip.drawn(icon) and icon.Image~="" and icon.ImageTransparency<.85
                end
                local on,off=shown(yes),shown(no)
                if on~=off then add(on and "GREEN" or "RED",1) end
            end
        end
    end
    if conflict then return nil,"conflicting state" end
    return found,found or "no color or state text"
end
function Skip.control(root)
    if not root or not visible(root) then return nil end
    local button,indicator,ambiguous,caption
    local function consider(n)
        if not Skip.drawn(n) then return true end
        local key=norm(n.Name)
        if key=="onandoff" or key=="onoff" then
            if indicator then return false end
            indicator=n
        end
        if not n:IsA("GuiButton") or not n.Active or n.Interactable==false then return true end
        local label=norm(txt(n))
        if label=="skipwave" or label=="skip" or label=="nextwave" then return true end
        if key=="autoskiptext" and label=="autoskip" then
            if caption then return false end
            caption=n
        elseif n==root or n==indicator or key=="autoskipbutton" or genericButton(key)
            or key=="toggle" or key=="togglebutton" or key=="switch" then
            if button then ambiguous=true end
            button=n
        end
        return true
    end
    consider(root)
    for _,n in ipairs(root:GetDescendants()) do
        if not consider(n) then return nil,nil,"ambiguous AutoSkip controls" end
    end
    if indicator and indicator:IsA("GuiButton") then
        if Skip.enabled(indicator) then return indicator,indicator end
        return nil
    end
    -- Some headers render a non-button color square with an overlaid
    -- tap target, or a separately clickable AutoSkipText beside it.
    if indicator and not button then
        local p=midpoint(indicator)
        for _,n in ipairs(root:GetDescendants()) do
            local key=norm(n.Name)
            if (key=="taptarget" or key=="clickarea") and Skip.enabled(n) and txt(n)=="" then
                local lo=n.AbsolutePosition
                local hi=lo+n.AbsoluteSize
                if p.X>=lo.X and p.X<hi.X and p.Y>=lo.Y and p.Y<hi.Y then
                    if button then return nil,nil,"multiple AutoSkip targets" end
                    button=n
                end
            end
        end
        button=button or caption
    end
    if ambiguous then return nil,nil,"ambiguous AutoSkip controls" end
    if button then return button,indicator or root end
    return nil
end
-- Some layouts put the caption and OnAndOff directly under TopFrame.
-- Require an explicit, adjacent Auto Skip caption and one switch on that row.
function Skip.labeled(top)
    local label,button
    for _,n in ipairs(top:GetChildren()) do
        local key=norm(n.Name)
        if key=="onandoff" and Skip.enabled(n) then
            if button then return nil end
            button=n
        elseif (key=="autoskiptext" or key=="autoskip") and n:IsA("TextLabel")
            and n.TextTransparency<.85 and norm(txt(n))=="autoskip" and Skip.drawn(n) then
            if label then return nil end
            label=n
        end
    end
    if not label or not button then return nil end
    local gap=button.AbsolutePosition.X-(label.AbsolutePosition.X+label.AbsoluteSize.X)
    local height=math.max(label.AbsoluteSize.Y,button.AbsoluteSize.Y)
    if gap>=-height*.5 and gap<=height*2 and math.abs(midpoint(label).Y-midpoint(button).Y)<=height*.5 then
        return button
    end
    return nil
end
local function autoSkip()
    local match=shownChild(pg,"Match")
    if not match then return nil,nil,"Match HUD missing" end
    -- Fast path on the recorded HUD. Re-resolve on every check so rebuilding
    -- TopFrame or the switch cannot leave a stale reference after a wave.
    local button,scope,group
    local function collect(nodes)
        for _,n in ipairs(nodes) do
            local key=norm(n.Name)
            if key=="autoskip" or key=="autoskipbutton" or key=="autoskipframe" then
                local b,s,err=Skip.control(n)
                if err then return err end
                if b and button and button~=b then return "ambiguous AutoSkip controls" end
                if b and not button then button,scope,group=b,s,n end
            end
        end
        return nil
    end
    local top=shownChild(match,"TopFrame")
    local why=top and collect(top:GetChildren())
    if not button and not why then why=collect(match:GetDescendants()) end
    if why then return nil,nil,why end
    if not button and top then
        for _,node in ipairs(top:GetDescendants()) do
            if node:IsA("TextLabel") and norm(txt(node))=="autoskip" and visible(node) then
                local b=Skip.labeled(node.Parent)
                if b and button and button~=b then return nil,nil,"ambiguous AutoSkip labels" end
                if b then button,scope=b,b end
            end
        end
    end
    if not button then return nil,nil,"AutoSkip not visible" end
    local state,reason=Skip.state(scope,button,group)
    return button,state,button:GetFullName(),reason,group
end
-- An OnAndOff square can be a button even when the matching title or
-- the whole AutoSkip row is the part that actually owns the interaction.
-- Only accept one explicit alternative in that same group. In particular,
-- a wave vote or a generic button next to the square is never a fallback.
function Skip.alternative(b,group)
    if not group or group==b or not b:IsDescendantOf(group) then return end
    local key=norm(b.Name)
    if key~="onandoff" and key~="onoff" then return end
    local alternate
    local function consider(n)
        if n==b or not Skip.enabled(n) then return true end
        local id,label=norm(n.Name),norm(txt(n))
        local caption=(id=="autoskiptext" or id=="autoskip") and label=="autoskip"
        local row=n==group and (id=="autoskip" or id=="autoskipbutton")
            and (label=="" or label=="autoskip")
        if not (caption or row) or alternate then return false end
        alternate=n
        return true
    end
    if not consider(group) then return end
    for _,n in ipairs(group:GetDescendants()) do
        if not consider(n) then return end
    end
    return alternate
end
-- An empty hit stack near the inset gives no information about Z order.
-- Ignore a background only when its layer is strictly below this control.
function Skip.behind(other,b)
    local front=b:FindFirstAncestorWhichIsA("ScreenGui")
    local rear=other:FindFirstAncestorWhichIsA("ScreenGui")
    if not front or not rear then return false end
    if front~=rear then
        return type(rear.DisplayOrder)=="number" and type(front.DisplayOrder)=="number"
            and rear.DisplayOrder<front.DisplayOrder
    end
    if not Enum or not Enum.ZIndexBehavior then return false end
    local a,z=other,b
    if front.ZIndexBehavior==Enum.ZIndexBehavior.Sibling then
        if a:IsDescendantOf(z) or z:IsDescendantOf(a) then return false end
        while a.Parent and not z:IsDescendantOf(a.Parent) do a=a.Parent end
        while z.Parent and z.Parent~=a.Parent do z=z.Parent end
        if not a.Parent or a.Parent~=z.Parent then return false end
    elseif front.ZIndexBehavior~=Enum.ZIndexBehavior.Global then return false end
    return type(a.ZIndex)=="number" and type(z.ZIndex)=="number" and a.ZIndex<z.ZIndex
end
-- In the upper inset GetGuiObjectsAtPosition can be empty, even with a
-- visible OnAndOff on screen. Distinguish that from a real covering control.
function Skip.clear(b)
    if Input.makeRoom then Input.makeRoom(b) end
    local hit,cover=Input.hit(guiPoint(b),b)
    if hit then return true end
    if cover and not b:IsDescendantOf(cover) and not Skip.behind(cover,b) then
        if Input.point(b,"GUI") then return true end
        return false,cover.Name
    end
    local p=midpoint(b)
    for _,other in ipairs(pg:GetDescendants()) do
        if other~=b and (other:IsA("GuiButton") or other:IsA("TextBox") or other:IsA("ScrollingFrame")
            or (other:IsA("GuiObject") and other.Active and not other:IsDescendantOf(b)))
            and not b:IsDescendantOf(other) and Skip.drawn(other,p) and not Skip.behind(other,b) then
            return false,other.Name
        end
    end
    return true
end
-- Candidate positions are only used to lay out the existing button. The
-- actual press always goes to a verified hit on the current button.
function Skip.space(b,old,v)
    local pad=math.max(10,b.AbsoluteSize.Y*.5+4)
    local columns={old.X,v.X*.5,v.X*.405,v.X*.595,v.X*.335,v.X*.665,v.X*.275,v.X*.725}
    for _,y in ipairs({math.max(Input.origin.Y,old.Y)+pad,v.Y*.34,v.Y*.45,v.Y*.52,v.Y*.61,v.Y*.70}) do
        for _,x in ipairs(columns) do
            local q=Vector2.new(math.floor(x+.5),math.floor(y+.5))
            if Input.physical(q,v) then
                local free,other=Input.hit(q,nil)
                -- A full-size HUD frame can own the switch and be active.
                -- It is a candidate only; the button itself must win the
                -- subsequent hit test before any pointer action.
                if free or (other and ((other:IsA("Frame") and b:IsDescendantOf(other))
                    or Skip.behind(other,b))) then return q end
            end
        end
    end
end
function Skip.press(b,method,primary,group)
    local function verified()
        if stopped or not (running or armed) or transitionBusy() or not active() then return false end
        if not Skip.firstCheckAt or os.clock()<Skip.firstCheckAt then return false end
        local target,color,_,_,live=autoSkip()
        if target~=primary or color~="RED" or live~=group then return false end
        return b==primary or b==Skip.alternative(primary,live)
    end
    if not Input.ready() or not verified() then return false,"CHANGED" end
    local clear,cover=Skip.clear(b)
    if not clear then return false,"COVER",cover end
    -- An event on an identified button has no pointer coordinate. Still
    -- re-check readiness, identity, overlays and RED at the point of dispatch.
    if method=="GUI" or method=="CLICK" then
        if not Input.ready() or not verified() then return false,"CHANGED" end
        local ok,result=Input.signal(b,method)
        if not ok or result==false then return false,"INPUT" end
        return true
    end
    if Input.point(b,method) then
        if tapButton(b,method,verified) then return true end
        return false,"INPUT"
    end
    -- When the upper inset consumes the switch, temporarily move only the
    -- switch (or its own clipping frame). Never tap a guessed location.
    local v=Input.size
    local owner=b.Parent
    if not v or not Input.ready() or not owner or not owner:IsA("GuiObject") then return false,"LAYOUT" end
    local mover=b
    local face=owner:FindFirstChild("OnAndOff")
    if owner.ClipsDescendants or owner:FindFirstChildWhichIsA("UIGridStyleLayout")
        or (face and face~=b and norm(owner.Name)=="autoskip") then
        if norm(owner.Name)~="autoskip" then return false,"CLIP",owner.Name end
        local extra=Skip.alternative(primary,group)
        for _,other in ipairs(owner:GetDescendants()) do
            if other~=primary and other~=extra and other:IsA("GuiButton") then return false,"SHARED",other.Name end
        end
        mover=owner
    end
    local parent=mover.Parent
    if not parent or not parent:IsA("GuiObject") then return false,"LAYOUT" end
    local size=parent.AbsoluteSize
    local old=guiPoint(b)
    if size.X<=0 or size.Y<=0 or old.Y>math.max(v.Y*.26,Input.origin.Y+v.Y*.13) then return false,"LAYOUT" end
    local buttonSize=b.AbsoluteSize
    local addX=buttonSize.X<=2 and 8-buttonSize.X or 0
    local addY=buttonSize.Y<=2 and 8-buttonSize.Y or 0
    local point=Skip.space(b,old,v)
    if not point then return false,"SPACE" end
    if not verified() then return false,"CHANGED" end
    local before,oldSize=mover.Position,b.Size
    local moved,resized,why=nil,nil,"LAYOUT"
    local ok,sent=pcall(function()
        local dx,dy=point.X-old.X,point.Y-old.Y
        if addX>0 or addY>0 then
            local area=owner.AbsoluteSize
            if area.X<=0 or area.Y<=0 then return false end
            local anchor=b.AnchorPoint
            dx+=addX*(anchor.X-.5);dy+=addY*(anchor.Y-.5)
            b.Size=UDim2.new(oldSize.X.Scale+addX/area.X,oldSize.X.Offset,
                oldSize.Y.Scale+addY/area.Y,oldSize.Y.Offset)
            resized=b.Size
        end
        mover.Position=UDim2.new(before.X.Scale+dx/size.X,before.X.Offset,
            before.Y.Scale+dy/size.Y,before.Y.Offset)
        moved=mover.Position
        -- Wait a bounded number of frames. A layout constraint or rounding
        -- can move the face by several pixels. Use its actual hit area.
        for attempt=1,3 do
            task.wait(attempt==1 and .04 or .025)
            if not active() or not Input.ready() or Input.size~=v or b.Parent~=owner
                or mover.Parent~=parent or mover.Position~=moved then why="CHANGED";return false end
            if Input.point(b,method) then
                if not verified() then why="CHANGED";return false end
                why="INPUT"
                if not tapButton(b,method,verified) then return false end
                -- Allow a queued touch release to reach the original control.
                task.wait(.04)
                return true
            end
            why=(guiPoint(b)-old).Magnitude<1 and "LAYOUT" or "HIT"
        end
        return false
    end)
    -- Restore only our own changes, including on STOP, a layout swap or an error.
    if moved then pcall(function() if mover.Parent==parent and mover.Position==moved then mover.Position=before end end) end
    if resized then pcall(function() if b.Parent==owner and b.Size==resized then b.Size=oldSize end end) end
    if moved or resized then task.wait(.015) end
    if not ok then return false,"LAYOUT",tostring(sent) end
    if sent then return true end
    return false,why
end
local skipMethods=UIS.TouchEnabled and {"TOUCH","CLICK","VIM","GUI"} or {"VIM","CLICK","GUI"}
local function resetSkip()
    Skip.firstCheckAt=nil
    Skip.nextAt=0;Skip.lastInfo=-math.huge;Skip.green=false;Skip.red=nil
    Skip.pending=nil;Skip.notBefore=0;Skip.sends=0;Skip.grace=3
    Skip.method=Skip.preferred or 1;Skip.useAlt=Skip.preferredAlt
    Skip.pendingAlt=nil;Skip.lastCode=nil
    Skip.show("WAIT")
end
ensureSkip=function()
    local now=os.clock()
    if now<Skip.nextAt or stopped or not (armed or running) then return end
    Skip.nextAt=now+.10
    if not active() then return end
    -- Start once on the match HUD, even if the hotbar is still loading.
    -- Do not restart on a wave, switch replacement or transition from
    -- waiting for slots to running the strategy. Replay resets the clock.
    if not Skip.firstCheckAt then
        local match=shownChild(pg,"Match")
        if not running and not (match and (shownChild(match,"TopFrame") or autoSkip())) then
            Skip.nextAt=now+.25;Skip.show("WAIT")
            return
        end
        Skip.firstCheckAt=now+Skip.startDelay
        log("AUTOSKIP TIMER | first check in "..Skip.startDelay.."s")
    end
    local remaining=Skip.firstCheckAt-now
    if remaining>0 then
        -- Rounding a fractional start time can put the first frame just
        -- above 30. Clamp the displayed count without moving the deadline.
        Skip.show(tostring(math.min(Skip.startDelay,math.ceil(remaining))).."s")
        Skip.nextAt=math.min(Skip.firstCheckAt,now+.20)
        return
    end
    if not Input.ready() then Skip.show("PAUSE",Input.waitHint or "input paused");return end
    -- A method learned on another layout may no longer work. Preserve
    -- the outstanding confirmation window so rotation cannot double-tap.
    if Skip.view and (Input.size~=Skip.view or Input.origin~=Skip.origin) then
        Skip.preferred=nil;Skip.preferredAlt=nil;Skip.method=1;Skip.useAlt=false
        Skip.pending=nil;Skip.pendingAlt=nil;Skip.red=nil
    end
    Skip.view=Input.size;Skip.origin=Input.origin
    local b,state,source,reason,group=autoSkip()
    if state=="GREEN" then
        Skip.show("ON")
        if not Skip.green then log("AUTOSKIP GREEN | confirmed | "..source) end
        if Skip.pending then
            Skip.preferred=Skip.pending;Skip.preferredAlt=Skip.pendingAlt
            -- A very late first response can arrive after a retry. Allow
            -- more time for subsequent acknowledgements on this client.
            if Skip.sends>1 then Skip.grace=math.min(12,Skip.grace*2) end
        end
        -- A confirmed GREEN ends this attempt. A later RED is a new change
        -- even if it occurs during the previous attempt's grace period.
        Skip.green=true;Skip.red=nil;Skip.method=Skip.preferred or 1
        Skip.pending=nil;Skip.pendingAlt=nil;Skip.useAlt=Skip.preferredAlt;Skip.notBefore=0;Skip.sends=0
        return
    end
    Skip.green=false
    if not b or state~="RED" then
        Skip.red=nil
        if not b then Skip.nextAt=now+.25 end
        if not b then Skip.show("FIND",source)
        else Skip.show("COLOR",tostring(reason).." | "..Skip.detail(b)) end
        return
    end
    -- Require two observations and verify again immediately before pressing.
    if Skip.red~=b then Skip.red=b;Skip.nextAt=now+.05;Skip.show("RED");return end
    if now<Skip.notBefore then return end
    Skip.pending=nil;Skip.pendingAlt=nil
    local alt=Skip.alternative(b,group)
    if not alt then Skip.useAlt=false end
    local blocked,failures={},{}
    local code
    local snapshot=Skip.detail(b)
    -- If no action was sent, another supported method can be tried without
    -- waiting for a nonexistent response. Stop after ONE actual dispatch.
    for _=1,#skipMethods*(alt and 2 or 1) do
        local index=Skip.method
        local method=skipMethods[index]
        local useAlt=Skip.useAlt==true
        local target=useAlt and alt or b
        if alt and not useAlt then Skip.useAlt=true
        else Skip.useAlt=false;Skip.method=index%#skipMethods+1 end
        local direct=method=="GUI" or method=="CLICK"
        local available=not direct or (type(firesignal)=="function" and (method~="CLICK" or target.MouseButton1Click))
        if available and blocked[target]~="all" and (direct or not blocked[target]) then
            local label=method.." "..target.Name
            local sent,why,detail=Skip.press(target,method,b,group)
            if sent then
                -- A dispatched event is not evidence that the game enabled it.
                Skip.sends+=1;Skip.pending=index;Skip.pendingAlt=useAlt
                Skip.notBefore=os.clock()+Skip.grace
                Skip.nextAt=os.clock()+.05
                Skip.show(method)
                local prior=#failures>0 and (" | prior: "..table.concat(failures,", ")) or ""
                log("AUTOSKIP RED | sent "..label.." | awaiting GREEN"..prior.." | "..snapshot)
                return
            end
            if why=="CHANGED" or stopped or not active() or not Input.ready() then
                -- Discard the old press on rotation or a replaced HUD.
                -- Keep observing GREEN while the new layout settles.
                Skip.red=nil;Skip.notBefore=os.clock()+.28
                Skip.method=Skip.preferred or 1;Skip.useAlt=Skip.preferredAlt
                Skip.nextAt=os.clock()+.05;return
            end
            if why=="COVER" then blocked[target]="all"
            elseif why~="INPUT" and not direct then blocked[target]="physical" end
            code=code or why
            failures[#failures+1]=label.." "..tostring(why)..(detail and " "..detail or "")
        end
    end
    Skip.notBefore=os.clock()+.35
    Skip.show(code or "INPUT",table.concat(failures,", ").." | "..snapshot)
end
local function level(m)
    if not m or not m.Parent then return end
    for _,k in ipairs({"Level","level","UpgradeLevel","upgradeLevel"}) do local v=tonumber(m:GetAttribute(k)); if v then return v end end
    for _,n in ipairs(m:GetDescendants()) do if n:IsA("IntValue") or n:IsA("NumberValue") then local k=norm(n.Name); if k=="level" or k=="upgradelevel" then return tonumber(n.Value) end elseif n:IsA("TextLabel") then local v=tonumber(n.Text:lower():match("level%s*:?%s*(%d+)")); if v then return v end end end
end
local function pos(m) local ok,v=pcall(function() return m:GetPivot().Position end); return ok and v or nil end
local function vec(a) return Vector3.new(a[1],a[2],a[3]) end
local function distance(a,b) return (a-b).Magnitude end
local function troops() local f=workspace:FindFirstChild("Troops"); return f and f:GetChildren() or {} end
local actualPlacement={}
-- Round-local identity and position; never write into the recorded actions.
local Bound={models={},history={}}
function Bound.belongs(m,name)
    local folder=workspace:FindFirstChild("Troops")
    return folder and m and m.Parent==folder and m:IsA("Model") and norm(m.Name)==norm(name)
end
function Bound.other(a,m,q)
    for key,other in pairs(Bound.models) do
        if key~=a.Key and norm(other.Name)==norm(a.Name) then
            if other==m then return true end
            local old=actualPlacement[key]
            -- Do not claim a returned/streamed-in copy of a previous purchase.
            if not Bound.belongs(other,a.Name) and old and q and distance(old,q)<=1.6 then return true end
        end
    end
    return false
end
local function locate(a)
    local p=actualPlacement[a.Key]
    if not p then return nil,"ABSENT" end
    local current=Bound.models[a.Key]
    if Bound.belongs(current,a.Name) then return current,"FOUND" end
    local found
    for _,m in ipairs(troops()) do
        if Bound.belongs(m,a.Name) then
            local q=pos(m)
            if q and Vector2.new(q.X-p.X,q.Z-p.Z).Magnitude<=1.6 and not Bound.other(a,m,q) then
                if found then return nil,"AMBIGUOUS" end
                found=m
            end
        end
    end
    if found then Bound.models[a.Key]=found;actualPlacement[a.Key]=pos(found) or p end
    return found,found and "FOUND" or "ABSENT"
end
function Bound.snapshot(a)
    local snapshot={instances={},positions={}}
    for _,m in ipairs(troops()) do
        if Bound.belongs(m,a.Name) then
            snapshot.instances[m]=true
            local q=pos(m);if q then snapshot.positions[#snapshot.positions+1]={model=m,pos=q} end
        end
    end
    return snapshot
end
-- Keep dispatched purchase evidence across retries, even when the preview stays open.
function Bound.near(q,p)
    local dx,dz=q.X-p[1],q.Z-p[3]
    return dx*dx+dz*dz<=2.5*2.5 and math.abs(q.Y-p[2])<=2
end
function Bound.reservedForOther(a,m,q)
    for key,entries in pairs(Bound.history) do
        if key~=a.Key and not Bound.models[key] then
            for _,e in ipairs(entries) do
                if e.name==a.Name and not e.snapshot.instances[m] and Bound.near(q,e.pos) then return true end
            end
        end
    end
    return false
end
function Bound.observe(a,snapshot)
    local found,foundPos,count=nil,nil,0
    for _,m in ipairs(troops()) do
        if Bound.belongs(m,a.Name) and not snapshot.instances[m] then
            local q=pos(m)
            if q and not Bound.other(a,m,q) and not Bound.reservedForOther(a,m,q) then
                local oldCopy=false
                for _,entry in ipairs(snapshot.positions) do
                    if not Bound.belongs(entry.model,a.Name) and distance(entry.pos,q)<=1.6 then oldCopy=true;break end
                end
                if not oldCopy then found,foundPos,count=m,q,count+1 end
            end
        end
    end
    if count==1 and Bound.near(foundPos,a.Pos) then return found,foundPos,count end
    return nil,nil,count
end
function Bound.bind(a,m,q)
    if not q or not Bound.belongs(m,a.Name) or Bound.other(a,m,q) then return false end
    actualPlacement[a.Key]=q;Bound.models[a.Key]=m;Bound.history[a.Key]=nil
    log(string.format("PLACE BOUND | %s | %s | actual=%.4f,%.4f,%.4f | round only",a.Key,a.Name,q.X,q.Y,q.Z))
    return true
end
-- Recover only a unique, unassigned model near a previously dispatched placement.
-- An arbitrary extra model or an old copy is not enough to assign an identity.
function Bound.recover(a)
    local entries=Bound.history[a.Key]
    if not entries or Bound.models[a.Key] then return nil end
    local found,foundPos
    for _,m in ipairs(troops()) do
        if Bound.belongs(m,a.Name) then
            local q=pos(m)
            if q and not Bound.other(a,m,q) and not Bound.reservedForOther(a,m,q) then
                local eligible=false
                for _,e in ipairs(entries) do
                    if not e.snapshot.instances[m] and Bound.near(q,e.pos) then
                        local oldCopy=false
                        for _,old in ipairs(e.snapshot.positions) do
                            if distance(old.pos,q)<=.35 then oldCopy=true;break end
                        end
                        if not oldCopy then eligible=true;break end
                    end
                end
                if eligible then
                    if found and found~=m then return nil,"AMBIGUOUS" end
                    found,foundPos=m,q
                end
            end
        end
    end
    if found and Bound.bind(a,found,foundPos) then
        log("PLACE LATE RECOVERY | "..a.Key.." | unique unassigned model at previous click site")
        return found
    end
end
local function preview()
    local f=workspace:FindFirstChild("PlacingModels"); if not f then return end
    for _,m in ipairs(f:GetDescendants()) do if m:IsA("Model") then for _,n in ipairs(names) do if norm(m.Name)==norm(n) then return m,n end end end end
end
local function inspectRoot()
    local match=shownChild(pg,"Match"); local n=match and match:FindFirstChild("InspectMenu",true)
    if n and visible(n) then return n end
    for _,x in ipairs(pg:GetDescendants()) do
        if norm(x.Name)=="inspectmenu" and visible(x) then return x end
    end
end
-- Parse only complete price strings; never interpret arbitrary damage/level text as cash.
local function upgradeMoney(raw,allowPlain)
    local t=tostring(raw or ""):gsub("<[^>]*>",""):lower()
    t=t:gsub("\194\160"," "):gsub("\226\128\175"," ")
    t=t:match("^%s*(.-)%s*$")
    local explicit=false
    for _,prefix in ipairs({"upgrade%s*cost","upgrade%s*price","upgrade","cost","price"}) do
        local rest=t:match("^"..prefix.."%s*[:%-]?%s*(.+)$")
        if rest then t=rest;explicit=true;break end
    end
    t=t:gsub("%s","")
    if t:sub(1,1)=="$" then explicit=true;t=t:sub(2) end
    if t:sub(-1)=="$" then explicit=true;t=t:sub(1,-2) end
    if not explicit and not allowPlain then return nil end
    local amount,suffix=t:match("^([%d,%.]+)([kmb]?)$")
    if not amount then return nil end
    if amount:find(",",1,true) then
        local whole=amount:match("^([^%.]+)")
        local first,tail=whole:match("^(%d+)(,.*)$")
        if not first or #first>3 then return nil end
        while #tail>0 do
            local group,rest=tail:match("^,(%d%d%d)(.*)$")
            if not group then return nil end
            tail=rest
        end
    end
    if suffix=="" and amount:find("%.") then return nil end
    local v=tonumber((amount:gsub(",","")))
    if not v or v<=0 then return nil end
    return math.floor(v*(({k=1e3,m=1e6,b=1e9})[suffix] or 1)+.5)
end
local function inspectPrice(r,b)
    local tiers={{},{},{},{}}
    local evidence={}
    local function consider(n)
        if not visible(n) then return end
        local raw=txt(n)
        if raw=="" then return end
        local inside=n==b or n:IsDescendantOf(b)
        local node=n;local costField,upgradeField,excluded=false,false,false
        while node and node~=r do
            local k=norm(node.Name)
            if k:find("sell",1,true) or k:find("refund",1,true) or k:find("damage",1,true) or k:find("range",1,true) or k:find("cooldown",1,true) or k:find("income",1,true) or k:find("level",1,true) or k:find("balance",1,true) then excluded=true end
            if k:find("cost",1,true) or k:find("price",1,true) then costField=true end
            if k:find("upgrade",1,true) then upgradeField=true end
            node=node.Parent
        end
        if excluded then return end
        local clean=raw:gsub("<[^>]*>",""):lower()
        local explicitlyUpgrade=clean:match("^%s*upgrade%s*cost") or clean:match("^%s*upgrade%s*price")
        local tier
        if explicitlyUpgrade or (costField and (inside or upgradeField)) then tier=1
        elseif inside then tier=2
        elseif upgradeField then tier=3
        elseif costField and n:IsA("GuiObject") and onScreen(n) and (midpoint(n)-midpoint(b)).Magnitude<math.max(45,workspace.CurrentCamera.ViewportSize.Y*130/800) then tier=4 end
        if not tier then return end
        local price=upgradeMoney(raw,tier<=3 or costField)
        if price then tiers[tier][price]=true;evidence[#evidence+1]=n.Name.."="..raw:sub(1,50) end
    end
    consider(b)
    for _,n in ipairs(r:GetDescendants()) do if n~=b then consider(n) end end
    for i,values in ipairs(tiers) do
        local count,price=0,nil
        for v in pairs(values) do count=count+1;price=v end
        if count==1 then return price,"tier "..i end
        if count>1 then return nil,"conflicting price fields tier "..i..": "..table.concat(evidence,"; ") end
    end
    return nil,"no readable upgrade price field"
end
local function inspect(a)
    local r=inspectRoot(); if not r then return nil,"menu closed" end
    local match=false; local lv; local levels={};local currentLevels={}
    for _,n in ipairs(r:GetDescendants()) do
        if visible(n) then
            local t=txt(n):gsub("<[^>]*>",""); local k=norm(t); local wanted=norm(a.Name)
            if k==wanted or k:sub(1,#wanted)==wanted and #k<=#wanted+18 then match=true end
            local l=tonumber(t:lower():match("level%s*:?%s*(%d+)") or t:lower():match("^%s*lv%.?%s*:?%s*(%d+)"))
            local kname=norm(n.Name);local explicit=kname=="currentlevel" or kname=="currentleveltext" or kname=="currentlevellabel" or t:lower():match("^%s*current%s+level%s*:?")
            if explicit and not l then l=tonumber(t:match("^%s*(%d+)%s*$")) end
            if l then
                local ancestor=n;local future=false
                while ancestor and ancestor~=r do
                    local k=norm(ancestor.Name)
                    if k=="upgradebutton" or k:find("nextlevel",1,true) or k:find("upgradepreview",1,true) or k:find("nextstats",1,true) then future=true;break end
                    ancestor=ancestor.Parent
                end
                if not future and not t:lower():match("^%s*next%s+level") then
                    levels[l]=true;if explicit then currentLevels[l]=true end
                end
            end
        end
    end
    local countLevels=0; for l in pairs(next(currentLevels) and currentLevels or levels) do lv=l;countLevels=countLevels+1 end
    if not match then return nil,"wrong or unreadable unit title" end
    if countLevels~=1 then return nil,"level unreadable or ambiguous" end
    if a.Kind=="Sell" then
        local candidates={}
        for _,n in ipairs(r:GetDescendants()) do
            if n:IsA("GuiButton") and onScreen(n) then
                local k=norm(n.Name);local t=norm(txt(n))
                if k=="sellbutton" or k=="sell" or t=="sell" or t=="sellunit" or t=="selltroop" then
                    candidates[#candidates+1]=n
                end
            end
        end
        if #candidates~=1 then return nil,"SellButton missing or ambiguous: "..#candidates end
        return {root=r,button=candidates[1],level=lv,cost=0,priceSource="sell control"}
    end
    -- Narrow clients can keep a hidden copy of the full inspect layout.
    -- Only one live Upgrade is eligible. Reject Sell/Target branches even
    -- when their button reuses the same template name.
    local b
    for _,candidate in ipairs(r:GetDescendants()) do
        if candidate.Name=="UpgradeButton" and candidate:IsA("GuiButton") and onScreen(candidate) then
            local safe=true
            local node=candidate
            while node and node~=r do
                local k=norm(node.Name);local label=norm(txt(node))
                if k:find("sell",1,true) or k:find("target",1,true)
                    or label:find("^sell") or label:find("^target") then safe=false;break end
                node=node.Parent
            end
            if safe then
                if b then return nil,"ambiguous UpgradeButton" end
                b=candidate
            end
        end
    end
    if not b then return nil,"UpgradeButton missing or offscreen" end
    local price,source=inspectPrice(r,b)
    if not price then return nil,"live upgrade cost unreadable or ambiguous: "..source end
    return {root=r,button=b,level=lv,cost=price,priceSource=source}
end
local savedCamera
local function aim(target,offset,clearPoint,root)
    local c=workspace.CurrentCamera; if not c then return end
    if not savedCamera or savedCamera.c~=c then savedCamera={c=c,kind=c.CameraType,frame=c.CFrame,subject=c.CameraSubject} end
    local desired=CFrame.lookAt(target+offset,target)
    local v=c.ViewportSize
    local nextPoint
    if clearPoint then
        local centerPixel=Vector2.new(math.floor(v.X*.5+.5),math.floor(v.Y*.5+.5))
        nextPoint=Input.world(c,centerPixel,root) and centerPixel or Input.freeWorld(c,root)
        if not nextPoint then Input.block("no free world point");return end
        -- Even the apparent centre can differ from the optical axis (asymmetric
        -- insets and odd viewport sizes). Use the actual ray for the integer pixel.
        local ray=c:ViewportPointToRay(nextPoint.X,nextPoint.Y)
        local basis=c.CFrame
        local front=ray.Direction:Dot(basis.LookVector)
        if front<=.01 then Input.block("projection unavailable");return end
        local side=ray.Direction:Dot(basis.RightVector)
        local vertical=ray.Direction:Dot(basis.UpVector)
        -- Rotate around the original camera position. Translating the whole
        -- camera sideways would also move the picking ray through nearby troops.
        -- Map the local pixel direction (side,vertical,front) onto the intended
        -- viewing direction by the shortest rotation, preserving the up vector.
        local lateral=desired.RightVector*side+desired.UpVector*vertical
        local forward=desired.LookVector*front-lateral
        local up=desired.UpVector+(desired.LookVector-lateral/(1+front))*vertical
        desired=CFrame.lookAt(desired.Position,desired.Position+forward*16,up)
    end
    -- Reuse the live pose after selecting a slot, then project again with current viewport.
    local same=c.CameraType==Enum.CameraType.Scriptable and (c.CFrame.Position-desired.Position).Magnitude<.01
        and c.CFrame.LookVector:Dot(desired.LookVector)>.99999 and c.CFrame.UpVector:Dot(desired.UpVector)>.99999
    if not same then
        c.CameraType=Enum.CameraType.Scriptable;c.CFrame=desired
        Pace.pause(.028,.09)
    end
    if workspace.CurrentCamera~=c then return end
    -- Reject a stale camera pose rather than clicking at a mismatched projection.
    if (c.CFrame.Position-desired.Position).Magnitude>.25 or c.CFrame.LookVector:Dot(desired.LookVector)<.999 then
        task.wait(.06)
        if workspace.CurrentCamera~=c or (c.CFrame.Position-desired.Position).Magnitude>.25 or c.CFrame.LookVector:Dot(desired.LookVector)<.999 then
            log("CAMERA NOT READY | expected="..tostring(desired.Position).." | actual="..tostring(c.CFrame.Position));return
        end
    end
    local p,on=c:WorldToViewportPoint(target)
    if c.ViewportSize~=v then Input.block("viewport changed");return end
    if clearPoint and (not on or (nextPoint and
        (math.abs(p.X-nextPoint.X)>.6 or math.abs(p.Y-nextPoint.Y)>.6))
        or not Input.world(c,Vector2.new(math.floor(p.X+.5),math.floor(p.Y+.5)),root)) then
        Input.block("reprojected point covered");return
    end
    if on and p.X>2 and p.Y>2 and p.X<v.X-2 and p.Y<v.Y-2 then return p,c end
end
local function restoreCamera()
    if savedCamera then local s=savedCamera; savedCamera=nil; pcall(function() if workspace.CurrentCamera==s.c then s.c.CFrame=s.frame;s.c.CameraSubject=s.subject;s.c.CameraType=s.kind end end) end
end
local function rayFrom(c,p,params)
    local r=c:ViewportPointToRay(p.X,p.Y); return workspace:Raycast(r.Origin,r.Direction*350,params)
end
local function ground(a)
    local p=vec(a.Pos); local excludes={}; for _,n in ipairs({"Troops","PlacingModels"}) do local f=workspace:FindFirstChild(n); if f then excludes[#excludes+1]=f end end; if player.Character then excludes[#excludes+1]=player.Character end
    local params=RaycastParams.new();params.FilterType=Enum.RaycastFilterType.Exclude;params.FilterDescendantsInstances=excludes
    -- Recorded pivot is not the ground. Find a surface directly below it,
    -- never replace X/Z or invent a fixed height from the old map.
    local hit=workspace:Raycast(p+Vector3.new(0,.1,0),Vector3.new(0,-25,0),params)
    if not hit or hit.Normal.Y<.85 then return end
    return hit.Position,params
end
local confirmed,uncertain,done,placeClicks={},{},{},{}
-- v2: distinguish selection failure from aim failure; remember only witnessed
-- successful UI methods, never send a placement without a real matching preview.
local selectMethod={}
local function selectionMethods(name)
    local order={};local seen={}
    local function add(m) if m and not seen[m] and (m~="GUI" or type(firesignal)=="function") then seen[m]=true;order[#order+1]=m end end
    add(selectMethod[name])
    -- In the failed round, T7 and T8 both needed GUI after a 1.3 s VIM timeout.
    add("GUI")
    if UIS.TouchEnabled then add("TOUCH") end
    add("VIM")
    return order
end
local function clearPreview()
    local m,n=preview(); if not m then return true end
    for _,method in ipairs(selectionMethods(n)) do
        local live,liveName=preview()
        if not live then return true end
        if liveName~=n or not active() then return false end
        local b=hotbar()[slot[n]]; if not b then return false end
        log("DESELECT | "..n.." | "..method)
        if tapButton(b,method,function()
            local current,identity=preview()
            return active() and current==live and identity==n and hotbar()[slot[n]]==b
        end) and waitFor(1.4,function() return preview()==nil end) then return true end
    end
    return false
end
local function selectPreview(a)
    local model,n=preview()
    if model and n==a.Name then return model end
    if model and not clearPreview() then return nil,"wrong preview: "..tostring(n) end
    for _,method in ipairs(selectionMethods(a.Name)) do
        if not active() then return nil,"stopped" end
        model,n=preview()
        if model and n==a.Name then return model end
        if model then return nil,"unexpected preview: "..tostring(n) end
        local b=hotbar(true)[slot[a.Name]]
        if not b then Input.block("waiting for mapped hotbar");return nil,"hotbar not ready" end
        local p=guiPoint(b)
        log(string.format("SELECT %s | slot=%d | %s | %.0f,%.0f | %s",a.Key,slot[a.Name],method,p.X,p.Y,b:GetFullName()))
        if tapButton(b,method,function()
            return active() and not preview() and hotbar()[slot[a.Name]]==b
        end) then
            local picked,pickedName=waitFor(1.2,preview)
            if picked then
                if pickedName~=a.Name then
                    log("WRONG PREVIEW | expected="..a.Name.." actual="..tostring(pickedName))
                    return nil,"wrong hotbar slot or stale preview"
                end
                selectMethod[a.Name]=method
                log("PREVIEW READY | "..a.Key.." | "..a.Name.." | "..method)
                return picked
            end
        end
        log("SELECT FAILED | "..a.Key.." | "..method.." | no matching preview observed")
    end
    return nil,"no preview after available UI methods"
end
local MAX_PLACE_CLICKS=6
local placeMethod={}
local placeView={}
local function placementOutcome(debit,after,before,unknownModel,hasPreview)
    if unknownModel then return "HOLD","new unassigned same-type model" end
    if debit or not after or after<before then return "HOLD","possible purchase debit or missing balance" end
    if not hasPreview then return "RECHECK","preview disappeared without observed debit" end
    return "RETRY","no purchase evidence"
end
-- Shared strict placement geometry. All coordinates come from the recording or live viewport.
local Exact={xz=.20,y=.35,angle=3}
function Exact.pose(m,a,previewOnly)
    if not m or not m.Parent or not a.Pivot or #a.Pivot~=12 then return false,"missing recorded or live pose" end
    local ok,cf=pcall(function() return m:GetPivot() end)
    if not ok then return false,"pivot unavailable" end
    local target=CFrame.new(table.unpack(a.Pivot))
    local delta=cf.Position-target.Position
    local xz=math.sqrt(delta.X*delta.X+delta.Z*delta.Z)
    local angle=math.deg(math.acos(math.clamp((cf.RightVector:Dot(target.RightVector)+cf.UpVector:Dot(target.UpVector)+cf.LookVector:Dot(target.LookVector)-1)/2,-1,1)))
    local detail=string.format("xz=%.3f y=%.3f angle=%.2f",xz,math.abs(delta.Y),angle)
    return xz<=Exact.xz and (previewOnly or math.abs(delta.Y)<=Exact.y) and angle<=Exact.angle,detail,xz,angle
end
function Exact.describe(m,a)
    local actual=pos(m)
    local goal=vec(a.Pos)
    local _,detail=Exact.pose(m,a,false)
    local function xyz(p)
        if not p then return "nil" end
        return string.format("%.4f,%.4f,%.4f",p.X,p.Y,p.Z)
    end
    return "target="..xyz(goal).." | actual="..xyz(actual).." | "..detail
end
function Exact.find(a)
    -- Only previously bound units may be found here. Never infer a new purchase
    -- from the recorded target coordinates.
    return locate(a)
end
function Exact.rotate(a)
    -- Use only an ordinary Rotate button or the normal R key; verify the result.
    for turn=0,4 do
        ensureSkip()
        local m,n=preview();if not m or n~=a.Name then return false,"preview lost during rotation" end
        local _,detail,_,angle=Exact.pose(m,a,true)
        if angle and angle<=Exact.angle then return true end
        if turn==4 or not angle or not active() then return false,"rotation unconfirmed: "..detail end
        local buttons={}
        local match=shownChild(pg,"Match")
        if not match or not Input.ready() then return false,"placement controls not ready" end
        for _,b in ipairs(match:GetDescendants()) do
            if b:IsA("GuiButton") and visible(b) and onScreen(b) then
                local k=norm(b.Name);local text=norm(txt(b))
                if k=="rotate" or k=="rotatebutton" or k=="rotationbutton" then buttons[#buttons+1]=b end
            end
        end
        local sent=false
        if #buttons==1 then
            sent=tapButton(buttons[1],type(firesignal)=="function" and "GUI" or nil,function()
                return active() and preview()==m and buttons[1]:IsDescendantOf(match)
            end)
        elseif #buttons==0 and not UIS.TouchEnabled and UIS.KeyboardEnabled and Input.ready() then
            sent=pcall(function() VIM:SendKeyEvent(true,Enum.KeyCode.R,false,game);task.wait(.06);VIM:SendKeyEvent(false,Enum.KeyCode.R,false,game) end)
            if not sent then pcall(function() VIM:SendKeyEvent(false,Enum.KeyCode.R,false,game) end) end
        end
        if not sent then return false,"rotation input unavailable or ambiguous" end
        task.wait(.12)
        local live,ln=preview(); if not live or ln~=a.Name then return false,"preview lost after rotation" end
        local _,newDetail,_,newAngle=Exact.pose(live,a,true)
        log("EXACT ROTATE | "..a.Key.." | "..newDetail)
        if not newAngle or math.abs(newAngle-angle)<.1 then return false,"rotation did not respond" end
    end
    return false,"rotation not verified"
end
function Exact.hover(a,c,x,y)
    if not active() or workspace.CurrentCamera~=c then return nil,"camera unavailable" end
    local v=c.ViewportSize
    x=math.floor(x+.5);y=math.floor(y+.5)
    -- Dynamic margin; never probe outside the live viewport.
    if not Input.inside(Vector2.new(x,y),v) then Input.block("hover outside viewport");return nil,"hover outside viewport" end
    local q=Vector2.new(x,y)
    if not Input.world(c,q,inspectRoot()) then Input.block("placement area covered");return nil,"unsafe hover" end
    local pose=c.CFrame
    local ok=pcall(function() VIM:SendMouseMoveEvent(x,y,game) end)
    if not ok then return nil,"hover input unavailable" end
    Pace.pause(.05,.08)
    if not active() or not Input.world(c,q,inspectRoot()) or c.ViewportSize~=v or (c.CFrame.Position-pose.Position).Magnitude>.05 or c.CFrame.LookVector:Dot(pose.LookVector)<.9999 then
        Input.block("hover changed");return nil,"camera or viewport changed"
    end
    local ghost,n=preview(); if not ghost or n~=a.Name then return nil,"preview unavailable" end
    local p=pos(ghost); if not p then return nil,"preview position unavailable" end
    return p,nil,x,y
end
function Exact.solve(ax,az,bx,bz,dx,dz)
    local det=ax*bz-bx*az
    if math.abs(det)<.000001 then return nil end
    return Vector2.new((dx*bz-bx*dz)/det,(ax*dz-dx*az)/det)
end
-- Prefer a measured correction at the same safe pixel. When a scaled HUD
-- places that pixel directly beside a button, probing right/down can hit it.
function Exact.probe(a,c,x,y,dx,dy)
    for _,sign in ipairs({1,-1,.5,-.5}) do
        local px,py=math.floor(x+sign*dx+.5),math.floor(y+sign*dy+.5)
        if (px~=x or py~=y) and Input.world(c,Vector2.new(px,py),inspectRoot()) then
            local p,why=Exact.hover(a,c,px,py)
            return p,why,dx~=0 and px-x or py-y
        end
    end
    Input.block("no clear preview sample")
    return nil,"preview sample covered"
end
function Exact.align(a,c,p)
    local goal=vec(a.Pos)
    local v=c.ViewportSize
    local frame=c.CFrame
    local good,why=Exact.rotate(a);if not good then return nil,why end
    local adjusted=false
    local x,y=math.floor(p.X+.5),math.floor(p.Y+.5)
    for iter=1,5 do
        -- Only before a new hover sample, never during the final commit.
        ensureSkip()
        if not active() then return nil,"match ended" end
        if workspace.CurrentCamera~=c or c.ViewportSize~=v or not Input.ready() then
            Input.block("projection changed before alignment")
            return nil,"projection changed before alignment"
        end
        local q,err,xx,yy=Exact.hover(a,c,x,y);if not q then return nil,err end
        x,y=xx,yy
        local ghost,n=preview();local aligned,detail=Exact.pose(ghost,a,true)
        log("EXACT PREVIEW | "..a.Key.." | "..detail.." | screen="..x..","..y)
        if n==a.Name and aligned then
            Pace.pause(.035,.06)
            local live,ln=preview();local stable,dd=Exact.pose(live,a,true)
            if ln==a.Name and stable and workspace.CurrentCamera==c and c.ViewportSize==v and (c.CFrame.Position-frame.Position).Magnitude<=.05 and c.CFrame.LookVector:Dot(frame.LookVector)>=.9999 then
                log("EXACT ALIGNED | "..a.Key.." | "..dd)
                return Vector2.new(x,y)
            end
            return nil,"preview or camera changed before click"
        end
        local correction=Vector3.new(goal.X-q.X,0,goal.Z-q.Z)
        if not adjusted and n==a.Name and correction.Magnitude>Exact.xz and correction.Magnitude<=4
            and c.CameraType==Enum.CameraType.Scriptable and c.CFrame==frame then
            -- Translate the view parallel to the placement plane. Unit positions
            -- and tolerances stay unchanged. A new live preview must confirm it.
            adjusted=true
            local origin=frame.Position+correction
            local desired=CFrame.lookAt(origin,origin+frame.LookVector*16,frame.UpVector)
            c.CFrame=desired
            Pace.pause(.035,.06)
            if not active() or workspace.CurrentCamera~=c or c.ViewportSize~=v or not Input.ready()
                or (c.CFrame.Position-origin).Magnitude>.05 or c.CFrame.LookVector:Dot(desired.LookVector)<.9999 then
                Input.block("view changed during preview adjustment")
                return nil,"view changed during preview adjustment"
            end
            frame=c.CFrame
            continue
        end
        local step=math.max(2,math.floor(math.min(v.X,v.Y)*.025+.5))
        local px,ex,sx=Exact.probe(a,c,x,y,step,0);if not px then return nil,ex end
        local py,ey,sy=Exact.probe(a,c,x,y,0,step);if not py then return nil,ey end
        local shift=Exact.solve((px.X-q.X)/sx,(px.Z-q.Z)/sx,(py.X-q.X)/sy,(py.Z-q.Z)/sy,goal.X-q.X,goal.Z-q.Z)
        if not shift then return nil,"preview not responsive to cursor movement" end
        local limit=math.min(v.X,v.Y)*.12
        x=x+math.clamp(shift.X,-limit,limit);y=y+math.clamp(shift.Y,-limit,limit)
    end
    return nil,"preview cannot reach recorded tolerance"
end
function Exact.commit(a,c,p)
    if not active() or workspace.CurrentCamera~=c then return false,false,"camera or match changed" end
    local frame,viewport=c.CFrame,c.ViewportSize
    local _,why,x,y=Exact.hover(a,c,p.X,p.Y)
    if not x then return false,false,why end
    local ghost,name=preview()
    local precise,detail=Exact.pose(ghost,a,true)
    if name~=a.Name or not precise then return false,false,"final hover mismatch: "..detail end
    if not active() or workspace.CurrentCamera~=c or c.ViewportSize~=viewport or
       (c.CFrame.Position-frame.Position).Magnitude>.05 or c.CFrame.LookVector:Dot(frame.LookVector)<.9999 then
        return false,false,"camera changed before commit"
    end
    local balance=cash()
    if not balance or balance<a.CostEstimate then return false,false,"cash changed before commit" end
    -- Keep the exact calibrated mouse coordinate; do not send a touch or another move.
    log("EXACT COMMIT | "..a.Key.." | VIM same cursor | "..x..","..y.." | "..detail)
    if not Input.world(c,Vector2.new(x,y),inspectRoot()) or preview()~=ghost or not active() then
        Input.block("placement no longer clear");return false,false,"waiting for free placement point"
    end
    local ok,err=pcall(function()
        VIM:SendMouseButtonEvent(x,y,0,true,game,0)
        VIM:SendMouseButtonEvent(x,y,0,false,game,0)
    end)
    if not ok then
        pcall(function() VIM:SendMouseButtonEvent(x,y,0,false,game,0) end)
        log("EXACT INPUT UNCERTAIN | "..a.Key.." | "..tostring(err))
    end
    return ok,true,err
end
local function placeAttempt(a,attemptNo)
    local m,why=Exact.find(a); if m then confirmed[a.Key]=true;return "OK","recorded pose observed" end
    if tostring(why):find("POSE MISMATCH",1,true) then return "WAIT",why.."; no duplicate" end
    if why=="AMBIGUOUS" or confirmed[a.Key] or uncertain[a.Key] then return "WAIT","identity or prior purchase unresolved "..a.Key.."; awaiting model, no duplicate" end
    local balance=cash(); if balance==nil or balance<a.CostEstimate then return "WAIT","need placement cash ~"..a.CostEstimate end
    local g,params=ground(a); if not g then return "SELECT_RETRY","ground not visible or sloped" end
    log(string.format("GROUND %s | %.2f,%.2f,%.2f",a.Key,g.X,g.Y,g.Z))
    -- Close views first, deliberately change camera on each attempt.
    local views={Vector3.new(0,3,-.6),Vector3.new(1.5,4,1),Vector3.new(-1.5,4,1),Vector3.new(0,5,1),Vector3.new(2,6,-2),Vector3.new(-2,7,-2)}
    local lastReason="no usable camera ray"
    local order={attemptNo}
    for _,attempt in ipairs(order) do
        local offset=views[attempt]
        if not active() then return "STOP" end
        local late,lateWhy=Exact.find(a); if tostring(lateWhy):find("POSE MISMATCH",1,true) then return "WAIT",lateWhy.."; no duplicate" end; if late then confirmed[a.Key]=true;return "OK","late model confirmed before retry" end
        if (placeClicks[a.Key] or 0)>=MAX_PLACE_CLICKS then return "SELECT_RETRY","placement click limit" end
        local p,c=aim(g,offset,true,inspectRoot())
        if not p or not c then
            log("AIM FAILED | "..a.Key.." | view="..attempt.." | offscreen")
            lastReason="target offscreen"
        else
            local hit=rayFrom(c,p,params)
            local drift=hit and (hit.Position-g).Magnitude or math.huge
            if drift>=.8 then
                log(string.format("AIM FAILED | %s | view=%d | ray drift=%.3f | camera=%s | hit=%s | position=%s | depth=%s",a.Key,attempt,drift,tostring(c.CFrame.Position),hit and hit.Instance:GetFullName() or "none",hit and tostring(hit.Position) or "none",hit and tostring(hit.Distance) or "none"))
                lastReason="ground ray mismatch"
            else
                local pre,selectWhy=selectPreview(a)
                if not active() then return "STOP" end
                if not pre then return "SELECT_RETRY",selectWhy end
                -- GUI selection takes time; recompute projection after it completes.
                p,c=aim(g,offset,true,inspectRoot())
                hit=p and c and rayFrom(c,p,params)
                local current,n=preview()
                if not current or n~=a.Name then
                    log("PREVIEW LOST | "..a.Key.." | before placement")
                    lastReason="preview vanished before placement"
                elseif not hit or (hit.Position-g).Magnitude>=.8 then
                    log("AIM FAILED | "..a.Key.." | camera changed after selection | hit="..(hit and hit.Instance:GetFullName() or "none"))
                    lastReason="ray mismatch after selection"
                else
                    local aligned,alignWhy=Exact.align(a,c,p)
                    if not aligned then
                        log("EXACT WAIT | "..a.Key.." | "..tostring(alignWhy));lastReason=tostring(alignWhy)
                    else
                    p=aligned
                    local before=cash(); if not before or before<a.CostEstimate then return "WAIT","cash changed" end
                    local preexisting=Bound.snapshot(a)
                    local method="VIM"
                    if not active() then return "STOP" end
                    local live,liveName=preview();local precise,poseWhy=Exact.pose(live,a,true)
                    if liveName~=a.Name or not precise or workspace.CurrentCamera~=c then return "SELECT_RETRY","preview changed before input: "..poseWhy end
                    if Bound.recover(a) then
                        confirmed[a.Key]=true;uncertain[a.Key]=nil
                        if preview() then clearPreview() end
                        return "OK","late model confirmed before new input"
                    end
                    local sent,dispatched,commitWhy=Exact.commit(a,c,p)
                    if not dispatched then return "SELECT_RETRY",tostring(commitWhy) end
                    placeClicks[a.Key]=(placeClicks[a.Key] or 0)+1
                    log(string.format("PLACE %s | %s | attempt %d/%d | %s | view=%d | cash=%s | screen=%.0f,%.0f",a.Key,tostring(a.Name),placeClicks[a.Key],MAX_PLACE_CLICKS,method,attempt,tostring(before),p.X,p.Y))
                    Bound.history[a.Key]=Bound.history[a.Key] or {}
                    table.insert(Bound.history[a.Key],{name=a.Name,pos=a.Pos,snapshot=preexisting,at=os.clock()})
                    local debitSeen=false;local lastBalance=before
                    local placed=waitFor(5,function()
                        local c=cash();if c and lastBalance and c<lastBalance then debitSeen=true end;if c then lastBalance=c end
                        local model,q=Bound.observe(a,preexisting)
                        if model and Bound.bind(a,model,q) then return model end
                    end)
                    if placed then confirmed[a.Key]=true;placeMethod[a.Name]=method;placeView[a.Name]=attempt; return "OK","new same-type model confirmed at actual XYZ" end
                    if not active() then return "STOP" end
                    local unknown,q,observedCount=Bound.observe(a,preexisting)
                    if unknown and Bound.bind(a,unknown,q) then confirmed[a.Key]=true;return "OK","new model confirmed after wait" end
                    if observedCount>1 then log("PLACE AMBIGUOUS | "..a.Key.." | new models="..observedCount) end
                    if not sent then uncertain[a.Key]=true;return "WAIT","input outcome uncertain; awaiting model, no blind retry" end
                    local after=cash()
                    local remaining,remainingName=preview()
                    local outcome,reason=placementOutcome(debitSeen,after,before,observedCount>0,remaining~=nil and remainingName==a.Name)
                    if outcome=="RECHECK" then
                        log("PLACE RECHECK | "..a.Key.." | preview changed without debit; waiting 1.5s for delayed observation")
                        local late=waitFor(1.5,function()
                            local live=cash()
                            if live and lastBalance and live<lastBalance then debitSeen=true end
                            if live then lastBalance=live end
                            local model,q=Bound.observe(a,preexisting)
                            if model and Bound.bind(a,model,q) then return model end
                        end)
                        if late then confirmed[a.Key]=true;placeMethod[a.Name]=method;placeView[a.Name]=attempt;return "OK","late new model confirmed at actual XYZ" end
                        if not active() then return "STOP" end
                        unknown,q,observedCount=Bound.observe(a,preexisting);after=cash()
                        if unknown and Bound.bind(a,unknown,q) then confirmed[a.Key]=true;return "OK","late model confirmed after wait" end
                        if observedCount>1 then log("PLACE AMBIGUOUS | "..a.Key.." | new models="..observedCount) end
                        outcome,reason=placementOutcome(debitSeen,after,before,observedCount>0,false)
                        -- After a full grace interval, allow reselection only when
                        -- no purchase evidence was observed. Income can mask debit.
                        if outcome=="RECHECK" then outcome="RETRY" end
                    end
                    if outcome=="HOLD" then
                        uncertain[a.Key]=true
                        log("PLACE UNRESOLVED | "..a.Key.." | "..reason.." | cash="..tostring(before).." -> "..tostring(after).." | new model="..tostring(unknown and pos(unknown)))
                        return "WAIT",reason.."; awaiting model, no blind retry"
                    end
                    lastReason="placement not confirmed; no observed purchase evidence"
                    log("PLACE UNCONFIRMED | "..a.Key.." | input="..tostring(sent).." | cash="..before.." -> "..after.." | reselect preview")
                    if not clearPreview() then return "SELECT_RETRY","preview reset not confirmed" end
                    end -- exact aligned preview
                end
            end
        end
    end
    return "SELECT_RETRY",lastReason
end
-- Bounded attempts, immutable recording, and round-local actual placement binding.
local placeFailures,skippedUnits,skippedActions={},{},{}
local retryOffsets={{0,0},{.60,0},{-.60,0},{0,.85},{0,-.85},{.85,.85}}
local function shiftedPlacement(a,n)
    local offset=retryOffsets[n]
    local p={};for k,v in pairs(a) do p[k]=v end
    p.Pos={a.Pos[1]+offset[1],a.Pos[2],a.Pos[3]+offset[2]}
    p.Pivot={table.unpack(a.Pivot)};p.Pivot[1]=p.Pos[1];p.Pivot[3]=p.Pos[3]
    return p
end
local function clearPlacementSite(a,p)
    local g,params=ground(p)
    if not g then return false,"no flat support" end
    local original=ground(a)
    if original and math.abs(original.Y-g.Y)>.35 then return false,"support height differs" end
    -- Probe around the point for holes, steps, walls and nearby troops.
    for _,d in ipairs({{.45,0},{-.45,0},{0,.45},{0,-.45}}) do
        local probe={Pos={p.Pos[1]+d[1],p.Pos[2],p.Pos[3]+d[2]}}
        local h=ground(probe)
        if not h or math.abs(h.Y-g.Y)>.35 then return false,"uneven support" end
        local obstacle=workspace:Raycast(g+Vector3.new(0,1.1,0),Vector3.new(d[1],0,d[2]),params)
        if obstacle then return false,"obstacle: "..obstacle.Instance.Name end
    end
    for _,t in ipairs(troops()) do
        if t:IsA("Model") then local q=pos(t);if q then
            local dx,dz=q.X-g.X,q.Z-g.Z
            if dx*dx+dz*dz<1.6*1.6 then return false,"occupied site" end
        end end
    end
    if original then
        p.Pos[2]=p.Pos[2]+g.Y-original.Y;p.Pivot[2]=p.Pos[2]
    end
    return true
end
local function skipPlacement(a,why)
    if active() and preview() then clearPreview() end
    if Bound.recover(a) then confirmed[a.Key]=true;uncertain[a.Key]=nil;return "OK","late model recovered before skip" end
    skippedUnits[a.Key]=tostring(why)
    log("PLACE SKIP | "..a.Key.." | "..tostring(why))
    return "SKIP",why
end
local function place(a)
    if not active() then return "STOP" end
    -- Observe a late purchase before checking balance, retry limits or occupancy.
    if Bound.recover(a) then confirmed[a.Key]=true;uncertain[a.Key]=nil;return "OK","late model recovered before retry" end
    -- One old mobile trace showed T1 arriving 7.6 s after a click. Only an
    -- unconfirmed dispatch gets this grace period. A normal purchase never waits.
    local history=Bound.history[a.Key]
    if history and history[#history] and os.clock()-history[#history].at<8.25 then
        return "WAIT","late placement check "..a.Key
    end
    local count=placeFailures[a.Key] or 0
    if count>=MAX_PLACE_CLICKS then return skipPlacement(a,"6 unsuccessful attempts") end
    local balance=cash()
    if balance==nil or balance<a.CostEstimate then return "WAIT","need placement cash ~"..a.CostEstimate end
    local n=count+1
    local candidate=shiftedPlacement(a,n)
    -- Recognize an existing exact candidate before the occupied-site check.
    local existing,identity=Exact.find(candidate)
    if existing then
        confirmed[a.Key]=true
        return "OK","candidate already observed"
    end
    if identity=="AMBIGUOUS" or tostring(identity):find("POSE MISMATCH",1,true) or uncertain[a.Key] or confirmed[a.Key] then
        return skipPlacement(a,"purchase or identity unresolved; no additional click")
    end
    log(string.format("PLACE CANDIDATE | %s | %d/6 | delta=%.2f,%.2f | close camera",a.Key,n,retryOffsets[n][1],retryOffsets[n][2]))
    local valid,reason=clearPlacementSite(a,candidate)
    local priorBlocks=Input.blocked
    local state,why
    if valid then state,why=placeAttempt(candidate,n) else state,why="SELECT_RETRY",reason;log("SITE BLOCKED | "..a.Key.." | "..tostring(reason)) end
    if state=="OK" then
        -- Bound.bind already captured the observed pivot; never overwrite it with
        -- the candidate or the recording, even if the model streams out immediately.
        if not actualPlacement[a.Key] then return skipPlacement(a,"confirmed model has no observed position") end
        return state,why
    end
    if not active() or state=="STOP" then return "STOP" end
    if uncertain[a.Key] or (state=="WAIT" and (tostring(why):find("no duplicate",1,true) or tostring(why):find("no blind retry",1,true))) then
        return skipPlacement(a,"unresolved purchase; no additional click: "..tostring(why))
    end
    if state=="WAIT" then return state,why end
    if Input.blocked~=priorBlocks or not Input.ready() then
        return "SELECT_RETRY","waiting for safe viewport; same placement"
    end
    placeFailures[a.Key]=n
    if n>=MAX_PLACE_CLICKS then return skipPlacement(a,"6 unsuccessful attempts: "..tostring(why)) end
    return "SELECT_RETRY",why
end
-- Read-only geometric ray intersection for ordinary UI targeting. Roblox raycasts
-- can miss visible parts with CanQuery=false. Do not change their properties.
local function rayBox(origin,direction,cf,size,pad)
    local o=cf:PointToObjectSpace(origin)
    local d=cf:VectorToObjectSpace(direction)
    local h=size/2+Vector3.new(pad,pad,pad)
    local near,far=0,350
    for _,axis in ipairs({"X","Y","Z"}) do
        local v,delta,half=o[axis],d[axis],h[axis]
        if math.abs(delta)<1e-7 then
            if math.abs(v)>half then return nil end
        else
            local lo,hi=(-half-v)/delta,(half-v)/delta
            if lo>hi then lo,hi=hi,lo end
            near=math.max(near,lo);far=math.min(far,hi)
            if far<near then return nil end
        end
    end
    return near
end
-- Use actual visible parts of other models, not their coarse combined boxes.
-- Only competing geometry at or in front of the intended target can occlude it.
local function visibleParts(m)
    local parts={}
    for _,p in ipairs(m:GetDescendants()) do
        if p:IsA("BasePart") and p.Transparency<.95 and p.LocalTransparencyModifier<.95 and p.Size.Magnitude<60 then
            parts[#parts+1]={cf=p.CFrame,size=p.Size,name=p.Name}
        end
    end
    return parts
end
local function inspectGeometry(m)
    local targetParts,others=visibleParts(m),{}
    for _,t in ipairs(troops()) do
        if t:IsA("Model") and t~=m then
            local parts=visibleParts(t)
            if #parts==0 then
                local ok,cf,size=pcall(function() return t:GetBoundingBox() end)
                if not ok then return nil,nil end
                parts={{cf=cf,size=size,name="bounds fallback"}}
            end
            others[#others+1]={parts=parts,name=t.Name}
        end
    end
    return targetParts,others
end
local function isolatedVisualRay(c,q,parts,others,a)
    if not parts or #parts==0 or not others then return nil,"geometry unavailable" end
    local ray=c:ViewportPointToRay(q.X,q.Y)
    local nearest
    for _,part in ipairs(parts) do
        local hit=rayBox(ray.Origin,ray.Direction,part.cf,part.size,0)
        if hit and (not nearest or hit<nearest) then nearest=hit end
    end
    if not nearest then return nil,"no visible part on ray" end
    for _,other in ipairs(others) do
        for _,part in ipairs(other.parts) do
            local hit=rayBox(ray.Origin,ray.Direction,part.cf,part.size,.25)
            if hit and hit<=nearest+.5 then
                return nil,string.format("foreground competing %s/%s at %.2f (target %.2f)",other.name,part.name,hit,nearest)
            end
        end
    end
    -- Permit an isolated local ray only if it stays clear of every missing copy.
    if a and (a.Name=="PumpkinFarmer" or a.Name=="UpgradedTitanCameraman") then
        local clearance=a.Name=="PumpkinFarmer" and 12 or 14
        local endpoint=ray.Origin+ray.Direction*(nearest+.5)
        local dx,dz=endpoint.X-ray.Origin.X,endpoint.Z-ray.Origin.Z
        local denom=dx*dx+dz*dz
        for _,record in ipairs(actions) do
            if record.Kind=="Place" and record.Name==a.Name and record.Key~=a.Key and confirmed[record.Key] then
                local bound=locate(record)
                if not bound then
                    local last=actualPlacement[record.Key]
                    if not last then return nil,"missing unit position unknown" end
                    local x,z=last.X-ray.Origin.X,last.Z-ray.Origin.Z
                    local t=denom>1e-8 and math.clamp((x*dx+z*dz)/denom,0,1) or 0
                    local ex,ez=x-t*dx,z-t*dz
                    if ex*ex+ez*ez<=clearance*clearance then return nil,"missing unit near selection ray: "..record.Key end
                end
            end
        end
    end
    local obstruction=workspace:Raycast(ray.Origin,ray.Direction*350)
    if obstruction and obstruction.Distance<nearest-.35 then return nil,"world geometry in front" end
    return nearest
end
local function sleeping(m)
    if not m or not m.Parent then return false end
    for _,key in ipairs({"Sleeping","IsSleeping","Asleep","IsAsleep","sleeping","isSleeping"}) do
        if m:GetAttribute(key)==true then return true end
        local v=m:FindFirstChild(key,true)
        if v and v:IsA("BoolValue") and v.Value==true then return true end
    end
    return false
end
-- A confirmed troop may temporarily disappear or be recreated while being selected.
-- Before a purchase, wait for a fresh observation instead of advancing the macro.
-- Ambiguous identities still fail closed; this helper does not authorize any input.
local function selectionReady(a,m,lv)
    local t,why=locate(a)
    if not t then
        if why=="ABSENT" and confirmed[a.Key] then return "WAIT","target temporarily absent "..a.Key end
        return "DEFER","target "..tostring(why)
    end
    if sleeping(t) then return "WAIT","unit sleeping "..a.Key end
    if t~=m then return "WAIT","target model replaced; reselect "..a.Key end
    local current=level(t)
    if not current then return "WAIT","target level temporarily unavailable "..a.Key end
    if current~=lv then return "WAIT","target level changed; recheck "..a.Key end
    return nil
end
local upgradeDiag={}
local upgradePending,upgradeAttempts={},{}
local inspectRetry={}
local inspectView={}
local function upgradeSnapshot(a,why)
    local now=os.clock(); local last=upgradeDiag[a.Key]
    if last and last.why==why and now-last.at<5 then return end
    upgradeDiag[a.Key]={at=now,why=why}
    local r=inspectRoot(); local m=locate(a); local pieces={}
    if r then
        for _,n in ipairs(r:GetDescendants()) do
            if visible(n) then
                local t=txt(n):gsub("<[^>]*>",""):gsub("[%c]"," ")
                if #t>0 and #pieces<22 then pieces[#pieces+1]=n.Name.."="..t:sub(1,70) end
            end
        end
    end
    log("UPGRADE DIAG | "..a.Key.." | "..tostring(why).." | cash="..tostring(cash()).." | modelLv="..tostring(m and level(m)).." | menu="..(r and r:GetFullName() or "none").." | "..table.concat(pieces,"; "))
end
-- Sale input is sent once. A transient disappearance alone is not confirmation.
-- Require closed menu, target absent continuously, increased cash, and all other
-- known same-name copies still observed. This is client evidence, not server proof.
local salePending={}
local function observeSale(a)
    local pending=salePending[a.Key]
    if not pending then return false end
    local t,why=locate(a)
    local valid=not t and why=="ABSENT" and not inspectRoot() and (cash() or -1)>pending.cash
    if valid then
        for _,p in ipairs(actions) do
            if p.Kind=="Place" and p.Key~=a.Key and p.Name==a.Name and confirmed[p.Key] and not locate(p) then valid=false;break end
        end
    end
    if not valid then pending.since=nil;return false end
    pending.since=pending.since or os.clock()
    if os.clock()-pending.since<1.2 then return false end
    confirmed[a.Key]=nil;salePending[a.Key]=nil
    log("SELL OBSERVED | "..a.Key.." | target absent, menu closed, balance increased; client evidence only")
    return true
end
-- Never reuse an open menu: its labels do not identify a particular copy.
-- Check physical click targets against the current layout, including overlays.
local Dismiss={nextSide=1}
function Dismiss.button(root)
    local found
    for _,b in ipairs(root:GetDescendants()) do
        if b:IsA("GuiButton") and onScreen(b) then
            local key=norm(b.Name)
            local label=txt(b):gsub("<[^>]*>",""):gsub("%s",""):lower()
            local named=key=="closebutton" or key=="exitbutton" or key=="close" or key=="exit"
                or key=="xbutton" or key=="closeicon" or key=="closeinspect"
            local cross=(key=="x" or key=="button" or key=="textbutton") and (label=="x" or label=="×")
            if (named or cross) and not label:find("sell",1,true) and not label:find("upgrade",1,true)
                and not label:find("$",1,true) then
                -- A hidden button, two possible exits or a nested purchase
                -- control is not a reliable way to dismiss the menu.
                local node=b
                while node and node~=root do
                    local k=norm(node.Name)
                    if k:find("sell",1,true) or k:find("upgrade",1,true) or k:find("target",1,true) then return nil end
                    node=node.Parent
                end
                if found then return nil end
                found=b
            end
        end
    end
    return found
end
function Dismiss.clearOfUnits(p,origin)
    local dx,dz=0,0
    if origin then dx,dz=origin.X-p.X,origin.Z-p.Z end
    local span=dx*dx+dz*dz
    local function tooClose(q)
        if not q then return true end
        local x,z=q.X-p.X,q.Z-p.Z
        local t=span>1e-8 and math.clamp((x*dx+z*dz)/span,0,1) or 0
        x,z=x-t*dx,z-t*dz
        return x*x+z*z<14*14
    end
    -- Bindings survive short stream-outs. A missing copy still occupies its site.
    for _,q in pairs(actualPlacement) do if tooClose(q) then return false end end
    for _,t in ipairs(troops()) do
        if t:IsA("Model") and tooClose(pos(t)) then return false end
    end
    return true
end
function Dismiss.safeRay(c,q,point,root)
    if not active() or preview() or inspectRoot()~=root or workspace.CurrentCamera~=c
        or not Input.world(c,q,root) then return false end
    local ray=c:ViewportPointToRay(q.X,q.Y)
    local hit=workspace:Raycast(ray.Origin,ray.Direction*60)
    local folder=workspace:FindFirstChild("Troops")
    if not folder or not hit or hit.Instance:IsDescendantOf(folder) or hit.Normal.Y<.9
        or math.abs(hit.Position.Y-point.Y)>.35 or distance(hit.Position,point)>9
        or not Dismiss.clearOfUnits(hit.Position,ray.Origin) then return false end
    -- A normal world ray can miss non-queryable models. Also intersect the
    -- rounded input ray with every visible part up to the actual ground hit.
    for _,t in ipairs(troops()) do
        if t:IsA("Model") then
            for _,part in ipairs(visibleParts(t)) do
                local depth=rayBox(ray.Origin,ray.Direction,part.cf,part.size,.5)
                if depth and depth<=hit.Distance+.5 then return false end
            end
        end
    end
    return true
end
function Dismiss.previous(a,root)
    local function closed() return not inspectRoot() end
    local b=Dismiss.button(root)
    if b and active() and not preview() and inspectRoot()==root then
        local sent=tapButton(b,type(firesignal)=="function" and "GUI" or nil,function()
            return active() and not preview() and inspectRoot()==root and Dismiss.button(root)==b
        end)
        if sent and waitFor(.35,closed) then return true end
    end
    if closed() then return true end
    local floor,params=ground(a)
    if not floor then return false end
    -- Probe several sides without moving the camera. Aim only if there is
    -- a flat surface well away from every known troop. Bound retries per pass.
    local checks=0
    local sides={{20,0},{-20,0},{0,-20},{0,20},{16,-16},{-16,16},{16,16},{-16,-16}}
    local start=Dismiss.nextSide
    for offset=0,#sides-1 do
        if not active() or preview() then return false end
        if closed() then return true end
        if inspectRoot()~=root then return false end
        local k=(start+offset-1)%#sides+1
        local side=sides[k]
        local probe=floor+Vector3.new(side[1],4,side[2])
        local hit=workspace:Raycast(probe,Vector3.new(0,-8,0),params)
        if hit and hit.Normal.Y>=.9 and math.abs(hit.Position.Y-floor.Y)<2 and Dismiss.clearOfUnits(hit.Position) then
            checks=checks+1;Dismiss.nextSide=k%#sides+1
            local p,c=aim(hit.Position,Vector3.new(.3,23,.4),true,root)
            if p and c then
                -- A narrow layout may cover the center with the menu. For each
                -- alternate pixel check the actual ray, not the original center.
                local span=math.min(c.ViewportSize.X,c.ViewportSize.Y)*.21
                for _,d in ipairs({{0,0},{0,span*.55},{span,0},{-span,0},{0,span},{0,-span},
                    {span*.65,span*.6},{-span*.65,span*.6}}) do
                    local q=Vector2.new(math.floor(p.X+d[1]+.5),math.floor(p.Y+d[2]+.5))
                    local function stillSafe() return Dismiss.safeRay(c,q,hit.Position,root) end
                    if stillSafe() then
                        local sent=tap(q.X,q.Y,UIS.TouchEnabled and "TOUCH" or "VIM",stillSafe)
                        if sent and waitFor(.35,closed) then
                            log("INSPECT CLOSED | "..a.Key.." | clear ground "..k)
                            return true
                        end
                        break
                    end
                end
            end
            if checks>=2 then break end
        end
    end
    return closed()
end
local function upgrade(a,utcPrice)
    local selling=a.Kind=="Sell"
    if selling and salePending[a.Key] then
        if observeSale(a) then return "OK","sale observed" end
        return "WAIT","sale sent; awaiting evidence, no repeated sale "..a.Key
    end
    local m,why=locate(a); if not m then
        if why=="ABSENT" and confirmed[a.Key] then return "WAIT","target temporarily absent "..a.Key end
        return "DEFER","target "..why
    end
    local lv=level(m); if not lv then return "WAIT","target level temporarily unavailable "..a.Key end
    if selling then
        if lv~=a.Level then return "WAIT","sale target level mismatch "..a.Key end
    else
        if lv>=a.Level then upgradePending[a.Key..":"..a.Level]=nil;return "OK","level already reached" end
        if lv~=a.FromLevel then return "DEFER","previous level not reached" end
        local key=a.Key..":"..a.Level
        local pending=upgradePending[key]
        if pending then
            if os.clock()<pending.untilAt then return "WAIT","upgrade confirmation grace "..a.Key end
            -- Re-observe the same bound model and current level before a fresh selection.
            if pending.model~=m then
                pending.model=m;pending.untilAt=os.clock()+.8
                return "WAIT","upgrade target replaced; rechecking "..a.Key
            end
            upgradePending[key]=nil
            log("UPGRADE RECHECK | "..key.." | still Lv"..lv.." | reselect")
        end
    end
    if sleeping(m) then return "WAIT","unit sleeping "..a.Key end
    if preview() and not clearPreview() then return "DEFER","placement preview cannot be deselected safely" end
    local r=inspectRoot()
    if r and not Dismiss.previous(a,r) then
        if not active() then return "STOP" end
        return "SELECT_RETRY","cannot confirm previous InspectMenu closed"
    end
    if not active() then return "STOP" end
    if preview() or inspectRoot() then return "SELECT_RETRY","selection UI changed after close" end
    local changed,reason=selectionReady(a,m,lv);if changed then return changed,reason end
    local folder=workspace:FindFirstChild("Troops"); if not folder then return "DEFER","Troops missing" end
    local params=RaycastParams.new(); params.FilterType=Enum.RaycastFilterType.Include;params.FilterDescendantsInstances={folder}
    local target=pos(m); if not target then return "DEFER","no pivot" end
    -- Aim at body parts rather than an empty bounding-box center. For non-queryable
    -- copies, prefer an isolated visible-part ray when all recorded copies are present.
    -- This is a geometric heuristic, not proof of the game's internal selection.
    local center=target; pcall(function() local cf,size=m:GetBoundingBox(); if size.Y>0 and size.Y<60 then center=cf.Position end end)
    local candidates={}
    for _,part in ipairs(m:GetDescendants()) do
        if part:IsA("BasePart") and part.Transparency<.95 and part.Size.Magnitude<60 then
            local key=norm(part.Name); local priority=0
            if key=="head" or key=="torso" or key=="uppertorso" or key=="lowertorso" then priority=100 end
            local score=priority+math.min(30,part.Size.X*part.Size.Y*part.Size.Z)
            candidates[#candidates+1]={point=part.Position,score=score,name=part.Name}
        end
    end
    table.sort(candidates,function(x,y) return x.score>y.score end)
    local points={{point=center,name="bounds"},{point=target,name="pivot"}}
    for i=1,math.min(12,#candidates) do points[#points+1]=candidates[i] end
    local offsets={Vector3.new(8,16,12),Vector3.new(-10,13,8),Vector3.new(1,22,-12),Vector3.new(18,9,-4),
        Vector3.new(.3,25,.4),Vector3.new(-.3,25,-.4),Vector3.new(-12,19,-12),Vector3.new(12,19,-12)}
    if a.Name=="MedicCameraman" and not selling then
        -- Approach from the side facing away from the nearest tall troop.
        -- Straight down can intersect the roof of a max-level UTC first.
        local side,best=nil,math.huge
        for _,unit in ipairs(troops()) do
            if unit:IsA("Model") and norm(unit.Name)=="upgradedtitancameraman" then
                local q=pos(unit)
                if q then
                    local away=Vector3.new(center.X-q.X,0,center.Z-q.Z)
                    if away.Magnitude>.1 and away.Magnitude<best then side=away.Unit;best=away.Magnitude end
                end
            end
        end
        if side then
            table.insert(offsets,1,side*14+Vector3.new(0,8,0))
            table.insert(offsets,2,side*11+Vector3.new(0,14,0))
        end
    elseif a.Name=="PumpkinFarmer" and not selling then
        offsets={Vector3.new(0,7,1),Vector3.new(3,6,3),Vector3.new(-3,6,3),Vector3.new(0,6,-3),Vector3.new(8,16,12),Vector3.new(-10,13,8),Vector3.new(1,22,-12),Vector3.new(18,9,-4)}
    elseif selling then
        offsets={Vector3.new(0,7,1),Vector3.new(3,5,3),Vector3.new(-3,5,3),Vector3.new(0,3,-2),Vector3.new(8,16,12),Vector3.new(-10,13,8),Vector3.new(1,22,-12),Vector3.new(18,9,-4)}
    end
    local sameLevel=0;local observedCopies=0
    for _,t in ipairs(troops()) do if t:IsA("Model") and norm(t.Name)==norm(a.Name) then
        observedCopies=observedCopies+1;local l=level(t)
        if l==lv then sameLevel=sameLevel+1 end
    end end
    -- Count previously placed copies too: streamed-out models are not proof of absence.
    local recordedCopies=0
    for _,p in ipairs(actions) do if p.Kind=="Place" and p.Name==a.Name and confirmed[p.Key] then recordedCopies=recordedCopies+1 end end
    local allCopiesPresent=observedCopies>=recordedCopies
    local missingUTC=not allCopiesPresent and a.Name=="UpgradedTitanCameraman" and not selling
    local allowGeometry=allCopiesPresent or missingUTC or (a.Name=="PumpkinFarmer" and not selling)
    local state;local chosenGeometry;local lastWhy="no usable selection ray";local clicks=0
    log("INSPECT BEGIN | "..a.Key.." | Lv"..lv.." | same-level="..sameLevel.." | observed="..observedCopies.." | known="..recordedCopies)
    local viewKey=(selling and "Sell:" or "")..a.Key
    local order={};local preferred=inspectView[viewKey] or (missingUTC and 5 or 1)
    -- Bound one selection pass. Resume at the next angle if this pair fails.
    order[1]=preferred
    order[2]=preferred%#offsets+1
    for _,i in ipairs(order) do
        local off=offsets[i]
        if not active() then return "STOP" end
        local transient,reason=selectionReady(a,m,lv); if transient then return transient,reason end
        local p,c=aim(center,off,true)
        local transient,reason=selectionReady(a,m,lv); if transient then return transient,reason end
        if p and c then
            local choices={};local geometric;local geoWhy="no eligible geometry"
            local targetParts,otherBoxes
            local checkedParts=false
            local function geometry(q)
                if not checkedParts then
                    targetParts,otherBoxes=inspectGeometry(m);checkedParts=true
                end
                return isolatedVisualRay(c,q,targetParts,otherBoxes,a)
            end
            for _,candidate in ipairs(points) do
                local q,on=c:WorldToViewportPoint(candidate.point)
                q=Vector2.new(math.floor(q.X+.5),math.floor(q.Y+.5))
                if on and Input.world(c,q) then
                    local hit=rayFrom(c,q,params)
                    if selling then
                        if (not hit or hit.Instance:IsDescendantOf(m)) and not geometric and allCopiesPresent then
                            local depth,reason=geometry(q)
                            geoWhy=reason or "isolated visible part"
                            if depth then geometric={p=q,name=candidate.name,ray="visual isolated",depth=depth} end
                        end
                    elseif hit and hit.Instance:IsDescendantOf(m) then choices[#choices+1]={p=q,name=candidate.name,ray="target"}
                    elseif not hit and not geometric and allowGeometry then
                        -- A unique upgrade level alone does not identify a screen pixel.
                        local depth,reason=geometry(q)
                        geoWhy=reason or "isolated visible part"
                        if depth then geometric={p=q,name=candidate.name,ray="visual isolated",depth=depth} end
                    end
                end
            end
            local choice=choices[1] or geometric
            if geometric and choice==geometric then
                log(string.format("INSPECT GEOMETRY | %s | view=%d | foreground clear | depth=%.2f | copies=%d/%d",a.Key,i,geometric.depth,observedCopies,recordedCopies))
            end
            if choice then
                local transient,reason=selectionReady(a,m,lv); if transient then return transient,reason end
                if preview() or inspectRoot() then return "SELECT_RETRY","selection UI changed before click" end
                local method=(UIS.TouchEnabled and i%2==1) and "TOUCH" or "VIM"
                clicks=clicks+1
                log(string.format("INSPECT CLICK | %s | view=%d | %s | %s | ray=%s | %.0f,%.0f",a.Key,i,method,choice.name,choice.ray,choice.p.X,choice.p.Y))
                local frame=c.CFrame
                local ok=tap(choice.p.X,choice.p.Y,method,function()
                    if c.CFrame~=frame or preview() or inspectRoot() or selectionReady(a,m,lv) then return false end
                    local hit=rayFrom(c,choice.p,params)
                    if hit and not hit.Instance:IsDescendantOf(m) then return false end
                    if choice==geometric then
                        local parts,other=inspectGeometry(m)
                        return isolatedVisualRay(c,choice.p,parts,other,a)~=nil
                    end
                    return hit~=nil
                end)
                if ok then
                    local interrupted,interruptReason
                    state=waitFor(1.15,function()
                        interrupted,interruptReason=selectionReady(a,m,lv)
                        if interrupted then return true end -- exit wait immediately; no upgrade input
                        local st,why=inspect(a);lastWhy=why or "menu level mismatch";return st and st.level==lv and st or nil
                    end)
                    if interrupted then return interrupted,interruptReason end
                    if not active() then return "STOP" end
                    if state then
                        if choice==geometric then chosenGeometry={camera=c,p=choice.p} end
                        inspectView[viewKey]=i
                        log("INSPECT READY | "..a.Key.." | Lv"..state.level.." | $"..state.cost.." | "..state.priceSource);break
                    end
                else lastWhy="input failed" end
                log("INSPECT FAILED | "..a.Key.." | "..lastWhy)
                if inspectRoot() then
                    inspectView[viewKey]=i%#offsets+1
                    upgradeSnapshot(a,lastWhy)
                    if lastWhy=="unit sleeping in InspectMenu" then return "WAIT","unit sleeping "..a.Key end
                    return "SELECT_RETRY","InspectMenu not verified: "..lastWhy
                end
            else
                lastWhy="no target ray; "..(not allowGeometry and "recorded copies not all observed" or geoWhy)
                log("INSPECT RAY FAILED | "..a.Key.." | view="..i.." | "..lastWhy)
            end
        else lastWhy="camera projection failed";log("INSPECT AIM FAILED | "..a.Key.." | view="..i) end
    end
    if not state or state.level~=lv then
        inspectView[viewKey]=order[#order]%#offsets+1
        return "SELECT_RETRY","exact selection not confirmed: "..lastWhy.."; clicks="..clicks
    end
    local before=cash(); if not before or before<state.cost then return "WAIT",selling and "need readable balance before sale" or "need live upgrade price "..state.cost end
    local transient,reason=selectionReady(a,m,lv); if transient then return transient,reason end
    local otherLevels={}; for _,t in ipairs(troops()) do if t:IsA("Model") and t~=m and norm(t.Name)==norm(a.Name) then otherLevels[t]=level(t) end end
    if selling then log("SELL READY | "..a.Key.." | Lv"..lv)
    else log("UPGRADE "..a.Key.." | "..lv.." -> "..a.Level.." | $"..state.cost) end
    if not active() then return "STOP" end
    if a.Key=="T6" and not selling and a.Level>=6 then
        -- Allow the newly opened menu to settle before the final live checks.
        task.wait(.15)
        if not active() then return "STOP" end
    end
    local fresh,freshWhy=inspect(a)
    if not fresh or fresh.root~=state.root or fresh.button~=state.button or fresh.level~=lv or fresh.cost~=state.cost then
        upgradeSnapshot(a,freshWhy or "InspectMenu changed before upgrade")
        -- No input has been issued. Re-select rather than skip the action.
        return "SELECT_RETRY","InspectMenu changed; reselect "..a.Key
    end
    if chosenGeometry then
        local c=workspace.CurrentCamera
        if c~=chosenGeometry.camera then return "DEFER","camera changed before geometric upgrade" end
        local parts,others=inspectGeometry(m)
        local hit=rayFrom(c,chosenGeometry.p,params)
        if hit and not hit.Instance:IsDescendantOf(m) then return "DEFER","competing ray before upgrade" end
        local depth,reason=isolatedVisualRay(c,chosenGeometry.p,parts,others,a)
        if not depth then return "DEFER","geometry changed before upgrade: "..tostring(reason) end
    end
    if sleeping(m) then return "WAIT","unit sleeping "..a.Key end
    local transient,reason=selectionReady(a,m,lv); if transient then return transient,reason end
    local available=cash()
    if not available or available<fresh.cost then return "WAIT","cash changed before upgrade" end
    if utcPrice and (os.clock()>=utcPrice.expires or available>=utcPrice.cost) then
        return "WAIT","return to T7 before farm purchase"
    end
    local attemptKey=a.Key..":"..a.Level
    local attempt=(upgradeAttempts[attemptKey] or 0)+1
    local method=type(firesignal)=="function" and "GUI" or (UIS.TouchEnabled and "TOUCH" or "VIM")
    if not selling then
        local modes=UIS.TouchEnabled and {"TOUCH","VIM"} or {"VIM"}
        if type(firesignal)=="function" then
            table.insert(modes,1,"GUI")
            if a.Key=="T6" and fresh.button.MouseButton1Click then table.insert(modes,2,"CLICK") end
        end
        method=modes[(attempt-1)%#modes+1]
        -- An overlay over Upgrade is not a failed purchase. Leave the verified
        -- menu open and observe it without cycling Close / Select / Upgrade.
        local cam=workspace.CurrentCamera
        local viewport=cam and cam.ViewportSize
        while not Input.point(fresh.button,method) do
            if not active() then return "STOP" end
            Input.block("waiting for clear Upgrade on "..a.Key)
            ensureSkip()
            task.wait(.12)
            if not active() then return "STOP" end
            if not cam or cam~=workspace.CurrentCamera or cam.ViewportSize~=viewport
                or not Input.ready() or inspectRoot()~=fresh.root or preview() then
                return "SELECT_RETRY","layout changed while waiting for Upgrade"
            end
            local transient,reason=selectionReady(a,m,lv);if transient then return transient,reason end
            local check=inspect(a)
            if not check or check.button~=fresh.button or check.level~=lv or check.cost~=fresh.cost then
                return "SELECT_RETRY","menu changed while waiting for Upgrade"
            end
            local live=cash()
            if not live or live<check.cost then return "WAIT","cash changed before upgrade" end
            if utcPrice and (os.clock()>=utcPrice.expires or live>=utcPrice.cost) then return "WAIT","return to T7 before farm purchase" end
        end
        upgradeAttempts[attemptKey]=attempt
    end
    log((selling and "SELL INPUT | " or "UPGRADE INPUT | ")..a.Key.." | "..method.." | balance="..tostring(cash()).." | "..fresh.button:GetFullName())
    if selling then
        -- Set before input: even a failed dispatch can have an uncertain outcome.
        local liveBalance=cash();if liveBalance==nil then return "WAIT","need readable balance before sale" end
        salePending[a.Key]={cash=liveBalance}
    end
    local sent
    local startCash=cash()
    local blocked=Input.blocked
    sent=tapButton(fresh.button,method,function()
        if not active() or preview() or selectionReady(a,m,lv) then return false end
        local current=inspect(a)
        local balance=cash()
        return current and current.root==fresh.root and current.button==fresh.button
            and current.level==lv and current.cost==fresh.cost and balance and balance>=fresh.cost
            and (not utcPrice or (os.clock()<utcPrice.expires and balance<utcPrice.cost))
    end)
    if not sent and Input.blocked~=blocked then
        if selling then salePending[a.Key]=nil else upgradeAttempts[attemptKey]=attempt-1 end
        return "SELECT_RETRY","button covered or changed; no purchase input"
    end
    if selling then
        if not sent then log("SELL INPUT UNCERTAIN | "..a.Key.." | no repeat") end
        if waitFor(4,function() return observeSale(a) end) then return "OK","sale observed" end
        return "WAIT","sale sent; awaiting evidence, no repeated sale "..a.Key
    end
    local debit=false
    local reached=waitFor(1.6,function()
        local t=locate(a)
        if t and (level(t) or 0)>=a.Level then return true end
        local nowCash=cash()
        if startCash and nowCash and nowCash<startCash then debit=true end
    end)
    local wrongCopy=false
    for t,l in pairs(otherLevels) do
        if t.Parent and l and (level(t) or 0)>l then wrongCopy=true;break end
    end
    if reached then upgradePending[attemptKey]=nil;return "OK","target level confirmed" end
    -- Even a failed dispatch can have a delayed result. Do not retry until grace expires,
    -- then read the live level, select again, and verify price and cash as usual.
    if not active() then return "STOP" end
    upgradePending[attemptKey]={model=m,untilAt=os.clock()+(debit and 5 or wrongCopy and 2 or 1.5)}
    log("UPGRADE UNCONFIRMED | "..attemptKey.." | method="..method.." | debit="..tostring(debit)
        .." | before="..tostring(startCash).." | after="..tostring(cash()))
    inspectView[viewKey]=(inspectView[viewKey] or 1)%#offsets+1
    local why=wrongCopy and "different copy changed level" or (sent and "upgrade not yet confirmed" or "upgrade dispatch failed")
    upgradeSnapshot(a,why)
    return "DEFER",why.."; retry after observation"
end
local waitPrices={}
local function process(i,utcPrice)
    local a=actions[i]
    if done[i] then return "OK" end
    if skippedActions[i] then return "SKIP",skippedActions[i] end
    if skippedUnits[a.Key] or (a.Kind=="Sell" and a.AfterKey and skippedUnits[a.AfterKey]) then
        local why="dependent on skipped placement "..(skippedUnits[a.Key] and a.Key or a.AfterKey)
        skippedActions[i]=why;log("ACTION SKIP | #"..i.." | "..why);return "SKIP",why
    end
    local retry=inspectRetry[i]
    if retry and os.clock()<retry.at then return "WAIT","selection cooldown: "..retry.why end
    -- Purchases use cash first; sales have explicit user-specified prerequisites.
    if not active() then return "STOP" end
    if a.Kind=="Sell" then
        if a.AfterKey then
            local prerequisite=false
            for j=1,i-1 do
                local p=actions[j]
                if p.Kind=="Upgrade" and p.Key==a.AfterKey and p.Level==a.AfterLevel and done[j] then prerequisite=true;break end
            end
            if not prerequisite then return "WAIT","sale requires confirmed "..a.AfterKey.." Lv"..a.AfterLevel end
        end
        for j=1,i-1 do
            local p=actions[j]
            if p.Key==a.Key and not done[j] then return "WAIT","sale requires prior action #"..j end
        end
    end
    local price=waitPrices[i]
    if price and os.clock()<price.expires then
        local balance=cash()
        if balance==nil or balance<price.cost then
            -- A delayed purchase may already be visible despite the lower balance.
            local unit=locate(a)
            -- A temporary stream-out cannot invalidate an unaffordable quote.
            -- Recheck the bound unit when the balance reaches the quoted price.
            if not unit or (level(unit) or 0)<a.Level then return "WAIT","need live upgrade price "..price.cost end
        end
    end
    waitPrices[i]=nil
    local state,why
    if a.Kind=="Place" then state,why=place(a)
    elseif not confirmed[a.Key] then return "WAIT","waiting for confirmed placement "..a.Key
    else state,why=upgrade(a,utcPrice) end
    if a.Kind=="Upgrade" and (state=="DEFER" or state=="SELECT_RETRY") then upgradeSnapshot(a,tostring(why)) end
    restoreCamera()
    if state=="SKIP" then
        skippedActions[i]=tostring(why);inspectRetry[i]=nil;waitPrices[i]=nil
        log("ACTION SKIP | #"..i.." | "..tostring(why));return state,why
    end
    if state=="DEFER" then
        -- Do not move on to upgrades when placement has not been confirmed.
        -- place() itself refuses duplicate inputs when a previous purchase is uncertain.
        state="SELECT_RETRY"
    end
    if state=="SELECT_RETRY" then
        local failures=(retry and retry.failures or 0)+1
        Pace.backoff()
        local delay=a.Kind=="Place" and math.min(.8,.12*2^(math.min(failures,3))) or math.min(1,.12*2^(math.min(failures,3)))
        inspectRetry[i]={at=os.clock()+delay,failures=failures,why=tostring(why)}
        log((a.Kind=="Sell" and "SELL RETRY" or a.Kind=="Place" and "PLACEMENT RETRY" or "INSPECT RETRY").." | #"..i.." | camera restored | "..delay.."s | "..tostring(why))
        return "WAIT","selection cooldown: "..tostring(why)
    elseif state=="OK" then inspectRetry[i]=nil end
    if state=="WAIT" and a.Kind=="Upgrade" then
        local live=tonumber(tostring(why):match("^need live upgrade price (%d+)$"))
        if live then waitPrices[i]={cost=live,expires=os.clock()+60} end
    end
    if state=="OK" then
        done[i]=true;waitPrices[i]=nil
        log(string.format("CONFIRMED %d/%d | %s %s | %s",i,#actions,a.Kind,a.Key,why or ""))
    end
    return state,why
end
local function runRound()
    running=true;stopped=false;armed=false;roundCount=roundCount+1
    confirmed,uncertain,done,placeClicks={},{},{},{};waitPrices={};upgradeDiag={};upgradePending={};upgradeAttempts={};inspectRetry={};inspectView={};salePending={};actualPlacement={};Bound.models={};Bound.history={};placeFailures={};skippedUnits={};skippedActions={}
    panel.Size=UDim2.fromOffset(248,60);for _,b in pairs(slotButtons) do b.Visible=false end;start.Visible=false;copy.Visible=false;toggle.Visible=false;stop.Position=UDim2.fromOffset(127,30);stop.Size=UDim2.fromOffset(115,24);status.Size=UDim2.fromOffset(117,32)
    Pace.slowUntil=0
    Dismiss.nextSide=1
    log("ROUND "..roundCount.." | "..#actions.." actions | ADAPTIVE WINDOW + UTC PRIORITY")
    -- Do not discard an outstanding Auto Skip press when the hotbar loads.
    Skip.nextAt=0
    local pending,nextTry,lastReason={},{},{}
    local previous,tail,previousUTC={},{},{}
    local beforeSupport={}
    local lastUTC=nil
    for j,a in ipairs(actions) do
        previous[j]=tail[a.Key];tail[a.Key]=j
        if a.Name=="UpgradedTitanCameraman" then previousUTC[j]=lastUTC;lastUTC=j end
    end
    local function dependencyReady(j)
        local prev,utc=previous[j],previousUTC[j]
        -- No later UTC action may pass an earlier unfinished UTC action, even across keys.
        -- A placement explicitly skipped by the existing bounded retry policy is terminal.
        if utc and not (done[utc] or skippedActions[utc]) then return false end
        -- Both the main cursor and retries must respect the same purchase order.
        local gate=beforeSupport[j]
        if gate and not (done[gate] or skippedActions[gate]) then return false end
        return not prev or done[prev] or skippedActions[prev] or skippedUnits[actions[j].Key]
    end
    local function cashWait(why)
        local reason=tostring(why or "")
        return reason:find("need placement cash",1,true) or reason:find("need live upgrade price",1,true)
            or reason:find("cash changed",1,true) or reason:find("need readable balance",1,true)
    end
    local function defer(j,why)
        pending[j]=true;nextTry[j]=os.clock()+.25
        if lastReason[j]~=why then log("RECOVERY QUEUED | #"..j.." | "..actions[j].Key.." | "..tostring(why));lastReason[j]=why end
    end
    local i,cursor,lastInfo,lastWait=1,1,0,nil
    local farms,units={},{};local lastFarmIndex=0
    for j,a in ipairs(actions) do
        local f=units[a.Key] or {upgrades={}}
        units[a.Key]=f
        if a.Kind=="Place" then f.place=a;f.placeIndex=j
        elseif a.Kind=="Upgrade" then f.upgrades[#f.upgrades+1]=j end
        if a.Name=="PumpkinFarmer" then
            farms[a.Key]=f
            if a.Kind=="Upgrade" then lastFarmIndex=j end
        end
    end
    -- Resolve milestones from the recording. Every purchase still goes through
    -- process(), including live price checks, model binding and UTC ordering.
    local function stepFor(key,lv)
        local unit=units[key]
        if lv==1 then return unit.placeIndex end
        return unit.upgrades[lv-1]
    end
    local firstUTC=stepFor("T7",3)
    local secondUTC=stepFor("T9",3)
    local medic=stepFor("T8",3)
    local startDefense=stepFor("T2",4)
    local firstLate=stepFor("T7",4)
    local startLate=stepFor("T7",5)
    local lastSupport=stepFor("T6",7)
    beforeSupport[stepFor("T6",6)]=firstUTC
    beforeSupport[lastSupport]=secondUTC
    -- A menu timeout may let the cursor walk ahead, but cannot spend the
    -- T9 reserve on a medic. Keep both medics and all of their levels.
    beforeSupport[stepFor("T8",4)]=secondUTC
    beforeSupport[stepFor("T11",1)]=stepFor("T10",6)
    local defense={}
    local function promote(key,low,high,late)
        for lv=low,high do
            defense[#defense+1]={index=stepFor(key,lv),late=late}
        end
    end
    -- Preserve the opening economy. Protect the first UTC and place its medic
    -- before funding T6 Lv6. Remaining farm upgrades stay in the original queue.
    promote("T6",1,5)
    promote("T7",1,3)
    -- Once late defense starts, hold cash through the entire T7 -> T9 chain.
    -- Prices still come from the selected unit, never from the test bench.
    promote("T7",4,6,true)
    promote("T9",1,3,true)
    promote("T8",1,1)
    promote("T6",6,6)
    promote("T8",2,3)
    local earlyOpen,lateOpen=false,false
    local auditAt=0;local auditState={};local auditReportAt=0
    local function auditFarms(force)
        local now=os.clock();if not force and now<auditAt then return end
        auditAt=now+.8
        local report={}
        -- A placement can arrive after the bounded retry cycle. Reopen its own
        -- dependent upgrades even when the late purchase was a UTC or support.
        for key,f in pairs(units) do
            if skippedUnits[key] and Bound.history[key] and not confirmed[key] and Bound.recover(f.place) then
                confirmed[key]=true;uncertain[key]=nil;skippedUnits[key]=nil
                local pi=f.placeIndex
                done[pi]=true;skippedActions[pi]=nil;pending[pi]=nil;inspectRetry[pi]=nil;done.completed=nil
                for _,j in ipairs(f.upgrades) do
                    if skippedActions[j] then
                        skippedActions[j]=nil;inspectRetry[j]=nil;waitPrices[j]=nil
                        if j<i then defer(j,"late placement recovered") end
                    end
                end
                log("UNIT RECOVERED | "..key.." | placement restored; skipped upgrades reopened")
            end
        end
        for key,f in pairs(farms) do
            local model=confirmed[key] and locate(f.place)
            local lv=model and level(model)
            report[#report+1]=key.."="..(lv and ("Lv"..lv) or (skippedUnits[key] and "SKIPPED" or "UNOBSERVED"))
            if lv and not skippedUnits[key] then
                local evidence=auditState[key]
                if not evidence or evidence.level~=lv or evidence.model~=model then
                    evidence={level=lv,model=model,since=now};auditState[key]=evidence
                end
                -- A temporary replication rollback is not evidence; require stable observation.
                if now-evidence.since>=.8 then
                    for _,j in ipairs(f.upgrades) do
                        if j<i and actions[j].Level>lv and done[j] then
                            done[j]=nil;done.completed=nil;defer(j,"farm live level below confirmed milestone")
                            log("FARM AUDIT | REQUEUE | "..key.." | live Lv"..lv.." | target Lv"..actions[j].Level)
                        end
                    end
                end
            else auditState[key]=nil end
        end
        table.sort(report)
        if force or (i>lastFarmIndex and now>=auditReportAt) then
            auditReportAt=now+8;log("FARM AUDIT | "..table.concat(report," | "))
        end
    end
    local function reserveForFarm()
        -- After all recorded farm upgrades enter the queue, hold only a recently
        -- verified price for an eligible unfinished farm; never reserve guessed cash.
        if i<=lastFarmIndex then return false end
        for j=1,lastFarmIndex do
            if pending[j] and dependencyReady(j) and actions[j].Name=="PumpkinFarmer" and actions[j].Kind=="Upgrade" then
                local price=waitPrices[j];local balance=cash()
                if price and os.clock()<price.expires and balance~=nil and balance<price.cost then
                    local model=locate(actions[j])
                    if model and not sleeping(model) and level(model)==actions[j].FromLevel then return true end
                end
            end
        end
        return false
    end
    local reserveWas=false
    local lastReport=0
    local urgent,urgentWhy=nil,nil
    local supportIssue=nil
    local failedSince={}
    local background={}
    -- Recover a deferred farm one level at a time between T7 purchases.
    -- Never displace an affordable UTC, retry an unseen farm, or interrupt
    -- a paid upgrade that is still awaiting confirmation.
    local farmTurn={}
    local function waitingFarm()
        for j=1,lastFarmIndex do
            if pending[j] and actions[j].Name=="PumpkinFarmer" and actions[j].Kind=="Upgrade"
                and dependencyReady(j) then return true end
        end
        return false
    end
    local function farmWhileSaving(target,now)
        if actions[target].Key~="T7" or target<firstLate or farmTurn[target] then return false end
        local price=waitPrices[target]
        if not price or now>=price.expires then return false end
        local balance=cash()
        if not balance or balance>=price.cost or upgradePending["T7:"..actions[target].Level] then return false end
        for j=1,lastFarmIndex do
            local a=actions[j]
            if pending[j] and a.Name=="PumpkinFarmer" and a.Kind=="Upgrade" and dependencyReady(j)
                and now>=(nextTry[j] or 0) and (not inspectRetry[j] or now>=inspectRetry[j].at) then
                local quote=waitPrices[j]
                local m=locate(a)
                if m and not sleeping(m) and level(m) and (not quote or now>=quote.expires
                    or balance>=quote.cost or level(m)>=a.Level) then
                    local state,why=process(j,price)
                    if state=="OK" or state=="SKIP" then
                        pending[j]=nil;nextTry[j]=nil;lastReason[j]=nil
                        farmTurn[target]=true
                        log("FARM RETURN | #"..j.." "..a.Key.." | while saving for T7 Lv"..actions[target].Level)
                        return true,true
                    end
                    nextTry[j]=math.max(os.clock()+.25,inspectRetry[j] and inspectRetry[j].at or 0)
                    if lastReason[j]~=why then log("RECOVERY WAIT | #"..j.." | "..tostring(why));lastReason[j]=why end
                    return true,false
                end
            end
        end
        return false
    end
    local function unfinished()
        local first
        for j=1,#actions do
            if not done[j] and not skippedActions[j] then
                first=first or j
                if dependencyReady(j) then return j end
            end
        end
        return first
    end
    local function reportDefense(event)
        local state={}
        for _,key in ipairs({"T6","T7","T8","T9"}) do
            local model,identity
            if confirmed[key] then model,identity=locate(units[key].place) end
            local lv=model and level(model)
            state[#state+1]=key.."="..tostring(lv or (model and "level?" or skippedUnits[key] and "skip" or identity or "-"))
        end
        local j=urgent or i
        if event=="END" or j>#actions then j=unfinished() or (#actions+1) end
        local a=actions[j]
        local price=waitPrices[j]
        local balance=cash()
        local reason=event=="END" and (lastReason[j] or (j==urgent and urgentWhy) or (j==i and lastWait))
            or (event~="END" and (urgentWhy or (not urgent and lastWait)))
        log("DEFENSE "..event.." | cursor="..i.." | cash="..tostring(balance).." | "..table.concat(state," ")
            .." | next="..tostring(j).." "..(a and a.Key.." Lv"..(a.Level or 1) or "end")
            .." | cost="..tostring(price and price.cost or a and a.CostEstimate or "?")
            .." | "..tostring(reason or "-"))
        if event=="END" and a then
            local quote=price and price.cost
            local short=quote and balance and math.max(0,quote-balance)
            log("ROUND PENDING | #"..j.." "..a.Key.." Lv"..(a.Level or 1)
                .." | last price="..tostring(quote or "?").." | end cash="..tostring(balance or "?")
                .." | short="..tostring(short or "?"))
        end
    end
    local function defenseTurn()
        local now=os.clock()
        local target
        local function eligible(j)
            return not background[j] and not done[j] and not skippedActions[j] and dependencyReady(j)
        end
        -- A slow paid level can arrive while a different action waits for money.
        -- Check the bound model without sending input. process() confirms it.
        if supportIssue and now>=(supportIssue.checkAt or 0) then
            supportIssue.checkAt=now+.10
            local unit=locate(units.T6.place)
            local lv=unit and level(unit)
            if lv and (lv>=actions[supportIssue.index].Level or (supportIssue.missing and not sleeping(unit))) then
                log("DEFENSE RETURN | T6 Lv"..lv.." | cursor="..i)
                background[supportIssue.index]=nil
                failedSince[supportIssue.index]=nil
                supportIssue=nil
            end
        end
        -- Open the same priority path when T7 and a farm both disappear.
        -- The farm gets another chance once the live T7 price is known.
        if not earlyOpen and i>=startDefense then
            earlyOpen=true
            log("UTC PRIORITY | T7 Lv3 before T6 Lv6 | cursor="..i)
        end
        if earlyOpen and not lateOpen and (done[startLate] or i>=lastSupport or (i>=firstLate and waitingFarm())) then
            lateOpen=true
            log("UTC PRIORITY | T9 Lv3 before T6 Lv7 | cursor="..i)
        end
        if earlyOpen then
            for _,entry in ipairs(defense) do
                local j=entry.index
                if (not entry.late or lateOpen) and eligible(j) then
                    if supportIssue and j==supportIssue.index then
                        -- Stay on a single fallback chain, without funding farms
                        -- while the first UTC or the medic can still be improved.
                        for _,key in ipairs({"T7","T8"}) do
                            for lv=1,3 do
                                local fallback=stepFor(key,lv)
                                if eligible(fallback) then target=fallback;break end
                            end
                            if target then break end
                        end
                    end
                    target=target or j
                    break
                end
            end
        end
        if target~=urgent then
            -- Failure time belongs to one uninterrupted selection. Waiting for
            -- another unit must not use up T6's recovery window.
            if urgent then failedSince[urgent]=nil end
            urgent=target;urgentWhy=nil
            if urgent then reportDefense("PRIORITY") end
        end
        if urgent and now>=lastReport+5 then
            lastReport=now;reportDefense("CHECK")
        end
        if not target then return false end
        local farmBusy,farmDone=farmWhileSaving(target,now)
        if farmBusy then return true,farmDone end
        -- Keep the lock across both scheduler paths, including the recovery queue.
        -- Time spent waiting for money must never count as a selection failure.
        local blockedAt=failedSince[target]
        local confirmation=upgradePending[actions[target].Key..":"..(actions[target].Level or 1)]
        local hold=not blockedAt or now-blockedAt<8 or actions[target].Kind=="Place"
            or cashWait(urgentWhy) or (confirmation and now<confirmation.untilAt)
        local retry=inspectRetry[target]
        if retry and now<retry.at then return hold end
        if nextTry[target] and now<nextTry[target] and urgentWhy then return hold end
        local state,why=process(target)
        if state=="OK" or state=="SKIP" then
            failedSince[target]=nil
            if supportIssue and target==supportIssue.index then supportIssue=nil end
            pending[target]=nil;nextTry[target]=nil;lastReason[target]=nil
            if i==target then i=i+1;lastWait=nil end
            urgentWhy=why;reportDefense(state)
            return true,true
        end
        if state=="STOP" then return true end
        if cashWait(why) then
            failedSince[target]=nil
        else
            failedSince[target]=failedSince[target] or os.clock()
            if actions[target].Key=="T6" then
                local missing=why=="target temporarily absent T6" or why=="target level temporarily unavailable T6"
                    or why=="unit sleeping T6"
                if not missing or os.clock()-failedSince[target]>=1.2 then
                    supportIssue={index=target,missing=missing}
                end
                if (done[firstUTC] or skippedActions[firstUTC]) and (done[medic] or skippedActions[medic])
                    and os.clock()-failedSince[target]>=8 then
                    -- Support is persistently unavailable. Keep its retries in
                    -- the normal recovery queue, allowing the rest to proceed.
                    background[target]=true
                    if i==target then defer(target,why);i=i+1;lastWait=nil end
                    log("DEFENSE RECOVERY | #"..target.." | "..tostring(why))
                end
            end
        end
        if urgentWhy~=why then
            urgentWhy=why;reportDefense("WAIT")
        end
        nextTry[target]=os.clock()+(cashWait(why) and .08 or .20)
        return true
    end
    while active() do
        layout()
        ensureSkip()
        if not Input.ready() then
            Input.block(Input.waitHint or "waiting for stable window")
            task.wait(.1);continue
        end
        if not active() then break end
        auditFarms(false)
        local held,progressed=defenseTurn()
        if not held then
            progressed=false
            local reserve=reserveForFarm()
            if reserve~=reserveWas then log("FARM RESERVE | "..(reserve and "saving cash for pending farm" or "released"));reserveWas=reserve end
            -- Prefer eligible farm recovery after the recorded economy phase; other
            -- actions still get a turn when the farm is not currently actionable.
            local priority=nil
            if i>lastFarmIndex then
                for step=0,#actions-1 do
                    local j=(cursor+step-1)%#actions+1
                    if pending[j] and dependencyReady(j) and actions[j].Name=="PumpkinFarmer" and os.clock()>=(nextTry[j] or 0) then priority=j;break end
                end
            end
            -- A prolonged T9 retry can advance the main cursor past T6 Lv7.
            -- Return to it when its gate opens instead of wrapping past T14.
            -- A missing or sleeping T6 still yields during its retry cooldown.
            if not priority and pending[lastSupport] and dependencyReady(lastSupport)
                and os.clock()>=(nextTry[lastSupport] or 0) then priority=lastSupport end
            -- At most one eligible recovery per pass: a broken unit cannot monopolize input.
            for step=0,#actions-1 do
                local j=priority or (cursor+step-1)%#actions+1
                if pending[j] and dependencyReady(j) and os.clock()>=(nextTry[j] or 0) and (not reserve or actions[j].Name=="PumpkinFarmer") then
                    cursor=j%#actions+1
                    local state,why=process(j)
                    if state=="OK" or state=="SKIP" then
                        pending[j]=nil;lastReason[j]=nil;progressed=true
                    elseif state~="STOP" then
                        nextTry[j]=math.max(os.clock()+.25,inspectRetry[j] and inspectRetry[j].at or 0)
                        if lastReason[j]~=why then log("RECOVERY WAIT | #"..j.." | "..tostring(why));lastReason[j]=why end
                    end
                    break
                end
            end
            if not active() then break end
            if not progressed and i<=#actions and not reserveForFarm() then
                local a=actions[i]
                if not dependencyReady(i) then
                    local gate=beforeSupport[i]
                    local reason=gate and ("waiting for "..actions[gate].Key.." Lv"..actions[gate].Level)
                        or (a.Name=="UpgradedTitanCameraman" and "previous recorded UTC action pending" or "previous action for this unit pending")
                    defer(i,reason);i=i+1;lastWait=nil;progressed=true
                else
                    local state,why=process(i)
                    if state=="OK" or state=="SKIP" then i=i+1;lastWait=nil;progressed=true
                    elseif state=="STOP" then break
                    elseif a.Kind~="Place" and not cashWait(why) then
                        defer(i,why);i=i+1;lastWait=nil;progressed=true
                    elseif lastWait~=why or os.clock()-lastInfo>5 then
                        lastWait=why;lastInfo=os.clock();log("WAIT #"..i.." | "..tostring(why))
                    end
                end
            elseif i>#actions and next(pending)==nil then
                if not done.completed then done.completed=true;log("SEQUENCE END | waiting for match result; skipped actions are not confirmed") end
            end
        end
        if not progressed then task.wait(FAST_POLL) end
    end
    reportDefense("END")
    auditFarms(true)
    restoreCamera();local count=0;for n=1,#actions do if done[n] then count=count+1 end end
    local skippedCount=0;for _ in pairs(skippedActions) do skippedCount=skippedCount+1 end
    log("ROUND SUMMARY | confirmed "..count.."/"..#actions.." | skipped="..skippedCount)
    running=false;panel.Size=UDim2.fromOffset(248,246);status.Size=UDim2.new(1,-12,0,32);for _,b in pairs(slotButtons) do b.Visible=true end;start.Visible=true;copy.Visible=true;toggle.Visible=true;stop.Position=UDim2.fromOffset(127,180);stop.Size=UDim2.fromOffset(115,27)
end
local function safeRound()
    local ok,err=xpcall(runRound,(debug and debug.traceback) or tostring)
    restoreCamera();running=false
    if not ok then setSessionResume(false);Input.restore() end
    if not ok then stopped=true;armed=false;log("ERROR | "..tostring(err));panel.Size=UDim2.fromOffset(248,246);for _,b in pairs(slotButtons) do b.Visible=true end;start.Visible=true;copy.Visible=true;toggle.Visible=true;stop.Position=UDim2.fromOffset(127,180);stop.Size=UDim2.fromOffset(115,27);status.Size=UDim2.new(1,-12,0,32) end
end
-- Start with a real mouse press on both desktop and touch clients. Advance
-- even after a failed dispatch, otherwise one unsupported method can starve
-- every other method. Only the result screen can authorize another press.
Replay.methods=UIS.TouchEnabled and {"VIM","CLICK","GUI","TOUCH"} or {"VIM","CLICK","GUI"}
function Replay.reset()
    Replay.ended=false;Replay.shownAt=nil;Replay.goneAt=nil;Replay.button=nil;Replay.moving=false
    Replay.index=1;Replay.sent=0;Replay.nextAt=0;Replay.lastInfo=-math.huge
end
function Replay.method()
    for _=1,#Replay.methods do
        local method=Replay.methods[Replay.index]
        Replay.index=Replay.index%#Replay.methods+1
        if method=="VIM" or method=="TOUCH" or type(firesignal)=="function" then return method end
    end
    return "VIM"
end
function Replay.update()
    local b,finished,reason,finish=resultButton()
    local now=os.clock()
    if not finished and not Replay.shownAt and not Replay.ended then return false end
    if not Replay.shownAt then
        Replay.shownAt=now
        resetSkip()
    end
    if transitionBusy() then
        if not Replay.moving then log("PLAY AGAIN | transition started") end
        Replay.moving=true;Replay.button=nil;Replay.goneAt=nil
        return true
    end
    if Replay.moving then
        -- A failed teleport can return to the same results screen.
        Replay.moving=false;Replay.nextAt=now+.6
    end
    if not finished then
        Replay.button=nil
        Replay.goneAt=Replay.goneAt or now
        if now-Replay.goneAt<.6 then return true end
        if replayEnabled and not stopped then armed=true end
        log("PLAY AGAIN | result closed | sent="..Replay.sent)
        Replay.reset()
        return false
    end
    Replay.goneAt=nil
    if b or not replayEnabled or now-Replay.shownAt>=1 then recordOutcome(finish) end
    if stopped or not replayEnabled then return true end
    if not b or not Input.ready() then
        Replay.button=nil
        if now-Replay.lastInfo>=5 then
            Replay.lastInfo=now
            log("REPLAY WAIT | "..(not b and reason or Input.waitHint or "input unavailable"))
        end
        return true
    end
    if Replay.button~=b then
        Replay.button=b;Replay.readyAt=now+.2
        return true
    end
    if now<Replay.readyAt or now<Replay.nextAt then return true end
    local method=Replay.method()
    local sent=tapButton(b,method,function()
        return replayEnabled and not transitionBusy() and resultButton()==b
    end)
    if sent then
        Replay.sent+=1
        Replay.nextAt=os.clock()+math.min(12,2+Replay.sent)
        log("PLAY AGAIN | sent="..Replay.sent.." | "..method.." | waiting for result to close")
    else
        Replay.nextAt=os.clock()+.45
        if os.clock()-Replay.lastInfo>=5 then
            Replay.lastInfo=os.clock()
            log("REPLAY WAIT | "..method.." not sent | "..b:GetFullName())
        end
    end
    return true
end
local function armFarm(source)
    if running or armed then return end
    if not validSlots() then log("Set four DISTINCT slots matching equipped units");return end
    if type(writefile)=="function" then pcall(function() writefile(file,HttpService:JSONEncode(slot)) end) end
    Replay.reset()
    resetSkip()
    stopped=false;armed=true;setSessionResume(true);Input.enable()
    log(source.." | waiting for empty Troops, cash HUD and mapped slots")
end
start.Activated:Connect(function() armFarm("ARMED") end)
stop.Activated:Connect(function()
    -- STOP cancels all current input. Keep the user's replay preference for START.
    stopped=true;armed=false;Skip.firstCheckAt=nil
    setSessionResume(false);Input.restore();restoreCamera();layout();log("STOPPED")
end)
log("READY NORTHPOLE v48 | AUTO SKIP + PLAY AGAIN | ADAPTIVE VIEWPORT")
if validSlots() then
    armFarm("AUTO ARMED")
else
    log("FIRST SETUP | configure actual slots and START once; subsequent launches auto-arm")
end
local lastReadyInfo=0
while gui.Parent do
    local cam=workspace.CurrentCamera;layout()
    if not stopped then Input.ready() else Input.retryRestore() end
    if not running and not stopped and not Replay.update() and armed then
        -- A mid-match launch may already have troops, or no hotbar yet.
        -- Only strategy startup requires an empty field.
        ensureSkip()
        local money=cash();local buttons=hotbar(true);local folder=workspace:FindFirstChild("Troops")
        local count=folder and #folder:GetChildren() or 0
        if money~=nil and folder and count==0 and next(buttons) and Input.ready() and active() then
            log("AUTO START | empty field ready | cash="..tostring(money))
            safeRound()
        elseif os.clock()-lastReadyInfo>=5 then
            lastReadyInfo=os.clock()
            log("AUTO WAIT | cash="..tostring(money).." | Troops="..tostring(folder~=nil).." | count="..count..
                " | slots="..(Input.slotReason or "ready").." | viewport="..tostring(cam and cam.ViewportSize)..
                " | input="..(Input.waitHint or "ready"))
        end
    end
    task.wait(.10)
end
restoreCamera()
]========]
local BOOT=[========[local FARM,bootText,fromQueue=...
local MAIN_ID,LEGACY_ID,MATCH_ID=13775256536,93712201161812,131703399727686
local function supported(id)
    return id==MAIN_ID or id==LEGACY_ID or id==MATCH_ID
end
local function log(s) print("[ROUTE] "..tostring(s)) end
local function norm(s) return tostring(s or ""):lower():gsub("<[^>]*>",""):gsub("[^%w]","") end
if not game:IsLoaded() then game.Loaded:Wait() end
while game.PlaceId==0 do task.wait(.1) end
local place=game.PlaceId
if not supported(place) then warn("[ROUTE] Unsupported place: "..tostring(place));return end
local TS=game:GetService("TeleportService")
local resumeKey="NorthPole_v48_Resume"
if fromQueue then
    local ok,allowed=pcall(function() return TS:GetTeleportSetting(resumeKey) end)
    if ok and allowed==false then log("SESSION | cancelled by STOP");return end
end
local Players=game:GetService("Players")
local P=Players.LocalPlayer
while not P do task.wait(.1);P=Players.LocalPlayer end
local G=P:FindFirstChild("PlayerGui")
local env=(type(getgenv)=="function" and getgenv()) or _G
local key=tostring(place)..":"..tostring(game.JobId)
-- A rejoin can reuse a JobId and a shared environment, but has a new PlayerGui.
local previous=env.__LegacyWorldV42Owner
if previous and previous.key==key and previous.gui~=G and (previous.gui or previous.player~=P)
    and env.__LegacyWorldV27Route==key then
    env.__LegacyWorldV27Route=nil
end
if env.__LegacyWorldV27Route==key or env.__LegacyWorldV26Route==key or env.__LegacyWorldV25Route==key or env.__LegacyWorldV24Route==key or env.__LegacyWorldV23Route==key or env.__LegacyWorldV22Route==key or env.__LegacyWorldV21Route==key or env.__LegacyWorldV20Route==key or env.__LegacyWorldV19Route==key or env.__LegacyWorldV18Route==key or env.__LegacyWorldV17Route==key or env.__LegacyWorldV16Route==key or env.__LegacyWorldV15Route==key or env.__LegacyWorldV14Route==key or env.__LegacyWorldV13Route==key or env.__LegacyWorldV12Route==key or env.__LegacyWorldV11Route==key or env.__LegacyWorldV10Route==key or env.__LegacyWorldV9Route==key then warn("[ROUTE] Already active in this server");return end
env.__LegacyWorldV27Route=key
local owner={key=key,gui=G,player=P}
env.__LegacyWorldV42Owner=owner
local UIS=game:GetService("UserInputService")
local VIM;pcall(function() VIM=game:GetService("VirtualInputManager") end)
local transitionAt=nil
-- The teleport setting carries only a session-local on/off flag. If the
-- client cannot confirm that flag, keep the event-driven handoff so STOP
-- can still cancel before the transition starts. No startup files.
local resumeEnabled,queued,canCancel=false,false,false
local queueRetryAt,queueFailures,queueNotice=0,0,false
local function rememberResume(enabled)
    local ok,readback=pcall(function()
        TS:SetTeleportSetting(resumeKey,enabled)
        return TS:GetTeleportSetting(resumeKey)
    end)
    return ok and readback==enabled
end
local function handoff(destination)
    if queued or not resumeEnabled or env.__LegacyWorldV42Owner~=owner or type(bootText)~="string" then return end
    if destination~=nil and destination~=0 and not supported(destination) then return end
    local enqueue=type(queue_on_teleport)=="function" and queue_on_teleport or queueonteleport
    if type(enqueue)~="function" then
        if not queueNotice then log("SESSION | teleport queue unavailable; same-server replay only");queueNotice=true end
        queueRetryAt=os.clock()+2
        return
    end
    local eq=string.rep("=",8)
    local function literal(s) return "["..eq.."["..s.."]"..eq.."]" end
    local nextSource="local FARM="..literal(FARM).."\nlocal BOOT="..literal(bootText)
        .."\nreturn assert(loadstring(BOOT))(FARM,BOOT"..(canCancel and ",true)" or ")")
    queued=true
    local ok,result=pcall(enqueue,nextSource)
    queued=ok and result~=false
    if queued then
        queueFailures=0;log("SESSION | rejoin queued")
    else
        queueFailures+=1
        queueRetryAt=os.clock()+math.min(8,.4*2^math.min(queueFailures-1,5))
        if queueFailures==1 or queueFailures%8==0 then log("SESSION | rejoin queue failed; retry pending") end
    end
end
local function prepareHandoff()
    if not resumeEnabled or queued or os.clock()<queueRetryAt or env.__LegacyWorldV42Owner~=owner then return end
    if not canCancel then
        canCancel=rememberResume(true)
        if not canCancel then queueRetryAt=os.clock()+5;return end
    end
    handoff(nil)
end
local function setSessionResume(enabled)
    if resumeEnabled==enabled or env.__LegacyWorldV42Owner~=owner then return end
    resumeEnabled=enabled
    if not enabled then
        if canCancel and not rememberResume(false) then log("SESSION | could not cancel queued transition") end
        log("SESSION | rejoin off")
        return
    end
    queueRetryAt=0;queueFailures=0;queueNotice=false
    canCancel=rememberResume(true)
    log("SESSION | rejoin armed")
    if canCancel then handoff(nil)
    else
        queueRetryAt=os.clock()+5
        if type(queue_on_teleport)~="function" and type(queueonteleport)~="function" then
            queueNotice=true;log("SESSION | teleport queue unavailable; same-server replay only")
        end
    end
end
local function failedTransition()
    -- Some hosts discard their queue when a transfer fails. If the original
    -- handoff survives as well, the destination route lock rejects the copy.
    if transitionAt or queued then
        queued=false;queueRetryAt=os.clock()+.4
    end
    transitionAt=nil
end
local c1=P.OnTeleport:Connect(function(state,destination)
    if state==Enum.TeleportState.Failed then failedTransition();log("TELEPORT FAILED")
    elseif state==Enum.TeleportState.RequestedFromServer or state==Enum.TeleportState.Started
        or state==Enum.TeleportState.WaitingForServer or state==Enum.TeleportState.InProgress then
        transitionAt=os.clock();log("TELEPORT "..state.Name);handoff(destination)
    end
end)
local c2=TS.TeleportInitFailed:Connect(function(p,result,message)
    if p==P then failedTransition();log("TELEPORT INIT FAILED | "..tostring(result).." | "..tostring(message)) end
end)
local function transitionBusy() return transitionAt~=nil and os.clock()-transitionAt<35 end
local function visible(n)
    if not n or not n:IsDescendantOf(G) then return false end
    while n and n~=G do
        if n:IsA("GuiObject") and not n.Visible then return false end
        if n:IsA("LayerCollector") and not n.Enabled then return false end
        n=n.Parent
    end
    return true
end
-- One input policy for the lobby, queue, match and result screen.
-- All coordinates below are viewport-local. Never use desktop window offsets.
local Input={blocked=0,focused=true,settle=0,lastInfo=-math.huge,enabled=false}
local GS=game:GetService("GuiService")
local Starter
pcall(function() Starter=game:GetService("StarterGui") end)
-- Store each setting separately. Never turn on a control the game had
-- disabled, never hide PlayerGui.Match, and never write into CoreGui.
local hud={saved={},changes={},nextCheck=0,passes=0}
local function hideSetting(id,get,set)
    local ok,was=pcall(get)
    if not ok or type(was)~="boolean" then return false end
    if hud.saved[id]==nil then hud.saved[id]=was end
    if was then
        if not Input.enabled or not pcall(set,false) then return false end
        hud.changes[id]=set
        if not Input.enabled then Input.restore();return false end
        local checked,active=pcall(get)
        if not checked or active~=false then return false end
    end
    return true
end
local function hideHud()
    if not Input.enabled or os.clock()<hud.nextCheck then return end
    hud.passes+=1
    hud.nextCheck=os.clock()+(hud.passes<4 and .55 or 4)
    if Starter then
        hud.topKnown=hideSetting("TopbarEnabled",function() return Starter:GetCore("TopbarEnabled") end,
            function(enable) Starter:SetCore("TopbarEnabled",enable) end)
        if not hud.topKnown and Enum and Enum.CoreGuiType then
            for _,name in ipairs({"Chat","PlayerList","Backpack","Health","EmotesMenu","SelfView","Captures"}) do
                local ok,item=pcall(function() return Enum.CoreGuiType[name] end)
                if ok and item then
                    hideSetting(name,function() return Starter:GetCoreGuiEnabled(item) end,
                        function(enable) Starter:SetCoreGuiEnabled(item,enable) end)
                end
            end
        end
    end
    -- Hybrid and mouse-only windows can expose an already disabled touch
    -- layer. Read its real state even when the last input was a mouse.
    hideSetting("TouchControls",function() return GS.TouchControlsEnabled end,
        function(enable) GS.TouchControlsEnabled=enable end)
end
function Input.enable()
    if Input.enabled then return end
    Input.enabled=true;hud.nextCheck=0;hud.passes=0
    hideHud()
end
function Input.restore()
    Input.enabled=false
    if Input.resetBar then Input.resetBar() end
    hud.restoreAt=os.clock()+.5
    for id,set in pairs(hud.changes) do
        if pcall(set,hud.saved[id]) then
            hud.changes[id]=nil
        else log("HUD RESTORE WAIT | "..id) end
    end
    if not next(hud.changes) then hud.saved={};hud.restoreAt=nil end
end
function Input.retryRestore()
    if not Input.enabled and hud.restoreAt and os.clock()>=hud.restoreAt then Input.restore() end
end
-- AbsolutePosition and PlayerGui hit tests share the Core UI origin.
-- Camera viewport coordinates use the device-safe origin, even for an
-- IgnoreGuiInset ScreenGui. Convert once, in opposite directions.
local areaSupported=pcall(function()
    return assert(Enum.ScreenInsets.DeviceSafeInsets and GS.GetInsetArea)
end)
local function readOrigin()
    if areaSupported then
        local ok,area=pcall(function() return GS:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets) end)
        if ok and area and area.Min then return Vector2.new(-area.Min.X,-area.Min.Y) end
    end
    local ok,corner=pcall(function() return GS:GetGuiInset() end)
    if ok and corner then return corner end
end
Input.origin=readOrigin()
function Input.guiPoint(b)
    return b.AbsolutePosition+b.AbsoluteSize/2+(Input.origin or Vector2.new(0,0))
end
local guiPoint=Input.guiPoint
local focusLost,focusBack
pcall(function()
    if UIS.WindowFocused and UIS.WindowFocusReleased then
        focusLost=UIS.WindowFocusReleased:Connect(function() Input.focused=false end)
        focusBack=UIS.WindowFocused:Connect(function()
            Input.focused=true;Input.settle=os.clock()+.25
        end)
    end
end)
function Input.block(why)
    Input.blocked=Input.blocked+1
    if os.clock()-Input.lastInfo>=3 then
        Input.lastInfo=os.clock()
        local v=Input.size
        local suffix=v and (" | view="..v.X.."x"..v.Y.." inset="..tostring(Input.origin)) or ""
        local report=Input.report or log
        report("INPUT WAIT | "..why..suffix)
    end
    return false
end
function Input.small(v)
    return v.X<=600 or v.Y<=460 or (v.X>v.Y and ((v.X<=820 and v.X>=1.45*v.Y)
        or (UIS.TouchEnabled and math.abs(v.X/v.Y-1.94)<.10)))
end
function Input.ready()
    if not queued then prepareHandoff() end
    local c=workspace.CurrentCamera
    if not Input.enabled or not Input.focused then Input.waitHint="paused or unfocused";return false end
    if not c then Input.waitHint="missing camera";Input.settle=os.clock()+.24;Input.best=nil;return false end
    hideHud()
    local v=c.ViewportSize
    local origin=readOrigin()
    if not Input.enabled or not Input.focused or not origin or v.X-origin.X<12 or v.Y-origin.Y<12 then
        Input.waitHint=not origin and "missing viewport inset" or "waiting for usable viewport"
        Input.settle=os.clock()+.24;Input.best=nil;return false
    end
    if Input.camera and (Input.camera~=c or v~=Input.size or origin~=Input.origin) then
        Input.settle=os.clock()+.24;Input.best=nil
        if Input.resetBar then Input.resetBar() end
    end
    if not Input.camera or Input.camera~=c or v~=Input.size or origin~=Input.origin then
        local report=Input.report or log
        report("VIEWPORT | "..v.X.."x"..v.Y.." | inset="..tostring(origin).." | touch="..tostring(UIS.TouchEnabled))
    end
    Input.camera=c;Input.size=v;Input.origin=origin
    if os.clock()<Input.settle then Input.waitHint="layout settling";return false end
    local ok,busy=pcall(function()
        return GS.MenuIsOpen or (UIS.GetFocusedTextBox and UIS:GetFocusedTextBox()~=nil)
    end)
    if not ok or busy then Input.waitHint="menu or text input";return false end
    if transitionBusy() then Input.waitHint="teleport";return false end
    Input.waitHint=nil
    return true
end
function Input.inside(q,v)
    return q.X>=3 and q.Y>=3 and q.X<=v.X-3 and q.Y<=v.Y-3
end
function Input.leftMargin(v)
    if v.X<v.Y then return math.max(3,math.min(8,v.X*.025)) end
    return v.X*.095
end
function Input.physical(q,v)
    if not Input.inside(q,v) then return false end
    -- Roblox may consume the old top bar even when it is hidden.
    if not Input.origin or q.Y<Input.origin.Y+2 or q.X<Input.origin.X+2 then return false end
    if not Input.small(v) and not UIS.TouchEnabled then return true end
    -- Reserve the mobile controls even when the host draws them outside PlayerGui.
    local x,y=q.X/v.X,q.Y/v.Y
    if q.X<Input.leftMargin(v) or x>.975 or q.Y<math.min(10,.03*v.Y) or y>.975 then return false end
    -- On vertically tiled phones the native menu can span the whole width.
    -- Its observed lower edge reaches almost a quarter of the viewport.
    if UIS.TouchEnabled and v.X<v.Y and y<.25 and Starter then
        if not hud.topKnown then return false end
        local ok,shown=pcall(function() return Starter:GetCore("TopbarEnabled") end)
        if not ok or shown~=false then return false end
    end
    -- Normalized circles/capsule with padding. The clear corner between
    -- Settings and Jump can contain part of the actual Upgrade control.
    -- Portrait controls are docked to the top or bottom. Stretching a
    -- landscape overlay over the entire height can block every upgrade.
    local edgeHeight=v.X<v.Y and math.min(v.Y,math.max(120,v.X*.68)) or v.Y
    local function inside(cx,cy,rx,ry)
        local edgeY=cy<.5 and q.Y/edgeHeight or 1-(v.Y-q.Y)/edgeHeight
        local dx,dy=(x-cx)/rx,(edgeY-cy)/ry
        return dx*dx+dy*dy<=1
    end
    if inside(.14,.238,.095,.18) or inside(.875,.231,.093,.176) then return false end
    if inside(math.clamp(x,.33,.514),.239,.096,.18) then
        if not hud.topKnown then return false end
        local known,displayed=pcall(function() return Starter:GetCore("TopbarEnabled") end)
        if not known or displayed~=false then return false end
    end
    if inside(.24,.607,.15,.289) or inside(.783,.605,.15,.289) then
        if hud.saved.TouchControls==nil then return false end
        local known,displayed=pcall(function() return GS.TouchControlsEnabled end)
        if not known or displayed~=false then return false end
    end
    if x>=.855 and v.Y-q.Y<=.28*edgeHeight then return false end
    return true
end
local function hitStack(x,y)
    return G:GetGuiObjectsAtPosition(x-Input.origin.X,y-Input.origin.Y)
end
function Input.hit(q,b,root)
    local ok,items=pcall(hitStack,q.X,q.Y)
    if not ok or type(items)~="table" then return false end
    for _,item in ipairs(items) do
        if visible(item) then
            if b and item==b then return true end
            if b and item:IsDescendantOf(b) then
                -- A decorative label can belong to the button. A different
                -- nested control must never become its click target.
                local node=item
                while node and node~=b do
                    if node:IsA("GuiButton") or node:IsA("TextBox") or node:IsA("ScrollingFrame") then return false end
                    node=node.Parent
                end
            elseif item:IsA("GuiButton") or item:IsA("TextBox") or item:IsA("ScrollingFrame")
                or item.Active or item:FindFirstAncestorWhichIsA("GuiButton")
                or (root and (item==root or item:IsDescendantOf(root))) then return false,item end
        end
    end
    return b==nil
end
local function clearWorld(q,v,root)
    if not Input.physical(q,v) then return false end
    -- Reserve the bottom strip for the hotbar and the edges for system UI.
    -- The camera may target any other verified point, even when a panel
    -- covers the entire middle of a narrow viewport.
    local x,y=q.X/v.X,q.Y/v.Y
    if x<.14 or x>.86 or y<.26 or y>.81 then return false end
    return Input.hit(q,nil,root)
end
function Input.world(c,q,root)
    if not Input.ready() or workspace.CurrentCamera~=c then return false end
    return clearWorld(q,c.ViewportSize,root)
end
-- Prefer the previous clear location if the center stays occupied. Search a
-- bounded grid when the layout changes, without sending exploratory clicks.
local probes={{.5,.58},{.44,.55},{.56,.55},{.5,.64},{.425,.64},{.575,.64},
    {.41,.47},{.59,.47},{.5,.70},{.405,.7},{.595,.7}}
for _,dy in ipairs({.52,.60,.68,.45,.72}) do
    for _,dx in ipairs({.5,.465,.535,.435,.565,.4,.6}) do
        probes[#probes+1]={dx,dy}
    end
end
-- Prefer the old centre search. If it is entirely occupied, check both
-- sides, above and below it. Discovery is read-only and bounded.
for _,dy in ipairs({.5,.57,.45,.645,.38,.72,.315,.77,.285}) do
    for _,dx in ipairs({.5,.455,.545,.375,.625,.32,.68,.26,.74,.205,.795,.16,.84}) do
        probes[#probes+1]={dx,dy}
    end
end
function Input.freeWorld(c,root)
    if not Input.ready() or workspace.CurrentCamera~=c then return end
    local v=c.ViewportSize
    if Input.best and clearWorld(Input.best,v,root) then return Input.best end
    local covers,seen={},{}
    local function try(q)
        local free,item=clearWorld(q,v,root)
        if free then Input.best=q;return true end
        if item and not seen[item] and #covers<16 then
            seen[item]=true;covers[#covers+1]={item=item,q=q}
        end
        return false
    end
    for _,k in ipairs(probes) do
        local q=Vector2.new(math.floor(k[1]*v.X+.5),math.floor(k[2]*v.Y+.5))
        if try(q) then return q end
    end
    -- Walk just outside the edges of the actual blocking controls. A second
    -- control can cover the first edge, so collect new blockers as we go.
    -- Every candidate still needs a fresh hit test and a verified world ray.
    for i=1,16 do
        local cover=covers[i]
        if not cover then break end
        local item,q=cover.item,cover.q
        local lo=item.AbsolutePosition+Input.origin
        local hi=lo+item.AbsoluteSize
        if try(Vector2.new(math.ceil(lo.X)-2,q.Y)) or try(Vector2.new(math.ceil(hi.X)+1,q.Y))
            or try(Vector2.new(q.X,math.ceil(lo.Y)-2)) or try(Vector2.new(q.X,math.ceil(hi.Y)+1)) then
            return Input.best
        end
    end
end
local function enabledButton(b)
    return b and b:IsA("GuiButton") and visible(b) and b.Active~=false
        and b.Interactable~=false and b.AbsoluteSize.X>2 and b.AbsoluteSize.Y>2
end
local samples={{0,0},{.26,0},{-.26,0},{0,.26},{0,-.26},{.26,.26},{-.26,.26},{.26,-.26},{-.26,-.26},
    {.37,.37},{-.37,.37},{.37,-.37},{-.37,-.37},{.37,0},{-.37,0},{0,.37},{0,-.37}}
-- Discovery and dispatch must agree about clipping and the coordinate origin.
function Input.rect(b,physical)
    local c=workspace.CurrentCamera
    if not c or not Input.origin then return end
    local v=c.ViewportSize
    local a,size=b.AbsolutePosition+Input.origin,b.AbsoluteSize
    if size.X<=2 or size.Y<=2 then return end
    local l=math.max(3,math.ceil(a.X+.5))
    local t=math.max(3,math.ceil(a.Y+.5))
    local r=math.min(v.X-3,math.floor(a.X+size.X-.5))
    local bottom=math.min(v.Y-3,math.floor(a.Y+size.Y-.5))
    if physical then
        l=math.max(l,math.ceil(Input.origin.X+2));t=math.max(t,math.ceil(Input.origin.Y+2))
        if Input.small(v) or UIS.TouchEnabled then
            l=math.max(l,math.ceil(Input.leftMargin(v)));r=math.min(r,math.floor(v.X*.975))
            bottom=math.min(bottom,math.floor(v.Y*.975))
        end
    end
    local ancestor=b.Parent
    while ancestor and ancestor~=G do
        if ancestor:IsA("GuiObject") then
            if ancestor.Interactable==false then return end
            if ancestor.ClipsDescendants then
                local clip=ancestor.AbsolutePosition+Input.origin
                local z=clip+ancestor.AbsoluteSize
                l=math.max(l,math.ceil(clip.X));t=math.max(t,math.ceil(clip.Y))
                r=math.min(r,math.floor(z.X-1));bottom=math.min(bottom,math.floor(z.Y-1))
            end
        end
        ancestor=ancestor.Parent
    end
    if r<l or bottom<t then return end
    return l,t,r,bottom
end
function Input.point(b,method)
    if not Input.ready() or not enabledButton(b) then return end
    if Input.makeRoom then Input.makeRoom(b) end
    local v=workspace.CurrentCamera.ViewportSize
    local gui=method=="GUI" or method=="CLICK"
    local l,t,r,bottom=Input.rect(b,not gui)
    if not l then return end
    for _,d in ipairs(samples) do
        local pt=Vector2.new(math.floor((l+r)*.5+(r-l)*d[1]+.5),math.floor((t+bottom)*.5+(bottom-t)*d[2]+.5))
        if (gui or Input.physical(pt,v)) and Input.hit(pt,b) then return pt end
    end
    for _,x in ipairs({l,r,math.floor((l+r)/2)}) do
        for _,y in ipairs({t,bottom,math.floor((t+bottom)/2)}) do
            local pt=Vector2.new(x,y)
            if (gui or Input.physical(pt,v)) and Input.hit(pt,b) then return pt end
        end
    end
    -- Probe only after the common positions fail. No input is sent here.
    -- A thin, partially exposed strip may fall between the fixed samples.
    local mx,my=math.floor((l+r)/2),math.floor((t+bottom)/2)
    for i=1,23 do
        local pt=Vector2.new(math.floor(l+(r-l)*i/24+.5),my)
        if (gui or Input.physical(pt,v)) and Input.hit(pt,b) then return pt end
        pt=Vector2.new(mx,math.floor(t+(bottom-t)*i/24+.5))
        if (gui or Input.physical(pt,v)) and Input.hit(pt,b) then return pt end
    end
end
-- The caller verifies the exact live control before each individual event.
function Input.signal(b,method)
    if type(firesignal)~="function" then return false end
    return pcall(function()
        if method=="CLICK" then return firesignal(b.MouseButton1Click) end
        return firesignal(b.Activated,nil,1)
    end)
end
function Input.button(b,method,canPress,pause)
    local q=Input.point(b,method)
    if not q then return Input.block("covered or unsafe control "..(b and b.Name or "?")) end
    local c=workspace.CurrentCamera;local v=c.ViewportSize
    local center,size=guiPoint(b),b.AbsoluteSize
    local gui=method=="GUI" or method=="CLICK"
    local function valid()
        return Input.ready() and c==workspace.CurrentCamera and c.ViewportSize==v and enabledButton(b)
            and b.AbsoluteSize==size and guiPoint(b)==center and Input.point(b,method)==q
            and (not canPress or canPress())
    end
    if not valid() then return Input.block("control changed") end
    if gui then
        local ok=Input.signal(b,method)
        return ok
    end
    if not VIM then return false end
    local touch=method=="TOUCH"
    if not touch then
        if not pcall(function() VIM:SendMouseMoveEvent(q.X,q.Y,game) end) then return false end
        pause(.015,.04)
    end
    if not valid() then return Input.block("layout changed before press") end
    -- Do not yield with a physical button held while an overlay can appear.
    local function release()
        if touch then VIM:SendTouchEvent(1,2,q.X,q.Y)
        else VIM:SendMouseButtonEvent(q.X,q.Y,0,false,game,0) end
    end
    local down=pcall(function()
        if touch then VIM:SendTouchEvent(1,0,q.X,q.Y)
        else VIM:SendMouseButtonEvent(q.X,q.Y,0,true,game,0) end
    end)
    if not down then return false end
    if not pcall(release) then
        -- A failed release may already have activated the button. Wait for
        -- observed evidence instead of dispatching a second purchase.
        log("INPUT WAIT | release uncertain on "..b.Name)
    end
    pause(.015,touch and .12 or .10)
    return true
end
local function press(b,physical,verified)
    local method=not physical and type(firesignal)=="function" and "GUI" or (UIS.TouchEnabled and "TOUCH" or "VIM")
    return Input.button(b,method,verified,function(t) task.wait(t) end)
end

local function main()
    log("MAIN -> LEGACY | known place "..LEGACY_ID)
    local attempt=0;local retryAt=0
    while P.Parent and game.PlaceId==MAIN_ID do
        prepareHandoff()
        if not transitionBusy() and os.clock()>=retryAt then
            attempt=attempt+1;retryAt=os.clock()+10
            local b=G
            for _,n in ipairs({"Lobby","GameModes","Modes","Legacy","Card","PlayButton"}) do b=b and b:FindFirstChild(n) end
            if attempt%2==0 and b and b:IsA("GuiButton") then
                log("LEGACY PLAY BUTTON | attempt "..attempt)
                press(b,false,function()
                    local node=G
                    for _,key in ipairs({"Lobby","GameModes","Modes","Legacy","Card","PlayButton"}) do
                        node=node and node:FindFirstChild(key)
                    end
                    return game.PlaceId==MAIN_ID and node==b
                end)
            else
                log("LEGACY TELEPORT | attempt "..attempt)
                local ok,err=pcall(function() TS:Teleport(LEGACY_ID,P) end)
                if not ok then log("TELEPORT ERROR | "..tostring(err)) end
            end
        end
        task.wait(.2)
    end
end
local function count(l)
    local t=l:FindFirstChild("PlayersCount",true)
    if not t or not (t:IsA("TextLabel") or t:IsA("TextButton")) then return nil end
    local n=tonumber(t.Text:match("(%d+)%s*/%s*%d+"));return n
end
local function getRoot()
    local c=P.Character;return c and c:FindFirstChild("HumanoidRootPart")
end
local function startButton()
    local lobby=G:FindFirstChild("Lobby");local q=lobby and lobby:FindFirstChild("QueueFrame")
    if not q or not visible(q) then return nil end
    local found={}
    for _,b in ipairs(q:GetDescendants()) do
        if b:IsA("GuiButton") and visible(b) then
            local name=norm(b.Name);local hit=name=="start" or name=="startbutton" or name=="startgame" or name=="startgamebutton"
            if name=="button" or name=="imagebutton" or name=="textbutton" or name=="interactivebutton" then
                if b:IsA("TextButton") and norm(b.Text)=="start" then hit=true end
                for _,n in ipairs(b:GetDescendants()) do
                    if n:IsA("TextLabel") and visible(n) and norm(n.Text)=="start" then hit=true end
                end
            end
            if hit then found[#found+1]=b end
        end
    end
    return #found==1 and found[1] or nil
end
local function nearArea(h,a)
    local v=a.CFrame:PointToObjectSpace(h.Position);local s=a.Size/2
    return math.abs(v.X)<=s.X+3 and math.abs(v.Z)<=s.Z+3 and math.abs(v.Y)<=s.Y+6
end
local function solo()
    log("LEGACY -> NORTHPOLE SOLO | free lift, count 1 before START")
    local lastInfo=0;local cooldown={}
    while P.Parent and game.PlaceId==LEGACY_ID do
        prepareHandoff()
        if transitionBusy() then task.wait(.2)
        else
            local H=getRoot();local L=workspace:FindFirstChild("Lifts");local choices={};local currentStart=startButton()
            if H and L then
                for _,l in ipairs(L:GetChildren()) do
                    if norm(l.Name)=="northpole" and os.clock()>=(cooldown[l] or 0) then
                        local a=l:FindFirstChild("Area",true);local n=count(l)
                        if a and a:IsA("BasePart") then
                            local existing=currentStart and n==1 and nearArea(H,a)
                            if existing or (not currentStart and n==0) then choices[#choices+1]={l=l,a=a,d=(a.Position-H.Position).Magnitude,existing=not not existing} end
                        end
                    end
                end
            end
            table.sort(choices,function(a,b) return a.d<b.d end)
            local v=choices[1]
            if not v then
                if os.clock()-lastInfo>=5 then lastInfo=os.clock();log("WAIT | free NorthPole lift with known count and Area") end
                task.wait(.25)
            elseif H==getRoot() and ((v.existing and count(v.l)==1 and nearArea(H,v.a) and startButton()) or (not v.existing and count(v.l)==0 and not startButton())) then
                local original=H.CFrame
                if not v.existing then H.CFrame=v.a.CFrame*CFrame.new(0,2,0) end
                log((v.existing and "ALREADY IN NORTHPOLE | " or "ENTER NORTHPOLE | ")..v.l:GetFullName())
                local untilAt=os.clock()+8;local clickedAt=nil;local clicks=0
                repeat
                    if transitionBusy() then break end
                    local n=count(v.l);local h=getRoot()
                    if not h or h~=H or not v.l.Parent or not v.a.Parent or (n and n>1) then break end
                    if n==1 and nearArea(h,v.a) then
                        local b=startButton()
                        if b and (not clickedAt or (clicks<2 and os.clock()-clickedAt>=8)) and count(v.l)==1 then
                            if press(b,clicks>0,function()
                                return game.PlaceId==LEGACY_ID and startButton()==b and count(v.l)==1
                                    and getRoot()==H and nearArea(H,v.a)
                            end) then
                                clicks=clicks+1;clickedAt=os.clock();untilAt=clickedAt+12
                                log("NORTHPOLE START | SOLO count=1 | attempt "..clicks)
                            end
                        end
                    end
                    task.wait(.10)
                until os.clock()>=untilAt or not P.Parent or game.PlaceId~=LEGACY_ID
                if transitionBusy() then
                    while transitionBusy() and P.Parent and game.PlaceId==LEGACY_ID do task.wait(.2) end
                end
                if not v.existing and game.PlaceId==LEGACY_ID and H==getRoot() and v.a.Parent and nearArea(H,v.a) then
                    H.CFrame=original;log("LEAVE LIFT | no confirmed transition / not solo")
                end
                cooldown[v.l]=os.clock()+3;task.wait(.25)
            else task.wait(.25) end
        end
    end
end
local ok,err=xpcall(function()
    setSessionResume(true)
    while not G and Players.LocalPlayer==P and game.PlaceId==place and env.__LegacyWorldV42Owner==owner do
        G=P:WaitForChild("PlayerGui",5)
        if not G then log("SESSION | waiting for PlayerGui");prepareHandoff() end
    end
    if not G or env.__LegacyWorldV42Owner~=owner or game.PlaceId~=place then return end
    owner.gui=G
    if place~=MATCH_ID then Input.enable() end
    if place==MAIN_ID then main()
    elseif place==LEGACY_ID then solo()
    else
        log("MATCH | recorded place "..MATCH_ID.." | verify NorthPole map and saved slots")
        return assert(loadstring(FARM))(setSessionResume,transitionBusy,Input)
    end
end,(debug and debug.traceback) or tostring)
-- A normal departure must not revoke permission in the destination.
if not ok then setSessionResume(false) else resumeEnabled=false end
Input.restore()
c1:Disconnect();c2:Disconnect()
if focusLost then focusLost:Disconnect() end
if focusBack then focusBack:Disconnect() end
if env.__LegacyWorldV42Owner==owner then
    env.__LegacyWorldV42Owner=nil
    if env.__LegacyWorldV27Route==key then env.__LegacyWorldV27Route=nil end
end
if not ok then warn("[ROUTE] ERROR | "..tostring(err)) end
]========]
return assert(loadstring(BOOT))(FARM,BOOT)
