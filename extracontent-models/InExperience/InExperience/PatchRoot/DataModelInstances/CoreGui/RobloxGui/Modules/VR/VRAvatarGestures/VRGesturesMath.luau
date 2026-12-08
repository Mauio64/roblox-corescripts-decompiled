local VRGesturesMath = {}
VRGesturesMath.FIRST_PERSON_THRESHOLD_DISTANCE = 5
VRGesturesMath.HEAD_OFFSET_FORWARD_RATIO = 0.125
VRGesturesMath.HEAD_OFFSET_HEIGHT_RATIO = 0.25

function VRGesturesMath.isVRFirstPerson(vector3: Vector3, vector3_2: Vector3, p: number, flag: boolean): boolean
	local v = VRGesturesMath.FIRST_PERSON_THRESHOLD_DISTANCE

	if flag then
		v = VRGesturesMath.FIRST_PERSON_THRESHOLD_DISTANCE * p
	end

	return (vector3 - vector3_2).Magnitude <= v
end

function VRGesturesMath.getThirdPersonHeadTargetPosition(cframe: CFrame)
	return (cframe * CFrame.new(
		0,
		cframe.Position.Y * VRGesturesMath.HEAD_OFFSET_HEIGHT_RATIO,
		-cframe.Position.Y * VRGesturesMath.HEAD_OFFSET_FORWARD_RATIO
	)).Position
end

return VRGesturesMath
