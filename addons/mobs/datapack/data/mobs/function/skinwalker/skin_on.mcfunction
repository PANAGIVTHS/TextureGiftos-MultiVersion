# From here on everyone sees a player. Only the arms still have to get in
data modify storage mobs: look set value {}
execute on passengers if entity @s[tag=mobs.is_face] run data modify storage mobs: look set from entity @s data.look
data modify entity @s profile set from storage mobs: look.profile
data modify storage mobs: look.name set value {text:"",color:"white"}
data modify storage mobs: look.name.text set from storage mobs: look.profile.name
execute if data storage mobs: look.called run data modify storage mobs: look.name.text set from storage mobs: look.called
# The one it has to hide from now
execute store result score @s mobs.as run data get storage mobs: look.pid
data modify storage mobs: who.key set value "original"
execute store result storage mobs: who.pid int 1 run scoreboard players get @s mobs.as
function mobs:skinwalker/know with storage mobs: who
data modify entity @s CustomName set from storage mobs: look.name
data modify entity @s CustomNameVisible set value 1b
# The only mob with a name to see
team join phantom_bodies @s
function mobs:rig/no_labels
function mobs:skinwalker/boxes {chest:0.8,legs:0.8}
function mobs:skinwalker/wear
function phantom:api/set {name:"sprint_speed",value:1.3}
tag @s add mobs.shaking
playsound minecraft:item.armor.equip_leather hostile @a ~ ~ ~ 1.5 0.6
playsound minecraft:entity.slime.squish hostile @a ~ ~ ~ 1.2 0.5
particle minecraft:dust{color:[0.45,0.02,0.03],scale:1.5} ~ ~1.2 ~ 0.35 0.5 0.35 0 40
