local Foundation = script:FindFirstAncestor("Foundation")

require(Foundation.Providers.Style.Tokens)

local function getStatusIndicatorMaskWidth(p)
	return p.Stroke.Thicker
end

return getStatusIndicatorMaskWidth
