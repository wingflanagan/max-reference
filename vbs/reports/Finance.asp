<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">

<SCRIPT LANGUAGE="JavaScript">
// The following functions were written by Tom Wittbrodt
// Copyright (c) 1998, 1999 Tom Wittbrodt
// License is granted if and only if this entire
// copyright notice is included.
function validate_date(date_field, desc) {
        if (!date_field.value)
                return true;
        var in_date = stripCharString(date_field.value," ");
        in_date = in_date.toUpperCase();
        var date_is_bad = 0;
        if (!allowInString(in_date,"/0123456789T+-"))
                date_is_bad = 1; // invalid characters in date
        if (!date_is_bad) {
                var has_rdi = 0;
                if (in_date.indexOf("T") >= 0){
                        has_rdi = 1;
                }
                if (!date_is_bad && has_rdi && (in_date.indexOf("T") != 0)) {
                        date_is_bad = 2; // relative date index character is not in first position
                }
                if (!date_is_bad && has_rdi && (in_date.length == 1)) {
                        var d = new Date();
						var return_month = parseInt(d.getMonth() + 1).toString();
						return_month = (return_month.length==1 ? "0" : "") + return_month;
						var return_date =  parseInt(d.getDate()).toString();
						return_date = (return_date.length==1 ? "0" : "") + return_date;
				        in_date = return_month + "/" + return_date + "/" + get_full_year(d);
                        has_rdi = 0; // date doesn't have rdi char anymore (will also cause failure of add'l rdi checks, which is a good thing)
                }
                if (!date_is_bad && has_rdi && (in_date.length > 1) && !(in_date.charAt(1) == "+" || in_date.charAt(1) == "-")) {
                        date_is_bad = 3; // length of rdi string is greater than 1 but second char is not "+" or "-"
                }
                if (!date_is_bad && has_rdi && isNaN(parseInt(in_date.substring(2,in_date.length),10))) {
                        date_is_bad = 4; // rdi value is not a number
                }
                if (!date_is_bad && has_rdi && (parseInt(in_date.substring(2,in_date.length),10) < 0)) {
                        date_is_bad = 5; // rdi value is not a positive integer
                }
                if (!date_is_bad && has_rdi) {
                        var d = new Date();
                        ms = d.getTime();
                        offset = parseInt(in_date.substring(2,in_date.length),10);
                        if(in_date.charAt(1) == "+") {
                                ms += (86400000 * offset);
                        } else {
                                ms -= (86400000 * offset);
                        }
                        d.setTime(ms);
						var return_month = parseInt(d.getMonth() + 1).toString();
						return_month = (return_month.length==1 ? "0" : "") + return_month;
						var return_date =  parseInt(d.getDate()).toString();
						return_date = (return_date.length==1 ? "0" : "") + return_date;
				        in_date = return_month + "/" + return_date + "/" + get_full_year(d);
                        has_rdi = 0;
                }
        }
        if (!date_is_bad) {
                var date_pieces = new Array();
                date_pieces = in_date.split("/");
                if (date_pieces.length == 2) {
                        var d = new Date();
                        in_date = in_date + "/" + get_full_year(d);
                        date_pieces = in_date.split("/");
                }
                if (date_pieces.length != 3 || parseInt(date_pieces[0],10) < 1 || parseInt(date_pieces[0],10) > 12
                                || parseInt(date_pieces[1],10) < 1 || parseInt(date_pieces[1],10) > 31
                                || (date_pieces[2].length != 2 && date_pieces[2].length != 4)) {
                        date_is_bad = 6;  // date is not in format of m[m]/d[d]/yy[yy]
                }
        }
        if (date_is_bad) {
                alert(desc + " must be in the format of mm/dd/yy, mm/dd/yyyy, t, t+n or t-n.");
                date_field.focus();
                return (false);
        }

        var ms = Date.parse(in_date);
        var d = new Date();
        d.setTime(ms);
		var return_date = d.toLocaleString();
		var return_month = parseInt(d.getMonth() + 1).toString();
		return_month = (return_month.length==1 ? "0" : "") + return_month;
		var return_date =  parseInt(d.getDate()).toString();
		return_date = (return_date.length==1 ? "0" : "") + return_date;
        return_date = return_month + "/" + return_date + "/" + get_full_year(d);
        date_field.value = return_date;
        return true;
}       // normalize the year to yyyy
function get_full_year(d) {
		var y = ""
		if (d.getFullYear() != null)
		{
			y = d.getFullYear();
			if (y < 1970) y+= 100;
		} else
		{
	        y = d.getYear();
	        if (y > 69  && y < 100) y += 1900;
	        if (y < 1000) y += 2000;
		}
        return y;
}
// The following functions were written by Gordon McComb
// More information can be found here: http://www.javaworld.com/javaworld/jw-02-1997/jw-02-javascript.html
function stripCharString (InString, CharString)  {
        var OutString="";
   for (var Count=0; Count < InString.length; Count++)  {
        var TempChar=InString.substring (Count, Count+1);
      var Strip = false;
      for (var Countx = 0; Countx < CharString.length; Countx++) {
        var StripThis = CharString.substring(Countx, Countx+1)
         if (TempChar == StripThis) {
                Strip = true;
            break;
         }
      }
      if (!Strip)
        OutString=OutString+TempChar;
   }
        return (OutString);
}
function allowInString (InString, RefString)  {
        if(InString.length==0) return (false);
        for (var Count=0; Count < InString.length; Count++)  {
        var TempChar= InString.substring (Count, Count+1);
      if (RefString.indexOf (TempChar, 0)==-1)
        return (false);
   }
   return (true);
}

