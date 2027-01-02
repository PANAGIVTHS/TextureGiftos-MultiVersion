# As it, a tree in its forest: somebody comes out of the dark beside it, and gets a job
scoreboard players set @s mobs.called $HOLLOW_CALLS
tag @s add mobs.baits
tag @s remove mobs.calls
scoreboard players set @s mobs.state 0
playsound minecraft:block.roots.break hostile @a ~ ~ ~ 1.5 0.5
playsound minecraft:entity.creaking.sway hostile @a ~ ~ ~ 2 0.5
tag @e[type=mannequin,tag=mobs.skinwalker] add mobs.before
execute positioned ~1.4 ~ ~0.6 if block ~ ~ ~ #mobs:open if block ~ ~1 ~ #mobs:open run function mobs:skinwalker/summon
execute unless entity @e[type=mannequin,tag=mobs.skinwalker,tag=!mobs.before,distance=..4] run function mobs:skinwalker/summon
execute as @e[type=mannequin,tag=mobs.skinwalker,tag=!mobs.before,distance=..4] run tag @s add mobs.errand
tag @e[type=mannequin,tag=mobs.before] remove mobs.before
