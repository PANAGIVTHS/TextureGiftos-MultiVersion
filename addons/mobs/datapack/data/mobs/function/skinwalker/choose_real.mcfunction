# Another player than the one it is after and #old. Best is somebody who is far away, then somebody who was here once,
# then somebody close by. #found is 1 if there is one
execute as @a[gamemode=!spectator,tag=!mobs.aimed_at] unless score @s mobs.pid = #old mobs.as unless entity @s[distance=..64] run tag @s add mobs.model
execute if entity @a[tag=mobs.model,limit=1] run scoreboard players set #found mobs.x 1
execute if score #found mobs.x matches 1 run return run function mobs:skinwalker/choose_here
data modify storage mobs: others set from storage mobs: faces
execute as @a[gamemode=!spectator] run function mobs:skinwalker/people/not_here
execute store result storage mobs: who.pid int 1 run scoreboard players get #old mobs.as
function mobs:skinwalker/people/leave_out with storage mobs: who
execute store result score #n mobs.x run data get storage mobs: others
execute store result storage mobs: who.last int 1 run scoreboard players remove #n mobs.x 1
execute if score #n mobs.x matches 0.. run scoreboard players set #found mobs.x 1
execute if score #n mobs.x matches 0.. run function mobs:skinwalker/people/pick with storage mobs: who
execute if score #n mobs.x matches 0.. run return run function mobs:skinwalker/keep_look {as:"look"}
execute as @a[gamemode=!spectator,tag=!mobs.aimed_at] unless score @s mobs.pid = #old mobs.as run tag @s add mobs.model
execute unless entity @a[tag=mobs.model,limit=1] run return 0
scoreboard players set #found mobs.x 1
function mobs:skinwalker/choose_here
