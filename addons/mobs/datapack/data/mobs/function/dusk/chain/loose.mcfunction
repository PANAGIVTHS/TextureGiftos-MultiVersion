playsound minecraft:entity.evoker_fangs.attack hostile @a ~ ~ ~ 1.4 0.5
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^-0.5 ^1.4 ^1.4 facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..64] feet positioned ~ ~ ~ run summon marker ~ ~ ~ {Tags:["mobs.tendril","mobs.new_part"]}
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^-0.5 ^1.4 ^1.4 facing entity @p[gamemode=!creative,gamemode=!spectator,distance=..64] eyes as @e[type=marker,tag=mobs.tendril,tag=mobs.new_part] run rotate @s ~ ~
scoreboard players set @e[type=marker,tag=mobs.tendril,tag=mobs.new_part] mobs.time 34
tag @e[type=marker,tag=mobs.tendril] remove mobs.new_part
