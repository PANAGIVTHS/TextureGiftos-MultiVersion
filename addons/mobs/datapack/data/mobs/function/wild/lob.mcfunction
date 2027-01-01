# Where it starts. Macro: {kind,model,scale,power}. An invisible snowball carries it
$summon snowball ~ ~ ~ {Tags:["mobs.new_shot"],Item:{id:"minecraft:snowball",count:1,components:{"minecraft:item_model":"mobs:nothing"}},Passengers:[{id:"minecraft:item_display",Tags:["mobs.lobbed","mobs.lob_$(kind)"],teleport_duration:1,item:{id:"minecraft:stick",count:1,components:{"minecraft:item_model":"$(model)"}},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[$(scale)f,$(scale)f,$(scale)f]}}]}
$function mobs:rig/fling {power:$(power)}
