local FARM=[========[-- Legacy TTD World Replay v14 | STABLE READY + CASH FIRST | native UI input, recorded XYZ.
-- Pre-input temporary identity loss is WAIT, never DEFER; no skipping a temporarily unavailable target.
-- Temporary missing/sleeping models wait without spending retry budget.
-- Explicit sleeping flags only; temporary visibility is not proof of sleep.
-- Default slots auto-arm; valid saved custom slots override defaults.
-- Recorded purchase waves/times are metadata only; sales use explicit user gates.
-- No guessed server commands, no hooks, no recorded screen pixels.
-- Use only where automation is permitted. Not tested in Roblox/Delta.
-- User identifies recording as Toilet HQ Nightmare. Slot order assumed; map/difficulty labels are not recorded.
-- Recorded Pivot rotations retained as metadata; inherited placement does not force orientation.
-- Verify saved slots and recorded map before executing. SOLO only.
local queueNext,transitionBusy,difficultyStep,mapCheck,resetModeEvidence = ...
local HttpService=game:GetService("HttpService")
local actions=HttpService:JSONDecode([==[[{"Kind":"Place","Key":"T1","Name":"SantaTVMan","Pos":[130.06971740722656,20.933855056762695,151.6662139892578],"Wave":1,"Time":12.949845700000878,"CostEstimate":200,"Pivot":[130.06971740722656,20.933855056762695,151.6662139892578,1,0,0,0,1,0,0,0,1]},{"Kind":"Place","Key":"T2","Name":"SantaTVMan","Pos":[48.198822021484375,20.933855056762695,171.20721435546875],"Wave":2,"Time":28.688529600000038,"CostEstimate":200,"Pivot":[48.198822021484375,20.933855056762695,171.20721435546875,1,0,0,0,1,0,0,0,1]},{"Kind":"Place","Key":"T3","Name":"TurkeySpeakerman","Pos":[63.65191650390625,16.830711364746094,124.70748901367188],"Wave":3,"Time":48.664065000000846,"CostEstimate":150,"Pivot":[63.65191650390625,16.830711364746094,124.70748901367188,1,0,0,0,1,0,0,0,1]},{"Kind":"Place","Key":"T4","Name":"SantaTVMan","Pos":[109.80128479003906,20.933855056762695,148.30972290039062],"Wave":3,"Time":58.80369369999971,"CostEstimate":200,"Pivot":[109.80128479003906,20.933855056762695,148.30972290039062,1,0,0,0,1,0,0,0,1]},{"Kind":"Upgrade","Key":"T3","Name":"TurkeySpeakerman","Pos":[63.651912689208984,16.830711364746094,124.70751190185547],"Wave":4,"Time":69.55243920000066,"FromLevel":1,"Level":2,"CostEstimate":350},{"Kind":"Upgrade","Key":"T4","Name":"SantaTVMan","Pos":[109.80128479003906,20.933855056762695,148.30972290039062],"Wave":5,"Time":89.32164379999995,"FromLevel":1,"Level":2,"CostEstimate":200},{"Kind":"Upgrade","Key":"T2","Name":"SantaTVMan","Pos":[48.198822021484375,20.933855056762695,171.20721435546875],"Wave":5,"Time":91.17007139999987,"FromLevel":1,"Level":2,"CostEstimate":200},{"Kind":"Upgrade","Key":"T1","Name":"SantaTVMan","Pos":[130.06971740722656,20.933855056762695,151.6662139892578],"Wave":5,"Time":94.96647499999926,"FromLevel":1,"Level":2,"CostEstimate":200},{"Kind":"Upgrade","Key":"T3","Name":"TurkeySpeakerman","Pos":[63.65182876586914,16.830711364746094,124.70760345458984],"Wave":6,"Time":111.38739910000004,"FromLevel":2,"Level":3,"CostEstimate":600},{"Kind":"Upgrade","Key":"T4","Name":"SantaTVMan","Pos":[109.80128479003906,20.933855056762695,148.30972290039062],"Wave":6,"Time":126.52074510000057,"FromLevel":2,"Level":3,"CostEstimate":500},{"Kind":"Upgrade","Key":"T2","Name":"SantaTVMan","Pos":[48.198822021484375,20.933855056762695,171.20721435546875],"Wave":7,"Time":134.64429559999917,"FromLevel":2,"Level":3,"CostEstimate":500},{"Kind":"Upgrade","Key":"T1","Name":"SantaTVMan","Pos":[130.06971740722656,20.933855056762695,151.6662139892578],"Wave":7,"Time":147.6838415000002,"FromLevel":2,"Level":3,"CostEstimate":500},{"Kind":"Upgrade","Key":"T3","Name":"TurkeySpeakerman","Pos":[63.651824951171875,16.830711364746094,124.70780944824219],"Wave":8,"Time":152.9338325000008,"FromLevel":3,"Level":4,"CostEstimate":900},{"Kind":"Place","Key":"T5","Name":"UpgradedTitanCameraman","Pos":[70.49414825439453,22.76866340637207,120.93910217285156],"Wave":9,"Time":169.77933440000015,"CostEstimate":1500,"Pivot":[70.49414825439453,22.76866340637207,120.93910217285156,1,0,0,0,1,0,0,0,1]},{"Kind":"Place","Key":"T6","Name":"MedicCameraman","Pos":[70.77426147460938,16.779579162597656,125.384033203125],"Wave":9,"Time":177.41614389999995,"CostEstimate":300,"Pivot":[70.77426147460938,16.779579162597656,125.384033203125,-1,0,0,0,1,0,0,0,-1]},{"Kind":"Upgrade","Key":"T2","Name":"SantaTVMan","Pos":[48.198822021484375,20.933855056762695,171.20721435546875],"Wave":10,"Time":193.77907500000038,"FromLevel":3,"Level":4,"CostEstimate":800},{"Kind":"Upgrade","Key":"T4","Name":"SantaTVMan","Pos":[109.80128479003906,20.933855056762695,148.30972290039062],"Wave":10,"Time":196.3450716999996,"FromLevel":3,"Level":4,"CostEstimate":800},{"Kind":"Upgrade","Key":"T5","Name":"UpgradedTitanCameraman","Pos":[70.49414825439453,22.76866340637207,120.93910217285156],"Wave":11,"Time":210.85166489999938,"FromLevel":1,"Level":2,"CostEstimate":1500},{"Kind":"Upgrade","Key":"T1","Name":"SantaTVMan","Pos":[130.06971740722656,20.933855056762695,151.6662139892578],"Wave":11,"Time":220.58242299999984,"FromLevel":3,"Level":4,"CostEstimate":800},{"Kind":"Upgrade","Key":"T2","Name":"SantaTVMan","Pos":[48.198822021484375,20.933855056762695,171.20721435546875],"Wave":12,"Time":242.65182020000066,"FromLevel":4,"Level":5,"CostEstimate":1000},{"Kind":"Upgrade","Key":"T4","Name":"SantaTVMan","Pos":[109.80128479003906,20.933855056762695,148.30972290039062],"Wave":12,"Time":249.4435881999998,"FromLevel":4,"Level":5,"CostEstimate":1000},{"Kind":"Upgrade","Key":"T5","Name":"UpgradedTitanCameraman","Pos":[70.49414825439453,22.76866340637207,120.93910217285156],"Wave":13,"Time":251.10593039999912,"FromLevel":2,"Level":3,"CostEstimate":3000},{"Kind":"Upgrade","Key":"T1","Name":"SantaTVMan","Pos":[130.06971740722656,20.933855056762695,151.6662139892578],"Wave":14,"Time":270.91584350000085,"FromLevel":4,"Level":5,"CostEstimate":1000},{"Kind":"Upgrade","Key":"T5","Name":"UpgradedTitanCameraman","Pos":[70.49414825439453,22.76866340637207,120.93910217285156],"Wave":15,"Time":290.7816036000004,"FromLevel":3,"Level":4,"CostEstimate":4000},{"Kind":"Upgrade","Key":"T5","Name":"UpgradedTitanCameraman","Pos":[70.49414825439453,22.76866340637207,120.93910217285156],"Wave":17,"Time":347.3724093000001,"FromLevel":4,"Level":5,"CostEstimate":8000},{"Kind":"Upgrade","Key":"T2","Name":"SantaTVMan","Pos":[48.198822021484375,20.933855056762695,171.20721435546875],"Wave":18,"Time":353.0811678000009,"FromLevel":5,"Level":6,"CostEstimate":2000},{"Kind":"Upgrade","Key":"T4","Name":"SantaTVMan","Pos":[109.80128479003906,20.933855056762695,148.30972290039062],"Wave":18,"Time":361.53230930000063,"FromLevel":5,"Level":6,"CostEstimate":2000},{"Kind":"Upgrade","Key":"T4","Name":"SantaTVMan","Pos":[109.80128479003906,20.933855056762695,148.30972290039062],"Wave":19,"Time":372.3749372000002,"FromLevel":6,"Level":7,"CostEstimate":3000},{"Kind":"Upgrade","Key":"T5","Name":"UpgradedTitanCameraman","Pos":[70.49414825439453,22.76866340637207,120.93910217285156],"Wave":22,"Time":430.86657379999997,"FromLevel":5,"Level":6,"CostEstimate":10000},{"Kind":"Upgrade","Key":"T2","Name":"SantaTVMan","Pos":[48.198822021484375,20.933855056762695,171.20721435546875],"Wave":22,"Time":435.2722451999998,"FromLevel":6,"Level":7,"CostEstimate":3000},{"Kind":"Upgrade","Key":"T1","Name":"SantaTVMan","Pos":[130.06971740722656,20.933855056762695,151.6662139892578],"Wave":22,"Time":445.05576739999924,"FromLevel":5,"Level":6,"CostEstimate":2000},{"Kind":"Upgrade","Key":"T1","Name":"SantaTVMan","Pos":[130.06971740722656,20.933855056762695,151.6662139892578],"Wave":23,"Time":452.18562720000045,"FromLevel":6,"Level":7,"CostEstimate":3000},{"Kind":"Upgrade","Key":"T6","Name":"MedicCameraman","Pos":[70.77426147460938,16.779579162597656,125.384033203125],"Wave":23,"Time":457.71824000000015,"FromLevel":1,"Level":2,"CostEstimate":500},{"Kind":"Upgrade","Key":"T6","Name":"MedicCameraman","Pos":[70.77426147460938,16.779579162597656,125.384033203125],"Wave":23,"Time":463.9521922999993,"FromLevel":2,"Level":3,"CostEstimate":1000},{"Kind":"Sell","Key":"T3","Name":"TurkeySpeakerman","Pos":[63.65191650390625,16.830711364746094,124.70748901367188],"Wave":23,"Level":4,"UserConfirmed":true,"AfterKey":"T6","AfterLevel":3},{"Kind":"Upgrade","Key":"T6","Name":"MedicCameraman","Pos":[70.77426147460938,16.779579162597656,125.384033203125],"Wave":24,"Time":473.84654240000054,"FromLevel":3,"Level":4,"CostEstimate":4000},{"Kind":"Place","Key":"T7","Name":"UpgradedTitanCameraman","Pos":[46.245506286621094,22.76866340637207,116.08480834960938],"Wave":24,"Time":481.3184323000005,"CostEstimate":1500,"Pivot":[46.245506286621094,22.76866340637207,116.08480834960938,-1,0,0,0,1,0,0,0,-1]},{"Kind":"Upgrade","Key":"T7","Name":"UpgradedTitanCameraman","Pos":[46.245506286621094,22.76866340637207,116.08480834960938],"Wave":24,"Time":482.4270660000002,"FromLevel":1,"Level":2,"CostEstimate":1500},{"Kind":"Upgrade","Key":"T7","Name":"UpgradedTitanCameraman","Pos":[46.245506286621094,22.76866340637207,116.08480834960938],"Wave":25,"Time":484.2550695000009,"FromLevel":2,"Level":3,"CostEstimate":3000},{"Kind":"Upgrade","Key":"T7","Name":"UpgradedTitanCameraman","Pos":[46.245506286621094,22.76866340637207,116.08480834960938],"Wave":26,"Time":504.1759538999995,"FromLevel":3,"Level":4,"CostEstimate":4000},{"Kind":"Upgrade","Key":"T7","Name":"UpgradedTitanCameraman","Pos":[46.245506286621094,22.76866340637207,116.08480834960938],"Wave":27,"Time":524.1105372999991,"FromLevel":4,"Level":5,"CostEstimate":8000},{"Kind":"Upgrade","Key":"T2","Name":"SantaTVMan","Pos":[48.198822021484375,20.933855056762695,171.20721435546875],"Wave":28,"Time":543.7310627000006,"FromLevel":7,"Level":8,"CostEstimate":6000},{"Kind":"Upgrade","Key":"T7","Name":"UpgradedTitanCameraman","Pos":[46.245506286621094,22.76866340637207,116.08480834960938],"Wave":29,"Time":564.3999325000004,"FromLevel":5,"Level":6,"CostEstimate":10000},{"Kind":"Upgrade","Key":"T4","Name":"SantaTVMan","Pos":[109.80128479003906,20.933855056762695,148.30972290039062],"Wave":30,"Time":582.4295160000001,"FromLevel":7,"Level":8,"CostEstimate":6000},{"Kind":"Place","Key":"T8","Name":"UpgradedTitanCameraman","Pos":[85.2064208984375,22.76866340637207,121.09849548339844],"Wave":30,"Time":590.0217362999992,"CostEstimate":1500,"Pivot":[85.2064208984375,22.76866340637207,121.09849548339844,-1,0,0,0,1,0,0,0,-1]},{"Kind":"Upgrade","Key":"T8","Name":"UpgradedTitanCameraman","Pos":[85.2064208984375,22.76866340637207,121.09849548339844],"Wave":30,"Time":593.9160300000003,"FromLevel":1,"Level":2,"CostEstimate":1500},{"Kind":"Upgrade","Key":"T8","Name":"UpgradedTitanCameraman","Pos":[85.2064208984375,22.76866340637207,121.09849548339844],"Wave":31,"Time":603.0036504,"FromLevel":2,"Level":3,"CostEstimate":3000},{"Kind":"Upgrade","Key":"T8","Name":"UpgradedTitanCameraman","Pos":[85.2064208984375,22.76866340637207,121.09849548339844],"Wave":31,"Time":603.9262490000001,"FromLevel":3,"Level":4,"CostEstimate":4000},{"Kind":"Upgrade","Key":"T8","Name":"UpgradedTitanCameraman","Pos":[85.2064208984375,22.76866340637207,121.09849548339844],"Wave":33,"Time":645.5013213000002,"FromLevel":4,"Level":5,"CostEstimate":8000},{"Kind":"Upgrade","Key":"T1","Name":"SantaTVMan","Pos":[130.06971740722656,20.933855056762695,151.6662139892578],"Wave":33,"Time":648.6836476999997,"FromLevel":7,"Level":8,"CostEstimate":6000},{"Kind":"Upgrade","Key":"T8","Name":"UpgradedTitanCameraman","Pos":[85.2064208984375,22.76866340637207,121.09849548339844],"Wave":34,"Time":676.8888327000004,"FromLevel":5,"Level":6,"CostEstimate":10000},{"Kind":"Place","Key":"T9","Name":"UpgradedTitanCameraman","Pos":[59.748008728027344,22.76866340637207,109.97177124023438],"Wave":35,"Time":691.7501738999999,"CostEstimate":1500,"Pivot":[59.748008728027344,22.76866340637207,109.97177124023438,-1,0,0,0,1,0,0,0,-1]},{"Kind":"Upgrade","Key":"T9","Name":"UpgradedTitanCameraman","Pos":[59.748008728027344,22.76866340637207,109.97177124023438],"Wave":35,"Time":693.0745530999993,"FromLevel":1,"Level":2,"CostEstimate":1500},{"Kind":"Upgrade","Key":"T9","Name":"UpgradedTitanCameraman","Pos":[59.748008728027344,22.76866340637207,109.97177124023438],"Wave":35,"Time":693.6335390000004,"FromLevel":2,"Level":3,"CostEstimate":3000},{"Kind":"Place","Key":"T10","Name":"MedicCameraman","Pos":[58.337223052978516,16.77958106994629,123.2104721069336],"Wave":35,"Time":699.0798857999998,"CostEstimate":300,"Pivot":[58.337223052978516,16.77958106994629,123.2104721069336,-1,0,0,0,1,0,0,0,-1]},{"Kind":"Upgrade","Key":"T10","Name":"MedicCameraman","Pos":[58.337223052978516,16.77958106994629,123.2104721069336],"Wave":35,"Time":700.3895568999997,"FromLevel":1,"Level":2,"CostEstimate":500},{"Kind":"Upgrade","Key":"T10","Name":"MedicCameraman","Pos":[58.337223052978516,16.77958106994629,123.2104721069336],"Wave":35,"Time":700.7635819000006,"FromLevel":2,"Level":3,"CostEstimate":1000},{"Kind":"Upgrade","Key":"T9","Name":"UpgradedTitanCameraman","Pos":[59.748008728027344,22.76866340637207,109.97177124023438],"Wave":36,"Time":703.3901045999992,"FromLevel":3,"Level":4,"CostEstimate":4000},{"Kind":"Upgrade","Key":"T9","Name":"UpgradedTitanCameraman","Pos":[59.748008728027344,22.76866340637207,109.97177124023438],"Wave":37,"Time":723.5682617000002,"FromLevel":4,"Level":5,"CostEstimate":8000},{"Kind":"Upgrade","Key":"T9","Name":"UpgradedTitanCameraman","Pos":[59.748008728027344,22.76866340637207,109.97177124023438],"Wave":38,"Time":744.0601485000007,"FromLevel":5,"Level":6,"CostEstimate":10000},{"Kind":"Upgrade","Key":"T10","Name":"MedicCameraman","Pos":[58.337223052978516,16.77958106994629,123.2104721069336],"Wave":38,"Time":759.3897980000002,"FromLevel":3,"Level":4,"CostEstimate":4000},{"Kind":"Place","Key":"T11","Name":"UpgradedTitanCameraman","Pos":[43.78045654296875,22.76866340637207,100.41700744628906],"Wave":39,"Time":766.3488467999996,"CostEstimate":1500,"Pivot":[43.78045654296875,22.76866340637207,100.41700744628906,-1,0,0,0,1,0,0,0,-1]},{"Kind":"Upgrade","Key":"T11","Name":"UpgradedTitanCameraman","Pos":[43.78045654296875,22.76866340637207,100.41700744628906],"Wave":39,"Time":767.6877545000007,"FromLevel":1,"Level":2,"CostEstimate":1500},{"Kind":"Upgrade","Key":"T11","Name":"UpgradedTitanCameraman","Pos":[43.78045654296875,22.76866340637207,100.41700744628906],"Wave":39,"Time":768.2554259000008,"FromLevel":2,"Level":3,"CostEstimate":3000},{"Kind":"Upgrade","Key":"T11","Name":"UpgradedTitanCameraman","Pos":[43.78045654296875,22.76866340637207,100.41700744628906],"Wave":39,"Time":769.2018164000001,"FromLevel":3,"Level":4,"CostEstimate":4000},{"Kind":"Upgrade","Key":"T11","Name":"UpgradedTitanCameraman","Pos":[43.78045654296875,22.76866340637207,100.41700744628906],"Wave":40,"Time":783.7044353000001,"FromLevel":4,"Level":5,"CostEstimate":8000},{"Kind":"Upgrade","Key":"T11","Name":"UpgradedTitanCameraman","Pos":[43.78045654296875,22.76866340637207,100.41700744628906],"Wave":41,"Time":803.0512182000002,"FromLevel":5,"Level":6,"CostEstimate":10000},{"Kind":"Place","Key":"T12","Name":"UpgradedTitanCameraman","Pos":[45.46614074707031,22.76866340637207,128.4965362548828],"Wave":41,"Time":809.0983852000008,"CostEstimate":1500,"Pivot":[45.46614074707031,22.76866340637207,128.4965362548828,-1,0,0,0,1,0,0,0,-1]},{"Kind":"Upgrade","Key":"T12","Name":"UpgradedTitanCameraman","Pos":[45.46614074707031,22.76866340637207,128.4965362548828],"Wave":41,"Time":810.2325524999997,"FromLevel":1,"Level":2,"CostEstimate":1500},{"Kind":"Upgrade","Key":"T12","Name":"UpgradedTitanCameraman","Pos":[45.46614074707031,22.76866340637207,128.4965362548828],"Wave":41,"Time":810.8049308000009,"FromLevel":2,"Level":3,"CostEstimate":3000},{"Kind":"Upgrade","Key":"T12","Name":"UpgradedTitanCameraman","Pos":[45.46614074707031,22.76866340637207,128.4965362548828],"Wave":42,"Time":832.8888084999999,"FromLevel":3,"Level":4,"CostEstimate":4000},{"Kind":"Upgrade","Key":"T12","Name":"UpgradedTitanCameraman","Pos":[45.46614074707031,22.76866340637207,128.4965362548828],"Wave":42,"Time":838.3817087999996,"FromLevel":4,"Level":5,"CostEstimate":8000},{"Kind":"Upgrade","Key":"T12","Name":"UpgradedTitanCameraman","Pos":[45.46614074707031,22.76866340637207,128.4965362548828],"Wave":43,"Time":858.1971715,"FromLevel":5,"Level":6,"CostEstimate":10000},{"Kind":"Place","Key":"T13","Name":"UpgradedTitanCameraman","Pos":[59.443023681640625,22.76866340637207,135.7532958984375],"Wave":44,"Time":868.2426775000004,"CostEstimate":1500,"Pivot":[59.443023681640625,22.76866340637207,135.7532958984375,-1,0,0,0,1,0,0,0,-1]},{"Kind":"Upgrade","Key":"T13","Name":"UpgradedTitanCameraman","Pos":[59.443023681640625,22.76866340637207,135.7532958984375],"Wave":44,"Time":869.5739570000005,"FromLevel":1,"Level":2,"CostEstimate":1500},{"Kind":"Upgrade","Key":"T13","Name":"UpgradedTitanCameraman","Pos":[59.443023681640625,22.76866340637207,135.7532958984375],"Wave":44,"Time":870.1356663999995,"FromLevel":2,"Level":3,"CostEstimate":3000},{"Kind":"Upgrade","Key":"T13","Name":"UpgradedTitanCameraman","Pos":[59.443023681640625,22.76866340637207,135.7532958984375],"Wave":45,"Time":884.4941858999991,"FromLevel":3,"Level":4,"CostEstimate":4000},{"Kind":"Upgrade","Key":"T13","Name":"UpgradedTitanCameraman","Pos":[59.443023681640625,22.76866340637207,135.7532958984375],"Wave":45,"Time":891.1580312000006,"FromLevel":4,"Level":5,"CostEstimate":8000},{"Kind":"Upgrade","Key":"T13","Name":"UpgradedTitanCameraman","Pos":[59.443023681640625,22.76866340637207,135.7532958984375],"Wave":46,"Time":908.0521406000007,"FromLevel":5,"Level":6,"CostEstimate":10000},{"Kind":"Place","Key":"T14","Name":"UpgradedTitanCameraman","Pos":[70.72518920898438,22.76866340637207,98.95039367675781],"Wave":46,"Time":913.9290572999998,"CostEstimate":1500,"Pivot":[70.72518920898438,22.76866340637207,98.95039367675781,-1,0,0,0,1,0,0,0,-1]},{"Kind":"Upgrade","Key":"T14","Name":"UpgradedTitanCameraman","Pos":[70.72518920898438,22.76866340637207,98.95039367675781],"Wave":46,"Time":915.3131279999998,"FromLevel":1,"Level":2,"CostEstimate":1500},{"Kind":"Upgrade","Key":"T14","Name":"UpgradedTitanCameraman","Pos":[70.72518920898438,22.76866340637207,98.95039367675781],"Wave":47,"Time":925.0443309999991,"FromLevel":2,"Level":3,"CostEstimate":3000},{"Kind":"Upgrade","Key":"T14","Name":"UpgradedTitanCameraman","Pos":[70.72518920898438,22.76866340637207,98.95039367675781],"Wave":47,"Time":925.8062652000008,"FromLevel":3,"Level":4,"CostEstimate":4000},{"Kind":"Upgrade","Key":"T14","Name":"UpgradedTitanCameraman","Pos":[70.72518920898438,22.76866340637207,98.95039367675781],"Wave":48,"Time":945.9823882000001,"FromLevel":4,"Level":5,"CostEstimate":8000},{"Kind":"Upgrade","Key":"T14","Name":"UpgradedTitanCameraman","Pos":[70.72518920898438,22.76866340637207,98.95039367675781],"Wave":49,"Time":966.2073492,"FromLevel":5,"Level":6,"CostEstimate":10000},{"Kind":"Place","Key":"T15","Name":"UpgradedTitanCameraman","Pos":[75.82411193847656,22.76866340637207,135.81597900390625],"Wave":49,"Time":973.5304391999998,"CostEstimate":1500,"Pivot":[75.82411193847656,22.76866340637207,135.81597900390625,-1,0,0,0,1,0,0,0,-1]},{"Kind":"Upgrade","Key":"T15","Name":"UpgradedTitanCameraman","Pos":[75.82411193847656,22.76866340637207,135.81597900390625],"Wave":49,"Time":974.6854762999992,"FromLevel":1,"Level":2,"CostEstimate":1500},{"Kind":"Upgrade","Key":"T15","Name":"UpgradedTitanCameraman","Pos":[75.82411193847656,22.76866340637207,135.81597900390625],"Wave":49,"Time":975.0779036000004,"FromLevel":2,"Level":3,"CostEstimate":3000},{"Kind":"Sell","Key":"T1","Name":"SantaTVMan","Pos":[130.06971740722656,20.933855056762695,151.6662139892578],"Wave":50,"Level":8,"UserConfirmed":true,"MinWave":50},{"Kind":"Sell","Key":"T2","Name":"SantaTVMan","Pos":[48.198822021484375,20.933855056762695,171.20721435546875],"Wave":50,"Level":8,"UserConfirmed":true,"MinWave":50},{"Kind":"Sell","Key":"T4","Name":"SantaTVMan","Pos":[109.80128479003906,20.933855056762695,148.30972290039062],"Wave":50,"Level":8,"UserConfirmed":true,"MinWave":50},{"Kind":"Upgrade","Key":"T15","Name":"UpgradedTitanCameraman","Pos":[75.82411193847656,22.76866340637207,135.81597900390625],"Wave":50,"Time":985.2986313000001,"FromLevel":3,"Level":4,"CostEstimate":4000},{"Kind":"Upgrade","Key":"T15","Name":"UpgradedTitanCameraman","Pos":[75.82411193847656,22.76866340637207,135.81597900390625],"Wave":50,"Time":992.5316375000002,"FromLevel":4,"Level":5,"CostEstimate":8000},{"Kind":"Upgrade","Key":"T15","Name":"UpgradedTitanCameraman","Pos":[75.82411193847656,22.76866340637207,135.81597900390625],"Wave":50,"Time":993.2315003000003,"FromLevel":5,"Level":6,"CostEstimate":10000},{"Kind":"Place","Key":"T16","Name":"UpgradedTitanCameraman","Pos":[96.3358154296875,22.76866340637207,127.5171127319336],"Wave":50,"Time":996.9984602000004,"CostEstimate":1500,"Pivot":[96.3358154296875,22.76866340637207,127.5171127319336,-1,0,0,0,1,0,0,0,-1]},{"Kind":"Upgrade","Key":"T16","Name":"UpgradedTitanCameraman","Pos":[96.3358154296875,22.76866340637207,127.5171127319336],"Wave":50,"Time":998.3741475999996,"FromLevel":1,"Level":2,"CostEstimate":1500},{"Kind":"Upgrade","Key":"T16","Name":"UpgradedTitanCameraman","Pos":[96.3358154296875,22.76866340637207,127.5171127319336],"Wave":50,"Time":999.2318751999992,"FromLevel":2,"Level":3,"CostEstimate":3000},{"Kind":"Upgrade","Key":"T16","Name":"UpgradedTitanCameraman","Pos":[96.3358154296875,22.76866340637207,127.5171127319336],"Wave":50,"Time":999.9279121,"FromLevel":3,"Level":4,"CostEstimate":4000}]]==])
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
local old=pg:FindFirstChild("LegacyNightmareReplayV8") or pg:FindFirstChild("LegacyNightmareReplayV7") or pg:FindFirstChild("LegacyNightmareReplayV6") or pg:FindFirstChild("LegacyNightmareReplayV5") or pg:FindFirstChild("LegacyNightmareReplayV4") or pg:FindFirstChild("LegacyNightmareReplayV3") or pg:FindFirstChild("LegacyNightmareReplayV2") or pg:FindFirstChild("LegacyNightmareReplayV1") or pg:FindFirstChild("LegacyWorldReplayV14") or pg:FindFirstChild("LegacyWorldReplayV13") or pg:FindFirstChild("LegacyWorldReplayV12") or pg:FindFirstChild("LegacyWorldReplayV11") or pg:FindFirstChild("LegacyWorldReplayV10") or pg:FindFirstChild("LegacyWorldReplayV9") or pg:FindFirstChild("LegacyWorldReplayV4") or pg:FindFirstChild("LegacyWorldReplayV3") or pg:FindFirstChild("LegacyWorldReplayV2") or pg:FindFirstChild("LegacyWorldReplayV1")
if old then warn("[WORLD] Already running; use existing panel") return end
local names={"UpgradedTitanCameraman","SantaTVMan","TurkeySpeakerman","MedicCameraman"}
local function defaultSlots()
    return {UpgradedTitanCameraman=1,SantaTVMan=2,TurkeySpeakerman=3,MedicCameraman=4}
end
local slot=defaultSlots()
local file="LegacyTTD_ToiletHQ_Nightmare_slots_v1.json"
local function validSlots()
    local seen={}
    for _,n in ipairs(names) do local v=slot[n]; if type(v)~="number" or v%1~=0 or v<1 or v>5 or seen[v] then return false end; seen[v]=true end
    return true
end
if type(readfile)=="function" then pcall(function() slot=HttpService:JSONDecode(readfile(file)) end) end
if type(slot)~="table" then slot=defaultSlots() end
if not validSlots() then slot=defaultSlots() end
local gui=Instance.new("ScreenGui"); gui.Name="LegacyNightmareReplayV8"; gui.ResetOnSpawn=false; gui.IgnoreGuiInset=true; gui.Parent=pg
local panel=Instance.new("Frame",gui); panel.Size=UDim2.fromOffset(248,246); panel.Position=UDim2.new(1,-8,0,45); panel.AnchorPoint=Vector2.new(1,0); panel.BackgroundColor3=Color3.fromRGB(20,24,39); panel.BorderSizePixel=0
local scale=Instance.new("UIScale",panel)
local corner=Instance.new("UICorner",panel); corner.CornerRadius=UDim.new(0,8)
local function label(text,y,h)
    local l=Instance.new("TextLabel",panel); l.Size=UDim2.new(1,-12,0,h); l.Position=UDim2.fromOffset(6,y); l.BackgroundTransparency=1; l.TextColor3=Color3.fromRGB(235,240,255); l.TextSize=12; l.TextWrapped=true; l.Text=text; return l
end
local function button(text,x,y,w)
    local b=Instance.new("TextButton",panel); b.Size=UDim2.fromOffset(w,27); b.Position=UDim2.fromOffset(x,y); b.Text=text; b.TextColor3=Color3.new(1,1,1); b.TextSize=12; b.BackgroundColor3=Color3.fromRGB(60,73,125); b.BorderSizePixel=0; Instance.new("UICorner",b).CornerRadius=UDim.new(0,5); return b
end
label("TOILET HQ | NIGHTMARE",4,22)
local status=label("Nightmare profile | verify slots",28,32)
local stopped=true; local running=false; local armed=false; local replayEnabled=true; local logLines={}; local roundCount=0
local function log(s)
    local text=string.format("[WORLD %.2f] %s",os.clock(),tostring(s)); print(text); logLines[#logLines+1]=text
    if #logLines>3000 then table.remove(logLines,1) end
    if status.Parent then status.Text=tostring(s) end
    if type(writefile)=="function" and (s:find("UPGRADE DIAG",1,true) or s:find("INSPECT RETRY",1,true) or s:find("ROUND SUMMARY",1,true) or s:find("DIFFICULTY",1,true) or s:find("PROFILE",1,true) or s:find("NIGHTMARE SELECT",1,true) or s:find("SELL",1,true)) then
        pcall(writefile,"LegacyTTD_ToiletHQ_Nightmare_diagnostic.txt",table.concat(logLines,"\n"))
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
local function midpoint(n) return n.AbsolutePosition+n.AbsoluteSize/2 end
local function onScreen(n)
    if not n:IsA("GuiObject") or not visible(n) then return false end
    local camera=workspace.CurrentCamera; if not camera then return false end
    local p=midpoint(n); local v=camera.ViewportSize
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
local FAST_POLL=.03
local function waitFor(sec,fn,ignoreStop)
    local untilAt=os.clock()+sec
    repeat
        if not ignoreStop and not active() then return nil end
        local a,b=fn(); if a then return a,b end
        task.wait(FAST_POLL)
    until os.clock()>=untilAt
end

-- v8: GUI coordinates are inset-relative; world coordinates are viewport pixels.
-- Never send a physical click into a foreign interactive control.
local SafeInput={last=-math.huge}
SafeInput.service=game:GetService("GuiService")
pcall(function() SafeInput.core=game:GetService("CoreGui") end)
function SafeInput.inset()
    local ok,a,b=pcall(function() return SafeInput.service:GetGuiInset() end)
    if ok and a and b then return a,b end
    return nil,nil
end
function SafeInput.block(why)
    if os.clock()-SafeInput.last>=1 then
        SafeInput.last=os.clock();log("SAFE INPUT BLOCK | "..tostring(why))
    end
    return false,why
end
function SafeInput.related(n,b)
    return b and (n==b or n:IsDescendantOf(b) or b:IsDescendantOf(n))
end
function SafeInput.interactive(n)
    if n:IsA("GuiButton") or n:IsA("TextBox") or n:IsA("ScrollingFrame") then return true end
    local a=n
    while a do
        local k=norm(a.Name)
        if k=="jumpbutton" or k=="dynamicthumbstickframe" or k=="thumbstickframe" or k=="legacynightmarereplayv8" then return true end
        if a:IsA("GuiButton") or a:IsA("TextBox") then return true end
        if a:IsA("LayerCollector") then break end
        a=a.Parent
    end
    return n:IsA("GuiObject") and n.Active and n.BackgroundTransparency<.95
end
function SafeInput.query(root,p,b,required)
    local ok,list=pcall(function() return root:GetGuiObjectsAtPosition(math.floor(p.X+.5),math.floor(p.Y+.5)) end)
    if not ok or type(list)~="table" then return false,"hit test unavailable" end
    local found=false
    for _,n in ipairs(list) do
        if SafeInput.related(n,b) then
            if n==b or n:IsDescendantOf(b) then found=true end
        elseif SafeInput.interactive(n) then return false,n:GetFullName() end
    end
    if required and not found then return false,"intended button not under pointer" end
    return true
end
function SafeInput.check(x,y,b)
    local c=workspace.CurrentCamera;if not c then return false,"camera missing" end
    local v=c.ViewportSize;local a,z=SafeInput.inset()
    if not a then return false,"GUI inset unavailable" end
    local openOK,menuOpen=pcall(function() return SafeInput.service.MenuIsOpen end)
    if openOK and menuOpen then return false,"Roblox menu open" end
    local raw=Vector2.new(x,y);local q=raw-a
    if x<a.X+3 or y<a.Y+3 or x>v.X-z.X-3 or y>v.Y-z.Y-3 then return false,"outside safe viewport" end
    if not b and (x<v.X*.25 or x>v.X*.75 or y<v.Y*.25 or y>v.Y*.75) then return false,"outside central world area" end
    local ok,why=SafeInput.query(pg,q,b,b~=nil)
    if not ok then return false,why end
    -- Some executor builds differ in their pixel origin. Reject a second
    -- interpretation if it can hit an unrelated interactive element.
    if a.Magnitude>0 then
        ok,why=SafeInput.query(pg,raw,b,b~=nil)
        if not ok then return false,"alternate pixel origin: "..why end
    end
    if SafeInput.core then
        local good,reason=SafeInput.query(SafeInput.core,q,nil,false)
        if good and a.Magnitude>0 then good,reason=SafeInput.query(SafeInput.core,raw,nil,false) end
        if not good and reason~="hit test unavailable" then return false,"CoreGui: "..reason end
        if not good and (x<v.X*.25 or x>v.X*.75 or y<v.Y*.25 or y>v.Y*.75) then return false,"CoreGui unavailable outside central area" end
    elseif x<v.X*.25 or x>v.X*.75 or y<v.Y*.25 or y>v.Y*.75 then return false,"CoreGui unavailable outside central area" end
    return true
end

local function tap(x,y,method,expected)
    local c=workspace.CurrentCamera; if not c then return false end
    local v=c.ViewportSize; x=math.floor(x+.5); y=math.floor(y+.5)
    if x<2 or y<2 or x>v.X-2 or y>v.Y-2 then return false end
    local safe,why=SafeInput.check(x,y,expected);if not safe then return SafeInput.block(why) end
    local touch=method=="TOUCH"
    local ok,err=pcall(function()
        if touch then VIM:SendTouchEvent(1,0,x,y); task.wait(.12); VIM:SendTouchEvent(1,2,x,y)
        else VIM:SendMouseMoveEvent(x,y,game); task.wait(.07); VIM:SendMouseButtonEvent(x,y,0,true,game,0); task.wait(.10); VIM:SendMouseButtonEvent(x,y,0,false,game,0) end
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
    local a=SafeInput.inset();if not a then return SafeInput.block("GUI inset unavailable") end
    local p=midpoint(b)+a; return tap(p.X,p.Y,method or (UIS.TouchEnabled and "TOUCH" or "VIM"),b)
end
local function hotbar()
    local root=pg:FindFirstChild("TroopsSelector",true); local buttons={}
    if not root then return buttons end
    for _,b in ipairs(root:GetDescendants()) do if b:IsA("GuiButton") and b.Name=="InteractiveButton" and onScreen(b) then buttons[#buttons+1]=b end end
    if #buttons~=5 then return {} end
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
local function locate(a)
    local p=vec(a.Pos); local found
    for _,m in ipairs(troops()) do if m:IsA("Model") and norm(m.Name)==norm(a.Name) then local q=pos(m); if q and distance(q,p)<=1.6 then if found then return nil,"AMBIGUOUS" end; found=m end end end
    return found,found and "FOUND" or "ABSENT"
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
    local match=false; local lv; local levels={}
    for _,n in ipairs(r:GetDescendants()) do
        if visible(n) then
            local t=txt(n):gsub("<[^>]*>",""); local k=norm(t); local wanted=norm(a.Name)
            if k==wanted or k:sub(1,#wanted)==wanted and #k<=#wanted+18 then match=true end
            local l=tonumber(t:lower():match("level%s*:?%s*(%d+)") or t:lower():match("^%s*lv%.?%s*:?%s*(%d+)"))
            if l then levels[l]=true end
        end
    end
    local countLevels=0; for l in pairs(levels) do lv=l;countLevels=countLevels+1 end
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
    if not savedCamera then savedCamera={c=c,kind=c.CameraType,frame=c.CFrame,subject=c.CameraSubject} end
    c.CameraType=Enum.CameraType.Scriptable; c.CFrame=CFrame.lookAt(target+offset,target); task.wait(.13)
    local p,on=c:WorldToViewportPoint(target); if on then return p,c end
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
        local p=midpoint(b)
        log(string.format("SELECT %s | slot=%d | %s | %.0f,%.0f | %s",a.Key,slot[a.Name],method,p.X,p.Y,b:GetFullName()))
        if tapButton(b,method) then
            local picked,pickedName=waitFor(1.8,preview)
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
local function place(a)
    local m,why=locate(a); if m then confirmed[a.Key]=true;return "OK","already observed at XYZ" end
    if why=="AMBIGUOUS" or confirmed[a.Key] or uncertain[a.Key] then return "DEFER","identity or prior debit unresolved; no duplicate" end
    if (placeClicks[a.Key] or 0)>=3 then return "DEFER","3 actual placement attempts used; awaiting possible late model" end
    local balance=cash(); if balance==nil or balance<a.CostEstimate then return "WAIT","need placement cash ~"..a.CostEstimate end
    local g,params=ground(a); if not g then return "SELECT_RETRY","ground not visible or sloped" end
    log(string.format("GROUND %s | %.2f,%.2f,%.2f",a.Key,g.X,g.Y,g.Z))
    local views={Vector3.new(0,7,1),Vector3.new(2,5,2),Vector3.new(-2,4,2),Vector3.new(0,3,-1),Vector3.new(4,8,-3),Vector3.new(10,30,12)}
    -- Close indoor views first. Retain the successful ray requirement.
    -- A failure must not advance the replay past an unplaced troop.
    local lastReason="no usable camera ray"
    for attempt,offset in ipairs(views) do
        if not active() then return "STOP" end
        local late=locate(a); if late then confirmed[a.Key]=true;return "OK","late model confirmed before retry" end
        if (placeClicks[a.Key] or 0)>=3 then return "DEFER","3 actual placement attempts used" end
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
                    local before=cash(); if not before or before<a.CostEstimate then return "WAIT","cash changed" end
                    local preexisting={};for _,t in ipairs(troops()) do preexisting[t]=true end
                    local method=(UIS.TouchEnabled and (placeClicks[a.Key] or 0)~=1) and "TOUCH" or "VIM"
                    if not active() then return "STOP" end
                    local safe,why=SafeInput.check(p.X,p.Y,nil)
                    if not safe then SafeInput.block(why);return "SELECT_RETRY","input blocked: "..why end
                    placeClicks[a.Key]=(placeClicks[a.Key] or 0)+1
                    log(string.format("PLACE %s | %s | attempt %d/3 | %s | screen=%.0f,%.0f",a.Key,a.Name,placeClicks[a.Key],method,p.X,p.Y))
                    local sent,blockedWhy=tap(p.X,p.Y,method)
                    if not sent and blockedWhy then placeClicks[a.Key]=math.max(0,placeClicks[a.Key]-1);return "SELECT_RETRY","placement input blocked: "..blockedWhy end
                    local debitSeen=false;local lastBalance=before
                    local placed=waitFor(4,function()
                        local c=cash();if c and lastBalance and c<lastBalance then debitSeen=true end;if c then lastBalance=c end
                        return locate(a)
                    end)
                    if placed then confirmed[a.Key]=true; return "OK","model confirmed" end
                    if not active() then return "STOP" end
                    for _,t in ipairs(troops()) do if t:IsA("Model") and not preexisting[t] and norm(t.Name)==norm(a.Name) then uncertain[a.Key]=true; return "DEFER","new same-type model outside target tolerance; no retry" end end
                    local after=cash(); if debitSeen or not after or after~=before then uncertain[a.Key]=true;return "DEFER","cash changed but placement not confirmed; no blind retry" end
                    lastReason="placement click sent, no matching model"
                    log("PLACE UNCONFIRMED | "..a.Key.." | no debit observed")
                end
            end
        end
    end
    return "SELECT_RETRY",lastReason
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
local function isolatedVisualRay(c,q,parts,others)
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
local function missingCopies(a)
    -- Require each previously confirmed copy, not merely the same total count.
    for _,p in ipairs(actions) do
        if p.Kind=="Place" and p.Name==a.Name and confirmed[p.Key] then
            local t,why=locate(p)
            if not t then return p.Key,why end
        end
    end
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
    if blocked[a.Key] then return "DEFER","target previously unsafe" end
    local m,why=locate(a); if not m then
        if why=="ABSENT" and confirmed[a.Key] then return "WAIT","target temporarily absent "..a.Key end
        return "DEFER","target "..why
    end
    local lv=level(m); if not lv then return "WAIT","target level temporarily unavailable "..a.Key end
    if selling then
        if lv~=a.Level then return "WAIT","sale target level mismatch "..a.Key end
    else
        if lv>=a.Level then return "OK","level already reached" end
        if lv~=a.FromLevel then return "DEFER","previous level not reached" end
        if uncertain[a.Key..":"..a.Level] then return "DEFER","previous upgrade unconfirmed; no blind retry" end
    end
    if sleeping(m) then return "WAIT","unit sleeping "..a.Key end
    local missing,missingWhy=missingCopies(a)
    if missing then return "WAIT","copy not observed "..missing.." ("..tostring(missingWhy)..")" end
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
    if selling then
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
    local state;local chosenGeometry;local lastWhy="no usable selection ray";local clicks=0
    log("INSPECT BEGIN | "..a.Key.." | Lv"..lv.." | same-level="..sameLevel.." | observed="..observedCopies.." | known="..recordedCopies)
    local viewKey=(selling and "Sell:" or "")..a.Name
    local order={};local preferred=inspectView[viewKey] or 1
    order[1]=preferred
    for n=1,#offsets do if n~=preferred then order[#order+1]=n end end
    for _,i in ipairs(order) do
        local off=offsets[i]
        if not active() then return "STOP" end
        local transient,reason=selectionReady(a,m,lv); if transient then return transient,reason end
        local p,c=aim(center,off)
        local transient,reason=selectionReady(a,m,lv); if transient then return transient,reason end
        local missing,missingWhy=missingCopies(a)
        if missing then return "WAIT","copy not observed "..missing.." ("..tostring(missingWhy)..")" end
        if p and c then
            local choices={}; local fallback; local geometric;local geoWhy="no eligible geometry"
            local targetParts,otherBoxes
            if not unique and allCopiesPresent then targetParts,otherBoxes=inspectGeometry(m) end
            for _,candidate in ipairs(points) do
                local q,on=c:WorldToViewportPoint(candidate.point)
                if on and SafeInput.check(q.X,q.Y,nil) then
                    local hit=rayFrom(c,q,params)
                    if selling then
                        if (not hit or hit.Instance:IsDescendantOf(m)) and not geometric and allCopiesPresent then
                            local depth,reason=isolatedVisualRay(c,q,targetParts,otherBoxes)
                            geoWhy=reason or "isolated visible part"
                            if depth then geometric={p=q,name=candidate.name,ray="visual isolated",depth=depth} end
                        end
                    elseif hit and hit.Instance:IsDescendantOf(m) then choices[#choices+1]={p=q,name=candidate.name,ray="target"}
                    elseif not hit then
                        if unique and not fallback then fallback={p=q,name=candidate.name,ray="none; unique level"} end
                        if not unique and not geometric and allCopiesPresent then
                            local depth,reason=isolatedVisualRay(c,q,targetParts,otherBoxes)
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
                    state=waitFor(1.6,function()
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
                    upgradeSnapshot(a,lastWhy)
                    if lastWhy=="unit sleeping in InspectMenu" then return "WAIT","unit sleeping "..a.Key end
                    return "SELECT_RETRY","InspectMenu not verified: "..lastWhy
                end
            else
                lastWhy="no target ray; "..(not allCopiesPresent and "recorded copies not all observed" or geoWhy)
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
        local depth,reason=isolatedVisualRay(c,chosenGeometry.p,parts,others)
        if not depth then return "DEFER","geometry changed before upgrade: "..tostring(reason) end
    end
    if sleeping(m) then return "WAIT","unit sleeping "..a.Key end
    local transient,reason=selectionReady(a,m,lv); if transient then return transient,reason end
    local missing,missingWhy=missingCopies(a)
    if missing then return "WAIT","copy not observed "..missing.." ("..tostring(missingWhy)..")" end
    if (cash() or -1)<fresh.cost then return "WAIT","cash changed before upgrade" end
    local method=type(firesignal)=="function" and "GUI" or (UIS.TouchEnabled and "TOUCH" or "VIM")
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
    if not sent then
        uncertain[a.Key..":"..a.Level]=true
        upgradeSnapshot(a,"upgrade input failed; outcome uncertain")
        return "DEFER","upgrade input failed; no blind retry"
    end
    local reached=waitFor(4,function() local t=locate(a); return t and (level(t) or 0)>=a.Level end)
    for t,l in pairs(otherLevels) do if t.Parent and l and (level(t) or 0)>l then blocked[a.Key]=true;return "DEFER","different copy changed level; further upgrades blocked" end end
    if reached then return "OK","target level confirmed" end
    uncertain[a.Key..":"..a.Level]=true
    upgradeSnapshot(a,"upgrade sent but level not confirmed")
    return "DEFER","upgrade sent but level not confirmed; no blind retry"
end
local waitPrices={}
local function process(i)
    local a=actions[i]
    if done[i] then return "OK" end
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
    if (a.Kind=="Place" or a.Kind=="Sell") and state=="DEFER" then
        -- Do not move on to upgrades when placement has not been confirmed.
        -- place() itself refuses duplicate inputs once debit or click cap is uncertain.
        state="SELECT_RETRY"
    end
    if state=="SELECT_RETRY" then
        local failures=(retry and retry.failures or 0)+1
        local delay=math.min(8,2^(math.min(failures,3)))
        inspectRetry[i]={at=os.clock()+delay,failures=failures,why=tostring(why)}
        log((a.Kind=="Sell" and "SELL RETRY" or a.Kind=="Place" and "PLACEMENT RETRY" or "INSPECT RETRY").." | #"..i.." | camera restored | "..delay.."s | "..tostring(why))
        return "WAIT","selection cooldown: "..tostring(why)
    elseif state=="OK" then inspectRetry[i]=nil end
    if state=="WAIT" and a.Kind=="Upgrade" then
        local live=tonumber(tostring(why):match("^need live upgrade price (%d+)$"))
        if live then waitPrices[i]={cost=live,expires=os.clock()+20} end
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
    confirmed,uncertain,blocked,done,placeClicks={},{},{},{},{};waitPrices={};upgradeDiag={};inspectRetry={};inspectView={};salePending={}
    panel.Size=UDim2.fromOffset(248,60);for _,b in pairs(slotButtons) do b.Visible=false end;start.Visible=false;copy.Visible=false;toggle.Visible=false;stop.Position=UDim2.fromOffset(127,30);stop.Size=UDim2.fromOffset(115,24);status.Size=UDim2.fromOffset(117,32)
    log("ROUND "..roundCount.." | "..#actions.." actions | CASH FIRST | explicit sale gates")
    resetSkip()
    local pending={};local nextTry={}; local tries={};local i=1;local lastInfo=0;local lastWait=nil;local waitingRecovery={}
    while active() do
        ensureSkip()
        if not active() then break end
        local now=os.clock(); local advanced=false;local progressed=false
        -- Revisit deferred actions without letting later upgrades skip their own prerequisite.
        for j=1,i-1 do
            if not active() then break end
            if pending[j] and now>=(nextTry[j] or 0) then
                local a=actions[j]; local cap=9
                if (tries[j] or 0)<cap then
                    local s,why=process(j)
                    if s=="OK" then pending[j]=nil;waitingRecovery[j]=nil;advanced=true;break end
                    if s=="STOP" or not active() then break end
                    if s=="DEFER" then
                        tries[j]=(tries[j] or 0)+1;waitingRecovery[j]=nil;log("RECOVERY "..a.Key.." #"..j.." | "..tostring(why))
                    elseif s=="WAIT" and waitingRecovery[j]~=why then
                        waitingRecovery[j]=why;log("RECOVERY WAIT "..a.Key.." #"..j.." | "..tostring(why))
                    end
                    nextTry[j]=os.clock()+(s=="WAIT" and FAST_POLL or 1.0)
                else
                    -- Even after retry budget is exhausted, accept a delayed observation;
                    -- never send another command for this action.
                    local t=locate(a); if a.Kind~="Sell" and t and (a.Kind=="Place" or (level(t) or 0)>=a.Level) then done[j]=true;pending[j]=nil;confirmed[a.Key]=true;log("LATE CONFIRMED #"..j);advanced=true;break end
                    nextTry[j]=now+4
                end
            end
        end
        if not active() then break end
        if not advanced and i<=#actions then
            local s,why=process(i)
            if s=="OK" then i=i+1;lastWait=nil;progressed=true
            elseif s=="DEFER" then pending[i]=true;tries[i]=1;nextTry[i]=os.clock()+1;log("DEFER #"..i.." | "..tostring(why));i=i+1;lastWait=nil
            elseif s=="STOP" then break
            elseif lastWait~=why or os.clock()-lastInfo>5 then lastWait=why;lastInfo=os.clock();log("WAIT #"..i.." | "..tostring(why)) end
        elseif i>#actions and next(pending)==nil then
            if not done.completed then done.completed=true;log("COMPLETE "..#actions.."/"..#actions.." | waiting for match result") end
        end
        -- No fixed pause after a confirmed purchase or sale. The next action
        -- still revalidates cash, target, prerequisites and match state.
        if not (advanced or progressed) then task.wait(FAST_POLL) end
    end
    restoreCamera();local count=0;for n=1,#actions do if done[n] then count=count+1 end end
    log("ROUND SUMMARY | confirmed "..count.."/"..#actions)
    running=false;panel.Size=UDim2.fromOffset(248,246);status.Size=UDim2.new(1,-12,0,32);for _,b in pairs(slotButtons) do b.Visible=true end;start.Visible=true;copy.Visible=true;toggle.Visible=true;stop.Position=UDim2.fromOffset(127,180);stop.Size=UDim2.fromOffset(115,27)
end
local function safeRound()
    local ok,err=xpcall(runRound,(debug and debug.traceback) or tostring)
    restoreCamera();running=false
    if not ok then stopped=true;armed=false;log("ERROR | "..tostring(err));panel.Size=UDim2.fromOffset(248,246);for _,b in pairs(slotButtons) do b.Visible=true end;start.Visible=true;copy.Visible=true;toggle.Visible=true;stop.Position=UDim2.fromOffset(127,180);stop.Size=UDim2.fromOffset(115,27);status.Size=UDim2.new(1,-12,0,32) end
end
-- Explicit mismatches always block. A missing label is not a mismatch.
-- In this dedicated profile only, unknown metadata may fall back to a
-- ready match and surface sanity check. This does NOT prove map or mode.
local function profileDecision(mapState,modeState,manual,ready,probeOK)
    if mapState=="OTHER" or modeState=="OTHER" or modeState=="CHOICE" then return false,"BLOCKED" end
    if mapState=="CONFIRMED" and modeState=="CONFIRMED" then return true,"LABELS" end
    if manual then return true,"MANUAL" end
    if modeState=="CONFIRMED" and mapState=="UNKNOWN" and ready and probeOK then return true,"MAP_SURFACE" end
    if modeState=="VOTE_SENT" and ready and probeOK and (mapState=="UNKNOWN" or mapState=="CONFIRMED") then return true,"VOTE_ASSUMED" end
    return false,"WAIT"
end
local function profileSurfaceProbe()
    local checked=0
    for _,a in ipairs(actions) do
        if a.Kind=="Place" then
            local hit=ground(a)
            if not hit then return false,"no suitable surface at "..a.Key end
            local drop=a.Pos[2]-hit.Y
            if drop<-.1 or drop>25 then return false,"surface height mismatch at "..a.Key end
            checked=checked+1
            if checked>=4 then return true,"4 recorded ground points available" end
        end
    end
    return false,"not enough recorded points"
end
local manualConfirmed=false
local function armFarm(source)
    if running or armed then return end
    if not validSlots() then log("Set four DISTINCT slots matching equipped units");return end
    if type(writefile)=="function" then pcall(writefile,file,HttpService:JSONEncode(slot)) end
    stopped=false;armed=true;log(source.." | waiting for Wave 1, empty Troops, cash HUD, 5 hotbar buttons")
end
start.Text="CONFIRM / START"
start.Activated:Connect(function() if running then return end; manualConfirmed=true; log("MANUAL | user confirms Toilet HQ / Nightmare"); armFarm("ARMED") end)
stop.Activated:Connect(function() stopped=true;armed=false;replayEnabled=false;toggle.Text="REPLAY: OFF";restoreCamera();log("STOPPED") end)
local resultPressed=false
local replayLastAt=0; local replayAttempts=0; local replayMissingAt=0
log("READY NIGHTMARE v8 | TOILET HQ | SAFE INPUT | SALE GATES | AUTO ROUTE | cash first | poll 0.03s | auto-start; Replay ON")
if validSlots() then
    armFarm("AUTO ARMED")
else
    log("FIRST SETUP | configure actual slots and START once; subsequent launches auto-arm")
end
local lastReadyInfo=0
local readySince=nil;local probeAt=-math.huge;local probeOK=false;local probeWhy="not checked"
while gui.Parent do
    local cam=workspace.CurrentCamera;if cam then scale.Scale=math.min(1,cam.ViewportSize.Y/650,cam.ViewportSize.X*.22/248) end
    if not running and not stopped then
        local b,result=resultButton()
        if result then
            if replayEnabled then
                if b and replayAttempts<3 and (not resultPressed or (os.clock()-replayLastAt>=10 and not transitionBusy())) then
                    queueNext()
                    if not resultPressed then resetModeEvidence() end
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
                local w=wave()
                local modeState,modeWhy=difficultyStep(log,w)
                local mapState,mapWhy=mapCheck()
                local money=cash(); local bar=hotbar(); local folder=workspace:FindFirstChild("Troops")
                local troopCount=folder and #troops() or -1
                local ready=w==1 and money~=nil and folder~=nil and troopCount==0 and #bar==5 and not transitionBusy()
                local now=os.clock()
                if ready and (modeState=="CONFIRMED" and mapState=="UNKNOWN" or modeState=="VOTE_SENT") and now-probeAt>=.5 then
                    probeAt=now;probeOK,probeWhy=profileSurfaceProbe()
                elseif not ready or (modeState~="CONFIRMED" and modeState~="VOTE_SENT") then probeOK=false;probeAt=-math.huge end
                local verified,reason=profileDecision(mapState,modeState,manualConfirmed,ready,probeOK)
                if ready and verified then readySince=readySince or now else readySince=nil end
                if not verified then
                    if now-lastReadyInfo>=5 then lastReadyInfo=now;log("PROFILE "..reason.." | "..tostring(mapWhy).." | "..tostring(modeWhy).." | wave="..tostring(w).." | confirm manually only if correct") end
                elseif ready and now-readySince>=.35 then
                    resultPressed=false;replayAttempts=0;replayLastAt=0;manualConfirmed=false;readySince=nil
                    if reason=="MAP_SURFACE" then log("PROFILE MAP FALLBACK | "..probeWhy.." | mode confirmed; map assumed") end
                    if reason=="VOTE_ASSUMED" then log("PROFILE ASSUMED | Nightmare input sent before Wave 1, vote menu closed | "..probeWhy.." | actual difficulty NOT verified") end
                    resetModeEvidence()
                    log("AUTO START | Wave 1 ready | profile="..reason)
                    safeRound()
                elseif os.clock()-lastReadyInfo>=5 then
                    lastReadyInfo=os.clock()
                    log("AUTO WAIT | wave="..tostring(w).." | cash="..tostring(money).." | troops="..tostring(troopCount).." | hotbar="..#bar.."/5")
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
local CACHE="LegacyTTD_ToiletHQ_Nightmare_v8.cache.lua"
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
if env.__LegacyNightmareV8Route==key or env.__LegacyNightmareV7Route==key or env.__LegacyNightmareV6Route==key or env.__LegacyNightmareV5Route==key or env.__LegacyNightmareV4Route==key or env.__LegacyNightmareV3Route==key or env.__LegacyNightmareV2Route==key or env.__LegacyNightmareV1Route==key or env.__LegacyWorldV14Route==key or env.__LegacyWorldV13Route==key or env.__LegacyWorldV12Route==key or env.__LegacyWorldV11Route==key or env.__LegacyWorldV10Route==key or env.__LegacyWorldV9Route==key then warn("[ROUTE] Already active in this server");return end
env.__LegacyNightmareV8Route=key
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
local queued=false
local function queueNext()
    if queued then return true end
    local q=queue_on_teleport or queueonteleport or (syn and syn.queue_on_teleport) or (fluxus and fluxus.queue_on_teleport)
    if type(q)~="function" then warn("[ROUTE] Queue unavailable: run Nightmare v8 again after teleport");return false end
    local eq=string.rep("=",8);local a="["..eq.."[";local z="]"..eq.."]"
    assert(not FARM:find(z,1,true) and not BOOT:find(z,1,true),"bundle delimiter collision")
    local src="local FARM="..a..FARM..z.."\nlocal BOOT="..a..BOOT..z.."\nreturn assert(loadstring(BOOT))(FARM,BOOT)\n"
    local code=src;local cached=false
    if type(writefile)=="function" and type(readfile)=="function" then
        cached=pcall(function() writefile(CACHE,src);assert(readfile(CACHE)==src,"cache mismatch") end)
        if cached then
            code="local ok,s=pcall(readfile,"..string.format("%q",CACHE).."); if ok then return assert(loadstring(s))() else warn('[ROUTE] Cache missing; run Nightmare v8 again') end"
        end
    end
    local ok,res=pcall(q,code);queued=ok and res~=false
    if queued then log("CONTINUATION QUEUED | "..(cached and "local cache" or "embedded source"))
    else warn("[ROUTE] Queue failed: "..tostring(res)) end
    return queued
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

-- v8: GUI coordinates are inset-relative; world coordinates are viewport pixels.
-- Never send a physical click into a foreign interactive control.
local SafeInput={last=-math.huge}
SafeInput.service=game:GetService("GuiService")
pcall(function() SafeInput.core=game:GetService("CoreGui") end)
function SafeInput.inset()
    local ok,a,b=pcall(function() return SafeInput.service:GetGuiInset() end)
    if ok and a and b then return a,b end
    return nil,nil
end
function SafeInput.block(why)
    if os.clock()-SafeInput.last>=1 then
        SafeInput.last=os.clock();log("SAFE INPUT BLOCK | "..tostring(why))
    end
    return false,why
end
function SafeInput.related(n,b)
    return b and (n==b or n:IsDescendantOf(b) or b:IsDescendantOf(n))
end
function SafeInput.interactive(n)
    if n:IsA("GuiButton") or n:IsA("TextBox") or n:IsA("ScrollingFrame") then return true end
    local a=n
    while a do
        local k=norm(a.Name)
        if k=="jumpbutton" or k=="dynamicthumbstickframe" or k=="thumbstickframe" or k=="legacynightmarereplayv8" then return true end
        if a:IsA("GuiButton") or a:IsA("TextBox") then return true end
        if a:IsA("LayerCollector") then break end
        a=a.Parent
    end
    return n:IsA("GuiObject") and n.Active and n.BackgroundTransparency<.95
end
function SafeInput.query(root,p,b,required)
    local ok,list=pcall(function() return root:GetGuiObjectsAtPosition(math.floor(p.X+.5),math.floor(p.Y+.5)) end)
    if not ok or type(list)~="table" then return false,"hit test unavailable" end
    local found=false
    for _,n in ipairs(list) do
        if SafeInput.related(n,b) then
            if n==b or n:IsDescendantOf(b) then found=true end
        elseif SafeInput.interactive(n) then return false,n:GetFullName() end
    end
    if required and not found then return false,"intended button not under pointer" end
    return true
end
function SafeInput.check(x,y,b)
    local c=workspace.CurrentCamera;if not c then return false,"camera missing" end
    local v=c.ViewportSize;local a,z=SafeInput.inset()
    if not a then return false,"GUI inset unavailable" end
    local openOK,menuOpen=pcall(function() return SafeInput.service.MenuIsOpen end)
    if openOK and menuOpen then return false,"Roblox menu open" end
    local raw=Vector2.new(x,y);local q=raw-a
    if x<a.X+3 or y<a.Y+3 or x>v.X-z.X-3 or y>v.Y-z.Y-3 then return false,"outside safe viewport" end
    if not b and (x<v.X*.25 or x>v.X*.75 or y<v.Y*.25 or y>v.Y*.75) then return false,"outside central world area" end
    local ok,why=SafeInput.query(G,q,b,b~=nil)
    if not ok then return false,why end
    -- Some executor builds differ in their pixel origin. Reject a second
    -- interpretation if it can hit an unrelated interactive element.
    if a.Magnitude>0 then
        ok,why=SafeInput.query(G,raw,b,b~=nil)
        if not ok then return false,"alternate pixel origin: "..why end
    end
    if SafeInput.core then
        local good,reason=SafeInput.query(SafeInput.core,q,nil,false)
        if good and a.Magnitude>0 then good,reason=SafeInput.query(SafeInput.core,raw,nil,false) end
        if not good and reason~="hit test unavailable" then return false,"CoreGui: "..reason end
        if not good and (x<v.X*.25 or x>v.X*.75 or y<v.Y*.25 or y>v.Y*.75) then return false,"CoreGui unavailable outside central area" end
    elseif x<v.X*.25 or x>v.X*.75 or y<v.Y*.25 or y>v.Y*.75 then return false,"CoreGui unavailable outside central area" end
    return true
end

local function press(b,physical)
    if not b or not b:IsA("GuiButton") or not visible(b) then return false end
    if not physical and type(firesignal)=="function" then
        local ok=pcall(firesignal,b.Activated,nil,1);if ok then return true end
    end
    if not VIM or not visible(b) then return false end
    local a=SafeInput.inset();if not a then return SafeInput.block("GUI inset unavailable") end
    local p=b.AbsolutePosition+b.AbsoluteSize/2+a
    local safe,why=SafeInput.check(p.X,p.Y,b);if not safe then return SafeInput.block(why) end
    local ok=pcall(function()
        if UIS.TouchEnabled then VIM:SendTouchEvent(1,0,p.X,p.Y);task.wait(.12);VIM:SendTouchEvent(1,2,p.X,p.Y)
        else VIM:SendMouseMoveEvent(p.X,p.Y,game);VIM:SendMouseButtonEvent(p.X,p.Y,0,true,game,0);task.wait(.10);VIM:SendMouseButtonEvent(p.X,p.Y,0,false,game,0) end
    end)
    return ok
end

-- Difficulty and map UI paths are not part of the recording. Only explicit
-- labels/attributes or an unambiguous visible Nightmare choice are accepted.
local function textOf(n)
    if n:IsA("TextLabel") or n:IsA("TextButton") then return n.Text:gsub("<[^>]*>","") end
    return ""
end
local function modeValue(s)
    local k=norm(s)
    if k=="nightmare" or k=="nightmaremode" or k=="difficultynightmare" or k=="modenightmare" or k=="selectednightmare" or k=="nightmaredifficulty" then return "CONFIRMED" end
    if k=="easy" or k=="normal" or k=="hard" or k=="insane" or k=="endless" or k=="medium" then return "OTHER" end
end
local function context(n,kind)
    while n and n~=G do
        local k=norm(n.Name)
        if kind=="mode" and (k:find("difficulty",1,true) or k:find("vot",1,true) or k=="gamemodes" or k=="modeselector" or k=="modes") then return n end
        n=n.Parent
    end
end
local function mapCheck()
    for _,obj in ipairs({workspace, G:FindFirstChild("Match") or G}) do
        for _,k in ipairs({"Map","MapName","CurrentMap","SelectedMap"}) do
            local v=obj:GetAttribute(k)
            if type(v)=="string" and #v>0 then return norm(v)=="toilethq" and "CONFIRMED" or "OTHER", "map attribute="..v end
        end
    end
    local match=G:FindFirstChild("Match")
    if match then for _,n in ipairs(match:GetDescendants()) do
        if visible(n) then
            local k=norm(n.Name);local t=textOf(n);local value=t:match("^[Mm][Aa][Pp]%s*:%s*(.+)$")
            if not value and (k=="mapname" or k=="currentmap" or k=="selectedmap" or k=="maplabel" or k=="maptext") and t~="" then value=t end
            if not value and norm(t)=="toilethq" and not n:FindFirstAncestorWhichIsA("GuiButton") then value=t end
            if value then return norm(value)=="toilethq" and "CONFIRMED" or "OTHER","map HUD="..value end
        end
    end end
    if workspace:FindFirstChild("Toilet HQ") or workspace:FindFirstChild("ToiletHQ") then return "CONFIRMED","Toilet HQ root object" end
    local map=workspace:FindFirstChild("Map") or workspace:FindFirstChild("Maps")
    if map and (norm(map.Name)=="toilethq" or map:FindFirstChild("Toilet HQ") or map:FindFirstChild("ToiletHQ")) then return "CONFIRMED","Toilet HQ map object" end
    return "UNKNOWN","map label not verified"
end
local lastModeClick=-math.huge;local lastModeButton=nil;local modeTries=0
local modeDiagnosticAt=-math.huge
local voteSentAt=nil;local voteButton=nil;local voteClosedAt=nil
local function resetModeEvidence()
    voteSentAt=nil;voteButton=nil;voteClosedAt=nil;lastModeButton=nil;lastModeClick=-math.huge;modeTries=0
end
local function modeToken(value)
    local k=norm(value)
    for _,m in ipairs({"nightmare","easy","normal","medium","hard","insane","endless"}) do
        if k==m or k==m.."button" or k==m.."mode" or k==m.."difficulty" or k==m.."card" or k==m.."frame" then return m end
    end
end
local function onVoteScreen(b)
    if not b or not visible(b) or not b:IsA("GuiButton") then return false end
    local cam=workspace.CurrentCamera;if not cam then return false end
    local p=b.AbsolutePosition+b.AbsoluteSize/2;local size=b.AbsoluteSize;local view=cam.ViewportSize
    if size.X<=1 or size.Y<=1 or p.X<2 or p.Y<2 or p.X>=view.X-2 or p.Y>=view.Y-2 then return false end
    local a=b.Parent
    while a and a~=G do
        if a:IsA("GuiObject") and a.ClipsDescendants then
            local q=a.AbsolutePosition;local t=a.AbsoluteSize
            if p.X<q.X or p.Y<q.Y or p.X>q.X+t.X or p.Y>q.Y+t.Y then return false end
        end
        a=a.Parent
    end
    return true
end
local function actualButton(n)
    local current=n
    while current and current~=G do
        if current:IsA("GuiButton") and onVoteScreen(current) then return current end
        current=current.Parent
    end
    -- Some cards use a label beside one transparent button.
    if n:IsA("GuiObject") then
        local parent=n.Parent
        for _=1,2 do
            if not parent or parent==G or parent:IsA("LayerCollector") then break end
            local found={}
            for _,b in ipairs(parent:GetDescendants()) do
                if b:IsA("GuiButton") and onVoteScreen(b) then found[#found+1]=b end
            end
            if #found==1 then return found[1] elseif #found>1 then break end
            parent=parent.Parent
        end
    end
end
local function difficultyStep(report,waveNow)
    report=report or log
    local root=G:FindFirstChild(game.PlaceId==LEGACY_ID and "Lobby" or "Match")
    local entries,seen={},{};local selected,other=false,false
    local function mark(s) if s=="CONFIRMED" then selected=true elseif s=="OTHER" then other=true end end
    for _,n in ipairs(G:GetDescendants()) do
        if visible(n) and not n:FindFirstAncestor("LegacyNightmareReplayV5") then
            local k=norm(n.Name);local t=textOf(n)
            if n:IsA("GuiObject") then
                local token=modeToken(t) or modeToken(n.Name)
                if token then
                    local b=actualButton(n)
                    if b then
                        seen[b]=seen[b] or {}
                        if not seen[b][token] then seen[b][token]=true;entries[#entries+1]={b=b,mode=token,scoped=context(n,"mode")~=nil} end
                    end
                end
            end
            if n:IsA("TextLabel") and not n:FindFirstAncestorWhichIsA("GuiButton") and (root and n:IsDescendantOf(root) or context(n,"mode")) then
                local explicit=t:match("^[Dd]ifficulty%s*:%s*(.+)$") or t:match("^[Mm]ode%s*:%s*(.+)$")
                if not explicit and (k=="currentdifficulty" or k=="selecteddifficulty" or k=="difficultylabel" or k=="difficultytext" or k=="currentmode") then explicit=t end
                if explicit then mark(modeValue(explicit)) end
            end
        end
    end
    local function sharedMenu(a,b)
        local p=a.Parent
        for _=1,5 do
            if not p or p==G or p:IsA("LayerCollector") or p==root then return false end
            if b:IsDescendantOf(p) then return true end
            p=p.Parent
        end
        return false
    end
    local choices={};local paths={}
    for _,e in ipairs(entries) do
        if e.mode=="nightmare" then
            local scoped=e.scoped
            for _,x in ipairs(entries) do if x.mode~="nightmare" and x.b~=e.b and sharedMenu(e.b,x.b) then scoped=true;break end end
            local conflict=false;for m in pairs(seen[e.b]) do if m~="nightmare" then conflict=true end end
            if scoped and not conflict then choices[#choices+1]=e.b end
            paths[#paths+1]=e.b:GetFullName().." | scoped="..tostring(scoped).." | conflict="..tostring(conflict)
        end
    end
    if #choices>0 then
        voteClosedAt=nil
        if #choices~=1 then resetModeEvidence();return "CHOICE","multiple Nightmare candidates; choose manually" end
        local b=choices[1]
        if b:GetAttribute("Selected")==true or b:GetAttribute("IsSelected")==true or selected and not other then
            report("DIFFICULTY CONFIRMED | explicit selection flag | "..b:GetFullName())
            return "CONFIRMED","Nightmare selection confirmed"
        end
        if other then resetModeEvidence();return "OTHER","different difficulty shown" end
        if b~=lastModeButton then modeTries=0;lastModeButton=b end
        -- Only dispatch a vote before the first wave or in the lobby; never click
        -- a stale menu while gameplay is underway.
        if waveNow and waveNow>=1 then return "CHOICE","choice visible during match; manual confirmation required after it closes" end
        if modeTries<5 and os.clock()-lastModeClick>=.85 and not transitionBusy() then
            lastModeClick=os.clock();modeTries=modeTries+1
            local methods={"GUI","CLICK","TOUCH/VIM","GUI","TOUCH/VIM"};local method=methods[modeTries]
            report("NIGHTMARE SELECT | attempt="..modeTries.." | "..method.." | "..b:GetFullName())
            local ok=false
            if method=="CLICK" and type(firesignal)=="function" then ok=pcall(firesignal,b.MouseButton1Click)
            elseif method=="GUI" and type(firesignal)=="function" then ok=pcall(firesignal,b.Activated,nil,1)
            else ok=press(b,true) end
            if ok then voteSentAt=os.clock();voteButton=b end
            report("DIFFICULTY INPUT | "..method.." | dispatched="..tostring(ok).." | server selection not yet verified")
        end
        return "CHOICE","Nightmare option visible; waiting for confirmation"
    end
    if #paths>0 then
        resetModeEvidence()
        if os.clock()-modeDiagnosticAt>=5 then modeDiagnosticAt=os.clock();for _,p in ipairs(paths) do report("DIFFICULTY CANDIDATE | "..p) end end
        return "CHOICE","Nightmare candidate not safely identified"
    end
    for _,obj in ipairs({workspace,root or G}) do
        for _,k in ipairs({"Difficulty","CurrentDifficulty","SelectedDifficulty","GameMode"}) do mark(modeValue(obj:GetAttribute(k))) end
    end
    if other then resetModeEvidence();return "OTHER","different or conflicting difficulty shown" end
    if selected then return "CONFIRMED","Nightmare HUD / attribute" end
    if voteSentAt and voteButton and not onVoteScreen(voteButton) and os.clock()-voteSentAt<60 then
        if not voteClosedAt then voteClosedAt=os.clock();report("DIFFICULTY MENU CLOSED | after Nightmare input | awaiting first wave") end
        if game.PlaceId==MATCH_ID and waveNow==1 and os.clock()-voteClosedAt>=.25 then return "VOTE_SENT","Nightmare input dispatched; actual mode unknown" end
    end
    if os.clock()-modeDiagnosticAt>=5 then
        modeDiagnosticAt=os.clock()
        for _,e in ipairs(entries) do report("DIFFICULTY SEEN | "..e.mode.." | "..e.b:GetFullName()) end
        report("DIFFICULTY WAIT | no verified Nightmare choice or current-mode label")
    end
    return "UNKNOWN","difficulty label not verified"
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
    log("LEGACY -> TOILET HQ SOLO | free lift, count 1 before START")
    local lastInfo=0;local cooldown={}
    while P.Parent and game.PlaceId==LEGACY_ID do
        if transitionBusy() then task.wait(.2)
        else
            local H=getRoot();local L=workspace:FindFirstChild("Lifts");local choices={};local currentStart=startButton()
            if H and L then
                for _,l in ipairs(L:GetChildren()) do
                    if norm(l.Name)=="toilethq" and os.clock()>=(cooldown[l] or 0) then
                        local a=l:FindFirstChild("Area",true);local n=count(l)
                        if a and a:IsA("BasePart") then
                            local existing=n==1 and nearArea(H,a)
                            if existing or (not currentStart and n==0) then choices[#choices+1]={l=l,a=a,d=(a.Position-H.Position).Magnitude,existing=not not existing} end
                        end
                    end
                end
            end
            table.sort(choices,function(a,b) return a.d<b.d end)
            local v=choices[1]
            if not v then
                if os.clock()-lastInfo>=5 then lastInfo=os.clock();log("WAIT | free Toilet HQ lift with known count and Area") end
                task.wait(.25)
            elseif H==getRoot() and ((v.existing and count(v.l)==1 and nearArea(H,v.a)) or (not v.existing and count(v.l)==0 and not startButton())) then
                queueNext()
                local original=H.CFrame
                if not v.existing then H.CFrame=v.a.CFrame*CFrame.new(0,2,0) end
                log((v.existing and "ALREADY IN TOILET HQ | " or "ENTER TOILET HQ | ")..v.l:GetFullName())
                local untilAt=os.clock()+30;local clickedAt=nil;local clicks=0;local modeLogAt=-math.huge
                repeat
                    if transitionBusy() then break end
                    local n=count(v.l);local h=getRoot()
                    if not h or h~=H or not v.l.Parent or not v.a.Parent or (n and n>1) then break end
                    if n==1 and nearArea(h,v.a) then
                        local modeState,modeWhy=difficultyStep()
                        local b=startButton()
                        if modeState=="CHOICE" or modeState=="OTHER" then b=nil end
                        if os.clock()-modeLogAt>=5 then modeLogAt=os.clock();log("LOBBY MODE | "..modeState.." | "..modeWhy) end
                        if b and (not clickedAt or (clicks<2 and os.clock()-clickedAt>=8)) and count(v.l)==1 then
                            clicks=clicks+1;clickedAt=os.clock();untilAt=clickedAt+12
                            log("TOILET HQ START | SOLO count=1 | attempt "..clicks.." | mode="..modeState.." (match vote may follow)")
                            press(b,clicks>1)
                        end
                    end
                    task.wait(.10)
                until os.clock()>=untilAt or not P.Parent or game.PlaceId~=LEGACY_ID
                if transitionBusy() then
                    while transitionBusy() and P.Parent and game.PlaceId==LEGACY_ID do task.wait(.2) end
                end
                if not v.existing and game.PlaceId==LEGACY_ID and H==getRoot() and v.a.Parent and nearArea(H,v.a) and count(v.l)~=1 then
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
        log("MATCH | recorded place "..MATCH_ID.." | verify Toilet HQ / Nightmare and saved slots")
        return assert(loadstring(FARM))(queueNext,transitionBusy,difficultyStep,mapCheck,resetModeEvidence)
    end
end,(debug and debug.traceback) or tostring)
c1:Disconnect();c2:Disconnect()
if env.__LegacyNightmareV8Route==key then env.__LegacyNightmareV8Route=nil end
if not ok then warn("[ROUTE] ERROR | "..tostring(err)) end
]========]
return assert(loadstring(BOOT))(FARM,BOOT)
