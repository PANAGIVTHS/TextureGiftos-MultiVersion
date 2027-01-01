# Half a second before it goes off he stops aiming: step aside now
function mobs:dusk/goal
tag @s add mobs.locked
tag @s add mobs.sighted
playsound minecraft:block.beacon.activate hostile @a ~ ~ ~ 2 1.6
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^0.4 ^2.4 ^1.6 facing entity @e[type=marker,tag=mobs.goal,limit=1] feet run summon marker ~ ~ ~ {Tags:["mobs.sight","mobs.new_part"]}
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^0.4 ^2.4 ^1.6 facing entity @e[type=marker,tag=mobs.goal,limit=1] feet as @e[type=marker,tag=mobs.sight,tag=mobs.new_part] run rotate @s ~ ~
tag @e[type=marker,tag=mobs.sight] remove mobs.new_part
