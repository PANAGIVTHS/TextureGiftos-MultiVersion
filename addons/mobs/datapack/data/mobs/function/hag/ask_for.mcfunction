# What is still missing in the brew
execute store result score @s mobs.wait run random value 1..5
playsound minecraft:entity.witch.ambient hostile @a ~ ~ ~ 1 0.8
execute if score @s mobs.wait matches 1 run tellraw @a[distance=..14] [{text:"<Marsh Hag> ",color:"gray"},{text:"Ah, a guest. My brew still needs a brown mushroom. Throw it here, dearie, and you shall have a cup.",color:"white"}]
execute if score @s mobs.wait matches 2 run tellraw @a[distance=..14] [{text:"<Marsh Hag> ",color:"gray"},{text:"Ah, a guest. My brew still needs the eye of a spider. Throw it here, dearie, and you shall have a cup.",color:"white"}]
execute if score @s mobs.wait matches 3 run tellraw @a[distance=..14] [{text:"<Marsh Hag> ",color:"gray"},{text:"Ah, a guest. My brew still needs a bone. Throw it here, dearie, and you shall have a cup.",color:"white"}]
execute if score @s mobs.wait matches 4 run tellraw @a[distance=..14] [{text:"<Marsh Hag> ",color:"gray"},{text:"Ah, a guest. My brew still needs something slimy. Throw it here, dearie, and you shall have a cup.",color:"white"}]
execute if score @s mobs.wait matches 5 run tellraw @a[distance=..14] [{text:"<Marsh Hag> ",color:"gray"},{text:"Ah, a guest. My brew still needs something sweet. Throw it here, dearie, and you shall have a cup.",color:"white"}]
title @a[distance=..14] actionbar {text:"Give her what she asks for, or go away",color:"green"}
