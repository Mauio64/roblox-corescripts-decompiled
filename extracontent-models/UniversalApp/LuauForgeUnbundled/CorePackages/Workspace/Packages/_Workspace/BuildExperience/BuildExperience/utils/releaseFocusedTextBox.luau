local UserInputService = game:GetService("UserInputService")

local function releaseFocusedTextBox()
	local focusedTextBox = UserInputService:GetFocusedTextBox()

	if focusedTextBox ~= nil then
		focusedTextBox:ReleaseFocus()
	end
end

return releaseFocusedTextBox
