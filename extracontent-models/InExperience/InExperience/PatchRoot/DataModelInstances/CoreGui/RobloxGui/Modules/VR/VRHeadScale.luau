local VRHeadScale = {}
VRHeadScale.SEATED_HEIGHT_RATIO = 0.8

function VRHeadScale.getSubjectHeight(instance)
	local humanoid = instance:FindFirstChild("Humanoid")

	if humanoid and humanoid:GetState() == Enum.HumanoidStateType.Dead then
		return nil
	end

	local rootPart = humanoid and humanoid.RootPart or instance:FindFirstChild("HumanoidRootPart")

	if not (rootPart and humanoid) then
		return nil
	end

	local hipHeight = humanoid.HipHeight

	local v = humanoid.RigType == Enum.HumanoidRigType.R6 and 2 or hipHeight

	if not humanoid.AutomaticScalingEnabled then
		return rootPart.Size.Y / 2 + v + 2 + humanoid.CameraOffset.Y
	end

	local v2 = rootPart.Size.Y / 2 + 0.5
	return rootPart.Size.Y / 2 + v + v2 + humanoid.CameraOffset.Y
end

function VRHeadScale.computeHeadScale(p: number, p2: number, p3: number)
	if p2 < VRHeadScale.SEATED_HEIGHT_RATIO * p3 then
		return p / p3
	end

	return p / p2
end

return VRHeadScale
