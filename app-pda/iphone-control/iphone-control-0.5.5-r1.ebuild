# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	adler2@2.0.1
	aead@0.6.1
	aes-gcm@0.11.1
	aes@0.8.4
	aes@0.9.4
	ahash@0.8.12
	aho-corasick@1.1.5
	android_system_properties@0.1.6
	anstream@1.0.0
	anstyle-parse@1.0.0
	anstyle-query@1.1.5
	anstyle-wincon@3.0.11
	anstyle@1.0.14
	anyhow@1.0.105
	apple-bundles@0.21.0
	arrayvec@0.7.8
	asn1-rs-derive@0.5.1
	asn1-rs-derive@0.6.0
	asn1-rs-impl@0.2.0
	asn1-rs@0.6.2
	asn1-rs@0.7.2
	async-compression@0.4.52
	async-stream-impl@0.3.6
	async-stream@0.3.6
	async-trait@0.1.92
	async_zip@0.0.18
	atomic-waker@1.1.2
	autocfg@1.5.1
	aws-lc-rs@1.19.0
	aws-lc-sys@0.47.0
	base16ct@1.0.0
	base64@0.22.1
	base64@0.23.1
	base64ct@1.8.3
	bcder@0.7.7
	bit-vec@0.9.1
	bitflags@2.13.2
	bitvec-nom2@0.2.1
	bitvec@1.1.1
	block-buffer@0.10.4
	block-buffer@0.12.1
	block-padding@0.3.3
	block-padding@0.4.2
	bumpalo@3.20.4
	bytemuck@1.25.2
	byteorder-lite@0.1.0
	bytes@1.12.2
	cbc@0.1.2
	cbc@0.2.1
	cc@1.11.2
	cfg-if@1.0.5
	cfg_aliases@0.2.2
	chacha20@0.10.2
	chrono@0.4.46
	cipher@0.4.4
	cipher@0.5.2
	clap@4.6.10
	clap_builder@4.6.10
	clap_complete@4.6.12
	clap_derive@4.6.9
	clap_lex@1.1.1
	cmake@0.1.58
	cmov@0.5.4
	cms@0.2.3
	colorchoice@1.0.5
	combine@4.6.9
	compression-codecs@0.4.47
	compression-core@0.4.34
	console@0.16.8
	const-oid@0.10.3
	const-oid@0.9.6
	const_panic@0.2.17
	constant_time_eq@0.6.1
	core-foundation-sys@0.8.7
	core-foundation@0.10.1
	core_detect@1.0.0
	cpubits@0.1.1
	cpufeatures@0.2.17
	cpufeatures@0.3.1
	crc32fast@1.5.5
	crossbeam-deque@0.8.8
	crossbeam-epoch@0.9.21
	crossbeam-utils@0.8.23
	crypto-bigint@0.7.11
	crypto-common@0.1.7
	crypto-common@0.2.2
	crypto-primes@0.7.2
	cryptographic-message-syntax@0.27.0
	ctr@0.10.1
	ctutils@0.4.8
	darling@0.24.1
	darling_core@0.24.1
	darling_macro@0.24.1
	data-encoding@2.11.1
	der-parser@10.0.0
	der@0.7.10
	der@0.8.3
	der_derive@0.7.3
	der_derive@0.8.0
	deranged@0.5.9
	des@0.8.1
	digest@0.10.7
	digest@0.11.3
	displaydoc@0.2.7
	dunce@1.0.5
	dyn-clone@1.0.20
	either@1.19.0
	encode_unicode@1.0.0
	encoding_rs@0.8.44
	equivalent@1.0.3
	errno@0.3.15
	fastrand@2.5.0
	fdeflate@0.3.7
	filetime@0.2.29
	find-msvc-tools@0.1.15
	flagset@0.4.7
	flate2@1.1.11
	flume@0.12.0
	fnv@1.0.7
	foreign-types-shared@0.1.1
	foreign-types@0.3.2
	form_urlencoded@1.2.3
	fs_extra@1.3.0
	funty@2.0.0
	futures-channel@0.3.34
	futures-core@0.3.34
	futures-executor@0.3.34
	futures-io@0.3.34
	futures-lite@2.6.1
	futures-macro@0.3.34
	futures-sink@0.3.34
	futures-task@0.3.34
	futures-util@0.3.34
	futures@0.3.34
	generic-array@0.14.7
	getrandom@0.2.17
	getrandom@0.3.4
	getrandom@0.4.4
	ghash@0.6.0
	glob@0.3.4
	goblin@0.9.3
	h2@0.4.20
	hashbrown@0.14.5
	hashbrown@0.17.1
	heck@0.5.0
	hex@0.4.3
	hkdf@0.12.4
	hmac@0.12.1
	hmac@0.13.0
	http-body-util@0.1.5
	http-body@1.1.0
	http@1.6.0
	httparse@1.10.1
	httpdate@1.0.3
	hybrid-array@0.4.15
	hyper-rustls@0.27.10
	hyper-tls@0.6.0
	hyper-util@0.1.22
	hyper@1.13.1
	iana-time-zone-haiku@0.1.2
	iana-time-zone@0.1.65
	icu_collections@2.4.0
	icu_locale_core@2.4.0
	icu_normalizer@2.4.0
	icu_normalizer_data@2.4.0
	icu_properties@2.4.0
	icu_properties_data@2.4.0
	icu_provider@2.4.0
	ident_case@1.0.1
	idna@1.1.0
	idna_adapter@1.2.2
	if-addrs@0.15.0
	image@0.25.10
	indexmap@2.14.2
	inout@0.1.4
	inout@0.2.6
	ipnet@2.12.2
	is_terminal_polyfill@1.70.2
	itertools@0.13.0
	itoa@1.0.19
	jiff-core@1.0.2
	jiff-static@1.0.3
	jiff@1.0.3
	jni-macros@0.22.4
	jni-sys-macros@0.4.1
	jni-sys@0.4.1
	jni@0.22.4
	jobserver@0.1.35
	js-sys@0.3.107
	konst@0.3.17
	konst_kernel@0.3.15
	lazy_static@1.5.1
	libc@0.2.191
	linux-raw-sys@0.12.1
	litemap@0.8.3
	lock_api@0.4.14
	log@0.4.35
	lru-slab@0.1.3
	matchers@0.2.0
	md-5@0.10.6
	mdns-sd@0.23.0
	memchr@2.8.3
	mime@0.3.18
	minimal-lexical@0.2.1
	miniz_oxide@0.8.9
	miniz_oxide@0.9.1
	mio@1.2.5
	moxcms@0.8.1
	multiversion_no_op@1.0.0
	native-tls@0.2.18
	nix@0.31.3
	nom@7.1.3
	ns-keyed-archive@0.1.5
	nskeyedarchiver_converter@0.1.3
	nu-ansi-term@0.50.3
	num-bigint@0.4.8
	num-conv@0.2.2
	num-integer@0.1.47
	num-traits@0.2.19
	numtoa@0.2.4
	object@0.36.7
	oid-registry@0.7.1
	oid-registry@0.8.1
	once_cell@1.21.4
	once_cell_polyfill@1.70.2
	openssl-macros@0.1.1
	openssl-probe@0.2.2
	openssl-sys@0.9.118
	openssl@0.10.82
	p12-keystore@0.2.1
	parking@2.2.1
	parking_lot@0.12.5
	parking_lot_core@0.9.12
	pastey@0.2.3
	pbkdf2@0.12.2
	pbkdf2@0.13.0
	pem-rfc7468@0.7.0
	pem-rfc7468@1.0.0
	pem@3.0.6
	pem@4.0.0
	percent-encoding@2.3.2
	pin-project-internal@1.1.13
	pin-project-lite@0.2.17
	pin-project@1.1.13
	pkcs12@0.1.0
	pkcs1@0.7.5
	pkcs1@0.8.0
	pkcs5@0.7.1
	pkcs8@0.10.2
	pkcs8@0.11.0
	pkg-config@0.3.34
	plain@0.2.3
	plist-macro@0.1.6
	plist@1.10.5
	png@0.18.1
	polyval@0.7.3
	portable-atomic-util@0.2.8
	portable-atomic@1.15.0
	potential_utf@0.1.6
	powerfmt@0.2.1
	ppv-lite86@0.2.21
	proc-macro2@1.0.107
	pxfm@0.1.30
	quick-xml@0.42.0
	quinn-proto@0.11.19
	quinn-udp@0.5.16
	quinn@0.11.12
	quote@1.0.47
	r-efi@5.3.0
	r-efi@7.2.0
	radium@0.7.0
	rand@0.10.3
	rand@0.8.8
	rand@0.9.5
	rand_chacha@0.3.1
	rand_chacha@0.9.0
	rand_core@0.10.1
	rand_core@0.6.4
	rand_core@0.9.5
	rand_pcg@0.10.2
	rasn-derive@0.20.2
	rasn@0.20.2
	rayon-core@1.13.0
	rayon@1.12.0
	rc2@0.8.1
	rcgen@0.14.12
	redox_syscall@0.5.18
	ref-cast-impl@1.0.27
	ref-cast@1.0.27
	regex-automata@0.4.19
	regex-syntax@0.8.12
	regex@1.13.2
	reqwest@0.12.28
	reqwest@0.13.5
	ring@0.17.14
	rmcp-macros@3.15.0
	rmcp@3.15.0
	rsa@0.10.0
	rustc-hash@2.1.3
	rustc_version@0.4.1
	rusticata-macros@4.1.0
	rustix@1.1.6
	rustls-native-certs@0.8.5
	rustls-pki-types@1.16.0
	rustls-platform-verifier-android@0.2.0
	rustls-platform-verifier@0.7.1
	rustls-webpki@0.103.17
	rustls@0.23.49
	rustversion@1.0.23
	ryu@1.0.23
	salsa20@0.10.2
	same-file@1.0.6
	schannel@0.1.30
	schemars@1.2.3
	schemars_derive@1.2.3
	scopeguard@1.2.0
	scroll@0.12.0
	scroll_derive@0.12.1
	scrypt@0.11.0
	security-framework-sys@2.17.0
	security-framework@3.7.0
	semver@1.0.28
	serde@1.0.230
	serde_core@1.0.230
	serde_derive@1.0.230
	serde_derive_internals@0.30.0
	serde_json@1.0.157
	serde_urlencoded@0.7.1
	serdect@0.4.3
	sha1@0.10.7
	sha1@0.11.0
	sha2@0.10.9
	sha2@0.11.3
	sharded-slab@0.1.7
	shlex@2.0.1
	signal-hook-registry@1.4.8
	signature@2.2.0
	signature@3.0.0
	simd-adler32@0.3.10
	simd_cesu8@1.2.0
	simdutf8@0.1.5
	simple-file-manifest@0.11.0
	slab@0.4.12
	smallvec@1.16.5
	snafu-derive@0.8.9
	snafu@0.8.9
	socket-pktinfo@0.4.2
	socket2@0.6.5
	spin@0.9.9
	spki@0.7.3
	spki@0.8.1
	srp@0.7.0-rc.3
	sse-stream@0.2.6
	stable_deref_trait@1.2.1
	strsim@0.11.1
	subtle@2.6.1
	syn@2.0.119
	syn@3.0.10
	sync_wrapper@1.0.2
	synstructure@0.13.2
	synstructure@0.14.0
	system-configuration-sys@0.6.0
	system-configuration@0.8.0
	tap@1.0.1
	tar@0.4.47
	tempfile@3.27.0
	termion@4.0.6
	thiserror-impl@1.0.69
	thiserror-impl@2.0.21
	thiserror@1.0.69
	thiserror@2.0.21
	thread_local@1.1.10
	time-core@0.1.9
	time-macros@0.2.32
	time@0.3.55
	tinystr@0.8.5
	tinyvec@1.13.3
	tokio-macros@2.7.2
	tokio-native-tls@0.3.1
	tokio-rustls@0.26.6
	tokio-stream@0.1.19
	tokio-tungstenite@0.27.0
	tokio-util@0.7.20
	tokio@1.54.2
	tower-http@0.6.11
	tower-layer@0.3.3
	tower-service@0.3.3
	tower@0.5.3
	tracing-attributes@0.1.32
	tracing-core@0.1.36
	tracing-log@0.2.0
	tracing-subscriber@0.3.24
	tracing@0.1.45
	try-lock@0.2.5
	tungstenite@0.27.0
	typed-path@0.13.0
	typenum@1.20.1
	typewit@1.15.2
	typewit_proc_macros@1.8.1
	unicode-general-category@1.1.0
	unicode-ident@1.0.27
	unicode-normalization@0.1.26
	unicode-width@0.2.3
	universal-hash@0.6.1
	untrusted@0.9.0
	url@2.5.9
	utf-8@0.7.6
	utf8_iter@1.1.0
	utf8parse@0.2.2
	utf_types@1.0.0
	uuid@1.29.3
	valuable@0.1.1
	vcpkg@0.2.15
	version_check@0.9.5
	walkdir@2.5.0
	want@0.3.2
	wasi@0.11.1+wasi-snapshot-preview1
	wasip2@1.0.4+wasi-0.2.12
	wasm-bindgen-futures@0.4.80
	wasm-bindgen-macro-support@0.2.130
	wasm-bindgen-macro@0.2.130
	wasm-bindgen-shared@0.2.130
	wasm-bindgen@0.2.130
	wasmtimer@0.4.5
	web-sys@0.3.107
	web-time@1.1.0
	webpki-root-certs@1.0.12
	webpki-roots@0.26.11
	webpki-roots@1.0.12
	winapi-util@0.1.11
	windows-core@0.62.2
	windows-implement@0.60.2
	windows-interface@0.59.3
	windows-link@0.101.0
	windows-link@0.2.1
	windows-registry@0.6.1
	windows-result@0.4.1
	windows-strings@0.5.1
	windows-sys@0.52.0
	windows-sys@0.61.2
	windows-targets@0.52.6
	windows_aarch64_gnullvm@0.52.6
	windows_aarch64_msvc@0.52.6
	windows_i686_gnu@0.52.6
	windows_i686_gnullvm@0.52.6
	windows_i686_msvc@0.52.6
	windows_x86_64_gnu@0.52.6
	windows_x86_64_gnullvm@0.52.6
	windows_x86_64_msvc@0.52.6
	wit-bindgen@0.57.1
	writeable@0.6.4
	wyz@0.5.1
	x509-cert@0.2.5
	x509-cert@0.3.1
	x509-certificate@0.24.0
	x509-parser@0.18.1
	yasna@0.6.0
	yoke-derive@0.8.4
	yoke@0.8.4
	zerocopy-derive@0.8.63
	zerocopy@0.8.63
	zerofrom-derive@0.1.8
	zerofrom@0.1.8
	zeroize@1.9.1
	zeroize_derive@1.5.0
	zerotrie@0.2.5
	zerovec-derive@0.11.7
	zerovec@0.11.9
	zip@9.9.0
	zlib-rs@0.6.8
	zmij@1.0.23
	zopfli@0.8.4
	zune-core@0.5.3
	zune-jpeg@0.5.15
