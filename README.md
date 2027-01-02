# Candle DevTools

Inspect native [Candle](https://github.com/Spiritst/Candle) programs on Windows. Record function timings, parallel sections, asynchronous work, allocations and frames. Open a trace or inspect a Windows executable offline.

## Install

If you have the matching binary extension ZIP, extract it into the SDK root. The viewer and profiling libraries should appear in `extensions/devtools/bin`. A binary installation can run directly without installing Rust or Grandeur.

## Build from source

Use a Candle SDK with extension support. From the SDK root, clone the repository into `extensions/devtools`. Install [Grandeur](https://github.com/Spiritst/grandeur) and [Markdown](https://github.com/Spiritst/pkgs/tree/main/markdown) side by side in `pkgs`. Use the matching CPU renderer from the Grandeur release or build it locally.

```powershell
git clone https://github.com/Spiritst/devtools.git extensions/devtools
.\pkgs\grandeur\build.ps1 -CpuOnly
.\extensions\devtools\build.ps1
.\bin\candlec.exe profile extensions/devtools/lib/pipeline.candle --open
```

The build needs Rust, LLVM, MSVC and the matching Candle sources. For a binary SDK, pass `-SourceRoot <Candle checkout>` to the extension build script. Use `-ProfileOnly` to record traces without building the viewer or installing Grandeur.

```powershell
candlec profile app.candle -o build/app.ctrace
candlec devtools build/app.ctrace
candlec devtools build/app.exe
python extensions/devtools/tests/test-devtools.py --gui
```

After a full build, `python extensions/devtools/package.py` creates a standalone ZIP under `extensions/devtools/build`.

Recordings and the viewer stay on your machine. Ordinary programs do not require the extension.

[Usage guide](GUIDE.zh-CN.md) · [Sample](lib/pipeline.candle) · [License](LICENSE)
