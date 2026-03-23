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


					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRSmax
					Dim MindRS1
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
					Dim MindRS
					Dim conn_tatyana

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set conn_tatyana = Server.CreateObject("ADODB.Connection")
					conn_tatyana.Open Session("conn_mind")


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
				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")



' *******************************************************************************************************
' * Step1: Display the Serology data of a selected recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" Then

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " HIVScreening = '" & Cstr(Request.Form("txtHIVScreening")) & "'"
					If Len(Request.Form("txtSerologyDate"))=0 Then
						strSQL = strSQL & ", SerologyDate = Null"
					Else
						strSQL = strSQL & ", SerologyDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtSerologyDate")) & "'"
					End If
					strSQL = strSQL & ", LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", HIVConf = '"& Cstr(Request.Form("txtHIVConf")) & "'"
					strSQL = strSQL & ", CMVAb = '"& Cstr(Request.Form("txtCMVAb")) & "'"
					strSQL = strSQL & ", CMVIgG = '"& Cstr(Request.Form("txtCMVIgG")) & "'"
					strSQL = strSQL & ", CMVIgM = '" &Cstr(Request.Form("txtCMVIgM")) & "' "
					strSQL = strSQL & ", CMVDNA = '" &Cstr(Request.Form("txtCMVDNA")) & "'"
					strSQL = strSQL & ", HBcAb = '" &Cstr(Request.Form("txtHBcAb")) & "'"
					strSQL = strSQL & ", HBsAg = '" &Cstr(Request.Form("txtHBsAg")) & "'"
					strSQL = strSQL & ", HBsAb = '" &Cstr(Request.Form("txtHBsAb")) & "'"
					strSQL = strSQL & ", HBeAg = '" &Cstr(Request.Form("txtHBeAg")) & "'"
					strSQL = strSQL & ", HBVDNA = '" &Cstr(Request.Form("txtHBVDNA")) & "'"
					strSQL = strSQL & ", HCAb = '" &Cstr(Request.Form("txtHCAb")) & "'"
					strSQL = strSQL & ", HCRIBA = '" &Cstr(Request.Form("txtHCRIBA")) & "'"
					strSQL = strSQL & ", HCVRNA = '" &Cstr(Request.Form("txtHCVRNA")) & "'"
					strSQL = strSQL & ", HDdAb = '" &Cstr(Request.Form("txtHDdAb")) & "'"
					strSQL = strSQL & ", EBVIgG = '" &Cstr(Request.Form("txtEBVIgG")) & "'"
					strSQL = strSQL & ", EBVIgM = '" &Cstr(Request.Form("txtEBVIgM")) & "'"
					strSQL = strSQL & ", EBVDNA = '" &Cstr(Request.Form("txtEBVDNA")) & "'"
					strSQL = strSQL & ", HSV1 = '" &Cstr(Request.Form("txtHSV1")) & "'"
					strSQL = strSQL & ", HSV2 = '" &Cstr(Request.Form("txtHSV2")) & "'"
					strSQL = strSQL & ", RPR = '" &Cstr(Request.Form("txtRPR")) & "'"
					strSQL = strSQL & ", VZV = '" &Cstr(Request.Form("txtVZV")) & "'"
					strSQL = strSQL & ", Rubella = '" &Cstr(Request.Form("txtRubella")) & "'"
					strSQL = strSQL & ", HAV = '" &Cstr(Request.Form("txtHAV")) & "'"
					strSQL = strSQL & ", HBPCR = '" &Cstr(Request.Form("txtHBPCR")) & "'"
					strSQL = strSQL & ", HBaT = '" &Cstr(Request.Form("txtHBaT")) & "'"
					strSQL = strSQL & ", HIVDisease = '"& Cstr(Request.Form("txtHIVDisease")) & "'"
					strSQL = strSQL & ", CMVDisease = '"& Cstr(Request.Form("txtCMVDisease")) & "'"
					strSQL = strSQL & ", CMVCulture = '"& Cstr(Request.Form("txtCMVCulture")) & "'"
					strSQL = strSQL & ", HBVDisease = '"& Cstr(Request.Form("txtHBVDisease")) & "'"
					strSQL = strSQL & ", HBVLHistology = '"& Cstr(Request.Form("txtHBVLHistology")) & "'"
					strSQL = strSQL & ", HCVLHistology = '"& Cstr(Request.Form("txtHCVLHistology")) & "'"
					strSQL = strSQL & ", HCVDisease = '"& Cstr(Request.Form("txtHCVDisease")) & "'"
					strSQL = strSQL & ", EBVDisease = '"& Cstr(Request.Form("txtEBVDisease")) & "'"
					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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

				If Request.Form("Action") = "AddPositive" Then
					Set objRS4 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					If Len(Request.QueryString("Date"))=0 Then
					strSQL = "Select * from qPositiveSerology Where (PatientID = " & Request.QueryString("ID") &")"
					Else
					strSQL = "Select * from qPositiveSerology Where (PatientID = " & Request.QueryString("ID") &") AND (SerologyDate < '" & Request.QueryString("Date") &"') "
					End If
					'Open the recordset getting the patient details
					objRS4.Open strSQL, oConn, 1, 3
					If objRS4.EOF Then
					Else
					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					If objRS4("HIVScreening")="Positive" Then
					strSQL = strSQL & " HIVScreening = '" & Cstr(objRS4("HIVScreening")) & "'"
					End If
					strSQL = strSQL & ", LastChange = '"& Cstr(Date) & "'"
					If objRS4("HIVConf")="Positive" Then
					strSQL = strSQL & ", HIVConf = '"& Cstr(objRS4("HIVConf")) & "'"
					End If
					If objRS4("CMVIgG")="Positive" Then
					strSQL = strSQL & ", CMVIgG = '"& Cstr(objRS4("CMVIgG")) & "'"
					End If
					If objRS4("CMVAb")="Positive" Then
					strSQL = strSQL & ", CMVAb = '"& Cstr(objRS4("CMVAb")) & "'"
					End If
					If objRS4("CMVIgM")="Positive" Then
					strSQL = strSQL & ", CMVIgM = '" &Cstr(objRS4("CMVIgM")) & "' "
					End If
					If objRS4("CMVDNA")="Positive" Then
					strSQL = strSQL & ", CMVDNA = '" &Cstr(objRS4("CMVDNA")) & "'"
					End If
					If objRS4("HBcAb")="Positive" Then
					strSQL = strSQL & ", HBcAb = '" &Cstr(objRS4("HBcAb")) & "'"
					End If
					If objRS4("HBsAg")="Positive" Then
					strSQL = strSQL & ", HBsAg = '" &Cstr(objRS4("HBsAg")) & "'"
					End If
					If objRS4("HBsAb")="Positive" Then
					strSQL = strSQL & ", HBsAb = '" &Cstr(objRS4("HBsAb")) & "'"
					End If
					If objRS4("HBeAg")="Positive" Then
					strSQL = strSQL & ", HBeAg = '" &Cstr(objRS4("HBeAg")) & "'"
					End If
					If objRS4("HBVDNA")="Positive" Then
					strSQL = strSQL & ", HBVDNA = '" &Cstr(objRS4("HBVDNA")) & "'"
					End If
					If objRS4("HCAb")="Positive" Then
					strSQL = strSQL & ", HCAb = '" &Cstr(objRS4("HCAb")) & "'"
					End If
					If objRS4("HCRIBA")="Positive" Then
					strSQL = strSQL & ", HCRIBA = '" &Cstr(objRS4("HCRIBA")) & "'"
					End If
					If objRS4("HCVRNA")="Positive" Then
					strSQL = strSQL & ", HCVRNA = '" &Cstr(objRS4("HCVRNA")) & "'"
					End If
					If objRS4("HDdAb")="Positive" Then
					strSQL = strSQL & ", HDdAb = '" &Cstr(objRS4("HDdAb")) & "'"
					End If
					If objRS4("EBVIgG")="Positive" Then
					strSQL = strSQL & ", EBVIgG = '" &Cstr(objRS4("EBVIgG")) & "'"
					End If
					If objRS4("EBVIgM")="Positive" Then
					strSQL = strSQL & ", EBVIgM = '" &Cstr(objRS4("EBVIgM")) & "'"
					End If
					If objRS4("EBVDNA")="Positive" Then
					strSQL = strSQL & ", EBVDNA = '" &Cstr(objRS4("EBVDNA")) & "'"
					End If
					If objRS4("HSV1")="Positive" Then
					strSQL = strSQL & ", HSV1 = '" &Cstr(objRS4("HSV1")) & "'"
					End If
					If objRS4("HSV2")="Positive" Then
					strSQL = strSQL & ", HSV2 = '" &Cstr(objRS4("HSV2")) & "'"
					End If
					If objRS4("RPR")="Positive" Then
					strSQL = strSQL & ", RPR = '" &Cstr(objRS4("RPR")) & "'"
					End If
					If objRS4("VZV")="Positive" Then
					strSQL = strSQL & ", VZV = '" &Cstr(objRS4("VZV")) & "'"
					End If
					If objRS4("Rubella")="Positive" Then
					strSQL = strSQL & ", Rubella = '" &Cstr(objRS4("Rubella")) & "'"
					End If
					If objRS4("HAV")="Positive" Then
					strSQL = strSQL & ", HAV = '" &Cstr(objRS4("HAV")) & "'"
					End If


					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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

					objRS4.Close
					Set objRS4 = Nothing
				End If
				End If

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3


					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="serology.asp?Referral=<%=objRS("ReferralID")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Serology Date: <input type=text name=txtSerologyDate onBlur="validate_date(this,'Serology Date')" maxlength=10 size=11 value=<%=objRS("SerologyDate")%>></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>

					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td><Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="23%" align="center"><font face="Arial Black">HIV</font></td>
									<td width="32%" bgcolor="#dbdbdb">Clinical Disease</td>
									<td width="45%"><input type=radio name=txtHIVDisease value="Yes" <% If objRS("HIVDisease")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtHIVDisease value="No" <% If objRS("HIVDisease")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtHIVDisease value="Unk" <% If objRS("HIVDisease")="Unk" Then Response.Write "CHECKED"%>>Unk
								</td>

								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">Screening-Ab</td>
									<td><Select name=txtHIVScreening >
											<Option <% If objRS("HIVScreening")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HIVScreening")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HIVScreening")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HIVScreening")="UNK/Cannot Disclose" or objRS("HIVScreening")="Unknown" or objRS("HIVScreening")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("HIVScreening")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("HIVScreening")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								<tr></tr>

								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">Confirmation-RNA</td>
									<td><Select name=txtHIVConf >
											<Option <% If objRS("HIVConf")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HIVConf")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HIVConf")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HIVConf")="UNK/Cannot Disclose" or objRS("HIVConf")="Unknown" or objRS("HIVConf")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("HIVConf")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("HIVConf")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								<tr></tr>
								</Table>
							</td>
							<td><Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="22%" align="center"><font face="Arial Black">CMV</font></td>
									<td  width="32%" bgcolor="#dbdbdb">Clinical Disease</td>
									<td width="46%"><input type=radio name=txtCMVDisease value="Yes" <% If objRS("CMVDisease")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtCMVDisease value="No" <% If objRS("CMVDisease")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtCMVDisease value="Unk" <% If objRS("CMVDisease")="Unk" Then Response.Write "CHECKED"%>>Unk
								</td>

								</tr>
								<tr></tr>
								<tr>
									<td ></td>
									<td  bgcolor="#dbdbdb">Antibody</td>
									<td ><Select name=txtCMVAb >
											<Option <% If objRS("CMVAb")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CMVAb")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("CMVAb")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("CMVAb")="UNK/Cannot Disclose" or objRS("CMVAb")="Unknown" or objRS("CMVAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("CMVAb")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("CMVAb")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td ></td>
									<td  bgcolor="#dbdbdb"><font color="Purple">IgG</td>
									<td><Select name=txtCMVIgG >
											<Option <% If objRS("CMVIgG")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CMVIgG")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("CMVIgG")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("CMVIgG")="UNK/Cannot Disclose" or objRS("CMVIgG")="Unknown" or objRS("CMVIgG")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("CMVIgG")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("CMVIgG")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb"><font color="Purple">IgM</td>
									<td><Select name=txtCMVIgM >
											<Option <% If objRS("CMVIgM")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CMVIgM")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("CMVIgM")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("CMVIgM")="UNK/Cannot Disclose" or objRS("CMVIgM")="Unknown" or objRS("CMVIgM")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("CMVIgM")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("CMVIgM")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">DNA</td>
									<td><Select name=txtCMVDNA >
											<Option <% If objRS("CMVDNA")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CMVDNA")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("CMVDNA")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("CMVDNA")="UNK/Cannot Disclose" or objRS("CMVDNA")="Unknown" or objRS("CMVDNA")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("CMVDNA")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("CMVDNA")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">Culture</td>
									<td><Select name=txtCMVCulture >
											<Option <% If objRS("CMVCulture")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CMVCulture")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("CMVCulture")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("CMVCulture")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("CMVCulture")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("CMVCulture")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>

								</Table>

							</td>
						</tr>

						<tr>
						<td><Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="22%" align="center"><font face="Arial Black">HBV</font></td>
									<td width="32%" bgcolor="#dbdbdb">Clinical Disease</td>
									<td width="46%"><input type=radio name=txtHBVDisease value="Yes" <% If objRS("HBVDisease")="Yes" Then Response.Write "CHECKED"%>>Yes
									<input type=radio name=txtHBVDisease value="No" <% If objRS("HBVDisease")="No" Then Response.Write "CHECKED"%>>No
									<input type=radio name=txtHBVDisease value="Unk" <% If objRS("HBVDisease")="Unk" Then Response.Write "CHECKED"%>>Unk
									</td>

								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">Liver Histology</td>
									<td><Select name=txtHBVLHistology >
											<Option <% If objRS("HBVLHistology")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HBVLHistology")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HBVLHistology")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HBVLHistology")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("HBVLHistology")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("HBVLHistology")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>

								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb"><font color="Purple">Core Antibody</td>
									<td><Select name=txtHBcAb >
											<Option <% If objRS("HBcAb")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HBcAb")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HBcAb")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HBcAb")="UNK/Cannot Disclose" or objRS("HBcAb")="Unknown" or objRS("HBcAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("HBcAb")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("HBcAb")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								<tr></tr>

								<tr>
									<td></td>
									<td bgcolor="#dbdbdb"><font color="Purple">Surface Antigen</td>
									<td><Select name=txtHBsAg >
											<Option <% If objRS("HBsAg")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HBsAg")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HBsAg")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HBsAg")="UNK/Cannot Disclose" or objRS("HBsAg")="Unknown" or objRS("HBsAg")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("HBsAg")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("HBsAg")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">Surface Antibody</td>
									<td><Select name=txtHBsAb >
											<Option <% If objRS("HBsAb")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HBsAb")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HBsAb")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HBsAb")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("HBsAb")="UNK/Cannot Disclose" or objRS("HBsAb")="Unknown" or objRS("HBsAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("HBsAb")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("HBsAb")="Pedning" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">E Antigen</td>
									<td><Select name=txtHBeAg >
											<Option <% If objRS("HBeAg")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HBeAg")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HBeAg")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HBeAg")="UNK/Cannot Disclose" or objRS("HBeAg")="Unknown" or objRS("HBeAg")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("HBeAg")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("HBeAg")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">DNA</td>
									<td><Select name=txtHBVDNA >
											<Option <% If objRS("HBVDNA")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HBVDNA")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HBVDNA")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HBVDNA")="UNK/Cannot Disclose" or objRS("HBVDNA")="Unknown" or objRS("HBVDNA")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("HBVDNA")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("HBVDNA")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">PCR Quant</td>
									<td><input type=text name=txtHBPCR maxlength=50 size=10 value="<%=objRS("HBPCR")%>"></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">ab Titers</td>
									<td><input type=text name=txtHBaT maxlength=50 size=10 value="<%=objRS("HBaT")%>"></td>
								</tr>
								</Table>
							</td>
							<td><Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td align="center" width="22%"><font face="Arial Black">HCV</font></td>
									<td width="32%" bgcolor="#dbdbdb">Clinical Disease</td>
									<td width="46%"><input type=radio name=txtHCVDisease value="Yes" <% If objRS("HCVDisease")="Yes" Then Response.Write "CHECKED"%>>Yes
									<input type=radio name=txtHCVDisease value="No" <% If objRS("HCVDisease")="No" Then Response.Write "CHECKED"%>>No
									<input type=radio name=txtHCVDisease value="Unk" <% If objRS("HCVDisease")="Unk" Then Response.Write "CHECKED"%>>Unk
									</td>
								</tr>
								<tr></tr>

								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">Liver Histology</td>
									<td><Select name=txtHCVLHistology >
											<Option <% If objRS("HCVLHistology")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HCVLHistology")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HCVLHistology")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HCVLHistology")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("HCVLHistology")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("HCVLHistology")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb"><font color="Purple">Antibody</td>
									<td><Select name=txtHCAb >
											<Option <% If objRS("HCAb")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HCAb")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HCAb")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HCAb")="UNK/Cannot Disclose" or objRS("HCAb")="Unknown" or objRS("HCAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("HCAb")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("HCAb")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">RIBA</td>
									<td><Select name=txtHCRIBA >
											<Option <% If objRS("HCRIBA")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HCRIBA")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HCRIBA")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HCRIBA")="UNK/Cannot Disclose" or objRS("HCRIBA")="Unknown" or objRS("HCRIBA")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("HCRIBA")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("HCRIBA")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">HCV RNA</td>
									<td><Select name=txtHCVRNA >
											<Option <% If objRS("HCVRNA")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HCVRNA")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HCVRNA")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HCVRNA")="UNK/Cannot Disclose" or objRS("HCVRNA")="Unknown" or objRS("HCVRNA")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("HCVRNA")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("HCVRNA")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								<tr></tr>
								<tr></tr>
								</Table>

							</td>
						</tr>

						<tr>
							<td><Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="25%" align="center"><font face="Arial Black">HDV</font></td>
									<td width="45%" bgcolor="#dbdbdb">Delta Antibody</td>
									<td width="30%"><Select name=txtHDdAb >
											<Option <% If objRS("HDdAb")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HDdAb")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HDdAb")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HDdAb")="UNK/Cannot Disclose" or objRS("HDdAb")="Unknown" or objRS("HDdAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("HDdAb")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("HDdAb")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td  align="center"><font face="Arial Black">HAV</font></td>
									<td></td>
									<td><Select name=txtHAV >
											<Option <% If objRS("HAV")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HAV")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HAV")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HAV")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("HAV")="Cannot Disclose" Then Response.Write "Selected"%>>Cannot Disclose
											<Option <% If objRS("HAV")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("HAV")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								</Table>
							</td>
							<td><Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="22%" align="center"><font face="Arial Black">EBV</font></td>
									<td width="32%" bgcolor="#dbdbdb">Clinical Disease</td>
									<td width="46%"><input type=radio name=txtEBVDisease value="Yes" <% If objRS("EBVDisease")="Yes" Then Response.Write "CHECKED"%>>Yes
									<input type=radio name=txtEBVDisease value="No" <% If objRS("EBVDisease")="No" Then Response.Write "CHECKED"%>>No
									<input type=radio name=txtEBVDisease value="Unk" <% If objRS("EBVDisease")="Unk" Then Response.Write "CHECKED"%>>Unk
									</td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb"><font color="Purple">IgG</td>
									<td><Select name=txtEBVIgG >
											<Option <% If objRS("EBVIgG")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("EBVIgG")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("EBVIgG")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("EBVIgG")="UNK/Cannot Disclose" or objRS("EBVIgG")="Unknown" or objRS("EBVIgG")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("EBVIgG")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("EBVIgG")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								<tr></tr>

								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">IgM</td>
									<td><Select name=txtEBVIgM >
											<Option <% If objRS("EBVIgM")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("EBVIgM")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("EBVIgM")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("EBVIgM")="UNK/Cannot Disclose" or objRS("EBVIgM")="Cannot Disclose" or objRS("EBVIgM")="Unknown" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("EBVIgM")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("EBVIgM")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">DNA</td>
									<td><Select name=txtEBVDNA >
											<Option <% If objRS("EBVDNA")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("EBVDNA")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("EBVDNA")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("EBVDNA")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("EBVDNA")="UNK/Cannot Disclose" or objRS("EBVDNA")="Cannot Disclose" or objRS("EBVDNA")="Unknown" then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("EBVDNA")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("EBVDNA")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								</Table>
							</td>
						</tr>
						<tr>
							<td><Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="25%" align="center"><font face="Arial Black">HSV</font></td>
									<td width="45%" bgcolor="#dbdbdb">Type I</td>
									<td width="30%"><Select name=txtHSV1 >
											<Option <% If objRS("HSV1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HSV1")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HSV1")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HSV1")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("HSV1")="Cannot Disclose" Then Response.Write "Selected"%>>Cannot Disclose
											<Option <% If objRS("HSV1")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("HSV1")="Indeterminate" Then Response.Write "Selected"%>>Indeterminate
											<Option <% If objRS("HSV1")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td ></td>
									<td  bgcolor="#dbdbdb">Type II</td>
									<td ><Select name=txtHSV2 >
											<Option <% If objRS("HSV2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HSV2")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HSV2")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HSV2")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("HSV2")="Cannot Disclose" Then Response.Write "Selected"%>>Cannot Disclose
											<Option <% If objRS("HSV2")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("HSV2")="Indeterminate" Then Response.Write "Selected"%>>Indeterminate
											<Option <% If objRS("HSV2")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								</Table>
							</td>
							<td><Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="35%" align="center"><font face="Arial Black">RPR</font></td>
									<td width="65%"><Select name=txtRPR >
											<Option <% If objRS("RPR")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("RPR")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("RPR")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("RPR")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("RPR")="Cannot Disclose" Then Response.Write "Selected"%>>Cannot Disclose
											<Option <% If objRS("RPR")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("RPR")="Indeterminate" Then Response.Write "Selected"%>>Indeterminate
											<Option <% If objRS("RPR")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td  align="center"><font face="Arial Black">Varicella</font></td>
									<td><Select name=txtVZV >
											<Option <% If objRS("VZV")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("VZV")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("VZV")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("VZV")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("VZV")="Cannot Disclose" Then Response.Write "Selected"%>>Cannot Disclose
											<Option <% If objRS("VZV")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("VZV")="Indeterminate" Then Response.Write "Selected"%>>Indeterminate
											<Option <% If objRS("VZV")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td  align="center"><font face="Arial Black">Rubella</font></td>
									<td><Select name=txtRubella >
											<Option <% If objRS("Rubella")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Rubella")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("Rubella")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("Rubella")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("Rubella")="Cannot Disclose" Then Response.Write "Selected"%>>Cannot Disclose
											<Option <% If objRS("Rubella")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("Rubella")="Indeterminate" Then Response.Write "Selected"%>>Indeterminate
											<Option <% If objRS("Rubella")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								</tr>
								</Table>
							</td>
						</tr>
						</table>

					<%If FullAccess then%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr></tr>
						<tr>
							<td><input type=submit name=btnSubmit value="Save" ID="Submit1">
								<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset1"></form></td>

						</tr>
					</table>
		<%Else%>
			</form>
		<%End If%>

		<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing

