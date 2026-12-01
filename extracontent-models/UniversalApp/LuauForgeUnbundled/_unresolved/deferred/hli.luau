local animationAutoplayTuning = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCatalog").Components.loadAnimationAutoplay().AnimationAutoplayTuning

return {
	TWEEN_INFO = TweenInfo.new(
		animationAutoplayTuning.crossfadeSeconds,
		Enum.EasingStyle.Cubic,
		Enum.EasingDirection.InOut
	)
}
