<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  <xsl:template match="/">
    <HTML>
      <HEAD>
        <script>
          function window_onunload() {
          if(lastRowSelected != null)
          window.returnValue = retVal;
          else window.returnValue = null;
          return true;
          }
        </script>
      </HEAD>

      <BODY>
        <font size="1">
          <TABLE BORDER="1" WIDTH="100%">
            <THEAD ALIGN="CENTER" BGCOLOR="SILVER">
              <TH> DP ID </TH>
              <TH> DP NAME </TH>
              <TH> CLIENT ID </TH>
              <TH> FIRST HOLDER NAME </TH>
              <TH> FIRST HOLDER PAN </TH>
              <TH> ACCOUNT STATUS </TH>
              <TH> OTHER DEPOSITORY ACCOUNT</TH>
              <TH>BSDA FLAG </TH>
              <TH>REMOVED REASON </TH>
              <TH>VALUE OF HOLDING </TH>
              <TH>FIRST HOLDER MOBILENO </TH>
              <TH>FIRST HOLDER SMS FLAG</TH>
              <th>REPORT AS ON</th>
            </THEAD>
            <tbody>
              <xsl:for-each select="NewDataSet/BSDA_ELIGIBILITY1">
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
                  <font size="2">
                    <TD>
                      <xsl:value-of select="DP_ID" />
                    </TD>
                    <TD>
                      <xsl:value-of select="DP_NAME" />
                    </TD>
                    <TD>
                      <xsl:value-of select="CLIENT_ID" />
                    </TD>
                    <TD>
                      <xsl:value-of select="FIRST_HOLDER_NAME" />
                    </TD>
                    <TD>
                      <xsl:value-of select="FIRST_HOLDER_PAN" />
                    </TD>
                    <TD>
                      <xsl:value-of select="ACCOUNT_STATUS" />
                    </TD>
                    <TD>
                      <xsl:value-of select="OTHER_DEPOSITORY_ACCOUNT" />
                    </TD>
                    <TD>
                      <xsl:value-of select="BSDA_FLAG" />
                    </TD>
                    <TD>
                      <xsl:value-of select="DESCRIPTION" />
                    </TD>
                    <TD>
                      <xsl:value-of select="VALUE_OF_HOLDING" />
                    </TD>
                    <TD>
                      <xsl:value-of select="FIRST_HOLDER_MOBILENO" />
                    </TD>
                    <TD>
                      <xsl:value-of select="FIRST_HOLDER_SMS_FLAG" />
                    </TD>
                    <TD>
                      <xsl:value-of select="REPORT_AS_ON" />
                    </TD>
                  </font>
                </TR>
              </xsl:for-each>
            </tbody>
          </TABLE>
        </font>
      </BODY>
    </HTML>
  </xsl:template>
</xsl:stylesheet>
