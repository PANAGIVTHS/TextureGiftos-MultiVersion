# The stolen head bursts, and its own is below it
execute on passengers if entity @s[tag=mobs.is_face] unless data entity @s item{id:"minecraft:player_head"} run return 0
function mobs:skinwalker/own_face
playsound minecraft:entity.slime.squish hostile @a ~ ~ ~ 1.6 0.5
playsound minecraft:entity.turtle.egg_break hostile @a ~ ~ ~ 1.6 0.5
execute rotated ~ 0 positioned ^ ^3 ^0.2 run particle minecraft:dust{color:[0.45,0.02,0.03],scale:1.8} ~ ~ ~ 0.3 0.25 0.3 0 40
execute rotated ~ 0 positioned ^ ^3 ^0.2 run particle minecraft:block{block_state:"minecraft:nether_wart_block"} ~ ~ ~ 0.3 0.25 0.3 0.1 40
