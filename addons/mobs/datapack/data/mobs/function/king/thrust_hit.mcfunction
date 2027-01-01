playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1.4 0.5
function mobs:king/no_glint
function mobs:rig/strike_parry {ahead:2.4,range:1.5,damage:$KING_THRUST}
execute unless entity @s[tag=mobs.parried] run function mobs:rig/strike_parry {ahead:4.6,range:1.5,damage:$KING_THRUST}
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^1.6 ^4 run particle minecraft:flame ~ ~ ~ 0.3 0.1 0.3 0.06 20
execute if entity @s[tag=mobs.parried] run function mobs:king/stagger
