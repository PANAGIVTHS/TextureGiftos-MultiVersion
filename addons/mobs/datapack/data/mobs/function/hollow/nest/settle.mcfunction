# One that appeared by itself: its home is here. Only one in a forest
tag @s add mobs.new_one
execute if entity @e[type=mannequin,tag=mobs.hollow,tag=!mobs.new_one,distance=..220] run return run function mobs:despawn/away
tag @s remove mobs.new_one
# It stays, also when nobody is near
tag @s remove mobs.natural
