# It copies what they wear, but not what that does. Macro: {slot}
$execute unless data storage mobs: look.worn.$(slot) run return 0
$data modify storage mobs: look.worn.$(slot).count set value 1
$execute if data storage mobs: look.worn.$(slot).components."minecraft:enchantments" run data modify storage mobs: look.worn.$(slot).components."minecraft:enchantment_glint_override" set value 1b
$data remove storage mobs: look.worn.$(slot).components."minecraft:enchantments"
$data modify storage mobs: look.worn.$(slot).components."minecraft:attribute_modifiers" set value []
