include recipes-core/images/ipq-pkgs.inc

WIFI_PKGS:remove = "qca-rsrcmgr"

TEST_PKGS:remove = "${AI_PKG} ifli"

TEST_PKGS:remove = "${WIFI_EZMESH_PKGS}"

IMAGE_FEATURES_remove_ipq = "read-only-rootfs"
# remove for now, it fails to build, and we don't want hotspot for demo
IMAGE_INSTALL:remove = "ccsp-hotspot-kmod"

# removing for now, it requires dbus
IMAGE_INSTALL:remove = "modemmanager"

# don't need cm-agent on fiber
IMAGE_INSTALL:remove = "ccsp-cm-agent"

# don't need crashupload
IMAGE_INSTALL:remove = "crashupload"

# no ccsp-logagent in meta-mng
IMAGE_INSTALL:remove = "ccsp-logagent"

# no need for gpsd
IMAGE_INSTALL:remove = "gpsd"

TEST_PKGS:remove = "modemmanager gpsd gpsclient valgrind"
IPQ_BASE_PKGS:remove = "modemmanager"

IMAGE_INSTALL:append = " mtd-utils-ubifs "

IMAGE_INSTALL:append = " util-linux "
# IMAGE_INSTALL += " \
#	ipq-boot \
#	${SHORTCUT_FE} \
#	board-default \
#	qca-mcs-lkm \
#	pdt \
#	"

IMAGE_INSTALL += " \
	kernel-modules \
	${IPQ_BASE_PKGS} \
	${NETWORK_PKGS} \
	${UTILS} \
	board-default \
	qc-config \
	ca-certificates \
	"

IMAGE_INSTALL_append_ipq40xx += "${SSDK_HNAT_PKGS} \
                                 ${RFS_PKGS} \
                                 ${QCA_ECM} \
                                 ${QCA_EDMA} \
                                 ${MCS_PKGS} \
                                 ${WIFI_PKGS} \
                                "

NSS_ipq95xx_64 = "${QCA_PHY_PKGS} \
		  ${SSDK_NOHNAT_PKGS} \
		  ${NSS_PKGS} \
		  ${IPQ95XX_NSS_PKGS} \
		 "

NSS_ipq95xx = "${QCA_PHY_PKGS} \
	       ${SSDK_NOHNAT_PKGS} \
	       ${NSS_PKGS} \
	       ${IPQ95XX_NSS_PKGS} \
		"

NSS_ipq807x_64 = "${SSDK_NOHNAT_PKGS} \
		  ${NSS_PKGS} \
		  ${IPQ807X_NSS_PKGS} \
		 "

NSS_ipq807x = "${SSDK_NOHNAT_PKGS} \
	       ${NSS_PKGS} \
	       ${IPQ807X_NSS_PKGS} \
	      "

NSS_ipq53xx_64 = "${SSDK_NOHNAT_PKGS} \
		  ${NSS_PKGS} \
		 "

NSS_ipq53xx = "${SSDK_NOHNAT_PKGS} \
	       ${NSS_PKGS} \
		"

NSS_ipq54xx_64 = "${QCA_PHY_PKGS} \
                  ${SSDK_NOHNAT_PKGS} \
                  ${NSS_PKGS} \
                 "

NSS_ipq54xx = "${QCA_PHY_PKGS} \
               ${SSDK_NOHNAT_PKGS} \
               ${NSS_PKGS} \
		"
IMAGE_INSTALL += " \
		${NSS} \
		${MCS_PKGS} \
		"
WIFI_ipq95xx_64 = "${WIFI_PKGS}"

WIFI_ipq95xx = "${WIFI_PKGS}"

WIFI_ipq807x_64 = "${WIFI_PKGS}"

WIFI_ipq807x = "${WIFI_PKGS}"

WIFI_ipq53xx_64 = "${WIFI_PKGS}"

WIFI_ipq53xx = "${WIFI_PKGS}"

WIFI_ipq54xx_64 = "${WIFI_PKGS}"

WIFI_ipq54xx = "${WIFI_PKGS}"

FONTANA_ipq95xx_64 = "${FONTANA_PKG}"

FONTANA_ipq95xx = "${FONTANA_PKG}"

FONTANA_ipq53xx_64 = "${FONTANA_PKG}"

FONTANA_ipq53xx = "${FONTANA_PKG}"

FONTANA_ipq54xx_64 = "${FONTANA_PKG}"

FONTANA_ipq54xx = "${FONTANA_PKG}"

IMAGE_INSTALL += "${WIFI}"
IMAGE_INSTALL += "${FONTANA_PKG}"

DEPENDS += " \
                       ${TEST_PKGS} \
                       memtester \
                       dosfstools \
                       "

IMAGE_INSTALL_remove = " \
			${EXTRA_IMAGEDEPENDS} \
			ccsp-logagent \
            ccsp-hotspot-kmod \
			"

# don't need cm-agent on fiber
IMAGE_INSTALL:remove = "ccsp-cm-agent"

# remove for now, it fails to build, and we don't want hotspot for demo
IMAGE_INSTALL:remove = "ccsp-hotspot-kmod"

# removing for now, it requires dbus
IMAGE_INSTALL:remove = "modemmanager"

# difficult to build, removing for now
IMAGE_INSTALL:remove = "ppp ppp-oe rp-pppoe"

# removing extra tools
IMAGE_INSTALL:remove = "sysstat"

IMAGE_INSTALL:remove = "gpsd"

