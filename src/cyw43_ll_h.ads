pragma Ada_2012;

pragma Style_Checks (Off);
pragma Warnings (Off, "-gnatwu");

with Interfaces;   use Interfaces;
with Interfaces.C; use Interfaces.C;
with System;
with Interfaces.C.Extensions;
with HAL; use HAL;

package cyw43_ll_h is

   CYW43_IOCTL_GET_SSID : constant := (16#32#);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:31
   CYW43_IOCTL_GET_CHANNEL : constant := (16#3a#);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:32
   CYW43_IOCTL_SET_DISASSOC : constant := (16#69#);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:33
   CYW43_IOCTL_GET_ROAM_TRIGGER : constant := (16#6c#);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:34
   CYW43_IOCTL_SET_ROAM_TRIGGER : constant := (16#6f#);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:35
   CYW43_IOCTL_GET_ROAM_DELTA : constant := (16#70#);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:36
   CYW43_IOCTL_SET_ROAM_DELTA : constant := (16#73#);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:37
   CYW43_IOCTL_GET_ROAM_SCAN_PERIOD : constant := (16#74#);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:38
   CYW43_IOCTL_SET_ROAM_SCAN_PERIOD : constant := (16#77#);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:39
   CYW43_IOCTL_GET_ANTDIV : constant := (16#7e#);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:40
   CYW43_IOCTL_SET_ANTDIV : constant := (16#81#);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:41
   CYW43_IOCTL_SET_MONITOR : constant := (16#d9#);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:42
   CYW43_IOCTL_GET_RSSI : constant := (16#fe#);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:43
   CYW43_IOCTL_GET_INTERFERENCE_MODE : constant := (16#1a6#);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:44
   CYW43_IOCTL_SET_INTERFERENCE_MODE : constant := (16#1a9#);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:45
   CYW43_IOCTL_GET_VAR : constant := (16#20c#);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:46
   CYW43_IOCTL_SET_VAR : constant := (16#20f#);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:47

   CYW43_EV_SET_SSID : constant := (0);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:50
   CYW43_EV_JOIN : constant := (1);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:51
   CYW43_EV_AUTH : constant := (3);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:52
   CYW43_EV_DEAUTH : constant := (5);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:53
   CYW43_EV_DEAUTH_IND : constant := (6);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:54
   CYW43_EV_ASSOC : constant := (7);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:55
   CYW43_EV_DISASSOC : constant := (11);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:56
   CYW43_EV_DISASSOC_IND : constant := (12);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:57
   CYW43_EV_LINK : constant := (16);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:58
   CYW43_EV_PRUNE : constant := (23);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:59
   CYW43_EV_PSK_SUP : constant := (46);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:60
   CYW43_EV_ICV_ERROR : constant := (49);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:61
   CYW43_EV_ESCAN_RESULT : constant := (69);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:62
   CYW43_EV_CSA_COMPLETE_IND : constant := (80);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:63
   CYW43_EV_ASSOC_REQ_IE : constant := (87);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:64
   CYW43_EV_ASSOC_RESP_IE : constant := (88);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:65

   CYW43_STATUS_SUCCESS : constant := (0);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:68
   CYW43_STATUS_FAIL : constant := (1);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:69
   CYW43_STATUS_TIMEOUT : constant := (2);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:70
   CYW43_STATUS_NO_NETWORKS : constant := (3);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:71
   CYW43_STATUS_ABORT : constant := (4);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:72
   CYW43_STATUS_NO_ACK : constant := (5);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:73
   CYW43_STATUS_UNSOLICITED : constant := (6);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:74
   CYW43_STATUS_ATTEMPT : constant := (7);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:75
   CYW43_STATUS_PARTIAL : constant := (8);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:76
   CYW43_STATUS_NEWSCAN : constant := (9);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:77
   CYW43_STATUS_NEWASSOC : constant := (10);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:78

   CYW43_SUP_DISCONNECTED : constant := (0);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:81
   CYW43_SUP_CONNECTING : constant := (1);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:82
   CYW43_SUP_IDREQUIRED : constant := (2);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:83
   CYW43_SUP_AUTHENTICATING : constant := (3);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:84
   CYW43_SUP_AUTHENTICATED : constant := (4);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:85
   CYW43_SUP_KEYXCHANGE : constant := (5);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:86
   CYW43_SUP_KEYED : constant := (6);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:87
   CYW43_SUP_TIMEOUT : constant := (7);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:88
   CYW43_SUP_LAST_BASIC_STATE : constant := (8);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:89
   --  unsupported macro: CYW43_SUP_KEYXCHANGE_WAIT_M1 CYW43_SUP_AUTHENTICATED
   --  unsupported macro: CYW43_SUP_KEYXCHANGE_PREP_M2 CYW43_SUP_KEYXCHANGE
   --  unsupported macro: CYW43_SUP_KEYXCHANGE_WAIT_M3 CYW43_SUP_LAST_BASIC_STATE

   CYW43_SUP_KEYXCHANGE_PREP_M4 : constant := (9);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:93
   CYW43_SUP_KEYXCHANGE_WAIT_G1 : constant := (10);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:94
   CYW43_SUP_KEYXCHANGE_PREP_G2 : constant := (11);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:95

   CYW43_REASON_INITIAL_ASSOC : constant := (0);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:98
   CYW43_REASON_LOW_RSSI : constant := (1);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:99
   CYW43_REASON_DEAUTH : constant := (2);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:100
   CYW43_REASON_DISASSOC : constant := (3);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:101
   CYW43_REASON_BCNS_LOST : constant := (4);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:102
   CYW43_REASON_FAST_ROAM_FAILED : constant := (5);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:103
   CYW43_REASON_DIRECTED_ROAM : constant := (6);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:104
   CYW43_REASON_TSPEC_REJECTED : constant := (7);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:105
   CYW43_REASON_BETTER_AP : constant := (8);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:106

   CYW43_REASON_PRUNE_ENCR_MISMATCH : constant := (1);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:109
   CYW43_REASON_PRUNE_BCAST_BSSID : constant := (2);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:110
   CYW43_REASON_PRUNE_MAC_DENY : constant := (3);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:111
   CYW43_REASON_PRUNE_MAC_NA : constant := (4);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:112
   CYW43_REASON_PRUNE_REG_PASSV : constant := (5);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:113
   CYW43_REASON_PRUNE_SPCT_MGMT : constant := (6);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:114
   CYW43_REASON_PRUNE_RADAR : constant := (7);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:115
   CYW43_REASON_RSN_MISMATCH : constant := (8);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:116
   CYW43_REASON_PRUNE_NO_COMMON_RATES : constant := (9);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:117
   CYW43_REASON_PRUNE_BASIC_RATES : constant := (10);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:118
   CYW43_REASON_PRUNE_CCXFAST_PREVAP : constant := (11);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:119
   CYW43_REASON_PRUNE_CIPHER_NA : constant := (12);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:120
   CYW43_REASON_PRUNE_KNOWN_STA : constant := (13);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:121
   CYW43_REASON_PRUNE_CCXFAST_DROAM : constant := (14);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:122
   CYW43_REASON_PRUNE_WDS_PEER : constant := (15);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:123
   CYW43_REASON_PRUNE_QBSS_LOAD : constant := (16);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:124
   CYW43_REASON_PRUNE_HOME_AP : constant := (17);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:125
   CYW43_REASON_PRUNE_AP_BLOCKED : constant := (18);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:126
   CYW43_REASON_PRUNE_NO_DIAG_SUPPORT : constant := (19);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:127

   CYW43_REASON_SUP_OTHER : constant := (0);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:130
   CYW43_REASON_SUP_DECRYPT_KEY_DATA : constant := (1);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:131
   CYW43_REASON_SUP_BAD_UCAST_WEP128 : constant := (2);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:132
   CYW43_REASON_SUP_BAD_UCAST_WEP40 : constant := (3);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:133
   CYW43_REASON_SUP_UNSUP_KEY_LEN : constant := (4);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:134
   CYW43_REASON_SUP_PW_KEY_CIPHER : constant := (5);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:135
   CYW43_REASON_SUP_MSG3_TOO_MANY_IE : constant := (6);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:136
   CYW43_REASON_SUP_MSG3_IE_MISMATCH : constant := (7);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:137
   CYW43_REASON_SUP_NO_INSTALL_FLAG : constant := (8);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:138
   CYW43_REASON_SUP_MSG3_NO_GTK : constant := (9);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:139
   CYW43_REASON_SUP_GRP_KEY_CIPHER : constant := (10);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:140
   CYW43_REASON_SUP_GRP_MSG1_NO_GTK : constant := (11);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:141
   CYW43_REASON_SUP_GTK_DECRYPT_FAIL : constant := (12);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:142
   CYW43_REASON_SUP_SEND_FAIL : constant := (13);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:143
   CYW43_REASON_SUP_DEAUTH : constant := (14);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:144
   CYW43_REASON_SUP_WPA_PSK_TMO : constant := (15);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:145

   CYW43_AUTH_FLAG_WEP_ENABLED : constant := 16#0001#;  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:148
   CYW43_AUTH_FLAG_TKIP_ENABLED : constant := 16#0002#;  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:149
   CYW43_AUTH_FLAG_AES_ENABLED : constant := 16#0004#;  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:150
   CYW43_AUTH_FLAG_SHARED_ENABLED : constant := 16#00008000#;  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:151
   CYW43_AUTH_FLAG_WPA_SECURITY : constant := 16#00200000#;  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:152
   CYW43_AUTH_FLAG_WPA2_SECURITY : constant := 16#00400000#;  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:153
   CYW43_AUTH_FLAG_WPA2_SHA256_SECURITY : constant := 16#00800000#;  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:154
   CYW43_AUTH_FLAG_WPA3_SECURITY : constant := 16#01000000#;  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:155
   CYW43_AUTH_FLAG_ENTERPRISE_ENABLED : constant := 16#02000000#;  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:156
   CYW43_AUTH_FLAG_WPS_ENABLED : constant := 16#10000000#;  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:157
   CYW43_AUTH_FLAG_IBSS_ENABLED : constant := 16#20000000#;  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:158
   CYW43_AUTH_FLAG_FBT_ENABLED : constant := 16#40000000#;  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:159

   CYW43_AUTH_OPEN : constant := (0);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:168
   --  unsupported macro: CYW43_AUTH_WEP_PSK (CYW43_AUTH_FLAG_WEP_ENABLED)
   --  unsupported macro: CYW43_AUTH_WPA_TKIP_PSK (CYW43_AUTH_FLAG_WPA_SECURITY | CYW43_AUTH_FLAG_TKIP_ENABLED)
   --  unsupported macro: CYW43_AUTH_WPA2_AES_PSK (CYW43_AUTH_FLAG_WPA2_SECURITY | CYW43_AUTH_FLAG_AES_ENABLED)
   --  unsupported macro: CYW43_AUTH_WPA2_MIXED_PSK (CYW43_AUTH_FLAG_WPA2_SECURITY | CYW43_AUTH_FLAG_AES_ENABLED | CYW43_AUTH_FLAG_TKIP_ENABLED)
   --  unsupported macro: CYW43_AUTH_WPA3_SAE_AES_PSK (CYW43_AUTH_FLAG_WPA3_SECURITY | CYW43_AUTH_FLAG_AES_ENABLED)
   --  unsupported macro: CYW43_AUTH_WPA3_WPA2_AES_PSK (CYW43_AUTH_FLAG_WPA3_SECURITY | CYW43_AUTH_FLAG_WPA2_SECURITY | CYW43_AUTH_FLAG_AES_ENABLED)

   CYW43_NO_POWERSAVE_MODE : constant := (0);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:186
   CYW43_PM1_POWERSAVE_MODE : constant := (1);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:187
   CYW43_PM2_POWERSAVE_MODE : constant := (2);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:188

   CYW43_BUS_MAX_BLOCK_SIZE : constant := 64;  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:192
   CYW43_BACKPLANE_READ_PAD_LEN_BYTES : constant := 16;  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:193
   --  unsupported macro: CYW43_LL_STATE_SIZE_WORDS (526 + 1 + ((CYW43_BACKPLANE_READ_PAD_LEN_BYTES / 4) + 1))

   CYW43_CHANNEL_NONE : constant := (16#ffffffff#);  --  alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:204

  -- * This file is part of the cyw43-driver
  -- *
  -- * Copyright (C) 2019-2026 George Robotics Pty Ltd
  -- *
  -- * SPDX-License-Identifier: MIT
  --  

  -- External interface
  --*
  -- * \addtogroup cyw43_ll
  --  

  --!\{
  --*
  -- *  \internal
  -- *  \file cyw43_ll.h
  -- *  \brief Low Level CYW43 driver interface
  --  

  -- IOCTL commands
  -- Bottom bit is used to indicate "set", so divide by 2 to get real ioctl value
  -- Async events, event_type field
  -- Event status values
  -- Values used for STA and AP auth settings
  -- Values for AP auth setting
  -- prune reason codes
  -- WPA failure reason codes carried in the WLC_E_PSK_SUP event
  -- Security and authentication flags
  --*
  -- * \name Authorization types
  -- * \brief Used when setting up an access point, or connecting to an access point
  -- * \anchor CYW43_AUTH_
  --  

  --!\{
  --! No authorisation required (open)
  --! WEP PSK Security with open authentication
  --! WPA authorisation
  --! WPA2 authorisation (preferred)
  --! WPA2/WPA mixed authorisation
  --! WPA3 AES authorisation
  --! WPA2/WPA3 authorisation
  --!\}
  --!
  -- * \brief Power save mode parameter passed to cyw43_ll_wifi_pm
  --  

  -- The maximum block size for transfers on the bus.
  --!
  -- * \brief To indicate no specific channel when calling cyw43_ll_wifi_join with bssid specified
  --  

  --!
  -- * \brief Network interface types
  -- * \anchor CYW43_ITF_
  --  

  --!\{
  --/< Client interface STA mode
  --/< Access point (AP) interface mode
  --!\}
  --!
  -- * \brief Structure to return wifi scan results
  --  

  --!\{
   type anon_array1006 is array (0 .. 4) of aliased UInt32;
   type anon_array996 is array (0 .. 5) of aliased UInt8;
   type anon_array1009 is array (0 .. 1) of aliased UInt16;
   type anon_array1011 is array (0 .. 31) of aliased UInt8;
   type anon_array1013 is array (0 .. 3) of aliased UInt8;
   type anon_array1016 is array (0 .. 11) of aliased UInt8;
   type u_cyw43_ev_scan_result_t is record
      u_0 : aliased anon_array1006;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:222
      bssid : aliased anon_array996;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:223
      u_1 : aliased anon_array1009;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:224
      ssid_len : aliased UInt8;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:225
      ssid : aliased anon_array1011;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:226
      u_2 : aliased anon_array1006;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:227
      channel : aliased UInt16;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:228
      u_3 : aliased anon_array1013;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:229
      rssi : aliased Integer_16;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:230
      u_4 : aliased anon_array1016;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:231
      auth_mode : aliased UInt32;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:232
   end record
   with Convention => C_Pass_By_Copy;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:221

  --/< access point mac address
  --/< length of wlan access point name
  --/< wlan access point name
  --/< wifi channel
  --/< signal strength
  --/< security and authentication flags
   subtype cyw43_ev_scan_result_t is u_cyw43_ev_scan_result_t;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:233

  --!\}
   type anon_array1021 is array (0 .. 29) of aliased UInt8;
   type anon_union1023 (discr : unsigned := 0) is record
      case discr is
         when others =>
            scan_result : aliased cyw43_ev_scan_result_t;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:246
      end case;
   end record
   with Convention => C_Pass_By_Copy,
        Unchecked_Union => True;
   type u_cyw43_async_event_t is record
      u_0 : aliased UInt16;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:237
      flags : aliased UInt16;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:238
      event_type : aliased UInt32;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:239
      status : aliased UInt32;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:240
      reason : aliased UInt32;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:241
      u_1 : aliased anon_array1021;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:242
      c_interface : aliased UInt8;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:243
      u_2 : aliased UInt8;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:244
      u : aliased anon_union1023;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:247
   end record
   with Convention => C_Pass_By_Copy;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:236

   subtype cyw43_async_event_t is u_cyw43_async_event_t;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:248

  --!
  -- * \brief wifi scan options passed to cyw43_wifi_scan
  --  

  --!\{
  --/< version (not used)
   type anon_array1026 is array (0 .. 0) of aliased UInt16;
   type u_cyw43_wifi_scan_options_t is record
      version : aliased UInt32;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:255
      action : aliased UInt16;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:256
      u_u : aliased UInt16;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:257
      ssid_len : aliased UInt32;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:258
      ssid : aliased anon_array1011;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:259
      bssid : aliased anon_array996;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:260
      bss_type : aliased Integer_8;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:261
      scan_type : aliased Integer_8;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:262
      nprobes : aliased Integer_32;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:263
      active_time : aliased Integer_32;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:264
      passive_time : aliased Integer_32;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:265
      home_time : aliased Integer_32;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:266
      channel_num : aliased Integer_32;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:267
      channel_list : aliased anon_array1026;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:268
   end record
   with Convention => C_Pass_By_Copy;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:254

  --/< action (not used)
  --/< not used
  --/< ssid length, 0=all
  --/< ssid name
  --/< bssid (not used)
  --/< bssid type (not used)
  --/< scan type 0=active, 1=passive
  --/< number of probes (not used)
  --/< active time (not used)
  --/< passive time (not used)
  --/< home time (not used)
  --/< number of channels (not used)
  --/< channel list (not used)
   subtype cyw43_wifi_scan_options_t is u_cyw43_wifi_scan_options_t;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:269

  --!\}
  -- note: array of words
   type anon_array1031 is array (0 .. 531) of aliased UInt32;
   type u_cyw43_ll_t is record
      opaque : aliased anon_array1031;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:273
   end record
   with Convention => C_Pass_By_Copy;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:272

   subtype cyw43_ll_t is u_cyw43_ll_t;  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:274

   procedure cyw43_ll_init (self : access cyw43_ll_t; cb_data : System.Address)  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:276
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_init";

   procedure cyw43_ll_deinit (self : access cyw43_ll_t)  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:277
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_deinit";

   function cyw43_ll_bus_init (self : access cyw43_ll_t; mac : access UInt8) return int  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:279
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_bus_init";

   procedure cyw43_ll_bus_sleep (self : access cyw43_ll_t; can_sleep : Extensions.bool)  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:280
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_bus_sleep";

   procedure cyw43_ll_process_packets (self : access cyw43_ll_t)  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:281
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_process_packets";

   function cyw43_ll_ioctl
     (self : access cyw43_ll_t;
      cmd : UInt32;
      len : size_t;
      buf : access UInt8;
      iface : UInt32) return int  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:282
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_ioctl";

   function cyw43_ll_send_ethernet
     (self : access cyw43_ll_t;
      itf : int;
      len : size_t;
      buf : System.Address;
      is_pbuf : Extensions.bool) return int  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:283
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_send_ethernet";

   function cyw43_ll_wifi_on (self : access cyw43_ll_t; country : UInt32) return int  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:285
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_wifi_on";

   function cyw43_ll_wifi_pm
     (self : access cyw43_ll_t;
      pm : UInt32;
      pm_sleep_ret : UInt32;
      li_bcn : UInt32;
      li_dtim : UInt32;
      li_assoc : UInt32) return int  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:286
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_wifi_pm";

   function cyw43_ll_wifi_get_pm
     (self : access cyw43_ll_t;
      pm : access UInt32;
      pm_sleep_ret : access UInt32;
      li_bcn : access UInt32;
      li_dtim : access UInt32;
      li_assoc : access UInt32) return int  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:287
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_wifi_get_pm";

   function cyw43_ll_wifi_scan (self : access cyw43_ll_t; opts : access cyw43_wifi_scan_options_t) return int  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:288
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_wifi_scan";

   function cyw43_ll_wifi_join
     (self : access cyw43_ll_t;
      ssid_len : size_t;
      ssid : access UInt8;
      key_len : size_t;
      key : access UInt8;
      auth_type : UInt32;
      bssid : access UInt8;
      channel : UInt32) return int  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:290
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_wifi_join";

   procedure cyw43_ll_wifi_set_wpa_auth (self : access cyw43_ll_t)  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:291
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_wifi_set_wpa_auth";

   procedure cyw43_ll_wifi_rejoin (self : access cyw43_ll_t)  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:292
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_wifi_rejoin";

   function cyw43_ll_wifi_get_bssid (self_in : access cyw43_ll_t; bssid : access UInt8) return int  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:293
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_wifi_get_bssid";

   function cyw43_ll_wifi_ap_init
     (self : access cyw43_ll_t;
      ssid_len : size_t;
      ssid : access UInt8;
      auth : UInt32;
      key_len : size_t;
      key : access UInt8;
      channel : UInt32) return int  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:295
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_wifi_ap_init";

   function cyw43_ll_wifi_ap_set_up (self : access cyw43_ll_t; up : Extensions.bool) return int  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:296
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_wifi_ap_set_up";

   function cyw43_ll_wifi_ap_get_stas
     (self : access cyw43_ll_t;
      num_stas : access int;
      macs : access UInt8) return int  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:297
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_wifi_ap_get_stas";

   function cyw43_ll_gpio_set
     (self : access cyw43_ll_t;
      gpio_n : int;
      gpio_en : Extensions.bool) return int  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:300
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_gpio_set";

   function cyw43_ll_gpio_get
     (self_in : access cyw43_ll_t;
      gpio_n : int;
      gpio_en : access Extensions.bool) return int  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:301
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_gpio_get";

  -- Get mac address
   function cyw43_ll_wifi_get_mac (self_in : access cyw43_ll_t; addr : access UInt8) return int  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:305
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_wifi_get_mac";

  -- Add/remove multicast address
   function cyw43_ll_wifi_update_multicast_filter
     (self_in : access cyw43_ll_t;
      addr : access UInt8;
      add : Extensions.bool) return int  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:308
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_wifi_update_multicast_filter";

  -- Returns true while there's work to do
   function cyw43_ll_has_work (self : access cyw43_ll_t) return Extensions.bool  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:311
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_has_work";

   function cyw43_ll_bt_has_work (self : access cyw43_ll_t) return Extensions.bool  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:312
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_bt_has_work";

  -- Callbacks to be provided by mid-level interface
   function cyw43_cb_read_host_interrupt_pin (cb_data : System.Address) return int  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:315
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_cb_read_host_interrupt_pin";

   procedure cyw43_cb_ensure_awake (cb_data : System.Address)  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:316
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_cb_ensure_awake";

   procedure cyw43_cb_process_async_event (cb_data : System.Address; ev : access constant cyw43_async_event_t)  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:317
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_cb_process_async_event";

   procedure cyw43_cb_process_ethernet
     (cb_data : System.Address;
      itf : int;
      len : size_t;
      buf : access UInt8)  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:318
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_cb_process_ethernet";

  -- Low level methods used for bluetooth
   procedure cyw43_ll_write_backplane_reg
     (self_in : access cyw43_ll_t;
      addr : UInt32;
      val : UInt32)  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:321
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_write_backplane_reg";

   function cyw43_ll_read_backplane_reg (self_in : access cyw43_ll_t; addr : UInt32) return UInt32  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:322
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_read_backplane_reg";

   function cyw43_ll_write_backplane_mem
     (self_in : access cyw43_ll_t;
      addr : UInt32;
      len : UInt32;
      buf : access UInt8) return int  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:323
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_write_backplane_mem";

   function cyw43_ll_read_backplane_mem
     (self_in : access cyw43_ll_t;
      addr : UInt32;
      len : UInt32;
      buf : access UInt8) return int  -- alire/cache/pins/cyw43/third_party/cyw43-driver/src/cyw43_ll.h:324
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ll_read_backplane_mem";

  --!\}
end cyw43_ll_h;

pragma Style_Checks (On);
pragma Warnings (On, "-gnatwu");
