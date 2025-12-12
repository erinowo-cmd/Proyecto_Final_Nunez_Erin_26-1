<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ include file="conexion.jsp" %>
<%
   String id = request.getParameter("id");
   if(id == null || id.trim().equals("")){
       out.println("<div class='msg-error'>ID no especificado. <a href='index.jsp'>Volver</a></div>");
       return;
   }
   try{
       st = conexion.prepareStatement("SELECT c.*, cat.nombre AS categoria, a.nombreUsuario AS autor FROM contenido c LEFT JOIN categoria cat ON c.categoria_id = cat.id LEFT JOIN administrador a ON c.autor_id = a.id WHERE c.id = ?");
       st.setInt(1, Integer.parseInt(id));
       rs = st.executeQuery();
       if(rs.next()){
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Detalle - <%= rs.getString("titulo") %></title>
  <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
<div class="navbar">
    <div>
        <a href="index.jsp">Inicio</a>
        <a href="noticias.jsp">Noticias</a>
        <a href="modulos.jsp">Módulos</a>
        <a href="guias.jsp">Guías</a>
        <a href="buscar.jsp">Buscar</a>
    </div>
    <div><a href="login.jsp">Admin</a></div>
</div>

<div class="container-global">
  <div class="card-global" style="max-width:900px;">
    <h1><%= rs.getString("titulo") %></h1>
    <p style="color:#375aaf;"><small>Categoría: <%= rs.getString("categoria") %> • Publicado: <%= rs.getDate("fechaCreacion") %> • Autor: <%= rs.getString("autor") %></small></p>
    <img src="<%= (rs.getString("url_imagen")!=null && !rs.getString("url_imagen").trim().equals("")? rs.getString("url_imagen") : "img/no-image.png") %>" alt="img" style="width:100%;border-radius:12px;margin-top:12px;">
    <div style="margin-top:18px;text-align:left;">
      <h3>Contenido</h3>
      <p><%= rs.getString("cuerpo") %></p>
    </div>
    <p><a class="btn" href="index.jsp">Volver</a></p>
  </div>
</div>
</body>
</html>
<%
       } else {
           out.println("<div class='msg-error'>Contenido no encontrado.</div>");
       }
   } catch(Exception e){
       out.println("<div class='msg-error'>Error: " + e.getMessage() + "</div>");
   } finally {
       try{ if(rs!=null) rs.close(); } catch(Exception ex){}
       try{ if(st!=null) st.close(); } catch(Exception ex){}
   }
%>
