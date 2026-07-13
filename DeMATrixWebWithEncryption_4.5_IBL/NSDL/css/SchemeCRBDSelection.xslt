<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<HEAD>
<script>
var RecordCount =0;
var SelectedCRBD = "";
var Preference = "";
function chk_onClick(EventCode,selection,bchkFlag,ChekBox,OpType)
{	

	SelectedCRBD = document.all("chkEventCode"+EventCode).value;	
	try
	{	
	Preference = "?"+document.getElementById(EventCode+"lstPrefType").value;
	}
	catch(e)
	{
		Preference = "? ";	
	}
	
	//alert("SelectedCRBD1 :"+SelectedCRBD);
	if(bchkFlag == true)
	{					
			if(OpType == "C")
			{
				SelectedCRBD =  SelectedCRBD.toString().replace("$N","$Y")
			}
			else if(OpType == "R")
			{
				SelectedCRBD =  SelectedCRBD.toString().replace("%N","%Y")
			}
			else if(OpType == "B")
			{
				SelectedCRBD =  SelectedCRBD.toString().replace("~N","~Y")
			}	
			else if(OpType == "D")
			{
				SelectedCRBD =  SelectedCRBD.toString().replace("@N","@Y")
			}
			else if(OpType == "M")
			{
			
				SelectedCRBD =  SelectedCRBD.toString().replace(">N",">Y")
			}
			else if(OpType == "S")
			{
				SelectedCRBD =  SelectedCRBD.toString().replace("^N","^Y")
			}
			else if(OpType == "P")
			{			
				if(Preference == "?B")
				{
					SelectedCRBD =  SelectedCRBD.toString().replace("?S",Preference)	
				}
				if(Preference == "?S")
				{
					SelectedCRBD =  SelectedCRBD.toString().replace("?B",Preference)	
				}
			}
			else if(OpType == "N")
			{
			
				SelectedCRBD =  SelectedCRBD.toString().replace("?N","?Y")
			}
			else if(OpType == "A")
			{
			
				SelectedCRBD =  SelectedCRBD.toString().replace("`N","`Y")
			}
	}
	else
	{		
			if(OpType == "C")
			{
				SelectedCRBD =  SelectedCRBD.toString().replace("$Y","$N")
			}
			else if(OpType == "R")
			{
				SelectedCRBD =  SelectedCRBD.toString().replace("%Y","%N")
			}
			else if(OpType == "B")
			{
				SelectedCRBD =  SelectedCRBD.toString().replace("~Y","~N")
			}	
			else if(OpType == "D")
			{
				SelectedCRBD =  SelectedCRBD.toString().replace("@Y","@N")
			}
			else if(OpType == "M")
			{
		
				SelectedCRBD =  SelectedCRBD.toString().replace(">Y",">N")
			}
			else if(OpType == "S")
			{
				SelectedCRBD =  SelectedCRBD.toString().replace("^Y","^N")
			}
			else if(OpType == "P")
			{
				if(Preference == "?B")
				{
					SelectedCRBD =  SelectedCRBD.toString().replace("?S",Preference)	
				}
				if(Preference == "?S")
				{
					SelectedCRBD =  SelectedCRBD.toString().replace("?B",Preference)	
				}				
			}
			else if(OpType == "N")
			{
		
				SelectedCRBD =  SelectedCRBD.toString().replace("?Y","?N")
			}
			else if(OpType == "A")
			{
			
				SelectedCRBD =  SelectedCRBD.toString().replace("`Y","`N")
			}
			
	}
	
	//alert(SelectedCRBD);
	document.all("chkEventCode"+EventCode).value = SelectedCRBD;
	document.all("hdnCsvCRBD").value = SelectedCRBD;
	

	
	<!--alert("SelectedCRBD final: "+SelectedCRBD);-->
	
}

