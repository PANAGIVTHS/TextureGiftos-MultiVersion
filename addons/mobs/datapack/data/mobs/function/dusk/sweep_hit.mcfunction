playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1.3 0.6
function mobs:rig/strike {ahead:1.8,range:2.7,damage:$DUSK_SWEEP}
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^1.8 ^2 run particle minecraft:sweep_attack ~ ~ ~ 1.2 0.2 1.2 0 6
