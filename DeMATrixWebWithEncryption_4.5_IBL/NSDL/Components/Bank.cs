using System;

namespace eDPBOS
{
	public class BankBranch
	{
		public BankBranch()
		{ 		
		}		
		public string BankName ;
		public string BankCode ;
		public string BranchCode ;
		public string BranchName ;
		public string Address1 ;
		public string Address2 ;
		public string Address3;
		public int pin;
		public string MICR ; 	
		public string IFSC ; 
		public decimal NSDLFranchiseeRatio;
		public decimal CDSLFranchiseeRatio;
        public string GSTINNo;
	}

	/// <summary>
	/// Summary description for Bank.
	/// </summary>
	public class Bank
	{
		public Bank()
		{ 
		
		}
				
		public string AccountNumber;
		public string AccountType ;
		public string Name;
		public string Branch;
		public string MICR;
		public string Address1;
		public string Address2;
		public string Address3;
		public string Address4;
        public string panflag;
        public string PIN;
		public string BankCode ;
        public string FinancialStatus;

        //byp
        public string LEINo;
        public string NetWorth;
        public string NetWorthDt;
        
        




   
        public string NatureOfBusiness;
        public string GSTIN;


		public string getXML()
		{
			string ResponseXML = "";

			ResponseXML += "<ACCT_NUMBER>"	+ this.AccountNumber 	+ "</ACCT_NUMBER>"  ;
			ResponseXML += "<ACCT_TYPE>"	+  this.AccountType		+ "</ACCT_TYPE>"  ;
			ResponseXML += "<ADDRESS1>"		+  this.Address1		+ "</ADDRESS1>"  ;
			ResponseXML += "<ADDRESS2>"		+  this.Address2		+ "</ADDRESS2>"  ;
			ResponseXML += "<ADDRESS3>"		+  this.Address3		+ "</ADDRESS3>"  ;
			ResponseXML += "<ADDRESS4>"		+  this.Address4		+ "</ADDRESS4>"  ;
			ResponseXML += "<BANK_CODE>"	+  this.BankCode 		+ "</BANK_CODE>"  ;
			ResponseXML += "<BRANCH>"		+  this.Branch 			+ "</BRANCH>"  ;
			ResponseXML += "<MICR>"			+	this.MICR 			+ "</MICR>"  ; 
			ResponseXML += "<NAME>"			+  this.Name 			+ "</NAME>"  ;
			ResponseXML += "<PIN>"			+  this.PIN 			+ "</PIN>"  ;
            //	ResponseXML += "<NATURE_OF_BUSINESS>"			+  this.NatureOfBusiness+ "</NATURE_OF_BUSINESS>"  ;
            //	ResponseXML += "<FINANCIAL_STATUS>"			+  this.FinancialStatus + "</FINANCIAL_STATUS>"  ;

            //byp
            ResponseXML += "<LEINo>" + this.LEINo + "</LEINo>";
            ResponseXML += "<NetWorth>" + this.NetWorth + "</NetWorth>";
            ResponseXML += "<NetWorthDt>" + this.NetWorthDt + "</NetWorthDt>";
            ResponseXML += "<panflag>" + this.panflag + "</panflag>";

            return (ResponseXML);

		}
	}

}
