local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ReactionsUserList/React")
local Reactions = require("@game/CorePackages/Workspace/Packages/_Workspace/ReactionsUserList/Reactions")
local UserList = require("@game/CorePackages/Workspace/Packages/_Workspace/ReactionsUserList/UserList")

local reaction = Reactions.Reaction
local reactionSize = Reactions.Enums.ReactionSize
local verticalUserList = UserList.VerticalUserList.VerticalUserList
local entityType = UserList.Enums.EntityType

local v5 = { showPresence = false, showSubtitle = false }

local function ReactionsUserList(props)
	local localUserId = props.localUserId

	local v6, v7 = React.useMemo(function()
		local reactionTypesByUserId = {}
		local result = {}
		local v8 = nil

		for k, userReaction in props.userReactions do
			local userId = userReaction.userId

			if reactionTypesByUserId[userId] ~= nil then
				continue
			end

			reactionTypesByUserId[userId] = userReaction.reactionType
			local v9 = { id = userId, type = entityType.User }

			if userId == localUserId then
				v8 = v9
			else
				table.insert(result, v9)
			end
		end

		if v8 then
			table.insert(result, 1, v8)
		end

		return result, reactionTypesByUserId
	end, { props.userReactions, localUserId })

	local v8 = React.useCallback(function(callback, p2)
		local v9 = p2.id == localUserId
		return callback({
			trailingContent = React.createElement(reaction, {
				reactionType = v7[p2.id],
				size = reactionSize.Medium
			}),
			contextualInfo = v9 and { text = props.tapToRemoveText } or nil,
			onRowActivated = v9 and function()
				props.onRemoveReaction()
			end or nil
		})
	end, { v7, localUserId, props.tapToRemoveText, props.onRemoveReaction })

	local v9 = React.useCallback(function(p2)
		if props.onUserSelected then
			props.onUserSelected(p2)
		end
	end, { props.onUserSelected })

	if #v6 == 0 then
		return nil
	end

	return React.createElement(verticalUserList, {
		entities = v6,
		renderRow = v8,
		onRowSelected = v9,
		configs = v5,
		isScrollEnabled = props.isScrollEnabled,
		layoutOrder = props.layoutOrder
	})
end

return ReactionsUserList
