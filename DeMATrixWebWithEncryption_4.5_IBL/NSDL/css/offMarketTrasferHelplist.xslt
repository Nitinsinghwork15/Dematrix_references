<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  <xsl:template match="/">
    <script>
      var retVal = new Object();
      var lastRowSelected = null;
      var CurrUserId="";

      function window_cancel() {
      lastRowSelected = null;
      window.returnValue = null;
      return false;
      }

      function setReturnInstReasonValue(RelationshipCode,RelationshipDescription)
      {
      retVal.sRelationshipCode = RelationshipCode;
      retVal.sRelationshipDescription = RelationshipDescription;
      }

      function window_onunload()
      {
      if(lastRowSelected != null)
      window.returnValue = retVal;
      else window.returnValue = null;
      return true;
      }

      function Row_ondblclick()
      {
      window_onunload();
      window.close();
      }

    </script>
    <font size="1">
      <table BORDER="1" bordercolor="white" width="100%" size="0" cellspacing="0">
        <tbody>
          <THEAD ALIGN="CENTER" BGCOLOR="SILVER">
            <th>Relationship Code</th>
            <th>Relationship Description</th>
          </THEAD>
          <xsl:for-each select="NewDataSet/tblOffMarketTransfer">
            <tr align="left" class="XMLgridRow">
              <xsl:attribute name="style">
                cursor:hand
              </xsl:attribute>
              <xsl:attribute name="onclick">
                setReturnInstReasonValue("<xsl:value-of  select="Relationship_Code"/>","<xsl:value-of select="Relationship_Description"/>");
                if(lastRowSelected != null)
                lastRowSelected.className="XMLgridRow";
                this.className="XMLgridRow_selected";
                lastRowSelected = this;
              </xsl:attribute>
              <xsl:attribute name="ondblclick">
                setReturnInstReasonValue("<xsl:value-of select="Relationship_Code"/>","<xsl:value-of select="Relationship_Description"/>");
                if(lastRowSelected != null)
                lastRowSelected.className="XMLgridRow";
                this.className="XMLgridRow_selected";
                lastRowSelected = this;
                Row_ondblclick();
              </xsl:attribute>
              <TD align="CENTER">
                <xsl:value-of select="Relationship_Code" />
              </TD>
              <TD align="CENTER">
                <xsl:value-of select="Relationship_Description" />
              </TD>
              </tr>
          </xsl:for-each>
          <tr><td style="height:20px"></td>
				</tr>
          <TR>
            <TD align="center">
              <input type="button" value="   OK    " class="inputButton" onclick="window_onunload();window.close()"/>
              <input type="button" value=" Cancel  " class="inputButton" onclick="window_cancel();window.close()" />
            </TD>
          </TR>
        </tbody>
      </table>
    </font>
  </xsl:template>
</xsl:stylesheet>
