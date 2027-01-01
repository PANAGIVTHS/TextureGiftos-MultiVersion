# As it, hunting. Who cannot be seen and sneaks, cannot be heard either
tag @s remove mobs.deaf
tag @s remove mobs.below
execute if entity @a[gamemode=!creative,gamemode=!spectator,distance=..40] unless entity @a[gamemode=!creative,gamemode=!spectator,distance=..40,predicate=!mobs:sneaks] unless entity @a[gamemode=!creative,gamemode=!spectator,distance=..3.5] run tag @s add mobs.deaf
# Somebody on a pillar or in a tree
execute positioned ~-3 ~3.6 ~-3 if entity @a[gamemode=!creative,gamemode=!spectator,dx=5,dy=12,dz=5] run tag @s add mobs.below
function mobs:hollow/hunt/walled
