local CorePackages = game:GetService("CorePackages")
local Foundation = require(CorePackages.Packages.Foundation)

return {
	size = Foundation.Enums.InputSize.Small,
	getHeight = function(p2)
		return p2.Size.Size_600 + 2 * p2.Padding.Small
	end
}
