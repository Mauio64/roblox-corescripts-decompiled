local dependencies = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/dependencies")

local rodux = dependencies.Rodux
local roduxNetworking = dependencies.RoduxNetworking
local RoduxAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/installReducer/RoduxAnalytics")
local module3 = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/installReducer/Users")
local module4 = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/installReducer/Friends")

require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Common/OmniTypes")

return function(p2)
	if p2.contentType and p2.treatmentType then
		return (rodux.combineReducers({
			Users = module3(p2),
			Friends = module4(p2),
			NetworkStatus = roduxNetworking.installReducer(),
			Analytics = RoduxAnalytics(p2)
		}))
	end

	return nil
end
