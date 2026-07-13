<%@ Page language="c#" Codebehind="ViewSignature.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.ViewSignature" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>ViewSignature</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<Script>
		
				var nW,nH,oH,oW;
				var ZoomInFcatorHight=0;
				var ZoomInFcatorWidth=0;
				var ZoomOutFcatorHight=0;
				var ZoomOutFcatorWidth=0;
				var RotationFactor=-1;
				var OriginalHight=130;
				var OriginalWidth=278;
				var SelectedSigIndex=0;
				
				/*function zoomToggle(iWideSmall,iHighSmall,iWideLarge,iHighLarge,whichImage)
				{
					oW=whichImage.style.width;
					oH=whichImage.style.height;
					
					if((oW==iWideLarge)||(oH==iHighLarge))
					{
						nW=iWideSmall;
						nH=iHighSmall;
					}
					else
					{
						nW=iWideLarge;
						nH=iHighLarge;
					}
					whichImage.style.width=nW;
					whichImage.style.height=nH;
				}*/
				

				function btnZoom_onclick()
				{
					
					var mCtrlImgSign=document.getElementsByName("ImgSign");
					var i=0;
						
					ZoomInFcatorWidth=mCtrlImgSign[SelectedSigIndex].width+10;
					ZoomInFcatorHight=mCtrlImgSign[SelectedSigIndex].height+10;
					
					
					
					
					for (i=0;i<mCtrlImgSign.length;i++)
					{	
					
						mCtrlImgSign[i].width=ZoomInFcatorWidth;
						mCtrlImgSign[i].height=ZoomInFcatorHight;
					}
					
					
					//mCtrlImgSign[SelectedSigIndex].width=ZoomInFcatorWidth;
					//mCtrlImgSign[SelectedSigIndex].height=ZoomInFcatorHight;
											
				}
				
				function btnZoomIn_onclick()
				{
					var mCtrlImgSign=document.getElementsByName("ImgSign");
					ZoomInFcatorWidth=mCtrlImgSign[SelectedSigIndex].width-10;
					ZoomInFcatorHight=mCtrlImgSign[SelectedSigIndex].height-10;
					
					var i=0;
					for (i=0;i<mCtrlImgSign.length;i++)
					{	
						mCtrlImgSign[i].width=ZoomInFcatorWidth;
						mCtrlImgSign[i].height=ZoomInFcatorHight;					
					}
					
					//mCtrlImgSign[SelectedSigIndex].width=ZoomInFcatorWidth;
					//mCtrlImgSign[SelectedSigIndex].height=ZoomInFcatorHight;										
				}
				
				function btnRotate_onclick()
				{
				
					var mCtrlImgSign=document.getElementsByName("ImgSign");
					
					if(RotationFactor>3)
						RotationFactor=0;
						
					if(RotationFactor==-1)
						RotationFactor=1;
						
					var i=0;
					for (i=0;i<mCtrlImgSign.length;i++)
					{						
						mCtrlImgSign[i].style.filter="progid:DXImageTransform.Microsoft.BasicImage(rotation="+RotationFactor+")";
					}
					
					//alert(SelectedSigIndex);
					//mCtrlImgSign[SelectedSigIndex].style.filter="progid:DXImageTransform.Microsoft.BasicImage(rotation="+RotationFactor+")";
					RotationFactor++;
				}
				
				function btnResize_onclick()
				{
					var mCtrlImgSign=document.getElementsByName("ImgSign");
					
					var i=0;
					for (i=0;i<mCtrlImgSign.length;i++)
					{	
						mCtrlImgSign[i].width=OriginalWidth;
						mCtrlImgSign[i].height=OriginalHight;					
					}
									
					//mCtrlImgSign[SelectedSigIndex].width=OriginalWidth;
					//mCtrlImgSign[SelectedSigIndex].height=OriginalHight;					
				}
				
				function ShowSignature(index)
				{
					try
					{
						var mCtrlImgSign=document.getElementsByName("ImgSign");
						var mCtrlNavigationNode=document.getElementsByName("NavigaionNode");
						
						SelectedSigIndex=index;
						var i=0;
						
						for(i=0;i<mCtrlImgSign.length;i++)
						{
							if(i!=SelectedSigIndex)
							{
								mCtrlNavigationNode[i].style.color="000";
							}
							else
							{
								mCtrlNavigationNode[i].style.color="FF0000";
							}
						}
						
						for(i=0;i<mCtrlImgSign.length;i++)
						{
							if(i!=SelectedSigIndex)
							{
								mCtrlImgSign[i].style.display="NONE";
							}
							else
							{
								mCtrlImgSign[i].style.display="INLINE";
							}
						}
					}
					catch(e){
					alert('Error in ShowSignature: '+ e)}	
				}
				
				function Body_onLoad()
				{
				try{
					 var mCtrlImgSign=document.getElementsByName("ImgSign");
					 if(mCtrlImgSign!=null)
					 {
						ShowSignature(0);
					 }
					}
					catch(e){
					alert('Error in Body_onLoad: '+ e)}	
					 	
				}
		</Script>
	</HEAD>
	<body onload="Body_onLoad();">
		<form id="signature" method="post" runat="server">
			<table>
				<tr id="rowButtons" runat="server">
					<td><input class="inputbutton" id="btnRotate" onclick="btnRotate_onclick(document.all('SigImage'));"
							type="button" value="Rotate" style="WIDTH: 65px; HEIGHT: 20px" accessKey="R" tabIndex="1"></td>
					<td><input class="inputbutton" id="btnZoom" onclick="btnZoom_onclick(document.all('SigImage'));"
							type="button" value="Zoom In" style="WIDTH: 65px; HEIGHT: 20px" accessKey="I" tabIndex="2"></td>
					<td><input class="inputbutton" id="btnZoomin" onclick="btnZoomIn_onclick(document.all('SigImage'));"
							type="button" value="Zoom Out" style="WIDTH: 65px; HEIGHT: 20px" accessKey="O" tabIndex="3"></td>
					<td><input class="inputbutton" id="btnResize" onclick="btnResize_onclick();" type="button"
							value="Resize" style="WIDTH: 65px; HEIGHT: 20px" accessKey="E" tabIndex="4"></td>
				</tr>
				<tr>
					<td id="ErrorMessages" runat="server" colspan="4"></td>
				</tr>
				<TR>
					<TD id="SignatureCount" colSpan="4" runat="server">
					</TD>
				</TR>
				<TR>
					<TD colSpan="4">
						<div id="NavigationPanel" runat="server" align="left"></div>
					</TD>
				</TR>
			</table>
			<div id="DivSignatures" runat="server"></div>
		</form>
	</body>
</HTML>
