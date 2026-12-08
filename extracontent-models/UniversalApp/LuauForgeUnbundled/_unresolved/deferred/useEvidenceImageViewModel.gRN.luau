local ContentProvider = game:GetService("ContentProvider")
local HttpService = game:GetService("HttpService")

local module = require("@luauforge/deferred/gQQ")
local useBinding = module.useBinding
local useCallback = module.useCallback
local useEffect = module.useEffect
local useMemo = module.useMemo
local useState = module.useState

local constants = require("@luauforge/deferred/gQL").Constants
local module2 = require("@luauforge/deferred/gQV")

require("@luauforge/deferred/gRM")

local function isValidContentId(p2)
	return (pcall(function()
		return ContentProvider:GetAssetFetchStatusChangedSignal(p2)
	end))
end

local function useEvidenceImageViewModel(p2)
	local url = p2.url

	local v5 = useMemo(function()
		local v6 = url
		return (pcall(function()
			return ContentProvider:GetAssetFetchStatusChangedSignal(v6)
		end))
	end, { url })

	local state, setState = useState(nil)

	local v6 = useCallback(function(p3)
		setState({ url = url, assetStatus = p3 })
	end, { url })

	local assetStatus = if state and state.url == url then state.assetStatus else nil
	local v7

	if v5 then
		if assetStatus and assetStatus ~= Enum.AssetFetchStatus.Success then
			v7 = assetStatus.Name
		else
			v7 = nil
		end
	else
		v7 = "InvalidContentId"
	end

	useEffect(function()
		if v7 then
			module2({
				eventType = constants.EVENT_TYPES.EvidenceImageLoadFailed,
				additionalInfo = HttpService:JSONEncode({ reason = v7 })
			})
		end
	end, { v7 })

	local v8, v9 = useBinding(0)
	local v10 = useCallback(function(p3)
		v9(p3.AbsoluteSize.X)
	end, {})

	return {
		image = url,
		status = v7 and "Failed" or assetStatus and "Loaded" or "Loading",
		size = useMemo(function()
			return v8:map(function(p3)
				return UDim2.new(0.5, 0, 0, p3)
			end)
		end, { v8 }),
		onAbsoluteSizeChanged = v10,
		onLoaded = v6,
		layoutOrder = p2.layoutOrder
	}
end

return useEvidenceImageViewModel
