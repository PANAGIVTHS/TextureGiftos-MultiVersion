scoreboard players remove #tries mobs.x 1
execute if score #tries mobs.x matches ..0 run return 0
execute store result storage mobs: fake.yaw int 1 run random value 40..320
execute store result storage mobs: fake.far int 1 run random value 5..10
function mobs:hollow/fakes/somewhere_at with storage mobs: fake
execute unless entity @e[type=marker,tag=mobs.fake_spot] run function mobs:hollow/fakes/somewhere
