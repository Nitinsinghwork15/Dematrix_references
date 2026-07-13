<?xml version="1.0" encoding="ISO-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<!--
<xsl:stylesheet xmlns:xsl="http://www.w3.org/TR/WD-xsl" language="JavaScript">
-->

<xsl:template match="tree">
	
		
	
 <xsl:apply-templates select="entity"/>  
 
</xsl:template>



<xsl:template name="menuListTmlt" match="entity">

  <div id='folderTree' name='folderTree' onclick="clickOnEntity(this)" onselectstart="return false" ondragstart="return false">
  <xsl:attribute name="image"><xsl:value-of select="image"/></xsl:attribute>
  <xsl:attribute name="imageOpen"><xsl:value-of select="imageOpen"/></xsl:attribute>
  <xsl:attribute name="open">false</xsl:attribute>
  <xsl:attribute name="id">f<xsl:value-of select="@id"/></xsl:attribute>
  <xsl:attribute name="open">true</xsl:attribute>
  <xsl:attribute name="oncontextmenu">window.event.cancelBubble = true;loadContextMenu('<xsl:value-of select="onContextMenu"/>');return false;
</xsl:attribute>
  <xsl:attribute name="STYLE">
   <!-- <xsl:if test="count(current()/contents/entity) =0">
      display: none;
    </xsl:if>
    -->    
    cursor: hand;    
  </xsl:attribute> 
 
    <table  BORDER="0" width="100%" border="1" cellspacing="1" cellpadding="0" onmouseover="moveOut();">
      <tr >    
        <td valign="TOP" nowrap="true" Class="SubMenu" width="150">
		<xsl:if test="count(current()/contents/entity) >0">         
			<xsl:attribute name="Class">HeaderMenu</xsl:attribute>  
		</xsl:if>		         
        <xsl:if test="count(current()/contents/entity)=0">         
			<xsl:attribute name="Class">SubMenu</xsl:attribute>  
			<xsl:attribute name="onmouseover">style.backgroundColor=linkOverBGColor;</xsl:attribute>  
			<xsl:attribute name="onmouseout">style.backgroundColor=linkBGColor;</xsl:attribute>  
        </xsl:if>        
        <xsl:if test="count(current()/contents/entity) !=0">
			<xsl:value-of select="description"/>
        </xsl:if>
        <xsl:if test="count(current()/contents/entity) =0">
			<a class="MenuLink" target="main"  tabindex="-1">
			<xsl:attribute name="href" >  
				<xsl:value-of select="link"/>                 
			</xsl:attribute>			
			<xsl:value-of select="description"/></a>
        </xsl:if>
        </td>
       <!-- <td><xsl:value-of select="depth()"/></td>-->
      </tr>
    </table>
   
  <xsl:apply-templates select="contents/entity"/>  
  </div>
</xsl:template>



</xsl:stylesheet>
