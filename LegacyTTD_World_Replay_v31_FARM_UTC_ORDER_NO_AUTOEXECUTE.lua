local FARM=[========[-- NORTHPOLE v31 | FARM RAY + UTC ORDER + NO AUTOEXECUTE | recorded XYZ + rotation
-- Temporary upgrade failures enter a round-local recovery queue; other units keep progressing.
-- Temporary missing/sleeping models wait without spending retry budget.
-- Explicit sleeping flags only; temporary visibility is not proof of sleep.
-- Default slots auto-arm; valid saved custom slots override defaults.
-- Recorded waves/times are metadata only; preserve action order and live cash guards.
-- No guessed server commands, no hooks, no recorded screen pixels.
-- Use only where automation is permitted. Not tested in Roblox/Delta.
-- Record contains no slots, no ground surface ray and no map label.
-- Verify saved slots and recorded map before executing. SOLO only.
local queueNext,transitionBusy = ...
local HttpService=game:GetService("HttpService")
local actions=HttpService:JSONDecode([==[[{"Kind":"Place","Key":"T1","Name":"PumpkinFarmer","Pos":[-75.27851867675781,13.128976821899414,-320.2524108886719],"Wave":1,"Time":7.500009475974366,"CostEstimate":200,"Pivot":[-75.27851867675781,13.128976821899414,-320.2524108886719,1,0,0,0,1,0,0,0,1]},{"Kind":"Place","Key":"T2","Name":"PumpkinFarmer","Pos":[-76.10868835449219,13.128969192504883,-335.82598876953125],"Wave":2,"Time":18.455869940982666,"CostEstimate":200,"Pivot":[-76.10868835449219,13.128969192504883,-335.82598876953125,1,0,0,0,1,0,0,0,1]},{"Kind":"Place","Key":"T3","Name":"PumpkinFarmer","Pos":[-60.9339714050293,13.128976821899414,-233.85629272460938],"Wave":3,"Time":36.28276503802044,"CostEstimate":200,"Pivot":[-60.9339714050293,13.128976821899414,-233.85629272460938,1,0,0,0,1,0,0,0,1]},{"Kind":"Place","Key":"T4","Name":"PumpkinFarmer","Pos":[-43.29868698120117,13.128973007202148,-184.49716186523438],"Wave":3,"Time":40.61590722401161,"CostEstimate":200,"Pivot":[-43.29868698120117,13.128973007202148,-184.49716186523438,1,0,0,0,1,0,0,0,1]},{"Kind":"Place","Key":"T5","Name":"PumpkinFarmer","Pos":[-57.15621566772461,13.128976821899414,-302.3467102050781],"Wave":4,"Time":56.364952062023804,"CostEstimate":200,"Pivot":[-57.15621566772461,13.128976821899414,-302.3467102050781,1,0,0,0,1,0,0,0,1]},{"Kind":"Place","Key":"T6","Name":"ScientistTVMan","Pos":[-110.73404693603516,13.39871883392334,-299.9179992675781],"Wave":4,"Time":62.56451117398683,"CostEstimate":200,"Pivot":[-110.73404693603516,13.39871883392334,-299.9179992675781,1,0,0,0,1,0,0,0,1]},{"Kind":"Upgrade","Key":"T6","Name":"ScientistTVMan","Pos":[-110.73404693603516,13.39871883392334,-299.9179992675781],"Wave":5,"Time":77.55676168901846,"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T1","Name":"PumpkinFarmer","Pos":[-75.27851867675781,13.128976821899414,-320.2524108886719],"Wave":5,"Time":79.94923450099304,"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T2","Name":"PumpkinFarmer","Pos":[-76.10868835449219,13.128969192504883,-335.82598876953125],"Wave":5,"Time":81.31081345799612,"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T5","Name":"PumpkinFarmer","Pos":[-57.15621566772461,13.128976821899414,-302.3467102050781],"Wave":6,"Time":99.65467006602557,"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T3","Name":"PumpkinFarmer","Pos":[-60.9339714050293,13.128976821899414,-233.85629272460938],"Wave":6,"Time":102.08392444002675,"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T4","Name":"PumpkinFarmer","Pos":[-43.29868698120117,13.128973007202148,-184.49716186523438],"Wave":6,"Time":107.41443537600571,"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T6","Name":"ScientistTVMan","Pos":[-110.73404693603516,13.39871883392334,-299.9179992675781],"Wave":7,"Time":119.50021427700995,"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T1","Name":"PumpkinFarmer","Pos":[-75.27851867675781,13.128976821899414,-320.2524108886719],"Wave":7,"Time":126.535354327003,"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T2","Name":"PumpkinFarmer","Pos":[-76.10868835449219,13.128969192504883,-335.82598876953125],"Wave":8,"Time":138.83798963401932,"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T5","Name":"PumpkinFarmer","Pos":[-57.15621566772461,13.128976821899414,-302.3467102050781],"Wave":8,"Time":154.74630343000172,"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T3","Name":"PumpkinFarmer","Pos":[-60.9339714050293,13.128976821899414,-233.85629272460938],"Wave":9,"Time":158.76516525202896,"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T4","Name":"PumpkinFarmer","Pos":[-43.29868698120117,13.128973007202148,-184.49716186523438],"Wave":9,"Time":162.0369631149806,"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T6","Name":"ScientistTVMan","Pos":[-110.73404693603516,13.39871883392334,-299.9179992675781],"Wave":10,"Time":180.17765909800073,"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T1","Name":"PumpkinFarmer","Pos":[-75.27851867675781,13.128976821899414,-320.2524108886719],"Wave":10,"Time":183.99420097097754,"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T6","Name":"ScientistTVMan","Pos":[-110.73404693603516,13.39871883392334,-299.9179992675781],"Wave":11,"Time":199.26040982000995,"FromLevel":4,"Level":5},{"Kind":"Upgrade","Key":"T1","Name":"PumpkinFarmer","Pos":[-75.27851867675781,13.128976821899414,-320.2524108886719],"Wave":12,"Time":219.40955944702728,"FromLevel":4,"Level":5},{"Kind":"Upgrade","Key":"T2","Name":"PumpkinFarmer","Pos":[-76.10868835449219,13.128969192504883,-335.82598876953125],"Wave":13,"Time":239.4306889710133,"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T5","Name":"PumpkinFarmer","Pos":[-57.15621566772461,13.128976821899414,-302.3467102050781],"Wave":13,"Time":250.1638608420035,"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T2","Name":"PumpkinFarmer","Pos":[-76.10868835449219,13.128969192504883,-335.82598876953125],"Wave":14,"Time":259.6768751090276,"FromLevel":4,"Level":5},{"Kind":"Upgrade","Key":"T6","Name":"ScientistTVMan","Pos":[-110.73404693603516,13.39871883392334,-299.9179992675781],"Wave":15,"Time":290.0300772850169,"FromLevel":5,"Level":6},{"Kind":"Upgrade","Key":"T5","Name":"PumpkinFarmer","Pos":[-57.15621566772461,13.128976821899414,-302.3467102050781],"Wave":16,"Time":312.1608742559911,"FromLevel":4,"Level":5},{"Kind":"Upgrade","Key":"T3","Name":"PumpkinFarmer","Pos":[-60.9339714050293,13.128976821899414,-233.85629272460938],"Wave":16,"Time":316.44905987899983,"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T3","Name":"PumpkinFarmer","Pos":[-60.9339714050293,13.128976821899414,-233.85629272460938],"Wave":17,"Time":324.1699036260252,"FromLevel":4,"Level":5},{"Kind":"Upgrade","Key":"T4","Name":"PumpkinFarmer","Pos":[-43.29868698120117,13.128973007202148,-184.49716186523438],"Wave":17,"Time":326.26144789601676,"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T4","Name":"PumpkinFarmer","Pos":[-43.29868698120117,13.128973007202148,-184.49716186523438],"Wave":17,"Time":337.0492167979828,"FromLevel":4,"Level":5},{"Kind":"Place","Key":"T7","Name":"UpgradedTitanCameraman","Pos":[-92.9710693359375,19.116941452026367,-278.9793395996094],"Wave":19,"Time":364.27142564201495,"CostEstimate":1500,"Pivot":[-92.9710693359375,19.116941452026367,-278.9793395996094,1,0,0,0,1,0,0,0,1]},{"Kind":"Upgrade","Key":"T7","Name":"UpgradedTitanCameraman","Pos":[-92.9710693359375,19.116941452026367,-278.9793395996094],"Wave":19,"Time":366.1779755370226,"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T7","Name":"UpgradedTitanCameraman","Pos":[-92.9710693359375,19.116941452026367,-278.9793395996094],"Wave":19,"Time":373.55838626401965,"FromLevel":2,"Level":3},{"Kind":"Place","Key":"T8","Name":"MedicCameraman","Pos":[-89.4378662109375,13.127859115600586,-282.9404602050781],"Wave":19,"Time":378.9051527720294,"CostEstimate":300,"Pivot":[-89.4378662109375,13.127859115600586,-282.9404602050781,1,0,0,0,1,0,0,0,1]},{"Kind":"Upgrade","Key":"T8","Name":"MedicCameraman","Pos":[-89.4378662109375,13.127859115600586,-282.9404602050781],"Wave":20,"Time":380.29539048002334,"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T8","Name":"MedicCameraman","Pos":[-89.4378662109375,13.127859115600586,-282.9404602050781],"Wave":20,"Time":380.80703594797524,"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T7","Name":"UpgradedTitanCameraman","Pos":[-92.9710693359375,19.116941452026367,-278.9793395996094],"Wave":21,"Time":401.6533728680224,"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T7","Name":"UpgradedTitanCameraman","Pos":[-92.9710693359375,19.116941452026367,-278.9793395996094],"Wave":23,"Time":440.9824772279826,"FromLevel":4,"Level":5},{"Kind":"Upgrade","Key":"T6","Name":"ScientistTVMan","Pos":[-110.73404693603516,13.39871883392334,-299.9179992675781],"Wave":24,"Time":473.57993028801866,"FromLevel":6,"Level":7},{"Kind":"Upgrade","Key":"T7","Name":"UpgradedTitanCameraman","Pos":[-92.9710693359375,19.116941452026367,-278.9793395996094],"Wave":27,"Time":527.7434531840263,"FromLevel":5,"Level":6},{"Kind":"Place","Key":"T9","Name":"UpgradedTitanCameraman","Pos":[-92.98621368408203,19.116939544677734,-294.22039794921875],"Wave":27,"Time":540.5555241170223,"CostEstimate":1500,"Pivot":[-92.98621368408203,19.116939544677734,-294.22039794921875,1,0,0,0,1,0,0,0,1]},{"Kind":"Upgrade","Key":"T9","Name":"UpgradedTitanCameraman","Pos":[-92.98621368408203,19.116939544677734,-294.22039794921875],"Wave":28,"Time":541.8062488560099,"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T9","Name":"UpgradedTitanCameraman","Pos":[-92.98621368408203,19.116939544677734,-294.22039794921875],"Wave":28,"Time":542.5101953140111,"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T8","Name":"MedicCameraman","Pos":[-89.4378662109375,13.127859115600586,-282.9404602050781],"Wave":28,"Time":559.7149727549986,"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T9","Name":"UpgradedTitanCameraman","Pos":[-92.98621368408203,19.116939544677734,-294.22039794921875],"Wave":29,"Time":576.4574373840005,"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T9","Name":"UpgradedTitanCameraman","Pos":[-92.98621368408203,19.116939544677734,-294.22039794921875],"Wave":31,"Time":603.0331185199902,"FromLevel":4,"Level":5},{"Kind":"Upgrade","Key":"T9","Name":"UpgradedTitanCameraman","Pos":[-92.98621368408203,19.116939544677734,-294.22039794921875],"Wave":33,"Time":653.4911981360056,"FromLevel":5,"Level":6},{"Kind":"Place","Key":"T10","Name":"UpgradedTitanCameraman","Pos":[-89.57887268066406,19.116943359375,-307.957275390625],"Wave":34,"Time":667.2615484429989,"CostEstimate":1500,"Pivot":[-89.57887268066406,19.116943359375,-307.957275390625,1,0,0,0,1,0,0,0,1]},{"Kind":"Upgrade","Key":"T10","Name":"UpgradedTitanCameraman","Pos":[-89.57887268066406,19.116943359375,-307.957275390625],"Wave":34,"Time":668.5856220889837,"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T10","Name":"UpgradedTitanCameraman","Pos":[-89.57887268066406,19.116943359375,-307.957275390625],"Wave":34,"Time":671.8232609939878,"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T10","Name":"UpgradedTitanCameraman","Pos":[-89.57887268066406,19.116943359375,-307.957275390625],"Wave":35,"Time":688.8812224980211,"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T10","Name":"UpgradedTitanCameraman","Pos":[-89.57887268066406,19.116943359375,-307.957275390625],"Wave":37,"Time":723.9789974319865,"FromLevel":4,"Level":5},{"Kind":"Upgrade","Key":"T10","Name":"UpgradedTitanCameraman","Pos":[-89.57887268066406,19.116943359375,-307.957275390625],"Wave":38,"Time":762.8094030939974,"FromLevel":5,"Level":6},{"Kind":"Place","Key":"T11","Name":"MedicCameraman","Pos":[-86.55386352539062,13.127862930297852,-298.62677001953125],"Wave":39,"Time":765.3783516350086,"CostEstimate":300,"Pivot":[-86.55386352539062,13.127862930297852,-298.62677001953125,1,0,0,0,1,0,0,0,1]},{"Kind":"Upgrade","Key":"T11","Name":"MedicCameraman","Pos":[-86.55386352539062,13.127862930297852,-298.62677001953125],"Wave":39,"Time":766.7407362179947,"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T11","Name":"MedicCameraman","Pos":[-86.55386352539062,13.127862930297852,-298.62677001953125],"Wave":39,"Time":767.2713183009764,"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T11","Name":"MedicCameraman","Pos":[-86.55386352539062,13.127862930297852,-298.62677001953125],"Wave":39,"Time":781.7682889730204,"FromLevel":3,"Level":4},{"Kind":"Place","Key":"T12","Name":"UpgradedTitanCameraman","Pos":[-72.55491638183594,19.116943359375,-297.4478454589844],"Wave":40,"Time":788.8764177199919,"CostEstimate":1500,"Pivot":[-72.55491638183594,19.116943359375,-297.4478454589844,1,0,0,0,1,0,0,0,1]},{"Kind":"Upgrade","Key":"T12","Name":"UpgradedTitanCameraman","Pos":[-72.55491638183594,19.116943359375,-297.4478454589844],"Wave":40,"Time":790.1167680840008,"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T12","Name":"UpgradedTitanCameraman","Pos":[-72.55491638183594,19.116943359375,-297.4478454589844],"Wave":41,"Time":807.6298872960033,"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T12","Name":"UpgradedTitanCameraman","Pos":[-72.55491638183594,19.116943359375,-297.4478454589844],"Wave":41,"Time":820.4096246869885,"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T12","Name":"UpgradedTitanCameraman","Pos":[-72.55491638183594,19.116943359375,-297.4478454589844],"Wave":43,"Time":846.6489585830132,"FromLevel":4,"Level":5},{"Kind":"Upgrade","Key":"T12","Name":"UpgradedTitanCameraman","Pos":[-72.55491638183594,19.116943359375,-297.4478454589844],"Wave":44,"Time":880.3121719040209,"FromLevel":5,"Level":6},{"Kind":"Place","Key":"T13","Name":"UpgradedTitanCameraman","Pos":[-101.28736877441406,19.116943359375,-258.2791748046875],"Wave":46,"Time":917.395223243977,"CostEstimate":1500,"Pivot":[-101.28736877441406,19.116943359375,-258.2791748046875,1,0,0,0,1,0,0,0,1]},{"Kind":"Upgrade","Key":"T13","Name":"UpgradedTitanCameraman","Pos":[-101.28736877441406,19.116943359375,-258.2791748046875],"Wave":46,"Time":919.3965990759898,"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T13","Name":"UpgradedTitanCameraman","Pos":[-101.28736877441406,19.116943359375,-258.2791748046875],"Wave":46,"Time":919.9456325659994,"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T13","Name":"UpgradedTitanCameraman","Pos":[-101.28736877441406,19.116943359375,-258.2791748046875],"Wave":46,"Time":921.0236776170204,"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T13","Name":"UpgradedTitanCameraman","Pos":[-101.28736877441406,19.116943359375,-258.2791748046875],"Wave":47,"Time":940.1962616199744,"FromLevel":4,"Level":5},{"Kind":"Upgrade","Key":"T13","Name":"UpgradedTitanCameraman","Pos":[-101.28736877441406,19.116943359375,-258.2791748046875],"Wave":49,"Time":967.5896291619865,"FromLevel":5,"Level":6},{"Kind":"Place","Key":"T14","Name":"UpgradedTitanCameraman","Pos":[-104.39833068847656,19.116939544677734,-307.42156982421875],"Wave":50,"Time":1006.8033580530318,"CostEstimate":1500,"Pivot":[-104.39833068847656,19.116939544677734,-307.42156982421875,1,0,0,0,1,0,0,0,1]},{"Kind":"Upgrade","Key":"T14","Name":"UpgradedTitanCameraman","Pos":[-104.39833068847656,19.116939544677734,-307.42156982421875],"Wave":50,"Time":1009.2974872710183,"FromLevel":1,"Level":2},{"Kind":"Upgrade","Key":"T14","Name":"UpgradedTitanCameraman","Pos":[-104.39833068847656,19.116939544677734,-307.42156982421875],"Wave":50,"Time":1009.4983845630195,"FromLevel":2,"Level":3},{"Kind":"Upgrade","Key":"T14","Name":"UpgradedTitanCameraman","Pos":[-104.39833068847656,19.116939544677734,-307.42156982421875],"Wave":50,"Time":1009.4983845630195,"FromLevel":3,"Level":4},{"Kind":"Upgrade","Key":"T14","Name":"UpgradedTitanCameraman","Pos":[-104.39833068847656,19.116939544677734,-307.42156982421875],"Wave":50,"Time":1027.463878931012,"FromLevel":4,"Level":5},{"Kind":"Upgrade","Key":"T14","Name":"UpgradedTitanCameraman","Pos":[-104.39833068847656,19.116939544677734,-307.42156982421875],"Wave":50,"Time":1067.1030139679788,"FromLevel":5,"Level":6}]]==])
local PLACE_ID=131703399727686
if game.PlaceId~=PLACE_ID then warn("[WORLD] Enter the recorded match place first; no teleport attempted") return end
local Players=game:GetService("Players")
local UIS=game:GetService("UserInputService")
local RunService=game:GetService("RunService")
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
label("NORTHPOLE v31 | FARM RAY + UTC ORDER",4,22)
local status=label("Set actual hotbar slots; SOLO, correct map",28,32)
local stopped=true; local running=false; local armed=false; local replayEnabled=true; local logLines={}; local roundCount=0
local function log(s)
    local text=string.format("[WORLD %.2f] %s",os.clock(),tostring(s)); print(text); logLines[#logLines+1]=text
    if #logLines>3000 then table.remove(logLines,1) end
    if status.Parent then status.Text=tostring(s) end
    if type(writefile)=="function" and (s:find("PLACE CANDIDATE",1,true) or s:find("PLACE SKIP",1,true) or s:find("SITE BLOCKED",1,true) or s:find("ACTION SKIP",1,true) or s:find("PLACE BOUND",1,true) or s:find("EXACT ",1,true) or s:find("UPGRADE DIAG",1,true) or s:find("INSPECT RETRY",1,true) or s:find("ROUND SUMMARY",1,true) or s:find("PLACE RETRY",1,true) or s:find("PLACE RECHECK",1,true) or s:find("PLACE HOLD",1,true) or s:find("PLACEMENT RETRY",1,true) or s:find("PLACE UNRESOLVED",1,true) or s:find("AUTO WAIT",1,true) or s:find("ERROR",1,true) or s:find("AIM FAILED",1,true) or s:find("FARM AUDIT",1,true) or s:find("FARM RESERVE",1,true) or s:find("READY NORTHPOLE",1,true)) then
        pcall(writefile,"LegacyTTD_v31_diagnostic.txt",table.concat(logLines,"\n"))
    end
end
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
local copy=button("COPY LOGS",6,211,115)
local toggle=button("REPLAY: ON",127,211,115)
copy.Activated:Connect(function() if type(setclipboard)=="function" then pcall(setclipboard,table.concat(logLines,"\n")) end end)
toggle.Activated:Connect(function() replayEnabled=not replayEnabled; toggle.Text=replayEnabled and "REPLAY: ON" or "REPLAY: OFF" end)
local function norm(v) return tostring(v or ""):lower():gsub("<[^>]*>",""):gsub("[^%w]","") end
local function txt(n) return (n:IsA("TextLabel") or n:IsA("TextButton")) and n.Text or "" end
local function visible(n)
    if not n or not n:IsDescendantOf(pg) then return false end
    while n and n~=pg do
        if n:IsA("GuiObject") and not n.Visible then return false end
        if n:IsA("LayerCollector") and not n.Enabled then return false end
        n=n.Parent
    end
    return true
end
-- GUI position is derived from the current layout, not recorded pixels.
local function guiPoint(b)
    local p=b.AbsolutePosition+b.AbsoluteSize/2
    local screen=b:FindFirstAncestorWhichIsA("ScreenGui")
    if screen and not screen.IgnoreGuiInset then
        local ok,inset=pcall(function() return game:GetService("GuiService"):GetGuiInset() end)
        if ok and inset then p=p+inset end
    end
    return p
end
local function midpoint(n) return n.AbsolutePosition+n.AbsoluteSize/2 end
local function onScreen(n)
    if not n:IsA("GuiObject") or not visible(n) then return false end
    local camera=workspace.CurrentCamera; if not camera then return false end
    local p=guiPoint(n); local v=camera.ViewportSize
    return n.AbsoluteSize.X>1 and n.AbsoluteSize.Y>1 and p.X>2 and p.Y>2 and p.X<v.X-2 and p.Y<v.Y-2
end
local function parseMoney(t)
    local v,s=tostring(t):gsub("%s",""):match("%$([%d,%.]+)([kKmMbB]?)")
    if not v then return nil end
    local n=tonumber((v:gsub(",",""))); if not n then return nil end
    return math.floor(n*(({k=1e3,m=1e6,b=1e9})[s:lower()] or 1)+.5)
end
local function cash()
    local match=pg:FindFirstChild("Match"); local f=match and match:FindFirstChild("MoneyFrame"); local n=f and f:FindFirstChild("GameMoney")
    if n and visible(n) then return parseMoney(txt(n)) or tonumber((txt(n):gsub("[%s,$]",""))) end
end
local function wave()
    local match=pg:FindFirstChild("Match"); if not match then return end
    local found
    for _,n in ipairs(match:GetDescendants()) do
        if visible(n) then
            local raw=txt(n):gsub("<[^>]*>",""); local v=tonumber(raw:lower():match("^%s*wave%s*[:#%-]?%s*(%d+)"))
            if not v and ({wave=true,wavetext=true,wavelabel=true,wavenumber=true,currentwave=true,wavecount=true,wavecounter=true,wavedisplay=true})[norm(n.Name)] then v=tonumber(raw:match("^%s*(%d+)%s*$") or raw:match("^%s*(%d+)%s*/%s*%d+%s*$")) end
            if v then if found and found~=v then return nil end; found=v end
        end
    end
    return found
end
local function replayCandidate(b)
    if not b:IsA("GuiButton") or not onScreen(b) then return false end
    local function exact(v)
        local n=norm(v); return n=="playagain" or n=="playagainbutton" or n=="replay" or n=="replaybutton"
    end
    if exact(b.Name) or exact(txt(b)) then return true end
    for _,n in ipairs(b:GetDescendants()) do
        if visible(n) and exact(txt(n)) then return true end
    end
    return false
end
local function resultButton()
    local match=pg:FindFirstChild("Match"); local f=match and match:FindFirstChild("MatchFinish")
    if not f or not visible(f) then return nil,false end
    local root=f:FindFirstChild("MatchFinishFrame")
    local finished=root and visible(root) or false
    if finished then
        local options=root:FindFirstChild("EndOptions"); local play=options and options:FindFirstChild("PlayAgain"); local bf=play and play:FindFirstChild("ButtonFrame"); local b=bf and bf:FindFirstChild("PlayAgainButton")
        if b and b:IsA("GuiButton") and onScreen(b) then return b,true end
    end
    local candidates={}
    for _,b in ipairs(f:GetDescendants()) do
        if replayCandidate(b) then candidates[#candidates+1]=b end
    end
    if #candidates==1 then return candidates[1],true end
    return nil,finished or #candidates>0
end
local function active() local _,done=resultButton(); return not stopped and gui.Parent~=nil and not done end
local FAST_POLL=.025
local function waitFor(sec,fn,ignoreStop)
    local untilAt=os.clock()+sec
    repeat
        if not ignoreStop and not active() then return nil end
        local a,b=fn(); if a then return a,b end
        task.wait(FAST_POLL)
    until os.clock()>=untilAt
end
local function tap(x,y,method)
    local c=workspace.CurrentCamera; if not c then return false end
    local v=c.ViewportSize; x=math.floor(x+.5); y=math.floor(y+.5)
    if x<2 or y<2 or x>v.X-2 or y>v.Y-2 then return false end
    local touch=method=="TOUCH"
    local ok,err=pcall(function()
        if touch then VIM:SendTouchEvent(1,0,x,y); task.wait(.12); VIM:SendTouchEvent(1,2,x,y)
        else VIM:SendMouseMoveEvent(x,y,game); task.wait(.04); VIM:SendMouseButtonEvent(x,y,0,true,game,0); task.wait(.10); VIM:SendMouseButtonEvent(x,y,0,false,game,0) end
    end)
    if not ok then
        pcall(function() if touch then VIM:SendTouchEvent(1,2,x,y) else VIM:SendMouseButtonEvent(x,y,0,false,game,0) end end)
        log("INPUT ERROR | "..tostring(err))
    end
    return ok
end
local function tapButton(b,method)
    if not b or not b:IsA("GuiButton") or not visible(b) then return false end
    if method=="GUI" then
        if type(firesignal)~="function" then return false end
        local ok,err=pcall(function() firesignal(b.Activated,nil,1) end)
        if not ok then log("GUI INPUT ERROR | "..tostring(err)) end
        return ok
    end
    local p=guiPoint(b); return tap(p.X,p.Y,method or (UIS.TouchEnabled and "TOUCH" or "VIM"))
end
local function hotbar()
    local root=pg:FindFirstChild("TroopsSelector",true); local buttons={}
    if not root then return buttons end
    for _,b in ipairs(root:GetDescendants()) do if b:IsA("GuiButton") and b.Name=="InteractiveButton" and onScreen(b) then buttons[#buttons+1]=b end end
    if #buttons~=5 then return {} end
    -- Named slots remain stable when the hotbar wraps or changes orientation.
    local indexed={};local named=true
    for _,b in ipairs(buttons) do
        local n=b.Parent;local i
        while n and n~=root do
            i=tonumber(n.Name:match("^Troop([1-5])$"));if i then break end;n=n.Parent
        end
        if not i or indexed[i] then named=false;break end
        indexed[i]=b
    end
    if named then return indexed end
    local minx,maxx,miny,maxy=math.huge,-math.huge,math.huge,-math.huge
    for _,b in ipairs(buttons) do local p=midpoint(b);minx=math.min(minx,p.X);maxx=math.max(maxx,p.X);miny=math.min(miny,p.Y);maxy=math.max(maxy,p.Y) end
    local horizontal=maxx-minx>=maxy-miny
    table.sort(buttons,function(a,b) local x,y=midpoint(a),midpoint(b); return horizontal and (x.X<y.X or x.X==y.X and x.Y<y.Y) or not horizontal and (x.Y<y.Y or x.Y==y.Y and x.X<y.X) end)
    return buttons
end
-- Auto Skip: exact HUD path first; no dependence on the label being on-screen.
local function colorState(b)
    local function read(c)
        if c.G>.46 and c.G>c.R*1.48 and c.G>c.B*1.4 then return "GREEN" end
        if c.R>.5 and c.R>c.G*1.5 and c.R>c.B*1.32 then return "RED" end
    end
    local function state(n)
        if not n:IsA("GuiObject") or not visible(n) then return nil end
        local bg=n.BackgroundTransparency<.85 and read(n.BackgroundColor3) or nil
        local im=(n:IsA("ImageButton") or n:IsA("ImageLabel")) and n.ImageTransparency<.85 and read(n.ImageColor3) or nil
        if bg and im and bg~=im then return nil,true end
        return bg or im
    end
    local direct,conflict=state(b)
    if conflict then return nil end
    if direct then return direct end
    local found
    for _,n in ipairs(b:GetDescendants()) do
        local c,ambiguous=state(n)
        if ambiguous or (found and c and c~=found) then return nil end
        if c then found=c end
    end
    return found
end
local function autoSkip()
    local match=pg:FindFirstChild("Match")
    if not match then return nil,nil,"Match HUD missing" end
    local top=match:FindFirstChild("TopFrame")
    local root=top and top:FindFirstChild("AutoSkip")
    local exact=root and root:FindFirstChild("OnAndOff")
    if exact and exact:IsA("GuiButton") and visible(exact) then return exact,colorState(exact),"exact path" end
    local candidates={}
    for _,n in ipairs(match:GetDescendants()) do
        if n:IsA("GuiButton") and norm(n.Name)=="onandoff" and visible(n) then
            local parent=n.Parent
            while parent and parent~=match do
                if norm(parent.Name)=="autoskip" then candidates[#candidates+1]=n;break end
                parent=parent.Parent
            end
        end
    end
    if #candidates==1 then return candidates[1],colorState(candidates[1]),"AutoSkip ancestor" end
    if #candidates>1 then return nil,nil,"ambiguous AutoSkip controls" end
    return nil,nil,"AutoSkip button not loaded"
end
-- Run in the main round loop, never in a competing input coroutine.
local skipNext,skipLastInfo,skipMethod,skipWasGreen=0,-math.huge,1,false
local skipMethods={"GUI","CLICK","TOUCH","VIM"}
local function resetSkip()
    skipNext,skipLastInfo,skipMethod,skipWasGreen=0,-math.huge,1,false
end
local function ensureSkip()
    local now=os.clock()
    if now<skipNext or not active() then return skipWasGreen end
    local b,state,source=autoSkip()
    if state=="GREEN" then
        if not skipWasGreen then log("AUTOSKIP GREEN | confirmed | "..source) end
        skipWasGreen=true;skipMethod=1;skipNext=now+1.0;return true
    end
    skipWasGreen=false
    if not b or state~="RED" then
        skipNext=now+.25
        if now-skipLastInfo>=5 then
            skipLastInfo=now;log("AUTOSKIP WAIT | "..source.." | state="..tostring(state))
        end
        return false
    end
    for attempt=1,#skipMethods do
        local method=skipMethods[skipMethod]
        skipMethod=skipMethod%#skipMethods+1
        local isGUI=method=="GUI" or method=="CLICK"
        if (isGUI and type(firesignal)=="function") or (not isGUI and onScreen(b)) then
            -- Re-read before every input: never toggle a known GREEN/unknown state.
            local current,observed=autoSkip()
            if current~=b or observed~="RED" or not active() then skipNext=os.clock()+.25;return false end
            log("AUTOSKIP TRY | "..method.." | "..b:GetFullName())
            local ok,err
            if isGUI then
                ok,err=pcall(function()
                    if method=="GUI" then firesignal(b.Activated,nil,1) else firesignal(b.MouseButton1Click) end
                end)
            else ok=tapButton(b,method) end
            if not ok then log("AUTOSKIP INPUT FAILED | "..method.." | "..tostring(err)) end
            -- Wait for replication before another toggle, even when an input reports failure.
            if waitFor(1.5,function() local _,s=autoSkip();return s=="GREEN" end) then
                skipWasGreen=true;skipMethod=1;skipNext=os.clock()+1.0
                log("AUTOSKIP GREEN | "..method);return true
            end
            skipNext=os.clock()+.35
            return false
        end
    end
    skipNext=now+1
    if now-skipLastInfo>=5 then skipLastInfo=now;log("AUTOSKIP WAIT | no available input method") end
    return false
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
    if count==1 then return found,foundPos,count end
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
    local match=pg:FindFirstChild("Match"); local n=match and match:FindFirstChild("InspectMenu",true)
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
    local b=r:FindFirstChild("UpgradeButton",true)
    if not b or not b:IsA("GuiButton") or not onScreen(b) then return nil,"UpgradeButton missing or offscreen" end
    local price,source=inspectPrice(r,b)
    if not price then return nil,"live upgrade cost unreadable or ambiguous: "..source end
    return {root=r,button=b,level=lv,cost=price,priceSource=source}
end
local savedCamera
local function aim(target,offset)
    local c=workspace.CurrentCamera; if not c then return end
    if not savedCamera or savedCamera.c~=c then savedCamera={c=c,kind=c.CameraType,frame=c.CFrame,subject=c.CameraSubject} end
    local desired=CFrame.lookAt(target+offset,target)
    c.CameraType=Enum.CameraType.Scriptable;c.CFrame=desired;task.wait(.09)
    if workspace.CurrentCamera~=c then return end
    -- Reject a stale camera pose rather than clicking at a mismatched projection.
    if (c.CFrame.Position-desired.Position).Magnitude>.25 or c.CFrame.LookVector:Dot(desired.LookVector)<.999 then
        task.wait(.06)
        if workspace.CurrentCamera~=c or (c.CFrame.Position-desired.Position).Magnitude>.25 or c.CFrame.LookVector:Dot(desired.LookVector)<.999 then
            log("CAMERA NOT READY | expected="..tostring(desired.Position).." | actual="..tostring(c.CFrame.Position));return
        end
    end
    local p,on=c:WorldToViewportPoint(target)
    local v=c.ViewportSize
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
local confirmed,uncertain,blocked,done,placeClicks={},{},{},{},{}
-- v2: distinguish selection failure from aim failure; remember only witnessed
-- successful UI methods, never send a placement without a real matching preview.
local selectMethod={}
local function selectionMethods(name)
    local order={};local seen={}
    local function add(m) if m and not seen[m] and (m~="GUI" or type(firesignal)=="function") then seen[m]=true;order[#order+1]=m end end
    add(selectMethod[name])
    if UIS.TouchEnabled then add("GUI");add("TOUCH");add("VIM") else add("VIM");add("GUI");add("TOUCH") end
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
        if tapButton(b,method) and waitFor(1.4,function() return preview()==nil end) then return true end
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
        local b=hotbar()[slot[a.Name]]
        if not b then return nil,"5 hotbar buttons not ready" end
        local p=guiPoint(b)
        log(string.format("SELECT %s | slot=%d | %s | %.0f,%.0f | %s",a.Key,slot[a.Name],method,p.X,p.Y,b:GetFullName()))
        if tapButton(b,method) then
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
local placeBatch={}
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
        local m,n=preview();if not m or n~=a.Name then return false,"preview lost during rotation" end
        local _,detail,_,angle=Exact.pose(m,a,true)
        if angle and angle<=Exact.angle then return true end
        if turn==4 or not angle or not active() then return false,"rotation unconfirmed: "..detail end
        local buttons={}
        for _,b in ipairs(pg:GetDescendants()) do
            if b:IsA("GuiButton") and visible(b) and onScreen(b) then
                local k=norm(b.Name);local text=norm(txt(b))
                if k=="rotate" or k=="rotatebutton" or k=="rotationbutton" or text=="rotate" then buttons[#buttons+1]=b end
            end
        end
        local sent=false
        if #buttons==1 then sent=tapButton(buttons[1],UIS.TouchEnabled and "TOUCH" or "VIM")
        elseif #buttons==0 then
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
    if x<v.X*.08 or x>v.X*.92 or y<v.Y*.08 or y>v.Y*.82 then return nil,"hover outside central viewport" end
    local pose=c.CFrame
    local ok=pcall(function() VIM:SendMouseMoveEvent(x,y,game) end)
    if not ok then return nil,"hover input unavailable" end
    task.wait(.08)
    if not active() or workspace.CurrentCamera~=c or c.ViewportSize~=v or (c.CFrame.Position-pose.Position).Magnitude>.05 or c.CFrame.LookVector:Dot(pose.LookVector)<.9999 then return nil,"camera or viewport changed" end
    local ghost,n=preview(); if not ghost or n~=a.Name then return nil,"preview unavailable" end
    local p=pos(ghost); if not p then return nil,"preview position unavailable" end
    return p,nil,x,y
end
function Exact.solve(ax,az,bx,bz,dx,dz)
    local det=ax*bz-bx*az
    if math.abs(det)<.000001 then return nil end
    return (dx*bz-bx*dz)/det,(ax*dz-dx*az)/det
end
function Exact.align(a,c,p)
    local goal=vec(a.Pos)
    local v=c.ViewportSize
    local frame=c.CFrame
    local good,why=Exact.rotate(a);if not good then return nil,why end
    local x,y=math.floor(p.X+.5),math.floor(p.Y+.5)
    for iter=1,5 do
        local q,err,xx,yy=Exact.hover(a,c,x,y);if not q then return nil,err end
        x,y=xx,yy
        local ghost,n=preview();local aligned,detail=Exact.pose(ghost,a,true)
        log("EXACT PREVIEW | "..a.Key.." | "..detail.." | screen="..x..","..y)
        if n==a.Name and aligned then
            task.wait(.06)
            local live,ln=preview();local stable,dd=Exact.pose(live,a,true)
            if ln==a.Name and stable and workspace.CurrentCamera==c and c.ViewportSize==v and (c.CFrame.Position-frame.Position).Magnitude<=.05 and c.CFrame.LookVector:Dot(frame.LookVector)>=.9999 then
                log("EXACT ALIGNED | "..a.Key.." | "..dd)
                return Vector2.new(x,y)
            end
            return nil,"preview or camera changed before click"
        end
        local step=math.max(4,math.floor(math.min(v.X,v.Y)*.025+.5))
        local px,ex=Exact.hover(a,c,x+step,y);if not px then return nil,ex end
        local py,ey=Exact.hover(a,c,x,y+step);if not py then return nil,ey end
        local sx,sy=Exact.solve((px.X-q.X)/step,(px.Z-q.Z)/step,(py.X-q.X)/step,(py.Z-q.Z)/step,goal.X-q.X,goal.Z-q.Z)
        if not sx then return nil,"preview not responsive to cursor movement" end
        local limit=math.min(v.X,v.Y)*.12
        x=x+math.clamp(sx,-limit,limit);y=y+math.clamp(sy,-limit,limit)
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
    local ok,err=pcall(function()
        VIM:SendMouseButtonEvent(x,y,0,true,game,0)
        task.wait(.10)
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
        local p,c=aim(g,offset)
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
                p,c=aim(g,offset)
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
                    placeClicks[a.Key]=(placeClicks[a.Key] or 0)+1
                    log(string.format("PLACE %s | %s | attempt %d/%d | %s | view=%d | cash=%s | screen=%.0f,%.0f",a.Key,a.Name,placeClicks[a.Key],MAX_PLACE_CLICKS,method,attempt,tostring(before),p.X,p.Y))
                    local live,liveName=preview();local precise,poseWhy=Exact.pose(live,a,true)
                    if liveName~=a.Name or not precise or workspace.CurrentCamera~=c then return "SELECT_RETRY","preview changed before input: "..poseWhy end
                    local sent,dispatched,commitWhy=Exact.commit(a,c,p)
                    if not dispatched then
                        placeClicks[a.Key]=math.max(0,placeClicks[a.Key]-1)
                        return "SELECT_RETRY",tostring(commitWhy)
                    end
                    Bound.history[a.Key]=Bound.history[a.Key] or {}
                    table.insert(Bound.history[a.Key],{name=a.Name,pos=a.Pos,snapshot=preexisting})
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
    -- A streamed-out farm elsewhere on the map need not block an isolated local ray.
    -- Refuse unknown positions and rays near a missing farm's last bound position.
    if a and a.Name=="PumpkinFarmer" then
        local endpoint=ray.Origin+ray.Direction*(nearest+.5)
        local dx,dz=endpoint.X-ray.Origin.X,endpoint.Z-ray.Origin.Z
        local denom=dx*dx+dz*dz
        for _,record in ipairs(actions) do
            if record.Kind=="Place" and record.Name==a.Name and record.Key~=a.Key and confirmed[record.Key] then
                local bound=locate(record)
                if not bound then
                    local last=actualPlacement[record.Key]
                    if not last then return nil,"missing farm position unknown" end
                    local x,z=last.X-ray.Origin.X,last.Z-ray.Origin.Z
                    local t=denom>1e-8 and math.clamp((x*dx+z*dz)/denom,0,1) or 0
                    local ex,ez=x-t*dx,z-t*dz
                    if ex*ex+ez*ez<=12*12 then return nil,"missing farm near selection ray: "..record.Key end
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
local function upgrade(a)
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
    if r then
        local close=r:FindFirstChild("CloseButton",true) or r:FindFirstChild("ExitButton",true)
        if close and close:IsA("GuiButton") then tapButton(close,type(firesignal)=="function" and "GUI" or nil);waitFor(.5,function() return not inspectRoot() end) end
        if inspectRoot() then
            -- Do not click Upgrade on an old menu whose selected instance is unknown.
            -- Click on empty visible ground only with no placement preview.
            local target=pos(m);local p,c=aim(target+Vector3.new(0,0,12),Vector3.new(12,30,10))
            if p then local params=RaycastParams.new();params.FilterType=Enum.RaycastFilterType.Include;params.FilterDescendantsInstances={workspace:FindFirstChild("Troops")}; if not rayFrom(c,p,params) then tap(p.X,p.Y,UIS.TouchEnabled and "TOUCH" or "VIM");waitFor(.5,function() return not inspectRoot() end) end end
        end
        if inspectRoot() then return "SELECT_RETRY","cannot confirm previous InspectMenu closed" end
    end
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
    if a.Name=="PumpkinFarmer" and not selling then
        offsets={Vector3.new(0,7,1),Vector3.new(3,6,3),Vector3.new(-3,6,3),Vector3.new(0,6,-3),Vector3.new(8,16,12),Vector3.new(-10,13,8),Vector3.new(1,22,-12),Vector3.new(18,9,-4)}
    elseif selling then
        offsets={Vector3.new(0,7,1),Vector3.new(3,5,3),Vector3.new(-3,5,3),Vector3.new(0,3,-2),Vector3.new(8,16,12),Vector3.new(-10,13,8),Vector3.new(1,22,-12),Vector3.new(18,9,-4)}
    end
    local sameLevel=0;local unknownLevel=0;local observedCopies=0
    for _,t in ipairs(troops()) do if t:IsA("Model") and norm(t.Name)==norm(a.Name) then
        observedCopies=observedCopies+1;local l=level(t)
        if l==lv then sameLevel=sameLevel+1 elseif not l then unknownLevel=unknownLevel+1 end
    end end
    -- Count previously placed copies too: streamed-out models are not proof of absence.
    local recordedCopies=0
    for _,p in ipairs(actions) do if p.Kind=="Place" and p.Name==a.Name and confirmed[p.Key] then recordedCopies=recordedCopies+1 end end
    local unique=(not selling and sameLevel==1 and unknownLevel==0 and observedCopies>=recordedCopies)
    local allCopiesPresent=observedCopies>=recordedCopies
    local allowGeometry=allCopiesPresent or (a.Name=="PumpkinFarmer" and not selling)
    local state;local chosenGeometry;local lastWhy="no usable selection ray";local clicks=0
    log("INSPECT BEGIN | "..a.Key.." | Lv"..lv.." | same-level="..sameLevel.." | observed="..observedCopies.." | known="..recordedCopies)
    local viewKey=(selling and "Sell:" or "")..a.Key
    local order={};local preferred=inspectView[viewKey] or 1
    order[1]=preferred
    for n=1,#offsets do if n~=preferred then order[#order+1]=n end end
    for _,i in ipairs(order) do
        local off=offsets[i]
        if not active() then return "STOP" end
        local transient,reason=selectionReady(a,m,lv); if transient then return transient,reason end
        local p,c=aim(center,off)
        local transient,reason=selectionReady(a,m,lv); if transient then return transient,reason end
        if p and c then
            local choices={}; local fallback; local geometric;local geoWhy="no eligible geometry"
            local targetParts,otherBoxes
            if not unique and allowGeometry then targetParts,otherBoxes=inspectGeometry(m) end
            for _,candidate in ipairs(points) do
                local q,on=c:WorldToViewportPoint(candidate.point)
                if on and q.X>3 and q.Y>3 and q.X<c.ViewportSize.X-3 and q.Y<c.ViewportSize.Y-3 then
                    local hit=rayFrom(c,q,params)
                    if selling then
                        if (not hit or hit.Instance:IsDescendantOf(m)) and not geometric and allCopiesPresent then
                            local depth,reason=isolatedVisualRay(c,q,targetParts,otherBoxes,a)
                            geoWhy=reason or "isolated visible part"
                            if depth then geometric={p=q,name=candidate.name,ray="visual isolated",depth=depth} end
                        end
                    elseif hit and hit.Instance:IsDescendantOf(m) then choices[#choices+1]={p=q,name=candidate.name,ray="target"}
                    elseif not hit then
                        if unique and not fallback then fallback={p=q,name=candidate.name,ray="none; unique level"} end
                        if not unique and not geometric and allowGeometry then
                            local depth,reason=isolatedVisualRay(c,q,targetParts,otherBoxes,a)
                            geoWhy=reason or "isolated visible part"
                            if depth then geometric={p=q,name=candidate.name,ray="visual isolated",depth=depth} end
                        end
                    end
                end
            end
            local choice=choices[1] or geometric or fallback
            if geometric and choice==geometric then
                log(string.format("INSPECT GEOMETRY | %s | view=%d | foreground clear | depth=%.2f | copies=%d/%d",a.Key,i,geometric.depth,observedCopies,recordedCopies))
            end
            if choice then
                local transient,reason=selectionReady(a,m,lv); if transient then return transient,reason end
                local method=(UIS.TouchEnabled and i%2==1) and "TOUCH" or "VIM"
                clicks=clicks+1
                log(string.format("INSPECT CLICK | %s | view=%d | %s | %s | ray=%s | %.0f,%.0f",a.Key,i,method,choice.name,choice.ray,choice.p.X,choice.p.Y))
                local ok=tap(choice.p.X,choice.p.Y,method)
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
    if not state or state.level~=lv then return "SELECT_RETRY","exact selection not confirmed: "..lastWhy.."; clicks="..clicks end
    local before=cash(); if not before or before<state.cost then return "WAIT",selling and "need readable balance before sale" or "need live upgrade price "..state.cost end
    local transient,reason=selectionReady(a,m,lv); if transient then return transient,reason end
    local otherLevels={}; for _,t in ipairs(troops()) do if t:IsA("Model") and t~=m and norm(t.Name)==norm(a.Name) then otherLevels[t]=level(t) end end
    if selling then log("SELL READY | "..a.Key.." | Lv"..lv.." | wave="..tostring(wave()))
    else log("UPGRADE "..a.Key.." | "..lv.." -> "..a.Level.." | $"..state.cost) end
    if not active() then return "STOP" end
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
    if (cash() or -1)<fresh.cost then return "WAIT","cash changed before upgrade" end
    local attemptKey=a.Key..":"..a.Level
    local attempt=(upgradeAttempts[attemptKey] or 0)+1
    local method=type(firesignal)=="function" and "GUI" or (UIS.TouchEnabled and "TOUCH" or "VIM")
    if not selling then
        upgradeAttempts[attemptKey]=attempt
        local modes=UIS.TouchEnabled and {"GUI","TOUCH","VIM"} or {"GUI","VIM","TOUCH"}
        method=modes[(attempt-1)%#modes+1]
        if method=="GUI" and type(firesignal)~="function" then method=UIS.TouchEnabled and "TOUCH" or "VIM" end
    end
    log((selling and "SELL INPUT | " or "UPGRADE INPUT | ")..a.Key.." | "..method.." | balance="..tostring(cash()).." | "..fresh.button:GetFullName())
    if selling then
        -- Set before input: even a failed dispatch can have an uncertain outcome.
        local liveBalance=cash();if liveBalance==nil then return "WAIT","need readable balance before sale" end
        salePending[a.Key]={cash=liveBalance}
    end
    local sent
    if method=="GUI" then
        -- GUI activation does not require the control's center to be on-screen.
        -- Visibility, target, level and price were verified above.
        local ok,err=pcall(function() firesignal(fresh.button.Activated,nil,1) end)
        sent=ok
        if not ok then log("UPGRADE GUI ERROR | "..tostring(err)) end
    else sent=tapButton(fresh.button,method) end
    if selling then
        if not sent then log("SELL INPUT UNCERTAIN | "..a.Key.." | no repeat") end
        if waitFor(4,function() return observeSale(a) end) then return "OK","sale observed" end
        return "WAIT","sale sent; awaiting evidence, no repeated sale "..a.Key
    end
    local reached=waitFor(1.6,function() local t=locate(a); return t and (level(t) or 0)>=a.Level end)
    local wrongCopy=false
    for t,l in pairs(otherLevels) do
        if t.Parent and l and (level(t) or 0)>l then wrongCopy=true;break end
    end
    if reached then upgradePending[attemptKey]=nil;return "OK","target level confirmed" end
    -- Even a failed dispatch can have a delayed result. Do not retry until grace expires,
    -- then read the live level, select again, and verify price and cash as usual.
    upgradePending[attemptKey]={model=m,untilAt=os.clock()+(wrongCopy and 2 or 1.5)}
    inspectView[viewKey]=(inspectView[viewKey] or 1)%#offsets+1
    local why=wrongCopy and "different copy changed level" or (sent and "upgrade not yet confirmed" or "upgrade dispatch failed")
    upgradeSnapshot(a,why)
    return "DEFER",why.."; retry after observation"
end
local waitPrices={}
local function process(i)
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
        if a.MinWave and (wave() or 0)<a.MinWave then return "WAIT","sale requires wave "..a.MinWave end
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
        if balance==nil or balance<price.cost then return "WAIT","need live upgrade price "..price.cost end
    end
    waitPrices[i]=nil
    local state,why
    if a.Kind=="Place" then state,why=place(a)
    elseif not confirmed[a.Key] then return "WAIT","waiting for confirmed placement "..a.Key
    else state,why=upgrade(a) end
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
        local delay=a.Kind=="Place" and math.min(.8,.12*2^(math.min(failures,3))) or math.min(2,.20*2^(math.min(failures,3)))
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
        local w=wave()
        if a.Kind~="Sell" and w and w<a.Wave then log(string.format("EARLY #%d | wave %d instead of recorded %d",i,w,a.Wave)) end
    end
    return state,why
end
local function runRound()
    running=true;stopped=false;armed=false;roundCount=roundCount+1
    confirmed,uncertain,blocked,done,placeClicks={},{},{},{},{};waitPrices={};upgradeDiag={};upgradePending={};upgradeAttempts={};inspectRetry={};inspectView={};salePending={};placeBatch={};actualPlacement={};Bound.models={};Bound.history={};placeFailures={};skippedUnits={};skippedActions={}
    panel.Size=UDim2.fromOffset(248,60);for _,b in pairs(slotButtons) do b.Visible=false end;start.Visible=false;copy.Visible=false;toggle.Visible=false;stop.Position=UDim2.fromOffset(127,30);stop.Size=UDim2.fromOffset(115,24);status.Size=UDim2.fromOffset(117,32)
    log("ROUND "..roundCount.." | "..#actions.." actions | CASH FIRST | close aim first")
    resetSkip()
    local pending,nextTry,lastReason={},{},{}
    local previous,tail,previousUTC={},{},{}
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
    local farms={};local lastFarmIndex=0
    for j,a in ipairs(actions) do
        if a.Name=="PumpkinFarmer" then
            local f=farms[a.Key] or {upgrades={}};farms[a.Key]=f
            if a.Kind=="Place" then f.place=a;f.placeIndex=j
            elseif a.Kind=="Upgrade" then f.upgrades[#f.upgrades+1]=j;lastFarmIndex=j end
        end
    end
    local auditAt=0;local auditState={};local auditReportAt=0
    local function auditFarms(force)
        local now=os.clock();if not force and now<auditAt then return end
        auditAt=now+.8
        local report={}
        for key,f in pairs(farms) do
            local model=confirmed[key] and locate(f.place)
            if not model and not confirmed[key] and f.placeIndex and f.placeIndex<i then
                model=Bound.recover(f.place)
                if model then
                    confirmed[key]=true;uncertain[key]=nil;skippedUnits[key]=nil
                    local pi=f.placeIndex
                    done[pi]=true;skippedActions[pi]=nil;pending[pi]=nil;inspectRetry[pi]=nil;done.completed=nil
                    for _,j in ipairs(f.upgrades) do
                        if skippedActions[j] then
                            skippedActions[j]=nil;inspectRetry[j]=nil;waitPrices[j]=nil
                            if j<i then defer(j,"late farm placement recovered") end
                        end
                    end
                    log("FARM RECOVERED | "..key.." | placement restored; skipped upgrades reopened")
                end
            end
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
                if price and os.clock()<price.expires and balance~=nil and balance<price.cost then return true end
            end
        end
        return false
    end
    local reserveWas=false
    while active() do
        ensureSkip()
        if not active() then break end
        auditFarms(false)
        local progressed=false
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
                defer(i,a.Name=="UpgradedTitanCameraman" and "previous recorded UTC action pending" or "previous action for this unit pending");i=i+1;lastWait=nil;progressed=true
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
        if not progressed then task.wait(FAST_POLL) end
    end
    auditFarms(true)
    restoreCamera();local count=0;for n=1,#actions do if done[n] then count=count+1 end end
    local skippedCount=0;for _ in pairs(skippedActions) do skippedCount=skippedCount+1 end
    log("ROUND SUMMARY | confirmed "..count.."/"..#actions.." | skipped="..skippedCount)
    running=false;panel.Size=UDim2.fromOffset(248,246);status.Size=UDim2.new(1,-12,0,32);for _,b in pairs(slotButtons) do b.Visible=true end;start.Visible=true;copy.Visible=true;toggle.Visible=true;stop.Position=UDim2.fromOffset(127,180);stop.Size=UDim2.fromOffset(115,27)
end
local function safeRound()
    local ok,err=xpcall(runRound,(debug and debug.traceback) or tostring)
    restoreCamera();running=false
    if not ok then stopped=true;armed=false;log("ERROR | "..tostring(err));panel.Size=UDim2.fromOffset(248,246);for _,b in pairs(slotButtons) do b.Visible=true end;start.Visible=true;copy.Visible=true;toggle.Visible=true;stop.Position=UDim2.fromOffset(127,180);stop.Size=UDim2.fromOffset(115,27);status.Size=UDim2.new(1,-12,0,32) end
end
local function armFarm(source)
    if running or armed then return end
    if not validSlots() then log("Set four DISTINCT slots matching equipped units");return end
    if type(writefile)=="function" then pcall(writefile,file,HttpService:JSONEncode(slot)) end
    stopped=false;armed=true;log(source.." | waiting for Wave 1, empty Troops, cash HUD, 5 hotbar buttons")
end
start.Activated:Connect(function() armFarm("ARMED") end)
stop.Activated:Connect(function() stopped=true;armed=false;replayEnabled=false;toggle.Text="REPLAY: OFF";restoreCamera();log("STOPPED") end)
local resultPressed=false
local replayLastAt=0; local replayAttempts=0; local replayMissingAt=0
log("READY NORTHPOLE v31 | FARM RAY + UTC ORDER | ROUND BIND | NO AUTOEXECUTE")
if validSlots() then
    armFarm("AUTO ARMED")
else
    log("FIRST SETUP | configure actual slots and START once; subsequent launches auto-arm")
end
local lastReadyInfo=0
while gui.Parent do
    local cam=workspace.CurrentCamera;if cam then scale.Scale=math.min(1,cam.ViewportSize.Y/650,cam.ViewportSize.X*.22/248) end
    if not running and not stopped then
        local b,result=resultButton()
        if result then
            if replayEnabled then
                if b and replayAttempts<3 and (not resultPressed or (os.clock()-replayLastAt>=10 and not transitionBusy())) then
                    queueNext()
                    replayAttempts=replayAttempts+1;resultPressed=true;replayLastAt=os.clock()
                    local method=(replayAttempts==1 and type(firesignal)=="function") and "GUI" or (UIS.TouchEnabled and "TOUCH" or "VIM")
                    if replayAttempts==3 then method=UIS.TouchEnabled and "VIM" or "TOUCH" end
                    log("PLAY AGAIN | match ended | attempt="..replayAttempts.." | "..method)
                    if not tapButton(b,method) then log("PLAY AGAIN | input failed; retry after cooldown") end
                    armed=true
                elseif not b and os.clock()-replayMissingAt>=5 then
                    replayMissingAt=os.clock();log("REPLAY WAIT | result visible; Play Again not uniquely available")
                end
            end
        else
            if armed then
                local w=wave();local money=cash();local count=#troops();local buttons=hotbar();local folder=workspace:FindFirstChild("Troops")
                if w==1 and money~=nil and folder and count==0 and #buttons==5 then
                    resultPressed=false;replayAttempts=0;replayLastAt=0
                    log("AUTO START | Wave 1 ready")
                    safeRound()
                elseif os.clock()-lastReadyInfo>=5 then
                    lastReadyInfo=os.clock()
                    log("AUTO WAIT | wave="..tostring(w).." | cash="..tostring(money).." | Troops="..tostring(folder~=nil).." | count="..count.." | hotbar="..#buttons.."/5 | viewport="..tostring(cam and cam.ViewportSize))
                end
            end
        end
    end
    task.wait(.10)
end
restoreCamera()
]========]
local BOOT=[========[local FARM,BOOT=...
local MAIN_ID,LEGACY_ID,MATCH_ID=13775256536,93712201161812,131703399727686
local CACHE="LegacyTTD_World_Replay_v27_ROUND_BIND.cache.lua"
local function log(s) print("[ROUTE] "..tostring(s)) end
local function norm(s) return tostring(s or ""):lower():gsub("<[^>]*>",""):gsub("[^%w]","") end
if not game:IsLoaded() then game.Loaded:Wait() end
local Players=game:GetService("Players")
local P=Players.LocalPlayer
while not P do task.wait(.1);P=Players.LocalPlayer end
local place=game.PlaceId
if place~=MAIN_ID and place~=LEGACY_ID and place~=MATCH_ID then warn("[ROUTE] Unsupported place: "..tostring(place));return end
local G=P:WaitForChild("PlayerGui",30)
if not G then warn("[ROUTE] PlayerGui unavailable");return end
local env=(type(getgenv)=="function" and getgenv()) or _G
local key=tostring(place)..":"..tostring(game.JobId)
if env.__LegacyWorldV27Route==key or env.__LegacyWorldV26Route==key or env.__LegacyWorldV25Route==key or env.__LegacyWorldV24Route==key or env.__LegacyWorldV23Route==key or env.__LegacyWorldV22Route==key or env.__LegacyWorldV21Route==key or env.__LegacyWorldV20Route==key or env.__LegacyWorldV19Route==key or env.__LegacyWorldV18Route==key or env.__LegacyWorldV17Route==key or env.__LegacyWorldV16Route==key or env.__LegacyWorldV15Route==key or env.__LegacyWorldV14Route==key or env.__LegacyWorldV13Route==key or env.__LegacyWorldV12Route==key or env.__LegacyWorldV11Route==key or env.__LegacyWorldV10Route==key or env.__LegacyWorldV9Route==key then warn("[ROUTE] Already active in this server");return end
env.__LegacyWorldV27Route=key
local TS=game:GetService("TeleportService")
local UIS=game:GetService("UserInputService")
local VIM;pcall(function() VIM=game:GetService("VirtualInputManager") end)
local transitionAt=nil
local c1=P.OnTeleport:Connect(function(state)
    if state==Enum.TeleportState.Failed then transitionAt=nil;log("TELEPORT FAILED")
    elseif state==Enum.TeleportState.Started or state==Enum.TeleportState.WaitingForServer or state==Enum.TeleportState.InProgress then
        transitionAt=os.clock();log("TELEPORT "..state.Name)
    end
end)
local c2=TS.TeleportInitFailed:Connect(function(p,result,message)
    if p==P then transitionAt=nil;log("TELEPORT INIT FAILED | "..tostring(result).." | "..tostring(message)) end
end)
local function transitionBusy() return transitionAt~=nil and os.clock()-transitionAt<35 end
local function queueNext()
    -- Automatic execution after teleport is disabled.
    return false
end
local function visible(n)
    if not n or not n:IsDescendantOf(G) then return false end
    while n and n~=G do
        if n:IsA("GuiObject") and not n.Visible then return false end
        if n:IsA("LayerCollector") and not n.Enabled then return false end
        n=n.Parent
    end
    return true
end
-- GUI position is derived from the current layout, not recorded pixels.
local function guiPoint(b)
    local p=b.AbsolutePosition+b.AbsoluteSize/2
    local screen=b:FindFirstAncestorWhichIsA("ScreenGui")
    if screen and not screen.IgnoreGuiInset then
        local ok,inset=pcall(function() return game:GetService("GuiService"):GetGuiInset() end)
        if ok and inset then p=p+inset end
    end
    return p
end

local function press(b,physical)
    if not b or not b:IsA("GuiButton") or not visible(b) then return false end
    if not physical and type(firesignal)=="function" then
        local ok=pcall(firesignal,b.Activated,nil,1);if ok then return true end
    end
    if not VIM or not visible(b) then return false end
    local p=guiPoint(b);local c=workspace.CurrentCamera
    if not c then return false end
    local v=c.ViewportSize
    if p.X<2 or p.Y<2 or p.X>v.X-2 or p.Y>v.Y-2 then return false end
    local ok=pcall(function()
        if UIS.TouchEnabled then VIM:SendTouchEvent(1,0,p.X,p.Y);task.wait(.12);VIM:SendTouchEvent(1,2,p.X,p.Y)
        else VIM:SendMouseMoveEvent(p.X,p.Y,game);VIM:SendMouseButtonEvent(p.X,p.Y,0,true,game,0);task.wait(.10);VIM:SendMouseButtonEvent(p.X,p.Y,0,false,game,0) end
    end)
    return ok
end

local function main()
    log("MAIN -> LEGACY | known place "..LEGACY_ID)
    local attempt=0;local retryAt=0
    while P.Parent and game.PlaceId==MAIN_ID do
        if not transitionBusy() and os.clock()>=retryAt then
            attempt=attempt+1;retryAt=os.clock()+10
            queueNext()
            local b=G
            for _,n in ipairs({"Lobby","GameModes","Modes","Legacy","Card","PlayButton"}) do b=b and b:FindFirstChild(n) end
            if attempt%2==0 and b and b:IsA("GuiButton") then
                log("LEGACY PLAY BUTTON | attempt "..attempt);press(b)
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
            if b:IsA("TextButton") and norm(b.Text)=="start" then hit=true end
            for _,n in ipairs(b:GetDescendants()) do
                if n:IsA("TextLabel") and visible(n) and norm(n.Text)=="start" then hit=true end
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
                queueNext()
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
                            clicks=clicks+1;clickedAt=os.clock();untilAt=clickedAt+12
                            log("NORTHPOLE START | SOLO count=1 | attempt "..clicks)
                            press(b,clicks>1)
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
    if place==MAIN_ID then main()
    elseif place==LEGACY_ID then solo()
    else
        log("MATCH | recorded place "..MATCH_ID.." | verify NorthPole map and saved slots")
        return assert(loadstring(FARM))(queueNext,transitionBusy)
    end
end,(debug and debug.traceback) or tostring)
c1:Disconnect();c2:Disconnect()
if env.__LegacyWorldV27Route==key then env.__LegacyWorldV27Route=nil end
if not ok then warn("[ROUTE] ERROR | "..tostring(err)) end
]========]
return assert(loadstring(BOOT))(FARM,BOOT)
