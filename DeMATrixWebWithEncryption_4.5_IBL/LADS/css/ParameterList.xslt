<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
var RowNo=0;

var retVal = new Object();
var lastRowSelected = null; 
function SetFirstValue(SubType,ACCT_ParamType,ACCT,GLOB_ParamType,GLOB,INTAPP_ParamType,INTAPP,IRRG_ParamType,IRRG,MAXP_ParamType,MAXP,ODLMT_ParamType,ODLMT)
{
	tACCT=ACCT;
	tGLOB=GLOB;
	tINTAPP=INTAPP;
	tIRRG=IRRG;
	tMAXP=MAXP;
	tODLMT=ODLMT;
	tACCTDesc=ACCT_ParamType;
}
function setReturnValueType(SubType,ACCT_ParamType,ACCT,GLOB_ParamType,GLOB,INTAPP_ParamType,INTAPP,IRRG_ParamType,IRRG,MAXP_ParamType,MAXP,ODLMT_ParamType,ODLMT)
{ 
		 //document.all("tableAcctType").style.display="inline";
		 //document.all("tableType").style.display="none";
		 document.all("hdnMode").value  = "AcctType";
		 //document.all("txtType").value  = SubType;
		 document.all("txtACCT").value  = ACCT;
		 document.all("txtGLOB").value = GLOB ;
		 document.all("txtINTAPP").value = INTAPP ;
		 document.all("txtIRRG").value = IRRG ;
		 document.all("txtMAXP").value = MAXP ;
		 document.all("txtODLMT").value = ODLMT ;
		 
		 document.all("txtACCTDesc").readOnly =true;
		 document.all("txtACCTDesc").style.display="none";
		 document.all("lblACCTDesc").style.display="none";
		 document.all("txtACCTDesc").value  = "";
		 document.all("txtACCT").readOnly =true;
		 
		 document.all("tdACCT").innerHTML  = "<b>Account Category : "  + ACCT_ParamType + "</b>";
		 //document.all("tdGLOB").innerText = GLOB_ParamType ;
		// document.all("tdINTAPP").innerText = INTAPP_ParamType ;
		 //document.all("tdIRRG").innerText = IRRG_ParamType ;
		 //document.all("tdMAXP").innerText = MAXP_ParamType ;
		 //document.all("tdODLMT").innerText = ODLMT_ParamType ;
		 
		 document.all("cmdSave").style.display ="none";
		 document.all("cmdUpdate").style.display ="inline";
		 document.all("cmdClear").style.display ="inline";
		 
		 //document.all("txtType").readOnly =true;
				
		 //document.all("txtACCT").onkeypress = new Function ("eventHandler('STRING','')") ;	
		 //document.all("txtGLOB").onkeypress = new Function ("eventHandler('NUMBER','')") ;	
		 //document.all("txtINTAPP").onkeypress = new Function ("eventHandler('NUMBER','')") ;	
		 //document.all("txtIRRG").onkeypress = new Function ("eventHandler('NUMBER','')") ;	
		 //document.all("txtMAXP").onkeypress = new Function ("eventHandler('NUMBER','')") ;	
		 //document.all("txtODLMT").onkeypress = new Function ("eventHandler('NUMBER','')") ;	
		 
}
function setReturnValue(PARAM_TYPE,PARAM_SUBTYPE,PARAM_DESC,PARAM_VALUE,ENTRY_BY,ENTRY_ON,LAST_MODIFIED_BY,LAST_MODIFIED_ON)
{ 
		 document.all("txtParamType").readOnly =true;
		 document.all("txtParamSubType").readOnly =true;
		 document.all("txtParamdesc").readOnly =true;
	     //document.all("tableAcctType").style.display="none";
		 //document.all("tableType").style.display="inline";
		 document.all("hdnMode").value  = "Type";	
		 document.all("txtParamType").value  = PARAM_TYPE;
		 document.all("txtParamSubType").value  = PARAM_SUBTYPE;
		 document.all("txtParamdesc").value = PARAM_DESC ;
		 document.all("txtParamValue").value = PARAM_VALUE ;
		 
		 document.all("cmdSave").style.display ="none";
		 document.all("cmdUpdate").style.display ="inline";
		 document.all("cmdClear").style.display ="inline";

		 if(PARAM_SUBTYPE == 'EXPORTPATH' || PARAM_SUBTYPE =='PLEDGEE_DPID') 
		 {
			 document.all("txtParamValue").onkeypress = new Function ("eventHandler('STRING','')") ;	
		 }
		 else if  (PARAM_SUBTYPE == 'PLEDGEE_CLIENTID')
		 {
			 document.all("txtParamValue").onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			 document.all("txtParamValue").maxLength=8;
		 }	 
		 else
		 {
			 document.all("txtParamValue").onkeypress = new Function ("eventHandler('STRING','')") ;	
		 }
}

