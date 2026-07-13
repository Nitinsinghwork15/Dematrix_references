using System;

namespace eDPBOS.NSDL
{
	/// <summary>
	/// Summary description for Nominee.
	/// </summary>
	public class Nominee
	{
		public Nominee()
		{		 
		}
		public string Name ="";
		public int RelationShip ;
		public string Address1 ="";
        public string Address2 = "";
        public string Address3 = "";
        public string Address4 = "";
        public string ZIP = "";
        public string Country = "";
		public bool IsMinor;
		public DateTime Date;
        public string MinorNomineeGuardianName = "";
        public string MinorNomineeGuardianAddress1 = "";
        public string MinorNomineeGuardianAddress2 = "";
        public string MinorNomineeGuardianAddress3 = "";
        public string MinorNomineeGuardianAddress4 = "";
        public string MinorNomineeGuardianCountry = "";
        public string MinorNomineeGuardianPin = "";
        public string NegativeNominationFlag = "";
        public string NegativeNominationRemark = "";
        // Added By Chandni on 29-09-2013
        public int NomineeSharePercentage;
        public string NomineeMobileNo = "";
        public string NomineePhoneNo = "";
        public string NomineeFax = "";
        public string NomineeEmailId = "";
        public string NomineeAadhar = "";
        public string NomineePan = "";
        public string NomineeBankAcctNo = "";
        public string NomineeBankAcctName = "";
        public int  NomineeBankAcctType;
        public string NomineeBankCode = "";
        public string NomineeClientId = "";
        public string SharePercentageEqualityFlag = "";
        public string MinorNomineeGuardianMobile = "";
        public string MinorNomineeGuardianPhone = "";
        public string MinorNomineeGuardianFax = "";
        public string MinorNomineeGuardianEmail = "";
        public string MinorNomineeGuardianAadhar = "";
        public string MinorNomineeGuardianPan = "";
        public string FirstSecondGuardianSameFlag = "";
        public string FirstThirdGuardianSameFlag = "";
        public string SameGuardianFlag = "";
        public string NomineeAadharVaultRefNo = "";
        public string MinorNomineeGuardianAadharVaultRefNo = "";
        public string NomineeVID = "";
        public string NomineeMInorVID = "";
        public string getXML()
		{
			string ResponseXML = "";
			ResponseXML += "<ADDRESS1>"		+  this.Address1			+ "</ADDRESS1>"  ;
			ResponseXML += "<ADDRESS2>"		+  this.Address2			+ "</ADDRESS2>"  ;
			ResponseXML += "<ADDRESS3>"		+  this.Address3			+ "</ADDRESS3>"  ;
			ResponseXML += "<ADDRESS4>"		+  this.Address4			+ "</ADDRESS4>"  ;
			string strDate=(this.Date ==DateTime.MinValue)?"":this.Date.ToString("dd/MM/yyyy");
			ResponseXML += "<DOB>"	+  strDate + "</DOB>"  ;	
			ResponseXML += "<IS_MINOR>"		+  this.IsMinor 			+ "</IS_MINOR>"  ;
			ResponseXML += "<NAME>"			+  this.Name  				+ "</NAME>"  ;			
			ResponseXML += "<RELATION>"		+  this.RelationShip   		+ "</RELATION>"  ;			
			ResponseXML += "<PIN>"			+  this.ZIP   				+ "</PIN>"  ;						
			ResponseXML += "<NEGATIVE_NOMINATION_FLAG>"			    +  this.NegativeNominationFlag  + "</NEGATIVE_NOMINATION_FLAG>"  ;
			ResponseXML += "<NEGATIVE_NOMINATION_REMARKS>"			    +  this.NegativeNominationRemark + "</NEGATIVE_NOMINATION_REMARKS>"  ;
			ResponseXML += "<COUNTRY>"		+  this.Country   			+ "</COUNTRY>"  ;
            ResponseXML += "<FIRST_NOMINEE_SHARE_PERCENTAGE>" + this.NomineeSharePercentage + "</FIRST_NOMINEE_SHARE_PERCENTAGE>";
            ResponseXML += "<FIRST_NOMINEE_MOBILE_NO>" + this.NomineeMobileNo + "</FIRST_NOMINEE_MOBILE_NO>";
            ResponseXML += "<FIRST_NOMINEE_PHONE_NO>" + this.NomineePhoneNo + "</FIRST_NOMINEE_PHONE_NO>";
            ResponseXML += "<FIRST_NOMINEE_FAX>" + this.NomineeFax + "</FIRST_NOMINEE_FAX>";
            ResponseXML += "<FIRST_NOMINEE_EMAIL_ID>" + this.NomineeEmailId + "</FIRST_NOMINEE_EMAIL_ID>";
            ResponseXML += "<FIRST_NOMINEE_AADHAR>" + this.NomineeAadhar + "</FIRST_NOMINEE_AADHAR>";
            ResponseXML += "<FIRST_NOMINEE_PAN>" + this.NomineePan + "</FIRST_NOMINEE_PAN>";
            ResponseXML += "<FIRST_NOMINEE_BANK_ACCT_NO>" + this.NomineeBankAcctNo + "</FIRST_NOMINEE_BANK_ACCT_NO>";
            ResponseXML += "<FIRST_NOMINEE_BANK_ACCT_TYPE>" + this.NomineeBankAcctType + "</FIRST_NOMINEE_BANK_ACCT_TYPE>";
            ResponseXML += "<FIRST_NOMINEE_BANK_CODE>" + this.NomineeBankCode + "</FIRST_NOMINEE_BANK_CODE>";
            ResponseXML += "<FIRST_NOMINEE_CLIENT_ID>" + this.NomineeClientId + "</FIRST_NOMINEE_CLIENT_ID>";
            ResponseXML += "<SHARE_PERCENTAGE_EQUALITY_FLAG>" + this.SharePercentageEqualityFlag + "</SHARE_PERCENTAGE_EQUALITY_FLAG>";

			return(ResponseXML);
		}
	}
	
	
}
