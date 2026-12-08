local parent = script:FindFirstAncestor("Groups").Parent

local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")

local React = require(parent.React)
local ReactUtils = require(parent.ReactUtils)

local v = Enum.ContextActionPriority.High.Value + 1

local function useGroupHeaderBackAction(p: string, flag: boolean, callback, p2)
	local ref = React.useRef(nil)
	React.useEffect(function()
		if not flag then
			return nil
		end

		ContextActionService:BindCoreActionAtPriority(p, function(_, p3)
			if p3 ~= Enum.UserInputState.End then
				return Enum.ContextActionResult.Sink
			end

			local selectedCoreObject = GuiService.SelectedCoreObject
			local current = ref.current

			if
				selectedCoreObject == nil
				or current ~= nil and (selectedCoreObject == current or selectedCoreObject:IsDescendantOf(current))
			then
				callback()
			end

			return Enum.ContextActionResult.Sink
		end, false, v, Enum.KeyCode.ButtonB, Enum.KeyCode.Escape)
		return function()
			ContextActionService:UnbindCoreAction(p)
		end
	end, { p, flag, callback })
	return ReactUtils.useComposedRef(ref, p2)
end

return useGroupHeaderBackAction
