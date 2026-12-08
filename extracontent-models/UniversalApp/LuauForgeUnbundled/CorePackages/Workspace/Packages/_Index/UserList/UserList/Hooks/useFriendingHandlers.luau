local React = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/React")
local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/Localization")
local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/DataHydration")
local Enums = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Common/Enums")
local TextKeys = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Common/TextKeys")
local friendingActions = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Cta/friendingActions")
local friendsStoreChallengeNetwork = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Networking/friendsStoreChallengeNetwork")

local fFlagEnableFriendsStoreChallengeInterceptor = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/SharedFlags").FFlagEnableFriendsStoreChallengeInterceptor

local requests = DataHydration.Friends.Requests
local friendsStore = DataHydration.Friends.FriendsStore
local buttonTypes = Enums.ButtonTypes
local useLocalization = Localization.Hooks.useLocalization

local function useFriendingHandlers(p2)
	local v5 = useLocalization({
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

	local showToast = p2.showToast
	local friendshipOriginSourceType = p2.friendshipOriginSourceType

	return React.useMemo(function()
		local function handleResult(object, p3, p4, callback)
			return object:andThen(function()
				if p3 then
					showToast(p3, false)
				end

				if callback then
					callback()
				end
			end, function(p5)
				local v6 = type(p5) ~= "table" and {} or p5
				showToast(friendingActions.getErrorToastMessage(v5, v6.statusCode, v6.firstErrorCode) or p4, true)
			end)
		end

		return {
			[buttonTypes.Add] = function(p3, p4)
				local requestFriendshipFromUserId = requests.RequestFriendshipFromUserId
				local v8 = if fFlagEnableFriendsStoreChallengeInterceptor then friendsStoreChallengeNetwork else nil
				return handleResult(
					requestFriendshipFromUserId(p3, friendshipOriginSourceType, v8),
					v5.friendRequestSent,
					v5.defaultFriendingError,
					p4
				)
			end,
			[buttonTypes.Accept] = function(p3, p4)
				return handleResult(
					friendsStore.get().AcceptFriendRequest(p3),
					v5.friendAdded,
					v5.acceptOrDeclineError,
					p4
				)
			end,
			[buttonTypes.Dismiss] = function(p3, p4)
				return handleResult(
					friendsStore.get().DeclineFriendRequest(p3),
					nil,
					v5.acceptOrDeclineError,
					p4
				)
			end
		}
	end, { v5, showToast, friendshipOriginSourceType })
end

return useFriendingHandlers
