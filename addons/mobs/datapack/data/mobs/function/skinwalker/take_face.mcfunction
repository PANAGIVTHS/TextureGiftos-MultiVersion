# The head folds back, and when it closes, it has a face
execute on passengers if entity @s[tag=mobs.is_face] run data modify entity @s item set value {id:"minecraft:player_head",count:1}
execute on passengers if entity @s[tag=mobs.is_face] run data modify entity @s item.components."minecraft:profile" set from entity @s data.look.profile
playsound minecraft:entity.slime.squish hostile @a ~ ~ ~ 1 0.6
playsound minecraft:entity.player.breath hostile @a ~ ~ ~ 1 0.6
execute rotated ~ 0 positioned ^ ^2.9 ^0.6 run particle minecraft:dust{color:[0.45,0.02,0.03],scale:1.2} ~ ~ ~ 0.25 0.2 0.25 0 14