"

IDEVICE_COMMIT="fb9a4d7b03049ed70e9e5891744d6939a13b5e8f"
JKTCP_COMMIT="535c381ef6f22c586ddcd9c4899a0f2ce91369fd"

RUST_MIN_VER="1.89"

inherit cargo systemd

DESCRIPTION="Control iPhones and iPads over USB or Wi-Fi from Linux"
HOMEPAGE="https://github.com/Derrors/iphone-control"
SRC_URI="
	https://github.com/Derrors/iphone-control/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://codeload.github.com/Derrors/idevice/tar.gz/${IDEVICE_COMMIT}
		-> idevice-${IDEVICE_COMMIT}.tar.gz
	https://codeload.github.com/Derrors/jktcp/tar.gz/${JKTCP_COMMIT}
		-> jktcp-${JKTCP_COMMIT}.tar.gz
	${CARGO_CRATE_URIS}
"

LICENSE="MIT"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 BSD CDLA-Permissive-2.0 ISC MIT MPL-2.0
	Unicode-3.0 ZLIB
"

SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="diagnostics ffmpeg"

RDEPEND="
	app-pda/usbmuxd
	ffmpeg? ( media-video/ffmpeg )
"

PATCHES=( "${FILESDIR}/${P}-dev-tools.patch" )

