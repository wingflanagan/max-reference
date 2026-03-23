<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">

			<tr>

				<td valign="top" width="597">

	<SCRIPT LANGUAGE="JavaScript">
		function emptyvalidation(entered, alertbox)
				{
		// Emptyfield Validation by Henrik Petersen / NetKontoret
		// Explained at www.echoecho.com/jsforms.htm
		// Please do not remove this line and the two lines above.
		with (entered)
		{
		if (value==null || value=="")
		{if (alertbox!="") {alert(alertbox);} return false;}
		else {return true;}
		}
		}

		function formvalidation(thisform)
		{
		with (thisform)
		{
		if (emptyvalidation(txtRefDate,"The Referral Date is empty")==false) {txtRefDate.focus(); return false;};
		
		}
		}

		




<!-- Hide script from old browsers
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

					<%
					Dim strInsert
					Dim oConn
					dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim objParm1
					Dim objParm2
					Dim objRS2
					Dim objConn
					Dim objRS
					Dim objRS3
					Dim myMail
					Dim objRS4
					Dim objRS1
					Dim strSQL4
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objRSNurse
					Dim objCmd3
					Dim strValues
					Dim strSQL
					Dim strSQL2
					Dim strSQL3
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim maxnum2
					Dim MRN
					Function newstr(str)
		            newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
	                End Function
	                Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
	                'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")


