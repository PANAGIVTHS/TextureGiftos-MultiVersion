tag @s add mobs.locked
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^0.2 run function mobs:shots/hurl {item:{id:"minecraft:jack_o_lantern",count:1},kind:"pumpkin",up:2,ahead:0.8,life:50,turn:0}
playsound minecraft:entity.snowball.throw hostile @a ~ ~ ~ 1.2 0.5
playsound minecraft:item.firecharge.use hostile @a ~ ~ ~ 0.8 0.7
