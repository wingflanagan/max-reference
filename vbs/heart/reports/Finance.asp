<%Option Explicit%>
<html>
<head><title>MAX Heart Financial Reports</title></head>
<body bgcolor=white style="font:10pt Arial">
<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
	    <p><font color=purple size=3><b>Financial Reports</b></font></p>
		<table border="0" cellpadding="2" cellspacing="0" style="font:10pt Arial">
					<%
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objCmd
					Dim objCmd1
					Dim objCmd3
					Dim objCmd2
					Dim objRSNurse
					Dim objParm2
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Dim UserRS
					Dim FinAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FinAccess= UserRS("FullInsurance")
					%>
					<%If FinAccess then%>

					<%If Session("user_id") = "mpeccoud" or Session("user_id") = "arich" or Session("user_id") = "parvani" then  %>
					<tr valign=top><form target="report" action="listFinanceChecked.asp" method=post name=frmDisplay ID="Form2">
							<td ><b><li>Payors Checked</font></td>
							<td >	between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text5">
							and date<input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text6">
							Saved by:<Select name="txtVerifiedBy" ID="Select2">
											<Option>
											<Option >Cynthia Bowden
											<Option >Elsbeth Bursell
											<Option>Jojo Zeng
											<Option>Katherine McFerrin
											<Option>Videl Short
											<Option>Yifei Tan
											</Select></td>

							<td><input type=submit name=btnSubmit value="View" ID="Submit1"></form></td>
						</tr>
						<tr valign=top><form target="report" action="listFinanceNotes.asp" method=post name=frmDisplay ID="Form6">
							<td ><b><li>Payor's Communication Notes</font></td>
							<td >	between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text3">
							and date<input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text4">
							Saved by:<Select name="txtVerifiedBy" ID="Select1">
											<Option>
											<Option >Cynthia Bowden
											<Option >Elsbeth Bursell
											<Option>Jojo Zeng
											<Option>Katherine McFerrin
											<Option>Videl Short
											<Option>Yifei Tan
											</Select></td>

							<td><input type=submit name=btnSubmit value="View" ID="Submit5"></form></td>
						</tr>
					<%end if %>

						 <tr valign=top><form target="report" action="listInsuranceTerminatedVisit.asp" method=post name=frmDisplay ID="Form13">
							<td colspan="2"><b><li>Listed Patients with Expiring WU Eval. Auth. within the Month</font></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit13"></form></td>
						</tr>

						<tr valign=top><form target="report" action="listInsuranceTerminatedTx.asp" method=post name=frmDisplay ID="Form4">
							<td colspan="2"><b><li>Listed Patients with Expiring Tx Auth. in 4 Weeks</font></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit3"></form></td>
						</tr>

					<tr valign=top><form target="report" action="listInsuranceListedLifetime.asp" method=post name=frmDisplay ID="Form7">
						<td colspan="2"><b><li>Listed Patients with Lifetime Max</font></td>
						<td><input type=submit name=btnSubmit value="View" ID="Submit6"></form></td>
					</tr>
					<tr valign=top><form target="report" action="listInsuranceListedTxMax.asp" method=post name=frmDisplay ID="Form8">
						<td colspan="2"><b><li>Listed Patients with Transplant Max</font></td>
						<td><input type=submit name=btnSubmit value="View" ID="Submit7"></form></td>
					</tr>
					<tr valign=top><form target="report" action="listInsuranceAcknowledgmt.asp" method=post name=frmDisplay ID="Form12">
						<td colspan="2"><b><li>Listed Patients and Financial Acknowledgement</font></td>
						<td><input type=submit name=btnSubmit value="View" ID="Submit12"></form></td>
					</tr>
					
					 					
					<tr valign=top><form target="report" action="listActivated.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form3">
							<td ><b><li>Waitlist Activation Activities for Billing Use</font></td>
							<td align="center">Between:<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text9">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text10"></td>
							<td>

							<input type=submit name=btnSubmit value="View" ID="Submit2">

							</form></td>
						</tr>
					<tr valign=top><form target="report" action="listInsuranceClearance.asp" method=post name=frmDisplay ID="Form9">
						<td colspan="2"><b><li>Patients with Insurance Clearance</font></td>
						<td><input type=submit name=btnSubmit value="View" ID="Submit8"></form></td>
					</tr>
					<tr valign=top><form target="report" action="ListFinanceToCheck.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
							<td nowrap><b><li>Finance Report/Patients to Verify Insurance By</font></td>
							<td align="center">Between:<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text1">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text2"></td>

							<td><input type=submit name=btnSubmit value="View" ID="Submit9"></form></td>
						</tr>
						<tr valign=top><form target="report" action="listInsuranceCheck.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form10">
							<td colspan="2"><b><li>Patients with Current on Date past 6 months</font></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit10"></form></td>
						</tr>
						<tr valign=top><form target="report" action="listInsuranceNewReferral.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form11">
							<td colspan="2"><b><li>New Referrals to Check Insurance (Short list)</font></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit11"></form></td>
						</tr>
						<tr valign=top><form target="report" action="listInsuranceMedicaid.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form14">
							<td colspan="2"><b><li>Medicaid Pre-Tx Patient</font></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit14"></form></td>
						</tr>
						<%End If%>
					</table>
					<%UserRS.Close
					Set UserRS=Nothing
					oConn.Close
					Set oConn = Nothing%>
</body>
</html>