If Request.Form("Action") = "Update" Then

                     'Set required variables
					adCmdText = 1
					
					'Start building the SQL string
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					
					strSQL = strSQL & "PatientStatus = '" &Cstr(Request.Form("txtPatientStatus")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where PatientID ="& Request.QueryString("ID")&" "

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strSQL
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					'Close and dereference database objects
					Set objCmd = Nothing

                   
					'Start building the SQL string
					strSQL = "UPDATE Workup SET "

					'Add the value to the SQL string
					strSQL = strSQL & "ReferralDate = '" &Cstr(Request.Form("txtRefDate")) & "' "
					
					strSQL = strSQL & ", Via = '" &Cstr(Request.Form("txtVia")) & "'"
										
					If Len(Request.Form("cboProviderID"))>0 Then
					 strSQL = strSQL & ", ProviderCalling = " &Cstr(Request.Form("cboProviderID")) & " "
					End If
										
					If Len(Request.Form("txtRefMDInitiated"))=0 Then
						strSQL = strSQL & ", RefMDInitiated = Null"
					Else strSQL = strSQL & ", RefMDInitiated = '" &Cstr(Request.Form("txtRefMDInitiated")) & "' "
					End If
					strSQL = strSQL & ", DirectRef = '" &Cstr(Request.Form("txtRefDirected"))&"' "
					strSQL = strSQL & ", SurgeonUPIN = '" &Cstr(Request.Form("cboUPIN")) & "'"
					strSQL = strSQL & ", ReferralReason = '" &Cstr(newstr(Request.Form("txtReason"))) & "'"
					strSQL = strSQL & ", Comments = '" &Cstr(newstr(Request.Form("txtComments"))) & "'"
					strSQL = strSQL & ", InsComments = '" &Cstr(newstr(Request.Form("txtInsComments"))) & "'"
                    strSQL = strSQL & ", ClassComment = '" &Cstr(newstr(Request.Form("txtClassComment"))) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where ReferralID ="& Request.QueryString("Referral")&" "

					
					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strSQL
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					'Close and dereference database objects
					Set objCmd = Nothing
					
					
					'Start building the SQL string
					strSQL = "UPDATE WorkupL SET "

					'Add the value to the SQL string
					strSQL = strSQL & " RegNote = '" &Cstr(newstr(Request.Form("txtRegNote"))) & "' "
					strSQL = strSQL & ", CTNote = '" &Cstr(newstr(Request.Form("txtCTNote"))) & "' "
					strSQL = strSQL & ", ChartNote = '" &Cstr(newstr(Request.Form("txtChartNote"))) & "' "
					strSQL = strSQL & ", BxReportNote = '" &Cstr(newstr(Request.Form("txtBxReportNote"))) & "' "
					strSQL = strSQL & ", PatientLetterNote = '" &Cstr(newstr(Request.Form("txtPatientLetterNote"))) & "' "
					
					If Len(Request.Form("txtCTDate"))=0 Then
						strSQL = strSQL & ", CTDate = Null"
					Else strSQL = strSQL & ", CTDate = '" &Cstr(Request.Form("txtCTDate")) & "' "
					End If
					
					If Len(Request.Form("txtChartDate"))=0 Then
						strSQL = strSQL & ", ChartDate = Null"
					Else strSQL = strSQL & ", ChartDate = '" &Cstr(Request.Form("txtChartDate")) & "' "
					End If
					
					If Len(Request.Form("txtRegDate"))=0 Then
						strSQL = strSQL & ", RegDate = Null"
					Else strSQL = strSQL & ", RegDate = '" &Cstr(Request.Form("txtRegDate")) & "' "
					End If
					
					If Len(Request.Form("txtBxReportDate"))=0 Then
						strSQL = strSQL & ", BxReportDate = Null"
					Else strSQL = strSQL & ", BxReportDate = '" &Cstr(Request.Form("txtBxReportDate")) & "' "
					End If
					
					If Len(Request.Form("txtClinicAppointDate"))=0 Then
						strSQL = strSQL & ", ClinicAppointDate = Null"
					Else strSQL = strSQL & ", ClinicAppointDate = '" &Cstr(Request.Form("txtClinicAppointDate")) & "' "
					End If
					
										
					'Set the Where clause
					strSQL = strSQL & " Where ReferralID ="& Request.QueryString("Referral")&" "

					
					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strSQL
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					'Close and dereference database objects
					Set objCmd = Nothing
					
					
					Set objRS2 =  Server.CreateObject("ADODB.Recordset")
					objRS2.Open "Select* from max_adm.LiverTumorBoard where (PatientID =" &Request.QueryString("ID")&") order by BoardDate desc", oConn, 1, 3
					
					Do While not objRS2.EOF
					
					'Start building the SQL string to update insurance table
						strSQL = "UPDATE max_adm.LiverTumorBoard SET "

						'Add the value to the SQL string
						strSQL = strSQL & " PatientID = '"& Cstr(Request.QueryString("ID"))&"'"
						strSQL = strSQL & ", Reason = '"& Cstr(newstr(Request.Form("txtReason"&objRS2("BoardID"))))&"'"
						strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS2("BoardID"))))&"'"
						
						If Len(Request.Form("txtBoardDate"&objRS2("BoardID")))=0 Then
							strSQL = strSQL & ", BoardDate = Null"
						Else
							strSQL = strSQL & ", BoardDate = '"& Cstr(Request.Form("txtBoardDate"&objRS2("BoardID")))&"'"
						End If
						

						'Set the Where clause
						strSQL = strSQL & " Where (BoardID =" & objRS2("BoardID")&") "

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
					objRS2.MoveNext
					Loop
					
					objRS2.Close
					Set objRS2 = Nothing	
					
					If  Len(Request.Form("txtNewBoardDate"))>0  then
					        'Start building the SQL string
					            strInsert = "Insert into max_adm.LiverTumorBoard (PatientID"
					            strValues = "Values ("&Request.QueryString("ID")

                                strInsert = strInsert & ", BoardDate"
					            strValues = strValues &", '"& Cstr(Request.Form("txtNewBoardDate")) & "'"					

					            strInsert = strInsert & ", Reason"
					            strValues = strValues &", '"& Cstr(newstr(Request.Form("txtNewReason"))) & "'"
            					
					            strInsert = strInsert & ", Comments"
					            strValues = strValues &", '"& Cstr(newstr(Request.Form("txtNewComments"))) & "'"
            					
					                            					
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
					
					
					
						
					
					Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL2 = "Select * from max_adm.qLookInitialLT Where ReferralID =" &Request.QueryString("Referral") &" "
					'Open the recordset getting the patient details
					objRS.Open strSQL2, oConn, 1, 3

