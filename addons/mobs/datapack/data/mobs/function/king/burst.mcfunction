# The armour bursts. Without it he is faster, and there is only fire
tag @s add mobs.broken
attribute @s armor base set 3
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 2 0.6
playsound minecraft:entity.item.break hostile @a ~ ~ ~ 2 0.5
playsound minecraft:entity.blaze.death hostile @a ~ ~ ~ 1.6 0.5
execute on passengers run function mobs:king/plates
particle minecraft:explosion_emitter ~ ~2 ~
particle minecraft:flame ~ ~2 ~ 0.6 1 0.6 0.25 200
particle minecraft:item{item:"minecraft:netherite_scrap"} ~ ~2 ~ 0.6 1 0.6 0.3 120
tag @s add mobs.attacker
execute as @e[distance=..6,type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] run damage @s $KING_FIRE minecraft:mob_attack by @e[type=mannequin,tag=mobs.attacker,limit=1]
tag @s remove mobs.attacker
function phantom:api/set {name:"walk_speed",value:1.25}
