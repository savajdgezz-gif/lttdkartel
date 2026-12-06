-- NorthPole replay core v1. Lua 5.1+/Luau; ModuleScript or offline Lua.
-- Source record: https://pastefy.app/JswyhiCR/raw (Mxzy_Hub_LegacyTTD).
-- This is a scheduler, not a standalone Delta/Legacy TTD executor.
-- Connect only to an authorized game implementation. No network hooks,
-- guessed remote names, or game-specific commands are included.
local M={MapId="NorthPole",Game="Mxzy_Hub_LegacyTTD",Version=1}
M.Actions={
    {Kind="Place",Key="T1",Wave=1,WaveTime=31.290343523956837,Cost=200,Remote="id",Slot=3,Name="PumpkinFarmer",Pos={-95.02598571777344,13.128973007202149,-309.00274658203127}},
    {Kind="Place",Key="T2",Wave=2,WaveTime=5.569123927038163,Cost=200,Remote="id",Slot=3,Name="PumpkinFarmer",Pos={-74.73977661132813,13.128973007202149,-318.29241943359377}},
    {Kind="Place",Key="T3",Wave=3,WaveTime=1.0170682296156884,Cost=200,Remote="id",Slot=2,Name="ScientistTVMan",Pos={-113.90105438232422,13.39871883392334,-305.1282653808594}},
    {Kind="Place",Key="T4",Wave=3,WaveTime=7.953003362752497,Cost=200,Remote="id",Slot=3,Name="PumpkinFarmer",Pos={-77.73361206054688,13.128973007202149,-286.9503479003906}},
    {Kind="Upgrade",Key="T3",Wave=4,WaveTime=2.8279828750528397,Cost=200,Remote="id"},
    {Kind="Place",Key="T5",Wave=4,WaveTime=6.445704492274672,Cost=200,Remote="id",Slot=3,Name="PumpkinFarmer",Pos={-103.1608657836914,13.128971099853516,-308.95501708984377}},
    {Kind="Place",Key="T6",Wave=5,WaveTime=1.6771039026789368,Cost=200,Remote="id",Slot=3,Name="PumpkinFarmer",Pos={-112.25314331054688,13.128973007202149,-314.3689270019531}},
    {Kind="Upgrade",Key="T3",Wave=6,WaveTime=1.3303303020074964,Cost=400,Remote="id"},
    {Kind="Upgrade",Key="T3",Wave=8,WaveTime=1.95331517374143,Cost=600,Remote="id"},
    {Kind="Upgrade",Key="T3",Wave=10,WaveTime=0.8631691671907902,Cost=1500,Remote="id"},
    {Kind="Upgrade",Key="T5",Wave=12,WaveTime=0.8127152570523322,Cost=500,Remote="id"},
    {Kind="Upgrade",Key="T5",Wave=12,WaveTime=1.0773447039537132,Cost=750,Remote="id"},
    {Kind="Upgrade",Key="T5",Wave=13,WaveTime=0.8866547429934144,Cost=1500,Remote="id"},
    {Kind="Place",Key="T7",Wave=14,WaveTime=3.109136937186122,Cost=1500,Remote="id",Slot=1,Name="UpgradedTitanCameraman",Pos={-100.17556762695313,19.116943359375,-258.0376892089844}},
    {Kind="Upgrade",Key="T1",Wave=14,WaveTime=10.946466867811978,Cost=500,Remote="id"},
    {Kind="Upgrade",Key="T7",Wave=15,WaveTime=2.970550728030503,Cost=1500,Remote="id"},
    {Kind="Place",Key="T8",Wave=15,WaveTime=7.853159953840077,Cost=300,Remote="id",Slot=5,Name="MedicCameraman",Pos={-104.28125,13.127859115600586,-267.7474060058594}},
    {Kind="Upgrade",Key="T1",Wave=16,WaveTime=0.8052233108319342,Cost=750,Remote="id"},
    {Kind="Upgrade",Key="T8",Wave=16,WaveTime=4.1297884387895469,Cost=500,Remote="id"},
    {Kind="Upgrade",Key="T1",Wave=16,WaveTime=15.058837892021984,Cost=1500,Remote="id"},
    {Kind="Upgrade",Key="T8",Wave=17,WaveTime=2.247153516858816,Cost=1000,Remote="id"},
    {Kind="Upgrade",Key="T4",Wave=17,WaveTime=10.52357583399862,Cost=500,Remote="id"},
    {Kind="Upgrade",Key="T4",Wave=17,WaveTime=10.70927309896797,Cost=750,Remote="id"},
    {Kind="Upgrade",Key="T3",Wave=18,WaveTime=0.8177385861054063,Cost=3000,Remote="id"},
    {Kind="Upgrade",Key="T2",Wave=18,WaveTime=7.676500702742487,Cost=500,Remote="id"},
    {Kind="Upgrade",Key="T4",Wave=19,WaveTime=0.70805748924613,Cost=1500,Remote="id"},
    {Kind="Upgrade",Key="T2",Wave=19,WaveTime=8.128857523202897,Cost=750,Remote="id"},
    {Kind="Upgrade",Key="T2",Wave=20,WaveTime=0.9026226918213069,Cost=1500,Remote="id"},
    {Kind="Upgrade",Key="T7",Wave=21,WaveTime=0.7943503470160067,Cost=3000,Remote="id"},
    {Kind="Upgrade",Key="T7",Wave=22,WaveTime=0.3837263430468738,Cost=4000,Remote="id"},
    {Kind="Place",Key="T9",Wave=22,WaveTime=14.408931284677238,Cost=300,Remote="id",Slot=5,Name="MedicCameraman",Pos={-104.34042358398438,13.127861022949219,-273.64727783203125}},
    {Kind="Upgrade",Key="T7",Wave=24,WaveTime=0.6043291282840073,Cost=8000,Remote="id"},
    {Kind="Upgrade",Key="T3",Wave=25,WaveTime=14.227901705075056,Cost=6000,Remote="id"},
    {Kind="Upgrade",Key="T7",Wave=27,WaveTime=8.242159763816744,Cost=10000,Remote="id"},
    {Kind="Place",Key="T10",Wave=27,WaveTime=19.86434715380892,Cost=1500,Remote="id",Slot=1,Name="UpgradedTitanCameraman",Pos={-96.59966278076172,19.116941452026368,-270.19390869140627}},
    {Kind="Upgrade",Key="T10",Wave=28,WaveTime=1.663397687021643,Cost=1500,Remote="id"},
    {Kind="Upgrade",Key="T10",Wave=28,WaveTime=7.182325266301632,Cost=3000,Remote="id"},
    {Kind="Upgrade",Key="T10",Wave=29,WaveTime=5.562993315048516,Cost=3975,Remote="id"},
    {Kind="Upgrade",Key="T10",Wave=31,WaveTime=0.8341123177669942,Cost=8000,Remote="id"},
    {Kind="Upgrade",Key="T10",Wave=33,WaveTime=0.8464633617550135,Cost=10000,Remote="id"},
    {Kind="Upgrade",Key="T9",Wave=33,WaveTime=4.0480005168356,Cost=500,Remote="id"},
    {Kind="Upgrade",Key="T9",Wave=33,WaveTime=8.611583387013525,Cost=1000,Remote="id"},
    {Kind="Place",Key="T11",Wave=33,WaveTime=17.156966493930669,Cost=1500,Remote="id",Slot=1,Name="UpgradedTitanCameraman",Pos={-97.3531723022461,19.116945266723634,-282.85198974609377}},
    {Kind="Upgrade",Key="T11",Wave=34,WaveTime=1.3695806940086187,Cost=1500,Remote="id"},
    {Kind="Upgrade",Key="T11",Wave=34,WaveTime=7.156962158624083,Cost=3000,Remote="id"},
    {Kind="Upgrade",Key="T11",Wave=35,WaveTime=0.7831820589490235,Cost=4000,Remote="id"},
    {Kind="Upgrade",Key="T11",Wave=37,WaveTime=1.0480564506724477,Cost=8000,Remote="id"},
    {Kind="Upgrade",Key="T9",Wave=37,WaveTime=13.079055432695896,Cost=4000,Remote="id"},
    {Kind="Upgrade",Key="T11",Wave=39,WaveTime=0.8105791523121297,Cost=10000,Remote="id"},
    {Kind="Place",Key="T12",Wave=39,WaveTime=6.830825454089791,Cost=1500,Remote="id",Slot=1,Name="UpgradedTitanCameraman",Pos={-97.01126098632813,19.116945266723634,-294.7446594238281}},
    {Kind="Upgrade",Key="T12",Wave=40,WaveTime=0.08561909105628729,Cost=1500,Remote="id"},
    {Kind="Upgrade",Key="T12",Wave=40,WaveTime=9.946140015032143,Cost=3000,Remote="id"},
    {Kind="Upgrade",Key="T12",Wave=41,WaveTime=2.97832113225013,Cost=4000,Remote="id"},
    {Kind="Upgrade",Key="T12",Wave=42,WaveTime=17.251689267810435,Cost=8000,Remote="id"},
    {Kind="Upgrade",Key="T12",Wave=44,WaveTime=1.8069993150420488,Cost=10000,Remote="id"},
    {Kind="Place",Key="T13",Wave=44,WaveTime=6.679743848275393,Cost=1500,Remote="id",Slot=1,Name="UpgradedTitanCameraman",Pos={-110.33518981933594,19.116945266723634,-281.9674377441406}},
    {Kind="Upgrade",Key="T13",Wave=44,WaveTime=11.847386599052698,Cost=1500,Remote="id"},
    {Kind="Upgrade",Key="T13",Wave=45,WaveTime=1.4451998849399388,Cost=3000,Remote="id"},
    {Kind="Upgrade",Key="T13",Wave=46,WaveTime=1.045564578846097,Cost=4000,Remote="id"},
    {Kind="Upgrade",Key="T8",Wave=46,WaveTime=15.029154594056309,Cost=4000,Remote="id"},
    {Kind="Upgrade",Key="T13",Wave=48,WaveTime=1.2618105201981962,Cost=8000,Remote="id"},
    {Kind="Upgrade",Key="T13",Wave=49,WaveTime=15.589177725836635,Cost=10000,Remote="id"},
    {Kind="Place",Key="T14",Wave=50,WaveTime=1.9569405792281032,Cost=1500,Remote="id",Slot=1,Name="UpgradedTitanCameraman",Pos={-110.28517150878906,19.116943359375,-294.514404296875}},
    {Kind="Upgrade",Key="T14",Wave=50,WaveTime=3.5424507772549989,Cost=1500,Remote="id"},
    {Kind="Sell",Key="T4",Wave=50,WaveTime=8.244044675026089,Cost=0,Remote="id"},
    {Kind="Upgrade",Key="T14",Wave=50,WaveTime=11.316860177088529,Cost=3000,Remote="id"},
    {Kind="Sell",Key="T6",Wave=50,WaveTime=9.331882627215237,Cost=0,Remote="id"},
    {Kind="Upgrade",Key="T14",Wave=50,WaveTime=21.14736420614645,Cost=4000,Remote="id"},
    {Kind="Sell",Key="T2",Wave=50,WaveTime=30.432424459140749,Cost=0,Remote="id"},
    {Kind="Upgrade",Key="T14",Wave=50,WaveTime=38.02412967104465,Cost=8000,Remote="id"},
    {Kind="Sell",Key="T5",Wave=50,WaveTime=36.9739718218334,Cost=0,Remote="id"},
    {Kind="Upgrade",Key="T14",Wave=50,WaveTime=77.90346691710875,Cost=10000,Remote="id"},
    {Kind="Place",Key="T15",Wave=50,WaveTime=95.18488695798442,Cost=1500,Remote="id",Slot=1,Name="UpgradedTitanCameraman",Pos={-76.88764953613281,19.116943359375,-308.0394287109375}},
    {Kind="Place",Key="T16",Wave=50,WaveTime=112.48281442699954,Cost=1500,Remote="id",Slot=1,Name="UpgradedTitanCameraman",Pos={-75.67591857910156,19.116943359375,-320.8921813964844}},
    {Kind="Place",Key="T17",Wave=50,WaveTime=119.31538254301995,Cost=1500,Remote="id",Slot=1,Name="UpgradedTitanCameraman",Pos={-91.43042755126953,19.116943359375,-308.3612976074219}},
    {Kind="Sell",Key="T1",Wave=50,WaveTime=117.63859623018652,Cost=0,Remote="id"},
    {Kind="Upgrade",Key="T17",Wave=50,WaveTime=120.49610600806773,Cost=1500,Remote="id"},
    {Kind="Place",Key="T18",Wave=50,WaveTime=142.8911836631596,Cost=1500,Remote="id",Slot=1,Name="UpgradedTitanCameraman",Pos={-78.69086456298828,19.116939544677736,-296.1991882324219}},
}
-- Adapter contract (synchronous; implement with your own game's documented API):
-- state() -> {map="NorthPole",wave=number,waveTime=number,cash=number,ended=bool}
-- resolve(key, originalPlacement) -> {status="present",id=stableId,level=n}
--     or {status="absent"} (authoritative absence), {status="unknown"}.
--     A present ID MUST belong to that key and exact original position/type.
-- submit(action, stableIdOrNil, operationId) -> "accepted", "rejected", "pending"
--     rejected MUST mean no side effect and no late completion is possible.
-- status(operationId) -> "accepted", "rejected", "pending" (optional)
--     accepted = terminal request success; still require state confirmation.
-- price(action,stableIdOrNil) -> actual price (optional; else recorded price).
-- tick(now) uses caller's monotonically increasing seconds; one submit per tick.
-- No live API exists here; use the supplied simulation to test this module.
function M.new(adapter,opts)
    opts=opts or {}
    assert(type(adapter.state)=="function" and type(adapter.resolve)=="function" and type(adapter.submit)=="function","adapter incomplete")
    local self={actions={},spec={},adapter=adapter,done=0,failed=0,logs={},bound={},pending=nil,stopped=false}
    local maxAttempts=opts.maxAttempts or 3
    local retryDelay=opts.retryDelay or 1.5
    local timeout=opts.confirmTimeout or 5
    local respectTime=opts.respectTime~=false
    local strictOrder=opts.strictOrder==true
    local last,level={},{}
    local function log(s)
        self.logs[#self.logs+1]=s
        if opts.log then opts.log(s) end
    end
    for i,raw in ipairs(M.Actions) do
        local a={} for k,v in pairs(raw) do a[k]=v end
        a.index=i; a.attempts=0; a.state="waiting"; a.nextAt=0; a.previous=last[a.Key]
        if a.Kind=="Place" then self.spec[a.Key]=a; level[a.Key]=1
        elseif a.Kind=="Upgrade" then a.before=assert(level[a.Key]); a.after=a.before+1; level[a.Key]=a.after end
        self.actions[i]=a; last[a.Key]=i
    end
    local function finish(a,why)
        a.state="done"; self.done=self.done+1
        log("DONE #"..a.index.." "..a.Kind.." "..a.Key.." | "..why)
    end
    local function fail(a,why)
        a.state="failed"; self.failed=self.failed+1
        log("FAILED #"..a.index.." "..a.Kind.." "..a.Key.." | "..why)
    end
    local function resolve(a)
        local r=adapter.resolve(a.Key,self.spec[a.Key]) or {status="unknown"}
        if r.status=="present" then
            if r.id==nil then return {status="unknown"} end
            if self.bound[a.Key] and self.bound[a.Key]~=r.id then return {status="unknown"} end
            for key,id in pairs(self.bound) do if key~=a.Key and id==r.id then return {status="unknown"} end end
            self.bound[a.Key]=r.id
        end
        return r
    end
    local function confirm(a,r)
        if a.Kind=="Place" then return r.status=="present"
        elseif a.Kind=="Upgrade" then return r.status=="present" and type(r.level)=="number" and r.level>=a.after
        else return r.status=="absent" and self.bound[a.Key]~=nil end
    end
    local function retry(a,now,why)
        if a.attempts>=maxAttempts then fail(a,"retry limit | "..why)
        else a.state="waiting"; a.nextAt=now+retryDelay; log("RETRY QUEUED "..a.Key.." "..a.Kind.." | "..why) end
    end
    function self:tick(now)
        if self.stopped then return "stopped" end
        local state=adapter.state()
        if not state or state.map~=M.MapId then return "wrong_or_unknown_map" end
        if state.ended then self.stopped=true; return "match_ended" end
        if self.pending then
            local p=self.pending; local a=p.action; local r=resolve(a)
            if confirm(a,r) then
                finish(a,"verified after submit"); self.pending=nil
            else
                local status=p.status
                if status=="pending" and adapter.status then status=adapter.status(p.op) or "pending"; p.status=status end
                if status=="rejected" then
                    self.pending=nil; retry(a,now,"authoritative rejection")
                elseif now-p.at>=timeout then
                    -- An unconfirmed request can still execute later. Do not retry it,
                    -- and do not spend on other units while its outcome is ambiguous.
                    if not p.warned then log("WAIT CONFIRM "..a.Key.." | no duplicate submit"); p.warned=true end
                    return "awaiting_confirmation"
                else return "pending" end
            end
        end
        if self.done+self.failed==#self.actions then return "complete" end
        for _,a in ipairs(self.actions) do
            if a.state=="waiting" then
                local previous=a.previous and self.actions[a.previous]
                if previous and previous.state=="failed" then fail(a,"dependency failed")
                else
                    local due=type(state.wave)=="number" and (state.wave>a.Wave or (state.wave==a.Wave and (not respectTime or (type(state.waveTime)=="number" and state.waveTime>=a.WaveTime))))
                    if due and now>=a.nextAt and (not previous or previous.state=="done") then
                        local r=resolve(a)
                        if confirm(a,r) then finish(a,"already verified; no duplicate")
                        else
                            local safe=(a.Kind=="Place" and r.status=="absent") or
                                (a.Kind=="Upgrade" and r.status=="present" and r.level==a.before) or
                                (a.Kind=="Sell" and r.status=="present")
                            local price=a.Cost
                            if adapter.price then price=adapter.price(a,r.id) end
                            if safe and type(price)=="number" and price>=0 and type(state.cash)=="number" and state.cash>=price then
                                a.attempts=a.attempts+1
                                local op="NorthPole:"..a.index..":"..a.attempts
                                log("SUBMIT #"..a.index.." "..a.Kind.." "..a.Key.." attempt="..a.attempts)
                                -- Unknown exceptions are not proof that an operation failed.
                                local ok,status=pcall(adapter.submit,a,r.id,op)
                                if not ok or (status~="accepted" and status~="rejected" and status~="pending") then status="pending" end
                                self.pending={action=a,op=op,at=now,status=status}
                                return "submitted"
                            end
                        end
                    end
                end
                if strictOrder and a.state=="waiting" then return "waiting" end
            end
        end
        return "waiting"
    end
    function self:stop() self.stopped=true end
    function self:summary() return {done=self.done,failed=self.failed,total=#self.actions,pending=self.pending~=nil} end
    return self
end
return M
