local GameInvite = script:FindFirstAncestor("GameInvite")
local parent = GameInvite.Parent

local React = require(parent.React)
local UIBlox = require(parent.UIBlox)
local NotificationsCommon = require(parent.NotificationsCommon)
local LocalizationHelper = NotificationsCommon.LocalizationHelper
local FriendsCommon = require(parent.FriendsCommon)
local useGetPresenceByUserId = FriendsCommon.Hooks.useGetPresenceByUserId

local isInOtherServerOfThisExperience = require(GameInvite.utils.isInOtherServerOfThisExperience)

local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local StandardButtonSize = UIBlox.App.Button.Enum.StandardButtonSize
local getLocalizedStrings = LocalizationHelper.getLocalizedStrings

local v = { skipFetch = true }

local v2 = { join = "Feature.Profile.Action.JoinGame" }

local function GameInviteLegacyJoinButton(props)
	local v3 = useGetPresenceByUserId(props.userId, v)
	local localizedStrings = getLocalizedStrings(v2)

	if isInOtherServerOfThisExperience(v3, props.universeId, props.jobId) then
		return React.createElement(Button, {
			buttonType = ButtonType.Secondary,
			isDisabled = false,
			isLoading = false,
			onActivated = function()
				props.onJoin(props.userId)
			end,
			standardSize = StandardButtonSize.XSmall,
			fitContent = true,
			text = localizedStrings.join,
			layoutOrder = props.layoutOrder
		})
	end

	return nil
end

return GameInviteLegacyJoinButton
