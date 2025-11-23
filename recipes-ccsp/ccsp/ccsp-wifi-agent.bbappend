require ccsp_common_ipq.inc

FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}:"

DEPENDS_append = " cjson hal-vlan"
CFLAGS_append = " -DRDKLOGGER_SUPPORT_WIFI_ -D_ENABLE_BAND_STEERING_ -D_RDK_REF_PLATFORM_ -DDSLITE_FEATURE_SUPPORT_ -DDDNS_BROADBANDFORUM_ -DDEVICE_GATEWAY_ASSOCIATION_FEATURE_ \
                  -DFEATURE_FWUPGRADE_MANAGER_ -DFEATURE_RDKB_GPON_MANAGER_ -DFEATURE_RDKB_XDSL_PPP_MANAGER_ -DCONFIG_DFS -DWIFI_HAL_VERSION_3 -Wno-error -D_LG_MV2_PLUS_ "

LDFLAGS += " \
	-lutopiautil \
	-lcjson \
	   "
SOC="${@d.getVar('SOC_FAMILY', d, 1).split(':')[1]}"
export SOC_T = "${@d.getVar('SOC', d, 0).split('_')[0]}"
NUM_OF_RADIOS = "${@d.getVar('NUM_RADIOS', d, 1).split(':')[1]}"
CFLAGS_append = "${@bb.utils.contains('SOC_T', "ipq807x", " -D_PLATFORM_IPQ807x", " ", d)}"
CFLAGS_append = "${@bb.utils.contains('SOC_T', "ipq807x", " -DMAX_NUM_RADIOS=2", " ", d)}"
CFLAGS_append = "${@bb.utils.contains('SOC_T', "ipq54xx", " -DMAX_NUM_RADIOS=${NUM_OF_RADIOS}", " ", d)}"
CFLAGS_append = "${@bb.utils.contains('SOC_T', "ipq53xx", " -DMAX_NUM_RADIOS=${NUM_OF_RADIOS}", " ", d)}"
CFLAGS_append = "${@bb.utils.contains('SOC_T', "ipq95xx", " -DMAX_NUM_RADIOS=${NUM_OF_RADIOS}", " ", d)}"
CFLAGS_append = "${@bb.utils.contains('SOC_T', "ipq53xx", " -D_PLATFORM_IPQ53xx", " ", d)}"
CFLAGS_append = "${@bb.utils.contains('DISTRO_FEATURES', 'feature_off_channel_scan_5g', ' -DFEATURE_OFF_CHANNEL_SCAN_5G ', '', d)}"

