local CorePackages = game:GetService("CorePackages")
local CallProtocol = require(CorePackages.Workspace.Packages.CallProtocol)
local Enums = CallProtocol.Enums
local FacialAnimationStreamingDecisions = {}

function FacialAnimationStreamingDecisions.isStreamingEligible(object, p): boolean
	if
		(object:IsEnabled(p, Enum.AvatarChatServiceFeature.UserAudioEligible) or object:IsEnabled(
			p,
			Enum.AvatarChatServiceFeature.UserVideoEligible
		))
		and object:IsPlaceEnabled()
	then
		return true
	end

	return false
end

function FacialAnimationStreamingDecisions.getTrackerErrorPrompt(p, data)
	if p == Enum.TrackerError.VideoNoPermission then
		return data.VideoNoPermission
	end

	if p == Enum.TrackerError.VideoUnsupported then
		return data.VideoUnsupported
	end

	if p == Enum.TrackerError.UnsupportedDevice then
		return data.UnsupportedDevice
	end

	return data.NotAvailable
end

function FacialAnimationStreamingDecisions.shouldEnableAudioAnimation(flag: boolean, flag2: boolean, flag3: boolean)
	if flag3 then
		return flag and flag2
	end

	return flag
end

function FacialAnimationStreamingDecisions.getInitialVideoEnabled(p)
	if p.status == Enums.CallStatus.Idle.rawValue() or p.status == Enums.CallStatus.Ringing.rawValue() then
		return false
	end

	return p.camEnabled
end

return FacialAnimationStreamingDecisions
