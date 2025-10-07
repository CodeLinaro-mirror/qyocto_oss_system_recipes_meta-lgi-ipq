CFLAGS_append = " -D_PLATFORM_IPQ_ "
FILESEXTRAPATHS_prepend := "${THISDIR}:"

SRC_URI += " file://002-wanmgr-bcast.patch \
             file://003-lowerlayer-update-to-pam.patch \
	   "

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
