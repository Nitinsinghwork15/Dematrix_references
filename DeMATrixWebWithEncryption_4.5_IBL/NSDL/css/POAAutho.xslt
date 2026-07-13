<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<script>

var RlsCount = 0 ;
var RecordCount =0;

var retVal = new Object();
var lastRowSelected = null; 

function setReturnValue()
{
}

function chkrls(flag)
{

		if(flag==true)
		{
		RlsCount = RlsCount + 1;
		}
		else
		{
		RlsCount = RlsCount - 1;
		}
		if(RlsCount == 0)
		{
			document.all("cmdRelease").disabled="disabled";
			document.all("cmdDelete").disabled="disabled";
		
		}
		else
		{
			document.all("cmdRelease").disabled=false;
			document.all("cmdDelete").disabled=false;
			
		}

}

function enableUpdate()
{
document.all("cmdUpdate").disabled=false;

}



function setUpdatedValues(ClientId,TimeStamp,mctr)
{ 


var mSchemeCtrl = "SCM"+ClientId;
var mFromDateCtrl = "FDT"+ClientId;
var mRemarkCtrl = "txtRemark_"+ClientId;

 var BillSchemeCode = document.getElementById(mSchemeCtrl).value;
 var FromDate = document.getElementById(mFromDateCtrl).value;
 var Remark = document.getElementById(mRemarkCtrl).value;

 
 if(!isDate(FromDate,'dd/mm/yyyy'))
 {
 alert("Invalid Date Format");
 document.all(mFromDateCtrl).focus();
 return;
 }
 

	if(BillSchemeCode == '')
	{
		alert('Invalid POA Code');
		document.all(mSchemeCtrl).focus();
		return;
	}


var ele= document.getElementById('chk'+ClientId);
ele.checked=true;
var mToDateCtrl = "TDT" + ClientId;

if(document.all(mToDateCtrl) != null)
{
	
	var ToDate = document.getElementById(mToDateCtrl).value;
	if(!isDate(ToDate,'dd/mm/yyyy'))
	{
		alert("Invalid Date Format");
		document.all(mToDateCtrl).focus();
		return;
	}
	ele.value=ClientId+"#"+BillSchemeCode+"~"+FromDate+"$"+ToDate+"^"+Remark+"`"+TimeStamp;
}
else
	ele.value=ClientId+"#"+BillSchemeCode+"~"+FromDate+"$"+""+"^"+Remark+"`"+TimeStamp;

document.all("cmdUpdate").disabled=false;
//document.all("chk" + ClientId).checked = true;
}



</script>
<font size="1">
<TABLE BORDER="1" width="100%" id="tblRlsClientScheme">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH width="9%"> ID</TH>
<TH width="10%"> CLIENT ID</TH>
<TH width="15%"> POA CODE</TH>
<TH width="10%"> FROM DATE</TH>
<TH width="10%"> TO DATE</TH>
<!--<TH width="10%">STATEMENT FREQUENCY</TH>-->
<TH width="10%"> REMARKS</TH>
<TH width="10%">ENTRY BY</TH>
<!--<TH> ENTRY_ON</TH>-->
<TH width="30%"> </TH>
<TH width="10%"> <INPUT id="chkSelectAll" onclick="SelectAll();chkrls(this.checked);" type="checkbox" /></TH>

 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Client_Schemes">

