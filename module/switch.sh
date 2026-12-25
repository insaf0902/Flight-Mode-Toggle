#!/system/bin/sh
# switch.sh state|show|hide   used by the switch in the WebUI
# Adds or removes "airplane" in the same list that Settings > Customize icon display uses.
# Every other icon keeps its setting. Nothing else is changed.
K=status_bar_hide_icon_slot_name
old=$(settings --user 0 get system $K) || { echo "! Could not read the setting. Nothing changed."; exit 1; }
# never set yet: start from the ROM's own default list, or its icons would all appear
[ "$old" = null ] && old=alarm_clock,phone,pad,pc,tv,car,sound_box,glasses,camera
new=; is=show
IFS=,
for i in $old; do
    [ "$i" = airplane ] && { is=hide; continue; }
    [ -n "$i" ] && new="$new${new:+,}$i"
done
unset IFS
case "$1" in
    state) echo $is; exit 0 ;;
    show|hide) want=$1 ;;
    *) echo "! Use state, show or hide."; exit 1 ;;
esac
[ "$want" = hide ] && new="$new${new:+,}airplane"
settings --user 0 put system $K "$new"
now=$(settings --user 0 get system $K)
[ "$now" = "$new" ] || { echo "! The phone did not accept the change."; exit 1; }
echo "$want"