</SCRIPT>



	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			
			<tr>
			

				<%'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objCmd
					Dim objCmd1
					Dim objCmd3
					Dim objCmd2
					Dim objParm2
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim objRSNurse
					Dim adInteger
					Dim adParamInput
					
					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					'Verify user access rights
					Dim UserRS
					Dim FinAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FinAccess= UserRS("FullInsurance")
					

					If Len(Request.QueryString("ID"))>0 then
					
					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute%>
				
				
			
					
				<%
				objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing

				
				else%>
				
				<%End If%>
			<td valign="top" width="597">
			
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td><font color="#191995" size=3><b>Financial Reports</b></font></td>
					</tr>
					</table>
					<br>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<%If FinAccess then%>
					
					<%If Session("user_id") = "mpeccoud" then  %>	
					<tr bgcolor="#dbdbdb"><form target="report" action="listFinanceChecked.asp" method=post name=frmDisplay>
							<td ><font face="Arial Black">1. Payors Checked</font></td>
							<td >	between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							Saved by:<Select name="txtVerifiedBy" ID="Select1">
											<Option>
											<Option>Catherine Villiers
											<Option >Cynthia Bowden
											<Option >Elsbeth Bursell
											<Option>Jojo Zeng
											<Option>Katherine McFerrin
											<Option>Patricia Williams
											<Option>Videl Short
											<Option>Yifei Tan
											</Select></td>

							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
					<tr><form target="report" action="listFinanceNotes.asp" method=post name=frmDisplay>
							<td ><font face="Arial Black">2. Payor's Communication Notes</font></td>
							<td >	between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							Saved by:<Select name="txtVerifiedBy" ID="Select2">
											<Option>
											<option>Catherine Villiers
											<Option >Cynthia Bowden
											<Option >Elsbeth Bursell
											<Option>Jojo Zeng
											<Option>Katherine McFerrin
											<Option>Patricia Williams
											<Option>Videl Short
											<Option>Yifei Tan
											</Select></td>

							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
					<%end if %>	
						
					     <tr bgcolor="#dbdbdb"><form target="report" action="listInsuranceTerminatedVisit.asp" method=post name=frmDisplay ID="Form13">
							<td colspan="2"><font face="Arial Black">3. Pre-Listed Patients with Expiring Pre Visits Auth. in 30 Days</font></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit13"></form></td>
						</tr>
						<tr><form target="report" action="listInsuranceTerminatedTx.asp" method=post name=frmDisplay ID="Form3">
							<td colspan="2"><font face="Arial Black">4. Listed Patients with Expiring Tx Auth. in 30 Days</font></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit3"></form></td>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listInsuranceTerminatedPost.asp" method=post name=frmDisplay ID="Form2">
							<td colspan="2"><font face="Arial Black">5. Post Patients with Expiring Post Tx Care Auth. in 30 Days</font></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit4"></form></td>
						</tr>					
					
						<tr><form target="report" action="listInsuranceCheck.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form8">
							<td colspan="2"><font face="Arial Black">6. Active Listed Patients with Plan Last Current Date</font></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit7"></form></td>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listInsuranceNewReferral.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form9">
							<td colspan="2"><font face="Arial Black">7. New Referrals to Check Insurance (Short list)</font></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit8"></form></td>
						</tr>
						<tr><form target="report" action="listInsuranceAcknowledgmt.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form6">
							<td colspan="2"><font face="Arial Black">8. Active Listed Patients and Financial Acknowledgement</font></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit6"></form></td>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listBilling.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form4">
							<td ><font face="Arial Black">9. Weekly Billing Office</font></td>
							<td  align="center" >clinic between: date<input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text7">
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text8"></td>
							<td>
							
							<input type=submit name=btnSubmit value="View" ID="Submit2">
							
							</form></td>
						</tr>
						<tr ><form target="report" action="listActivated.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form11">
							<td ><font face="Arial Black">10. Waitlist Activation Activities for Billing Use</font></td>
							<td  align="center" >between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text9">
							and date: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text10"></td>
							<td>
							
							<input type=submit name=btnSubmit value="View" ID="Submit10">
							
							</form></td>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listTerminated.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form12">
							<td ><font face="Arial Black">11. Terminated During Workup</font></td>
							<td  align="center" >between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text11">
							and date: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text12"></td>
							<td>
							
							<input type=submit name=btnSubmit value="View" ID="Submit11">
						
							</form></td>
						</tr>
						<tr ><form target="report" action="listInsuranceMedicaid.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
							<td colspan="2"><font face="Arial Black">12. Medicaid Pre-Tx Patient</font></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit1"></form></td>
						</tr>
						
						<tr bgcolor="#dbdbdb"><form target="report" action="listReminders.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form10">
							<td><font face="Arial Black">13. Reminders List</font></td>
							<td >
						<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees where Inactive=0 Order by EmployFName, EmployLName", Oconn, 1, 3
								%>
							For:<select name=cboNurse ID="Select4">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option><%=objRSNurse("EmployFName")&" "&objRSNurse("EmployLName")%></option>
							<%
							objRSNurse.MoveNext
							Loop

							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing

							%>
							</select>
							Sort by:<Select name=txtSort ID="Select5">
											<Option>
											<Option value="PatientName">Patient
											<Option value="ReminderDate">Date
											</Select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit9"></form></td>
						</tr>
					
					
					<%End If%>
					</table>
						
					
					<br>
					<%UserRS.Close
					Set UserRS=Nothing
					oConn.Close
					Set oConn = Nothing%>

					</td>
			</tr>
		</table>
	</body>

</html>

