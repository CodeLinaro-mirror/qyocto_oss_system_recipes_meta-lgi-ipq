require ccsp_common_ipq.inc
CFLAGS += " -Werror=format-truncation=1 "
CFLAGS += " ${@bb.utils.contains('DISTRO_FEATURES', 'safec', '', ' -DSAFEC_DUMMY_API', d)}"

FILESEXTRAPATHS_prepend := "${THISDIR}:"

SOC="${@d.getVar('SOC_FAMILY', d, 1).split(':')[1]}"
export SOC_T = "${@d.getVar('SOC', d, 0).split('_')[0]}"
NUM_OF_RADIOS = "${@d.getVar('NUM_RADIOS', d, 1).split(':')[1]}"
CFLAGS += "${@bb.utils.contains('SOC_T', "ipq807x", " -D_PLATFORM_IPQ807x", " ", d)}"
CFLAGS += "${@bb.utils.contains('SOC_T', "ipq807x", " -DMAX_NUM_RADIOS=2", " ", d)}"
CFLAGS_append = "${@bb.utils.contains('SOC_T', "ipq54xx", " -DMAX_NUM_RADIOS=${NUM_OF_RADIOS}", " ", d)}"
CFLAGS_append = "${@bb.utils.contains('SOC_T', "ipq53xx", " -DMAX_NUM_RADIOS=${NUM_OF_RADIOS}", " ", d)}"
CFLAGS_append = "${@bb.utils.contains('SOC_T', "ipq95xx", " -DMAX_NUM_RADIOS=${NUM_OF_RADIOS}", " ", d)}"
CFLAGS_append = "${@bb.utils.contains('SOC_T', "ipq95xx", " -DETH_5_PORTS", " ", d)}"
CFLAGS_append = "${@bb.utils.contains('SOC_T', "ipq54xx", " -DETH_5_PORTS", " ", d)}"
CFLAGS += "${@bb.utils.contains('SOC_T', "ipq95xx", " -D_PLATFORM_IPQ95xx", " ", d)}"
CFLAGS += "${@bb.utils.contains('SOC_T', "ipq54xx", " -D_PLATFORM_IPQ54xx", " ", d)}"
CFLAGS += "${@bb.utils.contains('SOC_T', "ipq53xx", " -D_PLATFORM_IPQ53xx", " ", d)}"
CFLAGS += " -D_2_5G_ETHERNET_SUPPORT_ "


SRC_URI += " \
	     file://003-Ethagent-eth-interface-name-change.patch \
	     file://021-Ethagent-switch-port-handling.patch \
	     file://023-Ethagent-erouter0-support.patch"
