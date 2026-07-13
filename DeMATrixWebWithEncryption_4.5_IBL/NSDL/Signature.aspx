<%@ Page language="c#" Codebehind="signature.aspx.cs" AutoEventWireup="false" Inherits="scanner.signature" %>
<HTML>
	<HEAD>
		<title>New Page 1</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../NSDL/scripts/Singature.js"></SCRIPT>
		<meta http-equiv="Content-Type" content="text/html; charset=windows-1252">
		<meta content="Microsoft FrontPage 4.0" name="GENERATOR">
		<meta content="FrontPage.Editor.Document" name="ProgId">
		<script>
		
		</script>
	</HEAD>
	<body onload="body_onload()">
		<table>
			<tr>
				<td><input class="inputbutton" id="btnRotate" onclick="btnRotate_onclick();" type="button"
						value="Rotate" style="WIDTH: 80px; HEIGHT: 20px">
				</td>
				<td><input class="inputbutton" id="btnZoom" onclick="btnZoom_onclick();" type="button" value="Zoom In"
						style="WIDTH: 80px; HEIGHT: 20px"></td>
				<td><input class="inputbutton" id="btnZoomin" onclick="btnZoomIn_onclick();" type="button"
						value="Zoom Out" style="WIDTH: 80px; HEIGHT: 20px"></td>
				<td><input class="inputbutton" id="btnResize" onclick="btnResize_onclick();" type="button"
						value="Resize" style="WIDTH: 80px; HEIGHT: 20px"></td>
				<td><input class="inputbutton" id="btnScan" onclick="btnScan_onclick();" type="button" value="Scan"
						style="WIDTH: 80px; HEIGHT: 20px">&nbsp;</td>
				<td><INPUT class="inputbutton" id="btnClose" style="WIDTH: 80px; HEIGHT: 20px" type="button"
						value="Close" onclick="btnClose_onclick();" name="btnClose"></td>
				<td><input class="inputbutton" id="btnUpload" onclick="btnUpload_onclick();" type="button"
						value="Upload"></td>
				<td><input class="inputbutton" id="btnGetSign" onclick="btnGetSign_onclick();" type="button"
						value="Get Sign" style="DISPLAY: none"></td>
			</tr>
			<tr>
				<td colSpan="5">
					<!-- <input type="text" id="txtAcctId" name="txtAcctId" maxLength="14">
				--></td>
			</tr>
		</table>
		<TABLE id="Table1" style="WIDTH: 442px; HEIGHT: 44px" cellSpacing="0" cellPadding="0" border="0">
			<TR>
				<TD style="WIDTH: 114px">Signature Type:</TD>
				<TD><INPUT class="inputlabel" id="txtSigType" style="WIDTH: 118px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
						readOnly type="text" size="14" name="Text2" runat="server" maxLength="0"></TD>
			</TR>
			<TR>
				<TD style="WIDTH: 114px">Acct Id</TD>
				<TD><INPUT class="inputlabel" id="txtAcctId" style="WIDTH: 86px; COLOR: black; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
						readOnly type="text" size="9" name="Text2" runat="server">&nbsp; <INPUT id="hdncommand" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
						runat="server">&nbsp;&nbsp; <INPUT class="inputlabel" id="txtClientId" style="WIDTH: 165px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
						readOnly type="text" size="22" name="Text2" runat="server"></TD>
			</TR>
			<TR>
				<TD style="WIDTH: 114px">Page <INPUT class="InputButton" id="cmdPagePrev" style="WIDTH: 20px; HEIGHT: 20px" disabled
						onclick="cmdPagePrev_onclick()" type="button" value="<">&nbsp; <INPUT class="InputButton" id="cmdPageNext" style="WIDTH: 20px; HEIGHT: 20px" disabled
						onclick="cmdPageNext_onclick()" type="button" value=">"></TD>
				<TD></TD>
			</TR>
		</TABLE>
		<OBJECT id="ImgEdit1" style="LEFT: 0px; WIDTH: 473px; TOP: 0px; HEIGHT: 311px" height="311"
			width="473" classid="clsid:6D940280-9F11-11CE-83FD-02608C3EC08A" VIEWASTEXT>
			<PARAM NAME="_Version" VALUE="131074">
			<PARAM NAME="_ExtentX" VALUE="12515">
			<PARAM NAME="_ExtentY" VALUE="8229">
			<PARAM NAME="_StockProps" VALUE="96">
			<PARAM NAME="BorderStyle" VALUE="1">
			<PARAM NAME="Enabled" VALUE="1">
			<PARAM NAME="Image" VALUE="C:\tmp\scanx.tif">
			<PARAM NAME="AnnotationImage" VALUE="">
			<PARAM NAME="StatusCode" VALUE="0">
			<PARAM NAME="ImageControl" VALUE="ImgEdit1">
			<PARAM NAME="SelectionRectangleEnabled" VALUE="1">
			<PARAM NAME="AnnotationType" VALUE="0">
			<PARAM NAME="Page" VALUE="1">
			<PARAM NAME="Zoom" VALUE="100">
			<PARAM NAME="AnnotationLineStyle" VALUE="0">
			<PARAM NAME="AnnotationLineWidth" VALUE="2">
			<PARAM NAME="AnnotationLineColor" VALUE="255">
			<PARAM NAME="AnnotationBackColor" VALUE="65535">
			<PARAM NAME="AnnotationFillStyle" VALUE="0">
			<PARAM NAME="AnnotationFillColor" VALUE="255">
			<PARAM NAME="AnnotationFontColor" VALUE="0">
			<PARAM NAME="AnnotationStampText" VALUE="">
			<PARAM NAME="AnnotationTextFile" VALUE="">
			<PARAM NAME="AutoRefresh" VALUE="0">
			<PARAM NAME="DisplayScaleAlgorithm" VALUE="0">
			<PARAM NAME="ImagePalette" VALUE="0">
			<PARAM NAME="ScrollBars" VALUE="1">
			<PARAM NAME="MousePointer" VALUE="0">
			<PARAM NAME="ScrollShortcutsEnabled" VALUE="1">
			<PARAM NAME="UndoLevels" VALUE="0">
			<PARAM NAME="UndoScope" VALUE="3">
			<PARAM NAME="UndoBufferSize" VALUE="117613312">
			<PARAM NAME="OcrZoneVisibility" VALUE="-12824">
			<PARAM NAME="AnnotationOcrType" VALUE="25801">
			<PARAM NAME="UseCheckContinuePrinting" VALUE="0">
			<PARAM NAME="ContinuePrinting" VALUE="0">
			<PARAM NAME="ContinueWithoutUndo" VALUE="1">
			<PARAM NAME="DisplayICMEnabled" VALUE="0">
			<PARAM NAME="ForceFileLinking1x" VALUE="0">
			<PARAM NAME="MagnifierZoom" VALUE="25801">
			<PARAM NAME="sReserved1" VALUE="-12824">
			<PARAM NAME="sReserved2" VALUE="-12824">
			<PARAM NAME="lReserved1" VALUE="0">
			<PARAM NAME="lReserved2" VALUE="0">
			<PARAM NAME="bReserved1" VALUE="14240">
			<PARAM NAME="bReserved2" VALUE="14240">
			<PARAM NAME="szReserved1" VALUE="">
			<PARAM NAME="szReserved2" VALUE="">
		</OBJECT>
		<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="300" border="0">
			<TR>
				<TD align="left">Remarks:</TD>
				<TD><TEXTAREA id="txtRemarks" style="WIDTH: 302px; HEIGHT: 44px" rows="2" cols="35" runat="server">					</TEXTAREA></TD>
			</TR>
		</TABLE>
		<OBJECT id="ImgScan1" style="LEFT: 0px; TOP: 0px" height="32" width="32" classid="clsid:84926CA0-2941-101C-816F-0E6013114B7F"
			VIEWASTEXT>
			<PARAM NAME="_Version" VALUE="65536">
			<PARAM NAME="_ExtentX" VALUE="847">
			<PARAM NAME="_ExtentY" VALUE="847">
			<PARAM NAME="_StockProps" VALUE="0">
			<PARAM NAME="DestImageControl" VALUE="ImgEdit1">
			<PARAM NAME="Image" VALUE="2.tif">
			<PARAM NAME="Page" VALUE="1">
			<PARAM NAME="Scroll" VALUE="-1">
			<PARAM NAME="StopScanBox" VALUE="0">
			<PARAM NAME="PageCount" VALUE="3">
			<PARAM NAME="PageOption" VALUE="1">
			<PARAM NAME="StatusCode" VALUE="0">
			<PARAM NAME="FileType" VALUE="1">
			<PARAM NAME="PageType" VALUE="1">
			<PARAM NAME="CompressionType" VALUE="3">
			<PARAM NAME="CompressionInfo" VALUE="8">
			<PARAM NAME="MultiPage" VALUE="-1">
			<PARAM NAME="ScanTo" VALUE="2">
			<PARAM NAME="Zoom" VALUE="100">
			<PARAM NAME="ShowSetupBeforeScan" VALUE="-1">
		</OBJECT>
	</body>
</HTML>
