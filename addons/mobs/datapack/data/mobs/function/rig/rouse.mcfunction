# As a body that stirs, dozes or rests for as long as nobody disturbs it: it stops, so that it can do something else
execute if entity @s[tag=mobs.asleep] run function mobs:cyclops/get_up
execute if entity @s[tag=mobs.pastime] run tag @s remove mobs.busy
tag @s remove mobs.pastime
# It was out of sight when something interrupted it: here it is again
execute if entity @s[tag=mobs.sunk,tag=mobs.antlered] run function mobs:antlered/come_out
execute if entity @s[tag=mobs.sunk,tag=mobs.countess] run function mobs:countess/reform
