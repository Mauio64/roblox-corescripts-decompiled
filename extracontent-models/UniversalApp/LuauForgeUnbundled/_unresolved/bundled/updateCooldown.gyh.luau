local updatePromptAssignment = require("@luauforge/bundled/gyg").Thunks.UpdatePromptAssignment
local promptType = require("@luauforge/bundled/gyg").Enum.PromptType
local promptAssignmentAction = require("@luauforge/bundled/gyg").Enum.PromptAssignmentAction
local HttpService = game:GetService("HttpService")
local logger = require("@luauforge/bundled/gya").Logger

local function updateCooldown(p2, callback)
	return callback(updatePromptAssignment(
		p2,
		promptType.PasskeyUpsell,
		promptAssignmentAction.DismissPrompt
	)):catch(function(p3)
		logger:debug("Error updating passkey upsell prompt cooldown {}", HttpService:JSONEncode(p3))
	end)
end

return updateCooldown
