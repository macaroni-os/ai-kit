# Distributed under the terms of the GNU General Public License v2
# Autogen by MARK Devkit

EAPI=7
inherit go-module

DESCRIPTION="AI Agent Builder and Runtime by Docker Engineering"
HOMEPAGE="https://docker.github.io/docker-agent/"
SRC_URI="
https://api.github.com/repos/docker/docker-agent/tarball/v1.172.0 -> docker-agent-1.172.0-34f2de1.tar.gz
mirror://macaroni/docker-agent-1.172.0-mark-go-bundle-34f2de1.tar.xz -> docker-agent-1.172.0-mark-go-bundle-34f2de1.tar.xz"
LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="*"
IUSE="+compress"
BDEPEND="virtual/pkgconfig
	compress? ( app-arch/upx-bin )
	
"

post_src_unpack() {
	mv docker-docker-agent-* ${S}
}
src_compile() {
	custom_ldflags=(
		"-X \"github.com/docker/docker-agent/pkg/version.Version=1.172.0\""
		"-X \"github.com/docker/docker-agent/pkg/version.Commit=34f2de1e7fbb3e4454d5bb0903ef709c102d897d\""
	)
	go build \
		-ldflags "${custom_ldflags[*]}" \
		-o docker-agent -v -x || die
	if use compress ; then
		upx --brute -1 docker-agent || die
	fi
}
src_install() {
	exeinto /usr/libexec/docker/cli-plugins
	doexe docker-agent
	dodoc README.md
}


# vim: filetype=ebuild
