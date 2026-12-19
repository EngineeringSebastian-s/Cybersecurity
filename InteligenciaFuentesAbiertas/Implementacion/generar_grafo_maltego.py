"""Genera el grafo OSINT del Lab8 como archivo .mtgx (GraphML de Maltego).
Relaciones: C = confirmada (2 fuentes), P = probable/inferida, F = falso positivo."""

import math, sys, zipfile, datetime
from xml.sax.saxutils import escape

N = []  # (id, tipo, props{name:(display, valor)}, x, y)
E = []  # (origen, destino, etiqueta, clase)


def nodo(i, tipo, prop, disp, valor, x, y, extra=None):
    props = {prop: (disp, valor)}
    if extra:
        props.update(extra)
    N.append((i, tipo, props, x, y))


def af(i, red, usuario, url, x, y):
    nodo(
        i,
        f"maltego.affiliation.{red}",
        "person.name",
        "Name",
        usuario,
        x,
        y,
        {
            "affiliation.network": ("Network", red),
            "affiliation.uid": ("UID", usuario),
            "affiliation.profile-url": ("Profile URL", url),
        },
    )


def rel(a, b, etiqueta, clase="C"):
    E.append((a, b, etiqueta, clase))


# Centro
nodo(
    "persona", "maltego.Person", "person.fullname", "Full Name", "Simón Pulgarín", 0, 0
)
# Alias (anillo interior)
for k, (al, ang) in enumerate(
    [
        ("soysimon", 200),
        ("imsimon", 250),
        ("simonpulgarin", 290),
        ("simonpulgarinc", 330),
    ]
):
    r = 260
    nodo(
        f"alias{k}",
        "maltego.Alias",
        "alias",
        "Alias",
        al,
        r * math.cos(math.radians(ang)),
        r * math.sin(math.radians(ang)),
    )
    rel("persona", f"alias{k}", "usa el alias")
# Perfiles confirmados (arco superior izquierdo)
perfiles = [
    (
        "yt",
        "YouTube",
        "@SimonPulgarin",
        "https://www.youtube.com/@SimonPulgarin",
        "alias2",
    ),
    ("ig1", "Instagram", "@soysimon", "https://www.instagram.com/soysimon/", "alias0"),
    ("ig2", "Instagram", "@imsimon", "https://www.instagram.com/imsimon/", "alias1"),
    (
        "tt",
        "TikTok",
        "@simonpulgarin",
        "https://www.tiktok.com/@simonpulgarin",
        "alias2",
    ),
    (
        "fb",
        "Facebook",
        "simonpulgarinc",
        "https://www.facebook.com/simonpulgarinc",
        "alias3",
    ),
    ("tw", "Twitter", "@simonpulgarin", "https://twitter.com/simonpulgarin", "alias2"),
]
for k, (i, red, u, url, al) in enumerate(perfiles):
    ang = 150 + k * 22
    r = 560
    af(i, red, u, url, r * math.cos(math.radians(ang)), r * math.sin(math.radians(ang)))
    rel(al, i, "perfil", "P" if i == "tw" else "C")
rel("yt", "ig1", 'enlaza en "Acerca de"')
rel("yt", "fb", 'enlaza en "Acerca de"')
rel("yt", "tw", "enlaza (no verificado: X pide sesión)", "P")
nodo(
    "threads",
    "maltego.OnlineIdentifier",
    "properties.onlineidentifier",
    "Online Identifier",
    "Threads @soysimon (204,6 K)",
    -700,
    40,
)
rel("ig1", "threads", "misma biografía")
# Dominio e infraestructura (lado derecho)
nodo("dom", "maltego.Domain", "fqdn", "Domain Name", "soysimon.com", 520, -60)
rel("persona", "dom", "titular declarado del sitio")
rel("fb", "dom", "enlaza en la biografía")
for k, (i, fq, etq) in enumerate(
    [
        ("www", "www.soysimon.com", "CNAME a Netlify"),
        ("cur", "cursos.soysimon.com", "CNAME a Webflow"),
        ("ads", "ads.soysimon.com", "CNAME a Webflow"),
        ("lnk", "links.soysimon.com", "resuelve"),
    ]
):
    nodo(i, "maltego.DNSName", "fqdn", "DNS Name", fq, 860, -330 + k * 110)
    rel("dom", i, etq)
