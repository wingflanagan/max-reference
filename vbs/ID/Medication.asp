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
					Dim objRSMed
					Dim iDate
					Dim jDate
					Dim iblank
					Dim monthsback
					Dim newmonths
					Dim oldmonths
					Dim iAdd
					Dim previousValue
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

					Dim UserRS
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					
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
					
				<td valign="top" width="597">

					<table border="0" cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td colspan="3" align=center><Font color="#191995" face="Arial Black" >INFECTIOUS DISEASE CLINIC</td></tr>
						<tr  bgcolor="#dbdbdb" align="right">
						<td  align="left" width="45%">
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
			
			
			If Request.Form("Action") = "Save" Then

				'Set required variables
				adCmdText = 1
				

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from Medication where (PatientID =" & Request.QueryString("ID")&") and (StartDate > DateAdd(day,-(30*"&Request.Form("txtMonths")&"),'"&date()&"') or StopDate Is Null)" , oConn, 1, 3

				Do While not objRS1.EOF
				'Start building the SQL string to update insurance table
				strSQL = "UPDATE Medication SET "

				'Add the value to the SQL string
				strSQL = strSQL & " PatientID = '"& Cstr(Request.QueryString("ID"))&"'"
				
				If Len(Request.Form("txtStartDate"&objRS1("MedID")))>0 then
				strSQL = strSQL & ", StartDate = '"& Cstr(Request.Form("txtStartDate"&objRS1("MedID"))) & "'"
				strSQL = strSQL & ", StartedBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
				End If
				
				If Len(Request.Form("txtStopDate"&objRS1("MedID")))>0 then
				strSQL = strSQL & ", StopDate = '"& Cstr(Request.Form("txtStopDate"&objRS1("MedID"))) & "'"
				strSQL = strSQL & ", StoppedBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
				End If
				If Len(Request.Form("txtDose"&objRS1("MedID")))>0 then
				strSQL = strSQL & ", Dose = '"& Cstr(Request.Form("txtDose"&objRS1("MedID"))) & "'"
				End If
				If Len(Request.Form("txtRoute"&objRS1("MedID")))>0 then
				strSQL = strSQL & ", Route = '"& Cstr(Request.Form("txtRoute"&objRS1("MedID"))) & "'"
				End If
				If Len(Request.Form("txtMedication"&objRS1("MedID")))>0 then
				strSQL = strSQL & ", Medication = '"& Cstr(Request.Form("txtMedication"&objRS1("MedID"))) & "'"
				End If
				If Len(Request.Form("txtComment"&objRS1("MedID")))>0 then
				strSQL = strSQL & ", Comment = '"& Cstr(Request.Form("txtComment"&objRS1("MedID")))&"'"
				strSQL = strSQL & ", CommentedBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
				End If

				'Set the Where clause
				strSQL = strSQL & " Where (MedID =" & objRS1("MedID")&") "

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

				objRS1.MoveNext
				Loop

				objRS1.Close
				Set objRS1 = Nothing
				
		'Update Immunosup table
				
				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from Immunosup where (PatientID =" & Request.QueryString("ID")&") and (StartDate > DateAdd(day,-(30*"&Request.Form("txtMonths")&"),'"&date()&"') or StopDate Is Null)" , oConn, 1, 3

				Do While not objRS1.EOF
				'Start building the SQL string to update insurance table
				strSQL = "UPDATE Immunosup SET "

				'Add the value to the SQL string
				strSQL = strSQL & " PatientID = '"& Cstr(Request.QueryString("ID"))&"'"
				
				If Len(Request.Form("txtStartDate"&objRS1("ImmunoID")))>0 then
				strSQL = strSQL & ", StartDate = '"& Cstr(Request.Form("txtStartDate"&objRS1("ImmunoID"))) & "'"
				strSQL = strSQL & ", StartedBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
				End If
				
				If Len(Request.Form("txtStopDate"&objRS1("ImmunoID")))>0 then
				strSQL = strSQL & ", StopDate = '"& Cstr(Request.Form("txtStopDate"&objRS1("ImmunoID"))) & "'"
				strSQL = strSQL & ", StoppedBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
				End If
				If Len(Request.Form("txtDose"&objRS1("ImmunoID")))>0 then
				strSQL = strSQL & ", Dose = '"& Cstr(Request.Form("txtDose"&objRS1("ImmunoID"))) & "'"
				End If
				If Len(Request.Form("txtFrequency"&objRS1("ImmunoID")))>0 then
				strSQL = strSQL & ", Frequency = '"& Cstr(Request.Form("txtFrequency"&objRS1("ImmunoID"))) & "'"
				End If
				If Len(Request.Form("txtImmuno"&objRS1("ImmunoID")))>0 then
				strSQL = strSQL & ", Immuno = '"& Cstr(Request.Form("txtImmuno"&objRS1("ImmunoID"))) & "'"
				End If
				If Len(Request.Form("txtComment"&objRS1("ImmunoID")))>0 then
				strSQL = strSQL & ", Comment = '"& Cstr(Request.Form("txtComment"&objRS1("ImmunoID")))&"'"
				strSQL = strSQL & ", CommentedBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
				End If

				'Set the Where clause
				strSQL = strSQL & " Where (ImmunoID =" & objRS1("ImmunoID")&") "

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

				objRS1.MoveNext
				Loop

				objRS1.Close
				Set objRS1 = Nothing
				

				If Len(Request.Form("txtNewAntiMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Antibiotic','" &Session("user_id")& "','" &Session("user_id")& "' "
					
					If Len(Request.Form("txtNewAntiStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If


					If Len(Request.Form("txtNewAntiStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiMedication"))&"' "

					
					If Len(Request.Form("txtNewAntiDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiDose"))&"' "
					End If

					If Len(Request.Form("txtNewAntiRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiRoute"))&"' "
					End If

					If Len(Request.Form("txtNewAntiComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiComment"))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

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
				If Len(Request.Form("txtNewAntiviralMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID,Category , Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Antiviral','" &Session("user_id")& "','" &Session("user_id")& "' "

					If Len(Request.Form("txtNewAntiviralStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiviralStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If
					
					If Len(Request.Form("txtNewAntiviralStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiviralStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiviralMedication"))&"' "

					If Len(Request.Form("txtNewAntiviralDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiviralDose"))&"' "
					End If

					If Len(Request.Form("txtNewAntiviralRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiviralRoute"))&"' "
					End If

					If Len(Request.Form("txtNewAntiviralComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiviralComment"))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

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
				
				
				If Len(Request.Form("txtNewAntifungalMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Antifungal','" &Session("user_id")& "','" &Session("user_id")& "' "

					If Len(Request.Form("txtNewAntifungalStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntifungalStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If
					
					If Len(Request.Form("txtNewAntifungalStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntifungalStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntifungalMedication"))&"' "

					If Len(Request.Form("txtNewAntifungalDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntifungalDose"))&"' "
					End If

					If Len(Request.Form("txtNewAntifungalRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntifungalRoute"))&"' "
					End If

					If Len(Request.Form("txtNewAntifungalComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntifungalComment"))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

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
			
				If Len(Request.Form("txtNewOtherMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Other' ,'" &Session("user_id")& "','" &Session("user_id")& "'"

					If Len(Request.Form("txtNewOtherStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If
					
					If Len(Request.Form("txtNewOtherStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherMedication"))&"' "

					If Len(Request.Form("txtNewOtherDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherDose"))&"' "
					End If

					If Len(Request.Form("txtNewOtherRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherRoute"))&"' "
					End If

					If Len(Request.Form("txtNewOtherComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherComment"))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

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
				
		'add new Immunosup
		
				If Len(Request.Form("txtNewSteroidImmuno"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Immunosup (PatientID, Category "
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Steroid' "
					
					If Len(Request.Form("txtNewSteroidStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If


					If Len(Request.Form("txtNewSteroidStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Immuno"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidImmuno"))&"' "

					
					If Len(Request.Form("txtNewSteroidDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidDose"))&"' "
					End If

					If Len(Request.Form("txtNewSteroidFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidFrequency"))&"' "
					End If

					If Len(Request.Form("txtNewSteroidComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidComment"))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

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
				
				If Len(Request.Form("txtNewTCellImmuno"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Immunosup (PatientID, Category "
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'TCell Inhibitor' "
					
					If Len(Request.Form("txtNewTCellStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewTCellStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If


					If Len(Request.Form("txtNewTCellStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewTCellStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Immuno"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewTCellImmuno"))&"' "

					
					If Len(Request.Form("txtNewTCellDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewTCellDose"))&"' "
					End If

					If Len(Request.Form("txtNewTCellFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewTCellFrequency"))&"' "
					End If

					If Len(Request.Form("txtNewTCellComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewTCellComment"))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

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
				
				If Len(Request.Form("txtNewAntimetImmuno"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Immunosup (PatientID, Category "
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Antimetabolite' "
					
					If Len(Request.Form("txtNewAntimetStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntimetStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If


					If Len(Request.Form("txtNewAntimetStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntimetStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Immuno"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntimetImmuno"))&"' "

					
					If Len(Request.Form("txtNewAntimetDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntimetDose"))&"' "
					End If

					If Len(Request.Form("txtNewAntimetFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntimetFrequency"))&"' "
					End If

					If Len(Request.Form("txtNewAntimetComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntimetComment"))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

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
				
				If Len(Request.Form("txtNewAntibodyImmuno"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Immunosup (PatientID, Category "
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Antibody' "
					
					If Len(Request.Form("txtNewAntibodyStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If


					If Len(Request.Form("txtNewAntibodyStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Immuno"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyImmuno"))&"' "

					
					If Len(Request.Form("txtNewAntibodyDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyDose"))&"' "
					End If

					If Len(Request.Form("txtNewAntibodyFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyFrequency"))&"' "
					End If

					If Len(Request.Form("txtNewAntibodyComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyComment"))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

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
				
				If Len(Request.Form("txtNewCytoImmuno"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Immunosup (PatientID, Category "
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Cytokine Inhibitor' "
					
					If Len(Request.Form("txtNewCytoStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCytoStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If


					If Len(Request.Form("txtNewCytoStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCytoStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Immuno"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCytoImmuno"))&"' "

					
					If Len(Request.Form("txtNewCytoDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCytoDose"))&"' "
					End If

					If Len(Request.Form("txtNewCytoFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCytoFrequency"))&"' "
					End If

					If Len(Request.Form("txtNewCytoComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCytoComment"))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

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
				
				If Len(Request.Form("txtNewOtherImmuno"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Immunosup (PatientID, Category "
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Other' "
					
					If Len(Request.Form("txtNewOtherImmunoStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherImmunoStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If


					If Len(Request.Form("txtNewOtherImmunoStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherImmunoStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Immuno"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherImmuno"))&"' "

					
					If Len(Request.Form("txtNewOtherImmunoDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherImmunoDose"))&"' "
					End If

					If Len(Request.Form("txtNewOtherImmunoFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherImmunoFrequency"))&"' "
					End If

					If Len(Request.Form("txtNewOtherImmunoComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherImmunoComment"))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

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
			If Request.Form("Action") = "AddNew" Then

				'Set required variables
				adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into MedsList (Med, Category"
					strValues = "Values ('" &CStr(Request.Form("txtMed")) & "', '" &CStr(Request.Form("txtCategory")) & "' "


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


					
			End If	%>
			
		<form action="medication.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate" >
		<%		

		If Request.Form("Action") = "Back" and Len(Request.Form("txtMonths"))>0 Then
		newmonths=Cint(Request.Form("txtMonths"))
		oldmonths=Cint(Request.Form("PreviousMonths"))
		monthsback= oldmonths + newmonths
		Elseif Request.Form("Action") = "Save" then
		monthsback=Cint(Request.Form("txtMonths"))
		else
		monthsback=6
		end if%>

		<input type="hidden" name="PreviousMonths" value=<%=monthsback%> >		
		

		<table border=0 cellpadding="0" cellspacing="0" width="100%" >
		<tr>
				<td>Go <input type="text" name="txtMonths" size=4 >months
					<input type="hidden" name="Action" value="Back">
					<input type=submit name=btnSubmit value="Back" ></td></form>
		</tr>
		</table>						
					
					<form action="medication.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
									<input type="hidden" name="Action" value="Save" >
									<input type="hidden" name="txtMonths" value=<%=monthsback%> >	

					<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset" >

					
					<br>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="12%" bgcolor="#dbdbdb">Start Date <font color="Red">*</font></td>
							<td align="center" width="12%" bgcolor="#dbdbdb">Stop Date</td>
							<td align="center" width="30%" bgcolor="#dbdbdb">Medication <font color="Red">*</font></td>
							<td align="center" width="20%" bgcolor="#dbdbdb">Dose</td>
							<td align="center" width="10%" bgcolor="#dbdbdb">Route</td>
							<td align="center" width="16%" bgcolor="#dbdbdb">Comment</td>
						</tr>
						<%
						 Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Antibiotic'and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
						<tr><td colspan="5"><font face="Arial Black">Antibiotic</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Antibiotic' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewAntiStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewAntiStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewAntiMedication>
											<Option value="">
							<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select>
										</td>
							<td align="center"><input type=text name="txtNewAntiDose" size=15 maxlength=50></td>
							<td align="center"><Select name=txtNewAntiRoute ID="Select1">
											<Option >
											<Option >Oral
											<Option >IV
											<Option >IM
											<Option >PCA
											<Option >Drip
											<Option>Inhale
											<Option>Subq
											</Select></td>
											
							<td align="center"><textarea rows=2 cols=18 name="txtNewAntiComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text29"></td>
								<%End If%>
							<td align="center"><%=objRS1("Medication")%></td>
							<td align="center"><%=objRS1("Dose")%></td>
							<td align="center"><%=objRS1("Route")%></td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ><%=objRS1("Comment")%></textarea></td>
							<%End IF%>	
							<%Else%>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%>  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><Select name="txtMedication<%=objRS1("MedID")%>" >
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=9  maxlength=50 ></td>
							<td><Select name="txtRoute<%=objRS1("MedID")%>" ID="Select6">
											<Option >
											<Option <% If objRS1("Route")="Oral" Then Response.Write "Selected"%>>Oral
											<Option <% If objRS1("Route")="IV" Then Response.Write "Selected"%>>IV
											<Option <% If objRS1("Route")="IM" Then Response.Write "Selected"%>>IM
											<Option <% If objRS1("Route")="PCA" Then Response.Write "Selected"%>>PCA
											<Option <% If objRS1("Route")="Drip" Then Response.Write "Selected"%>>Drip
											<Option <% If objRS1("Route")="Inhale" Then Response.Write "Selected"%>>Inhale
											<Option <% If objRS1("Route")="Subq" Then Response.Write "Selected"%>>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ><%=objRS1("Comment")%></textarea></td>
							<%End If%>
							
						</tr>
						<tr>    <td colspan="5"><font size="-2">started by : <%=objRS1("StartedBy")%></font>
							<%If Len(objRS1("StopDate"))>0 then%>
							<font size="-2"> and stopped by : <%=objRS1("StoppedBy")%></font>
							<%End If%>
							</td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><font size="-2">by : <%=objRS1("CommentedBy")%></font></td>
							<%Else%>
							<td></td>
							<%End If%>
						</tr>

						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing

					objRS1.Close
					Set objRS1 = Nothing

					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Antiviral' and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="5"><font face="Arial Black">Antiviral</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Antiviral'  order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewAntiviralStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewAntiviralStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewAntiviralMedication>
											<Option value="">
							<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewAntiviralDose" size=15 maxlength=50></td>
							<td align="center"><Select name=txtNewAntiviralRoute ID="Select3">
											<Option >
											<Option >Oral
											<Option >IV
											<Option >IM
											<Option >PCA
											<Option >Drip
											<Option>Inhale
											<Option>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewAntiviralComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text42"></td>
								<%End If%>
							<td align="center"><%=objRS1("Medication")%></td>
							<td align="center"><%=objRS1("Dose")%></td>
							<td align="center"><%=objRS1("Route")%></td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea15"><%=objRS1("Comment")%></textarea></td>
							<%End IF%>	
							<%Else%>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%>  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text43"></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text44"></td>
							<td><Select name="txtMedication<%=objRS1("MedID")%>" ID="Select2">
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=9  maxlength=50 ID="Text45"></td>
							<td><Select name="txtRoute<%=objRS1("MedID")%>" ID="Select7">
											<Option >
											<Option <% If objRS1("Route")="Oral" Then Response.Write "Selected"%>>Oral
											<Option <% If objRS1("Route")="IV" Then Response.Write "Selected"%>>IV
											<Option <% If objRS1("Route")="IM" Then Response.Write "Selected"%>>IM
											<Option <% If objRS1("Route")="PCA" Then Response.Write "Selected"%>>PCA
											<Option <% If objRS1("Route")="Drip" Then Response.Write "Selected"%>>Drip
											<Option <% If objRS1("Route")="Inhale" Then Response.Write "Selected"%>>Inhale
											<Option <% If objRS1("Route")="Subq" Then Response.Write "Selected"%>>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea16"><%=objRS1("Comment")%></textarea></td>
							<%End If%>
							
						</tr>
						<tr>    <td colspan="5"><font size="-2">started by : <%=objRS1("StartedBy")%></font>
							<%If Len(objRS1("StopDate"))>0 then%>
							<font size="-2"> and stopped by : <%=objRS1("StoppedBy")%></font>
							<%End If%>
							</td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><font size="-2">by : <%=objRS1("CommentedBy")%></font></td>
							<%Else%>
							<td></td>
							<%End If%>
						</tr>

						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing

					objRS1.Close
					Set objRS1 = Nothing
					
					

					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Antifungal' and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="5"><font face="Arial Black">Antifungal</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Antifungal' order by med " , oConn, 1, 3%>

							<td><input type=text name=txtNewAntifungalStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewAntifungalStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewAntifungalMedication>
											<Option value="">
								<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewAntifungalDose" size=15 maxlength=50></td>
							<td align="center"><Select name=txtNewAntifungalRoute ID="Select4">
											<Option >
											<Option >Oral
											<Option >IV
											<Option >IM
											<Option >PCA
											<Option >Drip
											<Option>Inhale
											<Option>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewAntifungalComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text73"></td>
								<%End If%>
							<td align="center"><%=objRS1("Medication")%></td>
							<td align="center"><%=objRS1("Dose")%></td>
							<td align="center"><%=objRS1("Route")%></td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea25"><%=objRS1("Comment")%></textarea></td>
							<%End IF%>	
							<%Else%>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%>  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text74"></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text75"></td>
							<td><Select name="txtMedication<%=objRS1("MedID")%>" ID="Select15">
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=9  maxlength=50 ID="Text76"></td>
							<td><Select name="txtRoute<%=objRS1("MedID")%>" ID="Select8">
											<Option >
											<Option <% If objRS1("Route")="Oral" Then Response.Write "Selected"%>>Oral
											<Option <% If objRS1("Route")="IV" Then Response.Write "Selected"%>>IV
											<Option <% If objRS1("Route")="IM" Then Response.Write "Selected"%>>IM
											<Option <% If objRS1("Route")="PCA" Then Response.Write "Selected"%>>PCA
											<Option <% If objRS1("Route")="Drip" Then Response.Write "Selected"%>>Drip
											<Option <% If objRS1("Route")="Inhale" Then Response.Write "Selected"%>>Inhale
											<Option <% If objRS1("Route")="Subq" Then Response.Write "Selected"%>>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea26"><%=objRS1("Comment")%></textarea></td>
							<%End If%>
							
						</tr>
						<tr>    <td colspan="5"><font size="-2">started by : <%=objRS1("StartedBy")%></font>
							<%If Len(objRS1("StopDate"))>0 then%>
							<font size="-2"> and stopped by : <%=objRS1("StoppedBy")%></font>
							<%End If%>
							</td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><font size="-2">by : <%=objRS1("CommentedBy")%></font></td>
							<%Else%>
							<td></td>
							<%End If%>
						</tr>

						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing

					objRS1.Close
					Set objRS1 = Nothing
					
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Other' and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="5"><font face="Arial Black">Other</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewOtherStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text96"></td>
							<td><input type=text name=txtNewOtherStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text97"></td>
							<td align="center"><input type=text name="txtNewOtherMedication" size=15 ID="Text98">
											</td>
							<td align="center"><input type=text name="txtNewOtherDose" size=15 maxlength=50 ID="Text99"></td>
							<td align="center"><Select name=txtNewOtherRoute ID="Select5">
											<Option >
											<Option >Oral
											<Option >IV
											<Option >IM
											<Option >PCA
											<Option >Drip
											<Option>Inhale
											<Option>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewOtherComment" ID="Textarea1"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text101"></td>
								<%End If%>
							<td align="center"><%=objRS1("Medication")%></td>
							<td align="center"><%=objRS1("Dose")%></td>
							<td align="center"><%=objRS1("Route")%></td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea33"><%=objRS1("Comment")%></textarea></td>
							<%End IF%>	
							<%Else%>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%>  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text102"></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text103"></td>
							<td><input type=text name=txtMedication<%=objRS1("MedID")%> value="<%=objRS1("Medication")%>" size=9  maxlength=150 ID="Text104"></td>
							<td><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=9  maxlength=50 ID="Text105"></td>
							<td><Select name="txtRoute<%=objRS1("MedID")%>" ID="Select9">
											<Option >
											<Option <% If objRS1("Route")="Oral" Then Response.Write "Selected"%>>Oral
											<Option <% If objRS1("Route")="IV" Then Response.Write "Selected"%>>IV
											<Option <% If objRS1("Route")="IM" Then Response.Write "Selected"%>>IM
											<Option <% If objRS1("Route")="PCA" Then Response.Write "Selected"%>>PCA
											<Option <% If objRS1("Route")="Drip" Then Response.Write "Selected"%>>Drip
											<Option <% If objRS1("Route")="Inhale" Then Response.Write "Selected"%>>Inhale
											<Option <% If objRS1("Route")="Subq" Then Response.Write "Selected"%>>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea34"><%=objRS1("Comment")%></textarea></td>
							<%End If%>
							
						</tr>
						<tr>    <td colspan="5"><font size="-2">started by : <%=objRS1("StartedBy")%></font>
							<%If Len(objRS1("StopDate"))>0 then%>
							<font size="-2"> and stopped by : <%=objRS1("StoppedBy")%></font>
							<%End If%>
							</td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><font size="-2">by : <%=objRS1("CommentedBy")%></font></td>
							<%Else%>
							<td></td>
							<%End If%>
						</tr>

						<%objRS1.MoveNext
						Loop
					objRS1.Close
					Set objRS1 = Nothing
					
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='Steroid' and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="5"><font face="Arial Black">Immunosuppression</font></td>
						</tr>
					<tr>
							<td width="12%" bgcolor="#dbdbdb">Start Date <font color="Red">*</font></td>
							<td align="center" width="12%" bgcolor="#dbdbdb">Stop Date</td>
							<td align="center" width="30%" bgcolor="#dbdbdb">Immuno Med <font color="Red">*</font></td>
							<td align="center" width="20%" bgcolor="#dbdbdb">Dose</td>
							<td align="center" width="10%" bgcolor="#dbdbdb">Frequency</td>
							<td align="center" width="16%" bgcolor="#dbdbdb">Comment</td>
						</tr>	
						
						<tr><td colspan="5"><font face="Arial Black">Steroid</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewSteroidStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text1"></td>
							<td><input type=text name=txtNewSteroidStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text2"></td>
							<td align="center"><Select name=txtNewSteroidImmuno ID="Select11">
											<Option value="">
											<Option value="Pred">Pred
											<Option value="Methylpred">Methylpred
											</Select>
											</td>
							<td align="center"><input type=text name="txtNewSteroidDose" size=15 maxlength=50 ID="Text4"></td>
							<td align="center"><Select name=txtNewSteroidFrequency ID="Select10">
											<Option value="">
											<Option value="One dose">One dose
											<Option value="Daily">Daily
											<Option value="B.I.D.">B.I.D.
											<Option value="T.I.D.">T.I.D.
											<Option value="Q 12h">Q 12h
											<Option value="Q.O.D.">Q.O.D.
											<Option value="Q.I.D.">Q.I.D.
											<Option value="Weekly">Weekly
											<Option value="Other">Other
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewSteroidComment" ID="Textarea2"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text3"></td>
								<%End If%>
							<td align="center"><%=objRS1("Immuno")%></td>
							<td align="center"><%=objRS1("Dose")%></td>
							<td align="center"><%=objRS1("Frequency")%></td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("ImmunoID")%>" ID="Textarea3"><%=objRS1("Comment")%></textarea></td>
							<%End IF%>	
							<%Else%>
							<td><input type=text name=txtStartDate<%=objRS1("ImmunoID")%>  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text5"></td>
							<td><input type=text name=txtStopDate<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text6"></td>
							<td><Select name="txtImmuno<%=objRS1("ImmunoID")%>" ID="Select12">
											<Option <% If objRS1("Immuno")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Immuno")="Pred" Then Response.Write "Selected"%>>Pred
											<Option <% If objRS1("Immuno")="Methylpred" Then Response.Write "Selected"%>>Methylpred
											</Select></td>
							<td><input type=text name=txtdose<%=objRS1("ImmunoID")%> value="<%=objRS1("Dose")%>" size=9  maxlength=50 ID="Text7"></td>
							<td><Select name="txtFrequency<%=objRS1("ImmunoID")%>" ID="Select13">
											<Option >
											<Option <% If objRS1("Frequency")="One dose" Then Response.Write "Selected"%>>One dose
											<Option <% If objRS1("Frequency")="Daily" Then Response.Write "Selected"%>>Daily
											<Option <% If objRS1("Frequency")="B.I.D." Then Response.Write "Selected"%>>B.I.D.
											<Option <% If objRS1("Frequency")="T.I.D." Then Response.Write "Selected"%>>T.I.D.
											<Option <% If objRS1("Frequency")="Q 12h" Then Response.Write "Selected"%>>Q 12h
											<Option <% If objRS1("Frequency")="Q.O.D." Then Response.Write "Selected"%>>Q.O.D.
											<Option <% If objRS1("Frequency")="Q.I.D." Then Response.Write "Selected"%>>Q.I.D.
											<Option <% If objRS1("Frequency")="Weekly" Then Response.Write "Selected"%>>Weekly
											<Option <% If objRS1("Frequency")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("ImmunoID")%>" ID="Textarea4"><%=objRS1("Comment")%></textarea></td>
							<%End If%>
							
						</tr>
						<tr>    <td colspan="5"><font size="-2">started by : <%=objRS1("StartedBy")%></font>
							<%If Len(objRS1("StopDate"))>0 then%>
							<font size="-2"> and stopped by : <%=objRS1("StoppedBy")%></font>
							<%End If%>
							</td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><font size="-2">by : <%=objRS1("CommentedBy")%></font></td>
							<%Else%>
							<td></td>
							<%End If%>
						</tr>

						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
						objRS1.Close
					Set objRS1 = Nothing
					
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='TCell Inhibitor' and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					
						<tr><td colspan="5"><font face="Arial Black">T-Cell Activation Inhibitors</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewTCellStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text8"></td>
							<td><input type=text name=txtNewTCellStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text9"></td>
							<td align="center"><Select name=txtNewTCellImmuno ID="Select14">
											<Option value="">
											<Option value="CSA">CSA
											<Option value="Neoral">Neoral
											<Option value="Sirolimus">Sirolimus
											<Option value="Sang Cy A">Sang Cy A
											<Option value="Tac">Tac
											</Select>
											</td>
							<td align="center"><input type=text name="txtNewTCellDose" size=15 maxlength=50 ID="Text10"></td>
							<td align="center"><Select name=txtNewTCellFrequency ID="Select16">
											<Option value="">
											<Option value="One dose">One dose
											<Option value="Daily">Daily
											<Option value="B.I.D.">B.I.D.
											<Option value="T.I.D.">T.I.D.
											<Option value="Q 12h">Q 12h
											<Option value="Q.O.D.">Q.O.D.
											<Option value="Q.I.D.">Q.I.D.
											<Option value="Weekly">Weekly
											<Option value="Other">Other
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewTCellComment" ID="Textarea5"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text11"></td>
								<%End If%>
							<td align="center"><%=objRS1("Immuno")%></td>
							<td align="center"><%=objRS1("Dose")%></td>
							<td align="center"><%=objRS1("Frequency")%></td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("ImmunoID")%>" ID="Textarea6"><%=objRS1("Comment")%></textarea></td>
							<%End IF%>	
							<%Else%>
							<td><input type=text name=txtStartDate<%=objRS1("ImmunoID")%>  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text12"></td>
							<td><input type=text name=txtStopDate<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text13"></td>
							<td><Select name="txtImmuno<%=objRS1("ImmunoID")%>" ID="Select17">
											<Option <% If objRS1("Immuno")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Immuno")="CSA" Then Response.Write "Selected"%>>CSA
											<Option <% If objRS1("Immuno")="Neoral" Then Response.Write "Selected"%>>Neoral
											<Option <% If objRS1("Immuno")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Immuno")="Sang Cy A" Then Response.Write "Selected"%>>Sang Cy A
											<Option <% If objRS1("Immuno")="Tac" Then Response.Write "Selected"%>>Tac
											</Select></td>
							<td><input type=text name=txtdose<%=objRS1("ImmunoID")%> value="<%=objRS1("Dose")%>" size=9  maxlength=50 ID="Text14"></td>
							<td><Select name="txtFrequency<%=objRS1("ImmunoID")%>" ID="Select18">
											<Option >
											<Option <% If objRS1("Frequency")="One dose" Then Response.Write "Selected"%>>One dose
											<Option <% If objRS1("Frequency")="Daily" Then Response.Write "Selected"%>>Daily
											<Option <% If objRS1("Frequency")="B.I.D." Then Response.Write "Selected"%>>B.I.D.
											<Option <% If objRS1("Frequency")="T.I.D." Then Response.Write "Selected"%>>T.I.D.
											<Option <% If objRS1("Frequency")="Q 12h" Then Response.Write "Selected"%>>Q 12h
											<Option <% If objRS1("Frequency")="Q.O.D." Then Response.Write "Selected"%>>Q.O.D.
											<Option <% If objRS1("Frequency")="Q.I.D." Then Response.Write "Selected"%>>Q.I.D.
											<Option <% If objRS1("Frequency")="Weekly" Then Response.Write "Selected"%>>Weekly
											<Option <% If objRS1("Frequency")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("ImmunoID")%>" ID="Textarea7"><%=objRS1("Comment")%></textarea></td>
							<%End If%>
							
						</tr>
						<tr>    <td colspan="5"><font size="-2">started by : <%=objRS1("StartedBy")%></font>
							<%If Len(objRS1("StopDate"))>0 then%>
							<font size="-2"> and stopped by : <%=objRS1("StoppedBy")%></font>
							<%End If%>
							</td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><font size="-2">by : <%=objRS1("CommentedBy")%></font></td>
							<%Else%>
							<td></td>
							<%End If%>
						</tr>

						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
						objRS1.Close
					Set objRS1 = Nothing
					
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='Antimetabolite' and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					
						<tr><td colspan="5"><font face="Arial Black">Antimetabolites</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewAntimetStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text15"></td>
							<td><input type=text name=txtNewAntimetStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text16"></td>
							<td align="center"><Select name=txtNewAntimetImmuno ID="Select19">
											<Option value="">
											<Option value="AZA">AZA
											<Option value="Cytoxan">Cytoxan
											<Option value="DSG">DSG
											<Option value="Leflunomide">Leflunomide
											<Option value="MMF">MMF
											<Option value="Myfortic">Myfortic
											</Select>
											</td>
							<td align="center"><input type=text name="txtNewAntimetDose" size=15 maxlength=50 ID="Text17"></td>
							<td align="center"><Select name=txtNewAntimetFrequency ID="Select20">
											<Option value="">
											<Option value="One dose">One dose
											<Option value="Daily">Daily
											<Option value="B.I.D.">B.I.D.
											<Option value="T.I.D.">T.I.D.
											<Option value="Q 12h">Q 12h
											<Option value="Q.O.D.">Q.O.D.
											<Option value="Q.I.D.">Q.I.D.
											<Option value="Weekly">Weekly
											<Option value="Other">Other
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewAntimetComment" ID="Textarea8"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text18"></td>
								<%End If%>
							<td align="center"><%=objRS1("Immuno")%></td>
							<td align="center"><%=objRS1("Dose")%></td>
							<td align="center"><%=objRS1("Frequency")%></td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("ImmunoID")%>" ID="Textarea9"><%=objRS1("Comment")%></textarea></td>
							<%End IF%>	
							<%Else%>
							<td><input type=text name=txtStartDate<%=objRS1("ImmunoID")%>  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text19"></td>
							<td><input type=text name=txtStopDate<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text20"></td>
							<td><Select name="txtImmuno<%=objRS1("ImmunoID")%>" ID="Select21">
											<Option <% If objRS1("Immuno")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Immuno")="AZA" Then Response.Write "Selected"%>>AZA
											<Option <% If objRS1("Immuno")="Cytoxan" Then Response.Write "Selected"%>>Cytoxan
											<Option <% If objRS1("Immuno")="DSG" Then Response.Write "Selected"%>>DSG
											<Option <% If objRS1("Immuno")="Leflunomide" Then Response.Write "Selected"%>>Leflunomide
											<Option <% If objRS1("Immuno")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Immuno")="Myfortic" Then Response.Write "Selected"%>>Myfortic
										
											</Select></td>
							<td><input type=text name=txtdose<%=objRS1("ImmunoID")%> value="<%=objRS1("Dose")%>" size=9  maxlength=50 ID="Text21"></td>
							<td><Select name="txtFrequency<%=objRS1("ImmunoID")%>" ID="Select22">
											<Option >
											<Option <% If objRS1("Frequency")="One dose" Then Response.Write "Selected"%>>One dose
											<Option <% If objRS1("Frequency")="Daily" Then Response.Write "Selected"%>>Daily
											<Option <% If objRS1("Frequency")="B.I.D." Then Response.Write "Selected"%>>B.I.D.
											<Option <% If objRS1("Frequency")="T.I.D." Then Response.Write "Selected"%>>T.I.D.
											<Option <% If objRS1("Frequency")="Q 12h" Then Response.Write "Selected"%>>Q 12h
											<Option <% If objRS1("Frequency")="Q.O.D." Then Response.Write "Selected"%>>Q.O.D.
											<Option <% If objRS1("Frequency")="Q.I.D." Then Response.Write "Selected"%>>Q.I.D.
											<Option <% If objRS1("Frequency")="Weekly" Then Response.Write "Selected"%>>Weekly
											<Option <% If objRS1("Frequency")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("ImmunoID")%>" ID="Textarea10"><%=objRS1("Comment")%></textarea></td>
							<%End If%>
							
						</tr>
						<tr>    <td colspan="5"><font size="-2">started by : <%=objRS1("StartedBy")%></font>
							<%If Len(objRS1("StopDate"))>0 then%>
							<font size="-2"> and stopped by : <%=objRS1("StoppedBy")%></font>
							<%End If%>
							</td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><font size="-2">by : <%=objRS1("CommentedBy")%></font></td>
							<%Else%>
							<td></td>
							<%End If%>
						</tr>

						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
						objRS1.Close
					Set objRS1 = Nothing
					
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='Antibody' and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
			
						<tr><td colspan="5"><font face="Arial Black">Antibodies</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewAntibodyStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text22"></td>
							<td><input type=text name=txtNewAntibodyStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text23"></td>
							<td align="center"><Select name=txtNewAntibodyImmuno ID="Select23">
											<Option value="">
											<Option value="ATG">ATG
											<Option value="IVIG">IVIG
											<Option value="OKT3">OKT3
											<Option value="Simulect">Simulect
											<Option value="Thymoglobulin">Thymoglobulin
											<Option value="Zenapax">Zenapax
											<Option value="Anti-ICAM-1">Anti-ICAM-1
											</Select>
											</td>
							<td align="center"><input type=text name="txtNewAntibodyDose" size=15 maxlength=50 ID="Text24"></td>
							<td align="center"><Select name=txtNewAntibodyFrequency ID="Select24">
											<Option value="">
											<Option value="One dose">One dose
											<Option value="Daily">Daily
											<Option value="B.I.D.">B.I.D.
											<Option value="T.I.D.">T.I.D.
											<Option value="Q 12h">Q 12h
											<Option value="Q.O.D.">Q.O.D.
											<Option value="Q.I.D.">Q.I.D.
											<Option value="Weekly">Weekly
											<Option value="Other">Other
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewAntibodyComment" ID="Textarea11"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text25"></td>
								<%End If%>
							<td align="center"><%=objRS1("Immuno")%></td>
							<td align="center"><%=objRS1("Dose")%></td>
							<td align="center"><%=objRS1("Frequency")%></td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("ImmunoID")%>" ID="Textarea12"><%=objRS1("Comment")%></textarea></td>
							<%End IF%>	
							<%Else%>
							<td><input type=text name=txtStartDate<%=objRS1("ImmunoID")%>  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text26"></td>
							<td><input type=text name=txtStopDate<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text27"></td>
							<td><Select name="txtImmuno<%=objRS1("ImmunoID")%>" ID="Select25">
											<Option <% If objRS1("Immuno")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Immuno")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Immuno")="IVIG" Then Response.Write "Selected"%>>IVIG
											<Option <% If objRS1("Immuno")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Immuno")="Simulect" Then Response.Write "Selected"%>>Simulect
											<Option <% If objRS1("Immuno")="Thymoglobulin" Then Response.Write "Selected"%>>Thymoglobulin
											<Option <% If objRS1("Immuno")="Zenapax" Then Response.Write "Selected"%>>Zenapax
											<Option <% If objRS1("Immuno")="Anti-ICAM-1" Then Response.Write "Selected"%>>Anti-ICAM-1
											</Select></td>
							<td><input type=text name=txtdose<%=objRS1("ImmunoID")%> value="<%=objRS1("Dose")%>" size=9  maxlength=50 ID="Text28"></td>
							<td><Select name="txtFrequency<%=objRS1("ImmunoID")%>" ID="Select26">
											<Option >
											<Option <% If objRS1("Frequency")="One dose" Then Response.Write "Selected"%>>One dose
											<Option <% If objRS1("Frequency")="Daily" Then Response.Write "Selected"%>>Daily
											<Option <% If objRS1("Frequency")="B.I.D." Then Response.Write "Selected"%>>B.I.D.
											<Option <% If objRS1("Frequency")="T.I.D." Then Response.Write "Selected"%>>T.I.D.
											<Option <% If objRS1("Frequency")="Q 12h" Then Response.Write "Selected"%>>Q 12h
											<Option <% If objRS1("Frequency")="Q.O.D." Then Response.Write "Selected"%>>Q.O.D.
											<Option <% If objRS1("Frequency")="Q.I.D." Then Response.Write "Selected"%>>Q.I.D.
											<Option <% If objRS1("Frequency")="Weekly" Then Response.Write "Selected"%>>Weekly
											<Option <% If objRS1("Frequency")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("ImmunoID")%>" ID="Textarea13"><%=objRS1("Comment")%></textarea></td>
							<%End If%>
							
						</tr>
						<tr>    <td colspan="5"><font size="-2">started by : <%=objRS1("StartedBy")%></font>
							<%If Len(objRS1("StopDate"))>0 then%>
							<font size="-2"> and stopped by : <%=objRS1("StoppedBy")%></font>
							<%End If%>
							</td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><font size="-2">by : <%=objRS1("CommentedBy")%></font></td>
							<%Else%>
							<td></td>
							<%End If%>
						</tr>

						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
						objRS1.Close
					Set objRS1 = Nothing
					
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='Cytokine Inhibitor' and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
			
						<tr><td colspan="5"><font face="Arial Black">Cytokine Inhibitors</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewCytoStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text30"></td>
							<td><input type=text name=txtNewCytoStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text31"></td>
							<td align="center"><Select name=txtNewCytoImmuno ID="Select27">
											<Option value="">
											<Option value="IL-1 Recept Antagonist">IL-1 Recept Antagonist
											<Option value="Anti-IL-6">Anti-IL-6
											<Option value="Anti-TNF">Anti-TNF
											<Option value="Soluble IL-1 Recept">Soluble IL-1 Recept
											</Select>
											</td>
							<td align="center"><input type=text name="txtNewCytoDose" size=15 maxlength=50 ID="Text32"></td>
							<td align="center"><Select name=txtNewCytoFrequency ID="Select28">
											<Option value="">
											<Option value="One dose">One dose
											<Option value="Daily">Daily
											<Option value="B.I.D.">B.I.D.
											<Option value="T.I.D.">T.I.D.
											<Option value="Q 12h">Q 12h
											<Option value="Q.O.D.">Q.O.D.
											<Option value="Q.I.D.">Q.I.D.
											<Option value="Weekly">Weekly
											<Option value="Other">Other
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewCytoComment" ID="Textarea14"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text33"></td>
								<%End If%>
							<td align="center"><%=objRS1("Immuno")%></td>
							<td align="center"><%=objRS1("Dose")%></td>
							<td align="center"><%=objRS1("Frequency")%></td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("ImmunoID")%>" ID="Textarea17"><%=objRS1("Comment")%></textarea></td>
							<%End IF%>	
							<%Else%>
							<td><input type=text name=txtStartDate<%=objRS1("ImmunoID")%>  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text34"></td>
							<td><input type=text name=txtStopDate<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text35"></td>
							<td><Select name="txtImmuno<%=objRS1("ImmunoID")%>" ID="Select29">
											<Option <% If objRS1("Immuno")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Immuno")="IL-1 Recept Antagonist" Then Response.Write "Selected"%>>IL-1 Recept Antagonist
											<Option <% If objRS1("Immuno")="Anti-IL-6" Then Response.Write "Selected"%>>Anti-IL-6
											<Option <% If objRS1("Immuno")="Anti-TNF" Then Response.Write "Selected"%>>Anti-TNF
											<Option <% If objRS1("Immuno")="Soluble IL-1 Recept" Then Response.Write "Selected"%>>Soluble IL-1 Recept
										
											</Select></td>
							<td><input type=text name=txtdose<%=objRS1("ImmunoID")%> value="<%=objRS1("Dose")%>" size=9  maxlength=50 ID="Text36"></td>
							<td><Select name="txtFrequency<%=objRS1("ImmunoID")%>" ID="Select30">
											<Option >
											<Option <% If objRS1("Frequency")="One dose" Then Response.Write "Selected"%>>One dose
											<Option <% If objRS1("Frequency")="Daily" Then Response.Write "Selected"%>>Daily
											<Option <% If objRS1("Frequency")="B.I.D." Then Response.Write "Selected"%>>B.I.D.
											<Option <% If objRS1("Frequency")="T.I.D." Then Response.Write "Selected"%>>T.I.D.
											<Option <% If objRS1("Frequency")="Q 12h" Then Response.Write "Selected"%>>Q 12h
											<Option <% If objRS1("Frequency")="Q.O.D." Then Response.Write "Selected"%>>Q.O.D.
											<Option <% If objRS1("Frequency")="Q.I.D." Then Response.Write "Selected"%>>Q.I.D.
											<Option <% If objRS1("Frequency")="Weekly" Then Response.Write "Selected"%>>Weekly
											<Option <% If objRS1("Frequency")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("ImmunoID")%>" ID="Textarea18"><%=objRS1("Comment")%></textarea></td>
							<%End If%>
							
						</tr>
						<tr>    <td colspan="5"><font size="-2">started by : <%=objRS1("StartedBy")%></font>
							<%If Len(objRS1("StopDate"))>0 then%>
							<font size="-2"> and stopped by : <%=objRS1("StoppedBy")%></font>
							<%End If%>
							</td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><font size="-2">by : <%=objRS1("CommentedBy")%></font></td>
							<%Else%>
							<td></td>
							<%End If%>
						</tr>

						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
						objRS1.Close
					Set objRS1 = Nothing
					
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='Other' and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					
						<tr><td colspan="5"><font face="Arial Black">Other Immunosuppression</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewOtherImmunoStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text37"></td>
							<td><input type=text name=txtNewOtherImmunoStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text38"></td>
							<td align="center"><input type=text name="txtNewOtherImmuno" size=16 ID="Text48"></td>
							<td align="center"><input type=text name="txtNewOtherImmunoDose" size=15 maxlength=50 ID="Text39"></td>
							<td align="center"><Select name=txtNewOtherImmunoFrequency ID="Select32">
											<Option value="">
											<Option value="One dose">One dose
											<Option value="Daily">Daily
											<Option value="B.I.D.">B.I.D.
											<Option value="T.I.D.">T.I.D.
											<Option value="Q 12h">Q 12h
											<Option value="Q.O.D.">Q.O.D.
											<Option value="Q.I.D.">Q.I.D.
											<Option value="Weekly">Weekly
											<Option value="Other">Other
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewSteroidComment" ID="Textarea19"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text40"></td>
								<%End If%>
							<td align="center"><%=objRS1("Immuno")%></td>
							<td align="center"><%=objRS1("Dose")%></td>
							<td align="center"><%=objRS1("Frequency")%></td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("ImmunoID")%>" ID="Textarea20"><%=objRS1("Comment")%></textarea></td>
							<%End IF%>	
							<%Else%>
							<td><input type=text name=txtStartDate<%=objRS1("ImmunoID")%>  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text41"></td>
							<td><input type=text name=txtStopDate<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text46"></td>
							<td><input type=text name="txtImmuno<%=objRS1("ImmunoID")%>" value="<%=objRS1("Immuno")%>" size=16 ></td>
							<td><input type=text name=txtdose<%=objRS1("ImmunoID")%> value="<%=objRS1("Dose")%>" size=9  maxlength=50 ID="Text47"></td>
							<td><Select name="txtFrequency<%=objRS1("ImmunoID")%>" ID="Select34">
											<Option >
											<Option <% If objRS1("Frequency")="One dose" Then Response.Write "Selected"%>>One dose
											<Option <% If objRS1("Frequency")="Daily" Then Response.Write "Selected"%>>Daily
											<Option <% If objRS1("Frequency")="B.I.D." Then Response.Write "Selected"%>>B.I.D.
											<Option <% If objRS1("Frequency")="T.I.D." Then Response.Write "Selected"%>>T.I.D.
											<Option <% If objRS1("Frequency")="Q 12h" Then Response.Write "Selected"%>>Q 12h
											<Option <% If objRS1("Frequency")="Q.O.D." Then Response.Write "Selected"%>>Q.O.D.
											<Option <% If objRS1("Frequency")="Q.I.D." Then Response.Write "Selected"%>>Q.I.D.
											<Option <% If objRS1("Frequency")="Weekly" Then Response.Write "Selected"%>>Weekly
											<Option <% If objRS1("Frequency")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("ImmunoID")%>" ID="Textarea21"><%=objRS1("Comment")%></textarea></td>
							<%End If%>
							
						</tr>
						<tr>    <td colspan="5"><font size="-2">started by : <%=objRS1("StartedBy")%></font>
							<%If Len(objRS1("StopDate"))>0 then%>
							<font size="-2"> and stopped by : <%=objRS1("StoppedBy")%></font>
							<%End If%>
							</td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><font size="-2">by : <%=objRS1("CommentedBy")%></font></td>
							<%Else%>
							<td></td>
							<%End If%>
						</tr>

						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
						objRS1.Close
					Set objRS1 = Nothing
					%>
					
					</table>
					<br>

				<%'Verify user access rights
					
					Dim IDFullAccess
					
					IDFullAccess= UserRS("IDFullAccess")
					

					If IDFullAccess then%>


					<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
					<%End If%>			
								</form>

					
					Add a <a href="addMedication.asp?ID=<%=Request.QueryString ("ID")%>" target="">new medication</a> to the pick list
						




				<%	'Close and dereference database objects
			


		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
		UserRS.Close
		Set UserRS=Nothing

		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

