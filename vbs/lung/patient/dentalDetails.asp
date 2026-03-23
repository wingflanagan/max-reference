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

// End script hiding -->



	</SCRIPT>


	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			

					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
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

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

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

					Set objRS2 = objCmd2.Execute

					%>
			<tr>
				
				<td valign="top" width="597">

					<p>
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

			<%
' *******************************************************************************************************
' * Step1: Display the list of Dental of a selected Patient from scroll bar
' *******************************************************************************************************
	
If Request.Form("Action") = "Email" then
 
			Dim myMail
							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Notification of Dental Work"
							myMail.From=Session("user_id")&"@u.washington.edu"
							myMail.Cc=Session("user_id")&"@u.washington.edu"
				
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2 
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25 

							myMail.Configuration.Fields.Update

							myMail.TextBody="you have a message for the patient "&_
							objRS2("LastName")&", "&objRS2("FirstName")&" "&objRS2("HospitalNum")&" on dental issues"
							
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Email from qLungNurseEmail where PatientID ="& Request.QueryString("ID")&" Order by ReferralDate DESC", Oconn, 1, 3
							
							If Len(objRS5("Email"))>0 then
							myMail.To=objRS5("Email")
							Else
							myMail.To=""
							End If
							
							myMail.Send
							set myMail=nothing

							'Close and dereference database objects
							objRS5.Close
							Set objRS5 = Nothing

				
End if

