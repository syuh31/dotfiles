#!/bin/bash

# KYB_CH = channel on unifying receiver for the destination keyboard. Typically maps to the 1 minus the key # you press to switch keyboards
# ユニファイングレシーバーの、接続先キーボードのチャンネル。通常は、キーボードを切り替えるために押すキーの1から#を引いた値にマッピングされます。
# KYB_CH=0x00
KYB_CH=0x01
# KYB_ID = ID of the keyboard (typically this maps to the order of keyboard devices you see in the unifying software app in Advanced settings)
# キーボードの ID (通常、これは、Unifying ソフトウェア アプリの詳細設定に表示されるキーボード デバイスの順序にマッピングされます)
KYB_ID=0x00

# MSE_CH = channel on unifying receiver for the destination mouse. Typically maps 1 minus the channel button you press on the mouse to switch
# ユニファイングレシーバーのチャンネルを、マウスのチャンネル切り替えボタンに割り当てます。通常は、マウスで押したチャンネルボタンの番号から1を引いた番号をマッピングします。
# MSE_CH=0x00
MSE_CH=0x00
# MSE_ID = ID of the mouse (typically this maps to the order of mouse devices you see in the unifying software app in Advanced settings)
# マウスのID（通常、これはUnifyingソフトウェアアプリの詳細設定に表示されるマウスデバイスの順序にマッピングされます）
MSE_ID=0x02

# MSE_CH=0x02
# MSE_ID=0x02

# These typically don't change, but tap Apple menu->About This Mac->System Report->USB->USB Receiver for Logitech 
# and make sure Product ID (RCVR_PID) and Vendor ID (RCVR_VID) are accurate 
RCVR_VID=046D
# RCVR_PID=C52B
RCVR_PID=C548

# Setup Data
#    hidapitester --vidpid 046D/C548 --usagePage 0xFF00 --usage 0x0001 --open
# Switch MX Mouse to other device
#                                                                                                                 A       B       C   D       E      F    G
# hidapitester --vidpid ${RCVR_VID}:${RCVR_PID} --usage 0x0001 --usagePage 0xFF00 --open --length 7 --send-output 0x10,${MSE_ID},0x0a,0x10,${MSE_CH},0x00,0x00
# hidapitester --vidpid ${RCVR_VID}:${RCVR_PID} --usage 0x0001 --usagePage 0xFF00 --open --length 7 --send-output 0x10,${MSE_ID},0x0a,0x10,${MSE_CH},0x00,0x00
# hidapitester --vidpid ${RCVR_VID}:${RCVR_PID} --usage 0x0001 --usagePage 0xFF00 --open --length 7 --send-output 0x21,0x09,0x10,0x02,0x02,0x00,0x00
# hidapitester --vidpid ${RCVR_VID}:${RCVR_PID} --usage 0x0001 --usagePage 0xFF00 --open --length 7 --send-output 0x10,${MSE_ID},0x0a,0x1b,${MSE_CH},0x00,0x00
hidapitester --vidpid ${RCVR_VID}:${RCVR_PID} --usage 0x0001 --usagePage 0xFF00 --open --length 7 --send-output 0x10,${MSE_ID},0x0a,0x02,${MSE_CH},0x00,0x00


exit 0
