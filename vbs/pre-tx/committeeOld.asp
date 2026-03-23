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


function display_reason(deniedvalue){
    if (deniedvalue == "Denied"){
    document.getElementById("reasontext").value = "Risk of transplant surgery and immunosuppression outweigh the benefit secondary to multiple medical co morbidities including .....";
    }
}

</SCRIPT>



	</head>


		<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRSmax
					Dim myMail
					Dim objCmd
					Dim objCmd1
					dim oRS1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim objRSMD
					Dim objRSSW
					Dim objRSDiet
					Dim objRSTx
					Dim oConn
					Dim strValues
					Dim strSQL
					dim objRSOtherTx
					Dim strSQL1
					Dim strSQL3
					Dim strSQL4
					Dim strSQL5
					Dim objCmd5
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim objParm4
					Dim adCmdText
					Dim objRSNurse
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim objRSNC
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
					objCmd2.CommandText = "qpagePatientInfoReferral"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDReferral"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("Referral")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute

If objRS2("PatientType")="Outside Tx" then					%>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">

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



<%Else%>

		<table border="0" cellpadding="0" cellspacing="0">
			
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
<%End If

			'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

                    Set objRSNC =  Server.CreateObject("ADODB.Recordset")
					objRSNC.Open "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3
                    
                
					FullAccess= UserRS("FullAccess")

                   

