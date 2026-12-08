local UserList = script:FindFirstAncestor("UserList")
require(UserList.Common.Types)
local ClientCtaRegistry = require(script.Parent.ClientCtaRegistry)

local function mapClientActionsToRowCta(p, p2: string, flag: boolean, data, p3: number?)
	local clientActions

	if data then
		clientActions = data.clientActions
	end

	if not clientActions or flag then
		return nil
	end

	for _, clientAction in clientActions do
		local clientCta = ClientCtaRegistry[clientAction]
		local v

		if clientCta and clientCta.handlerKey then
			v = p[clientCta.handlerKey]
		end

		if clientCta and v then
			local v2 = v
			local primaryCta = {
				type = clientCta.buttonType,
				onActivated = function()
					v2(p2, p3)
				end,
				variant = clientCta.variant,
				minWidth = 0,
				maxWidth = 0
			}
			local minWidth

			if data then
				minWidth = data.primaryCtaMinWidth
			end

			primaryCta.minWidth = minWidth
			local maxWidth

			if data then
				maxWidth = data.primaryCtaMaxWidth
			end

			primaryCta.maxWidth = maxWidth
			return { primaryCta = primaryCta, secondaryCta = nil }
		end
	end

	return nil
end

return mapClientActionsToRowCta