</script>
</HEAD>
<BODY>
<font size="1">
<SPAN style="overflow=auto; WIDTH: 100%; HEIGHT: 280px; BORDER-LEFT-COLOR: black; BORDER-BOTTOM-COLOR: black; WIDTH: 100%; BORDER-TOP-COLOR: black;  BORDER-RIGHT-COLOR: black;">
<TABLE BORDER="1" WIDTH="100%"> 
		<TR ALIGN="CENTER" BGCOLOR="SILVER">
			<TD width="10%" rowspan="2">Select
				<input type="checkBox" >
					<xsl:attribute name="id">chkSelectAll</xsl:attribute>
					<xsl:attribute name="name">chkSelectAll</xsl:attribute>
					<xsl:attribute name="value">ALL</xsl:attribute>
					<xsl:attribute name="onclick">chkSelectAllCheckBoxes(this.checked)</xsl:attribute>
				</input>
			</TD>
			<TD width="30%" rowspan="2">DESCRIPTION</TD>
			<TD width ="70%" colspan="8">CHARGE</TD>
			
		</TR>
		<TR  ALIGN="CENTER" BGCOLOR="SILVER">
			<TD width="10%">CANCELLATION</TD>
			<TD width="10%">REJECTION</TD>
			<TD width="10%">IS_BONDED</TD>
			<TD width="10%">MUTUAL FUND</TD>
			<TD width="10%">IS_DISCOUNTED</TD>
			<TD width="10%">SPEEDE</TD>
			<TD width="10%">IS SPECIAL TARGET ACCT</TD>
			<TD width="10%">SEPERATE CHARGE FOR BSDA </TD>
			
			
		</TR>
