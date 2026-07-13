var mstrColor = "";
         
function FindChoice()
// Called inline from choices in the WebClient's outline
{
	var objSource, objTarget, objTags;
	var strCleanID, strTargetID, strTagID;

	// Cancel natural navigation; allows for keyboard access
	window.event.returnValue = false;
  window.event.cancelBubble = true;

	objSource = window.event.srcElement;
	
	if (objSource.id.length == 0)
	  objSource = objSource.children[0];

	// Strip off leading "C" from objSource.ID
	strCleanID = objSource.id.substr(1);
	strTargetID = "Choice" + strCleanID;

	if (objSource.parentElement.className == "bullet")
	{
  	window.event.returnValue = true;
    window.event.cancelBubble = true;
	  return;
	}  
	// Change icon/choice color; show/hide other choices
	if (objSource.parentElement.className == "minus")
	{
		// If it's displaying, as the user clicked it again, hide the text and set the
		// decision point back to its previous state
		objSource.parentElement.className = "plus";

		objTarget = document.all(strTargetID);
		objTarget.style.display = "none";
	}
	else
	{
		// Collapse any that are open
		objTags = document.all.tags("ul");
		for (i = 0; i < objTags.length; i++)
		{
			strTagID = objTags[i].id.substr(0,6);

			if (strTagID == "Choice")
			{
				objTags[i].style.display = "none";
				objTags[i].parentElement.className = "plus";
			}
		}

		// Expand the choice
		objSource.parentElement.className = "minus";

		objTarget = document.all(strTargetID);
		objTarget.style.display = "";
	}
}

function MouseOver()
{
	mstrColor = window.event.srcElement.style.color;
	window.event.srcElement.style.color = "#FF4500";
}

function MouseOut()
{
	window.event.srcElement.style.color = mstrColor;
}

function GoBack()
{
  window.event.returnValue = false;
  window.event.cancelBubble = true;
  
  var aTopLevel = [ 'toc_admin.htm', 'toc_home.htm', 'toc_statusreports.htm',
                    'toc_tasks.htm', 'toc_views.htm', 'goingoffline.htm' ];
  
  for(var i = 0; i < aTopLevel.length; i++)
  {
    if (aTopLevel[i] == window.document.location.pathname.toLowerCase().match(/\/([^/]*)$/)[1])
      return;
  }     
  window.history.back();               
}