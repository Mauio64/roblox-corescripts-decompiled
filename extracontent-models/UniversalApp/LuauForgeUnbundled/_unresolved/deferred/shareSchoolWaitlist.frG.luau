local default = require("@luauforge/deferred/frH").ExternalContentSharingProtocol.default

local module = require("@luauforge/deferred/frI")
local module2 = require("@luauforge/deferred/frJ")
local module3 = require("@luauforge/deferred/frK")

local universalShareSheet = if module3 then require("@luauforge/deferred/frL").UniversalShareSheet else nil

local flag = false

local function getSurface(p2)
	if p2 and p2.context then
		return p2.context
	end

	return "SchoolWaitlist"
end

local function shareSchoolWaitlist(data)
	if flag then
		return
	end

	local onShared = if data then data.onShared else nil
	local onError = if data then data.onError else nil
	local isCancelledRef = if data then data.isCancelledRef else nil

	flag = true
	task.spawn(function()
		local v5 = data
		local v6 = module(not (v5 and v5.context) and "SchoolWaitlist" or v5.context)

		if isCancelledRef and isCancelledRef.current then
			flag = false
		elseif v6 then
			local v7 = pcall(function()
				if module3 and universalShareSheet then
					local show = universalShareSheet.show
					local v9 = data
					local v8 = {
						context = not (v9 and v9.context) and "SchoolWaitlist" or v9.context,
						recipientSource = 0,
						url = 0
					}

					local v10 = if module2 then universalShareSheet.RecipientSource.SchoolInviteCandidates else nil
					v8.recipientSource = v10

					v8.url = v6
					show(v8)
				else
					local v10 = data
					default:shareUrl({
						context = not (v10 and v10.context) and "SchoolWaitlist" or v10.context,
						url = v6
					})
				end
			end)

			flag = false

			if isCancelledRef and isCancelledRef.current then
				return
			end

			if v7 then
				if onShared and not module3 then
					onShared()
				end
			elseif onError then
				onError()
			end
		else
			flag = false

			if onError then
				onError()
			end
		end
	end)
end

return shareSchoolWaitlist
