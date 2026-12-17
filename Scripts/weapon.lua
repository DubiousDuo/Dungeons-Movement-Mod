-- Movement speed by the melee weapon you carry: slow, heavy ones hold you back, quick ones let you go faster.
local util = require("util")

local weapon = {}

local ON = true                             -- false: weapons leave your speed alone
local SLOW, FAST = 0.90, 1.05               -- your speed with a slow weapon, and with a quick one
local SLOW_UP_TO, FAST_FROM = 0.4, 0.8      -- where those begin, as a share of the top attack speed score
local MELEE = 14                            -- ESlotType::MeleeWeapon
local ATTACK_SPEED = 2                      -- EItemStats::AttackSpeed

local function valid(object)
    return object ~= nil and object:IsValid()
end

-- The game's own attack speed score for an item, and the most there is. Nothing if it does not say.
local function speedScore(pawn, id)
    local stats = StaticFindObject("/Script/Dungeons.Default__ItemStatsUtil")
    if not valid(stats) then return end
    local score, most
    local function look(element)
        local entry = element
        pcall(function() entry = element:get() end)
        if entry.ItemStatsID == ATTACK_SPEED then
            score, most = entry.ScoreInt, entry.ScoreMax
            if score == 0 then score = entry.ScoreFloat end
        end
    end
    local list = stats:GetItemStats(pawn, id)
    if type(list) == "table" then
        for _, element in ipairs(list) do look(element) end
    else
        list:ForEach(function(_, element) look(element) end)
    end
    if most and most > 0 then return score, most end
end

local last = { factor = 1 }

-- What to multiply your speed by.
function weapon.factor(pawn)
    if not ON then return 1 end
    local slot = pawn:GetItemSlotOfType(MELEE, 0)
    local item = valid(slot) and slot.Instance
    if not item or not item:IsValid() then return 1 end
    local name = item:GetFullName()
    if name == last.name then return last.factor end
    last.name, last.factor = name, 1        -- set first, so something that fails is not tried again every second

    local id = item:GetItemId()
    local called, big, score, most = "?", false, nil, nil
    pcall(function() called = id.SerializedId:ToString() end)
    pcall(function() big = item:ItemIsBigWeapon() end)
    local ok, problem = pcall(function() score, most = speedScore(pawn, id) end)
    if not ok then util.say("weapon: no stats: " .. tostring(problem)) end

    if score then
        local share = score / most
        if share <= SLOW_UP_TO then last.factor = SLOW
        elseif share >= FAST_FROM then last.factor = FAST end
    elseif big then
        last.factor = SLOW                  -- no score to go by, but the game still calls it big
    end
    util.say(string.format("weapon: %s, attack speed %s of %s, big %s: movement x%.2f", called, tostring(score),
        tostring(most), tostring(big), last.factor))
    return last.factor
end

return weapon
