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

function setFirstRowSettings(
								BO_STATUS,
								CREATION,
								POA_CREATION_DATE,
								POA_DEACTIVATION_DATE,
								MAPPING_STATUS1
							)
{
	
	
	
	if(CREATION=="Y")
	{
		document.all("txtPOAID_Current").readOnly=false;
		document.all("txtActivationDate_Current").readOnly=false;
		document.all("txtDeActivationDate_Current").readOnly=true;
	}

	if(CREATION=="N")
	{
		document.all("txtPOAID_Current").readOnly=true;
		document.all("txtActivationDate_Current").readOnly=true;
		document.all("txtDeActivationDate_Current").readOnly=true;
		
	}

	if(CREATION=="Y" &amp;&amp; (BO_STATUS==1002 || BO_STATUS==1004 || BO_STATUS==1003 || BO_STATUS==1013 ))
	{
		document.all("txtPOAID_Current").readOnly=true;
		document.all("txtActivationDate_Current").readOnly=true;
		document.all("txtDeActivationDate_Current").readOnly=true;
	}
		
	if(CREATION=="N" &amp;&amp; (BO_STATUS==1001 || BO_STATUS==1006 ))
	{
		document.all("txtDeActivationDate_Current").readOnly=false;
	}
	
	if(BO_STATUS==1007  &amp;&amp; POA_DEACTIVATION_DATE=="dd/mm/yyyy")
	{
		document.all("txtDeActivationDate_Current").readOnly=false;
	}
}					

function setSecondRowSettings(
								BO_STATUS,
								CREATION,
								POA_CREATION_DATE,
								POA_DEACTIVATION_DATE,
								MAPPING_STATUS1
							 )
{
	if(BO_STATUS==1001 || BO_STATUS==1007 || BO_STATUS==1006)
	{
		document.all("txtPOAID_New").readOnly=false;
		document.all("txtActivationDate_New").readOnly=false;
		document.all("txtDeActivationDate_New").readOnly=true;
	}
}		

</script>
<BODY>
<font size="1">
<TABLE id="PoaClientDetails" BORDER="1" width="100%">
<THEAD BGCOLOR="SILVER">
	
	<tr>
		<TH rowspan="2">Mapping ID</TH>  
		<TH rowspan="2">CLIENT ID</TH>   
		<TH rowspan="2">Holder</TH>   
		<TH rowspan="2">Name</TH>   	
		<TH rowspan="2">POA ID</TH>
		<TH rowspan="2">POA Type</TH>
		<TH colspan="3">Mapping</TH>
	</tr>
	<tr>
		<TH>Activation Date</TH>
		<TH>Deactivation Date</TH>
		<TH>Status</TH>
	</tr>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/POADetails">
<script> RecordCount = RecordCount + 1;
		document.all("hdnCreation").value='<xsl:value-of select='CREATION'/>';
</script>

<TR class="XMLgridRow" style="DISPLAY: inline">
<xsl:if test="position() = 1"> 
	<xsl:attribute name="id"></xsl:attribute>
</xsl:if>

<xsl:if test="position() = 2"> 
	<xsl:attribute name="id">AddNew</xsl:attribute>
</xsl:if>


