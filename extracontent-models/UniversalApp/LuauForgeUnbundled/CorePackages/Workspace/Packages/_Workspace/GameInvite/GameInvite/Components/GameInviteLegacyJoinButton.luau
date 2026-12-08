local React = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/React")
local UIBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/UIBlox")
local localizationHelper = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/NotificationsCommon").LocalizationHelper
local useGetPresenceByUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/FriendsCommon").Hooks.useGetPresenceByUserId

local isInOtherServerOfThisExperience = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/utils/isInOtherServerOfThisExperience")

local button = UIBlox.App.Button.Button
local buttonType = UIBlox.App.Button.Enum.ButtonType
local standardButtonSize = UIBlox.App.Button.Enum.StandardButtonSize
local getLocalizedStrings = localizationHelper.getLocalizedStrings

local v5 = { skipFetch = true }

local v6 = { join = "Feature.Profile.Action.JoinGame" }

local function GameInviteLegacyJoinButton(props)
	local v7 = useGetPresenceByUserId(props.userId, v5)
	local localizedStrings = getLocalizedStrings(v6)

	if isInOtherServerOfThisExperience(v7, props.universeId, props.jobId) then
		return React.createElement(button, {
			buttonType = buttonType.Secondary,
			isDisabled = false,
			isLoading = false,
			onActivated = function()
				props.onJoin(props.userId)
			end,
			standardSize = standardButtonSize.XSmall,
			fitContent = true,
			text = localizedStrings.join,
			layoutOrder = props.layoutOrder
		})
	end

	return nil
end

return GameInviteLegacyJoinButton
