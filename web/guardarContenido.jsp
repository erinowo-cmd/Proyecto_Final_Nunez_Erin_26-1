<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ include file="conexion.jsp" %>
<%
   if(session.getAttribute("admin_id") == null){
       response.sendRedirect("login.jsp");
       return;
   }

   String id = request.getParameter("id");
   String titulo = request.getParameter("titulo");
   String cuerpo = request.getParameter("cuerpo");
   String url_imagen = request.getParameter("url_imagen");
   String fecha = request.getParameter("fechaCreacion");
   String categoria_id = request.getParameter("categoria_id");
   int adminId = (Integer) session.getAttribute("admin_id");

   if(titulo == null || titulo.trim().equals("") || cuerpo == null || cuerpo.trim().equals("")){
       response.sendRedirect("nuevoContenido.jsp?error=Faltan+campos");
       return;
   }

   try{
       if(id == null || id.trim().equals("")){
           st = conexion.prepareStatement("INSERT INTO contenido (titulo, cuerpo, fechaCreacion, autor_id, categoria_id, url_imagen) VALUES (?, ?, ?, ?, ?, ?)");
           st.setString(1, titulo);
           st.setString(2, cuerpo);
           if(fecha == null || fecha.trim().equals("")) st.setDate(3, new java.sql.Date(new java.util.Date().getTime()));
           else st.setDate(3, java.sql.Date.valueOf(fecha));
           st.setInt(4, adminId);
           st.setInt(5, (categoria_id!=null && !categoria_id.equals("")? Integer.parseInt(categoria_id) : 0));
           st.setString(6, url_imagen);
           st.executeUpdate();
       } else {
           st = conexion.prepareStatement("UPDATE contenido SET titulo=?, cuerpo=?, url_imagen=?, fechaActualizacion=?, categoria_id=? WHERE id = ?");
           st.setString(1, titulo);
           st.setString(2, cuerpo);
           st.setString(3, url_imagen);
           st.setDate(4, (fecha==null||fecha.trim().equals("")? new java.sql.Date(new java.util.Date().getTime()) : java.sql.Date.valueOf(fecha)));
           st.setInt(5, (categoria_id!=null && !categoria_id.equals("")? Integer.parseInt(categoria_id) : 0));
           st.setInt(6, Integer.parseInt(id));
           st.executeUpdate();
       }
   } catch(Exception e){
       out.println("<div class='msg-error'>Error al guardar: " + e.getMessage() + "</div>");
       return;
   } finally {
       try{ if(st!=null) st.close(); } catch(Exception ex){}
   }

   response.sendRedirect("dashboard.jsp");
%>
