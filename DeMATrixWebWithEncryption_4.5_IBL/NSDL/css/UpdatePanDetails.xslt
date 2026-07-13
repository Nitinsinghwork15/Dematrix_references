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
					

function chkRelease_Onclick(iStatus,Entry_By,bchkFlag,ChekBox)
{
	if(Entry_By==User_ID)
	{	
		ChekBox.checked=false;
		alert('Maker Checker Can Not Be Same'); 
		document.all("cmdAutho").disabled=false;
	}
	else
	{document.all("cmdAutho").disabled=false;
	
	document.all("hdnClient").value =drn;
	/*
			if(bchkFlag==true)
			{
			RlsCount = RlsCount + 1;
			}
			else
			{
			RlsCount = RlsCount - 1;
			}
			if(RlsCount == 0)
			{
				document.all("cmdAutho").disabled="disabled";
			}
			else
			{
				document.all("cmdAutho").disabled=false;
			}

*/
			/*document.all("cmdAutho").disabled=false;
			if(bchkFlag == true)
			{
			
			if(drn=='')
				drn=iStatus; 
			else 
				drn =drn+','+ iStatus;
			}
			else
			{	var cnt=drn.toString().search(",");
				if( cnt == -1 )
				{
				drn=drn.toString().replace(iStatus,"")
				}
				else
				{
				drn=drn.toString().replace("," + iStatus ,"");
				}
			}
			document.all("hdnClient").value =drn;
			if(document.all("hdnClient").value=="")
				document.all("cmdAutho").disabled=true;
				*/
  }
}

function chk_ClickP2(Entry_By,ChekBox)
{
document.all("cmdAutho").disabled=false;
/*if(Entry_By==User_ID)
	{	
		ChekBox.checked=false;
		alert('Maker Checker Can Not Be Same'); 
	}
*/
}

function chk_ClickP1(Entry_By,ChekBox)
{
document.all("cmdAutho").disabled=false;
/*
if(Entry_By==User_ID)
	{	
		ChekBox.checked=false;
		alert('Maker Checker Can Not Be Same'); 
	}
*/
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
				<xsl:attribute name="VALUE"><xsl:value-of select="CLIENT_ID"/>~1</xsl:attribute>
				<xsl:attribute name="onclick">chk_ClickP1('<xsl:value-of select="ENTRY_BY" />',this);</xsl:attribute>
				<xsl:if test="(FIRST_PROOF_RCVD ='Y')">
					<xsl:attribute name="checked">true</xsl:attribute>
				</xsl:if>
		</input>
	</xsl:if>

		<xsl:if test="(SECOND_HOLDER_NAME !='' )">
			<xsl:if test="(SECOND_HOLDER_PAN !='' )">
				<br/><input type="checkBox" >
						<xsl:attribute name="id">chkP1</xsl:attribute>
						<xsl:attribute name="name">chkP1</xsl:attribute>
						<xsl:attribute name="VALUE"><xsl:value-of select="CLIENT_ID"/>~2</xsl:attribute>
						<xsl:attribute name="onclick">chk_ClickP1('<xsl:value-of select="ENTRY_BY" />',this);</xsl:attribute>
						<xsl:if test="(SECOND_PROOF_RCVD ='Y')">
							<xsl:attribute name="checked">true</xsl:attribute>
						</xsl:if>			
					</input>
			</xsl:if> 
		</xsl:if> 

		<xsl:if test="(THIRD_HOLDER_NAME !='' )">
		   <xsl:if test="(THIRD_HOLDER_PAN !='' )">
				<br/><input type="checkBox" >
						<xsl:attribute name="id">chkP1</xsl:attribute>
						<xsl:attribute name="name">chkP1</xsl:attribute>
						<xsl:attribute name="VALUE"><xsl:value-of select="CLIENT_ID"/>~3</xsl:attribute>
						<xsl:attribute name="onclick">chk_ClickP1('<xsl:value-of select="ENTRY_BY" />',this);</xsl:attribute>
						<xsl:if test="(THIRD_PROOF_RCVD ='Y')">
							<xsl:attribute name="checked">true</xsl:attribute>
						</xsl:if>			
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
				<xsl:attribute name="VALUE"><xsl:value-of select="CLIENT_ID"/>~1</xsl:attribute>
				<xsl:attribute name="onclick">chk_ClickP2('<xsl:value-of select="ENTRY_BY" />',this);</xsl:attribute>
				<xsl:if test="(FIRST_IT_VERIFY ='Y')">
					<xsl:attribute name="checked">true</xsl:attribute>
				</xsl:if>		
			</input>
	</xsl:if>		
		<xsl:if test="(SECOND_HOLDER_PAN !='' )">
			<xsl:if test="(SECOND_HOLDER_NAME !='' )">
				<br/><input type="checkBox" >
						<xsl:attribute name="id">chkP2</xsl:attribute>
						<xsl:attribute name="name">chkP2</xsl:attribute>
						<xsl:attribute name="VALUE"><xsl:value-of select="CLIENT_ID"/>~2</xsl:attribute>
						<xsl:attribute name="onclick">chk_ClickP2('<xsl:value-of select="ENTRY_BY" />',this);</xsl:attribute>
						<xsl:if test="(SECOND_IT_VERIFY ='Y')">
							<xsl:attribute name="checked">true</xsl:attribute>
						</xsl:if>			
					</input>
			</xsl:if>
		</xsl:if>

		<xsl:if test="(THIRD_HOLDER_NAME !='' )">
			<xsl:if test="(THIRD_HOLDER_PAN !='' )">
				<br/><input type="checkBox" >
						<xsl:attribute name="id">chkP2</xsl:attribute>
						<xsl:attribute name="name">chkP2</xsl:attribute>
						<xsl:attribute name="VALUE"><xsl:value-of select="CLIENT_ID"/>~3</xsl:attribute>
						<xsl:attribute name="onclick">chk_ClickP2('<xsl:value-of select="ENTRY_BY" />',this);</xsl:attribute>
						<xsl:if test="(THIRD_IT_VERIFY ='Y')">
							<xsl:attribute name="checked">true</xsl:attribute>
						</xsl:if>			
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
<xsl:attribute name="VALUE"><xsl:value-of select="CLIENT_ID"/></xsl:attribute>
<xsl:attribute name="onclick">chkRelease_Onclick('<xsl:value-of select="CLIENT_ID" />','<xsl:value-of select="ENTRY_BY" />',this.checked,this);</xsl:attribute>

</input>
</xsl:if>
<xsl:if test="(BO_STATUS ='1002') or (BO_STATUS ='1004')"> 
	Released
</xsl:if>

<!--<xsl:if test="(BO_STATUS ='1002')">
<xsl:value-of select="substring(REJ_RECEIVED_DATE,1,10)"/> <BR/><xsl:value-of select="REJ_RECEIVED_BY"/>
</xsl:if>-->
</td>



</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<script>
if(RecordCount == 0)
{
document.all("ResultSpan").style.display="block";
}
</script>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  
  