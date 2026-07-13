<%@ Page language="c#" Codebehind="frmScanner.aspx.cs" AutoEventWireup="false" Inherits="NSDL.scanner.frmScanner" %>
<HTML>
	<HEAD>
		<title>Scanner</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../NSDL/scripts/Scanner.js"></SCRIPT>
		<meta http-equiv="Content-Type" content="text/html; charset=windows-1252">
		<meta content="Microsoft FrontPage 4.0" name="GENERATOR">
		<meta content="FrontPage.Editor.Document" name="ProgId">
	</HEAD>
	<body onload="body_onload();">
		<table>
			<tr>
				<td><input class="inputbutton" id="btnRotate" onclick="btnRotate_onclick();" type="button"
						value="Rotate">
				</td>
				<td><input class="inputbutton" id="btnZoom" onclick="btnZoom_onclick();" type="button" value="Zoom Out"></td>
				<td><input class="inputbutton" id="btnZoomin" onclick="btnZoomIn_onclick();" type="button"
						value="Zoom In"></td>
				<td><input class="inputbutton" id="btnResize" onclick="btnResize_onclick();" type="button"
						value="Resize"></td>
				<td><input class="inputbutton" id="btnScan" onclick="btnScan_onclick();" type="button" value="Scan"></td>
				<td><input class="inputbutton" id="btnUpload" onclick="btnUpload_onclick();" type="button"
						value=" Set  "></td>
				<td></td>
			</tr>
			<tr>
				<td colSpan="5">
					<!-- <input type="text" id="txtAcctId" name="txtAcctId" maxLength="14">
				--></td>
			</tr>
		</table>
		<OBJECT id="ImgEdit1" style="LEFT: 0px; WIDTH: 686px; TOP: 0px; HEIGHT: 448px" height="448"
			width="686" classid="clsid:6D940280-9F11-11CE-83FD-02608C3EC08A" VIEWASTEXT>
			<PARAM NAME="_Version" VALUE="131074">
			<PARAM NAME="_ExtentX" VALUE="18150">
			<PARAM NAME="_ExtentY" VALUE="11853">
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
			<PARAM NAME="UndoBufferSize" VALUE="218240256">
			<PARAM NAME="OcrZoneVisibility" VALUE="-13024">
			<PARAM NAME="AnnotationOcrType" VALUE="25801">
			<PARAM NAME="UseCheckContinuePrinting" VALUE="0">
			<PARAM NAME="ContinuePrinting" VALUE="0">
			<PARAM NAME="ContinueWithoutUndo" VALUE="1">
			<PARAM NAME="DisplayICMEnabled" VALUE="0">
			<PARAM NAME="ForceFileLinking1x" VALUE="-13068">
			<PARAM NAME="MagnifierZoom" VALUE="25801">
			<PARAM NAME="sReserved1" VALUE="-13024">
			<PARAM NAME="sReserved2" VALUE="-13024">
			<PARAM NAME="lReserved1" VALUE="1341761990">
			<PARAM NAME="lReserved2" VALUE="1341761990">
			<PARAM NAME="bReserved1" VALUE="-13060">
			<PARAM NAME="bReserved2" VALUE="-13060">
			<PARAM NAME="szReserved1" VALUE="">
			<PARAM NAME="szReserved2" VALUE="">
		</OBJECT>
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
			<PARAM NAME="PageCount" VALUE="32767">
			<PARAM NAME="PageOption" VALUE="1">
			<PARAM NAME="StatusCode" VALUE="0">
			<PARAM NAME="FileType" VALUE="3">
			<PARAM NAME="PageType" VALUE="1">
			<PARAM NAME="CompressionType" VALUE="0">
			<PARAM NAME="CompressionInfo" VALUE="0">
			<PARAM NAME="MultiPage" VALUE="0">
			<PARAM NAME="ScanTo" VALUE="2">
			<PARAM NAME="Zoom" VALUE="100">
			<PARAM NAME="ShowSetupBeforeScan" VALUE="-1">
		</OBJECT>
	</body>
</HTML>
