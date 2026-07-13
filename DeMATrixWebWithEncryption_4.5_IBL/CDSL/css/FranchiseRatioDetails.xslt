<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet" />
<TABLE BORDER="1" width="100%">

<xsl:for-each select="NewDataSet/Table">
<!--<TR class="XMLgridRow">-->
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<font size="2">
	<TR>
	<TD width="10%"></TD>
	<TD width="18%"></TD>
	<TD width="10%"></TD>
	<TD width="18%"></TD>
	<TD width="10%"></TD>
	<TD ></TD>
	</TR>
	<TR class="XMLgridRow">
		<TD ><B>Ratio Code</B></TD>
		<TD ><xsl:value-of select="RATIO_CODE" /></TD>
		<TD ><B>SCHEME CODE</B></TD>
		<TD ><xsl:value-of select="BILL_SCHEME_CODE" /> : <xsl:value-of select="SCHEME_DESC" /> </TD>
		<TD colspan="2">
			<INPUT TYPE="checkbox" Name="chkExFYAMC">
			<xsl:attribute name="ID">chkExFYAMC</xsl:attribute>
			<xsl:choose>
				<xsl:when test="(EXCLUDE_FIRST_YEAR_AMC = 'Y')">
					<xsl:attribute name="checked">checked</xsl:attribute>
				</xsl:when>
			</xsl:choose>
			<xsl:choose>
				<xsl:when test="(READONLY = 'True')">
					<xsl:attribute name="disabled">true</xsl:attribute>
				</xsl:when>
			</xsl:choose>
			</INPUT>
			<B>EXCLUDE FIRST YEAR AMC</B>
		</TD>
	</TR>
	<TR class="XMLgridRow">
		<TD><B>START DATE</B></TD>
		<TD>
			<INPUT class="inputtext" TYPE="textbox" id="txtStartDate" Name="txtStartDate" onkeydown="date_onkeydown()" maxLength="10">
				<xsl:attribute name="VALUE">
					<xsl:choose>
						<xsl:when test="(START_DATE != 'null' and START_DATE != '')"><xsl:value-of select="START_DATE" /></xsl:when>
						<xsl:otherwise>dd/mm/yyyy</xsl:otherwise>
					</xsl:choose>
				</xsl:attribute>
				<xsl:choose>
					<xsl:when test="(READONLY = 'True')">
						<xsl:attribute name="readonly">true</xsl:attribute>
					</xsl:when>
				</xsl:choose>
			</INPUT>
		</TD>
		<TD><B>END DATE</B></TD>
		<TD>
			<INPUT class="inputtext" TYPE="textbox" id="txtEndDate" Name="txtEndDate" onkeydown="date_onkeydown()" maxLength="10">
				<xsl:attribute name="VALUE">
					<xsl:choose>
						<xsl:when test="(END_DATE != 'null' and END_DATE != '')"><xsl:value-of select="END_DATE" /></xsl:when>
						<xsl:otherwise>dd/mm/yyyy</xsl:otherwise>
					</xsl:choose>
				</xsl:attribute>
				<xsl:choose>
					<xsl:when test="(READONLY = 'True')">
						<xsl:attribute name="readonly">true</xsl:attribute>
					</xsl:when>
				</xsl:choose>
			</INPUT>
		</TD>
		<TD><B>REMARKS</B></TD>
		<TD colspan="3">
			<INPUT TYPE="textbox" Name="txtRemarkXslt" style="WIDTH:100%">
			<xsl:attribute name="ID">txtRemarkXslt</xsl:attribute>
			<xsl:attribute name="VALUE"><xsl:value-of select="REMARKS" /></xsl:attribute>
			<xsl:choose>
				<xsl:when test="(READONLY = 'True')">
					<xsl:attribute name="readonly">true</xsl:attribute>
				</xsl:when>
			</xsl:choose>
			</INPUT>
		</TD>
	</TR>
	<TR class="XMLgridRow">
		<TD><B>STATUS</B></TD>
		<TD>
			<xsl:if test="(BO_STATUS ='1001')">Captured At BO</xsl:if>
			<xsl:if test="(BO_STATUS ='1002')">Released</xsl:if>
			<xsl:if test="(BO_STATUS ='1003')">Canceled</xsl:if>			
		</TD>
		<TD><B>ENTRY</B></TD>
		<TD> <xsl:value-of select="ENTRY_BY" /> - <xsl:value-of select="substring(ENTRY_ON,1,10)" /></TD> 
		<TD><B>AUTHO BY</B></TD>
		<TD> <xsl:value-of select="AUTHORISED_BY" /> - <xsl:value-of select="substring(AUTHORISED_ON,1,10)" /></TD>
	</TR>
