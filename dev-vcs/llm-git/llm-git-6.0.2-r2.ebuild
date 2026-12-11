# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{14..15} )

inherit distutils-r1

DESCRIPTION="AI-powered git commit message generator using LLMs via OpenAI-compat APIs"
HOMEPAGE="https://github.com/can1357/llm-git"
SRC_URI="https://github.com/can1357/${PN}/archive/v${PV}/${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/httpx2-2.4.0[${PYTHON_USEDEP}]
	dev-python/blake3[${PYTHON_USEDEP}]
	dev-python/jinja2[${PYTHON_USEDEP}]
	>=dev-python/markdown-it-py-4.3.0[${PYTHON_USEDEP}]
	>=dev-python/ruamel-yaml-0.19.1[${PYTHON_USEDEP}]
	>=dev-python/tinycss2-1.5.1[${PYTHON_USEDEP}]
	>=dev-python/tree-sitter-0.26.1[${PYTHON_USEDEP}]
	>=dev-python/tree-sitter-language-pack-0.13.0[${PYTHON_USEDEP}]
	>=dev-libs/tree-sitter-typescript-0.23.2[python,${PYTHON_USEDEP}]
	>=dev-libs/tree-sitter-c-0.24.2[python,${PYTHON_USEDEP}]
	>=dev-libs/tree-sitter-c-sharp-0.23.5[python,${PYTHON_USEDEP}]
	>=dev-libs/tree-sitter-cpp-0.23.4[python,${PYTHON_USEDEP}]
	>=dev-libs/tree-sitter-go-0.25.0[python,${PYTHON_USEDEP}]
	>=dev-libs/tree-sitter-html-0.23.2[python,${PYTHON_USEDEP}]
	>=dev-libs/tree-sitter-java-0.23.5[python,${PYTHON_USEDEP}]
	>=dev-libs/tree-sitter-javascript-0.25.0[python,${PYTHON_USEDEP}]
	>=dev-libs/tree-sitter-kdl-2.0.0[python,${PYTHON_USEDEP}]
	>=dev-libs/tree-sitter-kotlin-1.1.0[python,${PYTHON_USEDEP}]
	>=dev-libs/tree-sitter-python-0.25.0[python,${PYTHON_USEDEP}]
	>=dev-libs/tree-sitter-rust-0.24.2[python,${PYTHON_USEDEP}]
	>=dev-libs/tree-sitter-swift-0.7.4[python,${PYTHON_USEDEP}]
	dev-vcs/git
"

BDEPEND="test? ( dev-vcs/git )"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest

src_prepare() {
	grep -rl '^import httpx$' lgit tests | xargs -r sed -i -e 's/^import httpx$/import httpx2 as httpx/' || die
	sed -i 's/"httpx"/"httpx2"/' pyproject.toml || die
	distutils-r1_src_prepare
}

python_test() {
	git init -q || die
	epytest
}
