# With several effects on the sword, a hit picks one of them
execute if score #effects runes matches 0 run return 0
execute store result score #roll runes run random value 0..999
execute unless score #roll runes < #status_chance runes run return 0
execute store result score #pick runes run random value 0..5
scoreboard players operation #pick runes %= #effects runes
$PICK_EFFECT
