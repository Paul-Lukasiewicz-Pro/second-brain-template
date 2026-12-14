"""Build slides/brain.html (static explorer, gtm/ open, index.md shown) and brain.json (all files, for the local player)."""
import json, os, re, html
ROOT = os.path.join(os.path.dirname(__file__), "..")
BRAIN = os.path.join(ROOT, "second-brain")
HINTS = {"company": "who we are", "gtm": "how we sell", "market": "the competition", "icp": "who we target",
         "personas": "who we talk to", "messaging": "what we say", "playbooks": "how, per channel", "campaigns": "what we tried"}
OPEN = {"", "gtm"}
SEL = "gtm/index.md"

files = {}
for d, _, fs in os.walk(BRAIN):
    for f in fs:
        if f.endswith(".md"):
            p = os.path.relpath(os.path.join(d, f), BRAIN)
            files[p] = open(os.path.join(d, f)).read()
json.dump({"files": files, "hints": HINTS, "open": sorted(OPEN), "sel": SEL}, open(os.path.join(ROOT, "brain.json"), "w"), ensure_ascii=False)

def inline(t):
    t = html.escape(t, quote=False)
    t = re.sub(r"\*\*(.+?)\*\*", r"<b>\1</b>", t)
    return re.sub(r"\*(.+?)\*", r"<i>\1</i>", t)

def md(src):
    out, lst = [], []
    def flush():
        if lst: out.append('<ul class="md-ul">' + "".join(f"<li>{x}</li>" for x in lst) + "</ul>"); lst.clear()
    for line in src.splitlines():
        if line.startswith("- "): lst.append(inline(line[2:])); continue
        flush()
        if line.startswith("# "): out.append(f'<h3 class="md-h1">{inline(line[2:])}</h3>')
        elif line.startswith("## "): out.append(f'<p class="md-h2">{inline(line[3:])}</p>')
        elif line.strip(): out.append(f'<p class="md-p">{inline(line)}</p>')
    flush()
    return "".join(out)

FOLDER = '<svg class="ico" aria-label="folder" width="24" height="24" viewBox="0 0 24 24"><path d="M3 6.5h6l2 2h10v10.5H3z" fill="none" stroke="#76767E" stroke-width="1.6" stroke-linejoin="round"/></svg>'
FILE = '<svg class="ico" aria-label="file" width="24" height="24" viewBox="0 0 24 24"><path d="M6 3h8l4 4v14H6z M14 3v4h4" fill="none" stroke="#76767E" stroke-width="1.6" stroke-linejoin="round"/></svg>'

def children(prefix):
    dirs, fs = set(), []
    for p in files:
        if not p.startswith(prefix): continue
        rest = p[len(prefix):]
        if "/" in rest: dirs.add(rest.split("/")[0])
        else: fs.append(rest)
    # index first, then files, then folders: mirrors how we present it
    fs.sort(key=lambda f: (f != "index.md", f))
    return sorted(dirs, key=lambda d: list(HINTS).index(d) if d in HINTS else 99), fs

def rows(prefix, depth):
    out = []
    dirs, fs = children(prefix)
    for f in fs:
        p = prefix + f
        out.append(f'<div class="row{" sel" if p == SEL else ""}" style="padding-left:{12 + depth * 28}px">{FILE}<p class="nm">{f}</p></div>')
    for d in dirs:
        p = prefix + d
        out.append(f'<div class="row dir" style="padding-left:{12 + depth * 28}px">{FOLDER}<p class="nm">{d}/</p><p class="hint">{HINTS.get(d, "")}</p></div>')
        if p in OPEN: out += rows(p + "/", depth + 1)
    return out

tree = [f'<div class="row dir root" style="padding-left:12px">{FOLDER}<p class="nm">second-brain/</p></div>'] + rows("", 1)
crumb = " / ".join(["second-brain"] + SEL.split("/"))
slide = f'''<section id="brain" data-transition="fade">
<p class="eyebrow">/03.1 — Example: Invoicly, an invoicing software for SMBs</p>
<h2 class="title rise">A Second Brain is just folders and text files</h2>
<div class="explorer rise" style="--i:2" data-interactive>
<div class="tree">{"".join(tree)}</div>
<div class="pane"><p class="crumb">{html.escape(crumb)}</p><div class="doc">{md(files[SEL])}</div></div>
</div>
<aside>Le GTM Brain est une knowledge base : le savoir GTM de l’entreprise, rangé dans des dossiers et des fichiers texte. C’est la mémoire longue durée et partagée de nos agents. Parcours live suggéré : index.md (la carte pour l’agent, avec quand lire chaque dossier) → icp/agencies.md (profil, signaux d’achat, learnings) → personas/founder.md → campaigns/ (la preuve du learning). L’ontologie : company = qui on est ; gtm = à qui on vend (icp, personas), quoi on dit (value prop, messaging), comment on le dit (playbooks), ce qu’on a tenté (campaigns). Les learnings vivent dans le fichier qu’ils concernent. C’est du context engineering pur, sans une ligne de code.</aside>
</section>
'''
open(os.path.join(ROOT, "project/slides/brain.html"), "w").write(slide)
print("brain.html + brain.json:", len(files), "files")
