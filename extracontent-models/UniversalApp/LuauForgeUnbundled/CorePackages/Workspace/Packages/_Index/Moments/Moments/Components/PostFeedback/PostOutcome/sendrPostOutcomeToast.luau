local HttpService = game:GetService("HttpService")

local ToastNotificationsProtocol = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/ToastNotificationsProtocol")

local Constants = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Constants")

local default = ToastNotificationsProtocol.ToastNotificationProtocol.default

local function readOptionalString(p2, p3)
	local v5 = p2[p3]

	if type(v5) == "string" and v5 ~= "" then
		return v5
	end

	return nil
end

return {
	parse = function(p2)
		local lifecycleData = p2.lifecycleData

		if type(lifecycleData) ~= "string" or lifecycleData == "" then
			return nil
		end

		local success, result = pcall(function()
			return HttpService:JSONDecode(lifecycleData)
		end)

		if not success or type(result) ~= "table" then
			return nil
		end

		local v5

		if result.status == "Success" then
			v5 = "Success"
		elseif result.status == "Failed" then
			v5 = "Failed"
		elseif result.status == "Moderated" then
			v5 = "Moderated"
		else
			return nil
		end

		local correlationId = result.correlationId

		if type(correlationId) ~= "string" or correlationId == "" then
			correlationId = nil
		end

		if correlationId == nil then
			return nil
		end

		local feedItemId = result.feedItemId

		if type(feedItemId) ~= "string" or feedItemId == "" then
			feedItemId = nil
		end

		local reason = result.reason

		if type(reason) ~= "string" or reason == "" then
			reason = nil
		end

		return {
			status = v5,
			correlationId = correlationId,
			feedItemId = feedItemId,
			reason = reason
		}
	end,
	listen = function(callback)
		local connection = default:listenToDisplayNotification(function(p2)
			if type(p2) ~= "table" then
				return
			end

			if p2.notificationType == Constants.PostOutcomeToastNotificationType then
				callback(p2)
			end
		end)
		return function()
			connection:Disconnect()
		end
	end,
	dismiss = function(p2): boolean
		local notificationId = p2.notificationId

		if notificationId == nil then
			return false
		end

		default:dismissNotification(notificationId)
		return true
	end
}
