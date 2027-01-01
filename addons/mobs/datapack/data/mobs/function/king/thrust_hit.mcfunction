playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1.4 0.5
function mobs:rig/strike {ahead:2.4,range:1.5,damage:$KING_THRUST}
function mobs:rig/strike {ahead:4.6,range:1.5,damage:$KING_THRUST}
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^1.6 ^4 run particle minecraft:flame ~ ~ ~ 0.3 0.1 0.3 0.06 20
