<%Option Explicit%>
<html>
<head><title>MAX Lung Financial Reports</title></head>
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

					<%If Session("user_id") = "mpeccoud" or Session("user_id") = "arich" or Session("user_id") = "parvani"  then  %>
					<tr><td colspan=3><hr></td></tr>
					<tr><form target="report" action="listFinanceChecked.asp" method=post name=frmDisplay ID="Form2">
							<td ><b>Payors Checked</td>
							<td >Between:<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text5">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text6">
							&nbsp;&nbsp;Saved by:<Select name="txtVerifiedBy" ID="Select2">
											<Option>
											<Option >Cynthia Bowden
											<Option >Elsbeth Bursell
											<Option>Jojo Zeng
											<Option>Katherine McFerrin
											<Option>Videl Short
											<Option>Yifei Tan
											</Select></td>

							<td><input type=submit name=btnSubmit value="View" ID="Submit1"></form></td></tr><tr><td colspan=3><hr></td>
						</tr>
						<tr><form target="report" action="listFinanceNotes.asp" method=post name=frmDisplay ID="Form6">
							<td ><b>Payor's Communication Notes</td>
							<td >Between:<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text3">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text4">
							&nbsp;&nbsp;Saved by:<Select name="txtVerifiedBy" ID="Select1">
											<Option>
											<Option >Cynthia Bowden
											<Option >Elsbeth Bursell
											<Option>Jojo Zeng
											<Option>Katherine McFerrin
											<Option>Videl Short
											<Option>Yifei Tan
											</Select></td>

							<td><input type=submit name=btnSubmit value="View" ID="Submit5"></form></td></tr><tr><td colspan=3><hr></td>
						</tr>
					<%end if %>

					    <tr><form target="report" action="listInsuranceExpiringEval.asp" method=post name=frmDisplay ID="Form13">
							<td colspan="2"><b>Listed Patients with Expiring WU Eval. Auth. within the month</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit13"></form></td></tr><tr><td colspan=3><hr></td>
						</tr>
						<tr><form target="report" action="listInsuranceTerminatedTx.asp" method=post name=frmDisplay ID="Form4">
							<td colspan="2"><b>Listed Patients with Expiring Tx Auth. in 4 Weeks</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit3"></form></td></tr><tr><td colspan=3><hr></td>
						</tr>

					<tr><form target="report" action="listInsuranceListedLifetime.asp" method=post name=frmDisplay ID="Form7">
						<td colspan="2"><b>Listed Patients with Lifetime Max</td>
						<td><input type=submit name=btnSubmit value="View" ID="Submit6"></form></td></tr><tr><td colspan=3><hr></td>
					</tr>
					<tr><form target="report" action="listInsuranceListedTxMax.asp" method=post name=frmDisplay ID="Form8">
						<td colspan="2"><b>Listed Patients with Transplant Max</td>
						<td><input type=submit name=btnSubmit value="View" ID="Submit7"></form></td></tr><tr><td colspan=3><hr></td>
					</tr>
                    <tr><form target="report" action="listInsuranceAcknowledgmt.asp" method=post name=frmDisplay ID="Form5">
						<td colspan="2"><b>Listed Patients and Financial Acknowledgement</td>
						<td><input type=submit name=btnSubmit value="View" ID="Submit4"></form></td></tr><tr><td colspan=3><hr></td>
					</tr>    

					<tr><form target="report" action="listInsuranceClearance.asp" method=post name=frmDisplay ID="Form9">
						<td colspan="2"><b>Patients with Insurance Clearance</td>
						<td><input type=submit name=btnSubmit value="View" ID="Submit8"></form></td></tr><tr><td colspan=3><hr></td>
					</tr>
						<tr><form target="report" action="ListFinanceToCheck.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
							<td nowrap><b>Finance Report/Patients to Verify Insurance By</td>
							<td align="center">Between:<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text1">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text2"></td>

							<td><input type=submit name=btnSubmit value="View" ID="Submit9"></form></td></tr><tr><td colspan=3><hr></td>
						</tr>
						<tr><form target="report" action="listInsuranceCheck.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form10">
							<td colspan="2"><b>Patients with Current on Date past 6 months</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit10"></form></td></tr><tr><td colspan=3><hr></td>
						</tr>
						<tr><form target="report" action="listInsuranceNewReferral.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form11">
							<td colspan="2"><b>New Referrals to Check Insurance (Short list)</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit11"></form></td></tr><tr><td colspan=3><hr></td>
						</tr>
						<tr><form target="report" action="listActivated.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form3">
							<td ><b>Waitlist Activation Activities for Billing Use</td>
							<td align="center">Between:<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text9">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text10"></td>
							<td>

							<input type=submit name=btnSubmit value="View" ID="Submit2">

							</form></td></tr><tr><td colspan=3><hr></td>
						</tr>
						<tr><form target="report" action="listInsuranceMedicaid.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form14">
							<td colspan="2"><b>Medicaid Pre-Tx Patient</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit14"></form></td></tr><tr><td colspan=3><hr></td>
						</tr>
						<%End If%>
					</table>
					<%UserRS.Close
					Set UserRS=Nothing
					oConn.Close
					Set oConn = Nothing%>
</body>
</html>