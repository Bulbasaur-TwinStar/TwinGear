local _, TG = ...

TG.WORLD_BOSSES = {
    { name = "Sha of Anger", q = 32099 }, { name = "Galleon", q = 32098 },
    { name = "Nalak", q = 32518 }, { name = "Oondasta", q = 32519 },
    { name = "Celestials", q = 33117 }, { name = "Ordos", q = 33118 }
}

TG.CURRENCIES = {
    { id = 777, short = "Timeless Coin" }, { id = 396, short = "Valor" },
    { id = 395, short = "Justice" }, { id = 776, short = "Warforged Seal" }, { id = 738, short = "Lesser Charm" }
}

TG.LEGENDARY_CLOAKS, TG.EPIC_CLOAKS, TG.SET_LOOKUP = {}, {}, {}
for _, id in ipairs({ 102245, 102246, 102247, 102248, 102249, 102250 }) do TG.LEGENDARY_CLOAKS[id] = true end
for _, id in ipairs({ 98146, 98147, 98148, 98149, 98150, 98335 }) do TG.EPIC_CLOAKS[id] = true end

TG.TIER_SETS = {
    T14 = {
        -- Death Knight
        85314,85315,85316,85317,85318, 85319,85320,85321,85322,85323,
        86654,86655,86656,86657,86658, 86659,86660,86661,86662,86663,
        86913,86914,86915,86916,86917, 86918,86919,86920,86921,86922,
        -- Druid
        85299,85300,85301,85302,85303, 85304,85305,85306,85307,85308,
        85309,85310,85311,85312,85313, 85354,85355,85356,85357,85358,
        86639,86640,86641,86642,86643, 86644,86645,86646,86647,86648,
        86649,86650,86651,86652,86653, 86694,86695,86696,86697,86698,
        86923,86924,86925,86926,86927, 86928,86929,86930,86931,86932,
        86933,86934,86935,86936,86937, 87187,87188,87189,87190,87191,
        -- Hunter
        85294,85295,85296,85297,85298, 86634,86635,86636,86637,86638,
        86938,86939,86940,86941,86942,
        -- Mage
        85289,85290,85291,85292,85293, 86629,86630,86631,86632,86633,
        86943,86944,86945,86946,86947,
        -- Monk
        85384,85385,85386,85387,85388, 85389,85390,85391,85392,85393,
        85394,85395,85396,85397,85398, 86724,86725,86726,86727,86728,
        86729,86730,86731,86732,86733, 86734,86735,86736,86737,86738,
        87084,87085,87086,87087,87088, 87089,87090,87091,87092,87093,
        87094,87095,87096,87097,87098,
        -- Paladin
        85324,85325,85326,85327,85328, 85329,85330,85331,85332,85333,
        85334,85335,85336,85337,85338, 86664,86665,86666,86667,86668,
        86669,86670,86671,86672,86673, 86674,86675,86676,86677,86678,
        86948,86949,86950,86951,86952, 86953,86954,86955,86956,86957,
        86958,86959,86960,86961,86962,
        -- Priest
        85359,85360,85361,85362,85363, 85364,85365,85366,85367,85368,
        86699,86700,86701,86702,86703, 86704,86705,86706,86707,86708,
        87119,87120,87121,87122,87123, 87124,87125,87126,87127,87128,
        -- Rogue
        85284,85285,85286,85287,85288, 86624,86625,86626,86627,86628,
        86963,86964,86965,86966,86967,
        -- Shaman
        85339,85340,85341,85342,85343, 85344,85345,85346,85347,85348,
        85349,85350,85351,85352,85353, 86679,86680,86681,86682,86683,
        86684,86685,86686,86687,86688, 86689,86690,86691,86692,86693,
        87129,87130,87131,87132,87133, 87134,87135,87136,87137,87138,
        87139,87140,87141,87142,87143,
        -- Warlock
        85369,85370,85371,85372,85373, 86709,86710,86711,86712,86713,
        87182,87183,87184,87185,87186,
        -- Warrior
        85374,85375,85376,85377,85378, 85379,85380,85381,85382,85383,
        86714,86715,86716,86717,86718, 86719,86720,86721,86722,86723,
        87192,87193,87194,87195,87196, 87197,87198,87199,87200,87201,
    },
    T15 = {
        -- Death Knight
        95225,95226,95227,95228,95229, 95230,95231,95232,95233,95234,
        95825,95826,95827,95828,95829, 95830,95831,95832,95833,95834,
        96569,96570,96571,96572,96573, 96574,96575,96576,96577,96578,
        -- Druid
        95235,95236,95237,95238,95239, 95240,95241,95242,95243,95244,
        95245,95246,95247,95248,95249, 95250,95251,95252,95253,95254,
        95835,95836,95837,95838,95839, 95840,95841,95842,95843,95844,
        95845,95846,95847,95848,95849, 95850,95851,95852,95853,95854,
        96579,96580,96581,96582,96583, 96584,96585,96586,96587,96588,
        96589,96590,96591,96592,96593, 96594,96595,96596,96597,96598,
        -- Hunter
        95255,95256,95257,95258,95259, 95855,95856,95857,95858,95859,
        96599,96600,96601,96602,96603,
        -- Mage
        95260,95261,95262,95263,95264, 95860,95861,95862,95863,95864,
        96604,96605,96606,96607,96608,
        -- Monk
        95265,95266,95267,95268,95269, 95270,95271,95272,95273,95274,
        95275,95276,95277,95278,95279, 95865,95866,95867,95868,95869,
        95870,95871,95872,95873,95874, 95875,95876,95877,95878,95879,
        96609,96610,96611,96612,96613, 96614,96615,96616,96617,96618,
        96619,96620,96621,96622,96623,
        -- Paladin
        95280,95281,95282,95283,95284, 95285,95286,95287,95288,95289,
        95290,95291,95292,95293,95294, 95880,95881,95882,95883,95884,
        95885,95886,95887,95888,95889, 95890,95891,95892,95893,95894,
        96624,96625,96626,96627,96628, 96629,96630,96631,96632,96633,
        96634,96635,96636,96637,96638,
        -- Priest
        95295,95296,95297,95298,95299, 95300,95301,95302,95303,95304,
        95895,95896,95897,95898,95899, 95900,95901,95902,95903,95904,
        96639,96640,96641,96642,96643, 96644,96645,96646,96647,96648,
        -- Rogue
        95305,95306,95307,95308,95309, 95905,95906,95907,95908,95909,
        96649,96650,96651,96652,96653,
        -- Shaman
        95310,95311,95312,95313,95314, 95315,95316,95317,95318,95319,
        95320,95321,95322,95323,95324, 95910,95911,95912,95913,95914,
        95915,95916,95917,95918,95919, 95920,95921,95922,95923,95924,
        96654,96655,96656,96657,96658, 96659,96660,96661,96662,96663,
        96664,96665,96666,96667,96668,
        -- Warlock
        95325,95326,95327,95328,95329, 95925,95926,95927,95928,95929,
        96669,96670,96671,96672,96673,
        -- Warrior
        95330,95331,95332,95333,95334, 95335,95336,95337,95338,95339,
        95930,95931,95932,95933,95934, 95935,95936,95937,95938,95939,
        96674,96675,96676,96677,96678, 96679,96680,96681,96682,96683,
    },
    T16 = {
        -- Death Knight
        99006,99007,99008,99009,99010, 99011,99012,99013,99014,99015,
        99144,99145,99146,99147,99148, 99149,99150,99151,99152,99153,
        99357,99358,99359,99360,99361, 99362,99363,99364,99365,99366,
        99668,99669,99670,99671,99672, 99673,99674,99675,99676,99677,
        -- Druid
        99016,99017,99018,99019,99020, 99021,99022,99023,99024,99025,
        99026,99027,99028,99029,99030, 99031,99032,99033,99034,99035,
        99154,99155,99156,99157,99158, 99159,99160,99161,99162,99163,
        99164,99165,99166,99167,99168, 99169,99170,99171,99172,99173,
        99367,99368,99369,99370,99371, 99372,99373,99374,99375,99376,
        99377,99378,99379,99380,99381, 99382,99383,99384,99385,99386,
        99678,99679,99680,99681,99682, 99683,99684,99685,99686,99687,
        99688,99689,99690,99691,99692, 99693,99694,99695,99696,99697,
        -- Hunter
        99036,99037,99038,99039,99040, 99174,99175,99176,99177,99178,
        99387,99388,99389,99390,99391, 99698,99699,99700,99701,99702,
        -- Mage
        99041,99042,99043,99044,99045, 99179,99180,99181,99182,99183,
        99392,99393,99394,99395,99396, 99703,99704,99705,99706,99707,
        -- Monk
        99046,99047,99048,99049,99050, 99051,99052,99053,99054,99055,
        99056,99057,99058,99059,99060, 99184,99185,99186,99187,99188,
        99189,99190,99191,99192,99193, 99194,99195,99196,99197,99198,
        99397,99398,99399,99400,99401, 99402,99403,99404,99405,99406,
        99407,99408,99409,99410,99411, 99708,99709,99710,99711,99712,
        99713,99714,99715,99716,99717, 99718,99719,99720,99721,99722,
        -- Paladin
        99061,99062,99063,99064,99065, 99066,99067,99068,99069,99070,
        99071,99072,99073,99074,99075, 99199,99200,99201,99202,99203,
        99204,99205,99206,99207,99208, 99209,99210,99211,99212,99213,
        99412,99413,99414,99415,99416, 99417,99418,99419,99420,99421,
        99422,99423,99424,99425,99426, 99723,99724,99725,99726,99727,
        99728,99729,99730,99731,99732, 99733,99734,99735,99736,99737,
        -- Priest
        99076,99077,99078,99079,99080, 99081,99082,99083,99084,99085,
        99214,99215,99216,99217,99218, 99219,99220,99221,99222,99223,
        99427,99428,99429,99430,99431, 99432,99433,99434,99435,99436,
        99738,99739,99740,99741,99742, 99743,99744,99745,99746,99747,
        -- Rogue
        99086,99087,99088,99089,99090, 99224,99225,99226,99227,99228,
        99437,99438,99439,99440,99441, 99748,99749,99750,99751,99752,
        -- Shaman
        99091,99092,99093,99094,99095, 99096,99097,99098,99099,99100,
        99101,99102,99103,99104,99105, 99229,99230,99231,99232,99233,
        99234,99235,99236,99237,99238, 99239,99240,99241,99242,99243,
        99442,99443,99444,99445,99446, 99447,99448,99449,99450,99451,
        99452,99453,99454,99455,99456, 99753,99754,99755,99756,99757,
        99758,99759,99760,99761,99762, 99763,99764,99765,99766,99767,
        -- Warlock
        99106,99107,99108,99109,99110, 99244,99245,99246,99247,99248,
        99457,99458,99459,99460,99461, 99768,99769,99770,99771,99772,
        -- Warrior
        99111,99112,99113,99114,99115, 99116,99117,99118,99119,99120,
        99249,99250,99251,99252,99253, 99254,99255,99256,99257,99258,
        99462,99463,99464,99465,99466, 99467,99468,99469,99470,99471,
        99773,99774,99775,99776,99777, 99778,99779,99780,99781,99782,
    }
}
for tier, ids in pairs(TG.TIER_SETS) do for _, id in ipairs(ids) do TG.SET_LOOKUP[id] = tier end end

