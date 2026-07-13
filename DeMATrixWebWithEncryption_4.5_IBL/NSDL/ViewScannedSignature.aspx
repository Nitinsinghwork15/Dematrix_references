<%@ Page language="c#" Codebehind="ViewScannedSignature.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.ViewScannedSignature" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>ViewScannedSignature</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<script>
		
		function cmdZoomIn_onClick()
		{
			
			var iWidth=0;
			var iHeight=0;
			iWidth =document.all("hdnWidth").value; 
			iHeight=document.all("hdnHeight").value; 
			
			if(iWidth < 301)
			{
				iWidth=iWidth * (2);
				iHeight=iHeight * (2);
				
				document.all("imgSign").style.width=iWidth;
				document.all("imgSign").style.height = iHeight;
				
				document.all("hdnWidth").value =iWidth; 
				document.all("hdnHeight").value =iHeight; 
			}			
		}
		function cmdZoomOut_onClick()
		{
			
			var iWidth=0;
			var iHeight=0;
			iWidth =document.all("hdnWidth").value; 
			iHeight=document.all("hdnHeight").value; 
			
			if(iWidth > 99)
			{
				iWidth=iWidth / (2);
				iHeight=iHeight / (2);
				
				document.all("imgSign").style.width=iWidth;
				document.all("imgSign").style.height = iHeight;
				
				document.all("hdnWidth").value =iWidth; 
				document.all("hdnHeight").value =iHeight; 
			}
		}
		function cmdRotate_onClick()
		{
			var RotateCnt=0;
			RotateCnt= document.all("hdnRotateCnt").value;
			
			if(RotateCnt==0)
			{
				document.all("mydiv").style.filter='progid:DXImageTransform.Microsoft.BasicImage(rotation=0)';
				RotateCnt= 1;
				document.all("hdnRotateCnt").value = RotateCnt;
				
				
			}
			if(RotateCnt==1)
			{
				
				document.all("mydiv").style.filter='progid:DXImageTransform.Microsoft.BasicImage(rotation=1)';
				RotateCnt= 2;
				document.all("hdnRotateCnt").value = RotateCnt;
				return;
			}
			if(RotateCnt==2)
			{
				
				document.all("mydiv").style.filter='progid:DXImageTransform.Microsoft.BasicImage(rotation=2)';
				RotateCnt= 3;
				document.all("hdnRotateCnt").value = RotateCnt;
				return;
			}
			if(RotateCnt==3)
			{
				
				document.all("mydiv").style.filter='progid:DXImageTransform.Microsoft.BasicImage(rotation=3)';
				RotateCnt= 4;
				document.all("hdnRotateCnt").value = RotateCnt;
				return;
			}
		
			if(RotateCnt==4)
			{
				
				document.all("mydiv").style.filter='progid:DXImageTransform.Microsoft.BasicImage(rotation=4)';
				RotateCnt= 0;
				document.all("hdnRotateCnt").value = RotateCnt;
				return;
			}
			
		}
		</script>
	</HEAD>
	<body>
		<form id="Form1" method="post" runat="server">
			<table>
				<tr>
					<td colSpan="4"><INPUT class="inputbutton" id="cmdZoom" style="WIDTH: 60px; HEIGHT: 20px" onclick="cmdZoomIn_onClick();"
							type="button" value="Zoom" name="cmdZoom" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdZoomOut1" style="WIDTH: 60px; HEIGHT: 20px" onclick="cmdZoomOut_onClick();"
							type="button" value="ZoomOut" name="cmdZoomOut1" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdRotate1" style="WIDTH: 60px; HEIGHT: 20px" onclick="cmdRotate_onClick();"
							type="button" value="Rotate" name="cmdRotate1">&nbsp;<asp:button id="cmdResize" runat="server" Text="Resize" Width="60px" CssClass="inputbutton"
							Height="20px"></asp:button>&nbsp;<asp:button id="cmdSignature" runat="server" Text="Get Sign" Width="60px" CssClass="inputbutton"
							Height="20px"></asp:button></td>
				</tr>
				<tr>
					<td align="left" colSpan="4">&nbsp;</td>
				</tr>
				<TR>
					<TD align="left" colSpan="4"><asp:button id="cmdPrevious" runat="server" Text="<<" Width="26px" CssClass="inputbutton"></asp:button>&nbsp;<asp:button id="cmdNext" runat="server" Text=">>" Width="24px" CssClass="inputbutton"></asp:button></TD>
				</TR>
				<tr>
					<td colSpan="4"><INPUT id="hdnRotateCnt" style="WIDTH: 16px; HEIGHT: 24px" type="hidden" size="1" value="0"
							name="hdnRotateCnt" runat="server"><INPUT id="hdnWidth" style="WIDTH: 16px; HEIGHT: 24px" type="hidden" size="1" value="100"
							name="hdnWidth" runat="server"><INPUT id="hdnHeight" style="WIDTH: 16px; HEIGHT: 24px" type="hidden" size="1" value="40"
							name="hdnHeight" runat="server"><INPUT id="hdnCounter" style="WIDTH: 16px; HEIGHT: 24px" type="hidden" size="1" value="0"
							name="hdnCounter" runat="server"></td>
				</tr>
			</table>
			<table>
				<tr>
					<td>&nbsp;
					</td>
				</tr>
			</table>
			<table width="100%">
				<tr>
					<td width="50%" colSpan="5">
						<div id="mydiv" style="WIDTH: 50px; HEIGHT: 50px">
							<center><IMG id="imgSign" style="WIDTH: 200px; HEIGHT: 40px" height="40" src="C:/Temp/tSign1.tif"
									width="200" runat="server">
							</center>
						</div>
					</td>
				</tr>
			</table>
		</form>
	</body>
</HTML>
