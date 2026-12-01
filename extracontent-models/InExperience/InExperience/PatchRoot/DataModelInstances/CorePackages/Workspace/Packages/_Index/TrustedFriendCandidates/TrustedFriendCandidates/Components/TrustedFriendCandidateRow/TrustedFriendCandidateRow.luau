local parent = script:FindFirstAncestor("TrustedFriendCandidates").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
require(parent.UserList)
local Impressions = require(parent.Impressions)
local useImpressionsTagger = Impressions.useImpressionsTagger

local useTrustedFriendCandidateRowViewModel = require(script.Parent.useTrustedFriendCandidateRowViewModel)

local View = Foundation.View

local function TrustedFriendCandidateRow(props)
	local v = useTrustedFriendCandidateRowViewModel(props)
	local ref = React.useRef(nil)

	useImpressionsTagger(ref, props.impressionsTag, props.absolutePosition)

	return React.createElement(View, { tag = "size-full-0 auto-y", ref = ref }, {
		Row = props.createRow(v)
	})
end

return TrustedFriendCandidateRow
