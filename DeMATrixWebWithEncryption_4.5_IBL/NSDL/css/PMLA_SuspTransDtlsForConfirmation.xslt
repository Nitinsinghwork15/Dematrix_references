<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
	<xsl:template match="/"> 
      <html>
      <script>
		
		var lastRowSelected=null;		
		var RlsCount = 0 ;
		var RecordCount =0;
		var retVal = new Object();
		var GroundsOfSuspicious="";
		
		function chkSnd(flag,strStatus,strTransNo,strCode,strDesc)
		{
			document.all("hdnStatus").value  = strStatus;
			document.all("hdnTransNo").value = strTransNo;
			document.getElementById("hdnRejectionReasonCode").value = strCode;

			if(strDesc=="")
			{
				document.all("divRejectionReason").style.display = "none";
			}
			else
			{
				document.all("divRejectionReason").style.display = "inline";
			}
			
			if(flag==true)
			{
				RlsCount = RlsCount + 1;
				document.all("cmdSetRejectionReason").style.display = "inline";
				document.all("lblRejectionReason").innerHTML=strDesc;
			}
			else
			{
				RlsCount = RlsCount - 1;
				document.all("cmdAdd").style.display = "none";
				document.all("cmdAddActionDtls").style.display = "none";
				document.all("cmdSetRejectionReason").style.display = "none";
				document.all("txtAction").readonly = true;
				document.all("txtGroundsOfSuspicious").readonly = true;			
			}
			
			
			
		}
		function SetValue(GroundsOfSuspicious)
		{
			document.all("txtGroundsOfSuspicious").value=GroundsOfSuspicious;
		}          
		
      </script>
      
      <TABLE  BORDER="1" width="100%"  bordercolor="black" cellspacing="0" >
        
        <tr BGCOLOR="SILVER">                  
          <td align="center"></td>  
          <td align="center"><b>Trans Id</b></td>          
          <td align="center"><b>Trans No</b></td>    
          <td align="center"><b>Client Id</b></td>
          <td align="center"><b>ISIN</b></td>
          <td align="center"><b>Company Name</b></td>          
          <td align="center"><b>Quantity</b></td>
          <td align="center"><b>Valuation</b></td>       
          <td align="center"><b>CM ID</b></td>       
          <td align="center"><b>CCID</b></td>       
          <td align="center"><b>Exec Date</b></td>
          <td align="center"><b>Market Type</b></td>
          <td align="center"><b>Settlement Date</b></td>
          <td align="center"><b>Status</b></td>
          <td align="center"><b>Entry By/On</b></td>
        </tr>
        
        <xsl:for-each select="NewDataSet/TRANSDTLS">
          <tr class="XMLgridRow">
          <xsl:attribute name="onload">cursor:hand          
        
			</xsl:attribute>
            <xsl:attribute name="ondblclick">				
				
            </xsl:attribute>
            <xsl:attribute name="onclick">	
				if(lastRowSelected != null)
					lastRowSelected.className="XMLgridRow";
				this.className="XMLgridRow_selected";
				lastRowSelected = this;	
				
            </xsl:attribute>
             <TD align="center"> 
				<INPUT TYPE="checkbox" ID="chksend">														
					<xsl:attribute name="name">chksend</xsl:attribute>										
					<xsl:attribute name="VALUE"><xsl:value-of select="TRAN_ID" />~<xsl:value-of select="AML_TRAN_NO" /></xsl:attribute>
					<xsl:attribute name="onclick">SetValue('<xsl:value-of select="ALERT_DESCRIPTION" />');	chkSnd(this.checked,'<xsl:value-of select="STATUS" />','<xsl:value-of select="AML_TRAN_NO" />', '<xsl:value-of select="REASON_CODE" />', '<xsl:value-of select="REASON_CODE_DESC" />');	</xsl:attribute>
				</INPUT>
			</TD>
            <td align="center">
			  <xsl:value-of select="TRAN_ID" />
			</td>  
			 <td align="center">
			  <xsl:value-of select="DM_ORDER_NO" />
			</td>        
          <td align="center">
            <xsl:value-of select="CLIENT_ID" />
          </td>         
          <td align="center">
            <xsl:value-of select="ISIN" />
          </td>
           <td align="center">
            <xsl:value-of select="COMPANY_NAME" />
          </td>
          <td align="right">
            <xsl:value-of select="QUANTITY" />
          </td>
          <td align="right">
            <xsl:value-of select="VALUATION" />
          </td>          
           <td align="right">
            <xsl:value-of select="CM_ID" />
          </td> 
           <td align="right">
            <xsl:value-of select="CC_ID" />
          </td> 
          <td align="center">           
            <xsl:value-of select="EXECUTION_DATE" />            
          </td>
          <td align="center">
            <xsl:value-of select="MARKET_TYPE" />
          </td>
          <td align="center">
            <xsl:value-of select="SETTLEMENT_DATE" />
          </td>
          <td align="center">
            <xsl:choose>
				<xsl:when test="STATUS[. = 1001]">
					Pending 
				</xsl:when>
				<xsl:when test="STATUS[. = 1002]">
					Confirmed
				</xsl:when>
				<xsl:when test="STATUS[. = 1003]">
					Canceled
				</xsl:when>
				<xsl:when test="STATUS[. = 1004]">
					Exported
				</xsl:when>
			</xsl:choose>
          </td>
          <td align="left">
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
