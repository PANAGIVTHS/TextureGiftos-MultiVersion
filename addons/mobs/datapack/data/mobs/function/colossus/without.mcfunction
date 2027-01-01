# As it, when the arm has come down: nothing of it is left on the model
execute on passengers if entity @s[tag=mobs.is_arm_l] run kill @s
execute on passengers if entity @s[tag=mobs.is_fore_l] run kill @s
execute on passengers if entity @s[tag=mobs.is_hand_l] run kill @s
execute positioned ~2 ~ ~1 if block ~ ~1 ~ #mobs:open run function mobs:colossus/own_hand
execute positioned ~-2 ~ ~1 if block ~ ~1 ~ #mobs:open run function mobs:colossus/own_hand
