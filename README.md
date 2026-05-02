# Laboratorio CRUD con Flask y MySQL

Este proyecto es una aplicación web completa de Flask que implementa:
- Inicio de sesión con validación contra una tabla `administradores`
- CRUD de usuarios con tabla `usuarios`
- Sesiones protegidas para accesos administrativos
- Mensajes flash para éxito/error
- Interfaz con Bootstrap 5

## Requisitos

- Python 3.8+
- MySQL/MariaDB
- `pip install -r requirements.txt`

## Instalación

1. Clona o copia este proyecto.
2. Crea un entorno virtual (recomendado):

```bash
python3 -m venv venv
source venv/bin/activate
```

3. Instala dependencias:

```bash
pip install -r requirements.txt
```

## Configurar la base de datos MySQL

1. Arranca tu servidor MySQL.
2. Ejecuta el script SQL:

```bash
mysql -u root -p < script.sql
```

> El script crea la base de datos `laboratorio_crud`, la tabla `administradores` y la tabla `usuarios`.

## Variables de entorno

Crea un archivo `.env` en la raíz del proyecto con estas variables:

```env
SECRET_KEY=una_clave_segura_aqui
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=tu_contraseña
DB_NAME=laboratorio_crud
```

También puedes copiar el archivo `env.example` y renombrarlo a `.env`.

## Ejecutar la aplicación

```bash
python app.py
```

Luego abre en el navegador:

```
http://127.0.0.1:5000
```

## Credenciales iniciales

- Usuario: `admin`
- Contraseña: `1234`

## Rutas principales

- `/login` - Página de inicio de sesión
- `/admin/usuarios` - Listado de usuarios
- `/admin/usuarios/crear` - Crear usuario
- `/admin/usuarios/editar/<id>` - Editar usuario

## Notas

- El login está protegido con sesiones de Flask.
- Las operaciones CRUD solo son accesibles con sesión activa.
- El usuario logueado no puede eliminarse a sí mismo.
