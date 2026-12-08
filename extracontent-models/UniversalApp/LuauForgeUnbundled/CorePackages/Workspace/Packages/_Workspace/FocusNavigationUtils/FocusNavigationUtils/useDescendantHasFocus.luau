local GuiService = game:GetService("GuiService")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FocusNavigationUtils/React")
local isFocusInContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/FocusNavigationUtils/FocusNavigationUtils/isFocusInContainer")

local function useDescendantHasFocus(p2)
	local v5 = isFocusInContainer(p2)
	local state, setState = React.useState(v5)

	React.useEffect(function()
		local selectedCoreObjectChangedConnection = nil
		local ancestryChangedConnection = nil

		if p2 then
			setState(isFocusInContainer(p2))
			selectedCoreObjectChangedConnection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(function()
				if ancestryChangedConnection then
					ancestryChangedConnection:Disconnect()
				end

				local v6 = isFocusInContainer(p2)
				local selectedCoreObject = GuiService.SelectedCoreObject

				if v6 and selectedCoreObject then
					ancestryChangedConnection = selectedCoreObject.AncestryChanged:Connect(function()
						if selectedCoreObject:FindFirstAncestorOfClass("CoreGui") == nil then
							ancestryChangedConnection:Disconnect()
							setState(isFocusInContainer(p2))
						end
					end)
				end

				setState(v6)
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
	end, { p2 })

	return state
end

return useDescendantHasFocus
