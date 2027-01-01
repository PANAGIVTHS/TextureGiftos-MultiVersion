# As a flying boulder. It loses its snowball where it hits something
scoreboard players set #flies mobs.time 0
execute on vehicle run scoreboard players set #flies mobs.time 1
execute if score #flies mobs.time matches 1 run return run rotate @s ~25 ~
playsound minecraft:block.stone.break hostile @a ~ ~ ~ 2 0.5
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 0.5 1.2
particle minecraft:block{block_state:"minecraft:stone"} ~ ~ ~ 0.6 0.6 0.6 0.3 90
particle minecraft:poof ~ ~ ~ 0.5 0.5 0.5 0.08 12
execute as @e[distance=..2.6,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver] run damage @s $TROLL_ROCK minecraft:mob_projectile by @s from @n[type=mannequin,tag=mobs.troll]
kill @s
