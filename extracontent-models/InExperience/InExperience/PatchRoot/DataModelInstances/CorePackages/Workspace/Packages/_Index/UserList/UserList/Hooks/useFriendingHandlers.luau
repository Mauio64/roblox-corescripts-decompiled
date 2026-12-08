local UserList = script:FindFirstAncestor("UserList")
local parent = UserList.Parent

local React = require(parent.React)
local Localization = require(parent.Localization)
local DataHydration = require(parent.DataHydration)
local Enums = require(UserList.Common.Enums)
local TextKeys = require(UserList.Common.TextKeys)
local friendingActions = require(UserList.Cta.friendingActions)
local friendsStoreChallengeNetwork = require(UserList.Networking.friendsStoreChallengeNetwork)

local SharedFlags = require(parent.SharedFlags)
local FFlagEnableFriendsStoreChallengeInterceptor = SharedFlags.FFlagEnableFriendsStoreChallengeInterceptor

local Requests = DataHydration.Friends.Requests
local FriendsStore = DataHydration.Friends.FriendsStore
local ButtonTypes = Enums.ButtonTypes
local useLocalization = Localization.Hooks.useLocalization

local function useFriendingHandlers(p)
	local v = useLocalization({
		friendRequestSent = TextKeys.FriendRequestSent,
		friendAdded = TextKeys.FriendAdded,
		invalidTargetUserError = TextKeys.InvalidTargetUserError,
		alreadyFriendError = TextKeys.AlreadyFriendError,
		maxFriendsError = TextKeys.MaxFriendsError,
		invalidNicknameError = TextKeys.InvalidNicknameError,
		unauthorizedError = TextKeys.UnauthorizedError,
		userBannedError = TextKeys.UserBannedError,
		userBlockedError = TextKeys.UserBlockedError,
		userNotPassedCaptchaError = TextKeys.UserNotPassedCaptchaError,
		tooManyRequestsError = TextKeys.TooManyRequestsError,
		defaultFriendingError = TextKeys.DefaultFriendingError,
		acceptOrDeclineError = TextKeys.SomethingIsWrong
	})

	local showToast = p.showToast
	local friendshipOriginSourceType = p.friendshipOriginSourceType

	return React.useMemo(function()
		local function handleResult(object, p2: string?, p3: string, callback)
			return object:andThen(function()
				if p2 then
					showToast(p2, false)
				end

				if callback then
					callback()
				end
			end, function(p4)
				local v2 = type(p4) ~= "table" and {} or p4
				showToast(friendingActions.getErrorToastMessage(v, v2.statusCode, v2.firstErrorCode) or p3, true)
			end)
		end

		return {
			[ButtonTypes.Add] = function(p2: string, callback)
				local requestFriendshipFromUserId = Requests.RequestFriendshipFromUserId
				local v2

				if FFlagEnableFriendsStoreChallengeInterceptor then
					v2 = friendsStoreChallengeNetwork
				end

				return handleResult(
					requestFriendshipFromUserId(p2, friendshipOriginSourceType, v2),
					v.friendRequestSent,
					v.defaultFriendingError,
					callback
				)
			end,
			[ButtonTypes.Accept] = function(p2: string, callback)
				return handleResult(
					FriendsStore.get().AcceptFriendRequest(p2),
					v.friendAdded,
					v.acceptOrDeclineError,
					callback
				)
			end,
			[ButtonTypes.Dismiss] = function(p2: string, callback)
				return handleResult(FriendsStore.get().DeclineFriendRequest(p2), nil, v.acceptOrDeclineError, callback)
			end
		}
	end, { v, showToast, friendshipOriginSourceType })
end

return useFriendingHandlers
