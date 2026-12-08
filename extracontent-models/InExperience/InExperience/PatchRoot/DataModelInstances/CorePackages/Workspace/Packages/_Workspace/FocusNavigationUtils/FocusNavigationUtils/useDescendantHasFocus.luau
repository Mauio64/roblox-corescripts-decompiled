local GuiService = game:GetService("GuiService")
local parent = script:FindFirstAncestor("FocusNavigationUtils").Parent
local React = require(parent.React)
local isFocusInContainer = require(script.Parent.isFocusInContainer)

local function useDescendantHasFocus(p)
	local focusInContainer = isFocusInContainer(p)
	local state, setState = React.useState(focusInContainer)

	React.useEffect(function()
		local selectedCoreObjectChangedConnection = nil
		local ancestryChangedConnection = nil

		if p then
			setState(isFocusInContainer(p))
			selectedCoreObjectChangedConnection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(function()
				if ancestryChangedConnection then
					ancestryChangedConnection:Disconnect()
				end

				local focusInContainer2 = isFocusInContainer(p)
				local selectedCoreObject = GuiService.SelectedCoreObject

				if focusInContainer2 and selectedCoreObject then
					ancestryChangedConnection = selectedCoreObject.AncestryChanged:Connect(function()
						if selectedCoreObject:FindFirstAncestorOfClass("CoreGui") == nil then
							ancestryChangedConnection:Disconnect()
							setState(isFocusInContainer(p))
						end
					end)
				end

				setState(focusInContainer2)
			end)
		else
			setState(false)
		end

		return function()
			if selectedCoreObjectChangedConnection then
				selectedCoreObjectChangedConnection:Disconnect()
			end

			if ancestryChangedConnection then
				ancestryChangedConnection:Disconnect()
			end
		end
	end, { p })

	return state
end

return useDescendantHasFocus
