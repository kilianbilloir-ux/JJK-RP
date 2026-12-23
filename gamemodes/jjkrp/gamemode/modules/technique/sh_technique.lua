-- JJK RP : techniques occultes (partagé)
-- Registre des techniques. Le serveur décide de tout (coût, cooldown, effet).
-- Le client ne fait qu'envoyer une demande d'utilisation.
--
-- JJKRP.Technique.Register(id, {
--     name = "Nom affiché",
--     cost = 50,          -- énergie dépensée
--     cooldown = 5,       -- secondes
--     OnUse = function(ply) return true end, -- serveur ; false = annulé, énergie rendue
-- })

JJKRP.Technique = JJKRP.Technique or {}
local T = JJKRP.Technique
T.List = T.List or {}
T.Order = T.Order or {}

function T.Register(id, data)
	assert(isstring(id) and #id > 0 and #id <= 32, "identifiant de technique invalide")
	if not T.List[id] then T.Order[#T.Order + 1] = id end
	data.id = id
	data.name = data.name or id
	data.cost = data.cost or 0
	data.cooldown = data.cooldown or 1
	T.List[id] = data
end

function T.Get(id) return T.List[id] end

-- Techniques de base ----------------------------------------------------------

-- Renforcement : l'énergie coule dans le corps, vitesse accrue quelques secondes.
T.Register("renforcement", {
	name = "Renforcement occulte",
	cost = 80,
	cooldown = 15,
	duration = 6,
	speedMul = 1.35,
	OnUse = SERVER and function(ply, tech)
		if ply.JJKRP_Boosted then return false end
		local walk, run = ply:GetWalkSpeed(), ply:GetRunSpeed()
		ply.JJKRP_Boosted = true
		ply:SetWalkSpeed(walk * tech.speedMul)
		ply:SetRunSpeed(run * tech.speedMul)
		timer.Create("JJKRP.Tech.Boost." .. ply:EntIndex(), tech.duration, 1, function()
			if not IsValid(ply) then return end
			ply.JJKRP_Boosted = nil
			ply:SetWalkSpeed(walk)
			ply:SetRunSpeed(run)
		end)
		return true
	end or nil,
})

-- Frappe occulte : coup chargé d'énergie à courte portée.
T.Register("frappe", {
	name = "Frappe occulte",
	cost = 40,
	cooldown = 3,
	range = 90,
	damage = 60,
	OnUse = SERVER and function(ply, tech)
		local tr = util.TraceHull({
			start = ply:GetShootPos(),
			endpos = ply:GetShootPos() + ply:GetAimVector() * tech.range,
			filter = ply,
			mins = Vector(-8, -8, -8), maxs = Vector(8, 8, 8),
			mask = MASK_SHOT_HULL,
		})
		local target = tr.Entity
		if not IsValid(target) then return false end -- coup dans le vide : énergie rendue
		local dmg = DamageInfo()
		dmg:SetAttacker(ply)
		dmg:SetInflictor(ply)
		dmg:SetDamage(tech.damage)
		dmg:SetDamageType(DMG_CLUB)
		dmg:SetDamageForce(ply:GetAimVector() * 8000)
		dmg:SetDamagePosition(tr.HitPos)
		target:TakeDamageInfo(dmg)
		ply:EmitSound("physics/body/body_medium_impact_hard" .. math.random(1, 6) .. ".wav")
		return true
	end or nil,
})
