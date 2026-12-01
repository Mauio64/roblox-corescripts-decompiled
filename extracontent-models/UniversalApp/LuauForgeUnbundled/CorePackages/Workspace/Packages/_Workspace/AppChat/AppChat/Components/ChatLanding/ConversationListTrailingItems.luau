require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/DataHydration/FriendsRequests")
require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")

local ConversationListItemKind = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatLanding/ConversationListItemKind")

return table.freeze({
	sectionHeader = function(p2, p3)
		return {
			id = "trailing:" .. p2,
			kind = ConversationListItemKind.SectionHeader,
			text = p3
		}
	end,
	statusText = function(p2, p3)
		return {
			id = "trailing:" .. p2,
			kind = ConversationListItemKind.StatusText,
			text = p3
		}
	end,
	suggestedUser = function(data)
		return {
			id = `trailing:suggestedUser:{data.userId}`,
			kind = ConversationListItemKind.SuggestedUser,
			userId = data.userId,
			source = data.source,
			request = data.request
		}
	end
})
