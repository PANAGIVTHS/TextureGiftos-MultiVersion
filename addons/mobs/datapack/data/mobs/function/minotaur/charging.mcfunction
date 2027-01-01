# Straight ahead, whatever is there
scoreboard players add @s mobs.state 1
scoreboard players set #wall mobs.x 0
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 unless block ^ ^1.4 ^1.3 #mobs:open unless block ^ ^2.2 ^1.3 #mobs:open run scoreboard players set #wall mobs.x 1
execute if score #wall mobs.x matches 1 run return run function mobs:minotaur/charge_wall
execute if score @s mobs.state matches 27.. run return run function mobs:minotaur/charge_end
function mobs:rig/push {power:0.72,lift:-0.25}
tag @s add mobs.attacker
tag @e[tag=mobs.struck] remove mobs.struck
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^1.3 run tag @e[distance=..1.9,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] add mobs.struck
execute as @e[tag=mobs.struck,distance=..6] run damage @s $MINOTAUR_GORE minecraft:mob_attack by @e[type=mannequin,tag=mobs.attacker,limit=1]
execute if entity @e[tag=mobs.struck,distance=..6] run effect give @e[tag=mobs.struck,distance=..6,type=!player] levitation 1 4 true
execute if entity @e[tag=mobs.struck,distance=..6] run playsound minecraft:entity.goat.ram_impact hostile @a ~ ~ ~ 2 0.6
tag @s remove mobs.attacker
