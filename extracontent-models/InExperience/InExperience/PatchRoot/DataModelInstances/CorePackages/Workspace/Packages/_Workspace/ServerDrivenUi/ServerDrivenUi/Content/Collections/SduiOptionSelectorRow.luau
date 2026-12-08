local parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(parent.React)
local SharedFlags = require(parent.SharedFlags)
local FFlagSduiOptionSelectorFeed = SharedFlags.FFlagSduiOptionSelectorFeed
local OptionSelectorFeedContext = require(script.Parent.OptionSelectorFeedContext)
local useOptionSelectorRow = require(script.Parent.useOptionSelectorRow)

local function SduiOptionSelectorRow(p)
	local v

	if FFlagSduiOptionSelectorFeed then
		v = React.useContext(OptionSelectorFeedContext)
	end

	return (useOptionSelectorRow(p, v))
end

return React.memo(SduiOptionSelectorRow)
