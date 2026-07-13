<%@ Page language="c#" Codebehind="frmPMLACountries.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.frmPMLACountries" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmPMLACountries</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script type="text/javascript">
		
		var lastRow=null;
		function body_onload()
		{
			InitializeMenuArea();	
		
						 document.getElementById("cmdModify").style.display='none';
						 document.getElementById("cmddelete").style["display"]="none";
						 

						 if(document.getElementById("txtcountrycode").value!="")
						 {
								document.all("cmdsave").style["display"]="none";
								document.all("cmdModify").style["display"]="inline";
								document.all("cmddelete").style["display"]="inline";
						 }
		 
					if(document.getElementById("hdnriskattribute").value!="")
					{
						var text=document.getElementById("hdnriskattribute").value;
					
					  	var arr=text.split(",");
						for(var i=0;i<arr.length;i++)
						{
							var x=document.getElementById("riskattribute"+arr[i]);
							if(x!=null)
							 x.checked=true;
						}
					}	
			
				document.getElementById("txtcountryname").focus();
			
			var genericMask  = "!@#$%^&*_\\'{}<>?+=|-/\"()[]]\.,;:~`()";            
			document.getElementById("txtcountryname").onkeypress = new Function ("eventHandler('STRING2','"+genericMask +"');");
			document.getElementById("txtsearchcountry").onkeypress = new Function ("eventHandler('STRING2','"+genericMask +"');");

	}
		function validinput()
		{
		
		             var serror="";
		             
		             if(document.all("txtcountryname").value=="")
		             {
		                 serror = serror+ " Enter Valid Country Name";
		             }
		             if(serror!="")
		             {
		               alert(serror);
		               return false;
		             }
		}
		

		
		
		function clearcontrol()
		{
						document.getElementById("lblMessage").innerHTML="";
		              document.all("cmdsave").style["display"]="inline";
					  document.all("cmdModify").style["display"]="none";
					  document.all("cmddelete").style["display"]="none";
			document.getElementById("txtcountrycode").value="";
			document.getElementById("txtcountryname").value="";
			var c = document.getElementById("frmPMLACountries").getElementsByTagName('input');
			for (var i = 0; i < c.length; i++) {
				if (c[i].type == 'checkbox') {
					c[i].checked = false;
				}
			}
			document.getElementById("txtcountryname").focus();
			return false;	
		}
		function oncmdclear()
		{
		 document.getElementById("txtsearchcountry").value="";
		 return false;
		}
		
		</script>
	</HEAD>
	<body onload="body_onload()">
		<div style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 94%; POSITION: absolute; TOP: 16px">
			<form id="frmPMLACountries" method="post" runat="server">
				<h4>Country Master</h4>
				<br><asp:label id="lblMessage" runat="server" Font-Bold="True" ForeColor="#3300ff" Font-Size="10"
						Width="80%"></asp:label>
				<div style="FLOAT: left; WIDTH: 57%; TOP: 0px; Heigth: 500px">
					<fieldset>
						<table style="WIDTH: 100%; heigth: 500px">
							<tr>
								<td style="WIDTH: 20%">Country Code</td>
								<td><input class="inputtext" id="txtcountrycode" readOnly type="text" name="txtcountrycode"
										runat="server"><font color="#ff3333">*</font></td>
							</tr>
							<tr>
								<td style="WIDTH: 20%">Country Name</td>
								<td><input class="inputtext" id="txtcountryname" style="MAXWIDTH: 65%" type="text" maxLength="100"
										size="50" name="txtcountryname" runat="server"><font color="#ff3333">*</font></td>
							</tr>
							<tr style="heigth: 100px: ">
								<td style="WIDTH: 20%">Risk Attribute</td>
								<td>
									<div id="divcheck" runat="server"></div>
								</td>
							</tr>
							<tr>
								<td style="WIDTH: 25%"><input id="hdnriskattribute" style="WIDTH: 10px" type="hidden" name="Hidden1" runat="server"></td>
								<td colSpan="2"><input class="InputButton" id="cmdSave" accessKey="s" onclick="return validinput()" type="submit"
										value="Save" name="cmdSave" runat="server"> <input class="InputButton" id="cmdModify" accessKey="m" onclick="return validinput()" type="submit"
										value="Modify" name="cmdModify" runat="server"> <input class="InputButton" id="cmddelete" accessKey="d" onclick="return validinput()" type="submit"
										value="Delete" name="cmddelete" runat="server"> <input class="InputButton" id="cmdnew" accessKey="n" onclick="return clearcontrol()" type="submit"
										value="New" name="cmdnew" runat="server">
								</td>
							</tr>
						</table>
					</fieldset>
				</div>
				<div style="FLOAT: right; WIDTH: 42%; TOP: 0px; HEIGHT: 300px">
					<fieldset style="WIDTH: 100%; heigth: 300px">
						<table style="WIDTH: 100%">
							<tr>
								<td style="WIDTH: 25%">Country Name</td>
								<td colSpan="2"><input class="inputtext" maxLength="100" id="txtsearchcountry" style="MAXWIDTH: 65%" type="text"
										size="30" runat="server">
								</td>
							</tr>
							<tr>
								<td style="WIDTH: 70%" colSpan="2"><asp:label id="lblSearchMessage" Runat="server" width="80%"></asp:label></td>
								<td style="WIDTH: 50%" align="right"><input class="InputButton" id="cmdcountrynameSearch" style="WIDTH: 67px" accessKey="h"
										type="submit" value="Search" name="cmdcountrynameSearch" runat="server"> <input class="InputButton" onclick="return oncmdclear();" id="cmdclear" style="WIDTH: 67px"
										accessKey="c" type="submit" value="Clear" name="cmdclear" runat="server"></td>
							</tr>
							<tr>
								<td align="center" colSpan="3">&nbsp;&nbsp;&nbsp;
									<asp:button id="cmdFirst" runat="server" Width="20px" AccessKey="{" CssClass="InputButton" Text="<<" Height="20px"></asp:button>&nbsp;
									<asp:button id="cmdPrev" runat="server" AccessKey="<" Width="20px" CssClass="InputButton" Text="<" Height="20px"></asp:button>Page:<asp:label id="lblcurr" runat="server" Width="15px"></asp:label>Of
									<asp:label id="lbltotal" runat="server" Width="15px"></asp:label><asp:button AccessKey=">" id="cmdNext" runat="server" Width="20px" CssClass="InputButton" Text=">" Height="20px"></asp:button>&nbsp;
									<asp:button id="cmdLast" AccessKey="}" runat="server" Width="22px" CssClass="InputButton" Text=">>" Height="20px"></asp:button><br>
									<asp:label id="lblTotRecs" runat="server" Width="360px"></asp:label><input id="hdnpage" style="WIDTH: 10px" type="hidden" value="1" name="hdnpage" runat="server">
									<input id="hdnlast" style="WIDTH: 10px" type="hidden" name="hdnlast" runat="server">
								</td>
							</tr>
							<tr>
								<td colSpan="3"><asp:xml id="xmlcountry" Runat="server" TransformSource="css/CountryMaster.xslt"></asp:xml></td>
							</tr>
						</table>
					</fieldset>
				</div>
			</form>
		</div>
	</body>
</HTML>
