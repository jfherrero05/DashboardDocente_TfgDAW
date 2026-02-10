const bcrypt = require('bcryptjs');
const mysql = require('mysql2/promise');

async function updatePasswords() {
  // Create direct connection
  const connection = await mysql.createConnection({
    host: 'localhost',
    user: 'root',
    password: '',
    database: 'dashboard_docente'
  });
  
  try {
    // Get all users except the first one (admin/main account)
    const [users] = await connection.query('SELECT id_usuario, email FROM usuario WHERE id_usuario > 1');
    
    if (users.length === 0) {
      console.log('No hay usuarios de prueba para actualizar.');
      await connection.end();
      return;
    }
    
    // Use a stronger password that Chrome won't detect as compromised
    const newPassword = '1234'; // RESTORED TO ORIGINAL
    const hashedPassword = await bcrypt.hash(newPassword, 10);
    
    console.log('\n=== Restaurando contraseñas originales ===\n');
    
    for (const user of users) {
      await connection.query('UPDATE usuario SET password = ? WHERE id_usuario = ?', [hashedPassword, user.id_usuario]);
      console.log(`✅ Usuario ${user.id_usuario} (${user.email}): contraseña actualizada a "${newPassword}"`);
    }
    
    console.log('\n✅ Todas las contraseñas actualizadas correctamente!');
    console.log(`📝 Nueva contraseña para todas las cuentas de prueba: ${newPassword}`);
    console.log('\n⚠️  Tu cuenta principal (ID=1) NO se ha modificado.\n');
    
    await connection.end();
    process.exit(0);
  } catch (error) {
    console.error('❌ Error:', error);
    await connection.end();
    process.exit(1);
  }
}

updatePasswords();
