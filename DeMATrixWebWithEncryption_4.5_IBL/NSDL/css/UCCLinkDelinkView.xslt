<?xml version="1.0" ?>
<xsl:stylesheet  xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <!--<xsl:output method="xml" indent="yes"/>-->

    <xsl:template match="/">
      <HTML>

        <HEAD>
          <script>
            var retVal = new Object();
            var lastRowSelected = null;

            function window_cancel() {
            lastRowSelected = null;
            window.returnValue =  null;
            return false;
            }
            function setReturnValue(UCC_ID,CLIENT_ID,PAN,CM_ID,LAST_MODIFIED_ON,Status,UNIQUE_CLIENT_CODE,Holder_Indicator,EXCHANGE_ID,SEGMENT_CODE)
            {

            //alert('setReturnValue');
            retVal.UCC_ID = UCC_ID;

            retVal.LastModified = LAST_MODIFIED_ON;
            document.all("htxtSelectedItem").value  = UNIQUE_CLIENT_CODE ;
            document.all("hdnClientId").value  = CLIENT_ID ;
            document.all ("htxtLastModifiedOn").value = LAST_MODIFIED_ON;
            document.all("hdnBoStatus").value = Status;
            var	objModifyButton = document.getElementById('cmdModify');

            try
            {
            if (objModifyButton != null)
            {

            if (Status == 1002  || Status == 1013 || Status == 1004 || Status == 1010 || Status == 1009 || Status == 1007)

            objModifyButton.disabled = true ;
            else
            objModifyButton.disabled = false;
            }
            if(Benf_Status==5 || Benf_Status==10)
            objModifyButton.disabled = true ;

            if(Client_Id.length !=0)
            {
            document.getElementById('cmdViewreport').style.display = "inline";
            }
            else
            {
            document.getElementById('cmdViewreport').style.display = "none";
            }

            }
            catch(e)
            {
            }
            }
            function window_onunload() {
            if(lastRowSelected != null)
            window.returnValue = retVal;
            else window.returnValue = null;
            return true;
            }
            function Row_ondblclick()
            {
            window_onunload()
            }
          </script>
        </HEAD>

        <BODY onunload="return window_onunload();">
          <font size="1">
            <TABLE BORDER="1" WIDTH="100%">
              <THEAD ALIGN="CENTER" BGCOLOR="SILVER">
                <TH> ID </TH>
                <TH> CLIENT ID </TH>
                <TH> UNIQUE CLIENT CODE </TH>
                <TH> CM ID </TH>
                <TH> TM CODE </TH>
                <TH> STATUS CODE </TH>
                <TH> PAN </TH>
                <TH> HOLDER INDICATOR </TH>
                <TH> EXCHANGE CODE </TH>
                <TH> SEGMENT CODE </TH>
                <TH>ENTRY BY / ON</TH>
                <TH>AUTHO BY / ON</TH>
              </THEAD>
              <TBODY>

                <xsl:for-each select="NewDataSet/UCC_Details">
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
                      setReturnValue(
                      '<xsl:value-of select="UCC_ID" />',
                      '<xsl:value-of select="CLIENT_ID" />',
                      '<xsl:value-of select="PAN" />',
                      '<xsl:value-of select="CM_ID" />',
                      '<xsl:value-of select="LAST_MODIFIED_ON" />',
                      '<xsl:value-of select="BO_STATUS" />',
                      '<xsl:value-of select="UNIQUE_CLIENT_CODE" />'
                      );
                      if(lastRowSelected != null)
                      lastRowSelected.className="XMLgridRow";



                      this.className="XMLgridRow_selected";
                      lastRowSelected = this;
                    </xsl:attribute>
                    <xsl:attribute name="ondblclick">
                      setReturnValue(
                      '<xsl:value-of select="ID" />',
                      '<xsl:value-of select="CLIENT_ID" />',
                      '<xsl:value-of select="UNIQUE_CLIENT_CODE" />',
                      '<xsl:value-of select="CM_ID" />',
                      '<xsl:value-of select="LAST_MODIFIED_ON" />',
                      '<xsl:value-of select="BO_STATUS" />',
                      '<xsl:value-of select="UNIQUE_CLIENT_CODE" />'
                      );
                      if(lastRowSelected != null)
                      lastRowSelected.className="XMLgridRow";
                      /*
                      objModifyButton = getElementById('cmdModify')
                      if (objModifyButton!=null)
                      objModifyButton.disabled = false ;
                      */

                      this.className="XMLgridRow_selected";
                      lastRowSelected = this;
                      window.close();
                    </xsl:attribute>
                    <font size="2">
                      <TD>
                        <xsl:value-of select="ID" />
                      </TD>
                      <TD>
                        <xsl:value-of select="CLIENT_ID" />
                      </TD>
                      <TD>
                        <xsl:value-of select="UNIQUE_CLIENT_CODE" />
                      </TD>
                      <TD>
                        <xsl:value-of select="CM_ID" />
                      </TD>
                      <TD>
                        <xsl:value-of select="TM_CODE" />
                      </TD>
                      <TD>
                        <xsl:choose>
                          <xsl:when test="BO_STATUS[. = 1000]">
                            REGISTERED AT BO
                          </xsl:when>

                          <xsl:when test="BO_STATUS[. = 1001]">
                            CAPTURED AT BO
                          </xsl:when>

                          <xsl:when test="BO_STATUS[. = 1002]">
                            RELEASED AT BO
                          </xsl:when>

                          <xsl:when test="BO_STATUS[. = 1003]">
                            CANCELLED AT BO
                          </xsl:when>

                          <xsl:when test="BO_STATUS[. = 1004]">
                            EXPORTED TO DPM
                          </xsl:when>

                          <xsl:when test="BO_STATUS[. = 1005]">
                            EXPORTED TO HO
                          </xsl:when>

                          <xsl:when test="BO_STATUS[. = 1006]">
                            REJECTED BY DPM IMPORT
                          </xsl:when>

                          <xsl:when test="BO_STATUS[. = 1007]">
                            CAPTURED AT DPM
                          </xsl:when>
                          <xsl:when test="BO_STATUS[. = 1008]">
                            MODIFIED
                          </xsl:when>

                          <xsl:when test="BO_STATUS[. = 1009]">
                            MODIFICATION RELEASED
                          </xsl:when>

                          <xsl:when test="BO_STATUS[. = 1010]">
                            MODIFIED AND EXPORTED TO DPM
                          </xsl:when>

                          <xsl:when test="BO_STATUS[. = 1013]">
                            REJECTED AT BO
                          </xsl:when>

                          <xsl:when test="STATUS_CODE[. = 1011]">
                            PENDING FOR DOUBLE AUTHORISATION
                          </xsl:when>

                        </xsl:choose>
                      </TD>
            
                      <TD>
                        <xsl:value-of select="PAN" />
                      </TD>
                      <TD ALIGN="CENTER">
                        <xsl:value-of select="Holder_Indicator" />
                      </TD>
                      <TD ALIGN="CENTER">
                        <xsl:value-of select="EXCHANGE_ID" />
                      </TD>
                      <TD ALIGN="CENTER">
                        <xsl:value-of select="SEGMENT_CODE" />
                      </TD>
                      <TD>
                        <xsl:value-of select="Entry_by" /> &#160;  <xsl:value-of select="Entry_on" />
                      </TD>
                      <TD>
                        <xsl:value-of select="AUTHORISED_BY" /> &#160; <xsl:value-of select="AUTHORISED_ON" />
                      </TD>

                      <!--/TD-->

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
