local Shared = require(script.Parent.Parent.Shared)
local Colors = require(script.Parent.Colors)

return function(scale)
	local tokens = Shared.Tokens(scale)
	local typography = Shared.Typography(scale)
	return {
		Assets = {
			App = { BackgroundImage = "themes/halloween2026_app_background" },
			TopBar = { CenterImage = nil },
			Wordmark = {
				Height = 20 * scale,
				Image = "themes/default_top_bar_wordmark",
				Tinted = true
			}
		},
		Color = Shared.withExtended(Colors.Dark()),
		Config = {
			ColorMode = { Name = "Dark", IsDark = "true", IsLight = "false" },
			Text = {
				Font = "rbxasset://fonts/families/BuilderSans.json",
				Interval = 5.04 * scale,
				InverseScale = 50 / 63,
				NominalScale = 1.26,
				Scale = scale
			},
			Theme = {
				Name = "Halloween2026",
				Text = {
					Font = "rbxasset://fonts/families/BuilderSans.json",
					FontWeight = {
						FontWeight_300 = "Light",
						FontWeight_400 = "Regular",
						FontWeight_500 = "Medium",
						FontWeight_600 = "SemiBold",
						FontWeight_700 = "Bold",
						FontWeight_800 = "ExtraBold"
					},
					NominalScale = 1.26
				},
				IsClassic = "false",
				IsDefault = "false",
				IsFoundation = "false",
				IsKids = "false",
				IsUIBlox = "false"
			},
			UI = { Interval = 4, Scale = scale, StrokeBase = 1 }
		},
		DarkMode = Colors.Dark(),
		Ease = tokens.Ease,
		FontSize = typography.FontSize,
		FontWeight = typography.FontWeight,
		Gap = tokens.Gap,
		Gutter = tokens.Gutter,
		IconSize = tokens.IconSize,
		InputSize = tokens.InputSize,
		Inverse = Colors.Light(),
		LetterSpacing = tokens.LetterSpacing,
		LightMode = Colors.Light(),
		LineHeight = typography.LineHeight,
		Margin = tokens.Margin,
		Padding = tokens.Padding,
		Platform = tokens.Platform,
		Radius = tokens.Radius,
		Size = tokens.Size,
		Stroke = tokens.Stroke,
		Time = tokens.Time,
		ToggleSize = tokens.ToggleSize,
		Typography = typography.Typography
	}
end
