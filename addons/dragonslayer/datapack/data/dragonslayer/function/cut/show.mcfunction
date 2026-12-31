# Runs as the new display that shows the cut
execute rotated as @a[tag=runes.me,limit=1] run rotate @s ~ 0
$data merge entity @s {Tags:["dragonslayer.cut"],brightness:{sky:15,block:15},item:{id:"minecraft:stone",count:1},transformation:$LOOK_TILT}
scoreboard players set @s dragonslayer -1
function dragonslayer:cut/next