' *******************************************************************************************************
' * Step1: Display the Outcome data of a selected recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" or objRS2("Organ")="Liver" Then

			If Request.Form("Action") = "Update" Then

					 Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qCommittee"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "IDConf"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Conf")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute
					
					'Set required variables
					adCmdText = 1
					
					
			If Len(Request.Form("txtUNOSID"))>0 then

					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select * from LDonorProc Where PatientID =" & Request.QueryString("ID")&" ", oConn,1,3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into LDonorProc (PatientID) Values (" &CStr(Request.QueryString("ID")) & ")"

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
					End If
					oRS1.Close
					Set oRS1 = Nothing

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE LDonorProc SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", UNOSID = '" &Cstr(Request.Form("txtUNOSID")) & "' "
					strSQL = strSQL & ", LAnatomyOffer = '" &Cstr(Request.Form("txtLAnatomyOffer")) & "' "
                    strSQL = strSQL & ", LAnatomyVolume = '" &Cstr(Request.Form("txtLAnatomyVolume")) & "' "


					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "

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


			    End IF
					
					'Insert reminder for kp program when letter is sent and committee decision is Deferred or Apporved Pending
					If (objRS("Organ")="Kidney" or objRS("Organ")="Pancreas" or objRS("Organ")="Kidney&Pancreas") and Len(Request.Form("txtLetterSentDate"))>0 and (Request.Form("txtDecision")="Deferred" or  Request.Form("txtDecision")="Approved Pending") Then
					
					        strInsert = "Insert into Reminder (PatientID "
					        strValues = "Values (" &CStr(Request.QueryString("ID"))&" "

					        'Add the value if present
					        strInsert = strInsert & ", ReminderDate"
					        strValues = strValues &", '"&DateAdd("m",3,Request.Form("txtLetterSentDate"))&"' "
        					
					        strInsert = strInsert & ", ReminderFor"
					        strValues = strValues &", '" & Cstr(UserRS("UserName"))& "' "
        				
        					       				
					        strInsert = strInsert & ", Reminder"
					        strValues = strValues &", 'Check work up after 3 months of Selection Committee decision' "
        					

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
					
					
					'Start building the SQL string to insert regulation of selection committee letter
					If Len(Request.Form("txtLetterSentDate"))>0 Then
					     strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType,Comment, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Selection Committee letter','" &CStr(Request.Form("txtDecision"))& " on "&CStr(Request.Form("txtCommittee"))& "','" &CStr(Request.Form("txtLetterSentDate"))& "', '"& Cstr(UserRS("UserName"))&"'  "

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
					
					If Request.Form("txtProviderCommunication") = 1 Then
					     strInsert = "INSERT INTO Communication (PatientID, ComDate,EmployeeID, Type, Message"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'"&Date()& "','" &CStr(objRSNC("EmployeeID"))& "','Action', 'Evaluation records mailed to referring provider.'  "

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
					strSQL = "UPDATE CommitteeConf SET "

					'Add the value to the SQL string
					strSQL = strSQL & "WLastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtCommittee"))=0 Then
						strSQL = strSQL & ", Committee = Null"
					Else
						strSQL = strSQL & ", Committee = '"
						strSQL = strSQL & Cstr(Request.Form("txtCommittee")) & "'"
					End If
					If Len(Request.Form("txtLetterSentDate"))>0 Then
						strSQL = strSQL & ", LetterSentDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtLetterSentDate")) & "'"
						strSQL = strSQL & ", LetterSentDateBy = '"
						strSQL = strSQL & Cstr(userRS("userName")) & "'"
					End If
					strSQL = strSQL & ", Decision = '"& Cstr(newstr(Request.Form("txtDecision"))) & "'"
					if len(Request.Form("txtCommComments"))>0 then
					strSQL = strSQL & ", CommComments = '"& Cstr(newstr(Request.Form("txtCommComments"))) & "'"
					End If
					If Len(Request.Form("txtMD1"))=0 Then
						strSQL = strSQL & ", MD1ID = Null"
					Else
						strSQL = strSQL & ", MD1ID = " &Cstr(Request.Form("txtMD1")) & " "
					End If
					If Len(Request.Form("txtMD2"))=0 Then
						strSQL = strSQL & ", MD2ID = Null"
					Else
						strSQL = strSQL & ", MD2ID = " &Cstr(Request.Form("txtMD2")) & " "
					End If
					If Len(Request.Form("txtMD3"))=0 Then
						strSQL = strSQL & ", MD3ID = Null"
					Else
						strSQL = strSQL & ", MD3ID = " &Cstr(Request.Form("txtMD3")) & " "
					End If
					If Len(Request.Form("txtMD4"))=0 Then
						strSQL = strSQL & ", MD4ID = Null"
					Else
						strSQL = strSQL & ", MD4ID = " &Cstr(Request.Form("txtMD4")) & " "
					End If
					If Len(Request.Form("txtMD5"))=0 Then
						strSQL = strSQL & ", MD5ID = Null"
					Else
						strSQL = strSQL & ", MD5ID = " &Cstr(Request.Form("txtMD5")) & " "
					End If
					If Len(Request.Form("txtMD6"))=0 Then
						strSQL = strSQL & ", MD6ID = Null"
					Else
						strSQL = strSQL & ", MD6ID = " &Cstr(Request.Form("txtMD6")) & " "
					End If
					If Len(Request.Form("txtMD7"))=0 Then
						strSQL = strSQL & ", MD7ID = Null"
					Else
						strSQL = strSQL & ", MD7ID = " &Cstr(Request.Form("txtMD7")) & " "
					End If
					If Len(Request.Form("txtMD8"))=0 Then
						strSQL = strSQL & ", MD8ID = Null"
					Else
						strSQL = strSQL & ", MD8ID = " &Cstr(Request.Form("txtMD8")) & " "
					End If
					strSQL = strSQL & ", OtherMD1 = '"& Cstr(Request.Form("txtOtherMD1")) & "'"
					strSQL = strSQL & ", OtherMD2 = '"& Cstr(Request.Form("txtOtherMD2")) & "'"
					strSQL = strSQL & ", OtherMD3 = '"& Cstr(Request.Form("txtOtherMD3")) & "'"
					strSQL = strSQL & ", OtherMD4 = '"& Cstr(Request.Form("txtOtherMD4")) & "'"
					If Len(Request.Form("txtSW1"))=0 Then
						strSQL = strSQL & ", SW1ID = Null"
					Else
						strSQL = strSQL & ", SW1ID = " &Cstr(Request.Form("txtSW1")) & " "
					End If
					If Len(Request.Form("txtSW2"))=0 Then
						strSQL = strSQL & ", SW2ID = Null"
					Else
						strSQL = strSQL & ", SW2ID = " &Cstr(Request.Form("txtSW2")) & " "
					End If
					If Len(Request.Form("txtSW3"))=0 Then
						strSQL = strSQL & ", SW3ID = Null"
					Else
						strSQL = strSQL & ", SW3ID = " &Cstr(Request.Form("txtSW3")) & " "
					End If
					If Len(Request.Form("txtSW4"))=0 Then
						strSQL = strSQL & ", SW4ID = Null"
					Else
						strSQL = strSQL & ", SW4ID = " &Cstr(Request.Form("txtSW4")) & " "
					End If
					If Len(Request.Form("txtDiet1"))=0 Then
						strSQL = strSQL & ", Diet1ID = Null"
					Else
						strSQL = strSQL & ", Diet1ID = " &Cstr(Request.Form("txtDiet1")) & " "
					End If
					If Len(Request.Form("txtDiet2"))=0 Then
						strSQL = strSQL & ", Diet2ID = Null"
					Else
						strSQL = strSQL & ", Diet2ID = " &Cstr(Request.Form("txtDiet2")) & " "
					End If
					If Len(Request.Form("txtDiet3"))=0 Then
						strSQL = strSQL & ", Diet3ID = Null"
					Else
						strSQL = strSQL & ", Diet3ID = " &Cstr(Request.Form("txtDiet3")) & " "
					End If
					If Len(Request.Form("txtDiet4"))=0 Then
						strSQL = strSQL & ", Diet4ID = Null"
					Else
						strSQL = strSQL & ", Diet4ID = " &Cstr(Request.Form("txtDiet4")) & " "
					End If
					If Len(Request.Form("txtTxCoord1"))=0 Then
						strSQL = strSQL & ", TxCoord1ID = Null"
					Else
						strSQL = strSQL & ", TxCoord1ID = " &Cstr(Request.Form("txtTxCoord1")) & " "
					End If
					If Len(Request.Form("txtTxCoord2"))=0 Then
						strSQL = strSQL & ", TxCoord2ID = Null"
					Else
						strSQL = strSQL & ", TxCoord2ID = " &Cstr(Request.Form("txtTxCoord2")) & " "
					End If
					If Len(Request.Form("txtTxCoord3"))=0 Then
						strSQL = strSQL & ", TxCoord3ID = Null"
					Else
						strSQL = strSQL & ", TxCoord3ID = " &Cstr(Request.Form("txtTxCoord3")) & " "
					End If
					If Len(Request.Form("txtTxCoord4"))=0 Then
						strSQL = strSQL & ", TxCoord4ID = Null"
					Else
						strSQL = strSQL & ", TxCoord4ID = " &Cstr(Request.Form("txtTxCoord4")) & " "
					End If
					
					If Len(Request.Form("txtTxTeam1"))=0 Then
						strSQL = strSQL & ", TxTeam1ID = Null"
					Else
						strSQL = strSQL & ", TxTeam1ID = " &Cstr(Request.Form("txtTxTeam1")) & " "
					End If
					If Len(Request.Form("txtTxTeam2"))=0 Then
						strSQL = strSQL & ", TxTeam2ID = Null"
					Else
						strSQL = strSQL & ", TxTeam2ID = " &Cstr(Request.Form("txtTxTeam2")) & " "
					End If
					If Len(Request.Form("txtTxTeam3"))=0 Then
						strSQL = strSQL & ", TxTeam3ID = Null"
					Else
						strSQL = strSQL & ", TxTeam3ID = " &Cstr(Request.Form("txtTxTeam3")) & " "
					End If
					If Len(Request.Form("txtTxTeam4"))=0 Then
						strSQL = strSQL & ", TxTeam4ID = Null"
					Else
						strSQL = strSQL & ", TxTeam4ID = " &Cstr(Request.Form("txtTxTeam4")) & " "
					End If
					
					
					strSQL = strSQL & ", OrganSubType = '"& Cstr(Request.Form("txtOrganSubType")) & "'"


					strSQL = strSQL & ", DenyOption = '" &Cstr(Request.Form("txtDenyOption")) & "'"

					strSQL = strSQL & ", DeferredDays = '" &Cstr(Request.Form("txtDeferredDays")) & "'"

					If Request.Form("txtReasonMedical") = 1 Then
					strSQL = strSQL & ", ReasonMedical = 1 "
					Else
					strSQL = strSQL & ", ReasonMedical = 0 "
					End If
					If Request.Form("txtReasonMedInd") = 1 Then
					strSQL = strSQL & ", ReasonMedInd = 1 "
					Else
					strSQL = strSQL & ", ReasonMedInd = 0 "
					End If
					If Request.Form("txtReasonHCC") = 1 Then
					strSQL = strSQL & ", ReasonHCC = 1 "
					Else
					strSQL = strSQL & ", ReasonHCC = 0 "
					End If
					If Request.Form("txtReasonPulmonary") = 1 Then
					strSQL = strSQL & ", ReasonPulmonary = 1 "
					Else
					strSQL = strSQL & ", ReasonPulmonary = 0 "
					End If
					If Request.Form("txtReasonETOH") = 1 Then
					strSQL = strSQL & ", ReasonETOH = 1 "
					Else
					strSQL = strSQL & ", ReasonETOH = 0 "
					End If
					If Request.Form("txtReasonDrug") = 1 Then
					strSQL = strSQL & ", ReasonDrug = 1 "
					Else
					strSQL = strSQL & ", ReasonDrug = 0 "
					End If
					If Request.Form("txtReasonPsychSo") = 1 Then
					strSQL = strSQL & ", ReasonPsychSo = 1 "
					Else
					strSQL = strSQL & ", ReasonPsychSo = 0 "
					End If
					If Request.Form("txtReasonWeight") = 1 Then
					strSQL = strSQL & ", ReasonWeight = 1 "
					Else
					strSQL = strSQL & ", ReasonWeight = 0 "
					End If
					If Request.Form("txtReasonFin") = 1 Then
					strSQL = strSQL & ", ReasonFin = 1 "
					Else
					strSQL = strSQL & ", ReasonFin = 0 "
					End If
					If Request.Form("txtReasonSmoking") = 1 Then
					strSQL = strSQL & ", ReasonSmoking = 1 "
					Else
					strSQL = strSQL & ", ReasonSmoking = 0 "
					End If
					If Request.Form("txtReasonCancer") = 1 Then
					strSQL = strSQL & ", ReasonCancer = 1 "
					Else
					strSQL = strSQL & ", ReasonCancer = 0 "
					End If
					If Request.Form("txtReasonCardiac") = 1 Then
					strSQL = strSQL & ", ReasonCardiac = 1 "
					Else
					strSQL = strSQL & ", ReasonCardiac = 0 "
					End If
					If Request.Form("txtReasonNonCompl") = 1 Then
					strSQL = strSQL & ", ReasonNonCompl = 1 "
					Else
					strSQL = strSQL & ", ReasonNonCompl = 0 "
					End If
					If Request.Form("txtReasonPsychia") = 1 Then
					strSQL = strSQL & ", ReasonPsychia = 1 "
					Else
					strSQL = strSQL & ", ReasonPsychia = 0 "
					End If
					If Request.Form("txtReasonTooEarly") = 1 Then
					strSQL = strSQL & ", ReasonTooEarly = 1 "
					Else
					strSQL = strSQL & ", ReasonTooEarly = 0 "
					End If
					If Request.Form("txtReasonNutrition") = 1 Then
					strSQL = strSQL & ", ReasonNutrition = 1 "
					Else
					strSQL = strSQL & ", ReasonNutrition = 0 "
					End If
					If Request.Form("txtReasonHomeSupport") = 1 Then
					strSQL = strSQL & ", ReasonHomeSupport = 1 "
					Else
					strSQL = strSQL & ", ReasonHomeSupport = 0 "
					End If
					If Request.Form("txtReasonNS") = 1 Then
					strSQL = strSQL & ", ReasonNS = 1 "
					Else
					strSQL = strSQL & ", ReasonNS = 0 "
					End If

					strSQL = strSQL & ", OtherReason = '" &Cstr(newstr(Request.Form("txtOtherReason"))) & "'"
					If Len(Request.Form("txtClinicalReport"))>0 then
					strSQL = strSQL & ", ClinicalReport = '" &Cstr(newstr(Request.Form("txtClinicalReport"))) & "'"
					End If
					strSQL = strSQL & ", SWComments = '" &Cstr(newstr(Request.Form("txtSWComments"))) & "'"
					strSQL = strSQL & ", ItemsPending = '" &Cstr(newstr(Request.Form("txtItemsPending"))) & "'"
					If Request.Form("txtPendingFinClearance") = 1 Then
					strSQL = strSQL & ", PendingFinClearance = 1 "
					Else
					strSQL = strSQL & ", PendingFinClearance = 0 "
					End If
					
					If Request.Form("txtPendingConsents") = 1 Then
					strSQL = strSQL & ", PendingConsents = 1 "
					Else
					strSQL = strSQL & ", PendingConsents = 0 "
					End If
					
					If Request.Form("txtPendingSecondABO") = 1 Then
					strSQL = strSQL & ", PendingSecondABO = 1 "
					Else
					strSQL = strSQL & ", PendingSecondABO = 0 "
					End If
					strSQL = strSQL & ", PendingOther = '" &Cstr(newstr(Request.Form("txtPendingOther"))) & "'"


					If Request.Form("txtKPFollowupLetter") = 1 Then
					strSQL = strSQL & ", KPFollowupLetter = 1 "
					Else
					strSQL = strSQL & ", KPFollowupLetter = 0 "
					End If
					
					If Request.Form("txtProviderCommunication") = 1 Then
					strSQL = strSQL & ", ProviderCommunication = 1 "
					End If

					'Set the Where clause
					strSQL = strSQL & " Where (ConfID =" & Request.QueryString("Conf")&") "

					'Create the command object
					Set objCmd4 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = strSQL
					objCmd4.CommandType = adCmdText

					'Execute the command
					objCmd4.Execute

					'Close and dereference database objects
					Set objCmd4 = Nothing
					
					'If KP recipient has living donors and the patient status changed, notify Kami by email
				
				strSQL4 = "Select * from qLivingDonors Where PatientID =" &Request.QueryString("ID")&" and PatientStatus <> 'Withdrew' and PatientStatus <> 'Denied' and PatientStatus <> 'Post-donation'"
				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				objRS4.Open strSQL4, oConn, 1, 3
				
				    If not objRS4.EOF then
				
				    If objRS2("PatientStatus")= "New Referral" and (Instr(Request.Form("txtPatientStatus"), "Approved")>0  or Instr(Request.Form("txtPatientStatus"), "Active")>0 or Instr(Request.Form("txtPatientStatus"), "Died")>0  or Instr(Request.Form("txtPatientStatus"), "Denied")>0 or Request.Form("txtPatientStatus")="Status 7 GFR>20" or Request.Form("txtPatientStatus")="Status 7 - Living Donor" or Request.Form("txtPatientStatus")="Status 7" or Request.Form("txtPatientStatus")="Cleared for Living Donor" or Request.Form("txtPatientStatus")="Withdrew"  or Request.Form("txtDecision")="Denied" or Instr(Request.Form("txtDecision"), "Approved")>0 ) then
				
				    'Sent notification email

						    Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Recent Patient Status Update"
							myMail.From=Session("user_id")&"@u.washington.edu"
							

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update
					
							myMail.TextBody=objRS2("LastName")&", "&objRS2("FirstName")&" U"&objRS2("HospitalNum")&" changed status from "&objRS2("PatientStatus")&" to "&Request.Form("txtPatientStatus")&"/"&Request.Form("txtDecision")
										
							myMail.To="kamis@u.washington.edu; ellenrn@u.washington.edu; paigek@u.washington.edu"
							myMail.Send

							
							set myMail=nothing
							
					Elseif (Instr(objRS2("PatientStatus"), "Approved")>0 or objRS2("PatientStatus")="Cleared for Living Donor" or objRS2("PatientStatus")="Deferred") and ( Instr(Request.Form("txtPatientStatus"), "Active")>0 or Instr(Request.Form("txtPatientStatus"), "Died")>0  or Instr(Request.Form("txtPatientStatus"), "Denied")>0 or Request.Form("txtPatientStatus")="Status 7" or Request.Form("txtPatientStatus")="Status 7 GFR>20" or Request.Form("txtPatientStatus")="Status 7 - Living Donor" or Request.Form("txtPatientStatus")="Withdrew" or Request.Form("txtDecision")="Denied") then
				 		    'Sent notification email

						    Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Recent Patient Status Update"
							myMail.From=Session("user_id")&"@u.washington.edu"
							

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update
					
							myMail.TextBody=objRS2("LastName")&", "&objRS2("FirstName")&" U"&objRS2("HospitalNum")&" changed status from "&objRS2("PatientStatus")&" to "&Request.Form("txtPatientStatus")&"/"&Request.Form("txtDecision")
										
							myMail.To="kamis@u.washington.edu; ellenrn@u.washington.edu; paigek@u.washington.edu"
							myMail.Send
						
							set myMail=nothing
							
						
							
					Elseif (Instr(objRS2("PatientStatus"), "Active")>0 or objRS2("PatientStatus")="Status 7" or objRS2("PatientStatus")="Status 7 - Living Donor" or objRS2("PatientStatus")="Status 7 GFR>20" ) and (  Instr(Request.Form("txtPatientStatus"), "Died")>0  or Instr(Request.Form("txtPatientStatus"), "Denied")>0 or Request.Form("txtPatientStatus")="Withdrew"  ) then
				 		    'Sent notification email

						    Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Recent Patient Status Update"
							myMail.From=Session("user_id")&"@u.washington.edu"
							

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update
					
							myMail.TextBody=objRS2("LastName")&", "&objRS2("FirstName")&" U"&objRS2("HospitalNum")&" changed status from "&objRS2("PatientStatus")&" to "&Request.Form("txtPatientStatus")
										
							myMail.To="kamis@u.washington.edu; ellenrn@u.washington.edu; paigek@u.washington.edu"
							myMail.Send
						
							set myMail=nothing		
							
				    End If
				    
				
				End if
				
				objRS4.Close
				Set objRS4 = Nothing
					



					'Start building the SQL string to update patientdemographic table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					strSQL = strSQL & "PatientStatus = '" &Cstr(Request.Form("txtPatientStatus")) & "'"
					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "


					'Create the command object
					Set objCmd4 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = strSQL
					objCmd4.CommandType = adCmdText

					'Execute the command
					objCmd4.Execute

					'Close and dereference database objects
					Set objCmd4 = Nothing
					
					If instr(objRS2("PatientStatus"), "Status 7")=0 and instr(objRS2("PatientStatus"), "Active")=0 and instr(objRS2("PatientStatus"), "Post")=0 and Len(Request.Form("txtDecision"))>0 then
				
					'Start building the SQL string
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					If Request.Form("txtDecision")="Approved Pending-Team Visit" or Request.Form("txtDecision")="Approved Pending-Surgeon Talk"   then
					strSQL = strSQL & " PatientStatus = 'Approved Pending'"
					ElseIf Request.Form("txtDecision")="Surgeon Evaluation" or Request.Form("txtDecision")="Status Changed" or Request.Form("txtDecision")="Status Unchanged" then
					strSQL = strSQL & " PatientStatus = '" &Cstr(objRS2("PatientStatus")) & "'"
                    Else
					strSQL = strSQL & " PatientStatus = '" &Cstr(Request.Form("txtDecision")) & "'"
                    End If
                    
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
					
					Elseif objRS2("PatientStatus")="Post Liver Transplant" or objRS2("PatientStatus")="Post Kidney Transplant" or objRS2("PatientStatus")="Post KP Transplant" then
					
					'Start building the SQL string
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					
					strSQL = strSQL & " PatientStatus = '" &objRS2("PatientStatus")&"/"&Cstr(Request.Form("txtDecision")) & "'"
                  
                    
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
					
					End If

					

					objRS.Requery
					
					
					'Add a communication from the nurse writing the comments on the page
					If Len(Request.Form("txtCommComments"))>0 then

					Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select * from Employees where EmployeeLogin ='" &Session("user_id")& "' ", Oconn, 1, 3

					if not 	objRS3.EOF then

					'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date()& "' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(objRS3("EmployeeID")) & "' "

					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Medical info' "

					strInsert = strInsert & ", Message"
					strValues = strValues &", 'Discussed in Selection Conference on "&objRS("Committee")&": "& Cstr(newstr(Request.Form("txtCommComments"))) & "' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

					End If


					objRS3.Close
					Set objRS3 = Nothing

					End if

		If objRS("Organ")="Liver" Then

					'Add a communication from the fellow writing the Clinical Report on the page
					If Len(Request.Form("txtClinicalReport"))>0 then

					Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select * from Employees where EmployeeLogin ='" &Session("user_id")& "' ", Oconn, 1, 3

					if not 	objRS3.EOF then

					'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&DAte()& "' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(objRS3("EmployeeID")) & "' "

					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Medical info' "

					strInsert = strInsert & ", Message"
					strValues = strValues &", 'From SC on "&objRS("Committee")&": "& Cstr(newstr(Request.Form("txtClinicalReport"))) & "' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

					End If


					objRS3.Close
					Set objRS3 = Nothing

					End if

					


					'Update or add CommitteeConfPendings

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from max_adm.CommitteeConfPendings where (ConfID =" & Request.QueryString("Conf")&")", oConn, 1, 3

					if objRS1.EOF then

					'Start building the SQL string
						strInsert = "Insert into max_adm.CommitteeConfPendings (ConfID) Values (" &CStr(Request.QueryString("Conf"))&" )"

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = oConn
						objCmd4.CommandText = strInsert
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute
						'Close and dereference database objects
						Set objCmd4 = Nothing
					End IF

					objRS1.Close
					Set objRS1 = Nothing

					'Update record in CommitteeConfPendings

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE max_adm.CommitteeConfPendings SET "

						'Add the value to the SQL string
						strSQL = strSQL & "ConfID = " & Request.QueryString("Conf")

						If Request.Form("txtLVOPP") = 1 Then strSQL = strSQL & ", LVOPP = 1 " Else strSQL = strSQL & ", LVOPP = 0 "
						If Request.Form("txtInfluenza") = 1 Then strSQL = strSQL & ", Influenza = 1 " Else strSQL = strSQL & ", Influenza = 0 "
						If Request.Form("txtABO") = 1 Then strSQL = strSQL & ", ABO = 1 " Else strSQL = strSQL & ", ABO = 0 "
						If Request.Form("txtABDCT") = 1 Then strSQL = strSQL & ", ABDCT = 1 " Else strSQL = strSQL & ", ABDCT = 0 "
						If Request.Form("txtABDMRI") = 1 Then strSQL = strSQL & ", ABDMRI = 1 " Else strSQL = strSQL & ", ABDMRI = 0 "
						If Request.Form("txtPFT") = 1 Then strSQL = strSQL & ", PFT = 1 " Else strSQL = strSQL & ", PFT = 0 "
						If Request.Form("txtBoneScan") = 1 Then strSQL = strSQL & ", BoneScan = 1 " Else strSQL = strSQL & ", BoneScan = 0 "
						If Request.Form("txtHeadCT") = 1 Then strSQL = strSQL & ", HeadCT = 1 " Else strSQL = strSQL & ", HeadCT = 0 "
						If Request.Form("txtHeadMRI") = 1 Then strSQL = strSQL & ", HeadMRI = 1 " Else strSQL = strSQL & ", HeadMRI = 0 "
						If Request.Form("txtAnesthesia") = 1 Then strSQL = strSQL & ", Anesthesia = 1 " Else strSQL = strSQL & ", Anesthesia = 0 "
						If Request.Form("txtCarotidDop") = 1 Then strSQL = strSQL & ", CarotidDop = 1 " Else strSQL = strSQL & ", CarotidDop = 0 "
						If Request.Form("txtChestCT") = 1 Then strSQL = strSQL & ", ChestCT = 1 " Else strSQL = strSQL & ", ChestCT = 0 "
						If Request.Form("txtChestXRay") = 1 Then strSQL = strSQL & ", ChestXRay = 1 " Else strSQL = strSQL & ", ChestXRay = 0 "
						If Request.Form("txtVagUS") = 1 Then strSQL = strSQL & ", VagUS = 1 " Else strSQL = strSQL & ", VagUS = 0 "
						If Request.Form("txtZoster") = 1 Then strSQL = strSQL & ", Zoster = 1 " Else strSQL = strSQL & ", Zoster = 0 "
						If Request.Form("txtVZV") = 1 Then strSQL = strSQL & ", VZV = 1 " Else strSQL = strSQL & ", VZV = 0 "
						If Request.Form("txtSCCAOncology") = 1 Then strSQL = strSQL & ", SCCAOncology = 1 " Else strSQL = strSQL & ", SCCAOncology = 0 "
						If Request.Form("txtRHeartCath") = 1 Then strSQL = strSQL & ", RHeartCath = 1 " Else strSQL = strSQL & ", RHeartCath = 0 "
						If Request.Form("txtQuantiferon") = 1 Then strSQL = strSQL & ", Quantiferon = 1 " Else strSQL = strSQL & ", Quantiferon = 0 "
						If Request.Form("txtPPD") = 1 Then strSQL = strSQL & ", PPD = 1 " Else strSQL = strSQL & ", PPD = 0 "
						If Request.Form("txtStressTest") = 1 Then strSQL = strSQL & ", StressTest = 1 " Else strSQL = strSQL & ", StressTest = 0 "
						If Request.Form("txtCoronaryAngio") = 1 Then strSQL = strSQL & ", CoronaryAngio = 1 " Else strSQL = strSQL & ", CoronaryAngio = 0 "
						If Request.Form("txtPulmonary") = 1 Then strSQL = strSQL & ", Pulmonary = 1 " Else strSQL = strSQL & ", Pulmonary = 0 "
						If Request.Form("txtVascular") = 1 Then strSQL = strSQL & ", Vascular = 1 " Else strSQL = strSQL & ", Vascular = 0 "
						If Request.Form("txtABG") = 1 Then strSQL = strSQL & ", ABG = 1 " Else strSQL = strSQL & ", ABG = 0 "
						If Request.Form("txtDDC") = 1 Then strSQL = strSQL & ", DDC = 1 " Else strSQL = strSQL & ", DDC = 0 "
						If Request.Form("txtDTAP") = 1 Then strSQL = strSQL & ", DTAP = 1 " Else strSQL = strSQL & ", DTAP = 0 "
						If Request.Form("txtFinClear") = 1 Then strSQL = strSQL & ", FinClear = 1 " Else strSQL = strSQL & ", FinClear = 0 "
						If Request.Form("txtEKG") = 1 Then strSQL = strSQL & ", EKG = 1 " Else strSQL = strSQL & ", EKG = 0 "
						If Request.Form("txtECHO") = 1 Then strSQL = strSQL & ", ECHO = 1 " Else strSQL = strSQL & ", ECHO = 0 "
						If Request.Form("txtTXEdClass") = 1 Then strSQL = strSQL & ", TXEdClass = 1 " Else strSQL = strSQL & ", TXEdClass = 0 "
						If Request.Form("txtSW") = 1 Then strSQL = strSQL & ", SW = 1 " Else strSQL = strSQL & ", SW = 0 "
						If Request.Form("txtMedCompliance") = 1 Then strSQL = strSQL & ", MedCompliance = 1 " Else strSQL = strSQL & ", MedCompliance = 0 "
						If Request.Form("txtSCA") = 1 Then strSQL = strSQL & ", SCA = 1 " Else strSQL = strSQL & ", SCA = 0 "
						If Request.Form("txtIDConsult") = 1 Then strSQL = strSQL & ", IDConsult = 1 " Else strSQL = strSQL & ", IDConsult = 0 "
						If Request.Form("txtCardiacConsult") = 1 Then strSQL = strSQL & ", CardiacConsult = 1 " Else strSQL = strSQL & ", CardiacConsult = 0 "
						If Request.Form("txtNutrition") = 1 Then strSQL = strSQL & ", Nutrition = 1 " Else strSQL = strSQL & ", Nutrition = 0 "
						If Request.Form("txtSurgEval") = 1 Then strSQL = strSQL & ", SurgEval = 1 " Else strSQL = strSQL & ", SurgEval = 0 "
						If Request.Form("txtPreOLT") = 1 Then strSQL = strSQL & ", PreOLT = 1 " Else strSQL = strSQL & ", PreOLT = 0 "
						If Request.Form("txtPreLTx") = 1 Then strSQL = strSQL & ", PreLTx = 1 " Else strSQL = strSQL & ", PreLTx = 0 "
						If Request.Form("txtUSTIPS") = 1 Then strSQL = strSQL & ", USTIPS = 1 " Else strSQL = strSQL & ", USTIPS = 0 "
						If Request.Form("txtTwinrix") = 1 Then strSQL = strSQL & ", Twinrix = 1 " Else strSQL = strSQL & ", Twinrix = 0 "
						If Request.Form("txtTSpot") = 1 Then strSQL = strSQL & ", TSpot = 1 " Else strSQL = strSQL & ", TSpot = 0 "
						If Request.Form("txtPrevnar") = 1 Then strSQL = strSQL & ", Prevnar = 1 " Else strSQL = strSQL & ", Prevnar = 0 "
						If Request.Form("txtEGD") = 1 Then strSQL = strSQL & ", EGD = 1 " Else strSQL = strSQL & ", EGD = 0 "
						If Request.Form("txtCOLON") = 1 Then strSQL = strSQL & ", COLON = 1 " Else strSQL = strSQL & ", COLON = 0 "
						If Request.Form("txtDEXA") = 1 Then strSQL = strSQL & ", DEXA = 1 " Else strSQL = strSQL & ", DEXA = 0 "
						If Request.Form("txtHepA") = 1 Then strSQL = strSQL & ", HepA = 1 " Else strSQL = strSQL & ", HepA = 0 "
						If Request.Form("txtHepA2") = 1 Then strSQL = strSQL & ", HepA2 = 1 " Else strSQL = strSQL & ", HepA2 = 0 "
						If Request.Form("txtHepB") = 1 Then strSQL = strSQL & ", HepB = 1 " Else strSQL = strSQL & ", HepB = 0 "
						If Request.Form("txtHepB2") = 1 Then strSQL = strSQL & ", HepB2 = 1 " Else strSQL = strSQL & ", HepB2 = 0 "
						If Request.Form("txtHepB3") = 1 Then strSQL = strSQL & ", HepB3 = 1 " Else strSQL = strSQL & ", HepB3 = 0 "
						If Request.Form("txtHepBboost") = 1 Then strSQL = strSQL & ", HepBBoost = 1 " Else strSQL = strSQL & ", HepBBoost = 0 "
						If Request.Form("txtTetanus") = 1 Then strSQL = strSQL & ", Tetanus = 1 " Else strSQL = strSQL & ", Tetanus = 0 "
						If Request.Form("txtTBTreat") = 1 Then strSQL = strSQL & ", TBTreat = 1 " Else strSQL = strSQL & ", TBTreat = 0 "
						If Request.Form("txtMMR") = 1 Then strSQL = strSQL & ", MMR = 1 " Else strSQL = strSQL & ", MMR = 0 "
						If Request.Form("txtPneumovax") = 1 Then strSQL = strSQL & ", Pneumovax = 1 " Else strSQL = strSQL & ", Pneumovax = 0 "
						If Request.Form("txt24HrUr") = 1 Then strSQL = strSQL & ", [24HrUr] = 1 " Else strSQL = strSQL & ", [24HrUr] = 0 "
						If Request.Form("txtMammo") = 1 Then strSQL = strSQL & ", Mammo = 1 " Else strSQL = strSQL & ", Mammo = 0 "
						If Request.Form("txtPAP") = 1 Then strSQL = strSQL & ", PAP = 1 " Else strSQL = strSQL & ", PAP = 0 "
						If Request.Form("txtDental") = 1 Then strSQL = strSQL & ", Dental = 1 " Else strSQL = strSQL & ", Dental = 0 "
						If Request.Form("txtFinancial") = 1 Then strSQL = strSQL & ", Financial = 1 " Else strSQL = strSQL & ", Financial = 0 "
						If Request.Form("txtChemDepend") = 1 Then strSQL = strSQL & ", ChemDepend = 1 " Else strSQL = strSQL & ", ChemDepend = 0 "
						If Request.Form("txtIOP") = 1 Then strSQL = strSQL & ", IOP = 1 " Else strSQL = strSQL & ", IOP = 0 "
						If Request.Form("txtMaintIOP") = 1 Then strSQL = strSQL & ", MaintIOP = 1 " Else strSQL = strSQL & ", MaintIOP = 0 "
						If Request.Form("txtMaintOCD") = 1 Then strSQL = strSQL & ", MaintOCD = 1 " Else strSQL = strSQL & ", MaintOCD = 0 "
						If Request.Form("txtMaintPsych") = 1 Then strSQL = strSQL & ", MaintPsych = 1 " Else strSQL = strSQL & ", MaintPsych = 0 "
						If Request.Form("txtMinNarcotic") = 1 Then strSQL = strSQL & ", MinNarcotic = 1 " Else strSQL = strSQL & ", MinNarcotic = 0 "
						If Request.Form("txtMaintCommRecovery") = 1 Then strSQL = strSQL & ", MaintCommRecovery = 1 " Else strSQL = strSQL & ", MaintCommRecovery = 0 "
						If Request.Form("txtOutptCD") = 1 Then strSQL = strSQL & ", OutptCD = 1 " Else strSQL = strSQL & ", OutptCD = 0 "
						If Request.Form("txtCDRelapsePrev") = 1 Then strSQL = strSQL & ", CDRelapsePrev = 1 " Else strSQL = strSQL & ", CDRelapsePrev = 0 "
						If Request.Form("txtCDatLevel") = 1 Then strSQL = strSQL & ", CDatLevel = 1 " Else strSQL = strSQL & ", CDatLevel = 0 "
						If Request.Form("txtMethadone") = 1 Then strSQL = strSQL & ", Methadone = 1 " Else strSQL = strSQL & ", Methadone = 0 "
						If Request.Form("txtInptreat") = 1 Then strSQL = strSQL & ", Inptreat = 1 " Else strSQL = strSQL & ", Inptreat = 0 "
						If Request.Form("txtCommunityRecovery") = 1 Then strSQL = strSQL & ", CommunityRecovery = 1 " Else strSQL = strSQL & ", CommunityRecovery = 0 "
						If Request.Form("txtCarePlan") = 1 Then strSQL = strSQL & ", CarePlan = 1 " Else strSQL = strSQL & ", CarePlan = 0 "
						If Request.Form("txtAdvanceDirective") = 1 Then strSQL = strSQL & ", AdvanceDirective = 1 " Else strSQL = strSQL & ", AdvanceDirective = 0 "
						If Request.Form("txtPain") = 1 Then strSQL = strSQL & ", Pain = 1 " Else strSQL = strSQL & ", Pain = 0 "
						If Request.Form("txtPainDone") = 1 Then strSQL = strSQL & ", PainDone = 1 " Else strSQL = strSQL & ", Paindone = 0 "
						If Request.Form("txtEstPain") = 1 Then strSQL = strSQL & ", EstPain = 1 " Else strSQL = strSQL & ", EstPain = 0 "
						If Request.Form("txtNoSmoking") = 1 Then strSQL = strSQL & ", NoSmoking = 1 " Else strSQL = strSQL & ", NoSmoking = 0 "
						If Request.Form("txtContinueNoSmoking") = 1 Then strSQL = strSQL & ", ContinueNoSmoking = 1 " Else strSQL = strSQL & ", ContinueNoSmoking = 0 "
						If Request.Form("txtRecommNoSmoking") = 1 Then strSQL = strSQL & ", RecommNoSmoking = 1 " Else strSQL = strSQL & ", RecommNoSmoking = 0 "
						If Request.Form("txtPsych") = 1 Then strSQL = strSQL & ", Psych = 1 " Else strSQL = strSQL & ", Psych = 0 "
						If Request.Form("txtPsychTreat") = 1 Then strSQL = strSQL & ", PsychTreat = 1 " Else strSQL = strSQL & ", PsychTreat = 0 "
						If Request.Form("txtReleaseInfo") = 1 Then strSQL = strSQL & ", ReleaseInfo = 1 " Else strSQL = strSQL & ", ReleaseInfo = 0 "
						If Request.Form("txtToxScreen") = 1 Then strSQL = strSQL & ", ToxScreen = 1 " Else strSQL = strSQL & ", ToxScreen = 0 "
						If Request.Form("txtUrineScreens") = 1 Then strSQL = strSQL & ", UrineScreens = 1 " Else strSQL = strSQL & ", UrineScreens = 0 "
						If Request.Form("txtUrineCotNic") = 1 Then strSQL = strSQL & ", UrineCotNic = 1 " Else strSQL = strSQL & ", UrineCotNic = 0 "
						strSQL = strSQL & ", Consult = '" &Cstr(newstr(Request.Form("txtConsult"))) & "'"
						strSQL = strSQL & ", Consult2 = '" &Cstr(newstr(Request.Form("txtConsult2"))) & "'"
						strSQL = strSQL & ", Consult3 = '" &Cstr(newstr(Request.Form("txtConsult3"))) & "'"
						strSQL = strSQL & ", Bullet1 = '" &Cstr(newstr(Request.Form("txtBullet1"))) & "'"
						strSQL = strSQL & ", Bullet1Text = '" &Cstr(newstr(Request.Form("txtBullet1text"))) & "'"
						strSQL = strSQL & ", Bullet2 = '" &Cstr(newstr(Request.Form("txtBullet2"))) & "'"
						strSQL = strSQL & ", Bullet2Text = '" &Cstr(newstr(Request.Form("txtBullet2text"))) & "'"
						strSQL = strSQL & ", Bullet3 = '" &Cstr(newstr(Request.Form("txtBullet3"))) & "'"
						strSQL = strSQL & ", Bullet3Text = '" &Cstr(newstr(Request.Form("txtBullet3text"))) & "'"
						strSQL = strSQL & ", Bullet1PickList = '" &Cstr(newstr(Request.Form("txtBullet1PickList"))) & "'"
						strSQL = strSQL & ", Bullet2PickList = '" &Cstr(newstr(Request.Form("txtBullet2PickList"))) & "'"
						strSQL = strSQL & ", Bullet3PickList = '" &Cstr(newstr(Request.Form("txtBullet3PickList"))) & "'"

						'Set the Where clause
						strSQL = strSQL & " Where (ConfID =" & Request.QueryString("Conf")&") "


						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = oConn
						objCmd4.CommandText = strSQL
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference database objects
						Set objCmd4 = Nothing
						
						
						'Start building the SQL string
					    strSQL = "UPDATE Workup SET "

					    'Add the value to the SQL string
					
					    If Len(Request.Form("cboNurseID"))=0 Then
						strSQL = strSQL & " NurseCoordID = Null "
					    Else strSQL = strSQL & " NurseCoordID = " &Cstr(Request.Form("cboNurseID")) & " "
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
					
					
					If instr(objRS2("PatientStatus"), "Status 7")=0 and instr(objRS2("PatientStatus"), "Active")=0 and instr(objRS2("PatientStatus"), "Post")=0 and Len(Request.Form("txtDecision"))>0 then
				
					'Start building the SQL string
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					If Request.Form("txtDecision")="Approved Med WU" then
					strSQL = strSQL & " PatientStatus = 'Workup in Progress'"
					Elseif Request.Form("txtDecision")="Approved Pending-Timing" then
					strSQL = strSQL & " PatientStatus = 'Approved Pending Timing'"
					Elseif Request.Form("txtDecision")="Discussed" then
					strSQL = strSQL & " PatientStatus = '" &Cstr(objRS2("PatientStatus")) & "'"
					Elseif Request.Form("txtDecision")="Termination of eval" then
					strSQL = strSQL & " PatientStatus = 'Termination of Evaluation'"
					Else
					strSQL = strSQL & " PatientStatus = '" &Cstr(Request.Form("txtDecision")) & "'"
                    End If
                    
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
					
					End If


			End If

			If objRS("Organ")="Intestine" Then

					'Add a communication from the fellow writing the Clinical Report on the page
					If Len(Request.Form("txtClinicalReport"))>0 then

					Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select * from Employees where EmployeeLogin ='" &Session("user_id")& "' ", Oconn, 1, 3

					if not 	objRS3.EOF then

					'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&DAte()& "' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(objRS3("EmployeeID")) & "' "

					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Medical info' "

					strInsert = strInsert & ", Message"
					strValues = strValues &", 'From SC on "&objRS("Committee")&": "& Cstr(newstr(Request.Form("txtClinicalReport"))) & "' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

					End If


					objRS3.Close
					Set objRS3 = Nothing

					End if

					



					'Update or add CommitteeConfPendings

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from max_adm.CommitteeConfPendings where (ConfID =" & Request.QueryString("Conf")&")", oConn, 1, 3

					if objRS1.EOF then

					'Start building the SQL string
						strInsert = "Insert into max_adm.CommitteeConfPendings (ConfID) Values (" &CStr(Request.QueryString("Conf"))&" )"

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = oConn
						objCmd4.CommandText = strInsert
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute
						'Close and dereference database objects
						Set objCmd4 = Nothing
					End IF

					objRS1.Close
					Set objRS1 = Nothing

					'Update record in CommitteeConfPendings

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE max_adm.CommitteeConfPendings SET "

						'Add the value to the SQL string
						strSQL = strSQL & "ConfID = " & Request.QueryString("Conf")

						If Request.Form("txtLVOPP") = 1 Then strSQL = strSQL & ", LVOPP = 1 " Else strSQL = strSQL & ", LVOPP = 0 "
						If Request.Form("txtInfluenza") = 1 Then strSQL = strSQL & ", Influenza = 1 " Else strSQL = strSQL & ", Influenza = 0 "
						If Request.Form("txtABO") = 1 Then strSQL = strSQL & ", ABO = 1 " Else strSQL = strSQL & ", ABO = 0 "
						If Request.Form("txtABDCT") = 1 Then strSQL = strSQL & ", ABDCT = 1 " Else strSQL = strSQL & ", ABDCT = 0 "
						If Request.Form("txtChestCT") = 1 Then strSQL = strSQL & ", ChestCT = 1 " Else strSQL = strSQL & ", ChestCT = 0 "
						If Request.Form("txtChestXRay") = 1 Then strSQL = strSQL & ", ChestXRay = 1 " Else strSQL = strSQL & ", ChestXRay = 0 "
						If Request.Form("txtVagUS") = 1 Then strSQL = strSQL & ", VagUS = 1 " Else strSQL = strSQL & ", VagUS = 0 "
						If Request.Form("txtPPD") = 1 Then strSQL = strSQL & ", PPD = 1 " Else strSQL = strSQL & ", PPD = 0 "
						If Request.Form("txtStressTest") = 1 Then strSQL = strSQL & ", StressTest = 1 " Else strSQL = strSQL & ", StressTest = 0 "
						If Request.Form("txtCoronaryAngio") = 1 Then strSQL = strSQL & ", CoronaryAngio = 1 " Else strSQL = strSQL & ", CoronaryAngio = 0 "
						If Request.Form("txtPulmonary") = 1 Then strSQL = strSQL & ", Pulmonary = 1 " Else strSQL = strSQL & ", Pulmonary = 0 "
						If Request.Form("txtVascular") = 1 Then strSQL = strSQL & ", Vascular = 1 " Else strSQL = strSQL & ", Vascular = 0 "
						If Request.Form("txtABG") = 1 Then strSQL = strSQL & ", ABG = 1 " Else strSQL = strSQL & ", ABG = 0 "
						If Request.Form("txtEKG") = 1 Then strSQL = strSQL & ", EKG = 1 " Else strSQL = strSQL & ", EKG = 0 "
						If Request.Form("txtECHO") = 1 Then strSQL = strSQL & ", ECHO = 1 " Else strSQL = strSQL & ", ECHO = 0 "
						If Request.Form("txtTXEdClass") = 1 Then strSQL = strSQL & ", TXEdClass = 1 " Else strSQL = strSQL & ", TXEdClass = 0 "
						If Request.Form("txtSW") = 1 Then strSQL = strSQL & ", SW = 1 " Else strSQL = strSQL & ", SW = 0 "
						If Request.Form("txtNutrition") = 1 Then strSQL = strSQL & ", Nutrition = 1 " Else strSQL = strSQL & ", Nutrition = 0 "
						If Request.Form("txtSurgEval") = 1 Then strSQL = strSQL & ", SurgEval = 1 " Else strSQL = strSQL & ", SurgEval = 0 "
						If Request.Form("txtPreOLT") = 1 Then strSQL = strSQL & ", PreOLT = 1 " Else strSQL = strSQL & ", PreOLT = 0 "
						If Request.Form("txtPreLTx") = 1 Then strSQL = strSQL & ", PreLTx = 1 " Else strSQL = strSQL & ", PreLTx = 0 "
						If Request.Form("txtUSTIPS") = 1 Then strSQL = strSQL & ", USTIPS = 1 " Else strSQL = strSQL & ", USTIPS = 0 "
						If Request.Form("txtTwinrix") = 1 Then strSQL = strSQL & ", Twinrix = 1 " Else strSQL = strSQL & ", Twinrix = 0 "
						If Request.Form("txtPrevnar") = 1 Then strSQL = strSQL & ", Prevnar = 1 " Else strSQL = strSQL & ", Prevnar = 0 "
						If Request.Form("txtZoster") = 1 Then strSQL = strSQL & ", Zoster = 1 " Else strSQL = strSQL & ", Zoster = 0 "
						If Request.Form("txtVZV") = 1 Then strSQL = strSQL & ", VZV = 1 " Else strSQL = strSQL & ", VZV = 0 "
						If Request.Form("txtQuantiferon") = 1 Then strSQL = strSQL & ", Quantiferon = 1 " Else strSQL = strSQL & ", Quantiferon = 0 "
						If Request.Form("txtEGD") = 1 Then strSQL = strSQL & ", EGD = 1 " Else strSQL = strSQL & ", EGD = 0 "
						If Request.Form("txtCOLON") = 1 Then strSQL = strSQL & ", COLON = 1 " Else strSQL = strSQL & ", COLON = 0 "
						If Request.Form("txtDEXA") = 1 Then strSQL = strSQL & ", DEXA = 1 " Else strSQL = strSQL & ", DEXA = 0 "
						If Request.Form("txtHepA") = 1 Then strSQL = strSQL & ", HepA = 1 " Else strSQL = strSQL & ", HepA = 0 "
						If Request.Form("txtHepB") = 1 Then strSQL = strSQL & ", HepB = 1 " Else strSQL = strSQL & ", HepB = 0 "
						If Request.Form("txtHepBboost") = 1 Then strSQL = strSQL & ", HepBBoost = 1 " Else strSQL = strSQL & ", HepBBoost = 0 "
						If Request.Form("txtTetanus") = 1 Then strSQL = strSQL & ", Tetanus = 1 " Else strSQL = strSQL & ", Tetanus = 0 "
						If Request.Form("txtMMR") = 1 Then strSQL = strSQL & ", MMR = 1 " Else strSQL = strSQL & ", MMR = 0 "
						If Request.Form("txtPneumovax") = 1 Then strSQL = strSQL & ", Pneumovax = 1 " Else strSQL = strSQL & ", Pneumovax = 0 "
						If Request.Form("txt24HrUr") = 1 Then strSQL = strSQL & ", [24HrUr] = 1 " Else strSQL = strSQL & ", [24HrUr] = 0 "
						If Request.Form("txtMammo") = 1 Then strSQL = strSQL & ", Mammo = 1 " Else strSQL = strSQL & ", Mammo = 0 "
						If Request.Form("txtPAP") = 1 Then strSQL = strSQL & ", PAP = 1 " Else strSQL = strSQL & ", PAP = 0 "
						If Request.Form("txtDental") = 1 Then strSQL = strSQL & ", Dental = 1 " Else strSQL = strSQL & ", Dental = 0 "
						If Request.Form("txtFinancial") = 1 Then strSQL = strSQL & ", Financial = 1 " Else strSQL = strSQL & ", Financial = 0 "
						If Request.Form("txtChemDepend") = 1 Then strSQL = strSQL & ", ChemDepend = 1 " Else strSQL = strSQL & ", ChemDepend = 0 "
						If Request.Form("txtIOP") = 1 Then strSQL = strSQL & ", IOP = 1 " Else strSQL = strSQL & ", IOP = 0 "
						If Request.Form("txtMaintIOP") = 1 Then strSQL = strSQL & ", MaintIOP = 1 " Else strSQL = strSQL & ", MaintIOP = 0 "
						If Request.Form("txtMaintOCD") = 1 Then strSQL = strSQL & ", MaintOCD = 1 " Else strSQL = strSQL & ", MaintOCD = 0 "
						If Request.Form("txtMaintPsych") = 1 Then strSQL = strSQL & ", MaintPsych = 1 " Else strSQL = strSQL & ", MaintPsych = 0 "
						If Request.Form("txtMinNarcotic") = 1 Then strSQL = strSQL & ", MinNarcotic = 1 " Else strSQL = strSQL & ", MinNarcotic = 0 "
						If Request.Form("txtMaintCommRecovery") = 1 Then strSQL = strSQL & ", MaintCommRecovery = 1 " Else strSQL = strSQL & ", MaintCommRecovery = 0 "
						If Request.Form("txtInptreat") = 1 Then strSQL = strSQL & ", Inptreat = 1 " Else strSQL = strSQL & ", Inptreat = 0 "
						If Request.Form("txtCommunityRecovery") = 1 Then strSQL = strSQL & ", CommunityRecovery = 1 " Else strSQL = strSQL & ", CommunityRecovery = 0 "
						If Request.Form("txtCarePlan") = 1 Then strSQL = strSQL & ", CarePlan = 1 " Else strSQL = strSQL & ", CarePlan = 0 "
						If Request.Form("txtAdvanceDirective") = 1 Then strSQL = strSQL & ", AdvanceDirective = 1 " Else strSQL = strSQL & ", AdvanceDirective = 0 "
						If Request.Form("txtPain") = 1 Then strSQL = strSQL & ", Pain = 1 " Else strSQL = strSQL & ", Pain = 0 "
						If Request.Form("txtPainDone") = 1 Then strSQL = strSQL & ", PainDone = 1 " Else strSQL = strSQL & ", Paindone = 0 "
						If Request.Form("txtEstPain") = 1 Then strSQL = strSQL & ", EstPain = 1 " Else strSQL = strSQL & ", EstPain = 0 "
						If Request.Form("txtNoSmoking") = 1 Then strSQL = strSQL & ", NoSmoking = 1 " Else strSQL = strSQL & ", NoSmoking = 0 "
						If Request.Form("txtContinueNoSmoking") = 1 Then strSQL = strSQL & ", ContinueNoSmoking = 1 " Else strSQL = strSQL & ", ContinueNoSmoking = 0 "
						If Request.Form("txtRecommNoSmoking") = 1 Then strSQL = strSQL & ", RecommNoSmoking = 1 " Else strSQL = strSQL & ", RecommNoSmoking = 0 "
						If Request.Form("txtPsych") = 1 Then strSQL = strSQL & ", Psych = 1 " Else strSQL = strSQL & ", Psych = 0 "
						If Request.Form("txtReleaseInfo") = 1 Then strSQL = strSQL & ", ReleaseInfo = 1 " Else strSQL = strSQL & ", ReleaseInfo = 0 "
						If Request.Form("txtToxScreen") = 1 Then strSQL = strSQL & ", ToxScreen = 1 " Else strSQL = strSQL & ", ToxScreen = 0 "
						strSQL = strSQL & ", Consult = '" &Cstr(newstr(Request.Form("txtConsult"))) & "'"
						strSQL = strSQL & ", Consult2 = '" &Cstr(newstr(Request.Form("txtConsult2"))) & "'"
						strSQL = strSQL & ", Consult3 = '" &Cstr(newstr(Request.Form("txtConsult3"))) & "'"
						strSQL = strSQL & ", Bullet1 = '" &Cstr(newstr(Request.Form("txtBullet1"))) & "'"
						strSQL = strSQL & ", Bullet1Text = '" &Cstr(newstr(Request.Form("txtBullet1text"))) & "'"
						strSQL = strSQL & ", Bullet2 = '" &Cstr(newstr(Request.Form("txtBullet2"))) & "'"
						strSQL = strSQL & ", Bullet2Text = '" &Cstr(newstr(Request.Form("txtBullet2text"))) & "'"
						strSQL = strSQL & ", Bullet3 = '" &Cstr(newstr(Request.Form("txtBullet3"))) & "'"
						strSQL = strSQL & ", Bullet3Text = '" &Cstr(newstr(Request.Form("txtBullet3text"))) & "'"

						'Set the Where clause
						strSQL = strSQL & " Where (ConfID =" & Request.QueryString("Conf")&") "


						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = oConn
						objCmd4.CommandText = strSQL
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference database objects
						Set objCmd4 = Nothing

			End If


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
					Set objCmd = Nothing



