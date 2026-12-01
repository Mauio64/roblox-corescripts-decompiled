local v = game:DefineFastFlag("SduiSearchGuidedPills", false)
	and require(script.Parent.FFlagSduiOptionSelectorCollection)

if v then
	local FFlagSduiStreamingRefreshReplacesInputData = require(script.Parent.FFlagSduiStreamingRefreshReplacesInputData)
	return FFlagSduiStreamingRefreshReplacesInputData and require(script.Parent.FFlagSduiReleaseSearchResultsPageState)
end

return v
