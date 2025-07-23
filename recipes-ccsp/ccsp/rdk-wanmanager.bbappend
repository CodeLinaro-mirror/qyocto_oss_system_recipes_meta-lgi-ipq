CFLAGS_append = " -D_PLATFORM_IPQ_ "
FILESEXTRAPATHS_prepend := "${THISDIR}:"

SRC_URI += " file://002-wanmgr-bcast.patch \
	   "

do_configure_prepend() {
        if ${@bb.utils.contains('DISTRO_FEATURES', 'rdkb_wan_manager', 'false', 'true', d)}; then
        (python ${STAGING_BINDIR_NATIVE}/dm_pack_code_gen.py ${S}/config/RdkWanManager.xml ${S}/source/WanManager/dm_pack_datamodel.c)
        fi
}

do_install:append () {
    # Config files and scripts
    install -d ${D}${exec_prefix}/rdk/wanmanager
    ln -sf ${bindir}/wanmanager ${D}${exec_prefix}/rdk/wanmanager/wanmanager
    ln -sf ${bindir}/netmonitor ${D}${exec_prefix}/rdk/wanmanager/netmonitor
}


FILES:${PN} += " \
   ${exec_prefix}/rdk/wanmanager/wanmanager \
   ${exec_prefix}/rdk/wanmanager/netmonitor \
"