If Request.Form("Action") = "Update" and Len(Request.Form("txtOutcome"))>0 Then

				'Set required variables
				adCmdText = 1
				'Start building the SQL string to update insurance table
					strSQL = "UPDATE DentalExams SET "

					'Add the value to the SQL string
					strSQL = strSQL & "Outcome = '" &Cstr(Request.Form("txtOutcome")) & "' "

					strSQL = strSQL & ", Needs = '" &Cstr(Request.Form("txtNeeds")) & "' "
					If Len(Request.Form("txtDateReviewMed"))>0 then
					strSQL = strSQL & ", DateReviewMed = '" &Cstr(Request.Form("txtDateReviewMed"))& "' "
					Else
					strSQL = strSQL & ", DateReviewMed = Null "
					End If
					If Request.Form("txtSignatureCheck")=1 then
					strSQL = strSQL & ", Signature = '" &Cstr(Request.Form("txtSignature"))& "' "
					End If
					strSQL = strSQL & ", Venue = '" &Cstr(Request.Form("txtVenue")) & "' "
					strSQL = strSQL & ", CriticalDentalPlan = '" &Cstr(newstr(Request.Form("txtCriticalDentalPlan"))) & "' "
					strSQL = strSQL & ", CriticalPlan = '" &Cstr(newstr(Request.Form("txtCriticalPlan"))) & "' "
					strSQL = strSQL & ", Modif = '" &Cstr(newstr(Request.Form("txtModif"))) & "' "
					If Len(Request.Form("txtDateCareCompleted"))>0 then
					strSQL = strSQL & ", DateCareCompleted = '" &Cstr(Request.Form("txtDateCareCompleted")) & "' "
					Else
					strSQL = strSQL & ", DateCareCompleted = Null "
					End If
					strSQL = strSQL & ", NonCriticalPlan = '" &Cstr(newstr(Request.Form("txtNonCriticalPlan"))) & "' "
					strSQL = strSQL & ", Pending = '" &Cstr(newstr(Request.Form("txtPending"))) & "' "
					If Len(Request.Form("txtCorrespondingDentist"))=0 Then
						strSQL = strSQL & ", CorrespondingDentist = Null"
					Else
						strSQL = strSQL & ", CorrespondingDentist = " &Cstr(Request.Form("txtCorrespondingDentist")) & " "
					End If


					'Set the Where clause
					strSQL = strSQL & " Where (DentalID =" & Request.QueryString("DID")&") "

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


					If Request.Form("txtSignatureCheck")=1 then

						Set objRS5 =  Server.CreateObject("ADODB.Recordset")
						objRS5.Open "Select Email, ReferralID from qLungNurseEmail where PatientID ="& Request.QueryString("ID")&" Order by ReferralDate DESC", Oconn, 1, 3
							
							
						If Request.Form("txtOutcome")="Cleared for transplant" then
							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Notification of Dental Clearance"
							myMail.From=Session("user_id")&"@u.washington.edu"
							myMail.Cc=Session("user_id")&"@u.washington.edu"
				
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2 
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25 

							myMail.Configuration.Fields.Update

							myMail.TextBody="the patient "&_
							objRS2("LastName")&", "&objRS2("FirstName")&" "&objRS2("HospitalNum")&" is dental cleared for transplant"
							
							
							If Len(objRS5("Email"))>0 then
							myMail.To=objRS5("Email")
							Else
							myMail.To=""
							End If
							
							myMail.Send
							set myMail=nothing

							

						End If

						If Len(objRS5("ReferralID"))>0 then
						'Start building the SQL string
						strInsert = "Insert into LungAdditionalStudies (ReferralID, Study"
						strValues = "Values (" &CLng(objRS5("ReferralID"))& ", 'Dental' "

						
						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtExamDate"))&"' "
				
						strInsert = strInsert & ", Findings"
						strValues = strValues &", '" & Cstr(Request.Form("txtOutcome"))&" - "&Cstr(newstr(Request.Form("txtPending")))&"' "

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


						'Close and dereference database objects
							objRS5.Close
							Set objRS5 = Nothing

				End If
		End If

		If Request.Form("Action") = "SaveAddendum" and Len(Request.Form("txtAddendum"))>0 Then

				'Set required variables
				adCmdText = 1
				'Start building the SQL string to update insurance table
					strSQL = "UPDATE DentalExams SET "

					'Add the value to the SQL string
					strSQL = strSQL & "Addendum = '" &Cstr(Request.Form("txtAddendum")) & "' "

					If Request.Form("txtAddSignatureCheck")=1 then
					strSQL = strSQL & ", AddSignature = '" &Cstr(Request.Form("txtAddSignature"))& "' "
					End If
			

					'Set the Where clause
					strSQL = strSQL & " Where (DentalID =" & Request.QueryString("DID")&") "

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

				
		End If


					'Verify user access rights
					Dim UserRS
					Dim DentalAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					DentalAccess= UserRS("FullDental")
						

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From DentalExams Where DentalID="&Request.QueryString("DID")&" " , oConn, 1, 3

			If Len(objRS("Signature"))>0 then%>

				<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td>Exam Date: <font color="Red"><%=objRS("ExamDate")%></font></td>
							<td>Outcome:<font color="Red"><%=objRS("Outcome")%></font></td>			
					<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select * from Dentists where DentistID="&objRS("Attending")&" ", Oconn, 1, 3%>

							<td >Attending: <font color="Red"><%=objRS3("FName")&" "&objRS3("LName")%></font></td>
							</font></td>
					<%'Close and dereference database objects
						objRS3.Close
						Set objRS3 = Nothing%>
					</tr>
					</table>
					<hr color="#191995">

							

				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
						<tr><td><font face="Arial Black">Dental Care Needs</font></td>
							<td colspan="2" ><%=objRS("Needs")%></td>
						</tr>

						<tr></tr>
						<tr><td width="25%"><font face="Arial Black">Critical Care</font></td>
							<td width="25%" bgcolor="#dbdbdb">Date Review Med. Hx. and Labs:</td>
							<td width="50%"><%=objRS("DateReviewMed")%></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Venue Decided</td>
								<td><%=objRS("Venue")%></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Medical Modifications Needed:</td>
							<td><%=objRS("Modif")&" "&objRS("CriticalPlan")%></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Dental Treatment Needed:</td>
							<td><%=objRS("CriticalDentalPlan")%></td>
						</tr>

						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Date Care Completed:</td>
							<td ><%=objRS("DateCareCompleted")%></td>
						</tr>


						<tr></tr>
						<tr><td><font face="Arial Black">Non-Critical Care</font></td>
							<td colspan="2"><%=objRS("NonCriticalPlan")%></td>
						</tr>
					
						<tr></tr>
						<tr><td><font face="Arial Black">Pending Issues</font></td>
						
							<td colspan="2"><%=objRS("Pending")%></td>
						</tr>
						<tr></tr>
						<tr><td><font face="Arial Black">Corresponding Dentist</font></td>
						
						<td colspan="2">

						<%If Len(objRS("CorrespondingDentist"))>0 then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Dentists where DentistID="&objRS("CorrespondingDentist")&" ", Oconn, 1, 3%>

							<%=objRS3("FName")&" "&objRS3("LName")%>
							<%'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing
						End If%>
						</td>
						</tr>
			

						<tr></tr>
						<tr><td><font face="Arial Black">Attending's Electronic Signature</font></td>
						<td><%=objRS("Signature")%></td>
						<td></tD>
						</tr>
			<%If Len(objRS("Addendum"))>0 and Len(objRS("AddSignature"))>0 then%>
						<tr></tr>
						<tr><td><font face="Arial Black">Addendum</font></td>
							<td colspan="2"><%=objRS("Addendum")%></td>
						</tr>

						<tr></tr>
						<tr><td><font face="Arial Black">Attending's Electronic Signature</font></td>
						<td><%=objRS("AddSignature")%></td>
						<td></tD>
						</tr>

			<%else%>
					<form action="dentalDetails.asp?ID=<%=Request.QueryString("ID")%>&DID=<%=Request.QueryString("DID")%>" method=post name=frmDisplay>
				<input type="hidden" name="Action" value="SaveAddendum">
						<tr></tr>
						<tr><td><font face="Arial Black">Addendum</font></td>
							<td colspan="2"><textarea rows=2 cols=55 name="txtAddendum"><%=objRS("Addendum")%></textarea></td>
						</tr>

						<tr></tr>
					
						<tr><td><font face="Arial Black">Attending's Electronic Signature</font></td>
							<td><%If DentalAccess then response.write UserRS("UserName")%><input type="hidden" name="txtAddSignature" value="<%=UserRS("UserName")%>" ></td>
						<td><input type=checkbox name="txtAddSignatureCheck" value=1 <%if Len(objRS("AddSignature"))>0 then Response.Write "CHECKED"%>><font color="Red">Check to sign off addendum.</font></tD>
						</tr>
				
					<%If DentalAccess then%>
						<tr><td></td>
						<td colspan="2"><input type=submit name=btnSubmit value="Save">
							<Input Type="reset" Value="Reset"></td>
					
						</tr>

				
					<%End If%>
					</form>

			<%end If%>
						</table>
	
	<hr color="#191995">

			<%Else
