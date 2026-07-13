		

/**********************************************************************/ 
/*Function name :loadDefaultValues() */ 
/*Usage of this function :loads default value in forms controls */ 
/*Input parameter required: none ; calling form should incude an XML iland 
  'XMLDefaultValues.xml'
  which holds   
/**/   
/**********************************************************************/ 
function loadDefaultValues() 
  {
	ErrorHandlerPageName = "Core/Scripts/DefaultValues.js";
	ErrorHandlerFunctionName = "loadDefaultValues";

	var objXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
	if(!objXMLDOM.loadXML(XMLDefaultValues.xml))
	{		
		var Err = "Default value XML incorrect" ;
		//alert(Err);		
	}
	else 
	{
	
		var nodes = objXMLDOM.getElementsByTagName("CONTROL");						
		
		for(var i=0 ; i < nodes.length ; i++)
		{				
			var oElement;								
			var cntrlName = nodes.item(i).childNodes.item(0).text					
			oElement = document.all(nodes.item(i).childNodes.item(0).text);
			if (oElement != null)
			{					
				switch (nodes.item(i).childNodes.item(2).text)
				{
				case  "TEXT"	 :		
				oElement.value = nodes.item(i).childNodes.item(1).text
				
				//added
				//if (nodes.item(i).childNodes.item(3).text == "FALSE")
				//oElement.visible = false;										
				//else	
				//oElement.visible = true ;	
				//end
				break; 
				case  "SELECT"   :							    
				oElement.value = nodes.item(i).childNodes.item(1).text
				break; 
				case  "CHECKBOX" :				
				if (nodes.item(i).childNodes.item(1).text == "TRUE")
				oElement.checked = true ;										
				else	
				oElement.checked = false ;
				//added
				//if (nodes.item(i).childNodes.item(2).text == "FALSE")
				//oElement.visible = false;										
				//else	
				//oElement.visible = true ;				
				//end
				break; 				
				}				
			}
		}				
    } 
 }
		

/**********************************************************************/ 
/*Function name :loadDefaultValues() */ 
/*Usage of this function :loads default value in forms controls */ 
/*Input parameter required: none ; calling form should incude an XML iland 
  'XMLDefaultValues.xml'
  which holds   
/**/   
/**********************************************************************/ 
function getDefaultValues(ctrls) 
  {
	ErrorHandlerPageName = "Core/Scripts/DefaultValues.js";
	ErrorHandlerFunctionName = "getDefaultValues";

	var objXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
		
	if(!objXMLDOM.loadXML(XMLDefaultValues.xml))
	{		
		var Err = "Default value XML incorrect" ;
		alert(Err);		
	}
	else
	{
		
		var nodes = objXMLDOM.getElementsByTagName("CONTROL");	
						
		var parentNode = nodes(0).parentNode;
		//alert("ParentNode's values is(inside.js):"+parentNode);
  		
		for(var i=0; i< ctrls.length;i++)
		{
			if(ctrls[i].type == "text")
			{
				
				var NewNode = nodes(0).cloneNode(true);
				NewNode.childNodes.item(0).text = ctrls[i].name;
				var ctrlValue = ctrls[i].value;
				if(ctrlValue.length !=0)
				{
					
					NewNode.childNodes.item(1).text = ctrls[i].value;
				}
				else
				{
					
					NewNode.childNodes.item(1).text = "";
				}
					
				NewNode.childNodes.item(2).text = "TEXT";
				//added
			//	NewNode.childNodes.item(3).text =  ctrls[i].visible;
			//	NewNode.childNodes.item(4).text =  ctrls[i].style;
			//	NewNode.childNodes.item(5).text =  ctrls[i].enabled;
			
			//end 
				
				parentNode.appendChild(NewNode);	
			}
			if(ctrls[i].tagName == "SELECT")
			{	
				var NewNode = nodes(0).cloneNode(true);
				NewNode.childNodes.item(0).text = ctrls[i].name;
				var ctrlValue = ctrls[i].value;
				if(ctrlValue.length !=0)
					NewNode.childNodes.item(1).text = ctrls[i].value;
				else
					NewNode.childNodes.item(1).text = "";
				NewNode.childNodes.item(2).text = ctrls[i].tagName;
				//added
				//NewNode.childNodes.item(3).text =  ctrls[i].visible;
				//NewNode.childNodes.item(4).text =  ctrls[i].style;
				//NewNode.childNodes.item(5).text =  ctrls[i].enabled;
				
				//end
				
				parentNode.appendChild(NewNode);	
			}		
			if(ctrls[i].type == "checkbox")
			{
				
				var NewNode = nodes(0).cloneNode(true);
				NewNode.childNodes.item(0).text = ctrls[i].name;
				if(ctrls[i].checked == true)
					NewNode.childNodes.item(1).text = "TRUE";
				else
					NewNode.childNodes.item(1).text = "FALSE";
				
				NewNode.childNodes.item(2).text = "CHECKBOX";
			//added	
			/*
				if(ctrls[i].disabled == true)
				{
					NewNode.childNodes.item(3).text = "FALSE";
				}
				else
				{
					NewNode.childNodes.item(3).text = "TRUE";
				}
			*/
				
//	if(ctrls[i].disabled == true)
//		alert("disabled ");
//		NewNode.childNodes.item(3).text = "FALSE";
//	else
//			alert("enabled comes");
//		NewNode.childNodes.item(3).text = "TRUE";
//	NewNode.childNodes.item(3).text =  ctrls[i].visible;
//NewNode.childNodes.item(4).text =  ctrls[i].style;
//NewNode.childNodes.item(5).text =  ctrls[i].enabled;

//end
				
				parentNode.appendChild(NewNode);	
			}
			
		}
		
		var NodeList = objXMLDOM.getElementsByTagName("CONTROL");
		var NodeData = "";
		for(var i=0;i<NodeList.length;i++)
		{
		NodeData = NodeData  + NodeList[i].xml;
		}
		var mData = escape(NodeData);
			document.all("hdnDefaultValuesXml").value = mData;
    } 
    
  
 }

 
 function clearDefaultValues(ctrls) 
 {
 }