<xsl:for-each select="NewDataSet/SCHEME_CRBD_SELECTION">
	<TR class="XMLgridRow">
				<TD width="10%">	
				
						<input type="checkBox">
							<xsl:attribute name="id">chkEventCode<xsl:value-of select="EVENT_CODE" /></xsl:attribute>
							<xsl:attribute name="name">chkEventCode</xsl:attribute>							
							<xsl:attribute name="value"><xsl:value-of select="EVENT_CODE" />$<xsl:value-of select="CANC_SEL" />%<xsl:value-of select="REJ_SEL" />~<xsl:value-of select="BOND_SEL" />@<xsl:value-of select="DISC_SEL" />^<xsl:value-of select="SPEEDE_SEL" />><xsl:value-of select="IS_MF_SEL" />?<xsl:value-of select="IS_SPECIAL_TARGET_ACCT_SEL" />`<xsl:value-of select="BSDA_SEL" /></xsl:attribute> <!--modified BSDA to BSDA_SEL to fix bug [5106] [PPS:11-03-2013]-->
							<xsl:choose>
								<xsl:when test="EVT_SEL[. = 'Y']">
									<xsl:attribute name="checked"> true</xsl:attribute>
								</xsl:when>
							</xsl:choose>	
						</input>
						
					</TD>
				
					<TD name="Desc" width="50%">
						<xsl:value-of select="DESCRIPTION" />
					</TD>
					
					<TD width="10%" ALIGN="CENTER">
							<xsl:choose>
							<xsl:when test="CANCELLATION[. = 'Y']">
								<input type="checkBox">
								<xsl:attribute name="id">chkCancel</xsl:attribute>
								<xsl:attribute name="name">chkCancel</xsl:attribute>
								<xsl:attribute name="value"><xsl:value-of select="CANCELLATION" /></xsl:attribute>
								<xsl:attribute name="onclick">chk_onClick('<xsl:value-of select="EVENT_CODE" />','<xsl:value-of select="CANCELLATION" />',this.checked,this,"C");</xsl:attribute>
							<xsl:choose>
								<xsl:when test="CANC_SEL[. = 'Y']">
									<xsl:attribute name="checked"> true</xsl:attribute>
								</xsl:when>
							</xsl:choose>	

							</input>
							</xsl:when>
							<xsl:otherwise>
							</xsl:otherwise>
							</xsl:choose>
					</TD>
					<TD width="10%" ALIGN="CENTER">
						<xsl:choose>
							<xsl:when test="REJECTION[. = 'Y']">
								<input type="checkBox">
									<xsl:attribute name="id">chkReject</xsl:attribute>
									<xsl:attribute name="name">chkReject</xsl:attribute>
									<xsl:attribute name="value"><xsl:value-of select="REJECTION" /></xsl:attribute>
									<xsl:attribute name="onclick">chk_onClick('<xsl:value-of select="EVENT_CODE" />','<xsl:value-of select="REJECTION" />',this.checked,this,"R");</xsl:attribute>
									<xsl:choose>
										<xsl:when test="REJ_SEL[. = 'Y']">
											<xsl:attribute name="checked"> true</xsl:attribute>
										</xsl:when>
									</xsl:choose>	
										
								</input>
							</xsl:when>
							<xsl:otherwise>
							</xsl:otherwise>
							</xsl:choose>
					</TD>
					<TD width="10%" ALIGN="CENTER">	
						<xsl:choose>
							<xsl:when test="IS_BONDED[. = 'Y']">
							<input type="checkBox">
								<xsl:attribute name="id">chkBonded</xsl:attribute>
								<xsl:attribute name="name">chkBonded</xsl:attribute>
								<xsl:attribute name="value"><xsl:value-of select="IS_BONDED" /></xsl:attribute>
								<xsl:attribute name="onclick">chk_onClick('<xsl:value-of select="EVENT_CODE" />','<xsl:value-of select="IS_BONDED" />',this.checked,this,"B");</xsl:attribute>
								<xsl:choose>
								<xsl:when test="BOND_SEL[. = 'Y']">
									<xsl:attribute name="checked"> true</xsl:attribute>
								</xsl:when>
							</xsl:choose>	

							</input>
							</xsl:when>
							<xsl:otherwise>
							</xsl:otherwise>
							</xsl:choose>
					</TD>
					<TD width="10%" ALIGN="CENTER">	
							<xsl:choose>
							<xsl:when test="IS_MF[. = 'Y']">
							<input type="checkBox">
								<xsl:attribute name="id">chkMF</xsl:attribute>
								<xsl:attribute name="name">chkMF</xsl:attribute>
								<xsl:attribute name="value"><xsl:value-of select="IS_MF" /></xsl:attribute>
								<xsl:attribute name="onclick">chk_onClick('<xsl:value-of select="EVENT_CODE" />','<xsl:value-of select="IS_MF" />',this.checked,this,"M");</xsl:attribute>
								<xsl:choose>
								<xsl:when test="IS_MF_SEL[. = 'Y']">
									<xsl:attribute name="checked"> true</xsl:attribute>
								</xsl:when>
								</xsl:choose>
							</input>
							</xsl:when>
							<xsl:otherwise>
							</xsl:otherwise>
							</xsl:choose>						
					</TD>	
					<TD width="10%" ALIGN="CENTER">	
							<xsl:choose>
							<xsl:when test="IS_DISCOUNTED[. = 'Y']">
							<input type="checkBox">
								<xsl:attribute name="id">chkDiscounted</xsl:attribute>
								<xsl:attribute name="name">chkDiscounted</xsl:attribute>
								<xsl:attribute name="value"><xsl:value-of select="IS_DISCOUNTED" /></xsl:attribute>
								<xsl:attribute name="onclick">chk_onClick('<xsl:value-of select="EVENT_CODE" />','<xsl:value-of select="IS_DISCOUNTED" />',this.checked,this,"D");</xsl:attribute>
								<xsl:choose>
								<xsl:when test="DISC_SEL[. = 'Y']">
									<xsl:attribute name="checked"> true</xsl:attribute>
								</xsl:when>
								</xsl:choose>
							</input>
							</xsl:when>
							<xsl:otherwise>
							</xsl:otherwise>
							</xsl:choose>						
					</TD>
					<TD width="10%" ALIGN="CENTER">	
							<xsl:choose>
							<xsl:when test="IS_SPEEDE[. = 'Y']">
							<input type="checkBox">
								<xsl:attribute name="id">chkSpeede</xsl:attribute>
								<xsl:attribute name="name">chkSpeede</xsl:attribute>
								<xsl:attribute name="value"><xsl:value-of select="IS_SPEEDE" /></xsl:attribute>
								<xsl:attribute name="onclick">chk_onClick('<xsl:value-of select="EVENT_CODE" />','<xsl:value-of select="IS_SPEEDE" />',this.checked,this,"S");</xsl:attribute>
								<xsl:choose>
									<xsl:when test="SPEEDE_SEL[. = 'Y']">
										<xsl:attribute name="checked"> true</xsl:attribute>
									</xsl:when>
								</xsl:choose>
							</input>
							</xsl:when>
							<xsl:otherwise>
							</xsl:otherwise>
							</xsl:choose>						
					</TD>
				<!--	<TD width ="10%" ALIGN="CENTER">
						<xsl:choose>
						<xsl:when test="IS_SPEEDE[. = 'Y']">
						<SELECT name="lstPrefType">
							<xsl:attribute name="id"><xsl:value-of select="EVENT_CODE" />lstPrefType</xsl:attribute>
							<xsl:attribute name="name">lstPrefType</xsl:attribute>
							<xsl:attribute name="value"><xsl:value-of select="PREFERENCE" /></xsl:attribute>													
							<xsl:attribute name="onchange">chk_onClick('<xsl:value-of select="EVENT_CODE" />',this.value,true,this,"P");</xsl:attribute>
							<OPTION value="S">
								<xsl:choose>
									<xsl:when test="PREFERENCE[. = 'S']">
										<xsl:attribute name="selected">selected</xsl:attribute>
									</xsl:when>
								</xsl:choose>SPEEDE</OPTION>
							<OPTION value="B">
								<xsl:choose>
									<xsl:when test="PREFERENCE[. = 'B']">
										<xsl:attribute name="selected">selected</xsl:attribute>
									</xsl:when>
								</xsl:choose>BOND</OPTION>						
						</SELECT>
						</xsl:when>
						</xsl:choose>
						
					</TD>		-->
					<TD width="10%" ALIGN="CENTER">	
							<xsl:choose>
							<xsl:when test="IS_SPECIAL_TARGET_ACCT[. = 'Y']">
							<input type="checkBox">
								<xsl:attribute name="id">chkSpecialAcct</xsl:attribute>
								<xsl:attribute name="name">chkSpecialAcct</xsl:attribute>
								<xsl:attribute name="value"><xsl:value-of select="IS_SPECIAL_TARGET_ACCT" /></xsl:attribute>
								<xsl:attribute name="onclick">chk_onClick('<xsl:value-of select="EVENT_CODE" />','<xsl:value-of select="IS_SPECIAL_TARGET_ACCT" />',this.checked,this,"N");</xsl:attribute>
								<xsl:choose>
								<xsl:when test="IS_SPECIAL_TARGET_ACCT_SEL[. = 'Y']">
									<xsl:attribute name="checked"> true</xsl:attribute>
								</xsl:when>
								</xsl:choose>
							</input>
							</xsl:when>
							<xsl:otherwise>
							</xsl:otherwise>
							</xsl:choose>						
					</TD>	
					<TD width="10%" ALIGN="CENTER">	
							<xsl:choose>
							<xsl:when test="BSDA[. = 'Y']">
							<input type="checkBox">
								<xsl:attribute name="id">chkSpecialAcct</xsl:attribute>
								<xsl:attribute name="name">chkSpecialAcct</xsl:attribute>
								<xsl:attribute name="value"><xsl:value-of select="BSDA" /></xsl:attribute>
								<xsl:attribute name="onclick">chk_onClick('<xsl:value-of select="EVENT_CODE" />','<xsl:value-of select="BSDA" />',this.checked,this,"A");</xsl:attribute>
								<xsl:choose>
								<xsl:when test="BSDA_SEL[. = 'Y']">
									<xsl:attribute name="checked"> true</xsl:attribute>
								</xsl:when>
								</xsl:choose>
							</input>
							</xsl:when>
							<xsl:otherwise>
							</xsl:otherwise>
							</xsl:choose>						
					</TD>	
	
					
					
		
</TR>
</xsl:for-each>
</TABLE>
</SPAN>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>