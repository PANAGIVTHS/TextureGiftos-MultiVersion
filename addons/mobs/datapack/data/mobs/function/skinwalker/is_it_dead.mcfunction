# Did it kill somebody? They lie here until they respawn
execute store success score @s mobs.state run execute if entity @a[distance=..12,nbt={Health:0.0f}]
