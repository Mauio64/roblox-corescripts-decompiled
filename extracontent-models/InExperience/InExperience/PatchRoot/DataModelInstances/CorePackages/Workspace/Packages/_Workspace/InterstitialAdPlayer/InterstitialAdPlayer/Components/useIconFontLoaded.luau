local parent = script:FindFirstAncestor("InterstitialAdPlayer").Parent

local BuilderIcons = require(parent.BuilderIcons)
local React = require(parent.React)

local function useIconFontLoaded(callback)
	local state, setState = React.useState(false)
	React.useEffect(function()
		local v = {}

		for _, v2 in BuilderIcons.IconVariant do
			local textLabel = Instance.new("TextLabel")
			textLabel.FontFace = BuilderIcons.Font[v2]
			textLabel.Text = "x"
			table.insert(v, textLabel)
		end

		local flag = true
		local function stopWaiting() -- 1 equivalent call inferred from this helper
			if flag then
				setState(true)
			end
		end
		task.spawn(function()
			pcall(callback, v)

			for _, v2 in v do
				v2:Destroy()
			end

			stopWaiting() -- inferred equivalent call
		end)
		local thread = task.delay(2, stopWaiting)
		return function()
			flag = false
			task.cancel(thread)
		end
	end, { callback })
	return state
end

return useIconFontLoaded
