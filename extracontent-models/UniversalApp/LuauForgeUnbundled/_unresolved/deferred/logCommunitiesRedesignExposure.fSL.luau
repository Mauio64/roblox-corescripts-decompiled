local ixpServiceWrapper = require("@luauforge/bundled/fNf").IXPServiceWrapper

local defineFastString = game:DefineFastString(
	"GroupOverviewPaneIxpLayer",
	"UserCommunities.Groups.OverviewRedesign"
)

local function logCommunitiesRedesignExposure()
	if defineFastString == "" then
		return
	end

	ixpServiceWrapper:LogFlagLinkedUserLayerExposure(defineFastString)
end

return logCommunitiesRedesignExposure
