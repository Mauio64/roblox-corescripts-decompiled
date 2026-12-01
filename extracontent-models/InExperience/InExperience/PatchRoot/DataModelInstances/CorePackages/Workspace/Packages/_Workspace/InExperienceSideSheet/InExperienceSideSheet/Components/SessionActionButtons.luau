local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local parent = InExperienceSideSheet.Parent

local React = require(parent.React)
require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)

local Foundation = require(parent.Foundation)
local View = Foundation.View

local SharedFlags = require(parent.SharedFlags)
local FFlagEnableWhatsNew = SharedFlags.FFlagEnableWhatsNew
local FFlagShowSwitchServerButton = SharedFlags.FFlagShowSwitchServerButton
local PioneerUtils = require(parent.PioneerUtils)
local isPioneerLaunch = PioneerUtils.isPioneerLaunch
local whatsNewAnchor

if FFlagEnableWhatsNew then
	local WhatsNew = require(parent.WhatsNew)
	whatsNewAnchor = WhatsNew.WhatsNewAnchor
else
	whatsNewAnchor = nil
end

local GetSessionActionButtonsStore = require(InExperienceSideSheet.Stores.GetSessionActionButtonsStore)
local Flags = require(InExperienceSideSheet.Flags)
local FFlagPioneerSwitchServerNextToRespawn = Flags.FFlagPioneerSwitchServerNextToRespawn
require(InExperienceSideSheet.Common.Types)

local buildSessionActionButtonLayout = require(InExperienceSideSheet.Utils.buildSessionActionButtonLayout)

local function getSessionActionButtonConfigs(p)
	local sessionActionButtonConfigs = GetSessionActionButtonsStore(p).sessionActionButtonConfigs

	if not (FFlagShowSwitchServerButton or isPioneerLaunch() and FFlagPioneerSwitchServerNextToRespawn) then
		return sessionActionButtonConfigs
	end

	local sessionActionButtonConfigs2 = {}

	for _, sessionActionButtonConfig in sessionActionButtonConfigs do
		if sessionActionButtonConfig.getIsHidden == nil or not sessionActionButtonConfig.getIsHidden(p) then
			table.insert(sessionActionButtonConfigs2, sessionActionButtonConfig)
		end
	end

	return sessionActionButtonConfigs2
end

local function SessionActionButtons(p)
	local v = SignalsReact.useSignalState(getSessionActionButtonConfigs)
	local v2

	if FFlagShowSwitchServerButton or not isPioneerLaunch() or FFlagPioneerSwitchServerNextToRespawn then
		v2 = v
	else
		v2 = {}

		for _, v3 in v do
			if v3.getIsHidden == nil or not v3.getIsHidden() then
				table.insert(v2, v3)
			end
		end
	end

	local sessionActionButtonLayout = buildSessionActionButtonLayout(v2)

	local element = React.createElement(
		View,
		{ tag = "col gap-small size-full-0 auto-y", LayoutOrder = p.layoutOrder },
		sessionActionButtonLayout
	)

	if FFlagEnableWhatsNew then
		return React.createElement(whatsNewAnchor, {
			anchorId = "LeaveRespawn",
			LayoutOrder = p.layoutOrder
		}, {
			SessionActions = element
		})
	end

	return element
end

return React.memo(SessionActionButtons)
