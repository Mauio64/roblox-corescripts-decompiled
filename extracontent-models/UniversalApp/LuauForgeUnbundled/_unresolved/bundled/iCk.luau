local module = require("@luauforge/bundled/dPf")
local module2 = require("@luauforge/bundled/dPe")

local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")

local object = setmetatable({}, { __mode = "k" })

return function(toastMessage, p2)
	return function(object2)
		if p2 then
			local v5 = object[object2]

			if v5 ~= nil then
				v5.toastMessage = toastMessage
				return
			end

			local currentToastMessage = object2:getState().CurrentToastMessages.currentToastMessage

			if
				currentToastMessage ~= nil
				and currentToastMessage.toastMessage == toastMessage.toastMessage
				and currentToastMessage.isLocalized == toastMessage.isLocalized
			then
				object2:dispatch(module())
				local v6 = { toastMessage = toastMessage }
				object[object2] = v6

				local v7 = math.max(0, SharedFlags.FIntMomentsLinkCopiedReplaceGapMs) / 1000
				task.delay(v7, function()
					object[object2] = nil
					object2:dispatch(module2(v6.toastMessage))
				end)
				return
			end
		end

		object2:dispatch(module2(toastMessage))
	end
end
