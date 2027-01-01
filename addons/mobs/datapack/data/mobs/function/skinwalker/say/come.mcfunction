# So that you follow it. "chats" in settings.json says how often it writes at all
execute unless predicate {condition:"random_chance",type:"random_chance",chance:$SKINWALKER_CHATS} run return 0
execute store result score #line mobs.x run random value 1..5
execute if score #line mobs.x matches 1 run tellraw @a[distance=..48] {translate:"chat.type.text",with:[{selector:"@s"},"come"]}
execute if score #line mobs.x matches 2 run tellraw @a[distance=..48] {translate:"chat.type.text",with:[{selector:"@s"},"follow me"]}
execute if score #line mobs.x matches 3 run tellraw @a[distance=..48] {translate:"chat.type.text",with:[{selector:"@s"},"found something"]}
execute if score #line mobs.x matches 4 run tellraw @a[distance=..48] {translate:"chat.type.text",with:[{selector:"@s"},"over here, look"]}
execute if score #line mobs.x matches 5 run tellraw @a[distance=..48] {translate:"chat.type.text",with:[{selector:"@s"},"come here for a sec"]}
