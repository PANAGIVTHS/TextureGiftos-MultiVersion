# Every second while it waits for who it sent for. They are close enough
scoreboard players add @s mobs.state 1
execute if entity @a[gamemode=!creative,gamemode=!spectator,distance=..7.5] run tag @s add mobs.angry
execute if entity @s[tag=mobs.angry] run return run function mobs:hollow/bait/over
execute if score @s mobs.state matches 200.. run function mobs:hollow/bait/over
execute unless entity @e[type=mannequin,tag=mobs.errand] run function mobs:hollow/bait/over
