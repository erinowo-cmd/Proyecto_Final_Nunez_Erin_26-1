<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="conexion.jsp"%>

<%
    String mensajeError = null;

    try {
        // Obtener el ID de la categoría "Guías"
        int categoriaGuias = -1;
        st = conexion.prepareStatement("SELECT id FROM categoria WHERE nombre = 'Guías' LIMIT 1");
        rs = st.executeQuery();

        if (rs.next()) {
            categoriaGuias = rs.getInt("id");
        } else {
            mensajeError = "La categoría 'Guías' no existe en la base de datos.";
        }

        rs = null;
        st = null;

        // Solo si existe la categoría, obtener el contenido
        if (categoriaGuias != -1) {
            st = conexion.prepareStatement(
                "SELECT id, titulo, cuerpo, fechaCreacion, url_imagen FROM contenido WHERE categoria_id = ? ORDER BY fechaCreacion DESC"
            );
            st.setInt(1, categoriaGuias);
            rs = st.executeQuery();
        }

    } catch (Exception e) {
        mensajeError = "Error al cargar guías: " + e.getMessage();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Guías | Portal IA Generativa</title>
    <link rel="stylesheet" href="css/estilos.css">
</head>

<body>

<div class="container-global">

    <div class="card-global">
        <h1>📘 Guías sobre IA Generativa</h1>
        <p style="text-align:center; font-size:1.1rem; margin-bottom:20px;">
            Consejos legales, éticos y de uso responsable.
        </p>

        <% if (mensajeError != null) { %>

            <div class="msg-error">
                <p><%= mensajeError %></p>
            </div>

        <% } else { %>

            <% 
                boolean hayGuias = false;
                while (rs != null && rs.next()) { 
                    hayGuias = true;
            %>

            <div class="card-content">

                <% if (rs.getString("url_imagen") != null) { %>
                    <img src="<%= rs.getString("url_imagen") %>" alt="Imagen guía">
                <% } %>

                <h3><%= rs.getString("titulo") %></h3>

                <p><%= rs.getString("cuerpo") %></p>

                <p style="margin-top:12px; font-size:0.85rem; color:#335;">
                    📅 Publicado el: <strong><%= rs.getString("fechaCreacion") %></strong>
                </p>

            </div>

            <% } %>

            <% if (!hayGuias) { %>
                <p style="text-align:center; margin-top:15px;">No hay guías registradas aún.</p>
            <% } %>

        <% } %>

        <div style="text-align:center;">
            <a class="btn" href="dashboard.jsp">⬅ Volver</a>
        </div>

    </div>
</div>

</body>
</html>


