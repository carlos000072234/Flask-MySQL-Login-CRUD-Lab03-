#!/bin/bash

# ============================================
# Script de configuración de MySQL para Flask
# Proyecto: MVC-Login
# ============================================

echo "🔧 Configurando MySQL para tu aplicación Flask..."

# 1. Verificar que MySQL está instalado
echo "📦 Verificando MySQL..."
if ! command -v mysql &> /dev/null; then
    echo "❌ MySQL no está instalado. Instalando..."
    sudo apt update
    sudo apt install -y mariadb-server mariadb-client
    sudo systemctl start mariadb
    sudo systemctl enable mariadb
fi

# 2. Configuración de variables
DB_USER="flask_app"
DB_PASSWORD="TuPasswordApp123!"
DB_NAME="laboratorio_crud"
DB_HOST="localhost"

# 3. Crear el usuario y la base de datos
echo "🛠️  Creando usuario y base de datos en MySQL..."

sudo mysql <<EOF

-- Crear base de datos si no existe
CREATE DATABASE IF NOT EXISTS $DB_NAME;
SELECT '✅ Base de datos creada/verificada' AS Mensaje;

-- Crear usuario con autenticación nativa (LA CLAVE)
CREATE USER IF NOT EXISTS '$DB_USER'@'$DB_HOST' 
IDENTIFIED WITH mysql_native_password BY '$DB_PASSWORD';

-- Otorgar todos los permisos sobre la base de datos
GRANT ALL PRIVILEGES ON $DB_NAME.* TO '$DB_USER'@'$DB_HOST';

-- Aplicar cambios
FLUSH PRIVILEGES;

-- Mostrar usuarios y plugins
SELECT '✅ Usuario creado:' AS Mensaje, user, host, plugin 
FROM mysql.user WHERE user = '$DB_USER';

EOF

# 4. Verificar conexión
echo ""
echo "🧪 Probando conexión con el nuevo usuario..."
if mysql -u "$DB_USER" -p"$DB_PASSWORD" -e "USE $DB_NAME; SELECT '✅ Conexión exitosa a $DB_NAME' AS Estado;" 2>/dev/null; then
    echo "✅ Conexión exitosa a la base de datos"
else
    echo "❌ Error de conexión. Revisa las credenciales"
    exit 1
fi

# 5. Actualizar archivo .env
echo ""
echo "📝 Actualizando archivo .env..."

cat > .env <<EOF
# Configuración de la aplicación
SECRET_KEY=una_clave_segura_aqui_$(date +%s | sha256sum | base64 | head -c 50)

# Configuración de base de datos
DB_HOST=$DB_HOST
DB_USER=$DB_USER
DB_PASSWORD=$DB_PASSWORD
DB_NAME=$DB_NAME
EOF

echo "✅ Archivo .env creado/actualizado correctamente"

# 6. Mostrar resumen
echo ""
echo "==========================================="
echo "🎉 CONFIGURACIÓN COMPLETADA EXITOSAMENTE"
echo "==========================================="
echo "📊 Base de datos: $DB_NAME"
echo "👤 Usuario MySQL: $DB_USER"
echo "🔑 Contraseña: $DB_PASSWORD"
echo "📁 Archivo .env: Actualizado"
echo "==========================================="
echo ""
echo "▶️  Ahora puedes ejecutar:"
echo "   source venv/bin/activate"
echo "   python app.py"
echo "==========================================="
