# Straight ahead, until something is in the way
scoreboard players add @s mobs.state 1
scoreboard players set #wall mobs.x 0
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 unless block ^ ^0.9 ^1.5 #mobs:open unless block ^ ^1.6 ^1.5 #mobs:open run scoreboard players set #wall mobs.x 1
execute if score #wall mobs.x matches 1 run return run function mobs:antlered/rush_end
execute if score @s mobs.state matches 30.. run return run function mobs:antlered/rush_end
function mobs:rig/push {power:0.88,lift:-0.25}
tag @s add mobs.attacker
tag @e[tag=mobs.struck] remove mobs.struck
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^2.2 run tag @e[distance=..1.9,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] add mobs.struck
execute as @e[tag=mobs.struck,distance=..12] run damage @s $ANTLERED_CHARGE minecraft:mob_attack by @e[type=mannequin,tag=mobs.attacker,limit=1]
tag @s remove mobs.attacker
execute if score #beat4 mobs.time matches 0 run playsound minecraft:entity.hoglin.step hostile @a ~ ~ ~ 1 0.7
particle minecraft:block{block_state:"minecraft:coarse_dirt"} ~ ~0.1 ~ 0.4 0.05 0.4 0.1 5
execute if entity @e[tag=mobs.struck,distance=..12] run effect give @e[tag=mobs.struck,distance=..12] levitation 1 7 true
