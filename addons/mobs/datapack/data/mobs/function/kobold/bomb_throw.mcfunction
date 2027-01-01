playsound minecraft:entity.snowball.throw hostile @a ~ ~ ~ 1 0.7
playsound minecraft:entity.tnt.primed hostile @a ~ ~ ~ 1 1.3
tag @s add mobs.locked
tag @p[gamemode=!creative,gamemode=!spectator,distance=..48] add mobs.aim
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^-0.35 ^1.3 ^0.3 run function mobs:wild/lob {kind:"bomb",model:"mobs:kobold/lump",scale:1,power:0.85}
tag @e[tag=mobs.aim] remove mobs.aim
