# It goes quiet again. Where is it?
tag @s remove mobs.angry
scoreboard players set @s mobs.rest 0
scoreboard players set @s mobs.state 0
effect give @a[distance=..20,gamemode=!creative,gamemode=!spectator] darkness 4 0 true
function mobs:hollow/pose
