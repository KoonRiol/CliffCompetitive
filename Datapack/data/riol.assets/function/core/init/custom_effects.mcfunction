#> riol.assets:core/init/custom_effects
#
#   カスタムエフェクトを削除！
#
# @within function riol.assets:core/**

### 削除するデー
function #oh_my_dat:please
# の前に無敵だった場合の耐性を削除
$execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{name:"invincible",owner:$(id)}] run effect clear @s resistance
# 実行
$execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{owner:$(id)}] run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffectsCache.takenDamage.needAttacker.requirementReset set value 1b
$execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{owner:$(id)}] run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffectsCache.takenDamage.noAttacker.requirementReset set value 1b
$data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{owner:$(id)}]