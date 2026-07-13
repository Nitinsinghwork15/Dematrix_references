<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:key name="KEYVALUE_KEY" match="KEY_VALUE" use="KEY"/>
<xsl:template match="/">
<HTML> 
<HEAD>
<script>
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
var lastGroupIdSelected = null;
var iCount = 0;

function window_cancel() {
	lastRowSelected = null; 	
    window.returnValue =  null;	
    return false;     
} 
function setReturnValue(sValue)
{ 
   alert(sValue);
   document.all("hdnKeyValue").value=sValue;
   if(sValue="Y")
   document.all("OptKey").checked=true;
}
function SelectGroup(mCtrl,TempGroupId)
{		
	
}

function window_onunload() {
    if(lastRowSelected != null)
	window.returnValue = retVal;
	else window.returnValue = null;	
    return true;    
}
function Row_ondblclick()
{
	window_onunload()
}
</script>
</HEAD>
<BODY onunload="return window_onunload();">
<xsl:apply-templates select="NewDataSet" mode="GROUP_GROUP_ID" />
</BODY>
</HTML>
</xsl:template>
	<xsl:template match="NewDataSet" mode="GROUP_GROUP_ID">
		<font size="1">
			<TABLE BORDER="1" WIDTH="100%" cellSpacing="0" cellPadding="0"> 				
				<THEAD ALIGN="CENTER" >
					<TR BGCOLOR="SILVER">	
											
						
						<TD><B>VALUE</B></TD>
						<TD><B>KEY DESC</B></TD>
						<TD><B>OPTION VALUE</B></TD>
						<TD><B>OPTION</B></TD>
							
					</TR>
					</THEAD>					
					<xsl:for-each select="KEY_VALUE[count(. | key('KEYVALUE_KEY',KEY)[1])=1]">										
					<script> RecordCount = 0;</script>	
					<!--<TBODY>							
							<TR bgcolor="#aabbcc" valign="top">	
							
								<xsl:attribute name="onmouseover">//this.bgColor="red";
								</xsl:attribute>
								<xsl:attribute name="onmouseout">//this.bgColor="#999900";
								</xsl:attribute>
								<xsl:attribute name="style">cursor:hand
								</xsl:attribute>
								<xsl:attribute name="onclick">
								setReturnValue('<xsl:value-of select="VALUE"/>');

								if(lastRowSelected != null)
									lastRowSelected.bgColor="#aabbcc";
								this.bgColor="ButtonFace";
								lastRowSelected = this;
								</xsl:attribute>	
													
							
							<TD><xsl:value-of select="KEY"/></TD>
							<TD COLSPAN="7">
							<TABLE BORDER="1" WIDTH="100%" cellSpacing="0" cellPadding="0" style="BORDER-RIGHT:#aabbcc 1px solid; BORDER-LEFT: 0px solid; BORDER-BOTTOM:STEELBLUE 1px solid">														
							<TR bgcolor="#aabbdd" valign="top">								
								<TD colspan="5">
								</TD>
							</TR>						
							<xsl:for-each select="key('KEYVALUE_KEY',KEY)">
								<script> RecordCount = RecordCount + 1;</script>																
								<TR bgcolor="#aabbcc" valign="middle">
								
																
									<TD WIDTH="9%"><xsl:value-of select="VALUE"/></TD>
									<TD WIDTH="15%"><xsl:value-of select="KEY_DESCRIPTION"/></TD>
									<TD WIDTH="10%"><xsl:value-of select="OPTION"/></TD>
									<TD WIDTH="10%" ALIGN="CENTER" VALIGN="MIDDLE">
									<xsl:if test="(OPTION[. != ''])" >
										<input type="radio" >
										<xsl:attribute name="id">OptKey</xsl:attribute>
										<xsl:attribute name="name">OptKey</xsl:attribute>
										<xsl:attribute name="value"><xsl:value-of select="KEY" />~<xsl:value-of select="OPTION" /></xsl:attribute>
										</input>
								    </xsl:if>							
									</TD>
								</TR>		
							</xsl:for-each>				
							</TABLE>
							</TD>
							</TR>
						</TBODY>-->
						<TBODY>							
							<TR bgcolor="#aabbcc" valign="top">	
							<TD colspan="4"><B>KEY: </B><xsl:value-of select="KEY"/></TD>
							<!--<TD>
							<TABLE BORDER="1" WIDTH="100%" cellSpacing="0" cellPadding="0" style="BORDER-RIGHT:#aabbcc 1px solid; BORDER-LEFT: 0px solid; BORDER-BOTTOM:STEELBLUE 1px solid">														
								-->					
							<xsl:for-each select="key('KEYVALUE_KEY',KEY)">
								<script> RecordCount = RecordCount + 1;</script>																
								<TR bgcolor="#aabbcc" valign="middle">
									<TD><xsl:value-of select="VALUE"/></TD>
									<TD><xsl:value-of select="KEY_DESCRIPTION"/></TD>
									<TD><xsl:value-of select="OPTION"/></TD>
									<TD WIDTH="10%" ALIGN="CENTER" VALIGN="MIDDLE">
									<xsl:if test="(OPTION[. != ''])" >
										<input type="radio" >
										<xsl:attribute name="id">OptKey</xsl:attribute>
										<xsl:attribute name="name">OptKey</xsl:attribute>
										<xsl:attribute name="value"><xsl:value-of select="KEY" />~<xsl:value-of select="OPTION" /></xsl:attribute>
										</input>
								    </xsl:if>							
									</TD>
								</TR>			
							</xsl:for-each>				
							<!--</TABLE>
							</TD>-->	
							</TR>
						</TBODY>
						
				</xsl:for-each>
			</TABLE>
		</font>
	</xsl:template>
</xsl:stylesheet>


  