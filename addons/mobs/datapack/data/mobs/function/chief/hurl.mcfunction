# His second axe
swing @s offhand
function mobs:shots/hurl {item:{id:"minecraft:iron_axe",count:1},kind:"axe",up:1.5,ahead:0.9,life:36,turn:0}
data modify entity @n[type=item_display,tag=mobs.shot,distance=..3] item set from entity @s equipment.mainhand
playsound minecraft:item.trident.throw hostile @a ~ ~ ~ 1.4 0.6
