#!/system/bin/sh
# Adds one overlay file on top of /product/overlay before Android starts. Nothing on /product is changed.
MODDIR=${0%/*}; LOG=$MODDIR/log.txt
if [ -f $MODDIR/booting ]; then          # the last boot never finished: stay out of the way
  rm -f $MODDIR/booting; touch $MODDIR/disable; echo "last boot did not finish, switched off" > $LOG; exit 0
fi
[ -s $MODDIR/overlay/ScreenOffFx.apk ] || { echo "overlay file missing" > $LOG; exit 0; }
touch $MODDIR/booting; sync
chcon u:object_r:system_file:s0 $MODDIR/overlay $MODDIR/overlay/ScreenOffFx.apk
mount -t overlay -o ro,lowerdir=$MODDIR/overlay:/product/overlay screenofffx /product/overlay > $LOG 2>&1 && echo "mounted" >> $LOG
