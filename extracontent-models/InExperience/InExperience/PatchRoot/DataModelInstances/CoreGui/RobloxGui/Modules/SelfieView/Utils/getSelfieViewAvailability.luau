require(script.Parent.FaceChatUtils)

local function getSelfieViewAvailability(data): string
	if not (data.ignoreCoreGui or data.coreGuiEnabled) then
		return "unavailable"
	end

	if data.isUnsupportedInCloudPlay then
		return "available"
	end

	local permissions = data.permissions

	if not permissions then
		return "unavailable"
	end

	local placeCamEnabled = permissions.placeCamEnabled or permissions.placeMicEnabled
	local userCamEligible = permissions.userCamEligible or permissions.userMicEligible

	if placeCamEnabled and userCamEligible then
		return "available"
	end

	return "unavailable"
end

return getSelfieViewAvailability
