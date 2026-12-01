local parent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(parent.React)

local FundedErrorDialogView = require(script.Parent.FundedErrorDialogView)
local useFundedErrorDialogViewModel = require(script.Parent.useFundedErrorDialogViewModel)

local function FundedErrorDialogContainer(p)
	local v = useFundedErrorDialogViewModel(p)
	return React.createElement(FundedErrorDialogView, v)
end

return FundedErrorDialogContainer
