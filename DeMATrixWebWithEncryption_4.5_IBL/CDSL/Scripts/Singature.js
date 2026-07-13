
	var SigFileName = "";
	var sAcctId="";	
	var sSigType="";
	var sImgSrcNo="";
	var sIsDummy="";
	var mSize=0;
	
	
	function body_onload()
	{
		ErrorHandlerPageName = "CDSL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "body_onload";

		var oArg = window.dialogArguments;		
		sSigType = oArg.SigType;
		sAcctId = oArg.AcctId;
		sCommand =oArg.Command; 
		sImgSrcNo = oArg.ImageSrcNo;		
		document.all("txtSigType").value = sSigType;
		document.all("txtAcctId").value = sAcctId;
		document.all("hdnImgSrcNo").value = sImgSrcNo;
		
		//document.all("btnUpload").disabled=true;
		
		if(sCommand=="VIEW")
		{		
			sClientId = oArg.ClientId;
			document.all("btnScan").style.display="none";
			document.all("btnUpload").style.display="none";
			if(sClientId != ''  && sClientId != null) 
			{
				sAcctId = getAcctIdFromClientId(sClientId);
				if(sAcctId =='')
				{
					alert("Inactive or Invalid Client Id");
					return false;
				}	
				else
				{				
					document.all("txtAcctId").value = sAcctId ;
					document.all("txtClientId").value = "Client Id  : "+ sClientId;
				}
			}			
			
		}
		
		var sSigFile = getSignature(sAcctId,sSigType,sImgSrcNo);
		ImgEdit1.Image = sSigFile;	
		try{
		ImgEdit1.Display();	
		}
		catch(e){}
	}
	
	function btnRotate_onclick()
	{
		ErrorHandlerPageName = "CDSL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "btnRotate_onclick";

		try {
		ImgEdit1.RotateLeft();
		ImgEdit1.Refresh();
		} catch(e){}
	}
	function btnZoom_onclick()
	{
		ErrorHandlerPageName = "CDSL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "btnZoom_onclick";

		//ImgEdit1.ZoomToSelection();	
		try {	
		ImgEdit1.Zoom(ImgEdit1.Zoom + 10);  
		ImgEdit1.Refresh();
		} catch(e){}
		
	}
	function btnZoomIn_onclick()
	{
		ErrorHandlerPageName = "CDSL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "btnZoomIn_onclick";

		//ImgEdit1.ZoomToSelection();
			try {		
		if(ImgEdit1.Zoom >=30)
		{
		ImgEdit1.Zoom(ImgEdit1.Zoom - 10);  
		ImgEdit1.Refresh();
		}
			} catch(e){}
		
		
	}
	function btnResize_onclick()
	{
		ErrorHandlerPageName = "CDSL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "btnResize_onclick";

		try
		{
			ImgEdit1.Zoom(100);
			ImgEdit1.Refresh();
		}
		catch(e){}
	}	
	
	function btnClose_onclick()
	{
		ErrorHandlerPageName = "NSDL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "btnClose_onclick";
		
		//alert(SigFileName);
		try
		{
			var retVal = new Object();  
			retVal.SigFilePath=SigFileName;
			if(SigFileName != "")
			{
				window.returnValue = retVal;
			}
			else
			{
				window.returnValue = null
			}
		
		}
		catch(e){}
		this.close();
	}
		
	function btnScan_onclick()
	{
		ErrorHandlerPageName = "CDSL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "btnScan_onclick";
		
	try{
		if(ImgScan1.ScannerAvailable())
		{
		
			//ImgScan1.StartScan();	
			ImgScan1.ScanTo = 2;
			//alert(ImgScan1.Image);
			ImgScan1.Image = sAcctId +".tif";	 
			alert("Format should be CCITT G4 compliant TIFF 4 format. \nBlack and Whilt, 100 dpi not exceeding 65k Size.");
			ImgScan1.OpenScanner();
			ImgScan1.StartScan();
			ImgEdit1.Image = ImgScan1.Image;
			try{
			ImgEdit1.Display();	
			}
			catch(e){}
			SigFileName = ImgScan1.Image;
			document.all("btnUpload").disabled=false;
			ImgScan1.CloseScanner();			
			//alert(SigFileName);
			return(SigFileName)
		}
		else
		{
		alert("Sorry! Scanner not available.");
		}
	}
	catch(ex)
	{		
		alert("Scanner not available or\n could not be initilised.");
	}
		
	}
	function btnUpload_onclick()
	{
		ErrorHandlerPageName = "CDSL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "btnUpload_onclick";

		if(sIsDummy != "Yes")
		{
		if(!confirm("You are trying to update previous signature. \nPress OK To Continue."))
		{
		return;
		}
		}
		
		if(SigFileName.length != 0)
		{			
		 	// create ADO-stream Object
			var ado_stream = new ActiveXObject("ADODB.Stream");
			// create XML document with default header and primary node
			var xml_dom = new ActiveXObject("MSXML2.DOMDocument");
			xml_dom.loadXML('<?xml version="1.0"?> <SIG/>');
			// specify namespaces datatypes
			xml_dom.documentElement.setAttribute("xmlns:dt", "urn:schemas-microsoft-com:datatypes");
		   // create a new node and set binary content
			var l_node1 = xml_dom.createElement("DATA");
			l_node1.dataType = "bin.base64";
			// open stream object and read source file
			ado_stream.Type = 1;  // 1=adTypeBinary 
			ado_stream.Open(); 
			//alert(SigFileName);
			try{
			ado_stream.LoadFromFile(SigFileName);
			}
			catch(e){}
			//ado_stream.SaveToFile("c:/temp/new.tif"); 
			// store file content into XML node
			l_node1.nodeTypedValue = ado_stream.Read(-1); // -1=adReadAll
			
			ado_stream.Close();			
			var l_node2 = xml_dom.createElement("ACCT_ID");
			l_node2.text = sAcctId;
			xml_dom.documentElement.appendChild(l_node2);
			
			l_node2 = xml_dom.createElement("REMARKS");
			l_node2.text = document.all("txtRemarks").value;
			
			l_node3 = xml_dom.createElement("SIGTYPE");
			l_node3.text = sSigType;
			
		xml_dom.documentElement.appendChild(l_node2);
			xml_dom.documentElement.appendChild(l_node3);
			xml_dom.documentElement.appendChild(l_node1);						
		//xml_dom.save("c:/temp/1.xml"); 
			uploadSig(xml_dom);			
			SigFileName = "";
		}
		else
		{
		alert("No signature found for upload.");
		}
	}
	
	
	function SignatureFileUpload_onload()
	{	
		ErrorHandlerPageName = "CDSL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "SignatureFileUpload_onload";

		var oArg = window.dialogArguments;		
		sSigType = oArg.SigType;
		sAcctId = oArg.AcctId;
		sCommand =oArg.Command; 		
		document.all("txtSigType").value = sSigType;
		document.all("txtAcctId").value = sAcctId;
		//document.all("btnUpload").disabled=true;
		
		if(sCommand=="VIEW")
		{
		
		sClientId = oArg.ClientId;
		document.all("btnUpload").style.display="none";
		document.all("txtRemarks").readOnly = true;
		
		if(sClientId != ''  && sClientId != null) 
			{
			  sAcctId = getAcctIdFromClientId(sClientId);
			 if(sAcctId =='')
			 {
				alert("Inactive or Invalid Client Id");
				return false;
			 }	
			else
				{
				document.all("txtAcctId").value = sAcctId ;
				document.all("txtClientId").value = "Client Id  : "+ sClientId;
				}
				
				alert(' Account ID' + sAcctId);
			}	
		}
		
		//document.all("ifrmCliSignature").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+ sAcctId + "&SAVEMODE="+"FILEUPLOAD";
		//var retURL = "../CDSL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+sAcctId+"&SAVEMODE=FILEUPLOAD";
		document.all("ifrmCliSignature").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+sAcctId+"&SAVEMODE=FILEUPLOAD";
	}
	
	
	function getAcctIdFromClientId(ClientId)
	{
		ErrorHandlerPageName = "CDSL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "getAcctIdFromClientId";

		var xmlhttp = new ActiveXObject("Microsoft.XMLHTTP");
		var sUrl = "signature.aspx?ClientId=" + ClientId +" & SigType=Client&sCommand=VIEW";
	
		xmlhttp.open("POST",sUrl,false);
		xmlhttp.send("");
		var szReply = xmlhttp.ResponseText;
		
		var xml_dom = new ActiveXObject("MSXML2.DOMDocument")	
		xml_dom.loadXML(szReply);
		var Acctid= xml_dom.selectSingleNode("SIG/ACCT_ID")
		var AcctId = Acctid.nodeTypedValue ;
		
		return(AcctId);		
	
	}
	
	function getSignature(sAcctId, sSigType,sImgSrcNo)
	{
		ErrorHandlerPageName = "CDSL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "getSignature";

		//alert("Inside getSignature - signature.js");
		//alert("sAcctId:"+sAcctId);
		//alert("sSigType:"+sSigType);
		//var sFileName = "tmpSig.tif";	 
		var sFileName = "C:\\temp\\tSign1.tif";	 
		var xmlhttp = new ActiveXObject("Microsoft.XMLHTTP");
		var sUrl = "signature.aspx?reqId=GET&ACCT_ID="+sAcctId+"&SIGTYPE="+sSigType+"&TYPE=XML&IMAGE_NO="+sImgSrcNo;
		//var sUrl = "http://winsoftw2ks/scanner/getImg.asp";		
		xmlhttp.open("POST",sUrl,false);
		xmlhttp.send("");
		var szReply = xmlhttp.ResponseText;
		var xml_dom = new ActiveXObject("MSXML2.DOMDocument")	
		xml_dom.loadXML(szReply);
		var Acctid= xml_dom.selectSingleNode("SIG/ACCT_ID")
		var remarks = xml_dom.selectSingleNode("SIG/REMARKS")
		document.all("txtAcctId").value= Acctid.nodeTypedValue ;
		document.all("txtRemarks").value= remarks.nodeTypedValue ;
		//if(sCommand.nodeTypedValue == "Modify")
		//{
		//document.all("btnScan").style.display="none";
		//document.all("btnUpload").style.display="none";
		//}
		
		try
		{
		var attIsDummy = xml_dom.selectSingleNode("SIG/DATA/@IsDummy");
		}
		catch(e)
		{
			//alert("Exception 1 : "  + e.details);
		}
		try
		{
		sIsDummy=attIsDummy.nodeTypedValue;
		}
		catch(e)
		{
			//alert("Exception 2 : "  + e.details);
		}
		try
		{
		var attSize = xml_dom.selectSingleNode("SIG/DATA/@Size")	
		}
		catch(e)
		{
			//alert("Exception 3 : "  + e.details);
		}
		
		try
		{
		mSize = attSize.nodeTypedValue;
		mSize = mSize * 1;
		}
		catch(e)
		{
			//alert("Exception 4 : "  + e.details);
		}
		try
		{
		var xml_file1 = xml_dom.selectSingleNode("SIG/DATA");
		}
		catch(e)
		{
			//alert("Exception 5 : "  + e.details);
		}
		
		try
		{
		var signdata = xml_file1.nodeTypedValue;
		}
		catch(e)
		{
			//alert("Exception 6 : "  + e.details);
		}
		try
		{
		//xml_dom.save("c:/temp/abc.tif");
		var ado_stream = new ActiveXObject("ADODB.Stream");
		}
		catch(e)
		{
			//alert("Exception 7 : "  + e.details);
		}
		try
		{
		ado_stream.Type = 1;  // 1=adTypeBinary 
		}
		catch(e)
		{
			//alert("Exception 8 : "  + e.details);
		}
		try
		{
		ado_stream.Open(); 		
		}
		catch(e)
		{
			//alert("Exception 9 : "  + e.details);
		}
		try
		{
	
		ado_stream.Write(xml_file1.nodeTypedValue);
			}
		catch(e)
		{
			//alert("Exception 10 : "  + e.details);
		}
		try
		{
		ado_stream.SaveToFile(sFileName,2);//  ' 2=adSaveCreateOverWrite 	
		}
		catch(e)
		{
			//alert("Exception 11 : "  + e.details);
		}	
		return(sFileName);		
	}
	function btnGetSign_onclick()
	{
		ErrorHandlerPageName = "CDSL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "btnGetSign_onclick";

		var sSigFile = getSignature(sAcctId,sSigType,sImgSrcNo);
		ImgEdit1.Image = sSigFile;	
		try{
		ImgEdit1.Display();	
		}
		catch(e){}
	}
	function uploadSig(xmlDoc)
	{
		ErrorHandlerPageName = "CDSL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "uploadSig";

//	alert("xmldoc" + xmlDoc.xml);
		// send XML documento to Web server
		var xmlhttp = new ActiveXObject("Microsoft.XMLHTTP");
		var sUrl = "signature.aspx?reqId=SAVE";
		//var sUrl = "http://winsoftw2ks/scanner/getImg.asp";
		
		xmlhttp.open("POST",sUrl,false);
		xmlhttp.send(xmlDoc.xml);
		
		var szReply =xmlhttp.ResponseText;
//		alert("reply "+ szReply);
		var xml_dom1 = new ActiveXObject("MSXML2.DOMDocument")	;
		xml_dom1.loadXML(szReply);
		var sStatus= xml_dom1.selectSingleNode("SIG/STATUS");
		//alert(sStatus);
		//alert("reply "+ szReply);
		var mStatus= sStatus.nodeTypedValue ;
	
		if( mStatus == "ERROR")
		{
		alert("Upload aborted. Signature exceeds maximum size. Please try again.");
		}
		if( mStatus == "SUCCESS");
		{
		alert("Signature Uploaded Successfully.");
		}
	}
	