local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local parent = ProfilePlatform.Parent

local React = require(parent.React)
require(parent.EditProfileBackground)
local GetInspectAvatarHeroStore = require(ProfilePlatform.Stores.GetInspectAvatarHeroStore)

local function useInspectAvatarHeroRegistration(current: string)
	local ref = React.useRef(nil)
	local ref2 = React.useRef(current)
	ref2.current = current

	local v = React.useCallback(function(scene)
		if ref2.current ~= current then
			return
		end

		ref.current = { userId = current, scene = scene }
		GetInspectAvatarHeroStore(false).setScene(current, scene)
	end, { current })

	React.useEffect(function()
		return function()
			local current2 = ref.current

			if current2 and current2.userId == current then
				GetInspectAvatarHeroStore(false).clearScene(current, current2.scene)
				ref.current = nil
			end
		end
	end, { current })

	return v
end

return useInspectAvatarHeroRegistration
