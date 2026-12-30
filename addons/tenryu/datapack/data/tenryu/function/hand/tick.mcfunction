# The sheath is in the left hand only while the drawn sword is held
execute if items entity @s weapon.mainhand *[custom_data~{tenryu:"drawn"}] unless items entity @s weapon.offhand * run loot replace entity @s weapon.offhand loot tenryu:left_hand
execute unless items entity @s weapon.mainhand *[custom_data~{tenryu:"drawn"}] if items entity @s weapon.offhand *[custom_data~{tenryu:"left_hand"}] run item replace entity @s weapon.offhand with minecraft:air
execute if items entity @s container.* *[custom_data~{tenryu:"left_hand"}] run clear @s *[custom_data~{tenryu:"left_hand"}]
execute if items entity @s player.cursor *[custom_data~{tenryu:"left_hand"}] run item replace entity @s player.cursor with minecraft:air
