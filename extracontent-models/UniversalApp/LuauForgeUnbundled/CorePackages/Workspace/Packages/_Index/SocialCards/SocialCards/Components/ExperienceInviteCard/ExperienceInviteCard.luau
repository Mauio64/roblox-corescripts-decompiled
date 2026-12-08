local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/Localization")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/React")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/Signals")

local InviteCardView = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/ExperienceInviteCard/InviteCardView")
local InviteTypes = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/ExperienceInviteCard/InviteTypes")
local parseExperienceInvite = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/ExperienceInviteCard/parseExperienceInvite")
local useInviteCardViewModel = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/ExperienceInviteCard/useInviteCardViewModel")
local useJoinConfirmation = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/ExperienceInviteCard/useJoinConfirmation")
local FFlagExperienceInviteJoinConfirmation = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Flags/FFlagExperienceInviteJoinConfirmation")

local useLocalization = Localization.Hooks.useLocalization

local function ConnectedInviteCard(props)
	local universeId = props.universeId
	local actorId = props.actorId
	local shareLinkId = props.shareLinkId
	local v6 = useInviteCardViewModel(React.useMemo(function()
		return (Signals.createSignal({
			universeId = universeId,
			actorId = actorId,
			shareLinkId = shareLinkId
		}))
	end, { universeId, actorId, shareLinkId }), props.conversationId)
	local v7

	if FFlagExperienceInviteJoinConfirmation then
		local v9 = if v6.status == InviteTypes.InviteCardStatus.Ready then v6.onJoin else nil
		v7 = useJoinConfirmation(v9, props)
	end

	if v7 == nil then
		return React.createElement(InviteCardView, v6)
	end

	local clone = table.clone(v6)
	clone.onJoin = v7.onJoin
	return React.createElement(React.Fragment, nil, {
		Card = React.createElement(InviteCardView, clone),
		JoinConfirmation = v7.dialog
	})
end

local function UnavailableInviteCard()
	local v5 = useLocalization({
		unavailable = "Feature.Chat.Label.Unavailable",
		join = "Common.VisitGame.Label.Play"
	})

	local v6 = React.useMemo(function()
		return {
			thumbnail = React.createBinding(""),
			title = React.createBinding(v5.unavailable),
			description = React.createBinding("")
		}
	end, { v5.unavailable })
	return React.createElement(InviteCardView, {
		status = InviteTypes.InviteCardStatus.Unavailable,
		thumbnail = v6.thumbnail,
		title = v6.title,
		description = v6.description,
		joinText = v5.join
	})
end

local function ExperienceInviteCard(p2)
	local v5 = parseExperienceInvite(p2)

	if v5 == nil then
		return React.createElement(UnavailableInviteCard)
	end

	return React.createElement(ConnectedInviteCard, {
		universeId = v5.universeId,
		actorId = v5.actorId,
		shareLinkId = v5.shareLinkId,
		conversationId = p2.conversationId
	})
end

return ExperienceInviteCard
