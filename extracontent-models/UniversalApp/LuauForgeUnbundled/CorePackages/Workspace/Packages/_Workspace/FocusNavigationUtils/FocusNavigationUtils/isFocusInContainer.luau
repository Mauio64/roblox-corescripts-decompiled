local GuiService = game:GetService("GuiService")

local function isFocusInContainer(ancestor)
	local selectedCoreObject = GuiService.SelectedCoreObject

	if ancestor and selectedCoreObject then
		return (selectedCoreObject == ancestor or selectedCoreObject:IsDescendantOf(ancestor))
			and selectedCoreObject:FindFirstAncestorOfClass("CoreGui") ~= nil
	end

	return false
end

return isFocusInContainer
