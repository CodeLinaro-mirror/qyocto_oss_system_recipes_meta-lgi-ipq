RDEPENDS:${PN}:remove = "dbus"
DEPENDS:remove = "dbus"

do_install:append() {
    sed -i -e 's/10d/-/g' ${D}${exec_prefix}/lib/tmpfiles.d/tmp.conf
    sed -i -e 's/30d/-/g' ${D}${exec_prefix}/lib/tmpfiles.d/tmp.conf
}
