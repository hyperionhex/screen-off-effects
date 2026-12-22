#!/usr/bin/env python3
"""Builds one module zip per effect. Needs aapt2, openssl and a framework-res.apk from any Android 9+ phone:
   AAPT2=/path/aapt2 FRAMEWORK=/path/framework-res.apk python3 build.py"""
import base64, glob, hashlib, json, os, shutil, subprocess, tempfile, zipfile
os.chdir(os.path.dirname(os.path.abspath(__file__)))
AAPT2, FW = os.environ.get('AAPT2', 'aapt2'), os.environ['FRAMEWORK']
VERSION, CODE = '1.0', 1
H = lambda d: base64.b64encode(hashlib.sha256(d).digest()).decode()
common, vert, fx = open('common.glsl').read(), open('color_fade_vert.vert').read(), {}
tmp = tempfile.mkdtemp()
run = lambda *a: subprocess.run(a, check=True, stderr=subprocess.DEVNULL if a[0] == 'openssl' else None)
run('openssl', 'req', '-x509', '-newkey', 'rsa:2048', '-nodes', '-keyout', tmp + '/k', '-out', tmp + '/c', '-days', '9000', '-subj', '/CN=screenofffx')
for old in glob.glob('../modules/*.zip'): os.remove(old)
for f in sorted(glob.glob('effects/*.glsl')):
    slug = os.path.basename(f)[:-5]; name = slug.split('-', 1)[1].replace('-', ' ').capitalize()
    text = open(f).read(); fx[slug] = common + text; about = text.split('\n')[0].lstrip('/ ')
    d = f'{tmp}/{slug}'; os.makedirs(d + '/res/raw')
    open(d + '/res/raw/color_fade_frag.frag', 'w').write(fx[slug]); open(d + '/res/raw/color_fade_vert.vert', 'w').write(vert)
    run(AAPT2, 'compile', '--dir', d + '/res', '-o', d + '/r.zip')
    run(AAPT2, 'link', '-I', FW, '--manifest', 'AndroidManifest.xml', '-o', d + '/o.apk', d + '/r.zip')
    with zipfile.ZipFile(d + '/o.apk') as z: secs = [f'Name: {n}\r\nSHA-256-Digest: {H(z.read(n))}\r\n\r\n' for n in z.namelist()]
    mf = 'Manifest-Version: 1.0\r\n\r\n' + ''.join(secs)
    sf = f'Signature-Version: 1.0\r\nSHA-256-Digest-Manifest: {H(mf.encode())}\r\n\r\n' + ''.join(s.split('\r\n')[0] + f'\r\nSHA-256-Digest: {H(s.encode())}\r\n\r\n' for s in secs)
    open(d + '/sf', 'wb').write(sf.encode())
    run('openssl', 'cms', '-sign', '-binary', '-noattr', '-md', 'sha256', '-in', d + '/sf', '-signer', tmp + '/c', '-inkey', tmp + '/k', '-outform', 'DER', '-out', d + '/rsa')
    with zipfile.ZipFile(d + '/o.apk', 'a', zipfile.ZIP_DEFLATED) as z:
        z.writestr('META-INF/MANIFEST.MF', mf); z.writestr('META-INF/CERT.SF', sf); z.write(d + '/rsa', 'META-INF/CERT.RSA')
    prop = f'id=screenofffx\nname=Screen Off FX: {name}\nversion={VERSION}\nversionCode={CODE}\nauthor=screen-off-effects\ndescription={about}. Set the screen-off animation to Fade. Turns itself off if a boot does not finish.\n'
    with zipfile.ZipFile(f'../modules/{slug}.zip', 'w', zipfile.ZIP_DEFLATED) as z:
        z.writestr('module.prop', prop); z.write(d + '/o.apk', 'overlay/ScreenOffFx.apk')
        for m in sorted(os.listdir('module')): z.write('module/' + m, m)
open('../preview.html', 'w').write(open('preview.tpl.html').read().replace('/*FX*/', json.dumps(fx)).replace('/*VERT*/', json.dumps(vert)))
shutil.rmtree(tmp); print(len(fx), 'modules built')
