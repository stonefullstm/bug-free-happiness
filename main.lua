-- dependencies
local player = require("player.player")
local colossus = require("colossus.colossus")
local playerActions = require("player.actions")
local colossusActions = require("colossus.actions")
local utils = require("utils")

-- header
print([[
================================================================
            _
 _         | |
| | _______| |---------------------------------------------\
|:-)_______|==[]============================================>
|_|        | |---------------------------------------------/
           |_|

---------------------------------------------------------------

                       SIMULADOR DE BATALHA

===============================================================
       Você empunha sua espada e se prepara para lutar.
                        É hora da batalha.
  ]])

-- Obter definições da criatura e do jogador
local boss = colossus

-- Apresentar a criatura
utils.printCreature(boss)

playerActions.build()
colossusActions.build()
-- Initialize random seed
math.randomseed(os.time())
-- Começar o loop da batalha
while true do
	-- Mostrar ações do jogador
	print()
	print("O que você deseja fazer?")
	local validPlayerActions = playerActions.getValidActions(player, boss)
	for i, action in ipairs(validPlayerActions) do
		print(string.format("%d. %s", i, action.description))
	end

	local chosenActionIndex = utils.ask()
	local chosenAction = validPlayerActions[chosenActionIndex]
	local isValidAction = chosenAction ~= nil

	-- Simular o turno do jogador
	if isValidAction then
		chosenAction.execute(player, boss)
	else
		print("Sua ação é inválida. Você perdeu a vez!")
	end

	if boss.health <= 0 then
		break
	end
	-- Simular o turno do boss
	print()
	local validBossActions = colossusActions.getValidActions(player, boss)
	local bossAction = validBossActions[math.random(#validBossActions)]
	bossAction.execute(player, boss)

	if player.health <= 0 then
		break
	end
end

-- Processar condições de vitória e derrota
if player.health <= 0 then
	print()
	print("---------------------------------------------------------------------")
	print()
	print("😭")
	print(string.format("%s não foi capaz de vencer %s.", player.name, boss.name))
	print("Quem sabe na próxima vez...")
	print()
elseif boss.health <= 0 then
	print()
	print("---------------------------------------------------------------------")
	print()
	print("🥳")
	print(string.format("%s prevaleceu e venceu %s.", player.name, boss.name))
	print("Parabéns!!!")
	print()
end
