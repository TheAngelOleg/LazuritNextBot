if SERVER then
    resource.AddFile("sound/lazurit_nextbot/bee_lazur.wav")

    hook.Add("PlayerDeath", "LazuritNextBotKillSound", function(victim, _, attacker)
        if IsValid(attacker) and attacker:GetClass() == "npc_lazurit_nextbot" then
            victim:EmitSound("lazurit_nextbot/bee_lazur.wav", 80, 100, 1, CHAN_AUTO)
        end
    end)
end
