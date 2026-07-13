<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl"
>

    <xsl:template match="/">
      <HTML>

        <HEAD>
          <script>
            var retVal = new Object();
            var lastRowSelected = null;
            var CurrUserId = "";
            function window_cancel() {
            lastRowSelected = null;
            window.returnValue =  null;
            return false;
            }
            function setReturnValue(UCC_ID,ClientId,PAN,UCC,LastModified,Status,EntryBy, EntryOn, AuthorisedBy,AuthorisedOn,Holder_Indicator,EXCHANGE_ID,SEGMENT_CODE)
            {
            //alert('setReturnValue');
            //alert(UCC_ID);
            document.all("hdnEntryBy").value = EntryBy;

            document.all("hdnClientId").value = ClientId;
            //document.all("hdnClientName").value = ClientName;

            retVal.UCC_ID = UCC_ID;

            retVal.LastModified = LastModified;
            document.all("htxtSelectedItem").value  = UCC ;
            document.all ("htxtLastModifiedOn").value = LastModified;
            //alert("Status: "+Status);
            document.all ("hdnBoStatus").value =Status;
            //alert("hdnBoStatus: "+document.all ("hdnBoStatus").value);
            var	objModifyButton = document.getElementById('cmdModify');

            if (objModifyButton != null)
            {
            if (Status == 1002 || Status == 1003 || Status == 1010 || Status == 1009 || Status == 1007)

            objModifyButton.disabled = true ;
            else
            objModifyButton.disabled = false;
            }
            //document.getElementById('cmdViewreport').style.display = "none";

            CurrUserId = document.all("hdnCurrentUserId").value;
            if(Status == 1001 || Status == 1006 )
            {
            if(EntryBy == CurrUserId )
            {
            document.all("cmdAuthorise").disabled = true;
            }
            else
            {
            document.all("cmdAuthorise").disabled = false;
            }
            }
            if(Status == 1011)
            {
            if((AuthorisedBy == CurrUserId) || (EntryBy == CurrUserId))
            {
            document.all("cmdAuthorise").disabled = true;
            }
            else
            {
            document.all("cmdAuthorise").disabled = false;
            }
            }


            }
            function window_onunload() {
            //alert(retVal.BankCode+"\n" +retVal.BankName+"\n" +retVal.BranchCode+"\n" +retVal.BranchName+"\n" +retVal.MICR);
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
                <TH> RELEASE </TH>
                <TH> ID </TH>
                <TH> CLIENT ID </TH>
                <TH> PAN </TH>                
                <TH> UCC </TH>
                <TH> Link/DELINK </TH>
                <TH> STATUS CODE </TH>
		<TH> HOLDER INDICATOR </TH>
                <TH> EXCHANGE CODE </TH>
                <TH> SEGMENT CODE </TH>
                <TH>ENTRY BY / ON </TH>
                <TH>AUTHORISED BY / ON </TH>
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
                      '<xsl:value-of select="UNIQUE_CLIENT_CODE" />',
                      '<xsl:value-of select="LAST_MODIFIED_ON" />',
                      '<xsl:value-of select="BO_STATUS" />',
                      '<xsl:value-of select="Entry_by" />',
                      '<xsl:value-of select="Entry_on" />',
                      '<xsl:value-of select="AUTHORISED_BY" />',
                      '<xsl:value-of select="AUTHORISED_ON" />'
                      );
                      if(lastRowSelected != null)
                      lastRowSelected.className="XMLgridRow";

                      this.className="XMLgridRow_selected";
                      lastRowSelected = this;
                    </xsl:attribute>
                    <xsl:attribute name="ondblclick">

                      setReturnValue(
                      '<xsl:value-of select="UCC_ID" />',
                      '<xsl:value-of select="CLIENT_ID" />',
                      '<xsl:value-of select="PAN" />',
                      '<xsl:value-of select="UNIQUE_CLIENT_CODE" />',
                      '<xsl:value-of select="LAST_MODIFIED_ON" />',
                      '<xsl:value-of select="BO_STATUS" />',
                      '<xsl:value-of select="Entry_by" />',
                      '<xsl:value-of select="Entry_on" />',
                      '<xsl:value-of select="AUTHORISED_BY" />',
                      '<xsl:value-of select="AUTHORISED_ON" />'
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
                        <!-- 
<xsl:if test="STATUS_CODE[. = 1001 -o . = 1008 -o .= 1006 ]" >
-->
                        <xsl:if test="(not(Entry_by = CURRENT_USER) and not(AUTHORISED_BY = CURRENT_USER))  and (BO_STATUS = 1001 or BO_STATUS = 1006 or BO_STATUS = 1008 or BO_STATUS = 1011)" >
                          <input type="checkBox" >
                            <xsl:attribute name="id">
                              chkStatus<xsl:value-of select="UNIQUE_CLIENT_CODE" />
                            </xsl:attribute>
                            <xsl:attribute name="name">chkStatus</xsl:attribute>
                            <xsl:attribute name="value">
                              <xsl:value-of select="UNIQUE_CLIENT_CODE" />
                            </xsl:attribute>
                          </input>
                        </xsl:if>

                      </TD>

                      <TD>
                        <xsl:value-of select="ID" />
                      </TD>
                      <TD>
                        <xsl:value-of select="CLIENT_ID" />
                      </TD>
                      <TD>
                        <xsl:value-of select="PAN" />
                      </TD>                      
                      <TD>
                        <xsl:value-of select="UNIQUE_CLIENT_CODE" />
                      </TD>
                      <TD>
                        <xsl:value-of select="Link_Delink_Indicator" />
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
                            REJECTED AT BO
                          </xsl:when>

                          <xsl:when test="BO_STATUS[. = 1011]">
                            PENDING FOR DOUBLE AUTHORISATION
                          </xsl:when>

                        </xsl:choose>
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
                        <xsl:value-of select="Entry_by" />
                        <BR>
                          <xsl:value-of select="Entry_on" />
                        </BR>
                      </TD>
                      <TD>
                        <xsl:value-of select="AUTHORISED_BY" />
                        <BR>
                          <xsl:value-of select="AUTHORISED_ON" />
                        </BR>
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
