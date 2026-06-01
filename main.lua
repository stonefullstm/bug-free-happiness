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

print(player.name .. " vs " .. colossus.name)
utils.printCreature(colossus)
