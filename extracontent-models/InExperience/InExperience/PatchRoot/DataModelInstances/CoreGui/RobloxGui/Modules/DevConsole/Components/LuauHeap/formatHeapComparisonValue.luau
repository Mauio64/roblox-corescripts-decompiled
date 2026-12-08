local CorePackages = game:GetService("CorePackages")
require(CorePackages.Packages.Foundation)

local function formatHeapComparisonValue(p: number, p2: number?, p3)
	if p2 == nil or p == p2 then
		return string.format("%.0f", p)
	end

	local v

	if p < p2 then
		v = p3.Color.System.Success
	else
		v = p3.Color.System.Alert
	end

	return string.format("%d <font color=\"#%s\">(%s%d)</font>", p, v.Color3:ToHex(), p < p2 and "" or "+", p - p2)
end

return formatHeapComparisonValue
