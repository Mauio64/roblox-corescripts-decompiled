local v = false
local TrialIndicatorShopOpen = {}

function TrialIndicatorShopOpen.beginOutsideTrialIndicator()
	v = true
end

function TrialIndicatorShopOpen.finishOutsideTrialIndicator()
	v = false
end

function TrialIndicatorShopOpen.isOutsideTrialIndicator()
	return v
end

return TrialIndicatorShopOpen
