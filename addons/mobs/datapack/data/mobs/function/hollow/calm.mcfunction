# It goes quiet again. Where is it?
tag @s remove mobs.angry
tag @s remove mobs.bashing
scoreboard players set @s mobs.rest 0
scoreboard players set @s mobs.state 0
scoreboard players set @s mobs.glance 0
scoreboard players set @s mobs.near 18
effect give @a[distance=..24,gamemode=!creative,gamemode=!spectator] darkness 5 0 true
function mobs:hollow/fakes/begin
playsound minecraft:entity.warden.nearby_closest hostile @a[distance=..32] ~ ~ ~ 1 0.5
function mobs:hollow/nowhere
# It runs off. That can be seen, it does not stand still when somebody looks
function mobs:hollow/thaw
tag @s remove mobs.busy
tag @s remove mobs.stalking
