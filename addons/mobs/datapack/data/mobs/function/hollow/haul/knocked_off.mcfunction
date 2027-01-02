function mobs:hollow/haul/let_go
scoreboard players set @s mobs.cools 9
function mobs:hollow/anim/recoil/play
playsound minecraft:block.wood.break hostile @a ~ ~ ~ 2 0.5
