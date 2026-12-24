ENT.Base = "base_nextbot"
ENT.Type = "nextbot"
ENT.PrintName = "Лазурит"
ENT.Category = "NextBot"
ENT.Spawnable = true
ENT.AdminOnly = false

if CLIENT then
    local portrait = Material("lazurit_nextbot/lazurit.png", "smooth noclamp")

    function ENT:Draw()
        render.SetMaterial(portrait)
        render.DrawSprite(self:GetPos() + Vector(0, 0, 54), 96, 108, color_white)
    end
end
