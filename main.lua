-- dependencies
local player = require("definitions.player")
local colossus = require("definitions.colossus")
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

-- Começar o loop da batalha
while player.health > 0 and boss.health > 0 do
	-- Mostrar ações do jogador
	-- TODO

	-- Simular o turno do jogador
	-- TODO

	-- Simular o turno do boss
	-- TODO
end
