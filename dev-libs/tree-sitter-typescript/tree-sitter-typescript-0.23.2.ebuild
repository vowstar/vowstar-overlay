# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )
DISTUTILS_OPTIONAL=1
DISTUTILS_USE_PEP517=setuptools
DISTUTILS_EXT=1

inherit distutils-r1 tree-sitter-grammar

DESCRIPTION="TypeScript grammar for Tree-sitter"
HOMEPAGE="https://github.com/tree-sitter/tree-sitter-typescript"
S="${WORKDIR}"/${P}/typescript
# The Python packaging is at the tarball root and covers both grammars.
PYTHON_S="${WORKDIR}"/${P}

LICENSE="MIT"
SLOT="0"
KEYWORDS="amd64"

IUSE="python"
REQUIRED_USE="python? ( ${PYTHON_REQUIRED_USE} )"

DEPEND="python? ( ${PYTHON_DEPS} )"
RDEPEND="
	python? (
		${PYTHON_DEPS}
		>=dev-python/tree-sitter-0.21.0[${PYTHON_USEDEP}]
	)
"
BDEPEND="
	python? (
		${PYTHON_DEPS}
		${DISTUTILS_DEPS}
		dev-python/wheel[${PYTHON_USEDEP}]
	)
"

src_prepare() {
	# fix test corpus path
	ln -s ../common test || die

	tree-sitter-grammar_src_prepare

	if use python; then
		( cd "${PYTHON_S}" || die; S="${PYTHON_S}"; distutils-r1_src_prepare )
	fi
}

src_configure() {
	tree-sitter-grammar_src_configure

	if use python; then
		( cd "${PYTHON_S}" || die; S="${PYTHON_S}"; distutils-r1_src_configure )
	fi
}

src_compile() {
	tree-sitter-grammar_src_compile

	if use python; then
		( cd "${PYTHON_S}" || die; S="${PYTHON_S}"; distutils-r1_src_compile )
	fi
}

src_install() {
	tree-sitter-grammar_src_install

	if use python; then
		( cd "${PYTHON_S}" || die; S="${PYTHON_S}"; distutils-r1_src_install )
	fi
}
