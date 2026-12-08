local Flags = require(script.Flags)
require(script.ImagesTypes)

local FoundationImages = {
	getResolutionScale = require(script.getResolutionScale),
	Images = require(script.Images),
	IconImages_DEPRECATED = 0,
	Flags = 0
}
local v

if not Flags.FoundationImagesLazyDeprecatedIcons then
	v = require(script.DeprecatedIconImages)
end

FoundationImages.IconImages_DEPRECATED = v

FoundationImages.Flags = Flags

if Flags.FoundationImagesLazyDeprecatedIcons then
	setmetatable(FoundationImages, {
		__index = function(p, p2)
			if p2 ~= "IconImages_DEPRECATED" then
				return nil
			end

			local DeprecatedIconImages = require(script.DeprecatedIconImages)
			rawset(p, p2, DeprecatedIconImages)
			return DeprecatedIconImages
		end
	})
end

return FoundationImages
