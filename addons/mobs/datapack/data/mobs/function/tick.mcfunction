execute as @e[type=marker,tag=mobs.egg] at @s run function mobs:egg
execute store result score #now mobs.time run time query gametime
scoreboard players operation #beat4 mobs.time = #now mobs.time
scoreboard players operation #beat4 mobs.time %= #4 mobs.time
scoreboard players operation #beat20 mobs.time = #now mobs.time
scoreboard players operation #beat20 mobs.time %= #20 mobs.time
execute as @e[type=mannequin,tag=mobs.mob] at @s run function mobs:each
execute as @e[type=magma_cube,tag=mobs.box] unless score @s mobs.seen = #now mobs.time at @s run function mobs:rig/box_gone
# A model without a living mob below it: that one just died
execute as @e[type=item_display,tag=mobs.lead] unless score @s mobs.seen = #now mobs.time at @s run function mobs:dead
execute as @e[type=item_display,tag=mobs.rock] at @s run function mobs:troll/rock
# Nobody has a name over their head, except a skinwalker that looks like a player. A reload puts every body back into the team of the engine
execute if score #beat20 mobs.time matches 0 run team join mobs.nameless @e[tag=mobs.mob,tag=!mobs.disguised,tag=!mobs.shaking]
execute as @e[type=marker,tag=mobs.wave] at @s run function mobs:king/wave
execute as @e[type=marker,tag=mobs.bolt] at @s run function mobs:necromancer/bolt
# Skeletons fall apart without their necromancer
execute as @e[type=skeleton,tag=mobs.minion] run scoreboard players remove @s mobs.time 1
execute as @e[type=skeleton,tag=mobs.minion,scores={mobs.time=..0}] run kill @s
execute as @e[type=marker,tag=mobs.rain] at @s run function mobs:archer/rain
execute as @e[type=item_display,tag=mobs.missile] at @s run function mobs:rig/missile
execute as @e[type=item_display,tag=mobs.stuck] run scoreboard players remove @s mobs.time 1
execute as @e[type=item_display,tag=mobs.stuck,scores={mobs.time=..0}] run kill @s
execute if score #beat20 mobs.time matches 0 unless entity @e[type=mannequin,tag=mobs.king] run bossbar set mobs:king players
execute as @e[type=marker,tag=mobs.pillar] at @s run function mobs:king/pillar_tick
execute as @e[type=item_display,tag=mobs.held_rock] at @s run function mobs:golem/hold_rock
scoreboard players set @a mobs.axe 0
execute as @a[scores={phantom.front=1}] if items entity @s weapon.mainhand #minecraft:axes run function mobs:parry/axes
execute as @e[type=item_display,tag=mobs.dusk_arrow] at @s run function mobs:dusk/fly
execute as @e[type=marker,tag=mobs.dusk_rain] at @s run function mobs:dusk/sky/rain
execute as @e[type=marker,tag=mobs.tendril] at @s run function mobs:dusk/chain/fly
execute as @e[scores={mobs.marked=1..}] at @s run function mobs:dusk/marked
execute as @e[scores={mobs.rooted=1..}] at @s run function mobs:dusk/chain/held
execute if score #beat20 mobs.time matches 0 unless entity @e[type=mannequin,tag=mobs.dusk] run bossbar set mobs:dusk players
execute if score #beat20 mobs.time matches 0 run function mobs:stay/tick
# Longer arms end with the mimic they were for
execute as @a[tag=mobs.reaches] run scoreboard players remove @s mobs.chest 1
execute as @a[tag=mobs.reaches,scores={mobs.chest=..0}] run function mobs:mimic/reach_end
function mobs:more/tick
function mobs:skinwalker/world
function mobs:hollow/world
function mobs:wild/tick
execute as @a[scores={mobs.find=1..}] run function mobs:locate/asked
