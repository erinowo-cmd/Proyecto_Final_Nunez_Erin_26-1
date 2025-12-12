<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ include file="conexion.jsp" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Noticias - IAGen</title>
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
    <h1>Noticias y Artículos</h1>

    <div style="margin-top:18px;">
      <%
         try{
             // Buscar el id de la categoría "Noticias"
             int catId = 0;
             PreparedStatement psCat = conexion.prepareStatement("SELECT id FROM categoria WHERE nombre = 'Noticias' LIMIT 1");
             ResultSet rsCat = psCat.executeQuery();
             if(rsCat.next()) catId = rsCat.getInt("id");
             if(rsCat!=null) rsCat.close();
             if(psCat!=null) psCat.close();

             st = conexion.prepareStatement("SELECT id,titulo,cuerpo,url_imagen,fechaCreacion FROM contenido WHERE categoria_id = ? ORDER BY fechaCreacion DESC");
             st.setInt(1, catId);
             rs = st.executeQuery();
             boolean any=false;
             while(rs.next()){
                 any=true;
      %>
        <div class="card-content">
            <img src="<%= (rs.getString("url_imagen")!=null && !rs.getString("url_imagen").trim().equals("")? rs.getString("url_imagen") : "img/no-image.png") %>" alt="img">
            <h3><%= rs.getString("titulo") %></h3>
            <p><%= rs.getString("cuerpo").length() > 240 ? rs.getString("cuerpo").substring(0,240) + "..." : rs.getString("cuerpo") %></p>
            <p><small><%= rs.getDate("fechaCreacion") %></small></p>
            <p><a class="btn" href="detalle.jsp?id=<%= rs.getInt("id") %>">Leer más</a></p>
        </div>
      <%
             }
             if(!any){
                 out.println("<p>No hay noticias aún.</p>");
             }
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

