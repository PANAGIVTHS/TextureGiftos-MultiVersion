# It tears open, and it stands there
tag @s remove mobs.shaking
tag @s remove mobs.disguised
scoreboard players set @s mobs.rest 0
data modify entity @s pose set value "standing"
data modify entity @s profile set value {texture:"mobs:entity/empty"}
data modify entity @s CustomName set value {text:"Skinwalker",color:"white"}
data modify entity @s CustomNameVisible set value 0b
team join mobs.nameless @s
function mobs:rig/labels
function mobs:skinwalker/boxes {chest:2.5,legs:1.9231}
data modify storage mobs: look set value {worn:{}}
function mobs:skinwalker/wear
function phantom:api/set {name:"sprint_speed",value:1.3}
playsound minecraft:item.axe.strip hostile @a ~ ~ ~ 1.5 0.5
playsound minecraft:entity.slime.squish hostile @a ~ ~ ~ 1.5 0.5
playsound minecraft:entity.player.hurt hostile @a ~ ~ ~ 1 0.5
particle minecraft:dust{color:[0.45,0.02,0.03],scale:2} ~ ~1.2 ~ 0.4 0.6 0.4 0 60
particle minecraft:block{block_state:"minecraft:nether_wart_block"} ~ ~1.2 ~ 0.4 0.5 0.4 0.1 60
