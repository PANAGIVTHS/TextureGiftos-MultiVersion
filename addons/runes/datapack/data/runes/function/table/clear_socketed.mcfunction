clear @s *[custom_data~{socketed:1b,wild_slot:0b}]
execute if items entity @s player.cursor *[custom_data~{socketed:1b,wild_slot:0b}] run item replace entity @s player.cursor with minecraft:air
