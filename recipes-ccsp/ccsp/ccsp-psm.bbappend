require ccsp_common_ipq.inc
FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}:"
SRC_URI += "file://bbhm_def_cfg_ipq.xml \
            file://001-ofw-compilation.patch \
            file://002-psm-set-nullkey-check.patch \
            "

do_install_append() {
    # Config files and scripts
    install -d ${D}/usr/ccsp/config
    install -m 644 ${WORKDIR}/bbhm_def_cfg_ipq.xml ${D}/usr/ccsp/config/bbhm_def_cfg.xml
}