SRC_URI_append = " \
    file://checkwifi.sh \
    file://radio_param_def.cfg \
    file://bridge_mode.sh \
    file://hostapd0.conf \
    file://hostapd1.conf \
    file://hostapd2.conf \
    file://hostapd3.conf \
    file://hostapd4.conf \
    file://hostapd5.conf \
    file://hostapd6.conf \
    file://hostapd7.conf \
    file://hostapd12.conf \
    file://hostapd13.conf \
    file://hostapd14.conf \
    file://hostapd15.conf \
    file://hostapd16.conf \
    file://hostapd17.conf \
    file://hostapd18.conf \
    file://hostapd19.conf \
    file://hostapd22.conf \
    file://hostapd23.conf \
    file://hostapd-mld0_0.conf \
    file://hostapd-mld24_1.conf \
    file://hostapd-mld2_2.conf \
    file://hostapd-mld25_3.conf \
    file://hostapd-mld4_4.conf \
    file://hostapd-mld26_5.conf \
    file://hostapd-mld6_6.conf \
    file://hostapd-mld27_7.conf \
    file://hostapd-mld12_12.conf \
    file://hostapd-mld30_13.conf \
    file://hostapd-mld14_14.conf \
    file://hostapd-mld31_15.conf \
    file://hostapd-mld24_16.conf \
    file://hostapd-mld25_17.conf \
    file://hostapd-mld26_18.conf \
    file://hostapd-mld27_19.conf \
    file://hostapd-mld30_22.conf \
    file://hostapd-mld31_23.conf \
    file://02-memleak-fix-v1.patch \
    file://03-Cosa-Wifi-apis-MaxNumber.patch \
    file://04-q3-transmitpower-issue-fix.patch \
    file://05-Dynamic-VAP-support-CosaWiFiAgent-changes.patch \    
    file://06-Bridge-VLAN-adding-ath-interface-on-reboot.patch \
    file://07-ppe-support-CosaWifiAgent-changes.patch \
    file://08-Wifi-Datamodel-Support.patch \
    file://09-DFS-Enable-Fix.patch \
    file://010-ccspwifiagent-sae-wpa3.patch \
    file://09-wifi-11be-support.patch \
    file://011-ccspwifiagent-bssid-fix.patch \
    file://011-WiFi-QCA-Adv-Features.patch \
    file://012-regulatory-missing-countries-fix.patch \
    file://012-dpp-ccsp-wifi-agent.patch  \
    file://dpp-hostapd-update.sh  \
    file://013-WDS-WiFi-QCA-Adv-Features.patch \
    file://012-ccspwifiagent-mfpc-fix.patch \
    file://014-Fix_for_TransmitPowerSupported.patch \
    file://015-cosa_enable_radio.patch \
    file://acs_Refresh_dml.patch \
    file://015-MAC-Filter-Fix.patch \
    file://016-Regulatory_Domain_fix.patch \
    file://017-Wifi-telemetry-crash-fix.patch  \
    file://018-feature_mfp_config.patch \
    file://019-RekeyingInterval.patch \
    file://018-Guard_Interval_DM_added.patch \
    file://020-ACS-channel-update.patch \
    file://021-auto-bandwidth-enable.patch \
    file://022-transmit-power-fix.patch \
    file://022-Type-DM-added.patch \
    file://023-Beacon-interval-changes.patch \
    file://024-RTS-Threshold-fix.patch \
    file://026-Beacon_interval_fix.patch \
    file://028-wifiagent-restart-issue.patch \
    file://029-mlo-ssid-fix.patch \
    file://029-spatial-streams-fix.patch \
    file://030-2024q3-mig-DFS-issue.patch \
    file://031-rfc-wpa3-fix.patch \
    file://032-Handle-wifi-reload-for-global-country-mode.patch \
    file://033-Unified-CountrycodeSet.patch \
    file://034-Reset-values-after-FR-fix.patch \
    file://035-transmit-power-issue-fix.patch \
    file://036-Ap-IsolationEnable-fix.patch \
    file://037-MLDUnit-dm-implementation.patch \
    file://sae_password_file \
    file://038-Unsupported-11BE-mode.patch \
    file://039-MFP-RFC-Issue.patch \
    file://040-Airties-Controller-notification.patch \
    file://041-lgi-compilation.patch \
    file://042-COSA-QCA-ARM-macro.patch \
    file://043-lgi_regulatory_domain_fix.patch \
    file://044-WDS-dmcli-execution-fail-error.patch \
    file://045-lgi_zerodfs_dml_error_check.patch \
    file://046-add-soft-tx-and-rx-chain-support.patch \
    file://047-wifi-reload-after-FR-for-global-country-mode.patch \
    file://048-fix-beacon-rate-for-vap.patch \
    file://049-fix-operating-standards-after-FR.patch \
    file://050-wpa3-pcm-support.patch \
    file://050_add_gcmp_encryption_support.patch \
    file://051-wpa3-transition-after-FR.patch \
    file://052-lgi-security-reset-fix.patch \
    file://053-Bandwidth-restore-post-RadioandApReset.patch \
    file://054-Beacon-interval-FactoryReset.patch \
    file://055-wifi_monitor-strncat-boundary-check.patch \
    "
do_configure_prepend() {
    sed -ni '/History/{x;d;};1h;1!{x;p;};${x;p;}' ${S}/config-atom/TR181-WiFi-USGv2.XML
    sed -i '/History/, +4d' ${S}/config-atom/TR181-WiFi-USGv2.XML
}

do_configure_prepend_aarch64() {
    sed -i "s/upload_client_debug_stats();/\/\/upload_client_debug_stats();/g" ${S}/source/TR-181/sbapi/wifi_monitor.c
}

do_install_append(){
    install -m 777 ${D}/usr/bin/CcspWifiSsp -t ${D}/usr/ccsp/wifi/
    install -m 755 ${S}/scripts/cosa_start_wifiagent.sh ${D}/usr/ccsp/wifi
    install -m 777 ${WORKDIR}/checkwifi.sh ${D}/usr/ccsp/wifi/
    install -m 777 ${WORKDIR}/radio_param_def.cfg ${D}/usr/ccsp/wifi/
    install -m 777 ${WORKDIR}/bridge_mode.sh ${D}/usr/ccsp/wifi/
    install -m 777 ${WORKDIR}/hostapd* ${D}/usr/ccsp/wifi/
    install -m 777 ${WORKDIR}/dpp-hostapd-update.sh ${D}/usr/ccsp/wifi
    install -m 756 ${WORKDIR}/sae_password_file ${D}/usr/ccsp/wifi/

}

