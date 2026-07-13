<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script>
var RlsCount = 0 ;
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
var drn="";
var User_ID="";
var RlsCount = 0 ;
var Mode = "" ;
					
function setReturnValue
(	CLIENT_ID,
	FIRST_HOLDER_NAME,	FIRST_HOLDER_PAN,
	SECOND_HOLDER_NAME,	SECOND_HOLDER_PAN,
	THIRD_HOLDER_NAME,  THIRD_HOLDER_PAN,
	BO_STATUS,FIRST_HOLDER_PAN_FLAG,
	SECOND_HOLDER_PAN_FLAG,	THIRD_HOLDER_PAN_FLAG,FIRST_HOLDER_PAN_FLAG_OLD,
	SECOND_HOLDER_PAN_FLAG_OLD,	THIRD_HOLDER_PAN_FLAG_OLD	)
{
		 
		document.all("txtFirstName").value = FIRST_HOLDER_NAME;
		document.all("txtSecondName").value = SECOND_HOLDER_NAME;
		document.all("txtThirdName").value = THIRD_HOLDER_NAME;
		
		document.all("txtFirstPan").value = FIRST_HOLDER_PAN;
		
		if(document.all("txtSecondName").value!='')
			document.all("txtSecondPan").value = SECOND_HOLDER_PAN;
		
		if(document.all("txtThirdName").value!='')
		document.all("txtThirdPan").value = THIRD_HOLDER_PAN;
		
		
		document.all("txtRequesterId").value = CLIENT_ID;
		document.all("hdnFPan").value =FIRST_HOLDER_PAN;
		
		if(THIRD_HOLDER_NAME == "")
		{
			document.all("Third_Name").style.display="NONE";
			document.all("txtThirdName").value = "";
			document.all("txtThirdPan").value = "";		
			document.all("hdnTPan").value = "";			
		}
		else
		{
			document.all("Third_Name").style.display="Block";
			document.all("hdnTPan").value = THIRD_HOLDER_PAN;
		}
		
		if(SECOND_HOLDER_NAME == "")	
		{
			document.all("Second_Name").style.display="NONE";
			document.all("txtSecondName").value = "";
			document.all("txtSecondPan").value = "";	
			document.all("hdnSPan").value = "";		
		}
		else
		{
			document.all("Second_Name").style.display="Block";
			document.all("hdnSPan").value = SECOND_HOLDER_PAN;
		}
			
		document.all("cmdUpdate").disabled=true;
		
		//document.all("txtRequesterId").disabled=true;
		/*
		if(BO_STATUS=='1001' || BO_STATUS=='1006')
		{
			//document.all("cmdAutho").disabled=false;
			document.all("cmdUpdate").disabled=false;
		}
		else
		{
		//	document.all("cmdAutho").disabled=true;
			document.all("cmdUpdate").disabled=true;
		}
*/

		document.all("txtFirstPan").readOnly=true;
		document.all("txtThirdPan").readOnly=true;
		document.all("txtSecondPan").readOnly=true;
		document.all("txtFFlag").readOnly=true;
		document.all("txtSFlag").readOnly=true;
		document.all("txtTFlag").readOnly=true;
		
		document.all("txtFFlag").value=FIRST_HOLDER_PAN_FLAG;
		document.all("txtSFlag").value=SECOND_HOLDER_PAN_FLAG;
		document.all("txtTFlag").value=THIRD_HOLDER_PAN_FLAG;
		
		document.all("hdnFFlag").value = FIRST_HOLDER_PAN_FLAG;
		document.all("hdnSFlag").value = SECOND_HOLDER_PAN_FLAG;
		document.all("hdnTFlag").value = THIRD_HOLDER_PAN_FLAG;
		
		document.all("hdnFFlagOld").value = FIRST_HOLDER_PAN_FLAG_OLD;
		document.all("hdnSFlagOld").value = SECOND_HOLDER_PAN_FLAG_OLD;
		document.all("hdnTFlagOld").value = THIRD_HOLDER_PAN_FLAG_OLD;
				
		
		document.all("hdnStatus").value=BO_STATUS;
		document.all("hdnClientID").value=CLIENT_ID;
}
					


