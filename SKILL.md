---
name: devtools
description: "Record Candle native programs and inspect trace timelines, parallel tasks, memory, frame costs and Windows binaries."
metadata:
  format: "1"
  package: "devtools"
  version: "0.1.1"
  sdk: ">=0.1.3"
  target: [windows]
  dependencies:
    grandeur: "^0.1.1"
    markdown: "^0.1.1"
---

# Candle DevTools

Build the optional extension in the SDK's extensions/devtools directory following [the setup guide](README.md).
Use `candlec profile app.candle -o app.ctrace` to record a native program. Use `candlec devtools app.ctrace` to inspect the result.
The viewer starts in [lib/devtools.candle](lib/devtools.candle). Run [the checks](tests/test-devtools.py) from a Windows desktop session with the SDK installed.
