playsound minecraft:entity.wither.shoot hostile @a ~ ~ ~ 1 0.5
tag @s add mobs.locked
tag @p[gamemode=!creative,gamemode=!spectator,distance=..48] add mobs.aim
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^0.6 ^3.6 ^1.2 run function mobs:wild/lob {kind:"skull",model:"mobs:colossus/head",scale:0.9,power:1.35}
tag @e[tag=mobs.aim] remove mobs.aim
