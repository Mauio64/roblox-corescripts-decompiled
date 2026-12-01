local parent = script.Parent.Parent
local parent2 = parent.Parent
local dependencies = require(parent.dependencies)

local networkingFriends = dependencies.NetworkingFriends
local networkingAliases = dependencies.NetworkingAliases
local promise = dependencies.Promise
local dash = dependencies.Dash

local Analytics = require(parent.Analytics)
local EventNames = Analytics.EventNames
local Analytics2 = require(parent.Analytics)
local analytics = Analytics2.Analytics
local FetchNames = require(parent.Analytics.FetchNames)

local UIBlox = require(parent2.UIBlox)
local RetrievalStatus = UIBlox.App.Loading.Enum.RetrievalStatus

local UserSorts = require(parent.Common.UserSorts)

local SocialLuaAnalytics = require(parent2.SocialLuaAnalytics)
local Timers = SocialLuaAnalytics.Analytics.Timing.Timers

local v = dependencies.logger:new("FriendsCarousel/" .. script.Name)

local refreshCount = 0

return function(p)
	return function(object)
		local localUserId = tostring(object:getState().LocalUserId)

		local fireAnalyticsEvent = analytics({
			infoForAllEvents = { uid = localUserId }
		}).fireAnalyticsEvent

		local timers = Timers()
		local v2 = timers.start()

		return object:dispatch(networkingFriends.GetFriendsFromUserId.API(localUserId, {
			userSort = UserSorts.StatusFrequents
		})):andThen(function(p2)
			local data = p2.responseBody.data
			local friendCount = data and #data or 0
			local v3

			if p and p.refresh then
				v3 = refreshCount + 1
			else
				v3 = refreshCount
			end

			refreshCount = v3

			local v4 = not data and {} or dash.map(data, function(p3)
				return p3.id
			end)

			local loadingTime = timers.stop(v2)

			fireAnalyticsEvent(EventNames.FriendsEndpointLoadingTime, {
				status = RetrievalStatus.Done.rawValue(),
				loadingTime = loadingTime,
				fetch = FetchNames.OldAllFriends
			})

			object:dispatch(networkingAliases.GetTagsFromUserIds.API(v4)):andThen(function()
				return promise.resolve()
			end):catch(function(p3)
				v:info(`GetTagsFromUserIds failed: {p3}`)
			end)

			if fireAnalyticsEvent then
				fireAnalyticsEvent(EventNames.CarouselLoadedWithUsers, {
					friendCount = friendCount,
					recommendationCount = 0,
					recommendationLimit = true,
					refreshCount = refreshCount,
					fetchedRecommendations = false
				})
			end

			return promise.resolve(data)
		end)
	end
end
