# Which part of a model this item display is, and which mob it belongs to
scoreboard objectives add mobs.part dummy
scoreboard objectives add mobs.id dummy
# The animation it plays, and for how many ticks
scoreboard objectives add mobs.anim dummy
scoreboard objectives add mobs.time dummy
# When a model was last seen on a living mob
scoreboard objectives add mobs.seen dummy
# 0 = stands, 1 = walks, 2 = runs
scoreboard objectives add mobs.gait dummy
scoreboard objectives add mobs.x dummy
scoreboard objectives add mobs.z dummy
scoreboard objectives add mobs.hurt dummy
scoreboard objectives add mobs.red dummy
scoreboard players set #20 mobs.time 20
execute unless score #next mobs.id matches 0.. run scoreboard players set #next mobs.id 0
schedule function mobs:check_engine 5s
