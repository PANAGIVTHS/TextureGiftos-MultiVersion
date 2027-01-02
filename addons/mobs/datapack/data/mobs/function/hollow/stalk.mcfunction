# It only moves while nobody looks.
# #eye: 0 = nobody sees it, 1 = in the corner of an eye, 2 = somebody looks straight at it
scoreboard players set #eye mobs.x 0
execute if entity @s[tag=mobs.at_corner,tag=mobs.posing] run function mobs:hollow/corner/eyes
execute unless entity @s[tag=mobs.at_corner,tag=mobs.posing] run function mobs:hollow/seen
# On its way to a window it only minds being looked at, and nothing at all while it runs from one
execute if entity @s[tag=mobs.at_window,tag=!mobs.posing] if score #eye mobs.x matches 1 run scoreboard players set #eye mobs.x 0
execute if score @s mobs.slips matches 1.. run scoreboard players set #eye mobs.x 0
execute if score @s mobs.slips matches 1.. run scoreboard players remove @s mobs.slips 1
tag @s remove mobs.watched
execute if score #eye mobs.x matches 1.. run tag @s add mobs.watched
execute if entity @s[tag=mobs.watched,tag=!mobs.frozen] run function mobs:hollow/freeze
execute if entity @s[tag=!mobs.watched,tag=mobs.frozen] run function mobs:hollow/thaw
# Every look counts, and so does how long it takes
execute if score #eye mobs.x matches 2 unless entity @s[tag=mobs.noticing] run function mobs:hollow/glance
execute if score #eye mobs.x matches 2 run scoreboard players add @s mobs.rest 1
execute if score #eye mobs.x matches 1 if entity @s[tag=mobs.at_window,tag=mobs.posing] run scoreboard players add @s mobs.rest 1
execute if score #eye mobs.x matches 2 if entity @s[tag=mobs.looming] run scoreboard players add @s mobs.rest 12
execute if score #eye mobs.x matches 0 run tag @s remove mobs.noticing
execute unless score #eye mobs.x matches 2 if score #beat4 mobs.time matches 0 if score @s mobs.rest matches 1.. run scoreboard players remove @s mobs.rest 1
execute if score #beat20 mobs.time matches 0 if score @s mobs.glance matches 1.. if predicate {condition:"random_chance",type:"random_chance",chance:0.025} run scoreboard players remove @s mobs.glance 1
execute if score @s mobs.rest matches 35 if score #eye mobs.x matches 2 run playsound minecraft:entity.creaking.sway hostile @a[distance=..24] ~ ~ ~ 1.4 0.5
execute if score #eye mobs.x matches 0 run tag @s remove mobs.decided
# In the corner of an eye for two and a half seconds: it does not stand there like that forever
execute if score #eye mobs.x matches 0 run scoreboard players set @s mobs.spotted 0
execute if score #eye mobs.x matches 1.. unless entity @s[tag=mobs.posing,tag=mobs.at_window] unless entity @s[tag=mobs.posing,tag=mobs.at_corner] run scoreboard players add @s mobs.spotted 1
execute if score @s mobs.spotted matches 50.. run function mobs:hollow/blink
execute if score @s mobs.rest matches 12.. if score #eye mobs.x matches 2 if entity @s[tag=!mobs.decided] unless entity @s[tag=mobs.posing,tag=mobs.at_window] unless entity @s[tag=mobs.posing,tag=mobs.at_corner] run function mobs:hollow/long_look
execute if entity @s[tag=mobs.unseen] run return 0
execute if score @s mobs.rest matches 14.. if entity @s[tag=mobs.at_home] run function mobs:hollow/home/caught
execute if score @s mobs.rest matches 16.. if entity @s[tag=mobs.hangs,tag=mobs.up] run function mobs:hollow/up/falls
# Looked at in the window for two seconds: it leaves
execute if score @s mobs.rest matches 40.. if entity @s[tag=mobs.at_window,tag=mobs.posing,tag=mobs.arrived,tag=!mobs.restless] unless score @s mobs.slips matches 1.. run return run function mobs:hollow/window/ducks
# Looked at where it leans around a corner: back it goes
execute if score @s mobs.rest matches 16.. if entity @s[tag=mobs.at_corner,tag=mobs.posing,tag=mobs.leans,tag=!mobs.slipped] run function mobs:hollow/corner/slips
# Steps behind them
execute if entity @s[tag=mobs.echoes] if score #step mobs.x matches 0 unless entity @s[tag=mobs.watched] as @a[gamemode=!creative,gamemode=!spectator,distance=..40] at @s run function mobs:hollow/sound/steps
execute if entity @s[tag=mobs.posing,tag=!mobs.busy,tag=!mobs.at_bed] unless score @s mobs.slips matches 1.. run function mobs:hollow/pose_again
# Then it knows that you know
execute if score @s mobs.rest matches $HOLLOW_STARE.. run tag @s add mobs.angry
execute if score @s mobs.glance matches $HOLLOW_GLANCES.. unless entity @s[tag=mobs.watched] run tag @s add mobs.angry
execute if entity @a[gamemode=!creative,gamemode=!spectator,distance=..1.7] run tag @s add mobs.angry
# Where it waits, it changes its pose now and then
execute if entity @s[tag=!mobs.watched,tag=mobs.posing] run function mobs:hollow/waits
execute if score #beat20 mobs.time matches 0 if score @s mobs.glance matches 3.. run playsound minecraft:entity.warden.heartbeat hostile @a[distance=..20] ~ ~ ~ 1 0.7
execute if entity @s[tag=mobs.at_corner,tag=mobs.posing] run function mobs:hollow/corner/hold
# On its way it walks. If you look, it stays like that, in the middle of a step
tag @s remove mobs.still
execute if entity @s[tag=!mobs.posing,tag=!mobs.busy,tag=mobs.watched] run tag @s add mobs.still
execute if entity @s[tag=!mobs.posing,tag=!mobs.busy] if score @s mobs.gait matches 0 run tag @s add mobs.still
