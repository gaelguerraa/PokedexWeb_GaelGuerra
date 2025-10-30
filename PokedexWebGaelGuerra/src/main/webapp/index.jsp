<%-- 
    Document   : index
    Created on : 30 oct 2025, 1:02:40 p.m.
    Author     : gael_
--%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Pokedex</title>
        <link rel="stylesheet" href="./styles.css">
    </head>
    <body>
        <h1>Introduce el nombre de un Pokemon!</h1>
        <form action="Pokedex" method="POST">
            <input name="nombre" type="text"/>Nombre
            <input name="numero" type="text"/>Numero
            <input name="tipo" type="text"/>Tipo
            <input name="urlImagen" type="text"/>Imagen
            <input name="añadir" type="submit"/>
        </form>
        <c:if test="${error != null}">
            <span> <c:out value="${error}"/> </span> 
        </c:if>    
    </body>
</html>
