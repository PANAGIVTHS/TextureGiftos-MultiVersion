advancement revoke @s only runes:kill
execute store result score #roll runes run random value 1..100
execute if score #roll runes matches ..$DROP_CHANCE run function runes:found {loot:"any"}