local DAILY_PROF_CDS = {
    { spell = 114780, tag = "Liv.Steel" },
    { spell = 143011, tag = "Cel.Cloth" },
    { spell = 125557, tag = "Imp.Silk" },
    { spell = 139176, tag = "Jard's" },
    { spell = 143255, tag = "Bal.Tril" },
    { spell = 138646, tag = "Light.Steel" },
    { spell = 140050, tag = "JC Heart" },
    { spell = 112996, tag = "Wisdom" },
    { spell = 116499, tag = "Sha Cryst" },
    { spell = 142976, tag = "LW Hide" },
}

function TG:GetReadyDailyCooldowns()
    local ready = {}
    for _, cd in ipairs(DAILY_PROF_CDS) do
        if (IsPlayerSpell and IsPlayerSpell(cd.spell)) or IsSpellKnown(cd.spell) then
            local start, duration = GetSpellCooldown(cd.spell)
            if not start or start == 0 or duration <= 1.5 then
                table.insert(ready, cd.tag)
            end
        end
    end
    return ready
end

function TG:GetMyWorldBosses()
    local res = {}
    for _, wb in ipairs(TG.WORLD_BOSSES) do
        table.insert(res, { name = wb.name, killed = IsQuestFlaggedCompleted(wb.q) and true or false })
    end
    return res
