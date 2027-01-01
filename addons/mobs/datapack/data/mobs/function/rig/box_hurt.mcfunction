# Somebody other than a player hit it. A cube inside a wall suffocates, which takes exactly 1: that does not count
execute unless score #left mobs.x matches 10230 on attacker run tag @s add mobs.hitter
execute if entity @e[tag=mobs.hitter,limit=1] run function mobs:rig/relay
data modify entity @s Health set value 1024f
tag @e[tag=mobs.hitter] remove mobs.hitter
