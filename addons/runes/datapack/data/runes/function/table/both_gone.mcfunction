# Old and new were taken in the same moment, or the new one was: the old one is only kept if it
# was not the new one that was taken
execute as @a[distance=..12] if items entity @s container.* *[custom_data~{wild_slot:1b,fresh:0b}] run clear @s *[custom_data~{fresh:1b}]