%>
			
				<form action="dentalDetails.asp?ID=<%=Request.QueryString("ID")%>&DID=<%=Request.QueryString("DID")%>" method=post name=frmDisplay>
				<input type="hidden" name="Action" value="Update">
				<input type="hidden" name="txtExamDate" value=<%=objRS("ExamDate")%> >
				<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td>Exam Date: <font color="Red"><%=objRS("ExamDate")%></font></td>
							<td>Outcome:<font color="Red">* <Select name="txtOutcome">
											<Option <% If objRS("Outcome")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Outcome")="Cleared for transplant" Then Response.Write "Selected"%>>Cleared for transplant
											<Option <% If objRS("Outcome")="Not cleared, dental needs" Then Response.Write "Selected"%>>Not cleared, dental needs
											<Option <% If objRS("Outcome")="Pending" Then Response.Write "Selected"%>>Pending											</Select></font></td>
					<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select * from Dentists where DentistID="&objRS("Attending")&" ", Oconn, 1, 3%>

							<td >Attending: <font color="Red"><%=objRS3("FName")&" "&objRS3("LName")%></font></td>
							</font></td>
					<%'Close and dereference database objects
						objRS3.Close
						Set objRS3 = Nothing%>
					</tr>
					</table>
					<hr color="#191995">

							

				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
						<tr><td><font face="Arial Black">Dental Care Needs</font></td>
							<td colspan="2" ><input type=radio name="txtNeeds" value="None" <% If objRS("Needs")="None" Then Response.Write "CHECKED"%>> None
							
							<input type=radio name="txtNeeds" value="Yes, not critical to complete prior to tx" <% If objRS("Needs")="Yes, not critical to complete prior to tx" Then Response.Write "CHECKED"%>> Yes, not critical to complete prior to tx	
							<br><input type=radio name="txtNeeds" value="Yes, necessary prior to tx" <% If objRS("Needs")="Yes, necessary prior to tx" Then Response.Write "CHECKED"%>> Yes, necessary prior to tx</td>
						</tr>

						<tr></tr>
						<tr><td width="25%"><font face="Arial Black">Critical Care</font></td>
							<td width="25%" bgcolor="#dbdbdb">Date Review Med. Hx. and Labs:</td>
							<td width="50%"><input type=text name="txtDateReviewMed" size=8 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("DateReviewMed")%>></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Venue Decided</td>
								<td><Select name="txtVenue">
											<Option <% If objRS("Venue")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Venue")="Hospital Dental" Then Response.Write "Selected"%>>Hospital Dental
											<Option <% If objRS("Venue")="Operating Room" Then Response.Write "Selected"%>>Operating Room
											<Option <% If objRS("Venue")="Private Dentist" Then Response.Write "Selected"%>>Private Dentist
											</Select>
								</td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Medical Modifications Needed:</td>
							<td><Select name="txtModif">
											<Option <% If objRS("Modif")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Modif")="Antibiotics" Then Response.Write "Selected"%>>Antibiotics
											<Option <% If objRS("Modif")="FFP" Then Response.Write "Selected"%>>FFP
											<Option <% If objRS("Modif")="Platelets" Then Response.Write "Selected"%>>Platelets
											<Option <% If objRS("Modif")="Sedation" Then Response.Write "Selected"%>>Sedation
											<Option <% If objRS("Modif")="Other" Then Response.Write "Selected"%>>Other
											</Select>
									<input type=text name="txtCriticalPlan" size=35 value="<%=objRS("CriticalPlan")%>"></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Dental Treatment Needed:</td>
							<td><textarea rows=2 cols=40 name="txtCriticalDentalPlan"><%=objRS("CriticalDentalPlan")%></textarea></td>
						</tr>

						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Date Care Completed:</td>
							<td ><input type=text name="txtDateCareCompleted" size=8 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("DateCareCompleted")%>"></td>
						</tr>


						<tr></tr>
						<tr><td><font face="Arial Black">Non-Critical Care</font></td>
							<td colspan="2"><textarea rows=2 cols=55 name="txtNonCriticalPlan"><%=objRS("NonCriticalPlan")%></textarea></td>
						</tr>
					
						<tr></tr>
						<tr><td><font face="Arial Black">Pending Issues</font></td>
						
							<td colspan="2"><textarea rows=2 cols=55 name="txtPending"><%=objRS("Pending")%></textarea></td>
						</tr>
						<tr></tr>
						<tr><td><font face="Arial Black">Corresponding Dentist</font></td>
							<td colspan="2">
							 <%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select LName, FName, DentistID from Dentists ORDER BY LName, FName", Oconn, 1, 3
								%>
							<select name=txtCorrespondingDentist>
							<option></option>
							<%
							'Loop through the recordset adding each dentist to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("DentistID")%>" <% If objRS("CorrespondingDentist")=objRS4("DentistID") Then Response.Write "Selected"%> >
							<%=objRS4("LName")%>, <%=objRS4("FName")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>If dentist not in list, <a href="addDentist.asp" target="_blank">add new</a>
						</td>	
						</tr>
						
						<tr></tr>
						<tr><td><font face="Arial Black">Attending's Electronic Signature</font></td>
						<td><%If DentalAccess then response.write UserRS("UserName")%><input type="hidden" name="txtSignature" value="<%=UserRS("UserName")%>" ></td>
						<td><input type=checkbox name="txtSignatureCheck" value=1 <%if Len(objRS("Signature"))>0 then Response.Write "CHECKED"%>><font color="Red">Check to sign off info and freeze this page.</font></tD>
						</tr>
						</table>
	
	<hr color="#191995">
				
					<%If DentalAccess then%>
					<input type=submit name=btnSubmit value="Save">
					<Input Type="reset" Value="Reset">
					<%End If%>
					</form>

		<%End If

					%>
				
					
					<font face="Arial Black">Communication</font>
					<form action="dentalDetails.asp?ID=<%=Request.QueryString("ID")%>&DID=<%=Request.QueryString("DID")%>" method=post name=frmDisplay>
					<input type="hidden" name="Action" value="Email">
					<%If Request.Form("Action") = "Email" then%>
					<font color="red">Nurse informed and you CCed!</font>
					<%Else%>
					<br>Inform Transplant Nurse Coordinator by 
					<input type=submit name=btnSubmit value="Email">
					<%End if%>
					</form>
					<form target="report" action="../reports/letterDentist.asp?ID=<%=Request.QueryString("ID")%>&DID=<%=Request.QueryString("DID")%>" method=post name=frmDisplay>
					 <br>Pre-treatment letter for private dentist<input type=submit name=btnSubmit value="Preview"></form>
	 				<form target="report" action="../reports/letterPostDentist.asp?ID=<%=Request.QueryString("ID")%>&DID=<%=Request.QueryString("DID")%>" method=post name=frmDisplay>
					<br>Post-treatment letter for private dentist<input type=submit name=btnSubmit value="Preview"></form>
							


					

				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
		
					UserRS.Close
					Set UserRS=Nothing

		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		oConn.Close
		Set oConn = Nothing

			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

