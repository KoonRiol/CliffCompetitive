#> riol.assets:trigger/offhand/item_swap
#
#   オフハンドに持ったアイテムを戻します
#
# @within riol.assets:trigger/offhand/_

###
summon item_display ~ ~ ~ {Tags:["offhand.swap"],item:{id:"minecraft:stick"}}
item replace entity @e[tag=offhand.swap,limit=1] container.0 from entity @s weapon.offhand
item replace entity @s weapon.offhand from entity @s weapon.mainhand
item replace entity @s weapon.mainhand from entity @e[tag=offhand.swap,limit=1] container.0
kill @e[tag=offhand.swap]