set_perm_recursive $MODPATH/overlay 0 0 0755 0644 u:object_r:system_file:s0
set_perm $MODPATH/post-fs-data.sh 0 0 0755
set_perm $MODPATH/service.sh 0 0 0755
[ -d /data/adb/modules/matrixfade ] && touch /data/adb/modules/matrixfade/remove   # older test version
ui_print "- Set the screen-off animation to Fade, then restart"