src_prepare() {
	default

	sed -i -e 's/18 MCP tools/24 MCP tools/g' \
		-e 's/Setting `IPHONE_CONTROL_DEV_TOOLS=1` adds/Setting `IPHONE_CONTROL_DEV_TOOLS=0` disables/' \
		README.md || die
	sed -i -e 's/18 个工具/24 个工具/g' -e 's/18 个 MCP 工具/24 个 MCP 工具/g' \
		-e 's/IPHONE_CONTROL_DEV_TOOLS=1` 会增加/IPHONE_CONTROL_DEV_TOOLS=0` 会关闭/' \
		README.zh-CN.md || die

	# Both forks are pinned in the workspace's [patch.crates-io] table.
	sed -i \
		-e "s|^idevice = { git = .*|idevice = { path = \"../idevice-${IDEVICE_COMMIT}/idevice\" }|" \
		-e "s|^jktcp = { git = .*|jktcp = { path = \"../jktcp-${JKTCP_COMMIT}\" }|" \
		Cargo.toml || die
	sed -i '\|^source = "git+https://github.com/Derrors/|d' Cargo.lock || die
}

src_configure() {
	local myfeatures=()
	use diagnostics && myfeatures+=( iphone-control/debug-cmds )
	cargo_src_configure --locked
}

src_compile() {
	cargo_src_compile --package iphone-control
}

src_install() {
	dobin "$(cargo_target_dir)/${PN}"

	systemd_douserunit deploy/deb/iphone-control.service

	dodoc CHANGELOG.md LICENSE README.md README.zh-CN.md SECURITY.md THIRD_PARTY.md
	docinto "${PN}"
	dodoc packaging/env.example
}

pkg_postinst() {
	ewarn "MCP developer tools are enabled by default, including app removal"
	ewarn "and JavaScript execution in inspectable web pages."
	elog "To disable them, set IPHONE_CONTROL_DEV_TOOLS=0 in"
	elog "~/.config/iphone-control/env and restart the MCP server and viewer."
}
