execute as @a[tag=mobs.caught,distance=..8] run tag @s remove mobs.caught
kill @e[type=marker,tag=mobs.spot]
kill @e[type=marker,tag=mobs.pane]
kill @e[type=marker,tag=mobs.door,distance=..8]
kill @e[type=marker,tag=mobs.wick]
kill @e[type=marker,tag=mobs.lair]
kill @e[type=marker,tag=mobs.went]
kill @e[type=marker,tag=mobs.heard]
kill @e[type=marker,tag=mobs.base]
kill @e[type=marker,tag=mobs.hole]
# Those it was after have peace for some days
execute as @a if score @s mobs.mine = #id mobs.id run function mobs:hollow/wild/peace
