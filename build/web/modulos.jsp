<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ include file="conexion.jsp" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Módulos - IAGen</title>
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
  <div class="card-global">
    <h1>Módulos de Aprendizaje</h1>

    <div style="margin-top:18px; display:grid; grid-template-columns: repeat(auto-fit,minmax(240px,1fr)); gap:18px;">
      <%
         try{
             // categoría "Aprendizaje" o "Módulos"
             int catId = 0;
             PreparedStatement psC = conexion.prepareStatement("SELECT id FROM categoria WHERE nombre IN ('Aprendizaje','Módulos') LIMIT 1");
             ResultSet rsC = psC.executeQuery();
             if(rsC.next()) catId = rsC.getInt("id");
             if(rsC!=null) rsC.close();
             if(psC!=null) psC.close();

             st = conexion.prepareStatement(
               "SELECT c.id, c.titulo, c.cuerpo, c.url_imagen, m.duracionMinutos " +
               "FROM contenido c LEFT JOIN moduloAprendizaje m ON c.id = m.contenido_id " +
               "WHERE c.categoria_id = ? ORDER BY c.fechaCreacion DESC");
             st.setInt(1, catId);
             rs = st.executeQuery();
             boolean any=false;
             while(rs.next()){
                any=true;
      %>
        <div class="card-content">
            <img src="<%= (rs.getString("url_imagen")!=null && !rs.getString("url_imagen").trim().equals("")? rs.getString("url_imagen") : "img/no-image.png") %>" alt="img">
            <h3><%= rs.getString("titulo") %></h3>
            <p><%= rs.getString("cuerpo").length() > 160 ? rs.getString("cuerpo").substring(0,160) + "..." : rs.getString("cuerpo") %></p>
            <p><small>Duración: <%= rs.getInt("duracionMinutos") %> min</small></p>
            <p><a class="btn" href="detalle.jsp?id=<%= rs.getInt("id") %>">Ver</a></p>
        </div>
      <%
             }
             if(!any) out.println("<p>No hay módulos publicados.</p>");
         } catch(Exception e){
             out.println("<div class='msg-error'>Error: " + e.getMessage() + "</div>");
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

