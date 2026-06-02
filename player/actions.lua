local actions = {}

actions.list = {}

function actions.build()
	actions.list = {}
	local swordAttack = {
		description = "Atacar com a espada",
		requirement = nil,
		execute = function(playerData, creatureData)
			-- Determina a chance de sucesso com base na velocidade do jogador e da criatura
			local successChance = creatureData.speed == 0 and 1 or playerData.speed / creatureData.speed
			local success = math.random() <= successChance
			-- Calcula o dano com base no ataque do jogador e na defesa da criatura
			local rawDamage = playerData.attack - math.random() * creatureData.defense
			local damage = math.max(1, math.ceil(rawDamage))
			-- Apresenta o resultado do ataque
			if success then
				print(string.format("Você atacou com a espada e causou %d pontos de dano!", damage))
				-- Aplica o dano à criatura
				creatureData.health = creatureData.health - damage
			else
				print("Errou o ataque!")
			end
		end,
	}

	local regenPotion = {
		description = "Usar poção de cura",
		requirement = function(playerData)
			return playerData.potions > 0
		end,
		execute = function(playerData, creatureData)
			_ = creatureData -- Para evitar warnings de variável não utilizada, já que atualmente a poção de cura não depende dos dados da criatura
			local regenPoints = 5
			playerData.health = math.min(playerData.maxHealth, playerData.health + regenPoints)
			playerData.potions = playerData.potions - 1
			print("Você usou uma poção de cura e recuperou " .. regenPoints .. " pontos de vida!")
		end,
	}
	-- Popula a lista de ações com o ataque de espada
	actions.list[#actions.list + 1] = swordAttack
	actions.list[#actions.list + 1] = regenPotion
end

function actions.getValidActions(playerData, creatureData)
	_ = creatureData -- Para evitar warnings de variável não utilizada, já que atualmente não há ações que dependam dos dados da criatura
	local validActions = {}
	for _, action in ipairs(actions.list) do
		if not action.requirement or action.requirement(playerData) then
			table.insert(validActions, action)
		end
	end
end

return actions
