<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ include file="conexion.jsp" %>
<%
   if(session.getAttribute("admin_id") == null){
       response.sendRedirect("login.jsp");
       return;
   }

   String idParam = request.getParameter("id");
   String titulo = "";
   String cuerpo = "";
   String url_imagen = "";
   String fecha = new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date());
   int categoriaId = 0;

   if(idParam != null && !idParam.trim().equals("")){
       try{
           st = conexion.prepareStatement("SELECT * FROM contenido WHERE id = ?");
           st.setInt(1, Integer.parseInt(idParam));
           rs = st.executeQuery();
           if(rs.next()){
               titulo = rs.getString("titulo");
               cuerpo = rs.getString("cuerpo");
               url_imagen = rs.getString("url_imagen");
               java.sql.Date d = rs.getDate("fechaCreacion");
               if(d != null) fecha = d.toString();
               categoriaId = rs.getInt("categoria_id");
           }
       } catch(Exception e){
           // ignore
       } finally {
           try{ if(rs!=null) rs.close(); } catch(Exception ex){}
           try{ if(st!=null) st.close(); } catch(Exception ex){}
       }
   }
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title><%= (idParam==null? "Nuevo Contenido" : "Editar Contenido") %></title>
  <link rel="stylesheet" href="css/estilos.css">
</head>
<body>

<div class="navbar">
    <div><a href="dashboard.jsp">Volver</a></div>
    <div><a href="logout.jsp">Salir</a></div>
</div>

<div class="container-global">
  <div class="card-global" style="max-width:900px;">
    <h2><%= (idParam==null? "Nuevo Contenido" : "Editar Contenido") %></h2>

    <form method="post" action="guardarContenido.jsp" style="margin-top:12px;">
      <input type="hidden" name="id" value="<%= (idParam!=null? idParam : "") %>">

      <label>Título</label>
      <input type="text" name="titulo" required value="<%= titulo %>">

      <label>Descripción / cuerpo</label>
      <textarea name="cuerpo" required><%= cuerpo %></textarea>

      <label>URL de imagen (ej. img/curso1.jpg)</label>
      <input type="text" name="url_imagen" value="<%= url_imagen %>">

      <label>Categoría</label>
      <select name="categoria_id" style="margin-bottom:20px; padding:10px;">
        <option value="0">-- Selecciona --</option>
        <%
            try{
                st = conexion.prepareStatement("SELECT id,nombre FROM categoria ORDER BY nombre");
                rs = st.executeQuery();
                while(rs.next()){
                    int cid = rs.getInt("id");
        %>
            <option value="<%= cid %>" <%= (cid==categoriaId? "selected":"") %>><%= rs.getString("nombre") %></option>
        <%
                }
            } catch(Exception e){
                out.println("<option value='0'>Error cargando categorías</option>");
            } finally {
                try{ if(rs!=null) rs.close(); } catch(Exception ex){}
                try{ if(st!=null) st.close(); } catch(Exception ex){}
            }
        %>
      </select>

      <label>Fecha de publicación</label>
      <input type="date" name="fechaCreacion" value="<%= fecha %>">

      <div style="display:flex; gap:12px; justify-content:center; margin-top:10px;">
        <input class="btn" type="submit" name="guardar" value="Guardar">
        <a class="btn" href="dashboard.jsp">Cancelar</a>
      </div>
    </form>

  </div>
</div>
</body>
</html>

