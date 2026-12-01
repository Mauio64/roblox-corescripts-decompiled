local fFlagAppIaHomeCampaignTabNewBadge = require("@luauforge/bundled/fTi").FFlagAppIaHomeCampaignTabNewBadge
local fFlagAppIaHomeShowCampaignTab = require("@luauforge/bundled/fTi").FFlagAppIaHomeShowCampaignTab

local v5 = {
	Components = { CampaignContentEntryPoint = require("@luauforge/bundled/fTj") },
	Hooks = 0,
	CampaignEligibility = 0,
	Utils = 0
}

local v7 = if fFlagAppIaHomeCampaignTabNewBadge then require("@luauforge/bundled/fTF") else nil
v5.Hooks = { useCampaignTabNewBadge = v7 }

local v8 = if fFlagAppIaHomeShowCampaignTab then require("@luauforge/bundled/fTI") else nil
v5.CampaignEligibility = v8
v5.Utils = {
	getCampaignConfigKey = require("@luauforge/bundled/fTv"),
	getCampaignScreenSize = require("@luauforge/bundled/fTN")
}
return v5
