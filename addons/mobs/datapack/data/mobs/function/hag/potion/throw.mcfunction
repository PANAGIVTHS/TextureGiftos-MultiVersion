playsound minecraft:entity.witch.throw hostile @a ~ ~ ~ 1 0.8
tag @s add mobs.locked
tag @p[gamemode=!creative,gamemode=!spectator,distance=..48] add mobs.aim
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^-0.3 ^1.7 ^0.5 run function mobs:wild/lob {kind:"flask",model:"mobs:hag/vial",scale:1.3,power:0.95}
tag @e[tag=mobs.aim] remove mobs.aim
