local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local ReactUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/ReactUtils")

local v5 = Enum.ContextActionPriority.High.Value + 1

local function useGroupHeaderBackAction(p2, p3, callback, p4)
	local ref = React.useRef(nil)
	React.useEffect(function()
		if not p3 then
			return nil
		end

		ContextActionService:BindCoreActionAtPriority(p2, function(p5, p6)
			if p6 ~= Enum.UserInputState.End then
				return Enum.ContextActionResult.Sink
			end

			local selectedCoreObject = GuiService.SelectedCoreObject
			local current = ref.current

			if
				selectedCoreObject == nil
				or current ~= nil
				and (selectedCoreObject == current or selectedCoreObject:IsDescendantOf(current))
			then
				callback()
			end

			return Enum.ContextActionResult.Sink
		end, false, v5, Enum.KeyCode.ButtonB, Enum.KeyCode.Escape)
		return function()
			ContextActionService:UnbindCoreAction(p2)
		end
	end, { p2, p3, callback })
	return ReactUtils.useComposedRef(ref, p4)
end

return useGroupHeaderBackAction
