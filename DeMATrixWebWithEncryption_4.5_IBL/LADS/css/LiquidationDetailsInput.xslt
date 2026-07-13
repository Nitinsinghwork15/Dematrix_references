<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script>
var RlsCount = 0 ;
var RecordCount =0;
var lastRowSelected = null; 
var drn="";
var User_ID="";					
function setReturnValue()
{
		
}


			
</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH></TH>
<TH></TH>
</TR>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/LIQUIDATION">
<TR bgcolor="#aabbcc" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
</xsl:attribute>
<TR bgcolor="#aabbcc">	<TD>LAS Account No</TD><TD ><xsl:value-of select="LADS_ACCT_ID" /></TD><TD>OD Account No.</TD><TD><xsl:value-of select="OD_Bank_Ac_no" /></TD> </TR>
<TR bgcolor="#aabbcc">	<TD>LAS Account Name</TD><TD ><xsl:value-of select="ACCT_NAME" /></TD><TD>First Holder Name</TD><TD><xsl:value-of select="FIRST_HOLDER_NAME" /></TD></TR>
<TR bgcolor="#aabbcc">	<TD>Client Requested OD (Rs.)</TD>
						<TD align="right">
							<xsl:if test="OD_Request !=''">
								<xsl:value-of select="format-number(OD_Request,'0.00')" />
							</xsl:if>
							<xsl:if test="OD_Request =''">
								<xsl:value-of select="OD_Request" />
							</xsl:if>
						</TD>
						<TD>Branch Proposed Interest Rate (%)</TD>
						<TD>
							<xsl:if test="Branch_Proposed_Interest !=''">
								<xsl:value-of select="format-number(Branch_Proposed_Interest,'0.00')" />
							</xsl:if>
							<xsl:if test="Branch_Proposed_Interest =''">
								<xsl:value-of select="Branch_Proposed_Interest" />
							</xsl:if>
						</TD></TR>
<TR bgcolor="#aabbcc">	<TD>Branch Proposed OD Limit (Rs.)</TD>
						<TD align="right">
							<xsl:if test="Branch_Proposed_OD !=''">
								<xsl:value-of select="format-number(Branch_Proposed_OD,'0.00')" />
							</xsl:if>
							<xsl:if test="Branch_Proposed_OD =''">
								<xsl:value-of select="Branch_Proposed_OD" />
							</xsl:if>
						</TD><TD>HO Sanctioned Interest Rate (%)</TD>
						<TD>
							<xsl:if test="HO_Sanctioned_Interest !=''">
								<xsl:value-of select="format-number(HO_Sanctioned_Interest,'0.00')" />
							</xsl:if>
							<xsl:if test="HO_Sanctioned_Interest =''">
								<xsl:value-of select="HO_Sanctioned_Interest" />
							</xsl:if>
						</TD></TR>
<TR bgcolor="#aabbcc">	<TD>HO Sanctioned OD (Rs.)</TD>
						<TD align="right">
							<xsl:if test="HO_Sanctioned_OD !=''">
								<xsl:value-of select="format-number(HO_Sanctioned_OD,'0.00')" />
							</xsl:if>
							<xsl:if test="HO_Sanctioned_OD =''">
								<xsl:value-of select="HO_Sanctioned_OD" />
							</xsl:if>
						</TD><TD>OD Limit Date</TD><TD><xsl:value-of select="HO_SANCTIONED_LIMIT_DATE1" /></TD></TR>
<TR bgcolor="#aabbcc">	<TD height="10px"></TD><TD></TD><TD></TD><TD></TD></TR>
<TR bgcolor="#aabbcc">	<TD>Branch Authorised DP (Rs.)</TD>
						<TD align="right">
							<xsl:if test="BRANCH_AUTHO_DP !=''">
								<xsl:value-of select="format-number(BRANCH_AUTHO_DP,'0.00')" />
							</xsl:if>
							<xsl:if test="BRANCH_AUTHO_DP =''">
								<xsl:value-of select="BRANCH_AUTHO_DP" />
							</xsl:if>
						</TD><TD>Branch Unauthorised DP</TD>
						<TD>
							<xsl:if test="BRANCH_UNAUTHO_DP !=''">
								<xsl:value-of select="format-number(BRANCH_UNAUTHO_DP,'0.00')" />
							</xsl:if>
							<xsl:if test="BRANCH_UNAUTHO_DP =''">
								<xsl:value-of select="BRANCH_UNAUTHO_DP" />
							</xsl:if>
						</TD></TR>
<!--<TR bgcolor="#aabbcc">	<TD>HO Authorised DP (Rs.)</TD><TD>hard 0</TD><TD></TD><TD></TD></TR>-->
<TR bgcolor="#aabbcc">	<TD>DP Permitted (Rs.)</TD>
						<TD align="right">
							<xsl:if test="CURRENT_LIMIT !=''">
								<xsl:value-of select="format-number(CURRENT_LIMIT,'0.00')" />
							</xsl:if>
							<xsl:if test="CURRENT_LIMIT =''">
								<xsl:value-of select="CURRENT_LIMIT" />
							</xsl:if>
						</TD><TD>Amount Drawn</TD>
						<TD><span id="OUTSTANDINGAMT">
							<xsl:if test="OUTSTANDING_AMT1 !=''">
								<xsl:value-of select="format-number(OUTSTANDING_AMT1,'0.00')" />
							</xsl:if>
							<xsl:if test="OUTSTANDING_AMT1 =''">
								<xsl:value-of select="OUTSTANDING_AMT1" />
							</xsl:if>
						</span></TD></TR>