nodo("mx", "maltego.MXRecord", "fqdn", "MX Record", "smtp.secureserver.net", 860, 140)
rel("dom", "mx", "MX (GoDaddy)")
nodo("ns", "maltego.NSRecord", "fqdn", "NS Record", "ns43.domaincontrol.com", 860, 240)
rel("dom", "ns", "NS (GoDaddy)")
nodo("ip", "maltego.IPv4Address", "ipv4-address", "IP Address", "75.2.60.5", 860, 340)
rel("dom", "ip", "registro A")
nodo(
    "dmarc",
    "maltego.Phrase",
    "text",
    "Text",
    "DMARC p=none (sin rechazo de suplantación)",
    520,
    300,
)
rel("dom", "dmarc", "TXT _dmarc")
nodo("co", "maltego.Domain", "fqdn", "Domain Name", "soysimon.co", 520, -330)
rel("dom", "co", "mismo registrador y marca (inferido)", "P")
nodo(
    "crt",
    "maltego.Phrase",
    "text",
    "Text",
    "crt.sh: 463 certificados, 41 nombres desde 2019",
    300,
    -260,
)
rel("dom", "crt", "certificados")
# Correos (minimizados)
nodo(
    "mail1",
    "maltego.EmailAddress",
    "email",
    "Email Address",
    "simon@soysimon.com",
    300,
    160,
)
rel("dom", "mail1", "publicado en el sitio")
rel("fb", "mail1", "publicado en Facebook")
nodo(
    "mail2",
    "maltego.EmailAddress",
    "email",
    "Email Address",
    "p*****c@gmail.com (enmascarado)",
    260,
    300,
)
rel("dom", "mail2", "publicado en el sitio (titularidad probable)", "P")
# Organizaciones y plataformas (abajo)
orgs = [
    (
        "match",
        "maltego.Company",
        "Match Management (agencia)",
        "representa (ficha de talento)",
        "P",
    ),
    ("bros", "maltego.Organization", "BrosNación", "participó (wiki + video)", "C"),
    (
        "hotmart",
        "maltego.Company",
        "Hotmart (venta de cursos)",
        "vende sus cursos",
        "C",
    ),
    (
        "manychat",
        "maltego.Company",
        "ManyChat (automatización de DM)",
        "caso de cliente",
        "P",
    ),
]
for k, (i, t, v, etq, c) in enumerate(orgs):
    ang = 60 + k * 22
    r = 520
    nodo(
        i,
        t,
        "title",
        "Name",
        v,
        r * math.cos(math.radians(ang)),
        r * math.sin(math.radians(ang)),
    )
    rel("persona", i, etq, c)
# Personas relacionadas (solo colaboradores públicos)
nodo(
    "daniel",
    "maltego.Person",
    "person.fullname",
    "Full Name",
    "Daniel Jaramillo (colaborador)",
    40,
    760,
)
rel("bros", "daniel", "cofundador del canal")
rel("persona", "daniel", "curso de YouTube en preparación")
nodo(
    "dani",
    "maltego.Person",
    "person.fullname",
    "Full Name",
    "Dani Salazar (coautora curso UGC)",
    -320,
    640,
)
rel("persona", "dani", "coautora del curso UGC")
nodo("danidom", "maltego.Domain", "fqdn", "Domain Name", "danisalazar.com", -560, 520)
rel("tt", "danidom", "enlace de la biografía de TikTok")
rel("dani", "danidom", "dominio asociado", "P")
nodo(
    "cal",
    "maltego.URL",
    "url",
    "URL",
    "https://calendly.com/soysimon",
    -640,
    300,
    {"short-title": ("Short title", "Calendly soysimon")},
)
rel("alias0", "cal", "mismo alias (Maigret)", "P")
rel("cal", "dani", 'nombre "Dani Salazar", zona Bogotá', "P")
# Riesgo: reventa no autorizada
nodo(
    "rev",
    "maltego.Phrase",
    "text",
    "Text",
    'Reventa no autorizada de cursos "SoySimon"',
    0,
    -560,
)
rel("persona", "rev", "marca usada por terceros")
for k, w in enumerate(
    [
        "miscursosbaratos.com",
        "cursossengrupo.com",
        "cursosoferta.com",
        "mercadolibre.com.mx",
    ]
):
    nodo(f"rev{k}", "maltego.Website", "fqdn", "Website", w, -330 + k * 220, -760)
    rel("rev", f"rev{k}", "ofrece copias")
# Falsos positivos (anillo exterior izquierdo)
fps = [
    ("fp1", "TikTok", "@soysimon (otra persona)", "https://www.tiktok.com/@soysimon"),
    (
        "fp2",
        "YouTube",
        "@soysimon (2006, 4 suscriptores)",
        "https://www.youtube.com/@soysimon",
    ),
    ("fp3", "Facebook", "/soysimon (otro Simón)", "https://www.facebook.com/soysimon"),
]
for k, (i, red, u, url) in enumerate(fps):
    af(i, red, u, url, -1000, -300 + k * 200)
    rel("alias0", i, "falso positivo: mismo alias, otra persona", "F")
