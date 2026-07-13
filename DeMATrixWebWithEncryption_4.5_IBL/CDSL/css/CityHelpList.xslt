<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  <xsl:template match="/">
    <HTML>
      <script>
        var retVal = new Object();

        var lastRowSelected = null;

        function setReturnValue(PIN_CODE,CITY_NAME,DIST_CITY_SEQ_NUM,STATE_ISO_CODE)
        {
        retVal.PINCode = PIN_CODE;
        retVal.CityName  = CITY_NAME ;
        retVal.CitySeqNo  = DIST_CITY_SEQ_NUM ;
        retVal.StateIsoCode  = STATE_ISO_CODE ;
        }

        function window_onunload() {
        if(lastRowSelected != null)
        window.returnValue = retVal;
        else window.returnValue = null;
        return true;
        }
        function Row_ondblclick()
        {
        window_onunload();
        }


      </script>
      <BODY onunload="return window_onunload();">
        <font size="1">
          <TABLE BORDER="1" WIDTH="100%">
            <THEAD ALIGN="CENTER" BGCOLOR="SILVER">
              <TH>ID </TH>
              <TH> PIN CODE </TH>             
              <TH> CITY NAME </TH>
              <TH>CITY SEQ NUM </TH>
              <TH>STATE ISO CODE </TH>
            </THEAD>
            <TBODY>

              <xsl:for-each select="NewDataSet/CITY_MASTER">
                <TR class="XMLgridRow">
                  <xsl:attribute name="onmouseover">
                    //this.bgColor="red";
                  </xsl:attribute>
                  <xsl:attribute name="onmouseout">
                    //this.bgColor="#999900";
                  </xsl:attribute>
                  <xsl:attribute name="style">
                    cursor:hand
                  </xsl:attribute>
                  <xsl:attribute name="onclick">
                    setReturnValue('<xsl:value-of select="PIN_CODE" />','<xsl:value-of select="CITY_NAME" />','<xsl:value-of select="DIST_CITY_SEQ_NUM" />','<xsl:value-of select="STATE_ISO_CODE" />');
                    if(lastRowSelected != null)
                    lastRowSelected.className="XMLgridRow";
                    this.className="XMLgridRow_selected";
                    lastRowSelected = this;
                  </xsl:attribute>
                  <xsl:attribute name="ondblclick">

                    setReturnValue('<xsl:value-of select="PIN_CODE" />','<xsl:value-of select="CITY_NAME" />','<xsl:value-of select="DIST_CITY_SEQ_NUM" />','<xsl:value-of select="STATE_ISO_CODE" />');
                    if(lastRowSelected != null)
                    lastRowSelected.className="XMLgridRow";
                    this.className="XMLgridRow_selected";
                    lastRowSelected = this;
                    window.close();
                  </xsl:attribute>

                  <font size="2">
                    <TD>
                      <xsl:value-of select="ID" />
                    </TD>
                    <TD>
                      <xsl:value-of select="PIN_CODE" />
                    </TD>
                    <TD>
                      <xsl:value-of select="CITY_NAME" />
                    </TD>
                    <TD>
                      <xsl:value-of select="DIST_CITY_SEQ_NUM" />
                    </TD>
                    <TD>
                      <xsl:value-of select="STATE_ISO_CODE" />
                    </TD>
                  </font>
                </TR>
              </xsl:for-each>
            </TBODY>
          </TABLE>
        </font>
      </BODY>
    </HTML>
  </xsl:template>
</xsl:stylesheet>

