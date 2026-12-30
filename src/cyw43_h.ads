pragma Ada_2012;
pragma Style_Checks (Off);
pragma Warnings (Off, "-gnatwu");


with Interfaces.C; use Interfaces.C;
with cyw43_ll_h;
with System;
with Interfaces.C.Extensions;
with HAL; use HAL;
package cyw43_h is

   CYW43_VERSION_MAJOR : constant := 2;  --  cyw43.h:41
   CYW43_VERSION_MINOR : constant := 0;  --  cyw43.h:42
   CYW43_VERSION_MICRO : constant := 0;  --  cyw43.h:43
   --  unsupported macro: CYW43_VERSION (CYW43_VERSION_MAJOR << 16 | CYW43_VERSION_MINOR << 8 | CYW43_VERSION_MICRO)

   CYW43_TRACE_ASYNC_EV : constant := (16#0001#);  --  cyw43.h:59
   CYW43_TRACE_ETH_TX : constant := (16#0002#);  --  cyw43.h:60
   CYW43_TRACE_ETH_RX : constant := (16#0004#);  --  cyw43.h:61
   CYW43_TRACE_ETH_FULL : constant := (16#0008#);  --  cyw43.h:62
   CYW43_TRACE_MAC : constant := (16#0010#);  --  cyw43.h:63

   CYW43_LINK_DOWN : constant := (0);  --  cyw43.h:73
   CYW43_LINK_JOIN : constant := (1);  --  cyw43.h:74
   CYW43_LINK_NOIP : constant := (2);  --  cyw43.h:75
   CYW43_LINK_UP : constant := (3);  --  cyw43.h:76
   CYW43_LINK_FAIL : constant := (-1);  --  cyw43.h:77
   CYW43_LINK_NONET : constant := (-2);  --  cyw43.h:78
   CYW43_LINK_BADAUTH : constant := (-3);  --  cyw43.h:79

   CYW43_INTERFERE_NONE : constant := (0);  --  cyw43.h:90
   CYW43_INTERFERE_NON_WLAN : constant := (1);  --  cyw43.h:91
   CYW43_INTERFERE_WLAN_MANUAL : constant := (2);  --  cyw43.h:92
   CYW43_INTERFERE_AUTO : constant := (3);  --  cyw43.h:93
   CYW43_INTERFERE_AUTO_NOISE : constant := (4);  --  cyw43.h:94
   --  unsupported macro: CYW43_DEFAULT_PM (CYW43_PERFORMANCE_PM)
   --  unsupported macro: CYW43_NONE_PM (cyw43_pm_value(CYW43_NO_POWERSAVE_MODE, 10, 0, 0, 0))
   --  unsupported macro: CYW43_AGGRESSIVE_PM (cyw43_pm_value(CYW43_PM1_POWERSAVE_MODE, 10, 0, 0, 0))
   --  unsupported macro: CYW43_PERFORMANCE_PM (cyw43_pm_value(CYW43_PM2_POWERSAVE_MODE, 200, 1, 1, 10))

  -- * This file is part of the cyw43-driver
  -- *
  -- * Copyright (C) 2019-2026 George Robotics Pty Ltd
  -- *
  -- * SPDX-License-Identifier: MIT
  --  

  --* \addtogroup cyw43_driver
  --  

  --!\{
  --*
  -- * \file cyw43.h
  -- * \brief CYW43 driver interface
  --  

  --!
  -- * \name CYW43 driver version as components
  -- * \brief Current version of the CYW43 driver as major/minor/micro components
  -- * \anchor CYW43_VERSION_
  --  

  --!\{
  --!\}
  --!
  -- * \name CYW43 driver version
  -- * \brief Combined CYW43 driver version as a 32-bit number
  --  

  --!\{
  --!\}
  --!
  -- * \name Trace flags
  -- * \anchor CYW43_TRACE_
  --  

  --!\{
  --!\}
  --!
  -- * \name Link status
  -- * \anchor CYW43_LINK_
  -- * \see cyw43_wifi_link_status() to get the wifi status
  -- * \see cyw43_tcpip_link_status() to get the overall link status
  --  

  --!\{
  --!\}
  --!
  -- * \name Interference mitigation mode
  -- * \anchor CYW43_INTERFERE_
  -- * The firmware default is \ref CYW43_INTERFERE_AUTO_NOISE.
  -- * \see cyw43_wifi_set_interference_mode() to set the mitigation mode
  -- * \see cyw43_wifi_get_interference_mode() to get the mitigation mode
  --  

  --!\{
  --!\}
   type anon_array1218 is array (0 .. 31) of aliased UInt8;
   type anon_array1318 is array (0 .. 63) of aliased UInt8;
   type anon_array1201 is array (0 .. 5) of aliased UInt8;
   type u_cyw43_t is record
      cyw43_ll : aliased cyw43_ll_h.cyw43_ll_t;  -- cyw43.h:98
      itf_state : aliased UInt8;  -- cyw43.h:100
      trace_flags : aliased UInt32;  -- cyw43.h:101
      wifi_scan_state : aliased UInt32;  -- cyw43.h:104
      wifi_join_state : aliased UInt32;  -- cyw43.h:105
      wifi_scan_env : System.Address;  -- cyw43.h:106
      wifi_scan_cb : access function (arg1 : System.Address; arg2 : access constant cyw43_ll_h.u_cyw43_ev_scan_result_t) return int;  -- cyw43.h:107
      initted : aliased Extensions.bool;  -- cyw43.h:109
      pend_disassoc : aliased Extensions.bool;  -- cyw43.h:111
      pend_rejoin : aliased Extensions.bool;  -- cyw43.h:112
      pend_rejoin_wpa : aliased Extensions.bool;  -- cyw43.h:113
      ap_auth : aliased UInt32;  -- cyw43.h:116
      ap_channel : aliased UInt8;  -- cyw43.h:117
      ap_ssid_len : aliased UInt8;  -- cyw43.h:118
      ap_key_len : aliased UInt8;  -- cyw43.h:119
      ap_ssid : aliased anon_array1218;  -- cyw43.h:120
      ap_key : aliased anon_array1318;  -- cyw43.h:121
      mac : aliased anon_array1201;  -- cyw43.h:136
   end record
   with Convention => C_Pass_By_Copy;  -- cyw43.h:97

  -- State for async events
  -- Pending things to do
  -- AP settings
  -- lwIP data
  -- mac from otp (or from cyw43_hal_generate_laa_mac if not set)
   subtype cyw43_t is u_cyw43_t;  -- cyw43.h:141

   cyw43_state : aliased cyw43_t  -- cyw43.h:143
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_state";

   cyw43_poll : access procedure  -- cyw43.h:144
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_poll";

   cyw43_sleep : aliased UInt32  -- cyw43.h:145
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_sleep";

  --!
  -- * \brief Initialize the driver
  -- *
  -- * This method must be called before using the driver
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  --  

   procedure cyw43_init (self : access cyw43_t)  -- cyw43.h:154
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_init";

  --!
  -- * \brief Shut the driver down
  -- *
  -- * This method will close the network interfaces, and free up resources
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  --  

   procedure cyw43_deinit (self : access cyw43_t)  -- cyw43.h:163
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_deinit";

  --!
  -- * \brief Send an ioctl command to cyw43
  -- *
  -- * This method sends a command to cyw43.
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param cmd the command to send
  -- * \param len the amount of data to send with the command
  -- * \param buf a buffer containing the data to send
  -- * \param iface the interface to use, either CYW43_ITF_STA or CYW43_ITF_AP
  -- * \return 0 on success
  --  

   function cyw43_ioctl
     (self : access cyw43_t;
      cmd : UInt32;
      len : size_t;
      buf : access UInt8;
      iface : UInt32) return int  -- cyw43.h:177
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ioctl";

  --!
  -- * \brief Set an ioctl whose value is a single unsigned 32-bit integer
  -- *
  -- * Convenience wrapper around \ref cyw43_ioctl for the common case of an ioctl
  -- * that takes a 4-byte value, e.g. the various \c CYW43_IOCTL_SET_xxx commands.
  -- *
  -- * \param self  the driver state object. This should always be \c &cyw43_state
  -- * \param cmd   the ioctl command to send, e.g. one of the \c CYW43_IOCTL_SET_xxx defines
  -- * \param val   the value to set
  -- * \param iface the interface to use, either \ref CYW43_ITF_STA or \ref CYW43_ITF_AP
  -- * \return 0 on success, negative error code on failure
  --  

   function cyw43_ioctl_set_u32
     (self : access cyw43_t;
      cmd : UInt32;
      val : UInt32;
      iface : UInt32) return int  -- cyw43.h:191
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ioctl_set_u32";

  --!
  -- * \brief Get an ioctl whose value is a single unsigned 32-bit integer
  -- *
  -- * Convenience wrapper around \ref cyw43_ioctl for the common case of an ioctl
  -- * that returns a 4-byte value, e.g. the various \c CYW43_IOCTL_GET_xxx commands.
  -- *
  -- * \param self    the driver state object. This should always be \c &cyw43_state
  -- * \param cmd     the ioctl command to send, e.g. one of the \c CYW43_IOCTL_GET_xxx defines
  -- * \param out_val Output: the value that was read. Must not be NULL.
  -- * \param iface   the interface to use, either \ref CYW43_ITF_STA or \ref CYW43_ITF_AP
  -- * \return 0 on success, negative error code on failure
  --  

   function cyw43_ioctl_get_u32
     (self : access cyw43_t;
      cmd : UInt32;
      out_val : access UInt32;
      iface : UInt32) return int  -- cyw43.h:205
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_ioctl_get_u32";

  --!
  -- * \brief Send a raw ethernet packet
  -- *
  -- * This method sends a raw ethernet packet.
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param itf interface to use, either CYW43_ITF_STA or CYW43_ITF_AP
  -- * \param len the amount of data to send
  -- * \param buf the data to send
  -- * \param is_pbuf true if buf points to an lwip struct pbuf
  -- * \return 0 on success
  --  

   function cyw43_send_ethernet
     (self : access cyw43_t;
      itf : int;
      len : size_t;
      buf : System.Address;
      is_pbuf : Extensions.bool) return int  -- cyw43.h:219
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_send_ethernet";

  --!
  -- * \brief Set the WiFi interference mitigation mode
  -- *
  -- * Controls how aggressively the firmware attempts to mitigate interference
  -- * on the 2.4GHz band. Higher modes reduce interference at the cost of
  -- * RX sensitivity, which can be detrimental to long range operation.
  -- *
  -- * The firmware default is \ref CYW43_INTERFERE_AUTO_NOISE, the most
  -- * aggressive mode.
  -- *
  -- * \note This setting applies globally to the radio and affects both the
  -- * STA and AP interfaces in apsta mode.
  -- *
  -- * \param self  The driver state object, always \c &cyw43_state
  -- * \param mode  Interference mitigation mode, one of \ref CYW43_INTERFERE_
  -- * \return 0 on success, negative error code on failure
  --  

   function cyw43_wifi_set_interference_mode (self : access cyw43_t; mode : UInt32) return int  -- cyw43.h:238
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_set_interference_mode";

  --!
  -- * \brief Get the current WiFi interference mitigation mode
  -- *
  -- * \param self  The driver state object, always \c &cyw43_state
  -- * \param mode  Output: current interference mitigation mode, one of \ref CYW43_INTERFERE_
  -- * \return 0 on success, negative error code on failure
  --  

   function cyw43_wifi_get_interference_mode (self : access cyw43_t; mode : access UInt32) return int  -- cyw43.h:249
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_get_interference_mode";

  --!
  -- * \brief Set the wifi power management mode
  -- *
  -- * This method sets the power management mode used by cyw43.
  -- * This should be called after cyw43_wifi_set_up
  -- *
  -- * \see cyw43_pm_value
  -- * \see CYW43_DEFAULT_PM
  -- * \see CYW43_NONE_PM
  -- * \see CYW43_AGGRESSIVE_PM
  -- * \see CYW43_PERFORMANCE_PM
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param pm Power management value
  -- * \return 0 on success
  --  

   function cyw43_wifi_pm (self : access cyw43_t; pm : UInt32) return int  -- cyw43.h:269
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_pm";

  --!
  -- * \brief Get the wifi power management mode
  -- *
  -- * This method gets the power management mode used by cyw43.
  -- * The value is expressed as an unsigned integer 0x00adbrrm where,
  -- * m = pm_mode Power management mode
  -- * rr = pm2_sleep_ret (in units of 10ms)
  -- * b = li_beacon_period
  -- * d = li_dtim_period
  -- * a = li_assoc
  -- * \see cyw43_pm_value for an explanation of these values
  -- * This should be called after cyw43_wifi_set_up
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param pm Power management value
  -- * \return 0 on success
  --  

   function cyw43_wifi_get_pm (self : access cyw43_t; pm : access UInt32) return int  -- cyw43.h:288
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_get_pm";

  --!
  -- * \brief Get the wifi link status
  -- *
  -- * Returns the status of the wifi link.
  -- *
  -- * link status        | Meaning
  -- * -------------------|--------
  -- * CYW43_LINK_DOWN    | Wifi down
  -- * CYW43_LINK_JOIN    | Connected to wifi
  -- * CYW43_LINK_FAIL    | Connection failed
  -- * CYW43_LINK_NONET   | No matching SSID found (could be out of range, or down)
  -- * CYW43_LINK_BADAUTH | Authenticatation failure
  -- *
  -- * \note If the link status is negative it indicates an error
  -- * The wifi link status for the interface CYW43_ITF_AP is always CYW43_LINK_DOWN
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param itf the interface to use, should be CYW43_ITF_STA or CYW43_ITF_AP
  -- * \return A integer value representing the link status
  --  

   function cyw43_wifi_link_status (self : access cyw43_t; itf : int) return int  -- cyw43.h:310
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_link_status";

  --!
  -- * \brief Set up and initialise wifi
  -- *
  -- * This method turns on wifi and sets the country for regulation purposes.
  -- * The power management mode is initialised to \ref CYW43_DEFAULT_PM
  -- * For CYW43_ITF_AP, the access point is enabled.
  -- * For CYW43_ITF_STA, the TCP/IP stack is reinitialised
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param itf the interface to use either CYW43_ITF_STA or CYW43_ITF_AP
  -- * \param up true to enable the link. Set to false to disable AP mode.
  -- * Setting the \em up parameter to false for CYW43_ITF_STA is ignored.
  -- * \param country the country code, see \ref CYW43_COUNTRY_
  -- *
  --  

   procedure cyw43_wifi_set_up
     (self : access cyw43_t;
      itf : int;
      up : Extensions.bool;
      country : UInt32)  -- cyw43.h:327
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_set_up";

  --!
  -- * \brief Get the mac address of the device
  -- *
  -- * This method returns the mac address of the interface.
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param itf the interface to use, either CYW43_ITF_STA or CYW43_ITF_AP
  -- * \param mac a buffer to receive the mac address
  -- * \return 0 on success
  --  

   function cyw43_wifi_get_mac
     (self : access cyw43_t;
      itf : int;
      mac : access UInt8) return int  -- cyw43.h:339
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_get_mac";

  --!
  -- * \brief Add/remove multicast group address
  -- *
  -- * This method adds/removes an address from the multicast filter, allowing
  -- * frames sent to this group to be received
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param addr a buffer containing a group mac address
  -- * \param add true to add the address, false to remove it
  -- * \return 0 on success
  --  

   function cyw43_wifi_update_multicast_filter
     (self : access cyw43_t;
      addr : access UInt8;
      add : Extensions.bool) return int  -- cyw43.h:352
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_update_multicast_filter";

  --!
  -- * \brief Perform a wifi scan for wifi networks
  -- *
  -- * Start a scan for wifi networks. Results are returned via the callback.
  -- *
  -- * \note The scan is complete when \ref cyw43_wifi_scan_active return false
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param opts An instance of \ref cyw43_wifi_scan_options_t. Values in here are currently ignored.
  -- * \param env Pointer passed back in the callback
  -- * \param result_cb Callback for wifi scan results, see \ref cyw43_ev_scan_result_t
  -- * \return 0 on success
  --  

   function cyw43_wifi_scan
     (self : access cyw43_t;
      opts : access cyw43_ll_h.u_cyw43_wifi_scan_options_t;
      env : System.Address;
      result_cb : access function (arg1 : System.Address; arg2 : access constant cyw43_ll_h.u_cyw43_ev_scan_result_t) return int) return int  -- cyw43.h:367
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_scan";

  --!
  -- * \brief Determine if a wifi scan is in progress
  -- *
  -- * This method tells you if the scan is still in progress
  -- *
  -- * \param self the driver state object. This should always be  \c &cyw43_state
  -- * \return true if a wifi scan is in progress
  --  

   function cyw43_wifi_scan_active (self : access cyw43_t) return Extensions.bool  -- cyw43.h:377
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_scan_active";

  --!
  -- * \brief Connect or \em join a wifi network
  -- *
  -- * Connect to a wifi network in STA (client) mode
  -- * After success is returned, periodically call \ref cyw43_wifi_link_status or \ref cyw43_tcpip_link_status,
  -- * to query the status of the link. It can take a many seconds to connect to fully join a network.
  -- *
  -- * \note Call \ref cyw43_wifi_leave to disassociate from a wifi network.
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param ssid_len the length of the wifi network name
  -- * \param ssid A buffer containing the wifi network name
  -- * \param key_len The length of the wifi \em password
  -- * \param key A buffer containing the wifi \em password
  -- * \param auth_type Auth type, \see CYW43_AUTH_
  -- * \param bssid the mac address of the access point to connect to. This can be NULL.
  -- * \param channel Used to set the band of the connection. This is only used if bssid is non NULL.
  -- * \return 0 on success
  --  

   function cyw43_wifi_join
     (self : access cyw43_t;
      ssid_len : size_t;
      ssid : access UInt8;
      key_len : size_t;
      key : access UInt8;
      auth_type : UInt32;
      bssid : access UInt8;
      channel : UInt32) return int  -- cyw43.h:400
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_join";

  --!
  -- * \brief Disassociate from a wifi network
  -- *
  -- * This method disassociates from a wifi network.
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param itf The interface to disconnect, either CYW43_ITF_STA or CYW43_ITF_AP
  -- * \return 0 on success
  --  

   function cyw43_wifi_leave (self : access cyw43_t; itf : int) return int  -- cyw43.h:411
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_leave";

  --!
  -- * \brief Enable or disable WiFi roaming on the STA interface
  -- *
  -- * When disabled, the firmware will remain associated to its current AP
  -- * regardless of signal strength. When enabled, roaming behaviour is
  -- * governed by the parameters set in \c cyw43_wifi_set_roam_params.
  -- *
  -- * Roaming is enabled by default.
  -- *
  -- * \param self     The driver state object, always \c &cyw43_state
  -- * \param enabled  true to enable roaming, false to disable
  -- * \return 0 on success, negative error code on failure
  --  

   function cyw43_wifi_set_roam_enabled (self : access cyw43_t; enabled : Extensions.bool) return int  -- cyw43.h:426
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_set_roam_enabled";

  --!
  -- * \brief Query whether WiFi roaming is enabled on the STA interface
  -- *
  -- * Reads back the current state of the \c roam_off iovar.
  -- *
  -- * \param self     The driver state object, always \c &cyw43_state
  -- * \param enabled  Output: true if roaming is enabled, false if disabled
  -- * \return 0 on success, negative error code on failure
  --  

   function cyw43_wifi_get_roam_enabled (self : access cyw43_t; enabled : access Extensions.bool) return int  -- cyw43.h:437
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_get_roam_enabled";

  --!
  -- * \brief Configure WiFi roaming parameters for the STA interface
  -- *
  -- * Controls when the firmware will scan for and switch to a better AP.
  -- * Roaming is a STA-mode only feature - these parameters have no effect
  -- * when called on the AP interface.
  -- *
  -- * The firmware begins scanning for alternative APs when the current AP's
  -- * RSSI drops below \p trigger_dbm. A candidate AP must have an RSSI at
  -- * least \p candidate_delta_db higher than the current AP before the
  -- * firmware will roam to it. This prevents thrashing between APs of
  -- * similar signal strength.
  -- *
  -- * The firmware defaults are a trigger of -75dBm, a delta of 20dB and a scan
  -- * period of 10.
  -- *
  -- * \param self          The driver state object, always \c &cyw43_state
  -- * \param trigger_dbm   RSSI threshold in dBm below which roam scanning begins.
  -- *                      Must be negative. Default: -75.
  -- * \param candidate_delta_db  Minimum RSSI improvement in dB a candidate AP
  -- *                      must offer over the current AP to trigger a roam.
  -- *                      Default: 20.
  -- * \param scan_period   How often the firmware scans for better APs while
  -- *                      below the trigger threshold. Default: 10. The unit is
  -- *                      not documented by the vendor; it is believed to be
  -- *                      seconds, and the firmware range checks nothing.
  -- * \return 0 on success, negative error code on failure
  --  

   function cyw43_wifi_set_roam_params
     (self : access cyw43_t;
      trigger_dbm : Interfaces.C.Extensions.Signed_32;
      candidate_delta_db : Interfaces.C.Extensions.Signed_32;
      scan_period : Interfaces.C.Extensions.Signed_32) return int  -- cyw43.h:467
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_set_roam_params";

  --!
  -- * \brief Retrieve the current WiFi roaming parameters for the STA interface
  -- *
  -- * Reads back the roaming parameters that are currently set.
  -- * Any pointer may be NULL if that parameter is not required.
  -- *
  -- * \param self                The driver state object, always \c &cyw43_state
  -- * \param trigger_dbm         Output: RSSI threshold in dBm below which roam
  -- *                            scanning begins. Will be a negative value.
  -- * \param candidate_delta_db  Output: Minimum RSSI improvement in dB a candidate
  -- *                            AP must offer over the current AP to trigger a roam.
  -- * \param scan_period         Output: How often the firmware scans for better
  -- *                            APs while below the trigger threshold.
  -- * \return 0 on success, negative error code on failure
  --  

   function cyw43_wifi_get_roam_params
     (self : access cyw43_t;
      trigger_dbm : access Interfaces.C.Extensions.Signed_32;
      candidate_delta_db : access Interfaces.C.Extensions.Signed_32;
      scan_period : access Interfaces.C.Extensions.Signed_32) return int  -- cyw43.h:494
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_get_roam_params";

  --!
  -- * \brief Get the signal strength (RSSI) of the wifi network
  -- *
  -- * For STA (client) mode, returns the signal strength or RSSI of the wifi network.
  -- * An RSSI value of zero is returned if you call this function before a network is connected.
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param rssi a pointer to which the returned RSSI value is stored.
  -- * \return 0 on success
  --  

   function cyw43_wifi_get_rssi (self : access cyw43_t; rssi : access Interfaces.C.Extensions.Signed_32) return int  -- cyw43.h:527
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_get_rssi";

  --!
  -- * \brief Get the BSSID of the connected wifi network
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param bssid a buffer to receive the BSSID
  -- * \return 0 on success
  --  

   function cyw43_wifi_get_bssid (self : access cyw43_t; bssid : access UInt8) return int  -- cyw43.h:536
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_get_bssid";

  --!
  -- * \brief Get the ssid for the access point
  -- *
  -- * For access point (AP) mode, this method can be used to get the SSID name of the wifi access point.
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param len Returns the length of the AP SSID name
  -- * \param buf Returns a pointer to an internal buffer containing the AP SSID name
  --  

   procedure cyw43_wifi_ap_get_ssid
     (self : access cyw43_t;
      len : access size_t;
      buf : System.Address)  -- cyw43.h:547
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_ap_get_ssid";

  --!
  -- * \brief Get the security authorisation used in AP mode
  -- *
  -- * For access point (AP) mode, this method can be used to get the security authorisation mode.
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \return the current security authorisation mode for the access point
  --  

   function cyw43_wifi_ap_get_auth (self : access cyw43_t) return UInt32  -- cyw43.h:560
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_ap_get_auth";

  --!
  -- * \brief Set the the channel for the access point
  -- *
  -- * For access point (AP) mode, this method can be used to set the channel used for the wifi access point.
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param channel Wifi channel to use for the wifi access point
  --  

   procedure cyw43_wifi_ap_set_channel (self : access cyw43_t; channel : UInt32)  -- cyw43.h:572
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_ap_set_channel";

  --!
  -- * \brief Set the ssid for the access point
  -- *
  -- * For access point (AP) mode, this method can be used to set the SSID name of the wifi access point.
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param len The length of the AP SSID name
  -- * \param buf A buffer containing the AP SSID name
  --  

   procedure cyw43_wifi_ap_set_ssid
     (self : access cyw43_t;
      len : size_t;
      buf : access UInt8)  -- cyw43.h:585
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_ap_set_ssid";

  --!
  -- * \brief Set the password for the wifi access point
  -- *
  -- * For access point (AP) mode, this method can be used to set the password for the wifi access point.
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param len The length of the AP password
  -- * \param buf A buffer containing the AP password
  --  

   procedure cyw43_wifi_ap_set_password
     (self : access cyw43_t;
      len : size_t;
      buf : access UInt8)  -- cyw43.h:599
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_ap_set_password";

  --!
  -- * \brief Set the security authorisation used in AP mode
  -- *
  -- * For access point (AP) mode, this method can be used to set how access to the access point is authorised.
  -- *
  -- * Auth mode                 | Meaning
  -- * --------------------------|--------
  -- * CYW43_AUTH_OPEN           | Use an open access point with no authorisation required
  -- * CYW43_AUTH_WPA_TKIP_PSK   | Use WPA authorisation
  -- * CYW43_AUTH_WPA2_AES_PSK   | Use WPA2 (preferred)
  -- * CYW43_AUTH_WPA2_MIXED_PSK | Use WPA2/WPA mixed (currently treated the same as \ref CYW43_AUTH_WPA2_AES_PSK)
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param auth Auth mode for the access point
  --  

   procedure cyw43_wifi_ap_set_auth (self : access cyw43_t; auth : UInt32)  -- cyw43.h:619
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_ap_set_auth";

  --!
  -- * \brief Get the maximum number of devices (STAs) that can be associated with the wifi access point
  -- *
  -- * For access point (AP) mode, this method can be used to get the maximum number of devices that can be
  -- * connected to the wifi access point.
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param max_stas Returns the maximum number of devices (STAs) that can be connected to the access point
  -- * (set to 0 on error)
  --  

   procedure cyw43_wifi_ap_get_max_stas (self : access cyw43_t; max_stas : access int)  -- cyw43.h:633
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_ap_get_max_stas";

  --!
  -- * \brief Get the number of devices (STAs) associated with the wifi access point
  -- *
  -- * For access point (AP) mode, this method can be used to get the number of devices and mac addresses of devices
  -- * connected to the wifi access point.
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param num_stas Caller must provide the number of MACs that will fit in the macs buffer;
  -- * The supplied buffer should have enough room for 6 bytes per MAC address.
  -- * Returns the number of devices (STA) connected to the access point.
  -- * \param macs Returns up to num_stas MAC addresses of devices (STA) connected to the access point.
  -- * Call \ref cyw43_wifi_ap_get_max_stas to determine how many mac addresses can be returned.
  --  

   procedure cyw43_wifi_ap_get_stas
     (self : access cyw43_t;
      num_stas : access int;
      macs : access UInt8)  -- cyw43.h:648
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_wifi_ap_get_stas";

  --!
  -- * \brief Determines if the cyw43 driver been initialised
  -- *
  -- * Returns true if the cyw43 driver has been initialised with a call to \ref cyw43_init
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \return True if the cyw43 driver has been initialised
  --  

   function cyw43_is_initialized (self : access cyw43_t) return Extensions.bool  -- cyw43.h:658
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_is_initialized";

  --!
  -- * \brief Initialise the IP stack
  -- *
  -- * This method must be provided by the network stack interface
  -- * It is called to initialise the IP stack.
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param itf the interface used, either CYW43_ITF_STA or CYW43_ITF_AP
  --  

   procedure cyw43_cb_tcpip_init (self : access cyw43_t; itf : int)  -- cyw43.h:671
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_cb_tcpip_init";

  --!
  -- * \brief Deinitialise the IP stack
  -- *
  -- * This method must be provided by the network stack interface
  -- * It is called to close the IP stack and free resources.
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param itf the interface used, either CYW43_ITF_STA or CYW43_ITF_AP
  --  

   procedure cyw43_cb_tcpip_deinit (self : access cyw43_t; itf : int)  -- cyw43.h:682
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_cb_tcpip_deinit";

  --!
  -- * \brief Notify the IP stack that the link is up
  -- *
  -- * This method must be provided by the network stack interface
  -- * It is called to notify the IP stack that the link is up.
  -- * This can, for example be used to request an IP address via DHCP.
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param itf the interface used, either CYW43_ITF_STA or CYW43_ITF_AP
  --  

   procedure cyw43_cb_tcpip_set_link_up (self : access cyw43_t; itf : int)  -- cyw43.h:694
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_cb_tcpip_set_link_up";

  --!
  -- * \brief Notify the IP stack that the link is down
  -- *
  -- * This method must be provided by the network stack interface
  -- * It is called to notify the IP stack that the link is down.
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param itf the interface used, either CYW43_ITF_STA or CYW43_ITF_AP
  --  

   procedure cyw43_cb_tcpip_set_link_down (self : access cyw43_t; itf : int)  -- cyw43.h:705
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_cb_tcpip_set_link_down";

  --!
  -- * \brief Get the link status
  -- *
  -- * Returns the status of the link which is a superset of the wifi link status returned by \ref cyw43_wifi_link_status
  -- * \note If the link status is negative it indicates an error
  -- *
  -- * link status        | Meaning
  -- * -------------------|--------
  -- * CYW43_LINK_DOWN    | Wifi down
  -- * CYW43_LINK_JOIN    | Connected to wifi
  -- * CYW43_LINK_NOIP    | Connected to wifi, but no IP address
  -- * CYW43_LINK_UP      | Connect to wifi with an IP address
  -- * CYW43_LINK_FAIL    | Connection failed
  -- * CYW43_LINK_NONET   | No matching SSID found (could be out of range, or down)
  -- * CYW43_LINK_BADAUTH | Authenticatation failure
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param itf the interface for which to return the link status, should be CYW43_ITF_STA or CYW43_ITF_AP
  -- * \return A value representing the link status
  --  

   function cyw43_tcpip_link_status (self : access cyw43_t; itf : int) return int  -- cyw43.h:727
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_tcpip_link_status";

  --!
  -- * \brief Set the value of the cyw43 gpio
  -- *
  -- * Set the value of a cyw43 gpio.
  -- * \note Check the datasheet for the number and purpose of the cyw43 gpios.
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param gpio number of the gpio to set
  -- * \param val value for the gpio
  -- * \return 0 on success
  --  

   function cyw43_gpio_set
     (self : access cyw43_t;
      gpio : int;
      val : Extensions.bool) return int  -- cyw43.h:741
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_gpio_set";

  --!
  -- * \brief Get the value of the cyw43 gpio
  -- *
  -- * Get the value of a cyw43 gpio.
  -- * \note Check the datasheet for the number and purpose of the cyw43 gpios.
  -- *
  -- * \param self the driver state object. This should always be \c &cyw43_state
  -- * \param gpio number of the gpio to get
  -- * \param val Returns the value of the gpio
  -- * \return 0 on success
  --  

   function cyw43_gpio_get
     (self : access cyw43_t;
      gpio : int;
      val : access Extensions.bool) return int  -- cyw43.h:754
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_gpio_get";

  --!
  -- * \brief Return a power management value to pass to cyw43_wifi_pm
  -- *
  -- * Generate the power management (PM) value to pass to cyw43_wifi_pm
  -- *
  -- * pm_mode                  | Meaning
  -- * -------------------------|--------
  -- * CYW43_NO_POWERSAVE_MODE  | No power saving
  -- * CYW43_PM1_POWERSAVE_MODE | Aggressive power saving which reduces wifi throughput
  -- * CYW43_PM2_POWERSAVE_MODE | Power saving with High throughput (preferred). Saves power when there is no wifi activity for some time.
  -- *
  -- * \see \ref CYW43_DEFAULT_PM
  -- * \see \ref CYW43_NONE_PM
  -- * \see \ref CYW43_AGGRESSIVE_PM
  -- * \see \ref CYW43_PERFORMANCE_PM
  -- *
  -- * \param pm_mode Power management mode
  -- * \param pm2_sleep_ret_ms The maximum time to wait before going back to sleep for CYW43_PM2_POWERSAVE_MODE mode.
  -- * Value measured in milliseconds and must be between 10 and 2000ms and divisible by 10
  -- * \param li_beacon_period Wake period is measured in beacon periods
  -- * \param li_dtim_period Wake interval measured in DTIMs. If this is set to 0, the wake interval is measured in beacon periods
  -- * \param li_assoc Wake interval sent to the access point
  --  

   function cyw43_pm_value
     (pm_mode : UInt8;
      pm2_sleep_ret_ms : Interfaces.C.Extensions.Unsigned_16;
      li_beacon_period : UInt8;
      li_dtim_period : UInt8;
      li_assoc : UInt8) return UInt32  -- cyw43.h:780
   with Import => True, 
        Convention => C, 
        External_Name => "cyw43_pm_value";

  -- listen interval sent to ap
  -- cyw43_ll_wifi_pm multiplies this by 10
  -- CYW43_PM2_POWERSAVE_MODE etc
  --!
  -- * \brief Default power management mode
  --  

  --!
  -- * \brief No power management
  --  

  --!
  -- * \brief Aggressive power management mode for optimal power usage at the cost of performance
  --  

  --!
  -- * \brief Performance power management mode where more power is used to increase performance
  --  

  --!
  -- * \brief Initialise the Bluetooth HCI layer
  -- *
  -- * \return zero on success
  --  

  --!
  -- * \brief Read data from the Bluetooth HCI layer
  -- *
  -- * \param buf Buffer to be filled with hci data
  -- * \param max_size The maximum size of the buffer
  -- * \param len Returns the length of the data in the buffer including an initial 4 byte header. The last byte of the header is the packet type
  -- * \return zero on success
  --  

  --!
  -- * \brief Write data to the Bluetooth HCI layer
  -- *
  -- * \param buf Data to write
  -- * \param len Size of data to send. Must include a 4 byte header. The last byte of the header should be the packet type
  -- * \return zero on success
  --  

  --!
  -- * \brief Callback for the Bluetooth HCI layer to do processing
  --  

  --!
  -- * \brief Initialise the cyw43's Bluetooth controller.
  -- *
  -- * The UART must be initialised and have flow control enabled before calling this function.
  -- *
  -- * \return zero on success
  --  

  --!
  -- * \brief Deinitialise the cyw43's Bluetooth controller.
  -- *
  -- * \return zero on success
  --  

  --!
  -- * \brief Tell the Bluetooth controller to go to sleep.
  -- *
  -- * \return zero on success
  --  

  --!
  -- * \brief Query whether the controller woke up.
  -- *
  -- * \return true if the controller woke up, false otherwise
  --  

  --!
  -- * \brief Wake up the Bluetooth controller.
  -- *
  -- * \return zero on success
  --  

  --!\} // cyw43_driver doxygen group
end cyw43_h;

pragma Style_Checks (On);
pragma Warnings (On, "-gnatwu");
