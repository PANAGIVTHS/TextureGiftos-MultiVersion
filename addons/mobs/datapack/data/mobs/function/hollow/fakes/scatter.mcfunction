# As a player, at them: one of them somewhere around
scoreboard players set #tries mobs.x 8
function mobs:hollow/fakes/somewhere
execute at @e[type=marker,tag=mobs.fake_spot] run function mobs:hollow/fakes/appear
execute as @e[type=item_display,tag=mobs.new_fake] at @s run function mobs:hollow/fakes/poses
kill @e[type=marker,tag=mobs.fake_spot]