</font>
<!--</TR>-->
</xsl:for-each>

</TABLE>

<font size="1">
<TABLE BORDER="1">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
	<TH>EVENT CODE</TH>
	<TH>EVENT NAME</TH>
	<TH>CHARGE TYPE</TH>
	<TH>CHARGE</TH>
	<TH>CHARGE MIN</TH>
	<TH>CHARGE MAX</TH>
	<TH>ADDN CHARGES</TH>
	<TH>SHARING TYPE</TH>
	<TH>RATIO</TH>
	<TH>MIN AMOUNT</TH>
	<TH>MAX AMOUNT</TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Table1">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand</xsl:attribute>
<font size="2">
	<TD> <xsl:value-of select="EVENT_CODE" /> </TD>
	<TD> <xsl:value-of select="EVENT_NAME" /> </TD>
	<TD> <xsl:value-of select="CHARGE_TYPE" /> </TD>
	<TD align="right"> <xsl:value-of select="CHARGE" /> </TD>
	<TD align="right"> <xsl:value-of select="CHARGE_MIN" /> </TD>
	<TD align="right"> <xsl:value-of select="CHARGE_MAX" /> </TD>
	<TD align="right"> <xsl:value-of select="ADDITIONAL_CHARGES" /> </TD>
	<TD>
		<SELECT Name="ddlSharingType">
		<xsl:attribute name="onchange">SetRatioDetails(<xsl:value-of select="EVENT_CODE" />);</xsl:attribute>
		<xsl:attribute name="ID">ddlSharingType<xsl:value-of select="EVENT_CODE" /></xsl:attribute>
		<xsl:attribute name="VALUE"><xsl:value-of select="SHARING_TYPE" /></xsl:attribute>
		<xsl:choose>
			<xsl:when test="(READONLY = 'True')">
				<xsl:attribute name="disabled">true</xsl:attribute>
			</xsl:when>
		</xsl:choose>

		<OPTION value="C">
			<xsl:choose>
			<xsl:when test="SHARING_TYPE[. = 'C']">
				<xsl:attribute name="selected">selected</xsl:attribute>
			</xsl:when>
			</xsl:choose>Certificate
		</OPTION>
			
		<OPTION value="F">
			<xsl:choose>
			<xsl:when test="SHARING_TYPE[. = 'F']">
				<xsl:attribute name="selected">selected</xsl:attribute>
			</xsl:when>
			</xsl:choose>Fixed
		</OPTION>
			
		<OPTION value="P">
			<xsl:choose>
			<xsl:when test="SHARING_TYPE[. = 'P']">
				<xsl:attribute name="selected">selected</xsl:attribute>
			</xsl:when>
			</xsl:choose>Percentage
		</OPTION>
			
		<OPTION value="Q">
			<xsl:choose>
			<xsl:when test="SHARING_TYPE[. = 'Q']">
				<xsl:attribute name="selected">selected</xsl:attribute>
			</xsl:when>
			</xsl:choose>Quantity
		</OPTION>
		</SELECT>
	</TD>
	<TD>
		<INPUT TYPE="textbox" Name="txtRatio" style="TEXT-ALIGN:right; WIDTH:100%" maxLength="10">
		<xsl:attribute name="onkeydown">addhandlers(this);</xsl:attribute>
		<xsl:attribute name="onchange">SetRatioDetails(<xsl:value-of select="EVENT_CODE" />);</xsl:attribute>
		<xsl:attribute name="onfocus">SetRatioDetails(<xsl:value-of select="EVENT_CODE" />);</xsl:attribute>
		<xsl:attribute name="ID">txtEvtRatio<xsl:value-of select="EVENT_CODE" /></xsl:attribute>
		<xsl:attribute name="VALUE"><xsl:value-of select="RATIO" /></xsl:attribute>
		<xsl:choose>
			<xsl:when test="(READONLY = 'True')">
				<xsl:attribute name="readonly">true</xsl:attribute>
			</xsl:when>
		</xsl:choose>
		</INPUT>
	</TD>
	<TD>
		<INPUT TYPE="textbox" Name="txtMinAmt" style="TEXT-ALIGN:right; WIDTH:100%" maxLength="10">
		<xsl:attribute name="onkeydown">addhandlers(this);</xsl:attribute>
		<xsl:attribute name="onchange">SetRatioDetails(<xsl:value-of select="EVENT_CODE" />);</xsl:attribute>
		<xsl:attribute name="onfocus">SetRatioDetails(<xsl:value-of select="EVENT_CODE" />);</xsl:attribute>
		<xsl:attribute name="ID">txtEvtMinAmt<xsl:value-of select="EVENT_CODE" /></xsl:attribute>
		<xsl:attribute name="VALUE"><xsl:value-of select="MIN_AMT" /></xsl:attribute>
		<xsl:choose>
			<xsl:when test="(READONLY = 'True')">
				<xsl:attribute name="readonly">true</xsl:attribute>
			</xsl:when>
		</xsl:choose>
		</INPUT>
	</TD>
	<TD>
		<INPUT TYPE="textbox" Name="txtMaxAmt" style="TEXT-ALIGN:right; WIDTH:100%" maxLength="10">
		<xsl:attribute name="onkeydown">addhandlers(this);</xsl:attribute>
		<xsl:attribute name="onchange">SetRatioDetails(<xsl:value-of select="EVENT_CODE" />);</xsl:attribute>
		<xsl:attribute name="ID">txtEvtMaxAmt<xsl:value-of select="EVENT_CODE" /></xsl:attribute>
		<xsl:attribute name="VALUE"><xsl:value-of select="MAX_AMT" /></xsl:attribute>
		<xsl:choose>
			<xsl:when test="(READONLY = 'True')">
				<xsl:attribute name="readonly">true</xsl:attribute>
			</xsl:when>
		</xsl:choose>
		</INPUT>
	</TD>
	<TD style="display:none" >
		<INPUT TYPE="checkbox" Name="chkRatioDetails" checked="checked">
		<xsl:attribute name="ID">chkRatioDetails<xsl:value-of select="EVENT_CODE" /></xsl:attribute>
		<xsl:attribute name="VALUE">
			<xsl:if test="(SHARING_TYPE != '')"><xsl:value-of select="EVENT_CODE" />~<xsl:value-of select="SHARING_TYPE" />~<xsl:value-of select="RATIO" />~<xsl:value-of select="MIN_AMT" />~<xsl:value-of select="MAX_AMT" /></xsl:if>
		</xsl:attribute>
		<xsl:attribute name="title">
			<xsl:if test="(SHARING_TYPE != '')"><xsl:value-of select="EVENT_CODE" />~<xsl:value-of select="SHARING_TYPE" />~<xsl:value-of select="RATIO" />~<xsl:value-of select="MIN_AMT" />~<xsl:value-of select="MAX_AMT" /></xsl:if>
		</xsl:attribute>
		</INPUT>
	</TD>
</font>
</TR>
</xsl:for-each>

</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>