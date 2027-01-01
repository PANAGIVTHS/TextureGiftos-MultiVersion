# The rope flies out, and pulls you to him
swing @s offhand
playsound minecraft:entity.fishing_bobber.throw hostile @a ~ ~ ~ 1.5 0.5
playsound minecraft:item.armor.equip_chain hostile @a ~ ~ ~ 1.2 0.7
execute as @p[gamemode=!creative,gamemode=!spectator,distance=..14] at @s run function mobs:headsman/caught
