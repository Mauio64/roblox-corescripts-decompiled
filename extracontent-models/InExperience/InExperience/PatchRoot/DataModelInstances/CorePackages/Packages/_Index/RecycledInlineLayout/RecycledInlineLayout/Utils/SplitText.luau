local frozen = table.freeze({ Word = "Word", Symbol = "Symbol" })

local function isWhitespace(value: string): boolean -- 1 equivalent call inferred from this helper
	return value:match("%s") ~= nil
end

local function codepointEnd(text: string, codepointIndex: number) -- 1 equivalent call inferred from this helper
	local v = utf8.offset(text, codepointIndex + 1)

	if v == nil then
		return #text
	end

	return v - 1
end

local function newState(text: string) -- 2 equivalent calls inferred from this helper
	return {
		_text = text,
		_initialGuess = 1,
		_index = 1,
		_codepointIndex = 1,
		_step = 0,
		direction = 1
	}
end

local v = {}

function v.new(text: string, p: number, p2: number, p3: number)
	local state = newState(text) -- inferred equivalent call
	state._initialGuess = v._guessInitialBreak(state, p, p2, p3)
	state._index = state._initialGuess
	v.setDirection(state, 1)
	return state
end

function v:_guessInitialBreak(_: number, p: number, p2: number)
	return (math.max(math.floor(#self._text * p2 / p), 1))
end

function v:findPossibleBreak()
	local index = self._index

	while self.direction == 1 and index <= #self._text or self.direction == -1 and index > 0 do
		if isWhitespace(self._text:sub(index, index)) then -- inferred equivalent call
			self._index = index + self._step
			return index - 1
		end

		index += self._step
	end

	return index
end

function v:setDirection(direction: number)
	self.direction = direction

	if direction ~= 1 then
		self._index = self._initialGuess
	end

	self._step = direction == 1 and 1 or -1
end

local v2 = {}

function v2.new(text: string, p: number, p2: number, p3: number)
	local state = newState(text) -- inferred equivalent call
	state._initialGuess = v2._guessInitialBreak(state, p, p2, p3)
	state._codepointIndex = state._initialGuess
	return state
end

function v2._guessInitialBreak(_, p: number, p2: number, p3: number)
	return (math.max(math.floor(p * p3 / p2), 1))
end

function v2:findPossibleBreak()
	self._codepointIndex += self._step
	return codepointEnd(self._text, self._codepointIndex) -- inferred equivalent call
end

function v2:setDirection(direction: number)
	self.direction = direction
	self._step = direction == 1 and 1 or -1
end

local function splitWith(data, callback, value: string, p: number, p2: number, p3: number)
	local v3 = data.new(value, p, p2, p3)

	local v4 = data.findPossibleBreak(v3)
	local v5 = value:sub(1, v4)
	local v6 = p3 < callback(v5) and -1 or 1

	data.setDirection(v3, v6)
	local v7 = v4
	local count = 0

	while count < p do
		v4 = data.findPossibleBreak(v3)
		v5 = value:sub(1, v4)
		local v8 = p3 < callback(v5) and -1 or 1

		if v6 == v8 then
			count += 1
			v7 = v4
			v6 = v8
		elseif v6 == 1 then
			return value:sub(1, v7), v7
		else
			break
		end
	end

	return v5, v4
end

return {
	split = function(p: string, callback, value: string, p2: number)
		local v3 = utf8.len(value)

		if v3 == nil then
			warn("Failed to get string length, it is probably malformed or non utf8")
			return value
		end

		local v4 = callback(value)

		if v4 <= p2 then
			return value
		end

		local v5 = if p == frozen.Word then v else v2
		local v6, v7 = splitWith(v5, callback, value, v3, v4, p2)

		if v7 == 0 or v7 == #value then
			return value
		end

		return v6, (value:sub(v7 + 1))
	end,
	SplitBy = frozen
}
