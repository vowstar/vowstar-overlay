# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..14} )

inherit cmake flag-o-matic python-single-r1

DESCRIPTION="plain-C Protocol Buffers for embedded/memory-constrained systems"
HOMEPAGE="https://jpa.kapsi.fi/nanopb/ https://github.com/nanopb/nanopb"
if [[ ${PV} == 9999 ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/nanopb/nanopb"
else
	SRC_URI="https://github.com/nanopb/nanopb/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"
	KEYWORDS="~amd64"
fi

LICENSE="ZLIB"
SLOT="0"
IUSE="+pb-malloc static-libs test"
RESTRICT="!test? ( test )"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

# nanopb generator requires protobuf python runtime >= protoc gencode version
# (within protobuf's cross-version runtime guarantee: runtime >= gencode,
# at most 1 major version ahead).
# dev-libs/protobuf-29.x -> gencode 5.29 (runtime 5.29+ / 6.x)
# dev-libs/protobuf-30..33.x -> gencode 6.30..6.33 (runtime 6.30+ / 7.x)
# dev-libs/protobuf-34+.x -> gencode 7.34+ (runtime 7.34+)
RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		|| (
			(
				=dev-libs/protobuf-29*
				>=dev-python/protobuf-5.29[${PYTHON_USEDEP}]
				<dev-python/protobuf-7[${PYTHON_USEDEP}]
			)
			(
				>=dev-libs/protobuf-30
				<dev-libs/protobuf-34
				>=dev-python/protobuf-6.30[${PYTHON_USEDEP}]
				<dev-python/protobuf-8[${PYTHON_USEDEP}]
			)
			(
				>=dev-libs/protobuf-34
				>=dev-python/protobuf-7.34[${PYTHON_USEDEP}]
			)
		)
	')
"

DEPEND="
	test? ( dev-build/scons )
	${RDEPEND}
"

src_configure() {
	use pb-malloc && append-cppflags "-DPB_ENABLE_MALLOC"
	if is-flagq "-flto" ; then
		append-cflags "-fno-use-linker-plugin -fwhole-program"
	fi
	local mycmakeargs=(
		-DBUILD_SHARED_LIBS=$(usex !static-libs)
		-DBUILD_STATIC_LIBS=$(usex static-libs)
	)
	cmake_src_configure
}

src_test() {
	cd "${S}"/tests
	scons
}

src_install() {
	cmake_src_install
	python_optimize
}
