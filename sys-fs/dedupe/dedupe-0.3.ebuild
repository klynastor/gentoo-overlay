EAPI=8

inherit toolchain-funcs

DESCRIPTION="File deduplicator for extent-based filesystems"
HOMEPAGE="https://github.com/klynastor/dedupe"
SRC_URI="https://github.com/klynastor/dedupe/releases/download/${PV}/${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="x86 amd64 arm arm64 riscv"

DEPEND="dev-libs/xxhash"
RDEPEND="${DEPEND}"

src_compile() {
	emake \
		CC="$(tc-getCC)" \
		DESTDIR="${D}" \
		PREFIX="/usr"
}

src_install() {
	emake \
		CC="$(tc-getCC)" \
		DESTDIR="${D}" \
		PREFIX="/usr" \
		install

	dodoc CHANGELOG.md README.md
}
