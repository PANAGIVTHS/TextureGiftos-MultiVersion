execute store result storage runes: one.count int 1 run scoreboard players remove #count runes 1
execute at @p run summon minecraft:item ~ ~0.5 ~ {Tags:["runes.eject"],PickupDelay:0s,Item:{id:"minecraft:stone",count:1}}
data modify entity @e[type=minecraft:item,tag=runes.eject,limit=1] Item set from storage runes: one
tag @e[type=minecraft:item,tag=runes.eject] remove runes.eject
$item modify block ~ ~ ~ container.$(slot) $ONE
