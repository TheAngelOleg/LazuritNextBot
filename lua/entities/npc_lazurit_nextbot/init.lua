AddCSLuaFile("shared.lua")
AddCSLuaFile("cl_init.lua")
include("shared.lua")

function ENT:Initialize()
    self:SetModel("models/player/kleiner.mdl")
    self:SetHealth(1000)
    self:SetCollisionBounds(Vector(-24, -24, 0), Vector(24, 24, 108))
    self:SetSolid(SOLID_BBOX)
    self:SetCollisionGroup(COLLISION_GROUP_NPC)
    self.loco:SetDesiredSpeed(600)
    self.loco:SetAcceleration(1600)
    self.loco:SetDeceleration(1200)
    self.loco:SetJumpHeight(120)
end

function ENT:FindTarget()
    local nearest, nearestDistance

    for _, player in ipairs(player.GetAll()) do
        if player:Alive() then
            local distance = self:GetRangeTo(player:GetPos())
            if not nearestDistance or distance < nearestDistance then
                nearest, nearestDistance = player, distance
            end
        end
    end

    return nearest
end

function ENT:Think()
    local target = self:FindTarget()

    if IsValid(target) then
        self.loco:SetDesiredSpeed(600)
        self.loco:FaceTowards(target:GetPos())

        if self:GetRangeTo(target:GetPos()) <= 95 then
            if (self.NextAttack or 0) <= CurTime() then
                target:TakeDamage(100000, self, self)
                self.NextAttack = CurTime() + 0.5
            end
        else
            self.loco:Approach(target:GetPos(), 1)

            if (self.NextProgressCheck or 0) <= CurTime() then
                local position = self:GetPos()
                local madeProgress = self.LastProgressPosition
                    and position:DistToSqr(self.LastProgressPosition) >= 64

                if not madeProgress
                    and self.LastProgressPosition
                    and (self.NextJump or 0) <= CurTime()
                    and self.loco:IsOnGround() then
                    self.loco:Jump()
                    self.NextJump = CurTime() + 1
                end

                self.LastProgressPosition = position
                self.NextProgressCheck = CurTime() + 0.25
            end
        end
    else
        self.LastProgressPosition = nil
        self.loco:SetDesiredSpeed(0)
    end

    self:NextThink(CurTime())
    return true
end

function ENT:RunBehaviour()
    while true do
        coroutine.wait(1)
    end
end

function ENT:HandleStuck()
    self.loco:ClearStuck()
end
