local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local React = require(parent.React)

local AssetCardView = require(AppChat.Components.ChatConversation.AssetCardView.AssetCardView)
local useGenericShareLinkAssetCardViewModel = require(script.Parent.useGenericShareLinkAssetCardViewModel)

local function GenericShareLinkAssetCard(p)
	local v = useGenericShareLinkAssetCardViewModel(p)
	return React.createElement(AssetCardView, v)
end

return React.memo(GenericShareLinkAssetCard)
