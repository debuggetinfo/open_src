local Players = cloneref(game:GetService("Players"))

local ViewmodelController = Players.LocalPlayer.Character:WaitForChild("ViewmodelController")
local Senv = getsenv(ViewmodelController)

local No_Recoil = true

local RecoilInputMult; RecoilInputMult = hookfunction(Senv.recoilInputMult, function(...)
	if No_Recoil then
		return 0
	end
  return RecoilInputMult(...)
end)

Players.LocalPlayer.CharacterAdded:Connect(function(Character)
	local ViewmodelController = Character:WaitForChild("ViewmodelController")
	local Senv = getsenv(ViewmodelController)
	local RecoilInputMult; RecoilInputMult = hookfunction(Senv.recoilInputMult, function(...)
		if No_Recoil then
			return 0
		end
    return RecoilInputMult(...)
	end)
end)
