<%-- 
    Document   : pokemones
    Created on : 30 oct 2025, 1:03:05 p.m.
    Author     : gael_
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Pokemones</title>
        <link rel="stylesheet" href="./styles.css">
    </head>
    <body>
    <c:if test="${empty sessionScope.listaPokemones}">
        <c:redirect url="/index.jsp"/>
    </c:if>
        <h1>Tus pokemones</h1>
        <table border="1" cellpadding="5">
        <thead>
            <tr>
                <th>Número</th>
                <th>Nombre</th>
                <th>Tipo</th>
                <th>Imagen</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="pokemon" items="${sessionScope.listaPokemones}">
                <tr>
                    <td><c:out value="${pokemon.numero}"/></td>
                    <td><c:out value="${pokemon.nombre}"/></td>
                    <td><c:out value="${pokemon.tipo}"/></td>
                    <td><img src="${pokemon.urlImagen}" alt="${pokemon.nombre}" width="100"/></td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
 
    </body>
</html>
