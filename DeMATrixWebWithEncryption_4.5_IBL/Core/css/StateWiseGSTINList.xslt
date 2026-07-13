<?xml version="1.0" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
  <script>
    function funSetReturnVal(STATE_NAME,STATE_CODE,DP_GSTIN_NO)
    {
    document.getElementById("ddlStateName").value=STATE_NAME;
    document.getElementById("txtStateCode").value =STATE_CODE;
    document.getElementById("txtGSTINNo").value=DP_GSTIN_NO;
    document.getElementById("txtGSTINNo").focus;
    document.getElementById("hdnddlstate").value = document.getElementById("ddlStateName").value;
    }
  </script>
  <font size="1">
    <TABLE border="1" width="100%" >
      <THEAD ALIGN="CENTER" BGCOLOR="SILVER" cellpadding="0" cellspacing="0">
        <TH style="width:65%">State Name</TH>
        <TH style="width:15%">State Code</TH>
        <TH style="width:20%">GSTIN NO.</TH>
      </THEAD>
      <TBODY>
        <xsl:for-each select="NewDataSet/GSTIN_State_Master">
          <tr bgcolor="#aabbcc">
            <xsl:attribute name="onmouseover">
              this.bgColor="#ffffff";
            </xsl:attribute>
            <xsl:attribute name="onmouseout">
              this.bgColor="#aabbcc";
            </xsl:attribute>
            <xsl:attribute name="style">
              cursor:hand
            </xsl:attribute>
            <xsl:attribute name="onclick">
              funSetReturnVal("<xsl:value-of select="STATE_CODE" />","<xsl:value-of select="STATE_CODE"/>","<xsl:value-of select="DP_GSTIN_NO" />")
            </xsl:attribute>
            <xsl:attribute name="ondblclick">
              funSetReturnVal("<xsl:value-of select="STATE_CODE" />","<xsl:value-of select="STATE_CODE"/>","<xsl:value-of select="DP_GSTIN_NO" />")
            </xsl:attribute>
            <font size="2">
              <TD>
                <xsl:value-of select="STATE_NAME" />
               
              </TD>
              <TD>
                <xsl:value-of select="STATE_CODE" />
              </TD>
              <TD>
                <xsl:value-of select="DP_GSTIN_NO" />
              </TD>
            </font>
          </tr>
        </xsl:for-each>
      </TBODY>
    </TABLE>
  </font>
    </xsl:template>
</xsl:stylesheet>
