local VoiceChatAudioDeviceInput = {}

function VoiceChatAudioDeviceInput.tag(instance)
	instance:AddTag("RbxDefaultVoiceDevice")
end

function VoiceChatAudioDeviceInput.isVoiceChatAudioDeviceInput(instance)
	return instance:HasTag("RbxDefaultVoiceDevice")
end

function VoiceChatAudioDeviceInput.hasVoiceChatAudioDeviceInput(items): boolean
	if not items then
		return false
	end

	for k in items do
		if VoiceChatAudioDeviceInput.isVoiceChatAudioDeviceInput(k) then
			return true
		end
	end

	return false
end

return VoiceChatAudioDeviceInput
