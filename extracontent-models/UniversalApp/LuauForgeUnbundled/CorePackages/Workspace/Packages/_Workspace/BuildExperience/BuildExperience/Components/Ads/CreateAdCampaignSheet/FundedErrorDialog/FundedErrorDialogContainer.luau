local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local FundedErrorDialogView = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Ads/CreateAdCampaignSheet/FundedErrorDialog/FundedErrorDialogView")
local useFundedErrorDialogViewModel = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Ads/CreateAdCampaignSheet/FundedErrorDialog/useFundedErrorDialogViewModel")

local function FundedErrorDialogContainer(p2)
	local v5 = useFundedErrorDialogViewModel(p2)
	return React.createElement(FundedErrorDialogView, v5)
end

return FundedErrorDialogContainer
