local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/React")
local fFlagSduiOptionSelectorFeed = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagSduiOptionSelectorFeed
local OptionSelectorFeedContext = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/ServerDrivenUi/Content/Collections/OptionSelectorFeedContext")
local useOptionSelectorRow = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/ServerDrivenUi/Content/Collections/useOptionSelectorRow")

local function SduiOptionSelectorRow(p2)
	local v5 = if fFlagSduiOptionSelectorFeed then React.useContext(OptionSelectorFeedContext) else nil
	return (useOptionSelectorRow(p2, v5))
end

return React.memo(SduiOptionSelectorRow)
