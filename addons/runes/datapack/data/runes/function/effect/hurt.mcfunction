$execute if entity @a[tag=runes.owner] run damage @s $(amount) runes:$(name) by @a[tag=runes.owner,limit=1]
$execute unless entity @a[tag=runes.owner] run damage @s $(amount) runes:$(name)
