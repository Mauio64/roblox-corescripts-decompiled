local parent = script.Parent

local v = nil
local LeaveRobloxConfirmation = {}

function LeaveRobloxConfirmation.register(callback)
	v = callback
	return function()
		if v == callback then
			v = nil
		end
	end
end

function LeaveRobloxConfirmation.confirm(callback, callback2)
	local v2 = v

	if not v2 then
		local LeaveRobloxDialogPresenter = require(parent.LeaveRobloxDialogPresenter)
		v2 = LeaveRobloxDialogPresenter.show
	end

	v2(callback, callback2)
end

return LeaveRobloxConfirmation
