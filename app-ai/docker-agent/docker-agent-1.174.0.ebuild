# Distributed under the terms of the GNU General Public License v2
# Autogen by MARK Devkit

EAPI=7
inherit go-module

DESCRIPTION="AI Agent Builder and Runtime by Docker Engineering"
HOMEPAGE="https://docker.github.io/docker-agent/"
SRC_URI="
https://api.github.com/repos/docker/docker-agent/tarball/v1.174.0 -> docker-agent-1.174.0-314c86f.tar.gz
mirror://macaroni/docker-agent-1.174.0-mark-go-bundle-314c86f.tar.xz -> docker-agent-1.174.0-mark-go-bundle-314c86f.tar.xz"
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
		"-X \"github.com/docker/docker-agent/pkg/version.Version=1.174.0\""
		"-X \"github.com/docker/docker-agent/pkg/version.Commit=314c86f5063c06e5a1c87ca4949d363be9baf5a8\""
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
