local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/CloudClientOffer/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/CloudClientOffer/React")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/CloudClientOffer/Localization").Hooks.useLocalization

local CloudClientOfferSheetText = require("@game/CorePackages/Workspace/Packages/_Index/CloudClientOffer/CloudClientOffer/Components/CloudClientOfferSheetText")
require("@game/CorePackages/Workspace/Packages/_Index/CloudClientOffer/CloudClientOffer/createCloudClientOffer")

local button = Foundation.Button
local buttonVariant = Foundation.Enums.ButtonVariant
local sheet = Foundation.Sheet
local text = Foundation.Text
local view = Foundation.View

local function CloudClientOfferSheet(props)
	local v5 = CloudClientOfferSheetText[props.offerKind]
	local features = {
		title = v5.title,
		body = v5.body,
		accept = v5.accept,
		decline = v5.decline
	}

	for k, feature in v5.features do
		features[`feature{k}`] = feature
	end

	local v6 = useLocalization(features)

	local ref = React.useRef(props.onUnmount)
	ref.current = props.onUnmount
	React.useEffect(function()
		return function()
			local current = ref.current

			if current ~= nil then
				current()
			end
		end
	end, {})

	local children = {
		Body = React.createElement(text, {
			LayoutOrder = 1,
			Text = v6.body,
			tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default"
		})
	}

	for k in v5.features do
		children[`Feature{k}`] = React.createElement(text, {
			LayoutOrder = 1 + k,
			Text = v6[`feature{k}`],
			tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-emphasis"
		})
	end

	return React.createElement(
		sheet.Root,
		{
			preferCenterSheet = true,
			onClose = props.onDismiss,
			testId = "cloud-client-offer-sheet"
		},
		{
			Header = React.createElement(sheet.Header, { hasCloseAffordance = true }, {
				Title = React.createElement(text, {
					Text = v6.title,
					tag = "auto-xy text-heading-medium text-align-x-left content-emphasis"
				})
			}),
			Content = React.createElement(sheet.Content, nil, {
				Layout = React.createElement(
					view,
					{ tag = "col gap-medium size-full-0 auto-y" },
					children
				)
			}),
			Actions = React.createElement(sheet.Actions, nil, {
				Layout = React.createElement(view, {
					tag = "col gap-small size-full-0 auto-y"
				}, {
					Accept = React.createElement(button, {
						LayoutOrder = 1,
						text = v6.accept,
						variant = buttonVariant.Emphasis,
						width = UDim.new(1, 0),
						onActivated = props.onAccept,
						testId = "cloud-client-offer-sheet-try-now"
					}),
					Decline = React.createElement(button, {
						LayoutOrder = 2,
						text = v6.decline,
						variant = buttonVariant.Utility,
						width = UDim.new(1, 0),
						onActivated = props.onDecline,
						testId = "cloud-client-offer-sheet-join-without"
					})
				})
			})
		}
	)
end

return CloudClientOfferSheet
