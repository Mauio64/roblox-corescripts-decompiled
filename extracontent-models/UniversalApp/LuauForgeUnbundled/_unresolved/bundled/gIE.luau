local CorePackages = game:GetService("CorePackages")

local AuthCommon = require("@game/CorePackages/Workspace/Packages/AuthCommon")
require("@luauforge/bundled/gyR")
local module2 = require("@luauforge/bundled/dPm")
local module3 = require("@luauforge/bundled/eAc")
local module4 = require("@luauforge/bundled/dZS")
local module5 = require("@luauforge/bundled/eyU")

require(CorePackages.Packages.LuauPolyfill)
local pendingSsoLinkedToast = AuthCommon.Utils.PendingSsoLinkedToast

local fFlagSignalsNavP3Dispatch = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagSignalsNavP3Dispatch

local navigationCommands = if fFlagSignalsNavP3Dispatch then require("@luauforge/bundled/dPr").NavigationCommands else nil

return function(data)
	return function(object)
		local landingLinkFlowHost = require("@luauforge/bundled/gzT").createLandingLinkFlowHost({
			entryContext = data.entryContext,
			provider = data.provider,
			completeWithTicket = data.completeWithTicket,
			resetToLanding = function()
				object:dispatch(module4({
					{ name = module2.Landing }
				}))
			end,
			showErrorToast = function()
				object:dispatch(module5({ HttpError = Enum.HttpError.OK }))
			end,
			linkedToast = {
				queue = pendingSsoLinkedToast.queue,
				clear = pendingSsoLinkedToast.clear
			}
		})

		local v5 = {
			name = module2.SsoAccountLink,
			extraProps = {
				linkCandidateTokenId = data.linkCandidateTokenId,
				provider = data.provider,
				host = landingLinkFlowHost
			}
		}

		if fFlagSignalsNavP3Dispatch then
			navigationCommands.down(navigationCommands.fromLegacyPage(v5))
		else
			object:dispatch(module3(v5))
		end
	end
end
