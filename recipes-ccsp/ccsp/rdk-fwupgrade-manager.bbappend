FILESEXTRAPATHS_prepend := "${THISDIR}:"

SRC_URI_append += "file://rootpermission_fwupgrade.patch"

EXTRA_OECONF_remove_kirkstone = " --with-ccsp-platform=bcm --with-ccsp-arch=arm "
CFLAGS_append_kirkstone = " ${@bb.utils.contains('DISTRO_FEATURES', 'safec', ' -fPIC -I${STAGING_INCDIR}/safeclib', '-fPIC', d)}"

do_install_append () {
    # Config files and scripts
    install -d ${D}${exec_prefix}/rdk/fwupgrademanager
    ln -sf ${bindir}/fwupgrademanager ${D}${exec_prefix}/rdk/fwupgrademanager/fwupgrademanager
    install -m 644 ${S}/config/RdkFwUpgradeManager.xml ${D}/usr/rdk/fwupgrademanager/
}


FILES_${PN} = " \
   ${exec_prefix}/rdk/fwupgrademanager/fwupgrademanager \
   ${exec_prefix}/rdk/fwupgrademanager/RdkFwUpgradeManager.xml \
   ${bindir}/* \
"
