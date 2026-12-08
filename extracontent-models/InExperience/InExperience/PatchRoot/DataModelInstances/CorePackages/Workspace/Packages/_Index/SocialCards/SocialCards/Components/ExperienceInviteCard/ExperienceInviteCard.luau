local parent = script.Parent
local socialCards = parent:FindFirstAncestor("SocialCards")
local parent2 = socialCards.Parent

local Localization = require(parent2.Localization)
local React = require(parent2.React)
local Signals = require(parent2.Signals)

local InviteCardView = require(parent.InviteCardView)
local InviteTypes = require(parent.InviteTypes)
local parseExperienceInvite = require(parent.parseExperienceInvite)
local useInviteCardViewModel = require(parent.useInviteCardViewModel)
local useJoinConfirmation = require(parent.useJoinConfirmation)
local FFlagExperienceInviteJoinConfirmation = require(socialCards.Flags.FFlagExperienceInviteJoinConfirmation)

local useLocalization = Localization.Hooks.useLocalization

local function ConnectedInviteCard(props)
	local universeId = props.universeId
	local actorId = props.actorId
	local shareLinkId = props.shareLinkId
	local v = useInviteCardViewModel(React.useMemo(function()
		return (Signals.createSignal({
			universeId = universeId,
			actorId = actorId,
			shareLinkId = shareLinkId
		}))
	end, { universeId, actorId, shareLinkId }), props.conversationId)
	local v2

	if FFlagExperienceInviteJoinConfirmation then
		local v3

		if v.status == InviteTypes.InviteCardStatus.Ready then
			v3 = v.onJoin
		end

		v2 = useJoinConfirmation(v3, props)
	end

	if v2 == nil then
		return React.createElement(InviteCardView, v)
	end

	local clone = table.clone(v)
	clone.onJoin = v2.onJoin
	return React.createElement(React.Fragment, nil, {
		Card = React.createElement(InviteCardView, clone),
		JoinConfirmation = v2.dialog
	})
end

local function UnavailableInviteCard()
	local v = useLocalization({
		unavailable = "Feature.Chat.Label.Unavailable",
		join = "Common.VisitGame.Label.Play"
	})

	local v2 = React.useMemo(function()
		return {
			thumbnail = React.createBinding(""),
			title = React.createBinding(v.unavailable),
			description = React.createBinding("")
		}
	end, { v.unavailable })
	return React.createElement(InviteCardView, {
		status = InviteTypes.InviteCardStatus.Unavailable,
		thumbnail = v2.thumbnail,
		title = v2.title,
		description = v2.description,
		joinText = v.join
	})
end

local function ExperienceInviteCard(p)
	local v = parseExperienceInvite(p)

	if v == nil then
		return React.createElement(UnavailableInviteCard)
	end

	return React.createElement(ConnectedInviteCard, {
		universeId = v.universeId,
		actorId = v.actorId,
		shareLinkId = v.shareLinkId,
		conversationId = p.conversationId
	})
end

return ExperienceInviteCard
