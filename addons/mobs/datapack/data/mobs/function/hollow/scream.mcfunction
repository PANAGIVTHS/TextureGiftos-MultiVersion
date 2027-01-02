playsound minecraft:entity.ghast.scream hostile @a ~ ~ ~ 2 0.5
playsound minecraft:entity.goat.screaming.death hostile @a ~ ~ ~ 1.6 0.5
playsound minecraft:entity.warden.roar hostile @a ~ ~ ~ 1.2 1.4
effect give @a[distance=..14,gamemode=!creative,gamemode=!spectator] slowness 2 2 true
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^3.2 ^0.6 run particle minecraft:sculk_soul ~ ~ ~ 0.3 0.3 0.3 0.06 14
effect give @a[distance=..20,gamemode=!creative,gamemode=!spectator] darkness 5 0 true
function mobs:hollow/fakes/begin
