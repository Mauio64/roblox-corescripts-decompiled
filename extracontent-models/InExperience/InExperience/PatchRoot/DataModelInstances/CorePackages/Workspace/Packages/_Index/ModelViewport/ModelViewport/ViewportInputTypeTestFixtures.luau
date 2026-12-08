local function makeInput(userInputType, vector3: Vector3?) -- 6 equivalent calls inferred from this helper
	return {
		UserInputType = userInputType,
		Position = vector3 or Vector3.new(0, 0, 0)
	}
end

local ViewportInputTypeTestFixtures = {}

function ViewportInputTypeTestFixtures.mouseMovement(vector3: Vector3?)
	return makeInput(Enum.UserInputType.MouseMovement, vector3) -- inferred equivalent call
end

function ViewportInputTypeTestFixtures.mouseButton1(vector3: Vector3?)
	return makeInput(Enum.UserInputType.MouseButton1, vector3) -- inferred equivalent call
end

function ViewportInputTypeTestFixtures.mouseButton2(vector3: Vector3?)
	return makeInput(Enum.UserInputType.MouseButton2, vector3) -- inferred equivalent call
end

function ViewportInputTypeTestFixtures.mouseButton3(vector3: Vector3?)
	return makeInput(Enum.UserInputType.MouseButton3, vector3) -- inferred equivalent call
end

function ViewportInputTypeTestFixtures.mouseWheel(p: number)
	return makeInput(Enum.UserInputType.MouseWheel, Vector3.new(0, 0, p)) -- inferred equivalent call
end

function ViewportInputTypeTestFixtures.touch(vector3: Vector3?)
	return makeInput(Enum.UserInputType.Touch, vector3) -- inferred equivalent call
end

return ViewportInputTypeTestFixtures
