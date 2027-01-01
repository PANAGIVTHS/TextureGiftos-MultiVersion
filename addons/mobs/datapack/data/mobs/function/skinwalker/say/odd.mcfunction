# When it is close. "chats" in settings.json says how often it writes at all
execute unless predicate {condition:"random_chance",type:"random_chance",chance:$SKINWALKER_CHATS} run return 0
execute store result score #line mobs.x run random value 1..6
execute if score #line mobs.x matches 1 run tellraw @a[distance=..48] {translate:"chat.type.text",with:[{selector:"@s"},"you smell nice"]}
execute if score #line mobs.x matches 2 run tellraw @a[distance=..48] {translate:"chat.type.text",with:[{selector:"@s"},"dont turn around"]}
execute if score #line mobs.x matches 3 run tellraw @a[distance=..48] {translate:"chat.type.text",with:[{selector:"@s"},"can i see your hands"]}
execute if score #line mobs.x matches 4 run tellraw @a[distance=..48] {translate:"chat.type.text",with:[{selector:"@s"},"how do you close your eyes"]}
execute if score #line mobs.x matches 5 run tellraw @a[distance=..48] {translate:"chat.type.text",with:[{selector:"@s"},"stay"]}
execute if score #line mobs.x matches 6 run tellraw @a[distance=..48] {translate:"chat.type.text",with:[{selector:"@s"},"i like your face"]}
