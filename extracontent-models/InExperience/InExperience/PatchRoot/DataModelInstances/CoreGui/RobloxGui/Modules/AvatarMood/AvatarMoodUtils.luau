local AvatarMoodUtils = {}

function AvatarMoodUtils.isAnimation(animation)
	return animation ~= nil and animation:IsA("Animation")
end

function AvatarMoodUtils.connectHumanoidAdded(instance, callback)
	return instance.ChildAdded:Connect(function(humanoid)
		if humanoid:IsA("Humanoid") then
			callback(humanoid)
		end
	end)
end

return AvatarMoodUtils
