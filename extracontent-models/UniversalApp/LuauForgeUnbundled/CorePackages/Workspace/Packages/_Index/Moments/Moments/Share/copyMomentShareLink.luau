local default = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/ExternalContentSharingProtocol").ExternalContentSharingProtocol.default

local fetchShareLink = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Share/fetchShareLink")
local readAppPolicy = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Share/readAppPolicy")

local function copyMomentShareLink(p2)
	if p2.feedItemId == nil or p2.feedItemId == "" then
		return "Failed"
	end

	local success, result = pcall(fetchShareLink, p2)

	if success and result then
		local v5 = "Failed"
		return not pcall(function()
			local v6 = readAppPolicy()

			if v6 and v6.EnableShareCaptureCTA and v6.EligibleForCapturesFeature then
				default:shareUrl({ url = result, context = "MomentsFeed" })

				v5 = "Shared"
			else
				default:setClipboardText({ text = result, context = "MomentsFeed" })

				v5 = "Copied"
			end
		end) and "Failed" or v5
	end

	return "Failed"
end

return copyMomentShareLink
