local fFlagAppIaHomeCampaignTabNewBadge = require("@luauforge/bundled/fYV").FFlagAppIaHomeCampaignTabNewBadge
local fFlagAppIaHomeShowCampaignTab = require("@luauforge/bundled/fYV").FFlagAppIaHomeShowCampaignTab

local v5 = {
	Components = { CampaignContentEntryPoint = require("@luauforge/bundled/fYW") },
	Hooks = 0,
	CampaignEligibility = 0,
	Utils = 0
}

local v7 = if fFlagAppIaHomeCampaignTabNewBadge then require("@luauforge/bundled/fZs") else nil
v5.Hooks = { useCampaignTabNewBadge = v7 }

local v8 = if fFlagAppIaHomeShowCampaignTab then require("@luauforge/bundled/fZv") else nil
v5.CampaignEligibility = v8
v5.Utils = {
	getCampaignConfigKey = require("@luauforge/bundled/fZi"),
	getCampaignScreenSize = require("@luauforge/bundled/fZB")
}
return v5
