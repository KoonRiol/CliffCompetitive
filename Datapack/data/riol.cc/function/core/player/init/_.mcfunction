#> riol.cc:core/player/init/_
#
#
#
# @within function riol.cc:core/player/_

### 初期化

# 目印用のタグを追加
tag @s add Player

# ストレージを設定
function #oh_my_dat:please

# ストレージに自分の情報を保存。(&初期設定)
function riol.cc:core/player_name/get
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].PlayerName set from storage riol_api: Tmp.PlayerName
data remove storage riol_api: Tmp