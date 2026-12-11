# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

TS_PV="0.7.4-with-generated-files"
PYTHON_COMPAT=( python3_{12..15} )
TS_BINDINGS=( python )

inherit tree-sitter-grammar

DESCRIPTION="Swift grammar for Tree-sitter"
HOMEPAGE="https://github.com/alex-pinkus/tree-sitter-swift"
SRC_URI="https://github.com/alex-pinkus/${PN}/archive/${TS_PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~riscv"
# The highlight fixtures are not in the corpus format used by tree-sitter-cli 0.27.
RESTRICT="test"

src_prepare() {
	rm -f src/parser_abi13.c src/parser_abi14.c || die
	sed -i '1i PARSER_NAME := swift\nPARSER_URL := https://github.com/alex-pinkus/tree-sitter-swift' Makefile || die
	tree-sitter-grammar_src_prepare
}
