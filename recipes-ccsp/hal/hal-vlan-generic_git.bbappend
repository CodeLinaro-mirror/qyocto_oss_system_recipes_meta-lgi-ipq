DEPENDS += " safec safec-common-wrapper "

FILESPATH =+ "${TOPDIR}/../rdkb/devices/ipq/hal:"
SRC_URI += "file://hal-vlan \
           "
TARGET_CFLAGS += " -I${PKG_CONFIG_SYSROOT_DIR}$(includedir)/safeclib/"
TARGET_LDFLAGS += " -lsafec"
do_configure_prepend() {
    rm ${S}/Makefile.am
    rm ${S}/vlan_hal.c
    ln -sf ${WORKDIR}/hal-vlan/source/hal-vlan/Makefile.am ${S}/Makefile.am
    ln -sf ${WORKDIR}/hal-vlan/source/hal-vlan/vlan_hal.c ${S}/vlan_hal.c
    ln -sf ${WORKDIR}/hal-vlan/source/hal-vlan/vlan_api.c ${S}/vlan_api.c
}