</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>CLIENT ID</TH>   
<TH>CLIENT NAME</TH>   
<TH>PAN</TH>   
<TH>FLAG</TH>
<TH>PROOF<br/>RCVD</TH>
<TH>IT <br/>VERIFY</TH>
<TH>AUTHO <br/>STATUS</TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Client_Pan">
<script> RecordCount = RecordCount + 1; 
		User_ID=document.all("hdnUserID").value;
</script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="CLIENT_ID"/>',
'<xsl:value-of select="FIRST_HOLDER_NAME"/>',
'<xsl:value-of select="FIRST_HOLDER_PAN"/>',
'<xsl:value-of select="SECOND_HOLDER_NAME"/>',
'<xsl:value-of select="SECOND_HOLDER_PAN"/>',
'<xsl:value-of select="THIRD_HOLDER_NAME"/>',
'<xsl:value-of select="THIRD_HOLDER_PAN"/>',
'<xsl:value-of select="BO_STATUS"/>',
'<xsl:value-of select="FIRST_HOLDER_PAN_FLAG"/>',
'<xsl:value-of select="SECOND_HOLDER_PAN_FLAG"/>',
'<xsl:value-of select="THIRD_HOLDER_PAN_FLAG"/>',
'<xsl:value-of select="FIRST_HOLDER_PAN_FLAG_OLD"/>',
'<xsl:value-of select="SECOND_HOLDER_PAN_FLAG_OLD"/>',
'<xsl:value-of select="THIRD_HOLDER_PAN_FLAG_OLD"/>'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="CLIENT_ID"/> 
<input type="checkBox" style="display:none">
	<xsl:attribute name="id">chk_Client</xsl:attribute>
	<xsl:attribute name="name">chk_Client</xsl:attribute>
	<xsl:attribute name="VALUE"><xsl:value-of select="CLIENT_ID"/></xsl:attribute>
	<xsl:attribute name="checked">true</xsl:attribute>
</input>
 </TD>
<TD>
	<xsl:value-of select="FIRST_HOLDER_NAME"/>
	
	<xsl:if test="(SECOND_HOLDER_NAME !='' )">
		<br/> <xsl:value-of select="SECOND_HOLDER_NAME"/> 
	</xsl:if>
	
	<xsl:if test="(THIRD_HOLDER_NAME !='' )">
		<br/> <xsl:value-of select="THIRD_HOLDER_NAME"/>
	</xsl:if>
</TD>
<TD>
	<xsl:value-of select="FIRST_HOLDER_PAN"/>
	
	<xsl:if test="(SECOND_HOLDER_NAME !='' )">
		<br/> <xsl:value-of select="SECOND_HOLDER_PAN"/> 
	</xsl:if>
	
	<xsl:if test="(THIRD_HOLDER_NAME !='' )">
		<br/> <xsl:value-of select="THIRD_HOLDER_PAN"/> 
	</xsl:if>
	
</TD>
<TD>
	<xsl:value-of select="FIRST_HOLDER_PAN_FLAG"/> 
	
	<xsl:if test="(SECOND_HOLDER_NAME !='' )">
		<br/><xsl:value-of select="SECOND_HOLDER_PAN_FLAG"/> 
	</xsl:if> 
	
	<xsl:if test="(THIRD_HOLDER_NAME !='' )"> 
		<br/> <xsl:value-of select="THIRD_HOLDER_PAN_FLAG"/> 
	</xsl:if> 
</TD>

<td align="center">

