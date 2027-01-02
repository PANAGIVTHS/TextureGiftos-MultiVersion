# As a player. Is there a floor, room for it, and can they see it there?
scoreboard players set #fall mobs.x 0
execute positioned ~ ~2 ~ run function mobs:hollow/fakes/floor
execute at @e[type=marker,tag=mobs.fake_spot] if entity @e[type=mannequin,tag=mobs.hollow,distance=..2.5] run kill @e[type=marker,tag=mobs.fake_spot]
execute at @e[type=marker,tag=mobs.fake_spot] if entity @e[type=item_display,tag=mobs.fake,distance=..3.5] run kill @e[type=marker,tag=mobs.fake_spot]
scoreboard players set #ray mobs.x 40
scoreboard players set #free mobs.x 0
execute at @e[type=marker,tag=mobs.fake_spot] positioned ~ ~1.6 ~ facing entity @s eyes run function mobs:hollow/ray
execute if score #free mobs.x matches 0 run kill @e[type=marker,tag=mobs.fake_spot]
