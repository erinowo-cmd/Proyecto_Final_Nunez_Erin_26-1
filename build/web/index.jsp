<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ include file="conexion.jsp" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Portal IAGen - Inicio</title>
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
    <div>
        <a href="login.jsp">Admin</a>
    </div>
</div>

<div class="container-global">
  <div class="card-global">
    <h1>Portal Web "Conociendo la IAGen"</h1>
    <p style="margin-bottom:18px;">Aprende sobre IA Generativa: noticias, guías y módulos prácticos.</p>

    <form method="get" action="buscar.jsp" style="margin-bottom:18px;">
      <input type="text" name="q" placeholder="Buscar..." style="padding:10px;border-radius:8px;border:1px solid #cfe2ff;width:60%;max-width:420px;">
      <input class="btn" type="submit" value="Buscar">
    </form>

    <h2>Últimos contenidos</h2>

    <div style="margin-top:18px;">
      <%
         try{
             st = conexion.prepareStatement(
               "SELECT c.id, c.titulo, c.cuerpo, c.url_imagen, c.fechaCreacion, cat.nombre AS categoria " +
               "FROM contenido c LEFT JOIN categoria cat ON c.categoria_id = cat.id " +
               "ORDER BY c.fechaCreacion DESC LIMIT 6");
             rs = st.executeQuery();
             while(rs.next()){
      %>
         <div class="card-content" style="margin-bottom:16px;">
            <img src="<%= (rs.getString("url_imagen")!=null && !rs.getString("url_imagen").trim().equals("")? rs.getString("url_imagen") : "img/no-image.png") %>" alt="img">
            <h3><%= rs.getString("titulo") %></h3>
            <p><%= rs.getString("cuerpo").length() > 220 ? rs.getString("cuerpo").substring(0,220) + "..." : rs.getString("cuerpo") %></p>
            <p style="font-size:0.9rem;color:#375aaf;"><small><%= rs.getString("categoria")!=null? rs.getString("categoria") : "General" %> • <%= rs.getDate("fechaCreacion") %></small></p>
            <p><a class="btn" href="detalle.jsp?id=<%= rs.getInt("id") %>">Ver detalle</a></p>
         </div>
      <%
             }
         } catch(Exception e){
             out.println("<div class='msg-error'>Error al cargar contenidos: " + e.getMessage() + "</div>");
         } finally {
             try{ if(rs!=null) rs.close(); } catch(Exception ex){}
             try{ if(st!=null) st.close(); } catch(Exception ex){}
         }
      %>
    </div>

  </div>
</div>

</body>
</html>

