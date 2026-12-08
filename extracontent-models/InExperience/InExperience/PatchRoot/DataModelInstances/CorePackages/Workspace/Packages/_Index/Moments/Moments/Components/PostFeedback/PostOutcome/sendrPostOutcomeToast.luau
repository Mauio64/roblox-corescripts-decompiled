local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local HttpService = game:GetService("HttpService")

local ToastNotificationsProtocol = require(parent.ToastNotificationsProtocol)

local Constants = require(Moments.Constants)

local default = ToastNotificationsProtocol.ToastNotificationProtocol.default

local function readOptionalString(result, p: string) -- 3 equivalent calls inferred from this helper
	local v = result[p]
	return if type(v) == "string" and v ~= "" then v else nil
end

local SendrPostOutcomeToast = {}

function SendrPostOutcomeToast.parse(p)
	local lifecycleData = p.lifecycleData

	if type(lifecycleData) ~= "string" or lifecycleData == "" then
		return nil
	end

	local success, result = pcall(function()
		return HttpService:JSONDecode(lifecycleData)
	end)

	if not success or type(result) ~= "table" then
		return nil
	end

	local status

	if result.status == "Success" then
		status = "Success"
	elseif result.status == "Failed" then
		status = "Failed"
	elseif result.status == "Moderated" then
		status = "Moderated"
	else
		return nil
	end

	local correlationId = readOptionalString(result, "correlationId") -- inferred equivalent call

	if correlationId == nil then
		return nil
	end

	return {
		status = status,
		correlationId = correlationId,
		feedItemId = readOptionalString(result, "feedItemId"), -- inferred equivalent call
		reason = readOptionalString(result, "reason") -- inferred equivalent call
	}
end

function SendrPostOutcomeToast.listen(callback)
	local connection = default:listenToDisplayNotification(function(p)
		if type(p) ~= "table" then
			return
		end

		if p.notificationType == Constants.PostOutcomeToastNotificationType then
			callback(p)
		end
	end)
	return function()
		connection:Disconnect()
	end
end

function SendrPostOutcomeToast.dismiss(p): boolean
	local notificationId = p.notificationId

	if notificationId == nil then
		return false
	end

	default:dismissNotification(notificationId)
	return true
end

return SendrPostOutcomeToast
