CFLAGS += " -DWAN_FAILOVER_SUPPORTED "
FILES_${PN}_append += "${systemd_unitdir}/system/meshAgent.service"

do_install:append () {
    install -d ${D}${systemd_unitdir}
    install -d ${D}${systemd_unitdir}/system/
    install -d ${D}/etc/systemd/system/multi-user.target.wants/
    install -m 755 ${S}/systemd_units/meshAgent.service ${D}/${systemd_unitdir}/system/meshAgent.service
    ln -sf /etc/systemd/system/meshAgent.service \
        ${D}/etc/systemd/system/multi-user.target.wants/meshAgent.service
}