do_install_append_ipq807x() {
     rm -f ${D}/usr/ccsp/wifi/hostapd16.conf
     rm -f ${D}/usr/ccsp/wifi/hostapd17.conf
     rm -f ${D}/usr/ccsp/wifi/hostapd22.conf
     rm -f ${D}/usr/ccsp/wifi/hostapd23.conf
     sed -i 's/ssid=rdkb_alder/ssid=rdkb_hawkeye/g' ${D}/usr/ccsp/wifi/hostapd*
}

do_install_append_ipq807x-64() {
     rm -f ${D}/usr/ccsp/wifi/hostapd16.conf
     rm -f ${D}/usr/ccsp/wifi/hostapd17.conf
     rm -f ${D}/usr/ccsp/wifi/hostapd22.conf
     rm -f ${D}/usr/ccsp/wifi/hostapd23.conf
     sed -i 's/ssid=rdkb_alder/ssid=rdkb_hawkeye/g' ${D}/usr/ccsp/wifi/hostapd*
}

FILES_${PN} += " \
    ${prefix}/ccsp/wifi/CcspWifiSsp \
    ${prefix}/ccsp/wifi/cosa_start_wifiagent.sh \
    ${prefix}/ccsp/wifi/checkwifi.sh \
    ${prefix}/ccsp/wifi/radio_param_def.cfg \
    ${prefix}/ccsp/wifi/bridge_mode.sh \
    ${prefix}/ccsp/wifi/hostapd0.conf \
    ${prefix}/ccsp/wifi/hostapd1.conf \
    ${prefix}/ccsp/wifi/hostapd2.conf \
    ${prefix}/ccsp/wifi/hostapd3.conf \
    ${prefix}/ccsp/wifi/hostapd4.conf \
    ${prefix}/ccsp/wifi/hostapd5.conf \
    ${prefix}/ccsp/wifi/hostapd6.conf \
    ${prefix}/ccsp/wifi/hostapd7.conf \
    ${prefix}/ccsp/wifi/hostapd12.conf \
    ${prefix}/ccsp/wifi/hostapd13.conf \
    ${prefix}/ccsp/wifi/hostapd14.conf \
    ${prefix}/ccsp/wifi/hostapd15.conf \
    ${prefix}/ccsp/wifi/hostapd16.conf \
    ${prefix}/ccsp/wifi/hostapd17.conf \
    ${prefix}/ccsp/wifi/hostapd18.conf \
    ${prefix}/ccsp/wifi/hostapd19.conf \
    ${prefix}/ccsp/wifi/hostapd22.conf \
    ${prefix}/ccsp/wifi/hostapd23.conf \
    ${prefix}/ccsp/wifi/hostapd-mld0_0.conf \
    ${prefix}/ccsp/wifi/hostapd-mld24_1.conf \
    ${prefix}/ccsp/wifi/hostapd-mld2_2.conf \
    ${prefix}/ccsp/wifi/hostapd-mld25_3.conf \
    ${prefix}/ccsp/wifi/hostapd-mld4_4.conf \
    ${prefix}/ccsp/wifi/hostapd-mld26_5.conf \
    ${prefix}/ccsp/wifi/hostapd-mld6_6.conf \
    ${prefix}/ccsp/wifi/hostapd-mld27_7.conf \
    ${prefix}/ccsp/wifi/hostapd-mld12_12.conf \
    ${prefix}/ccsp/wifi/hostapd-mld30_13.conf \
    ${prefix}/ccsp/wifi/hostapd-mld14_14.conf \
    ${prefix}/ccsp/wifi/hostapd-mld31_15.conf \
    ${prefix}/ccsp/wifi/hostapd-mld24_16.conf \
    ${prefix}/ccsp/wifi/hostapd-mld25_17.conf \
    ${prefix}/ccsp/wifi/hostapd-mld26_18.conf \
    ${prefix}/ccsp/wifi/hostapd-mld27_19.conf \
    ${prefix}/ccsp/wifi/hostapd-mld30_22.conf \
    ${prefix}/ccsp/wifi/hostapd-mld31_23.conf \
    ${prefix}/ccsp/wifi/dpp-hostapd-update.sh \
    ${prefix}/bin/wifi_events_consumer \
    ${prefix}/ccsp/wifi/sae_password_file \
    "