' *******************************************************************************************************
' * Step2: Display the Serology data of a selected donor from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" Then

				If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					If Len(Request.Form("txtHBVNAT"))>0 Then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'NAT Testing','"&Cstr(Request.Form("txtHBVNATDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					End If


					'Start building the SQL string to update insurance table
					strSQL = "UPDATE DonorClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtSerologyDate"))=0 Then
						strSQL = strSQL & ", SerologyDate = Null"
					Else
						strSQL = strSQL & ", SerologyDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtSerologyDate")) & "'"
					End If
					strSQL = strSQL & ", HIVScreening = '" & Cstr(Request.Form("txtHIVScreening")) & "'"
					If Len(Request.Form("txtHIVScreeningDate"))=0 Then
						strSQL = strSQL & ", HIVScreeningDate = Null"
					Else
						strSQL = strSQL & ", HIVScreeningDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHIVScreeningDate")) & "'"
					End If
					strSQL = strSQL & ", HIVConf = '"& Cstr(Request.Form("txtHIVConf")) & "'"
					If Len(Request.Form("txtHIVConfDate"))=0 Then
						strSQL = strSQL & ", HIVConfDate = Null"
					Else
						strSQL = strSQL & ", HIVConfDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHIVConfDate")) & "'"
					End If
					strSQL = strSQL & ", HDV = '"& Cstr(Request.Form("txtHDV")) & "'"
					If Len(Request.Form("txtHDVDate"))=0 Then
						strSQL = strSQL & ", HDVDate = Null"
					Else
						strSQL = strSQL & ", HDVDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHDVDate")) & "'"
					End If
					strSQL = strSQL & ", CMVAb = '"& Cstr(Request.Form("txtCMVAb")) & "'"
					If Len(Request.Form("txtCMVAbDate"))=0 Then
						strSQL = strSQL & ", CMVAbDate = Null"
					Else
						strSQL = strSQL & ", CMVAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCMVAbDate")) & "'"
					End If
					strSQL = strSQL & ", CMVIgG = '"& Cstr(Request.Form("txtCMVIgG")) & "'"
					If Len(Request.Form("txtCMVIgGDate"))=0 Then
						strSQL = strSQL & ", CMVIgGDate = Null"
					Else
						strSQL = strSQL & ", CMVIgGDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCMVIgGDate")) & "'"
					End If
					strSQL = strSQL & ", CMVIgM = '" &Cstr(Request.Form("txtCMVIgM")) & "' "
					If Len(Request.Form("txtCMVIgMDate"))=0 Then
						strSQL = strSQL & ", CMVIgMDate = Null"
					Else
						strSQL = strSQL & ", CMVIgMDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCMVIgMDate")) & "'"
					End If
					strSQL = strSQL & ", HBcAb = '" &Cstr(Request.Form("txtHBcAb")) & "'"
					If Len(Request.Form("txtHBcAbDate"))=0 Then
						strSQL = strSQL & ", HBcAbDate = Null"
					Else
						strSQL = strSQL & ", HBcAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBcAbDate")) & "'"
					End If
					strSQL = strSQL & ", HBsAg = '" &Cstr(Request.Form("txtHBsAg")) & "'"
					If Len(Request.Form("txtHBsAgDate"))=0 Then
						strSQL = strSQL & ", HBsAgDate = Null"
					Else
						strSQL = strSQL & ", HBsAgDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBsAgDate")) & "'"
					End If
					strSQL = strSQL & ", HBsAb = '" &Cstr(Request.Form("txtHBsAb")) & "'"
					If Len(Request.Form("txtHBsAbDate"))=0 Then
						strSQL = strSQL & ", HBsAbDate = Null"
					Else
						strSQL = strSQL & ", HBsAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBsAbDate")) & "'"
					End If
					strSQL = strSQL & ", HBVDNA = '" &Cstr(Request.Form("txtHBVDNA")) & "'"
					If Len(Request.Form("txtHBVDNADate"))=0 Then
						strSQL = strSQL & ", HBVDNADate = Null"
					Else
						strSQL = strSQL & ", HBVDNADate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBVDNADate")) & "'"
					End If
					strSQL = strSQL & ", HCAb = '" &Cstr(Request.Form("txtHCAb")) & "'"
					If Len(Request.Form("txtHCAbDate"))=0 Then
						strSQL = strSQL & ", HCAbDate = Null"
					Else
						strSQL = strSQL & ", HCAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHCAbDate")) & "'"
					End If
					strSQL = strSQL & ", HCVRNA = '" &Cstr(Request.Form("txtHCVRNA")) & "'"
					If Len(Request.Form("txtHCVRNADate"))=0 Then
						strSQL = strSQL & ", HCVRNADate = Null"
					Else
						strSQL = strSQL & ", HCVRNADate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHCVRNADate")) & "'"
					End If
					strSQL = strSQL & ", EBVIgG = '" &Cstr(Request.Form("txtEBVIgG")) & "'"
					If Len(Request.Form("txtEBVIgGDate"))=0 Then
						strSQL = strSQL & ", EBVIgGDate = Null"
					Else
						strSQL = strSQL & ", EBVIgGDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtEBVIgGDate")) & "'"
					End If
					strSQL = strSQL & ", EBVIgM = '" &Cstr(Request.Form("txtEBVIgM")) & "'"
					If Len(Request.Form("txtEBVIgMDate"))=0 Then
						strSQL = strSQL & ", EBVIgMDate = Null"
					Else
						strSQL = strSQL & ", EBVIgMDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtEBVIgMDate")) & "'"
					End If
					strSQL = strSQL & ", EBVDNA = '" &Cstr(Request.Form("txtEBVDNA")) & "'"
					If Len(Request.Form("txtEBVDNADate"))=0 Then
						strSQL = strSQL & ", EBVDNADate = Null"
					Else
						strSQL = strSQL & ", EBVDNADate = '"
						strSQL = strSQL & Cstr(Request.Form("txtEBVDNADate")) & "'"
					End If
					strSQL = strSQL & ", HAV = '" &Cstr(Request.Form("txtHAV")) & "'"
					If Len(Request.Form("txtHAVDate"))=0 Then
						strSQL = strSQL & ", HAVDate = Null"
					Else
						strSQL = strSQL & ", HAVDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHAVDate")) & "'"
					End If
					strSQL = strSQL & ", HSV1 = '" &Cstr(Request.Form("txtHSV1")) & "'"
					If Len(Request.Form("txtHSV1Date"))=0 Then
						strSQL = strSQL & ", HSV1Date = Null"
					Else
						strSQL = strSQL & ", HSV1Date = '"
						strSQL = strSQL & Cstr(Request.Form("txtHSV1Date")) & "'"
					End If
					strSQL = strSQL & ", HSV2 = '" &Cstr(Request.Form("txtHSV2")) & "'"
					If Len(Request.Form("txtHSV2Date"))=0 Then
						strSQL = strSQL & ", HSV2Date = Null"
					Else
						strSQL = strSQL & ", HSV2Date = '"
						strSQL = strSQL & Cstr(Request.Form("txtHSV2Date")) & "'"
					End If
					strSQL = strSQL & ", VZV = '" &Cstr(Request.Form("txtVZV")) & "'"
					If Len(Request.Form("txtVZVDate"))=0 Then
						strSQL = strSQL & ", VZVDate = Null"
					Else
						strSQL = strSQL & ", VZVDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtVZVDate")) & "'"
					End If
					strSQL = strSQL & ", RPR = '" &Cstr(Request.Form("txtRPR")) & "'"
					If Len(Request.Form("txtRPRDate"))=0 Then
						strSQL = strSQL & ", RPRDate = Null"
					Else
						strSQL = strSQL & ", RPRDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtRPRDate")) & "'"
					End If
					strSQL = strSQL & ", HTLV = '" &Cstr(Request.Form("txtHTLV")) & "'"
					If Len(Request.Form("txtHTLVDate"))=0 Then
						strSQL = strSQL & ", HTLVDate = Null"
					Else
						strSQL = strSQL & ", HTLVDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHTLVDate")) & "'"
					End If
					strSQL = strSQL & ", HTLV2 = '" &Cstr(Request.Form("txtHTLV2")) & "'"
					If Len(Request.Form("txtHTLV2Date"))=0 Then
						strSQL = strSQL & ", HTLV2Date = Null"
					Else
						strSQL = strSQL & ", HTLV2Date = '"
						strSQL = strSQL & Cstr(Request.Form("txtHTLV2Date")) & "'"
					End If
					strSQL = strSQL & ", HTLV1 = '" &Cstr(Request.Form("txtHTLV1")) & "'"
					If Len(Request.Form("txtHTLV1Date"))=0 Then
						strSQL = strSQL & ", HTLV1Date = Null"
					Else
						strSQL = strSQL & ", HTLV1Date = '"
						strSQL = strSQL & Cstr(Request.Form("txtHTLV1Date")) & "'"
					End If
					strSQL = strSQL & ", HIVWBlot = '" &Cstr(Request.Form("txtHIVWBlot")) & "'"
					If Len(Request.Form("txtHIVWBlotDate"))=0 Then
						strSQL = strSQL & ", HIVWBlotDate = Null"
					Else
						strSQL = strSQL & ", HIVWBlotDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHIVWBlotDate")) & "'"
					End If
					strSQL = strSQL & ", SyphEIA = '" &Cstr(Request.Form("txtSyphEIA")) & "'"
					If Len(Request.Form("txtSyphEIADate"))=0 Then
						strSQL = strSQL & ", SyphEIADate = Null"
					Else
						strSQL = strSQL & ", SyphEIADate = '"
						strSQL = strSQL & Cstr(Request.Form("txtSyphEIADate")) & "'"
					End If
					If len(Request.Form("txtHIVNAT"))>0 then
					strSQL = strSQL & ", HIVNAT = '" &Cstr(Request.Form("txtHIVNAT")) & "'"
					End if
					If Len(Request.Form("txtHIVNATDate"))=0 Then
						strSQL = strSQL & ", HIVNATDate = Null"
					Else
						strSQL = strSQL & ", HIVNATDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHIVNATDate")) & "'"
					End If
					If len(Request.Form("txtHBVNAT"))>0 then
					strSQL = strSQL & ", HBVNAT = '" &Cstr(Request.Form("txtHBVNAT")) & "'"
					End If
					If Len(Request.Form("txtHBVNATDate"))=0 Then
						strSQL = strSQL & ", HBVNATDate = Null"
					Else
						strSQL = strSQL & ", HBVNATDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBVNATDate")) & "'"
					End If
					If len(Request.Form("txtHCVNAT"))>0 then
					strSQL = strSQL & ", HCVNAT = '" &Cstr(Request.Form("txtHCVNAT")) & "'"
					End If
					If Len(Request.Form("txtHCVNATDate"))=0 Then
						strSQL = strSQL & ", HCVNATDate = Null"
					Else
						strSQL = strSQL & ", HCVNATDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHCVNATDate")) & "'"
					End If

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID=" & Request.QueryString("Referral") &") "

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





					Set objCmd1 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = "qDonorPreTxClinical"
					objCmd1.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")
					objCmd1.Parameters.Append objParm

					Set objRS1 = objCmd1.Execute
					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="serology.asp?Referral=<%=objRS1("ReferralID")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
										<input type="hidden" name="Action" value="Update">
							</td>
							<td>Serology Date: <input type=text name=txtSerologyDate size=11 onBlur="validate_date(this,'Serology Date')" maxlength=10 value=<%=objRS1("SerologyDate")%>></td>
							<td><p>Organ: <font color="Red"><%=objRS1("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS1("ReferralDate")%></font>
							<input onclick = "window.print();" value="Print" type="button"/></p></td>
					</tr>
					</table>


					<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr>
						<%Set MindRS = Server.CreateObject("ADODB.Recordset")
						MindRS.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode in ('H12ER','HAGAB') and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
						%>
						<td>  <Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
								<tr>
									<td width="15%" align="center"><font face="Arial Black">HIV</font></td>
									<td width="15%"  bgcolor="#dbdbdb">HIV1&2 EIA</td>
									<td width="10%">

											<Select name=txtHIVScreening ID="Select4">
											<Option <% If objRS1("HIVScreening")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HIVScreening")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HIVScreening")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HIVScreening")="UNK/Cannot Disclose" or objRS1("HIVScreening")="Not Done" or objRS1("HIVScreening")="Pending" or objRS1("HIVScreening")="Unknown" or objRS1("HIVScreening")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
											</Select>

											</td>
									<td width="15%" ><input type=text name=txtHIVScreeningDate size=11 onBlur="validate_date(this,'HIVScreening Date')" maxlength=10 value=<%=objRS1("HIVScreeningDate")%>></td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i></td>
									<td width="30%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font></td>

								</tr>
							<%MindRS.Close
							Set MindRS = Nothing%>

							<%Set MindRS = Server.CreateObject("ADODB.Recordset")
						MindRS.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='H1WR' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
						%>
								<tr></tr>
								<tr>
									<td ></td>
									<td bgcolor="#dbdbdb">Western Blot</td>
									<td >
										<Select name=txtHIVWBlot ID="Select5">
											<Option <% If objRS1("HIVWBlot")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HIVWBlot")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HIVWBlot")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HIVWBlot")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td><input type=text name=txtHIVWBlotDate size=11 onBlur="validate_date(this,'HIVWBlot Date')" maxlength=10 value=<%=objRS1("HIVWBlotDate")%>></td>
									<td ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i></td>
									<td  ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font></td>
								</tr>

								<tr></tr>
								<tr>
									<td ></td>
									<td bgcolor="#dbdbdb">NAT</td>
									<td >
									<%If len(objRS1("HIVNAT"))>0 then%>
									<%=Left(objRS1("HIVNAT"),3)%>
									<%else %>
										<Select name=txtHIVNAT ID="Select1">
											<Option <% If objRS1("HIVNAT")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HIVNAT")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HIVNAT")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HIVNAT")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									<%end If%>
										</td>
									<td>

									<input type=text name=txtHIVNATDate size=11 onBlur="validate_date(this,'HIVNAT Date')" maxlength=10 value=<%=objRS1("HIVNATDate")%>>

									</td>
									<td  ></td>
									<td ><font size=-2></font></td>
								</tr>
								</Table>
							</td>
							</tr>
							<%MindRS.Close
							Set MindRS = Nothing%>
							<tr>
							<td>
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table7">

								<%Set MindRS = Server.CreateObject("ADODB.Recordset")
						MindRS.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='CMVRES' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
						%>
								<tr>
									<td width="15%"  align="center"><font face="Arial Black">CMV</font></td>
									<td width="15%"   bgcolor="#dbdbdb">Antibody</td>
									<td  width="10%">

										<Select name=txtCMVAb ID="Select6">
											<Option <% If objRS1("CMVAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("CMVAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("CMVAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("CMVAb")="UNK/Cannot Disclose" or objRS1("CMVAb")="Pending" or objRS1("CMVAb")="Not Done" or objRS1("CMVAb")="Unknown" or objRS1("CMVAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
											</Select>

										</td>
									<td width="15%"><input type=text name=txtCMVAbDate size=11 onBlur="validate_date(this,'CMVAb Date')" maxlength=10 value=<%=objRS1("CMVAbDate")%>></td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i></td>
									<td width="30%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font></td>
								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								<tr></tr>
								<tr>
								<%Set MindRS = Server.CreateObject("ADODB.Recordset")
						MindRS.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='CMVGR' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
						%>
									<td ></td>
									<td  bgcolor="#dbdbdb"><font color="Purple">IgG</td>
									<td>
										<Select name=txtCMVIgG ID="Select7">
											<Option <% If objRS1("CMVIgG")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("CMVIgG")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("CMVIgG")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("CMVIgG")="UNK/Cannot Disclose" or objRS1("CMVIgG")="Pending" or objRS1("CMVIgG")="Not Done" or objRS1("CMVIgG")="Unknown" or objRS1("CMVIgG")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtCMVIgGDate size=11 onBlur="validate_date(this,'CMVIgG Date')" maxlength=10 value=<%=objRS1("CMVIgGDate")%>></td>

									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i></td>
									<td width="30%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font></td>
								</tr>
								<tr></tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								<tr>
								<%Set MindRS = Server.CreateObject("ADODB.Recordset")
						MindRS.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='CMVMR' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
						%>
									<td></td>
									<td bgcolor="#dbdbdb"><font color="Purple">IgM</td>
									<td>
										<Select name=txtCMVIgM ID="Select8">
											<Option <% If objRS1("CMVIgM")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("CMVIgM")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("CMVIgM")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("CMVIgM")="UNK/Cannot Disclose" or objRS1("CMVIgM")="Pending" or objRS1("CMVIgM")="Not Done" or objRS1("CMVIgM")="Unknown" or objRS1("CMVIgM")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtCMVIgMDate size=11 onBlur="validate_date(this,'CMVIgM Date')" maxlength=10 value=<%=objRS1("CMVIgMDate")%>></td>

									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i></td>
									<td width="30%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font></td>
								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								</Table>
							</td>
							</tr>
							<tr>
							<td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table9">
									<tr>
									<%Set MindRS = Server.CreateObject("ADODB.Recordset")
									MindRS.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='HA' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
									%>
									<td width="15%" align="center"><font face="Arial Black">HAV</font></td>
									<td width="15%" bgcolor="#dbdbdb">Antibody</td>
									<td width="10%">

										<Select name=txtHAV ID="Select17">
											<Option <% If objRS1("HAV")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HAV")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HAV")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HAV")="Unknown" or objRS1("HAV")="Cannot Disclose" or objRS1("HAV")="Pending" or objRS1("HAV")="Not Done" Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtHAVDate size=11 onBlur="validate_date(this,'HAV Date')" maxlength=10 value=<%=objRS1("HAVDate")%>></td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i></td>
									<td width="30%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font></td>

								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								</Table>
							</td></tr>
							<tr>
							<td>
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table8">
								<%Set MindRS = Server.CreateObject("ADODB.Recordset")
									MindRS.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='BCAB' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
									%>
								<tr>
									<td width="15%" align="center"><font face="Arial Black">HBV</font></td>
									<td width="15%"  bgcolor="#dbdbdb"><font color="Purple">Core Antibody</td>
									<td width="10%">

										<Select name=txtHBcAb ID="Select9">
											<Option <% If objRS1("HBcAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HBcAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HBcAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HBcAb")="UNK/Cannot Disclose" or objRS1("HBcAb")="Pending" or objRS1("HBcAb")="Not Done" or objRS1("HBcAb")="Unknown" or objRS1("HBcAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK

											</Select>

										</td>
									<td width="15%"><input type=text name=txtHBcAbDate size=11 onBlur="validate_date(this,'HBcAb Date')" maxlength=10 value=<%=objRS1("HBcAbDate")%>></td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i></td>
									<td width="30%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font></td>

								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								<tr></tr>
								<%Set MindRS = Server.CreateObject("ADODB.Recordset")
									MindRS.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='HBAG' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
									%>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb"><font color="Purple">Surface Antigen</td>
									<td>

										<Select name=txtHBsAg ID="Select10">
											<Option <% If objRS1("HBsAg")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HBsAg")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HBsAg")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HBsAg")="UNK/Cannot Disclose" or objRS1("HBsAg")="Pending" or objRS1("HBsAg")="Not Done" or objRS1("HBsAg")="Unknown" or objRS1("HBsAg")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
											</Select>

										</td>
									<td width="15%"><input type=text name=txtHBsAgDate size=11 onBlur="validate_date(this,'HBsAg Date')" maxlength=10 value=<%=objRS1("HBsAgDate")%>></td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i></td>
									<td width="30%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font></td>

								</tr>
							<%MindRS.Close
							Set MindRS = Nothing%>

							<tr></tr>
							<%Set MindRS = Server.CreateObject("ADODB.Recordset")
									MindRS.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='BSAB' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
									%>
								<tr>
									<td align="center"></td>
									<td bgcolor="#dbdbdb">Surface Antibody</td>
									<td>

									<Select name=txtHBsAb ID="Select11">
											<Option <% If objRS1("HBsAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HBsAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HBsAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose"  <% If objRS1("HBsAb")="UNK/Cannot Disclose" or objRS1("HBsAb")="Pedning" or objRS1("HBsAb")="Not Done" or objRS1("HBsAb")="Unknown" or objRS1("HBsAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtHBsAbDate size=11 onBlur="validate_date(this,'HBsAb Date')" maxlength=10 value=<%=objRS1("HBsAbDate")%>></td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i></td>
									<td width="30%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font></td>

								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								<tr></tr>
								<tr>
									<td ></td>
									<td bgcolor="#dbdbdb">NAT</td>
									<td >
									<%if Len(objRS1("HBVNAT"))>0 then %>
									<%=Left(objRS1("HBVNAT"),3) %>
									<%else %>
										<Select name=txtHBVNAT ID="Select2">
											<Option <% If objRS1("HBVNAT")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HBVNAT")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HBVNAT")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HBVNAT")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									<%end if%>
										</td>

									<td width="15%"><input type=text name=txtHBVNATDate size=11 onBlur="validate_date(this,'HBVNAT Date')" maxlength=10 value=<%=objRS1("HBVNATDate")%>></td>

									<td width="15%" ></td>
									<td width="30%" ><font size=-2></font></td>
								</tr>
								</Table>
							</td>
							</tr>
							<tr>
							<td>
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table10">
								<tr>
								<%Set MindRS = Server.CreateObject("ADODB.Recordset")
									MindRS.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='HCABR' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
									%>
									<td align="center" width="15%"><font face="Arial Black">HCV</font></td>
									<td width="15%" bgcolor="#dbdbdb"><font color="Purple">Antibody</td>
									<td width="10%">

									<Select name=txtHCAb ID="Select13">
											<Option <% If objRS1("HCAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HCAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HCAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HCAb")="UNK/Cannot Disclose" or objRS1("HCAb")="Not Done" or objRS1("HCAb")="Pending"  or objRS1("HCAb")="Unknown" or objRS1("HCAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtHCAbDate size=11 onBlur="validate_date(this,'HCAb Date')" maxlength=10 value=<%=objRS1("HCAbDate")%>></td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i></td>
									<td width="30%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font></td>
								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								<tr></tr>
								<%Set MindRS = Server.CreateObject("ADODB.Recordset")
									MindRS.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='HCQNI' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
									%>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">HCV RNA</td>
									<td>

									<Select name=txtHCVRNA ID="Select14">
											<Option <% If objRS1("HCVRNA")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HCVRNA")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HCVRNA")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HCVRNA")="UNK/Cannot Disclose" or objRS1("HCVRNA")="Not Done" or objRS1("HCVRNA")="Pending" or objRS1("HCVRNA")="Unknown" or objRS1("HCVRNA")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtHCVRNADate size=11 onBlur="validate_date(this,'HCVRNA Date')" maxlength=10 value=<%=objRS1("HCVRNADate")%>></td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i></td>
									<td width="30%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font></td>
								</tr>
								<tr></tr>
								<tr>
									<td ></td>
									<td bgcolor="#dbdbdb">NAT</td>
									<td >
									<%If len(objRS1("HCVNAT"))>0 then %>
									<%= Left(objRS1("HCVNAT"),3)%>
									<%else %>
										<Select name=txtHCVNAT ID="Select3">
											<Option <% If objRS1("HCVNAT")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HCVNAT")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HCVNAT")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HCVNAT")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									<%end if %>
										</td>
									<td width="15%"><input type=text name=txtHCVNATDate size=11 onBlur="validate_date(this,'HCVNAT Date')" maxlength=10 value=<%=objRS1("HCVNATDate")%>></td>
									<td width="15%" ></td>
									<td width="30%" ><font size=-2></font></td>
								</tr>
								</Table>
							</td>
							</tr>
							<%MindRS.Close
							Set MindRS = Nothing%>
							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table12">
									<%Set MindRS = Server.CreateObject("ADODB.Recordset")
									MindRS.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='EBVIGG' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
									%>
								<tr>
									<td width="15%" align="center"><font face="Arial Black">EBV</font></td>
									<td width="15%" bgcolor="#dbdbdb"><font color="Purple">IgG</td>
									<td width="10%">

									<Select name=txtEBVIgG ID="Select15">
											<Option <% If objRS1("EBVIgG")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("EBVIgG")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("EBVIgG")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose"  <% If objRS1("EBVIgG")="UNK/Cannot Disclose" or objRS1("EBVIgG")="Pending" or objRS1("EBVIgG")="Not Done" or objRS1("EBVIgG")="Unknown" or objRS1("EBVIgG")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtEBVIgGDate size=11 onBlur="validate_date(this,'EBVIgG Date')" maxlength=10 value=<%=objRS1("EBVIgGDate")%>></td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i></td>
									<td width="30%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font></td>
								</tr>
								<tr></tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								<tr>
								<%Set MindRS = Server.CreateObject("ADODB.Recordset")
									MindRS.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='EBVIGM' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
									%>
									<td></td>
									<td bgcolor="#dbdbdb">IgM</td>
									<td>

									<Select name=txtEBVIgM ID="Select16">
											<Option <% If objRS1("EBVIgM")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("EBVIgM")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("EBVIgM")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose"  <% If objRS1("EBVIgM")="UNK/Cannot Disclose" or objRS1("EBVIgM")="Pending" or objRS1("EBVIgM")="Not Done" or objRS1("EBVIgM")="Cannot Disclose" or objRS1("EBVIgM")="Unknown" Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtEBVIgMDate size=11 onBlur="validate_date(this,'EBVIgM Date')" maxlength=10 value=<%=objRS1("EBVIgMDate")%>></td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i></td>
									<td width="30%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font></td>
								</tr>
								<tr></tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								<tr>
								<%Set MindRS = Server.CreateObject("ADODB.Recordset")
									MindRS.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='EBVNA' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
									%>
									<td></td>
									<td bgcolor="#dbdbdb">Nuclear Antibody</td>
									<td>

									<Select name=txtEBVDNA ID="Select18">
											<Option <% If objRS1("EBVDNA")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("EBVDNA")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("EBVDNA")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose"  <% If objRS1("EBVDNA")="UNK/Cannot Disclose" then response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtEBVDNADate size=11 onBlur="validate_date(this,'EBVDNA Date')" maxlength=10 value=<%=objRS1("EBVDNADate")%>></td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i></td>
									<td width="30%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font></td>
								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								</Table>
							</td></tr>
							<tr>
							<td>
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table13">
								<%Set MindRS = Server.CreateObject("ADODB.Recordset")
									MindRS.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='HSWBR' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
									%>
								<tr>
									<td width="15%" align="center"><font face="Arial Black">HSV</font></td>
									<td width="15%" bgcolor="#dbdbdb">Type I</td>
									<td width="10%">

									<Select name=txtHSV1 ID="Select19">
											<Option <% If objRS1("HSV1")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HSV1")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HSV1")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HSV1")="UNK/Cannot Disclose" or objRS1("HSV1")="Unknown" or objRS1("HSV1")="Pending" or objRS1("HSV1")="Indeterminate" or  objRS1("HSV1")="Not Done" or objRS1("HSV1")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtHSV1Date size=11 onBlur="validate_date(this,'HSV1 Date')" maxlength=10 value=<%=objRS1("HSV1Date")%>></td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i></td>
									<td width="30%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font></td>
								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								<tr></tr>
								<%Set MindRS = Server.CreateObject("ADODB.Recordset")
									MindRS.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='HSWBR' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
									%>
								<tr>
									<td ></td>
									<td  bgcolor="#dbdbdb">Type II</td>
									<td >

									<Select name=txtHSV2 ID="Select20">
											<Option <% If objRS1("HSV2")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HSV2")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HSV2")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HSV2")="UNK/Cannot Disclose" or objRS1("HSV2")="Unknown" or objRS1("HSV2")="Pending" or objRS1("HSV2")="Indeterminate" or objRS1("HSV2")="Not Done" or objRS1("HSV2")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtHSV2Date size=11 onBlur="validate_date(this,'HSV2 Date')" maxlength=10 value=<%=objRS1("HSV2Date")%>></td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i></td>
									<td width="30%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font></td>
								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>

								</Table>
							</td></tr>
							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table14">
									<%Set MindRS = Server.CreateObject("ADODB.Recordset")
									MindRS.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='RPR' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
									%>
								<tr>
									<td width="15%" align="center"><font face="Arial Black">Syphilis</font></td>
									<td width="15%" bgcolor="#dbdbdb">RPR</td>
									<td width="10%">

									<Select name=txtRPR ID="Select21">
											<Option <% If objRS1("RPR")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("RPR")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("RPR")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("RPR")="UNK/Cannot Disclose" or objRS1("RPR")="Unknown" or objRS1("RPR")="Pending" or objRS1("RPR")="Indeterminate" or objRS1("RPR")="Not Done" or objRS1("RPR")="Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtRPRDate size=11 onBlur="validate_date(this,'RPR Date')" maxlength=10 value=<%=objRS1("RPRDate")%>></td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i></td>
									<td width="30%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font></td>
								</tr>
								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
							<tr></tr>
								<%Set MindRS = Server.CreateObject("ADODB.Recordset")
									MindRS.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='SYPHGI' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
									%>
								<tr>
									<td width="15%" ></td></td>
									<td width="15%" bgcolor="#dbdbdb">Antibody EIA</td>
									<td width="10%">

									<Select name=txtSyphEIA ID="Select22">
											<Option <% If objRS1("SyphEIA")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("SyphEIA")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("SyphEIA")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("SyphEIA")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtSyphEIADate size=11 onBlur="validate_date(this,'SyphEIA Date')" maxlength=10 value=<%=objRS1("SyphEIADate")%>></td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i></td>
									<td width="30%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font></td>
								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>



								</tr>

								</table>
							</td></tr>
							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table15">
								<%Set MindRS = Server.CreateObject("ADODB.Recordset")
									MindRS.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='VZS' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
									%>
									<%Set MindRS1 = Server.CreateObject("ADODB.Recordset")
									MindRS1.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='IN15' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
									%>
									<tr>
									<td width="15%" align="center"><font face="Arial Black">Varicella</font></td>
									<td width="15%" bgcolor="#dbdbdb">VZV</td>
									<td width="10%">

									<Select name=txtVZV ID="Select23">
											<Option <% If objRS1("VZV")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("VZV")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("VZV")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("VZV")="UNK/Cannot Disclose" or objRS1("VZV")="Unknown" or objRS1("VZV")="Pending" or objRS1("VZV")="Indeterminate" or objRS1("VZV")="Not Done" or objRS1("VZV")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtVZVDate size=11 onBlur="validate_date(this,'VZV Date')" maxlength=10 value=<%=objRS1("VZVDate")%>></td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i></td>
									<td width="30%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%> <%If not MindRS1.EOF then response.Write ". "&MindRS1("lab_result_txt")%></i></font></td>
									</tr>
									<%MindRS.Close
							Set MindRS = Nothing%>
							<%MindRS1.Close
							Set MindRS1 = Nothing%>
								</table>
							</td></tr>


							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table17">
								<%Set MindRS = Server.CreateObject("ADODB.Recordset")
									MindRS.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='RHTLVC' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
									%>
									<tr>
									<td width="15%" align="center"><font face="Arial Black">HTLV</font></td>
									<td width="15%" bgcolor="#dbdbdb">Western Blot</td>
									<td width="10%">

									<Select name=txtHTLV ID="Select29">
											<Option <% If objRS1("HTLV")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HTLV")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HTLV")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HTLV")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtHTLVDate size=11 onBlur="validate_date(this,'HTLV Date')" maxlength=10 value=<%=objRS1("HTLVDate")%>></td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i></td>
									<td width="30%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font></td>
									</tr>
									<%MindRS.Close
							Set MindRS = Nothing%>
								</table>
							</td></tr>
							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
								<%Set MindRS = Server.CreateObject("ADODB.Recordset")
									MindRS.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode in ('RSLT10','RH12AR') and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
									%>
									<tr>
									<td width="15%" align="center"><font face="Arial Black"></font></td>
									<td width="15%" bgcolor="#dbdbdb">HTLV1</td>
									<td width="10%">

									<Select name=txtHTLV1 ID="Select12">
											<Option <% If objRS1("HTLV1")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HTLV1")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HTLV1")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HTLV1")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtHTLV1Date size=11 onBlur="validate_date(this,'HTLV1 Date')" maxlength=10 value=<%=objRS1("HTLV1Date")%>></td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i></td>
									<td width="30%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font></td>
									</tr>
									<%MindRS.Close
							Set MindRS = Nothing%>
								</table>
							</td></tr>
							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table3">

									<tr>
									<td width="15%" align="center"><font face="Arial Black"></font></td>
									<td width="15%" bgcolor="#dbdbdb">HTLV2</td>
									<td width="10%">

									<Select name=txtHTLV2 ID="Select24">
											<Option <% If objRS1("HTLV2")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HTLV2")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HTLV2")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HTLV2")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtHTLV2Date size=11 onBlur="validate_date(this,'HTLV2 Date')" maxlength=10 value=<%=objRS1("HTLV2Date")%>></td>
									<td width="15%" ></td>
									<td width="30%" ></td>
									</tr>

								</table>
							</td></tr>
						</table>



		<%If FullAccess then%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td><input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset"></form></td>

						</tr>
					</table>
		<%Else%>
			</form>
		<%End If%>

		<%			'Close and dereference database objects

					objRS1.Close
					Set objRS1 = Nothing
					Set objParm = Nothing
					Set objCmd1 = Nothing
		End If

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

