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
					
function setReturnValue
(	CLIENT_ID,
	FIRST_HOLDER_NAME,	FIRST_HOLDER_PAN,
	SECOND_HOLDER_NAME,	SECOND_HOLDER_PAN,
	THIRD_HOLDER_NAME,  THIRD_HOLDER_PAN,
	BO_STATUS	)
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
		//document.all("txtDpId").value = SubString(CLIENT_ID,1,8);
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
		
		if(BO_STATUS=='1001' || BO_STATUS=='1006')
		{
		//	document.all("cmdAutho").disabled=false;
			document.all("cmdUpdate").disabled=false;
		}
		else
		{
		//	document.all("cmdAutho").disabled=true;
			document.all("cmdUpdate").disabled=true;
		}

		
		document.all("hdnSPan").value = SECOND_HOLDER_PAN;
		document.all("hdnTPan").value = THIRD_HOLDER_PAN;
		
		document.all("txtFirstPan").disabled=true;
		document.all("txtThirdPan").disabled=true;
		document.all("txtSecondPan").disabled=true;
		
		document.all("hdnStatus").value=BO_STATUS;
		
		
		
}

function chkRelease_Onclick(iStatus,bchkFlag,Entry_By,ChekBox)
{

	if(Entry_By==User_ID)
	{	
		ChekBox.checked=false;
		alert('Maker Checker Can Not Be Same'); 
	}
	else
	{

			document.all("cmdAutho").disabled=false;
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
	}
	
}

function test(Entry_By,User_ID)
{
	
	alert("Entry_By :"+Entry_By)
	alert("User_ID :"+User_ID)
	if(Entry_By==User_ID)
	{
		document.all("chkReject").disabled=true;
	}
	else
		document.all("chkReject").disabled=false;
	
}
			
</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>CLIENT ID</TH>   
<TH>FIRST HOLDER NAME</TH>   
<TH>PAN 1</TH>   
<!--<TH>SECOND HOLDER NAME</TH>     -->
<TH>PAN 2</TH>  
<!--<TH>THIRD HOLDER NAME</TH>-->
<TH>PAN 3</TH>
<TH>STATUS</TH>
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
'<xsl:value-of select="substring(CLIENT_ID,9,8)"/>',
'<xsl:value-of select="FIRST_HOLDER_NAME"/>',
'<xsl:value-of select="FIRST_HOLDER_PAN"/>',
'<xsl:value-of select="SECOND_HOLDER_NAME"/>',
'<xsl:value-of select="SECOND_HOLDER_PAN"/>',
'<xsl:value-of select="THIRD_HOLDER_NAME"/>',
'<xsl:value-of select="THIRD_HOLDER_PAN"/>',
'<xsl:value-of select="BO_STATUS"/>'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="CLIENT_ID"/>  </TD>
<TD><xsl:value-of select="FIRST_HOLDER_NAME"/>  </TD>
<TD><xsl:value-of select="FIRST_HOLDER_PAN"/>  </TD>
<!--<TD><xsl:value-of select="SECOND_HOLDER_NAME"/>  </TD>-->
<TD><xsl:value-of select="SECOND_HOLDER_PAN"/>  </TD>
<!--<TD><xsl:value-of select="THIRD_HOLDER_NAME"/>  </TD>-->
<TD><xsl:value-of select="THIRD_HOLDER_PAN"/>  </TD>

<td>
<xsl:if test="(BO_STATUS ='1001' or BO_STATUS ='1006')">

		<input type="checkBox" >
			<xsl:attribute name="id">chkReject</xsl:attribute>
			<xsl:attribute name="name">chkReject</xsl:attribute>
			<xsl:attribute name="onclick">chkRelease_Onclick('<xsl:value-of select="CLIENT_ID" />',this.checked,'<xsl:value-of select="ENTRY_BY" />',this);</xsl:attribute>
		</input>
</xsl:if>
<xsl:if test="(BO_STATUS ='1002')  or BO_STATUS ='1004'  "> 
	Release
</xsl:if>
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

  
  