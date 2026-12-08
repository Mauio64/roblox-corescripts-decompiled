return {
	profilesInsightsByUserIds = require("@game/CorePackages/Workspace/Packages/_Index/ApolloLocalState/ApolloLocalState/fragments/userPresenceAllFields"),
	userProfilesCombinedNameByUserIds = require("@game/CorePackages/Workspace/Packages/_Index/ApolloLocalState/ApolloLocalState/queries/allFriendsByUserId"),
	userProfilesCombinedNameAndAliasByUserIds = require("@game/CorePackages/Workspace/Packages/_Index/ApolloLocalState/ApolloLocalState/queries/onlineFriendsByUserId"),
	userProfilesCombinedNameAndUsernameByUserIds = require("@game/CorePackages/Workspace/Packages/_Index/ApolloLocalState/ApolloLocalState/queries/profilesInsightsByUserIds"),
	userProfilesCombinedNameUsernameAndIsVerifiedByUserIds = require("@game/CorePackages/Workspace/Packages/_Index/ApolloLocalState/ApolloLocalState/queries/userProfilesBasicNamesByUserIds"),
	userProfilesBasicNamesByUserIds = require("@game/CorePackages/Workspace/Packages/_Index/ApolloLocalState/ApolloLocalState/queries/userProfilesCombinedAndPlatformByUserIds"),
	userProfilesAllNamesByUserIds = require("@game/CorePackages/Workspace/Packages/_Index/ApolloLocalState/ApolloLocalState/queries/userProfilesAllNamesByUserIds"),
	userProfilesDisplayNameAndUsernameByUserIds = require("@game/CorePackages/Workspace/Packages/_Index/ApolloLocalState/ApolloLocalState/queries/userProfilesCombinedNameAndAliasByUserIds"),
	userProfilesDisplayUserPlatformNamesByUserIds = require("@game/CorePackages/Workspace/Packages/_Index/ApolloLocalState/ApolloLocalState/queries/userProfilesCombinedNameAndUsernameByUserIds"),
	userProfilesInExperienceNamesByUserIds = require("@luauforge/bundled/aYB"),
	userProfilesCombinedAndPlatformByUserIds = require("@luauforge/bundled/aYD"),
	userProfilesPlatformNamesByUserIds = require("@luauforge/bundled/aYF"),
	userProfilesPlatformProfileIdsByUserIds = require("@luauforge/bundled/aYH"),
	allFriendsByUserId = require("@luauforge/bundled/aYJ"),
	onlineFriendsByUserId = require("@luauforge/bundled/aYL"),
	userProfilesFriendsLandingQueryByUserIds = require("@luauforge/bundled/aYN")
}
