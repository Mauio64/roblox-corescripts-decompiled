local FriendRequestRow = require(script.FriendRequestRow)

return {
	["jest.config"] = script["jest.config"],
	FriendRequestRow = FriendRequestRow,
	useGetFriendRequestsList = require(script.useGetFriendRequestsList),
	useFriendRequestContextInfoSource = require(script.useFriendRequestContextInfoSource),
	removeAcceptedFriendRequest = require(script.removeAcceptedFriendRequest)
}
