local parent = script:FindFirstAncestor("RecycledInlineLayout").Parent

local Foundation = require(parent.Foundation)

local function getFontFace(p)
	return (Foundation.Utility.normalizeFontFace(p and p.Font))
end

return getFontFace
