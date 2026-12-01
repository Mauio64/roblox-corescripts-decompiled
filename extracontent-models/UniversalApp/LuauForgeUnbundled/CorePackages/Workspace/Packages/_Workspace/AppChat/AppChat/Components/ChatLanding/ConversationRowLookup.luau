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
	local v5 = y + folder.AbsoluteWindowSize.Y
	local y2 = guiObject.AbsolutePosition.Y

	return y < y2 + math.max(guiObject.AbsoluteSize.Y, 1) and y2 < v5
end

return table.freeze({
	findVisibleRow = function(folder, p2)
		for i, guiObject in folder:GetDescendants() do
			if not guiObject:IsA("GuiObject") then
				continue
			end

			local conversationId = guiObject:GetAttribute("ConversationId")

			if type(conversationId) ~= "string" then
				conversationId = nil
			end

			if conversationId == p2 and isInVisibleWindow(guiObject, folder) then
				return guiObject
			end
		end

		return nil
	end,
	getConversationId = function(instance)
		local conversationId = instance:GetAttribute("ConversationId")

		if type(conversationId) == "string" then
			return conversationId
		end

		return nil
	end,
	mark = function(instance, conversationId)
		instance:SetAttribute("ConversationId", conversationId)
	end,
	onConversationChanged = function(object, p2)
		local conversationIdChangedConnection = object:GetAttributeChangedSignal("ConversationId"):Connect(p2)
		return function()
			conversationIdChangedConnection:Disconnect()
		end
	end
})
