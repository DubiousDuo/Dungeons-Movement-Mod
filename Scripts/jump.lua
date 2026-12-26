-- Press Space to jump. With stamina on, a jump costs some, and there is no jumping while exhausted.
-- The game has its forward roll on Space: move that to another key in the game's own settings.
local util = require("util")
local hooks = require("hooks")
local stamina = require("stamina")

local HEIGHT = 1300          -- upward speed; bigger goes higher
local COST = 20             -- stamina a jump takes

local KEY = "SpaceBar"
local last, was = 0, false

local function jump(controller, pawn)
    if controller:IsInputCapturedByUI() or controller:IsInputBlockedByUI() then return end
    if os.clock() - last < 0.2 then return end                  -- one press, one jump
    if pawn.CharacterMovement:IsFalling() then return end      -- no jumping off thin air
    local mode = pawn.CharacterMovement.MovementMode
    if mode == 0 or mode == 6 then return end        -- another mod holds you, as in a boat; gliding with the elytra
    if not stamina.spend(COST) then return end
    last = os.clock()
    pawn:LaunchCharacter({ X = 0, Y = 0, Z = HEIGHT }, false, true)
end

-- The key is looked at on the character's own tick, so it works while sprinting or rolling too.
hooks.add("jump", "/Game/Actors/Characters/Player/BP_PlayerCharacter.BP_PlayerCharacter_C:ReceiveTick", function(character)
    local controller, pawn = util.controller(), util.pawn()
    if not controller or not pawn or character:GetAddress() ~= pawn:GetAddress() then return end
    local down = controller:IsInputKeyDown({ KeyName = FName(KEY) })
    if down and not was then jump(controller, pawn) end
    was = down
end)
