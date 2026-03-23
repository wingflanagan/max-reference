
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
		if (emptyvalidation(txtNewTestDueDate,"The Due Date is empty")==false) {txtNewTestDueDate.focus(); return false;};
		}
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
					Dim objRSPCC
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim nTime
					Dim nDate
					Dim objRS8
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim objRS15
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objRSDelete
					Dim objParm2
					Dim objParm4
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim objRS7
					Dim objRS6
					Dim strSQL7
					Dim objRSTx
					Dim myMail
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Dim conn_mind
					Dim conn_mindh
                    Dim maxcollectdate
                    Dim maxcollectdate1



					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")


					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")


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

					Set objRSTx = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL = "Select Attendings.Name, Transplants.TxDate from Transplants INNER JOIN Attendings ON Transplants.Surgeon1ID = dbo.Attendings.UPIN Where PatientID =" &Request.QueryString("ID")&" order by TxDate desc "

					'Open the recordset getting the patient details
					objRSTx.Open strSQL, oConn,1 , 3

					Set objRS7 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL7 = "Select * from listAnniversaryOutsideTx Where PatientID =" &Request.QueryString("ID")&"   "
					objRS7.Open strSQL7, oConn,1 , 3


					Set objRS6 = Server.CreateObject("ADODB.Recordset")
					strSQL = "Select Attendings.EmployeeID, Attendings.Name, Workup.HepUPIN, Workup.ReferralID, PreTxLClinical.PrimDxSpecify, PreTxLClinical.SecDxSpecify from dbo.Workup LEFT OUTER JOIN dbo.PreTxLClinical ON dbo.Workup.ReferralID = dbo.PreTxLClinical.ReferralID LEFT OUTER JOIN dbo.Attendings ON dbo.Workup.HepUPIN = dbo.Attendings.UPIN Where Workup.organ='Liver' and Workup.Status <> 'Inactive' and  Workup.PatientID =" &Request.QueryString("ID")&" order by Workup.ReferralID desc "

					'Open the recordset getting the patient details
					objRS6.Open strSQL, oConn,1 , 3

					Set objRS8 = Server.CreateObject("ADODB.Recordset")
					strSQL = "Select Employees.EmployFName, Employees.EmployLName, Employees.Email  from Workup INNER JOIN Employees ON Workup.NurseCoordID = dbo.Employees.EmployeeID Where   PatientID =" &Request.QueryString("ID")&" order by ReferralID desc "

					'Open the recordset getting the patient details
					objRS8.Open strSQL, oConn,1 , 3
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
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" ID="Table1">
						<tr align="right">

							<td align="left" >
							<Font color="#191995"  size=3>
								<b><%If not objRSTx.EOF then Response.write objRSTx("TxDate")%>
								<%If objRS2("PatientType")="Outside Tx" and not objRS7.EOF then Response.write objRS7("TxDate")%>
								</b></Font></td>

							<td align="right">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientStatus")%></b></Font></td>
							</tr>

			</table>
					<hr>
				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open  "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3


					FullAccess= UserRS("FullAccess")

					'Find last referral ID
					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open  "Select ReferralID from Workup Where PatientID="&Request.QueryString("ID")&"  order by ReferralDate desc", Oconn, 1, 3
					dim lastReferralID
					lastReferralID=""
					if not objRS1.eof then
					lastReferralID=objRS1("ReferralID")
					End if
						objRS1.Close
						Set objRS1 = Nothing

					'Find last liver referral ID
					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open  "Select ReferralID, SocialWorker from Workup Where PatientID="&Request.QueryString("ID")&" and Organ='Liver' order by ReferralDate desc", Oconn, 1, 3
					Dim lastLiverReferralID
					Dim SWName

					lastLiverReferralID=""
					SWName=""
					if not objRS1.eof then
					lastLiverReferralID=objRS1("ReferralID")
					if Len(objRS1("SocialWorker"))>0 then
					SWName=Left(objRS1("SocialWorker"),InStr(objRS1("SocialWorker")," ")-1)
					Else
					SWName=""
					End if

					End if
						objRS1.Close
						Set objRS1 = Nothing


				If Request.Form("btnSubmit") = "Add" Then

					'Set required variables
					adCmdText = 1


					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PatientDemographic SET "


				    strSQL = strSQL & "SchedulingComment = '"&Cstr(newstr(Request.Form("txtSchedulingComment")))&"'"
				    strSQL = strSQL & ", SchedulingInsComment = '"&Cstr(newstr(Request.Form("txtSchedulingInsComment")))&"'"
				    strSQL = strSQL & ", EPICLabOrdersDetail = '"&Cstr(newstr(Request.Form("txtEPICLabOrdersDetail")))&"'"
				    strSQL = strSQL & ", LocalLabOrdersDetail = '"&Cstr(newstr(Request.Form("txtLocalLabOrdersDetail")))&"'"

                    If Request.Form("txtEPICLabOrders")=1 Then
					strSQL = strSQL & ", EPICLabOrders = 1 "
					Else strSQL = strSQL & ", EPICLabOrders = 0 "
					End If

					If Request.Form("txtLocalLabOrders")=1 Then
					strSQL = strSQL & ", LocalLabOrders = 1 "
					Else strSQL = strSQL & ", LocalLabOrders = 0 "
					End If

					If Len(Request.Form("txtEPICLabOrdersDate"))=0 Then
							strSQL = strSQL & ", EPICLabOrdersDate = Null"
						Else
							strSQL = strSQL & ", EPICLabOrdersDate = '"& Cstr(Request.Form("txtEPICLabOrdersDate"))&"'"
						End If

					If Len(Request.Form("txtLocalLabOrdersDate"))=0 Then
							strSQL = strSQL & ", LocalLabOrdersDate = Null"
						Else
							strSQL = strSQL & ", LocalLabOrdersDate = '"& Cstr(Request.Form("txtLocalLabOrdersDate"))&"'"
						End If

					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "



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

					objRS2.requery

				End If

