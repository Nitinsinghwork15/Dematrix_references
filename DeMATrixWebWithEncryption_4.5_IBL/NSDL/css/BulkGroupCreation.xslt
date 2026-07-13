<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:key name="GROUP_ID_KEY" match="GROUPS" use="TEMP_GROUP_NO"/>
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
function setReturnValue(CLIENT_ID)
{ 
     	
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
<xsl:apply-templates select="NewDataSet" mode="GROUP_GROUP_ID"/>
</BODY>
</HTML>
</xsl:template>
	<xsl:template match="NewDataSet" mode="GROUP_GROUP_ID">
		<font size="1">
			<TABLE BORDER="1" WIDTH="100%" cellSpacing="0" cellPadding="0"> 				
				<THEAD ALIGN="CENTER" >
					<TR BGCOLOR="SILVER">	
						<TD ><B>Select</B></TD>						
						<TD ALIGN="CENTRE" WIDTH="5%"><B>Check</B></TD>
						<TD WIDTH="10%"><B>Client Id</B></TD>
						<TD WIDTH="10%"><B>Status</B></TD>
						<TD WIDTH="25%"><B>Client Name</B></TD>
						<TD WIDTH="10%"><B>PAN</B></TD>
						<TD WIDTH="43%"><B>Address</B></TD>	
					</TR>
					</THEAD>					
					<xsl:for-each select="GROUPS[count(. | key('GROUP_ID_KEY',TEMP_GROUP_NO)[1])=1]">										
					<script> RecordCount = 0;</script>	
					<TBODY>							
							<TR class="XMLgridRow" valign="top">	
							<TD ALIGN="CENTER" VALIGN="MIDDLE">
								<xsl:if test="(GROUP_ID !='null' or GROUP_ID != '' )">
									<input type="checkBox" >
										<xsl:attribute name="id">chkGroups<xsl:value-of select="TEMP_GROUP_NO" /></xsl:attribute>										
										<xsl:attribute name="name">chkGroups</xsl:attribute>
										<xsl:attribute name="value"><xsl:value-of select="GROUP_ID" /></xsl:attribute>		  
										<xsl:attribute name="onclick">
											SelectClientsGroup(<xsl:value-of select="TEMP_GROUP_NO" />);																						
										</xsl:attribute>
									</input>
									<br>Group Id: <br><xsl:value-of select="GROUP_ID" /></br></br>
								</xsl:if> 								
							</TD>
							<TD COLSPAN="7">
							<TABLE BORDER="1" WIDTH="100%" cellSpacing="0" cellPadding="0" style="BORDER-RIGHT:#aabbcc 1px solid; BORDER-LEFT: 0px solid; BORDER-BOTTOM:STEELBLUE 1px solid">														
							<TR bgcolor="#aabbdd" valign="top">								
								<TD colspan="6">
									<xsl:if test="(GROUP_NAME !='null' or GROUP_NAME != '' )">									
										Group Name: <xsl:value-of select="GROUP_NAME" />
									</xsl:if> 
								</TD>
							</TR>							
							<xsl:for-each select="key('GROUP_ID_KEY', TEMP_GROUP_NO)">
								<script> RecordCount = RecordCount + 1;</script>																
								<TR class="XMLgridRow" valign="middle">									
									<xsl:attribute name="onclick">										
										if(lastRowSelected != null)
											lastRowSelected.className="XMLgridRow";
										this.className="XMLgridRow_selected";
										lastRowSelected = this; 
									</xsl:attribute>
									<xsl:attribute name="ondblclick">										
										if(lastRowSelected != null)
											lastRowSelected.className="XMLgridRow";
										this.className="XMLgridRow_selected";
										lastRowSelected = this;
										window.close();
									</xsl:attribute>																											
									<TD WIDTH="5%" ALIGN="CENTER">
									<xsl:if test="(STATUS !='Exempted')">
										<input type="checkBox" >
											<xsl:attribute name="id">chkClients<xsl:value-of select="TEMP_GROUP_NO" /></xsl:attribute>
											<xsl:attribute name="name">chkClients</xsl:attribute>
											<xsl:attribute name="value"><xsl:value-of select="CLIENT_ID" />|<xsl:value-of select="TEMP_GROUP_NO" />@<xsl:value-of select="GROUP_ID" /></xsl:attribute>		  					
											<xsl:attribute name="onclick">												
												SelectGroup(this,<xsl:value-of select="TEMP_GROUP_NO" />);																								
											</xsl:attribute>
										</input>	  
									</xsl:if>
									</TD>
									<TD WIDTH="10%"><xsl:value-of select="CLIENT_ID" /></TD>
									<TD WIDTH="10%"><xsl:value-of select="STATUS" /></TD>
									<TD WIDTH="25%"><xsl:value-of select="FIRST_HOLDER_NAME" /></TD>
									<TD WIDTH="10%"><xsl:value-of select="FIRST_HOLDER_PAN" /></TD>
									<TD WIDTH="43%"><xsl:value-of select="FIRST_HOLDER_ADDRESS" /></TD>		   
								</TR>		
																	
							</xsl:for-each>				
							</TABLE>
							</TD>
							</TR>
							
						</TBODY>
				</xsl:for-each>
			</TABLE>
		</font>
	</xsl:template>
</xsl:stylesheet>


  