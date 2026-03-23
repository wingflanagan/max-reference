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
					Dim HTNFullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					HTNFullAccess= UserRS("HTNFullAccess")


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

					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%If objRS2("RenalPatient")=True then response.Write "Renal Patient"%></b></Font></td>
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
				
				If Len(Request.Form("txtNewESAMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'ESA','" &Session("user_id")& "','" &Session("user_id")& "' "
					
					If Len(Request.Form("txtNewESAStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewESAStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If


					If Len(Request.Form("txtNewESAStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewESAStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewESAMedication"))&"' "

					
					If Len(Request.Form("txtNewESADose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewESADose"))&"' "
					End If

					If Len(Request.Form("txtNewESARoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewESARoute"))&"' "
					End If

					If Len(Request.Form("txtNewESAComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewESAComment"))&"' "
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
				
				If Len(Request.Form("txtNewPO4BindersMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'PO4 Binders','" &Session("user_id")& "','" &Session("user_id")& "' "
					
					If Len(Request.Form("txtNewPO4BindersStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewPO4BindersStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If


					If Len(Request.Form("txtNewPO4BindersStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewPO4BindersStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewPO4BindersMedication"))&"' "

					
					If Len(Request.Form("txtNewPO4BindersDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewPO4BindersDose"))&"' "
					End If

					If Len(Request.Form("txtNewPO4BindersRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewPO4BindersRoute"))&"' "
					End If

					If Len(Request.Form("txtNewPO4BindersComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewPO4BindersComment"))&"' "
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
				
				If Len(Request.Form("txtNewVitaminMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Vitamin/Mineral','" &Session("user_id")& "','" &Session("user_id")& "' "
					
					If Len(Request.Form("txtNewVitaminStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVitaminStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If


					If Len(Request.Form("txtNewVitaminStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVitaminStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVitaminMedication"))&"' "

					
					If Len(Request.Form("txtNewVitaminDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVitaminDose"))&"' "
					End If

					If Len(Request.Form("txtNewVitaminRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVitaminRoute"))&"' "
					End If

					If Len(Request.Form("txtNewVitaminComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVitaminComment"))&"' "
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
				
				If Len(Request.Form("txtNewVitaminDMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Vitamin D','" &Session("user_id")& "','" &Session("user_id")& "' "
					
					If Len(Request.Form("txtNewVitaminDStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVitaminDStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If


					If Len(Request.Form("txtNewVitaminDStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVitaminDStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVitaminDMedication"))&"' "

					
					If Len(Request.Form("txtNewVitaminDDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVitaminDDose"))&"' "
					End If

					If Len(Request.Form("txtNewVitaminDRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVitaminDRoute"))&"' "
					End If

					If Len(Request.Form("txtNewVitaminDComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVitaminDComment"))&"' "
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
				
				If Len(Request.Form("txtNewIronMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Iron','" &Session("user_id")& "','" &Session("user_id")& "' "
					
					If Len(Request.Form("txtNewIronStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewIronStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If


					If Len(Request.Form("txtNewIronStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewIronStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewIronMedication"))&"' "

					
					If Len(Request.Form("txtNewIronDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewIronDose"))&"' "
					End If

					If Len(Request.Form("txtNewIronRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewIronRoute"))&"' "
					End If

					If Len(Request.Form("txtNewIronComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewIronComment"))&"' "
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
				
				

				If Len(Request.Form("txtNewDiureticMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Diuretic','" &Session("user_id")& "','" &Session("user_id")& "' "
					
					If Len(Request.Form("txtNewDiureticStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If


					If Len(Request.Form("txtNewDiureticStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticMedication"))&"' "

					
					If Len(Request.Form("txtNewDiureticDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticDose"))&"' "
					End If

					If Len(Request.Form("txtNewDiureticRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticRoute"))&"' "
					End If

					If Len(Request.Form("txtNewDiureticComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticComment"))&"' "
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
				If Len(Request.Form("txtNewAdreMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID,Category , Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Central Alpha Agonist','" &Session("user_id")& "','" &Session("user_id")& "' "

					If Len(Request.Form("txtNewAdreStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAdreStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If
					
					If Len(Request.Form("txtNewAdreStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAdreStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAdreMedication"))&"' "

					If Len(Request.Form("txtNewAdreDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAdreDose"))&"' "
					End If

					If Len(Request.Form("txtNewAdreRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAdreRoute"))&"' "
					End If

					If Len(Request.Form("txtNewAdreComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAdreComment"))&"' "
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
				
				If Len(Request.Form("txtNewAlphaMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID,Category , Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Alpha Blocker','" &Session("user_id")& "','" &Session("user_id")& "' "

					If Len(Request.Form("txtNewAlphaStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAlphaStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If
					
					If Len(Request.Form("txtNewAlphaStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAlphaStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAlphaMedication"))&"' "

					If Len(Request.Form("txtNewAlphaDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAlphaDose"))&"' "
					End If

					If Len(Request.Form("txtNewAlphaRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAlphaRoute"))&"' "
					End If

					If Len(Request.Form("txtNewAlphaComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAlphaComment"))&"' "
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
				If Len(Request.Form("txtNewBetaMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID,Category , Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Beta Blocker','" &Session("user_id")& "','" &Session("user_id")& "' "

					If Len(Request.Form("txtNewBetaStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewBetaStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If
					
					If Len(Request.Form("txtNewBetaStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewBetaStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewBetaMedication"))&"' "

					If Len(Request.Form("txtNewBetaDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewBetaDose"))&"' "
					End If

					If Len(Request.Form("txtNewBetaRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewBetaRoute"))&"' "
					End If

					If Len(Request.Form("txtNewBetaComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewBetaComment"))&"' "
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
				If Len(Request.Form("txtNewAlphaBetaMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID,Category , Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Alpha and Beta Blocker','" &Session("user_id")& "','" &Session("user_id")& "' "

					If Len(Request.Form("txtNewAlphaBetaStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAlphaBetaStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If
					
					If Len(Request.Form("txtNewAlphaBetaStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAlphaBetaStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAlphaBetaMedication"))&"' "

					If Len(Request.Form("txtNewAlphaBetaDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAlphaBetaDose"))&"' "
					End If

					If Len(Request.Form("txtNewAlphaBetaRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAlphaBetaRoute"))&"' "
					End If

					If Len(Request.Form("txtNewAlphaBetaComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAlphaBetaComment"))&"' "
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
				If Len(Request.Form("txtNewVasoMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID,Category , Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Direct Vasodilator','" &Session("user_id")& "','" &Session("user_id")& "' "

					If Len(Request.Form("txtNewVasoStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVasoStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If
					
					If Len(Request.Form("txtNewVasoStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVasoStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVasoMedication"))&"' "

					If Len(Request.Form("txtNewVasoDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVasoDose"))&"' "
					End If

					If Len(Request.Form("txtNewVasoRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVasoRoute"))&"' "
					End If

					If Len(Request.Form("txtNewVasoComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVasoComment"))&"' "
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
			If Len(Request.Form("txtNewCalciumMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID,Category , Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Calcium Channel Blocker','" &Session("user_id")& "','" &Session("user_id")& "' "

					If Len(Request.Form("txtNewCalciumStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCalciumStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If
					
					If Len(Request.Form("txtNewCalciumStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCalciumStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCalciumMedication"))&"' "

					If Len(Request.Form("txtNewCalciumDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCalciumDose"))&"' "
					End If

					If Len(Request.Form("txtNewCalciumRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCalciumRoute"))&"' "
					End If

					If Len(Request.Form("txtNewCalciumComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCalciumComment"))&"' "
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

				If Len(Request.Form("txtNewAngioMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'ACEI' ,'" &Session("user_id")& "','" &Session("user_id")& "' "

					If Len(Request.Form("txtNewAngioStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAngioStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If
					
					If Len(Request.Form("txtNewAngioStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAngioStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAngioMedication"))&"' "

					If Len(Request.Form("txtNewAngioDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAngioDose"))&"' "
					End If

					If Len(Request.Form("txtNewAngioRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAngioRoute"))&"' "
					End If

					If Len(Request.Form("txtNewAngioComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAngioComment"))&"' "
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
				If Len(Request.Form("txtNewAngioIIMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Angiotensin II-Receptor Blocker','" &Session("user_id")& "','" &Session("user_id")& "' "

					If Len(Request.Form("txtNewAngioIIStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAngioIIStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If
					
					If Len(Request.Form("txtNewAngioIIStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAngioIIStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAngioIIMedication"))&"' "

					If Len(Request.Form("txtNewAngioIIDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAngioIIDose"))&"' "
					End If

					If Len(Request.Form("txtNewAngioIIRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAngioIIRoute"))&"' "
					End If

					If Len(Request.Form("txtNewAngioIIComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAngioIIComment"))&"' "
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
				If Len(Request.Form("txtNewReninMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Renin Inhibitor','" &Session("user_id")& "','" &Session("user_id")& "' "

					If Len(Request.Form("txtNewReninStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewReninStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If
					
					If Len(Request.Form("txtNewReninStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewReninStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewReninMedication"))&"' "

					If Len(Request.Form("txtNewReninDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewReninDose"))&"' "
					End If

					If Len(Request.Form("txtNewReninRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewReninRoute"))&"' "
					End If

					If Len(Request.Form("txtNewReninComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewReninComment"))&"' "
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
				If Len(Request.Form("txtNewCalcimMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Calcimimetic','" &Session("user_id")& "','" &Session("user_id")& "' "

					If Len(Request.Form("txtNewCalcimStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCalcimStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If
					
					If Len(Request.Form("txtNewCalcimStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCalcimStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCalcimMedication"))&"' "

					If Len(Request.Form("txtNewCalcimDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCalcimDose"))&"' "
					End If

					If Len(Request.Form("txtNewCalcimRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCalcimRoute"))&"' "
					End If

					If Len(Request.Form("txtNewCalcimComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCalcimComment"))&"' "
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
				If Len(Request.Form("txtNewCombinMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Combination drug','" &Session("user_id")& "','" &Session("user_id")& "' "

					If Len(Request.Form("txtNewCombinStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCombinStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If
					
					If Len(Request.Form("txtNewCombinStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCombinStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCombinMedication"))&"' "

					If Len(Request.Form("txtNewCombinDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCombinDose"))&"' "
					End If

					If Len(Request.Form("txtNewCombinRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCombinRoute"))&"' "
					End If

					If Len(Request.Form("txtNewCombinComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCombinComment"))&"' "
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
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'OtherRenal' ,'" &Session("user_id")& "','" &Session("user_id")& "'"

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
				If Len(Request.Form("txtNewOtherPrescribedMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'OtherPrescribedRenal' ,'" &Session("user_id")& "','" &Session("user_id")& "'"

					If Len(Request.Form("txtNewOtherPrescribedStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherPrescribedStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If
					
					If Len(Request.Form("txtNewOtherPrescribedStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherPrescribedStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherPrescribedMedication"))&"' "

					If Len(Request.Form("txtNewOtherPrescribedDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherPrescribedDose"))&"' "
					End If

					If Len(Request.Form("txtNewOtherPrescribedRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherPrescribedRoute"))&"' "
					End If

					If Len(Request.Form("txtNewOtherPrescribedComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherPrescribedComment"))&"' "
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
							<td align="center" width="20%" bgcolor="#dbdbdb">Dose-Frequency</td>
							<td align="center" width="10%" bgcolor="#dbdbdb">Route</td>
							<td align="center" width="16%" bgcolor="#dbdbdb">Comment</td>
						</tr>
						<%
						
						 Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='ESA'and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
						<tr><td colspan="5"><font face="Arial Black">ESA</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='ESA' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewESAStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewESAStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewESAMedication>
											<Option value="">
							<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select>
										</td>
							<td align="center"><input type=text name="txtNewESADose" size=15 maxlength=50></td>
							<td align="center"><input type=text name="txtNewESARoute" value="Oral" size=15></td>
											
							<td align="center"><textarea rows=2 cols=18 name="txtNewESAComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text107"></td>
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
							<td align="center"><Select name="txtMedication<%=objRS1("MedID")%>" >
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text108"></td>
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
						objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='PO4 Binders'and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
						<tr><td colspan="5"><font face="Arial Black">PO4 Binders</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='PO4 Binders' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewPO4BindersStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewPO4BindersStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewPO4BindersMedication>
											<Option value="">
							<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select>
										</td>
							<td align="center"><input type=text name="txtNewPO4BindersDose" size=15 maxlength=50></td>
							<td align="center"><input type=text name="txtNewPO4BindersRoute" value="Oral" size=15></td>
											
							<td align="center"><textarea rows=2 cols=18 name="txtNewPO4BindersComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text109"></td>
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
							<td align="center"><Select name="txtMedication<%=objRS1("MedID")%>" >
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text110"></td>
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
						objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Vitamin/Mineral' and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
						<tr><td colspan="5"><font face="Arial Black">Vitamin/Mineral</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Vitamin/Mineral' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewVitaminStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewVitaminStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewVitaminMedication>
											<Option value="">
							<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select>
										</td>
							<td align="center"><input type=text name="txtNewVitaminDose" size=15 maxlength=50></td>
							<td align="center"><input type=text name="txtNewVitaminRoute" value="Oral" size=15></td>
											
							<td align="center"><textarea rows=2 cols=18 name="txtNewVitaminComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text111"></td>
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
							<td align="center"><Select name="txtMedication<%=objRS1("MedID")%>" >
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text112"></td>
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
						objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Vitamin D'and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
						<tr><td colspan="5"><font face="Arial Black">Vitamin D</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Vitamin D' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewVitaminDStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewVitaminDStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewVitaminDMedication>
											<Option value="">
							<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select>
										</td>
							<td align="center"><input type=text name="txtNewVitaminDDose" size=15 maxlength=50></td>
							<td align="center"><input type=text name="txtNewVitaminDRoute" value="Oral" size=15></td>
											
							<td align="center"><textarea rows=2 cols=18 name="txtNewVitaminDComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text113"></td>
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
							<td align="center"><Select name="txtMedication<%=objRS1("MedID")%>" >
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text114"></td>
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
						objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Iron'and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
						<tr><td colspan="5"><font face="Arial Black">Iron</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Iron' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewIronStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewIronStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewIronMedication>
											<Option value="">
							<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select>
										</td>
							<td align="center"><input type=text name="txtNewIronDose" size=15 maxlength=50></td>
							<td align="center"><input type=text name="txtNewIronRoute" value="Oral" size=15></td>
											
							<td align="center"><textarea rows=2 cols=18 name="txtNewIronComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text115"></td>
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
							<td align="center"><Select name="txtMedication<%=objRS1("MedID")%>" >
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text116"></td>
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
						objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Diuretic'and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
						<tr><td colspan="5"><font face="Arial Black">Diuretic</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Diuretic' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewDiureticStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewDiureticStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewDiureticMedication>
											<Option value="">
							<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select>
										</td>
							<td align="center"><input type=text name="txtNewDiureticDose" size=15 maxlength=50></td>
							<td align="center"><input type=text name="txtNewDiureticRoute" value="Oral" size=15></td>
											
							<td align="center"><textarea rows=2 cols=18 name="txtNewDiureticComment"></textarea></td>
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
							<td align="center"><Select name="txtMedication<%=objRS1("MedID")%>" >
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text30"></td>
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
					objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Central Alpha Agonist' and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="5"><font face="Arial Black">Central Alpha Agonist</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Central Alpha Agonist'  order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewAdreStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewAdreStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewAdreMedication>
											<Option value="">
							<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewAdreDose" size=15 maxlength=50></td>
							<td align="center"><input type=text name="txtNewAdreRoute" value="Oral" size=15 ></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewAdreComment"></textarea></td>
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
							<td align="center"><Select name="txtMedication<%=objRS1("MedID")%>" ID="Select2">
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ID="Text45"></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text46"></td>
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
					objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Alpha Blocker' and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="5"><font face="Arial Black">Alpha Blocker</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Alpha Blocker'  order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewAlphaStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text1"></td>
							<td><input type=text name=txtNewAlphaStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text2"></td>
							<td align="center"><Select name=txtNewAlphaMedication ID="Select1">
											<Option value="">
							<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewAlphaDose" size=15 maxlength=50 ID="Text3"></td>
							<td align="center"><input type=text name="txtNewAlphaRoute" value="Oral" size=15 ID="Text31"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewAlphaComment" ID="Textarea1"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text4"></td>
								<%End If%>
							<td align="center"><%=objRS1("Medication")%></td>
							<td align="center"><%=objRS1("Dose")%></td>
							<td align="center"><%=objRS1("Route")%></td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea2"><%=objRS1("Comment")%></textarea></td>
							<%End IF%>	
							<%Else%>
							<td ><input type=text name=txtStartDate<%=objRS1("MedID")%>  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text47"></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text48"></td>
							<td align="center"><Select name="txtMedication<%=objRS1("MedID")%>" ID="Select4">
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ID="Text49"></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text50"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea17"><%=objRS1("Comment")%></textarea></td>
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
					objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Beta Blocker' and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="5"><font face="Arial Black">Beta Blocker</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Beta Blocker'  order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewBetaStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text5"></td>
							<td><input type=text name=txtNewBetaStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text6"></td>
							<td align="center"><Select name=txtNewBetaMedication ID="Select3">
											<Option value="">
							<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewBetaDose" size=15 maxlength=50 ID="Text7"></td>
							<td align="center"><input type=text name="txtNewBetaRoute" value="Oral" size=15 ID="Text32"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewBetaComment" ID="Textarea3"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text8"></td>
								<%End If%>
							<td align="center"><%=objRS1("Medication")%></td>
							<td align="center"><%=objRS1("Dose")%></td>
							<td align="center"><%=objRS1("Route")%></td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea4"><%=objRS1("Comment")%></textarea></td>
							<%End IF%>	
							<%Else%>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%>  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text51"></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text52"></td>
							<td align="center"><Select name="txtMedication<%=objRS1("MedID")%>" ID="Select6">
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ID="Text53"></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text54"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea18"><%=objRS1("Comment")%></textarea></td>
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
					objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Alpha and Beta Blocker' and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="5"><font face="Arial Black">Alpha and Beta Blocker</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Alpha and Beta Blocker'  order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewAlphaBetaStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text9"></td>
							<td><input type=text name=txtNewAlphaBetaStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text10"></td>
							<td align="center"><Select name=txtNewAlphaBetaMedication ID="Select5">
											<Option value="">
							<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewAlphaBetaDose" size=15 maxlength=50 ID="Text11"></td>
							<td align="center"><input type=text name="txtNewAlphaBetaRoute" value="Oral" size=15 ID="Text33"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewAlphaBetaComment" ID="Textarea5"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text12"></td>
								<%End If%>
							<td align="center"><%=objRS1("Medication")%></td>
							<td align="center"><%=objRS1("Dose")%></td>
							<td align="center"><%=objRS1("Route")%></td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea6"><%=objRS1("Comment")%></textarea></td>
							<%End IF%>	
							<%Else%>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%>  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text55"></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text56"></td>
							<td align="center"><Select name="txtMedication<%=objRS1("MedID")%>" ID="Select8">
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ID="Text57"></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text58"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea19"><%=objRS1("Comment")%></textarea></td>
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
					objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Direct Vasodilator' and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="5"><font face="Arial Black">Direct Vasodilator</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Direct Vasodilator'  order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewVasoStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text13"></td>
							<td><input type=text name=txtNewVasoStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text14"></td>
							<td align="center"><Select name=txtNewVasoMedication ID="Select7">
											<Option value="">
							<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewVasoDose" size=15 maxlength=50 ID="Text15"></td>
							<td align="center"><input type=text name="txtNewVasoRoute" value="Oral" size=15 ID="Text34"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewVasoComment" ID="Textarea7"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text16"></td>
								<%End If%>
							<td align="center"><%=objRS1("Medication")%></td>
							<td align="center"><%=objRS1("Dose")%></td>
							<td align="center"><%=objRS1("Route")%></td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea8"><%=objRS1("Comment")%></textarea></td>
							<%End IF%>	
							<%Else%>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%>  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text59"></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text60"></td>
							<td align="center"><Select name="txtMedication<%=objRS1("MedID")%>" ID="Select10">
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ID="Text61"></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text62"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea20"><%=objRS1("Comment")%></textarea></td>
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
					objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Calcium Channel Blocker' and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="5"><font face="Arial Black">Calcium Channel Blocker</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Calcium Channel Blocker' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewCalciumStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewCalciumStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewCalciumMedication>
											<Option value="">
									<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewCalciumDose" size=15 maxlength=50></td>
							<td align="center"><input type=text name="txtNewCalciumRoute" value="Oral" size=15 ID="Text35"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewCalciumComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text63"></td>
								<%End If%>
							<td align="center"><%=objRS1("Medication")%></td>
							<td align="center"><%=objRS1("Dose")%></td>
							<td align="center"><%=objRS1("Route")%></td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea21"><%=objRS1("Comment")%></textarea></td>
							<%End IF%>	
							<%Else%>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%>  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text64"></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text65"></td>
							<td align="center"><Select name="txtMedication<%=objRS1("MedID")%>" ID="Select12">
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15 maxlength=50 ID="Text66"></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text67"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea22"><%=objRS1("Comment")%></textarea></td>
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
					objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='ACEI' and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="5"><font face="Arial Black">Angiotensin-Converting Enzyme Inhibitor</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='ACEI'  order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewAngioStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewAngioStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewAngioMedication>
											<Option value="">
								<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewAngioDose" size=15 maxlength=50></td>
							<td align="center"><input type=text name="txtNewAngioRoute" value="Oral" size=15 ID="Text36"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewAngioComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text68"></td>
								<%End If%>
							<td align="center"><%=objRS1("Medication")%></td>
							<td align="center"><%=objRS1("Dose")%></td>
							<td align="center"><%=objRS1("Route")%></td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea23"><%=objRS1("Comment")%></textarea></td>
							<%End IF%>	
							<%Else%>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%>  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text69"></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text70"></td>
							<td align="center"><Select name="txtMedication<%=objRS1("MedID")%>" ID="Select14">
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ID="Text71"></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text72"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea24"><%=objRS1("Comment")%></textarea></td>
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
					objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Angiotensin II-Receptor Blocker' and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="5"><font face="Arial Black">Angiotensin II-Receptor Blocker</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Angiotensin II-Receptor Blocker' order by med " , oConn, 1, 3%>

							<td><input type=text name=txtNewAngioIIStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewAngioIIStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewAngioIIMedication>
											<Option value="">
								<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewAngioIIDose" size=15 maxlength=50></td>
							<td align="center"><input type=text name="txtNewAngioIIRoute" value="Oral" size=15 ID="Text37"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewAngioIIComment"></textarea></td>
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
							<td align="center"><Select name="txtMedication<%=objRS1("MedID")%>" ID="Select15">
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ID="Text76"></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text77"></td>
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
					objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Renin Inhibitor' and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="5"><font face="Arial Black">Renin Inhibitor</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Renin Inhibitor' order by med " , oConn, 1, 3%>

							<td><input type=text name=txtNewReninStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text17"></td>
							<td><input type=text name=txtNewReninStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text18"></td>
							<td align="center"><Select name=txtNewReninMedication ID="Select9">
											<Option value="">
								<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewReninDose" size=15 maxlength=50 ID="Text19"></td>
							<td align="center"><input type=text name="txtNewReninRoute" value="Oral" size=15 ID="Text38"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewReninComment" ID="Textarea9"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text20"></td>
								<%End If%>
							<td align="center"><%=objRS1("Medication")%></td>
							<td align="center"><%=objRS1("Dose")%></td>
							<td align="center"><%=objRS1("Route")%></td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea10"><%=objRS1("Comment")%></textarea></td>
							<%End IF%>	
							<%Else%>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%>  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text78"></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text79"></td>
							<td align="center"><Select name="txtMedication<%=objRS1("MedID")%>" ID="Select16">
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ID="Text80"></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text81"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea27"><%=objRS1("Comment")%></textarea></td>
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
					objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Calcimimetic' and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="5"><font face="Arial Black">Calcimimetic</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Calcimimetic' order by med " , oConn, 1, 3%>

							<td><input type=text name=txtNewCalcimStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text21"></td>
							<td><input type=text name=txtNewCalcimStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text22"></td>
							<td align="center"><Select name=txtNewCalcimMedication ID="Select11">
											<Option value="">
								<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewCalcimDose" size=15 maxlength=50 ID="Text23"></td>
							<td align="center"><input type=text name="txtNewCalcimRoute" value="Oral" size=15 ID="Text39"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewCalcimComment" ID="Textarea11"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text24"></td>
								<%End If%>
							<td align="center"><%=objRS1("Medication")%></td>
							<td align="center"><%=objRS1("Dose")%></td>
							<td align="center"><%=objRS1("Route")%></td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea12"><%=objRS1("Comment")%></textarea></td>
							<%End IF%>	
							<%Else%>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%>  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text82"></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text83"></td>
							<td align="center"><Select name="txtMedication<%=objRS1("MedID")%>" ID="Select17">
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ID="Text84"></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text85"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea28"><%=objRS1("Comment")%></textarea></td>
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
					objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Combination drug' and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="5"><font face="Arial Black">Combination drug</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Combination drug' order by med " , oConn, 1, 3%>

							<td><input type=text name=txtNewCombinStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text25"></td>
							<td><input type=text name=txtNewCombinStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text26"></td>
							<td align="center"><Select name=txtNewCombinMedication ID="Select13">
											<Option value="">
								<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewCombinDose" size=15 maxlength=50 ID="Text27"></td>
							<td align="center"><input type=text name="txtNewCombinRoute" value="Oral" size=15 ID="Text40"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewCombinComment" ID="Textarea13"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text28"></td>
								<%End If%>
							<td align="center"><%=objRS1("Medication")%></td>
							<td align="center"><%=objRS1("Dose")%></td>
							<td align="center"><%=objRS1("Route")%></td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea14"><%=objRS1("Comment")%></textarea></td>
							<%End IF%>	
							<%Else%>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%>  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text86"></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text87"></td>
							<td align="center"><Select name="txtMedication<%=objRS1("MedID")%>" ID="Select18">
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ID="Text88"></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text89"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea29"><%=objRS1("Comment")%></textarea></td>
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
					objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category in ('OtherPrescribedRenal','OtherPrescribedHTN') and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="5"><font face="Arial Black">Other Prescribed</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewOtherPrescribedStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewOtherPrescribedStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><input type=text name="txtNewOtherPrescribedMedication" size=15>
											</td>
							<td align="center"><input type=text name="txtNewOtherPrescribedDose" size=15 maxlength=50></td>
							<td align="center"><input type=text name="txtNewOtherPrescribedRoute" value="Oral" size=15 ID="Text41"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewOtherPrescribedComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<%If objRS1("StartDate")<"9/9/9999" then%>
							<td><%=objRS1("StartDate")%></td>
								<%If Len(objRS1("StopDate"))>0 then%>
								<td><%=objRS1("StopDate")%></td>
								<%Else%>
								<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text90"></td>
								<%End If%>
							<td align="center"><%=objRS1("Medication")%></td>
							<td align="center"><%=objRS1("Dose")%></td>
							<td align="center"><%=objRS1("Route")%></td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea30"><%=objRS1("Comment")%></textarea></td>
							<%End IF%>	
							<%Else%>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%>  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text91"></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text92"></td>
							<td align="center"><input type=text name=txtMedication<%=objRS1("MedID")%> value="<%=objRS1("Medication")%>" size=15  maxlength=150 ID="Text95"></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ID="Text93"></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text94"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea31"><%=objRS1("Comment")%></textarea></td>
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
					objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category in ('OtherRenal','OtherHTN') and ( (StartDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="5"><font face="Arial Black">Other Over-the-counter</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewOtherStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text96"></td>
							<td><input type=text name=txtNewOtherStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text97"></td>
							<td align="center"><input type=text name="txtNewOtherMedication" size=15 ID="Text98">
											</td>
							<td align="center"><input type=text name="txtNewOtherDose" size=15 maxlength=50 ID="Text99"></td>
							<td align="center"><input type=text name="txtNewOtherRoute" value="Oral" size=15 ID="Text100"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewOtherComment" ></textarea></td>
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
							<td align="center"><input type=text name=txtMedication<%=objRS1("MedID")%> value="<%=objRS1("Medication")%>" size=15  maxlength=150 ID="Text104"></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ID="Text105"></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text106"></td>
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
					Set objRS1 = Nothing%>
						<tr>
							<td width="12%" bgcolor="#dbdbdb">Start Date <font color="Red">*</font></td>
							<td align="center" width="12%" bgcolor="#dbdbdb">Stop Date</td>
							<td align="center" width="30%" bgcolor="#dbdbdb">Medication <font color="Red">*</font></td>
							<td align="center" width="20%" bgcolor="#dbdbdb">Dose</td>
							<td align="center" width="10%" bgcolor="#dbdbdb">Route</td>
							<td align="center" width="16%" bgcolor="#dbdbdb">Comment</td>
						</tr>

					</table>
					<br>

				<%'Verify user access rights
					
					%>


					<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset"></form>

					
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

