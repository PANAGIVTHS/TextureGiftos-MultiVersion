# It was hit in its opening
execute store result storage mobs: opening.damage double 0.05 run scoreboard players get #lost mobs.x
execute on attacker run tag @s add mobs.opener
function mobs:parry/opening_hit with storage mobs: opening
tag @e[tag=mobs.opener] remove mobs.opener
playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 1 0.8
particle minecraft:enchanted_hit ~ ~1.3 ~ 0.3 0.4 0.3 0.3 15
