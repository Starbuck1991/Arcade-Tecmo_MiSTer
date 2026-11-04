"""Genera los MRA locales; rangos y atribución en hiscore-profiles.json."""
from pathlib import Path
import json
import re
import struct
import xml.etree.ElementTree as ET

root = Path(__file__).resolve().parents[1]
profiles = json.loads((Path(__file__).with_name('hiscore-profiles.json')).read_text(encoding='utf-8'))['profiles']
for name, profile in profiles.items():
    source = (root / 'releases' / f'{name}.mra').read_text(encoding='utf-8')
    source = re.sub(r'<name>.*?</name>', f'<name>{name} (Hiscore)</name>', source, count=1)
    source = re.sub(r'<rbf>.*?</rbf>', '<rbf>Tecmo_Hiscore</rbf>', source, count=1)
    source = re.sub(r'\s*<nvram\b[^>]*(?:/>|>\s*</nvram>)', '', source)
    header = bytes.fromhex('00 00 FF FF 00 FF 00 02 00 02 00 01 00 FF 02 00')
    data = header + b''.join(struct.pack('>IHBB', *entry) for entry in profile['entries'])
    size = sum(entry[1] for entry in profile['entries'])
    assert size <= 512 and len(profile['entries']) <= 16
    parts = '\n'.join('            ' + data[i:i+16].hex(' ').upper() for i in range(0, len(data), 16))
    block = f'''    <!-- Configuración hiscore: MAME hiscore.dat, set {profile['set']}. -->
    <rom index="5" md5="none"><part>
{parts}
    </part></rom>
    <nvram index="6" size="{size}"/>
'''
    source = source.replace('</misterromdescription>', block + '</misterromdescription>')
    parsed = ET.fromstring(source)
    assert parsed.findtext('setname') == profile['set']
    assert len(parsed.findall('nvram')) == 1
    (root / 'releases' / f'{name} (Hiscore).mra').write_text(source, encoding='utf-8')
    (root.parent / f'{name} (Hiscore).mra').write_text(source, encoding='utf-8')
    print(f'{name}: {len(profile["entries"])} rangos, {size} bytes.')
