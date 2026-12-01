local function getConversationId(guiObject) -- 1 equivalent call inferred from this helper
	local conversationId = guiObject:GetAttribute("ConversationId")

	if type(conversationId) == "string" then
		return conversationId
	end

	return nil
end

local function isInVisibleWindow(guiObject, folder): boolean
	local guiObject2 = guiObject

	while guiObject2 ~= nil and guiObject2 ~= folder do
		if guiObject2:IsA("GuiObject") and not guiObject2.Visible then
			return false
		end

		guiObject2 = guiObject2.Parent
	end

	if folder.AbsoluteWindowSize.Y <= 0 then
		return true
	end

	local y = folder.AbsolutePosition.Y
	local v = y + folder.AbsoluteWindowSize.Y
	local y2 = guiObject.AbsolutePosition.Y

	return y < y2 + math.max(guiObject.AbsoluteSize.Y, 1) and y2 < v
end

return table.freeze({
	findVisibleRow = function(folder, p: string)
		for _, guiObject in folder:GetDescendants() do
			if
				guiObject:IsA("GuiObject")
				and getConversationId(guiObject) == p -- inferred equivalent call
				and isInVisibleWindow(guiObject, folder)
			then
				return guiObject
			end
		end

		return nil
	end,
	getConversationId = getConversationId,
	mark = function(instance, conversationId: string?)
		instance:SetAttribute("ConversationId", conversationId)
	end,
	onConversationChanged = function(object, callback)
		local conversationIdChangedConnection = object:GetAttributeChangedSignal("ConversationId"):Connect(callback)
		return function()
			conversationIdChangedConnection:Disconnect()
		end
	end
})