nodo(
    "fp4",
    "maltego.Document",
    "title",
    "Title",
    "Resolución CPAE 71/2025 (homónimo, dato de identidad omitido)",
    -1000,
    320,
)
rel("persona", "fp4", "homónimo sin corroborar", "F")

ESTILO = {
    "C": ("-16744448", "0", "2"),
    "P": ("-26368", "1", "2"),
    "F": ("-3407872", "2", "1"),
}  # verde, naranja, rojo


def prop(name, disp, val, typ="string"):
    return (
        f'<mtg:Property displayName="{escape(disp)}" hidden="false" name="{name}" nullable="true" readonly="false" type="{typ}">'
        f"<mtg:Value>{escape(str(val))}</mtg:Value></mtg:Property>"
    )


out = [
    '<?xml version="1.0" encoding="UTF-8" standalone="no"?>',
    '<graphml xmlns="http://graphml.graphdrawing.org/xmlns" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" '
    'xsi:schemaLocation="http://graphml.graphdrawing.org/xmlns http://graphml.graphdrawing.org/xmlns/1.0/graphml.xsd">',
    '<key attr.name="MaltegoEntity" for="node" id="d0"/>',
    '<key for="node" id="d1" yfiles.type="nodegraphics"/>',
    '<key attr.name="MaltegoLink" for="edge" id="d2"/>',
    '<key for="edge" id="d3" yfiles.type="edgegraphics"/>',
    '<graph edgedefault="directed" id="G">',
]
for i, tipo, props, x, y in N:
    ps = "".join(prop(k, d, v) for k, (d, v) in props.items())
    out.append(
        f'<node id="{i}"><data key="d0"><mtg:MaltegoEntity xmlns:mtg="http://maltego.paterva.com/xml/mtgx" type="{tipo}">'
        f"<mtg:Properties>{ps}</mtg:Properties></mtg:MaltegoEntity></data>"
        f'<data key="d1"><mtg:EntityRenderer xmlns:mtg="http://maltego.paterva.com/xml/mtgx"><mtg:Position x="{x:.1f}" y="{y:.1f}"/></mtg:EntityRenderer></data></node>'
    )
for k, (a, b, etq, c) in enumerate(E):
    col, sty, th = ESTILO[c]
    pref = {"C": "Confirmada", "P": "Inferida", "F": "Falso positivo"}[c]
    ps = (
        prop("maltego.link.manual.type", "Label", etq)
        + prop("maltego.link.manual.description", "Description", f"{pref}: {etq}")
        + prop("maltego.link.show-label", "Show Label", "1", "int")
        + prop("maltego.link.color", "Color", col, "color")
        + prop("maltego.link.style", "Style", sty, "int")
        + prop("maltego.link.thickness", "Thickness", th, "int")
    )
    out.append(
        f'<edge id="e{k}" source="{a}" target="{b}"><data key="d2"><mtg:MaltegoLink xmlns:mtg="http://maltego.paterva.com/xml/mtgx" '
        f'type="maltego.link.manual-link"><mtg:Properties>{ps}</mtg:Properties></mtg:MaltegoLink></data></edge>'
    )
out += ["</graph>", "</graphml>"]
ahora = datetime.datetime.now().strftime("%a %b %d %H:%M:%S COT %Y")
version = f"#\n#{ahora}\nmaltego.client.version=4.14.1\nmaltego.graph.version=1.2\nmaltego.client.subtitle=\nmaltego.pandora.version=1.4.2\nmaltego.client.name=Maltego\nmaltego.mtz.version=1.0\nmaltego.graph.subtitle=\n"
with zipfile.ZipFile(sys.argv[1], "w", zipfile.ZIP_DEFLATED) as z:
    z.writestr("Version.properties", version)
    z.writestr("Graphs/Graph1.graphml", "\n".join(out))
    z.writestr(
        "Graphs/Graph1.properties",
        f"#\n#{ahora}\ncreated={datetime.datetime.now():%Y-%m-%d %H\\:%M\\:%S.000 -0500}\nmodified={datetime.datetime.now():%Y-%m-%d %H\\:%M\\:%S.000 -0500}\n",
    )
print(len(N), "entidades,", len(E), "relaciones ->", sys.argv[1])
