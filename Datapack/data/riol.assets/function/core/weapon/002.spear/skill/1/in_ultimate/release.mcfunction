#> riol.assets:core/weapon/002.spear/skill/1/in_ultimate/release
#
#
# @within
#   function riol.assets:core/weapon/002.spear/skill/1/in_ultimate/attack
#   function riol.assets:core/weapon/002.spear/tick


### 実行

    tag @s remove riol.cc.002_WaterSpear.skill1.jump_absorption
    tag @s remove riol.cc.002_WaterSpear.skill1.jump
    tag @s remove riol.cc.002_WaterSpear.skill2.jump
    data modify storage riol_api: AbsorptionAPI.Argument.Amount set value -5f
    function riol.cc:core/player/absorption/_
    data remove storage riol_api: AbsorptionAPI