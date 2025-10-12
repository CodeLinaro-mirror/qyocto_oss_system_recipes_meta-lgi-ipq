do_install:append () {
    install -d ${D}${systemd_unitdir}
    install -d ${D}${systemd_unitdir}/system/
    install -m 755 ${S}/systemd_units/meshAgent.service ${D}/${systemd_unitdir}/system/meshAgent.service
    install -m 755 ${S}/systemd_units/meshAgent.path ${D}/${systemd_unitdir}/system/meshAgent.path
}

inherit systemd
SYSTEMD_SERVICE:${PN} = "meshAgent.service meshAgent.path"

FILES:${PN}:append = " \
                      ${systemd_unitdir}/system/meshAgent.service \
                      ${systemd_unitdir}/system/meshAgent.path \
                     "
