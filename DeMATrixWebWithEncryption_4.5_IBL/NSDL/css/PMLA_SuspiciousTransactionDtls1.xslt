<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  <xsl:template match="/">
    <html>
      <script>

        var RlsCount = 0 ;
        var RecordCount =0;
        var retVal = new Object();
        var lastRowSelected = null;

        function chkSnd(flag,ctrl)
        {
        var strCtrl = ctrl.id;
        var strControl = document.all("hdnLastSelection").value;

        if(flag==true)
        {
        RlsCount = RlsCount + 1;
        document.all("hdnLastSelection").value = strCtrl;
        if(RlsCount > 1)
        {
        //document.all(strControl).checked = false;
        }
        }
        else
        {
        RlsCount = RlsCount - 1;
        document.all("hdnLastSelection").value = "";
        }

        }
      </script>

      <TABLE BORDER="1" width="100%"  bordercolor="black" cellspacing="0" >

        <tr BGCOLOR="SILVER" >
          <!--<td align="center"></td>-->
          <td align="center">
            <b>CLIENT ID</b>
          </td>
          
          <!--<td align="center">
            <b>ALTERNATE_SECOND_HOLDER_EMAIL </b>
          </td>
          <td align="center">
            <b>ALTERNATE_THIRD_HOLDER_EMAIL</b>
          </td>-->

          <td align="center">
            <b>FIRST HOLDER NAME</b>
          </td>
          
          <td align="center">
            <b>SECOND HOLDER NAME </b>
          </td>
          <td align="center">
            <b>THIRD HOLDER NAME</b>
          </td>
          <!-- <td align="center">
            <b>FIRST_HOLDER_AADHAAR</b>
          </td>-->
          

          <td align="center">
            <b>FIRST HOLDER PAN</b>
          </td>

          <td align="center">
            <b>SECOND HOLDER PAN</b>
          </td>


          <td align="center">
            <b>THIRD HOLDER PAN</b>
          </td>
          <td align="center">
            <b>FIRST HOLDER MOBILENO</b>
          </td>


          <td align="center">
            <b>SECOND HOLDER MOBILENO</b>
          </td>

          <td align="center">
            <b>THIRD HOLDER MOBILENO</b>
          </td>


          <td align="center">
            <b>FIRST HOLDER EMAIL</b>
          </td>

          <td align="center">
            <b>SECOND HOLDER EMAIL</b>
          </td>
          <td align="center">
            <b>THIRD HOLDER EMAIL</b>
          </td>
          
          <td align="center">
            <b>BANK ACCT NO</b>
          </td>

          <td align="center">
            <b>CHARGE BANK ACCT NO</b>
          </td>

          <!--<td align="center">
            <b>count</b>
          </td>-->
          
        </tr>

        <xsl:for-each select="NewDataSet/TRANSDTLS">
          <tr  class="XMLgridRow" >
            <!--<xsl:attribute name="style">cursor:hand</xsl:attribute>
            <xsl:attribute name="title">
              -->
          <!--<xsl:value-of select="ALERT_DESCRIPTION" />--><!--
              
            </xsl:attribute>
            <xsl:attribute name="onclick">
              if(lastRowSelected != null)
              lastRowSelected.className="XMLgridRow";
              this.className="XMLgridRow_selected";
              lastRowSelected = this;
            </xsl:attribute>-->
            <!--<TD align="center">-->
              <!--<INPUT TYPE="checkbox">
                <xsl:attribute name="ID">
                  chkSend<xsl:value-of select="ID" />
                </xsl:attribute>
                <xsl:attribute name="name">chkSend</xsl:attribute>
                <xsl:attribute name="VALUE">
                  <xsl:value-of select="ACCT_ID" />
                </xsl:attribute>
                <xsl:attribute name="onclick">chkSnd(this.checked,this);	</xsl:attribute>
              </INPUT>-->
            <!--</TD>-->
            <td align="center">
              <xsl:value-of select="CLIENT_ID" />
            </td>
            
            <!--<td align="center">
              <xsl:value-of select="ALTERNATE_SECOND_HOLDER_EMAIL" />
            </td>
            <td>
              <xsl:value-of select="ALTERNATE_THIRD_HOLDER_EMAIL" />
            </td>-->

            

            <td align="center">
              <xsl:value-of select="FIRST_HOLDER_NAME" />
            </td>
            <td align="center">
              <xsl:value-of select="SECOND_HOLDER_NAME" />
            </td>
            <td>
              <xsl:value-of select="THIRD_HOLDER_NAME" />
            </td>

            <!--<td align="right">
              <xsl:value-of select="FIRST_HOLDER_AADHAAR" />
            </td>-->
            
            <td align="center">
              <xsl:value-of select="FIRST_HOLDER_PAN" />
            </td>

            <td align="center">
              <xsl:value-of select="SECOND_HOLDER_PAN" />
            </td>

            <td align="center">
              <xsl:value-of select="THIRD_HOLDER_PAN" />
            </td>
            <td align="right">
              <xsl:value-of select="FIRST_HOLDER_MOBILENO" />
            </td>

            <td align="center">
              <xsl:value-of select="SECOND_HOLDER_MOBILENO" />
            </td>


            <td align="center">
              <xsl:value-of select="THIRD_HOLDER_MOBILENO" />
            </td>

            <td align="center">
              <xsl:value-of select="FIRST_HOLDER_EMAIL" />
            </td>
            <td align="center">
              <xsl:value-of select="SECOND_HOLDER_EMAIL" />
            </td>
            <td align="center">
              <xsl:value-of select="THIRD_HOLDER_EMAIL" />
            </td>
            <td align="center">
              <xsl:value-of select="BANK_ACCT_NO" />
            </td>

            <td align="center">
              <xsl:value-of select="CHARGE_BANK_ACCT_NO" />
            </td>
            
            <!--<td align="center"> 
              <xsl:value-of select="cnt" />
            </td>-->

          </tr>
        </xsl:for-each>


      </TABLE>
    </html>
  </xsl:template>
</xsl:stylesheet>