<xsl:if test="(BO_STATUS ='1001' or BO_STATUS ='1006' or BO_STATUS ='1002' )">
	<xsl:if test="(FIRST_HOLDER_PAN !='' )">
		<input type="checkBox" >
				<xsl:attribute name="id">chkP1</xsl:attribute>
				<xsl:attribute name="name">chkP1</xsl:attribute>
				<xsl:if test="(FIRST_PROOF_RCVD ='Y')">
					<xsl:attribute name="checked">true</xsl:attribute>
				</xsl:if>
				<xsl:attribute name="disabled">true</xsl:attribute>
		</input>
	</xsl:if>

		<xsl:if test="(SECOND_HOLDER_NAME !='' )">
			<xsl:if test="(SECOND_HOLDER_PAN !='' )">
				<br/><input type="checkBox" >
						<xsl:attribute name="id">chkP1</xsl:attribute>
						<xsl:attribute name="name">chkP1</xsl:attribute>
						<xsl:if test="(SECOND_PROOF_RCVD ='Y')">
							<xsl:attribute name="checked">true</xsl:attribute>
						</xsl:if>			
						<xsl:attribute name="disabled">true</xsl:attribute>
					</input>
					
			</xsl:if> 
		</xsl:if> 

		<xsl:if test="(THIRD_HOLDER_NAME !='' )">
		   <xsl:if test="(THIRD_HOLDER_PAN !='' )">
				<br/><input type="checkBox" >
						<xsl:attribute name="id">chkP1</xsl:attribute>
						<xsl:attribute name="name">chkP1</xsl:attribute>
						<xsl:if test="(THIRD_PROOF_RCVD ='Y')">
							<xsl:attribute name="checked">true</xsl:attribute>
						</xsl:if>	
						<xsl:attribute name="disabled">true</xsl:attribute>		
					</input>
			</xsl:if> 
		</xsl:if> 
</xsl:if> 

</td>


<td align="center">
<xsl:if test="(BO_STATUS ='1001' or BO_STATUS ='1006' or BO_STATUS ='1002' )">
	<xsl:if test="(FIRST_HOLDER_PAN !='' )">
			<input type="checkBox" >
				<xsl:attribute name="id">chkP2</xsl:attribute>
				<xsl:attribute name="name">chkP2</xsl:attribute>
				<xsl:if test="(FIRST_IT_VERIFY ='Y')">
					<xsl:attribute name="checked">true</xsl:attribute>
				</xsl:if>		
				<xsl:attribute name="disabled">true</xsl:attribute>
			</input>
	</xsl:if>		
		<xsl:if test="(SECOND_HOLDER_PAN !='' )">
			<xsl:if test="(SECOND_HOLDER_NAME !='' )">
				<br/><input type="checkBox" >
						<xsl:attribute name="id">chkP2</xsl:attribute>
						<xsl:attribute name="name">chkP2</xsl:attribute>
						<xsl:if test="(SECOND_IT_VERIFY ='Y')">
							<xsl:attribute name="checked">true</xsl:attribute>
						</xsl:if>	
						<xsl:attribute name="disabled">true</xsl:attribute>		
					</input>
			</xsl:if>
		</xsl:if>

		<xsl:if test="(THIRD_HOLDER_NAME !='' )">
			<xsl:if test="(THIRD_HOLDER_PAN !='' )">
				<br/><input type="checkBox" >
						<xsl:attribute name="id">chkP2</xsl:attribute>
						<xsl:attribute name="name">chkP2</xsl:attribute>
						<xsl:if test="(THIRD_IT_VERIFY ='Y')">
							<xsl:attribute name="checked">true</xsl:attribute>
						</xsl:if>			
						<xsl:attribute name="disabled">true</xsl:attribute>
					</input>
			</xsl:if>
		</xsl:if>
</xsl:if>
</td>
<td align="center">
	<xsl:if test="(BO_STATUS ='1001' or BO_STATUS ='1006' )">
		<input type="checkBox" >
			<xsl:attribute name="id">chkReject</xsl:attribute>
			<xsl:attribute name="name">chkReject</xsl:attribute>
			<xsl:attribute name="disabled">true</xsl:attribute>
		</input>
	</xsl:if>
	<xsl:if test="(BO_STATUS ='1002') or (BO_STATUS ='1004')"> 
		Released
	</xsl:if>
</td>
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

  
  