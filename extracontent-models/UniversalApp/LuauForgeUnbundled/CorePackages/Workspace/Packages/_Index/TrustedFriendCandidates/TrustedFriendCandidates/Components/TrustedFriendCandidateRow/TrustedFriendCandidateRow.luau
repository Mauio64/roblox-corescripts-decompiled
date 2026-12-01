local React = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/Foundation")
require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/UserList")
local useImpressionsTagger = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/Impressions").useImpressionsTagger

local useTrustedFriendCandidateRowViewModel = require("@game/CorePackages/Workspace/Packages/_Index/TrustedFriendCandidates/TrustedFriendCandidates/Components/TrustedFriendCandidateRow/useTrustedFriendCandidateRowViewModel")

local view = Foundation.View

local function TrustedFriendCandidateRow(props)
	local v5 = useTrustedFriendCandidateRowViewModel(props)
	local ref = React.useRef(nil)

	useImpressionsTagger(ref, props.impressionsTag, props.absolutePosition)

	return React.createElement(view, { tag = "size-full-0 auto-y", ref = ref }, {
		Row = props.createRow(v5)
	})
end

return TrustedFriendCandidateRow
