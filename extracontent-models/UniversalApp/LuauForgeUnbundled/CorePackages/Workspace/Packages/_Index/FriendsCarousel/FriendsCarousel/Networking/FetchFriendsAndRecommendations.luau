local dependencies = require("@game/CorePackages/Workspace/Packages/_Index/FriendsCarousel/FriendsCarousel/dependencies")

local networkingFriends = dependencies.NetworkingFriends
local networkingAliases = dependencies.NetworkingAliases
local promise = dependencies.Promise
local dash = dependencies.Dash

local eventNames = require("@game/CorePackages/Workspace/Packages/_Index/FriendsCarousel/FriendsCarousel/Analytics").EventNames
local analytics = require("@game/CorePackages/Workspace/Packages/_Index/FriendsCarousel/FriendsCarousel/Analytics").Analytics
local FetchNames = require("@game/CorePackages/Workspace/Packages/_Index/FriendsCarousel/FriendsCarousel/Analytics/FetchNames")

local retrievalStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCarousel/UIBlox").App.Loading.Enum.RetrievalStatus

local UserSorts = require("@game/CorePackages/Workspace/Packages/_Index/FriendsCarousel/FriendsCarousel/Common/UserSorts")

local timers = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCarousel/SocialLuaAnalytics").Analytics.Timing.Timers

local v5 = dependencies.logger:new("FriendsCarousel/FetchFriendsAndRecommendations")

local v6 = 0

return function(p2)
	return function(object)
		local localUserId = tostring(object:getState().LocalUserId)

		local fireAnalyticsEvent = analytics({
			infoForAllEvents = { uid = localUserId }
		}).fireAnalyticsEvent

		local v7 = timers()
		local v8 = v7.start()

		return object:dispatch(networkingFriends.GetFriendsFromUserId.API(localUserId, {
			userSort = UserSorts.StatusFrequents
		})):andThen(function(p3)
			local data = p3.responseBody.data
			local v9 = data and #data or 0
			v6 = if p2 and p2.refresh then v6 + 1 else v6

			local v11 = not data and {} or dash.map(data, function(p4)
				return p4.id
			end)

			local v12 = v7.stop(v8)

			fireAnalyticsEvent(eventNames.FriendsEndpointLoadingTime, {
				status = retrievalStatus.Done.rawValue(),
				loadingTime = v12,
				fetch = FetchNames.OldAllFriends
			})

			object:dispatch(networkingAliases.GetTagsFromUserIds.API(v11)):andThen(function()
				return promise.resolve()
			end):catch(function(p4)
				v5:info(`GetTagsFromUserIds failed: {p4}`)
			end)

			if fireAnalyticsEvent then
				fireAnalyticsEvent(eventNames.CarouselLoadedWithUsers, {
					friendCount = v9,
					recommendationCount = 0,
					recommendationLimit = true,
					refreshCount = v6,
					fetchedRecommendations = false
				})
			end

			return promise.resolve(data)
		end)
	end
end
