# Whom does it copy? Best is somebody who is not around. If you are alone in the world, it is you
tag @a remove mobs.model
tag @p[gamemode=!creative,gamemode=!spectator] add mobs.aimed_at
execute as @a[gamemode=!spectator,tag=!mobs.aimed_at] unless entity @s[distance=..48] run tag @s add mobs.model
execute unless entity @a[tag=mobs.model,limit=1] run tag @a[gamemode=!spectator,tag=!mobs.aimed_at] add mobs.model
execute unless entity @a[tag=mobs.model,limit=1] run tag @a[tag=mobs.aimed_at] add mobs.model
tag @r[tag=mobs.model] add mobs.studied
tag @a remove mobs.model
tag @a remove mobs.aimed_at
function mobs:skinwalker/study {as:"look"}
