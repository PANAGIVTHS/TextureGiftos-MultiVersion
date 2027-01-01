# In the dark, without walking
tag @s remove mobs.unseen
execute if entity @s[tag=mobs.up] run function mobs:hollow/up/drop
function mobs:hollow/thaw
tag @s add mobs.ground_only
function mobs:hollow/choose
tag @s remove mobs.ground_only
function mobs:hollow/to_the_spot
function mobs:hollow/arrive
