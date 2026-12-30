# Give back what does not belong here
execute at @p run summon minecraft:item ~ ~0.5 ~ {Tags:["runes.eject"],PickupDelay:0s,Item:{id:"minecraft:stone",count:1}}
$data modify entity @e[type=minecraft:item,tag=runes.eject,limit=1] Item set from block ~ ~ ~ Items[{Slot:$(slot)b}]
tag @e[type=minecraft:item,tag=runes.eject] remove runes.eject
$item replace block ~ ~ ~ container.$(slot) with minecraft:air
