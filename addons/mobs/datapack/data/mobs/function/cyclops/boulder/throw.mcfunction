playsound minecraft:entity.snowball.throw hostile @a ~ ~ ~ 1.5 0.4
tag @s add mobs.locked
tag @p[gamemode=!creative,gamemode=!spectator,distance=..48] add mobs.aim
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^-0.8 ^3.6 ^1 run function mobs:wild/lob {kind:"boulder",model:"mobs:cyclops/rock",scale:1.2,power:1.35}
tag @e[tag=mobs.aim] remove mobs.aim
