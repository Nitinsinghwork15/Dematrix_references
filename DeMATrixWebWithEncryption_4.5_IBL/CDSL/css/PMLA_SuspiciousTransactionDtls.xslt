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
		  <td align="center"></td>
		  <td align="center"><b>Annx</b></td>
		  <td align="center"><b>Tran Id</b></td>
      <td align="center"><b>Client Id</b></td>
      <td align="center"><b>First Holder Name </b></td>
      <!--Mayur D.|PMLA|29092025|-->
      <td align="center"><b>Remarks</b></td>
      <td align="center"><b>Status</b></td>
      <!--Mayur D.|PMLA|29092025|end|-->
      <td align="center"><b>ISIN / TYPE</b></td>
      <td align="center"><b>Company Name / Description  </b></td>
      <td align="center"><b>Quantity / Count</b></td>
      <td align="center"><b>Valuation</b></td>
                
        </tr>
        
        <xsl:for-each select="NewDataSet/TRANSDTLS">        
          <tr  class="XMLgridRow" >
          <xsl:attribute name="style">cursor:hand</xsl:attribute>
          <xsl:attribute name="title"><xsl:value-of select="ALERT_DESCRIPTION" /></xsl:attribute> 
          <xsl:attribute name="onclick">
			if(lastRowSelected != null)
					lastRowSelected.className="XMLgridRow";
				this.className="XMLgridRow_selected";
				lastRowSelected = this;
          </xsl:attribute>
           <TD align="center"> 
				<INPUT TYPE="checkbox">
					<xsl:attribute name="ID">chkSend<xsl:value-of select="ID" /></xsl:attribute>
					<xsl:attribute name="name">chkSend</xsl:attribute>										
					<xsl:attribute name="VALUE"><xsl:value-of select="TRAN_ID" />~<xsl:value-of select="AML_TRAN_NO" /></xsl:attribute>
					<xsl:attribute name="onclick">chkSnd(this.checked,this);	</xsl:attribute>
				</INPUT>
			</TD>
			<td align="center">
            <xsl:value-of select="RECORD_TYPE" />
          </td>
		  <td align="center">
            <xsl:value-of select="TRAN_ID" />
          </td>
          <td align="center">
            <xsl:value-of select="CLIENT_ID" />
          </td>          
          <td>
            <xsl:value-of select="FIRST_HOLDER_NAME" />
          </td>
            <!--Mayur D.|PMLA|29092025|-->
            <td align="center">
              <xsl:value-of select="ALERT_DESCRIPTION" />
            </td>
            <td align="center">
              <xsl:value-of select="DESCRIPTION" />
            </td>
            <!--Mayur D.|PMLA|29092025|end|-->
          <td align="center">
            <xsl:value-of select="ISIN" />
          </td>
          <td>
            <xsl:value-of select="FIRST_NAME" />
          </td>
          
          <td align="right">
            <xsl:value-of select="QUANTITY" />
          </td>
          <td align="right">
            <xsl:value-of select="VALUATION" />
          </td>  
           </tr>
        </xsl:for-each>
        
        
      </TABLE>
      </html>
    </xsl:template>
</xsl:stylesheet>
