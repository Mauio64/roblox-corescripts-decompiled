require(script.Parent.ChatParticipantView)
local useChatOverflowMenu = require(script.Parent.Parent.useChatOverflowMenu)
local escapeRichText = require(script.Parent.Parent.escapeRichText)

local function useChatParticipantViewModel(data)
	local menu = useChatOverflowMenu(data.overflowActions)
	local icon

	if data.iconType == "user" then
		icon = { iconType = "user", iconTargetId = data.iconTargetId }
	else
		icon = { iconType = "role", iconText = data.iconText }
	end

	return {
		title = data.title,
		titlePill = data.titlePill and {
			label = escapeRichText(data.titlePill.label),
			variant = data.titlePill.variant
		} or nil,
		description = data.description,
		icon = icon,
		ctaButton = data.ctaButton,
		menu = menu,
		LayoutOrder = data.LayoutOrder,
		testId = data.testId or "--groups-chat-participant"
	}
end

return useChatParticipantViewModel
