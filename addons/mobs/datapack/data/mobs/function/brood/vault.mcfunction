# Gone. Her shadow is over you
tag @s add mobs.locked
function mobs:more/no_body
playsound minecraft:entity.spider.hurt hostile @a ~ ~ ~ 2 0.4
playsound minecraft:entity.breeze.jump hostile @a ~ ~ ~ 2 0.5
particle minecraft:poof ~ ~0.2 ~ 1.2 0.1 1.2 0.1 50
tag @s add mobs.aloft
scoreboard players set @s mobs.state 36
