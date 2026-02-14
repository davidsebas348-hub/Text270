-- =========================
-- TOGGLE PROMPT DISTANCE
-- =========================

if _G.PROMPT_DISTANCE then
	-- 🔴 APAGAR
	_G.PROMPT_DISTANCE = false
	print("Prompt Distance OFF")

	for _, obj in pairs(workspace:GetDescendants()) do
		if obj:IsA("ProximityPrompt") then
			obj.MaxActivationDistance = 10 -- valor normal default
		end
	end

	return
end

-- 🟢 ENCENDER
_G.PROMPT_DISTANCE = true
print("Prompt Distance ON")

for _, obj in pairs(workspace:GetDescendants()) do
	if obj:IsA("ProximityPrompt") then
		obj.MaxActivationDistance = 20
	end
end

if not _G.PROMPT_DISTANCE_CONNECTION then
	_G.PROMPT_DISTANCE_CONNECTION = workspace.DescendantAdded:Connect(function(obj)
		if _G.PROMPT_DISTANCE and obj:IsA("ProximityPrompt") then
			obj.MaxActivationDistance = 20
		end
	end)
end
