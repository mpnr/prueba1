<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<!-- Salida en HTML -->
<xsl:output method="html" indent="yes"/>

<!-- Plantilla principal -->
<xsl:template match="/">

<html>
<head>
  <title>Mercadillo</title>

  <style>
    body {
      font-family: Arial, sans-serif;
      background-color: #f4f4f4;
      margin: 0;
    }

    h1 {
      text-align: center;
      background: #333;
      color: white;
      padding: 15px;
    }

    .contenedor {
      display: flex;
      flex-wrap: wrap;
      justify-content: center;
    }

    .tarjeta {
      background: white;
      border-radius: 10px;
      padding: 15px;
      margin: 10px;
      width: 220px;
      box-shadow: 0px 2px 6px rgba(0,0,0,0.2);
      text-align: center;
    }

    .tarjeta h2 {
      margin: 10px 0;
    }

    img {
      margin-top: 10px;
      width: 120px;
    }

    /* Responsive */
    @media (max-width: 600px) {
      .tarjeta {
        width: 90%;
      }
    }
  </style>

</head>

<body>

<h1>Catálogo del Mercadillo</h1>

<div class="contenedor">

  <!-- Recorremos cada producto -->
  <xsl:for-each select="inventario/item">

    <!-- Ordenamos por nombre -->
    <xsl:sort select="nombre"/>

    <div class="tarjeta">

      <!-- Nombre -->
      <h2>
        <xsl:value-of select="nombre"/>
      </h2>

      <!-- Datos -->
      <p><b>ID:</b> <xsl:value-of select="id"/></p>
      <p><b>Categoría:</b> <xsl:value-of select="categoria"/></p>
      <p><b>Estado:</b> <xsl:value-of select="estado"/></p>
      <p><b>Propietario:</b> <xsl:value-of select="propietario"/></p>

      <!-- QR dinámico en SVG -->
      <img>
        <xsl:attribute name="src">
          https://api.qrserver.com/v1/create-qr-code/?data=http://nuestraweb.local/item_<xsl:value-of select="id"/>&amp;format=svg
        </xsl:attribute>
      </img>

    </div>

  </xsl:for-each>

</div>

</body>
</html>

</xsl:template>

</xsl:stylesheet>