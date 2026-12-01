local parent = script:FindFirstAncestor("InterstitialAdPlayer").Parent

local React = require(parent.React)

local extended = React.Component:extend("ReportAdErrorBoundary")

function extended.getDerivedStateFromError(_)
	return { hasError = true }
end

function extended:init()
	self.state = { hasError = false }
end

function extended.componentDidCatch(p)
	p.props.onError()
end

function extended.render(p)
	return if not p.state.hasError then p.props.children else nil
end

return extended
