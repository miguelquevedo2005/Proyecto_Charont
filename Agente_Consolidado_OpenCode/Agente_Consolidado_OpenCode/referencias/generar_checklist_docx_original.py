"""
Genera el documento Word (.docx) con la lista de chequeo de verificacion de un
artefacto de diseno, a partir de un archivo JSON con los resultados de la
evaluacion. Lo ejecuta el agente "verificador-diseno" al final de cada
evaluacion (ver verificador-diseno.md).

Uso:
    python generar_checklist_docx.py <entrada.json> <salida.docx>

Formato esperado del JSON de entrada:
{
  "proyecto": "Nombre del proyecto de software",
  "ficha": "3317502",
  "integrantes": "Nombres del equipo",
  "artefacto": "Diagrama de clases",
  "fecha": "2026-09-22",
  "fuente_analisis": "Informe_Analisis_NombreProyecto.docx",
  "resumen": "Conclusion general breve de la evaluacion",
  "items": [
    {"criterio": "texto del criterio evaluado", "cumple": "Si|No|Parcial", "observacion": "texto"}
  ]
}
"""
import sys, json
from docx import Document
from docx.shared import Pt, RGBColor
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.enum.table import WD_ALIGN_VERTICAL
from docx.oxml.ns import qn
from docx.oxml import OxmlElement

NEGRO = RGBColor(0, 0, 0)
GRIS = RGBColor(0x40, 0x40, 0x40)
FUENTE = "Calibri"

SIMBOLO = {"Si": "☑", "No": "☒", "Parcial": "◐"}


def sombrear_celda(cell, color_hex):
    tcPr = cell._tc.get_or_add_tcPr()
    shd = OxmlElement("w:shd")
    shd.set(qn("w:val"), "clear")
    shd.set(qn("w:fill"), color_hex)
    tcPr.append(shd)


def borde_tabla(table):
    tbl = table._tbl
    tblPr = tbl.tblPr
    borders = OxmlElement("w:tblBorders")
    for lado in ("top", "left", "bottom", "right", "insideH", "insideV"):
        el = OxmlElement(f"w:{lado}")
        el.set(qn("w:val"), "single")
        el.set(qn("w:sz"), "4")
        el.set(qn("w:color"), "BFBFBF")
        borders.append(el)
    tblPr.append(borders)


def parrafo(doc, texto, negrita=False, tam=11, color=NEGRO, alineacion=None, italica=False):
    p = doc.add_paragraph()
    if alineacion:
        p.alignment = alineacion
    run = p.add_run(texto)
    run.bold = negrita
    run.italic = italica
    run.font.size = Pt(tam)
    run.font.name = FUENTE
    run.font.color.rgb = color
    return p


def main():
    if len(sys.argv) != 3:
        print("Uso: python generar_checklist_docx.py <entrada.json> <salida.docx>")
        sys.exit(1)

    ruta_json, ruta_salida = sys.argv[1], sys.argv[2]
    with open(ruta_json, "r", encoding="utf-8") as f:
        datos = json.load(f)

    doc = Document()
    style = doc.styles["Normal"]
    style.font.name = FUENTE
    style.font.size = Pt(11)

    parrafo(doc, "LISTA DE CHEQUEO — VERIFICACIÓN DE ARTEFACTO DE DISEÑO", negrita=True, tam=16, alineacion=WD_ALIGN_PARAGRAPH.CENTER)
    parrafo(doc, "RAP3 · Verificar los entregables de la fase de diseño del software de acuerdo con lo establecido en el informe de análisis",
            italica=True, tam=10, color=GRIS, alineacion=WD_ALIGN_PARAGRAPH.CENTER)
    doc.add_paragraph()

    tabla_meta = doc.add_table(rows=0, cols=2)
    borde_tabla(tabla_meta)
    filas_meta = [
        ("Proyecto", datos.get("proyecto", "")),
        ("Ficha", datos.get("ficha", "")),
        ("Integrantes", datos.get("integrantes", "")),
        ("Artefacto evaluado", datos.get("artefacto", "")),
        ("Fecha de evaluación", datos.get("fecha", "")),
        ("Informe de análisis usado como referencia", datos.get("fuente_analisis", "")),
    ]
    for etiqueta, valor in filas_meta:
        row = tabla_meta.add_row()
        c1, c2 = row.cells
        sombrear_celda(c1, "D9D9D9")
        c1.paragraphs[0].add_run(etiqueta).bold = True
        c1.paragraphs[0].runs[0].font.size = Pt(10)
        c1.paragraphs[0].runs[0].font.name = FUENTE
        c2.paragraphs[0].add_run(str(valor)).font.size = Pt(10)
        c2.paragraphs[0].runs[0].font.name = FUENTE
        c1.vertical_alignment = WD_ALIGN_VERTICAL.CENTER
        c2.vertical_alignment = WD_ALIGN_VERTICAL.CENTER

    doc.add_paragraph()
    parrafo(doc, "Resultado de la verificación", negrita=True, tam=13)

    tabla = doc.add_table(rows=1, cols=3)
    borde_tabla(tabla)
    encabezados = ["Criterio evaluado", "Cumple", "Observación"]
    anchos = None
    hdr = tabla.rows[0].cells
    for i, h in enumerate(encabezados):
        sombrear_celda(hdr[i], "D9D9D9")
        r = hdr[i].paragraphs[0].add_run(h)
        r.bold = True
        r.font.size = Pt(10)
        r.font.name = FUENTE

    for item in datos.get("items", []):
        row = tabla.add_row()
        c_crit, c_cumple, c_obs = row.cells
        c_crit.paragraphs[0].add_run(item.get("criterio", "")).font.size = Pt(10)
        c_crit.paragraphs[0].runs[0].font.name = FUENTE

        estado = item.get("cumple", "")
        simbolo = SIMBOLO.get(estado, estado)
        p_cumple = c_cumple.paragraphs[0]
        p_cumple.alignment = WD_ALIGN_PARAGRAPH.CENTER
        r_cumple = p_cumple.add_run(f"{simbolo} {estado}")
        r_cumple.font.size = Pt(10)
        r_cumple.font.name = FUENTE
        if estado == "No":
            r_cumple.font.color.rgb = RGBColor(0xC0, 0x00, 0x00)
        elif estado == "Parcial":
            r_cumple.font.color.rgb = RGBColor(0xB2, 0x6A, 0x00)

        c_obs.paragraphs[0].add_run(item.get("observacion", "")).font.size = Pt(10)
        c_obs.paragraphs[0].runs[0].font.name = FUENTE
        for cell in (c_crit, c_cumple, c_obs):
            cell.vertical_alignment = WD_ALIGN_VERTICAL.CENTER

    doc.add_paragraph()
    parrafo(doc, "Conclusión general", negrita=True, tam=13)
    parrafo(doc, datos.get("resumen", ""), tam=11)

    doc.add_paragraph()
    parrafo(
        doc,
        "Documento generado de forma asistida por el agente de IA \"verificador-diseno\" en OpenCode. "
        "Es un apoyo para la autoevaluación del equipo: la validez final del entregable de diseño la "
        "determina el criterio del aprendiz y la revisión del instructor.",
        italica=True, tam=9, color=GRIS,
    )

    doc.save(ruta_salida)
    print(f"Checklist generado: {ruta_salida}")


if __name__ == "__main__":
    main()
