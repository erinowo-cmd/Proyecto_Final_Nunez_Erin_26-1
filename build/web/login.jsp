<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ include file="conexion.jsp" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Login - IAGen</title>
  <link rel="stylesheet" href="css/estilos.css">
</head>
<body>

<div class="navbar">
    <div><a href="index.jsp">Inicio</a></div>
    <div><a href="index.jsp">Volver</a></div>
</div>

<div class="container-global">
  <div class="card-global" style="max-width:520px;">
    <h1>Acceso Administrador</h1>

    <form method="post" action="validarLogin.jsp">
      <label>Usuario</label>
      <input type="text" name="usuario" required>
      <label>Contraseña</label>
      <input type="password" name="password" required>
      <input class="btn" type="submit" value="Ingresar">
    </form>

  </div>
</div>

</body>
</html>