end

function TG:GetMyCurrencies()
    local res = {}
    for _, c in ipairs(TG.CURRENCIES) do
        local n, a, _, wk, wkMax = GetCurrencyInfo(c.id)
        table.insert(res, {
            id = c.id,
            label = (n and n ~= "" and n) or c.short,
            amount = a or 0,
            wk = wk or 0,
            wkMax = wkMax or 0
        })
    end
    return res
end

function TG:SaveCurrentAlt(d)
    if not d or not d.isSelf then return end
    TwinGearDB = TwinGearDB or {}; TwinGearDB.alts = TwinGearDB.alts or {}
    local p1, p2 = GetProfessions()
    local pr = {}
    for _, idx in ipairs({p1, p2}) do
        if idx then
            local n, _, r, m = GetProfessionInfo(idx)
            if n then table.insert(pr, { name = n, skill = r .. "/" .. m }) end
        end
    end
    local si = GetSpecialization()
    local specName = si and select(2, GetSpecializationInfo(si)) or ""
    local className, classToken = UnitClass("player")
    local lvl = UnitLevel("player") or 90
    local soo = (lvl < 90) and "Lvl <90" or "SoO 0/14"
    if lvl >= 90 then
        local bestKilled, bestDiff = 0, ""
        if GetNumSavedInstances then
            for idx = 1, GetNumSavedInstances() do
                local instName, _, reset, diff, locked, _, _, isRaid, _, diffName, _, encProg = GetSavedInstanceInfo(idx)
                if isRaid and locked and (reset or 0) > 0 and instName and string.find(instName, "Orgrimmar", 1, true) then
                    local killed = encProg or 0
                    if killed >= bestKilled then
                        bestKilled = killed
                        bestDiff = (diff == 5 or diff == 6 or (diffName and string.find(diffName, "Heroic", 1, true))) and " HC" or ""
                    end
                end
            end
        end
        if GetLFGDungeonNumEncounters then
            local lfrKilled, flexKilled = 0, 0
            local sooWings = { [716]=true, [717]=true, [724]=true, [725]=true }
            local flexWings = { [726]=true, [728]=true, [729]=true, [730]=true }
            if GetNumRFDungeons and GetRFDungeonInfo then
                for i = 1, GetNumRFDungeons() do
                    local id = GetRFDungeonInfo(i)
                    if id and sooWings[id] then
                        local _, k = GetLFGDungeonNumEncounters(id)
                        lfrKilled = lfrKilled + (k or 0)
                    end
                end
            end
            if GetNumFlexRaidDungeons and GetFlexRaidDungeonInfo then
                for i = 1, GetNumFlexRaidDungeons() do
                    local id = GetFlexRaidDungeonInfo(i)
                    if id and flexWings[id] then
                        local _, k = GetLFGDungeonNumEncounters(id)
                        flexKilled = flexKilled + (k or 0)
                    end
                end
            end
            if flexKilled == 0 then
                for id in pairs(flexWings) do
                    local _, k = GetLFGDungeonNumEncounters(id)
                    flexKilled = flexKilled + (k or 0)
                end
            end
            if flexKilled > bestKilled then bestKilled = flexKilled; bestDiff = " Flex" end
            if lfrKilled > bestKilled then bestKilled = lfrKilled; bestDiff = " LFR" end
        end
        soo = string.format("SoO %d/14%s", bestKilled, bestDiff)
    end
    local key = (UnitName("player") or "Unknown") .. "-" .. (GetRealmName() or "TwinStar")
    local prevAlt = TwinGearDB.alts[key]
    if #pr == 0 and prevAlt and prevAlt.profs and #prevAlt.profs > 0 then pr = prevAlt.profs end
    TwinGearDB.alts[key] = {
        name = UnitName("player"), realm = GetRealmName(), classToken = classToken,
        spec = (specName ~= "" and (specName .. " ") or "") .. (className or ""), level = UnitLevel("player") or 90,
        ilvl = d.ilvl or 0, wb = TG:GetMyWorldBosses(), profs = pr, raid = soo,
        cds = TG:GetReadyDailyCooldowns(), seals = select(2, GetCurrencyInfo(776)) or 0
    }
end

function TG:GetWeeklyExtras()
    local sealDone = (IsQuestFlaggedCompleted(33133) or IsQuestFlaggedCompleted(33134)) and true or false
    local ordosDone = IsQuestFlaggedCompleted(33118) and true or false
    local hasLegCloak = false
    local backLink = GetInventoryItemLink("player", 15)
    if backLink then
        local id = tonumber(string.match(backLink, "item:(%d+)"))
        if id and TG.LEGENDARY_CLOAKS and TG.LEGENDARY_CLOAKS[id] then hasLegCloak = true end
    end
    return sealDone, ordosDone, hasLegCloak
end

SLASH_TGCLEARALTS1 = "/tgclearalts"
SlashCmdList["TGCLEARALTS"] = function()
    if TwinGearDB then TwinGearDB.alts = {} end
    DEFAULT_CHAT_FRAME:AddMessage("|cffffd100Twin|r|cff00ff00Gear|r v2.2.7: Account alts list cleared.")
    if TG.RefreshPage4 then TG:RefreshPage4() end
end
