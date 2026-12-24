# syntax=docker/dockerfile:1

FROM debian:trixie-slim

LABEL \
    org.opencontainers.image.title="LaTeX Development Environment" \
    org.opencontainers.image.description="LaTeX development environment with TeX Live" \
    org.opencontainers.image.source="https://github.com/higma-container/latex-docker-image"

ENV DEBIAN_FRONTEND=noninteractive

# インストーラ取得・解凍・Perl実行およびfontconfig/日本語フォント関連の依存導入
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    gnupg \
    curl \
    perl \
    tar \
    xz-utils \
    poppler-utils \
    fontconfig \
    mupdf-tools \
    && rm -rf /var/lib/apt/lists/*

# TeX Live ネットインストーラを取得し、非対話でインストール
RUN set -eux; \
    tmp_dir="$(mktemp -d)"; \
    cd "$tmp_dir"; \
    curl -fsSL https://mirror.ctan.org/systems/texlive/tlnet/install-tl-unx.tar.gz -o install-tl-unx.tar.gz; \
    tar -xzf install-tl-unx.tar.gz; \
    cd install-tl-*; \
    perl ./install-tl --no-interaction --scheme=basic; \
    rm -rf "$tmp_dir"

# アーキテクチャに応じた TeX Live バイナリディレクトリを PATH に追加
# （x86_64 の場合は /usr/local/texlive/2026/bin/x86_64-linux、ARM64 の場合は aarch64-linux）
RUN arch_name="$(uname -m)"; \
    case "$arch_name" in \
      x86_64) tl_arch="x86_64-linux" ;; \
      aarch64|arm64) tl_arch="aarch64-linux" ;; \
      *) echo "Unsupported arch: $arch_name"; exit 1 ;; \
    esac; \
    ln -s "/usr/local/texlive/2026/bin/${tl_arch}" /opt/texbin

ENV PATH="/opt/texbin:${PATH}"

# 日本語組版（jlreq / luatexja 等）に必要なコレクションを追加
# RUN tlmgr option repository https://mirror.ctan.org/systems/texlive/tlnet \
#     && tlmgr install \
#         collection-langjapanese \
#         collection-binextra \
#         collection-context \
#         collection-fontsrecommended \
#         collection-fontutils \
#         collection-langenglish \
#         collection-langjapanese \
#         collection-latex \
#         collection-latexrecommended \
#         collection-luatex \
#         collection-mathscience \
#         collection-metapost \
#         collection-plaingeneric \
#         stix2-otf \
#         libertinus-fonts \
#         newcomputermodern \
#         fontsetup \
#         tcolorbox \
#         pdfcol \
#         tikzfill \
#         answers \
#         standalone
RUN tlmgr option repository https://ftp.jaist.ac.jp/pub/CTAN/systems/texlive/tlnet \
 && tlmgr install --repository https://ftp.jaist.ac.jp/pub/CTAN/systems/texlive/tlnet \
    collection-langjapanese \
    collection-binextra \
    collection-context \
    collection-fontsrecommended \
    collection-fontutils \
    collection-langenglish \
    collection-latex \
    collection-latexrecommended \
    collection-luatex \
    collection-mathscience \
    collection-metapost \
    collection-plaingeneric \
    stix2-otf \
    libertinus-fonts \
    newcomputermodern \
    fontsetup \
    tcolorbox \
    pdfcol \
    tikzfill \
    answers \
    standalone

WORKDIR /work
