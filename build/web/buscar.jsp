<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ include file="conexion.jsp" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Buscar - IAGen</title>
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
    <h1>Buscar contenidos</h1>

    <form method="get" action="buscar.jsp" style="margin-bottom:18px;">
       <input type="text" name="q" placeholder="Palabra clave..." style="padding:10px;border-radius:8px;border:1px solid #cfe2ff;width:60%;max-width:420px;" value="<%= request.getParameter("q") == null ? "" : request.getParameter("q") %>">
       <input class="btn" type="submit" value="Buscar">
    </form>

    <div style="margin-top:18px;">
      <%
         String q = request.getParameter("q");
         if(q != null && !q.trim().equals("")){
             try{
                 st = conexion.prepareStatement("SELECT id,titulo,cuerpo,url_imagen,fechaCreacion FROM contenido WHERE titulo LIKE ? OR cuerpo LIKE ? ORDER BY fechaCreacion DESC");
                 st.setString(1, "%" + q + "%");
                 st.setString(2, "%" + q + "%");
                 rs = st.executeQuery();
                 boolean found=false;
                 while(rs.next()){
                     found=true;
      %>
        <div class="card-content">
            <img src="<%= (rs.getString("url_imagen")!=null && !rs.getString("url_imagen").trim().equals("")? rs.getString("url_imagen") : "img/no-image.png") %>" alt="img">
            <h3><%= rs.getString("titulo") %></h3>
            <p><%= rs.getString("cuerpo").length() > 200 ? rs.getString("cuerpo").substring(0,200) + "..." : rs.getString("cuerpo") %></p>
            <p><a class="btn" href="detalle.jsp?id=<%= rs.getInt("id") %>">Ver</a></p>
        </div>
      <%
                 }
                 if(!found){
                     out.println("<p>No se encontraron resultados para: <strong>" + q + "</strong></p>");
                 }
             } catch(Exception e){
                 out.println("<div class='msg-error'>Error: " + e.getMessage() + "</div>");
             } finally {
                 try{ if(rs!=null) rs.close(); } catch(Exception ex){}
                 try{ if(st!=null) st.close(); } catch(Exception ex){}
             }
         } else {
             out.println("<p>Introduce una palabra clave para buscar.</p>");
         }
      %>
    </div>

  </div>
</div>
</body>
</html>