' *******************************************************************************************************
' * Step1: Update Referral status in Workup table of each referral for the patient
' *******************************************************************************************************

				Set objCmd = Server.CreateObject("ADODB.command")
				Set objParm = Server.CreateObject("ADODB.Parameter")
				Set objRS = Server.CreateObject("ADODB.recordset")

				Set objCmd.ActiveConnection = oConn
				objCmd.CommandText = "qUpdateStatus"
				objCmd.CommandType = adCmdStoredProc

				objParm.Name = "ID"
				objParm.Type = adInteger
				objParm.Direction = adParamInput
				objParm.Value = Request.QueryString("ID")
				objCmd.Parameters.Append objParm

				Set objRS = objCmd.Execute

				adCmdText = 1

				strSQL1 = "Select * from qTransplantDonor Where LDonorPatientID =" & Request.QueryString ("ID") &" or  KDonorPatientID =" & Request.QueryString ("ID") &""
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
				objRS1.Open strSQL1, Oconn, 1, 3

				Do While not objRS.EOF
					strSQL3 = "Select * from qWUWaitlist Where ReferralID =" & objRS("ReferralID") &" order by StartDate desc"
				Set objRS3 = Server.CreateObject("ADODB.Recordset")
				objRS3.Open strSQL3, Oconn, 1, 3

			' *******************************************************************************************************
			' *  Update transplant table with a failure date if the event graft loss occured
			' *******************************************************************************************************

		If Len(objRS("KidneyType"))>0 then
				strSQL4 = "Select * from Events Where PatientID =" & Request.QueryString ("ID") &" and (Type='Kidney graft loss') and EventDate>'"&objRS("TxDate")&"' "
				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				objRS4.Open strSQL4, Oconn, 1, 3

				If objRS4.EOF then
					strSQL5 = "UPDATE Transplants set Failure= Null Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = oConn
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing
				Else
					strSQL5 = "UPDATE Transplants set Failure= '"&objRS4("EventDate")&"' Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = oConn
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing

				End If

					objRS4.Close
					Set objRS4 = Nothing
		End If
		If Len(objRS("PancreasType"))>0 then
				strSQL4 = "Select * from Events Where PatientID =" & Request.QueryString ("ID") &" and (Type='Pancreas graft loss') and EventDate>'"&objRS("TxDate")&"' "
				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				objRS4.Open strSQL4, Oconn, 1, 3

				If objRS4.EOF then
					strSQL5 = "UPDATE Transplants set Failure= Null Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = oConn
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing
				Else
					strSQL5 = "UPDATE Transplants set Failure= '"&objRS4("EventDate")&"' Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = oConn
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing

				End If

					objRS4.Close
					Set objRS4 = Nothing
		End If
		If Len(objRS("LiverType"))>0 then
				strSQL4 = "Select * from Events Where PatientID =" & Request.QueryString ("ID") &" and Type='Liver graft loss' and EventDate>'"&objRS("TxDate")&"' "
				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				objRS4.Open strSQL4, Oconn, 1, 3

				If objRS4.EOF then
					strSQL5 = "UPDATE Transplants set Failure= Null Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = oConn
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing
				Else
					strSQL5 = "UPDATE Transplants set Failure= '"&objRS4("EventDate")&"' Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = oConn
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing

				End If

					objRS4.Close
					Set objRS4 = Nothing
		End If


					If not Len(objRS("DeathDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Died'"
					ElseIf 	objRS("Decision")="Denied" or not Len(objRS("Transferred"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Inactive'"
					ElseIf 	not Len(objRS("Failure"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Graft Failure'"
					ElseIf not Len(objRS("TxDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Transplanted'"
					ElseIf (not objRS1.EOF and objRS("Organ")="Liver") or (not objRS1.EOF and objRS("Organ")="Kidney") Then
						strSQL = "UPDATE Workup SET Status = 'Donated'"
					ElseIf not objRS3.EOF and not Len(objRS3("StopDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'In Workup'"
					ElseIf not objRS3.EOF and not Len(objRS3("StartDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Activated'"
					Else
						strSQL = "UPDATE Workup SET Status = 'In Workup'"
					End If

					'Set the Where clause
					strSQL = strSQL & " Where ReferralID =" & objRS("ReferralID") &" "
					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strSQL
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

				objRS3.Close
				Set objRS3 = Nothing


				objRS.MoveNext
				Loop
				objRS1.Close
				Set objRS1 = Nothing

				objRS.Close
				Set objRS = Nothing
				Set objParm = Nothing
				Set objCmd = Nothing

End If

' *******************************************************************************************************
' * Step2: Display the Tx Committee screen list of a selected patient from scrollbar
' *******************************************************************************************************


					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qCommittee"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDConf"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Conf")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="committee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("WLastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td bgcolor="#dbdbdb" width="20%"><font face="Arial Black">Patient Status</font></td>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select distinct * from PatientStatus order by status", Oconn, 1, 3
								%>
							<td ><Select name=txtPatientStatus ID="Select1">
							<option></option>
							<%
							'Loop through the recordset adding each status to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("Status")%>" <% If objRS("PatientStatus")=objRS4("Status") Then Response.Write "Selected"%> >
							<%=objRS4("Status")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							</td>
						<% If objRS("Organ")="Liver" Then%>	
						    <td bgcolor="#dbdbdb" >NC:</td>
							<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where Job='Nurse'  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td ><select name=cboNurseID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option value="<%=objRSNurse("EmployeeID")%>" <% If objRS("NurseCoordID")=objRSNurse("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSNurse("EmployLName")&", "& objRSNurse("EmployFName")%></option>
							<%
							objRSNurse.MoveNext
							Loop

							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing

							%>
							</select></td>
						
						<%end if %>

						</tr>

					</Table>
					<hr>
			<%If objRS("Organ")="Liver" Then%>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table8">
						<tr><td bgcolor="#dbdbdb" width="20%"><font face="Arial Black">Clinical Report</font></td>
						<%if Len(objRS("ClinicalReport"))>0 then%>
						<td  ><%=objRS("ClinicalReport")%></td></tr>
						<%else%>
						<td ><textarea rows=5 cols=60 name=txtClinicalReport ID="Textarea6"><%=objRS("ClinicalReport")%></textarea></td></tr>
						<%end if%>
					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td width="30%" bgcolor="#dbdbdb"><font face="Arial Black">Conference Date</font></td>
								<td width="10%" ><input type=text name=txtCommittee onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS("Committee")%>></td>
								<td width="10%" bgcolor="#dbdbdb"><font face="Arial Black">Decision</font></td>
								<td width="50%"><Select name=txtDecision >
											<Option <% If objRS("Decision")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Decision")="Approved" Then Response.Write "Selected"%>>Approved
											<Option <% If objRS("Decision")="Approved Med WU" Then Response.Write "Selected"%>>Approved Med WU
											<Option <% If objRS("Decision")="Approved Pending" Then Response.Write "Selected"%>>Approved Pending
											<Option <% If objRS("Decision")="Approved Pending-Timing" Then Response.Write "Selected"%>>Approved Pending-Timing
											<Option <% If objRS("Decision")="Deferred" Then Response.Write "Selected"%>>Deferred
											<Option <% If objRS("Decision")="Denied" Then Response.Write "Selected"%>>Denied
											<Option <% If objRS("Decision")="Discussed" Then Response.Write "Selected"%>>Discussed
											<Option <% If objRS("Decision")="Termination of eval" Then Response.Write "Selected"%>>Termination of eval
											</Select>
										<%if objRS2("PatientType")="Donor" then%>
										UNOSID#:<input type=text name=txtUNOSID maxlength=50 size=10 value="<%=objRS("LUNOSID")%>">
										<%end IF %>
											</td>
																					
						</tr>
						<%if objRS2("PatientType")="Donor" then%>
						<tr><td></td>
						    <td colspan="2" align="right">Liver Anatomy: </td>
						    <td><Select name=txtLAnatomyOffer >
											<Option <% If objRS("LAnatomyOffer")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LAnatomyOffer")="Right lobe" Then Response.Write "Selected"%>>Right lobe
											<Option <% If objRS("LAnatomyOffer")="Left lobe" Then Response.Write "Selected"%>>Left lobe
											<Option <% If objRS("LAnatomyOffer")="Left lateral segment" Then Response.Write "Selected"%>>Left lateral segment
									</Select>
						    Volume: <input type=text name=txtLAnatomyVolume maxlength=50 size=5 value="<%=objRS("LAnatomyVolume")%>" ></td>
						</tr>
						<%end IF %>
						
						<tr>	<td colspan="2"><input type=checkbox name="txtReasonPsychSo" value=1 <%if objRS("ReasonPsychSo") then Response.Write "CHECKED"%> ID="Checkbox89">Social Work Letter Template</td>
								<td><i>If Denied:</i></td>
								<td ><Select name=txtDenyOption ID="Select7">
											<Option <% If objRS("DenyOption")="" Then Response.Write "Selected"%>>
											<Option  <% If objRS("DenyOption")="Can be re-referred if issues resolved" Then Response.Write "Selected"%>>Can be re-referred if issues resolved
											<Option  <% If objRS("DenyOption")="Cannot be re-referred" Then Response.Write "Selected"%>>Cannot be re-referred
											</Select></td>
						</tr>
						<tr>
								<td colspan="2"></td>
								<td colspan="2"><i>If Deferred:</i>
								for <input type=text name=txtDeferredDays maxlength=50 size=3 value="<%=objRS("DeferredDays")%>" ID="Text27"> days</td>


						</tr>
						<tr>
								<td bgcolor="#dbdbdb">Comments <br /><i>(will post in Communications)</i>:</td>
								<%if Len(objRS("CommComments"))>0 then%>
								<td colspan="3"><%=objRS("CommComments")%><br></td>
							
								<%else%>
								<td colspan="3"><textarea rows=3 cols=50 name=txtCommComments ID="Textarea9"><%=objRS("CommComments")%></textarea><br></td>
								<%end If%>
						</tr>


						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table14">
						<tr></tr>
						<tr>
								<td width="20%" bgcolor="#dbdbdb">Attendings</td>
								<td width="20%" bgcolor="#dbdbdb">Attendings</td>
								<td width="20%" bgcolor="#dbdbdb">Tx Coordinators</td>
								<td width="20%" bgcolor="#dbdbdb">Social Workers</td>
								<td width="17%" bgcolor="#dbdbdb">Dieticians</td>
								<td width="20%" bgcolor="#dbdbdb">Other Tx Team</td>
								<td width="23%" bgcolor="#dbdbdb">Other</td>
						</tr>

						<%Set objRSMD =  Server.CreateObject("ADODB.Recordset")
							objRSMD.Open "Select * from Employees where Job='MD' Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSSW =  Server.CreateObject("ADODB.Recordset")
						    objRSSW.Open "Select * from Employees where Job='SW' Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSDiet =  Server.CreateObject("ADODB.Recordset")
						    objRSDiet.Open "Select * from Employees where  Job='Dietician' Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSTx =  Server.CreateObject("ADODB.Recordset")
						    objRSTx.Open "Select * from Employees where  Job='Nurse'  Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSOtherTx =  Server.CreateObject("ADODB.Recordset")
						    objRSOtherTx.Open "Select * from Employees where EmployeeID in ('194','254','329','165','348', '349','452','550', '586')  Order by  EmployLName, EmployFName", Oconn, 1, 3
									%>
						<tr>
							<td >
							<select name=txtMD1>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD1ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtMD5>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD5ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtTxCoord1>
							<option></option>
							<%
							'Loop through the recordset adding each TxCoord to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord1ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtSW1>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW1ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtDiet1>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet1ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtTxTeam1>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS("TxTeam1ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							%>
							</select>
							</td>
                            <td><input type=text name=txtOtherMD1 maxlength=50 size=20 value="<%=objRS("OtherMD1")%>"></td>
							
						</tr>
						<tr>
							<td >
							<select name=txtMD2>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD2ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtMD6>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD6ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtTxCoord2>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord2ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtSW2>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW2ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							%>
							</select>
							</td>

							<td >
							<select name=txtDiet2>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet2ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							%>
							</select>
							</td>

							
                            <td >
							<select name=txtTxTeam2>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS("TxTeam2ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD2 maxlength=50 size=20 value="<%=objRS("OtherMD2")%>"></td>
							
						</tr>
						<tr>
							<td >
							<select name=txtMD3>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD3ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtMD7>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD7ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtTxCoord3>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord3ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtSW3>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW3ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtDiet3>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet3ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							%>
							</select>
							</td>

							
                            <td >
							<select name=txtTxTeam3>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS("TxTeam3ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD3 maxlength=50 size=20 value="<%=objRS("OtherMD3")%>"></td>
						</tr>

						<tr>
							<td >
							<select name=txtMD4>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD4ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop
                            objRSMD.MoveFirst
							

							%>
							</select>
							</td>
							<td >
							<select name=txtMD8>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD8ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							'Close and dereference database objects
							objRSMD.Close
							Set objRSMD = Nothing


							%>
							</select>
							</td>
							<td >
							<select name=txtTxCoord4>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord4ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop

							'Close and dereference database objects
							objRSTx.Close
							Set objRSTx = Nothing

							%>
							</select>
							</td>
							<td >
							<select name=txtSW4>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW4ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop

							'Close and dereference database objects
							objRSSW.Close
							Set objRSSW = Nothing

							%>
							</select>
							</td>
							<td >
							<select name=txtDiet4>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet4ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop

							'Close and dereference database objects
							objRSDiet.Close
							Set objRSDiet = Nothing

							%>
							</select>
							</td>

							
                            <td >
							<select name=txtTxTeam4>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS("TxTeam4ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							'Close and dereference database objects
							objRSOtherTx.Close
							Set objRSOtherTx = Nothing


							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD4 maxlength=50 size=20 value="<%=objRS("OtherMD4")%>"></td>
						</tr>

						</table>

						<hr>

						<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from max_adm.CommitteeConfPendings where (ConfID =" & Request.QueryString("Conf")&")", oConn, 1, 3%>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr>
								<td colspan="5" bgcolor="#dbdbdb"><font face="Arial Black">LIST OF ITEMS PENDING</font></td>

						</tr>
						<tr>
								<td colspan="5" ><font face="Arial Black">Medical</font></td>

						</tr>
						<tr><td width="20%"><input type=checkbox name="txtABDCT" value=1 <%if not objRS1.EOF then if objRS1("ABDCT") then Response.Write "CHECKED"%> ID="Checkbox79">Abd CT</td>
							<td width="20%"><input type=checkbox name="txtABDMRI" value=1 <%if not objRS1.EOF then if objRS1("ABDMRI") then Response.Write "CHECKED"%> ID="Checkbox96">Abd MRI</td>
							<td width="20%" > <input type=checkbox name="txtABG" value=1 <%if not objRS1.EOF then if objRS1("ABG") then Response.Write "CHECKED"%> ID="Checkbox86">ABG</td>
							<td width="20%" ><input type=checkbox name="txtABO" value=1 <%if not objRS1.EOF then if objRS1("ABO") then Response.Write "CHECKED"%> ID="Checkbox75">ABO</td>
							<td width="20%" ><input type=checkbox name="txtAnesthesia" value=1 <%if not objRS1.EOF then if objRS1("Anesthesia") then Response.Write "CHECKED"%> ID="Checkbox124">Anesthesia</td>

						</tr>
						<tr><td  ><input type=checkbox name="txtBoneScan" value=1 <%if not objRS1.EOF then if objRS1("BoneScan") then Response.Write "CHECKED"%> ID="Checkbox125">Bone Scan</td>
							<td ><input type=checkbox name="txtCardiacConsult" value=1 <%if not objRS1.EOF then if objRS1("CardiacConsult") then Response.Write "CHECKED"%> ID="Checkbox148">Cardiac Consult</td>
							<td ><input type=checkbox name="txtChestCT" value=1 <%if not objRS1.EOF then if objRS1("ChestCT") then Response.Write "CHECKED"%> ID="Checkbox159">Chest CT</td>
							<td ><input type=checkbox name="txtCarotidDop" value=1 <%if not objRS1.EOF then if objRS1("CarotidDop") then Response.Write "CHECKED"%> ID="Checkbox80">Carotid Doppler</td>
							<td > <input type=checkbox name="txtChestXRay" value=1 <%if not objRS1.EOF then if objRS1("ChestXRay") then Response.Write "CHECKED"%> ID="Checkbox82">Chest X-Ray</td>
							
						</tr>
						<tr><td>  <input type=checkbox name="txtColon" value=1 <%if not objRS1.EOF then if objRS1("Colon") then Response.Write "CHECKED"%> ID="Checkbox99">Colon</td>
							<td>  <input type=checkbox name="txtCoronaryAngio" value=1 <%if not objRS1.EOF then if objRS1("CoronaryAngio") then Response.Write "CHECKED"%> ID="Checkbox17">Coronary Angiogram</td>
						    <td>  <input type=checkbox name="txtDDC" value=1 <%if not objRS1.EOF then if objRS1("DDC") then Response.Write "CHECKED"%> ID="Checkbox131">DDC</td>
						    <td>  <input type=checkbox name="txtDental" value=1 <%if not objRS1.EOF then if objRS1("Dental") then Response.Write "CHECKED"%> ID="Checkbox105">Dental</td>
							<td > <input type=checkbox name="txtDEXA" value=1 <%if not objRS1.EOF then if objRS1("DEXA") then Response.Write "CHECKED"%> ID="Checkbox101">DEXA</td>
							
						</tr>
						<tr><td > <input type=checkbox name="txtDTAP" value=1 <%if not objRS1.EOF then if objRS1("DTAP") then Response.Write "CHECKED"%> ID="Checkbox88">DTAP</td>
							<td > <input type=checkbox name="txtECHO" value=1 <%if not objRS1.EOF then if objRS1("ECHO") then Response.Write "CHECKED"%> ID="Checkbox20">ECHO</td>
							<td > <input type=checkbox name="txtEGD" value=1 <%if not objRS1.EOF then if objRS1("EGD") then Response.Write "CHECKED"%> ID="Checkbox98">EGD</td>
							
						    <td > <input type=checkbox name="txtEKG" value=1 <%if not objRS1.EOF then if objRS1("EKG") then Response.Write "CHECKED"%> ID="Checkbox87">EKG</td>
							<td > <input type=checkbox name="txtFinClear" value=1 <%if not objRS1.EOF then if objRS1("FinClear") then Response.Write "CHECKED"%> ID="Checkbox132">Fin Clearance</td>
							
						</tr>
						<tr><td > <input type=checkbox name="txtFinancial" value=1 <%if not objRS1.EOF then if objRS1("Financial") then Response.Write "CHECKED"%> ID="Checkbox121">Fin Concerns</td>
							<td > <input type=checkbox name="txtHeadCT" value=1 <%if not objRS1.EOF then if objRS1("HeadCT") then Response.Write "CHECKED"%> ID="Checkbox126">Head CT</td>
							<td > <input type=checkbox name="txtHeadMRI" value=1 <%if not objRS1.EOF then if objRS1("HeadMRI") then Response.Write "CHECKED"%> ID="Checkbox127">Head MRI</td>
							<td > <input type=checkbox name="txtHepA" value=1 <%if not objRS1.EOF then if objRS1("HepA") then Response.Write "CHECKED"%> ID="Checkbox102">Hep A</td>
							<td > <input type=checkbox name="txtHepA2" value=1 <%if not objRS1.EOF then if objRS1("HepA2") then Response.Write "CHECKED"%> ID="Checkbox128">Hep A #2</td>
							
						</tr>
						<tr><td > <input type=checkbox name="txtHepB" value=1 <%if not objRS1.EOF then if objRS1("HepB") then Response.Write "CHECKED"%> ID="Checkbox103">Hep B</td>
							<td > <input type=checkbox name="txtHepB2" value=1 <%if not objRS1.EOF then if objRS1("HepB2") then Response.Write "CHECKED"%> ID="Checkbox129">Hep B #2</td>
							<td > <input type=checkbox name="txtHepB3" value=1 <%if not objRS1.EOF then if objRS1("HepB3") then Response.Write "CHECKED"%> ID="Checkbox130">Hep B #3</td>
							<td > <input type=checkbox name="txtHepBBoost" value=1 <%if not objRS1.EOF then if objRS1("HepBBoost") then Response.Write "CHECKED"%> ID="Checkbox29">Hep B booster</td>
						    <td > <input type=checkbox name="txtIDConsult" value=1 <%if not objRS1.EOF then if objRS1("IDConsult") then Response.Write "CHECKED"%> ID="Checkbox149">ID Consult</td>
						    
						</tr>
						<tr><td ><input type=checkbox name="txtInfluenza" value=1 <%if not objRS1.EOF then if objRS1("Influenza") then Response.Write "CHECKED"%> ID="Checkbox74">Influenza</td>
							<td ><input type=checkbox name="txtLVOPP" value=1 <%if not objRS1.EOF then if objRS1("LVOPP") then Response.Write "CHECKED"%> ID="Checkbox166">LVOPP</td>
							<td>  <input type=checkbox name="txtMammo" value=1 <%if not objRS1.EOF then if objRS1("Mammo") then Response.Write "CHECKED"%> ID="Checkbox29">Mammo</td>
							<td > <input type=checkbox name="txtMMR" value=1 <%if not objRS1.EOF then if objRS1("MMR") then Response.Write "CHECKED"%> ID="Checkbox74">MMR</td>
							
						    <td > <input type=checkbox name="txtNutrition" value=1 <%if not objRS1.EOF then if objRS1("Nutrition") then Response.Write "CHECKED"%> ID="Checkbox107">Nutrition F/U</td>
							
						</tr>
						<tr><td>  <input type=checkbox name="txtPAP" value=1 <%if not objRS1.EOF then if objRS1("PAP") then Response.Write "CHECKED"%> ID="Checkbox100">PAP</td>
							<td ><input type=checkbox name="txtPFT" value=1 <%if not objRS1.EOF then if objRS1("PFT") then Response.Write "CHECKED"%> ID="Checkbox123">PFT</td>
							<td ><input type=checkbox name="txtPneumovax" value=1 <%if not objRS1.EOF then if objRS1("Pneumovax") then Response.Write "CHECKED"%> ID="Checkbox81">Pneumovax</td>
							<td>  <input type=checkbox name="txtPPD" value=1 <%if not objRS1.EOF then if objRS1("PPD") then Response.Write "CHECKED"%> ID="Checkbox85">PPD</td>
							<td > <input type=checkbox name="txtPreLTx" value=1 <%if not objRS1.EOF then if objRS1("PreLTx") then Response.Write "CHECKED"%> ID="Checkbox92">Pre-Liver Tx</td>
							
						</tr>
						<tr> <td>  <input type=checkbox name="txtPreOLT" value=1 <%if not objRS1.EOF then if objRS1("PreOLT") then Response.Write "CHECKED"%> ID="Checkbox122">Pre-OLT</td>
						   <td > <input type=checkbox name="txtPrevnar" value=1 <%if not objRS1.EOF then if objRS1("Prevnar") then Response.Write "CHECKED"%> ID="Checkbox144">Prevnar</td>
						     <td>  <input type=checkbox name="txtPulmonary" value=1 <%if not objRS1.EOF then if objRS1("Pulmonary") then Response.Write "CHECKED"%> ID="Checkbox80">Pulmonary Consult</td>
						   <td > <input type=checkbox name="txtQuantiferon" value=1 <%if not objRS1.EOF then if objRS1("Quantiferon") then Response.Write "CHECKED"%> ID="Checkbox139">Quantiferon</td>
						     <td>  <input type=checkbox name="txtRHeartCath" value=1 <%if not objRS1.EOF then if objRS1("RHeartCath") then Response.Write "CHECKED"%> ID="Checkbox90">Right Heart Cath</td>
							
						</tr>
						<tr>   <td>  <input type=checkbox name="txtSCCAOncology" value=1 <%if not objRS1.EOF then if objRS1("SCCAOncology") then Response.Write "CHECKED"%> ID="Checkbox162">SCCA Oncology</td>
							<td>  <input type=checkbox name="txtStressTest" value=1 <%if not objRS1.EOF then if objRS1("StressTest") then Response.Write "CHECKED"%> ID="Checkbox84">StressTest</td>
							<td > <input type=checkbox name="txtSurgEval" value=1 <%if not objRS1.EOF then if objRS1("SurgEval") then Response.Write "CHECKED"%> ID="Checkbox93">Surg Eval</td>
							<td>  <input type=checkbox name="txtTBTreat" value=1 <%if not objRS1.EOF then if objRS1("TBTreat") then Response.Write "CHECKED"%> ID="Checkbox104">TB Treat</td>
						     <td>  <input type=checkbox name="txtTetanus" value=1 <%if not objRS1.EOF then if objRS1("Tetanus") then Response.Write "CHECKED"%> ID="Checkbox83">Tdap</td>
						        
						</tr>
						<tr>    <td>  <input type=checkbox name="txtTXEdClass" value=1 <%if not objRS1.EOF then if objRS1("TXEdClass") then Response.Write "CHECKED"%> ID="Checkbox95">TX Ed Class</td>
							    <td > <input type=checkbox name="txtUSTIPS" value=1 <%if not objRS1.EOF then if objRS1("USTIPS") then Response.Write "CHECKED"%> ID="Checkbox97">US TIPS</td>
						        <td > <input type=checkbox name="txtTSpot" value=1 <%if not objRS1.EOF then if objRS1("TSpot") then Response.Write "CHECKED"%> ID="Checkbox142">TSpot</td>
						        <td > <input type=checkbox name="txtTwinrix" value=1 <%if not objRS1.EOF then if objRS1("Twinrix") then Response.Write "CHECKED"%> ID="Checkbox164">Twinrix</td>
						        
						        <td > <input type=checkbox name="txtVagUS" value=1 <%if not objRS1.EOF then if objRS1("VagUS") then Response.Write "CHECKED"%> ID="Checkbox163">Vag US</td>
						        
						</tr>
                        <tr>    <td > <input type=checkbox name="txtVascular" value=1 <%if not objRS1.EOF then if objRS1("Vascular") then Response.Write "CHECKED"%> ID="Checkbox138">Vascular Consult</td>
						        <td > <input type=checkbox name="txtVZV" value=1 <%if not objRS1.EOF then if objRS1("VZV") then Response.Write "CHECKED"%> ID="Checkbox82">VZV</td>
						        <td > <input type=checkbox name="txtZoster" value=1 <%if not objRS1.EOF then if objRS1("Zoster") then Response.Write "CHECKED"%> ID="Checkbox83">Zoster</td>
								<td> <input type=checkbox name="txt24HrUr" value=1 <%if not objRS1.EOF then if objRS1("24HrUr") then Response.Write "CHECKED"%> ID="Checkbox84">24Hr Ur</td>

						</tr>

						<tr>
								<td colspan="5" ><font face="Arial Black">Chemical Dependency</font></td>

						</tr>
						<tr>
							<td > <input type=checkbox name="txtChemDepend" value=1 <%if not objRS1.EOF then if objRS1("ChemDepend") then Response.Write "CHECKED"%> ID="Checkbox19">CD Eval</td>
								<td>  <input type=checkbox name="txtIOP" value=1 <%if not objRS1.EOF then if objRS1("IOP") then Response.Write "CHECKED"%> ID="Checkbox21">IOP</td>
								<td > <input type=checkbox name="txtOutptCD" value=1 <%if not objRS1.EOF then if objRS1("OutptCD") then Response.Write "CHECKED"%> ID="Checkbox30">Outpt CD Treatmt</td>
								<td>  <input type=checkbox name="txtCDRelapsePrev" value=1 <%if not objRS1.EOF then if objRS1("CDRelapsePrev") then Response.Write "CHECKED"%> ID="Checkbox31">Relapse Prev</td>
								<td>  <input type=checkbox name="txtCDatLevel" value=1 <%if not objRS1.EOF then if objRS1("CDatLevel") then Response.Write "CHECKED"%> ID="Checkbox32">Treatmt at level rec</td>
						</tr>
						<tr>
								<td>  <input type=checkbox name="txtInptreat" value=1 <%if not objRS1.EOF then if objRS1("Inptreat") then Response.Write "CHECKED"%> ID="Checkbox108">Inpt Treatment</td>
								<td>  <input type=checkbox name="txtMaintCommRecovery" value=1 <%if not objRS1.EOF then if objRS1("MaintCommRecovery") then Response.Write "CHECKED"%> ID="Checkbox109">Maintain Comm. Recovery</td>
								<td>  <input type=checkbox name="txtMaintIOP" value=1 <%if not objRS1.EOF then if objRS1("MaintIOP") then Response.Write "CHECKED"%> ID="Checkbox110">Maintain IOP</td>
								<td>  <input type=checkbox name="txtMaintOCD" value=1 <%if not objRS1.EOF then if objRS1("MaintOCD") then Response.Write "CHECKED"%> ID="Checkbox111">Maintain Outpt CD</td>
								<td>  <input type=checkbox name="txtCommunityRecovery" value=1 <%if not objRS1.EOF then if objRS1("CommunityRecovery") then Response.Write "CHECKED"%> ID="Checkbox115">Comm. Recovery</td>
								
						</tr>
						<tr>
						    <td> <input type=checkbox name="txtSCA" value=1 <%if not objRS1.EOF then if objRS1("SCA") then Response.Write "CHECKED"%> ID="Checkbox152">Signed Contract. Agreemnt</td>
						    <td> <input type=checkbox name="txtToxScreen" value=1 <%if not objRS1.EOF then if objRS1("ToxScreen") then Response.Write "CHECKED"%> ID="Checkbox158">Tox Screen</td>
						    <td> <input type=checkbox name="txtUrineScreens" value=1 <%if not objRS1.EOF then if objRS1("UrineScreens") then Response.Write "CHECKED"%> ID="Checkbox165">3 Urine Drug Screens</td>
						    <td></td>
						    <td></td>
						</tr>
						<tr>
								<td colspan="5" ><font face="Arial Black">Social Work</font></td>

						</tr>
						<tr>
						    <td > <input type=checkbox name="txtCarePlan" value=1 <%if not objRS1.EOF then if objRS1("CarePlan") then Response.Write "CHECKED"%> ID="Checkbox116">Care Plan</td>
							<td > <input type=checkbox name="txtAdvanceDirective" value=1 <%if not objRS1.EOF then if objRS1("AdvanceDirective") then Response.Write "CHECKED"%> ID="Checkbox117">Advanced Directive</td>
							<td>  <input type=checkbox name="txtReleaseInfo" value=1 <%if not objRS1.EOF then if objRS1("ReleaseInfo") then Response.Write "CHECKED"%> ID="Checkbox133">Release Info</td>
						    <td > <input type=checkbox name="txtSW" value=1 <%if not objRS1.EOF then if objRS1("SW") then Response.Write "CHECKED"%> ID="Checkbox157">SW F/U</td>
							<td><input type=checkbox name="txtMedCompliance" value=1 <%if not objRS1.EOF then if objRS1("MedCompliance") then Response.Write "CHECKED"%> ID="Checkbox167">Meds Compliance</td>
						</tr>
						<tr>
								<td colspan="5" ><font face="Arial Black">Psychiatric</font></td>

						</tr>
						<tr>
						    <td><input type=checkbox name="txtMaintPsych" value=1 <%if not objRS1.EOF then if objRS1("MaintPsych") then Response.Write "CHECKED"%> ID="Checkbox112">Maintain Psych Treat</td>
						    <td > <input type=checkbox name="txtPsych" value=1 <%if not objRS1.EOF then if objRS1("Psych") then Response.Write "CHECKED"%> ID="Checkbox118">Psych Eval</td>
							<td > <input type=checkbox name="txtPsychTreat" value=1 <%if not objRS1.EOF then if objRS1("PsychTreat") then Response.Write "CHECKED"%> ID="Checkbox119">Psych Treat</td>
							<td></td>
						    <td></td>
						</tr>
						<tr>
								<td colspan="5" ><font face="Arial Black">Pain</font></td>

						</tr>
						<tr>
						    <td > <input type=checkbox name="txtMethadone" value=1 <%if not objRS1.EOF then if objRS1("Methadone") then Response.Write "CHECKED"%> ID="Checkbox113">Methadone</td>
						    <td > <input type=checkbox name="txtMinNarcotic" value=1 <%if not objRS1.EOF then if objRS1("MinNarcotic") then Response.Write "CHECKED"%> ID="Checkbox114">Min. Narcotic</td>
                            <td>  <input type=checkbox name="txtPain" value=1 <%if not objRS1.EOF then if objRS1("Pain") then Response.Write "CHECKED"%> ID="Checkbox137">Pain C/S</td>
							<td>  <input type=checkbox name="txtPainDone" value=1 <%if not objRS1.EOF then if objRS1("PainDone") then Response.Write "CHECKED"%> ID="Checkbox150">Pain C/S Rec</td>
							<td>  <input type=checkbox name="txtEstPain" value=1 <%if not objRS1.EOF then if objRS1("EstPain") then Response.Write "CHECKED"%> ID="Checkbox151">Est. Pain Care</td>
                            
						</tr>
						<tr>
								<td colspan="5" ><font face="Arial Black">Tobacco</font></td>

						</tr>
						<tr>
						    <td > <input type=checkbox name="txtNoSmoking" value=1 <%if not objRS1.EOF then if objRS1("NoSmoking") then Response.Write "CHECKED"%> ID="Checkbox134">Stop Smoking</td>
							<td > <input type=checkbox name="txtContinueNoSmoking" value=1 <%if not objRS1.EOF then if objRS1("ContinueNoSmoking") then Response.Write "CHECKED"%> ID="Checkbox135">Maintain No Smoking</td>
							<td > <input type=checkbox name="txtRecommNoSmoking" value=1 <%if not objRS1.EOF then if objRS1("RecommNoSmoking") then Response.Write "CHECKED"%> ID="Checkbox136">Recommand No Smoking</td>
							<td colspan="2">  <input type=checkbox name="txtUrineCotNic" value=1 <%if not objRS1.EOF then if objRS1("UrineCotNic") then Response.Write "CHECKED"%> ID="Checkbox19">Urine Cotinine/Nicotine</td>
							
						</tr>
						<tr>
								<td colspan="5" ><font face="Arial Black">Other</font></td>

						</tr>


						<tr><%If  not objRS1.EOF then %>
								<td colspan="5"> Consult with <input type=text name=txtConsult maxlength=50 size=30 value="<%=objRS1("Consult")%>" ID="Text10"> Department</td>
								<%Else%>
								<td colspan="5"> Consult with <input type=text name=txtConsult maxlength=50 size=30 ID="Text13"> Department</td>
								<%end If%>
						</tr>
						<tr><%If  not objRS1.EOF then %>
								<td colspan="5"> Consult with <input type=text name=txtConsult2 maxlength=50 size=30 value="<%=objRS1("Consult2")%>" ID="Text17"> Department</td>
								<%Else%>
								<td colspan="5"> Consult with <input type=text name=txtConsult2 maxlength=50 size=30 ID="Text20"> Department</td>
								<%end If%>
						</tr>
						<tr><%If  not objRS1.EOF then %>
								<td colspan="5"> Consult with <input type=text name=txtConsult3 maxlength=50 size=30 value="<%=objRS1("Consult3")%>" ID="Text7"> Department</td>
								<%Else%>
								<td colspan="5"> Consult with <input type=text name=txtConsult3 maxlength=50 size=30 ID="Text9"> Department</td>
								<%end If%>
						</tr>
						<%If  not objRS1.EOF then %>
								<tr><td colspan="5"><b>Bold title</b> <input type=text name=txtBullet1 maxlength=50 size=30 value="<%=objRS1("Bullet1")%>" >
										<Select name=txtBullet1PickList >
											<Option <% If objRS1("Bullet1PickList")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Bullet1PickList")="Dept will contact you" Then Response.Write "Selected"%>>Dept will contact you
											<Option  <% If objRS1("Bullet1PickList")="Contact PCC" Then Response.Write "Selected"%>>Contact PCC
											<Option  <% If objRS1("Bullet1PickList")="Fax to NC" Then Response.Write "Selected"%>>Fax to NC
											</Select></td>
								</tr>
								<tr>
								<td colspan="5" align="right"><textarea rows=3 cols=38 name=txtBullet1Text ID="Textarea23"><%=objRS1("Bullet1Text")%></textarea></td>
								</tr>
								<%Else%>
								<tr><td colspan="5"><b>Bold title</b> <input type=text name=txtBullet1 maxlength=50 size=30 >
									<Select name=txtBullet1PickList ID="Select8">
											<Option >
											<Option >Dept will contact you
											<Option  >Contact PCC
											<Option  >Fax to NC
											</Select></td>
								</tr>
								<tr>
								<td colspan="5"><textarea rows=3 cols=38 name=txtBullet1Text ID="Textarea24"></textarea></td>
								</tr>

							<%end If%>

						<%If  not objRS1.EOF then %>
								<tr><td colspan="5"><b>Bold title</b> <input type=text name=txtBullet2 maxlength=50 size=30 value="<%=objRS1("Bullet2")%>" ID="Text4">
										<Select name=txtBullet2PickList ID="Select9">
											<Option <% If objRS1("Bullet2PickList")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Bullet2PickList")="Dept will contact you" Then Response.Write "Selected"%>>Dept will contact you
											<Option  <% If objRS1("Bullet2PickList")="Contact PCC" Then Response.Write "Selected"%>>Contact PCC
											<Option  <% If objRS1("Bullet2PickList")="Fax to NC" Then Response.Write "Selected"%>>Fax to NC
											</Select></td>
								</tr>
								<tr>
								<td colspan="5" align="right"><textarea rows=3 cols=38 name=txtBullet2Text ID="Textarea10"><%=objRS1("Bullet2Text")%></textarea></td>
								</tr>
								<%Else%>
								<tr><td colspan="5"><b>Bold title</b> <input type=text name=txtBullet2 maxlength=50 size=30 ID="Text5">
									<Select name=txtBullet2PickList ID="Select10">
											<Option >
											<Option >Dept will contact you
											<Option  >Contact PCC
											<Option  >Fax to NC
											</Select></td>
								</tr>
								<tr>
								<td colspan="5"><textarea rows=3 cols=38 name=txtBullet2Text ID="Textarea11"></textarea></td>
								</tr>

							<%end If%>
						<%If  not objRS1.EOF then %>
								<tr><td colspan="5"><b>Bold title</b> <input type=text name=txtBullet3 maxlength=50 size=30 value="<%=objRS1("Bullet3")%>" ID="Text6">
										<Select name=txtBullet3PickList ID="Select11">
											<Option <% If objRS1("Bullet3PickList")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Bullet3PickList")="Dept will contact you" Then Response.Write "Selected"%>>Dept will contact you
											<Option  <% If objRS1("Bullet3PickList")="Contact PCC" Then Response.Write "Selected"%>>Contact PCC
											<Option  <% If objRS1("Bullet3PickList")="Fax to NC" Then Response.Write "Selected"%>>Fax to NC
											</Select></td>
								</tr>
								<tr>
								<td colspan="5" align="right"><textarea rows=3 cols=38 name=txtBullet3Text ID="Textarea12"><%=objRS1("Bullet3Text")%></textarea></td>
								</tr>
								<%Else%>
								<tr><td colspan="5"><b>Bold title</b> <input type=text name=txtBullet3 maxlength=50 size=30 ID="Text8">
									<Select name=txtBullet3PickList ID="Select12">
											<Option >
											<Option >Dept will contact you
											<Option  >Contact PCC
											<Option  >Fax to NC
											</Select></td>
								</tr>
								<tr>
								<td colspan="5"><textarea rows=3 cols=38 name=txtBullet3Text ID="Textarea13"></textarea></td>
								</tr>

							<%end If%>
						<%if Len(objRS("ItemsPending"))>0 then%>
						<tr><td colspan="5">Other items pending: <%=objRS("ItemsPending")%></td></tr>
						<%end If%>
						</table>

						<hr>
					<%objRS1.Close
					Set objRS1 = Nothing%>


						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table13">
						<tr>
								<td colspan="3" bgcolor="#dbdbdb"><font face="Arial Black">IF DENIED</font></td>

						</tr>

			<%elseIf objRS("Organ")="Intestine" Then%>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td bgcolor="#dbdbdb" width="20%"><font face="Arial Black">Clinical Report</font></td>
						<%if Len(objRS("ClinicalReport"))>0 then%>
						<td  ><%=objRS("ClinicalReport")%></td></tr>
						<%else%>
						<td ><textarea rows=5 cols=60 name=txtClinicalReport ID="Textarea14"><%=objRS("ClinicalReport")%></textarea></td></tr>
						<%end if%>
					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table10">
						<tr>
								<td width="30%" bgcolor="#dbdbdb"><font face="Arial Black">Conference Date</font></td>
								<td width="10%" ><input type=text name=txtCommittee onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS("Committee")%> ID="Text11"></td>
								<td width="10%" bgcolor="#dbdbdb"><font face="Arial Black">Decision</font></td>
								<td width="50%"><Select name=txtDecision ID="Select2">
											<Option <% If objRS("Decision")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Decision")="Approved" Then Response.Write "Selected"%>>Approved
											<Option <% If objRS("Decision")="Approved Pending" Then Response.Write "Selected"%>>Approved Pending
											<Option <% If objRS("Decision")="Approved Pending-Low Meld" Then Response.Write "Selected"%>>Approved Pending-Low Meld
											<Option <% If objRS("Decision")="Approved Pending-Pre" Then Response.Write "Selected"%>>Approved Pending-Pre
											<Option <% If objRS("Decision")="Deferred" Then Response.Write "Selected"%>>Deferred
											<Option <% If objRS("Decision")="Denied" Then Response.Write "Selected"%>>Denied
											</Select></td>
						</tr>
						<tr></tr>
						<tr>
								<td bgcolor="#dbdbdb">Comments <br /><i>(will post in Communications)</i>:</td>
								<%if Len(objRS("CommComments"))>0 then%>
								<td colspan="3"><%=objRS("CommComments")%><br></td>
								<%else%>
								<td colspan="3"><textarea rows=3 cols=50 name=txtCommComments ID="Textarea15"><%=objRS("CommComments")%></textarea><br></td>
								<%end If%>
						</tr>

						<tr></tr>



						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table16">
						<tr></tr>
						<tr>
								<td width="20%" bgcolor="#dbdbdb">Attendings</td>
								<td width="20%" bgcolor="#dbdbdb">Tx Coordinators</td>
								<td width="20%" bgcolor="#dbdbdb">Social Workers</td>
								<td width="17%" bgcolor="#dbdbdb">Dieticians</td>
								<td width="20%" bgcolor="#dbdbdb">Other Tx Team</td>
								<td width="23%" bgcolor="#dbdbdb">Other</td>
						</tr>

						<%Set objRSMD =  Server.CreateObject("ADODB.Recordset")
							objRSMD.Open "Select * from Employees where  Job='MD' Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSSW =  Server.CreateObject("ADODB.Recordset")
						    objRSSW.Open "Select * from Employees where  Job='SW' Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSDiet =  Server.CreateObject("ADODB.Recordset")
						    objRSDiet.Open "Select * from Employees where  Job='Dietician' Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSTx =  Server.CreateObject("ADODB.Recordset")
						    objRSTx.Open "Select * from Employees where  Job='Nurse'  Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSOtherTx =  Server.CreateObject("ADODB.Recordset")
						    objRSOtherTx.Open "Select * from Employees where EmployeeID in ('194','254','165','348', '349','452','550','586')  Order by  EmployLName, EmployFName", Oconn, 1, 3
									%>
						<tr>
							<td >
							<select name=txtMD1>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD1ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtTxCoord1>
							<option></option>
							<%
							'Loop through the recordset adding each TxCoord to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord1ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtSW1>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW1ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtDiet1>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet1ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtTxTeam1>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS("TxTeam1ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							%>
							</select>
							</td>
                            <td><input type=text name=txtOtherMD1 maxlength=50 size=20 value="<%=objRS("OtherMD1")%>"></td>
							
						</tr>
						<tr>
							<td >
							<select name=txtMD2>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD2ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtTxCoord2>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord2ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtSW2>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW2ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							%>
							</select>
							</td>

							<td >
							<select name=txtDiet2>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet2ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							%>
							</select>
							</td>

							
                            <td >
							<select name=txtTxTeam2>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS("TxTeam2ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD2 maxlength=50 size=20 value="<%=objRS("OtherMD2")%>"></td>
							
						</tr>
						<tr>
							<td >
							<select name=txtMD3>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD3ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtTxCoord3>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord3ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtSW3>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW3ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtDiet3>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet3ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							%>
							</select>
							</td>

							
                            <td >
							<select name=txtTxTeam3>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS("TxTeam3ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD3 maxlength=50 size=20 value="<%=objRS("OtherMD3")%>"></td>
						</tr>

						<tr>
							<td >
							<select name=txtMD4>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD4ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop

							'Close and dereference database objects
							objRSMD.Close
							Set objRSMD = Nothing

							%>
							</select>
							</td>
							<td >
							<select name=txtTxCoord4>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord4ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop

							'Close and dereference database objects
							objRSTx.Close
							Set objRSTx = Nothing

							%>
							</select>
							</td>
							<td >
							<select name=txtSW4>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW4ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop

							'Close and dereference database objects
							objRSSW.Close
							Set objRSSW = Nothing

							%>
							</select>
							</td>
							<td >
							<select name=txtDiet4>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet4ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop

							'Close and dereference database objects
							objRSDiet.Close
							Set objRSDiet = Nothing

							%>
							</select>
							</td>

							
                            <td >
							<select name=txtTxTeam4>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS("TxTeam4ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							'Close and dereference database objects
							objRSOtherTx.Close
							Set objRSOtherTx = Nothing


							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD4 maxlength=50 size=20 value="<%=objRS("OtherMD4")%>"></td>
						</tr>

						</table>

						<hr>

						<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from max_adm.CommitteeConfPendings where (ConfID =" & Request.QueryString("Conf")&")", oConn, 1, 3%>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table11">
						<tr>
								<td colspan="5" bgcolor="#dbdbdb"><font face="Arial Black">LIST OF ITEMS PENDING</font></td>

						</tr>
						<tr>
								<td colspan="5" ><font face="Arial Black">Medical</font></td>

						</tr>
						<tr><td width="20%"><input type=checkbox name="txtABDCT" value=1 <%if not objRS1.EOF then if objRS1("ABDCT") then Response.Write "CHECKED"%> ID="Checkbox33">ABD CT</td>
							<td width="20%" > <input type=checkbox name="txtABG" value=1 <%if not objRS1.EOF then if objRS1("ABG") then Response.Write "CHECKED"%> ID="Checkbox34">ABG</td>
							<td width="20%" ><input type=checkbox name="txtABO" value=1 <%if not objRS1.EOF then if objRS1("ABO") then Response.Write "CHECKED"%> ID="Checkbox35">ABO</td>
							<td width="20%"><input type=checkbox name="txtChestCT" value=1 <%if not objRS1.EOF then if not objRS1.EOF then if objRS1("ChestCT") then Response.Write "CHECKED"%> ID="Checkbox36">Chest CT</td>
							<td width="20%" > <input type=checkbox name="txtChestXRay" value=1 <%if not objRS1.EOF then if objRS1("ChestXRay") then Response.Write "CHECKED"%> ID="Checkbox37">Chest X-Ray</td>

						</tr>
						<tr><td>  <input type=checkbox name="txtColon" value=1 <%if not objRS1.EOF then if objRS1("Colon") then Response.Write "CHECKED"%> ID="Checkbox38">Colon</td>
							<td>  <input type=checkbox name="txtDental" value=1 <%if not objRS1.EOF then if objRS1("Dental") then Response.Write "CHECKED"%> ID="Checkbox39">Dental</td>
							<td > <input type=checkbox name="txtDEXA" value=1 <%if not objRS1.EOF then if objRS1("DEXA") then Response.Write "CHECKED"%> ID="Checkbox40">DEXA</td>
							<td > <input type=checkbox name="txtECHO" value=1 <%if not objRS1.EOF then if objRS1("ECHO") then Response.Write "CHECKED"%> ID="Checkbox41">ECHO</td>
							<td > <input type=checkbox name="txtEGD" value=1 <%if not objRS1.EOF then if objRS1("EGD") then Response.Write "CHECKED"%> ID="Checkbox42">EGD</td>
						</tr>
						<tr><td > <input type=checkbox name="txtEKG" value=1 <%if not objRS1.EOF then if objRS1("EKG") then Response.Write "CHECKED"%> ID="Checkbox43">EKG</td>
							<td > <input type=checkbox name="txtHepA" value=1 <%if not objRS1.EOF then if objRS1("HepA") then Response.Write "CHECKED"%> ID="Checkbox44">Hep A</td>
							<td > <input type=checkbox name="txtHepB" value=1 <%if not objRS1.EOF then if objRS1("HepB") then Response.Write "CHECKED"%> ID="Checkbox45">Hep B</td>
							<td > <input type=checkbox name="txtHepBBoost" value=1 <%if not objRS1.EOF then if objRS1("HepBBoost") then Response.Write "CHECKED"%> ID="Checkbox46">Hep B booster</td>
							<td ><input type=checkbox name="txtLVOPP" value=1 <%if not objRS1.EOF then if objRS1("LVOPP") then Response.Write "CHECKED"%> ID="Checkbox47">LVOPP</td>
							</tr>
						<tr><td>  <input type=checkbox name="txtMammo" value=1 <%if not objRS1.EOF then if objRS1("Mammo") then Response.Write "CHECKED"%> ID="Checkbox48">Mammo</td>
							<td > <input type=checkbox name="txtMMR" value=1 <%if not objRS1.EOF then if objRS1("MMR") then Response.Write "CHECKED"%> ID="Checkbox49">MMR</td>
							<td>  <input type=checkbox name="txtPAP" value=1 <%if not objRS1.EOF then if objRS1("PAP") then Response.Write "CHECKED"%> ID="Checkbox50">PAP</td>
							<td ><input type=checkbox name="txtPneumovax" value=1 <%if not objRS1.EOF then if objRS1("Pneumovax") then Response.Write "CHECKED"%> ID="Checkbox51">Pneumovax</td>
							<td>  <input type=checkbox name="txtPPD" value=1 <%if not objRS1.EOF then if objRS1("PPD") then Response.Write "CHECKED"%> ID="Checkbox52">PPD</td>
							</tr>
						<tr>	<td > <input type=checkbox name="txtPrevnar" value=1 <%if not objRS1.EOF then if objRS1("Prevnar") then Response.Write "CHECKED"%> ID="Checkbox145">Prevnar</td>
						    
						        <td > <input type=checkbox name="txtQuantiferon" value=1 <%if not objRS1.EOF then if objRS1("Quantiferon") then Response.Write "CHECKED"%> ID="Checkbox141">Quantiferon</td>
								<td>  <input type=checkbox name="txtStressTest" value=1 <%if not objRS1.EOF then if objRS1("StressTest") then Response.Write "CHECKED"%> ID="Checkbox53">StressTest</td>
								<td>  <input type=checkbox name="txtTetanus" value=1 <%if not objRS1.EOF then if objRS1("Tetanus") then Response.Write "CHECKED"%> ID="Checkbox54">Tdap</td>
								<td > <input type=checkbox name="txtUSTIPS" value=1 <%if not objRS1.EOF then if objRS1("USTIPS") then Response.Write "CHECKED"%> ID="Checkbox55">US TIPS</td>
						</tr>
						<tr>		
								<td > <input type=checkbox name="txtVagUS" value=1 <%if not objRS1.EOF then if objRS1("VagUS") then Response.Write "CHECKED"%> ID="Checkbox56">Vag US</td>
							    <td > <input type=checkbox name="txtTwinrix" value=1 <%if not objRS1.EOF then if objRS1("Twinrix") then Response.Write "CHECKED"%> ID="Checkbox143">Twinrix</td>
							    <td > <input type=checkbox name="txtVZV" value=1 <%if not objRS1.EOF then if objRS1("VZV") then Response.Write "CHECKED"%> ID="Checkbox147">VZV</td>
								<td > <input type=checkbox name="txtZoster" value=1 <%if not objRS1.EOF then if objRS1("Zoster") then Response.Write "CHECKED"%> ID="Checkbox140">Zoster</td>
								<td> <input type=checkbox name="txt24HrUr" value=1 <%if not objRS1.EOF then if objRS1("24HrUr") then Response.Write "CHECKED"%> ID="Checkbox57">24Hr Ur</td>

						</tr>

						<tr>
								<td colspan="5" ><font face="Arial Black">Psychosocial</font></td>

						</tr>
						<tr>	<td > <input type=checkbox name="txtChemDepend" value=1 <%if not objRS1.EOF then if objRS1("ChemDepend") then Response.Write "CHECKED"%> ID="Checkbox58">CD Eval</td>
								<td>  <input type=checkbox name="txtIOP" value=1 <%if not objRS1.EOF then if objRS1("IOP") then Response.Write "CHECKED"%> ID="Checkbox59">IOP</td>
								<td > <input type=checkbox name="txtOutptCD" value=1 <%if not objRS1.EOF then if objRS1("OutptCD") then Response.Write "CHECKED"%> ID="Checkbox60">Outpt CD Treatmt</td>
								<td>  <input type=checkbox name="txtCDRelapsePrev" value=1 <%if not objRS1.EOF then if objRS1("CDRelapsePrev") then Response.Write "CHECKED"%> ID="Checkbox61">Relapse Prev</td>
								<td>  <input type=checkbox name="txtCDatLevel" value=1 <%if not objRS1.EOF then if objRS1("CDatLevel") then Response.Write "CHECKED"%> ID="Checkbox62">Treatmt at level rec</td>
						</tr>
						<tr>
								<td>  <input type=checkbox name="txtInptreat" value=1 <%if not objRS1.EOF then if objRS1("Inptreat") then Response.Write "CHECKED"%> ID="Checkbox63">Inpt Treatment</td>
								<td>  <input type=checkbox name="txtMaintCommRecovery" value=1 <%if not objRS1.EOF then if objRS1("MaintCommRecovery") then Response.Write "CHECKED"%> ID="Checkbox64">Maintain Comm. Recovery</td>
								<td>  <input type=checkbox name="txtMaintIOP" value=1 <%if not objRS1.EOF then if objRS1("MaintIOP") then Response.Write "CHECKED"%> ID="Checkbox65">Maintain IOP</td>
								<td>  <input type=checkbox name="txtMaintOCD" value=1 <%if not objRS1.EOF then if objRS1("MaintOCD") then Response.Write "CHECKED"%> ID="Checkbox66">Maintain Outpt CD</td>
								<td>  <input type=checkbox name="txtMaintPsych" value=1 <%if not objRS1.EOF then if objRS1("MaintPsych") then Response.Write "CHECKED"%> ID="Checkbox155">Maintain Psych Treat</td>
								
						</tr>
						<tr>    <td > <input type=checkbox name="txtMethadone" value=1 <%if not objRS1.EOF then if objRS1("Methadone") then Response.Write "CHECKED"%> ID="Checkbox67">Methadone</td>
								<td > <input type=checkbox name="txtMinNarcotic" value=1 <%if not objRS1.EOF then if objRS1("MinNarcotic") then Response.Write "CHECKED"%> ID="Checkbox156">Min. Narcotic</td>
                                <td > <input type=checkbox name="txtCommunityRecovery" value=1 <%if not objRS1.EOF then if objRS1("CommunityRecovery") then Response.Write "CHECKED"%> ID="Checkbox68">Comm. Recovery</td>
							<td > <input type=checkbox name="txtCarePlan" value=1 <%if not objRS1.EOF then if objRS1("CarePlan") then Response.Write "CHECKED"%> ID="Checkbox69">Care Plan</td>
							<td > <input type=checkbox name="txtAdvanceDirective" value=1 <%if not objRS1.EOF then if objRS1("AdvanceDirective") then Response.Write "CHECKED"%> ID="Checkbox70">Advanced Directive</td>
							</tr>
						<tr>
							<td > <input type=checkbox name="txtPsych" value=1 <%if not objRS1.EOF then if objRS1("Psych") then Response.Write "CHECKED"%> ID="Checkbox71">Psych Eval</td>
							<td > <input type=checkbox name="txtPsychTreat" value=1 <%if not objRS1.EOF then if objRS1("PsychTreat") then Response.Write "CHECKED"%> ID="Checkbox72">Psych Treat</td>
							<td>  <input type=checkbox name="txtReleaseInfo" value=1 <%if not objRS1.EOF then if objRS1("ReleaseInfo") then Response.Write "CHECKED"%> ID="Checkbox73">Release Info</td>
							<td > <input type=checkbox name="txtNoSmoking" value=1 <%if not objRS1.EOF then if objRS1("NoSmoking") then Response.Write "CHECKED"%> ID="Checkbox76">Stop Smoking</td>
							<td > <input type=checkbox name="txtContinueNoSmoking" value=1 <%if not objRS1.EOF then if objRS1("ContinueNoSmoking") then Response.Write "CHECKED"%> ID="Checkbox77">Maintain No Smoking</td>
							
						</tr>
						<tr><td > <input type=checkbox name="txtRecommNoSmoking" value=1 <%if not objRS1.EOF then if objRS1("RecommNoSmoking") then Response.Write "CHECKED"%> ID="Checkbox78">Recommand No Smoking</td>
							<td>  <input type=checkbox name="txtPain" value=1 <%if not objRS1.EOF then if objRS1("Pain") then Response.Write "CHECKED"%> ID="Checkbox91">Pain C/S</td>
							<td>  <input type=checkbox name="txtPainDone" value=1 <%if not objRS1.EOF then if objRS1("PainDone") then Response.Write "CHECKED"%> ID="Checkbox94">Pain C/S Rec</td>
							<td>  <input type=checkbox name="txtEstPain" value=1 <%if not objRS1.EOF then if objRS1("EstPain") then Response.Write "CHECKED"%> ID="Checkbox106">Est. Pain Care</td>
                            <td > <input type=checkbox name="txtSCA" value=1 <%if not objRS1.EOF then if objRS1("SCA") then Response.Write "CHECKED"%> ID="Checkbox120">Signed Contract. Agreemnt</td>
						    
						</tr>
						<tr>
	                        <td > <input type=checkbox name="txtSW" value=1 <%if not objRS1.EOF then if objRS1("SW") then Response.Write "CHECKED"%> ID="Checkbox153">SW F/U</td>
							<td>  <input type=checkbox name="txtToxScreen" value=1 <%if not objRS1.EOF then if objRS1("ToxScreen") then Response.Write "CHECKED"%> ID="Checkbox154">Tox Screen</td>
							<td></td>
							<td></td>
							<td></td>					
    					</tr>

						<tr><%If  not objRS1.EOF then %>
								<td colspan="5"> Consult with <input type=text name=txtConsult maxlength=50 size=30 value="<%=objRS1("Consult")%>" ID="Text12"> Department</td>
								<%Else%>
								<td colspan="5"> Consult with <input type=text name=txtConsult maxlength=50 size=30 ID="Text14"> Department</td>
								<%end If%>
						</tr>
						<tr><%If  not objRS1.EOF then %>
								<td colspan="5"> Consult with <input type=text name=txtConsult2 maxlength=50 size=30 value="<%=objRS1("Consult2")%>" ID="Text15"> Department</td>
								<%Else%>
								<td colspan="5"> Consult with <input type=text name=txtConsult2 maxlength=50 size=30 ID="Text16"> Department</td>
								<%end If%>
						</tr>
						<tr><%If  not objRS1.EOF then %>
								<td colspan="5"> Consult with <input type=text name=txtConsult3 maxlength=50 size=30 value="<%=objRS1("Consult3")%>" ID="Text18"> Department</td>
								<%Else%>
								<td colspan="5"> Consult with <input type=text name=txtConsult3 maxlength=50 size=30 ID="Text19"> Department</td>
								<%end If%>
						</tr>
						<tr><%If  not objRS1.EOF then %>
								<td colspan="5"><b>Bold title</b> <input type=text name=txtBullet1 maxlength=50 size=30 value="<%=objRS1("Bullet1")%>" ID="Text21"> <textarea rows=3 cols=38 name=txtBullet1Text ID="Textarea16"><%=objRS1("Bullet1Text")%></textarea></td>
								<%Else%>
								<td colspan="5"><b>Bold title</b> <input type=text name=txtBullet1 maxlength=50 size=30 ID="Text22"> <textarea rows=3 cols=38 name=txtBullet1Text ID="Textarea17"></textarea></td>
							<%end If%>
						</tr>
						<tr><%If  not objRS1.EOF then %>
								<td colspan="5"><b>Bold title</b> <input type=text name=txtBullet2 maxlength=50 size=30 value="<%=objRS1("Bullet2")%>" ID="Text23"> <textarea rows=3 cols=38 name=txtBullet2Text ID="Textarea18"><%=objRS1("Bullet2Text")%></textarea></td>
								<%Else%>
								<td colspan="5"><b>Bold title</b> <input type=text name=txtBullet2 maxlength=50 size=30 ID="Text24"> <textarea rows=3 cols=38 name=txtBullet2Text ID="Textarea19"></textarea></td>
							<%end If%>
						</tr>
						<tr><%If  not objRS1.EOF then %>
								<td colspan="5"><b>Bold title</b> <input type=text name=txtBullet3 maxlength=50 size=30 value="<%=objRS1("Bullet3")%>" ID="Text25"> <textarea rows=3 cols=38 name=txtBullet3Text ID="Textarea20"><%=objRS1("Bullet3Text")%></textarea></td>
								<%Else%>
								<td colspan="5"><b>Bold title</b> <input type=text name=txtBullet3 maxlength=50 size=30 ID="Text26"> <textarea rows=3 cols=38 name=txtBullet3Text ID="Textarea21"></textarea></td>
							<%end If%>
						</tr>
						<tr><td colspan="5">Other items pending:<textarea rows=4 cols=55 name=txtItemsPending ID="Textarea22"><%=objRS("ItemsPending")%></textarea></td>
						</tr>
						</table>

						<hr>
					<%objRS1.Close
					Set objRS1 = Nothing%>


						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table12">
						<tr>
								<td colspan="3" bgcolor="#dbdbdb"><font face="Arial Black">IF DENIED</font></td>

						</tr>

			<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td bgcolor="#dbdbdb"><font face="Arial Black">Conference Date</font></td>
								<td><input type=text name=txtCommittee onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS("Committee")%> ID="Text1"></td>
								<td bgcolor="#dbdbdb"><font face="Arial Black">Decision</font></td>
								<td colspan="2"><Select name=txtDecision  onclick="display_reason(this.value);" onchange="display_reason(this.value);" >
											<Option value='' <% If objRS("Decision")="" Then Response.Write "Selected"%>>
											<Option value='Approved' <% If objRS("Decision")="Approved" Then Response.Write "Selected"%>>Approved
											<Option value='Approved Pending' <% If objRS("Decision")="Approved Pending" Then Response.Write "Selected"%>>Approved Pending
											<Option value='Approved Pending-Team Visit' <% If objRS("Decision")="Approved Pending-Team Visit" Then Response.Write "Selected"%>>Approved Pending-Team Visit
											<Option value='Approved Pending-Surgeon Talk' <% If objRS("Decision")="Approved Pending-Surgeon Talk" Then Response.Write "Selected"%>>Approved Pending-Surgeon Talk
											<Option value='Deferred' <% If objRS("Decision")="Deferred" Then Response.Write "Selected"%>>Deferred
											<Option value='Denied' <% If objRS("Decision")="Denied" Then Response.Write "Selected"%>>Denied
											<Option value='Surgeon Evaluation' <% If objRS("Decision")="Surgeon Evaluation" Then Response.Write "Selected"%>>Surgeon Evaluation
											<Option value='Status Changed' <% If objRS("Decision")="Status Changed" Then Response.Write "Selected"%>>Status Changed
											<Option value='Status Unchanged' <% If objRS("Decision")="Status Unchanged" Then Response.Write "Selected"%>>Status Unchanged
											</Select>


						<%If objRS("Organ")="Pancreas" Then%>
							For <Select name=txtOrganSubType ID="Select3">
											<Option <% If objRS("OrganSubType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("OrganSubType")="Preuremic" Then Response.Write "Selected"%>>Preuremic
											<Option <% If objRS("OrganSubType")="PAK" Then Response.Write "Selected"%>>PAK
											</Select>

						<%End If%>

						<%If objRS("Organ")="Kidney&Pancreas" Then%>
							For <Select name=txtOrganSubType ID="Select5">
											<Option <% If objRS("OrganSubType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("OrganSubType")="Cadaveric" Then Response.Write "Selected"%>>Cadaveric
											<Option <% If objRS("OrganSubType")="CAD P/LRD K" Then Response.Write "Selected"%>>CAD P/LRD K
											</Select>


						<%End If%>
								</td>
						</tr>
						<tr></tr>
						<tr><td colspan="5"> <input type=checkbox name="txtKPFollowupLetter" value=1 <%if objRS("KPFollowupLetter") then Response.Write "CHECKED"%> ID="Checkbox28">Review/Follow up Letter</td></tr>

						<tr></tr>
						<tr>
								<td bgcolor="#dbdbdb">Comments <br /><i>(will post in Communications)</i>:</td>
								<%if Len(objRS("CommComments"))>0 then%>
								<td colspan="4"><%=objRS("CommComments")%><br></td>
								<%else%>
								<td colspan="4"><textarea rows=3 cols=50 name=txtCommComments ID="Textarea1"><%=objRS("CommComments")%></textarea><br></td>
								<%end If%>
						</tr>
						
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table15">
						<tr></tr>
						<tr>
								<td width="20%" bgcolor="#dbdbdb">Attendings</td>
								<td width="20%" bgcolor="#dbdbdb">Attendings</td>
								<td width="20%" bgcolor="#dbdbdb">Tx Coordinators</td>
								<td width="20%" bgcolor="#dbdbdb">Social Workers</td>
								<td width="17%" bgcolor="#dbdbdb">Dieticians</td>
								<td width="20%" bgcolor="#dbdbdb">Other Tx Team</td>
								<td width="23%" bgcolor="#dbdbdb">Other</td>
						</tr>

						<%Set objRSMD =  Server.CreateObject("ADODB.Recordset")
							objRSMD.Open "Select * from Employees where  Job='MD' Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSSW =  Server.CreateObject("ADODB.Recordset")
						    objRSSW.Open "Select * from Employees where  Job='SW' Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSDiet =  Server.CreateObject("ADODB.Recordset")
						    objRSDiet.Open "Select * from Employees where  Job='Dietician' Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSTx =  Server.CreateObject("ADODB.Recordset")
						    objRSTx.Open "Select * from Employees where Job='Nurse'  Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSOtherTx =  Server.CreateObject("ADODB.Recordset")
						    objRSOtherTx.Open "Select * from Employees where EmployeeID in ('357','194','252','165','348', '333','347','374','249','378','550','520','568')  Order by  EmployLName, EmployFName", Oconn, 1, 3
									%>
						<tr>
							<td >
							<select name=txtMD1>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD1ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							
							<td >
							<select name=txtMD5>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD5ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							
							<td >
							<select name=txtTxCoord1>
							<option></option>
							<%
							'Loop through the recordset adding each TxCoord to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord1ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtSW1>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW1ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtDiet1>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet1ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtTxTeam1>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS("TxTeam1ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							%>
							</select>
							</td>
                            <td><input type=text name=txtOtherMD1 maxlength=50 size=20 value="<%=objRS("OtherMD1")%>"></td>
							
						</tr>
						<tr>
							<td >
							<select name=txtMD2>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD2ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							
							<td >
							<select name=txtMD6>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD6ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							
							<td >
							<select name=txtTxCoord2>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord2ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtSW2>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW2ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							%>
							</select>
							</td>

							<td >
							<select name=txtDiet2>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet2ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							%>
							</select>
							</td>

							
                            <td >
							<select name=txtTxTeam2>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS("TxTeam2ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD2 maxlength=50 size=20 value="<%=objRS("OtherMD2")%>"></td>
							
						</tr>
						<tr>
							<td >
							<select name=txtMD3>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD3ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtMD7>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD7ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							
							<td >
							<select name=txtTxCoord3>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord3ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtSW3>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW3ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtDiet3>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet3ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							%>
							</select>
							</td>

							
                            <td >
							<select name=txtTxTeam3>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS("TxTeam3ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD3 maxlength=50 size=20 value="<%=objRS("OtherMD3")%>"></td>
						</tr>

						<tr>
							<td >
							<select name=txtMD4>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD4ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop

							objRSMD.MoveFirst

							%>
							</select>
							</td>
							
							<td >
							<select name=txtMD8>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD8ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							'Close and dereference database objects
							objRSMD.Close
							Set objRSMD = Nothing


							%>
							</select>
							</td>
							
							<td >
							<select name=txtTxCoord4>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord4ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop

							'Close and dereference database objects
							objRSTx.Close
							Set objRSTx = Nothing

							%>
							</select>
							</td>
							<td >
							<select name=txtSW4>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW4ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop

							'Close and dereference database objects
							objRSSW.Close
							Set objRSSW = Nothing

							%>
							</select>
							</td>
							<td >
							<select name=txtDiet4>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet4ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop

							'Close and dereference database objects
							objRSDiet.Close
							Set objRSDiet = Nothing

							%>
							</select>
							</td>

							
                            <td >
							<select name=txtTxTeam4>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS("TxTeam4ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							'Close and dereference database objects
							objRSOtherTx.Close
							Set objRSOtherTx = Nothing


							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD4 maxlength=50 size=20 value="<%=objRS("OtherMD4")%>"></td>
						</tr>

						</table>
						<hr>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table9">
						<tr>
								<td colspan="3" bgcolor="#dbdbdb"><font face="Arial Black">LIST OF ITEMS PENDING</font></td>

						</tr>
						<tr>
						<td> <input type=checkbox name="txtPendingConsents" value=1 <%if objRS("PendingConsents") then Response.Write "CHECKED"%> >will be listed when consents signed</td>
						<td> <input type=checkbox name="txtPendingFinClearance" value=1 <%if objRS("PendingFinClearance") then Response.Write "CHECKED"%> >will be listed when financial clearance</td>
						<td> <input type=checkbox name="txtPendingSecondABO" value=1 <%if objRS("PendingSecondABO") then Response.Write "CHECKED"%> >will be listed when second ABO</td></tr>
						<tr><td colspan="3">Will be listed when your: <input type=text name=txtPendingOther maxlength=500 size=50 value="<%=objRS("PendingOther")%>">has been obtained</td></tr>
						<tr><td colspan="3">Other item pendings:<textarea rows=4 cols=55 name=txtItemsPending ID="Textarea8"><%=objRS("ItemsPending")%></textarea></td>
						</tr>
						</table>

						<hr>




						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr>
								<td colspan="3" bgcolor="#dbdbdb"><font face="Arial Black">IF DENIED</font></td>

						</tr>
				<%If objRS("Organ")="Liver" or objRS("Organ")="Intestine" Then%>
				        <tr>
								<td colspan="2"><Select name=txtDenyOption >
											<Option  <% If objRS("DenyOption")="" Then Response.Write "Selected"%>>
											<Option  <% If objRS("DenyOption")="Can be re-referred if issues resolved" Then Response.Write "Selected"%>>Can be re-referred if issues resolved
											<Option  <% If objRS("DenyOption")="Cannot be re-referred" Then Response.Write "Selected"%>>Cannot be re-referred
											<Option  <% If objRS("DenyOption")="Can send records to other tx program" Then Response.Write "Selected"%>>Can send records to other tx program
											</Select></td>

								<td>Deferred For <input type=text name=txtDeferredDays maxlength=50 size=3 value="<%=objRS("DeferredDays")%>" > days</td>


						</tr>		
				
				<%else %>
				        <%if len(objRS("OtherReason"))>0 then %>
				        <tr>
								<td colspan="2"><Select name=txtDenyOption >
											<Option  <% If objRS("DenyOption")="" Then Response.Write "Selected"%>>
											<Option  <% If objRS("DenyOption")="Can be re-referred if issues resolved" Then Response.Write "Selected"%>>Can be re-referred if issues resolved
											<Option  <% If objRS("DenyOption")="Cannot be re-referred" Then Response.Write "Selected"%>>Cannot be re-referred
											<Option  <% If objRS("DenyOption")="Can send records to other tx program" Then Response.Write "Selected"%>>Can send records to other tx program
											</Select></td>

								<td>Deferred For <input type=text name=txtDeferredDays maxlength=50 size=3 value="<%=objRS("DeferredDays")%>" > days</td>


						</tr>	
				        
				        <%else %>
						<tr>
								<td colspan="2"><Select name=txtDenyOption >
											<Option value='' <% If objRS("DenyOption")="" Then Response.Write "Selected"%>>
											<Option value='Can be re-referred if issues resolved' <% If objRS("DenyOption")="Can be re-referred if issues resolved" Then Response.Write "Selected"%>>Can be re-referred if issues resolved
											<Option value='Cannot be re-referred'  <% If objRS("DenyOption")="Cannot be re-referred" Then Response.Write "Selected"%>>Cannot be re-referred
											<Option value='Can send records to other tx program'  <% If objRS("DenyOption")="Can send records to other tx program" Then Response.Write "Selected"%>>Can send records to other tx program
											</Select></td>

								<td>Deferred For <input type=text name=txtDeferredDays maxlength=50 size=3 value="<%=objRS("DeferredDays")%>" > days</td>
						</tr>
						<%end if %>
				<%end if %>		
			<%end If%>

						<tr>
								<td bgcolor="#dbdbdb"  >Reason(s):</td>
								<td colspan="2"></td>
						</tr>
						<tr>
								<td width="35%" ><input type=checkbox name="txtReasonCancer" value=1 <%if objRS("ReasonCancer") then Response.Write "CHECKED"%> ID="Checkbox1">Cancer</td>
								<td width="35%"><input type=checkbox name="txtReasonDrug" value=1 <%if objRS("ReasonDrug") then Response.Write "CHECKED"%> ID="Checkbox2">Illicit drug</td>
								<td width="30%"><input type=checkbox name="txtReasonWeight" value=1 <%if objRS("ReasonWeight") then Response.Write "CHECKED"%> ID="Checkbox3">Overweight</td>
						</tr>
						<tr>
								<td > <input type=checkbox name="txtReasonCardiac" value=1 <%if objRS("ReasonCardiac") then Response.Write "CHECKED"%> ID="Checkbox4">Cardiac</td>
								<td><input type=checkbox name="txtReasonMedical" value=1 <%if objRS("ReasonMedical") then Response.Write "CHECKED"%> ID="Checkbox5">Medical</td>
								<td > <input type=checkbox name="txtReasonPsychia" value=1 <%if objRS("ReasonPsychia") then Response.Write "CHECKED"%> ID="Checkbox6">Psychiatric</td>
						</tr>
						<tr>
								<td ><input type=checkbox name="txtReasonETOH" value=1 <%if objRS("ReasonETOH") then Response.Write "CHECKED"%> ID="Checkbox7">ETOH</td>
								<td><input type=checkbox name="txtReasonTooEarly" value=1 <%if objRS("ReasonTooEarly") then Response.Write "CHECKED"%> ID="Checkbox8">Medically too early</td>
								<td><input type=checkbox name="txtReasonNutrition" value=1 <%if objRS("ReasonNutrition") then Response.Write "CHECKED"%> ID="Checkbox9">Nutritional high risk</td>
								</tr>
						<tr>
								<td ><input type=checkbox name="txtReasonFin" value=1 <%if objRS("ReasonFin") then Response.Write "CHECKED"%> ID="Checkbox10">Financial</td>
								<td><input type=checkbox name="txtReasonMedInd" value=1 <%if objRS("ReasonMedInd") then Response.Write "CHECKED"%> ID="Checkbox11">No medical indications</td>
								<td ><input type=checkbox name="txtReasonPulmonary" value=1 <%if objRS("ReasonPulmonary") then Response.Write "CHECKED"%> ID="Checkbox12">Pulmonary</td>
						</tr>
						<tr>
								<td ><input type=checkbox name="txtReasonHCC" value=1 <%if objRS("ReasonHCC") then Response.Write "CHECKED"%> ID="Checkbox13">HCC</td>
								<td><input type=checkbox name="txtReasonNonCompl" value=1 <%if objRS("ReasonNonCompl") then Response.Write "CHECKED"%> ID="Checkbox14">Noncompliance</td>
								<td ><input type=checkbox name="txtReasonSmoking" value=1 <%if objRS("ReasonSmoking") then Response.Write "CHECKED"%> ID="Checkbox15">Smoking</td>
						</tr>
						<tr>
								<td ><input type=checkbox name="txtReasonHomeSupport" value=1 <%if objRS("ReasonHomeSupport") then Response.Write "CHECKED"%> ID="Checkbox16">Home support</td>
								<td ><input type=checkbox name="txtReasonNS" value=1 <%if objRS("ReasonNS") then Response.Write "CHECKED"%> ID="Checkbox18">Not stated</td>
								<td></td>
						</tr>
						<tr>
								<td bgcolor="#dbdbdb">Other reason:</td>
								<td colspan="2"><textarea id="reasontext" rows=3 cols=50 name="txtOtherReason" ID="Textarea3"><%=objRS("OtherReason")%></textarea></td>
						</tr>


						</table>

					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							Letter sent on
							<%If Len(objRS("LetterSentDate"))>0 then%>
							<%=objRS("LetterSentDate")&" by "&objRS("LetterSentDateBy")%>
							<%else%>
							<input type=text name=txtLetterSentDate onBlur="validate_date(this,'Sent Date')" maxlength=10  size=9 value="<%=objRS("LetterSentDate")%>">
							<%end If%>
							<%If objRS("Organ")="Liver" then%>
							<%If objRS("ProviderCommunication") then%>
							<br />and mailed records to provider
							<%else %>
							<br /><input type=checkbox name="txtProviderCommunication" value=1 <%if objRS("ProviderCommunication") then Response.Write "CHECKED"%> ID="Checkbox160">Mail records to provider
							<%end if %>		
							<%end if %>
							</td>
									</form>
									<td><form target="report"  action="../reports/LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form2">
					<input type=submit name=btnSubmit value="Preview Letter to Patient" ID="Submit1"></form></td>

						</tr>
						<%if objRS("Organ")="Liver" or objRS("Organ")="Intestine"  then %>
						     <%If objRS2("PatientType")="Donor" then%>
						    <tr><td></td>
							<td><form target="report" action="faxForLiverChildrenDonor.asp?Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form9">
								<input type=submit name=btnSubmit value="Fax Children's Living Donor" ></form></td>

						    </tr>
						    <%else %>
						 <tr>
						    <td></td>
						    <td><form target="report"  action="../reports/LetterSWSaraForm.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form4">
						    <input type=submit name=btnSubmit value="Recovery Support Group Form (Sara)" ID="Submit3"></form>
						    <form target="report"  action="../reports/LetterSWStaceyForm.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form5">
						    <input type=submit name=btnSubmit value="Recovery Support Group Form (Stacey)" ID="Submit4"></form></td>
						</tr>
						   <%end if %>
						<%else %>
						<tr>
						    <td></td>
						    <td><form target="report"  action="../reports/LetterChemicalDependency.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form6">
					<input type=submit name=btnSubmit value="Chemical Dependency Letter" ID="Submit5"></form></td>
						</tr>
						<tr>
						    <td></td>
						    <td><form target="report"  action="../reports/LetterKPLabs.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form7">
					<input type=submit name=btnSubmit value="Labs to Referring Provider" ID="Submit6"></form></td>
						</tr>
						<tr>
						    <td></td>
						    <td><form target="report"  action="../reports/LetterCoverFaxHLA.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form8">
					<input type=submit name=btnSubmit value="HLA Discarding Fax" ID="Submit7"></form></td>
						</tr>
						<%end if %>
					</table>

				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step2: Display the outcome data of a selected donor from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" Then

				If Request.Form("Action") = "Update" Then

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qCommittee"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDConf"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Conf")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

			If Len(Request.Form("txtUNOSID"))>0 then

					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select * from KDonorProc Where PatientID =" & Request.QueryString("ID")&" ", oConn,1,3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into KDonorProc (PatientID) Values (" &CStr(Request.QueryString("ID")) & ")"

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
					End If
					oRS1.Close
					Set oRS1 = Nothing

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE KDonorProc SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", UNOSID = '" &Cstr(Request.Form("txtUNOSID")) & "' "

					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "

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


			End IF




					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing



					'Set required variables
					adCmdText = 1
					
					
					'Start building the SQL string to insert regulation of selection committee letter
					If Len(Request.Form("txtLetterSentDate"))>0 Then
					     strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType,Comment, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Selection Committee letter','" &CStr(Request.Form("txtDecision"))& " on "&CStr(Request.Form("txtCommittee"))& "','" &CStr(Request.Form("txtLetterSentDate"))& "', '"& Cstr(UserRS("UserName"))&"'  "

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
					strSQL = "UPDATE CommitteeConf SET "

					'Add the value to the SQL string
					strSQL = strSQL & "WLastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtCommittee"))=0 Then
						strSQL = strSQL & ", Committee = Null"
					Else
						strSQL = strSQL & ", Committee = '"
						strSQL = strSQL & Cstr(Request.Form("txtCommittee")) & "'"
					End If

					If Len(Request.Form("txtLetterSentDate"))>0 Then
						strSQL = strSQL & ", LetterSentDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtLetterSentDate")) & "'"
						strSQL = strSQL & ", LetterSentDateBy = '"
						strSQL = strSQL & Cstr(userRS("userName")) & "'"
					End If

					strSQL = strSQL & ", Decision = '"& Cstr(newstr(Request.Form("txtDecision"))) & "'"
					strSQL = strSQL & ", CommComments = '"& Cstr(newstr(Request.Form("txtCommComments"))) & "'"
					If Len(Request.Form("txtMD1"))=0 Then
						strSQL = strSQL & ", MD1ID = Null"
					Else
						strSQL = strSQL & ", MD1ID = " &Cstr(Request.Form("txtMD1")) & " "
					End If
					If Len(Request.Form("txtMD2"))=0 Then
						strSQL = strSQL & ", MD2ID = Null"
					Else
						strSQL = strSQL & ", MD2ID = " &Cstr(Request.Form("txtMD2")) & " "
					End If
					If Len(Request.Form("txtMD3"))=0 Then
						strSQL = strSQL & ", MD3ID = Null"
					Else
						strSQL = strSQL & ", MD3ID = " &Cstr(Request.Form("txtMD3")) & " "
					End If
					If Len(Request.Form("txtMD4"))=0 Then
						strSQL = strSQL & ", MD4ID = Null"
					Else
						strSQL = strSQL & ", MD4ID = " &Cstr(Request.Form("txtMD4")) & " "
					End If
					strSQL = strSQL & ", OtherMD1 = '"& Cstr(Request.Form("txtOtherMD1")) & "'"
					strSQL = strSQL & ", OtherMD2 = '"& Cstr(Request.Form("txtOtherMD2")) & "'"
					strSQL = strSQL & ", OtherMD3 = '"& Cstr(Request.Form("txtOtherMD3")) & "'"
					strSQL = strSQL & ", OtherMD4 = '"& Cstr(Request.Form("txtOtherMD4")) & "'"
					If Len(Request.Form("txtSW1"))=0 Then
						strSQL = strSQL & ", SW1ID = Null"
					Else
						strSQL = strSQL & ", SW1ID = " &Cstr(Request.Form("txtSW1")) & " "
					End If
					If Len(Request.Form("txtSW2"))=0 Then
						strSQL = strSQL & ", SW2ID = Null"
					Else
						strSQL = strSQL & ", SW2ID = " &Cstr(Request.Form("txtSW2")) & " "
					End If
					If Len(Request.Form("txtSW3"))=0 Then
						strSQL = strSQL & ", SW3ID = Null"
					Else
						strSQL = strSQL & ", SW3ID = " &Cstr(Request.Form("txtSW3")) & " "
					End If
					If Len(Request.Form("txtSW4"))=0 Then
						strSQL = strSQL & ", SW4ID = Null"
					Else
						strSQL = strSQL & ", SW4ID = " &Cstr(Request.Form("txtSW4")) & " "
					End If
					If Len(Request.Form("txtDiet1"))=0 Then
						strSQL = strSQL & ", Diet1ID = Null"
					Else
						strSQL = strSQL & ", Diet1ID = " &Cstr(Request.Form("txtDiet1")) & " "
					End If
					If Len(Request.Form("txtDiet2"))=0 Then
						strSQL = strSQL & ", Diet2ID = Null"
					Else
						strSQL = strSQL & ", Diet2ID = " &Cstr(Request.Form("txtDiet2")) & " "
					End If
					If Len(Request.Form("txtDiet3"))=0 Then
						strSQL = strSQL & ", Diet3ID = Null"
					Else
						strSQL = strSQL & ", Diet3ID = " &Cstr(Request.Form("txtDiet3")) & " "
					End If
					If Len(Request.Form("txtDiet4"))=0 Then
						strSQL = strSQL & ", Diet4ID = Null"
					Else
						strSQL = strSQL & ", Diet4ID = " &Cstr(Request.Form("txtDiet4")) & " "
					End If
					If Len(Request.Form("txtTxCoord1"))=0 Then
						strSQL = strSQL & ", TxCoord1ID = Null"
					Else
						strSQL = strSQL & ", TxCoord1ID = " &Cstr(Request.Form("txtTxCoord1")) & " "
					End If
					If Len(Request.Form("txtTxCoord2"))=0 Then
						strSQL = strSQL & ", TxCoord2ID = Null"
					Else
						strSQL = strSQL & ", TxCoord2ID = " &Cstr(Request.Form("txtTxCoord2")) & " "
					End If
					If Len(Request.Form("txtTxCoord3"))=0 Then
						strSQL = strSQL & ", TxCoord3ID = Null"
					Else
						strSQL = strSQL & ", TxCoord3ID = " &Cstr(Request.Form("txtTxCoord3")) & " "
					End If
					If Len(Request.Form("txtTxCoord4"))=0 Then
						strSQL = strSQL & ", TxCoord4ID = Null"
					Else
						strSQL = strSQL & ", TxCoord4ID = " &Cstr(Request.Form("txtTxCoord4")) & " "
					End If
					If Len(Request.Form("txtTxTeam1"))=0 Then
						strSQL = strSQL & ", TxTeam1ID = Null"
					Else
						strSQL = strSQL & ", TxTeam1ID = " &Cstr(Request.Form("txtTxTeam1")) & " "
					End If
					If Len(Request.Form("txtTxTeam2"))=0 Then
						strSQL = strSQL & ", TxTeam2ID = Null"
					Else
						strSQL = strSQL & ", TxTeam2ID = " &Cstr(Request.Form("txtTxTeam2")) & " "
					End If
					If Len(Request.Form("txtTxTeam3"))=0 Then
						strSQL = strSQL & ", TxTeam3ID = Null"
					Else
						strSQL = strSQL & ", TxTeam3ID = " &Cstr(Request.Form("txtTxTeam3")) & " "
					End If
					If Len(Request.Form("txtTxTeam4"))=0 Then
						strSQL = strSQL & ", TxTeam4ID = Null"
					Else
						strSQL = strSQL & ", TxTeam4ID = " &Cstr(Request.Form("txtTxTeam4")) & " "
					End If

					strSQL = strSQL & ", ItemsPending = '"& Cstr(newstr(Request.Form("txtItemsPending"))) & "'"

                    strSQL = strSQL & ", TentativeSurgery = '"& Cstr(newstr(Request.Form("txtTentativeSurgery"))) & "'"

					strSQL = strSQL & ", OtherReason = '" &Cstr(newstr(Request.Form("txtOtherReason"))) & "'"
					If Request.Form("txtReasonMedical") = 1 Then
					strSQL = strSQL & ", ReasonMedical = 1 "
					Else
					strSQL = strSQL & ", ReasonMedical = 0 "
					End If
					If Request.Form("txtReasonAge") = 1 Then
					strSQL = strSQL & ", ReasonAge = 1 "
					Else
					strSQL = strSQL & ", ReasonAge = 0 "
					End If
					If Request.Form("txtReasonHTN") = 1 Then
					strSQL = strSQL & ", ReasonHTN = 1 "
					Else
					strSQL = strSQL & ", ReasonHTN = 0 "
					End If
					If Request.Form("txtReasonLabs") = 1 Then
					strSQL = strSQL & ", ReasonLabs = 1 "
					Else
					strSQL = strSQL & ", ReasonLabs = 0 "
					End If
					If Request.Form("txtReasonABO") = 1 Then
					strSQL = strSQL & ", ReasonABO = 1 "
					Else
					strSQL = strSQL & ", ReasonABO = 0 "
					End If
					If Request.Form("txtReasonXMatch") = 1 Then
					strSQL = strSQL & ", ReasonXMatch = 1 "
					Else
					strSQL = strSQL & ", ReasonXMatch = 0 "
					End If
					If Request.Form("txtReasonPsychSo") = 1 Then
					strSQL = strSQL & ", ReasonPsychSo = 1 "
					Else
					strSQL = strSQL & ", ReasonPsychSo = 0 "
					End If
					If Request.Form("txtReasonWeight") = 1 Then
					strSQL = strSQL & ", ReasonWeight = 1 "
					Else
					strSQL = strSQL & ", ReasonWeight = 0 "
					End If
					If Request.Form("txtReasonFin") = 1 Then
					strSQL = strSQL & ", ReasonFin = 1 "
					Else
					strSQL = strSQL & ", ReasonFin = 0 "
					End If
					If Request.Form("txtReasonSmoking") = 1 Then
					strSQL = strSQL & ", ReasonSmoking = 1 "
					Else
					strSQL = strSQL & ", ReasonSmoking = 0 "
					End If
					If Request.Form("txtReasonRecUndecided") = 1 Then
					strSQL = strSQL & ", ReasonRecUndecided = 1 "
					Else
					strSQL = strSQL & ", ReasonRecUndecided = 0 "
					End If
					If Request.Form("txtReasonNS") = 1 Then
					strSQL = strSQL & ", ReasonNS = 1 "
					Else
					strSQL = strSQL & ", ReasonNS = 0 "
					End If


					'Set the Where clause
					strSQL = strSQL & " Where (ConfID =" & Request.QueryString("Conf")&") "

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



					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					strSQL = strSQL & "PatientStatus = '" &Cstr(Request.Form("txtPatientStatus")) & "'"
					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "


					'Create the command object
					Set objCmd4 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = strSQL
					objCmd4.CommandType = adCmdText

					'Execute the command
					objCmd4.Execute

					'Close and dereference database objects
					Set objCmd4 = Nothing

					'Update or add CommitteeConfPendings

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from max_adm.CommitteeConfPendings where (ConfID =" & Request.QueryString("Conf")&")", oConn, 1, 3

					if objRS1.EOF then

					'Start building the SQL string
						strInsert = "Insert into max_adm.CommitteeConfPendings (ConfID) Values (" &CStr(Request.QueryString("Conf"))&" )"

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = oConn
						objCmd4.CommandText = strInsert
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute
						'Close and dereference database objects
						Set objCmd4 = Nothing
					End IF

					objRS1.Close
					Set objRS1 = Nothing


				End If


' *******************************************************************************************************
' * Step1: Update Referral status in Workup table of each referral for the patient
' *******************************************************************************************************

				Set objCmd = Server.CreateObject("ADODB.command")
				Set objParm = Server.CreateObject("ADODB.Parameter")
				Set objRS = Server.CreateObject("ADODB.recordset")

				Set objCmd.ActiveConnection = oConn
				objCmd.CommandText = "qUpdateStatus"
				objCmd.CommandType = adCmdStoredProc

				objParm.Name = "ID"
				objParm.Type = adInteger
				objParm.Direction = adParamInput
				objParm.Value = Request.QueryString("ID")
				objCmd.Parameters.Append objParm

				Set objRS = objCmd.Execute

				adCmdText = 1

				strSQL1 = "Select * from qTransplantDonor Where LDonorPatientID =" & Request.QueryString ("ID") &" or  KDonorPatientID =" & Request.QueryString ("ID") &""
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
				objRS1.Open strSQL1, Oconn, 1, 3

				Do While not objRS.EOF
					strSQL3 = "Select * from qWUWaitlist Where ReferralID =" & objRS("ReferralID") &" order by StartDate desc"
				Set objRS3 = Server.CreateObject("ADODB.Recordset")
				objRS3.Open strSQL3, Oconn, 1, 3

			' *******************************************************************************************************
			' *  Update transplant table with a failure date if the event graft loss occured
			' *******************************************************************************************************


					If not Len(objRS("DeathDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Died'"
					ElseIf 	objRS("Decision")="Denied" or not Len(objRS("Transferred"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Inactive'"
					ElseIf 	not Len(objRS("Failure"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Graft Failure'"
					ElseIf not Len(objRS("TxDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Transplanted'"
					ElseIf (not objRS1.EOF and objRS("Organ")="Liver") or (not objRS1.EOF and objRS("Organ")="Kidney") Then
						strSQL = "UPDATE Workup SET Status = 'Donated'"
					ElseIf not objRS3.EOF and not Len(objRS3("StopDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'In Workup'"
					ElseIf not objRS3.EOF and not Len(objRS3("StartDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Activated'"
					Else
						strSQL = "UPDATE Workup SET Status = 'In Workup'"
					End If

					'Set the Where clause
					strSQL = strSQL & " Where ReferralID =" & objRS("ReferralID") &" "
					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strSQL
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

				objRS3.Close
				Set objRS3 = Nothing


				objRS.MoveNext
				Loop
				objRS1.Close
				Set objRS1 = Nothing

				objRS.Close
				Set objRS = Nothing
				Set objParm = Nothing
				Set objCmd = Nothing


' *******************************************************************************************************
' * Step2: Display the Tx Committee list of a selected patient from scrollbar
' *******************************************************************************************************

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qCommittee"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "IDConf"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Conf")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute
					%>

					
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr><td bgcolor="#dbdbdb" width="20%">
						    <form action="committee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
						    <font face="Arial Black">Patient Status</font></td>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select distinct * from PatientDonorStatus order by statusOrder", Oconn, 1, 3
								%>
							<td ><Select name=txtPatientStatus ID="Select4">
							<option></option>
							<%
							'Loop through the recordset adding each status to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("Status")%>" <% If objRS("PatientStatus")=objRS4("Status") Then Response.Write "Selected"%> >
							<%=objRS4("Status")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							</td>

						</tr>

					</Table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr>
								<td bgcolor="#dbdbdb"><font face="Arial Black">Conference Date</font></td>
								<td><input type=text name=txtCommittee onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS("Committee")%> ID="Text2"></td>
								<td bgcolor="#dbdbdb"><font face="Arial Black">Decision</font></td>
								<td colspan="2"><Select name=txtDecision ID="Select6">
											<Option <% If objRS("Decision")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Decision")="Approved" Then Response.Write "Selected"%>>Approved
											<Option <% If objRS("Decision")="Approved Pending" Then Response.Write "Selected"%>>Approved Pending
											<Option <% If objRS("Decision")="Deferred" Then Response.Write "Selected"%>>Deferred
											<Option <% If objRS("Decision")="Denied" Then Response.Write "Selected"%>>Denied
											</Select>
									<br />Tentative Surgery:<input type=text name="txtTentativeSurgery" maxlength=50 size=20 value="<%=objRS("TentativeSurgery")%>">	
									<br>UNOS Donor ID#:<input type=text name=txtUNOSID maxlength=50 size=10 value="<%=objRS("UNOSID")%>">

							</td>
						</tr>
						<tr></tr>
						<tr>
								<td bgcolor="#dbdbdb">Comments:</td>
								<td colspan="4"><textarea rows=3 cols=50 name=txtCommComments ID="Textarea2"><%=objRS("CommComments")%></textarea></td>
						</tr>
						<tr></tr>
						<tr>
								<td width="20%" bgcolor="#dbdbdb">Attendings</td>
								<td width="23%" bgcolor="#dbdbdb">Other Attendings</td>
								<td width="20%" bgcolor="#dbdbdb">Social Workers</td>
								<td width="17%" bgcolor="#dbdbdb">Dieticians</td>
								<td width="20%" bgcolor="#dbdbdb">Tx Coordinators</td>
								<td width="20%" bgcolor="#dbdbdb">Other Tx Team</td>
						</tr>


						<%Set objRSMD =  Server.CreateObject("ADODB.Recordset")
							objRSMD.Open "Select * from Employees where  Job='MD' Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSSW =  Server.CreateObject("ADODB.Recordset")
						    objRSSW.Open "Select * from Employees where  Job='SW' Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSDiet =  Server.CreateObject("ADODB.Recordset")
						    objRSDiet.Open "Select * from Employees where  Job='Dietician' Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSTx =  Server.CreateObject("ADODB.Recordset")
						    objRSTx.Open "Select * from Employees where Job='Nurse'  Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSOtherTx =  Server.CreateObject("ADODB.Recordset")
						    objRSOtherTx.Open "Select * from Employees where EmployeeID in ('357','194','252','165','348', '333','347','374','249','550','520')  Order by  EmployLName, EmployFName", Oconn, 1, 3
										
									%>
						<tr>
							<td >
							<select name=txtMD1>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD1ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD1 maxlength=50 size=20 value="<%=objRS("OtherMD1")%>"></td>
							<td >
							<select name=txtSW1>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW1ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtDiet1>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet1ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtTxCoord1>
							<option></option>
							<%
							'Loop through the recordset adding each TxCoord to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord1ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtTxTeam1>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS("TxTeam1ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							%>
							</select>
							</td>

						</tr>
						<tr>
							<td >
							<select name=txtMD2>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD2ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD2 maxlength=50 size=20 value="<%=objRS("OtherMD2")%>"></td>
							<td >
							<select name=txtSW2>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW2ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							%>
							</select>
							</td>

							<td >
							<select name=txtDiet2>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet2ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							%>
							</select>
							</td>

							<td >
							<select name=txtTxCoord2>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord2ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							%>
							</select>
							</td>
                            <td >
							<select name=txtTxTeam2>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS("TxTeam2ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							%>
							</select>
							</td>
						</tr>
						<tr>
							<td >
							<select name=txtMD3>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD3ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD3 maxlength=50 size=20 value="<%=objRS("OtherMD3")%>"></td>
							<td >
							<select name=txtSW3>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW3ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtDiet3>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet3ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							%>
							</select>
							</td>

							<td >
							<select name=txtTxCoord3>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord3ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							%>
							</select>
							</td>
							 <td >
							<select name=txtTxTeam3>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS("TxTeam3ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							%>
							</select>
							</td>

						</tr>

						<tr>
							<td >
							<select name=txtMD4>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD4ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop

							'Close and dereference database objects
							objRSMD.Close
							Set objRSMD = Nothing

							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD4 maxlength=50 size=20 value="<%=objRS("OtherMD4")%>"></td>
							<td >
							<select name=txtSW4>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW4ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop

							'Close and dereference database objects
							objRSSW.Close
							Set objRSSW = Nothing

							%>
							</select>
							</td>
							<td >
							<select name=txtDiet4>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet4ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop

							'Close and dereference database objects
							objRSDiet.Close
							Set objRSDiet = Nothing

							%>
							</select>
							</td>

							<td >
							<select name=txtTxCoord4>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord4ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop

							'Close and dereference database objects
							objRSTx.Close
							Set objRSTx = Nothing

							%>
							</select>
							</td>
                            <td >
							<select name=txtTxTeam4>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS("TxTeam4ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							'Close and dereference database objects
							objRSOtherTx.Close
							Set objRSOtherTx = Nothing


							%>
							</select>
							</td>
					</tr>
					</table>

						<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
						<tr>
								<td  bgcolor="#dbdbdb"><font face="Arial Black">IF APPROVED PENDING</font></td>
								<td  bgcolor="#dbdbdb"></td>
						</tr>
						<tr></tr>
						<tr>
								<td colspan="2">Items pending :<br />
								<textarea rows=10 cols=75 name=txtItemsPending ID="Textarea5"><%=objRS("ItemsPending")%></textarea></td>
						</tr>
						</table>

					<hr>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td colspan="3" bgcolor="#dbdbdb"><font face="Arial Black">IF DENIED</font></td>

						</tr>
						<tr></tr>
						<tr>
								<td bgcolor="#dbdbdb"  >Reason(s):</td>
								<td colspan="2"></td>
						</tr>
						<tr>
								<td width="35%" >Medical<input type=checkbox name="txtReasonMedical" value=1 <%if objRS("ReasonMedical") then Response.Write "CHECKED"%> ID="Checkbox22">
								</td>
								<td width="35%">Abnormal labs<input type=checkbox name="txtReasonLabs" value=1 <%if objRS("ReasonLabs") then Response.Write "CHECKED"%> ID="Checkbox23">
								</td>
								<td width="30%">ABO incomp<input type=checkbox name="txtReasonABO" value=1 <%if objRS("ReasonABO") then Response.Write "CHECKED"%> ID="Checkbox24">
								</td>
						</tr>

						<tr>	<td >
								Age<input type=checkbox name="txtReasonAge" value=1 <%if objRS("ReasonAge") then Response.Write "CHECKED"%>>
								</td>
								<td>Positive crossmatch<input type=checkbox name="txtReasonXMatch" value=1 <%if objRS("ReasonXMatch") then Response.Write "CHECKED"%>>
								</td>
								<td>Psychosocial<input type=checkbox name="txtReasonPsychSo" value=1 <%if objRS("ReasonPsychSo") then Response.Write "CHECKED"%>>
								</td>
						</tr>
						<tr><td>	HTN<input type=checkbox name="txtReasonHTN" value=1 <%if objRS("ReasonHTN") then Response.Write "CHECKED"%> ID="Checkbox25">
								</td>
								<td>Financial<input type=checkbox name="txtReasonFin" value=1 <%if objRS("ReasonFin") then Response.Write "CHECKED"%> ID="Checkbox26">
								</td>
								<td>Smoking<input type=checkbox name="txtReasonSmoking" value=1 <%if objRS("ReasonSmoking") then Response.Write "CHECKED"%> ID="Checkbox27">
								</td>

						</tr>
						<tr><td>
								Weight<input type=checkbox name="txtReasonWeight" value=1 <%if objRS("ReasonWeight") then Response.Write "CHECKED"%>>
								</td>
								<td>Recipient indecision<input type=checkbox name="txtReasonRecUndecided" value=1 <%if objRS("ReasonRecUndecided") then Response.Write "CHECKED"%>>
								</td>
								<td>Not stated<input type=checkbox name="txtReasonNS" value=1 <%if objRS("ReasonNS") then Response.Write "CHECKED"%>>
								</td>
						</tr>
						<tr>
								<td bgcolor="#dbdbdb">Other reason:</td>
								<td colspan="2"><input type=text name="txtOtherReason" maxlength=50 size=30 value="<%=objRS("OtherReason")%>"></td>
						</tr>
						</table>
						<hr>



					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
								Letter sent on
								<%If Len(objRS("LetterSentDate"))>0 then%>
							<%=objRS("LetterSentDate")&" by "&objRS("LetterSentDateBy")%></td>
							<%else%>
							<input type=text name=txtLetterSentDate onBlur="validate_date(this,'Sent Date')" maxlength=10  size=9 value="<%=objRS("LetterSentDate")%>" ID="Text3"></td>
							<%end If%>
								</form>
									<td><form target="report"  action="../reports/LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form3">
					<input type=submit name=btnSubmit value="Preview Letter to Patient" ID="Submit2"></form></td>
						</tr>
						<tr><td></td>
							<td><form target="report" action="faxForChildrenDonor.asp?Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form1">
								<input type=submit name=btnSubmit value="Fax Children's Living Donor" ></form></td>

						</tr>
					</table>

		<%			'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing
		End If

		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		UserRS.Close
		Set UserRS=Nothing
		
		objRSNC.Close
		Set objRSNC = Nothing

		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

