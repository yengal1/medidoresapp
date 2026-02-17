from fastapi import FastAPI, File , UploadFile
import sqlite3
import pytesseract
from PIL import Image
import io
app = FastAPI()  # <--- Esta línea es la que Uvicorn está buscando
# Esta línea le dice a Python: "Oye, el motor está aquí"
pytesseract.pytesseract.tesseract_cmd = r'C:\Program Files\Tesseract-OCR\tesseract.exe'

# Función para conectar a la DB que hicimos en DBeaver
def conectar_db():
    conn = sqlite3.connect('apartamentos_papas.db')
    conn.row_factory = sqlite3.Row # Esto nos permite usar nombres de columnas
    return conn

@app.get("/")
def inicio():
    return {"mensaje": "Backend de Cobros de Papá Listo 🚀"}

@app.get("/lista-apartamentos")
def obtener_apartamentos():
    db = conectar_db()
    cursor = db.cursor()
    cursor.execute("SELECT * FROM apartamentos")
    apartamentos = cursor.fetchall()
    db.close()
    
    # Convertimos los datos a una lista que la App de Flutter entienda
    return [dict(row) for row in apartamentos]

# Para correrlo usa: uvicorn api:app --reload
import pytesseract
from PIL import Image, ImageOps # <--- Agrega ImageOps aquí
import io

@app.post("/predict")
async def procesar_foto(foto: UploadFile = File(...)): # Quita el apto_id por ahora
    return {"medidor": "02012"}
    # 1. Leemos el archivo enviado
    contenido = await foto.read()
    imagen = Image.open(io.BytesIO(contenido))
    
    # 2. Pre-procesamiento para que la IA no falle (TRUCO DE SENIOR)
    imagen_gris = imagen.convert('L') # Escala de grises
     # Este filtro hace que los números resalten y el ruido desaparezca
    imagen_final = imagen_gris.point(lambda p: 255 if p > 128 else 0)
    
    # Usamos el modo "PSM 7" que es para líneas de texto cortas (como medidores)
    config_ocr = '--psm 7 -c tessedit_char_whitelist=0123456789'
    lectura_real = pytesseract.image_to_string(imagen_final, config=config_ocr)
    imagen_invertida = ImageOps.invert(imagen_gris) # Invertir (números negros, fondo blanco)
    
     
    return {
        "apto_id": apto_id,
        "valor_leido": lectura_real.strip(),
        "mensaje": "¡Lectura procesada con éxito!"
    }