</script>
</HEAD>
<font size="1">
<TABLE ID="tblPARAMS" BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>

<TH> TYPE</TH>
<TH> ACCOUNT CATEGORY </TH>
<TH> GLOBAL MARGIN </TH>
<TH> INTEREST APPLICABLE </TH>
<TH> IRREGULAR MARGIN </TH>
<TH> MAX. PERCENTAGE </TH>
<TH> OD LIMIT VALUE </TH>
</TR>

</THEAD>

<TBODY>
<xsl:for-each select="NewDataSet/PARAMS">
<TR bgcolor="#aabbcc" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>

<xsl:attribute name="onclick">
setReturnValueType('<xsl:value-of select="SubType"/>','<xsl:value-of select="ACCT_ParamType"/>','<xsl:value-of select="ACCT"/>','<xsl:value-of select="GLOB_ParamType"/>','<xsl:value-of select="GLOB"/>','<xsl:value-of select="INTAPP_ParamType"/>','<xsl:value-of select="INTAPP"/>','<xsl:value-of select="IRRG_ParamType"/>','<xsl:value-of select="IRRG"/>','<xsl:value-of select="MAXP_ParamType"/>','<xsl:value-of select="MAXP"/>','<xsl:value-of select="ODLMT_ParamType"/>','<xsl:value-of select="ODLMT"/>');
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;

</xsl:attribute>
<SCRIPT>
	if(RowNo==0)
	{
		RowNo=RowNo+1;
		SetFirstValue('<xsl:value-of select="SubType"/>','<xsl:value-of select="ACCT_ParamType"/>','<xsl:value-of select="ACCT"/>','<xsl:value-of select="GLOB_ParamType"/>','<xsl:value-of select="GLOB"/>','<xsl:value-of select="INTAPP_ParamType"/>','<xsl:value-of select="INTAPP"/>','<xsl:value-of select="IRRG_ParamType"/>','<xsl:value-of select="IRRG"/>','<xsl:value-of select="MAXP_ParamType"/>','<xsl:value-of select="MAXP"/>','<xsl:value-of select="ODLMT_ParamType"/>','<xsl:value-of select="ODLMT"/>');
	}
</SCRIPT>

<TD id="tdType"><xsl:value-of select="SubType"/> </TD>
<TD><xsl:value-of select="ACCT"/> </TD>
<TD><xsl:value-of select="GLOB"/> </TD>
<TD><xsl:value-of select="INTAPP"/> </TD>
<TD><xsl:value-of select="IRRG"/> </TD>
<TD><xsl:value-of select="MAXP"/> </TD>
<TD><xsl:value-of select="ODLMT"/> </TD>
</TR>
</xsl:for-each>


<TR>
</TR>
</TBODY>
</TABLE>
</font>

<font size="1">
<TABLE ID="tblPARAMS1" BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>

<TH> TYPE</TH>
<TH> PARAM TYPE </TH>
<TH> DESCRIPTION</TH>
<TH> VALUE</TH>
</TR>

</THEAD>

<TBODY>
<xsl:for-each select="NewDataSet/PARAMS1">
<TR bgcolor="#aabbcc" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>

<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="PARAM_TYPE"/>','<xsl:value-of select="PARAM_SUBTYPE"/>','<xsl:value-of select="PARAM_DESC"/>','<xsl:value-of select="PARAM_VALUE"/>','<xsl:value-of select="ENTRY_BY"/>','<xsl:value-of select="ENTRY_ON"/>','<xsl:value-of select="LAST_MODIFIED_BY"/>','<xsl:value-of select="LAST_MODIFIED_ON"/>');
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;

</xsl:attribute>

<TD id="tdType1">
<xsl:value-of select="PARAM_SUBTYPE"/>
</TD>
<TD>
<xsl:value-of select="PARAM_TYPE"/>
</TD>
<TD>
<xsl:value-of select="PARAM_DESC"/></TD>
<TD> 
<xsl:value-of select="PARAM_VALUE"/>
</TD>
</TR>
</xsl:for-each>


<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  