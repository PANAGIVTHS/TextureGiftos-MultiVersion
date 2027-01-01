# As the body, at it: the blow lands on whoever is right in front of it. As strong as any hit with its sword, and half as strong again when it comes down from a jump
function mobs:knight/sword_down
swing @s mainhand
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 0.8 0.9
scoreboard players operation #new mobs.id = @s phantom.id
scoreboard players set #crit mobs.x 0
execute as @e[type=zombified_piglin,tag=phantom_driver,distance=..3] if score @s phantom.id = #new mobs.id run function mobs:knight/arm
tag @s add mobs.attacker
tag @e[tag=mobs.struck] remove mobs.struck
execute rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 run tag @e[type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion,distance=..1.9,limit=1,sort=nearest] add mobs.struck
execute as @a[tag=mobs.struck] at @s run function mobs:parry/try
execute if score #crit mobs.x matches 1 at @e[tag=mobs.struck,limit=1] run particle minecraft:crit ~ ~1 ~ 0.3 0.4 0.3 0.3 12
function mobs:knight/blow_hits with storage mobs: blow
tag @s remove mobs.attacker
# Whoever had its turn lets another one have a go
tag @s remove mobs.turn
scoreboard players set @s mobs.rest 30
execute if entity @s[tag=mobs.parried] run function mobs:knight/stagger
