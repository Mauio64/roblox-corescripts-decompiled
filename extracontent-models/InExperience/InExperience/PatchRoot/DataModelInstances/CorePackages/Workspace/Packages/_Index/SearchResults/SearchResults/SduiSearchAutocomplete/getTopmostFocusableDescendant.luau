local function getTopmostFocusableDescendant(folder)
	local topmostFocusableDescendant = nil

	for _, guiObject in folder:GetDescendants() do
		if not (guiObject:IsA("GuiObject") and guiObject.Selectable and guiObject.Visible) then
			continue
		end

		local v

		if
			topmostFocusableDescendant == nil
			or guiObject.AbsolutePosition.Y < topmostFocusableDescendant.AbsolutePosition.Y
		then
			v = true
		elseif guiObject.AbsolutePosition.Y == topmostFocusableDescendant.AbsolutePosition.Y then
			v = guiObject.AbsolutePosition.X < topmostFocusableDescendant.AbsolutePosition.X
		else
			v = false
		end

		if v then
			topmostFocusableDescendant = guiObject
		end
	end

	return topmostFocusableDescendant
end

return getTopmostFocusableDescendant
