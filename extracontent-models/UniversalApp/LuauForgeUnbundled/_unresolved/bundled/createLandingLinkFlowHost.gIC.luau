require("@luauforge/bundled/gzX")

local function createLandingLinkFlowHost(data)
	local function returnToLandingWithError()
		data.resetToLanding()
		data.showErrorToast()
	end

	return {
		entryContext = data.entryContext,
		completeLinked = function(p2)
			data.linkedToast.queue(data.provider)
			data.completeWithTicket(p2.ticket):catch(function()
				data.linkedToast.clear()
				data.resetToLanding()
				data.showErrorToast()
			end)
		end,
		completeCreated = function(p2)
			data.completeWithTicket(p2.ticket):catch(returnToLandingWithError)
		end,
		leave = function(p2)
			if p2 == "left" then
				data.resetToLanding()
				return
			end

			data.resetToLanding()
			data.showErrorToast()
		end
	}
end

return createLandingLinkFlowHost
