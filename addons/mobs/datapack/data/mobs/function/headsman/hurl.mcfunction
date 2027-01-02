# The axe itself
swing @s mainhand
function mobs:shots/hurl {item:{id:"minecraft:iron_axe",count:1},kind:"axe_big",up:1.8,ahead:1,life:40,turn:0}
data modify entity @n[type=item_display,tag=mobs.shot,distance=..3] item set from entity @s equipment.mainhand
execute as @n[type=item_display,tag=mobs.shot,distance=..3] run function mobs:shots/spin
playsound minecraft:item.trident.throw hostile @a ~ ~ ~ 1.6 0.4
