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
					
function setReturnValue(DPID, CLIENTID)
{
	tDPID=DPID;
	tClientID=CLIENTID;
}

function chkRelease_Onclick()
{
//dpid|clitnid$isin%QUANTITY
//13029500#0000155$INE002A01018%259.12
}

function test1(m)
{
	alert(m.value)
}
		

function UpdateRequestDetails(DP_ID,CLIENT_ID,ISIN,PLEDGE_NO,mCtrl)
{	 
	 var chkcsvValue=document.getElementById("chkcsv"+DP_ID+CLIENT_ID+ISIN+PLEDGE_NO).value;
	
	 if(document.getElementById("chkcsv"+DP_ID+CLIENT_ID+ISIN+PLEDGE_NO).checked==true)	
		chkcsvValue=chkcsvValue.replace(chkcsvValue.substring(chkcsvValue.indexOf('^'),chkcsvValue.indexOf("%")),"^"+mCtrl.value);
	 document.getElementById("chkcsv"+DP_ID+CLIENT_ID+ISIN+PLEDGE_NO).value=chkcsvValue;
	 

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
<xsl:for-each select="NewDataSet/LOAN_REQUEST">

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
						</TD><TD>Branch Proposed Interest Rate (%)</TD>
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
							<xsl:if test="HO_Sanctioned_Interest1 !=''">
								<xsl:value-of select="format-number(HO_Sanctioned_Interest1,'0.00')" />
							</xsl:if>
							<xsl:if test="HO_Sanctioned_Interest1 =''">
								<xsl:value-of select="HO_Sanctioned_Interest1" />
							</xsl:if>						
						</TD></TR>
<TR bgcolor="#aabbcc">	<TD>HO Sanctioned OD (Rs.)</TD>
						<TD align="right">
							<xsl:if test="HO_Sanctioned_OD1 !=''">
								<xsl:value-of select="format-number(HO_Sanctioned_OD1,'0.00')" />
							</xsl:if>
							<xsl:if test="HO_Sanctioned_OD1 =''">
								<xsl:value-of select="HO_Sanctioned_OD1" />
							</xsl:if>						
						</TD><TD>OD Limit Date</TD><TD> <xsl:value-of select="HO_SANCTIONED_LIMIT_DATE1" /> </TD></TR>
<TR bgcolor="#aabbcc">	<TD height="10px"></TD><TD></TD><TD></TD><TD></TD></TR>
<!--<TR bgcolor="#aabbcc">	<TD>HO Authorised DP (Rs.)</TD><TD>hard 0</TD><TD></TD><TD></TD></TR>-->
<TR bgcolor="#aabbcc">	<TD>DP Permitted (Rs.)</TD>
						<TD align="right">
							<xsl:if test="CURRENT_LIMITSDP !=''">
								<xsl:value-of select="format-number(CURRENT_LIMITSDP,'0.00')" />
							</xsl:if>
							<xsl:if test="CURRENT_LIMITSDP =''">
								<xsl:value-of select="CURRENT_LIMITSDP" />
							</xsl:if>	
						</TD><TD>Amount Drawn</TD>
						<TD>
							<xsl:if test="OUTSTANDING_AMT1 !=''">
								<xsl:value-of select="format-number(OUTSTANDING_AMT1,'0.00')" />
							</xsl:if>
							<xsl:if test="OUTSTANDING_AMT1 =''">
								<xsl:value-of select="OUTSTANDING_AMT1" />
							</xsl:if>	
						</TD></TR>
<TR bgcolor="#aabbcc">	<TD>Current Folio DP (Rs.)</TD>
						<TD align="right">
							<xsl:if test="CURRENT_LIMITSP !=''">
								<xsl:value-of select="format-number(CURRENT_LIMITSP,'0.00')" />
							</xsl:if>
							<xsl:if test="CURRENT_LIMITSP =''">
								<xsl:value-of select="CURRENT_LIMITSP" />
							</xsl:if>	
						</TD><TD>Loan Liquidated (Rs.)</TD>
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
<TH>DPID <br/> DP AC</TH>   
<TH>ISIN Details</TH>   
<TH>Margin</TH>   
<TH>Market Price (Rs.) <br/> Market Date</TH>  
<TH>Scrip Category</TH>
<TH>Quantity</TH>
<TH>Market Value</TH>
<TH>Advance Value</TH>
<TH>Pledge No</TH>
<TH></TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/LOAN_REQUEST1">
<!--<script> //RecordCount = RecordCount + 1;
		//User_ID=document.all("hdnUserID").value;
 </script>-->
<TR bgcolor="#aabbcc">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
</xsl:attribute>
<SCRIPT>
	setReturnValue('<xsl:value-of select="DP_ID"/>','<xsl:value-of select="CLIENT_ID"/>');	
</SCRIPT>
<font size="2">
<TD><xsl:value-of select="SR_NO"/></TD>
<TD><xsl:value-of select="DP_ID"/><br/><xsl:value-of select="CLIENT_ID"/> </TD>
<TD><xsl:value-of select="ISIN"/><br/><xsl:value-of select="COMPANY_NAME"/>  </TD>
<TD><xsl:value-of select="MARGIN"/>  </TD>
<TD><xsl:value-of select="MARKET_PRICE"/><br/><xsl:value-of select="MARKET_DATE1"/>  </TD>

<td>
<xsl:if test="SCRIP_CATEGORY ='A'">
Approved
</xsl:if>
<xsl:if test="SCRIP_CATEGORY ='U'"> 
	UnApproved
</xsl:if>
</td>
<TD><xsl:value-of select="QUANTITY"/>  </TD>
<TD><xsl:value-of select="MARKET_VALUE"/>  </TD>
<TD><xsl:value-of select="ADVANCE_VALUE"/>  </TD>
<TD><xsl:value-of select="PLEDGE_NO"/>  </TD>
<TD>
<xsl:if test="(IS_HOUSE_DP_ID != Y)">
	<input type="textbox" >
			<xsl:attribute name="id">txtPleNo</xsl:attribute>
			<xsl:attribute name="name">txtPleNo</xsl:attribute>
			<xsl:attribute name="onblur">UpdateRequestDetails('<xsl:value-of select="DP_ID"/>','<xsl:value-of select="CLIENT_ID"/>','<xsl:value-of select="ISIN"/>','<xsl:value-of select="PLEDGE_NO"/>',this)</xsl:attribute>
	</input>
</xsl:if>
</TD>

<TD>
	<xsl:if test="(ERR_MESSAGE = '' )">
		<xsl:if test="(MARKET_PRICE != '' )">
			<input type="checkBox" >
					<xsl:attribute name="id">chkcsv<xsl:value-of select="DP_ID"/><xsl:value-of select="CLIENT_ID"/><xsl:value-of select="ISIN"/></xsl:attribute>
					<xsl:attribute name="name">chkcsv</xsl:attribute>
					<xsl:attribute name="VALUE"><xsl:value-of select="DP_ID"/>|<xsl:value-of select="CLIENT_ID"/>$<xsl:value-of select="ISIN"/>@<xsl:value-of select="PLEDGE_NO"/>%<xsl:value-of select="QUANTITY"/></xsl:attribute>
					<xsl:attribute name="SPLVALUE"><xsl:value-of select="DP_ID"/>|<xsl:value-of select="CLIENT_ID"/>@<xsl:value-of select="ISIN"/>@<xsl:value-of select="QUANTITY"/>@<xsl:value-of select="PLEDGE_NO"/></xsl:attribute>
					<xsl:attribute name="checked">true</xsl:attribute>
			</input>
		</xsl:if>
	</xsl:if>

	<xsl:if test="(MARKET_PRICE = '' )">
		Price Not Available
	</xsl:if>		
	<xsl:if test="(ERR_MESSAGE != '' )">
		<xsl:value-of select="ERR_MESSAGE"/> 
	</xsl:if>	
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
<br/>
<font size="1">
<TABLE BORDER="1" width="80%" align="center">
<TBODY>
<xsl:for-each select="NewDataSet/LOAN_REQUEST2">
<TR bgcolor="#aabbcc" valign="top">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<TR bgcolor="#aabbcc">	<TD>The Current Market Value of Above Scrip(s) Rs.</TD>
						<TD align="right">
							<xsl:if test="MARKET_VALUE !=''">
								<xsl:value-of select="format-number(MARKET_VALUE,'0.00')" />
							</xsl:if>
							<xsl:if test="MARKET_VALUE =''">
								<xsl:value-of select="MARKET_VALUE" />
							</xsl:if>						
						</TD></TR>
<TR bgcolor="#aabbcc">	<TD>Corresponding Advance Value</TD>
						<TD align="right">
							<xsl:if test="ADVANCE_VALUE !=''">
								<xsl:value-of select="format-number(ADVANCE_VALUE,'0.00')" />
							</xsl:if>
							<xsl:if test="ADVANCE_VALUE =''">
								<xsl:value-of select="ADVANCE_VALUE" />
							</xsl:if>						
						</TD></TR>
<TR bgcolor="#aabbcc">	<TD>Total Cumulative Advance Value</TD>
						<TD align="right">
							<xsl:if test="CUMTOTAL !=''">
								<xsl:value-of select="format-number(CUMTOTAL,'0.00')" />
							</xsl:if>
							<xsl:if test="CUMTOTAL =''">
								<xsl:value-of select="CUMTOTAL" />
							</xsl:if>						
						</TD></TR>
<TR bgcolor="#aabbcc">	<TD>Branch Authorised</TD>
						<TD align="right">
							<xsl:if test="PEND_HO_AUTH !=''">
								<xsl:value-of select="format-number(PEND_HO_AUTH,'0.00')" />
							</xsl:if>
							<xsl:if test="PEND_HO_AUTH =''">
								<xsl:value-of select="PEND_HO_AUTH" />
							</xsl:if>						
						</TD></TR>
<TR bgcolor="#aabbcc">	<TD>Branch UnAuthorised</TD>
						<TD align="right">
							<xsl:if test="BRANCH_UNAUTH !=''">
								<xsl:value-of select="format-number(BRANCH_UNAUTH,'0.00')" />
							</xsl:if>
							<xsl:if test="BRANCH_UNAUTH =''">
								<xsl:value-of select="BRANCH_UNAUTH" />
							</xsl:if>						
						</TD></TR>
<TR bgcolor="#aabbcc">	<TD>HO Authorised </TD>
						<TD align="right">
							<xsl:if test="HO_AUTH !=''">
								<xsl:value-of select="format-number(HO_AUTH,'0.00')" />
							</xsl:if>
							<xsl:if test="HO_AUTH =''">
								<xsl:value-of select="HO_AUTH" />
							</xsl:if>						
							</TD></TR>
<TR bgcolor="#aabbcc">	<TD>Liquidated (Cummulative)</TD>
						<TD align="right">
							<xsl:if test="LIQUIDATED !=''">
								<xsl:value-of select="format-number(LIQUIDATED,'0.00')" />
							</xsl:if>
							<xsl:if test="LIQUIDATED =''">
								<xsl:value-of select="LIQUIDATED" />
							</xsl:if>						
						</TD></TR>
<TR bgcolor="#aabbcc">	<TD>Total</TD>
						<TD align="right">
							<xsl:if test="TOTAL !=''">
								<xsl:value-of select="format-number(TOTAL,'0.00')" />
							</xsl:if>
							<xsl:if test="TOTAL =''">
								<xsl:value-of select="TOTAL" />
							</xsl:if>						
						</TD></TR>
</TR>
</xsl:for-each>
<TR>
</TR>
</TBODY>
</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  
  