<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue();
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<font size="2">
<xsl:choose>
<xsl:when test="IS_LATEST_AND_MODIFIABLE[. = 'Y']">
	<TD width="9%"> <xsl:value-of select="ID"/>  </TD>
	<TD width="10%"> <xsl:value-of select="CLIENT_ID"/>  </TD>
	<TD width="9%">
	<xsl:choose>
	<xsl:when test="BO_STATUS[. = 1001]">
	<input type="text" class="inputtext" style="height:20px;width=120px;BACKGROUND-COLOR:#aabbcc" maxLength="6">
		<xsl:attribute name="id">SCM<xsl:value-of select="CLIENT_ID"/>  
		</xsl:attribute>
		<xsl:attribute name="name">SCM<xsl:value-of select="CLIENT_ID"/>  
		</xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="POA_ID"/>  
		</xsl:attribute>
		<xsl:attribute name="onchange">setUpdatedValues('<xsl:value-of select="CLIENT_ID"/>','<xsl:value-of select="LAST_MODIFIED_ON"/>',this);enableUpdate();</xsl:attribute>
	</input>
	<INPUT TYPE="checkbox" name="chkModify" style="display:none">
		<xsl:attribute name="id">chk<xsl:value-of select="CLIENT_ID"/></xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="POA_ID"/>
		</xsl:attribute>
		  
	</INPUT>
	</xsl:when>
	<xsl:when test="BO_STATUS[. = 1002]">
	<input type="text" class="inputtext" style="height:20px;width=120px;BACKGROUND-COLOR:#aabbcc" readOnly="true" maxLength="6">
		<xsl:attribute name="id">SCM<xsl:value-of select="CLIENT_ID"/>  
		</xsl:attribute>
		<xsl:attribute name="name">SCM<xsl:value-of select="CLIENT_ID"/>  
		</xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="POA_ID"/>  
		</xsl:attribute>
		<xsl:attribute name="onchange">setUpdatedValues('<xsl:value-of select="CLIENT_ID"/>','<xsl:value-of select="LAST_MODIFIED_ON"/>',this);enableUpdate();</xsl:attribute>
	</input>
	<INPUT TYPE="checkbox" name="chkModify" style="display:none">
		<xsl:attribute name="id">chk<xsl:value-of select="CLIENT_ID"/></xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="POA_ID"/></xsl:attribute>
		<xsl:attribute name="title"><xsl:value-of select="POA_ID"/>
		</xsl:attribute>
	</INPUT>
	</xsl:when>
	<xsl:otherwise>
	<xsl:value-of select="POA_ID"/>  
	</xsl:otherwise>
	</xsl:choose>
	</TD>
	<TD width="11%">
	<xsl:choose>
	<xsl:when test="BO_STATUS[. = 1001]">
	<input type="text" class="inputtext" style="height:20px;width:70px;BACKGROUND-COLOR:#aabbcc"  maxLength="10">
		<xsl:attribute name="id">FDT<xsl:value-of select="CLIENT_ID"/>  
		</xsl:attribute>
		<xsl:attribute name="name">FDT<xsl:value-of select="CLIENT_ID"/>
		</xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="FROM_DATE"/>  
		</xsl:attribute>
		<xsl:attribute name="onchange">setUpdatedValues('<xsl:value-of select="CLIENT_ID"/>','<xsl:value-of select="LAST_MODIFIED_ON"/>',this);enableUpdate();</xsl:attribute>
	</input>
	</xsl:when>

	<xsl:when test="BO_STATUS[. = 1002]">
	<input type="text" class="inputtext" style="height:20px;width:70px;BACKGROUND-COLOR:#aabbcc" readOnly="true" maxLength="10">
		<xsl:attribute name="id">FDT<xsl:value-of select="CLIENT_ID"/>  
		</xsl:attribute>
		<xsl:attribute name="name">FDT<xsl:value-of select="CLIENT_ID"/>
		</xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="FROM_DATE"/>  
		</xsl:attribute>
		<xsl:attribute name="onchange">setUpdatedValues('<xsl:value-of select="CLIENT_ID"/>','<xsl:value-of select="LAST_MODIFIED_ON"/>',this);enableUpdate();</xsl:attribute>
	</input>
	</xsl:when>

	<xsl:otherwise>
	<xsl:value-of select="FROM_DATE"/>  
	</xsl:otherwise>
	</xsl:choose>

	</TD>

	
	<TD width="10%">
	<xsl:choose>
	<xsl:when test="IS_LATEST_AND_MODIFIABLE[. = 'Y']">
	<input type="text" class="inputtext" style="height:20px;width:70px;BACKGROUND-COLOR:#aabbcc"  maxLength="10">
		<xsl:attribute name="id">TDT<xsl:value-of select="CLIENT_ID"/>  
		</xsl:attribute>
		<xsl:attribute name="name">TDT<xsl:value-of select="CLIENT_ID"/>
		</xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="TO_DATE"/>  
		</xsl:attribute>
		<xsl:attribute name="onchange">setUpdatedValues('<xsl:value-of select="CLIENT_ID"/>','<xsl:value-of select="LAST_MODIFIED_ON"/>');enableUpdate();</xsl:attribute>
	</input>
	</xsl:when>
	<!--
	<xsl:when test="BO_STATUS[. = 1002]">
	<input type="text" class="inputtext" style="height:20px;width:70px;BACKGROUND-COLOR:#aabbcc"  maxLength="10">
		<xsl:attribute name="id">TDT<xsl:value-of select="CLIENT_ID"/>  
		</xsl:attribute>
		<xsl:attribute name="name">TDT<xsl:value-of select="CLIENT_ID"/>
		</xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="TO_DATE"/>  
		</xsl:attribute>
		<xsl:attribute name="onchange">setUpdatedValues('<xsl:value-of select="CLIENT_ID"/>','<xsl:value-of select="LAST_MODIFIED_ON"/>');enableUpdate();</xsl:attribute>
	</input>


	</xsl:when>-->
	<xsl:otherwise>
	<xsl:value-of select="TO_DATE"/>
	</xsl:otherwise>
	</xsl:choose>
	</TD>


	<TD width="11%">
	<xsl:choose>
	<xsl:when test="BO_STATUS[. = 1001]">
	<input type="text" class="inputtext" style="height:20px;width=120px;BACKGROUND-COLOR:#aabbcc"  maxLength="100">
		<xsl:attribute name="id">txtRemark_<xsl:value-of select="CLIENT_ID"/> </xsl:attribute>
		<xsl:attribute name="name">txtRemark_<xsl:value-of select="CLIENT_ID"/> </xsl:attribute>
		<xsl:attribute name="value"> <xsl:value-of select="REMARKS"/>  </xsl:attribute>
		<xsl:attribute name="onkeypress">eventHandler('STRING',genericMaskXSLT) </xsl:attribute>
		<xsl:attribute name="onchange">setUpdatedValues('<xsl:value-of select="CLIENT_ID"/>','<xsl:value-of select="LAST_MODIFIED_ON"/>');enableUpdate();</xsl:attribute>
	</input>
	</xsl:when>

	<xsl:when test="BO_STATUS[. = 1002]">
	<input type="text" class="inputtext" style="height:20px;width=120px;BACKGROUND-COLOR:#aabbcc" readOnly="true" maxLength="100">
		<xsl:attribute name="id">txtRemark_<xsl:value-of select="CLIENT_ID"/> </xsl:attribute>
		<xsl:attribute name="name">txtRemark_<xsl:value-of select="CLIENT_ID"/> </xsl:attribute>
		<xsl:attribute name="value"> <xsl:value-of select="REMARKS"/>  </xsl:attribute>
		<xsl:attribute name="onkeypress">eventHandler('STRING',genericMaskXSLT) </xsl:attribute>
		<xsl:attribute name="onchange">setUpdatedValues('<xsl:value-of select="CLIENT_ID"/>','<xsl:value-of select="LAST_MODIFIED_ON"/>');enableUpdate();</xsl:attribute>
	</input>
	</xsl:when>

	<xsl:otherwise>
	<xsl:value-of select="REMARKS"/>  
	</xsl:otherwise>
	</xsl:choose>
	</TD>

	<TD width="10%"><xsl:value-of select="ENTRY_BY"/>  </TD>
	<TD width="33%">
		<xsl:attribute name="id">ERR<xsl:value-of select="CLIENT_ID"/>  
		</xsl:attribute>
	</TD>
	<TD width="10%"><xsl:attribute name="style">cursor:hand </xsl:attribute>
	<xsl:choose>
	<xsl:when test="IS_LATEST_AND_MODIFIABLE[. = 'Y']">
		<xsl:choose>
			<xsl:when test="BO_STATUS[. = 1001]">
			<INPUT TYPE="checkbox" Name="chkRelease" >
			<xsl:attribute name="id">chkRelease<xsl:value-of select="CLIENT_ID"/>  
				</xsl:attribute>
			<xsl:attribute name="VALUE"><xsl:value-of select="CLIENT_ID" />
			</xsl:attribute>

			<xsl:if test="ENTRY_USER = CURRENT_USER"> 
			<xsl:attribute name="DISABLED"> 
			</xsl:attribute>
			</xsl:if>

			<xsl:attribute name="onclick">chkrls(this.checked);
			</xsl:attribute> 
			</INPUT>
			</xsl:when>
			<xsl:when test="BO_STATUS[. = 1002]">
				Released
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="BO_STATUS"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:when>
	<xsl:otherwise>
			<xsl:choose>
			<xsl:when test="BO_STATUS[. = 1002]">
				Released
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="BO_STATUS"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
	</xsl:choose>
	</TD>
</xsl:when>
<xsl:otherwise>
	<TD width="9%"> <xsl:value-of select="ID"/>  </TD>
	<TD width="10%"> <xsl:value-of select="CLIENT_ID"/>  </TD>
	<TD width="9%"><xsl:value-of select="POA_ID"/>  </TD>
	<TD width="11%"> <xsl:value-of select="FROM_DATE"/>  </TD>
	<TD width="11%"> <xsl:value-of select="TO_DATE"/>  </TD>
	<TD width="11%"> <xsl:value-of select="REMARKS"/>  </TD>
	<TD width="10%"><xsl:value-of select="ENTRY_BY"/>  </TD>
	<TD width="33%">
		<xsl:attribute name="id">ERR<xsl:value-of select="CLIENT_ID"/>  
		</xsl:attribute>
	</TD>
	<TD width="10%"><xsl:attribute name="style">cursor:hand </xsl:attribute>
	<xsl:choose>
		<xsl:when test="BO_STATUS[. = 1001]">
					Catpured
		</xsl:when>
		<xsl:when test="BO_STATUS[. = 1002]">
					Released
		</xsl:when>
	</xsl:choose>
	</TD>
</xsl:otherwise>
</xsl:choose>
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
</xsl:template>
</xsl:stylesheet>

  