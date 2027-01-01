# Whom does it copy? Only real players, and not the same one twice in a row if there is a choice. Only if nobody else
# ever was in this world, it is a stranger, and now and then it is you
tag @a remove mobs.model
tag @a remove mobs.aimed_at
tag @p[gamemode=!creative,gamemode=!spectator] add mobs.aimed_at
scoreboard players set #found mobs.x 0
scoreboard players operation #old mobs.as = @s mobs.as
function mobs:skinwalker/choose_real
# Nobody but the one it just was
execute if score #found mobs.x matches 0 run scoreboard players set #old mobs.as -1
execute if score #found mobs.x matches 0 run function mobs:skinwalker/choose_real
execute if score #found mobs.x matches 1 run return run tag @a remove mobs.aimed_at
# You are the only one there ever was
execute if predicate {condition:"random_chance",type:"random_chance",chance:$SKINWALKER_AS_YOU} run tag @a[tag=mobs.aimed_at] add mobs.model
execute if entity @a[tag=mobs.model,limit=1] run return run function mobs:skinwalker/choose_here
tag @a remove mobs.aimed_at
function mobs:skinwalker/people/stranger
function mobs:skinwalker/keep_look {as:"look"}
