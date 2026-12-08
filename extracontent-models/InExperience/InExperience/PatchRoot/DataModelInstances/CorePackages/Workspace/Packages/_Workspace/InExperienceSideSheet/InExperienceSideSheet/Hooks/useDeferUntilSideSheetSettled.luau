local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local parent = InExperienceSideSheet.Parent

local React = require(parent.React)

local getSideSheetAnimationDuration = require(InExperienceSideSheet.Utils.getSideSheetAnimationDuration)

return function(flag: boolean, current: boolean)
	local ref = React.useRef(nil)

	if flag then
		if ref.current == nil then
			ref.current = current
		end
	else
		ref.current = nil
	end

	local current2 = ref.current == true

	local state, setState = React.useState(false)

	React.useEffect(function()
		if not flag then
			setState(false)
			return nil
		end

		if state or not current2 then
			return nil
		end

		local v = false
		task.delay(getSideSheetAnimationDuration(), function()
			if not v then
				setState(true)
			end
		end)
		return function()
			v = true
		end
	end, { flag, current2, state })

	return not flag or state or not current2
end
