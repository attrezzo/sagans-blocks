#!/usr/bin/env python3
"""Join the color parts of one printed piece into a single 3MF for Bambu Studio / OrcaSlicer.

OpenSCAD's own 3MF export writes one mesh with painted faces, and the slicer then guesses how deep
each color goes. This tool writes one object made of separate bodies (parts) instead, each with
its own filament, so every color is exactly the volume the model gives it on every layer.

Usage:  python3 make-3mf.py OUT.3mf  PART.stl[:FILAMENT] ...

FILAMENT is the filament number in the slicer (1 to 4). Without it, a file named *_color_N.stl
gets filament N and anything else filament 1. Parts are written largest first, so the smallest
body (a red dust trail, for example) comes last and wins wherever bodies touch.
Needs only Python 3. The STL files may be text or binary, all in the same position (as exported).
License: CC BY-NC-SA 4.0 for the files; physical prints may be sold (see PRINTS.md).
"""
import re, struct, sys, zipfile, os

def read_stl(path):
    data = open(path, 'rb').read()
    tris = []
    if data[:5] == b'solid' and b'facet' in data[:400]:
        nums = re.findall(rb'vertex\s+(\S+)\s+(\S+)\s+(\S+)', data)
        pts = [tuple(float(c) for c in v) for v in nums]
        tris = [pts[i:i + 3] for i in range(0, len(pts) - 2, 3)]
    else:
        n = struct.unpack('<I', data[80:84])[0]
        for i in range(n):
            f = struct.unpack('<12f', data[84 + 50 * i: 84 + 50 * i + 48])
            tris.append([f[3:6], f[6:9], f[9:12]])
    index, verts, faces = {}, [], []
    for t in tris:
        ids = []
        for p in t:
            key = tuple(round(c, 5) for c in p)
            if key not in index:
                index[key] = len(verts); verts.append(key)
            ids.append(index[key])
        if len(set(ids)) == 3: faces.append(ids)
    return verts, faces

def volume(verts, faces):
    v = 0.0
    for a, b, c in faces:
        (x1, y1, z1), (x2, y2, z2), (x3, y3, z3) = verts[a], verts[b], verts[c]
        v += x1 * (y2 * z3 - y3 * z2) - x2 * (y1 * z3 - y3 * z1) + x3 * (y1 * z2 - y2 * z1)
    return abs(v) / 6

def main(argv):
    if len(argv) < 3:
        print(__doc__); return 2
    out, parts = argv[1], []
    for arg in argv[2:]:
        m = re.match(r'^(.*\.stl):(\d+)$', arg, re.I)
        path, fil = (m.group(1), int(m.group(2))) if m else (arg, None)
        if not os.path.exists(path) or os.path.getsize(path) == 0: continue   # a color the block does not use
        if fil is None:
            k = re.search(r'_color_(\d+)\.stl$', path, re.I)
            fil = int(k.group(1)) if k else 1
        verts, faces = read_stl(path)
        if faces: parts.append((volume(verts, faces), os.path.splitext(os.path.basename(path))[0], fil, verts, faces))
    if not parts:
        print('make-3mf: no parts found'); return 1
    parts.sort(key=lambda p: -p[0])
    name = os.path.splitext(os.path.basename(out))[0]
    ident = '1 0 0 0 1 0 0 0 1 0 0 0'
    model = ['<?xml version="1.0" encoding="UTF-8"?>',
             '<model unit="millimeter" xml:lang="en-US" xmlns="http://schemas.microsoft.com/3dmanufacturing/core/2015/02" '
             'xmlns:BambuStudio="http://schemas.bambulab.com/package/2021">',
             ' <metadata name="BambuStudio:3mfVersion">1</metadata>',
             ' <metadata name="Title">%s</metadata>' % name, ' <resources>']
    for i, (_, pname, fil, verts, faces) in enumerate(parts, start=1):
        model.append('  <object id="%d" type="model">\n   <mesh>\n    <vertices>' % i)
        model.extend('     <vertex x="%.5f" y="%.5f" z="%.5f"/>' % v for v in verts)
        model.append('    </vertices>\n    <triangles>')
        model.extend('     <triangle v1="%d" v2="%d" v3="%d"/>' % tuple(f) for f in faces)
        model.append('    </triangles>\n   </mesh>\n  </object>')
    top = len(parts) + 1
    model.append('  <object id="%d" type="model">\n   <components>' % top)
    model.extend('    <component objectid="%d" transform="%s"/>' % (i, ident) for i in range(1, top))
    model.append('   </components>\n  </object>\n </resources>\n <build>\n  <item objectid="%d" transform="%s" printable="1"/>\n </build>\n</model>' % (top, ident))
    cfg = ['<?xml version="1.0" encoding="UTF-8"?>', '<config>', ' <object id="%d">' % top,
           '  <metadata key="name" value="%s"/>' % name, '  <metadata key="extruder" value="%d"/>' % parts[0][2]]
    for i, (_, pname, fil, verts, faces) in enumerate(parts, start=1):
        cfg += ['  <part id="%d" subtype="normal_part">' % i, '   <metadata key="name" value="%s"/>' % pname,
                '   <metadata key="matrix" value="1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1"/>',
                '   <metadata key="extruder" value="%d"/>' % fil, '  </part>']
    cfg += [' </object>', '</config>']
    types = ('<?xml version="1.0" encoding="UTF-8"?>\n<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">\n'
             ' <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>\n'
             ' <Default Extension="model" ContentType="application/vnd.ms-package.3dmanufacturing-3dmodel+xml"/>\n'
             ' <Default Extension="config" ContentType="text/xml"/>\n</Types>\n')
    rels = ('<?xml version="1.0" encoding="UTF-8"?>\n<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">\n'
            ' <Relationship Target="/3D/3dmodel.model" Id="rel-1" Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/>\n</Relationships>\n')
    with zipfile.ZipFile(out, 'w', zipfile.ZIP_DEFLATED) as z:
        z.writestr('[Content_Types].xml', types)
        z.writestr('_rels/.rels', rels)
        z.writestr('3D/3dmodel.model', '\n'.join(model) + '\n')
        z.writestr('Metadata/model_settings.config', '\n'.join(cfg) + '\n')
    print('%s: %s' % (out, ', '.join('%s = filament %d' % (p[1], p[2]) for p in parts)))
    return 0

if __name__ == '__main__':
    sys.exit(main(sys.argv))
