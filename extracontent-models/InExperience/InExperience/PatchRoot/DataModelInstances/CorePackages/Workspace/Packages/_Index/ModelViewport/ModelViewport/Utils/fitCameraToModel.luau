local ModelViewport = script:FindFirstAncestor("ModelViewport")

local CameraMath = require(ModelViewport.CameraMath)

local function fitCameraToModel(instance, p)
	local boundingBox, v = instance:GetBoundingBox()
	return CameraMath.fitCameraToBounds(boundingBox, v, p)
end

return fitCameraToModel
