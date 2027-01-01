# Whom does it copy? Never the same one twice in a row. Best is somebody who is far away, then somebody who was here
# once, then somebody close by. If nobody else ever was in this world, it is a stranger, and now and then it is you
tag @a remove mobs.model
scoreboard players operation #old mobs.as = @s mobs.as
tag @p[gamemode=!creative,gamemode=!spectator] add mobs.aimed_at
execute as @a[gamemode=!spectator,tag=!mobs.aimed_at] unless score @s mobs.pid = #old mobs.as unless entity @s[distance=..64] run tag @s add mobs.model
execute if entity @a[tag=mobs.model,limit=1] run return run function mobs:skinwalker/choose_here
data modify storage mobs: others set from storage mobs: faces
execute as @a run function mobs:skinwalker/people/not_here
execute store result storage mobs: who.pid int 1 run scoreboard players get @s mobs.as
function mobs:skinwalker/people/leave_out with storage mobs: who
execute store result score #n mobs.x run data get storage mobs: others
execute store result storage mobs: who.last int 1 run scoreboard players remove #n mobs.x 1
execute if score #n mobs.x matches 0.. run function mobs:skinwalker/people/pick with storage mobs: who
execute if score #n mobs.x matches 0.. run tag @a remove mobs.aimed_at
execute if score #n mobs.x matches 0.. run return run function mobs:skinwalker/keep_look {as:"look"}
execute as @a[gamemode=!spectator,tag=!mobs.aimed_at] unless score @s mobs.pid = #old mobs.as run tag @s add mobs.model
execute unless entity @a[tag=mobs.model,limit=1] if predicate {condition:"random_chance",type:"random_chance",chance:$SKINWALKER_AS_YOU} run tag @a[tag=mobs.aimed_at] add mobs.model
execute if entity @a[tag=mobs.model,limit=1] run return run function mobs:skinwalker/choose_here
tag @a remove mobs.aimed_at
function mobs:skinwalker/people/stranger
function mobs:skinwalker/keep_look {as:"look"}
