from flask import Flask, render_template, request, redirect, url_for, session
import pymysql
import bcrypt
from dotenv import load_dotenv
import os

load_dotenv()

app = Flask(__name__)
app.secret_key = os.getenv('SECRET_KEY', 'clave_secreta_por_defecto')

def get_connection():
    return pymysql.connect(
        host=os.getenv('DB_HOST', 'localhost'),
        user=os.getenv('DB_USER', 'flask_app'),
        password=os.getenv('DB_PASSWORD', 'TuPasswordApp123!'),
        database=os.getenv('DB_NAME', 'laboratorio_crud'),
        cursorclass=pymysql.cursors.Cursor
    )

@app.route('/login', methods=['GET', 'POST'])
def login():
    error = None
    if request.method == 'POST':
        usuario = request.form['usuario']
        contraseña = request.form['contraseña']
        
        conn = get_connection()
        cursor = conn.cursor()
        cursor.execute("SELECT * FROM administradores WHERE usuario = %s", (usuario,))
        admin = cursor.fetchone()
        cursor.close()
        conn.close()
        
        if not admin:
            error = "❌ Usuario no encontrado"
        elif not bcrypt.checkpw(contraseña.encode('utf-8'), admin[2].encode('utf-8')):
            error = "❌ Contraseña incorrecta"
        else:
            session['usuario'] = usuario
            session['admin_id'] = admin[0]
            return redirect(url_for('index'))
        
        return render_template('login.html', error=error)
    
    return render_template('login.html', error=error)

@app.route('/')
def index():
    if 'usuario' not in session:
        return redirect(url_for('login'))
    
    conn = get_connection()
    cursor = conn.cursor()
    cursor.execute("SELECT id, nombre, email, rol FROM usuarios")
    usuarios = cursor.fetchall()
    cursor.close()
    conn.close()
    
    return render_template('crud.html', usuarios=usuarios)

@app.route('/agregar', methods=['POST'])
def agregar():
    if 'usuario' not in session:
        return redirect(url_for('login'))
    
    nombre = request.form['nombre']
    email = request.form['email']
    rol = request.form['rol']
    
    conn = get_connection()
    cursor = conn.cursor()
    cursor.execute("INSERT INTO usuarios (nombre, email, rol) VALUES (%s, %s, %s)", 
                   (nombre, email, rol))
    conn.commit()
    cursor.close()
    conn.close()
    
    return redirect(url_for('index'))

@app.route('/editar/<int:id>', methods=['POST'])
def editar(id):
    if 'usuario' not in session:
        return redirect(url_for('login'))
    
    nombre = request.form['nombre']
    email = request.form['email']
    rol = request.form['rol']
    
    conn = get_connection()
    cursor = conn.cursor()
    cursor.execute("""
        UPDATE usuarios 
        SET nombre = %s, email = %s, rol = %s 
        WHERE id = %s
    """, (nombre, email, rol, id))
    conn.commit()
    cursor.close()
    conn.close()
    
    return '', 204

@app.route('/eliminar/<int:id>')
def eliminar(id):
    if 'usuario' not in session:
        return redirect(url_for('login'))
    
    conn = get_connection()
    cursor = conn.cursor()
    cursor.execute("DELETE FROM usuarios WHERE id = %s", (id,))
    conn.commit()
    cursor.close()
    conn.close()
    
    return redirect(url_for('index'))

@app.route('/logout')
def logout():
    session.clear()
    return redirect(url_for('login'))

if __name__ == '__main__':
    app.run(debug=True)
