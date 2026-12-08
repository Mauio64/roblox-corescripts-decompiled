local module = require("@luauforge/deferred/gQQ")

local module2 = require("@luauforge/deferred/gQR")
local image = module2.Image
local radius = module2.Enums.Radius
local skeleton = module2.Skeleton
local view = module2.View

local function EvidenceImageView(props)
	if props.status == "Failed" then
		return nil
	end

	local createElement = module.createElement
	local v6 = {
		tag = "radius-medium bg-shift-200",
		Size = props.size,
		onAbsoluteSizeChanged = props.onAbsoluteSizeChanged,
		LayoutOrder = props.layoutOrder,
		testId = "evidence-image"
	}

	local v7 = {
		Image = module.createElement(image, {
			tag = "size-full radius-medium",
			Image = props.image,
			ScaleType = Enum.ScaleType.Fit,
			onLoaded = props.onLoaded,
			testId = "evidence-image-content"
		}),
		Skeleton = 0
	}

	local v8 = if props.status == "Loading" then module.createElement(skeleton, {
		radius = radius.Medium,
		ZIndex = 2,
		testId = "evidence-image-skeleton"
	}) else nil
	v7.Skeleton = v8
	return createElement(view, v6, v7)
end

return module.memo(EvidenceImageView)