ElseIf Request.Form("Action") = "AddReferral" Then

                'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LiverTumorPatient = 1"
					
					strSQL = strSQL & ", PatientStatus = '" &Cstr(Request.Form("txtPatientStatus")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where PatientID ="& Request.QueryString("ID")&" "

					
					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strSQL
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					'Close and dereference database objects
					Set objCmd = Nothing


					'Start building the SQL string
					strInsert = "Insert into Workup (PatientID, ReferralDate, Status, Organ"
					strValues = "Values ("& Request.QueryString("ID")&", '" &CStr(Request.Form("txtRefDate") )& "', 'In Workup','Liver'"

					strInsert = strInsert & ", LiverTumorOnly"
					strValues = strValues &", 1 "
					
					'Add the value if present
					If Len(Request.Form("txtVia"))>0 Then
					strInsert = strInsert & ", Via"
					strValues = strValues &", '"& Cstr(Request.Form("txtVia")) & "'"
					End If

					If Len(Request.Form("cboProviderID"))>0 Then
					strInsert = strInsert & ", ProviderCalling"
					strValues = strValues &", "& Cstr(Request.Form("cboProviderID")) & ""
					End If
					

					If Len(Request.Form("txtRefMDInitiated"))>0 Then
					strInsert = strInsert & ", RefMDInitiated "
					strValues = strValues &",  '" &Cstr(Request.Form("txtRefMDInitiated")) & "' "
					End If

										

					'Add the value if present
					If Len(Request.Form("txtRefDirected"))>0 Then
					strInsert = strInsert & ", DirectRef"
					strValues = strValues &", '"& Cstr(Request.Form("txtRefDirected")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("cboUPIN"))>0 Then
					strInsert = strInsert & ", SurgeonUPIN"
					strValues = strValues &", '"& Cstr(Request.Form("cboUPIN")) & "'"
					End If

					

                    strInsert = strInsert & ", ReferralReason"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtReason"))) & "'"
					
					strInsert = strInsert & ", Comments"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtComments"))) & "'"
					
					strInsert = strInsert & ", InsComments"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtInsComments"))) & "'"
					
					strInsert = strInsert & ", ClassComment"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtClassComment"))) & "'"
					

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					'Get autonumber field value of record just inserted
					strSQL="SELECT Max(ReferralID) AS maxnum FROM Workup"
					Set objRS3 = oConn.Execute(strSQL)
					maxnum2 = objRS3("maxnum").Value

					'Close and dereference database objects
					Set objCmd = Nothing
					
					
					
					'Start building the SQL string
					strInsert = "Insert into WorkupL (ReferralID"
					strValues = "Values ("&maxnum2

                    strInsert = strInsert & ", RegNote"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtRegNote"))) & "'"					

					strInsert = strInsert & ", PatientLetterNote"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtPatientLetterNote"))) & "'"
					
					strInsert = strInsert & ", CTNote"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtCTNote"))) & "'"
					
					If Len(Request.Form("txtCTDate"))>0 Then
					strInsert = strInsert & ", CTDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtCTDate")) & "'"
					End If
					
					strInsert = strInsert & ", ChartNote"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtChartNote"))) & "'"
					
					If Len(Request.Form("txtChartDate"))>0 Then
					strInsert = strInsert & ", ChartDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtChartDate")) & "'"
					End If
					
					
					strInsert = strInsert & ", BxReportNote"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtBxReportNote"))) & "'"
					
					If Len(Request.Form("txtBxReportDate"))>0 Then
					strInsert = strInsert & ", BxReportDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtBxReportDate")) & "'"
					End If
					
					If Len(Request.Form("txtClinicAppointDate"))>0 Then
					strInsert = strInsert & ", ClinicAppointDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtClinicAppointDate")) & "'"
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
					
					
					If  Len(Request.Form("txtNewBoardDate"))>0  then
					        'Start building the SQL string
					            strInsert = "Insert into max_adm.LiverTumorBoard (PatientID"
					            strValues = "Values ("&Request.QueryString("ID")

                                strInsert = strInsert & ", BoardDate"
					            strValues = strValues &", '"& Cstr(Request.Form("txtNewBoardDate")) & "'"					

					            strInsert = strInsert & ", Reason"
					            strValues = strValues &", '"& Cstr(newstr(Request.Form("txtNewReason"))) & "'"
            					
					            strInsert = strInsert & ", Comments"
					            strValues = strValues &", '"& Cstr(newstr(Request.Form("txtNewComments"))) & "'"
            					
					                            					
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
					
					
					Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL2 = "Select * from max_adm.qLookInitialLT Where ReferralID =" & maxnum2 &" "
					'Open the recordset getting the patient details
					objRS.Open strSQL2, oConn, 1, 3


