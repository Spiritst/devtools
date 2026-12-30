"""Package the optional binary extension, separately from the Candle SDK."""
from hashlib import sha256
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

root = Path(__file__).resolve().parent
output = root / 'build/Candle-DevTools-windows-x86_64.zip'
output.parent.mkdir(exist_ok=True)
files = [
    'bin/candle-devtools.exe', 'bin/candle_profile.lib', 'bin/candle_profile_wasm.lib',
    'lib/pipeline.candle', 'LICENSE', 'GUIDE.zh-CN.md', 'README.md',
]
with ZipFile(output, 'w', compression=ZIP_DEFLATED, compresslevel=9) as archive:
    for name in files:
        archive.write(root / name, 'extensions/devtools/' + name)
with ZipFile(output) as archive:
    if archive.testzip() is not None:
        raise ValueError('Archive verification failed')
digest = sha256(output.read_bytes()).hexdigest()
output.with_suffix('.zip.sha256').write_text(f'{digest}  {output.name}\n', encoding='ascii')
print(output, digest)
