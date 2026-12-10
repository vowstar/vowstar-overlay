# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit meson

CADICAL_PV=3.0.1
SYMFPU_PV=40bdec00e99f8ea1b96c3dac0a05eed11c541639

DESCRIPTION="SMT solver for bit-vectors, floating-point arithmetic and arrays"
HOMEPAGE="https://bitwuzla.github.io/"
SRC_URI="
	https://github.com/bitwuzla/bitwuzla/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/arminbiere/cadical/archive/refs/tags/rel-${CADICAL_PV}.tar.gz
		-> cadical-${CADICAL_PV}.tar.gz
	https://github.com/martin-cs/symfpu/archive/${SYMFPU_PV}.tar.gz
		-> symfpu-${SYMFPU_PV:0:8}.tar.gz
"
S="${WORKDIR}/bitwuzla-${PV}"

LICENSE="MIT BSD"
SLOT="0/0"
KEYWORDS="~amd64 ~arm64"
IUSE="static-libs test"
RESTRICT="!test? ( test )"

RDEPEND="
	>=dev-libs/gmp-6.3:=
	>=dev-libs/mpfr-4.2.1:=
"
DEPEND="${RDEPEND}
	test? ( dev-cpp/gtest )"
BDEPEND="virtual/pkgconfig"

DOCS=( AUTHORS NEWS.md README.md )

src_unpack() {
	default

	# CaDiCaL is built from the bundled, patched sources.
	mkdir -p "${S}/subprojects/packagecache" || die
	cp "${DISTDIR}/cadical-${CADICAL_PV}.tar.gz" \
		"${S}/subprojects/packagecache/" || die

	# SymFPU is a git wrap, provide the pinned snapshot from DISTDIR.
	local symfpu_src="${WORKDIR}/symfpu-${SYMFPU_PV}"
	local symfpu_build="${S}/subprojects/packagefiles/symfpu"
	mkdir -p "${S}/subprojects/symfpu/symfpu/core" \
		"${S}/subprojects/symfpu/symfpu/utils" || die
	cp -a "${symfpu_src}/." "${S}/subprojects/symfpu/" || die
	cp "${symfpu_build}/meson.build" "${S}/subprojects/symfpu/" || die
	cp "${symfpu_build}/symfpu/core/meson.build" \
		"${S}/subprojects/symfpu/symfpu/core/" || die
	cp "${symfpu_build}/symfpu/utils/meson.build" \
		"${S}/subprojects/symfpu/symfpu/utils/" || die
}

src_configure() {
	local emesonargs=(
		-Daiger=false
		-Dcadical=true
		-Dcryptominisat=false
		-Ddefault_library=$(usex static-libs both shared)
		-Ddocs=false
		-Dfpexp=false
		-Dgimsatul=false
		-Dkissat=false
		-Dmimalloc=disabled
		-Dpython=false
		-Dstrip=false
		-Dtesting=$(usex test enabled disabled)
	)
	meson_src_configure
}

src_test() {
	if use test; then
		meson_src_test
	fi
}