' *******************************************************************************************************
' * Step1: Display the Test Scheduling data of a selected patient from scroll bar
' *******************************************************************************************************
			Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from TestScheduling  where  (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

					Do While not objRS1.EOF

					If Request.Form("btnSubmit"&objRS1("ScheduleID")) = "Expand" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'LVLTF' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Abdominal US' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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





									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '24CrCL/Total Protein' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



						If objRS1("TestName")="3mo Check out with Bx" or objRS1("TestName")="3mo Check out without Bx"  then

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Tx Surgery Visit' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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


									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Nutritional Evaluation' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'LVOPP' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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
					If objRS1("TestName")="6mo LTFU without Bx" or objRS1("TestName")="6mo LTFU with Bx" or objRS1("TestName")="Annual LTFU with Bx" or objRS1("TestName")="Annual LTFU without Bx"  then

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Tx Clinic Visit' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'CXR' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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


					If objRS1("TestName")="3mo Check out with Bx" or objRS1("TestName")="6mo LTFU with Bx" or objRS1("TestName")="Annual LTFU with Bx" then

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Liver Bx-Perc' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

						'delete the original request
						Set objRSDelete =  Server.CreateObject("ADODB.Recordset")
						objRSDelete.Open "Select * from TestScheduling where (ScheduleID = " &objRS1("ScheduleID")&")  " , Oconn, 1, 3

						objRSDelete.Delete

						'Close and dereference database objects
						objRSDelete.Close
						Set objRSDelete = Nothing



			End IF

			If Request.Form("btnSubmit"&objRS1("ScheduleID")) = "ExpandPreL" Then

					'Set required variables
					adCmdText = 1

					If not objRS6.EOF then

					Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		            objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'Colonoscopy' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'Colonoscopy','0','8')")
			    	                    End If

        			objRS3.Close
				    Set objRS3 = Nothing

					Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		            objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'EGD' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'EGD','0','8')")
			    	                    End If

        			objRS3.Close
				    Set objRS3 = Nothing

				    Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		            objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'Dexascan' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'Dexascan','0','11')")
			    	                    End If

        			objRS3.Close
				    Set objRS3 = Nothing

				    Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		            objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'Renal Consult' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'Renal Consult','1','17')")
			    	                    End If

        			objRS3.Close
				    Set objRS3 = Nothing

				    Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		            objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'ID Consult' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'ID Consult','1','18')")
			    	                    End If

        			objRS3.Close
				    Set objRS3 = Nothing

				    Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		            objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'Dental' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'Dental','0','18')")
			    	                    End If

        			objRS3.Close
				    Set objRS3 = Nothing

				    Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		            objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'Care Plan' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'Care Plan','0','14')")
			    	                    End If

        			objRS3.Close
				    Set objRS3 = Nothing

				    Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		            objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'Vaccinations' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'Vaccinations','0','21')")
			    	                    End If

        			objRS3.Close
				    Set objRS3 = Nothing

				    Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		            objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'Advance Directives/POA' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'Advance Directives/POA','0','14')")
			    	                    End If

        			objRS3.Close
				    Set objRS3 = Nothing

				    Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		            objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = '24CrCL/Total Protein' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'24CrCL/Total Protein','0','9')")
			    	                    End If

        			objRS3.Close
				    Set objRS3 = Nothing

				    If  objRS2("PatientAge")>=40 and objRS2("Gender")="F" then

						            Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		                             objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'Mammogram' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'Mammogram','0','10')")
			    	                    End If

        			                objRS3.Close
				                    Set objRS3 = Nothing
				      End If

					End If

					if objRS1("TestName")="Insurance based studies" then


								'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Molina Labs' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

								If not objRS6.EOF then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		                        objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'PSA' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'PSA','1','5')")
			    	                    End If

        			           objRS3.Close
				               Set objRS3 = Nothing
				               End If


									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'PSA' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

								If not objRS6.EOF then
								Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		                        objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'PFT' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'PFT','1','5')")
			    	                    End If

        			           objRS3.Close
				               Set objRS3 = Nothing
				               End If

								'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'PFT' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

								If not objRS6.EOF then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		                        objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'Molina Vascular' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'Molina Vascular','1','2')")
			    	                    End If

        			           objRS3.Close
				               Set objRS3 = Nothing
				               End If

								'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Molina Vascular' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



					Else

					if objRS1("TestName")="HCC Full Work-up" then

					            If not objRS6.EOF then
					            Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		                        objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'Chest CT' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'Chest CT','1','3')")
			    	                    End If

        			           objRS3.Close
				               Set objRS3 = Nothing
				               End If


								'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Chest CT' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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


									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'LVWBP,LVWSR 1st/2nd ABO/RH' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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




									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'LVOPP/AFP' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", 'with Surgeon Consult' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									If not objRS6.EOF then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		                             objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'Abdominal CT Multi-phase' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'Abdominal CT Multi-phase','1','1')")
			    	                    End If

        			                objRS3.Close
				                    Set objRS3 = Nothing
				                    End If

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Abdominal CT Multi-phase' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									If not objRS6.EOF then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		                             objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'CXR' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'CXR','1','4')")
			    	                    End If

        			                objRS3.Close
				                    Set objRS3 = Nothing
				                    End If

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'CXR' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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


									If not objRS6.EOF then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		                             objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'ABGs' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'ABGs','1','5')")
			    	                    End If

        			                objRS3.Close
				                    Set objRS3 = Nothing
				                    ENd If

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'ABGs' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									If not objRS6.EOF then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		                             objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'ECHO' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'ECHO','1','7')")
			    	                    End If

        			                objRS3.Close
				                    Set objRS3 = Nothing
				                    End If

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'ECHO' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									If not objRS6.EOF then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		                             objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'Tx Surgical Consult' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'Tx Surgical Consult','1','13')")
			    	                    End If

        			                objRS3.Close
				                    Set objRS3 = Nothing
				                    End If

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Tx Surgical Consult' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									If not objRS6.EOF then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		                             objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'Pre-Anesthesia' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'Pre-Anesthesia','1','16')")
			    	                    End If

        			                objRS3.Close
				                    Set objRS3 = Nothing
				                    End If


									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Pre-Anesthesia' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									If not objRS6.EOF then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		                             objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'EKG' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'EKG','1','6')")
			    	                    End If

        			                objRS3.Close
				                    Set objRS3 = Nothing
				                    ENd If


									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'EKG' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									If not objRS6.EOF then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		                             objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'Social Work Evaluation' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'Social Work Evaluation','1','14')")
			    	                    End If

        			                objRS3.Close
				                    Set objRS3 = Nothing
				                    End if


									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Social Work Evaluation' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									If not objRS6.EOF then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		                             objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'Nutritional Evaluation' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'Nutritional Evaluation','1','15')")
			    	                    End If

        			                objRS3.Close
				                    Set objRS3 = Nothing
				                    End If


									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Nutritional Evaluation' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									If not objRS6.EOF then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		                             objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'Tx Education' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'Tx Education','1','20')")
			    	                    End If

        			                objRS3.Close
				                    Set objRS3 = Nothing
				                    ENd If


									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Tx Education' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									If not objRS6.EOF then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		                             objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'Molina Vascular' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'Molina Vascular','1','2')")
			    	                    End If

        			                objRS3.Close
				                    Set objRS3 = Nothing
				                    ENd If


									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Molina Vascular' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Molina Labs' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									If not objRS6.EOF then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		                             objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'PFT' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'PFT','1','5')")
			    	                    End If

        			                objRS3.Close
				                    Set objRS3 = Nothing
				                    End If


									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'PFT' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



						If  objRS2("PatientAge")>=50 then
						            If not objRS6.EOF then
						            Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		                             objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'Cardiac Stress Test' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'Cardiac Stress Test','1','7')")
			    	                    End If

        			                objRS3.Close
				                    Set objRS3 = Nothing
				                    End If

						            strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Cardiac Stress Test' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									If not objRS6.EOF then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		                             objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'Dobutamine Stress Echo' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'Dobutamine Stress Echo','1','7')")
			    	                    End If

        			                objRS3.Close
				                    Set objRS3 = Nothing
				                    End If


									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Dobutamine Stress Echo' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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




						If  objRS2("PatientAge")>=50 and objRS2("Gender")="F" then
						            If not objRS6.EOF then
						            Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		                             objRS3.Open "Select* from AdditionalStudies where (ReferralID =" &objRS6("ReferralID")&") and Study = 'Transvaginal US' and StudyDate is NULL ", oConn, 1, 3
			                            If  objRS3.EOF then
        			                	  oConn.Execute("INSERT INTO AdditionalStudies (ReferralID,Study,AtUW,SortBy)" & _
			    	                      " VALUES ("&objRS6("ReferralID")&",'Transvaginal US','1','2')")
			    	                    End If

        			                objRS3.Close
				                    Set objRS3 = Nothing
				                    End If

						            strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Transvaginal US' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

						'delete the original request
						Set objRSDelete =  Server.CreateObject("ADODB.Recordset")
						objRSDelete.Open "Select * from TestScheduling where (ScheduleID = " &objRS1("ScheduleID")&")  " , Oconn, 1, 3

						objRSDelete.Delete

						'Close and dereference database objects
						objRSDelete.Close
						Set objRSDelete = Nothing



			End IF


			If Request.Form("btnSubmit"&objRS1("ScheduleID")) = "ExpandPreI" Then

					'Set required variables
					adCmdText = 1




									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Venous Vascular Duplex' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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


								'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Small Bowel Follow Through' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



								'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Digestive Disease Consult' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



								'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Abdominal US' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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





									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'LVWBP,LVWSR 1st/2nd ABO/RH' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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




									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'LVOPP/AFP' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", 'with Surgeon Consult' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Abdomen/Pelvis CT with contrast' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'CXR' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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




									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'ABGs' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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


									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'ECHO' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Tx Surgical Consult' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Pre-Anesthesia' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'EKG' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Social Work Evaluation' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Nutritional Evaluation' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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





									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'PFT' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



						If  objRS2("PatientAge")>=50 then


						            strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Cardiac Stress Test' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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




						If  objRS2("PatientAge")>=50 and objRS2("Gender")="F" then
						            strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Transvaginal US' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

						'delete the original request
						Set objRSDelete =  Server.CreateObject("ADODB.Recordset")
						objRSDelete.Open "Select * from TestScheduling where (ScheduleID = " &objRS1("ScheduleID")&")  " , Oconn, 1, 3

						objRSDelete.Delete

						'Close and dereference database objects
						objRSDelete.Close
						Set objRSDelete = Nothing



			End IF


			If Request.Form("btnSubmit"&objRS1("ScheduleID")) = "ExpandPreK" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'ABO' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'CXR' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'EKG' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Abdominal US' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Quantiferon - QFTB' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Vaccinations' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Tx Surgeon Visit' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Tx Team Visit' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Dental' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'ECHO' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Cardiac Stress' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

							If  objRS2("PatientAge")>=40 and objRS2("Gender")="F" then
						            strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Mammogram' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

						    If  objRS2("Gender")="F" then
						            strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Pap Smear' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

							If  objRS2("PatientAge")>=50 then
						            strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Colonoscopy' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

							If  objRS2("PatientAge")>=50 and objRS2("Gender")="M" then
						            strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'PSA (Total and Free)' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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


						'delete the original request
						Set objRSDelete =  Server.CreateObject("ADODB.Recordset")
						objRSDelete.Open "Select * from TestScheduling where (ScheduleID = " &objRS1("ScheduleID")&")  " , Oconn, 1, 3

						objRSDelete.Delete

						'Close and dereference database objects
						objRSDelete.Close
						Set objRSDelete = Nothing



			End IF


			If Request.Form("btnSubmit"&objRS1("ScheduleID")) = "ExpandPostKVisit" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Post-Op Surgeon' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Nutritional consult' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '1st/2nd appt, 3mos appt' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Pharmacy consult' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '1st/2nd appt, 2mos appt' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'RN Visit' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", 'EDU' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Ureteral stent removal' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(objRS1("Other"))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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


									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Nephrology Appoint' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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


						'delete the original request
						Set objRSDelete =  Server.CreateObject("ADODB.Recordset")
						objRSDelete.Open "Select * from TestScheduling where (ScheduleID = " &objRS1("ScheduleID")&")  " , Oconn, 1, 3

						objRSDelete.Delete

						'Close and dereference database objects
						objRSDelete.Close
						Set objRSDelete = Nothing



			End IF

			If Request.Form("btnSubmit"&objRS1("ScheduleID")) = "ExpandPostK" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Pre-Admit' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Bx Labs' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Renal Tx biopsy' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '4S-Post Bx' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Post Bx Labs' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Renal Tx US modified' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Nephrology Appoint' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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


						'delete the original request
						Set objRSDelete =  Server.CreateObject("ADODB.Recordset")
						objRSDelete.Open "Select * from TestScheduling where (ScheduleID = " &objRS1("ScheduleID")&")  " , Oconn, 1, 3

						objRSDelete.Delete

						'Close and dereference database objects
						objRSDelete.Close
						Set objRSDelete = Nothing



			End IF


			If Request.Form("btnSubmit"&objRS1("ScheduleID")) = "ExpandKP" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Blood draw' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'RN Visit' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									if not objRS8.EOF then
									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(objRS8("EmployFName")&" "&objRS8("EmployLName"))&"' "
									End If

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Pharmacy Eval' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									if not objRS8.EOF then
									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "
									End If

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Pre-Op Surgeon' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Nephrology Appoint' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Anesthesiology Appoint' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Admission' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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


						'delete the original request
						Set objRSDelete =  Server.CreateObject("ADODB.Recordset")
						objRSDelete.Open "Select * from TestScheduling where (ScheduleID = " &objRS1("ScheduleID")&")  " , Oconn, 1, 3

						objRSDelete.Delete

						'Close and dereference database objects
						objRSDelete.Close
						Set objRSDelete = Nothing



			End IF

			If Request.Form("btnSubmit"&objRS1("ScheduleID")) = "ExpandLKD" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string


					                strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'PCC Appoint' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Blood draw' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", 'Donor Labs w/ABO' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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


									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'EKG' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'RN Appoint' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'ID Consult' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "



									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Nutrition Eval' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Social Work Appoint' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Pharmacy Eval' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									if not objRS8.EOF then
									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "
									End If

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Nephrology Appoint' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Surgeon Eval' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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





									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'IDA Appoint' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'CXR' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'CTAbdomen' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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


						'delete the original request
						Set objRSDelete =  Server.CreateObject("ADODB.Recordset")
						objRSDelete.Open "Select * from TestScheduling where (ScheduleID = " &objRS1("ScheduleID")&")  " , Oconn, 1, 3

						objRSDelete.Delete

						'Close and dereference database objects
						objRSDelete.Close
						Set objRSDelete = Nothing



			End IF

			If Request.Form("btnSubmit"&objRS1("ScheduleID")) = "Expand6mFU" Then

					'Set required variables
					adCmdText = 1
					'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Blood draw - Post' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "


									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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






									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Follow-up 6 mos' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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




									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'RN Appoint' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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


									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'IDA Appoint' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



						'delete the original request
						Set objRSDelete =  Server.CreateObject("ADODB.Recordset")
						objRSDelete.Open "Select * from TestScheduling where (ScheduleID = " &objRS1("ScheduleID")&")  " , Oconn, 1, 3

						objRSDelete.Delete

						'Close and dereference database objects
						objRSDelete.Close
						Set objRSDelete = Nothing



			End IF

			If Request.Form("btnSubmit"&objRS1("ScheduleID")) = "Expand1yFU" Then

					'Set required variables
					adCmdText = 1
					'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Blood draw - Post' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "


									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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






									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Follow-up 1 yr' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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




									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'RN Appoint' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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


									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'IDA Appoint' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



						'delete the original request
						Set objRSDelete =  Server.CreateObject("ADODB.Recordset")
						objRSDelete.Open "Select * from TestScheduling where (ScheduleID = " &objRS1("ScheduleID")&")  " , Oconn, 1, 3

						objRSDelete.Delete

						'Close and dereference database objects
						objRSDelete.Close
						Set objRSDelete = Nothing



			End IF

			If Request.Form("btnSubmit"&objRS1("ScheduleID")) = "Expand2yFU" Then

					'Set required variables
					adCmdText = 1
					'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Blood draw - Post' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "



									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "


									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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






									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Follow-up 2 yrs' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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




									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'RN Appoint' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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


									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'IDA Appoint' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



						'delete the original request
						Set objRSDelete =  Server.CreateObject("ADODB.Recordset")
						objRSDelete.Open "Select * from TestScheduling where (ScheduleID = " &objRS1("ScheduleID")&")  " , Oconn, 1, 3

						objRSDelete.Delete

						'Close and dereference database objects
						objRSDelete.Close
						Set objRSDelete = Nothing



			End IF

			If Request.Form("btnSubmit"&objRS1("ScheduleID")) = "ExpandK" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Blood draw' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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


									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'RN Appoint' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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





									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Pre-Op Surgeon' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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


									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'IDA Appoint' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Anesthesiology Appoint' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Admission' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Blood draw - Post' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Nutrition Eval' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Social Work Appoint' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Pharmacy Eval' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'IDA Appoint' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Post-Op Surgeon' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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

									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'RN Appoint' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(objRS1("TestDueDate"))&"' "


									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Other")))&"' "

									If Len(objRS1("ScheduledBy"))>0 then
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS1("ScheduledBy"))&"' "
									End IF

									If Len(objRS1("ClearedBy"))>0 then
									strInsert = strInsert & ", ClearedBy"
									strValues = strValues &", '" & Cstr(objRS1("ClearedBy"))&"' "
									End IF

									If Len(objRS1("ReviewedBy"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(objRS1("ReviewedBy"))&"' "
									End IF

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Comments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(objRS1("Indication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(objRS1("RepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(objRS1("Urgency"))&"' "

									If Len(objRS1("EnteredBy"))>0 then
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '" & Cstr(objRS1("EnteredBy"))&"' "
									End If

									If Len(objRS1("DateEntered"))>0 then
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '" & Cstr(objRS1("DateEntered"))&"' "
									End If

									If Len(objRS1("DateCleared"))>0 then
									strInsert = strInsert & ", DateCleared"
									strValues = strValues &", '" & Cstr(objRS1("DateCleared"))&"' "
									End If

									If Len(objRS1("DateOrdered"))>0 then
									strInsert = strInsert & ", DateOrdered"
									strValues = strValues &", '" & Cstr(objRS1("DateOrdered"))&"' "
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



						'delete the original request
						Set objRSDelete =  Server.CreateObject("ADODB.Recordset")
						objRSDelete.Open "Select * from TestScheduling where (ScheduleID = " &objRS1("ScheduleID")&")  " , Oconn, 1, 3

						objRSDelete.Delete

						'Close and dereference database objects
						objRSDelete.Close
						Set objRSDelete = Nothing



			End IF

			objRS1.movenext
			Loop

			objRS1.Close
			Set objRS1 = Nothing

			If Request.Form("btnSubmit") = "Save" Then

					'Set required variables
					adCmdText = 1


					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					If Request.Form("txtContrastAllergy")=1 Then
					strSQL = strSQL & " ContrastAllergy = 1 "
					Else strSQL = strSQL & " ContrastAllergy = 0 "
					End If

					If Request.Form("txtCrOver")=1 Then
					strSQL = strSQL & ", CrOver = 1 "
					Else strSQL = strSQL & ", CrOver = 0 "
					End If



					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "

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

					If not objRS6.EOF then
					        'Start building the SQL string to update insurance table
					        strSQL = "UPDATE Workup SET "

					        'Add the value to the SQL string
					        If Len(Request.Form("cboHepUPIN"))=0 Then
						        strSQL = strSQL & " HepUPIN = Null "
					        Else strSQL = strSQL & " HepUPIN = '" &Cstr(Request.Form("cboHepUPIN")) & "' "
					        End If



					        'Set the Where clause
					        strSQL = strSQL & " Where (ReferralID =" &objRS6("ReferralID")&") "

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

					objRS2.requery
					objRS6.requery


					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					If Request.Form("Prior2016")="True" then
					objRS1.Open "Select* from TestScheduling  where  (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3
                    Else
                    objRS1.Open "Select* from TestScheduling  where  (PatientID =" & Request.QueryString("ID")&" and TestDueDate >= '1/1/2016')", oConn, 1, 3
                    End If

					Do While not objRS1.EOF


					'add Reminder for pre liver tx or pre intestine side when test is cancelled

					If (Request.Form("txtTestingSide"&objRS1("ScheduleID"))="Pre Liver Tx" or Request.Form("txtTestingSide"&objRS1("ScheduleID"))="Intestinal Care" or Request.Form("txtTestingSide"&objRS1("ScheduleID"))="Pre Intestine Tx") and IsNull(objRS1("DateCancelled")) and  Len(Request.Form("txtDateCancelled"&objRS1("ScheduleID")))>0 and Len(Request.Form("txtDateScheduled"&objRS1("ScheduleID")))>0 Then

					         'Start building the SQL string
					        strInsert = "Insert into Reminder (PatientID "
					        strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					        'Add the value if present
					        strInsert = strInsert & ", ReminderDate"
					        strValues = strValues &", '"&Cstr(Request.Form("txtDateScheduled"&objRS1("ScheduleID"))) & "' "

					        strInsert = strInsert & ", ReminderFor"
					        strValues = strValues &", '" & Cstr(objRS8("EmployFName")&" "&objRS8("EmployLName"))&"' "

        					strInsert = strInsert & ", Reminder"
					        strValues = strValues &", 'Appoint "&objRS1("TestName")&" was cancelled' "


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

						'Start building the SQL string to update
						strSQL = "UPDATE TestScheduling SET "

						'Add the value to the SQL string
						strSQL = strSQL & " Other = '"& Cstr(newstr(Request.Form("txtOther"&objRS1("ScheduleID"))))&"'"

						strSQL = strSQL & ", TestingSide = '"& Cstr(newstr(Request.Form("txtTestingSide"&objRS1("ScheduleID"))))&"'"

						If Len(Request.Form("txtTestDueDate"&objRS1("ScheduleID")))=0 Then
							strSQL = strSQL & ", TestDueDate = Null"
						Else
							strSQL = strSQL & ", TestDueDate = '"& Cstr(Request.Form("txtTestDueDate"&objRS1("ScheduleID")))&"'"
						End If


						If Len(Request.Form("txtDateScheduled"&objRS1("ScheduleID")))=0 Then
							strSQL = strSQL & ", DateScheduled = Null"
						Else
							strSQL = strSQL & ", DateScheduled = '"& Cstr(Request.Form("txtDateScheduled"&objRS1("ScheduleID")))&"'"

							If objRS1("TestingSide")="Donor" then
							'Create the command object
							Set objCmd3 = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							Set objCmd3.ActiveConnection = oConn
							objCmd3.CommandText = "UPDATE AdditionalStudies SET StudyDate = '"& Cstr(Request.Form("txtDateScheduled"&objRS1("ScheduleID")))&"' Where (Study ='" & objRS1("TestName")&"' and ReferralID=" &lastReferralID&" and StudyDate is Null)  "
							objCmd3.CommandType = adCmdText

							'Execute the command
							objCmd3.Execute

							'Close and dereference database objects
							Set objCmd3 = Nothing
							End If

							If  objRS1("TestingSide")="Pre Liver Tx" then

							    If Len(lastLiverReferralID)>0 then
							        'Create the command object
							        Set objCmd3 = Server.CreateObject("ADODB.Command")

							        'Set the command object properties
							        Set objCmd3.ActiveConnection = oConn
							        objCmd3.CommandText = "UPDATE AdditionalStudies SET StudyDate = '"& Cstr(Request.Form("txtDateScheduled"&objRS1("ScheduleID")))&"' Where (Study ='" & objRS1("TestName")&"' and ReferralID=" &lastLiverReferralID&" and StudyDate is Null)  "
							        objCmd3.CommandType = adCmdText

							        'Execute the command
							        objCmd3.Execute

							        'Close and dereference database objects
							        Set objCmd3 = Nothing
							      End If
							End If



							'add SW appoint and Echo appoint for pre-liver side and hepatology side to Pre Liver W/U Book Agenda
							If Cdate(Request.Form("txtDateScheduled"&objRS1("ScheduleID")))>Cdate("12/11/2016") and Len(Request.Form("txtTimeScheduled"&objRS1("ScheduleID")))>0 and (objRS1("TestingSide")="Pre Liver Tx" or objRS1("TestingSide")="Hepatology" ) then
							    nTime=""
							    nDate=""
							    If Len(Request.Form("txtTimeScheduled"&objRS1("ScheduleID")))>13 then
							     nTime=FormatDateTime(Request.Form("txtTimeScheduled"&objRS1("ScheduleID")),4)
							    Else
							        nTime = Request.Form("txtTimeScheduled"&objRS1("ScheduleID"))
							    End If
							    nDate = CDate(Request.Form("txtDateScheduled"&objRS1("ScheduleID"))&" "&nTime)


							    If objRS1("TestName")="ECHO" or objRS1("TestName")="ECHO/Bubble Study"  then

							        Set objRS5 = Server.CreateObject("ADODB.Recordset")
								    objRS5.Open "Select * from max_adm.LWUSchedule Where vcEvent like 'ECHO%' and dtDate ='"&nDate&"' ", oConn,1 , 3


								    If not objRS5.EOF then
								        If objRS5("vcEvent") <> "ECHO ("&newstr(objRS2("LastName"))&", "&objRS2("FirstName")&")" then
								         oConn.Execute("UPDATE max_adm.LWUSchedule SET vcEvent='ECHO ("&newstr(objRS2("LastName"))&", "&objRS2("FirstName")&")' " & _
			    	                    " WHERE (idSchedule ='" & objRS5("idSchedule")&"')")
			    	                    End If
								    Else
								          oConn.Execute("INSERT INTO max_adm.LWUSchedule (dtDate,vcEvent)" & _
			    	                    " VALUES ('"&nDate&"','ECHO ("&newstr(objRS2("LastName"))&", "&objRS2("FirstName")&")')")

								    End If
								    objRS5.Close
				                    Set objRS5 = Nothing

							    End If

							    If objRS1("TestName")="Pre-Anesthesia"  then

							        Set objRS5 = Server.CreateObject("ADODB.Recordset")
								    objRS5.Open "Select * from max_adm.LWUSchedule Where vcEvent like 'Pre-Anesthesia%' and dtDate ='"&nDate&"' ", oConn,1 , 3


								    If not objRS5.EOF then
								        If objRS5("vcEvent") <> "Pre-Anesthesia ("&newstr(objRS2("LastName"))&", "&objRS2("FirstName")&")" then
								         oConn.Execute("UPDATE max_adm.LWUSchedule SET vcEvent='Pre-Anesthesia ("&newstr(objRS2("LastName"))&", "&objRS2("FirstName")&")' " & _
			    	                    " WHERE (idSchedule ='" & objRS5("idSchedule")&"')")
			    	                    End If
								    Else
								          oConn.Execute("INSERT INTO max_adm.LWUSchedule (dtDate,vcEvent)" & _
			    	                    " VALUES ('"&nDate&"','Pre-Anesthesia ("&newstr(objRS2("LastName"))&", "&objRS2("FirstName")&")')")

								    End If
								    objRS5.Close
				                    Set objRS5 = Nothing

							    End If

							    If objRS1("TestName")="Social Work Evaluation" or objRS1("TestName")="Social Work Follow-up"  then

							        Set objRS5 = Server.CreateObject("ADODB.Recordset")
								    objRS5.Open "Select * from max_adm.LWUSchedule Where vcEvent like 'SW%' and dtDate ='"&nDate&"' ", oConn,1 , 3

								    If not objRS5.EOF then
								        If objRS5("vcEvent") <> "SW "&SWName&" ("&newstr(objRS2("LastName"))&", "&objRS2("FirstName")&")" then
								         oConn.Execute("UPDATE max_adm.LWUSchedule SET vcEvent='SW "&SWName&" ("&newstr(objRS2("LastName"))&", "&objRS2("FirstName")&")' " & _
			    	                    " WHERE (idSchedule =" & objRS5("idSchedule")&")")
			    	                    End If
								    Else
								          oConn.Execute("INSERT INTO max_adm.LWUSchedule (dtDate,vcEvent)" & _
			    	                    " VALUES ('"&nDate&"','SW "&SWName&" ("&newstr(objRS2("LastName"))&", "&objRS2("FirstName")&")')")

								    End If
								    objRS5.Close
				                    Set objRS5 = Nothing

							    End If

							End If


						End If
						
						If Request.Form("txtFinAuth"&objRS1("ScheduleID"))="1" Then
						    strSQL = strSQL & ", FinAuthSent = 1"
						    if  IsNull(objRS1("FinAuth")) then
						    strSQL = strSQL & ", FinAuth = '"&UserRS("UserName")&" "&Date() &"'"
						    End if
					    Else
						    strSQL = strSQL & ", FinAuthSent = Null"    
						End If
						
						If Len(Request.Form("txtTimeScheduled"&objRS1("ScheduleID")))=0 Then
							strSQL = strSQL & ", TimeScheduled = Null"
						Else
							strSQL = strSQL & ", TimeScheduled = '"& Cstr(Request.Form("txtTimeScheduled"&objRS1("ScheduleID")))&"'"
						End If
						If Len(Request.Form("txtDateCancelled"&objRS1("ScheduleID")))=0 Then
							strSQL = strSQL & ", DateCancelled = Null"
						else
							strSQL = strSQL & ", DateCancelled = '"& Cstr(Request.Form("txtDateCancelled"&objRS1("ScheduleID")))&"'"

						    'Delete SW appoint and Echo appoint for pre-liver side and hepatology side to Pre Liver W/U Book Agenda
							If Len(Request.Form("txtDateScheduled"&objRS1("ScheduleID")))>0 and  (objRS1("TestingSide")="Pre Liver Tx" or objRS1("TestingSide")="Hepatology")  then

							    nTime=""
							    nDate=""
							    If Len(Request.Form("txtTimeScheduled"&objRS1("ScheduleID")))>13 then
							     nTime=FormatDateTime(Request.Form("txtTimeScheduled"&objRS1("ScheduleID")),4)
							    Else
							        nTime = Request.Form("txtTimeScheduled"&objRS1("ScheduleID"))
							    End If
							    nDate = CDate(Request.Form("txtDateScheduled"&objRS1("ScheduleID"))&" "&nTime)

							    If objRS1("TestName")="ECHO" or objRS1("TestName")="ECHO/Bubble Study"  then

							        Set objRS5 = Server.CreateObject("ADODB.Recordset")
								    objRS5.Open "Select * from max_adm.LWUSchedule Where vcEvent = 'ECHO ("&newstr(objRS2("LastName"))&", "&objRS2("FirstName")&")' and dtDate ='"&nDate&"' ", oConn,1 , 3
								    If not objRS5.EOF then
								         oConn.Execute("UPDATE max_adm.LWUSchedule SET vcEvent='ECHO' " & _
			    	                    " WHERE (idSchedule =" & objRS5("idSchedule")&")")
								    End If
								    objRS5.Close
				                    Set objRS5 = Nothing

							    End If

							    If objRS1("TestName")="Pre-Anesthesia"  then

							        Set objRS5 = Server.CreateObject("ADODB.Recordset")
								    objRS5.Open "Select * from max_adm.LWUSchedule Where vcEvent = 'Pre-Anesthesia ("&newstr(objRS2("LastName"))&", "&objRS2("FirstName")&")' and dtDate ='"&nDate&"' ", oConn,1 , 3
								    If not objRS5.EOF then
								         oConn.Execute("UPDATE max_adm.LWUSchedule SET vcEvent='Pre-Anesthesia' " & _
			    	                    " WHERE (idSchedule =" & objRS5("idSchedule")&")")
								    End If
								    objRS5.Close
				                    Set objRS5 = Nothing

							    End If

							    If objRS1("TestName")="Social Work Evaluation" or objRS1("TestName")="Social Work Follow-up"  then

							        Set objRS5 = Server.CreateObject("ADODB.Recordset")
								    objRS5.Open "Select * from max_adm.LWUSchedule Where vcEvent = 'SW "&SWName&" ("&newstr(objRS2("LastName"))&", "&objRS2("FirstName")&")' and dtDate ='"&nDate&"' ", oConn,1 , 3
								    If not objRS5.EOF then
								         oConn.Execute("UPDATE max_adm.LWUSchedule SET vcEvent='SW "&SWName&"' " & _
			    	                    " WHERE (idSchedule =" & objRS5("idSchedule")&")")
								    End If
								    objRS5.Close
				                    Set objRS5 = Nothing

							    End If

							End If




						End If
						If Request.Form("txtLetterSent"&objRS1("ScheduleID"))=0 Then
						strSQL = strSQL & ", LetterSent = 0 "
						strSQL = strSQL & ", LetterNotNeeded = 0 "
						End If

						If Request.Form("txtResultSent"&objRS1("ScheduleID"))=1 Then
						strSQL = strSQL & ", ResultSent = 1 "
						Else
						strSQL = strSQL & ", ResultSent = 0 "
						End If
						strSQL = strSQL & ", ScheduledBy = '"& Cstr(newstr(Request.Form("txtScheduledBy"&objRS1("ScheduleID"))))&"'"
						strSQL = strSQL & ", ReviewedBy = '"& Cstr(newstr(Request.Form("txtReviewedBy"&objRS1("ScheduleID"))))&"'"
						strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS1("ScheduleID"))))&"'"
						strSQL = strSQL & ", Indication = '"& Cstr(newstr(Request.Form("txtIndication"&objRS1("ScheduleID"))))&"'"
						strSQL = strSQL & ", RepeatIn = '"& Cstr(newstr(Request.Form("txtRepeatIn"&objRS1("ScheduleID"))))&"'"
						strSQL = strSQL & ", Urgency = '"& Cstr(newstr(Request.Form("txtUrgency"&objRS1("ScheduleID"))))&"'"

						'Set the Where clause
						strSQL = strSQL & " Where (ScheduleID =" & objRS1("ScheduleID")&") "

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


                        'Email Janette when test scheduled on her patient
                        If Len(Request.Form("txtDateScheduled"&objRS1("ScheduleID")))>0 and objRS1("TestingSide")="Pre KP Tx" and IsNull(objRS1("DateScheduled"))  then
                        
                            if not objRS8.EOF then
                            If objRS8("EmployFName")="Janette" then 
                            
							    Set myMail=CreateObject("CDO.Message")
							    myMail.Subject="You have a message in MAX from Test Scheduling"
							    myMail.From=objRS("Email")
							

							    myMail.Configuration.Fields.Item _
							    ("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							    'Name or IP of Remote SMTP Server
							    myMail.Configuration.Fields.Item _
							    ("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							    'Server port (typically 25)
							    myMail.Configuration.Fields.Item _
							    ("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25
							    myMail.Configuration.Fields.Update
							    myMail.HTMLBody= newstr(objRS2("Lastname"))&", "&objRS2("Firstname")&" U"&objRS2("HospitalNum")&" scheduled on "&Request.Form("txtDateScheduled"&objRS1("ScheduleID"))&" for "&objRS1("TestName")&" "&objRS1("Other")
							    myMail.To = "morantes@u.washington.edu"

							    myMail.Send
							    set myMail=nothing
			               
                            End if
                            End if
                        
                        
                        End If



						'If Len(Request.Form("txtDateScheduled"&objRS1("ScheduleID")))>0 and objRS1("TestingSide")="Donor" and  objRS1("TestName")="Pre-Op Surgeon" then

								'Set objRS5 = Server.CreateObject("ADODB.Recordset")
								'objRS5.Open "Select ClinicAppointDate from WorkupDonor Where ReferralID =" &lastReferralID&" ", oConn,1 , 3


								'if len(objRS5("ClinicAppointDate"))>0 then

								'else

								'Start building the SQL string to update table
								'strSQL = "UPDATE WorkupDonor SET "

								'Add the value to the SQL string
								'strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

								'strSQL = strSQL & ", [ClinicDate] = '"& Cstr(Date) & "' "

								'strSQL = strSQL & ", [ClinicAppointDate] = '"& Cstr(Request.Form("txtDateScheduled"&objRS1("ScheduleID"))) & "'"

								'strSQL = strSQL & ", [ClinicID] =  '"& Cstr(newstr(Request.Form("txtScheduledBy"&objRS1("ScheduleID"))))&"'"
								'Set the Where clause
								'strSQL = strSQL & " Where (ReferralID =" & CStr(lastReferralID) &") "

								'Create the command object
								'	Set objCmd3 = Server.CreateObject("ADODB.Command")

								'Set the command object properties
								'Set objCmd3.ActiveConnection = oConn
								'objCmd3.CommandText = strSQL
								'objCmd3.CommandType = adCmdText

								'Execute the command
								'objCmd3.Execute

								'Close and dereference database objects
								'Set objCmd3 = Nothing
								'end If
								'objRS5.Close
								'Set objRS5 = Nothing
						'End If

						If Len(Request.Form("txtDateScheduled"&objRS1("ScheduleID")))>0 and objRS1("TestingSide")="Donor" and  objRS1("TestName")="Follow-up 6 mos" then

								Set objRS5 = Server.CreateObject("ADODB.Recordset")
								objRS5.Open "Select [6mosFollowupDate] from WorkupDonor Where ReferralID =" &lastReferralID&" ", oConn,1 , 3


								if len(objRS5("6mosFollowupDate"))>0 then

								else

								'Start building the SQL string to update table
								strSQL = "UPDATE WorkupDonor SET "

								'Add the value to the SQL string
								strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

								strSQL = strSQL & ", [6mosFollowupDate] = '"& Cstr(Date) & "' "

								strSQL = strSQL & ", [6mosFollowupAppointDate] = '"& Cstr(Request.Form("txtDateScheduled"&objRS1("ScheduleID"))) & "'"

								strSQL = strSQL & ", [6mosFollowupID] =  '"& Cstr(newstr(Request.Form("txtScheduledBy"&objRS1("ScheduleID"))))&"'"
								'Set the Where clause
								strSQL = strSQL & " Where (ReferralID =" & CStr(lastReferralID) &") "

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
								end If
								objRS5.Close
								Set objRS5 = Nothing
						End If

						If Len(Request.Form("txtDateScheduled"&objRS1("ScheduleID")))>0 and objRS1("TestingSide")="Donor" and  objRS1("TestName")="Follow-up 1 yr" then

								Set objRS5 = Server.CreateObject("ADODB.Recordset")
								objRS5.Open "Select [1yrFollowupDate] from WorkupDonor Where ReferralID =" &lastReferralID&" ", oConn,1 , 3


								if len(objRS5("1yrFollowupDate"))>0 then

								else

								'Start building the SQL string to update table
								strSQL = "UPDATE WorkupDonor SET "

								'Add the value to the SQL string
								strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

								strSQL = strSQL & ", [1yrFollowupDate] = '"& Cstr(Date) & "' "

								strSQL = strSQL & ", [1yrFollowupAppointDate] = '"& Cstr(Request.Form("txtDateScheduled"&objRS1("ScheduleID"))) & "'"

								strSQL = strSQL & ", [1yrFollowupID] =  '"& Cstr(newstr(Request.Form("txtScheduledBy"&objRS1("ScheduleID"))))&"'"
								'Set the Where clause
								strSQL = strSQL & " Where (ReferralID =" & CStr(lastReferralID) &") "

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
								end If
								objRS5.Close
								Set objRS5 = Nothing
						End If

						If Len(Request.Form("txtDateScheduled"&objRS1("ScheduleID")))>0 and objRS1("TestingSide")="Donor" and  objRS1("TestName")="Follow-up 2 yrs" then

								Set objRS5 = Server.CreateObject("ADODB.Recordset")
								objRS5.Open "Select [2yrsFollowupDate] from WorkupDonor Where ReferralID =" &lastReferralID&" ", oConn,1 , 3


								if len(objRS5("2yrsFollowupDate"))>0 then

								else

								'Start building the SQL string to update table
								strSQL = "UPDATE WorkupDonor SET "

								'Add the value to the SQL string
								strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

								strSQL = strSQL & ", [2yrsFollowupDate] = '"& Cstr(Date) & "' "

								strSQL = strSQL & ", [2yrsFollowupAppointDate] = '"& Cstr(Request.Form("txtDateScheduled"&objRS1("ScheduleID"))) & "'"

								strSQL = strSQL & ", [2yrsFollowupID] =  '"& Cstr(newstr(Request.Form("txtScheduledBy"&objRS1("ScheduleID"))))&"'"
								'Set the Where clause
								strSQL = strSQL & " Where (ReferralID =" & CStr(lastReferralID) &") "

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
								end If
								objRS5.Close
								Set objRS5 = Nothing
						End If

						'If Len(Request.Form("txtDateScheduled"&objRS1("ScheduleID")))>0 and objRS1("TestingSide")="Donor" and  objRS1("TestName")="Nephrology Appoint" then

								'Set objRS5 = Server.CreateObject("ADODB.Recordset")
								'objRS5.Open "Select MSCVisitDate from WorkupDonor Where ReferralID =" &lastReferralID&" ", oConn,1 , 3


								'if len(objRS5("MSCVisitDate"))>0 then

								'else

								'Start building the SQL string to update table
								'strSQL = "UPDATE WorkupDonor SET "

								'Add the value to the SQL string
								'strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

								'strSQL = strSQL & ", MSCVisitDate = '"& Cstr(Date) & "' "

								'strSQL = strSQL & ", DonorAppointDate = '"& Cstr(Request.Form("txtDateScheduled"&objRS1("ScheduleID"))) & "'"

								'strSQL = strSQL & ", MSCVisitID =  '"& Cstr(newstr(Request.Form("txtScheduledBy"&objRS1("ScheduleID"))))&"'"
								'Set the Where clause
								'strSQL = strSQL & " Where (ReferralID =" & CStr(lastReferralID) &") "

								'Create the command object
								'	Set objCmd3 = Server.CreateObject("ADODB.Command")

								'Set the command object properties
								'Set objCmd3.ActiveConnection = oConn
								'objCmd3.CommandText = strSQL
								'objCmd3.CommandType = adCmdText

								'Execute the command
								'objCmd3.Execute

								'Close and dereference database objects
								'Set objCmd3 = Nothing
								'end If
								'objRS5.Close
								'Set objRS5 = Nothing
						'End If

						If (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and objRS1("EnteredBy")=ObjRS("EmployeeID")) or (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=79 or objRS1("EnteredBy")=517 or objRS1("EnteredBy")=171 or objRS1("EnteredBy")=561) and ObjRS("EmployeeID")=517 ) or (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=79 or objRS1("EnteredBy")=171) and ObjRS("EmployeeID")=517 ) or (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=517 or objRS1("EnteredBy")=448 or objRS1("EnteredBy")=79) and ObjRS("EmployeeID")=171 ) or (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=5 or objRS1("EnteredBy")=448 ) and ObjRS("EmployeeID")=517 ) or (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=243 or objRS1("EnteredBy")=643 or objRS1("EnteredBy")=763 or objRS1("EnteredBy")=726 or objRS1("EnteredBy")=630 or objRS1("EnteredBy")=905 or objRS1("EnteredBy")=776 or objRS1("EnteredBy")=741 or objRS1("EnteredBy")=341 or objRS1("EnteredBy")=811 or objRS1("EnteredBy")=208 or objRS1("EnteredBy")=750 or objRS1("EnteredBy")=459 ) and ObjRS("EmployeeID")=459 ) or (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=243 or objRS1("EnteredBy")=643 or objRS1("EnteredBy")=630 or objRS1("EnteredBy")=726 or objRS1("EnteredBy")=905 or objRS1("EnteredBy")=776 or objRS1("EnteredBy")=741 or objRS1("EnteredBy")=763 or objRS1("EnteredBy")=341 or objRS1("EnteredBy")=171 or objRS1("EnteredBy")=459 ) and ObjRS("EmployeeID")=750 )or (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=243 or objRS1("EnteredBy")=643 or objRS1("EnteredBy")=630 or objRS1("EnteredBy")=726 or objRS1("EnteredBy")=905 or objRS1("EnteredBy")=776 or objRS1("EnteredBy")=741 or objRS1("EnteredBy")=763 or objRS1("EnteredBy")=341 or objRS1("EnteredBy")=811 or objRS1("EnteredBy")=171 or objRS1("EnteredBy")=459 ) and ObjRS("EmployeeID")=208 ) or (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=243 or objRS1("EnteredBy")=643 or objRS1("EnteredBy")=630 or objRS1("EnteredBy")=726 or objRS1("EnteredBy")=905 or objRS1("EnteredBy")=776 or objRS1("EnteredBy")=741 or objRS1("EnteredBy")=763 or objRS1("EnteredBy")=341 or objRS1("EnteredBy")=171 or objRS1("EnteredBy")=459 ) and ObjRS("EmployeeID")=811 ) or (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=243 or objRS1("EnteredBy")=643 or objRS1("EnteredBy")=763 or objRS1("EnteredBy")=341 or objRS1("EnteredBy")=811 or objRS1("EnteredBy")=208 or objRS1("EnteredBy")=750 or objRS1("EnteredBy")=459 ) and ObjRS("EmployeeID")=171 ) or (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=134 or objRS1("EnteredBy")=900 or objRS1("EnteredBy")=460 or objRS1("EnteredBy")=347 or objRS1("EnteredBy")=488 or objRS1("EnteredBy")=73 or objRS1("EnteredBy")=209 or objRS1("EnteredBy")=315 or objRS1("EnteredBy")=457 or objRS1("EnteredBy")=546 or objRS1("EnteredBy")=535 or objRS1("EnteredBy")=365 or objRS1("EnteredBy")=500 or objRS1("EnteredBy")=50) and ObjRS("EmployeeID")=500 ) or (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=134 or objRS1("EnteredBy")=900 or objRS1("EnteredBy")=460 or objRS1("EnteredBy")=347 or objRS1("EnteredBy")=488 or objRS1("EnteredBy")=73 or objRS1("EnteredBy")=209 or objRS1("EnteredBy")=315 or objRS1("EnteredBy")=457 or objRS1("EnteredBy")=546 or objRS1("EnteredBy")=535 or objRS1("EnteredBy")=365 or objRS1("EnteredBy")=500 or objRS1("EnteredBy")=50) and ObjRS("EmployeeID")=332 ) or (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=134 or objRS1("EnteredBy")=900 or objRS1("EnteredBy")=460 or objRS1("EnteredBy")=347 or objRS1("EnteredBy")=488 or objRS1("EnteredBy")=73 or objRS1("EnteredBy")=209 or objRS1("EnteredBy")=315  or objRS1("EnteredBy")=365 or objRS1("EnteredBy")=546  or objRS1("EnteredBy")=535 or objRS1("EnteredBy")=50) and ObjRS("EmployeeID")=457 ) or (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=460 or objRS1("EnteredBy")=347 or objRS1("EnteredBy")=500 or objRS1("EnteredBy")=332 or objRS1("EnteredBy")=457 or objRS1("EnteredBy")=588 or objRS1("EnteredBy")=535 or objRS1("EnteredBy")=134 or objRS1("EnteredBy")=516 or objRS1("EnteredBy")=544 or objRS1("EnteredBy")=866 or objRS1("EnteredBy")=830 or objRS1("EnteredBy")=855 ) and ObjRS("EmployeeID")=900 ) or (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=460 or objRS1("EnteredBy")=347 or objRS1("EnteredBy")=500 or objRS1("EnteredBy")=332 or objRS1("EnteredBy")=457 or objRS1("EnteredBy")=546 or objRS1("EnteredBy")=535 or objRS1("EnteredBy")=488 or objRS1("EnteredBy")=73 or objRS1("EnteredBy")=900 or objRS1("EnteredBy")=209 or objRS1("EnteredBy")=315 or objRS1("EnteredBy")=365 or objRS1("EnteredBy")=50 ) and ObjRS("EmployeeID")=134 ) or  (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=460 or objRS1("EnteredBy")=347 or objRS1("EnteredBy")=500 or objRS1("EnteredBy")=332 or objRS1("EnteredBy")=532 or objRS1("EnteredBy")=457 or  objRS1("EnteredBy")=546 or objRS1("EnteredBy")=535 or objRS1("EnteredBy")=134 or objRS1("EnteredBy")=900 or objRS1("EnteredBy")=209 or objRS1("EnteredBy")=315 or objRS1("EnteredBy")=365 or objRS1("EnteredBy")=50 ) and ObjRS("EmployeeID")=365) or    (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=134 or objRS1("EnteredBy")=900 or objRS1("EnteredBy")=332 or objRS1("EnteredBy")=500  or objRS1("EnteredBy")=457 or objRS1("EnteredBy")=546 or objRS1("EnteredBy")=535 or objRS1("EnteredBy")=488 or objRS1("EnteredBy")=73 or objRS1("EnteredBy")=209 ) and ObjRS("EmployeeID")=420 ) or (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=134 or objRS1("EnteredBy")=900 or objRS1("EnteredBy")=332 or objRS1("EnteredBy")=500  or objRS1("EnteredBy")=457 or  objRS1("EnteredBy")=546 or objRS1("EnteredBy")=535 or objRS1("EnteredBy")=488 or objRS1("EnteredBy")=73 or objRS1("EnteredBy")=532 or objRS1("EnteredBy")=209 ) and ObjRS("EmployeeID")=643 )  or (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=134 or objRS1("EnteredBy")=900 or objRS1("EnteredBy")=516 or objRS1("EnteredBy")=588 or objRS1("EnteredBy")=544 or objRS1("EnteredBy")=866 or objRS1("EnteredBy")=855 or objRS1("EnteredBy")=830   ) and ObjRS("EmployeeID")=855 ) or (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=134 or objRS1("EnteredBy")=900 or objRS1("EnteredBy")=516 or objRS1("EnteredBy")=588 or objRS1("EnteredBy")=544 or objRS1("EnteredBy")=866 or objRS1("EnteredBy")=855 or objRS1("EnteredBy")=830   ) and ObjRS("EmployeeID")=830 ) or (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=134 or objRS1("EnteredBy")=900 or objRS1("EnteredBy")=516 or objRS1("EnteredBy")=588 or objRS1("EnteredBy")=544 or objRS1("EnteredBy")=866 or objRS1("EnteredBy")=830  or objRS1("EnteredBy")=855 ) and ObjRS("EmployeeID")=544 ) or (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=134 or objRS1("EnteredBy")=900 or objRS1("EnteredBy")=516 or objRS1("EnteredBy")=588 or objRS1("EnteredBy")=544 or objRS1("EnteredBy")=866 or objRS1("EnteredBy")=830  or objRS1("EnteredBy")=855 ) and ObjRS("EmployeeID")=830 ) or (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=588 or objRS1("EnteredBy")=516 or objRS1("EnteredBy")=544 or objRS1("EnteredBy")=866 or objRS1("EnteredBy")=830 or objRS1("EnteredBy")=855 or objRS1("EnteredBy")=900 ) and ObjRS("EmployeeID")=134 ) or (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=588 or objRS1("EnteredBy")=134 or objRS1("EnteredBy")=900 or objRS1("EnteredBy")=544 or objRS1("EnteredBy")=866 or objRS1("EnteredBy")=830 or objRS1("EnteredBy")=855 ) and ObjRS("EmployeeID")=866) or (Request.Form("DELETE"&objRS1("ScheduleID"))=1 and (objRS1("EnteredBy")=134 or objRS1("EnteredBy")=900 or objRS1("EnteredBy")=516 or objRS1("EnteredBy")=544 or objRS1("EnteredBy")=866 or objRS1("EnteredBy")=830 or objRS1("EnteredBy")=855 ) and ObjRS("EmployeeID")=588 ) then

							Set objRSDelete =  Server.CreateObject("ADODB.Recordset")
							objRSDelete.Open "Select * from TestScheduling where (ScheduleID = " &objRS1("ScheduleID")&")  " , Oconn, 1, 3

							objRSDelete.Delete

							'Close and dereference database objects
							objRSDelete.Close
							Set objRSDelete = Nothing

					elseIf ((Len(Request.Form("txtDateScheduled"&objRS1("ScheduleID")))>0 and IsNULL(objRS1("DateScheduled"))) or (IsNull(objRS1("DateScheduled")) and IsNull(objRS1("DateCAncelled")) and Len(Request.Form("txtDateCancelled"&objRS1("ScheduleID")))>0 )) and (Request.Form("txtRepeatIn"&objRS1("ScheduleID"))="1 month" or Request.Form("txtRepeatIn"&objRS1("ScheduleID"))="3 months" or Request.Form("txtRepeatIn"&objRS1("ScheduleID"))="6 months" or Request.Form("txtRepeatIn"&objRS1("ScheduleID"))="12 months" or Request.Form("txtRepeatIn"&objRS1("ScheduleID"))="1 week" or Request.Form("txtRepeatIn"&objRS1("ScheduleID"))="2 weeks" ) Then


						strInsert = "Insert into TestScheduling (PatientID, TestName"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(objRS1("TestName"))&"' "

						If Request.Form("txtRepeatIn"&objRS1("ScheduleID"))="1 month" or Request.Form("txtRepeatIn"&objRS1("ScheduleID"))="3 months" or Request.Form("txtRepeatIn"&objRS1("ScheduleID"))="6 months" or Request.Form("txtRepeatIn"&objRS1("ScheduleID"))="12 months"  then
						strInsert = strInsert & ", TestDueDate"
							IF Len(Request.Form("txtDateScheduled"&objRS1("ScheduleID")))>0  then
							strValues = strValues &", '" & Cstr(DAteAdd("m",Left(Request.Form("txtRepeatIn"&objRS1("ScheduleID")),2),Request.Form("txtDateScheduled"&objRS1("ScheduleID"))))&"' "
							else
							strValues = strValues &", '" & Cstr(DAteAdd("m",Left(Request.Form("txtRepeatIn"&objRS1("ScheduleID")),2),Request.Form("txtTestDueDate"&objRS1("ScheduleID"))))&"' "
							End If
						ELseIf Request.Form("txtRepeatIn"&objRS1("ScheduleID"))="1 week" or Request.Form("txtRepeatIn"&objRS1("ScheduleID"))="2 weeks"  then
						strInsert = strInsert & ", TestDueDate"
							IF Len(Request.Form("txtDateScheduled"&objRS1("ScheduleID")))>0  then
							strValues = strValues &", '" & Cstr(DAteAdd("ww",Left(Request.Form("txtRepeatIn"&objRS1("ScheduleID")),2),Request.Form("txtDateScheduled"&objRS1("ScheduleID"))))&"' "
							else
							strValues = strValues &", '" & Cstr(DAteAdd("ww",Left(Request.Form("txtRepeatIn"&objRS1("ScheduleID")),2),Request.Form("txtTestDueDate"&objRS1("ScheduleID"))))&"' "
							End If
						End If



						strInsert = strInsert & ", TestingSide"
						strValues = strValues &", '" & Cstr(objRS1("TestingSide"))&"' "


						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtOther"&objRS1("ScheduleID"))))&"' "

						If Len(Request.Form("txtScheduledBy"&objRS1("ScheduleID")))>0 then
						strInsert = strInsert & ", ScheduledBy"
						strValues = strValues &", " & Cstr(Request.Form("txtScheduledBy"&objRS1("ScheduleID")))&" "
						End IF

						If Len(Request.Form("txtReviewedBy"&objRS1("ScheduleID")))>0 then
						strInsert = strInsert & ", ReviewedBy"
						strValues = strValues &", " & Cstr(Request.Form("txtReviewedBy"&objRS1("ScheduleID")))&" "
						End If


						strInsert = strInsert & ", Indication"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtIndication"&objRS1("ScheduleID"))))&"' "

						strInsert = strInsert & ", Urgency"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtUrgency"&objRS1("ScheduleID"))))&"'"


						strInsert = strInsert & ", RepeatIn"
						strValues = strValues &", '" & Cstr(Request.Form("txtRepeatIn"&objRS1("ScheduleID")))&"' "

						strInsert = strInsert & ", EnteredBy"
						strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

						strInsert = strInsert & ", DateEntered"
						strValues = strValues &", '"&Date&"'"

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



					objRS1.MoveNext
					Loop

					If Len(Request.Form("txtNewTestName"))>0 and Len(Request.Form("txtNewRepeatIn"))>0 and Request.Form("txtNewRepeatIn")<>"1-2 times/per week" and Len(Request.Form("txtNewTestDueDate"))>0  and (Len(Request.Form("txtNewDateScheduled"))>0 or Len(Request.Form("txtNewDateCancelled"))>0 ) Then
					'Start building the SQL string
						strInsert = "Insert into TestScheduling (PatientID, TestName"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(Request.Form("txtNewTestName"))&"' "

						If Request.Form("txtNewRepeatIn")="1 month" or Request.Form("txtNewRepeatIn")="3 months" or Request.Form("txtNewRepeatIn")="6 months" or Request.Form("txtNewRepeatIn")="12 months"  then
							strInsert = strInsert & ", TestDueDate"
							IF Len(Request.Form("txtNewDateScheduled"))>0  then
							strValues = strValues &", '" & Cstr(DAteAdd("m",Left(Request.Form("txtNewRepeatIn"),2),Request.Form("txtNewDateScheduled")))&"' "
							else
							strValues = strValues &", '" & Cstr(DAteAdd("m",Left(Request.Form("txtNewRepeatIn"),2),Request.Form("txtNewTestDueDate")))&"' "
							End If
						ELseIf Request.Form("txtNewRepeatIn")="1 week" or Request.Form("txtNewRepeatIn")="2 weeks"  then
							strInsert = strInsert & ", TestDueDate"
							IF Len(Request.Form("txtNewDateScheduled"))>0  then
							strValues = strValues &", '" & Cstr(DAteAdd("ww",Left(Request.Form("txtNewRepeatIn"),2),Request.Form("txtNewDateScheduled")))&"' "
							else
							strValues = strValues &", '" & Cstr(DAteAdd("ww",Left(Request.Form("txtNewRepeatIn"),2),Request.Form("txtNewTestDueDate")))&"' "
							End If

						End If



						strInsert = strInsert & ", TestingSide"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "


						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

						strInsert = strInsert & ", ScheduledBy"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

						strInsert = strInsert & ", ReviewedBy"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "


						strInsert = strInsert & ", Indication"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

						strInsert = strInsert & ", RepeatIn"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

						strInsert = strInsert & ", Urgency"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

						strInsert = strInsert & ", EnteredBy"
						strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

						strInsert = strInsert & ", DateEntered"
						strValues = strValues &", '"&Date&"'"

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
					End IF

					If Len(Request.Form("txtNewTestName2"))>0 and Len(Request.Form("txtNewRepeatIn"))>0 and Request.Form("txtNewRepeatIn")<>"1-2 times/per week" and Len(Request.Form("txtNewTestDueDate"))>0  and (Len(Request.Form("txtNewDateScheduled"))>0 or Len(Request.Form("txtNewDateCancelled"))>0 ) Then
					'Start building the SQL string
						strInsert = "Insert into TestScheduling (PatientID, TestName"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(Request.Form("txtNewTestName2"))&"' "

						If Request.Form("txtNewRepeatIn")="1 month" or Request.Form("txtNewRepeatIn")="3 months" or Request.Form("txtNewRepeatIn")="6 months" or Request.Form("txtNewRepeatIn")="12 months"  then
						strInsert = strInsert & ", TestDueDate"
							IF Len(Request.Form("txtNewDateScheduled"))>0  then
							strValues = strValues &", '" & Cstr(DAteAdd("m",Left(Request.Form("txtNewRepeatIn"),2),Request.Form("txtNewDateScheduled")))&"' "
							else
							strValues = strValues &", '" & Cstr(DAteAdd("m",Left(Request.Form("txtNewRepeatIn"),2),Request.Form("txtNewTestDueDate")))&"' "
							End If
						ELseIf Request.Form("txtNewRepeatIn")="1 week" or Request.Form("txtNewRepeatIn")="2 weeks"  then
						strInsert = strInsert & ", TestDueDate"
							IF Len(Request.Form("txtNewDateScheduled"))>0  then
							strValues = strValues &", '" & Cstr(DAteAdd("ww",Left(Request.Form("txtNewRepeatIn"),2),Request.Form("txtNewDateScheduled")))&"' "
							else
							strValues = strValues &", '" & Cstr(DAteAdd("ww",Left(Request.Form("txtNewRepeatIn"),2),Request.Form("txtNewTestDueDate")))&"' "
							End If
						End If



						strInsert = strInsert & ", TestingSide"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "


						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewOther2"))&"' "

						strInsert = strInsert & ", ScheduledBy"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

						strInsert = strInsert & ", ReviewedBy"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "


						strInsert = strInsert & ", Indication"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

						strInsert = strInsert & ", RepeatIn"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

						strInsert = strInsert & ", Urgency"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

						strInsert = strInsert & ", EnteredBy"
						strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

						strInsert = strInsert & ", DateEntered"
						strValues = strValues &", '"&Date&"'"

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
					End IF

					If Len(Request.Form("txtNewTestName3"))>0 and Len(Request.Form("txtNewRepeatIn"))>0 and Request.Form("txtNewRepeatIn")<>"1-2 times/per week" and Len(Request.Form("txtNewTestDueDate"))>0  and (Len(Request.Form("txtNewDateScheduled"))>0 or Len(Request.Form("txtNewDateCancelled"))>0 ) Then
					'Start building the SQL string
						strInsert = "Insert into TestScheduling (PatientID, TestName"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(Request.Form("txtNewTestName3"))&"' "

						If Request.Form("txtNewRepeatIn")="1 month" or Request.Form("txtNewRepeatIn")="3 months" or Request.Form("txtNewRepeatIn")="6 months" or Request.Form("txtNewRepeatIn")="12 months"  then
						strInsert = strInsert & ", TestDueDate"
							IF Len(Request.Form("txtNewDateScheduled"))>0  then
							strValues = strValues &", '" & Cstr(DAteAdd("m",Left(Request.Form("txtNewRepeatIn"),2),Request.Form("txtNewDateScheduled")))&"' "
							else
							strValues = strValues &", '" & Cstr(DAteAdd("m",Left(Request.Form("txtNewRepeatIn"),2),Request.Form("txtNewTestDueDate")))&"' "
							End If
						ELseIf Request.Form("txtNewRepeatIn")="1 week" or Request.Form("txtNewRepeatIn")="2 weeks"  then
						strInsert = strInsert & ", TestDueDate"
							IF Len(Request.Form("txtNewDateScheduled"))>0  then
							strValues = strValues &", '" & Cstr(DAteAdd("ww",Left(Request.Form("txtNewRepeatIn"),2),Request.Form("txtNewDateScheduled")))&"' "
							else
							strValues = strValues &", '" & Cstr(DAteAdd("ww",Left(Request.Form("txtNewRepeatIn"),2),Request.Form("txtNewTestDueDate")))&"' "
							End If
						End If




						strInsert = strInsert & ", TestingSide"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "


						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewOther3"))&"' "

						strInsert = strInsert & ", ScheduledBy"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

						strInsert = strInsert & ", ReviewedBy"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "


						strInsert = strInsert & ", Indication"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

						strInsert = strInsert & ", RepeatIn"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

						strInsert = strInsert & ", Urgency"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

						strInsert = strInsert & ", EnteredBy"
						strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

						strInsert = strInsert & ", DateEntered"
						strValues = strValues &", '"&Date&"'"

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
					End IF

					If Len(Request.Form("txtNewTestName4"))>0 and Len(Request.Form("txtNewRepeatIn"))>0 and Request.Form("txtNewRepeatIn")<>"1-2 times/per week"  and Len(Request.Form("txtNewTestDueDate"))>0 and (Len(Request.Form("txtNewDateScheduled"))>0 or Len(Request.Form("txtNewDateCancelled"))>0 ) Then
					'Start building the SQL string
						strInsert = "Insert into TestScheduling (PatientID, TestName"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(Request.Form("txtNewTestName4"))&"' "

						If Request.Form("txtNewRepeatIn")="1 month" or Request.Form("txtNewRepeatIn")="3 months" or Request.Form("txtNewRepeatIn")="6 months" or Request.Form("txtNewRepeatIn")="12 months"  then
						strInsert = strInsert & ", TestDueDate"
							IF Len(Request.Form("txtNewDateScheduled"))>0  then
							strValues = strValues &", '" & Cstr(DAteAdd("m",Left(Request.Form("txtNewRepeatIn"),2),Request.Form("txtNewDateScheduled")))&"' "
							else
							strValues = strValues &", '" & Cstr(DAteAdd("m",Left(Request.Form("txtNewRepeatIn"),2),Request.Form("txtNewTestDueDate")))&"' "
							End If
						ELseIf Request.Form("txtNewRepeatIn")="1 week" or Request.Form("txtNewRepeatIn")="2 weeks"  then
						strInsert = strInsert & ", TestDueDate"
							IF Len(Request.Form("txtNewDateScheduled"))>0  then
							strValues = strValues &", '" & Cstr(DAteAdd("ww",Left(Request.Form("txtNewRepeatIn"),2),Request.Form("txtNewDateScheduled")))&"' "
							else
							strValues = strValues &", '" & Cstr(DAteAdd("ww",Left(Request.Form("txtNewRepeatIn"),2),Request.Form("txtNewTestDueDate")))&"' "
							End If
						End If



						strInsert = strInsert & ", TestingSide"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "


						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewOther4"))&"' "

						strInsert = strInsert & ", ScheduledBy"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

						strInsert = strInsert & ", ReviewedBy"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "


						strInsert = strInsert & ", Indication"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

						strInsert = strInsert & ", RepeatIn"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

						strInsert = strInsert & ", Urgency"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

						strInsert = strInsert & ", EnteredBy"
						strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

						strInsert = strInsert & ", DateEntered"
						strValues = strValues &", '"&Date&"'"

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
					End IF

					If Len(Request.Form("txtNewTestName5"))>0 and Len(Request.Form("txtNewRepeatIn"))>0 and Request.Form("txtNewRepeatIn")<>"1-2 times/per week"   and Len(Request.Form("txtNewTestDueDate"))>0 and (Len(Request.Form("txtNewDateScheduled"))>0 or Len(Request.Form("txtNewDateCancelled"))>0 ) Then
					'Start building the SQL string
						strInsert = "Insert into TestScheduling (PatientID, TestName"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(Request.Form("txtNewTestName5"))&"' "

						If Request.Form("txtNewRepeatIn")="1 month" or Request.Form("txtNewRepeatIn")="3 months" or Request.Form("txtNewRepeatIn")="6 months" or Request.Form("txtNewRepeatIn")="12 months"  then
						strInsert = strInsert & ", TestDueDate"
							IF Len(Request.Form("txtNewDateScheduled"))>0  then
							strValues = strValues &", '" & Cstr(DAteAdd("m",Left(Request.Form("txtNewRepeatIn"),2),Request.Form("txtNewDateScheduled")))&"' "
							else
							strValues = strValues &", '" & Cstr(DAteAdd("m",Left(Request.Form("txtNewRepeatIn"),2),Request.Form("txtNewTestDueDate")))&"' "
							End If
						ELseIf Request.Form("txtNewRepeatIn")="1 week" or Request.Form("txtNewRepeatIn")="2 weeks"  then
						strInsert = strInsert & ", TestDueDate"
							IF Len(Request.Form("txtNewDateScheduled"))>0  then
							strValues = strValues &", '" & Cstr(DAteAdd("ww",Left(Request.Form("txtNewRepeatIn"),2),Request.Form("txtNewDateScheduled")))&"' "
							else
							strValues = strValues &", '" & Cstr(DAteAdd("ww",Left(Request.Form("txtNewRepeatIn"),2),Request.Form("txtNewTestDueDate")))&"' "
							End If
						End If



						strInsert = strInsert & ", TestingSide"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "


						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewOther5"))&"' "

						strInsert = strInsert & ", ScheduledBy"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

						strInsert = strInsert & ", ReviewedBy"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "


						strInsert = strInsert & ", Indication"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

						strInsert = strInsert & ", RepeatIn"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

						strInsert = strInsert & ", Urgency"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

						strInsert = strInsert & ", EnteredBy"
						strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

						strInsert = strInsert & ", DateEntered"
						strValues = strValues &", '"&Date&"'"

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
					End IF

					If Len(Request.Form("txtNewTestName"))>0 and Len(Request.Form("txtNewTestDueDate"))>0 Then

						If Request.Form("txtNewTestingSide")="" then
						'Add a communication if no second appoint
						If Len(Request.Form("txtNewTestName2"))=0 then
						'Start building the SQL string
						strInsert = "Insert into Communication (PatientID "
						strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

						'Add the value if present
						strInsert = strInsert & ", ComDate"
						strValues = strValues &", '"&Date() & "' "

						strInsert = strInsert & ", EmployeeID"
						strValues = strValues &", '"& Cstr(objRS("EmployeeID")) & "' "

						strInsert = strInsert & ", Type"
						strValues = strValues &", 'Medical info' "

						strInsert = strInsert & ", Message"
						strValues = strValues &", 'Test requested: "&Request.Form("txtNewTestName")&" "&Request.Form("txtNewOther")&". Due on "&Request.Form("txtNewTestDueDate")&".' "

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
						End IF
						End If



					'If test is the Full Liver Donor workup
						If Request.Form("txtNewTestName")="Full Liver Donor Work-up"  then



									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'LVWBP,LVWSR 1st/2nd ABO/RH' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "


									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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


									'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						strValues = "Values (" &CStr(lastReferralID) & ", 'Blood draw' "

						If Len(Request.Form("txtNewDateScheduled"))>0 Then
						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
						End If

						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

						strInsert = strInsert & ", AtUW"
						strValues = strValues &", '1' "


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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Abdominal MRI with MR-CP' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", 'Living Donor protocol with MR cholangiogram and volume of segments 2 and 3' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "


									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						strValues = "Values (" &CStr(lastReferralID) & ", 'MRI' "

						If Len(Request.Form("txtNewDateScheduled"))>0 Then
						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
						End If

						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

						strInsert = strInsert & ", AtUW"
						strValues = strValues &", '1' "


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


									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Hyper coag panel' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "


									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						strValues = "Values (" &CStr(lastReferralID) & ", 'Hyper coag panel' "

						If Len(Request.Form("txtNewDateScheduled"))>0 Then
						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
						End If

						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

						strInsert = strInsert & ", AtUW"
						strValues = strValues &", '1' "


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


									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'CXR' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						strValues = "Values (" &CStr(lastReferralID) & ", 'CXR' "

						If Len(Request.Form("txtNewDateScheduled"))>0 Then
						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
						End If

						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

						strInsert = strInsert & ", AtUW"
						strValues = strValues &", '1' "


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


									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Alpha 1 Antitrypsin Quant Phenotype' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						strValues = "Values (" &CStr(lastReferralID) & ", 'Alpha 1 Antitrypsin Quant Phenotype' "

						If Len(Request.Form("txtNewDateScheduled"))>0 Then
						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
						End If

						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

						strInsert = strInsert & ", AtUW"
						strValues = strValues &", '1' "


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


									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Abdominal CT' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						strValues = "Values (" &CStr(lastReferralID) & ", 'CTAbdomen' "

						If Len(Request.Form("txtNewDateScheduled"))>0 Then
						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
						End If

						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

						strInsert = strInsert & ", AtUW"
						strValues = strValues &", '1' "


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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'ECHO' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'EKG' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						strValues = "Values (" &CStr(lastReferralID) & ", 'ECHO' "

						If Len(Request.Form("txtNewDateScheduled"))>0 Then
						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
						End If

						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

						strInsert = strInsert & ", AtUW"
						strValues = strValues &", '1' "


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

						'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						strValues = "Values (" &CStr(lastReferralID) & ", 'EKG' "

						If Len(Request.Form("txtNewDateScheduled"))>0 Then
						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
						End If

						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

						strInsert = strInsert & ", AtUW"
						strValues = strValues &", '1' "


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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'IDA Appoint' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Nutritional Evaluation' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Tx Surgical Consult' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

							'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'General Hepatology Visit' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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


							If  objRS2("Gender")="F" then
									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'b-HCG' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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
							If  objRS2("Gender")="M" then
									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'PSA' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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


					'If test is the Histocompatibility testing
						ElseIf Request.Form("txtNewTestName")="Histocompatibility Testing" then

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'ABO, RH, HLA typing' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'PRA' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

					'If test is the Hyper Coag work-up
						ElseIf Request.Form("txtNewTestName")="Hyper Coag work-up" then

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Activated protein C resistance' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Anticardiolipin antibodies' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Anti-beta 2 glycoprotein' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Antithrombin III' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Factor V Leiden' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Homocysteine' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Lupus anticoagulant' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Protein C and S' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'PT/PTT' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Prothrombin DNA' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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




						'If test is the EKG,CXR,Urine Toxicology
						ElseIf Request.Form("txtNewTestName")="EKG,CXR,Urine Toxicology" then

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'EKG' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'CXR' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Urine Toxicology' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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



						'All other test name

						Else

						'if donor side then add test to additional studies

						If Request.Form("txtNewTestingSide")="Donor" and Len(lastReferralID)>0 Then

							'If Len(Request.Form("txtNewDateScheduled"))>0  and  Request.Form("txtNewTestName")="Pre-Op Surgeon" then

								'Set objRS5 = Server.CreateObject("ADODB.Recordset")
								'objRS5.Open "Select ClinicAppointDate from WorkupDonor Where ReferralID =" &lastReferralID&" ", oConn,1 , 3

								'if len(objRS5("ClinicAppointDate"))>0 then

								'else

								'Start building the SQL string to update table
								'strSQL = "UPDATE WorkupDonor SET "

								'Add the value to the SQL string
								'strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

								'strSQL = strSQL & ", [ClinicDate] = '"& Cstr(Date) & "' "

								'strSQL = strSQL & ", [ClinicAppointDate] = '"& Cstr(Request.Form("txtNewDateScheduled")) & "'"

								'strSQL = strSQL & ", [ClinicID] =  '"& Cstr(Request.Form("txtNewScheduledBy"))&"'"
								'Set the Where clause
								'strSQL = strSQL & " Where (ReferralID =" & CStr(lastReferralID) &") "

								'Create the command object
								'	Set objCmd3 = Server.CreateObject("ADODB.Command")

								'Set the command object properties
								'Set objCmd3.ActiveConnection = oConn
								'objCmd3.CommandText = strSQL
								'objCmd3.CommandType = adCmdText

								'Execute the command
								'objCmd3.Execute

								'Close and dereference database objects
								'Set objCmd3 = Nothing
								'end If
								'objRS5.Close
								'Set objRS5 = Nothing
						'End If

							If Len(Request.Form("txtNewDateScheduled"))>0  and  Request.Form("txtNewTestName")="Follow-up 6 mos" then

								Set objRS5 = Server.CreateObject("ADODB.Recordset")
								objRS5.Open "Select [6mosFollowupDate] from WorkupDonor Where ReferralID =" &lastReferralID&" ", oConn,1 , 3

								if len(objRS5("6mosFollowupDate"))>0 then

								else

								'Start building the SQL string to update table
								strSQL = "UPDATE WorkupDonor SET "

								'Add the value to the SQL string
								strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

								strSQL = strSQL & ", [6mosFollowupDate] = '"& Cstr(Date) & "' "

								strSQL = strSQL & ", [6mosFollowupAppointDate] = '"& Cstr(Request.Form("txtNewDateScheduled")) & "'"

								strSQL = strSQL & ", [6mosFollowupID] =  '"& Cstr(Request.Form("txtNewScheduledBy"))&"'"
								'Set the Where clause
								strSQL = strSQL & " Where (ReferralID =" & CStr(lastReferralID) &") "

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
								end If
								objRS5.Close
								Set objRS5 = Nothing
						End If

						If Len(Request.Form("txtNewDateScheduled"))>0  and  Request.Form("txtNewTestName")="Follow-up 1 yr" then

								Set objRS5 = Server.CreateObject("ADODB.Recordset")
								objRS5.Open "Select [1yrFollowupDate] from WorkupDonor Where ReferralID =" &lastReferralID&" ", oConn,1 , 3

								if len(objRS5("1yrFollowupDate"))>0 then

								else

								'Start building the SQL string to update table
								strSQL = "UPDATE WorkupDonor SET "

								'Add the value to the SQL string
								strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

								strSQL = strSQL & ", [1yrFollowupDate] = '"& Cstr(Date) & "' "

								strSQL = strSQL & ", [1yrFollowupAppointDate] = '"& Cstr(Request.Form("txtNewDateScheduled")) & "'"

								strSQL = strSQL & ", [1yrFollowupID] =  '"& Cstr(Request.Form("txtNewScheduledBy"))&"'"
								'Set the Where clause
								strSQL = strSQL & " Where (ReferralID =" & CStr(lastReferralID) &") "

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
								end If
								objRS5.Close
								Set objRS5 = Nothing
						End If

						If Len(Request.Form("txtNewDateScheduled"))>0  and  Request.Form("txtNewTestName")="Follow-up 2 yrs" then

								Set objRS5 = Server.CreateObject("ADODB.Recordset")
								objRS5.Open "Select [2yrsFollowupDate] from WorkupDonor Where ReferralID =" &lastReferralID&" ", oConn,1 , 3

								if len(objRS5("2yrsFollowupDate"))>0 then

								else

								'Start building the SQL string to update table
								strSQL = "UPDATE WorkupDonor SET "

								'Add the value to the SQL string
								strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

								strSQL = strSQL & ", [2yrsFollowupDate] = '"& Cstr(Date) & "' "

								strSQL = strSQL & ", [2yrsFollowupAppointDate] = '"& Cstr(Request.Form("txtNewDateScheduled")) & "'"

								strSQL = strSQL & ", [2yrsFollowupID] =  '"& Cstr(Request.Form("txtNewScheduledBy"))&"'"
								'Set the Where clause
								strSQL = strSQL & " Where (ReferralID =" & CStr(lastReferralID) &") "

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
								end If
								objRS5.Close
								Set objRS5 = Nothing
						End If

						'If Len(Request.Form("txtNewDateScheduled"))>0  and  Request.Form("txtNewTestName")="Nephrology Appoint" then

								'Set objRS5 = Server.CreateObject("ADODB.Recordset")
								'objRS5.Open "Select MSCVisitDate from WorkupDonor Where ReferralID =" &lastReferralID&" ", oConn,1 , 3

								'if len(objRS5("MSCVisitDate"))>0 then

								'else

								'Start building the SQL string to update table
								'strSQL = "UPDATE WorkupDonor SET "

								'Add the value to the SQL string
								'strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

								'strSQL = strSQL & ", MSCVisitDate = '"& Cstr(Date) & "' "

								'strSQL = strSQL & ", DonorAppointDate = '"& Cstr(Request.Form("txtNewDateScheduled")) & "'"

								'strSQL = strSQL & ", MSCVisitID =  '"& Cstr(Request.Form("txtNewScheduledBy"))&"'"
								'Set the Where clause
								'strSQL = strSQL & " Where (ReferralID =" & CStr(lastReferralID) &") "

								'Create the command object
								'	Set objCmd3 = Server.CreateObject("ADODB.Command")

								'Set the command object properties
								'Set objCmd3.ActiveConnection = oConn
								'objCmd3.CommandText = strSQL
								'objCmd3.CommandType = adCmdText

								'Execute the command
								'objCmd3.Execute

								'Close and dereference database objects
								'Set objCmd3 = Nothing
								'end If
								'objRS5.Close
								'Set objRS5 = Nothing
						'End If

						'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						If Request.Form("txtNewTestName")="Other" then
						strValues = "Values (" &CStr(lastReferralID) & ", 'Other specify' "
						Else
						strValues = "Values (" &CStr(lastReferralID) & ", '" & Cstr(Request.Form("txtNewTestName"))&"' "
						End If

						If Len(Request.Form("txtNewDateScheduled"))>0 Then
						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
						End If

						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

						strInsert = strInsert & ", AtUW"
						If Request.Form("txtNewScheduledBy")="1" then
						strValues = strValues &", 0 "
						Else
						strValues = strValues &", 1 "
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

						'Start building the SQL string
						strInsert = "Insert into TestScheduling (PatientID, TestName"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(Request.Form("txtNewTestName"))&"' "

						If Len(Request.Form("txtNewTestDueDate"))>0 Then
						strInsert = strInsert & ", TestDueDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
						End If


						If Len(Request.Form("txtNewDateScheduled"))>0 Then
						strInsert = strInsert & ", DateScheduled"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
						End If

						If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

						If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

						strInsert = strInsert & ", TestingSide"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "


						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

						strInsert = strInsert & ", ScheduledBy"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

						strInsert = strInsert & ", ReviewedBy"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

						strInsert = strInsert & ", Comments"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

						strInsert = strInsert & ", Indication"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

						strInsert = strInsert & ", RepeatIn"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

						strInsert = strInsert & ", Urgency"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

						strInsert = strInsert & ", EnteredBy"
						strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

						strInsert = strInsert & ", DateEntered"
						strValues = strValues &", '"&Date&"'"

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

					If Len(Request.Form("txtNewTestName2"))>0 and Len(Request.Form("txtNewTestDueDate"))>0 Then

						If Request.Form("txtNewTestingSide")="" then

						'Add a communication
						If Len(Request.Form("txtNewTestName3"))=0 then
						'Start building the SQL string
						strInsert = "Insert into Communication (PatientID "
						strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

						'Add the value if present
						strInsert = strInsert & ", ComDate"
						strValues = strValues &", '"&Date() & "' "

						strInsert = strInsert & ", EmployeeID"
						strValues = strValues &", '"& Cstr(objRS("EmployeeID")) & "' "

						strInsert = strInsert & ", Type"
						strValues = strValues &", 'Medical info' "

						strInsert = strInsert & ", Message"
						strValues = strValues &", 'Test requested: "&Request.Form("txtNewTestName")&" "&Request.Form("txtNewOther")&", "&Request.Form("txtNewTestName2")&" "&Request.Form("txtNewOther2")&". Due on "&Request.Form("txtNewTestDueDate")&".' "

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




						'If test is the Histocompatibility testing
						If Request.Form("txtNewTestName2")="Histocompatibility Testing" then

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'ABO, RH, HLA typing' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther2"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'PRA' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther2"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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


						'If test is the Hyper Coag work-up
						ElseIf Request.Form("txtNewTestName2")="Hyper Coag work-up" then

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Activated protein C resistance' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther2"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Anticardiolipin antibodies' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther2"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Anti-beta 2 glycoprotein' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther2"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Antithrombin III' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther2"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Factor V Leiden' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther2"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Homocysteine' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther2"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Lupus anticoagulant' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther2"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Protein C and S' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther2"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'PT/PTT' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther2"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Prothrombin DNA' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther2"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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










						'If test is the EKG,CXR,Urine Toxicology
						ElseIf Request.Form("txtNewTestName2")="EKG,CXR,Urine Toxicology" then

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'EKG' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther2"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'CXR' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther2"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Urine Toxicology' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther2"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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


						'All other test name

						Else

						'if donor side then add test to additional studies

						If Request.Form("txtNewTestingSide")="Donor" and Len(lastReferralID)>0 Then

						'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						If Request.Form("txtNewTestName2")="Other" then
						strValues = "Values (" &CStr(lastReferralID) & ", 'Other specify' "
						Else
						strValues = "Values (" &CStr(lastReferralID) & ", '" & Cstr(Request.Form("txtNewTestName2"))&"' "
						End If

						If Len(Request.Form("txtNewDateScheduled"))>0 Then
						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
						End If

						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther2")))&"' "

						strInsert = strInsert & ", AtUW"
						If Request.Form("txtNewScheduledBy")="1" then
						strValues = strValues &", 0 "
						Else
						strValues = strValues &", 1 "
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

						'Start building the SQL string
						strInsert = "Insert into TestScheduling (PatientID, TestName"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(Request.Form("txtNewTestName2"))&"' "

						If Len(Request.Form("txtNewTestDueDate"))>0 Then
						strInsert = strInsert & ", TestDueDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
						End If



						If Len(Request.Form("txtNewDateScheduled"))>0 Then
						strInsert = strInsert & ", DateScheduled"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
						End If

						If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

						If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

						strInsert = strInsert & ", TestingSide"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "


						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewOther2"))&"' "

						strInsert = strInsert & ", ScheduledBy"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

						strInsert = strInsert & ", ReviewedBy"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

						strInsert = strInsert & ", Comments"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

						strInsert = strInsert & ", Indication"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

						strInsert = strInsert & ", RepeatIn"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

						strInsert = strInsert & ", Urgency"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

						strInsert = strInsert & ", EnteredBy"
						strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

						strInsert = strInsert & ", DateEntered"
						strValues = strValues &", '"&Date&"'"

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

					If Len(Request.Form("txtNewTestName3"))>0 and Len(Request.Form("txtNewTestDueDate"))>0 Then

						If Request.Form("txtNewTestingSide")="" then

						'Add a communication
						If Len(Request.Form("txtNewTestName4"))=0 then
						'Start building the SQL string
						strInsert = "Insert into Communication (PatientID "
						strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

						'Add the value if present
						strInsert = strInsert & ", ComDate"
						strValues = strValues &", '"&Date() & "' "

						strInsert = strInsert & ", EmployeeID"
						strValues = strValues &", '"& Cstr(objRS("EmployeeID")) & "' "

						strInsert = strInsert & ", Type"
						strValues = strValues &", 'Medical info' "

						strInsert = strInsert & ", Message"
						strValues = strValues &", 'Test requested: "&Request.Form("txtNewTestName")&" "&Request.Form("txtNewOther")&", "&Request.Form("txtNewTestName2")&" "&Request.Form("txtNewOther2")&", "&Request.Form("txtNewTestName3")&" "&Request.Form("txtNewOther3")&".Due on "&Request.Form("txtNewTestDueDate")&".' "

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
						End IF
						End If




						'If test is the Histocompatibility testing
						If Request.Form("txtNewTestName3")="Histocompatibility Testing" then

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'ABO, RH, HLA typing' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther3"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'PRA' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther3"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

						'If test is the Hyper Coag work-up
						ElseIf Request.Form("txtNewTestName3")="Hyper Coag work-up" then

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Activated protein C resistance' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther3"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Anticardiolipin antibodies' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther3"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Anti-beta 2 glycoprotein' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther3"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Antithrombin III' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther3"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Factor V Leiden' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther3"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Homocysteine' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther3"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Lupus anticoagulant' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther3"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Protein C and S' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther3"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'PT/PTT' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther3"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Prothrombin DNA' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther3"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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


						'If test is the EKG,CXR,Urine Toxicology
						ElseIf Request.Form("txtNewTestName3")="EKG,CXR,Urine Toxicology" then

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'EKG' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther3"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'CXR' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther3"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Urine Toxicology' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther3"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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



						'All other test name

						Else
						'if donor side then add test to additional studies

						If Request.Form("txtNewTestingSide")="Donor" and Len(lastReferralID)>0 Then

						'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						If Request.Form("txtNewTestName3")="Other" then
						strValues = "Values (" &CStr(lastReferralID) & ", 'Other specify' "
						Else
						strValues = "Values (" &CStr(lastReferralID) & ", '" & Cstr(Request.Form("txtNewTestName3"))&"' "
						End If

						If Len(Request.Form("txtNewDateScheduled"))>0 Then
						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
						End If

						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther3")))&"' "

						strInsert = strInsert & ", AtUW"
						If Request.Form("txtNewScheduledBy")="1" then
						strValues = strValues &", 0 "
						Else
						strValues = strValues &", 1 "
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

						'Start building the SQL string
						strInsert = "Insert into TestScheduling (PatientID, TestName"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(Request.Form("txtNewTestName3"))&"' "

						If Len(Request.Form("txtNewTestDueDate"))>0 Then
						strInsert = strInsert & ", TestDueDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
						End If


						If Len(Request.Form("txtNewDateScheduled"))>0 Then
						strInsert = strInsert & ", DateScheduled"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
						End If

						If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

						If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

						strInsert = strInsert & ", TestingSide"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "


						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewOther3"))&"' "

						strInsert = strInsert & ", ScheduledBy"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

						strInsert = strInsert & ", ReviewedBy"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

						strInsert = strInsert & ", Comments"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

						strInsert = strInsert & ", Indication"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

						strInsert = strInsert & ", RepeatIn"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

						strInsert = strInsert & ", Urgency"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

						strInsert = strInsert & ", EnteredBy"
						strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

						strInsert = strInsert & ", DateEntered"
						strValues = strValues &", '"&Date&"'"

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

					If Len(Request.Form("txtNewTestName4"))>0 and Len(Request.Form("txtNewTestDueDate"))>0 Then

						If Request.Form("txtNewTestingSide")="" then

						'Add a communication
						If Len(Request.Form("txtNewTestName5"))=0 then
						'Start building the SQL string
						strInsert = "Insert into Communication (PatientID "
						strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

						'Add the value if present
						strInsert = strInsert & ", ComDate"
						strValues = strValues &", '"&Date() & "' "

						strInsert = strInsert & ", EmployeeID"
						strValues = strValues &", '"& Cstr(objRS("EmployeeID")) & "' "

						strInsert = strInsert & ", Type"
						strValues = strValues &", 'Medical info' "

						strInsert = strInsert & ", Message"
						strValues = strValues &", 'Test requested: "&Request.Form("txtNewTestName")&" "&Request.Form("txtNewOther")&", "&Request.Form("txtNewTestName2")&" "&Request.Form("txtNewOther2")&", "&Request.Form("txtNewTestName3")&" "&Request.Form("txtNewOther3")&", "&Request.Form("txtNewTestName4")&" "&Request.Form("txtNewOther4")&". Due on "&Request.Form("txtNewTestDueDate")&".' "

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




						'If test is the Histocompatibility testing
						If Request.Form("txtNewTestName4")="Histocompatibility Testing" then

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'ABO, RH, HLA typing' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther4"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'PRA' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther4"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

						'If test is the Hyper Coag work-up
						ElseIf Request.Form("txtNewTestName4")="Hyper Coag work-up" then

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Activated protein C resistance' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther4"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Anticardiolipin antibodies' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther4"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Anti-beta 2 glycoprotein' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther4"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Antithrombin III' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther4"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Factor V Leiden' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther4"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Homocysteine' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther4"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Lupus anticoagulant' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther4"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Protein C and S' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther4"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'PT/PTT' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther4"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Prothrombin DNA' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther4"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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



						'If test is the EKG,CXR,Urine Toxicology
						ElseIf Request.Form("txtNewTestName4")="EKG,CXR,Urine Toxicology" then

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'EKG' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther4"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'CXR' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther4"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Urine Toxicology' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther4"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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


						'All other test name

						Else

						'if donor side then add test to additional studies

						If Request.Form("txtNewTestingSide")="Donor" and Len(lastReferralID)>0 Then

						'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						If Request.Form("txtNewTestName4")="Other" then
						strValues = "Values (" &CStr(lastReferralID) & ", 'Other specify' "
						Else
						strValues = "Values (" &CStr(lastReferralID) & ", '" & Cstr(Request.Form("txtNewTestName4"))&"' "
						End If

						If Len(Request.Form("txtNewDateScheduled"))>0 Then
						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
						End If

						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther4")))&"' "

						strInsert = strInsert & ", AtUW"
						If Request.Form("txtNewScheduledBy")="1" then
						strValues = strValues &", 0 "
						Else
						strValues = strValues &", 1 "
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

						'Start building the SQL string
						strInsert = "Insert into TestScheduling (PatientID, TestName"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(Request.Form("txtNewTestName4"))&"' "

						If Len(Request.Form("txtNewTestDueDate"))>0 Then
						strInsert = strInsert & ", TestDueDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
						End If



						If Len(Request.Form("txtNewDateScheduled"))>0 Then
						strInsert = strInsert & ", DateScheduled"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
						End If

						If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

						If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

						strInsert = strInsert & ", TestingSide"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "


						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewOther4"))&"' "

						strInsert = strInsert & ", ScheduledBy"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

						strInsert = strInsert & ", ReviewedBy"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

						strInsert = strInsert & ", Comments"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

						strInsert = strInsert & ", Indication"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

						strInsert = strInsert & ", RepeatIn"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

						strInsert = strInsert & ", Urgency"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

						strInsert = strInsert & ", EnteredBy"
						strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

						strInsert = strInsert & ", DateEntered"
						strValues = strValues &", '"&Date&"'"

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

					If Len(Request.Form("txtNewTestName5"))>0 and Len(Request.Form("txtNewTestDueDate"))>0 Then

						If Request.Form("txtNewTestingSide")="" then

						'Add a communication

						'Start building the SQL string
						strInsert = "Insert into Communication (PatientID "
						strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

						'Add the value if present
						strInsert = strInsert & ", ComDate"
						strValues = strValues &", '"&Date() & "' "

						strInsert = strInsert & ", EmployeeID"
						strValues = strValues &", '"& Cstr(objRS("EmployeeID")) & "' "

						strInsert = strInsert & ", Type"
						strValues = strValues &", 'Medical info' "

						strInsert = strInsert & ", Message"
						strValues = strValues &", 'Test requested: "&Request.Form("txtNewTestName")&" "&Request.Form("txtNewOther")&", "&Request.Form("txtNewTestName2")&" "&Request.Form("txtNewOther2")&", "&Request.Form("txtNewTestName3")&" "&Request.Form("txtNewOther3")&", "&Request.Form("txtNewTestName4")&" "&Request.Form("txtNewOther4")&", "&Request.Form("txtNewTestName5")&" "&Request.Form("txtNewOther5")&". Due on "&Request.Form("txtNewTestDueDate")&".' "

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




						'If test is the Histocompatibility testing
						If Request.Form("txtNewTestName5")="Histocompatibility Testing" then

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'ABO, RH, HLA typing' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther5"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'PRA' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther5"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

						'If test is the Hyper Coag work-up
						ElseIf Request.Form("txtNewTestName5")="Hyper Coag work-up" then

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Activated protein C resistance' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther5"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Anticardiolipin antibodies' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther5"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Anti-beta 2 glycoprotein' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther5"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Antithrombin III' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther5"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Factor V Leiden' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther5"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Homocysteine' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther5"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Lupus anticoagulant' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther5"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Protein C and S' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther5"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'PT/PTT' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther5"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Prothrombin DNA' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther5"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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


						'If test is the EKG,CXR,Urine Toxicology
						ElseIf Request.Form("txtNewTestName5")="EKG,CXR,Urine Toxicology" then

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'EKG' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If


									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther5"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'CXR' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther5"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "


									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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

									'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Urine Toxicology' "

									If Len(Request.Form("txtNewTestDueDate"))>0 Then
									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
									End If



									If Len(Request.Form("txtNewDateScheduled"))>0 Then
									strInsert = strInsert & ", DateScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

									If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "

									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewOther5"))&"' "

									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

									strInsert = strInsert & ", Comments"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

									strInsert = strInsert & ", Indication"
									strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

									strInsert = strInsert & ", RepeatIn"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"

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



						'All other test name

						Else

						'if donor side then add test to additional studies

						If Request.Form("txtNewTestingSide")="Donor" and Len(lastReferralID)>0 Then

						'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						If Request.Form("txtNewTestName5")="Other" then
						strValues = "Values (" &CStr(lastReferralID) & ", 'Other specify' "
						Else
						strValues = "Values (" &CStr(lastReferralID) & ", '" & Cstr(Request.Form("txtNewTestName5"))&"' "
						End If

						If Len(Request.Form("txtNewDateScheduled"))>0 Then
						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
						End If

						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther5")))&"' "

						strInsert = strInsert & ", AtUW"
						If Request.Form("txtNewScheduledBy")="1" then
						strValues = strValues &", 0 "
						Else
						strValues = strValues &", 1 "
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

						'Start building the SQL string
						strInsert = "Insert into TestScheduling (PatientID, TestName"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(Request.Form("txtNewTestName5"))&"' "

						If Len(Request.Form("txtNewTestDueDate"))>0 Then
						strInsert = strInsert & ", TestDueDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTestDueDate"))&"' "
						End If



						If Len(Request.Form("txtNewDateScheduled"))>0 Then
						strInsert = strInsert & ", DateScheduled"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDateScheduled"))&"' "
						End If

						If Len(Request.Form("txtNewTimeScheduled"))>0 Then
									strInsert = strInsert & ", TImeScheduled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeScheduled"))&"' "
									End If

						If Len(Request.Form("txtNewDateCancelled"))>0 Then
									strInsert = strInsert & ", DateCancelled"
									strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCancelled"))&"' "
									End If

						strInsert = strInsert & ", TestingSide"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTestingSide"))&"' "


						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewOther5"))&"' "

						strInsert = strInsert & ", ScheduledBy"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewScheduledBy"))&"' "

						strInsert = strInsert & ", ReviewedBy"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewReviewedBy"))&"' "

						strInsert = strInsert & ", Comments"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

						strInsert = strInsert & ", Indication"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewIndication")))&"' "

						strInsert = strInsert & ", RepeatIn"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewRepeatIn"))&"' "

						strInsert = strInsert & ", Urgency"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewUrgency"))&"' "

						strInsert = strInsert & ", EnteredBy"
						strValues = strValues &", '"& Cstr(ObjRS("EmployeeID"))&"'"

						strInsert = strInsert & ", DateEntered"
						strValues = strValues &", '"&Date&"'"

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


					objRS1.Close
					Set objRS1 = Nothing


				End If

					Set objCmd4 = Server.CreateObject("ADODB.command")
					Set objParm4 = Server.CreateObject("ADODB.Parameter")
					Set objRS4 = Server.CreateObject("ADODB.recordset")

					Set objCmd4.ActiveConnection = oConn

					If Request.Form("Prior2016")="True" then
					objCmd4.CommandText = "qTestSchedulePrior"
					Else
					objCmd4.CommandText = "qTestSchedule"
					End If

					objCmd4.CommandType = adCmdStoredProc

					objParm4.Name = "IDPatient"
					objParm4.Type = adInteger
					objParm4.Direction = adParamInput
					objParm4.Value = Request.QueryString("ID")

					objCmd4.Parameters.Append objParm4

					Set objRS4 = objCmd4.Execute%>


					<%

					Dim LastLabsDate
					Dim sql
					Dim MindRS
					Dim MindRS1
					Dim MRN
					Dim objRSLabs
					Dim HRisk
					MRN = "U" & Replace(objRS2("HospitalNum"),"-","")
                    LastLabsDate = ""

                    set objRSLabs = Server.CreateObject("ADODB.Recordset")
				    objRSLabs.Open "Select isnull(max(LabDate),'1/1/1900') as maxlabdate From LabValues Where PatientID="&Request.QueryString("ID")&"  and LabNum in ('61','62','65','113','148') " , oConn, 1, 3

                    sql = "SELECT maxDt=isnull(max(l.collect_dttm),'1/1/1900')" & _
		             " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
	            	" WHERE i1.id = '" & MRN & "'" & _
	            	" AND i1.ent_id = i2.ent_id" & _
	            	" AND i2.id = l.pat_no" & _
	            	" AND l.test_mcode IN ('BCAB','BSAB','H12ER','HBVPQR','HCQNR')"

					Set MindRS = conn_mind.Execute(sql)
					    maxcollectdate = mindRS("maxDt")
					Set mindRS1 = conn_mindh.Execute(sql)
		                maxcollectdate1 = mindRS1("maxDt")

					If CDate(maxcollectdate) > CDate(maxcollectdate1) And CDate(maxcollectdate) > CDate(objRSLabs("maxlabdate")) Then
		                LastLabsDate = maxcollectdate
		            ElseIf CDate(maxcollectdate1) > CDate(maxcollectdate) And CDate(maxcollectdate1) > CDate(objRSLabs("maxlabdate")) Then
		                LastLabsDate = maxcollectdate1
		            Else
		                 LastLabsDate = objRSLabs("maxlabdate")
		            End If


                    objRSLabs.Close
					Set objRSLabs = Nothing
                    MindRS1.Close
					Set MindRS1 = Nothing
					MindRS.Close
					Set MindRS = Nothing


					     Set objRS15 =  Server.CreateObject("ADODB.Recordset")
					    objRS15.Open "Select* from Reminder where PatientID = " &Request.QueryString("ID")&" and Reminder ='1-3 months high risk post-transplant labs due' ", oConn, 1, 3
					    If not objRS15.EOF then
					    if Datediff("m",objRS15("ReminderDate"), Date())<5 and  Datediff("d",objRS15("ReminderDate"), LastLabsDate)<-60 then
					    HRisk = HRisk&"3 months high risk post-transplant labs due on "&objRS15("ReminderDate")&" <br>"
					    End IF
					    End IF
					    objRS15.Close
					    Set objRS15 = Nothing

					    Set objRS15 =  Server.CreateObject("ADODB.Recordset")
					    objRS15.Open "Select* from Reminder where PatientID = " &Request.QueryString("ID")&" and Reminder ='12 months high risk post-transplant labs due' ", oConn, 1, 3
					    If not objRS15.EOF then
					    if Datediff("m",objRS15("ReminderDate"), Date())>=-4 and  Datediff("d",objRS15("ReminderDate"), LastLabsDate)<-60 then
					    HRisk = HRisk&"12 months high risk post-transplant labs due on "&objRS15("ReminderDate")&" <br>"
					    End IF
						End If
					    objRS15.Close
					    Set objRS15 = Nothing



					    %>

					    <br /><Font color="orange"  size=3><b><%=HRisk%></b></Font>


					<%if not objRS.EOF then%>

					<%If Request.Form("btnSubmit") = "Save" Then %>
					<font color=red>PAGE HAS SAVED!</font>
					<%end if %>

					<form action="TestSchedule.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form5">
					<b>Comment:	</b><input type=text style="background-color:yellow" name="txtSchedulingComment" value="<%=objRS2("SchedulingComment") %>" size=75 >
					<br>
					<b>Insurance Comment:	</b><input type=text style="background-color:yellow" name="txtSchedulingInsComment" value="<%=objRS2("SchedulingInsComment") %>" size=65 >
					<br>
					<br>
					<input type=checkbox name=txtEPICLabOrders value=1 <%If objRS2("EPICLabOrders")=True then Response.Write "CHECKED"%> ID="Checkbox288"><font color=green>EPIC Standing Lab Orders end date: </font><input type=text name=txtEPICLabOrdersDate size=8 onBlur="validate_date(this,'EPICLabOrders Date')" maxlength=10 value=<%=objRS2("EPICLabOrdersDate")%> ><input type=text name=txtEPICLabOrdersDetail size=30  maxlength=400 value="<%=objRS2("EPICLabOrdersDetail")%>">
					<br><input type=checkbox name=txtLocalLabOrders value=1 <%If objRS2("LocalLabOrders")=True then Response.Write "CHECKED"%> ID="Checkbox289" ><font color=green>Local Standing Lab Orders start date: </font><input type=text name=txtLocalLabOrdersDate size=8 onBlur="validate_date(this,'LocalLabOrders Date')" maxlength=10 value=<%=objRS2("LocalLabOrdersDate")%>><input type=text name=txtLocalLabOrdersDetail size=30  maxlength=400 value="<%=objRS2("LocalLabOrdersDetail")%>">

					<input type="hidden" name="txtSchedulorID" value="<%=objRS("EmployeeID")%>" >
					<input type=submit name=btnSubmit value="Add" ID="Submit18" >
					</form>
					<hr />
					<form action="listTestSchedulorNotif.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form4">
					<b>See Your Reminders/Letters Needed:	</b>
					<input type="hidden" name="txtSchedulorID" value="<%=objRS("EmployeeID")%>" ID="Hidden26">
					<input type=submit name=btnSubmit value="GO" ID="Submit10">
					&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
					<a href=<%=Session("max2Url")%>processMsc.aspx?page=allergy/allergy.jsp|personMRN=<%=MRN%>|hospCode=U target=mindscapeFrame>See Allergies</a>
					&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
					<%if not objRS6.EOF then %>
					<i>Liver Dx Codes: <font color = "purple"><%=objRS6("PrimDxSpecify")&" "&objRS6("SecDxSpecify")%></i></font>
					<%end if %>
					</form>


					<%end if %>
					<font face="Arial Black">List of Tests</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td bgcolor="#dbdbdb"  align="center"><font size=-2>Delete</td>
								<td bgcolor="#dbdbdb"  align="center"><font size=-2>Testing Side <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb"  align="center"><font size=-2>Test Status</td>
								<td bgcolor="#dbdbdb"  align="center"><font size=-2>Entered by</td>
								<td bgcolor="#dbdbdb"  align="center"><font size=-2>Fin Auth<br>Request Date</td>
							    <td bgcolor="#dbdbdb"  align="center"><font size=-2>Test Name <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb"  align="center"><font size=-2>Urgency</td>
								<td bgcolor="#dbdbdb"  align="center"><font size=-2>Due Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb"  align="center"><font size=-2>Repeat in</td>
								<td bgcolor="#dbdbdb"  align="center"><font size=-2>__________Medical Reason__________</td>
								<td bgcolor="#dbdbdb"  align="center"><font size=-2>Physician Ordered</td>
								<td bgcolor="#dbdbdb"  align="center"><font size=-2>Person to Schedule</td>
								<td bgcolor="#dbdbdb"  align="center"><font size=-2>Appointment Date</td>
								<td bgcolor="#dbdbdb"  align="center"><font size=-2>Appointment Time</td>
								<td bgcolor="#dbdbdb"  align="center"><font size=-2>Date Cancelled</td>
								<td bgcolor="#dbdbdb"  align="center"><font size=-2>Uncheck to do Letter</font></td>
								<td bgcolor="#dbdbdb"  align="center"><font size=-2>Result Sent</font></td>
								<td bgcolor="#dbdbdb"  align="center"><font size=-2>Comments</td>

							</tr>
							<%If Request.Form("ActionSubmitArea")="Next" and Len(Request.Form("txtNewTestingSide"))>0 then%>

								<form onsubmit="return formvalidation(this)" action=testSchedule.asp?ID=<%=Request.QueryString("ID")%> method=post name=frmDisplay ID="Form2">
									<input type="hidden" name="Action" value="Update" ID="Hidden1">
									<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save" ID="Submit3">
								<Input Type="reset" Value="Reset" ID="Reset2" NAME="Reset1">
								<%end If%>
								<b><input type=checkbox name=txtCrOver value=1 <% If objRS2("CrOver") Then Response.Write "CHECKED"%> ID="Checkbox28">Creatinine value over 1.2
									<input type=checkbox name=txtContrastAllergy value=1 <% If objRS2("ContrastAllergy") Then Response.Write "CHECKED"%> ID="Checkbox2">Contrast dye allergy

									<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							        objRS3.Open "Select Name, UPIN from Attendings where HepAdvocate=1 ORDER BY Name", Oconn, 1, 3%>
									<font color = "purple"> Hep. Advocate: Dr. <select name=cboHepUPIN >
							        <option></option>
							        <%
							        'Loop through the recordset adding each coordinators to the combo box
							        if not objRS6.EOF then
							                Do While Not objRS3.EOF%>
							                <option value="<%=objRS3("UPIN")%>" <% If objRS6("HepUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
							                <%=objRS3("Name")%></option>
							                <%
							                objRS3.MoveNext
							                Loop
							        Else
							            Do While Not objRS3.EOF%>
							                <option value="<%=objRS3("UPIN")%>"><%=objRS3("Name")%></option>
							                <%
							                objRS3.MoveNext
							                Loop


							        End If

							        'Close and dereference database objects
							        objRS3.Close
							        Set objRS3 = Nothing

							        %>

							        </select>
									</font>
									</b>

									 <tr><td>&nbsp;</td>
									<td align="center"><font size=-2><input type="hidden" name="txtNewTestingSide" value="<%=Request.Form("txtNewTestingSide")%>" ID="Hidden2">
								<%=Request.Form("txtNewTestingSide")%></td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									 <td>&nbsp;</td>
							<%If Request.Form("txtNewTestingSide")="Pre KP Tx" then%>
							   
								<td align="center"><font size=-2><Select style="font-size: 6.5pt" name=txtNewTestName ID="Select4">
											<Option>
											<Option>Standard Work-up
											<option>
											<Option>24CrCL/Total Protein
											<Option>3hr oral glucose tolerance testBeta HCG
											<Option>6min Walk
											<Option>ABO
											<option>Abdominal CT
											<option>Abdomen/Pelvis CT											
											<Option>Abdominal MRI
											<option>Abdominal US
											<Option>ABGs
											<Option>Allergy Consult
											<Option>Bariatric Surgery Consult
											<Option>Brain MRI
											<Option>BVI&Uroflow
											<Option>Cardiac Consult
											<Option>Cardiac MRI
											<Option>Cardiac Stress
											<Option>Cardiac Stress Part 1
											<Option>Cardiac Stress Part 2
											<Option>Chest CT
											<Option>Chest/Abdomen CT
											<Option>CMV Immune Status
											<Option>Colonoscopy
											<Option>Coronary Angio
											<Option>CT Aortogram
											<option>CT KUB
											<Option>CXR
											<Option>Cystoscopy with bilateral retrograde
											<Option>Dental
											<Option>Dexascan
											<Option>Diabetic Care Center Consult
											<Option>Duplex Carotid Arterial
											<Option>Duplex Iliac, Low Ext Artery
											<Option>Duplex Carotid Iliac, Low Ext Artery
											<Option>EBV Immune Status
											<Option>ECHO
											<Option>ECHO (Edmonds)
											<Option>EGD
											<Option>EKG
											<Option>ENT Consult
											<Option>EUS
											<Option>GFR
											<Option>GI Consult
											<Option>HBV PCR (if core or antigen +)
											<Option>HCV RNA (if HCV+)
											<Option>Head CT
											<Option>Hematology Consult
											<Option>Hep A
											<Option>Hepatitis A,B,C Panel
											<Option>Hepatology Consult
											<Option>Heptovax
											<Option>HIC PCR
											<Option>HIV 1&2 EIA
											<Option>HLA Testing
											<Option>HPV
											<Option>HSV 1&2
											<Option>Hyper Coag work-up
											<Option>ID Consult
											<Option>Influenza
											<Option>Initial Crossmatch and HLA Testing
											<Option>Iothalamate
											<Option>KUB
											<Option>Lab draw
											<Option>Mammogram
											<Option>MORL
											<Option>Neck CT
											<Option>Nephrology Visit
											<Option>Neurology Consult
											<Option>Nutritional Consult
											<Option>Oncology Consult
											<Option>Ophthalmology
											<Option>Pap Smear
											<Option>Pelvis CT
											<Option>Pelvis MRI
											<Option>PET CT
											<Option>PFT
											<Option>Pneumovax
											<Option>PPD skin test
											<Option>Prostate Cancer - Surveillance
											<Option>Prostate Cancer - Prostatectomy
											<Option>Prostate Cancer - Radiation
											<Option>Prostate Specific Antigen
											<Option>Psych Consult
											<Option>Pulmonary Consult
											<Option>Quantiferon - QFTB
											<Option>Social Work
											<Option>Stool Guiac x3
											<Option>Renal US
											<Option>Tetanus
											<Option>Thyroid Function test
											<Option>Thyroid Sestamibi
											<Option>Thyroid US
											<Option>Toxicology screening
											<Option>Tx Surgeon Visit
											<Option>Tx Surgeon Visit (8th floor)
											<Option>Tx Team Visit
											<Option>Tx Team Visit (8th floor)
											<Option>Urodynamics
											<Option>Urology Consult
											<Option>Vaccinations
											<Option>VCUG
											<Option>VZV Immune Status
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther maxlength=500 size=20 ID="Text2">
											<Select style="font-size: 6.5pt" name=txtNewTestName2 ID="Select31">
											<Option>
											<Option>Standard Work-up
											<option>
											<Option>24CrCL/Total Protein
											<Option>3hr oral glucose tolerance testBeta HCG
											<Option>6min Walk
											<Option>ABO
											<option>Abdominal CT
											<option>Abdomen/Pelvis CT											
											<Option>Abdominal MRI
											<option>Abdominal US
											<Option>ABGs
											<Option>Allergy Consult
											<Option>Bariatric Surgery Consult
											<Option>Brain MRI
											<Option>BVI&Uroflow
											<Option>Cardiac Consult
											<Option>Cardiac MRI
											<Option>Cardiac Stress
											<Option>Cardiac Stress Part 1
											<Option>Cardiac Stress Part 2
											<Option>Chest CT
											<Option>Chest/Abdomen CT
											<Option>CMV Immune Status
											<Option>Colonoscopy
											<Option>Coronary Angio
											<Option>CT Aortogram
											<option>CT KUB
											<Option>CXR
											<Option>Cystoscopy with bilateral retrograde
											<Option>Dental
											<Option>Dexascan
											<Option>Diabetic Care Center Consult
											<Option>Duplex Carotid Arterial
											<Option>Duplex Iliac, Low Ext Artery
											<Option>Duplex Carotid Iliac, Low Ext Artery
											<Option>EBV Immune Status
											<Option>ECHO
											<Option>ECHO (Edmonds)
											<Option>EGD
											<Option>EKG
											<Option>ENT Consult
											<Option>EUS
											<Option>GFR
											<Option>GI Consult
											<Option>HBV PCR (if core or antigen +)
											<Option>HCV RNA (if HCV+)
											<Option>Head CT
											<Option>Hematology Consult
											<Option>Hep A
											<Option>Hepatitis A,B,C Panel
											<Option>Hepatology Consult
											<Option>Heptovax
											<Option>HIC PCR
											<Option>HIV 1&2 EIA
											<Option>HLA Testing
											<Option>HPV
											<Option>HSV 1&2
											<Option>Hyper Coag work-up
											<Option>ID Consult
											<Option>Influenza
											<Option>Initial Crossmatch and HLA Testing
											<Option>Iothalamate
											<Option>KUB
											<Option>Lab draw
											<Option>Mammogram
											<Option>MORL
											<Option>Neck CT
											<Option>Nephrology Visit
											<Option>Neurology Consult
											<Option>Nutritional Consult
											<Option>Oncology Consult
											<Option>Ophthalmology
											<Option>Pap Smear
											<Option>Pelvis CT
											<Option>Pelvis MRI
											<Option>PET CT
											<Option>PFT
											<Option>Pneumovax
											<Option>PPD skin test
											<Option>Prostate Cancer - Surveillance
											<Option>Prostate Cancer - Prostatectomy
											<Option>Prostate Cancer - Radiation
											<Option>Prostate Specific Antigen
											<Option>Psych Consult
											<Option>Pulmonary Consult
											<Option>Quantiferon - QFTB
											<Option>Social Work
											<Option>Stool Guiac x3
											<Option>Renal US
											<Option>Tetanus
											<Option>Thyroid Function test
											<Option>Thyroid Sestamibi
											<Option>Thyroid US
											<Option>Toxicology screening
											<Option>Tx Surgeon Visit
											<Option>Tx Surgeon Visit (8th floor)
											<Option>Tx Team Visit
											<Option>Tx Team Visit (8th floor)
											<Option>Urodynamics
											<Option>Urology Consult
											<Option>Vaccinations
											<Option>VCUG
											<Option>VZV Immune Status
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther2 maxlength=500 size=20 ID="Text31">
											<Select style="font-size: 6.5pt" name=txtNewTestName3 ID="Select32">
											<Option>
											<Option>Standard Work-up
											<option>
											<Option>24CrCL/Total Protein
											<Option>3hr oral glucose tolerance testBeta HCG
											<Option>6min Walk
											<Option>ABO
											<option>Abdominal CT
											<option>Abdomen/Pelvis CT											
											<Option>Abdominal MRI
											<option>Abdominal US
											<Option>ABGs
											<Option>Allergy Consult
											<Option>Bariatric Surgery Consult
											<Option>Brain MRI
											<Option>BVI&Uroflow
											<Option>Cardiac Consult
											<Option>Cardiac MRI
											<Option>Cardiac Stress
											<Option>Cardiac Stress Part 1
											<Option>Cardiac Stress Part 2
											<Option>Chest CT
											<Option>Chest/Abdomen CT
											<Option>CMV Immune Status
											<Option>Colonoscopy
											<Option>Coronary Angio
											<Option>CT Aortogram
											<option>CT KUB
											<Option>CXR
											<Option>Cystoscopy with bilateral retrograde
											<Option>Dental
											<Option>Dexascan
											<Option>Diabetic Care Center Consult
											<Option>Duplex Carotid Arterial
											<Option>Duplex Iliac, Low Ext Artery
											<Option>Duplex Carotid Iliac, Low Ext Artery
											<Option>EBV Immune Status
											<Option>ECHO
											<Option>ECHO (Edmonds)
											<Option>EGD
											<Option>EKG
											<Option>ENT Consult
											<Option>EUS
											<Option>GFR
											<Option>GI Consult
											<Option>HBV PCR (if core or antigen +)
											<Option>HCV RNA (if HCV+)
											<Option>Head CT
											<Option>Hematology Consult
											<Option>Hep A
											<Option>Hepatitis A,B,C Panel
											<Option>Hepatology Consult
											<Option>Heptovax
											<Option>HIC PCR
											<Option>HIV 1&2 EIA
											<Option>HLA Testing
											<Option>HPV
											<Option>HSV 1&2
											<Option>Hyper Coag work-up
											<Option>ID Consult
											<Option>Influenza
											<Option>Initial Crossmatch and HLA Testing
											<Option>Iothalamate
											<Option>KUB
											<Option>Lab draw
											<Option>Mammogram
											<Option>MORL
											<Option>Neck CT
											<Option>Nephrology Visit
											<Option>Neurology Consult
											<Option>Nutritional Consult
											<Option>Oncology Consult
											<Option>Ophthalmology
											<Option>Pap Smear
											<Option>Pelvis CT
											<Option>Pelvis MRI
											<Option>PET CT
											<Option>PFT
											<Option>Pneumovax
											<Option>PPD skin test
											<Option>Prostate Cancer - Surveillance
											<Option>Prostate Cancer - Prostatectomy
											<Option>Prostate Cancer - Radiation
											<Option>Prostate Specific Antigen
											<Option>Psych Consult
											<Option>Pulmonary Consult
											<Option>Quantiferon - QFTB
											<Option>Social Work
											<Option>Stool Guiac x3
											<Option>Renal US
											<Option>Tetanus
											<Option>Thyroid Function test
											<Option>Thyroid Sestamibi
											<Option>Thyroid US
											<Option>Toxicology screening
											<Option>Tx Surgeon Visit
											<Option>Tx Surgeon Visit (8th floor)
											<Option>Tx Team Visit
											<Option>Tx Team Visit (8th floor)
											<Option>Urodynamics
											<Option>Urology Consult
											<Option>Vaccinations
											<Option>VCUG
											<Option>VZV Immune Status
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther3 maxlength=500 size=20 ID="Text32">
											<Select style="font-size: 6.5pt" name=txtNewTestName4 ID="Select33">
											<Option>
											<Option>Standard Work-up
											<option>
											<Option>24CrCL/Total Protein
											<Option>3hr oral glucose tolerance testBeta HCG
											<Option>6min Walk
											<Option>ABO
											<option>Abdominal CT
											<option>Abdomen/Pelvis CT											
											<Option>Abdominal MRI
											<option>Abdominal US
											<Option>ABGs
											<Option>Allergy Consult
											<Option>Bariatric Surgery Consult
											<Option>Brain MRI
											<Option>BVI&Uroflow
											<Option>Cardiac Consult
											<Option>Cardiac MRI
											<Option>Cardiac Stress
											<Option>Cardiac Stress Part 1
											<Option>Cardiac Stress Part 2
											<Option>Chest CT
											<Option>Chest/Abdomen CT
											<Option>CMV Immune Status
											<Option>Colonoscopy
											<Option>Coronary Angio
											<Option>CT Aortogram
											<option>CT KUB
											<Option>CXR
											<Option>Cystoscopy with bilateral retrograde
											<Option>Dental
											<Option>Dexascan
											<Option>Diabetic Care Center Consult
											<Option>Duplex Carotid Arterial
											<Option>Duplex Iliac, Low Ext Artery
											<Option>Duplex Carotid Iliac, Low Ext Artery
											<Option>EBV Immune Status
											<Option>ECHO
											<Option>ECHO (Edmonds)
											<Option>EGD
											<Option>EKG
											<Option>ENT Consult
											<Option>EUS
											<Option>GFR
											<Option>GI Consult
											<Option>HBV PCR (if core or antigen +)
											<Option>HCV RNA (if HCV+)
											<Option>Head CT
											<Option>Hematology Consult
											<Option>Hep A
											<Option>Hepatitis A,B,C Panel
											<Option>Hepatology Consult
											<Option>Heptovax
											<Option>HIC PCR
											<Option>HIV 1&2 EIA
											<Option>HLA Testing
											<Option>HPV
											<Option>HSV 1&2
											<Option>Hyper Coag work-up
											<Option>ID Consult
											<Option>Influenza
											<Option>Initial Crossmatch and HLA Testing
											<Option>Iothalamate
											<Option>KUB
											<Option>Lab draw
											<Option>Mammogram
											<Option>MORL
											<Option>Neck CT
											<Option>Nephrology Visit
											<Option>Neurology Consult
											<Option>Nutritional Consult
											<Option>Oncology Consult
											<Option>Ophthalmology
											<Option>Pap Smear
											<Option>Pelvis CT
											<Option>Pelvis MRI
											<Option>PET CT
											<Option>PFT
											<Option>Pneumovax
											<Option>PPD skin test
											<Option>Prostate Cancer - Surveillance
											<Option>Prostate Cancer - Prostatectomy
											<Option>Prostate Cancer - Radiation
											<Option>Prostate Specific Antigen
											<Option>Psych Consult
											<Option>Pulmonary Consult
											<Option>Quantiferon - QFTB
											<Option>Social Work
											<Option>Stool Guiac x3
											<Option>Renal US
											<Option>Tetanus
											<Option>Thyroid Function test
											<Option>Thyroid Sestamibi
											<Option>Thyroid US
											<Option>Toxicology screening
											<Option>Tx Surgeon Visit
											<Option>Tx Surgeon Visit (8th floor)
											<Option>Tx Team Visit
											<Option>Tx Team Visit (8th floor)
											<Option>Urodynamics
											<Option>Urology Consult
											<Option>Vaccinations
											<Option>VCUG
											<Option>VZV Immune Status
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther4 maxlength=500 size=20 ID="Text33">
											<Select style="font-size: 6.5pt" name=txtNewTestName5 ID="Select34">
											<Option>
											<Option>Standard Work-up
											<option>
											<Option>24CrCL/Total Protein
											<Option>3hr oral glucose tolerance testBeta HCG
											<Option>6min Walk
											<Option>ABO
											<option>Abdominal CT
											<option>Abdomen/Pelvis CT											
											<Option>Abdominal MRI
											<option>Abdominal US
											<Option>ABGs
											<Option>Allergy Consult
											<Option>Bariatric Surgery Consult
											<Option>Brain MRI
											<Option>BVI&Uroflow
											<Option>Cardiac Consult
											<Option>Cardiac MRI
											<Option>Cardiac Stress
											<Option>Cardiac Stress Part 1
											<Option>Cardiac Stress Part 2
											<Option>Chest CT
											<Option>Chest/Abdomen CT
											<Option>CMV Immune Status
											<Option>Colonoscopy
											<Option>Coronary Angio
											<Option>CT Aortogram
											<option>CT KUB
											<Option>CXR
											<Option>Cystoscopy with bilateral retrograde
											<Option>Dental
											<Option>Dexascan
											<Option>Diabetic Care Center Consult
											<Option>Duplex Carotid Arterial
											<Option>Duplex Iliac, Low Ext Artery
											<Option>Duplex Carotid Iliac, Low Ext Artery
											<Option>EBV Immune Status
											<Option>ECHO
											<Option>ECHO (Edmonds)
											<Option>EGD
											<Option>EKG
											<Option>ENT Consult
											<Option>EUS
											<Option>GFR
											<Option>GI Consult
											<Option>HBV PCR (if core or antigen +)
											<Option>HCV RNA (if HCV+)
											<Option>Head CT
											<Option>Hematology Consult
											<Option>Hep A
											<Option>Hepatitis A,B,C Panel
											<Option>Hepatology Consult
											<Option>Heptovax
											<Option>HIC PCR
											<Option>HIV 1&2 EIA
											<Option>HLA Testing
											<Option>HPV
											<Option>HSV 1&2
											<Option>Hyper Coag work-up
											<Option>ID Consult
											<Option>Influenza
											<Option>Initial Crossmatch and HLA Testing
											<Option>Iothalamate
											<Option>KUB
											<Option>Lab draw
											<Option>Mammogram
											<Option>MORL
											<Option>Neck CT
											<Option>Nephrology Visit
											<Option>Neurology Consult
											<Option>Nutritional Consult
											<Option>Oncology Consult
											<Option>Ophthalmology
											<Option>Pap Smear
											<Option>Pelvis CT
											<Option>Pelvis MRI
											<Option>PET CT
											<Option>PFT
											<Option>Pneumovax
											<Option>PPD skin test
											<Option>Prostate Cancer - Surveillance
											<Option>Prostate Cancer - Prostatectomy
											<Option>Prostate Cancer - Radiation
											<Option>Prostate Specific Antigen
											<Option>Psych Consult
											<Option>Pulmonary Consult
											<Option>Quantiferon - QFTB
											<Option>Social Work
											<Option>Stool Guiac x3
											<Option>Renal US
											<Option>Tetanus
											<Option>Thyroid Function test
											<Option>Thyroid Sestamibi
											<Option>Thyroid US
											<Option>Toxicology screening
											<Option>Tx Surgeon Visit
											<Option>Tx Surgeon Visit (8th floor)
											<Option>Tx Team Visit
											<Option>Tx Team Visit (8th floor)
											<Option>Urodynamics
											<Option>Urology Consult
											<Option>Vaccinations
											<Option>VCUG
											<Option>VZV Immune Status
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther5 maxlength=500 size=20 ID="Text34">
											</td>
								<%ElseIf Request.Form("txtNewTestingSide")="Pre Liver Tx" then%>
								<td align="center"><font size=-2><Select style="font-size: 6.5pt" name=txtNewTestName ID="Select2">
											<Option>
											<Option>Social Work Evaluation
											<Option>Social Work Follow-up
											<Option>Nutritional Follow-up
											<Option>
											<Option>Full Work-up
											<Option>HCC Full Work-up
											<Option>Insurance based studies
											<Option>Fat Soluble Vitamins for PSC/PBC
											<Option>
											<Option>EKG,CXR,Urine Toxicology
											<Option>
											<Option>1st ABO
											<Option>2nd ABO
											<Option>24CrCL/Total Protein
											<Option>Abdominal CT Multi-phase
											<Option>Abdominal CT Multi-phase/Pelvis CT
											<Option>Abdominal CT (Bellevue)
											<Option>Abdominal CT (Roosevelt)
											<Option>Abdominal CT
											<Option>Abdomen/Chest/Pelvis CT
											<Option>Abdomen/Chest CT
											<Option>Abdomen/Pelvis CT with contrast
											<Option>Abdominal MRI Multi-phase
											<Option>Abdominal MRI (Bellevue)
											<Option>Abdominal MRI (Roosevelt)
											<Option>Abdominal MRI
											<Option>Abdominal US
											<Option>Abdominal US (Bellevue)
											<Option>Abdominal US (Roosevelt)
											<Option>Abdominal US contrast enhanced
											<Option>Abdominal US guided Liver Bx
											<Option>ABGs
											<Option>Admitting Office
											<Option>AFP
											<Option>Bone and Joint Consultation
											<Option>Bone Scan part 1
											<Option>Bone Scan part 2
											<Option>Blood draw
											<Option>Blood draw (Bellevue)
											<Option>Blood draw (Roosevelt)
											<Option>Brain MRI
											<Option>Bubble Study
											<Option>Cardiac Consult
											<Option>Cardiac MRI
											<Option>Cardiac Stress Test
											<Option>Cardiac Stress (day 1)
											<Option>Cardiac Stress (day 2)
											<Option>Carotid Dopplers
											<Option>Chest CT
											<Option>Chest CT (Roosevelt)
											<Option>Colonoscopy
											<Option>Coronary Angio
											<Option>CT of Head
											<Option>CT KUB
											<Option>CTA of Abdomen-4 phase
											<Option>CXR
											<Option>CXR (Roosevelt)
											<Option>Dexascan
											<Option>Dermatology Consult
											<Option>Diabetic Care Center Consult
											<Option>Digestive Disease Consult
											<Option>Dobutamine Stress Echo
											<Option>EBV PCR
											<Option>EGD
											<Option>EKG
											<Option>EKG (Bellevue)
											<Option>ECHO
											<Option>ECHO (Bellevue)
											<Option>ECHO (Edmonds)
											<Option>ECHO/Bubble Study
											<Option>Endocrine Consult
											<Option>ERCP
											<Option>EUS
											<Option>Financial Counseling Meeting
											<Option>GI Procedures
											<Option>HCV RNA
											<Option>HCV Geno Type
											<Option>Hematology Consult
											<Option>Hemochromatosis
											<Option>HLA tissue typing for listing for kidney
											<Option>HIV 1&2
											<Option>Hydration
											<Option>Infusion
											<Option>ID Consult
											<Option>ID Vaccine Assessment
											<Option>IDA Appoint
											<Option>Interventional Radiology
											<Option>Interventional Radiology Followup
											<Option>Intestinal Initial Consult
											<Option>Intestinal Followup
											<Option>Iothalamate Clearance
											<Option>Left Heart Cath
											<Option>Liver Bx-Transjugular
											<Option>Liver Tumor Clinic
											<Option>Low MELD Clinic Visit
											<Option>Lower Extremity Arterial Doppler Study
											<Option>Lower GI Exam
											<Option>LVWBP,LVWSR 1st ABO/RH
											<Option>LVWBP,LVWSR 1st/2nd ABO/RH
											<Option>LVOPP
											<Option>LVOPP/AFP
											<Option>LVOPP/FK
											<Option>Mammogram
											<Option>Mammogram (SCCA)
											<Option>Molina Labs
											<Option>Molina Vascular
											<Option>MRA of Head
											<Option>MRI Enterography
											<Option>MRCP
											<Option>Nephrology Consult
											<Option>Neurology Consult
											<Option>New-OLT Clinic
											<Option>Nutritional Evaluation
											<Option>OB-GYN Consult
											<Option>OR Procedure
											<Option>Outside Pathology
											<Option>Outside Radiology
											<Option>Paracentesis
											<Option>Pain Consult
											<Option>Pelvis CT
											<Option>Pelvis MRI
											<Option>Pelvis MRI (Roosevelt)
											<Option>PET CT
											<Option>PET Mycocardial Perfusion
											<Option>PEth
											<Option>PFT
											<Option>Picc Port Blood Draw
											<Option>Picc Placement
											<Option>Picc Removal
											<Option>Picc Removal (Med Spec)
											<Option>Post Surgery Visit
											<Option>PPD
											<Option>Pre-Anesthesia
											<Option>Pre-OLT Clinic
											<Option>PSA
											<Option>Psych Evaluation
											<Option>Pulmonary Consult
											<Option>Quantiferon Blood Test
											<Option>RBC Scan Part 1
											<Option>RBC Scan Part 2
											<Option>Right Heart Cath
											<Option>Renal Vascular Study
											<Option>Renal US
											<Option>Rheumatology Consult
											<Option>SCCA Lung Nodule
											<Option>Scrotal US
											<Option>Serology
											<Option>Shunt Study
											<Option>Shunt Study - NM Liver MAA
											<Option>Small Bowel Follow Through
											<Option>Surgical Oncology
											<Option>T-Spot (Lab)
											<Option>Thoracentesis
											<Option>TIPPS
											<Option>Transvaginal US
											<Option>Tx Education
											<Option>Tx Nephrology Consult
											<Option>Hepatology Consult
											<Option>Tx Surgical Consult
											<Option>Upper GI with Small Bowel Follow Through
											<Option>Urinalysis
											<Option>Urine Cotinine
											<Option>Urine Toxicology
											<Option>Urology Consult
											<Option>Vaccine Hep A
											<Option>Vaccine Hep B
											<Option>Vaccine Influenza
											<Option>Vaccine Prevnar 13
											<Option>Vaccine Pneumovax 23
											<Option>Vaccine Shingrix
											<Option>Vaccine TDap
											<Option>Vaccine Twinrix Double Dose
											<Option>Vaccine Zoster
											<Option>Vascular Consult
											<Option>Venous Vascular Duplex
											<Option>VQ Scan
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther maxlength=500 size=20 ID="Text1">
											<Select style="font-size: 6.5pt" name=txtNewTestName2 ID="Select12">
											<Option>
											<Option>Social Work Evaluation
											<Option>Social Work Follow-up
											<Option>Nutritional Follow-up
											<Option>
											<Option>Full Work-up
											<Option>HCC Full Work-up
											<Option>Insurance based studies
											<Option>Fat Soluble Vitamins for PSC/PBC
											<Option>
											<Option>EKG,CXR,Urine Toxicology
											<Option>
											<Option>1st ABO
											<Option>2nd ABO
											<Option>24CrCL/Total Protein
											<Option>Abdominal CT Multi-phase
											<Option>Abdominal CT Multi-phase/Pelvis CT
											<Option>Abdominal CT (Bellevue)
											<Option>Abdominal CT (Roosevelt)
											<Option>Abdominal CT
											<Option>Abdomen/Chest/Pelvis CT
											<Option>Abdomen/Chest CT
											<Option>Abdomen/Pelvis CT with contrast
											<Option>Abdominal MRI Multi-phase
											<Option>Abdominal MRI (Bellevue)
											<Option>Abdominal MRI (Roosevelt)
											<Option>Abdominal MRI
											<Option>Abdominal US
											<Option>Abdominal US (Bellevue)
											<Option>Abdominal US (Roosevelt)
											<Option>Abdominal US contrast enhanced
											<Option>Abdominal US guided Liver Bx
											<Option>ABGs
											<Option>Admitting Office
											<Option>AFP
											<Option>Bone and Joint Consultation
											<Option>Bone Scan part 1
											<Option>Bone Scan part 2
											<Option>Blood draw
											<Option>Blood draw (Bellevue)
											<Option>Blood draw (Roosevelt)
											<Option>Brain MRI
											<Option>Bubble Study
											<Option>Endocrine Consult
											<Option>Cardiac Consult
											<Option>Cardiac MRI
											<Option>Cardiac Stress Test
											<Option>Cardiac Stress (day 1)
											<Option>Cardiac Stress (day 2)
											<Option>Carotid Dopplers
											<Option>Chest CT
											<Option>Chest CT (Roosevelt)
											<Option>Colonoscopy
											<Option>Coronary Angio
											<Option>CT of Head
											<Option>CT KUB
											<Option>CTA of Abdomen-4 phase
											<Option>CXR
											<Option>CXR (Roosevelt)
											<Option>Dexascan
											<Option>Dermatology Consult
											<Option>Diabetic Care Center Consult
											<Option>Digestive Disease Consult
											<Option>Dobutamine Stress Echo
											<Option>EBV PCR
											<Option>EGD
											<Option>EKG
											<Option>EKG (Bellevue)
											<Option>ECHO
											<Option>ECHO (Bellevue)
											<Option>ECHO (Edmonds)
											<Option>ECHO/Bubble Study
											<Option>Endocrine Consult
											<Option>ERCP
											<Option>EUS
											<Option>Financial Counseling Meeting
											<Option>GI Procedures
											<Option>HCV RNA
											<Option>HCV Geno Type
											<Option>Hematology Consult
											<Option>Hemochromatosis
											<Option>HLA tissue typing for listing for kidney
											<Option>HIV 1&2
											<Option>Hydration
											<Option>Infusion
											<Option>ID Consult
											<Option>ID Vaccine Assessment
											<Option>IDA Appoint
											<Option>Interventional Radiology
											<Option>Interventional Radiology Followup
											<Option>Intestinal Initial Consult
											<Option>Intestinal Followup
											<Option>Iothalamate Clearance
											<Option>Left Heart Cath
											<Option>Liver Bx-Transjugular
											<Option>Liver Tumor Clinic
											<Option>Low MELD Clinic Visit
											<Option>Lower Extremity Arterial Doppler Study
											<Option>Lower GI Exam
											<Option>LVWBP,LVWSR 1st ABO/RH
											<Option>LVWBP,LVWSR 1st/2nd ABO/RH
											<Option>LVOPP
											<Option>LVOPP/AFP
											<Option>LVOPP/FK
											<Option>Mammogram
											<Option>Mammogram (SCCA)
											<Option>Molina Labs
											<Option>Molina Vascular
											<Option>MRA of Head
											<Option>MRI Enterography
											<Option>MRCP
											<Option>Nephrology Consult
											<Option>Neurology Consult
											<Option>New-OLT Clinic
											<Option>Nutritional Evaluation
											<Option>OB-GYN Consult
											<Option>OR Procedure
											<Option>Outside Pathology
											<Option>Outside Radiology
											<Option>Paracentesis
											<Option>Pain Consult
											<Option>Pelvis CT
											<Option>Pelvis MRI
											<Option>Pelvis MRI (Roosevelt)
											<Option>PET CT
											<Option>PET Mycocardial Perfusion
											<Option>PEth
											<Option>PFT
											<Option>Picc Port Blood Draw
											<Option>Picc Placement
											<Option>Picc Removal
											<Option>Picc Removal (Med Spec)
											<Option>Post Surgery Visit
											<Option>PPD
											<Option>Pre-Anesthesia
											<Option>Pre-OLT Clinic
											<Option>PSA
											<Option>Psych Evaluation
											<Option>Pulmonary Consult
											<Option>Quantiferon Blood Test
											<Option>RBC Scan Part 1
											<Option>RBC Scan Part 2
											<Option>Right Heart Cath
											<Option>Renal Vascular Study
											<Option>Renal US
											<Option>Rheumatology Consult
											<Option>SCCA Lung Nodule
											<Option>Scrotal US
											<Option>Serology
											<Option>Shunt Study
											<Option>Shunt Study - NM Liver MAA
											<Option>Small Bowel Follow Through
											<Option>Surgical Oncology
											<Option>T-Spot (Lab)
											<Option>Thoracentesis
											<Option>TIPPS
											<Option>Transvaginal US
											<Option>Tx Education
											<Option>Tx Nephrology Consult
											<Option>Hepatology Consult
											<Option>Tx Surgical Consult
											<Option>Upper GI with Small Bowel Follow Through
											<Option>Urinalysis
											<Option>Urine Cotinine
											<Option>Urine Toxicology
											<Option>Urology Consult
											<Option>Vaccine Hep A
											<Option>Vaccine Hep B
											<Option>Vaccine Influenza
											<Option>Vaccine Prevnar 13
											<Option>Vaccine Pneumovax 23
											<Option>Vaccine Shingrix
											<Option>Vaccine TDap
											<Option>Vaccine Twinrix Double Dose
											<Option>Vaccine Zoster
											<Option>Vascular Consult
											<Option>Venous Vascular Duplex
											<Option>VQ Scan
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther2 maxlength=500 size=20 ID="Text5">
											<Select style="font-size: 6.5pt" name=txtNewTestName3 ID="Select14">
											<Option>
											<Option>Social Work Evaluation
											<Option>Social Work Follow-up
											<Option>Nutritional Follow-up
											<Option>
											<Option>Full Work-up
											<Option>HCC Full Work-up
											<Option>Insurance based studies
											<Option>Fat Soluble Vitamins for PSC/PBC
											<Option>
											<Option>EKG,CXR,Urine Toxicology
											<Option>
											<Option>1st ABO
											<Option>2nd ABO
											<Option>24CrCL/Total Protein
											<Option>Abdominal CT Multi-phase
											<Option>Abdominal CT Multi-phase/Pelvis CT
											<Option>Abdominal CT (Bellevue)
											<Option>Abdominal CT (Roosevelt)
											<Option>Abdominal CT
											<Option>Abdomen/Chest/Pelvis CT
											<Option>Abdomen/Chest CT
											<Option>Abdomen/Pelvis CT with contrast
											<Option>Abdominal MRI Multi-phase
											<Option>Abdominal MRI (Bellevue)
											<Option>Abdominal MRI (Roosevelt)
											<Option>Abdominal MRI
											<Option>Abdominal US
											<Option>Abdominal US (Bellevue)
											<Option>Abdominal US (Roosevelt)
											<Option>Abdominal US contrast enhanced
											<Option>Abdominal US guided Liver Bx
											<Option>ABGs
											<Option>Admitting Office
											<Option>AFP
											<Option>Bone and Joint Consultation
											<Option>Bone Scan part 1
											<Option>Bone Scan part 2
											<Option>Blood draw
											<Option>Blood draw (Bellevue)
											<Option>Blood draw (Roosevelt)
											<Option>Brain MRI
											<Option>Bubble Study
											<Option>Cardiac Consult
											<Option>Cardiac MRI
											<Option>Cardiac Stress Test
											<Option>Cardiac Stress (day 1)
											<Option>Cardiac Stress (day 2)
											<Option>Carotid Dopplers
											<Option>Chest CT
											<Option>Chest CT (Roosevelt)
											<Option>Colonoscopy
											<Option>Coronary Angio
											<Option>CT of Head
											<Option>CT KUB
											<Option>CTA of Abdomen-4 phase
											<Option>CXR
											<Option>CXR (Roosevelt)
											<Option>Dexascan
											<Option>Dermatology Consult
											<Option>Diabetic Care Center Consult
											<Option>Digestive Disease Consult
											<Option>Dobutamine Stress Echo
											<Option>EBV PCR
											<Option>EGD
											<Option>EKG
											<Option>EKG (Bellevue)
											<Option>ECHO
											<Option>ECHO (Bellevue)
											<Option>ECHO (Edmonds)
											<Option>ECHO/Bubble Study
											<Option>Endocrine Consult
											<Option>ERCP
											<Option>EUS
											<Option>Financial Counseling Meeting
											<Option>GI Procedures
											<Option>HCV RNA
											<Option>HCV Geno Type
											<Option>Hematology Consult
											<Option>Hemochromatosis
											<Option>HLA tissue typing for listing for kidney
											<Option>HIV 1&2
											<Option>Hydration
											<Option>Infusion
											<Option>ID Consult
											<Option>ID Vaccine Assessment
											<Option>IDA Appoint
											<Option>Interventional Radiology
											<Option>Interventional Radiology Followup
											<Option>Intestinal Initial Consult
											<Option>Intestinal Followup
											<Option>Iothalamate Clearance
											<Option>Left Heart Cath
											<Option>Liver Bx-Transjugular
											<Option>Liver Tumor Clinic
											<Option>Low MELD Clinic Visit
											<Option>Lower Extremity Arterial Doppler Study
											<Option>Lower GI Exam
											<Option>LVWBP,LVWSR 1st ABO/RH
											<Option>LVWBP,LVWSR 1st/2nd ABO/RH
											<Option>LVOPP
											<Option>LVOPP/AFP
											<Option>LVOPP/FK
											<Option>Mammogram
											<Option>Mammogram (SCCA)
											<Option>Molina Labs
											<Option>Molina Vascular
											<Option>MRA of Head
											<Option>MRI Enterography
											<Option>MRCP
											<Option>Nephrology Consult
											<Option>Neurology Consult
											<Option>New-OLT Clinic
											<Option>Nutritional Evaluation
											<Option>OB-GYN Consult
											<Option>OR Procedure
											<Option>Outside Pathology
											<Option>Outside Radiology
											<Option>Paracentesis
											<Option>Pain Consult
											<Option>Pelvis CT
											<Option>Pelvis MRI
											<Option>Pelvis MRI (Roosevelt)
											<Option>PET CT
											<Option>PET Mycocardial Perfusion
											<Option>PEth
											<Option>PFT
											<Option>Picc Port Blood Draw
											<Option>Picc Placement
											<Option>Picc Removal
											<Option>Picc Removal (Med Spec)
											<Option>Post Surgery Visit
											<Option>PPD
											<Option>Pre-Anesthesia
											<Option>Pre-OLT Clinic
											<Option>PSA
											<Option>Psych Evaluation
											<Option>Pulmonary Consult
											<Option>Quantiferon Blood Test
											<Option>RBC Scan Part 1
											<Option>RBC Scan Part 2
											<Option>Right Heart Cath
											<Option>Renal Vascular Study
											<Option>Renal US
											<Option>Rheumatology Consult
											<Option>SCCA Lung Nodule
											<Option>Scrotal US
											<Option>Serology
											<Option>Shunt Study
											<Option>Shunt Study - NM Liver MAA
											<Option>Small Bowel Follow Through
											<Option>Surgical Oncology
											<Option>T-Spot (Lab)
											<Option>Thoracentesis
											<Option>TIPPS
											<Option>Transvaginal US
											<Option>Tx Education
											<Option>Tx Nephrology Consult
											<Option>Hepatology Consult
											<Option>Tx Surgical Consult
											<Option>Upper GI with Small Bowel Follow Through
											<Option>Urinalysis
											<Option>Urine Cotinine
											<Option>Urine Toxicology
											<Option>Urology Consult
											<Option>Vaccine Hep A
											<Option>Vaccine Hep B
											<Option>Vaccine Influenza
											<Option>Vaccine Prevnar 13
											<Option>Vaccine Pneumovax 23
											<Option>Vaccine Shingrix
											<Option>Vaccine TDap
											<Option>Vaccine Twinrix Double Dose
											<Option>Vaccine Zoster
											<Option>Vascular Consult
											<Option>Venous Vascular Duplex
											<Option>VQ Scan
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther3 maxlength=500 size=20 ID="Text9">
											<Select style="font-size: 6.5pt" name=txtNewTestName4 ID="Select15">
											<Option>
											<Option>Social Work Evaluation
											<Option>Social Work Follow-up
											<Option>Nutritional Follow-up
											<Option>
											<Option>Full Work-up
											<Option>HCC Full Work-up
											<Option>Insurance based studies
											<Option>Fat Soluble Vitamins for PSC/PBC
											<Option>
											<Option>EKG,CXR,Urine Toxicology
											<Option>
											<Option>1st ABO
											<Option>2nd ABO
											<Option>24CrCL/Total Protein
											<Option>Abdominal CT Multi-phase
											<Option>Abdominal CT Multi-phase/Pelvis CT
											<Option>Abdominal CT (Bellevue)
											<Option>Abdominal CT (Roosevelt)
											<Option>Abdominal CT
											<Option>Abdomen/Chest/Pelvis CT
											<Option>Abdomen/Chest CT
											<Option>Abdomen/Pelvis CT with contrast
											<Option>Abdominal MRI Multi-phase
											<Option>Abdominal MRI (Bellevue)
											<Option>Abdominal MRI (Roosevelt)
											<Option>Abdominal MRI
											<Option>Abdominal US
											<Option>Abdominal US (Bellevue)
											<Option>Abdominal US (Roosevelt)
											<Option>Abdominal US contrast enhanced
											<Option>Abdominal US guided Liver Bx
											<Option>ABGs
											<Option>Admitting Office
											<Option>AFP
											<Option>Bone and Joint Consultation
											<Option>Bone Scan part 1
											<Option>Bone Scan part 2
											<Option>Blood draw
											<Option>Blood draw (Bellevue)
											<Option>Blood draw (Roosevelt)
											<Option>Brain MRI
											<Option>Bubble Study
											<Option>Cardiac Consult
											<Option>Cardiac MRI
											<Option>Cardiac Stress Test
											<Option>Cardiac Stress (day 1)
											<Option>Cardiac Stress (day 2)
											<Option>Carotid Dopplers
											<Option>Chest CT
											<Option>Chest CT (Roosevelt)
											<Option>Colonoscopy
											<Option>Coronary Angio
											<Option>CT of Head
											<Option>CT KUB
											<Option>CTA of Abdomen-4 phase
											<Option>CXR
											<Option>CXR (Roosevelt)
											<Option>Dexascan
											<Option>Dermatology Consult
											<Option>Diabetic Care Center Consult
											<Option>Digestive Disease Consult
											<Option>Dobutamine Stress Echo
											<Option>EBV PCR
											<Option>EGD
											<Option>EKG
											<Option>EKG (Bellevue)
											<Option>ECHO
											<Option>ECHO (Bellevue)
											<Option>ECHO (Edmonds)
											<Option>ECHO/Bubble Study
											<Option>Endocrine Consult
											<Option>ERCP
											<Option>EUS
											<Option>Financial Counseling Meeting
											<Option>GI Procedures
											<Option>HCV RNA
											<Option>HCV Geno Type
											<Option>Hematology Consult
											<Option>Hemochromatosis
											<Option>HLA tissue typing for listing for kidney
											<Option>HIV 1&2
											<Option>Hydration
											<Option>Infusion
											<Option>ID Consult
											<Option>ID Vaccine Assessment
											<Option>IDA Appoint
											<Option>Interventional Radiology
											<Option>Interventional Radiology Followup
											<Option>Intestinal Initial Consult
											<Option>Intestinal Followup
											<Option>Iothalamate Clearance
											<Option>Left Heart Cath
											<Option>Liver Bx-Transjugular
											<Option>Liver Tumor Clinic
											<Option>Low MELD Clinic Visit
											<Option>Lower Extremity Arterial Doppler Study
											<Option>Lower GI Exam
											<Option>LVWBP,LVWSR 1st ABO/RH
											<Option>LVWBP,LVWSR 1st/2nd ABO/RH
											<Option>LVOPP
											<Option>LVOPP/AFP
											<Option>LVOPP/FK
											<Option>Mammogram
											<Option>Mammogram (SCCA)
											<Option>Molina Labs
											<Option>Molina Vascular
											<Option>MRA of Head
											<Option>MRI Enterography
											<Option>MRCP
											<Option>Nephrology Consult
											<Option>Neurology Consult
											<Option>New-OLT Clinic
											<Option>Nutritional Evaluation
											<Option>OB-GYN Consult
											<Option>OR Procedure
											<Option>Outside Pathology
											<Option>Outside Radiology
											<Option>Paracentesis
											<Option>Pain Consult
											<Option>Pelvis CT
											<Option>Pelvis MRI
											<Option>Pelvis MRI (Roosevelt)
											<Option>PET CT
											<Option>PET Mycocardial Perfusion
											<Option>PEth
											<Option>PFT
											<Option>Picc Port Blood Draw
											<Option>Picc Placement
											<Option>Picc Removal
											<Option>Picc Removal (Med Spec)
											<Option>Post Surgery Visit
											<Option>PPD
											<Option>Pre-Anesthesia
											<Option>Pre-OLT Clinic
											<Option>PSA
											<Option>Psych Evaluation
											<Option>Pulmonary Consult
											<Option>Quantiferon Blood Test
											<Option>RBC Scan Part 1
											<Option>RBC Scan Part 2
											<Option>Right Heart Cath
											<Option>Renal Vascular Study
											<Option>Renal US
											<Option>Rheumatology Consult
											<Option>SCCA Lung Nodule
											<Option>Scrotal US
											<Option>Serology
											<Option>Shunt Study
											<Option>Shunt Study - NM Liver MAA
											<Option>Small Bowel Follow Through
											<Option>Surgical Oncology
											<Option>T-Spot (Lab)
											<Option>Thoracentesis
											<Option>TIPPS
											<Option>Transvaginal US
											<Option>Tx Education
											<Option>Tx Nephrology Consult
											<Option>Hepatology Consult
											<Option>Tx Surgical Consult
											<Option>Upper GI with Small Bowel Follow Through
											<Option>Urinalysis
											<Option>Urine Cotinine
											<Option>Urine Toxicology
											<Option>Urology Consult
											<Option>Vaccine Hep A
											<Option>Vaccine Hep B
											<Option>Vaccine Influenza
											<Option>Vaccine Prevnar 13
											<Option>Vaccine Pneumovax 23
											<Option>Vaccine Shingrix
											<Option>Vaccine TDap
											<Option>Vaccine Twinrix Double Dose
											<Option>Vaccine Zoster
											<Option>Vascular Consult
											<Option>Venous Vascular Duplex
											<Option>VQ Scan
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther4 maxlength=500 size=20 ID="Text10">
											<Select style="font-size: 6.5pt" name=txtNewTestName5 ID="Select16">
											<Option>
											<Option>Social Work Evaluation
											<Option>Social Work Follow-up
											<Option>Nutritional Follow-up
											<Option>
											<Option>Full Work-up
											<Option>HCC Full Work-up
											<Option>Insurance based studies
											<Option>Fat Soluble Vitamins for PSC/PBC
											<Option>
											<Option>EKG,CXR,Urine Toxicology
											<Option>
											<Option>1st ABO
											<Option>2nd ABO
											<Option>24CrCL/Total Protein
											<Option>Abdominal CT Multi-phase
											<Option>Abdominal CT Multi-phase/Pelvis CT
											<Option>Abdominal CT (Bellevue)
											<Option>Abdominal CT (Roosevelt)
											<Option>Abdominal CT
											<Option>Abdomen/Chest/Pelvis CT
											<Option>Abdomen/Chest CT
											<Option>Abdomen/Pelvis CT with contrast
											<Option>Abdominal MRI Multi-phase
											<Option>Abdominal MRI (Bellevue)
											<Option>Abdominal MRI (Roosevelt)
											<Option>Abdominal MRI
											<Option>Abdominal US
											<Option>Abdominal US (Bellevue)
											<Option>Abdominal US (Roosevelt)
											<Option>Abdominal US contrast enhanced
											<Option>Abdominal US guided Liver Bx
											<Option>ABGs
											<Option>Admitting Office
											<Option>AFP
											<Option>Bone and Joint Consultation
											<Option>Bone Scan part 1
											<Option>Bone Scan part 2
											<Option>Blood draw
											<Option>Blood draw (Bellevue)
											<Option>Blood draw (Roosevelt)
											<Option>Brain MRI
											<Option>Bubble Study
											<Option>Cardiac Consult
											<Option>Cardiac MRI
											<Option>Cardiac Stress Test
											<Option>Cardiac Stress (day 1)
											<Option>Cardiac Stress (day 2)
											<Option>Carotid Dopplers
											<Option>Chest CT
											<Option>Chest CT (Roosevelt)
											<Option>Colonoscopy
											<Option>Coronary Angio
											<Option>CT of Head
											<Option>CT KUB
											<Option>CTA of Abdomen-4 phase
											<Option>CXR
											<Option>CXR (Roosevelt)
											<Option>Dexascan
											<Option>Dermatology Consult
											<Option>Diabetic Care Center Consult
											<Option>Digestive Disease Consult
											<Option>Dobutamine Stress Echo
											<Option>EBV PCR
											<Option>EGD
											<Option>EKG
											<Option>EKG (Bellevue)
											<Option>ECHO
											<Option>ECHO (Bellevue)
											<Option>ECHO (Edmonds)
											<Option>ECHO/Bubble Study
											<Option>ERCP
											<Option>EUS
											<Option>Financial Counseling Meeting
											<Option>GI Procedures
											<Option>HCV RNA
											<Option>HCV Geno Type
											<Option>Hematology Consult
											<Option>Hemochromatosis
											<Option>HLA tissue typing for listing for kidney
											<Option>HIV 1&2
											<Option>Hydration
											<Option>Infusion
											<Option>ID Consult
											<Option>ID Vaccine Assessment
											<Option>IDA Appoint
											<Option>Interventional Radiology
											<Option>Interventional Radiology Followup
											<Option>Intestinal Initial Consult
											<Option>Intestinal Followup
											<Option>Iothalamate Clearance
											<Option>Left Heart Cath
											<Option>Liver Bx-Transjugular
											<Option>Liver Tumor Clinic
											<Option>Low MELD Clinic Visit
											<Option>Lower Extremity Arterial Doppler Study
											<Option>Lower GI Exam
											<Option>LVWBP,LVWSR 1st ABO/RH
											<Option>LVWBP,LVWSR 1st/2nd ABO/RH
											<Option>LVOPP
											<Option>LVOPP/AFP
											<Option>LVOPP/FK
											<Option>Mammogram
											<Option>Mammogram (SCCA)
											<Option>Molina Labs
											<Option>Molina Vascular
											<Option>MRA of Head
											<Option>MRI Enterography
											<Option>MRCP
											<Option>Nephrology Consult
											<Option>Neurology Consult
											<Option>New-OLT Clinic
											<Option>Nutritional Evaluation
											<Option>OB-GYN Consult
											<Option>OR Procedure
											<Option>Outside Pathology
											<Option>Outside Radiology
											<Option>Paracentesis
											<Option>Pain Consult
											<Option>Pelvis CT
											<Option>Pelvis MRI
											<Option>Pelvis MRI (Roosevelt)
											<Option>PET CT
											<Option>PET Mycocardial Perfusion
											<Option>PEth
											<Option>PFT
											<Option>Picc Port Blood Draw
											<Option>Picc Placement
											<Option>Picc Removal
											<Option>Picc Removal (Med Spec)
											<Option>Post Surgery Visit
											<Option>PPD
											<Option>Pre-Anesthesia
											<Option>Pre-OLT Clinic
											<Option>PSA
											<Option>Psych Evaluation
											<Option>Pulmonary Consult
											<Option>Quantiferon Blood Test
											<Option>RBC Scan Part 1
											<Option>RBC Scan Part 2
											<Option>Right Heart Cath
											<Option>Renal Vascular Study
											<Option>Renal US
											<Option>Rheumatology Consult
											<Option>SCCA Lung Nodule
											<Option>Scrotal US
											<Option>Serology
											<Option>Shunt Study
											<Option>Shunt Study - NM Liver MAA
											<Option>Small Bowel Follow Through
											<Option>Surgical Oncology
											<Option>T-Spot (Lab)
											<Option>Thoracentesis
											<Option>TIPPS
											<Option>Transvaginal US
											<Option>Tx Education
											<Option>Tx Nephrology Consult
											<Option>Hepatology Consult
											<Option>Tx Surgical Consult
											<Option>Upper GI with Small Bowel Follow Through
											<Option>Urinalysis
											<Option>Urine Cotinine
											<Option>Urine Toxicology
											<Option>Urology Consult
											<Option>Vaccine Hep A
											<Option>Vaccine Hep B
											<Option>Vaccine Influenza
											<Option>Vaccine Prevnar 13
											<Option>Vaccine Pneumovax 23
											<Option>Vaccine Shingrix
											<Option>Vaccine TDap
											<Option>Vaccine Twinrix Double Dose
											<Option>Vaccine Zoster
											<Option>Vascular Consult
											<Option>Venous Vascular Duplex
											<Option>VQ Scan
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther5 maxlength=500 size=20 ID="Text11"></td>
								<%ElseIf  Request.Form("txtNewTestingSide")="Intestinal Care" or Request.Form("txtNewTestingSide")="Pre Intestine Tx" then%>
								<td align="center"><font size=-2><Select style="font-size: 6.5pt" name=txtNewTestName ID="Select52">
											<Option>
											<Option>Full Intestine Work-up
											<Option>
											<Option>1st ABO
											<Option>2nd ABO
											<Option>24CrCL/Total Protein
											<Option>Abdominal CT Multi-phase
											<Option>Abdominal CT Multi-phase/Pelvis CT
											<Option>Abdominal CT (Bellevue)
											<Option>Abdominal CT (Roosevelt)
											<Option>Abdominal CT
											<Option>Abdomen/Chest/Pelvis CT
											<Option>Abdomen/Chest CT
											<Option>Abdomen/Pelvis CT with contrast
											<Option>Abdominal MRI Multi-phase
											<Option>Abdominal MRI (Bellevue)
											<Option>Abdominal MRI (Roosevelt)
											<Option>Abdominal MRI
											<Option>Abdominal US
											<Option>Abdominal US (Bellevue)
											<Option>Abdominal US (Roosevelt)
											<Option>Abdominal US guided Liver Bx
											<Option>ABGs
											<Option>Admitting Office
											<Option>AFP
											<Option>Bone and Joint Consultation
											<Option>Bone Scan part 1
											<Option>Bone Scan part 2
											<Option>Blood draw
											<Option>Blood draw (Bellevue)
											<Option>Brain MRI
											<Option>Bubble Study
											<Option>Cardiac Consult
											<Option>Cardiac MRI
											<Option>Cardiac Stress Test
											<Option>Cardiac Stress (day 1)
											<Option>Cardiac Stress (day 2)
											<Option>Carotid Dopplers
											<Option>Chest CT
											<Option>Chest CT (Roosevelt)
											<Option>Colonoscopy
											<Option>Coronary Angio
											<Option>CT of Head
											<Option>CTA of Abdomen-4 phase
											<Option>CXR
											<Option>Dexascan
											<Option>Dermatology Consult
											<Option>Diabetic Care Center Consult
											<Option>Digestive Disease Consult
											<Option>Dobutamine Stress Echo
											<Option>EBV PCR
											<Option>EGD
											<Option>EKG
											<Option>EKG (Bellevue)
											<Option>EKG,CXR,Urine Toxicology
											<Option>ECHO
											<Option>ECHO (Bellevue)
											<Option>ECHO (Edmonds)
											<Option>ECHO/Bubble Study
											<Option>Endocrine Consult
											<Option>ERCP
											<Option>EUS
											<Option>Financial Counseling Meeting
											<Option>GI Procedures
											<Option>HCV RNA
											<Option>HCV Geno Type
											<Option>Hematology Consult
											<Option>Hemochromatosis
											<Option>HLA tissue typing for listing for kidney
											<Option>HIV 1&2
											<Option>Hydration
											<Option>Infusion
											<Option>ID Consult
											<Option>ID Vaccine Assessment
											<Option>IDA Appoint
											<Option>Interventional Radiology
											<Option>Interventional Radiology Followup
											<Option>Intestinal Initial Consult
											<Option>Intestinal Followup
											<Option>Iothalamate Clearance
											<Option>Left Heart Cath
											<Option>Liver Bx-Transjugular
											<Option>Liver Tumor Clinic
											<Option>Low MELD Clinic Visit
											<Option>Lower Extremity Arterial Doppler Study
											<Option>Lower GI Exam
											<Option>LVWBP,LVWSR 1st ABO/RH
											<Option>LVWBP,LVWSR 1st/2nd ABO/RH
											<Option>LVOPP
											<Option>LVOPP/AFP
											<Option>LVOPP/FK
											<Option>Mammogram
											<Option>Mammogram (SCCA)
											<Option>Molina Labs
											<Option>Molina Vascular
											<Option>MRA of Head
											<Option>MRI Enterography
											<Option>MRCP
											<Option>Nephrology Consult
											<Option>Neurology Consult
											<Option>New-OLT Clinic
											<Option>Nutritional Evaluation
											<Option>Nutritional Follow-up
											<Option>OB-GYN Consult
											<Option>OR Procedure
											<Option>Outside Pathology
											<Option>Outside Radiology
											<Option>Paracentesis
											<Option>Pain Consult
											<Option>Pelvis CT
											<Option>Pelvis MRI
											<Option>PET CT
											<Option>PET Mycocardial Perfusion
											<Option>PFT
											<Option>Picc Port Blood Draw
											<Option>Picc Placement
											<Option>Picc Removal
											<Option>Picc Removal (Med Spec)
											<Option>Post Surgery Visit
											<Option>PPD
											<Option>Pre-Anesthesia
											<Option>Pre-OLT Clinic
											<Option>PSA
											<Option>Psych Evaluation
											<Option>Pulmonary Consult
											<Option>Quantiferon Blood Test
											<Option>RBC Scan Part 1
											<Option>RBC Scan Part 2
											<Option>Right Heart Cath
											<Option>Renal Vascular Study
											<Option>Renal US
											<Option>SCCA Lung Nodule
											<Option>Scrotal US
											<Option>Serology
											<Option>Shunt Study
											<Option>Shunt Study - NM Liver MAA
											<Option>Small Bowel Follow Through
											<Option>Social Work Evaluation
											<Option>Social Work Follow-up
											<Option>Surgical Oncology
											<Option>T-Spot (Lab)
											<Option>Thoracentesis
											<Option>TIPPS
											<Option>Transvaginal US
											<Option>Tx Education
											<Option>Tx Nephrology Consult
											<Option>Hepatology Consult
											<Option>Tx Surgical Consult
											<Option>Upper GI with Small Bowel Follow Through
											<Option>Urinalysis
											<Option>Urine Cotinine
											<Option>Urine Toxicology
											<Option>Urology Consult
											<Option>Vaccine Hep A
											<Option>Vaccine Hep B
											<Option>Vaccine Influenza
											<Option>Vaccine Prevnar 13
											<Option>Vaccine Pneumovax 23
											<Option>Vaccine Shingrix
											<Option>Vaccine TDap
											<Option>Vaccine Twinrix Double Dose
											<Option>Vaccine Zoster
											<Option>Vascular Consult
											<Option>Venous Vascular Duplex
											<Option>VQ Scan
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther maxlength=500 size=20 ID="Text49">
											<Select style="font-size: 6.5pt" name=txtNewTestName2 ID="Select53">
											<Option>
											<Option>Full Intestine Work-up
											<Option>
											<Option>1st ABO
											<Option>2nd ABO
											<Option>24CrCL/Total Protein
											<Option>Abdominal CT Multi-phase
											<Option>Abdominal CT Multi-phase/Pelvis CT
											<Option>Abdominal CT (Bellevue)
											<Option>Abdominal CT (Roosevelt)
											<Option>Abdominal CT
											<Option>Abdomen/Chest/Pelvis CT
											<Option>Abdomen/Chest CT
											<Option>Abdomen/Pelvis CT with contrast
											<Option>Abdominal MRI Multi-phase
											<Option>Abdominal MRI (Bellevue)
											<Option>Abdominal MRI (Roosevelt)
											<Option>Abdominal MRI
											<Option>Abdominal US
											<Option>Abdominal US (Bellevue)
											<Option>Abdominal US (Roosevelt)
											<Option>Abdominal US guided Liver Bx
											<Option>ABGs
											<Option>Admitting Office
											<Option>AFP
											<Option>Bone and Joint Consultation
											<Option>Bone Scan part 1
											<Option>Bone Scan part 2
											<Option>Blood draw
											<Option>Blood draw (Bellevue)
											<Option>Brain MRI
											<Option>Bubble Study
											<Option>Cardiac Consult
											<Option>Cardiac MRI
											<Option>Cardiac Stress Test
											<Option>Cardiac Stress (day 1)
											<Option>Cardiac Stress (day 2)
											<Option>Carotid Dopplers
											<Option>Chest CT
											<Option>Chest CT (Roosevelt)
											<Option>Colonoscopy
											<Option>Coronary Angio
											<Option>CT of Head
											<Option>CTA of Abdomen-4 phase
											<Option>CXR
											<Option>Dexascan
											<Option>Dermatology Consult
											<Option>Diabetic Care Center Consult
											<Option>Digestive Disease Consult
											<Option>Dobutamine Stress Echo
											<Option>EBV PCR
											<Option>EGD
											<Option>EKG
											<Option>EKG (Bellevue)
											<Option>EKG,CXR,Urine Toxicology
											<Option>ECHO
											<Option>ECHO (Bellevue)
											<Option>ECHO (Edmonds)
											<Option>ECHO/Bubble Study
											<Option>Endocrine Consult
											<Option>ERCP
											<Option>EUS
											<Option>Financial Counseling Meeting
											<Option>GI Procedures
											<Option>HCV RNA
											<Option>HCV Geno Type
											<Option>Hematology Consult
											<Option>Hemochromatosis
											<Option>HLA tissue typing for listing for kidney
											<Option>HIV 1&2
											<Option>Hydration
											<Option>Infusion
											<Option>ID Consult
											<Option>ID Vaccine Assessment
											<Option>IDA Appoint
											<Option>Interventional Radiology
											<Option>Interventional Radiology Followup
											<Option>Intestinal Initial Consult
											<Option>Intestinal Followup
											<Option>Iothalamate Clearance
											<Option>Left Heart Cath
											<Option>Liver Bx-Transjugular
											<Option>Liver Tumor Clinic
											<Option>Low MELD Clinic Visit
											<Option>Lower Extremity Arterial Doppler Study
											<Option>Lower GI Exam
											<Option>LVWBP,LVWSR 1st ABO/RH
											<Option>LVWBP,LVWSR 1st/2nd ABO/RH
											<Option>LVOPP
											<Option>LVOPP/AFP
											<Option>LVOPP/FK
											<Option>Mammogram
											<Option>Mammogram (SCCA)
											<Option>Molina Labs
											<Option>Molina Vascular
											<Option>MRA of Head
											<Option>MRI Enterography
											<Option>MRCP
											<Option>Nephrology Consult
											<Option>Neurology Consult
											<Option>New-OLT Clinic
											<Option>Nutritional Evaluation
											<Option>Nutritional Follow-up
											<Option>OB-GYN Consult
											<Option>OR Procedure
											<Option>Outside Pathology
											<Option>Outside Radiology
											<Option>Paracentesis
											<Option>Pain Consult
											<Option>Pelvis CT
											<Option>Pelvis MRI
											<Option>PET CT
											<Option>PET Mycocardial Perfusion
											<Option>PFT
											<Option>Picc Port Blood Draw
											<Option>Picc Placement
											<Option>Picc Removal
											<Option>Picc Removal (Med Spec)
											<Option>Post Surgery Visit
											<Option>PPD
											<Option>Pre-Anesthesia
											<Option>Pre-OLT Clinic
											<Option>PSA
											<Option>Psych Evaluation
											<Option>Pulmonary Consult
											<Option>Quantiferon Blood Test
											<Option>RBC Scan Part 1
											<Option>RBC Scan Part 2
											<Option>Right Heart Cath
											<Option>Renal Vascular Study
											<Option>Renal US
											<Option>SCCA Lung Nodule
											<Option>Scrotal US
											<Option>Serology
											<Option>Shunt Study
											<Option>Shunt Study - NM Liver MAA
											<Option>Small Bowel Follow Through
											<Option>Social Work Evaluation
											<Option>Social Work Follow-up
											<Option>Surgical Oncology
											<Option>T-Spot (Lab)
											<Option>Thoracentesis
											<Option>TIPPS
											<Option>Transvaginal US
											<Option>Tx Education
											<Option>Tx Nephrology Consult
											<Option>Hepatology Consult
											<Option>Tx Surgical Consult
											<Option>Upper GI with Small Bowel Follow Through
											<Option>Urinalysis
											<Option>Urine Cotinine
											<Option>Urine Toxicology
											<Option>Urology Consult
											<Option>Vaccine Hep A
											<Option>Vaccine Hep B
											<Option>Vaccine Influenza
											<Option>Vaccine Prevnar 13
											<Option>Vaccine Pneumovax 23
											<Option>Vaccine Shingrix
											<Option>Vaccine TDap
											<Option>Vaccine Twinrix Double Dose
											<Option>Vaccine Zoster
											<Option>Vascular Consult
											<Option>Venous Vascular Duplex
											<Option>VQ Scan
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther2 maxlength=500 size=20 ID="Text50">
											<Select style="font-size: 6.5pt" name=txtNewTestName3 ID="Select54">
											<Option>
											<Option>Full Intestine Work-up
											<Option>
											<Option>1st ABO
											<Option>2nd ABO
											<Option>24CrCL/Total Protein
											<Option>Abdominal CT Multi-phase
											<Option>Abdominal CT Multi-phase/Pelvis CT
											<Option>Abdominal CT (Bellevue)
											<Option>Abdominal CT (Roosevelt)
											<Option>Abdominal CT
											<Option>Abdomen/Chest/Pelvis CT
											<Option>Abdomen/Chest CT
											<Option>Abdomen/Pelvis CT with contrast
											<Option>Abdominal MRI Multi-phase
											<Option>Abdominal MRI (Bellevue)
											<Option>Abdominal MRI (Roosevelt)
											<Option>Abdominal MRI
											<Option>Abdominal US
											<Option>Abdominal US (Bellevue)
											<Option>Abdominal US (Roosevelt)
											<Option>Abdominal US guided Liver Bx
											<Option>ABGs
											<Option>Admitting Office
											<Option>AFP
											<Option>Bone and Joint Consultation
											<Option>Bone Scan part 1
											<Option>Bone Scan part 2
											<Option>Blood draw
											<Option>Blood draw (Bellevue)
											<Option>Brain MRI
											<Option>Bubble Study
											<Option>Cardiac Consult
											<Option>Cardiac MRI
											<Option>Cardiac Stress Test
											<Option>Cardiac Stress (day 1)
											<Option>Cardiac Stress (day 2)
											<Option>Carotid Dopplers
											<Option>Chest CT
											<Option>Chest CT (Roosevelt)
											<Option>Colonoscopy
											<Option>Coronary Angio
											<Option>CT of Head
											<Option>CTA of Abdomen-4 phase
											<Option>CXR
											<Option>Dexascan
											<Option>Dermatology Consult
											<Option>Diabetic Care Center Consult
											<Option>Digestive Disease Consult
											<Option>Dobutamine Stress Echo
											<Option>EBV PCR
											<Option>EGD
											<Option>EKG
											<Option>EKG (Bellevue)
											<Option>EKG,CXR,Urine Toxicology
											<Option>ECHO
											<Option>ECHO (Bellevue)
											<Option>ECHO (Edmonds)
											<Option>ECHO/Bubble Study
											<Option>Endocrine Consult
											<Option>ERCP
											<Option>EUS
											<Option>Financial Counseling Meeting
											<Option>GI Procedures
											<Option>HCV RNA
											<Option>HCV Geno Type
											<Option>Hematology Consult
											<Option>Hemochromatosis
											<Option>HLA tissue typing for listing for kidney
											<Option>HIV 1&2
											<Option>Hydration
											<Option>Infusion
											<Option>ID Consult
											<Option>ID Vaccine Assessment
											<Option>IDA Appoint
											<Option>Interventional Radiology
											<Option>Interventional Radiology Followup
											<Option>Intestinal Initial Consult
											<Option>Intestinal Followup
											<Option>Iothalamate Clearance
											<Option>Left Heart Cath
											<Option>Liver Bx-Transjugular
											<Option>Liver Tumor Clinic
											<Option>Low MELD Clinic Visit
											<Option>Lower Extremity Arterial Doppler Study
											<Option>Lower GI Exam
											<Option>LVWBP,LVWSR 1st ABO/RH
											<Option>LVWBP,LVWSR 1st/2nd ABO/RH
											<Option>LVOPP
											<Option>LVOPP/AFP
											<Option>LVOPP/FK
											<Option>Mammogram
											<Option>Mammogram (SCCA)
											<Option>Molina Labs
											<Option>Molina Vascular
											<Option>MRA of Head
											<Option>MRI Enterography
											<Option>MRCP
											<Option>Nephrology Consult
											<Option>Neurology Consult
											<Option>New-OLT Clinic
											<Option>Nutritional Evaluation
											<Option>Nutritional Follow-up
											<Option>OB-GYN Consult
											<Option>OR Procedure
											<Option>Outside Pathology
											<Option>Outside Radiology
											<Option>Paracentesis
											<Option>Pain Consult
											<Option>Pelvis CT
											<Option>Pelvis MRI
											<Option>PET CT
											<Option>PET Mycocardial Perfusion
											<Option>PFT
											<Option>Picc Port Blood Draw
											<Option>Picc Placement
											<Option>Picc Removal
											<Option>Picc Removal (Med Spec)
											<Option>Post Surgery Visit
											<Option>PPD
											<Option>Pre-Anesthesia
											<Option>Pre-OLT Clinic
											<Option>PSA
											<Option>Psych Evaluation
											<Option>Pulmonary Consult
											<Option>Quantiferon Blood Test
											<Option>RBC Scan Part 1
											<Option>RBC Scan Part 2
											<Option>Right Heart Cath
											<Option>Renal Vascular Study
											<Option>Renal US
											<Option>SCCA Lung Nodule
											<Option>Scrotal US
											<Option>Serology
											<Option>Shunt Study
											<Option>Shunt Study - NM Liver MAA
											<Option>Small Bowel Follow Through
											<Option>Social Work Evaluation
											<Option>Social Work Follow-up
											<Option>Surgical Oncology
											<Option>T-Spot (Lab)
											<Option>Thoracentesis
											<Option>TIPPS
											<Option>Transvaginal US
											<Option>Tx Education
											<Option>Tx Nephrology Consult
											<Option>Hepatology Consult
											<Option>Tx Surgical Consult
											<Option>Upper GI with Small Bowel Follow Through
											<Option>Urinalysis
											<Option>Urine Cotinine
											<Option>Urine Toxicology
											<Option>Urology Consult
											<Option>Vaccine Hep A
											<Option>Vaccine Hep B
											<Option>Vaccine Influenza
											<Option>Vaccine Prevnar 13
											<Option>Vaccine Pneumovax 23
											<Option>Vaccine Shingrix
											<Option>Vaccine TDap
											<Option>Vaccine Twinrix Double Dose
											<Option>Vaccine Zoster
											<Option>Vascular Consult
											<Option>Venous Vascular Duplex
											<Option>VQ Scan
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther3 maxlength=500 size=20 ID="Text51">
											<Select style="font-size: 6.5pt" name=txtNewTestName4 ID="Select55">
											<Option>
											<Option>Full Intestine Work-up
											<Option>
											<Option>1st ABO
											<Option>2nd ABO
											<Option>24CrCL/Total Protein
											<Option>Abdominal CT Multi-phase
											<Option>Abdominal CT Multi-phase/Pelvis CT
											<Option>Abdominal CT (Bellevue)
											<Option>Abdominal CT (Roosevelt)
											<Option>Abdominal CT
											<Option>Abdomen/Chest/Pelvis CT
											<Option>Abdomen/Chest CT
											<Option>Abdomen/Pelvis CT with contrast
											<Option>Abdominal MRI Multi-phase
											<Option>Abdominal MRI (Bellevue)
											<Option>Abdominal MRI (Roosevelt)
											<Option>Abdominal MRI
											<Option>Abdominal US
											<Option>Abdominal US (Bellevue)
											<Option>Abdominal US (Roosevelt)
											<Option>Abdominal US guided Liver Bx
											<Option>ABGs
											<Option>Admitting Office
											<Option>AFP
											<Option>Bone and Joint Consultation
											<Option>Bone Scan part 1
											<Option>Bone Scan part 2
											<Option>Blood draw
											<Option>Blood draw (Bellevue)
											<Option>Brain MRI
											<Option>Bubble Study
											<Option>Cardiac Consult
											<Option>Cardiac MRI
											<Option>Cardiac Stress Test
											<Option>Cardiac Stress (day 1)
											<Option>Cardiac Stress (day 2)
											<Option>Carotid Dopplers
											<Option>Chest CT
											<Option>Chest CT (Roosevelt)
											<Option>Colonoscopy
											<Option>Coronary Angio
											<Option>CT of Head
											<Option>CTA of Abdomen-4 phase
											<Option>CXR
											<Option>Dexascan
											<Option>Dermatology Consult
											<Option>Diabetic Care Center Consult
											<Option>Digestive Disease Consult
											<Option>Dobutamine Stress Echo
											<Option>EBV PCR
											<Option>EGD
											<Option>EKG
											<Option>EKG (Bellevue)
											<Option>EKG,CXR,Urine Toxicology
											<Option>ECHO
											<Option>ECHO (Bellevue)
											<Option>ECHO (Edmonds)
											<Option>ECHO/Bubble Study
											<Option>Endocrine Consult
											<Option>ERCP
											<Option>EUS
											<Option>Financial Counseling Meeting
											<Option>GI Procedures
											<Option>HCV RNA
											<Option>HCV Geno Type
											<Option>Hematology Consult
											<Option>Hemochromatosis
											<Option>HLA tissue typing for listing for kidney
											<Option>HIV 1&2
											<Option>Hydration
											<Option>Infusion
											<Option>ID Consult
											<Option>ID Vaccine Assessment
											<Option>IDA Appoint
											<Option>Interventional Radiology
											<Option>Interventional Radiology Followup
											<Option>Intestinal Initial Consult
											<Option>Intestinal Followup
											<Option>Iothalamate Clearance
											<Option>Left Heart Cath
											<Option>Liver Bx-Transjugular
											<Option>Liver Tumor Clinic
											<Option>Low MELD Clinic Visit
											<Option>Lower Extremity Arterial Doppler Study
											<Option>Lower GI Exam
											<Option>LVWBP,LVWSR 1st ABO/RH
											<Option>LVWBP,LVWSR 1st/2nd ABO/RH
											<Option>LVOPP
											<Option>LVOPP/AFP
											<Option>LVOPP/FK
											<Option>Mammogram
											<Option>Mammogram (SCCA)
											<Option>Molina Labs
											<Option>Molina Vascular
											<Option>MRA of Head
											<Option>MRI Enterography
											<Option>MRCP
											<Option>Nephrology Consult
											<Option>Neurology Consult
											<Option>New-OLT Clinic
											<Option>Nutritional Evaluation
											<Option>Nutritional Follow-up
											<Option>OB-GYN Consult
											<Option>OR Procedure
											<Option>Outside Pathology
											<Option>Outside Radiology
											<Option>Paracentesis
											<Option>Pain Consult
											<Option>Pelvis CT
											<Option>Pelvis MRI
											<Option>PET CT
											<Option>PET Mycocardial Perfusion
											<Option>PFT
											<Option>Picc Port Blood Draw
											<Option>Picc Placement
											<Option>Picc Removal
											<Option>Picc Removal (Med Spec)
											<Option>Post Surgery Visit
											<Option>PPD
											<Option>Pre-Anesthesia
											<Option>Pre-OLT Clinic
											<Option>PSA
											<Option>Psych Evaluation
											<Option>Pulmonary Consult
											<Option>Quantiferon Blood Test
											<Option>RBC Scan Part 1
											<Option>RBC Scan Part 2
											<Option>Right Heart Cath
											<Option>Renal Vascular Study
											<Option>Renal US
											<Option>SCCA Lung Nodule
											<Option>Scrotal US
											<Option>Serology
											<Option>Shunt Study
											<Option>Shunt Study - NM Liver MAA
											<Option>Small Bowel Follow Through
											<Option>Social Work Evaluation
											<Option>Social Work Follow-up
											<Option>Surgical Oncology
											<Option>T-Spot (Lab)
											<Option>Thoracentesis
											<Option>TIPPS
											<Option>Transvaginal US
											<Option>Tx Education
											<Option>Tx Nephrology Consult
											<Option>Hepatology Consult
											<Option>Tx Surgical Consult
											<Option>Upper GI with Small Bowel Follow Through
											<Option>Urinalysis
											<Option>Urine Cotinine
											<Option>Urine Toxicology
											<Option>Urology Consult
											<Option>Vaccine Hep A
											<Option>Vaccine Hep B
											<Option>Vaccine Influenza
											<Option>Vaccine Prevnar 13
											<Option>Vaccine Pneumovax 23
											<Option>Vaccine Shingrix
											<Option>Vaccine TDap
											<Option>Vaccine Twinrix Double Dose
											<Option>Vaccine Zoster
											<Option>Vascular Consult
											<Option>Venous Vascular Duplex
											<Option>VQ Scan
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther4 maxlength=500 size=20 ID="Text52">
											<Select style="font-size: 6.5pt" name=txtNewTestName5 ID="Select56">
											<Option>
											<Option>Full Intestine Work-up
											<Option>
											<Option>1st ABO
											<Option>2nd ABO
											<Option>24CrCL/Total Protein
											<Option>Abdominal CT Multi-phase
											<Option>Abdominal CT Multi-phase/Pelvis CT
											<Option>Abdominal CT (Bellevue)
											<Option>Abdominal CT (Roosevelt)
											<Option>Abdominal CT
											<Option>Abdomen/Chest/Pelvis CT
											<Option>Abdomen/Chest CT
											<Option>Abdomen/Pelvis CT with contrast
											<Option>Abdominal MRI Multi-phase
											<Option>Abdominal MRI (Bellevue)
											<Option>Abdominal MRI (Roosevelt)
											<Option>Abdominal MRI
											<Option>Abdominal US
											<Option>Abdominal US (Bellevue)
											<Option>Abdominal US (Roosevelt)
											<Option>Abdominal US guided Liver Bx
											<Option>ABGs
											<Option>Admitting Office
											<Option>AFP
											<Option>Bone and Joint Consultation
											<Option>Bone Scan part 1
											<Option>Bone Scan part 2
											<Option>Blood draw
											<Option>Blood draw (Bellevue)
											<Option>Brain MRI
											<Option>Bubble Study
											<Option>Cardiac Consult
											<Option>Cardiac MRI
											<Option>Cardiac Stress Test
											<Option>Cardiac Stress (day 1)
											<Option>Cardiac Stress (day 2)
											<Option>Carotid Dopplers
											<Option>Chest CT
											<Option>Chest CT (Roosevelt)
											<Option>Colonoscopy
											<Option>Coronary Angio
											<Option>CT of Head
											<Option>CTA of Abdomen-4 phase
											<Option>CXR
											<Option>Dexascan
											<Option>Dermatology Consult
											<Option>Diabetic Care Center Consult
											<Option>Digestive Disease Consult
											<Option>Dobutamine Stress Echo
											<Option>EBV PCR
											<Option>EGD
											<Option>EKG
											<Option>EKG (Bellevue)
											<Option>EKG,CXR,Urine Toxicology
											<Option>ECHO
											<Option>ECHO (Bellevue)
											<Option>ECHO (Edmonds)
											<Option>ECHO/Bubble Study
											<Option>Endocrine Consult
											<Option>ERCP
											<Option>EUS
											<Option>Financial Counseling Meeting
											<Option>GI Procedures
											<Option>HCV RNA
											<Option>HCV Geno Type
											<Option>Hematology Consult
											<Option>Hemochromatosis
											<Option>HLA tissue typing for listing for kidney
											<Option>HIV 1&2
											<Option>Hydration
											<Option>Infusion
											<Option>ID Consult
											<Option>ID Vaccine Assessment
											<Option>IDA Appoint
											<Option>Interventional Radiology
											<Option>Interventional Radiology Followup
											<Option>Intestinal Initial Consult
											<Option>Intestinal Followup
											<Option>Iothalamate Clearance
											<Option>Left Heart Cath
											<Option>Liver Bx-Transjugular
											<Option>Liver Tumor Clinic
											<Option>Low MELD Clinic Visit
											<Option>Lower Extremity Arterial Doppler Study
											<Option>Lower GI Exam
											<Option>LVWBP,LVWSR 1st ABO/RH
											<Option>LVWBP,LVWSR 1st/2nd ABO/RH
											<Option>LVOPP
											<Option>LVOPP/AFP
											<Option>LVOPP/FK
											<Option>Mammogram
											<Option>Mammogram (SCCA)
											<Option>Molina Labs
											<Option>Molina Vascular
											<Option>MRA of Head
											<Option>MRI Enterography
											<Option>MRCP
											<Option>Nephrology Consult
											<Option>Neurology Consult
											<Option>New-OLT Clinic
											<Option>Nutritional Evaluation
											<Option>Nutritional Follow-up
											<Option>OB-GYN Consult
											<Option>OR Procedure
											<Option>Outside Pathology
											<Option>Outside Radiology
											<Option>Paracentesis
											<Option>Pain Consult
											<Option>Pelvis CT
											<Option>Pelvis MRI
											<Option>PET CT
											<Option>PET Mycocardial Perfusion
											<Option>PFT
											<Option>Picc Port Blood Draw
											<Option>Picc Placement
											<Option>Picc Removal
											<Option>Picc Removal (Med Spec)
											<Option>Post Surgery Visit
											<Option>PPD
											<Option>Pre-Anesthesia
											<Option>Pre-OLT Clinic
											<Option>PSA
											<Option>Psych Evaluation
											<Option>Pulmonary Consult
											<Option>Quantiferon Blood Test
											<Option>RBC Scan Part 1
											<Option>RBC Scan Part 2
											<Option>Right Heart Cath
											<Option>Renal Vascular Study
											<Option>Renal US
											<Option>SCCA Lung Nodule
											<Option>Scrotal US
											<Option>Serology
											<Option>Shunt Study
											<Option>Shunt Study - NM Liver MAA
											<Option>Small Bowel Follow Through
											<Option>Social Work Evaluation
											<Option>Social Work Follow-up
											<Option>Surgical Oncology
											<Option>T-Spot (Lab)
											<Option>Thoracentesis
											<Option>TIPPS
											<Option>Transvaginal US
											<Option>Tx Education
											<Option>Tx Nephrology Consult
											<Option>Hepatology Consult
											<Option>Tx Surgical Consult
											<Option>Upper GI with Small Bowel Follow Through
											<Option>Urinalysis
											<Option>Urine Cotinine
											<Option>Urine Toxicology
											<Option>Urology Consult
											<Option>Vaccine Hep A
											<Option>Vaccine Hep B
											<Option>Vaccine Influenza
											<Option>Vaccine Prevnar 13
											<Option>Vaccine Pneumovax 23
											<Option>Vaccine Shingrix
											<Option>Vaccine TDap
											<Option>Vaccine Twinrix Double Dose
											<Option>Vaccine Zoster
											<Option>Vascular Consult
											<Option>Venous Vascular Duplex
											<Option>VQ Scan
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther5 maxlength=500 size=20 ID="Text53"></td>


								<%ElseIf Request.Form("txtNewTestingSide")="Liver Donor" then%>
								<td align="center"><font size=-2><Select style="font-size: 6.5pt" name=txtNewTestName ID="Select44">
											<Option>
											<Option>Social Work Evaluation
											<Option>Social Work Follow-up
											<Option>Nutritional Follow-up
											<Option>
											<Option>Full Liver Donor Work-up
											<Option>
											<Option>EKG,CXR,Urine Toxicology
											<Option>
											<Option>2nd ABO
											<Option>24CrCL/Total Protein
											<Option>Abdominal CT
											<Option>Abdominal CT (Roosevelt)
											<Option>Abdomen/Chest/Pelvis CT
											<Option>Abdominal MRI
											<Option>Abdominal MRI with MR-CP
											<Option>Abdominal US with Flows
											<Option>ABGs
											<Option>Admitting Office
											<Option>AFP
											<Option>Alpha 1 Antitrypsin Quant Phenotype
											<Option>b-HCG
											<Option>Bone and Joint Consultation
											<Option>Bone Scan
											<Option>Blood draw
											<Option>Brain MRI
											<Option>Cardiac Consult
											<Option>Cardiac Stress Test
											<Option>Chest CT
											<Option>Chest CT (Roosevelt)
											<Option>Colonoscopy
											<Option>CT of Head
											<Option>CTA of Abdomen-4 phase
											<Option>CXR
											<Option>Dexascan
											<Option>Dobutamine Stress Echo
											<Option>EBV PCR
											<Option>EGD
											<Option>EKG
											<Option>EKG (Bellevue)
											<Option>ECHO
											<Option>ECHO (Bellevue)
											<Option>ECHO (Edmonds)
											<Option>ERCP
											<Option>EUS
											<Option>Flu Vaccine
											<Option>Hep A Vaccine
											<Option>Hep B Vaccine
											<Option>HCV RNA
											<Option>HCV Geno Type
											<Option>Hematology Consult
											<Option>Hemochromatosis
											<Option>HLA tissue typing for listing for kidney
											<Option>HIV 1&2
											<Option>Hyper coag panel
											<Option>Infusion
											<Option>ID Consult
											<Option>IDA Appoint
											<Option>Iothalamate Clearance
											<Option>Left Heart Cath
											<Option>Liver Tumor Clinic
											<Option>Low MELD Clinic Visit
											<Option>LVWBP,LVWSR 1st ABO/RH
											<Option>LVWBP,LVWSR 1st/2nd ABO/RH
											<Option>LVOPP
											<Option>LVOPP/AFP
											<Option>LVOPP/FK
											<Option>MMR Vaccine
											<Option>MRCP
											<Option>Nephrology Consult
											<Option>Neurology Consult
											<Option>Nutritional Evaluation
											<Option>OB-GYN Consult
											<Option>OR Procedure
											<Option>Outside Pathology
											<Option>Outside Radiology
											<Option>Pain Consult
											<Option>Pelvis CT
											<Option>Pelvis MRI
											<Option>Picc Port
											<Option>Picc Placement
											<Option>Pneumovax
											<Option>Post Surgery Visit
											<Option>Pre-Anesthesia
											<Option>Pre-OLT Clinic
											<Option>PPD
											<Option>PSA
											<Option>Psych Evaluation
											<Option>Pulmonary Consult
											<Option>PFT
											<Option>Quantiferon Blood Test
											<Option>Right Heart Cath
											<Option>Renal Vascular Study
											<Option>Renal US
											<Option>Tetanus Vaccine
											<Option>TIPPS
											<Option>Transvaginal US
											<Option>Tx Education
											<Option>General Hepatology Visit
											<Option>Tx Surgical Consult
											<Option>Urine Cotinine
											<Option>Urine Toxicology
											<Option>Urology Consult
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther maxlength=500 size=20 ID="Text44">
											<Select style="font-size: 6.5pt" name=txtNewTestName2 ID="Select45">
											<Option>
											<Option>Social Work Evaluation
											<Option>Social Work Follow-up
											<Option>Nutritional Follow-up
											<Option>
											<Option>EKG,CXR,Urine Toxicology
											<Option>
											<Option>2nd ABO
											<Option>24CrCL/Total Protein
											<Option>Abdominal CT
											<Option>Abdominal CT (Roosevelt)
											<Option>Abdomen/Chest/Pelvis CT
											<Option>Abdominal MRI
											<Option>Abdominal MRI with MR-CP
											<Option>Abdominal US with Flows
											<Option>ABGs
											<Option>Admitting Office
											<Option>AFP
											<Option>Alpha 1 Antitrypsin Quant Phenotype
											<Option>b-HCG
											<Option>Bone and Joint Consultation
											<Option>Bone Scan
											<Option>Blood draw
											<Option>Brain MRI
											<Option>Cardiac Consult
											<Option>Cardiac Stress Test
											<Option>Chest CT
											<Option>Chest CT (Roosevelt)
											<Option>Colonoscopy
											<Option>CT of Head
											<Option>CTA of Abdomen-4 phase
											<Option>CXR
											<Option>Dexascan
											<Option>Dobutamine Stress Echo
											<Option>EBV PCR
											<Option>EGD
											<Option>EKG
											<Option>EKG (Bellevue)
											<Option>ECHO
											<Option>ECHO (Bellevue)
											<Option>ECHO (Edmonds)
											<Option>ERCP
											<Option>EUS
											<Option>Flu Vaccine
											<Option>Hep A Vaccine
											<Option>Hep B Vaccine
											<Option>HCV RNA
											<Option>HCV Geno Type
											<Option>Hematology Consult
											<Option>Hemochromatosis
											<Option>HLA tissue typing for listing for kidney
											<Option>HIV 1&2
											<Option>Hyper coag panel
											<Option>Infusion
											<Option>ID Consult
											<Option>IDA Appoint
											<Option>Iothalamate Clearance
											<Option>Left Heart Cath
											<Option>Liver Tumor Clinic
											<Option>Low MELD Clinic Visit
											<Option>LVWBP,LVWSR 1st ABO/RH
											<Option>LVWBP,LVWSR 1st/2nd ABO/RH
											<Option>LVOPP
											<Option>LVOPP/AFP
											<Option>LVOPP/FK
											<Option>MMR Vaccine
											<Option>MRCP
											<Option>Nephrology Consult
											<Option>Neurology Consult
											<Option>Nutritional Evaluation
											<Option>OB-GYN Consult
											<Option>OR Procedure
											<Option>Outside Pathology
											<Option>Outside Radiology
											<Option>Pain Consult
											<Option>Pelvis CT
											<Option>Pelvis MRI
											<Option>Picc Port
											<Option>Picc Placement
											<Option>Pneumovax
											<Option>Post Surgery Visit
											<Option>Pre-Anesthesia
											<Option>Pre-OLT Clinic
											<Option>PPD
											<Option>PSA
											<Option>Psych Evaluation
											<Option>Pulmonary Consult
											<Option>PFT
											<Option>Quantiferon Blood Test
											<Option>Right Heart Cath
											<Option>Renal Vascular Study
											<Option>Renal US
											<Option>Tetanus Vaccine
											<Option>TIPPS
											<Option>Transvaginal US
											<Option>Tx Education
											<Option>General Hepatology Visit
											<Option>Tx Surgical Consult
											<Option>Urine Cotinine
											<Option>Urine Toxicology
											<Option>Urology Consult
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther2 maxlength=500 size=20 ID="Text45">
											<Select style="font-size: 6.5pt" name=txtNewTestName3 ID="Select46">
											<Option>
											<Option>Social Work Evaluation
											<Option>Social Work Follow-up
											<Option>Nutritional Follow-up
											<Option>
											<Option>EKG,CXR,Urine Toxicology
											<Option>
											<Option>2nd ABO
											<Option>24CrCL/Total Protein
											<Option>Abdominal CT
											<Option>Abdominal CT (Roosevelt)
											<Option>Abdomen/Chest/Pelvis CT
											<Option>Abdominal MRI
											<Option>Abdominal MRI with MR-CP
											<Option>Abdominal US with Flows
											<Option>ABGs
											<Option>Admitting Office
											<Option>AFP
											<Option>Alpha 1 Antitrypsin Quant Phenotype
											<Option>b-HCG
											<Option>Bone and Joint Consultation
											<Option>Bone Scan
											<Option>Blood draw
											<Option>Brain MRI
											<Option>Cardiac Consult
											<Option>Cardiac Stress Test
											<Option>Chest CT
											<Option>Chest CT (Roosevelt)
											<Option>Colonoscopy
											<Option>CT of Head
											<Option>CTA of Abdomen-4 phase
											<Option>CXR
											<Option>Dexascan
											<Option>Dobutamine Stress Echo
											<Option>EBV PCR
											<Option>EGD
											<Option>EKG
											<Option>EKG (Bellevue)
											<Option>ECHO
											<Option>ECHO (Bellevue)
											<Option>ECHO (Edmonds)
											<Option>ERCP
											<Option>EUS
											<Option>Flu Vaccine
											<Option>Hep A Vaccine
											<Option>Hep B Vaccine
											<Option>HCV RNA
											<Option>HCV Geno Type
											<Option>Hematology Consult
											<Option>Hemochromatosis
											<Option>HLA tissue typing for listing for kidney
											<Option>HIV 1&2
											<Option>Hyper coag panel
											<Option>Infusion
											<Option>ID Consult
											<Option>IDA Appoint
											<Option>Iothalamate Clearance
											<Option>Left Heart Cath
											<Option>Liver Tumor Clinic
											<Option>Low MELD Clinic Visit
											<Option>LVWBP,LVWSR 1st ABO/RH
											<Option>LVWBP,LVWSR 1st/2nd ABO/RH
											<Option>LVOPP
											<Option>LVOPP/AFP
											<Option>LVOPP/FK
											<Option>MMR Vaccine
											<Option>MRCP
											<Option>Nephrology Consult
											<Option>Neurology Consult
											<Option>Nutritional Evaluation
											<Option>OB-GYN Consult
											<Option>OR Procedure
											<Option>Outside Pathology
											<Option>Outside Radiology
											<Option>Pain Consult
											<Option>Pelvis CT
											<Option>Pelvis MRI
											<Option>Picc Port
											<Option>Picc Placement
											<Option>Pneumovax
											<Option>Post Surgery Visit
											<Option>Pre-Anesthesia
											<Option>Pre-OLT Clinic
											<Option>PPD
											<Option>PSA
											<Option>Psych Evaluation
											<Option>Pulmonary Consult
											<Option>PFT
											<Option>Quantiferon Blood Test
											<Option>Right Heart Cath
											<Option>Renal US
											<Option>Renal Vascular Study
											<Option>Tetanus Vaccine
											<Option>TIPPS
											<Option>Transvaginal US
											<Option>Tx Education
											<Option>General Hepatology Visit
											<Option>Tx Surgical Consult
											<Option>Urine Cotinine
											<Option>Urine Toxicology
											<Option>Urology Consult
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther3 maxlength=500 size=20 ID="Text46">
											<Select style="font-size: 6.5pt" name=txtNewTestName4 ID="Select47">
											<Option>
											<Option>Social Work Evaluation
											<Option>Social Work Follow-up
											<Option>Nutritional Follow-up
											<Option>
											<Option>EKG,CXR,Urine Toxicology
											<Option>
											<Option>2nd ABO
											<Option>24CrCL/Total Protein
											<Option>Abdominal CT
											<Option>Abdominal CT (Roosevelt)
											<Option>Abdomen/Chest/Pelvis CT
											<Option>Abdominal MRI
											<Option>Abdominal MRI with MR-CP
											<Option>Abdominal US with Flows
											<Option>ABGs
											<Option>Admitting Office
											<Option>AFP
											<Option>Alpha 1 Antitrypsin Quant Phenotype
											<Option>b-HCG
											<Option>Bone and Joint Consultation
											<Option>Bone Scan
											<Option>Blood draw
											<Option>Brain MRI
											<Option>Cardiac Consult
											<Option>Cardiac Stress Test
											<Option>Chest CT
											<Option>Chest CT (Roosevelt)
											<Option>Colonoscopy
											<Option>CT of Head
											<Option>CTA of Abdomen-4 phase
											<Option>CXR
											<Option>Dexascan
											<Option>Dobutamine Stress Echo
											<Option>EBV PCR
											<Option>EGD
											<Option>EKG
											<Option>EKG (Bellevue)
											<Option>ECHO
											<Option>ECHO (Bellevue)
											<Option>ECHO (Edmonds)
											<Option>ERCP
											<Option>EUS
											<Option>Flu Vaccine
											<Option>Hep A Vaccine
											<Option>Hep B Vaccine
											<Option>HCV RNA
											<Option>HCV Geno Type
											<Option>Hematology Consult
											<Option>Hemochromatosis
											<Option>HLA tissue typing for listing for kidney
											<Option>HIV 1&2
											<Option>Hyper coag panel
											<Option>Infusion
											<Option>ID Consult
											<Option>IDA Appoint
											<Option>Iothalamate Clearance
											<Option>Left Heart Cath
											<Option>Liver Tumor Clinic
											<Option>Low MELD Clinic Visit
											<Option>LVWBP,LVWSR 1st ABO/RH
											<Option>LVWBP,LVWSR 1st/2nd ABO/RH
											<Option>LVOPP
											<Option>LVOPP/AFP
											<Option>LVOPP/FK
											<Option>MMR Vaccine
											<Option>MRCP
											<Option>Nephrology Consult
											<Option>Neurology Consult
											<Option>Nutritional Evaluation
											<Option>OB-GYN Consult
											<Option>OR Procedure
											<Option>Outside Pathology
											<Option>Outside Radiology
											<Option>Pain Consult
											<Option>Pelvis CT
											<Option>Pelvis MRI
											<Option>Picc Port
											<Option>Picc Placement
											<Option>Pneumovax
											<Option>Post Surgery Visit
											<Option>Pre-Anesthesia
											<Option>Pre-OLT Clinic
											<Option>PPD
											<Option>PSA
											<Option>Psych Evaluation
											<Option>Pulmonary Consult
											<Option>PFT
											<Option>Quantiferon Blood Test
											<Option>Right Heart Cath
											<Option>Renal US
											<Option>Renal Vascular Study
											<Option>Tetanus Vaccine
											<Option>TIPPS
											<Option>Transvaginal US
											<Option>Tx Education
											<Option>General Hepatology Visit
											<Option>Tx Surgical Consult
											<Option>Urine Cotinine
											<Option>Urine Toxicology
											<Option>Urology Consult
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther4 maxlength=500 size=20 ID="Text47">
											<Select style="font-size: 6.5pt" name=txtNewTestName5 ID="Select48">
											<Option>
											<Option>Social Work Evaluation
											<Option>Social Work Follow-up
											<Option>Nutritional Follow-up
											<Option>
											<Option>EKG,CXR,Urine Toxicology
											<Option>
											<Option>2nd ABO
											<Option>24CrCL/Total Protein
											<Option>Abdominal CT
											<Option>Abdominal CT (Roosevelt)
											<Option>Abdomen/Chest/Pelvis CT
											<Option>Abdominal MRI
											<Option>Abdominal MRI with MR-CP
											<Option>Abdominal US with Flows
											<Option>ABGs
											<Option>Admitting Office
											<Option>AFP
											<Option>Alpha 1 Antitrypsin Quant Phenotype
											<Option>b-HCG
											<Option>Bone and Joint Consultation
											<Option>Bone Scan
											<Option>Blood draw
											<Option>Brain MRI
											<Option>Cardiac Consult
											<Option>Cardiac Stress Test
											<Option>Chest CT
											<Option>Chest CT (Roosevelt)
											<Option>Colonoscopy
											<Option>CT of Head
											<Option>CTA of Abdomen-4 phase
											<Option>CXR
											<Option>Dexascan
											<Option>Dobutamine Stress Echo
											<Option>EBV PCR
											<Option>EGD
											<Option>EKG
											<Option>EKG (Bellevue)
											<Option>ECHO
											<Option>ECHO (Bellevue)
											<Option>ECHO (Edmonds)
											<Option>ERCP
											<Option>EUS
											<Option>Flu Vaccine
											<Option>Hep A Vaccine
											<Option>Hep B Vaccine
											<Option>HCV RNA
											<Option>HCV Geno Type
											<Option>Hematology Consult
											<Option>Hemochromatosis
											<Option>HLA tissue typing for listing for kidney
											<Option>HIV 1&2
											<Option>Hyper coag panel
											<Option>Infusion
											<Option>ID Consult
											<Option>IDA Appoint
											<Option>Iothalamate Clearance
											<Option>Left Heart Cath
											<Option>Liver Tumor Clinic
											<Option>Low MELD Clinic Visit
											<Option>LVWBP,LVWSR 1st ABO/RH
											<Option>LVWBP,LVWSR 1st/2nd ABO/RH
											<Option>LVOPP
											<Option>LVOPP/AFP
											<Option>LVOPP/FK
											<Option>MMR Vaccine
											<Option>MRCP
											<Option>Nephrology Consult
											<Option>Neurology Consult
											<Option>Nutritional Evaluation
											<Option>OB-GYN Consult
											<Option>OR Procedure
											<Option>Outside Pathology
											<Option>Outside Radiology
											<Option>Pain Consult
											<Option>Pelvis CT
											<Option>Pelvis MRI
											<Option>Picc Port
											<Option>Picc Placement
											<Option>Pneumovax
											<Option>Post Surgery Visit
											<Option>Pre-Anesthesia
											<Option>Pre-OLT Clinic
											<Option>PPD
											<Option>PSA
											<Option>Psych Evaluation
											<Option>Pulmonary Consult
											<Option>PFT
											<Option>Quantiferon Blood Test
											<Option>Right Heart Cath
											<Option>Renal US
											<Option>Renal Vascular Study
											<Option>Tetanus Vaccine
											<Option>TIPPS
											<Option>Transvaginal US
											<Option>Tx Education
											<Option>General Hepatology Visit
											<Option>Tx Surgical Consult
											<Option>Urine Cotinine
											<Option>Urine Toxicology
											<Option>Urology Consult
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther5 maxlength=500 size=20 ID="Text48"></td>
								<%ElseIf Request.Form("txtNewTestingSide")="Hepatology" then%>
								<td align="center"><font size=-2><Select style="font-size: 6.5pt" name=txtNewTestName ID="Select21">
											<Option>
											<Option>Hepatology Visit/Med Spec
											<Option>Hepatology Visit/HepC
											<Option>Hepatology Visit/8SE
											<Option>Hepatology Wait List
											<Option>
											<Option>Abdominal CT
											<Option>Abdominal CT (Bellevue)
											<Option>Abdominal CT (Roosevelt)
											<Option>Abdominal MRI
											<Option>Abdominal MRI (Bellevue)
											<Option>Abdominal MRI (Roosevelt)
											<Option>Abdominal US
											<Option>Abdominal US (Bellevue)
											<Option>Abdominal US (Roosevelt)
											<Option>Admitting
											<Option>AFP
											<Option>Blood draw
											<Option>Blood draw (Bellevue)
											<Option>Blood draw (Roosevelt)
											<Option>Blood draw (PICC RN)
											<Option>Blood draw (afterhours)
											<Option>Blood draw (Radiology)
											<Option>
											<Option>Cardiology Consult
											<Option>Digestive Disease Consult
											<Option>General Consult
											<Option>Hematology Consult
											<Option>IR Consult
											<Option>Nephrology Consult
											<Option>Ophthalmology Consult
											<Option>Pain Consult
											<Option>Pulmonary Disease Consult
											<Option>GI Oncology Consult (SCCA)
											<Option>
											<Option>Chest CT
											<Option>CMP
											<Option>Dexascan
											<Option>EKG
											<Option>ECHO
											<Option>ECHO (Edmonds)
											<Option>ECHO (Bellevue)
											<Option>Hep A Vaccine
											<Option>Hep B Vaccine
											<Option>HBV PCR, HBVe ab/ag
											<Option>HBVe ab/ag
											<Option>HCV PCR
											<Option>Liver Bx-Perc
											<Option>Liver Bx-Transjugular
											<Option>LVOPP
											<Option>LVOPP/AFP
											<Option>Nutritional Evaluation
											<Option>Pre-OLT Clinic
											<Option>Ultrasound Guided Paracentesis
											<Option>Social Work Evaluation
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther maxlength=500 size=20 ID="Text18">
											<Select style="font-size: 6.5pt" name=txtNewTestName2 ID="Select22">
											<Option>
											<Option>Hepatology Visit/Med Spec
											<Option>Hepatology Visit/HepC
											<Option>Hepatology Visit/8SE
											<Option>Hepatology Wait List
											<Option>
											<Option>Abdominal CT
											<Option>Abdominal CT (Bellevue)
											<Option>Abdominal CT (Roosevelt)
											<Option>Abdominal MRI
											<Option>Abdominal MRI (Bellevue)
											<Option>Abdominal MRI (Roosevelt)
											<Option>Abdominal US
											<Option>Abdominal US (Bellevue)
											<Option>Abdominal US (Roosevelt)
											<Option>Admitting
											<Option>AFP
											<Option>Blood draw
											<Option>Blood draw (Bellevue)
											<Option>Blood draw (Roosevelt)
											<Option>Blood draw (PICC RN)
											<Option>Blood draw (afterhours)
											<Option>Blood draw (Radiology)
											<Option>
											<Option>Cardiology Consult
											<Option>Digestive Disease Consult
											<Option>General Consult
											<Option>Hematology Consult
											<Option>IR Consult
											<Option>Nephrology Consult
											<Option>Ophthalmology Consult
											<Option>Pain Consult
											<Option>Pulmonary Disease Consult
											<Option>GI Oncology Consult (SCCA)
											<Option>
											<Option>Chest CT
											<Option>CMP
											<Option>Dexascan
											<Option>EKG
											<Option>ECHO
											<Option>ECHO (Edmonds)
											<Option>ECHO (Bellevue)
											<Option>Hep A Vaccine
											<Option>Hep B Vaccine
											<Option>HBV PCR, HBVe ab/ag
											<Option>HBVe ab/ag
											<Option>HCV PCR
											<Option>Liver Bx-Perc
											<Option>Liver Bx-Transjugular
											<Option>LVOPP
											<Option>LVOPP/AFP
											<Option>Nutritional Evaluation
											<Option>Pre-OLT Clinic
											<Option>Ultrasound Guided Paracentesis
											<Option>Social Work Evaluation
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther2 maxlength=500 size=20 ID="Text19">
											<Select style="font-size: 6.5pt" name=txtNewTestName3 ID="Select23">
											<Option>
											<Option>Hepatology Visit/Med Spec
											<Option>Hepatology Visit/HepC
											<Option>Hepatology Visit/8SE
											<Option>Hepatology Wait List
											<Option>
											<Option>Abdominal CT
											<Option>Abdominal CT (Bellevue)
											<Option>Abdominal CT (Roosevelt)
											<Option>Abdominal MRI
											<Option>Abdominal MRI (Bellevue)
											<Option>Abdominal MRI (Roosevelt)
											<Option>Abdominal US
											<Option>Abdominal US (Bellevue)
											<Option>Abdominal US (Roosevelt)
											<Option>Admitting
											<Option>AFP
											<Option>Blood draw
											<Option>Blood draw (Bellevue)
											<Option>Blood draw (Roosevelt)
											<Option>Blood draw (PICC RN)
											<Option>Blood draw (afterhours)
											<Option>Blood draw (Radiology)
											<Option>
											<Option>Cardiology Consult
											<Option>Digestive Disease Consult
											<Option>General Consult
											<Option>Hematology Consult
											<Option>IR Consult
											<Option>Nephrology Consult
											<Option>Ophthalmology Consult
											<Option>Pain Consult
											<Option>Pulmonary Disease Consult
											<Option>GI Oncology Consult (SCCA)
											<Option>
											<Option>Chest CT
											<Option>CMP
											<Option>Dexascan
											<Option>EKG
											<Option>ECHO
											<Option>ECHO (Edmonds)
											<Option>ECHO (Bellevue)
											<Option>Hep A Vaccine
											<Option>Hep B Vaccine
											<Option>HBV PCR, HBVe ab/ag
											<Option>HBVe ab/ag
											<Option>HCV PCR
											<Option>Liver Bx-Perc
											<Option>Liver Bx-Transjugular
											<Option>LVOPP
											<Option>LVOPP/AFP
											<Option>Nutritional Evaluation
											<Option>Pre-OLT Clinic
											<Option>Ultrasound Guided Paracentesis
											<Option>Social Work Evaluation
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther3 maxlength=500 size=20 ID="Text20">
											<Select style="font-size: 6.5pt" name=txtNewTestName4 ID="Select24">
											<Option>
											<Option>Hepatology Visit/Med Spec
											<Option>Hepatology Visit/HepC
											<Option>Hepatology Visit/8SE
											<Option>Hepatology Wait List
											<Option>
											<Option>Abdominal CT
											<Option>Abdominal CT (Bellevue)
											<Option>Abdominal CT (Roosevelt)
											<Option>Abdominal MRI
											<Option>Abdominal MRI (Bellevue)
											<Option>Abdominal MRI (Roosevelt)
											<Option>Abdominal US
											<Option>Abdominal US (Bellevue)
											<Option>Abdominal US (Roosevelt)
											<Option>Admitting
											<Option>AFP
											<Option>Blood draw
											<Option>Blood draw (Bellevue)
											<Option>Blood draw (Roosevelt)
											<Option>Blood draw (PICC RN)
											<Option>Blood draw (afterhours)
											<Option>Blood draw (Radiology)
											<Option>
											<Option>Cardiology Consult
											<Option>Digestive Disease Consult
											<Option>General Consult
											<Option>Hematology Consult
											<Option>IR Consult
											<Option>Nephrology Consult
											<Option>Ophthalmology Consult
											<Option>Pain Consult
											<Option>Pulmonary Disease Consult
											<Option>GI Oncology Consult (SCCA)
											<Option>
											<Option>Chest CT
											<Option>CMP
											<Option>Dexascan
											<Option>EKG
											<Option>ECHO
											<Option>ECHO (Edmonds)
											<Option>ECHO (Bellevue)
											<Option>Hep A Vaccine
											<Option>Hep B Vaccine
											<Option>HBV PCR, HBVe ab/ag
											<Option>HBVe ab/ag
											<Option>HCV PCR
											<Option>Liver Bx-Perc
											<Option>Liver Bx-Transjugular
											<Option>LVOPP
											<Option>LVOPP/AFP
											<Option>Nutritional Evaluation
											<Option>Pre-OLT Clinic
											<Option>Ultrasound Guided Paracentesis
											<Option>Social Work Evaluation
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther4 maxlength=500 size=20 ID="Text21">
											<Select style="font-size: 6.5pt" name=txtNewTestName5 ID="Select25">
											<Option>
											<Option>Hepatology Visit/Med Spec
											<Option>Hepatology Visit/HepC
											<Option>Hepatology Visit/8SE
											<Option>Hepatology Wait List
											<Option>
											<Option>Abdominal CT
											<Option>Abdominal CT (Bellevue)
											<Option>Abdominal CT (Roosevelt)
											<Option>Abdominal MRI
											<Option>Abdominal MRI (Bellevue)
											<Option>Abdominal MRI (Roosevelt)
											<Option>Abdominal US
											<Option>Abdominal US (Bellevue)
											<Option>Abdominal US (Roosevelt)
											<Option>Admitting
											<Option>AFP
											<Option>Blood Draw
											<Option>Blood draw (Bellevue)
											<Option>Blood draw (Roosevelt)
											<Option>Blood draw (PICC RN)
											<Option>Blood draw (afterhours)
											<Option>Blood draw (Radiology)
											<Option>
											<Option>Cardiology Consult
											<Option>Digestive Disease Consult
											<Option>General Consult
											<Option>Hematology Consult
											<Option>IR Consult
											<Option>Nephrology Consult
											<Option>Ophthalmology Consult
											<Option>Pain Consult
											<Option>Pulmonary Disease Consult
											<Option>GI Oncology Consult (SCCA)
											<Option>
											<Option>Chest CT
											<Option>CMP
											<Option>Dexascan
											<Option>EKG
											<Option>ECHO
											<Option>ECHO (Edmonds)
											<Option>ECHO (Bellevue)
											<Option>Hep A Vaccine
											<Option>Hep B Vaccine
											<Option>HBV PCR, HBVe ab/ag
											<Option>HBVe ab/ag
											<Option>HCV PCR
											<Option>Liver Bx-Perc
											<Option>Liver Bx-Transjugular
											<Option>LVOPP
											<Option>LVOPP/AFP
											<Option>Nutritional Evaluation
											<Option>Pre-OLT Clinic
											<Option>Ultrasound Guided Paracentesis
											<Option>Social Work Evaluation
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther5 maxlength=500 size=20 ID="Text22"></td>
								<%ElseIf Request.Form("txtNewTestingSide")="Post KP Tx" or Request.Form("txtNewTestingSide")="LTFU KP"  then%>
								<td align="center"><font size=-2><Select style="font-size: 6.5pt" name=txtNewTestName ID="Select3">
											<Option>
											<Option>Tx Renal Bx Schedule
											<Option>
											<Option>Post-Tx 1st Visit Protocol
											<Option>Standard
											<Option>Standard/CSA
											<Option>Standard/FK
											<Option>Standard/RAPA
											<Option>Bx Labs
											<Option>Bx Labs/CSA
											<Option>Bx Labs/FK
											<Option>Bx Labs/RAPA
											<Option>Post Bx Labs
											<Option>LTFU Labs
											<Option>LTFU Labs/CSA
											<Option>LTFU Labs/FK
											<Option>LTFU Labs/RAPA
											<Option>P LTFU Labs
											<Option>P LTFU Labs/CSA
											<Option>P LTFU Labs/FK
											<Option>P LTFU Labs/RAPA
											<Option>
											<Option>Send post tx discharge checkout packet
											<Option>Send checkout packet, referring to local neph.
											<Option>
											<Option>Nephrology Appoint
											<Option>Post-Op Surgeon
											<Option>RN Visit
											<Option>Surgeon Eval
											<Option>K Recipient Tx
											<Option>
											<Option>24CrCL/Total Protein
											<Option>24h Ur
											<Option>24h Ur/Amylase
											<Option>4S-Post Bx
											<Option>Abdominal CT
											<Option>Abdominal MRI
											<Option>Abdominal US
											<option>Admitting
											<option>Amylase
											<Option>Anesthesiology Appoint
											<Option>BK serum
											<Option>BK urine
											<Option>Blood draw
											<Option>Bone Scan
											<Option>C-Pep
											<Option>Cardiac Stress Test
											<Option>CBC with diff
											<Option>CBC without diff
											<Option>Chest CT
											<Option>CMP
											<Option>CMV PCR serum
											<Option>Consult
											<Option>CSA level
											<Option>Cylex
											<Option>Cystoscopy
											<Option>CXR
											<Option>Dexa Scan
											<Option>ECHO
											<Option>ECHO (Bellevue)
											<Option>ECHO (Edmonds)
											<Option>EKG
											<Option>FE
											<Option>Ferritan
											<Option>HBA1C Type1
											<Option>HBA1C Type2
											<Option>Haptoglobin
											<Option>Hepatic panel
											<Option>HTLV 1 and 2
											<Option>Hydration
											<Option>Infusion
											<Option>Iothalamate
											<Option>Iron %Sat
											<Option>Lasix Renogram
											<Option>LD
											<Option>Leflunomide level
											<Option>Lipase
											<Option>Lipid panel
											<Option>Mag/Phos
											<Option>MPA level
											<Option>Neprostogram
											<Option>Nutritional consult
											<Option>Pancreas biopsy
											<Option>Pancreas US
											<Option>Pentamidine inhalation
											<Option>Pharmacy consult
											<Option>PFT
											<Option>Picc Port
											<Option>Pre-Admit
											<Option>Pre-Op Surgeon
											<Option>PTH
											<Option>PT
											<Option>RAPA level
											<Option>Request Records
											<Option>Renal panel
											<Option>Renal Tx biopsy
											<Option>Renal Tx US modified
											<Option>Renal Tx US
											<Option>Renal US
											<Option>Siro level
											<Option>Spot urine Cr/Pr
											<Option>Spot urine Cr
											<Option>Spot urine Pr
											<Option>T-Graph
											<Option>Tac level
											<Option>TIBC
											<Option>Ureteral stent removal
											<Option>Urinalysis
											<Option>UTI consult
											<Option>Vit D(25-OH)
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther maxlength=500 size=20 ID="Text7">
											<Select style="font-size: 6.5pt" name=txtNewTestName2 ID="Select35">
											<Option>
											<Option>Tx Renal Bx Schedule
											<Option>
											<Option>Post-Tx 1st Visit Protocol
											<Option>Standard
											<Option>Standard/CSA
											<Option>Standard/FK
											<Option>Standard/RAPA
											<Option>Bx Labs
											<Option>Bx Labs/CSA
											<Option>Bx Labs/FK
											<Option>Bx Labs/RAPA
											<Option>Post Bx Labs
											<Option>LTFU Labs
											<Option>LTFU Labs/CSA
											<Option>LTFU Labs/FK
											<Option>LTFU Labs/RAPA
											<Option>P LTFU Labs
											<Option>P LTFU Labs/CSA
											<Option>P LTFU Labs/FK
											<Option>P LTFU Labs/RAPA
											<Option>
											<Option>Send post tx discharge checkout packet
											<Option>Send checkout packet, referring to local neph.
											<Option>
											<Option>Nephrology Appoint
											<Option>Post-Op Surgeon
											<Option>RN Visit
											<Option>Surgeon Eval
											<Option>K Recipient Tx
											<Option>
											<Option>24CrCL/Total Protein
											<Option>24h Ur
											<Option>24h Ur/Amylase
											<Option>4S-Post Bx
											<Option>Abdominal CT
											<Option>Abdominal MRI
											<Option>Abdominal US
											<option>Admitting
											<option>Amylase
											<Option>Anesthesiology Appoint
											<Option>BK serum
											<Option>BK urine
											<Option>Blood draw
											<Option>Bone Scan
											<Option>C-Pep
											<Option>Cardiac Stress Test
											<Option>CBC with diff
											<Option>CBC without diff
											<Option>Chest CT
											<Option>CMP
											<Option>CMV PCR serum
											<Option>Consult
											<Option>CSA level
											<Option>Cylex
											<Option>Cystoscopy
											<Option>CXR
											<Option>Dexa Scan
											<Option>ECHO
											<Option>ECHO (Bellevue)
											<Option>ECHO (Edmonds)
											<Option>EKG
											<Option>FE
											<Option>Ferritan
											<Option>HBA1C Type1
											<Option>HBA1C Type2
											<Option>Haptoglobin
											<Option>Hepatic panel
											<Option>HTLV 1 and 2
											<Option>Hydration
											<Option>Infusion
											<Option>Iothalamate
											<Option>Iron %Sat
											<Option>Lasix Renogram
											<Option>LD
											<Option>Leflunomide level
											<Option>Lipase
											<Option>Lipid panel
											<Option>Mag/Phos
											<Option>MPA level
											<Option>Neprostogram
											<Option>Nutritional consult
											<Option>Pancreas biopsy
											<Option>Pancreas US
											<Option>Pentamidine inhalation
											<Option>Pharmacy consult
											<Option>PFT
											<Option>Picc Port
											<Option>Pre-Admit
											<Option>Pre-Op Surgeon
											<Option>PTH
											<Option>PT
											<Option>RAPA level
											<Option>Request Records
											<Option>Renal panel
											<Option>Renal Tx biopsy
											<Option>Renal Tx US modified
											<Option>Renal Tx US
											<Option>Renal US
											<Option>Siro level
											<Option>Spot urine Cr/Pr
											<Option>Spot urine Cr
											<Option>Spot urine Pr
											<Option>T-Graph
											<Option>Tac level
											<Option>TIBC
											<Option>Ureteral stent removal
											<Option>Urinalysis
											<Option>UTI consult
											<Option>Vit D(25-OH)
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther2 maxlength=500 size=20 ID="Text35">
											<Select style="font-size: 6.5pt" name=txtNewTestName3 ID="Select36">
											<Option>
											<Option>Tx Renal Bx Schedule
											<Option>
											<Option>Post-Tx 1st Visit Protocol
											<Option>Standard
											<Option>Standard/CSA
											<Option>Standard/FK
											<Option>Standard/RAPA
											<Option>Bx Labs
											<Option>Bx Labs/CSA
											<Option>Bx Labs/FK
											<Option>Bx Labs/RAPA
											<Option>Post Bx Labs
											<Option>LTFU Labs
											<Option>LTFU Labs/CSA
											<Option>LTFU Labs/FK
											<Option>LTFU Labs/RAPA
											<Option>P LTFU Labs
											<Option>P LTFU Labs/CSA
											<Option>P LTFU Labs/FK
											<Option>P LTFU Labs/RAPA
											<Option>
											<Option>Send post tx discharge checkout packet
											<Option>Send checkout packet, referring to local neph.
											<Option>
											<Option>Nephrology Appoint
											<Option>Post-Op Surgeon
											<Option>RN Visit
											<Option>Surgeon Eval
											<Option>K Recipient Tx
											<Option>
											<Option>24CrCL/Total Protein
											<Option>24h Ur
											<Option>24h Ur/Amylase
											<Option>4S-Post Bx
											<Option>Abdominal CT
											<Option>Abdominal MRI
											<Option>Abdominal US
											<option>Admitting
											<option>Amylase
											<Option>Anesthesiology Appoint
											<Option>BK serum
											<Option>BK urine
											<Option>Blood draw
											<Option>Bone Scan
											<Option>C-Pep
											<Option>Cardiac Stress Test
											<Option>CBC with diff
											<Option>CBC without diff
											<Option>Chest CT
											<Option>CMP
											<Option>CMV PCR serum
											<Option>Consult
											<Option>CSA level
											<Option>Cylex
											<Option>Cystoscopy
											<Option>CXR
											<Option>Dexa Scan
											<Option>ECHO
											<Option>ECHO (Bellevue)
											<Option>ECHO (Edmonds)
											<Option>EKG
											<Option>FE
											<Option>Ferritan
											<Option>HBA1C Type1
											<Option>HBA1C Type2
											<Option>Haptoglobin
											<Option>Hepatic panel
											<Option>HTLV 1 and 2
											<Option>Hydration
											<Option>Infusion
											<Option>Iothalamate
											<Option>Iron %Sat
											<Option>Lasix Renogram
											<Option>LD
											<Option>Leflunomide level
											<Option>Lipase
											<Option>Lipid panel
											<Option>Mag/Phos
											<Option>MPA level
											<Option>Neprostogram
											<Option>Nutritional consult
											<Option>Pancreas biopsy
											<Option>Pancreas US
											<Option>Pentamidine inhalation
											<Option>Pharmacy consult
											<Option>PFT
											<Option>Picc Port
											<Option>Pre-Admit
											<Option>Pre-Op Surgeon
											<Option>PTH
											<Option>PT
											<Option>RAPA level
											<Option>Request Records
											<Option>Renal panel
											<Option>Renal Tx biopsy
											<Option>Renal Tx US modified
											<Option>Renal Tx US
											<Option>Renal US
											<Option>Siro level
											<Option>Spot urine Cr/Pr
											<Option>Spot urine Cr
											<Option>Spot urine Pr
											<Option>T-Graph
											<Option>Tac level
											<Option>TIBC
											<Option>Ureteral stent removal
											<Option>Urinalysis
											<Option>UTI consult
											<Option>Vit D(25-OH)
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther3 maxlength=500 size=20 ID="Text36">
											<Select style="font-size: 6.5pt" name=txtNewTestName4 ID="Select37">
											<Option>
											<Option>Tx Renal Bx Schedule
											<Option>
											<Option>Post-Tx 1st Visit Protocol
											<Option>Standard
											<Option>Standard/CSA
											<Option>Standard/FK
											<Option>Standard/RAPA
											<Option>Bx Labs
											<Option>Bx Labs/CSA
											<Option>Bx Labs/FK
											<Option>Bx Labs/RAPA
											<Option>Post Bx Labs
											<Option>LTFU Labs
											<Option>LTFU Labs/CSA
											<Option>LTFU Labs/FK
											<Option>LTFU Labs/RAPA
											<Option>P LTFU Labs
											<Option>P LTFU Labs/CSA
											<Option>P LTFU Labs/FK
											<Option>P LTFU Labs/RAPA
											<Option>
											<Option>Send post tx discharge checkout packet
											<Option>Send checkout packet, referring to local neph.
											<Option>
											<Option>Nephrology Appoint
											<Option>Post-Op Surgeon
											<Option>RN Visit
											<Option>Surgeon Eval
											<Option>K Recipient Tx
											<Option>
											<Option>24CrCL/Total Protein
											<Option>24h Ur
											<Option>24h Ur/Amylase
											<Option>4S-Post Bx
											<Option>Abdominal CT
											<Option>Abdominal MRI
											<Option>Abdominal US
											<option>Admitting
											<option>Amylase
											<Option>Anesthesiology Appoint
											<Option>BK serum
											<Option>BK urine
											<Option>Blood draw
											<Option>Bone Scan
											<Option>C-Pep
											<Option>Cardiac Stress Test
											<Option>CBC with diff
											<Option>CBC without diff
											<Option>Chest CT
											<Option>CMP
											<Option>CMV PCR serum
											<Option>Consult
											<Option>CSA level
											<Option>Cylex
											<Option>Cystoscopy
											<Option>CXR
											<Option>Dexa Scan
											<Option>ECHO
											<Option>ECHO (Bellevue)
											<Option>ECHO (Edmonds)
											<Option>EKG
											<Option>FE
											<Option>Ferritan
											<Option>HBA1C Type1
											<Option>HBA1C Type2
											<Option>Haptoglobin
											<Option>Hepatic panel
											<Option>HTLV 1 and 2
											<Option>Hydration
											<Option>Infusion
											<Option>Iothalamate
											<Option>Iron %Sat
											<Option>Lasix Renogram
											<Option>LD
											<Option>Leflunomide level
											<Option>Lipase
											<Option>Lipid panel
											<Option>Mag/Phos
											<Option>MPA level
											<Option>Neprostogram
											<Option>Nutritional consult
											<Option>Pancreas biopsy
											<Option>Pancreas US
											<Option>Pentamidine inhalation
											<Option>Pharmacy consult
											<Option>PFT
											<Option>Picc Port
											<Option>Pre-Admit
											<Option>Pre-Op Surgeon
											<Option>PTH
											<Option>PT
											<Option>RAPA level
											<Option>Request Records
											<Option>Renal panel
											<Option>Renal Tx biopsy
											<Option>Renal Tx US modified
											<Option>Renal Tx US
											<Option>Renal US
											<Option>Siro level
											<Option>Spot urine Cr/Pr
											<Option>Spot urine Cr
											<Option>Spot urine Pr
											<Option>T-Graph
											<Option>Tac level
											<Option>TIBC
											<Option>Ureteral stent removal
											<Option>Urinalysis
											<Option>UTI consult
											<Option>Vit D(25-OH)
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther4 maxlength=500 size=20 ID="Text37">
											<Select style="font-size: 6.5pt" name=txtNewTestName5 ID="Select38">
											<Option>
											<Option>Tx Renal Bx Schedule
											<Option>
											<Option>Post-Tx 1st Visit Protocol
											<Option>Standard
											<Option>Standard/CSA
											<Option>Standard/FK
											<Option>Standard/RAPA
											<Option>Bx Labs
											<Option>Bx Labs/CSA
											<Option>Bx Labs/FK
											<Option>Bx Labs/RAPA
											<Option>Post Bx Labs
											<Option>LTFU Labs
											<Option>LTFU Labs/CSA
											<Option>LTFU Labs/FK
											<Option>LTFU Labs/RAPA
											<Option>P LTFU Labs
											<Option>P LTFU Labs/CSA
											<Option>P LTFU Labs/FK
											<Option>P LTFU Labs/RAPA
											<Option>
											<Option>Send post tx discharge checkout packet
											<Option>Send checkout packet, referring to local neph.
											<Option>
											<Option>Nephrology Appoint
											<Option>Post-Op Surgeon
											<Option>RN Visit
											<Option>Surgeon Eval
											<Option>K Recipient Tx
											<Option>
											<Option>24CrCL/Total Protein
											<Option>24h Ur
											<Option>24h Ur/Amylase
											<Option>4S-Post Bx
											<Option>Abdominal CT
											<Option>Abdominal MRI
											<Option>Abdominal US
											<option>Admitting
											<option>Amylase
											<Option>Anesthesiology Appoint
											<Option>BK serum
											<Option>BK urine
											<Option>Blood draw
											<Option>Bone Scan
											<Option>C-Pep
											<Option>Cardiac Stress Test
											<Option>CBC with diff
											<Option>CBC without diff
											<Option>Chest CT
											<Option>CMP
											<Option>CMV PCR serum
											<Option>Consult
											<Option>CSA level
											<Option>Cylex
											<Option>Cystoscopy
											<Option>CXR
											<Option>Dexa Scan
											<Option>ECHO
											<Option>ECHO (Bellevue)
											<Option>ECHO (Edmonds)
											<Option>EKG
											<Option>FE
											<Option>Ferritan
											<Option>HBA1C Type1
											<Option>HBA1C Type2
											<Option>Haptoglobin
											<Option>Hepatic panel
											<Option>HTLV 1 and 2
											<Option>Hydration
											<Option>Infusion
											<Option>Iothalamate
											<Option>Iron %Sat
											<Option>Lasix Renogram
											<Option>LD
											<Option>Leflunomide level
											<Option>Lipase
											<Option>Lipid panel
											<Option>Mag/Phos
											<Option>MPA level
											<Option>Neprostogram
											<Option>Nutritional consult
											<Option>Pancreas biopsy
											<Option>Pancreas US
											<Option>Pentamidine inhalation
											<Option>Pharmacy consult
											<Option>PFT
											<Option>Picc Port
											<Option>Pre-Admit
											<Option>Pre-Op Surgeon
											<Option>PTH
											<Option>PT
											<Option>RAPA level
											<Option>Request Records
											<Option>Renal panel
											<Option>Renal Tx biopsy
											<Option>Renal Tx US modified
											<Option>Renal Tx US
											<Option>Renal US
											<Option>Siro level
											<Option>Spot urine Cr/Pr
											<Option>Spot urine Cr
											<Option>Spot urine Pr
											<Option>T-Graph
											<Option>Tac level
											<Option>TIBC
											<Option>Ureteral stent removal
											<Option>Urinalysis
											<Option>UTI consult
											<Option>Vit D(25-OH)
											<Option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther5 maxlength=500 size=20 ID="Text38"></td>

								<%ElseIf Request.Form("txtNewTestingSide")="Donor" then%>
								<td align="center"><font size=-2><Select style="font-size: 6.5pt" name=txtNewTestName ID="Select26">
											<Option>
											<Option>Whole Team Visit
											<Option>6 Month Follow-Up
											<Option>1 Year Follow-Up
											<Option>2 Year Follow-Up
											<Option>
											<Option>24h ABP monitor
											<Option>24h Ur
											<Option>ABGs
											<Option>Admission
											<Option>Admission to ER
											<Option>Alb/Cr Ratio
											<Option>Anesthesiology Appoint
											<Option>Anesthesiology Call
											<Option>Blood draw
											<Option>Blood draw - Post
											<Option>Cardiac Consult
											<Option>Cardiac Stress
											<Option>Colonoscopy
											<Option>CTAbdomen
											<Option>CTChest
											<Option>CXR
											<Option>Dermatology Consult
											<Option>Diabetes Consult
											<Option>ECHO
											<Option>EKG
											<Option>Endocrine Consult
											<Option>Fasting Lipid
											<Option>Follow-up 6 mos
											<Option>Follow-up 1 yr
											<Option>Follow-up 2 yrs
											<Option>2hr Glucose Tol
											<Option>3hr Glucose Tol
											<Option>HBA1C Type1
											<Option>HBA1C Type2
											<Option>Hepatology Consult
											<Option>HLA Typing
											<Option>HLA Typing/Crossmatch/ABO
											<Option>HLA Typing/NKR Typing/ABO
											<Option>HLA Typing/ABO/A1 Lectin/NKR Typing
											<Option>Hyper coag panel
											<Option>ID Consult
											<Option>IDA Appoint
											<Option>Iothalamate
											<Option>MRI
											<Option>Nephrology Appoint
											<Option>Nutrition Eval
											<Option>Pap Smear
											<Option>Pharmacy Eval
											<Option>Pr/Cr Ratio
											<Option>PCC Appoint
											<Option>Pre-Op Surgeon
											<Option>Post-Op Surgeon
											<Option>Psych
											<Option>Pulmonary Consult
											<Option>Renogram
											<Option>Rheumatology Consult
											<Option>RN Appoint
											<Option>Social Work Appoint
											<Option>Surgeon Eval
											<Option>Treadmill Stress Echo
											<Option>Urinalysis
											<Option>US
											<Option>Vascular Consult
											<option>
											<Option>K Living Donor Surgery
											<option>
											<option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther maxlength=500 size=20 ID="Text26">
								<Select style="font-size: 6.5pt" name=txtNewTestName2 ID="Select27">
											<Option>
											<Option>Whole Team Visit
											<Option>6 Month Follow-Up
											<Option>1 Year Follow-Up
											<Option>2 Year Follow-Up
											<Option>
											<Option>24h ABP monitor
											<Option>24h Ur
											<Option>ABGs
											<Option>Admission
											<Option>Admission to ER
											<Option>Alb/Cr Ratio
											<Option>Anesthesiology Appoint
											<Option>Anesthesiology Call
											<Option>Blood draw
											<Option>Blood draw - Post
											<Option>Cardiac Consult
											<Option>Cardiac Stress
											<Option>Colonoscopy
											<Option>CTAbdomen
											<Option>CTChest
											<Option>CXR
											<Option>Dermatology Consult
											<Option>Diabetes Consult
											<Option>ECHO
											<Option>EKG
											<Option>Endocrine Consult
											<Option>Fasting Lipid
											<Option>Follow-up 6 mos
											<Option>Follow-up 1 yr
											<Option>Follow-up 2 yrs
											<Option>2hr Glucose Tol
											<Option>3hr Glucose Tol
											<Option>HBA1C Type1
											<Option>HBA1C Type2
											<Option>Hepatology Consult
											<Option>HLA Typing
											<Option>HLA Typing/Crossmatch/ABO
											<Option>HLA Typing/NKR Typing/ABO
											<Option>HLA Typing/ABO/A1 Lectin/NKR Typing
											<Option>Hyper coag panel
											<Option>ID Consult
											<Option>IDA Appoint
											<Option>Iothalamate
											<Option>MRI
											<Option>Nephrology Appoint
											<Option>Nutrition Eval
											<Option>Pap Smear
											<Option>Pharmacy Eval
											<Option>Pr/Cr Ratio
											<Option>PCC Appoint
											<Option>Pre-Op Surgeon
											<Option>Post-Op Surgeon
											<Option>Psych
											<Option>Pulmonary Consult
											<Option>Renogram
											<Option>Rheumatology Consult
											<Option>RN Appoint
											<Option>Social Work Appoint
											<Option>Surgeon Eval
											<Option>Treadmill Stress Echo
											<Option>Urinalysis
											<Option>US
											<Option>Vascular Consult
											<option>
											<Option>K Living Donor Surgery
											<option>
											<option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther2 maxlength=500 size=20 ID="Text27">
									<Select style="font-size: 6.5pt" name=txtNewTestName3 ID="Select28">
											<Option>
											<Option>Whole Team Visit
											<Option>6 Month Follow-Up
											<Option>1 Year Follow-Up
											<Option>2 Year Follow-Up
											<Option>
											<Option>24h ABP monitor
											<Option>24h Ur
											<Option>ABGs
											<Option>Admission
											<Option>Admission to ER
											<Option>Alb/Cr Ratio
											<Option>Anesthesiology Appoint
											<Option>Anesthesiology Call
											<Option>Blood draw
											<Option>Blood draw - Post
											<Option>Cardiac Consult
											<Option>Cardiac Stress
											<Option>Colonoscopy
											<Option>CTAbdomen
											<Option>CTChest
											<Option>CXR
											<Option>Dermatology Consult
											<Option>Diabetes Consult
											<Option>ECHO
											<Option>EKG
											<Option>Endocrine Consult
											<Option>Fasting Lipid
											<Option>Follow-up 6 mos
											<Option>Follow-up 1 yr
											<Option>Follow-up 2 yrs
											<Option>2hr Glucose Tol
											<Option>3hr Glucose Tol
											<Option>HBA1C Type1
											<Option>HBA1C Type2
											<Option>Hepatology Consult
											<Option>HLA Typing
											<Option>HLA Typing/Crossmatch/ABO
											<Option>HLA Typing/NKR Typing/ABO
											<Option>HLA Typing/ABO/A1 Lectin/NKR Typing
											<Option>Hyper coag panel
											<Option>ID Consult
											<Option>IDA Appoint
											<Option>Iothalamate
											<Option>MRI
											<Option>Nephrology Appoint
											<Option>Nutrition Eval
											<Option>Pap Smear
											<Option>Pharmacy Eval
											<Option>Pr/Cr Ratio
											<Option>PCC Appoint
											<Option>Pre-Op Surgeon
											<Option>Post-Op Surgeon
											<Option>Psych
											<Option>Pulmonary Consult
											<Option>Renogram
											<Option>Rheumatology Consult
											<Option>RN Appoint
											<Option>Social Work Appoint
											<Option>Surgeon Eval
											<Option>Treadmill Stress Echo
											<Option>Urinalysis
											<Option>US
											<Option>Vascular Consult
											<option>
											<Option>K Living Donor Surgery
											<option>
											<option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther3 maxlength=500 size=20 ID="Text28">
									<Select style="font-size: 6.5pt" name=txtNewTestName4 ID="Select29">
											<Option>
											<Option>Whole Team Visit
											<Option>6 Month Follow-Up
											<Option>1 Year Follow-Up
											<Option>2 Year Follow-Up
											<Option>
											<Option>24h ABP monitor
											<Option>24h Ur
											<Option>ABGs
											<Option>Admission
											<Option>Admission to ER
											<Option>Alb/Cr Ratio
											<Option>Anesthesiology Appoint
											<Option>Anesthesiology Call
											<Option>Blood draw
											<Option>Blood draw - Post
											<Option>Cardiac Consult
											<Option>Cardiac Stress
											<Option>Colonoscopy
											<Option>CTAbdomen
											<Option>CTChest
											<Option>CXR
											<Option>Dermatology Consult
											<Option>Diabetes Consult
											<Option>ECHO
											<Option>EKG
											<Option>Endocrine Consult
											<Option>Fasting Lipid
											<Option>Follow-up 6 mos
											<Option>Follow-up 1 yr
											<Option>Follow-up 2 yrs
											<Option>2hr Glucose Tol
											<Option>3hr Glucose Tol
											<Option>HBA1C Type1
											<Option>HBA1C Type2
											<Option>Hepatology Consult
											<Option>HLA Typing
											<Option>HLA Typing/Crossmatch/ABO
											<Option>HLA Typing/NKR Typing/ABO
											<Option>HLA Typing/ABO/A1 Lectin/NKR Typing
											<Option>Hyper coag panel
											<Option>ID Consult
											<Option>IDA Appoint
											<Option>Iothalamate
											<Option>MRI
											<Option>Nephrology Appoint
											<Option>Nutrition Eval
											<Option>Pap Smear
											<Option>Pharmacy Eval
											<Option>Pr/Cr Ratio
											<Option>PCC Appoint
											<Option>Pre-Op Surgeon
											<Option>Post-Op Surgeon
											<Option>Psych
											<Option>Pulmonary Consult
											<Option>Renogram
											<Option>Rheumatology Consult
											<Option>RN Appoint
											<Option>Social Work Appoint
											<Option>Surgeon Eval
											<Option>Treadmill Stress Echo
											<Option>Urinalysis
											<Option>US
											<Option>Vascular Consult
											<option>
											<Option>K Living Donor Surgery
											<option>
											<option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther4 maxlength=500 size=20 ID="Text29">
									<Select style="font-size: 6.5pt" name=txtNewTestName5 ID="Select30">
											<Option>
											<Option>Whole Team Visit
											<Option>6 Month Follow-Up
											<Option>1 Year Follow-Up
											<Option>2 Year Follow-Up
											<Option>
											<Option>24h ABP monitor
											<Option>24h Ur
											<Option>ABGs
											<Option>Admission
											<Option>Admission to ER
											<Option>Alb/Cr Ratio
											<Option>Anesthesiology Appoint
											<Option>Anesthesiology Call
											<Option>Blood draw
											<Option>Blood draw - Post
											<Option>Cardiac Consult
											<Option>Cardiac Stress
											<Option>Colonoscopy
											<Option>CTAbdomen
											<Option>CTChest
											<Option>CXR
											<Option>Dermatology Consult
											<Option>Diabetes Consult
											<Option>ECHO
											<Option>EKG
											<Option>Endocrine Consult
											<Option>Fasting Lipid
											<Option>Follow-up 6 mos
											<Option>Follow-up 1 yr
											<Option>Follow-up 2 yrs
											<Option>2hr Glucose Tol
											<Option>3hr Glucose Tol
											<Option>HBA1C Type1
											<Option>HBA1C Type2
											<Option>Hepatology Consult
											<Option>HLA Typing
											<Option>HLA Typing/Crossmatch/ABO
											<Option>HLA Typing/NKR Typing/ABO
											<Option>HLA Typing/ABO/A1 Lectin/NKR Typing
											<Option>Hyper coag panel
											<Option>ID Consult
											<Option>IDA Appoint
											<Option>Iothalamate
											<Option>MRI
											<Option>Nephrology Appoint
											<Option>Nutrition Eval
											<Option>Pap Smear
											<Option>Pharmacy Eval
											<Option>Pr/Cr Ratio
											<Option>PCC Appoint
											<Option>Pre-Op Surgeon
											<Option>Post-Op Surgeon
											<Option>Psych
											<Option>Pulmonary Consult
											<Option>Renogram
											<Option>Rheumatology Consult
											<Option>RN Appoint
											<Option>Social Work Appoint
											<Option>Surgeon Eval
											<Option>Treadmill Stress Echo
											<Option>Urinalysis
											<Option>US
											<Option>Vascular Consult
											<option>
											<Option>K Living Donor Surgery
											<option>
											<option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther5 maxlength=500 size=20 ID="Text30"></td>
								<%ElseIf Request.Form("txtNewTestingSide")="Other" then%>
								<td align="center"><font size=-2><Select style="font-size: 6.5pt" name=txtNewTestName ID="Select39">
											<Option>
											<Option>Pre-Op Surgeon
											<Option>Anesthesiology Appoint
											<Option>Admission
											<Option>Post-Op Surgeon

											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther maxlength=500 size=20 ID="Text39">
											<Select style="font-size: 6.5pt" name=txtNewTestName2 ID="Select40">
											<Option>
											<Option>Pre-Op Surgeon
											<Option>Anesthesiology Appoint
											<Option>Admission
											<Option>Post-Op Surgeon

											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther2 maxlength=500 size=20 ID="Text40">
											<Select style="font-size: 6.5pt" name=txtNewTestName3 ID="Select41">
											<Option>
											<Option>Pre-Op Surgeon
											<Option>Anesthesiology Appoint
											<Option>Admission
											<Option>Post-Op Surgeon

											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther3 maxlength=500 size=20 ID="Text41">
											<Select style="font-size: 6.5pt" name=txtNewTestName4 ID="Select42">
											<Option>
											<Option>Pre-Op Surgeon
											<Option>Anesthesiology Appoint
											<Option>Admission
											<Option>Post-Op Surgeon
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther4 maxlength=500 size=20 ID="Text42">
											<Select style="font-size: 6.5pt" name=txtNewTestName5 ID="Select43">
											<Option>
											<Option>Pre-Op Surgeon
											<Option>Anesthesiology Appoint
											<Option>Admission
											<Option>Post-Op Surgeon
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther5 maxlength=500 size=20 ID="Text43"></td>

								<%ElseIf Request.Form("txtNewTestingSide")="Post Liver Tx" or Request.Form("txtNewTestingSide")="LTFU Liver"  then%>
								<td align="center"><font size=-2><Select style="font-size: 6.5pt" name=txtNewTestName ID="Select7">
											<Option>
											<Option>Standing Lab Order
											<Option>
											<Option>Tx Clinic Visit
											<Option>Tx Surgery Visit
											<Option>Post Surgery Visit
											<Option>LVOPP/FK
											<Option>LVOPP/CSA
											<Option>LVOPP/FK/RAPA
											<Option>LVOPP
											<Option>LVOPD1
											<Option>High Risk Donor Labs
											<Option>
											<Option>3mo Check out with Bx
											<Option>3mo Check out without Bx
											<Option>6mo LTFU with Bx
											<Option>6mo LTFU without Bx
											<Option>Annual LTFU with Bx
											<Option>Annual LTFU without Bx
											<Option>24Urea Nitrogen
											<Option>MAG3 Renal Study
											<Option>DMSA Renal Study
											<Option>Renal Ultrasound
											<Option>Liver Bx-Perc
											<Option>Liver Bx-Transjugular
											<Option>LVLTF/FK
											<Option>LVLTF/CSA
											<Option>LVLTF/FK/RAPA
											<Option>LVLTF
											<Option>
											<Option>24Ca
											<Option>24CrCL/Total Protein
											<Option>%Sat
											<Option>Abdominal CT
											<Option>Abdominal CT/Hydration w/Mucomyst
											<Option>Abdominal CT/KUB
											<Option>Abdominal CT/IVP
											<Option>Abdominal CT/Roosevelt
											<Option>Abdominal MRI
											<Option>Abdominal US
											<Option>Abdominal US guided Liver Bx
											<Option>Abdominal US guided paracentesis
											<Option>Abdominal US mark for biopsy
											<Option>Abdominal US mark for paracentesis
											<Option>Abdominal US with Elastography
											<Option>Abdominal US with dopplers
											<Option>Liver/Kidney US
											<Option>Admit to 4S for hydration with mucomyst
											<Option>Admitting Office
											<Option>AFP
											<Option>Angiogram
											<Option>Angiogram with possible IVC stent
											<Option>Angiogram with possible balloon angioplasty
											<Option>Biliary Drain Tube Check
											<Option>Bone Marrow Biopsy
											<Option>Bone scan
											<Option>Bone specific Alk
											<Option>Cardiology Consult
											<Option>Cavagram-IR
											<Option>Cholangiogram
											<Option>Chest CT
											<Option>Chest CT Non-Contrast
											<Option>CMV by PCR
											<Option>CMV Buffy coat
											<Option>Cognitive Therapy Consult
											<Option>CT with Cavagram
											<Option>CXR
											<Option>Cylex
											<Option>Derm Consult
											<Option>Dexascan
											<Option>Diabetes Care Center Consult
											<Option>Digestive Disease Consult
											<Option>DTPA GFR w/Limited CT
											<Option>EBV PCR
											<Option>ECHO
											<Option>EGD
											<Option>EKG
											<Option>ERCP-stent change
											<Option>ERCP-r/o Bil Dil
											<Option>EUS
											<Option>Evening Blood Draw
											<Option>FE, Ferritin
											<Option>Fibroscan
											<Option>Genotype
											<Option>Gyn Oncology Consult
											<Option>HBIG
											<Option>HBVsAB Titer
											<Option>HBVsag
											<Option>HBV PCR
											<Option>HCV RNA Genotype
											<Option>HCV RNA Quant
											<Option>Head MRI
											<Option>Head MRI with contrast
											<Option>Hematology Consult
											<Option>Hep Angiogram with possible Angioplasty
											<Option>Hepatology Visit/Med Spec
											<Option>Hepatology Visit/HepC
											<Option>Hepatology Visit/8SE
											<Option>Hernia Repair Evaluation
											<Option>HIV
											<Option>ID Consult
											<Option>Inhaled Pentamidine
											<Option>Interventional Radiology
											<Option>IR Clinic for possible TIPPS
											<Option>IR Removal of Tunnel Line
											<Option>Iron Studies
											<Option>IVC/hepatic vein Venogram +/- Venoplasty
											<Option>Kidney Bx with dopplers
											<Option>KUB
											<Option>Mammogram/Roosevelt
											<Option>MPA level
											<Option>MRCP
											<Option>Neurology Consult
											<Option>Neurology/Headache Consult
											<Option>Nutritional Evaluation
											<Option>Nutritional Follow-up
											<Option>Occupational Therapy Consult
											<Option>Occupational Medicine/Harborview
											<Option>OR Procedure
											<Option>Orthopedic Consult
											<Option>Outside Pathology
											<Option>Outside Radiology
											<Option>Pain Clinic Consult
											<Option>Paracentesis
											<Option>Parathyroid Hormone
											<Option>PERIOPERATIVE Pain Clinic
											<Option>Picc Port Blood Draw
											<Option>Plastics Consult
											<Option>PFT
											<Option>Physical Therapy Consult
											<Option>Pre-Anesthesia
											<Option>Psych Evaluation
											<Option>PTC
											<Option>PTT
											<Option>Pulmonary Consult
											<Option>Quantiferon Blood Test
											<Option>Renal Consult
											<Option>Renal Ultrasound
											<Option>Rheumatology Consult
											<Option>Roux Tube Study
											<Option>SCCA Consult
											<Option>Sniff X-ray in Flouro
											<Option>Social Work Follow-up
											<Option>Special Procedures 4S
											<Option>Swallowing Center
											<Option>T-Tube removal
											<Option>T-Tube Study in Flouro
											<Option>T-Tube Study in IR
											<Option>Testosterone
											<Option>Thoracentesis
											<Option>Thoracentesis Diagnostic and Therapeutic
											<Option>TIBC
											<Option>Transjugular Bx with pressure gradients
											<Option>Transplant Nephrology
											<Option>Transvaginal US
											<Option>Tsh
											<Option>Urine N-Telopeptide
											<Option>Urology Consult
											<Option>Vascular Diagnostics
											<Option>Vit D
											<option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther maxlength=500 size=20 ID="Text8">
											<Select style="font-size: 6.5pt" name=txtNewTestName2 ID="Select17">
											<Option>
											<Option>Standing Lab Order
											<Option>
											<Option>Tx Clinic Visit
											<Option>Tx Surgery Visit
											<Option>Post Surgery Visit
											<Option>LVOPP/FK
											<Option>LVOPP/CSA
											<Option>LVOPP/FK/RAPA
											<Option>LVOPP
											<Option>LVOPD1
											<Option>High Risk Donor Labs
											<Option>
											<Option>3mo Check out with Bx
											<Option>3mo Check out without Bx
											<Option>6mo LTFU with Bx
											<Option>6mo LTFU without Bx
											<Option>Annual LTFU with Bx
											<Option>Annual LTFU without Bx
											<Option>24Urea Nitrogen
											<Option>MAG3 Renal Study
											<Option>DMSA Renal Study
											<Option>Renal Ultrasound
											<Option>Liver Bx-Perc
											<Option>Liver Bx-Transjugular
											<Option>LVLTF/FK
											<Option>LVLTF/CSA
											<Option>LVLTF/FK/RAPA
											<Option>LVLTF
											<Option>
											<Option>24Ca
											<Option>24CrCL/Total Protein
											<Option>%Sat
											<Option>Abdominal CT
											<Option>Abdominal CT/Hydration w/Mucomyst
											<Option>Abdominal CT/KUB
											<Option>Abdominal CT/IVP
											<Option>Abdominal CT/Roosevelt
											<Option>Abdominal MRI
											<Option>Abdominal US
											<Option>Abdominal US guided Liver Bx
											<Option>Abdominal US guided paracentesis
											<Option>Abdominal US mark for biopsy
											<Option>Abdominal US mark for paracentesis
											<Option>Abdominal US with Elastography
											<Option>Abdominal US with dopplers
											<Option>Liver/Kidney US
											<Option>Admit to 4S for hydration with mucomyst
											<Option>Admitting Office
											<Option>AFP
											<Option>Angiogram
											<Option>Angiogram with possible IVC stent
											<Option>Angiogram with possible balloon angioplasty
											<Option>Biliary Drain Tube Check
											<Option>Bone Marrow Biopsy
											<Option>Bone scan
											<Option>Bone specific Alk
											<Option>Cardiology Consult
											<Option>Cavagram-IR
											<Option>Cholangiogram
											<Option>Chest CT
											<Option>Chest CT Non-Contrast
											<Option>CMV by PCR
											<Option>CMV Buffy coat
											<Option>Cognitive Therapy Consult
											<Option>CT with Cavagram
											<Option>CXR
											<Option>Cylex
											<Option>Derm Consult
											<Option>Dexascan
											<Option>Diabetes Care Center Consult
											<Option>Digestive Disease Consult
											<Option>DTPA GFR w/Limited CT
											<Option>EBV PCR
											<Option>ECHO
											<Option>EGD
											<Option>EKG
											<Option>ERCP-stent change
											<Option>ERCP-r/o Bil Dil
											<Option>EUS
											<Option>Evening Blood Draw
											<Option>FE, Ferritin
											<Option>Fibroscan
											<Option>Genotype
											<Option>Gyn Oncology Consult
											<Option>HBIG
											<Option>HBVsAB Titer
											<Option>HBVsag
											<Option>HBV PCR
											<Option>HCV RNA Genotype
											<Option>HCV RNA Quant
											<Option>Head MRI
											<Option>Head MRI with contrast
											<Option>Hematology Consult
											<Option>Hep Angiogram with possible Angioplasty
											<Option>Hepatology Visit/Med Spec
											<Option>Hepatology Visit/HepC
											<Option>Hepatology Visit/8SE
											<Option>Hernia Repair Evaluation
											<Option>HIV
											<Option>ID Consult
											<Option>Inhaled Pentamidine
											<Option>Interventional Radiology
											<Option>IR Clinic for possible TIPPS
											<Option>IR Removal of Tunnel Line
											<Option>Iron Studies
											<Option>IVC/hepatic vein Venogram +/- Venoplasty
											<Option>Kidney Bx with dopplers
											<Option>KUB
											<Option>Mammogram/Roosevelt
											<Option>MPA level
											<Option>MRCP
											<Option>Neurology Consult
											<Option>Neurology/Headache Consult
											<Option>Nutritional Evaluation
											<Option>Nutritional Follow-up
											<Option>Occupational Therapy Consult
											<Option>Occupational Medicine/Harborview
											<Option>OR Procedure
											<Option>Orthopedic Consult
											<Option>Outside Pathology
											<Option>Outside Radiology
											<Option>Pain Clinic Consult
											<Option>Paracentesis
											<Option>Parathyroid Hormone
											<Option>PERIOPERATIVE Pain Clinic
											<Option>Picc Port Blood Draw
											<Option>Plastics Consult
											<Option>PFT
											<Option>Physical Therapy Consult
											<Option>Pre-Anesthesia
											<Option>Psych Evaluation
											<Option>PTC
											<Option>PTT
											<Option>Pulmonary Consult
											<Option>Quantiferon Blood Test
											<Option>Renal Consult
											<Option>Renal Ultrasound
											<Option>Rheumatology Consult
											<Option>Roux Tube Study
											<Option>SCCA Consult
											<Option>Sniff X-ray in Flouro
											<Option>Social Work Follow-up
											<Option>Special Procedures 4S
											<Option>Swallowing Center
											<Option>T-Tube removal
											<Option>T-Tube Study in Flouro
											<Option>T-Tube Study in IR
											<Option>Testosterone
											<Option>Thoracentesis
											<Option>Thoracentesis Diagnostic and Therapeutic
											<Option>TIBC
											<Option>Transjugular Bx with pressure gradients
											<Option>Transplant Nephrology
											<Option>Transvaginal US
											<Option>Tsh
											<Option>Urine N-Telopeptide
											<Option>Urology Consult
											<Option>Vascular Diagnostics
											<Option>Vit D
											<option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther2 maxlength=500 size=20 ID="Text14">
											<Select style="font-size: 6.5pt" name=txtNewTestName3 ID="Select18">
											<Option>
											<Option>Standing Lab Order
											<Option>
											<Option>Tx Clinic Visit
											<Option>Tx Surgery Visit
											<Option>Post Surgery Visit
											<Option>LVOPP/FK
											<Option>LVOPP/CSA
											<Option>LVOPP/FK/RAPA
											<Option>LVOPP
											<Option>LVOPD1
											<Option>High Risk Donor Labs
											<Option>
											<Option>3mo Check out with Bx
											<Option>3mo Check out without Bx
											<Option>6mo LTFU with Bx
											<Option>6mo LTFU without Bx
											<Option>Annual LTFU with Bx
											<Option>Annual LTFU without Bx
											<Option>24Urea Nitrogen
											<Option>MAG3 Renal Study
											<Option>DMSA Renal Study
											<Option>Renal Ultrasound
											<Option>Liver Bx-Perc
											<Option>Liver Bx-Transjugular
											<Option>LVLTF/FK
											<Option>LVLTF/CSA
											<Option>LVLTF/FK/RAPA
											<Option>LVLTF
											<Option>
											<Option>24Ca
											<Option>24CrCL/Total Protein
											<Option>%Sat
											<Option>Abdominal CT
											<Option>Abdominal CT/Hydration w/Mucomyst
											<Option>Abdominal CT/KUB
											<Option>Abdominal CT/IVP
											<Option>Abdominal CT/Roosevelt
											<Option>Abdominal MRI
											<Option>Abdominal US
											<Option>Abdominal US guided Liver Bx
											<Option>Abdominal US guided paracentesis
											<Option>Abdominal US mark for biopsy
											<Option>Abdominal US mark for paracentesis
											<Option>Abdominal US with Elastography
											<Option>Abdominal US with dopplers
											<Option>Liver/Kidney US
											<Option>Admit to 4S for hydration with mucomyst
											<Option>Admitting Office
											<Option>AFP
											<Option>Angiogram
											<Option>Angiogram with possible IVC stent
											<Option>Angiogram with possible balloon angioplasty
											<Option>Biliary Drain Tube Check
											<Option>Bone Marrow Biopsy
											<Option>Bone scan
											<Option>Bone specific Alk
											<Option>Cardiology Consult
											<Option>Cavagram-IR
											<Option>Cholangiogram
											<Option>Chest CT
											<Option>Chest CT Non-Contrast
											<Option>CMV by PCR
											<Option>CMV Buffy coat
											<Option>Cognitive Therapy Consult
											<Option>CT with Cavagram
											<Option>CXR
											<Option>Cylex
											<Option>Derm Consult
											<Option>Dexascan
											<Option>Diabetes Care Center Consult
											<Option>Digestive Disease Consult
											<Option>DTPA GFR w/Limited CT
											<Option>EBV PCR
											<Option>ECHO
											<Option>EGD
											<Option>EKG
											<Option>ERCP-stent change
											<Option>ERCP-r/o Bil Dil
											<Option>EUS
											<Option>Evening Blood Draw
											<Option>FE, Ferritin
											<Option>Fibroscan
											<Option>Genotype
											<Option>Gyn Oncology Consult
											<Option>HBIG
											<Option>HBVsAB Titer
											<Option>HBVsag
											<Option>HBV PCR
											<Option>HCV RNA Genotype
											<Option>HCV RNA Quant
											<Option>Head MRI
											<Option>Head MRI with contrast
											<Option>Hematology Consult
											<Option>Hep Angiogram with possible Angioplasty
											<Option>Hepatology Visit/Med Spec
											<Option>Hepatology Visit/HepC
											<Option>Hepatology Visit/8SE
											<Option>Hernia Repair Evaluation
											<Option>HIV
											<Option>ID Consult
											<Option>Inhaled Pentamidine
											<Option>Interventional Radiology
											<Option>IR Clinic for possible TIPPS
											<Option>IR Removal of Tunnel Line
											<Option>Iron Studies
											<Option>IVC/hepatic vein Venogram +/- Venoplasty
											<Option>Kidney Bx with dopplers
											<Option>KUB
											<Option>Mammogram/Roosevelt
											<Option>MPA level
											<Option>MRCP
											<Option>Neurology Consult
											<Option>Neurology/Headache Consult
											<Option>Nutritional Evaluation
											<Option>Nutritional Follow-up
											<Option>Occupational Therapy Consult
											<Option>Occupational Medicine/Harborview
											<Option>OR Procedure
											<Option>Orthopedic Consult
											<Option>Outside Pathology
											<Option>Outside Radiology
											<Option>Pain Clinic Consult
											<Option>Paracentesis
											<Option>Parathyroid Hormone
											<Option>PERIOPERATIVE Pain Clinic
											<Option>Picc Port Blood Draw
											<Option>Plastics Consult
											<Option>PFT
											<Option>Physical Therapy Consult
											<Option>Pre-Anesthesia
											<Option>Psych Evaluation
											<Option>PTC
											<Option>PTT
											<Option>Pulmonary Consult
											<Option>Quantiferon Blood Test
											<Option>Renal Consult
											<Option>Renal Ultrasound
											<Option>Rheumatology Consult
											<Option>Roux Tube Study
											<Option>SCCA Consult
											<Option>Sniff X-ray in Flouro
											<Option>Social Work Follow-up
											<Option>Special Procedures 4S
											<Option>Swallowing Center
											<Option>T-Tube removal
											<Option>T-Tube Study in Flouro
											<Option>T-Tube Study in IR
											<Option>Testosterone
											<Option>Thoracentesis
											<Option>Thoracentesis Diagnostic and Therapeutic
											<Option>TIBC
											<Option>Transjugular Bx with pressure gradients
											<Option>Transplant Nephrology
											<Option>Transvaginal US
											<Option>Tsh
											<Option>Urine N-Telopeptide
											<Option>Urology Consult
											<Option>Vascular Diagnostics
											<Option>Vit D
											<option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther3 maxlength=500 size=20 ID="Text15">
											<Select style="font-size: 6.5pt" name=txtNewTestName4 ID="Select19">
											<Option>
											<Option>Standing Lab Order
											<Option>
											<Option>Tx Clinic Visit
											<Option>Tx Surgery Visit
											<Option>Post Surgery Visit
											<Option>LVOPP/FK
											<Option>LVOPP/CSA
											<Option>LVOPP/FK/RAPA
											<Option>LVOPP
											<Option>LVOPD1
											<Option>High Risk Donor Labs
											<Option>
											<Option>3mo Check out with Bx
											<Option>3mo Check out without Bx
											<Option>6mo LTFU with Bx
											<Option>6mo LTFU without Bx
											<Option>Annual LTFU with Bx
											<Option>Annual LTFU without Bx
											<Option>24Urea Nitrogen
											<Option>MAG3 Renal Study
											<Option>DMSA Renal Study
											<Option>Renal Ultrasound
											<Option>Liver Bx-Perc
											<Option>Liver Bx-Transjugular
											<Option>LVLTF/FK
											<Option>LVLTF/CSA
											<Option>LVLTF/FK/RAPA
											<Option>LVLTF
											<Option>
											<Option>24Ca
											<Option>24CrCL/Total Protein
											<Option>%Sat
											<Option>Abdominal CT
											<Option>Abdominal CT/Hydration w/Mucomyst
											<Option>Abdominal CT/KUB
											<Option>Abdominal CT/IVP
											<Option>Abdominal CT/Roosevelt
											<Option>Abdominal MRI
											<Option>Abdominal US
											<Option>Abdominal US guided Liver Bx
											<Option>Abdominal US guided paracentesis
											<Option>Abdominal US mark for biopsy
											<Option>Abdominal US mark for paracentesis
											<Option>Abdominal US with Elastography
											<Option>Abdominal US with dopplers
											<Option>Liver/Kidney US
											<Option>Admit to 4S for hydration with mucomyst
											<Option>Admitting Office
											<Option>AFP
											<Option>Angiogram
											<Option>Angiogram with possible IVC stent
											<Option>Angiogram with possible balloon angioplasty
											<Option>Biliary Drain Tube Check
											<Option>Bone Marrow Biopsy
											<Option>Bone scan
											<Option>Bone specific Alk
											<Option>Cardiology Consult
											<Option>Cavagram-IR
											<Option>Cholangiogram
											<Option>Chest CT
											<Option>Chest CT Non-Contrast
											<Option>CMV by PCR
											<Option>CMV Buffy coat
											<Option>Cognitive Therapy Consult
											<Option>CT with Cavagram
											<Option>CXR
											<Option>Cylex
											<Option>Derm Consult
											<Option>Dexascan
											<Option>Diabetes Care Center Consult
											<Option>Digestive Disease Consult
											<Option>DTPA GFR w/Limited CT
											<Option>EBV PCR
											<Option>ECHO
											<Option>EGD
											<Option>EKG
											<Option>ERCP-stent change
											<Option>ERCP-r/o Bil Dil
											<Option>EUS
											<Option>Evening Blood Draw
											<Option>FE, Ferritin
											<Option>Fibroscan
											<Option>Genotype
											<Option>Gyn Oncology Consult
											<Option>HBIG
											<Option>HBVsAB Titer
											<Option>HBVsag
											<Option>HBV PCR
											<Option>HCV RNA Genotype
											<Option>HCV RNA Quant
											<Option>Head MRI
											<Option>Head MRI with contrast
											<Option>Hematology Consult
											<Option>Hep Angiogram with possible Angioplasty
											<Option>Hepatology Visit/Med Spec
											<Option>Hepatology Visit/HepC
											<Option>Hepatology Visit/8SE
											<Option>Hernia Repair Evaluation
											<Option>HIV
											<Option>ID Consult
											<Option>Inhaled Pentamidine
											<Option>Interventional Radiology
											<Option>IR Clinic for possible TIPPS
											<Option>IR Removal of Tunnel Line
											<Option>Iron Studies
											<Option>IVC/hepatic vein Venogram +/- Venoplasty
											<Option>Kidney Bx with dopplers
											<Option>KUB
											<Option>Mammogram/Roosevelt
											<Option>MPA level
											<Option>MRCP
											<Option>Neurology Consult
											<Option>Neurology/Headache Consult
											<Option>Nutritional Evaluation
											<Option>Nutritional Follow-up
											<Option>Occupational Therapy Consult
											<Option>Occupational Medicine/Harborview
											<Option>OR Procedure
											<Option>Orthopedic Consult
											<Option>Outside Pathology
											<Option>Outside Radiology
											<Option>Pain Clinic Consult
											<Option>Paracentesis
											<Option>Parathyroid Hormone
											<Option>PERIOPERATIVE Pain Clinic
											<Option>Picc Port Blood Draw
											<Option>Plastics Consult
											<Option>PFT
											<Option>Physical Therapy Consult
											<Option>Pre-Anesthesia
											<Option>Psych Evaluation
											<Option>PTC
											<Option>PTT
											<Option>Pulmonary Consult
											<Option>Quantiferon Blood Test
											<Option>Renal Consult
											<Option>Renal Ultrasound
											<Option>Rheumatology Consult
											<Option>Roux Tube Study
											<Option>SCCA Consult
											<Option>Sniff X-ray in Flouro
											<Option>Social Work Follow-up
											<Option>Special Procedures 4S
											<Option>Swallowing Center
											<Option>T-Tube removal
											<Option>T-Tube Study in Flouro
											<Option>T-Tube Study in IR
											<Option>Testosterone
											<Option>Thoracentesis
											<Option>Thoracentesis Diagnostic and Therapeutic
											<Option>TIBC
											<Option>Transjugular Bx with pressure gradients
											<Option>Transplant Nephrology
											<Option>Transvaginal US
											<Option>Tsh
											<Option>Urine N-Telopeptide
											<Option>Urology Consult
											<Option>Vascular Diagnostics
											<Option>Vit D
											<option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther4 maxlength=500 size=20 ID="Text16">
											<Select style="font-size: 6.5pt" name=txtNewTestName5 ID="Select20">
											<Option>
											<Option>Standing Lab Order
											<Option>
											<Option>Tx Clinic Visit
											<Option>Tx Surgery Visit
											<Option>Post Surgery Visit
											<Option>LVOPP/FK
											<Option>LVOPP/CSA
											<Option>LVOPP/FK/RAPA
											<Option>LVOPP
											<Option>LVOPD1
											<Option>High Risk Donor Labs
											<Option>
											<Option>3mo Check out with Bx
											<Option>3mo Check out without Bx
											<Option>6mo LTFU with Bx
											<Option>6mo LTFU without Bx
											<Option>Annual LTFU with Bx
											<Option>Annual LTFU without Bx
											<Option>24Urea Nitrogen
											<Option>MAG3 Renal Study
											<Option>DMSA Renal Study
											<Option>Renal Ultrasound
											<Option>Liver Bx-Perc
											<Option>Liver Bx-Transjugular
											<Option>LVLTF/FK
											<Option>LVLTF/CSA
											<Option>LVLTF/FK/RAPA
											<Option>LVLTF
											<Option>
											<Option>24Ca
											<Option>24CrCL/Total Protein
											<Option>%Sat
											<Option>Abdominal CT
											<Option>Abdominal CT/Hydration w/Mucomyst
											<Option>Abdominal CT/KUB
											<Option>Abdominal CT/IVP
											<Option>Abdominal CT/Roosevelt
											<Option>Abdominal MRI
											<Option>Abdominal US
											<Option>Abdominal US guided Liver Bx
											<Option>Abdominal US guided paracentesis
											<Option>Abdominal US mark for biopsy
											<Option>Abdominal US mark for paracentesis
											<Option>Abdominal US with Elastography
											<Option>Abdominal US with dopplers
											<Option>Liver/Kidney US
											<Option>Admit to 4S for hydration with mucomyst
											<Option>Admitting Office
											<Option>AFP
											<Option>Angiogram
											<Option>Angiogram with possible IVC stent
											<Option>Angiogram with possible balloon angioplasty
											<Option>Biliary Drain Tube Check
											<Option>Bone Marrow Biopsy
											<Option>Bone scan
											<Option>Bone specific Alk
											<Option>Cardiology Consult
											<Option>Cavagram-IR
											<Option>Cholangiogram
											<Option>Chest CT
											<Option>Chest CT Non-Contrast
											<Option>CMV by PCR
											<Option>CMV Buffy coat
											<Option>Cognitive Therapy Consult
											<Option>CT with Cavagram
											<Option>CXR
											<Option>Cylex
											<Option>Derm Consult
											<Option>Dexascan
											<Option>Diabetes Care Center Consult
											<Option>Digestive Disease Consult
											<Option>DTPA GFR w/Limited CT
											<Option>EBV PCR
											<Option>ECHO
											<Option>EGD
											<Option>EKG
											<Option>ERCP-stent change
											<Option>ERCP-r/o Bil Dil
											<Option>EUS
											<Option>Evening Blood Draw
											<Option>FE, Ferritin
											<Option>Fibroscan
											<Option>Genotype
											<Option>Gyn Oncology Consult
											<Option>HBIG
											<Option>HBVsAB Titer
											<Option>HBVsag
											<Option>HBV PCR
											<Option>HCV RNA Genotype
											<Option>HCV RNA Quant
											<Option>Head MRI
											<Option>Head MRI with contrast
											<Option>Hematology Consult
											<Option>Hep Angiogram with possible Angioplasty
											<Option>Hepatology Visit/Med Spec
											<Option>Hepatology Visit/HepC
											<Option>Hepatology Visit/8SE
											<Option>Hernia Repair Evaluation
											<Option>HIV
											<Option>ID Consult
											<Option>Inhaled Pentamidine
											<Option>Interventional Radiology
											<Option>IR Clinic for possible TIPPS
											<Option>IR Removal of Tunnel Line
											<Option>Iron Studies
											<Option>IVC/hepatic vein Venogram +/- Venoplasty
											<Option>Kidney Bx with dopplers
											<Option>KUB
											<Option>Mammogram/Roosevelt
											<Option>MPA level
											<Option>MRCP
											<Option>Neurology Consult
											<Option>Neurology/Headache Consult
											<Option>Nutritional Evaluation
											<Option>Nutritional Follow-up
											<Option>Occupational Therapy Consult
											<Option>Occupational Medicine/Harborview
											<Option>OR Procedure
											<Option>Orthopedic Consult
											<Option>Outside Pathology
											<Option>Outside Radiology
											<Option>Pain Clinic Consult
											<Option>Paracentesis
											<Option>Parathyroid Hormone
											<Option>PERIOPERATIVE Pain Clinic
											<Option>Picc Port Blood Draw
											<Option>Plastics Consult
											<Option>PFT
											<Option>Physical Therapy Consult
											<Option>Pre-Anesthesia
											<Option>Psych Evaluation
											<Option>PTC
											<Option>PTT
											<Option>Pulmonary Consult
											<Option>Quantiferon Blood Test
											<Option>Renal Consult
											<Option>Renal Ultrasound
											<Option>Rheumatology Consult
											<Option>Roux Tube Study
											<Option>SCCA Consult
											<Option>Sniff X-ray in Flouro
											<Option>Social Work Follow-up
											<Option>Special Procedures 4S
											<Option>Swallowing Center
											<Option>T-Tube removal
											<Option>T-Tube Study in Flouro
											<Option>T-Tube Study in IR
											<Option>Testosterone
											<Option>Thoracentesis
											<Option>Thoracentesis Diagnostic and Therapeutic
											<Option>TIBC
											<Option>Transjugular Bx with pressure gradients
											<Option>Transplant Nephrology
											<Option>Transvaginal US
											<Option>Tsh
											<Option>Urine N-Telopeptide
											<Option>Urology Consult
											<Option>Vascular Diagnostics
											<Option>Vit D
											<option>Other
											</Select>
											<input style="font-size: 6.5pt" type=text name=txtNewOther5 maxlength=500 size=20 ID="Text17"></td>
								<%end If%>
								<td align="center"><font size=-2><Select style="font-size: 6.5pt" name=txtNewUrgency ID="Select10">
											<%If Request.Form("txtNewTestingSide")="Pre KP Tx" then%>
											<Option>Routine
											<Option  value="Schedule-Re">Reschedule
											<Option>Xpedite
											<%else %>
											<Option>Routine
											<Option  value="Schedule-Re">Reschedule
											<Option>Urgent Reschedule
											<Option>Urgent
											<Option>Xpedite
											<%end if %>
											</Select></td>
								<td align="center"><font size=-2><input style="font-size: 6.5pt" type=text name=txtNewTestDueDate onBlur="validate_date(this,'Due Date')" maxlength=10 size=10 ID="Text3"></td>
								<td align="center"><font size=-2><Select style="font-size: 6.5pt" name=txtNewRepeatIn ID="Select8">
											<Option>
											<Option>1 month
											<Option>3 months
											<Option>6 months
											<Option>12 months
											<Option>1-2 times/per week
											<Option>1 week
											<Option>2 weeks
											</Select></td>
								<td align="center"><font size=-2><textarea style="font-size: 8pt" rows=10 cols=30 name=txtNewIndication ></textarea></td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees Where Job='MD' and Inactive = 0 Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td align="center"><font size=-2><Select style="font-size: 6.5pt" name=txtNewReviewedBy ID="Select5">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<%if not objRS6.EOF then  %>
							<option value="<%=objRS3("EmployeeID")%>" <% If objRS3("EmployeeID")=objRS6("EmployeeID") Then Response.Write "SELECTED"%>>
							<%else %>
							<option value="<%=objRS3("EmployeeID")%>" >
							<%end if %>
							<%=objRS3("EmployLName")&", "&objRS3("EmployFName")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						<%if Request.Form("txtNewTestingSide")="Pre Liver Tx" or Request.Form("txtNewTestingSide")="Pre Intestine Tx" or Request.Form("txtNewTestingSide")="Intestinal Care" then%>
							<%Set objRSPCC =  Server.CreateObject("ADODB.Recordset")
							objRSPCC.Open "Select * from Employees Where EmployeeID in (630,306,208, 811,741,905,763,986) Order by EmployFName", Oconn, 1, 3
								%>
							<td align="center"><font size=-2><Select style="font-size: 6.5pt" name=txtNewScheduledBy ID="Select6">
							<option></option>
							<option value="1" >LOCALLY</option>

							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSPCC.EOF%>
							<option value="<%=objRSPCC("EmployeeID")%>" >
							<%=objRSPCC("EmployFName")%></option>
							<%
							objRSPCC.MoveNext
							Loop
							'Close and dereference database objects
							objRSPCC.Close
							Set objRSPCC = Nothing

							%>
							</select></td>
						<%elseif Request.Form("txtNewTestingSide")="Pre KP Tx" then%>
							<%Set objRSPCC =  Server.CreateObject("ADODB.Recordset")
							objRSPCC.Open "Select * from Employees Where EmployeeID in (544,830,855) Order by EmployFName", Oconn, 1, 3
								%>
							<td align="center"><font size=-2><Select style="font-size: 6.5pt" name=txtNewScheduledBy ID="Select51">



							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSPCC.EOF%>
							<option value="<%=objRSPCC("EmployeeID")%>" >
							<%=objRSPCC("EmployFName")%></option>
							<%
							objRSPCC.MoveNext
							Loop
							'Close and dereference database objects
							objRSPCC.Close
							Set objRSPCC = Nothing

							%>
							</select></td>
						<%elseif Request.Form("txtNewTestingSide")="Post KP Tx" or Request.Form("txtNewTestingSide")="LTFU KP"  then%>

							<%Set objRSPCC =  Server.CreateObject("ADODB.Recordset")
							objRSPCC.Open "Select * from Employees Where (Job='PCC' or Job='Nurse') and Inactive=0 Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td align="center"><font size=-2><Select style="font-size: 6.5pt" name=txtNewScheduledBy ID="Select49">
							<option></option>

							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSPCC.EOF%>
							<option value="<%=objRSPCC("EmployeeID")%>" <% If objRSPCC("EmployeeID")=365 Then Response.Write "SELECTED"%>>
							<%=objRSPCC("EmployLName")&", "& objRSPCC("EmployFName")%></option>
							<%
							objRSPCC.MoveNext
							Loop
							'Close and dereference database objects
							objRSPCC.Close
							Set objRSPCC = Nothing

							%>
							</select></td>
						<%elseif Request.Form("txtNewTestingSide")="Post Liver Tx" or Request.Form("txtNewTestingSide")="LTFU Liver"  then%>

							<%Set objRSPCC =  Server.CreateObject("ADODB.Recordset")
							objRSPCC.Open "Select * from Employees Where (Job='PCC' or Job='Nurse') and Inactive=0 Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td align="center"><font size=-2><Select style="font-size: 6.5pt" name=txtNewScheduledBy ID="Select50">
							<option></option>

							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSPCC.EOF%>
							<option value="<%=objRSPCC("EmployeeID")%>" <% If objRSPCC("EmployeeID")=517 Then Response.Write "SELECTED"%>>
							<%=objRSPCC("EmployLName")&", "& objRSPCC("EmployFName")%></option>
							<%
							objRSPCC.MoveNext
							Loop
							'Close and dereference database objects
							objRSPCC.Close
							Set objRSPCC = Nothing

							%>
							</select></td>
						<%Else%>
							<%Set objRSPCC =  Server.CreateObject("ADODB.Recordset")
							objRSPCC.Open "Select * from Employees Where (Job='PCC' or Job='Nurse') and Inactive=0 Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td align="center"><font size=-2><Select style="font-size: 6.5pt" name=txtNewScheduledBy ID="Select13">
							<option></option>
							<option value="1" >LOCALLY</option>

							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSPCC.EOF%>
							<option value="<%=objRSPCC("EmployeeID")%>" >
							<%=objRSPCC("EmployLName")&", "& objRSPCC("EmployFName")%></option>
							<%
							objRSPCC.MoveNext
							Loop
							'Close and dereference database objects
							objRSPCC.Close
							Set objRSPCC = Nothing

							%>
							</select></td>
						<%End If%>
								<td align="center"><font size=-2><input style="font-size: 6.5pt" type=text name=txtNewDateScheduled onBlur="validate_date(this,'Scheduled Date')" maxlength=10 size=10 ID="Text6"></td>
								<td align="center"><font size=-2><input style="font-size: 6.5pt" type=text name=txtNewTimeScheduled  maxlength=10 size=10 ID="Text12"></td>
								<td align="center"><font size=-2><input style="font-size: 6.5pt" type=text name=txtNewDateCancelled  onBlur="validate_date(this,'Cancelled Date')" maxlength=10 size=10 ID="Text23"></td>
								<td></td>
								<td></td>
								<td align="center"><font size=-2><textarea style="font-size: 8pt" rows=4 cols=30 name=txtNewComments ID="Textarea3"></textarea></td>

							</tr>

				<%ELse%>

							<form action=testSchedule.asp?ID=<%=Request.QueryString("ID")%> method=post name=frmDisplay ID="Form3">
									<input style="font-size: 6.5pt" type="hidden" name="Action" value="Update" ID="Hidden3">
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save" ID="Submit1">
								<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset1">
								<%end If%>

								<b><input type=checkbox name=txtCrOver value=1 <% If objRS2("CrOver") Then Response.Write "CHECKED"%> ID="Checkbox3"> Creatinine value over 1.2
									<input type=checkbox name=txtContrastAllergy value=1 <% If objRS2("ContrastAllergy") Then Response.Write "CHECKED"%> ID="Checkbox4"> Contrast dye allergy
									<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							        objRS3.Open "Select Name, UPIN from Attendings where HepAdvocate=1 ORDER BY Name", Oconn, 1, 3%>
									<font color = "purple"> Hep. Advocate: Dr. <select name=cboHepUPIN >
							        <option></option>
							        <%
							        'Loop through the recordset adding each coordinators to the combo box
							        if not objRS6.EOF then
							                Do While Not objRS3.EOF%>
							                <option value="<%=objRS3("UPIN")%>" <% If objRS6("HepUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
							                <%=objRS3("Name")%></option>
							                <%
							                objRS3.MoveNext
							                Loop
							        Else
							            Do While Not objRS3.EOF%>
							                <option value="<%=objRS3("UPIN")%>"><%=objRS3("Name")%></option>
							                <%
							                objRS3.MoveNext
							                Loop


							        End If

							        'Close and dereference database objects
							        objRS3.Close
							        Set objRS3 = Nothing

							        %>

							        </select>
									</font>
									</b>

									<tr ><td align="left" colspan="4"><font size=-2><Select style="font-size: 6.5pt" name=txtNewTestingSide ID="Select1">
											<Option>
											<Option>Hepatology
											<Option>Pre KP Tx
											<Option>Pre Liver Tx
											<Option>Pre Intestine Tx
											<Option>Post KP Tx
											<Option>Post Liver Tx
											<Option>Donor
											<Option>Liver Donor
											<Option>LTFU Liver
											<Option>LTFU KP
											<Option>Intestinal Care
											<Option>Other
											</Select>
											<input type="submit" name="SubmitArea" value="Next" ID="Submit2">
										<input type="hidden" name="ActionSubmitArea" value="Next" ID="Hidden4">

										</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
								</tr>

				<%End If%>
							<%Do While not objRS4.EOF%>
							<tr><td align="center"><font size=-2><input type=checkbox name="DELETE<%=objRS4("ScheduleID")%>" value=1 ID="Checkbox1"></td>
							<%if UserRS("userlogin")="jowill" then %>
								<%if Len(objRS4("DateCancelled"))>0  or Len(objRS4("DateScheduled"))>0 then%>
								<td align="center"><font size=-2><%=objRS4("TestingSide")%></td>
								<input type="hidden" name="txtTestingSide<%=objRS4("ScheduleID")%>" value="<%=objRS4("TestingSide")%>" >
								<%else %>
								<td align="center"><font size=-2><Select name="txtTestingSide<%=objRS4("ScheduleID")%>" >
								                    <Option <% If objRS4("TestingSide")="" Then Response.Write "Selected"%>>
								                    <Option <% If objRS4("TestingSide")="Hepatology" Then Response.Write "Selected"%>>Hepatology
								                    <Option <% If objRS4("TestingSide")="Pre KP Tx" Then Response.Write "Selected"%>>Pre KP Tx
								                    <Option <% If objRS4("TestingSide")="Pre Liver Tx" Then Response.Write "Selected"%>>Pre Liver Tx
								                    <Option <% If objRS4("TestingSide")="Pre Intestine Tx" Then Response.Write "Selected"%>>Pre Intestine Tx
								                    <Option <% If objRS4("TestingSide")="Post KP Tx" Then Response.Write "Selected"%>>Post KP Tx
								                    <Option <% If objRS4("TestingSide")="Post Liver Tx" Then Response.Write "Selected"%>>Post Liver Tx
								                    <Option <% If objRS4("TestingSide")="Donor" Then Response.Write "Selected"%>>Donor
								                    <Option <% If objRS4("TestingSide")="Liver Donor" Then Response.Write "Selected"%>>Liver Donor
								                    <Option <% If objRS4("TestingSide")="LTFU Liver" Then Response.Write "Selected"%>>LTFU Liver
								                    <Option <% If objRS4("TestingSide")="LTFU KP" Then Response.Write "Selected"%>>LTFU KP
								                    <Option <% If objRS4("TestingSide")="Intestinal Care" Then Response.Write "Selected"%>>Intestinal Care
								                    <Option <% If objRS4("TestingSide")="Other" Then Response.Write "Selected"%>>Other
								                    </Select>

								</td>
								<%end if %>
							<%else %>
							<td align="center"><font size=-2><%=objRS4("TestingSide")%></td>
								<input type="hidden" name="txtTestingSide<%=objRS4("ScheduleID")%>" value="<%=objRS4("TestingSide")%>" >
							<%end if %>
								<td><font size=-2><%if Len(objRS4("DateCancelled"))>0 then response.Write "Cancelled" else if Len(objRS4("DateScheduled"))>0 then response.Write "Scheduled" else if Len(objRS4("DateCleared"))>0 then response.Write "Fin Cleared" else if Len(objRS4("DateOrdered"))>0 then response.Write "MD Signed" else response.Write "Entered"%></td>
								<td align="center"><font size=-2><%=objRS4("EmployFName")&" "&objRS4("EmployLName")&" "&objRS4("DateEntered")%></td>
                                <%If objRS4("TestingSide")="Pre KP Tx" then%>
                                    
								    <td align="center"><input type=checkbox  <%if objRS4("FinAuthSent") then Response.Write "CHECKED"%> name="txtFinAuth<%=objRS4("ScheduleID")%>"  value=1 ><font size=-2><%= objRS4("FinAuth")%></td>
								                                 
                                <%else %>
                                <td>&nbsp;</td>
                                <%end if %>
								<%if Len(objRS4("DateOrdered"))>0 or Len(objRS4("DateCancelled"))>0 or Len(objRS4("DateScheduled"))>0 or objRS4("ScheduledBy")=1 then%>
										<td align="center" <%if Len(objRS4("DateScheduled"))>0 then response.write "bgcolor=#dbdbdb" %> > <font size=-2><%=objRS4("TestName") &" "& objRS4("Other")%>
										<input type="hidden" name="txtOther<%=objRS4("ScheduleID")%>" value="<%=objRS4("Other")%>" ID="Hidden5">
										<%if FullAccess and (objRS4("TestName")="3mo Check out with Bx" or objRS4("TestName")="3mo Check out without Bx" or objRS4("TestName")="6mo LTFU with Bx" or objRS4("TestName")="6mo LTFU without Bx" or objRS4("TestName")="Annual LTFU with Bx" or objRS4("TestName")="Annual LTFU without Bx" ) then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="Expand" ID="Submit4">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden15">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden16">
										<%End If%>

										<%if FullAccess and (objRS4("TestName")="Full Work-up" or objRS4("TestName")="HCC Full Work-up" or objRS4("TestName")="Insurance based studies" ) then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="ExpandPreL" ID="Submit11">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden27">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden28">
										<%End If%>

										<%if FullAccess and (objRS4("TestName")="Full Intestine Work-up"  ) then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="ExpandPreI" ID="Submit29">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden60">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden61">
										<%End If%>

										<%if FullAccess and (objRS4("TestName")="Standard Work-up"  ) then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="ExpandPreK" ID="Submit13">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden31">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden32">
										<%End If%>

										<%if FullAccess and (objRS4("TestName")="Tx Renal Bx Schedule"  ) then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="ExpandPostK" ID="Submit15">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden35">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden36">
										<%End If%>

										<%if FullAccess and (objRS4("TestName")="Post-Tx 1st Visit Protocol"  ) then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="ExpandPostKVisit" ID="Submit28">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden58">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden59">
										<%End If%>

										<%if FullAccess and objRS4("TestName")="K Recipient Tx" then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="ExpandKP" ID="Submit7">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden20">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden21">
										<%End If%>

										<%if FullAccess and objRS4("TestName")="K Living Donor Surgery"  then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="ExpandK" ID="Submit8">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden22">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden23">
										<%End If%>
										<%if FullAccess and objRS4("TestName")="Whole Team Visit"  then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="ExpandLKD" ID="Submit19">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden40">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden41">
										<%End If%>
										<%if FullAccess and objRS4("TestName")="6 Month Follow-Up"  then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="Expand6mFU" ID="Submit21">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden44">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden45">
										<%End If%>
										<%if FullAccess and objRS4("TestName")="1 Year Follow-Up"  then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="Expand1yFU" ID="Submit22">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden46">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden47">
										<%End If%>
										<%if FullAccess and objRS4("TestName")="2 Year Follow-Up"  then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="Expand2yFU" ID="Submit23">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden48">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden49">
										<%End If%>
										</td>
										<td align="center"><font size=-2><%=objRS4("Urgency")%>&nbsp;</td>
										<input type="hidden" name="txtUrgency<%=objRS4("ScheduleID")%>" value="<%=objRS4("Urgency")%>" ID="Hidden12">

										<td align="center"><font size=-2><%=objRS4("TestDueDate")%>&nbsp;
										<input type="hidden" name="txtTestDueDate<%=objRS4("ScheduleID")%>" value="<%=objRS4("TestDueDate")%>" >
										</td>
										<td align="center"><font size=-2><%=objRS4("RepeatIn")%>&nbsp;</td>
										<input type="hidden" name="txtRepeatIn<%=objRS4("ScheduleID")%>" value="<%=objRS4("RepeatIn")%>" ID="Hidden6">
										<td align="center"><font size=-2><%=objRS4("Indication")%>&nbsp;</td>
										<input type="hidden" name="txtIndication<%=objRS4("ScheduleID")%>" value="<%=objRS4("Indication")%>" ID="Hidden8">

											<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
											objRS3.Open  "Select * from Employees Where  EmployeeID='"&objRS4("ReviewedBy")&"' ", Oconn, 1, 3%>
										<td align="center"><font size=-2><%If not objRS3.EOF then response.Write objRS3("EmployFName")&" "& objRS3("EmployLName")%><br><%=objRS4("DateOrdered")%></td>
										<input type="hidden" name="txtReviewedBy<%=objRS4("ScheduleID")%>" value="<%=objRS4("ReviewedBy")%>" ID="Hidden7">

											<%objRS3.Close
											Set objRS3 = Nothing%>

								<%else%>

								<td align="center"><font size=-2> <%=objRS4("TestName")%>
										<input style="font-size: 6.5pt" type=text name="txtOther<%=objRS4("ScheduleID")%>" maxlength=500 size=20 value="<%=objRS4("Other")%>">
										<%if FullAccess and (objRS4("TestName")="3mo Check out with Bx" or objRS4("TestName")="3mo Check out without Bx" or objRS4("TestName")="6mo LTFU with Bx" or objRS4("TestName")="6mo LTFU without Bx" or objRS4("TestName")="Annual LTFU with Bx" or objRS4("TestName")="Annual LTFU without Bx") then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="Expand" >
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> >
										<%End If%>
										<%if FullAccess and  (objRS4("TestName")="Full Work-up" or objRS4("TestName")="HCC Full Work-up" or objRS4("TestName")="Insurance based studies" ) then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="ExpandPreL" ID="Submit12">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden29">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden30">
										<%End If%>

										<%if FullAccess and (objRS4("TestName")="Full Intestine Work-up"  ) then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="ExpandPreI" ID="Submit30">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden62">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden63">
										<%End If%>

										<%if FullAccess and  (objRS4("TestName")="Standard Work-up" ) then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="ExpandPreK" ID="Submit14">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden33">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden34">
										<%End If%>

										<%if FullAccess and  (objRS4("TestName")="Tx Renal Bx Schedule" ) then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="ExpandPostK" ID="Submit16">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden37">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden38">
										<%End If%>

										<%if FullAccess and  (objRS4("TestName")="Post-Tx 1st Visit Protocol" ) then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="ExpandPostKVisit" ID="Submit27">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden56">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden57">
										<%End If%>

										<%if FullAccess and  objRS4("TestName")="K Recipient Tx" then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="ExpandKP" ID="Submit6">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden18">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden19">
										<%End If%>
										<%if FullAccess and objRS4("TestName")="K Living Donor Surgery"  then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="ExpandK" ID="Submit9">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden24">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden25">
										<%End If%>
										<%if FullAccess and objRS4("TestName")="Whole Team Visit"  then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="ExpandLKD" ID="Submit20">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden42">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden43">
										<%End If%>
										<%if FullAccess and objRS4("TestName")="6 Month Follow-Up"  then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="Expand6mFU" ID="Submit24">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden50">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden51">
										<%End If%>
										<%if FullAccess and objRS4("TestName")="1 Year Follow-Up"  then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="Expand1yFU" ID="Submit25">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden52">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden53">
										<%End If%>
										<%if FullAccess and objRS4("TestName")="2 Year Follow-Up"  then %>
										<input type=submit name="btnSubmit<%=objRS4("ScheduleID")%>" value="Expand2yFU" ID="Submit26">
										<input type="hidden" name="txtTest" value="<%=objRS4("TestName")%>" ID="Hidden54">
										<input type="hidden" name="txtID" value=<%=objRS4("ScheduleID")%> ID="Hidden55">
										<%End If%>
										</td>



								<td align="center"><font size=-2><Select style="font-size: 6.5pt" name="txtUrgency<%=objRS4("ScheduleID")%>" ID="Select11">
											<Option <% If objRS4("Urgency")="Routine" Then Response.Write "Selected"%>>Routine
											<Option <% If objRS4("Urgency")="Schedule-Re" Then Response.Write "Selected"%> value="Schedule-Re">Reschedule
											<Option <% If objRS4("Urgency")="Urgent Reschedule" Then Response.Write "Selected"%>>Urgent Reschedule
											<Option <% If objRS4("Urgency")="Urgent" Then Response.Write "Selected"%>>Urgent
											<Option <% If objRS4("Urgency")="Xpedite" Then Response.Write "Selected"%>>Xpedite
											</Select></td>
								<td align="center"><font size=-2><input style="font-size: 6.5pt" type=text name="txtTestDueDate<%=objRS4("ScheduleID")%>" size=10 onBlur="validate_date(this,'Due Date')" maxlength=10 value="<%=objRS4("TestDueDate")%>"></td>
								<td align="center"><font size=-2><Select style="font-size: 6.5pt" name="txtRepeatIn<%=objRS4("ScheduleID")%>">
											<Option <% If objRS4("RepeatIn")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("RepeatIn")="1 month" Then Response.Write "Selected"%>><font size=-2>1 month
											<Option <% If objRS4("RepeatIn")="3 months" Then Response.Write "Selected"%>><font size=-2>3 months
											<Option <% If objRS4("RepeatIn")="6 months" Then Response.Write "Selected"%>><font size=-2>6 months
											<Option <% If objRS4("RepeatIn")="12 months" Then Response.Write "Selected"%>>12 months
											<Option <% If objRS4("RepeatIn")="1-2 times/per week" Then Response.Write "Selected"%>>1-2 times/per week
											<Option <% If objRS4("RepeatIn")="1 week" Then Response.Write "Selected"%>>1 week
											<Option <% If objRS4("RepeatIn")="2 weeks" Then Response.Write "Selected"%>>2 weeks</Select></td>
								<td align="center"><font size=-2><textarea style="font-size: 8pt" rows=4 cols=20 name="txtIndication<%=objRS4("ScheduleID")%>" ><%=objRS4("Indication")%></textarea></td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open  "Select * from Employees Where Job='MD' and Inactive=0 Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td align="center"><font size=-2><select style="font-size: 6.5pt" name="txtReviewedBy<%=objRS4("ScheduleID")%>" >
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("EmployeeID")%>" <% If objRS4("ReviewedBy")=objRS3("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRS3("EmployLName")&", "& objRS3("EmployFName")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>

							<%end If%>

							<%if Len(objRS4("DateScheduled"))>0 or Len(objRS4("DateCancelled"))>0 or objRS4("ScheduledBy")=1 then%>
							<%Set objRSPCC =  Server.CreateObject("ADODB.Recordset")
							objRSPCC.Open "Select * from Employees Where EmployeeID='"&objRS4("ScheduledBy")&"' ", Oconn, 1, 3	%>
							<td align="center"><font size=-2><%if not objRSPCC.EOF then response.Write objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
												<%if objRS4("ScheduledBy")=1 then response.Write "LOCALLY"%>&nbsp;</td>
							<input type="hidden" name="txtScheduledBy<%=objRS4("ScheduleID")%>" value="<%=objRS4("ScheduledBy")%>" ID="Hidden9">
							<%objRSPCC.Close
							Set objRSPCC = Nothing	%>

								<td align="center"><font size=-2><%=objRS4("DateScheduled")%>&nbsp;</td>
									<input type="hidden" name="txtDateScheduled<%=objRS4("ScheduleID")%>" value="<%=objRS4("DateScheduled")%>" ID="Hidden10">
								<td align="center"><font size=-2><%=Right(objRS4("TimeScheduled"),11)%>&nbsp;</td>
									<input type="hidden" name="txtTimeScheduled<%=objRS4("ScheduleID")%>" value="<%=objRS4("TimeScheduled")%>" ID="Hidden13">

								<%if Len(objRS4("DateCancelled"))>0 then%>
								<td align="center"><font size=-2><%=objRS4("DateCancelled")%>&nbsp;</td>
									<input type="hidden" name="txtDateCancelled<%=objRS4("ScheduleID")%>" value="<%=objRS4("DateCancelled")%>" ID="Hidden14">
								<%Else%>
								<td align="center"><font size=-2><input style="font-size: 6.5pt" type=text name="txtDateCancelled<%=objRS4("ScheduleID")%>" size=10 onBlur="validate_date(this,'Cancelled Date')" maxlength=10 value="<%=objRS4("DateCancelled")%>" ID="Text25"></td>
								<%end IF%>
								<td align="center"> <input type=checkbox name="txtLetterSent<%=objRS4("ScheduleID")%>" value=1 <%If objRS4("LetterSent") or objRS4("LetterNotNeeded") then Response.Write "CHECKED"%> ID="Checkbox5"></td>
								<td align="center"> <input type=checkbox name="txtResultSent<%=objRS4("ScheduleID")%>" value=1 <%If objRS4("ResultSent") then Response.Write "CHECKED"%> ID="Checkbox6"></td>
								<td align="center"><font size=-2><%=objRS4("Comments")%>&nbsp;</td>
										<input type="hidden" name="txtComments<%=objRS4("ScheduleID")%>" value="<%=objRS4("Comments")%>" ID="Hidden11">
								</tr>
							<%else%>
							<%Set objRSPCC =  Server.CreateObject("ADODB.Recordset")
							objRSPCC.Open "Select * from Employees Where (Job='PCC' or Job='Nurse') and Inactive=0 Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td align="center"><font size=-2><select style="font-size: 6.5pt" name="txtScheduledBy<%=objRS4("ScheduleID")%>" ID="Select9">
							<option></option>
							<option value="1" <%if objRS4("ScheduledBy")=1 then response.Write "Selected"%>>LOCALLY</option>

							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSPCC.EOF%>
							<option value="<%=objRSPCC("EmployeeID")%>" <% If objRS4("ScheduledBy")=objRSPCC("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSPCC("EmployLName")&", "& objRSPCC("EmployFName")%></option>
							<%
							objRSPCC.MoveNext
							Loop
							'Close and dereference database objects
							objRSPCC.Close
							Set objRSPCC = Nothing

							%>
							</select></td>
								<td align="center"><font size=-2><input style="font-size: 6.5pt" type=text name="txtDateScheduled<%=objRS4("ScheduleID")%>" size=10 onBlur="validate_date(this,'Scheduled Date')" maxlength=10 value="<%=objRS4("DateScheduled")%>" ID="Text4"></td>
								<td align="center"><font size=-2><input style="font-size: 6.5pt" type=text name="txtTimeScheduled<%=objRS4("ScheduleID")%>" size=10  maxlength=10 value="<%=objRS4("TimeScheduled")%>" ID="Text13"></td>
								<td align="center"><font size=-2><input style="font-size: 6.5pt" type=text name="txtDateCancelled<%=objRS4("ScheduleID")%>" size=10 onBlur="validate_date(this,'Cancelled Date')" maxlength=10 value="<%=objRS4("DateCancelled")%>" ID="Text24"></td>
								<td align="center"> <input type=checkbox name="txtLetterSent<%=objRS4("ScheduleID")%>" value=1 <%If objRS4("LetterSent") or objRS4("LetterNotNeeded") then Response.Write "CHECKED"%>></td>
								<td align="center"> <input type=checkbox name="txtResultSent<%=objRS4("ScheduleID")%>" value=1 <%If objRS4("ResultSent") then Response.Write "CHECKED"%> ID="Checkbox7"></td>
								<td align="center"><font size=-2><textarea style="font-size: 8pt" rows=4 cols=20 name="txtComments<%=objRS4("ScheduleID")%>" ID="Textarea1"><%=objRS4("Comments")%></textarea></td>
								</tr>
							<%end if%>

							<%objRS4.MoveNext
							Loop%>
						</table>
						<%objRS4.Close
						Set objRS4 = Nothing
						Set objParm4 = Nothing
						Set objCmd4 = Nothing
						%>
						<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type="hidden" name="Prior2016" value="<%=Request.Form("Prior2016")%>" >
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
								</form></td>
							<td>
					<%if not objRS.EOF then %>

					<form action="listTestSchedulorNotif.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
					<b>See Your Reminders/Letters Needed:	</b>
					<input type="hidden" name="txtSchedulorID" value="<%=objRS("EmployeeID")%>" ID="Hidden17">
					<input type=submit name=btnSubmit value="GO" ID="Submit5">
					&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
					<a href=<%=Session("max2Url")%>processMsc.aspx?page=allergy/allergy.jsp|personMRN=<%=MRN%>|hospCode=U target=mindscapeFrame>See Allergies</a>
					</form>
					<%end if %>
					</td>
					<tr><td><form action=testSchedule.asp?ID=<%=Request.QueryString("ID")%> method=post name=frmDisplay >
					<%if not objRS.EOF then %>
					<input type="hidden" name="txtSchedulorID" value="<%=objRS("EmployeeID")%>" ID="Hidden39">
					<%end if %>
					<input type="hidden" name="Prior2016" value="True" >
					<input type=submit name=btnSubmit value="See All Tests Prior to 2016" ID="Submit17">
					</form></td></tr>

					</tr>
					</table>
				<%
		objRS6.Close
		Set objRS6 = Nothing
		objRS8.Close
		Set objRS8 = Nothing
		objRS7.Close
		Set objRS7 = Nothing
		objRSTx.Close
		Set objRSTx = Nothing
		objRS.Close
		Set objRS = Nothing
		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
		UserRS.Close
		Set UserRS=Nothing
		conn_mind.Close
        Set conn_mind = Nothing
        conn_mindh.Close
Set conn_mindh = Nothing
		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

