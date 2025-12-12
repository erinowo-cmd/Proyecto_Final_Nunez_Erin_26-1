<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ include file="conexion.jsp" %>
<%
    if (session.getAttribute("admin_id") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String adminNombre = (String) session.getAttribute("admin_nombre");

    // Si viene eliminar
    String del = request.getParameter("del");
    if(del != null && !del.trim().equals("")){
        try{
            st = conexion.prepareStatement("DELETE FROM contenido WHERE id = ?");
            st.setInt(1, Integer.parseInt(del));
            st.executeUpdate();
        } catch(Exception ex){
            // no bloquear la página, mostrar luego
        } finally {
            try{ if(st!=null) st.close(); } catch(Exception ex){}
        }
        response.sendRedirect("dashboard.jsp");
        return;
    }

    // cargar lista
    try{
        st = conexion.prepareStatement("SELECT c.id, c.titulo, c.cuerpo, c.url_imagen, c.fechaCreacion, cat.nombre AS categoria FROM contenido c LEFT JOIN categoria cat ON c.categoria_id = cat.id ORDER BY c.fechaCreacion DESC");
        rs = st.executeQuery();
    } catch(Exception e){
        out.println("<div class='msg-error'>Error al cargar contenidos: " + e.getMessage() + "</div>");
    }
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Dashboard - Admin</title>
  <link rel="stylesheet" href="css/estilos.css">
</head>
<body>

<div class="navbar">
    <div><a href="index.jsp">Ver sitio</a></div>
    <div><strong><%= adminNombre %></strong></div>
</div>

<div class="container-global">
  <div class="card-global">
    <h1>Panel Administrador</h1>
    <p>Gestión de contenidos</p>

    <div style="display:flex;gap:10px;justify-content:center;margin-bottom:18px;">
        <a class="btn" href="nuevoContenido.jsp">➕ Nuevo contenido</a>
        <a class="btn" href="logout.jsp">Cerrar sesión</a>
    </div>

    <div style="display:grid; grid-template-columns: repeat(auto-fit,minmax(260px,1fr)); gap:18px;">
      <%
        try{
            while(rs != null && rs.next()){
      %>
        <div class="card-content">
            <img src="<%= (rs.getString("url_imagen")!=null && !rs.getString("url_imagen").trim().equals("")? rs.getString("url_imagen") : "img/no-image.png") %>" alt="img">
            <h3><%= rs.getString("titulo") %></h3>
            <p><%= rs.getString("cuerpo").length() > 140 ? rs.getString("cuerpo").substring(0,140) + "..." : rs.getString("cuerpo") %></p>
            <p><small><%= rs.getDate("fechaCreacion") %> • <%= rs.getString("categoria")!=null? rs.getString("categoria") : "—" %></small></p>
            <p style="margin-top:10px;">
                <a class="btn" href="detalle.jsp?id=<%= rs.getInt("id") %>">Ver</a>
                <a class="btn" href="nuevoContenido.jsp?id=<%= rs.getInt("id") %>">Editar</a>
                <a class="btn" href="dashboard.jsp?del=<%= rs.getInt("id") %>" onclick="return confirm('Eliminar contenido?')">Eliminar</a>
            </p>
        </div>
      <%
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

