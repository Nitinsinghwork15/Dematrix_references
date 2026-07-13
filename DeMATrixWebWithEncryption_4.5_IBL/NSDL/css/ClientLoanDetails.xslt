<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  <xsl:template match="/">
    <html>
      <head>
        <title>Loan Detail</title>
        <script>
          var lastRowSelected = null;
          function setReturnValue(LoanReqId,BOSTATUS,Clientid)
          {
          document.getElementById("hdnLoanReqId").value="";
          document.getElementById("hdnClientid").value="";
          if(BOSTATUS=="1001")
          {
          document.getElementById("hdnLoanReqId").value =LoanReqId;
          document.getElementById("hdnClientid").value =Clientid;
          document.getElementById("btnCancelLoan").removeAttribute('disabled');
          document.getElementById("btnProcessLoan").removeAttribute('disabled');
          }
          else 
          {
          document.getElementById("btnProcessLoan").disabled=true;
          document.getElementById("btnCancelLoan").disabled=true;
          }
          }
        </script>
      </head>
      <body>
        <table border="1"  style="table-layout:fixed;">
          <tr ALIGN="CENTER" BGCOLOR="SILVER">
            <td align="center">Loan Request Id</td>
            <td align="center">Client Id</td>
            <td align="center">Loan Amount</td>
            <td align="center">Allowed Loan Amount</td>
            <td align="center">Total Valuation</td>
            <td align="center">Business Date</td>
            <td align="center">HOLD Date</td>
            <td align="center">VAL Date</td>
            <td align="center">BO Status</td>
            <td align="center">Remarks</td>
            <td align="center">Entry On</td>
            <td align="center">Authorised On</td>            
            <td align="center">Last Modified On</td>
          </tr>

          <xsl:for-each select="NewDataSet/LoanInfo">
            <tr bgcolor="aabbcc">
              <xsl:attribute name="onmouseover">
                this.bgColor="#ffffff";
              </xsl:attribute>
              <xsl:attribute name="onmouseout">
                this.bgColor="#aabbcc";
              </xsl:attribute>

              <xsl:attribute name="style">
                cursor:hand
              </xsl:attribute>

              <xsl:attribute name="onclick">
                setReturnValue("<xsl:value-of select="LOAN_REQUEST_ID" />","<xsl:value-of select="BO_STATUS" />",<xsl:value-of select="CLIENT_ID" />);
                if(lastRowSelected != null)
                lastRowSelected.className="XMLgridRow";

                this.className="XMLgridRow_selected";
                lastRowSelected = this;
              </xsl:attribute>
              <td>
                <xsl:value-of select="LOAN_REQUEST_ID" />
              </td>
              <td>
                <xsl:value-of select="CLIENT_ID" />
              </td>
              <td align="right">
                <xsl:value-of select="LOAN_AMOUNT" />
              </td>
              <td align="right">
                <xsl:value-of select="ALLOWED_LOAN_AMOUNT" />
              </td>
              <td align="right">
                <xsl:value-of select="TOTAL_VALUATION" />
              </td>
              <td>
                <xsl:value-of select="BUSINESS_DATE" />
              </td>
              <td>
                <xsl:value-of select="HOLD_DATE" />
              </td>
              <td>
                <xsl:value-of select="VAL_DATE" />
              </td>
              <td>
                <xsl:value-of select="DESCRIPTION" />
              </td>
              <td>
                <xsl:value-of select="REMARKS" />
              </td>
              <td>
                <xsl:value-of select="ENTRY_ON" />
              </td>
              <td>
                <xsl:value-of select="AUTHORISED_ON" />
              </td>
                <td>
                  <xsl:value-of select="LAST_MODIFIED_ON" />
                </td>              
            </tr>
          </xsl:for-each>
        </table>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
