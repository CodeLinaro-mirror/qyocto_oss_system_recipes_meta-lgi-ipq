require recipes-ccsp/ccsp/ccsp_common_ipq.inc

FILESEXTRAPATHS_prepend := "${THISDIR}:"
SRC_URI:append = " \
                  file://001-task_health.patch \
                  file://002-fix_martian_flooding.patch \
                  file://003-rxtx-stats.patch \
                "
          

do_install_append() {
        install -m 756 ${S}/scripts/*.sh ${D}/usr/ccsp/tad/
        rm -f ${D}/usr/ccsp/tad/selfheal_bootup.sh
}

