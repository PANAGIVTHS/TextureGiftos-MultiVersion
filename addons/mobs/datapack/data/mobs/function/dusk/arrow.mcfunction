# As the body, at it: one arrow from the bow. Macro: {way,lift,damage,item}. way and lift turn it away from where he aims, see dusk/goal
playsound minecraft:entity.arrow.shoot hostile @a ~ ~ ~ 1.4 0.6
playsound minecraft:block.amethyst_block.break hostile @a ~ ~ ~ 1 1.4
$execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^0.4 ^2.4 ^1.6 facing entity @e[type=marker,tag=mobs.goal,limit=1] feet rotated ~$(way) ~$(lift) run function mobs:dusk/arrow_at {damage:$(damage)}
