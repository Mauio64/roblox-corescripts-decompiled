local parent = script:FindFirstAncestor("AppChat").Parent

require(parent.DataHydration.FriendsRequests)
require(parent.React)

local ConversationListItemKind = require(script.Parent.ConversationListItemKind)

return table.freeze({
	sectionHeader = function(p: string, text: string)
		return {
			id = "trailing:" .. p,
			kind = ConversationListItemKind.SectionHeader,
			text = text
		}
	end,
	statusText = function(p: string, text: string)
		return {
			id = "trailing:" .. p,
			kind = ConversationListItemKind.StatusText,
			text = text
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
	end,
	suggestedUserPlaceholder = function(p: number)
		return {
			id = `trailing:suggestedUserPlaceholder:{p}`,
			kind = ConversationListItemKind.SuggestedUserPlaceholder
		}
	end
})
