# As the middle of an arena or a camp, at it, once a second. mobs.state: 1 somebody is home, 2 cleared
execute unless entity @a[distance=..64,gamemode=!spectator] run return 0
execute unless score @s mobs.site matches 1.. store result score @s mobs.site run scoreboard players add #sites mobs.site 1
execute unless score @s mobs.state matches 1..2 run return run function mobs:site/fill
execute if score @s mobs.state matches 1 run return run function mobs:site/watch
# They come back after some days, but not in front of your eyes
execute if score @s mobs.when <= #now mobs.time unless entity @a[distance=..36,gamemode=!spectator] run scoreboard players set @s mobs.state 0
