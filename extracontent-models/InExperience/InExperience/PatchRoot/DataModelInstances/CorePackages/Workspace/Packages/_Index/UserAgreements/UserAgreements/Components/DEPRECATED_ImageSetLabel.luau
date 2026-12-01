local parent = script.Parent.Parent
local dependencies = require(parent.dependencies)

local GuiService = game:GetService("GuiService")
local roact = dependencies.Roact
local appCommonLib = dependencies.AppCommonLib
local robloxAppAssets = dependencies.RobloxAppAssets
local cryo = dependencies.Cryo

local immutable = appCommonLib.Immutable
local getImageSetData = robloxAppAssets.GetImageSetData
local getImageSetPathPattern = robloxAppAssets.GetImageSetPathPattern

local extended = roact.PureComponent:extend("ImageSetLabel")

function extended.render(p)
	local imageSetData, v = getImageSetData(GuiService:GetResolutionScale())
	local v2 = imageSetData[p.props.Image]

	if v2 then
		local forwardRef = p.props.forwardRef
		local forwardRefsByRef = immutable.RemoveFromDictionary(
			p.props,
			"Image",
			"ImageRectOffset",
			"ImageRectSize",
			"SliceCenter",
			"forwardRef"
		)

		forwardRefsByRef[roact.Ref] = forwardRef

		if p.props.Image then
			forwardRefsByRef.Image = getImageSetPathPattern(v2.ImageSet)
		end

		if p.props.ImageRectOffset then
			forwardRefsByRef.ImageRectOffset = Vector2.new(
				v2.ImageRectOffset.X + p.props.ImageRectOffset.X * v,
				v2.ImageRectOffset.Y + p.props.ImageRectOffset.Y * v
			)
		else
			forwardRefsByRef.ImageRectOffset = v2.ImageRectOffset
		end

		if p.props.ImageRectSize then
			forwardRefsByRef.ImageRectSize = Vector2.new(p.props.ImageRectSize.X * v, p.props.ImageRectSize.Y * v)
		else
			forwardRefsByRef.ImageRectSize = v2.ImageRectSize
		end

		if p.props.SliceCenter then
			forwardRefsByRef.SliceCenter = Rect.new(
				p.props.SliceCenter.Min.X * v,
				p.props.SliceCenter.Min.Y * v,
				p.props.SliceCenter.Max.X * v,
				p.props.SliceCenter.Max.Y * v
			)

			if p.props.SliceScale then
				forwardRefsByRef.SliceScale = p.props.SliceScale / v
			else
				forwardRefsByRef.SliceScale = 1 / v
			end
		end

		return roact.createElement("ImageLabel", forwardRefsByRef)
	else
		local forwardRef = p.props.forwardRef
		local forwardRefsByRef = immutable.RemoveFromDictionary(p.props, "forwardRef")
		forwardRefsByRef[roact.Ref] = forwardRef
		return roact.createElement("ImageLabel", forwardRefsByRef)
	end
end

return roact.forwardRef(function(p, forwardRef)
	return roact.createElement(extended, cryo.Dictionary.join(p, { forwardRef = forwardRef }))
end)
