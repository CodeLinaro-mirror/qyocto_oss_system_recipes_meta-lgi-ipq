FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += "file://rbus_rdkb.conf"

do_configure:prepend() {
    # put rbus_rdkb.conf in the location expeted by meta-mng layer
    cp "${WORKDIR}/rbus_rdkb.conf" "${S}/conf/rbus_rdkb.conf"
}
