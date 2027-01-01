# It only moves while nobody looks
tag @s remove mobs.watched
tag @s add mobs.looked_at
execute as @a[distance=..48,gamemode=!spectator] at @s anchored eyes facing entity @e[type=mannequin,tag=mobs.looked_at,limit=1] eyes anchored feet positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^-1 if entity @s[distance=..1.05] at @s run function mobs:hollow/look
tag @s remove mobs.looked_at
execute if entity @s[tag=mobs.watched] unless entity @s[tag=mobs.frozen] run function mobs:hollow/freeze
execute unless entity @s[tag=mobs.watched] if entity @s[tag=mobs.frozen] run function mobs:hollow/thaw
execute if entity @s[tag=!mobs.watched] if score #beat4 mobs.time matches 0 if predicate {condition:"random_chance",type:"random_chance",chance:0.35} run function mobs:hollow/pose
# Stare at it from close by for too long, and it stops pretending
execute if entity @s[tag=mobs.watched] if entity @a[gamemode=!creative,gamemode=!spectator,distance=..9] run scoreboard players add @s mobs.rest 1
execute if score @s mobs.rest matches 90.. run tag @s add mobs.angry
execute if score @s mobs.rest matches 50 run playsound minecraft:entity.creaking.sway hostile @a[distance=..16] ~ ~ ~ 1 0.5
execute if score #beat20 mobs.time matches 0 if entity @a[gamemode=!creative,gamemode=!spectator,distance=..14] run playsound minecraft:entity.warden.heartbeat hostile @a[distance=..16] ~ ~ ~ 1 0.7
