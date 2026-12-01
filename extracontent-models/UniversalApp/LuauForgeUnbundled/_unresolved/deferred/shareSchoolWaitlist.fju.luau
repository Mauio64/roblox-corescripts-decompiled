local default = require("@luauforge/deferred/fjv").ExternalContentSharingProtocol.default

local module = require("@luauforge/deferred/fjw")
local module2 = require("@luauforge/deferred/fja")
local module3 = require("@luauforge/deferred/fjx")
local module4 = require("@luauforge/deferred/fjy")

local universalShareSheet = if module4 then require("@luauforge/deferred/fjz").UniversalShareSheet else nil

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
		local v6

		if module2 then
			local v7 = data
			v6 = not (v7 and v7.context) and "SchoolWaitlist" or v7.context
		end

		local v7 = module(v6)

		if isCancelledRef and isCancelledRef.current then
			flag = false
		elseif v7 then
			local v8 = pcall(function()
				if module4 and universalShareSheet then
					local show = universalShareSheet.show
					local v10 = data
					local v9 = {
						context = not (v10 and v10.context) and "SchoolWaitlist" or v10.context,
						recipientSource = 0,
						url = 0
					}

					local v11 = if module3 then universalShareSheet.RecipientSource.SchoolInviteCandidates else nil
					v9.recipientSource = v11

					v9.url = v7
					show(v9)
				else
					local v11

					if module2 then
						local v12 = data
						v11 = not (v12 and v12.context) and "SchoolWaitlist" or v12.context
					else
						v11 = "SchoolWaitlist"
					end

					default:shareUrl({ context = v11, url = v7 })
				end
			end)

			flag = false

			if isCancelledRef and isCancelledRef.current then
				return
			end

			if v8 then
				if onShared and not module4 then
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
