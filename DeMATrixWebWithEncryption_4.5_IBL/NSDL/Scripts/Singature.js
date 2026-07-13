
	var SigFileName = "";
	var sAcctId="";	
	var sSigType="";
	var sIsDummy="";
	var mSize=0;
	
	
	function body_onload()
	{
		ErrorHandlerPageName = "NSDL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "body_onload";

		//alert("1111");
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
		document.all("btnScan").style.display="none";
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
			}				
		}
		
		//alert("sAcctId: "+sAcctId);
		//alert("CAlling getSignature() - signature.js");
		var sSigFile = getSignature(sAcctId,sSigType);
		
		//alert("getting return value ofrom getSignature() sSigFile :"+sSigFile );
		//sSigFile = "C:\\Documents and Settings\\Administrator.PUNE.000\\Desktop\\tmpSig.tif"
		//sSigFile = "HTTP://WINSOFTDOTNET/EDPBOS_Jigar/ScannedSign/tSign1.tif"
		//alert("sSigFile:"+sSigFile);
		ImgEdit1.Image = sSigFile;	
		try{
		ImgEdit1.Display();	
		}
		catch(e){}
		var cmdPageNext = document.all("cmdPageNext");
		
		if(ImgEdit1.PageCount > 1)
		{
			cmdPageNext.disabled = false;
		}	
	}
	
	function SignatureFileUpload_onload()
	{	
		ErrorHandlerPageName = "NSDL/Scripts/Signature.js";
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
			}	
		}
		
		//document.all("ifrmCliSignature").src="../NSDL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+ sAcctId + "&SAVEMODE="+"FILEUPLOAD";
		//var retURL = "../NSDL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+sAcctId+"&SAVEMODE=FILEUPLOAD";
		
		//alert('Sig.js');// ??
		
		document.all("ifrmCliSignature").src="../NSDL/signature.aspx?reqId=GET&SIGTYPE="+sSigType+"&TYPE=TIFF&ACCT_ID="+sAcctId+"&SAVEMODE=FILEUPLOAD";
		//var retURL = "../NSDL/signature.aspx?reqId=GET&SIGTYPE="+sSigType+"&TYPE=TIFF&ACCT_ID="+sAcctId+"&SAVEMODE=FILEUPLOAD";
	}
	
	function cmdPageNext_onclick()
	{
		ErrorHandlerPageName = "NSDL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "cmdPageNext_onclick";

		if(ImgEdit1.Page < ImgEdit1.PageCount)
		{
			ImgEdit1.Page += 1;
			ImgEdit1.Display();
			if(ImgEdit1.Page > 1)
			{
				var cmdPagePrev = document.all("cmdPagePrev")
				cmdPagePrev.disabled = false;		
			}			
		}
		if(ImgEdit1.Page == ImgEdit1.PageCount)
		{
			var cmdPageNext = document.all("cmdPageNext")
			cmdPageNext.disabled = true;		
		}
	}
	function cmdPagePrev_onclick()
	{
		ErrorHandlerPageName = "NSDL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "cmdPagePrev_onclick";

		if(ImgEdit1.Page > 1)
		{		
			ImgEdit1.Page -= 1;
			ImgEdit1.Display();
			if(ImgEdit1.Page < ImgEdit1.PageCount)
			{
				var cmdPageNext = document.all("cmdPageNext")
				cmdPageNext.disabled = false;					
			}
		}
		if(ImgEdit1.Page == 1)
		{
			var cmdPagePrev = document.all("cmdPagePrev")
			cmdPagePrev.disabled = true;		
		}
	}
	function btnRotate_onclick()
	{
		ErrorHandlerPageName = "NSDL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "btnRotate_onclick";

		try {
		ImgEdit1.RotateLeft();
		ImgEdit1.Refresh();
		} catch(e){}
	}
	function btnZoom_onclick()
	{
		ErrorHandlerPageName = "NSDL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "btnZoom_onclick";

		try {
		//ImgEdit1.ZoomToSelection();		
		ImgEdit1.Zoom(ImgEdit1.Zoom + 10);  
		ImgEdit1.Refresh();
		} catch(e){}
		
	}
	function btnZoomIn_onclick()
	{
		ErrorHandlerPageName = "NSDL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "btnZoonIn_onclick";

		try {
		//ImgEdit1.ZoomToSelection();		
		if(ImgEdit1.Zoom >=30)
		{
		ImgEdit1.Zoom(ImgEdit1.Zoom - 10);  
		ImgEdit1.Refresh();
		}
		} catch(e){}
	}
	function btnResize_onclick()
	{
		ErrorHandlerPageName = "NSDL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "btnResize_onclick";

		try {
		ImgEdit1.Zoom(100);  
		ImgEdit1.Refresh();
		} catch(e){}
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
		window.returnValue = retVal;
		this.close();
		}
		catch(e){}
		
	}
	
		
	function btnScan_onclick()
	{
	
		ErrorHandlerPageName = "NSDL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "btnScan_onclick";
		//var SignFileName="";
		//SigFileName="C:\\SIGNS\\NSDL_SIGNS\\IN300280\\CLIENT\\1000\\10000012.tif"
		//return(SigFileName);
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
			ImgEdit1.Display(); 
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
		ErrorHandlerPageName = "NSDL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "btnUpload_onclick";

		if(sIsDummy != "Yes")
		{
			if(!confirm("You are trying to update previous signature. \nPress OK To Continue."))
			{
			return;
			}
		}
		// Commented on 31-08
		//SigFileName = "c:\\temp\\tsign.tif";
		SigFileName = SigFileName;
		//alert("inside btn_Upload SigFileName: " +SigFileName );
		 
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
			
			alert("SigFileName: "+SigFileName);
			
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
			//alert("xml_dom: "+xml_dom);
			
			uploadSig(xml_dom);			
			
			SigFileName = "";
		}
		else
		{
		alert("No signature found for upload.");
		}
	}
	
	function btnUploadFile_onclick()
	{		
		ErrorHandlerPageName = "NSDL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "btnUploadFile_onclick";

		/*if(sIsDummy != "Yes")
		{
		if(!confirm("You are trying to update previous signature. \nPress OK To Continue."))
		{
		return;
		}
		}
		*/
		
		//SigFileName = "c:\\temp\\tsign.tif";
		//alert(document.all("ctrlBrowseFile").value);
		
		SigFileName = document.all("ctrlBrowseFile").value;
		//SigFileName = "../NSDL/Signature/Sig2.tif";
		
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
			
			
			ado_stream.LoadFromFile(SigFileName);
			
			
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
		
			uploadSig(xml_dom);			
			SigFileName = "";
			
			var sAcctId = document.all("txtAcctId").value;
			
			//document.all("ifrmCliSignature").src="../NSDL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;
			//document.all("ifrmCliSignature").src="../NSDL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+sAcctId;
			//alert("Imnside signature.JS sAcctId is: "+sAcctId);
			
			document.all("ifrmCliSignature").src="../NSDL/signature.aspx?reqId=GET&sCommand=VIEW&SIGTYPE="+sSigType+"&TYPE=TIFF&ACCT_ID="+sAcctId;
		}
		else
		{
			alert("No signature found for upload.");
		}
		
	}
	
	function getAcctIdFromClientId(ClientId)
	{
		ErrorHandlerPageName = "NSDL/Scripts/Signature.js";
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
	
	function getSignature(sAcctId, sSigType)
	{
		ErrorHandlerPageName = "NSDL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "getSignature";

		//alert("Inside getSignature - signature.js");
		//Comemnted on 31-08
		//var sFileName = "tmpSig.tif";
		
		
		//var sFileName = "C:\\temp\\tmpSig.tif";	 
		var sFileName = "C:\\temp\\tSign1.tif";	 
		
		var xmlhttp = new ActiveXObject("Microsoft.XMLHTTP");
		//alert("01-09");
		var sUrl = "signature.aspx?reqId=GET&ACCT_ID="+sAcctId+"&SIGTYPE="+sSigType+"&TYPE=XML";
		//var sUrl = "http://winsoftw2ks/scanner/getImg.asp";		
		xmlhttp.open("POST",sUrl,false);
		xmlhttp.send("");
		var szReply = xmlhttp.ResponseText;
		//alert("SZzzz REPLY ::::  :"+szReply );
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
		//alert('ERROR');
		ado_stream.SaveToFile(sFileName,2);//  ' 2=adSaveCreateOverWrite 		
		}
		catch(e)
		{
			//alert("Exception 11 : "  + e.details);
		}
		//alert("sFileName: "+sFileName);
		return(sFileName);		
	}
	function btnGetSign_onclick()
	{
		ErrorHandlerPageName = "NSDL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "btnGetSign_onclick";

		var sSigFile = getSignature(sAcctId,sSigType);
		ImgEdit1.Image = sSigFile;	
		ImgEdit1.Display();				
	}
	function btnGetSignFile_onclick()
	{
		ErrorHandlerPageName = "NSDL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "btnGetSignFile_onclick";

			var sAcctId = document.all("txtAcctId").value;
			//document.all("ifrmCliSignature").src="../NSDL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;
			document.all("ifrmCliSignature").src="../NSDL/signature.aspx?reqId=GET&SIGTYPE="+sSigType+"&TYPE=TIFF&ACCT_ID="+sAcctId;
	}
	function uploadSig(xmlDoc)
	{
		ErrorHandlerPageName = "NSDL/Scripts/Signature.js";
		ErrorHandlerFunctionName = "uploadSig";

		//alert("inside uploadSig - xmldoc" + xmlDoc);
		//alert("inside uploadSig - xmldoc" + xmlDoc.xml);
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
		
		
		//alert("sStatus:"+sStatus);
		//alert("reply "+ szReply);
		var mStatus="";
		mStatus =sStatus.nodeTypedValue ;
		
		if( mStatus == "ERROR")
		{
		alert("Upload aborted. Signature exceeds maximum size. Please try again.");
		}
		if( mStatus == "SUCCESS");
		{
		alert("Signature Uploaded Successfully.");
		}
		
	}
	