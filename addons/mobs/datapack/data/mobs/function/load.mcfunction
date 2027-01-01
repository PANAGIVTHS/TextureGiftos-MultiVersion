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
# What a mob is up to, and ticks until it may do that again
scoreboard objectives add mobs.state dummy
scoreboard objectives add mobs.rest dummy
# The Hollow: how low the ceiling is, how close it comes next, how often it was looked at, how long it waits
scoreboard objectives add mobs.low dummy
scoreboard objectives add mobs.near dummy
scoreboard objectives add mobs.glance dummy
scoreboard objectives add mobs.wait dummy
# Our other addons read these, if they are there
scoreboard objectives add health_bars.height dummy
scoreboard objectives add damage_numbers.height dummy
team add mobs.nameless
team modify mobs.nameless nametagVisibility never
team modify mobs.nameless friendlyFire false
team modify mobs.nameless collisionRule never
scoreboard players set #20 mobs.time 20
scoreboard players set #4 mobs.time 4
execute unless score #next mobs.id matches 0.. run scoreboard players set #next mobs.id 0
schedule function mobs:check_engine 5s
