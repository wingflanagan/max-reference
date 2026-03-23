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
	<%Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientFUVisit"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "VID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("VID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute%>
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			
			<tr>
				
				<td valign="top" width="597">



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function



					%>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><p>Visit Date: <font color="Red"><%=objRS2("VisitDate")%></font></p></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
							<td ><p>Physician: <font color="Red"><%=objRS2("FName")&" "&objRS2("LName")%></font></p></td>

					</tr>
					</table>
					<hr color="#191995">
				<%


	If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE FUVisits SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtNoncomplianceDate"))=0 Then
						strSQL = strSQL & ", NoncomplianceDate = Null"
					Else
						strSQL = strSQL & ", NoncomplianceDate = '"& Cstr(Request.Form("txtNoncomplianceDate"))&"'"
					End If
					If Request.Form("chkNonCompImmuno")=1 Then
						strSQL = strSQL & ", NonCompImmuno = 1"
					Else
					strSQL = strSQL & ", NonCompImmuno = 0"
					End If
					If Request.Form("chkNonCompAffordImmuno")=1 Then
						strSQL = strSQL & ", NonCompAffordImmuno = 1"
					Else
					strSQL = strSQL & ", NonCompAffordImmuno = 0"
					End If
					If Request.Form("chkNonCompMed")=1 Then
						strSQL = strSQL & ", NonCompMed = 1"
					Else
					strSQL = strSQL & ", NonCompMed = 0"
					End If
					If Request.Form("chkNonCompRegimen")=1 Then
						strSQL = strSQL & ", NonCompRegimen = 1"
					Else
					strSQL = strSQL & ", NonCompRegimen = 0"
					End If
					strSQL = strSQL & ", Medication = '"& Cstr(Request.Form("txtMedication"))&"'"
					strSQL = strSQL & ", Regimen = '"& Cstr(Request.Form("txtRegimen")) & "'"
					strSQL = strSQL & ", KGraft = '"& Cstr(Request.Form("txtKGraft")) & "'"
					strSQL = strSQL & ", Dialysis = '" &Cstr(Request.Form("txtDialysis")) & "' "
					strSQL = strSQL & ", LGraft = '" &Cstr(Request.Form("txtLGraft")) & "' "
					strSQL = strSQL & ", PGraft = '" &Cstr(Request.Form("txtPGraft")) & "' "
					strSQL = strSQL & ", PRemoved = '" &Cstr(Request.Form("txtPRemoved")) & "' "
					strSQL = strSQL & ", DonorCATScan = '" &Cstr(Request.Form("txtDonorCATScan")) & "' "
					strSQL = strSQL & ", DonorSpecifyCATScan = '" &Cstr(Request.Form("txtDonorSpecifyCATScan")) & "' "
					strSQL = strSQL & ", DonorMRI = '" &Cstr(Request.Form("txtDonorMRI")) & "' "
					strSQL = strSQL & ", DonorSpecifyMRI = '" &Cstr(Request.Form("txtDonorSpecifyMRI")) & "' "
					strSQL = strSQL & ", DonorUS = '" &Cstr(Request.Form("txtDonorUS")) & "' "
					strSQL = strSQL & ", DonorSpecifyUS = '" &Cstr(Request.Form("txtDonorSpecifyUS")) & "' "
					strSQL = strSQL & ", DonorReadmit = '" &Cstr(Request.Form("txtDonorReadmit")) & "' "
					strSQL = strSQL & ", DonorKComplication = '" &Cstr(Request.Form("txtDonorKComplication")) & "' "
					strSQL = strSQL & ", DonorSpecifyComplication = '" &Cstr(Request.Form("txtDonorSpecifyComplication")) & "' "
					If Len(Request.Form("txtDonorAddedtoUNOS"))>0 then
					strSQL = strSQL & ", DonorAddedtoUNOS = " &Cstr(Request.Form("txtDonorAddedtoUNOS")) 
					End IF
					strSQL = strSQL & ", Diabetes = '" &Cstr(Request.Form("txtDiabetes")) & "' "
					strSQL = strSQL & ", DiabetesOnset = '" &Cstr(Request.Form("txtDiabetesOnset")) & "' "
					strSQL = strSQL & ", STSerumCr = '" &Cstr(Request.Form("txtSTSerumCr")) & "' "
					If Len(Request.Form("txtSerumCr"))=0 Then
						strSQL = strSQL & ", SerumCr = Null"
					Else
						strSQL = strSQL & ", SerumCr = "& CDbl(Request.Form("txtSerumCr"))
					End If
					strSQL = strSQL & ", UrineProtein = '" &Cstr(Request.Form("txtUrineProtein")) & "' "
					strSQL = strSQL & ", ProteinRatio = '" &Cstr(Request.Form("txtProteinRatio")) & "' "
					strSQL = strSQL & ", Pregnancy = '" &Cstr(Request.Form("txtPregnancy")) & "' "
					strSQL = strSQL & ", ProblemList = '" &Cstr(Request.Form("txtProblemList")) & "' "
					strSQL = strSQL & ", LRejectionEpisode = '"& Cstr(Request.Form("txtLRejectionEpisode")) & "'"
					strSQL = strSQL & ", LBiopsy = '"& Cstr(Request.Form("txtLBiopsy")) & "'"
					strSQL = strSQL & ", KRejectionEpisode = '"& Cstr(Request.Form("txtKRejectionEpisode")) & "'"
					strSQL = strSQL & ", KBiopsy = '"& Cstr(Request.Form("txtKBiopsy")) & "'"
					strSQL = strSQL & ", PRejectionEpisode = '"& Cstr(Request.Form("txtPRejectionEpisode")) & "'"
					strSQL = strSQL & ", PBiopsy = '"& Cstr(Request.Form("txtPBiopsy")) & "'"
					strSQL = strSQL & ", Date1stDialyzed = '"& Cstr(Request.Form("txtDate1stDialyzed")) & "'"

					If Len(Request.Form("txtDatePRemoved"))=0 Then
						strSQL = strSQL & ", DatePRemoved = Null"
					Else
						strSQL = strSQL & ", DatePRemoved = '"& Cstr(Request.Form("txtDatePRemoved"))&"'"
					End If
					If Len(Request.Form("txtDateInsulin"))=0 Then
						strSQL = strSQL & ", DateInsulin = Null"
					Else
						strSQL = strSQL & ", DateInsulin = '"& Cstr(Request.Form("txtDateInsulin"))&"'"
					End If
					If Len(Request.Form("txtInsulinUnits"))=0 Then
						strSQL = strSQL & ", InsulinUnits = Null"
					Else
						strSQL = strSQL & ", InsulinUnits = "& CInt(Request.Form("txtInsulinUnits"))
					End If
					strSQL = strSQL & ", STUnits = '" &Cstr(Request.Form("txtSTUnits")) & "' "
					strSQL = strSQL & ", MedSugar = '" &Cstr(Request.Form("txtMedSugar")) & "' "
					strSQL = strSQL & ", MethodInsulin = '" &Cstr(Request.Form("txtMethodInsulin")) & "' "
					strSQL = strSQL & ", MethodDiet = '" &Cstr(Request.Form("txtMethodDiet")) & "' "
					strSQL = strSQL & ", MethodNoTreat = '" &Cstr(Request.Form("txtMethodNoTreat")) & "' "


					strSQL = strSQL & ", Conversion = '" &Cstr(Request.Form("txtConversion")) & "' "
					If Len(Request.Form("txtDateConversion"))=0 Then
						strSQL = strSQL & ", DateConversion = Null"
					Else
						strSQL = strSQL & ", DateConversion = '"& Cstr(Request.Form("txtDateConversion"))&"'"
					End If
					strSQL = strSQL & ", Malignancy = '" &Cstr(Request.Form("txtMalignancy")) & "' "
					strSQL = strSQL & ", MalDonorRelated = '" &Cstr(Request.Form("txtMalDonorRelated")) & "' "
					strSQL = strSQL & ", MalReccTumor = '" &Cstr(Request.Form("txtMalReccTumor")) & "' "
					strSQL = strSQL & ", MalNovoTumor = '" &Cstr(Request.Form("txtMalNovoTumor")) & "' "
					strSQL = strSQL & ", MalLymph = '" &Cstr(Request.Form("txtMalLymph")) & "' "
					If Request.Form("chkMalForm")=1 Then
						strSQL = strSQL & ", MalForm = 1"
					Else
					strSQL = strSQL & ", MalForm = 0"
					End If
					strSQL = strSQL & ", AntiHypertens = '" &Cstr(Request.Form("txtAntiHypertens")) & "' "
					strSQL = strSQL & ", Hypertension = '" &Cstr(Request.Form("txtHypertension")) & "' "
					strSQL = strSQL & ", SpecifyHypert = '" &Cstr(newstr(Request.Form("txtSpecifyHypert"))) & "' "
					strSQL = strSQL & ", Insulin = '" &Cstr(Request.Form("txtInsulin")) & "' "

					'Set the Where clause
					strSQL = strSQL & " Where (VisitID =" & Request.QueryString("VID")&") "

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strSQL
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing

					If Request.Form("txtMalignancy") = "Yes" and not Request.Form("chkMalForm") = 1 Then
						'Add a reminder .

						'Set required variables
						adCmdText = 1

						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date& _
									"','Zeila Schmidt', 'Need Malignancy Form sent to UNOS'"

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

					End If


		End If
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From FUVisits Where VisitID="&Request.QueryString("VID")&" " , oConn, 1, 3%>

				<%

					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing
' *******************************************************************************************************
' * Step1: Display the Clinical status data of a selected recipient from scroll bar
' *******************************************************************************************************

If not objRS2("Program")="Donor" then%>

				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
						<tr><form action="clinicalEvent.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString("VID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">

							<td width="20%"><p><font face="Arial Black">Noncompliance</font></p></td>
							<td width="8%" bgcolor="#dbdbdb">Date</td>
							<td width="15%"><input type=text name=txtNoncomplianceDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("NoncomplianceDate")%>></td>
							<td width="57%" bgcolor="#dbdbdb">Indicate areas of noncompliance:</td>
						</tr>
						<tr><td colspan="3"></td>
							<td >
								<input type=checkbox name=chkNonCompImmuno value=1
								<% If objRS("NonCompImmuno") then Response.Write "Checked"%>>
									Immunosupression medication</td>
						</tr>
						<tr><td colspan="3"></td>
							<td >
								<input type=checkbox name=chkNonCompAffordImmuno value=1
								<% If objRS("NonCompAffordImmuno") then Response.Write "Checked"%>>
									Patient unable to afford immuno medications</td>
						</tr>
						<tr><td colspan="3"></td>
							<td>
								<input type=checkbox name=chkNonCompMed value=1
								<% If objRS("NonCompMed") then Response.Write "Checked"%>>
									Other medication, specify <input type=text name="txtMedication" size=21 maxlength=50 value="<%=objRS("Medication")%>"></td>
						</tr>
						<tr><td colspan="3"></td>
							<td >
								<input type=checkbox name=chkNonCompRegimen value=1
								<% If objRS("NonCompRegimen") then Response.Write "Checked"%>>
									Other therapeutic regimen, specify <input type=text name="txtRegimen" size=14 maxlength=50 value="<%=objRS("Regimen")%>"></td>
						</tr>
						</table>

				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="20%"><p><font face="Arial Black">Kidney Graft Status</font></p></td>
							<td width="25%"><input type=radio name=txtKGraft value=Functionning <% If objRS("KGraft")="Functionning" Then Response.Write "CHECKED"%>>Functionning
										<input type=radio name=txtKGraft value=Failed <% If objRS("KGraft")="Failed" Then Response.Write "CHECKED"%>>Failed</td>
							<td width="55%" bgcolor="#dbdbdb"> If Failed, enter primary and contributory causes in <a href="../patient/medicalEvent.asp?ID=<%=objRS("PatientID")%>" target="_blank">Clinical Event</a>
							session</td>
						</tr>

						<tr></tr>
						<tr><td></td>
							<td  bgcolor="#dbdbdb">Dialysis since last f/u</td>
							<td bgcolor="#dbdbdb"><Select name=txtDialysis>
											<Option <% If objRS("Dialysis")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Dialysis")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("Dialysis")="Yes, resumed maintenance dialysis" Then Response.Write "Selected"%>>Yes, resumed maintenance dialysis
											<Option <% If objRS("Dialysis")="Yes, no maintenance resumption" Then Response.Write "Selected"%>>Yes, no maintenance resumption
											<Option <% If objRS("Dialysis")="Yes, maintenance resumption unknown" Then Response.Write "Selected"%>>Yes, maintenance resumption unknown
											<Option <% If objRS("Dialysis")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select>
									If Yes, enter detail in	<a href="../patient/medicalEvent.asp?ID=<%=objRS("PatientID")%>" target="_blank">Clinical Event</a> session</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td  bgcolor="#dbdbdb">Urine Protein found</td>
							<td >
								<input type=radio name=txtUrineProtein value=Yes <% If objRS("UrineProtein")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtUrineProtein value=No <% If objRS("UrineProtein")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtUrineProtein value=Unk <% If objRS("UrineProtein")="Unk" Then Response.Write "CHECKED"%>>Unk
							</td>

						</tr>

				</table>
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td width="20%"><p><font face="Arial Black">Liver Graft Status</font></p></td>
							<td width="25%"><input type=radio name=txtLGraft value=Functionning <% If objRS("LGraft")="Functionning" Then Response.Write "CHECKED"%>>Functionning
										<input type=radio name=txtLGraft value=Failed <% If objRS("LGraft")="Failed" Then Response.Write "CHECKED"%>>Failed</td>
							<td width="55%" bgcolor="#dbdbdb"> If Failed, enter causes in <a href="../patient/medicalEvent.asp?ID=<%=objRS("PatientID")%>" target="_blank">Clinical Event</a>
							session</td>
						</tr>
				</table>
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td width="20%"><p><font face="Arial Black">Pancreas Graft Status</font></p></td>
							<td width="25%"><input type=radio name=txtPGraft value=Functionning <% If objRS("PGraft")="Functionning" Then Response.Write "CHECKED"%>>Functionning
							<input type=radio name=txtPGraft value="Partial Function" <% If objRS("PGraft")="Partial Function" Then Response.Write "CHECKED"%>>Partial Function
										<input type=radio name=txtPGraft value=Failed <% If objRS("PGraft")="Failed" Then Response.Write "CHECKED"%>>Failed</td>
							<td width="55%" bgcolor="#dbdbdb"> If Failed, enter enter primary and contributory causes in <a href="../patient/medicalEvent.asp?ID=<%=objRS("PatientID")%>" target="_blank">Clinical Event</a>
							session</td>
						</tr>
						<tr><td></td>
						    <td  bgcolor="#dbdbdb">Pancreas graft removed:</td>
							<td ><Select name=txtPRemoved>
											<Option <% If objRS("PRemoved")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PRemoved")="Yes" Then Response.Write "Selected"%>>Yes
											<Option <% If objRS("PRemoved")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("PRemoved")="Unk" Then Response.Write "Selected"%>>Unk
											</Select>
							If Yes, date:<input type=text name=txtDatePRemoved size=11 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("DatePRemoved")%>></td>
						<tr></tr>
						<tr><td></td>
						    <td colspan="2" bgcolor="#dbdbdb">If partial function or non function, date insulin/medication resumed:
							<input type=text name=txtDateInsulin size=11 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("DateInsulin")%>></td>
						<tr></tr>
						<tr>
						<td></td>
						    <td colspan="2" bgcolor="#dbdbdb">Average daily insulin units:
							<input type=text name=txtInsulinUnits size=4 value=<%=objRS("InsulinUnits")%>>
							ST=<Select name=txtSTUnits >
											<Option <% If objRS("STUnits")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("STUnits")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("STUnits")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("STUnits")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("STUnits")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("STUnits")="Sliding Scale" Then Response.Write "Selected"%>>Sliding Scale
											</Select></td>
						<tr></tr>
						<tr><td></td>
						    <td bgcolor="#dbdbdb">Method of blood sugar control:</td>
					      	<td>Insulin
							<input type=radio name=txtMethod value=Yes <% If objRS("MethodInsulin")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtMethodInsulin value=No <% If objRS("MethodInsulin")="No" Then Response.Write "CHECKED"%>>No</td>
						<tr></tr>

						<tr><td colspan="2"></td>
						    <td >Oral medication
							<input type=radio name=txtMedSugar value=Yes <% If objRS("MedSugar")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtMedSugar value=No <% If objRS("MedSugar")="No" Then Response.Write "CHECKED"%>>No</td>
							</tr>
						<tr></tr>
						<tr><td colspan="2"></td>
						    <td >Diet
							<input type=radio name=txtMethodDiet value=Yes <% If objRS("MethodDiet")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtMethodDiet value=No <% If objRS("MethodDiet")="No" Then Response.Write "CHECKED"%>>No</td>
							</tr>
						<tr></tr>
						<tr><td colspan="2"></td>
						    <td >No treatment
							<input type=radio name=txtMethodNoTreat value=Yes <% If objRS("MethodNoTreat")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtMethodNoTreat value=No <% If objRS("MethodNoTreat")="No" Then Response.Write "CHECKED"%>>No</td>
							</tr>

						<tr></tr>

						<tr><td></td>
						    <td colspan="2" bgcolor="#dbdbdb">Conversion from Bladder to Enteric Drainage Performed:
										<input type=radio name=txtConversion value=Yes <% If objRS("Conversion")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtConversion value=No <% If objRS("Conversion")="No" Then Response.Write "CHECKED"%>>No
										<input type=radio name=txtConversion value=Unk <% If objRS("Conversion")="Unk" Then Response.Write "CHECKED"%>>Unk
										If Yes, date:<input type=text name=txtDateConversion size=11 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("DateConversion")%>></td>

				</table>
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td width="20%"><p><font face="Arial Black">Organ Rejections</font></p></td>
							<td bgcolor="#dbdbdb">Any acute Liver rejection episodes during follow-up period?
							<Select name="txtLRejectionEpisode">
											<Option <% If objRS("LRejectionEpisode")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LRejectionEpisode")="Yes, at least one episode treated with anti-rejection agent" Then Response.Write "Selected"%>>Yes, at least one episode treated with anti-rejection agent
											<Option <% If objRS("LRejectionEpisode")="Yes, none treated with additional anti-rejection agent" Then Response.Write "Selected"%>>Yes, none treated with additional anti-rejection agent
											<Option <% If objRS("LRejectionEpisode")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("LRejectionEpisode")="Unknown" Then Response.Write "Selected"%>>Unknown
									</Select></td>
						</tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Was biopsy done to confirm acute Liver rejection?
						<Select name="txtLBiopsy">
											<Option <% If objRS("LBiopsy")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LBiopsy")="Biopsy not done" Then Response.Write "Selected"%>>Biopsy not done
											<Option <% If objRS("LBiopsy")="Yes, rejection confirmed" Then Response.Write "Selected"%>>Yes, rejection confirmed
											<Option <% If objRS("LBiopsy")="Yes, rejection not confirmed" Then Response.Write "Selected"%>>Yes, rejection not confirmed
											<Option <% If objRS("LBiopsy")="Unknown" Then Response.Write "Selected"%>>Unknown

									</Select></td>
						</tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Any acute Kidney rejection episodes during follow-up period?
							<Select name="txtKRejectionEpisode">
											<Option <% If objRS("KRejectionEpisode")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KRejectionEpisode")="Yes, at least one episode treated with anti-rejection agent" Then Response.Write "Selected"%>>Yes, at least one episode treated with anti-rejection agent
											<Option <% If objRS("KRejectionEpisode")="Yes, none treated with additional anti-rejection agent" Then Response.Write "Selected"%>>Yes, none treated with additional anti-rejection agent
											<Option <% If objRS("KRejectionEpisode")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("KRejectionEpisode")="Unknown" Then Response.Write "Selected"%>>Unknown

									</Select></td>
						</tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Was biopsy done to confirm acute Kidney rejection?
						<Select name="txtKBiopsy">
											<Option <% If objRS("KBiopsy")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KBiopsy")="Biopsy not done" Then Response.Write "Selected"%>>Biopsy not done
											<Option <% If objRS("KBiopsy")="Yes, rejection confirmed" Then Response.Write "Selected"%>>Yes, rejection confirmed
											<Option <% If objRS("KBiopsy")="Yes, rejection not confirmed" Then Response.Write "Selected"%>>Yes, rejection not confirmed
											<Option <% If objRS("KBiopsy")="Unknown" Then Response.Write "Selected"%>>Unknown

									</Select></td>
						</tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Any acute Pancreas rejection episodes during follow-up period?
							<Select name="txtPRejectionEpisode">
											<Option <% If objRS("PRejectionEpisode")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PRejectionEpisode")="Yes, at least one episode treated with anti-rejection agent" Then Response.Write "Selected"%>>Yes, at least one episode treated with anti-rejection agent
											<Option <% If objRS("PRejectionEpisode")="Yes, none treated with additional anti-rejection agent" Then Response.Write "Selected"%>>Yes, none treated with additional anti-rejection agent
											<Option <% If objRS("PRejectionEpisode")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("PRejectionEpisode")="Unknown" Then Response.Write "Selected"%>>Unknown

									</Select></td>
						</tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Was biopsy done to confirm acute Pancreas rejection?
						<Select name="txtPBiopsy">
											<Option <% If objRS("PBiopsy")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PBiopsy")="Biopsy not done" Then Response.Write "Selected"%>>Biopsy not done
											<Option <% If objRS("PBiopsy")="Yes, rejection confirmed" Then Response.Write "Selected"%>>Yes, rejection confirmed
											<Option <% If objRS("PBiopsy")="Yes, rejection not confirmed" Then Response.Write "Selected"%>>Yes, rejection not confirmed
											<Option <% If objRS("PBiopsy")="Unknown" Then Response.Write "Selected"%>>Unknown

									</Select></td>
						</tr>

						<tr><td></td>
							<td width="80%" bgcolor="#dbdbdb"> Enter each rejection in appropriate <a href="../patient/medicalEvent.asp?ID=<%=objRS("PatientID")%>" target="_blank">Clinical Event</a>
							session</td>
						</tr>

				</table>
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td width="20%"><p><font face="Arial Black">Post Transplant Malignancies</font></p></td>
							<td width="23%"><input type=radio name=txtMalignancy value=Yes <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtMalignancy value=No <% If objRS("Malignancy")="No" Then Response.Write "CHECKED"%>>No
										<input type=radio name=txtMalignancy value=Unk <% If objRS("Malignancy")="Unk" Then Response.Write "CHECKED"%>>Unk</td>
							<td colspan="2" bgcolor="#dbdbdb">If Yes, indicate malignancy in follow-up period:</td>

						</tr>
						<tr><td colspan="2"></td>
						    <td width="32%">Donor Related:</td>
							<td width="25%"><input type=radio name=txtMalDonorRelated value=Yes <% If objRS("MalDonorRelated")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtMalDonorRelated value=No <% If objRS("MalDonorRelated")="No" Then Response.Write "CHECKED"%>>No
										<input type=radio name=txtMalDonorRelated value=Unk <% If objRS("MalDonorRelated")="Unk" Then Response.Write "CHECKED"%>>Unk
							</td>
						</tr>
						<tr><td colspan="2"></td>
						    <td>Recurrence of pre-tx tumor:</td>
							<td>		<input type=radio name=txtMalReccTumor value=Yes <% If objRS("MalReccTumor")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtMalReccTumor value=No <% If objRS("MalReccTumor")="No" Then Response.Write "CHECKED"%>>No
										<input type=radio name=txtMalReccTumor value=Unk <% If objRS("MalReccTumor")="Unk" Then Response.Write "CHECKED"%>>Unk
							</td>
						</tr>
						<tr><td colspan="2"></td>
						    <td >Post-tx De Novo solid tumor:</td>
							<td>
										<input type=radio name=txtMalNovoTumor value=Yes <% If objRS("MalNovoTumor")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtMalNovoTumor value=No <% If objRS("MalNovoTumor")="No" Then Response.Write "CHECKED"%>>No
										<input type=radio name=txtMalNovoTumor value=Unk <% If objRS("MalNovoTumor")="Unk" Then Response.Write "CHECKED"%>>Unk
							</td>
						</tr>
						<tr><td colspan="2"></td>
						    <td >Post-tx lymphoproliferative disease and lymphoma:</td>
							<td>
										<input type=radio name=txtMalLymph value=Yes <% If objRS("MalLymph")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtMalLymph value=No <% If objRS("MalLymph")="No" Then Response.Write "CHECKED"%>>No
										<input type=radio name=txtMalLymph value=Unk <% If objRS("MalLymph")="Unk" Then Response.Write "CHECKED"%>>Unk
							</td>
						</tr>
						</tr>
						<tr><td colspan="2"></td>
						    <td colspan="2"><input type=checkbox name=chkMalForm value=1 <% If objRS("MalForm") Then Response.Write "CHECKED"%>>
							Malignancy Form sent to UNOS</td>

						</tr>
				</table>
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td width="20%"><p><font face="Arial Black">Hypertension</font></p></td>
							<td width="15%"><input type=radio name=txtHypertension value=Yes <% If objRS("Hypertension")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtHypertension value=No <% If objRS("Hypertension")="No" Then Response.Write "CHECKED"%>>No</td>
							<td width="20%" bgcolor="#dbdbdb">If Yes, patient on Antihypertensive:</td>
							<td width="15%"><input type=radio name=txtAntiHypertens value=Yes <% If objRS("AntiHypertens")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtAntiHypertens value=No <% If objRS("AntiHypertens")="No" Then Response.Write "CHECKED"%>>No</td>
							<td width="30%">
							Specify:<input type=text name="txtSpecifyHypert" size=20 maxlength=50 value="<%=objRS("SpecifyHypert")%>"></td>

						</tr>
						<tr></tr>
						<tr>
							<td><p><font face="Arial Black">Diabetes</font></p></td>
							<td><input type=radio name=txtDiabetes value=Yes <% If objRS("Diabetes")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtDiabetes value=No <% If objRS("Diabetes")="No" Then Response.Write "CHECKED"%>>No
										<input type=radio name=txtDiabetes value=Unk <% If objRS("Diabetes")="Unk" Then Response.Write "CHECKED"%>>Unk</td>
							<td bgcolor="#dbdbdb">If Yes, insulin dependent:</td>
							<td ><input type=radio name=txtInsulin value=Yes <% If objRS("Insulin")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtInsulin value=No <% If objRS("Insulin")="No" Then Response.Write "CHECKED"%>>No
										<input type=radio name=txtInsulin value=Unk <% If objRS("Insulin")="Unk" Then Response.Write "CHECKED"%>>Unk</td>
							<td></td>

						</tr>
						<tr></tr>
						<tr>
							<td><p><font face="Arial Black"></font></p></td>
							<td bgcolor="#dbdbdb" colspan="2">Diabetes onset during the follow-up period:</td>
							<td colspan="2"><input type=radio name=txtDiabetesOnset value=Yes <% If objRS("DiabetesOnset")="Yes" Then Response.Write "CHECKED"%> ID="Radio4">Yes
										<input type=radio name=txtDiabetesOnset value=No <% If objRS("DiabetesOnset")="No" Then Response.Write "CHECKED"%> ID="Radio5">No
										<input type=radio name=txtDiabetesOnset value=Unk <% If objRS("DiabetesOnset")="Unk" Then Response.Write "CHECKED"%> ID="Radio6">Unk</td>
						</tr>
					</table>
					<hr color="#191995">
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>

							<td >
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="Save">
							<%end If%>
							</form></td>

						</tr>
					</table>

					<br>

			<%

' *******************************************************************************************************
' * Step1: Display the Clinical status data of a selected donor from scroll bar
' *******************************************************************************************************

Else%>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
						<tr><form action="clinicalEvent.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString("VID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">

							<td width="30%"><p><font face="Arial Black">Since Last Report</font></p></td>
							<td width="40%" bgcolor="#dbdbdb">CAT Scan performed</td>
							<td width="15%"><Select name=txtDonorCATScan >
											<Option <% If objRS("DonorCATScan")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DonorCATScan")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("DonorCATScan")="Yes, Normal Results" Then Response.Write "Selected"%>>Yes, Normal Results
											<Option <% If objRS("DonorCATScan")="Yes, Specify Results" Then Response.Write "Selected"%>>Yes, Specify Results
											<Option <% If objRS("DonorCATScan")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
							<td width="15%">Specify:<input type=text name="txtDonorSpecifyCATScan" size=20 maxlength=50 value="<%=objRS("DonorSpecifyCATScan")%>"></td>
						</tr>
					<tr></tr>
						<tr><td ></td>
							<td bgcolor="#dbdbdb">MRI performed</td>
							<td ><Select name=txtDonorMRI >
											<Option <% If objRS("DonorMRI")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DonorMRI")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("DonorMRI")="Yes, Normal Results" Then Response.Write "Selected"%>>Yes, Normal Results
											<Option <% If objRS("DonorMRI")="Yes, Specify Results" Then Response.Write "Selected"%>>Yes, Specify Results
											<Option <% If objRS("DonorMRI")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
							<td >Specify:<input type=text name="txtDonorSpecifyMRI" size=20 maxlength=50 value="<%=objRS("DonorSpecifyMRI")%>"></td>
						</tr>
					<tr></tr>
						<tr><td ></td>
							<td bgcolor="#dbdbdb">Ultrasound performed</td>
							<td ><Select name=txtDonorUS >
											<Option <% If objRS("DonorUS")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DonorUS")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("DonorUS")="Yes, Normal Results" Then Response.Write "Selected"%>>Yes, Normal Results
											<Option <% If objRS("DonorUS")="Yes, Specify Results" Then Response.Write "Selected"%>>Yes, Specify Results
											<Option <% If objRS("DonorUS")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
							<td >Specify:<input type=text name="txtDonorSpecifyUS" size=20 maxlength=50 value="<%=objRS("DonorSpecifyUS")%>"></td>
						</tr>
					<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Has the Donor been readmitted?</td>
							<td ><input type=radio name=txtDonorReadmit value=Yes <% If objRS("DonorReadmit")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtDonorReadmit value=No <% If objRS("DonorReadmit")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtDonorReadmit value=Unk <% If objRS("DonorReadmit")="Unk" Then Response.Write "CHECKED"%>>Unk</td>
							<td></td>
							</tr>
					<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Kidney Complications?</td>
							<td ><input type=radio name=txtDonorKComplication value=Yes <% If objRS("DonorKComplication")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtDonorKComplication value=No <% If objRS("DonorKComplication")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtDonorKComplication value=Unk <% If objRS("DonorKComplication")="Unk" Then Response.Write "CHECKED"%>>Unk</td>
						<td >Specify:<input type=text name="txtDonorSpecifyComplication" size=20 maxlength=50 value="<%=objRS("DonorSpecifyComplication")%>"></td>
							</tr>
					<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Donor Added to UNOS Tx candidate waiting list</td>
							<td><input type=radio name=txtDonorAddedtoUNOS value=1 <% If objRS("DonorAddedtoUNOS")="True" Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtDonorAddedtoUNOS value=0 <% If objRS("DonorAddedtoUNOS")="False" Then Response.Write "CHECKED"%>> No</td>
							<td></td>
							</tr>

						</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td width="30%"><p><font face="Arial Black">Hypertension</font></p></td>
							<td width="70%"><input type=radio name=txtHypertension value=Yes <% If objRS("Hypertension")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtHypertension value=No <% If objRS("Hypertension")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtHypertension value=Unk <% If objRS("Hypertension")="Unk" Then Response.Write "CHECKED"%>>Unk</td>

						</tr>
						<tr>
							<td width="20%"><p><font face="Arial Black">Maintenance Dialysis</font></p></td>
							<td width="80%"><input type=radio name=txtDialysis value=Yes <% If objRS("Dialysis")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtDialysis value=No <% If objRS("Dialysis")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtDialysis value=Unk <% If objRS("Dialysis")="Unk" Then Response.Write "CHECKED"%>>Unk
							If Yes, date first dialyzed<input type=text name=txtDate1stDialyzed size=15 value=<%=objRS("Date1stDialyzed")%>>
								</td>

						</tr>

						<tr>
							<td width="20%"><p><font face="Arial Black">Diabetes</font></p></td>
							<td width="80%"><input type=radio name=txtDiabetes value=Yes <% If objRS("Diabetes")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtDiabetes value=No <% If objRS("Diabetes")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtDiabetes value=Unk <% If objRS("Diabetes")="Unk" Then Response.Write "CHECKED"%>>Unk</td>

						</tr>
						<tr> <td bgcolor="#dbdbdb">Treatment of Diabetes:</td>
					      	<td>
							<input type=radio name=txtMethod value=Yes <% If objRS("MethodInsulin")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtMethodInsulin value=No <% If objRS("MethodInsulin")="No" Then Response.Write "CHECKED"%>>No Insulin</td>
						<tr></tr>

						<tr><td></td>
						    <td >
							<input type=radio name=txtMedSugar value=Yes <% If objRS("MedSugar")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtMedSugar value=No <% If objRS("MedSugar")="No" Then Response.Write "CHECKED"%>>No Oral medication</td>
							</tr>
						<tr></tr>
						<tr><td></td>
						    <td >
							<input type=radio name=txtMethodDiet value=Yes <% If objRS("MethodDiet")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtMethodDiet value=No <% If objRS("MethodDiet")="No" Then Response.Write "CHECKED"%>>No Diet</td>
							</tr>

						<tr>
							<td ><p><font face="Arial Black">Serum Creatinine</font></p></td>
							<td ><input type=text name=txtSerumCr size=4 value=<%=objRS("SerumCr")%>>mg/dl
							ST=<Select name=txtSTSerumCr >
											<Option <% If objRS("STSerumCr")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("STSerumCr")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("STSerumCr")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("STSerumCr")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("STSerumCr")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
						</tr>
						<tr>
							<td ><p><font face="Arial Black">Urinalysis</font></p></td>
							<td >Urine Protein:<Select name=txtUrineProtein >
											<Option <% If objRS("UrineProtein")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("UrineProtein")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("UrineProtein")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("UrineProtein")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("UrineProtein")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select>

							or Protein-Creatinine Ratio:<input type=text name=txtProteinRatio size=4 value=<%=objRS("ProteinRatio")%>></td>
						</tr>
						<tr>
							<td ><p><font face="Arial Black">Pregnancy Post Donation</font></p></td>
							<td><textarea rows=2 cols=50 name=txtPregnancy><%=objRS("Pregnancy")%></textarea></td>

						</tr>
						<tr>
							<td ><p><font face="Arial Black">Problem List</font></p></td>
							<td><textarea rows=2 cols=50 name=txtProblemList><%=objRS("ProblemList")%></textarea></td>

						</tr>
					</table>
					<hr color="#191995">
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>

							<td >
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="Save">
							<%end If%>
							</form></td>


						</tr>
					</table>

					<br>


			<%End IF


		'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing


		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		oConn.Close
		Set oConn = Nothing%>


					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

