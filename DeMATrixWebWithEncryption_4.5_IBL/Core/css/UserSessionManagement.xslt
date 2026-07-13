<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<SCRIPT>
function showid(sid)
{
alert(sid)
}
</SCRIPT>
</HEAD>
<font size="1">
<TABLE border="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER" cellpadding="0" cellspacing="0">
<TH> USER ID</TH>
<TH> USER NAME</TH>
<TH> LAST <br/>ACTIVITY ON</TH>
<TH> LOGON DATE</TH>
<TH> LOCATION</TH>
<TH> STATUS</TH>
<TH> LOGGED ON IP</TH>
<TH> MAKE<br/> INACTIVE <br/><INPUT id="chkSelectAll" onclick="SelectAll();" type="checkbox" /> </TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/User_Session_Logs">
<TR bgcolor="#aabbcc">
<xsl:attribute name="onmouseover">
//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">
//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="User_Id"/> </TD>
<TD> <xsl:value-of select="Name"/> </TD>
<TD><xsl:value-of select="Last_Activity_On"/> </TD>
<TD><xsl:value-of select="Logon_Date"/>  </TD>
<TD> <xsl:value-of select="Location_Id"/> : <xsl:value-of select="Location_Name"/></TD>
<td>
<xsl:choose>
 <xsl:when test="Is_Active[. = 'Y']">Active </xsl:when>
<xsl:otherwise>	InActive</xsl:otherwise>
</xsl:choose>
</td>
<TD><xsl:value-of select="LOGGED_IN_IP"/> </TD>

<td>
<xsl:choose>
<xsl:when test="Is_Active[. = 'Y'] and not(User_Id=CUR_USER)">
<INPUT TYPE="checkbox" ID="chkStatus" Name="chkStatus" >
<xsl:attribute name="VALUE">
<xsl:value-of select="Session_Id"/>
</xsl:attribute>
</INPUT>
</xsl:when>
<xsl:otherwise>
</xsl:otherwise>
</xsl:choose>
</td>
</font>
</TR>
</xsl:for-each>

</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  