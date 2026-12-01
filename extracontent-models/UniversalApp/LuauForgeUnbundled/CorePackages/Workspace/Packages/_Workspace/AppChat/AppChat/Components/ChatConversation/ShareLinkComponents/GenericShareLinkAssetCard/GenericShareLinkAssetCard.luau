local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")

local AssetCardView = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/AssetCardView/AssetCardView")
local useGenericShareLinkAssetCardViewModel = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/ShareLinkComponents/GenericShareLinkAssetCard/useGenericShareLinkAssetCardViewModel")

local function GenericShareLinkAssetCard(p2)
	local v5 = useGenericShareLinkAssetCardViewModel(p2)
	return React.createElement(AssetCardView, v5)
end

return React.memo(GenericShareLinkAssetCard)