<font size="2">

	<TD>
		<xsl:if test="position() = 1"> 
			<span id="spnMappingIDCurrent"><xsl:value-of select="MAPPING_ID"/></span>
		</xsl:if>
			
		<xsl:if test="position() = 2"> 
			<span id="spnMappingIDNew"><xsl:value-of select="MAPPING_ID"/></span>
		</xsl:if>
	</TD>

	<TD>	<xsl:value-of select="CLIENT_ID"/> 
		
					<input type="checkBox" style="display:none">
						<xsl:if test="position() = 1">
							<xsl:attribute name="id">chk_Current</xsl:attribute>
						</xsl:if>
						<xsl:if test="position() = 2">
							<xsl:attribute name="id">chk_New</xsl:attribute>
						</xsl:if>

						<xsl:if test="position() = 1">
							<xsl:attribute name="name">chk_Current</xsl:attribute>
						</xsl:if>
						<xsl:if test="position() = 2">
							<xsl:attribute name="name">chk_New</xsl:attribute>
						</xsl:if>
						<xsl:attribute name="VALUE"><xsl:value-of select="POA_CREATION_DATE1"/></xsl:attribute>
						<xsl:attribute name="checked">true</xsl:attribute>
					</input>				
		
	</TD>
	
	<TD align="center"><xsl:value-of select="HOLDER_INDICATOR"/></TD>
	
	<TD id="Holder_Name"><xsl:value-of select="HOLDER_NAME"/></TD>
	
	<TD>
		
		<xsl:if test="position() = 1"> 
			<input type="text" class="inputtext" style="WIDTH: 78px; HEIGHT: 20px;BACKGROUND-COLOR:#aabbcc"  maxLength="100">
				<xsl:attribute name="id">txtPOAID_Current</xsl:attribute>
				<xsl:attribute name="name">txtPOAID_Current</xsl:attribute>
				<xsl:attribute name="readonly">true</xsl:attribute>
				<xsl:attribute name="value"> <xsl:value-of select="POA_ID"/>  </xsl:attribute>
			    <xsl:attribute name="onkeypress">eventHandler('NUMBER','')</xsl:attribute>
			    <xsl:attribute name="onChange">GetPOAType(this,'spnPOATypeCurrent')</xsl:attribute>
			</input>
		</xsl:if>	
				
			
		<xsl:if test="position() = 2"> 
			<input type="text" class="inputtext" style="WIDTH: 78px; HEIGHT: 20px;BACKGROUND-COLOR:#aabbcc"  maxLength="100">
				<xsl:attribute name="id">txtPOAID_New</xsl:attribute>
				<xsl:attribute name="name">txtPOAID_New</xsl:attribute>
				<xsl:attribute name="value"> <xsl:value-of select="POA_ID"/>  </xsl:attribute>
				<xsl:attribute name="readonly">true</xsl:attribute>
			    <xsl:attribute name="onkeypress">eventHandler('NUMBER','') </xsl:attribute>
			    <xsl:attribute name="onChange">GetPOAType(this,'spnPOATypeNew')</xsl:attribute>
			</input>		
		</xsl:if>	
	</TD>
	
	<TD>
		<xsl:if test="position() = 1"> 
			<span id="spnPOATypeCurrent"><xsl:value-of select="POA_TYPE"/></span>
		</xsl:if>
			
		<xsl:if test="position() = 2"> 
			<span id="spnPOATypeNew"><xsl:value-of select="POA_TYPE"/></span>
		</xsl:if>
	</TD>
	
	<td>
	
		<xsl:if test="position() = 1"> 
			<input type="text" class="inputtext" style="WIDTH: 78px; HEIGHT: 20px;BACKGROUND-COLOR:#aabbcc"  maxLength="8">
				<xsl:attribute name="id">txtActivationDate_Current</xsl:attribute>
				<xsl:attribute name="id">txtActivationDate_Current</xsl:attribute>
				<xsl:attribute name="readonly">true</xsl:attribute>
				<xsl:attribute name="value"> <xsl:value-of select="POA_CREATION_DATE"/>  </xsl:attribute>
				<xsl:attribute name="onkeypress">date_onkeydown(); </xsl:attribute>
			</input>
		</xsl:if>		
			
				
		<xsl:if test="position() = 2"> 			
			<input type="text" class="inputtext" style="WIDTH: 78px; HEIGHT: 20px;BACKGROUND-COLOR:#aabbcc"  maxLength="8">		
				<xsl:attribute name="id">txtActivationDate_New</xsl:attribute>
				<xsl:attribute name="id">txtActivationDate_New</xsl:attribute>
				<xsl:attribute name="readonly">true</xsl:attribute>
				<xsl:attribute name="value"> <xsl:value-of select="POA_CREATION_DATE"/>  </xsl:attribute>
				<xsl:attribute name="onkeypress">date_onkeydown(); </xsl:attribute>				
			</input>				
		</xsl:if>		
	</td>
	
	<td>
		<xsl:if test="position() = 1"> 			
			<input type="text" class="inputtext" style="WIDTH: 78px; HEIGHT: 20px;BACKGROUND-COLOR:#aabbcc"  maxLength="10">
				<xsl:attribute name="id">txtDeActivationDate_Current</xsl:attribute>	
				<xsl:attribute name="name">txtDeActivationDate_Current</xsl:attribute>
				<xsl:attribute name="readonly">true</xsl:attribute>
				<xsl:attribute name="value"> <xsl:value-of select="POA_DEACTIVATION_DATE"/>  </xsl:attribute>
				<xsl:attribute name="onkeypress">date_onkeydown(); </xsl:attribute>
			</input>				
		</xsl:if>				

		<xsl:if test="position() = 2">				
			<input type="text" class="inputtext" style="WIDTH: 78px; HEIGHT: 20px;BACKGROUND-COLOR:#aabbcc"  maxLength="10">		
				<xsl:attribute name="id">txtDeActivationDate_New</xsl:attribute>
				<xsl:attribute name="name">txtDeActivationDate_New</xsl:attribute>
				<xsl:attribute name="value"> <xsl:value-of select="POA_DEACTIVATION_DATE"/>  </xsl:attribute>
				<xsl:attribute name="readonly">true</xsl:attribute>
				<xsl:attribute name="onkeypress">date_onkeydown(); </xsl:attribute>
			</input>			
		</xsl:if>
	</td>
	
	<td><xsl:value-of select="MAPPING_STATUS"/></td>
	
