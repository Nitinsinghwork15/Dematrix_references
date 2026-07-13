<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
	<xsl:template match="/"> 
      <html>
      <script>		
		var lastRowSelected=null;		
		
		function setActionDtls(strTransNo,strACtion,strActionSrNo)
		{
			document.all("txtAction").value = "";
			document.all("txtAction").value = strACtion;
			document.all("hdnActionTaken").value = strACtion; 
			document.all("hdnTransNo").value = strTransNo;
			document.all("cmdAddActionDtls").value = "Update";	
			document.all("cmdAddActionDtls").disabled = false;
			document.all("hdnAddActionValue").value = "Update";								
			document.all("hdnActionSrNo").value = strActionSrNo;	
		}       
		
      </script>
      
      <TABLE  BORDER="1" width="100%"  bordercolor="black" cellspacing="0" >
        
        <tr BGCOLOR="SILVER">
          <td align="center" style="width:10%"><b>Sr No</b></td>
          <td align="left" style="width:70%"><b>Action Taken</b></td>
          <td align="center" style="width:20%"><b>Entry By/On</b></td>          
        </tr>
        
        <xsl:for-each select="NewDataSet/ACTIONDTLS">
          <tr class="XMLgridRow">
          <xsl:attribute name="style">cursor:hand
								</xsl:attribute>
            <xsl:attribute name="onclick">			
				setActionDtls('<xsl:value-of select="AML_TRAN_NO" />','<xsl:value-of select="ACTION_REMARKS" />','<xsl:value-of select="ACTION_SR_NO" />');
				if(lastRowSelected != null)
					lastRowSelected.className="XMLgridRow";
				this.className="XMLgridRow_selected";
				lastRowSelected = this;
            </xsl:attribute>
          
          <td  align="center">
            <xsl:value-of select="STR_NO" />
          </td>
          <td  align="left">
            <xsl:value-of select="ACTION_REMARKS" />
          </td>
          <td  align="left">
           <xsl:choose>
					<xsl:when test="ENTRY_BY[. != '']">
						By:<xsl:value-of select="ENTRY_BY"/>
					</xsl:when>													
				</xsl:choose>
				<xsl:choose>
					<xsl:when test="ENTRY_ON[. != '']">
						On:<xsl:value-of select="ENTRY_ON"/>
					</xsl:when>
			</xsl:choose>
          </td>
            </tr>
        </xsl:for-each>        
        
      </TABLE>
      </html>
    </xsl:template>
</xsl:stylesheet>
