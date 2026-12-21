--[[

Мне лень целиком переносить в этот аддон netstream с дбг

]]--

resource.AddWorkshop('3593320375') -- Dobrograd View 2025

util.AddNetworkString('dbg-view.setFov')
util.AddNetworkString('dbg-quickLook')
util.AddNetworkString('dbg-view.button')

-- in singleplayer PlayerButtonDown/Up are predicted hooks that run only on the server, so pass the keys
-- on to the client, where free look, the sights toggle and the weapon binds handle them
if game.SinglePlayer() then
	local function relayButton(ply, button, down)
		net.Start('dbg-view.button')
			net.WriteUInt(button, 16)
			net.WriteBool(down)
		net.Send(ply)
	end
	hook.Add('PlayerButtonDown', 'dbg-view.singleplayer', function(ply, button) relayButton(ply, button, true) end)
	hook.Add('PlayerButtonUp', 'dbg-view.singleplayer', function(ply, button) relayButton(ply, button, false) end)
end

local pmeta = FindMetaTable('Player')
local setFov = pmeta.SetFOV

function pmeta:SetFOV(fov, time, requester)
	if setFov then setFov(self, fov, time, requester) end
	local data = {}
	data.fov = fov
	data.time = time or 0
	net.Start('dbg-view.setFov')
	net.WriteTable(data)
	net.Send(self)
end

net.Receive('dbg-quickLook', function(len, ply)
	if ply:IsFrozen() then return end

	local doFreeze = true

	if doFreeze then ply:Freeze(true) end

	timer.Simple(3.8, function()
		if not IsValid(ply) then return end
		if doFreeze then ply:Freeze(false) end
	end)

end)
