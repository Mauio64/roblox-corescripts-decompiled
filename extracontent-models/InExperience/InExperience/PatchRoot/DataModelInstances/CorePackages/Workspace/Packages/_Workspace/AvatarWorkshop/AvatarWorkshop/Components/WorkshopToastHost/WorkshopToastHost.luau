local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)
local useSignalState = SignalsReact.useSignalState

local WorkshopToast = require(AvatarWorkshop.Components.WorkshopToast.WorkshopToast)
local getToastStore = require(AvatarWorkshop.Stores.Getters.getToastStore)

local function WorkshopToastHost()
	local v = useSignalState(getToastStore)
	local v2 = useSignalState(v.getToast)
	local v3 = useSignalState(v.getToastId)

	local expire = v.expire
	local onDismiss = React.useCallback(function()
		if v3 then
			expire(v3)
		end
	end, { expire, v3 })

	React.useEffect(function()
		return function()
			local toastId = v.getToastId(false)

			if toastId then
				v.expire(toastId)
			end
		end
	end, { v })

	if v2 == nil or v3 == nil then
		return nil
	end

	return React.createElement(WorkshopToast, {
		key = v3,
		title = v2.title,
		actions = v2.actions,
		onDismiss = onDismiss,
		testId = v2.testId
	})
end

return WorkshopToastHost
