# 目線の先のブロック座標をコピーできるチャットを表示する

# 前回の結果が残っていると、何にも当たらなかったときに前回の座標が表示されてしまうので消しておく
data remove storage re_util: raycastCopy

#限界距離*10
scoreboard players set #re_util_raycast_copy_range re_util 300

execute anchored eyes positioned ^ ^ ^ run function re_util:raycast_copy/z/loop

function re_util:raycast_copy/z/message with storage re_util: raycastCopy.out

data remove storage re_util: raycastCopy
data remove storage re_util: reycastCopy

scoreboard players reset #re_util_raycast_copy_range