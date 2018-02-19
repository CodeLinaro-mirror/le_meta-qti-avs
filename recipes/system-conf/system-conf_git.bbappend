FILESPATH_prepend := "${THISDIR}/system-conf:"
SRC_URI_append = " \
    file://001_open_ssid.patch \
    "

# While moving the recipe between meta repositories, ensure we don't
# apply the same patch twice
do_patch_prepend() {
    l = list()
    for i in d.getVar('SRC_URI', True).split():
        if i not in l:
            l.append(i)
    d.setVar('SRC_URI', " ".join(l))
}
