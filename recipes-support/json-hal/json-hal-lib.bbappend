FILESEXTRAPATHS:prepend := "${THISDIR}/file:"
SRC_URI += "file://001-bug-fix-for-events.patch"

do_install_append(){
    install -d ${D}${includedir}/json-rpc-common
    cp -rf ${S}/json-rpc-common/json_rpc_common.h* ${D}${includedir}/json-rpc-common
}
