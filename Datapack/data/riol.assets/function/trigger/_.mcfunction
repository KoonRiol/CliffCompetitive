#> riol.assets:trigger/_
#
#   トリガー系の処理を行います。
#
# @within riol.cc:core/tick/_

### トリガー系の処理を行います。

execute as @a[tag=riol.cc.trigger.left_click] at @s run function riol.assets:trigger/left_click/_
execute as @a[tag=riol.cc.trigger.right_click] at @s run function riol.assets:trigger/right_click/_
execute as @a[predicate=riol.assets:offhand] at @s run function riol.assets:trigger/offhand/_
execute as @a[predicate=riol.cc:input/jump] at @s run function riol.assets:trigger/jump/_
execute as @a[tag=riol.cc.trigger.kill] at @s run function riol.assets:trigger/kill/_
execute as @e[tag=riol.cc.trigger.tick] at @s run function riol.assets:trigger/tick/_
execute as @a[tag=riol.cc.weapon.bow] at @s run function riol.assets:core/weapon/001.bow/tick
execute as @a[tag=riol.cc.weapon.spear] at @s run function riol.assets:core/weapon/002.spear/tick