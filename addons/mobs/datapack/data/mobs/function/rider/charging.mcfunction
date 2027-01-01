# Straight ahead, with the lance down
scoreboard players add @s mobs.state 1
scoreboard players set #wall mobs.x 0
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 unless block ^ ^1.4 ^1.6 #mobs:open unless block ^ ^2.4 ^1.6 #mobs:open run scoreboard players set #wall mobs.x 1
execute if score #wall mobs.x matches 1 run return run function mobs:rider/crash
execute if score @s mobs.state matches 30.. run return run function mobs:rider/charge_end
function mobs:rig/push {power:0.85,lift:-0.25}
tag @s add mobs.attacker
tag @e[tag=mobs.struck] remove mobs.struck
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^2.4 run tag @e[distance=..1.9,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] add mobs.struck
execute as @e[tag=mobs.struck,distance=..12] run damage @s $RIDER_LANCE minecraft:mob_attack by @e[type=mannequin,tag=mobs.attacker,limit=1]
execute if entity @e[tag=mobs.struck,distance=..12] run playsound minecraft:item.trident.hit hostile @a ~ ~ ~ 1.5 0.5
particle minecraft:soul_fire_flame ~ ~0.1 ~ 0.4 0 0.4 0.01 4
execute if entity @s[tag=mobs.broken] if score #beat4 mobs.time matches 0 run function mobs:rider/ember_here
tag @s remove mobs.attacker