elseIf Len(Request.Form("Action")) = 0 Then

            Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL2 = "Select * from max_adm.qLookInitialLT Where ReferralID =" &Request.QueryString("Referral") &" "
					'Open the recordset getting the patient details
					objRS.Open strSQL2, oConn, 1, 3

End If

					

					%>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
							<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS("LastName")%>, <%=objRS("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS("HospitalNum")%>  DOB: <%=objRS("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>

					<p>
					<form onsubmit="return formvalidation(this)" action="selectReferralLiverTumor.asp?ID=<%=objRS("PatientID")%>&Referral=<%=objRS("ReferralID")%>" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">

					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="4"><p><font face=arial><b>Intake Information</td></tr>
						<tr><td colspan="4"><hr noshade size=1></td></tr>
						<tr>
							<td bgcolor="#dbdbdb" width="25%">Referral Date <font color="Red">*</font>: </td>
							<td width="25%"><input type=text name=txtRefDate size=10 onBlur="validate_date(this,'Referral Date')" value="<%=objRS("ReferralDate") %>" maxlength=10></td>
							<td bgcolor="#dbdbdb" width="25%">Received via: </td>
							<td width="25%"><Select name="txtVia" >
											<Option <% If objRS("Via")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Via")="Fax" Then Response.Write "Selected"%>>Fax
											<Option <% If objRS("Via")="Mail" Then Response.Write "Selected"%>>Mail
											<Option <% If objRS("Via")="Patient Call" Then Response.Write "Selected"%>>Patient Call
											<Option <% If objRS("Via")="EPIC" Then Response.Write "Selected"%>>EPIC
											<Option <% If objRS("Via")="Physician Call" Then Response.Write "Selected"%>>Physician Call
											<Option <% If objRS("Via")="Renal Clinic" Then Response.Write "Selected"%>>Renal Clinic
											<Option <% If objRS("Via")="Liver Tumor Clinic" Then Response.Write "Selected"%>>Liver Tumor Clinic
											<Option <% If objRS("Via")="Hepatology Clinic" Then Response.Write "Selected"%>>Hepatology Clinic
											<Option <% If objRS("Via")="Pre-OLT Clinic" Then Response.Write "Selected"%>>Pre-OLT Clinic
											</Select></td>
													
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb"  nowrap>Referring Provider:</td>
							<td colspan="3"><%Set objRS4 = OConn.Execute("EXEC qProviders @ID=" & Request("ID"))
							%>
							<select name=cboProviderID>

							<%
							Do While Not objRS4.EOF
							  If objRS4("Referring") = True Then%>
							    <option value="<%=objRS4("PhysicianID")%>" <% If objRS("ProviderCalling")=objRS4("PhysicianID") Then Response.Write "Selected"%> >
							    <%=objRS4("LName")%>, <%=objRS4("FName")%></option>
							    <%
							  End If
							  objRS4.MoveNext
							Loop
							objRS4.Close
							Set objRS4 = Nothing
							%>
							<option></option>
							</select>
							from <A target=_blank HREF=../patient/providers.asp?ID=<%=Request("ID")%>>Providers</A>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Initial contact with patient:</td>
							<td><input type=text onBlur="validate_date(this,'Initiated Date')" maxlength=10 name=txtRefMDInitiated value="<%=objRS("RefMDInitiated") %>" size=10></td>
						
							<td bgcolor="#dbdbdb" >Status:<font color="Red">*</font>:</td>
							<td ><Select name="txtPatientStatus" >
							<option <% If objRS("PatientStatus")="New Referral" Then Response.Write "Selected"%>> New Referral</option>
							<option <% If objRS("PatientStatus")="Deferred" Then Response.Write "Selected"%>>Deferred</option>
							<option <% If objRS("PatientStatus")="Denied" Then Response.Write "Selected"%>>Denied</option>
							<option <% If objRS("PatientStatus")="Withdrew" Then Response.Write "Selected"%>>Withdrew</option>
							</Select>
							</td>
							
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" nowrap>Registration and appointment completed:</td>
							<td colspan=3><input type=text name=txtRegNote size=40 value="<%=objRS("RegNote") %>"></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" nowrap>Insurance in EPIC:</td>
							<td colspan=3><input type=text name=txtInsComments size=40 value="<%=objRS("InsComments") %>"></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" nowrap>Patient Appointment letter and packet sent:</td>
							<td colspan="3"><input type=text name=txtPatientLetterNote size=40 value="<%=objRS("PatientLetterNote") %>"></td>
						</tr>
						<tr></tr>
						<tr>
							<td   bgcolor="#dbdbdb" >Referral Reason:</td>
							<td><Select name="txtReason" >
							<option <% If objRS("ReferralReason")="" Then Response.Write "Selected"%>></option>
							<option <% If objRS("ReferralReason")="Primary HCC" Then Response.Write "Selected"%>>Primary HCC</option>
							<option <% If objRS("ReferralReason")="Cholangio/GB cancer" Then Response.Write "Selected"%>>Cholangio/GB cancer</option>
							<option <% If objRS("ReferralReason")="Secondary mets to liver" Then Response.Write "Selected"%>>Secondary mets to liver</option>
							<option <% If objRS("ReferralReason")="Benign lesions" Then Response.Write "Selected"%>>Benign lesions</option>
							</Select></td>
							
							<td ></td>
							<td></td>
							
						</tr>
						<tr></tr>
						<tr><td bgcolor="#dbdbdb" >Comment:</td>
							<td colspan="3"> <input type=text name=txtComments maxlength=500 size=60 value="<%=objRS("Comments") %>"></td>
							</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Is Referral directed to specific attending?</td>
							<td ><input type=radio name=txtRefDirected value=Yes <% If objRS("DirectRef")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtRefDirected  value=No <% If objRS("DirectRef")="No" Then Response.Write "CHECKED"%>> No</td>
							
						</tr>
						<tr></tr>
						<tr>	
							<td  bgcolor="#dbdbdb">Schedule with: </td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings where Inactive=0 and HepAdvocate = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboUPIN>
							<option></option>
							<option value="H00035" <% If objRS("SurgeonUPIN")="H00035" Then Response.Write "Selected"%>>Yeung</option>
							<option value="H00036" <% If objRS("SurgeonUPIN")="H00036" Then Response.Write "Selected"%>>Park</option>
							<option value="H00037" <% If objRS("SurgeonUPIN")="H00037" Then Response.Write "Selected"%>>Pillarisetty</option>
							<option>---Hepatologist---</option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("SurgeonUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>


							</select></td>
							<td bgcolor="#dbdbdb" >Appointment date:</td>
							<td><input type=text onBlur="validate_date(this,'Appointment Date')" maxlength=10 name=txtClinicAppointDate value="<%=objRS("ClinicAppointDate") %>" size=10></td>
						
						</tr>
						<tr><td colspan="4"><hr noshade size=1></td></tr>
						
					</table>
					<br>
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="4" bgcolor="#dbdbdb"><p><font face=arial><b>Ordered Clinical Notes</td></tr>
						<tr>
							<td  >Date:</td>
							<td><input type=text onBlur="validate_date(this,'Ordered Notes Date')" maxlength=10 name=txtChartDate size=10 value="<%=objRS("ChartDate") %>"></td>
							<td >Details:</td>
							<td ><textarea rows=2 cols=60 name=txtChartNote><%=objRS("ChartNote") %></textarea></td>
						</tr>
						<tr><td colspan="4"><hr noshade size=1></td></tr>
						
					</table>
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="4" bgcolor="#dbdbdb"><p><font face=arial><b>Ordered Images</td></tr>
						<tr>
							<td >Date:</td>
							<td><input type=text onBlur="validate_date(this,'Ordered Image Date')" maxlength=10 name=txtCTDate size=10 value="<%=objRS("CTDate") %>"></td>
							<td >Details:</td>
							<td ><textarea rows=2 cols=60 name=txtCTNote><%=objRS("CTNote") %></textarea></td>
						</tr>
						<tr><td colspan="4"><hr noshade size=1></td></tr>
					</table>	
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="4" bgcolor="#dbdbdb"><p><font face=arial><b>Pathology Reports and Tissue for Review</td></tr>
						<tr>
							<td  >Date:</td>
							<td><input type=text onBlur="validate_date(this,'Pathology Reports Date')" maxlength=10 name=txtBxReportDate size=10 value="<%=objRS("BxReportDate") %>"></td>
							<td  >Details:</td>
							<td ><textarea rows=2 cols=60 name=txtBxReportNote><%=objRS("BxReportNote") %></textarea></td>
						</tr>
						<tr><td colspan="4"><hr noshade size=1></td></tr>
					</table>	
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="4" bgcolor="#dbdbdb"><p><font face=arial><b>Liver Tumor Clinic Outcome</td></tr>
						<tr>
							<td ><textarea rows=4 cols=80 name=txtClassComment><%=objRS("ClassComment") %></textarea></td>
						</tr>
						<tr><td colspan="4"><hr noshade size=1></td></tr>
					</table>	
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="4" bgcolor="#dbdbdb"><p><font face=arial><b>Multiciplinary Conference</td></tr>
						<tr></tr>
						<tr>
						        <td bgcolor="#dbdbdb" width="20%">Date<font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="40%">Reason</td>
								<td bgcolor="#dbdbdb" width="40%">Comments</td>
						</tr>
						
						<tr>
							<td><input type=text onBlur="validate_date(this,'Conference Date')" maxlength=10 name=txtNewBoardDate size=10></td>
							<td><textarea rows=3 cols=35 name=txtNewReason></textarea></td>
							<td><textarea rows=3 cols=35 name=txtNewComments></textarea></td>
						</tr>
						<%Set objRS2 =  Server.CreateObject("ADODB.Recordset")
						objRS2.Open "Select* from max_adm.LiverTumorBoard where (PatientID =" &Request.QueryString("ID")&") order by BoardDate desc", oConn, 1, 3
						Do While not objRS2.EOF
						 %>
						 <tr>
						     <td><input type=text onBlur="validate_date(this,'Conference Date')" maxlength=10 name="txtBoardDate<%=objRS2("BoardID")%>" size=10 value="<%=objRS2("BoardDate")%>"></td>
							<td><textarea rows=3 cols=35 name="txtReason<%=objRS2("BoardID")%>"><%=objRS2("Reason")%></textarea></td>
							<td><textarea rows=3 cols=35 name="txtComments<%=objRS2("BoardID")%>"><%=objRS2("Comments")%></textarea></td>
						 </tr>
						 <%objRS2.MoveNext	
							Loop%>
						<tr><td colspan="4"><hr noshade size=1></td></tr>
					</table>	
					<br>
					<p height=60>
					
				<table><tr >
				    <%if Session("user_id")="mpeccoud" or Session("user_id")="janlt" or Session("user_id")="kimbern" or Session("user_id")="tfm74" then %>
				        <td align="center"><Input type="submit" name=btnSubmit value=Submit>
								<Input Type="reset" Value="Reset">
								<input type=hidden name=txtHospitalNum value="<%=objRS("HospitalNum")%>">
						        <input type=hidden name=txtDOBNum value="<%=objRS("DOB")%>">
						        <input type=hidden name=txtLName value="<%=objRS("LastName")%>">
						        <input type=hidden name=txtFName value="<%=objRS("FirstName")%>">
						        <input type=hidden name=txtMName value="<%=objRS("MiddleName")%>">
						        <input type=hidden name=txtOrgan value="Liver">
								<input type=hidden name=ID value=<%=Request.Form("ID")%>>
								</p>
					        </td>
					       
					     <%end if %>   
					     </Form>
					        <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
					    <td align="center"><form target="report" action="LiverTumorBoardList.asp" method=post name=frmDisplay ID="Form2">Patient Conference List date: <input type=text onBlur="validate_date(this,'Conference Date')" maxlength=10 name=txtBoardDate size=10>
					                    <Input type="submit" name=btnSubmit value=View></form></td>
					</tr>
                    </table>
                    
                    
					<%
					'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					objRS2.Close
					Set objRS2 = Nothing

					oConn.Close
					Set oConn = Nothing

					 %>
					</p>
					</td>
			</tr>
		</table>
	</body>

</html>

