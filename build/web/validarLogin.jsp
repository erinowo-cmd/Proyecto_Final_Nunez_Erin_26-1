<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ include file="conexion.jsp" %>
<%
   String usuario = request.getParameter("usuario");
   String password = request.getParameter("password");
   boolean ok = false;
   if(usuario != null && password != null){
       try{
           st = conexion.prepareStatement("SELECT id, nombreUsuario FROM administrador WHERE nombreUsuario = ? AND password = ?");
           st.setString(1, usuario);
           st.setString(2, password);
           rs = st.executeQuery();
           if(rs.next()){
               session.setAttribute("admin_id", rs.getInt("id"));
               session.setAttribute("admin_nombre", rs.getString("nombreUsuario"));
               response.sendRedirect("dashboard.jsp");
               ok = true;
           } else {
               request.setAttribute("error", "Usuario o contraseña incorrectos.");
           }
       } catch(Exception e){
           request.setAttribute("error", "Error al validar: " + e.getMessage());
       } finally {
           try{ if(rs!=null) rs.close(); } catch(Exception ex){}
           try{ if(st!=null) st.close(); } catch(Exception ex){}
       }
   } else {
       request.setAttribute("error", "Proporciona usuario y contraseña.");
   }

   if(!ok){
       String err = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Error - Login</title>
  <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
<div class="container-global">
  <div class="card-global" style="max-width:520px;">
    <h2>Error</h2>
    <p class="msg-error"><%= err %></p>
    <p><a class="btn" href="login.jsp">Volver</a></p>
  </div>
</div>
</body>
</html>
<%
   }
%>
