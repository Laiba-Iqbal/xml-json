<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
        <html>
            <head>
                <title>xsl session</title>
                <style type="text/css">
                    table {
                        width: 800px;
                        border: solid 1px black;
                        border-collapse: collapse;
                    }
                    td {
                        background-color: lightgray;
                        border: solid 1px black;
                        padding: 5px;
                    }
                    th {
                        border: solid 1px black;
                        background-color: darkgray;
                        padding: 5px;
                        text-align: left; 
            
                    }
                </style>
            </head>
            <body>
                <table>
                    <tr>
                        <th>id</th>
                        <th>fname</th>
                        <th>class</th>
                        <th>city</th>
                    </tr>
                    <xsl:for-each select="dataset/std1">
                        <tr>
                            <td><xsl:value-of select="@id"/></td>
                            <td><xsl:value-of select="fname"/></td>
                            <td><xsl:value-of select="class"/></td>
                            <td><xsl:value-of select="city"/></td>
                        </tr>
                    </xsl:for-each>
                </table>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>