</font>
</TR>
</xsl:for-each>

</TBODY>
</TABLE>
<br/>
<TABLE style="WIDTH: 100%;" BORDER="1" >
<TBODY>
<!--<tr style="WIDTH: 50%;HEIGHT: 10%">
<td colspan="8"></td>
</tr>
-->

<xsl:for-each select="NewDataSet/POADetails">

			<xsl:if test="position() = 1"> 
				<script>
						setFirstRowSettings(
											'<xsl:value-of select="BO_STATUS"/>',
											'<xsl:value-of select="CREATION"/>',
											'<xsl:value-of select="POA_CREATION_DATE"/>',
											'<xsl:value-of select="POA_DEACTIVATION_DATE"/>',
											'<xsl:value-of select="MAPPING_STATUS1"/>'
											);
				</script>
			</xsl:if>
			<xsl:if test="position() = 2"> 
				<script>setSecondRowSettings(
											'<xsl:value-of select="BO_STATUS"/>',
											'<xsl:value-of select="CREATION"/>',
											'<xsl:value-of select="POA_CREATION_DATE"/>',
											'<xsl:value-of select="POA_DEACTIVATION_DATE"/>',
											'<xsl:value-of select="MAPPING_STATUS1"/>'				
											);
				</script>
			</xsl:if>		

</xsl:for-each>

<THEAD BGCOLOR="SILVER">
<TH colspan="9">Audit Trail</TH>
	<tr>
		<TH>Mapping ID</TH>
		<TH>Entry By</TH>
		<TH>Entry On</TH>
		<TH>Authorized By</TH>
		<TH>Authorized On</TH>
		<TH>Last Modified By</TH>
		<TH>Last Modified On</TH>
		<TH colspan="2">Remarks</TH>
	</tr>
	
</THEAD>
<xsl:for-each select="NewDataSet/POADetails">
	<TR class="XMLgridRow"  >
			<TD align="center"><xsl:value-of select="MAPPING_ID"/></TD>
			<TD align="center"><xsl:value-of select="ENTRY_BY"/></TD>
			<TD align="center"><xsl:value-of select="ENTRY_ON"/></TD>
			<TD align="center"><xsl:value-of select="AUTH_BY"/></TD>		
			<TD align="center"><xsl:value-of select="AUTH_ON"/></TD>
			<TD align="center"><xsl:value-of select="LAST_MODIFIED_BY"/></TD>
			<TD align="center"><xsl:value-of select="LAST_MODIFIED_ON"/></TD>	
			<TD align="left" colspan="2"><xsl:value-of select="REMARKS"/></TD>	
	</TR>		
</xsl:for-each>

<TR STYLE="WIDTH: 50%;HEIGHT: 10%">
	<TD COLSPAN="9"></TD>
</TR>

<THEAD BGCOLOR="SILVER">
	<TH align="left" colspan="9"><b>Note**</b></TH>
</THEAD>	

<TR class="XMLgridRow"  > 
	<td colspan="9"><b>Please Note That Activation And Deactivation Date is the Date on which Details Accepted By NSDL.</b></td>
</TR>		
</TBODY>
</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  
