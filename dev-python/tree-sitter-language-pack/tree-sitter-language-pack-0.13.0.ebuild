# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1

DESCRIPTION="Comprehensive collection of Tree-sitter language parsers"
HOMEPAGE="https://github.com/Goldziher/tree-sitter-language-pack"
SRC_URI="https://files.pythonhosted.org/packages/c1/83/d1bc738d6f253f415ee54a8afb99640f47028871436f53f2af637c392c4f/tree_sitter_language_pack-0.13.0.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/tree_sitter_language_pack-${PV}"

LICENSE="MIT Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~riscv"

RDEPEND="
	>=dev-python/tree-sitter-0.25.2[${PYTHON_USEDEP}]
	>=dev-libs/tree-sitter-c-sharp-0.23.1[python,${PYTHON_USEDEP}]
	>=dev-libs/tree-sitter-embedded-template-0.25.0[python,${PYTHON_USEDEP}]
	>=dev-libs/tree-sitter-yaml-0.7.2[python,${PYTHON_USEDEP}]
"
BDEPEND="
	dev-python/cython
	dev-python/setuptools
	dev-python/typing-extensions
"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest

src_prepare() {
	find "${S}" -name '*.o' -delete || die
	sed -i '/data_files=\[("parsers", data_files)\],/d' setup.py || die
	distutils-r1_src_prepare
}
