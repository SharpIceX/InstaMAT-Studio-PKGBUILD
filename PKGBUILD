# shellcheck disable=SC2148 disable=SC2034 disable=SC2154

# Maintainer: SharpIce <SharpIce@SharpIce.top>

pkgname=instamat-studio
pkgver=3.0
pkgrel=1
pkgdesc="InstaMAT Studio for Linux"
arch=('x86_64')
url="https://instamat.io/"
license=('custom')
options=('!strip')

depends=('bash' 'libglvnd' 'libx11' 'fontconfig' 'freetype2' 'libxcb' 'libxkbcommon' 'libcurl-gnutls' 'fcitx5-qt')

source=("instamat.zip" "instamat-studio.sh")
sha256sums=('SKIP' 'SKIP')

prepare() {
    bsdtar -xf InstaMATStudio-3.0.rpm
}

package() {
    install -dm755 "${pkgdir}/opt/InstaMATStudio"
    cp -r opt/InstaMATStudio/* "${pkgdir}/opt/InstaMATStudio/"
 
    cp -a usr "${pkgdir}/"
    install -Dm755 "${srcdir}/instamat-studio.sh" "${pkgdir}/usr/bin/instamat-studio"

    local input_plugin_dir="${pkgdir}/opt/InstaMATStudio/plugins/platforminputcontexts"
    rm -f "${input_plugin_dir}/libibusplatforminputcontextplugin.so"
    rm -f "${input_plugin_dir}/libcomposeplatforminputcontextplugin.so"
    rm -f "${input_plugin_dir}/libfcitx5platforminputcontextplugin.so"
    ln -sf /usr/lib/qt6/plugins/platforminputcontexts/libfcitx5platforminputcontextplugin.so "${input_plugin_dir}/"
}
