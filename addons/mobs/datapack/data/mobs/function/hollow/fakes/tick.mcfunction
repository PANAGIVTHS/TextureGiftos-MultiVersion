# As one of them, at it
scoreboard players remove @s mobs.wait 1
execute if score @s mobs.wait matches ..0 run return run function mobs:hollow/fakes/gone
function mobs:hollow/fakes/turn
function mobs:hollow/anim/tick
# Somebody sees it: not for long
scoreboard players set #eye mobs.x 0
execute positioned ~ ~1.4 ~ as @a[distance=..32,gamemode=!spectator] run function mobs:hollow/eyes
execute if score #eye mobs.x matches 0 run return 0
execute if score @s mobs.rest matches 0 if entity @s[tag=mobs.lunges] run function mobs:hollow/fakes/boo
scoreboard players add @s mobs.rest 1
execute if score @s mobs.rest matches 16.. if entity @s[tag=mobs.lunges] run function mobs:hollow/fakes/gone
execute if score @s mobs.rest matches 26.. run function mobs:hollow/fakes/gone
