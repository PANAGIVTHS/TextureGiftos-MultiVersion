# As a body that stirs, dozes or rests for as long as nobody disturbs it: it stops, so that it can do something else
execute if entity @s[tag=mobs.asleep] run function mobs:cyclops/get_up
execute if entity @s[tag=mobs.pastime] run tag @s remove mobs.busy
tag @s remove mobs.pastime
