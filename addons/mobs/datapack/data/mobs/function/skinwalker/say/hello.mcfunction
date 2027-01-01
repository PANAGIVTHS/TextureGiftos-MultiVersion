# What players write when they meet. "chats" in settings.json says how often it writes at all
execute unless predicate {condition:"random_chance",type:"random_chance",chance:$SKINWALKER_CHATS} run return 0
execute store result score #line mobs.x run random value 1..5
execute if score #line mobs.x matches 1 run tellraw @a[distance=..48] {translate:"chat.type.text",with:[{selector:"@s"},"hey"]}
execute if score #line mobs.x matches 2 run tellraw @a[distance=..48] {translate:"chat.type.text",with:[{selector:"@s"},"hi"]}
execute if score #line mobs.x matches 3 run tellraw @a[distance=..48] {translate:"chat.type.text",with:[{selector:"@s"},"yo"]}
execute if score #line mobs.x matches 4 run tellraw @a[distance=..48] {translate:"chat.type.text",with:[{selector:"@s"},"hello :)"]}
execute if score #line mobs.x matches 5 run tellraw @a[distance=..48] {translate:"chat.type.text",with:[{selector:"@s"},"there you are"]}
