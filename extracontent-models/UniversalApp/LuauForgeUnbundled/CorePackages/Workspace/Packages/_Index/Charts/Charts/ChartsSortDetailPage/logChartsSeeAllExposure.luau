local IXPService = game:GetService("IXPService")

local defineFastString = game:DefineFastString(
	"SduiChartsSeeAllIxpLayer",
	"PlayerApp.Discovery.Charts.SeeAll.Exposure"
)

local function logChartsSeeAllExposure()
	IXPService:LogFlagLinkedUserLayerExposure(defineFastString)
end

return logChartsSeeAllExposure
