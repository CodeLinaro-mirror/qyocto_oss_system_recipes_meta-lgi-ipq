#!/bin/sh
# Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
# SPDX-License-Identifier: Apache-2.0
#
wlan0=$(iwconfig ath0|grep IEEE\ 802.11)
wifi_driver_init=${#wlan0}
check_dual_band=1
if [ $wifi_driver_init != 0 ]; then
	echo "Wifi (single band) driver is initialized"
        while [ $check_dual_band -le 5 ]
        do
           echo "checking for dual band support:$check_dual_band"
           wlan1=$(iwconfig ath1|grep IEEE\ 802.11)
           wifi_dual_band=${#wlan1}
           if [ $wifi_dual_band != 0 ]; then
               break
           fi
           check_dual_band=`expr $check_dual_band + 1`
           sleep 1;
        done
	sleep 1;
	touch /tmp/wifi_driver_initialized
else
	echo "Wifi driver is not initialized"
fi
