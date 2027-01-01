# Its helmet, with what burns in it
playsound minecraft:entity.snowball.throw hostile @a ~ ~ ~ 1 0.5
tag @s add mobs.locked
tag @p[gamemode=!creative,gamemode=!spectator,distance=..48] add mobs.aim
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^-0.5 ^2.1 ^0.6 run function mobs:wild/lob {kind:"helm",model:"mobs:armor/head",scale:1,power:1.15}
tag @e[tag=mobs.aim] remove mobs.aim
