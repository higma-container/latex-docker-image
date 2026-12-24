# LaTex Docker Image

LaTex がインストールされた Debian ベースの Docker イメージです。

LaTex を利用する CI やビルド環境などで使用できます。

## パッケージ

```bash
perl ./install-tl --no-interaction --scheme=basic
```

```bash
tlmgr install \
        collection-langjapanese \
        collection-binextra \
        collection-context \
        collection-fontsrecommended \
        collection-fontutils \
        collection-langenglish \
        collection-langjapanese \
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
```

## Supported Platforms

以下のプラットフォームに対応しています。

* `linux/amd64`
* `linux/arm64`

Docker が実行環境に応じて適切なイメージを自動的に選択します。

## Usage

### Pull

最新バージョンを取得する場合：

```sh
docker pull ghcr.io/higma-container/latex:latest
```

バージョンを指定する場合：

```sh
docker pull ghcr.io/higma-container/latex:v0.8
```

### Check Versions

LaTeX：

```sh
docker run --rm \
  ghcr.io/higma-container/latex:latest \
  latex --version
```

## CI / Release

GitHub Actions を使用して Docker イメージをビルドしています。

`main` ブランチへの push および Pull Request では、以下のテストを実行します。

* `linux/amd64` のビルド
* `linux/arm64` のビルド
* latex の起動確認

GitHub Release を発行すると、`linux/amd64` と `linux/arm64` のイメージをビルドし、GHCRへpushします。

リリース時には Multi-platform manifest が作成されるため、利用者はアーキテクチャを意識せずにイメージを取得できます。

例えば `v0.8` をリリースした場合：

```sh
docker pull ghcr.io/higma-container/latex:v0.8
```

または：

```sh
docker pull ghcr.io/higma-container/latex:latest
```

## Repository

* GitHub: `higma-container/latex-docker-image`
* Container Registry: `ghcr.io/higma-container/latex`
