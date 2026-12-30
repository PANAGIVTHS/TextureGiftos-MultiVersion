$execute if entity @a[tag=runes.me] run damage @s $(amount) runes:$(name) by @a[tag=runes.me,limit=1]
$execute unless entity @a[tag=runes.me] run damage @s $(amount) runes:$(name)