<TR bgcolor="#aabbcc">	<TD>Current Folio DP (Rs.)</TD>
						<TD align="right"><span id="CURRENTLIMIT">
							<xsl:if test="CURRENT_LIMIT1 !=''">
								<xsl:value-of select="format-number(CURRENT_LIMIT1,'0.00')" />
							</xsl:if>
							<xsl:if test="CURRENT_LIMIT1 =''">
								<xsl:value-of select="CURRENT_LIMIT1" />
							</xsl:if>
						</span></TD><TD>Loan Liquidated (Rs.)</TD>
						<TD>
							<xsl:if test="LOAN_LIQUIDATED_DP !=''">
								<xsl:value-of select="format-number(LOAN_LIQUIDATED_DP,'0.00')" />
							</xsl:if>
							<xsl:if test="LOAN_LIQUIDATED_DP =''">
								<xsl:value-of select="LOAN_LIQUIDATED_DP" />
							</xsl:if>						
						</TD></TR>
</TR>
</xsl:for-each>
<TR>
</TR>
</TBODY>
</TABLE>
</font>
<br/>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>SR NO</TH>   
<TH>LOAN REQUEST NO <br/>PLEDGE NO</TH>   
<TH>DP ID<br/>DP ACCT</TH>
<TH>ISIN <br/>COMPANY NAME</TH>
<TH>CATEGORY <br/>MARGIN (%)</TH>
<TH>MARKET RATE <br/>MARKET DATE</TH>
<TH>QUANTITY </TH>
<TH>INVOKED <br/> CLOSED</TH>
<TH>QTY <br/>TO LIQUIDATE</TH>
<TH></TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/LIQUIDATION1">
<script> RecordCount = RecordCount + 1;
		
 </script>
<TR bgcolor="#aabbcc">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue();
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
</xsl:attribute>
<font size="2">
<TD>
	<input type="checkBox"  style="display:none">
			<xsl:attribute name="id">chkPledge<xsl:value-of select="PLEDGE_NO"/></xsl:attribute>
			<xsl:attribute name="name">chkPledge</xsl:attribute>
			<xsl:attribute name="VALUE"><xsl:value-of select="PLEDGE_NO"/></xsl:attribute>
			<xsl:attribute name="checked">true</xsl:attribute>
	</input>
</TD>
<TD><xsl:value-of select="LOAN_REQUEST_NO"/>
	<br/><xsl:value-of select="PLEDGE_NO"/>
</TD>
<TD><xsl:value-of select="DP_ID"/><br/>
	<xsl:value-of select="CLIENT_ID"/>
</TD>
<TD><xsl:value-of select="ISIN"/> <br/> <xsl:value-of select="COMPANY_NAME"/></TD>
<TD><xsl:value-of select="SCRIP_CATEGORY"/><br/><span id="MARGIN"><xsl:value-of select="MARGIN"/></span> </TD>
<TD ><span id="MARKETRATE"><xsl:value-of select="MARKET_RATE"/></span><br/><xsl:value-of select="MARKET_DATE"/></TD>
<TD><span id="QUANTITY"><xsl:value-of select="QUANTITY"/> </span></TD>
<TD><span id="INVOKED"><xsl:value-of select="TOTAL_INVOKED_QUANTITY"/> </span><br/><xsl:value-of select="TOTAL_CLOSED_QUANTITY"/></TD>
<TD><input type="text" class="inputtext" name="txtWithdrawnQty" style="width:70px; height:20px" onchange="UpdateLiqQty(this)"  onkeypress ="eventHandler('NUMBER')">
	<xsl:attribute name="VALUE"><xsl:value-of select="LIQUIDATE_QTY"/></xsl:attribute>
	<xsl:attribute name="SPLVALUE"><xsl:value-of select="PLEDGE_NO"/></xsl:attribute>
	<xsl:attribute name="id">txtWithdrawnQty<xsl:value-of select="PLEDGE_NO"/></xsl:attribute>
	</input>
</TD>
<TD>
	<input type="checkBox" >
			<xsl:attribute name="id">chkcsv<xsl:value-of select="PLEDGE_NO"/></xsl:attribute>
			<xsl:attribute name="name">chkcsv</xsl:attribute>
			<xsl:attribute name="VALUE"><xsl:value-of select="LOAN_REQUEST_NO"/>#<xsl:value-of select="LIQUIDATION_SR_NO"/>$<xsl:value-of select="DP_ID"/>%<xsl:value-of select="CLIENT_ID"/>~<xsl:value-of select="ISIN"/>@<xsl:value-of select="PLEDGE_NO"/>^<xsl:value-of select="LIQUIDATE_QTY"/></xsl:attribute>
			<xsl:attribute name="SPLVALUE"><xsl:value-of select="DP_ID"/>|<xsl:value-of select="CLIENT_ID"/>@<xsl:value-of select="ISIN"/>%<xsl:value-of select="QUANTITY"/>$<xsl:value-of select="TOTAL_INVOKED_QUANTITY"/>^<xsl:value-of select="TOTAL_CLOSED_QUANTITY"/></xsl:attribute>
			<xsl:attribute name="checked">true</xsl:attribute>
	</input>
</TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<!--<script>
if(RecordCount == 0)
{
document.all("ResultSpan").style.display="block";
}
</script>-->
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  
  