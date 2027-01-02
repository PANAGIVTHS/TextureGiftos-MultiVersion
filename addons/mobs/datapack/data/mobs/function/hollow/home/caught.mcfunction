# They opened the door, and there it was
tag @s remove mobs.at_home
effect give @a[distance=..16,gamemode=!creative,gamemode=!spectator] darkness 6 0 true
function mobs:hollow/fakes/begin
playsound minecraft:entity.warden.nearby_closest hostile @a[distance=..24] ~ ~ ~ 2 0.5
function mobs:hollow/blink
