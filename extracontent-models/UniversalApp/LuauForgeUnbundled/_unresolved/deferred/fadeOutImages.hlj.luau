local TweenService = game:GetService("TweenService")

local function fadeOutImages(folder, tweenInfo)
	local imageTransparenciesByGuiObject = {}
	local tweens = {}

	for i, guiObject in folder:GetDescendants() do
		if not (guiObject:IsA("ImageLabel") or guiObject:IsA("ImageButton")) then
			continue
		end

		imageTransparenciesByGuiObject[guiObject] = guiObject.ImageTransparency
		local tween = TweenService:Create(guiObject, tweenInfo, {
			ImageTransparency = 1
		})
		table.insert(tweens, tween)
		tween:Play()
	end

	return function()
		for k, v5 in tweens do
			v5:Cancel()
		end

		for k, v5 in imageTransparenciesByGuiObject do
			k.ImageTransparency = v5
		end
	end
end

return fadeOutImages
