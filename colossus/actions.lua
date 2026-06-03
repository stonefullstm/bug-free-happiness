local utils = require("utils")

local actions = {}

actions.list = {}

function actions.build()
	actions.list = {}

	local bodyAttack = {
		description = "Atacar com o corpo",
		requirement = nil,

		execute = function(playerData, creatureData)
			-- Calcula o sucesso do ataque com base na velocidade do jogador e da criatura
			local successChance = playerData.speed == 0 and 1 or creatureData.speed / playerData.speed
			local success = math.random() <= successChance
			-- Calcula o dano causado ao jogador
			local rawDamage = creatureData.attack - math.random() * playerData.defense
			local damage = math.max(1, math.ceil(rawDamage))
			-- Apresenta o resultado do ataque
			if success then
				print(string.format("%s atacou e causou %d pontos de dano!", creatureData.name, damage))
				-- Aplica o dano ao jogador
				playerData.health = playerData.health - damage
				local healthRate = math.floor((playerData.health / playerData.maxHealth) * 10)
				print(string.format("%s: %s", playerData.name, utils.getProgressBar(healthRate)))
			else
				print(string.format("%s errou o ataque!", creatureData.name))
			end
		end,
	}

	local sonarAttack = {
		description = "Ataque sônico",
		requirement = nil,

		execute = function(playerData, creatureData)
			local rawDamage = creatureData.attack - math.random() * playerData.defense
			local damage = math.max(1, math.ceil(rawDamage))
			playerData.health = playerData.health - damage
			print(string.format("%s usou ataque sônico e causou %d pontos de dano!", creatureData.name, damage))
			local healthRate = math.floor((playerData.health / playerData.maxHealth) * 10)
			print(string.format("%s: %s", playerData.name, utils.getProgressBar(healthRate)))
		end,
	}

	local waitAction = {
		description = "Aguardar",
		requirement = nil,

		execute = function(playerData, creatureData)
			_ = playerData
			print(string.format("%s decidiu aguardar. Aguardando o próximo turno...", creatureData.name))
		end,
	}
	actions.list[#actions.list + 1] = bodyAttack
	actions.list[#actions.list + 1] = sonarAttack
	actions.list[#actions.list + 1] = waitAction
end

function actions.getValidActions(playerData, creatureData)
	_ = playerData -- Para evitar warnings de variável não utilizada, já que atualmente não há ações que dependam dos dados da criatura
	local validActions = {}
	for _, action in ipairs(actions.list) do
		if action.requirement == nil or action.requirement(creatureData) then
			table.insert(validActions, action)
		end
	end
	return validActions
end

return actions
