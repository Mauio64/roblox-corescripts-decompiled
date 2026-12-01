local parent = script:FindFirstAncestor("ReactionsUserList").Parent

local React = require(parent.React)
local Reactions = require(parent.Reactions)
local UserList = require(parent.UserList)

local Reaction = Reactions.Reaction
local ReactionSize = Reactions.Enums.ReactionSize
local VerticalUserList = UserList.VerticalUserList.VerticalUserList
local EntityType = UserList.Enums.EntityType

local configs = { showPresence = false, showSubtitle = false }

local function ReactionsUserList(props)
	local localUserId = props.localUserId

	local entities, v = React.useMemo(function()
		local reactionTypesByUserId = {}
		local result = {}
		local v = nil

		for _, userReaction in props.userReactions do
			local userId = userReaction.userId

			if reactionTypesByUserId[userId] ~= nil then
				continue
			end

			reactionTypesByUserId[userId] = userReaction.reactionType
			local v2 = { id = userId, type = EntityType.User }

			if userId == localUserId then
				v = v2
			else
				table.insert(result, v2)
			end
		end

		if v then
			table.insert(result, 1, v)
		end

		return result, reactionTypesByUserId
	end, { props.userReactions, localUserId })

	local renderRow = React.useCallback(function(callback, p)
		local v2 = p.id == localUserId
		return callback({
			trailingContent = React.createElement(Reaction, {
				reactionType = v[p.id],
				size = ReactionSize.Medium
			}),
			contextualInfo = v2 and { text = props.tapToRemoveText } or nil,
			onRowActivated = v2 and function()
				props.onRemoveReaction()
			end or nil
		})
	end, { v, localUserId, props.tapToRemoveText, props.onRemoveReaction })

	local onRowSelected = React.useCallback(function(p: string)
		if props.onUserSelected then
			props.onUserSelected(p)
		end
	end, { props.onUserSelected })

	if #entities == 0 then
		return nil
	end

	return React.createElement(VerticalUserList, {
		entities = entities,
		renderRow = renderRow,
		onRowSelected = onRowSelected,
		configs = configs,
		isScrollEnabled = props.isScrollEnabled,
		layoutOrder = props.layoutOrder
	})
end

return ReactionsUserList
