local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local dependencies = require(PYMKCarousel.dependencies)

local rodux = dependencies.Rodux
local roduxNetworking = dependencies.RoduxNetworking
local RoduxAnalytics = require(script.RoduxAnalytics)
local Users = require(script.Users)
local Friends = require(script.Friends)

require(PYMKCarousel.Common.OmniTypes)

return function(p)
	if p.contentType and p.treatmentType then
		return (rodux.combineReducers({
			Users = Users(p),
			Friends = Friends(p),
			NetworkStatus = roduxNetworking.installReducer(),
			Analytics = RoduxAnalytics(p)
		}))
	end

	return nil
end
