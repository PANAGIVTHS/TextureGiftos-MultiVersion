# Every second on its way: the long quick steps are for where nobody is near. Close to somebody it sneaks
execute if entity @s[tag=mobs.strides] if entity @a[gamemode=!creative,gamemode=!spectator,distance=..11] run tag @s remove mobs.strides
