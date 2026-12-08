local parent = script:FindFirstAncestor("Moments").Parent

local ExternalContentSharingProtocol = require(parent.ExternalContentSharingProtocol)
local default = ExternalContentSharingProtocol.ExternalContentSharingProtocol.default

local fetchShareLink = require(script.Parent.fetchShareLink)
local readAppPolicy = require(script.Parent.readAppPolicy)

local function copyMomentShareLink(p)
	if p.feedItemId == nil or p.feedItemId == "" then
		return "Failed"
	end

	local success, result = pcall(fetchShareLink, p)

	if success and result then
		local v = "Failed"
		return not pcall(function()
			local v2 = readAppPolicy()

			if v2 and v2.EnableShareCaptureCTA and v2.EligibleForCapturesFeature then
				default:shareUrl({ url = result, context = "MomentsFeed" })

				v = "Shared"
			else
				default:setClipboardText({ text = result, context = "MomentsFeed" })

				v = "Copied"
			end
		end) and "Failed" or v
	end

	return "Failed"
end

return copyMomentShareLink
