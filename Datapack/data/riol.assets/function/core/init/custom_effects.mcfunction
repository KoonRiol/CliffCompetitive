#> riol.assets:core/init/custom_effects
#
#   カスタムエフェクトを削除！
#
# @within function riol.assets:core/**

### 削除するデー
function #oh_my_dat:please
# の前に削除
function riol.assets:core/custom_effect/reset_owner with storage riol_api: Tmp
# 実行
$execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{owner:$(id)}] run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffectsCache.takenDamage.needAttacker.requirementReset set value 1b
$execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{owner:$(id)}] run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffectsCache.takenDamage.noAttacker.requirementReset set value 1b
$data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{owner:$(id)}]