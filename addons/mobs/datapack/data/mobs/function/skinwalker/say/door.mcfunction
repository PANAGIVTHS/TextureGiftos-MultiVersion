# At a door. "chats" in settings.json says how often it writes at all
execute unless predicate {condition:"random_chance",type:"random_chance",chance:$SKINWALKER_CHATS} run return 0
execute store result score #line mobs.x run random value 1..4
execute if score #line mobs.x matches 1 run tellraw @a[distance=..48] {translate:"chat.type.text",with:[{selector:"@s"},"let me in"]}
execute if score #line mobs.x matches 2 run tellraw @a[distance=..48] {translate:"chat.type.text",with:[{selector:"@s"},"its me"]}
execute if score #line mobs.x matches 3 run tellraw @a[distance=..48] {translate:"chat.type.text",with:[{selector:"@s"},"open the door please"]}
execute if score #line mobs.x matches 4 run tellraw @a[distance=..48] {translate:"chat.type.text",with:[{selector:"@s"},"its cold out here"]}
