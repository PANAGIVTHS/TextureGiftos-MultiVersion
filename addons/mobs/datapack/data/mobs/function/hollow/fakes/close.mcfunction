# Macro: {ahead}. At them, towards where they will look: a few steps away, or nearer if there is a wall
$execute rotated ~$(ahead) 0 positioned ^ ^ ^3.8 run function mobs:hollow/fakes/place
$execute unless entity @e[type=marker,tag=mobs.fake_spot] rotated ~$(ahead) 0 positioned ^ ^ ^3.2 run function mobs:hollow/fakes/place
$execute unless entity @e[type=marker,tag=mobs.fake_spot] rotated ~$(ahead) 0 positioned ^ ^ ^2.7 run function mobs:hollow/fakes/place
