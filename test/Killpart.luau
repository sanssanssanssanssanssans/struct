-- Used On Yangpa AJ ( Co-owner is me!! )
local Struct = require(script.Parent.Parent.src.main)

local Config = Struct.define("KillPartConfig", {
	mode     = { type = "string", default = "kill" }, 
	damage   = { type = "number", default = 100 },
	cooldown = { type = "number", default = 0.2 },
})

local M = {}

function M.Attach(part: BasePart, cfgTable: table?)
	local cfg = Config.new(cfgTable or {})
	local lastAt: {[Instance]: number} = {}

	part.Touched:Connect(function(hit: BasePart)
		local char = hit and hit.Parent
		if not char then return end
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not hum or hum.Health <= 0 then return end

		local now = os.clock()
		if (lastAt[hum] or 0) + cfg.cooldown > now then return end
		lastAt[hum] = now

		if cfg.mode == "damage" then
			hum:TakeDamage(cfg.damage)
		else
			hum.Health = 0
		end
	end)
end

return M
