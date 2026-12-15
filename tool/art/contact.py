"""Renders pictures to one contact sheet PNG for a visual check.

Usage: python3 contact.py out.png name1 name2 ...
"""
import os
import subprocess
import sys

IMG = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'assets', 'images')
out, names = sys.argv[1], sys.argv[2:]
cells = ''.join(
    f'<div><img src="file://{os.path.abspath(os.path.join(IMG, n + ".svg"))}"><p>{n}</p></div>' for n in names)
html = ('<html><body style="margin:0;background:#FFF8EC;font:12px sans-serif">'
        '<div style="display:grid;grid-template-columns:repeat(5,180px);gap:6px;padding:6px">'
        + cells.replace('<div>', '<div style="background:#fff;border-radius:12px;text-align:center">')
        .replace('<img ', '<img style="width:160px;height:160px" ').replace('<p>', '<p style="margin:0">')
        + '</div></body></html>')
page_file = out + '.html'
open(page_file, 'w').write(html)
shot = ("const {chromium}=require('playwright');(async()=>{const b=await chromium.launch();"
        "const p=await b.newPage({viewport:{width:940,height:400}});"
        f"await p.goto('file://{os.path.abspath(page_file)}');"
        f"await p.screenshot({{path:'{out}',fullPage:true}});await b.close();}})();")
subprocess.run(['node', '-e', shot], check=True)
