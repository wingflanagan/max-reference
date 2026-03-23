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
		if (emptyvalidation(txtTxDate,"The Transplant Date is empty")==false) {txtTxDate.focus(); return false;};
		if (txtRefID.selectedIndex == 0) {alert('The Referrel Date is empty');txtRefID.focus(); return false;};
		}
		}


		function formvalidationdonor(thisform)
		{
		with (thisform)
		{
		if (emptyvalidation(txtOpDate,"The Operation Date is empty")==false) {txtOpDate.focus(); return false;};

		}
		}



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


					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objCmd5
					Dim objCmd
					Dim objParm1
					Dim objCmd1
					Dim objParm2
					Dim ObjRS2
					Dim objParm
					Dim ObjRS
					Dim ObjRS1
					Dim ObjRS4
					Dim ObjRS5
					Dim ObjRS3
					Dim objCmd3
					Dim strInsert
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim strSQL3
					Dim strSQL4
					Dim strSQL5
					Dim Counter
					Dim ProviderSection
					Dim UserRS
					Dim UserRS1
					Dim FullAccess
					Dim oRS1
					Dim Attending
					Dim myMail
					Dim myMail2
					Dim Authenticator
					Dim AuthenticatorDate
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
' * Step1: If Other type of patient
' *******************************************************************************************************
		If objRS2("PatientType")="Other" or objRS2("PatientType")="Outside Tx" Then
				Response.Write("<p>No Transplant data for this type of patient</p>")

' *******************************************************************************************************
' * Step2: If Donor type of patient
' *******************************************************************************************************
		ElseIf objRS2("PatientType")="Donor" Then

           Set objRS5 = Server.CreateObject("ADODB.Recordset")
		  objRS5.Open "Select organ, ReferralDate, status from Workup Where PatientID =" & Request.QueryString("ID")&" and Status <>'Inactive' order by ReferralDate desc ", oConn,1,3

          If   objRS5("Organ") ="Kidney" then

                    If Request.Form("Action") = "Update" Then

					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select * from KDonorProc Where PatientID =" & Request.QueryString("ID")&" ", oConn,1,3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into KDonorProc (PatientID, InPatientID) Values (" &CStr(Request.QueryString("ID")) & ",'" &CStr(Request.QueryString("IPID")) & "')"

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

					If Len(Request.Form("txtABOCheck1"))>0 and Len(Request.Form("txtABOCheck2"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Operating Room ABO','"&Cstr(Request.Form("txtOpDate"))&"', '"& Cstr(Request.Form("txtABOCheck1"))&" and "& Cstr(Request.Form("txtABOCheck2"))&"','"&  Cstr(Request.Form("txtABOCheckDate")) & "'   "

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

					ElseIf Len(Request.Form("txtABOCheck1"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Operating Room ABO','"&Cstr(Request.Form("txtOpDate"))&"', '"& Cstr(Request.Form("txtABOCheck1"))&"','"&  Cstr(Request.Form("txtABOCheckDate")) & "'   "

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

					ElseIf Len(Request.Form("txtABOCheck2"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Operating Room ABO','"&Cstr(Request.Form("txtOpDate"))&"', '"& Cstr(Request.Form("txtABOCheck2"))&"','"&  Cstr(Request.Form("txtABOCheckDate")) & "'   "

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
					strSQL = "UPDATE KDonorProc SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", Surgeon1ID = '" &Cstr(Request.Form("cboSurgeon1ID")) & "'"
					strSQL = strSQL & ", Surgeon2ID = '" &Cstr(Request.Form("cboSurgeon2ID")) & "'"

					If Request.Form("txtScrubbed1") = 1 Then
					strSQL = strSQL & ", Scrubbed1 = 1 "
					Else
					strSQL = strSQL & ", Scrubbed1 = 0 "
					End If

					strSQL = strSQL & ", ResidentName = '"& Cstr(newstr(Request.Form("txtResidentName"))) & "'"
					strSQL = strSQL & ", OtherRecipient = '"& Cstr(newstr(Request.Form("txtOtherRecipient"))) & "'"
					strSQL = strSQL & ", OtherRecipientStatus = '"& Cstr(newstr(Request.Form("txtOtherRecipientStatus"))) & "'"
					strSQL = strSQL & ", RecipientName = '"& Cstr(newstr(Request.Form("txtRecipientName"))) & "'"
					strSQL = strSQL & ", OtherSurgeon = '"& Cstr(Request.Form("txtOtherSurgeon")) & "'"
					strSQL = strSQL & ", ABOCheck1 = '"& Cstr(Request.Form("txtABOCheck1")) & "'"
					strSQL = strSQL & ", ABOCheck2 = '"& Cstr(Request.Form("txtABOCheck2")) & "'"
					strSQL = strSQL & ", ABOCheckDate = '"& Cstr(Request.Form("txtABOCheckDate")) & "'"
					If Len(Request.Form("txtOpDate"))=0 Then
						strSQL = strSQL & ", OpDate = Null"
					Else
						strSQL = strSQL & ", OpDate = '"& Cstr(Request.Form("txtOpDate")) & "'"
					End If

					If Len(Request.Form("txtProc1"))=0 Then
						strSQL = strSQL & ", Proc1 = Null "
					Else strSQL = strSQL & ", Proc1 = " &Cstr(Request.Form("txtProc1")) & " "
					End If
					If Len(Request.Form("txtProc2"))=0 Then
						strSQL = strSQL & ", Proc2 = Null "
					Else strSQL = strSQL & ", Proc2 = " &Cstr(Request.Form("txtProc2")) & " "
					End If
					strSQL = strSQL & ", TypeOP= '"& Cstr(Request.Form("txtTypeOP")) & "'"

					If Len(Request.Form("txtStartTime"))=0 Then
						strSQL = strSQL & ", StartTime = Null"
					Else
						strSQL = strSQL & ", StartTime = '"
						strSQL = strSQL & Cstr(Request.Form("txtOpDate")& " "&Request.Form("txtStartTime")) & "'"

					End If
					If Len(Request.Form("txtEndTime"))=0 Then
						strSQL = strSQL & ", EndTime = Null"
					Else
						strSQL = strSQL & ", EndTime = '"
						strSQL = strSQL & Cstr(Request.Form("txtOpDate")& " "&Request.Form("txtEndTime")) & "'"
					End If
					strSQL = strSQL & ", Conversion = '" &Cstr(Request.Form("txtConversion")) & "' "
					strSQL = strSQL & ", UNOSID = '" &Cstr(Request.Form("txtUNOSID")) & "' "
					strSQL = strSQL & ", ReasonAborted = '" &Cstr(Request.Form("txtReasonAborted")) & "' "
					strSQL = strSQL & ", IncisionType = '" &Cstr(Request.Form("txtIncisionType")) & "' "
					strSQL = strSQL & ", IncisionTypeOther = '" &Cstr(Request.Form("txtIncisionTypeOther")) & "' "
					strSQL = strSQL & ", SurgicalArea = '" &Cstr(Request.Form("txtSurgicalArea")) & "' "
					strSQL = strSQL & ", WhereRemoved = '" &Cstr(Request.Form("txtWhereRemoved")) & "' "
					strSQL = strSQL & ", RenalArtery = '" &Cstr(Request.Form("txtRenalArtery")) & "' "
					strSQL = strSQL & ", RenalVein = '" &Cstr(Request.Form("txtRenalVein")) & "' "
					strSQL = strSQL & ", Ureter = '" &Cstr(Request.Form("txtUreter")) & "' "
					If Len(Request.Form("txtBloodLoss"))=0 Then
						strSQL = strSQL & ", BloodLoss = Null"
					Else
						strSQL = strSQL & ", BloodLoss = "& Cint(Request.Form("txtBloodLoss"))
					End If
					strSQL = strSQL & ", XClampTime = '" &Cstr(Request.Form("txtXClampTime")) & "' "

					strSQL = strSQL & ", Transfused = '"& Cstr(Request.Form("txtTransfused")) & "'"
					If Len(Request.Form("txtPRBC"))=0 Then
						strSQL = strSQL & ", PRBC = Null"
					Else
						strSQL = strSQL & ", PRBC = "& Cint(Request.Form("txtPRBC"))
					End If
					If Len(Request.Form("txtWholeBlood"))=0 Then
						strSQL = strSQL & ", WholeBlood = Null"
					Else
						strSQL = strSQL & ", WholeBlood = "& Cint(Request.Form("txtWholeBlood"))
					End If
					If Len(Request.Form("txtCrystalloid"))=0 Then
						strSQL = strSQL & ", Crystalloid = Null"
					Else
						strSQL = strSQL & ", Crystalloid = "& Cint(Request.Form("txtCrystalloid"))
					End If
					If Len(Request.Form("txtColloid"))=0 Then
						strSQL = strSQL & ", Colloid = Null"
					Else
						strSQL = strSQL & ", Colloid = "& Cint(Request.Form("txtColloid"))
					End If
					If Len(Request.Form("txtFFP"))=0 Then
						strSQL = strSQL & ", FFP = Null"
					Else
						strSQL = strSQL & ", FFP = "& Cint(Request.Form("txtFFP"))
					End If
					If Len(Request.Form("txtPlts"))=0 Then
						strSQL = strSQL & ", Plts = Null"
					Else
						strSQL = strSQL & ", Plts = "& Cint(Request.Form("txtPlts"))
					End If
					If Len(Request.Form("txtCellSaver"))=0 Then
						strSQL = strSQL & ", CellSaver = Null"
					Else
						strSQL = strSQL & ", CellSaver = "& Cint(Request.Form("txtCellSaver"))
					End If
					strSQL = strSQL & ", Condition = '"& Cstr(Request.Form("txtCondition")) & "'"
					strSQL = strSQL & ", Disposition = '"& Cstr(Request.Form("txtDisposition")) & "'"
					strSQL = strSQL & ", Findings = '"& Cstr(Request.Form("txtFindings")) & "'"
					strSQL = strSQL & ", DxPreOp = '"& Cstr(Request.Form("txtDxPreOp")) & "'"
					strSQL = strSQL & ", DxPreOpOther = '"& Cstr(Request.Form("txtDxPreOpOther")) & "'"
					strSQL = strSQL & ", DxPostOp = '"& Cstr(Request.Form("txtDxPostOp")) & "'"
					strSQL = strSQL & ", DxPostOpOther = '"& Cstr(Request.Form("txtDxPostOpOther")) & "'"
					strSQL = strSQL & ", SpecimenOther = '"& Cstr(Request.Form("txtSpecimenOther")) & "'"
					strSQL = strSQL & ", Considerations = '"& Cstr(Request.Form("txtConsiderations")) & "'"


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

					If Len(Request.Form("txtOpDate"))>0 then
						Set oRS1 = Server.CreateObject("ADODB.Recordset")
						oRS1.Open "Select * from OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate='"&Request.Form("txtOpDate")&"'  ", oConn,1,3

					If oRS1.EOF then
					'Insert a procedure in OtherProc table
						strInsert = "Insert into OtherProc (PatientID, ServiceDate, Location, InOut, Proc1, Proc2, Proc3, Attending1, Attending2, Residents, Assistant, PrimDx"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '"&CStr(Request.Form("txtOpDate"))& "', 'UWMC', 'In','50320', '"&CStr(Request.Form("txtProc1"))& "', '"&CStr(Request.Form("txtProc2"))& "', '"&Cstr(Request.Form("cboSurgeon1ID"))&"', '"&Cstr(Request.Form("cboSurgeon2ID"))&"', '"&Cstr(Request.Form("txtResidentName"))&"', '"&Cstr(Request.Form("txtOtherSurgeon"))&"','Living Kidney Donor' "

						'Create the command object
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
						'Start building the SQL string to update insurance table
					strSQL = "UPDATE OtherProc SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", ServiceDate = '"&Cstr(Request.Form("txtOpDate"))&"'"
					strSQL = strSQL & ", Proc1 = '50320'"
					strSQL = strSQL & ", Proc2 = '"&Cstr(Request.Form("txtProc1"))&"'"
					strSQL = strSQL & ", Proc3 = '"&Cstr(Request.Form("txtProc2"))&"'"
					strSQL = strSQL & ", Attending1 = '"&Cstr(Request.Form("cboSurgeon1ID"))&"'"
					strSQL = strSQL & ", Attending2 = '"&Cstr(Request.Form("cboSurgeon2ID"))&"'"
					strSQL = strSQL & ", Residents = '"&Cstr(Request.Form("txtResidentName"))&"'"
					strSQL = strSQL & ", Assistant = '"&Cstr(Request.Form("txtOtherSurgeon"))&"'"
					strSQL = strSQL & ", PrimDx = 'Living Kidney Donor'"
					'Set the Where clause
					strSQL = strSQL & " Where (PatientID="&Request.QueryString("ID")&" and ServiceDate='"&Request.Form("txtOpDate")&"') "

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
					oRS1.Close
					Set oRS1 = Nothing
					End If
		End If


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

				strSQL4 = "Select * from KDonorProc Where PatientID =" & Request.QueryString ("ID") &" and OpDate>'1/1/1980' "
				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				objRS4.Open strSQL4, Oconn, 1, 3
				Do While not objRS.EOF

				If not Len(objRS("DeathDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Died'"
					ElseIf 	objRS("Decision")="Denied"  or not Len(objRS("Transferred"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Inactive'"
					ElseIf 	not Len(objRS("Failure"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Graft Failure'"
					ElseIf not Len(objRS("TxDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Transplanted'"
					ElseIf (not objRS1.EOF and objRS("Organ")="Liver") or (not objRS1.EOF and objRS("Organ")="Kidney") or (not objRS4.EOF ) Then
						strSQL = "UPDATE Workup SET Status = 'Donated'"

					Else
						strSQL = "UPDATE Workup SET Status = 'In Workup'"
					End If

					'Set the Where clause
					strSQL = strSQL & " Where ReferralID =" & objRS("ReferralID") &" "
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

				objRS.MoveNext
				Loop
				objRS1.Close
				Set objRS1 = Nothing
				objRS4.Close
				Set objRS4 = Nothing


				objRS.Close
				Set objRS = Nothing
				Set objParm = Nothing
				Set objCmd = Nothing






					Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from qKDonorProcPatient where PatientID =" & Request.QueryString("ID")&"  ", Oconn, 1, 3


					Attending = objRS("Surgeon1")
					Authenticator=objRS("TxAuthenticatedBy")
					AuthenticatorDate=objRS("TxAuthenticatedDate")

 				%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form  action="transplant.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">
							<td ><p><font face="Arial Black">Recipient</font></p></td>
							<td  bgcolor="#dbdbdb">UWMC Recipient:</td>
							<td colspan="3">
					<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
					objRS4.Open "Select* from qRecipientDonor where (Eligible<>'No' or Eligible is NULL) and (Donated<>'No' or Donated is NULL)  and DonorPatientID =" & Request.QueryString("ID")&"  ", oConn, 1, 3%>
					<%if not objRS4.EOF then response.write objRS4("LastName")&", "&objRS4("FirstName")%>
					<%
						'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing
						%>
					</select></td>

						</tr>
						<tr></tr>
						<tr><td width="11%"></td>
							<td width="22%" bgcolor="#dbdbdb">Other Recipient:</td>
							<td width="22%"><Select name="txtOtherRecipient">
											<Option <% If objRS("OtherRecipient")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("OtherRecipient")="Children's Hospital" Then Response.Write "Selected"%>>Children's Hospital
											<Option <% If objRS("OtherRecipient")="Outside Hospital" Then Response.Write "Selected"%>>Outside Hospital
											<Option <% If objRS("OtherRecipient")="NKR Recipient" Then Response.Write "Selected"%>>NKR Recipient
											</Select></td>
							<td width="22%"  bgcolor="#dbdbdb">Recipient Name:</td>
							<td width="23%"><input type=text name="txtRecipientName" size=25 value="<%=objRS("RecipientName")%>"></td>
						</tr>
						<tr></tr>
						<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
						objRS4.Open "Select* from qRecipientDonor where (Eligible<>'No' or (Eligible is NULL))  and DonorPatientID =" & Request.QueryString("ID")&"  ", oConn, 1, 3

						If objRS4.EOF then%>
						<tr><td width="11%"></td>
							<td width="22%" bgcolor="#dbdbdb">Recipient Status:</td>
							<td colspan="3"><input type=text name="txtOtherRecipientStatus" size=65 value="<%=objRS("OtherRecipientStatus")%>"></td>
						</tr>
						<tr></tr>
						<%End If%>
						<%
						'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing
						%>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td ><p><font face="Arial Black">Diagnosis</font></p></td>
							<td  bgcolor="#dbdbdb" colspan="2">Pre-op: <Select name=txtDxPreOp >
											<Option <% If objRS("DxPreOp")="Living Kidney Donor" Then Response.Write "Selected"%>>Living Kidney Donor
											<Option <% If objRS("DxPreOp")="" Then Response.Write "Selected"%>>
											</Select></td>
							<td  bgcolor="#dbdbdb" colspan="2">Other:<input type=text name="txtDxPreOpOther" size=40 value="<%=objRS("DxPreOpOther")%>" > </td>

						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td  bgcolor="#dbdbdb" colspan="2">Post-op: <Select name=txtDxPostOp >
											<Option <% If objRS("DxPostOp")="Living Kidney Donor" Then Response.Write "Selected"%>>Living Kidney Donor
											<Option <% If objRS("DxPostOp")="" Then Response.Write "Selected"%>>
											</Select></td>
							<td  bgcolor="#dbdbdb" colspan="2">Other:<input type=text name="txtDxPostOpOther" size=40 value="<%=objRS("DxPostOpOther")%>" > </td>

						</tr>
						<tr></tr>
						<tr>
							<td ><p><font face="Arial Black">Operation</font></p></td>
							<td  bgcolor="#dbdbdb">Date:<input type=text name="txtOpDate" onBlur="validate_date(this,'Date')"  size=10 value=<%=objRS("OpDate")%>></td>
							<td bgcolor="#dbdbdb" align="right">Start Time:<input type=text name=txtStartTime size=5 value=<%=objRS("StartTimeonly")%>>  End Time:</td>
							<td  bgcolor="#dbdbdb"><input type=text name=txtEndTime size=5 value=<%=objRS("EndTimeonly")%>> </td>
							<td>UNOS Donor ID<input type=text name=txtUNOSID size=9 value=<%=objRS("UNOSID")%>></td>
						</tr>
						<tr></tr>
						<tr><td width="23%"></td>
							<td width="22%" bgcolor="#dbdbdb">Type of Operation:</td>
							<td width="22%"><Select name=txtTypeOP>
											<Option <% If objRS("TypeOP")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TypeOP")="Transabdominal Nephrectomy" Then Response.Write "Selected"%>>Transabdominal Nephrectomy
											<Option <% If objRS("TypeOP")="Flank (retroperitoneal) Nephrectomy" Then Response.Write "Selected"%>>Flank (retroperitoneal) Nephrectomy
											<Option <% If objRS("TypeOP")="Laparoscopic Nephrectomy (Not Hand-Assisted)" Then Response.Write "Selected"%>>Laparoscopic Nephrectomy (Not Hand-Assisted)
											<Option <% If objRS("TypeOP")="Hand-Assisted Laparoscopic Nephrectomy"  Then Response.Write "Selected"%>>Hand-Assisted Laparoscopic Nephrectomy
											<Option <% If objRS("TypeOP")="Laparoscopic Nephrectomy converted to Open" Then Response.Write "Selected"%>>Laparoscopic Nephrectomy converted to Open
											</Select></td>
							<td width="10%"  bgcolor="#dbdbdb">Specimen removed:</td>
							<td width="23%"><Select name=txtWhereRemoved>
											<Option <% If objRS("WhereRemoved")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("WhereRemoved")="Left Kidney"  Then Response.Write "Selected"%>>Left Kidney
											<Option <% If objRS("WhereRemoved")="Right Kidney" Then Response.Write "Selected"%>>Right Kidney
											<Option <% If objRS("WhereRemoved")="En-Bloc" Then Response.Write "Selected"%>>En-Bloc
											<Option <% If objRS("WhereRemoved")="Bilateral Sequential Kidney" Then Response.Write "Selected"%>>Bilateral Sequential Kidney
											<Option <% If objRS("WhereRemoved")="Hemi-Renal" Then Response.Write "Selected"%>>Hemi-Renal
											<Option <% If objRS("WhereRemoved")="None" Then Response.Write "Selected"%>>None
											</Select></td>
						</tr>
						<tr></tr>


						<tr><td></td>
							<td colspan="2"></td>
							<td  bgcolor="#dbdbdb">Other Specimen:</td>
							<td ><input type=text name="txtSpecimenOther" size=35 value="<%=objRS("SpecimenOther")%>" ></td>

						</tr>

						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" colspan="2">Conversion from Laparoscopic to Open:
							<input type=radio name=txtConversion value="Yes" <% If objRS("Conversion")="Yes" Then Response.Write "CHECKED"%>>Yes
							<input type=radio name=txtConversion value="No" <% If objRS("Conversion")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td bgcolor="#dbdbdb">Reason aborted:</td>
							<td ><input type=text name="txtReasonAborted" size=30 value="<%=objRS("ReasonAborted")%>"></td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td  bgcolor="#dbdbdb">Type of Incision:</td>
							<td ><Select name=txtIncisionType>
											<Option <% If objRS("IncisionType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("IncisionType")="Flank" Then Response.Write "Selected"%>>Flank
											<Option <% If objRS("IncisionType")="Subcostal" Then Response.Write "Selected"%>>Subcostal
											<Option <% If objRS("IncisionType")="Midline" Then Response.Write "Selected"%>>Midline
											<Option <% If objRS("IncisionType")="Other" Then Response.Write "Selected"%>>Other
											</Select>
											Other: <input type=text name="txtIncisionTypeOther" size=20 value="<%=objRS("IncisionTypeOther")%>"></td>
							<td bgcolor="#dbdbdb">Surgical Area:</td>
							<td ><Select name=txtSurgicalArea>
											<Option <% If objRS("SurgicalArea")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("SurgicalArea")="Intraperitioneal" Then Response.Write "Selected"%>>Intraperitioneal
											<Option <% If objRS("SurgicalArea")="Extraperitoneal" Then Response.Write "Selected"%>>Extraperitoneal
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" >Other</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY Code", Oconn, 1, 3
								%>
							<td colspan="3"><select name=txtProc1>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Code")%>" <% If objRS("Proc1")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" >Procedures:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY Code", Oconn, 1, 3
								%>
							<td colspan="3"><select name=txtProc2>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Code")%>" <% If objRS("Proc2")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr>
								<td><font face="Arial Black">Donor ABO Checked By:</font>

								<%If Len(objRS("ABOCheck1"))>0 then%>
								<%=objRS("ABOCheck1")%>
								<input type=hidden name="txtABOCheck1" value="<%=objRS("ABOCheck1")%>" >
								<%Else%>
								<input type=text name="txtABOCheck1" size=10 value="<%=objRS("ABOCheck1")%>" >
								<%end if%>
								and
								<%If Len(objRS("ABOCheck2"))>0 then%>
								<%=objRS("ABOCheck2")%>
								<input type=hidden name="txtABOCheck2" value="<%=objRS("ABOCheck2")%>" >
								<%Else%>
								<input type=text name="txtABOCheck2" size=10 value="<%=objRS("ABOCheck2")%>" >
								<%end if%>
								on
								<%If Len(objRS("ABOCheckDate"))>0 then %>
								<%=objRS("ABOCheckDate")%>
								<input type=hidden name="txtABOCheckDate" value="<%=objRS("ABOCheckDate")%>" >
								<%Else%>
								<input type=text name="txtABOCheckDate" size=20 value="<%=objRS("ABOCheckDate")%>">
								<%end If%>
								</td></tr>
							</table>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="20%"><p><font face="Arial Black">Surgical Team</font></p></td>
							<td width="18%" bgcolor="#dbdbdb">Primary Surgeon</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings where Surgeon = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td width="22%"><select name=cboSurgeon1ID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("Surgeon1ID")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td width="20%" bgcolor="#dbdbdb">Secondary Surgeon</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings where Surgeon = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td width="20%"><select name=cboSurgeon2ID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("Surgeon2ID")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select>
							<input type=checkbox name="txtScrubbed1" value=1  <%if objRS("Scrubbed1") then Response.Write "CHECKED"%>>Assisted due to lack of qualified resident</td>
						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Resident Name</td>
							<td><input type=text name="txtResidentName" size=15 value="<%=objRS("ResidentName")%>"></td>
							<td bgcolor="#dbdbdb">Other Name</td>
							<td><input type=text name="txtOtherSurgeon" size=15 value="<%=objRS("OtherSurgeon")%>"></td>
						</tr>

					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td width="20%"><p><font face="Arial Black">Surgical Management</font></p></td>
							<td width="13%" bgcolor="#dbdbdb">Renal Artery</td>
							<td width="13%"><Select name=txtRenalArtery>
											<Option <% If objRS("RenalArtery")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("RenalArtery")="Single" Then Response.Write "Selected"%>>Single
											<Option <% If objRS("RenalArtery")="Double" Then Response.Write "Selected"%>>Double
											<Option <% If objRS("RenalArtery")="Multiple" Then Response.Write "Selected"%>>Multiple
											</Select></td>
							<td width="15%" bgcolor="#dbdbdb">Renal Vein</td>
							<td width="11%"><Select name=txtRenalVein>
											<Option <% If objRS("RenalVein")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("RenalVein")="Single" Then Response.Write "Selected"%>>Single
											<Option <% If objRS("RenalVein")="Double" Then Response.Write "Selected"%>>Double
											<Option <% If objRS("RenalVein")="Multiple" Then Response.Write "Selected"%>>Multiple
											</Select></td>
							<td width="13%" bgcolor="#dbdbdb">Ureter</td>
							<td width="15%"><Select name=txtUreter>
											<Option <% If objRS("Ureter")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Ureter")="Single" Then Response.Write "Selected"%>>Single
											<Option <% If objRS("Ureter")="Double" Then Response.Write "Selected"%>>Double
											<Option <% If objRS("Ureter")="Multiple" Then Response.Write "Selected"%>>Multiple
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb">Other Findings</td>
							<td colspan="4" ><textarea rows=20 cols=60 name=txtFindings ><%=objRS("Findings")%></textarea>
							</td>
					</tr>
					<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb">Estimated Blood Loss</td>
							<td  ><input type=text name="txtBloodLoss" size=2 value="<%=objRS("BloodLoss")%>"> ccs</td>
							<td>X Clamp Time: <input type=text name="txtXClampTime" size=5 value="<%=objRS("XClampTime")%>"></td>
							<td  bgcolor="#dbdbdb">Was blood transfused?</td>
							<td colspan="1">
							<input type=radio name=txtTransfused value="Yes" <% If objRS("Transfused")="Yes" Then Response.Write "CHECKED"%>>Yes
							<input type=radio name=txtTransfused value="No" <% If objRS("Transfused")="No" Then Response.Write "CHECKED"%>>No
							</td>
					</tr>
						<tr><td></td>
							<td>If Yes,</td>
							<td colspan="5" >PRBC<input type=text name="txtPRBC" size=5 value="<%=objRS("PRBC")%>">ccs,
							whole blood<input type=text name="txtWholeBlood" size=5 value="<%=objRS("WholeBlood")%>">ccs,
							FFP<input type=text name="txtFFP" size=5 value="<%=objRS("FFP")%>">ccs,
							Plts<input type=text name="txtPlts" size=5 value="<%=objRS("Plts")%>">ccs,
							Cell-Saver Blood<input type=text name="txtCellSaver" size=5 value="<%=objRS("CellSaver")%>">ccs,
							Crystalloid<input type=text name="txtCrystalloid" size=5 value="<%=objRS("Crystalloid")%>">ccs,
							Colloid<input type=text name="txtColloid" size=5 value="<%=objRS("Colloid")%>">ccs
							</td>
					</tr>

					<tr></tr>
						<tr><td></td>
							<td  bgcolor="#dbdbdb">Condition</td>
							<td colspan="2"><Select name=txtCondition>
											<Option <% If objRS("Condition")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Condition")="Stable" Then Response.Write "Selected"%>>Stable
											<Option <% If objRS("Condition")="Unstable" Then Response.Write "Selected"%>>Unstable
											</Select></td>
							<td  bgcolor="#dbdbdb">Disposition</td>
							<td colspan="2"><Select name=txtDisposition>
											<Option <% If objRS("Disposition")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Disposition")="ICU" Then Response.Write "Selected"%>>ICU
											<Option <% If objRS("Disposition")="Recovery room" Then Response.Write "Selected"%>>Recovery room
											<Option <% If objRS("Disposition")="Hospital room" Then Response.Write "Selected"%>>Hospital room
											</Select></td>
					</tr>
					<tr></tr>
					<tr><td width="20%"><p><font face="Arial Black">Other Considerations</font></p></td>
							<td colspan="6"><textarea rows=3 cols=60 name=txtConsiderations ID="Textarea2"><%=objRS("Considerations")%></textarea></td>

						</tr>
					</table>
					<hr color="#191995">


		<%			'Verify user access rights

					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")


					FullAccess= False
					Set UserRS1=Server.CreateObject("ADODB.recordset")
					Set UserRS1 = oConn.Execute("SELECT * FROM Attendings WHERE UserLogin = '" &Session("user_id")& "' and Surgeon = 1 and Inactive = 0")

                    If not UserRS1.EOF then
                    FullAccess= True
                    End if
					UserRS1.Close
					Set UserRS1=Nothing

					If Session("user_id")="mpeccoud" or Session("user_id")="kamis"   then
					FullAccess= True
					End If
						%>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>

							<td >
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="Save">
							<Input Type="reset" Value="Reset">
							<%End if%>
							</form></td>

						</tr>
					</table>


			<font face="Arial Black">Living Kidney Procurement Note</font>
			<%if Len(Authenticator)>0 then%>
			<br>Authenticated by <%=Authenticator%> on <%=AuthenticatorDate%>
			<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>
			<br>
			<%End If%>
			<table><tr>
					<td><form target="report" action="../reports/ProcurmtNote.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
					<input type=submit name=btnSubmit value="Printable" ></form></td>

				<%If UserRS("username")=Attending  then%>
					<td><form target="report" action="../reports/ProcurmtNoteMind.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form3">
					<input type=submit name=btnSubmit value="Preview and Authenticate" ></form></td>
				<%End IF%>
				</tr>
				</table>

					<br>


				<%


		'Close and dereference database objects
					UserRS.Close
					Set UserRS=Nothing

					objRS.Close
					Set objRS = Nothing


       elseIf   objRS5("Organ") ="Liver" then

                If Request.Form("Action") = "Update" Then


					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select * from LDonorProc Where PatientID =" & Request.QueryString("ID")&" ", oConn,1,3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into LDonorProc (PatientID, InPatientID) Values (" &CStr(Request.QueryString("ID")) & ",'" &CStr(Request.QueryString("IPID")) & "')"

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

					If Len(Request.Form("txtABOCheck1"))>0 and Len(Request.Form("txtABOCheck2"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Operating Room ABO','"&Cstr(Request.Form("txtOpDate"))&"', '"& Cstr(Request.Form("txtABOCheck1"))&" and "& Cstr(Request.Form("txtABOCheck2"))&"','"&  Cstr(Request.Form("txtABOCheckDate")) & "'   "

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

					ElseIf Len(Request.Form("txtABOCheck1"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Operating Room ABO','"&Cstr(Request.Form("txtOpDate"))&"', '"& Cstr(Request.Form("txtABOCheck1"))&"','"&  Cstr(Request.Form("txtABOCheckDate")) & "'   "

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

					ElseIf Len(Request.Form("txtABOCheck2"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Operating Room ABO','"&Cstr(Request.Form("txtOpDate"))&"', '"& Cstr(Request.Form("txtABOCheck2"))&"','"&  Cstr(Request.Form("txtABOCheckDate")) & "'   "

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
					strSQL = "UPDATE LDonorProc SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", Surgeon1ID = '" &Cstr(Request.Form("cboSurgeon1ID")) & "'"
					strSQL = strSQL & ", Surgeon2ID = '" &Cstr(Request.Form("cboSurgeon2ID")) & "'"

					If Request.Form("txtScrubbed1") = 1 Then
					strSQL = strSQL & ", Scrubbed1 = 1 "
					Else
					strSQL = strSQL & ", Scrubbed1 = 0 "
					End If

					strSQL = strSQL & ", ResidentName = '"& Cstr(newstr(Request.Form("txtResidentName"))) & "'"
					strSQL = strSQL & ", OtherRecipient = '"& Cstr(newstr(Request.Form("txtOtherRecipient"))) & "'"
					strSQL = strSQL & ", OtherRecipientStatus = '"& Cstr(newstr(Request.Form("txtOtherRecipientStatus"))) & "'"
					strSQL = strSQL & ", RecipientName = '"& Cstr(newstr(Request.Form("txtRecipientName"))) & "'"
					strSQL = strSQL & ", OtherSurgeon = '"& Cstr(Request.Form("txtOtherSurgeon")) & "'"
					strSQL = strSQL & ", ABOCheck1 = '"& Cstr(Request.Form("txtABOCheck1")) & "'"
					strSQL = strSQL & ", ABOCheck2 = '"& Cstr(Request.Form("txtABOCheck2")) & "'"
					strSQL = strSQL & ", ABOCheckDate = '"& Cstr(Request.Form("txtABOCheckDate")) & "'"
					If Len(Request.Form("txtOpDate"))=0 Then
						strSQL = strSQL & ", OpDate = Null"
					Else
						strSQL = strSQL & ", OpDate = '"& Cstr(Request.Form("txtOpDate")) & "'"
					End If

					If Len(Request.Form("txtProc1"))=0 Then
						strSQL = strSQL & ", Proc1 = Null "
					Else strSQL = strSQL & ", Proc1 = " &Cstr(Request.Form("txtProc1")) & " "
					End If
					If Len(Request.Form("txtProc2"))=0 Then
						strSQL = strSQL & ", Proc2 = Null "
					Else strSQL = strSQL & ", Proc2 = " &Cstr(Request.Form("txtProc2")) & " "
					End If
					strSQL = strSQL & ", TypeOP= '"& Cstr(Request.Form("txtTypeOP")) & "'"

					If Len(Request.Form("txtStartTime"))=0 Then
						strSQL = strSQL & ", StartTime = Null"
					Else
						strSQL = strSQL & ", StartTime = '"
						strSQL = strSQL & Cstr(Request.Form("txtOpDate")& " "&Request.Form("txtStartTime")) & "'"

					End If
					If Len(Request.Form("txtEndTime"))=0 Then
						strSQL = strSQL & ", EndTime = Null"
					Else
						strSQL = strSQL & ", EndTime = '"
						strSQL = strSQL & Cstr(Request.Form("txtOpDate")& " "&Request.Form("txtEndTime")) & "'"
					End If
					strSQL = strSQL & ", Conversion = '" &Cstr(Request.Form("txtConversion")) & "' "
					strSQL = strSQL & ", UNOSID = '" &Cstr(Request.Form("txtUNOSID")) & "' "
					strSQL = strSQL & ", ReasonAborted = '" &Cstr(Request.Form("txtReasonAborted")) & "' "
					strSQL = strSQL & ", IncisionType = '" &Cstr(Request.Form("txtIncisionType")) & "' "
					strSQL = strSQL & ", IncisionTypeOther = '" &Cstr(Request.Form("txtIncisionTypeOther")) & "' "
					strSQL = strSQL & ", SurgicalArea = '" &Cstr(Request.Form("txtSurgicalArea")) & "' "
					strSQL = strSQL & ", WhereRemoved = '" &Cstr(Request.Form("txtWhereRemoved")) & "' "
					strSQL = strSQL & ", RenalArtery = '" &Cstr(Request.Form("txtRenalArtery")) & "' "
					strSQL = strSQL & ", RenalVein = '" &Cstr(Request.Form("txtRenalVein")) & "' "
					strSQL = strSQL & ", Ureter = '" &Cstr(Request.Form("txtUreter")) & "' "
					If Len(Request.Form("txtBloodLoss"))=0 Then
						strSQL = strSQL & ", BloodLoss = Null"
					Else
						strSQL = strSQL & ", BloodLoss = "& Cint(Request.Form("txtBloodLoss"))
					End If
					strSQL = strSQL & ", XClampTime = '" &Cstr(Request.Form("txtXClampTime")) & "' "

					strSQL = strSQL & ", Transfused = '"& Cstr(Request.Form("txtTransfused")) & "'"
					If Len(Request.Form("txtPRBC"))=0 Then
						strSQL = strSQL & ", PRBC = Null"
					Else
						strSQL = strSQL & ", PRBC = "& Cint(Request.Form("txtPRBC"))
					End If
					If Len(Request.Form("txtWholeBlood"))=0 Then
						strSQL = strSQL & ", WholeBlood = Null"
					Else
						strSQL = strSQL & ", WholeBlood = "& Cint(Request.Form("txtWholeBlood"))
					End If
					If Len(Request.Form("txtFFP"))=0 Then
						strSQL = strSQL & ", FFP = Null"
					Else
						strSQL = strSQL & ", FFP = "& Cint(Request.Form("txtFFP"))
					End If
					If Len(Request.Form("txtPlts"))=0 Then
						strSQL = strSQL & ", Plts = Null"
					Else
						strSQL = strSQL & ", Plts = "& Cint(Request.Form("txtPlts"))
					End If
					If Len(Request.Form("txtCellSaver"))=0 Then
						strSQL = strSQL & ", CellSaver = Null"
					Else
						strSQL = strSQL & ", CellSaver = "& Cint(Request.Form("txtCellSaver"))
					End If
					strSQL = strSQL & ", Condition = '"& Cstr(Request.Form("txtCondition")) & "'"
					strSQL = strSQL & ", Disposition = '"& Cstr(Request.Form("txtDisposition")) & "'"
					strSQL = strSQL & ", Findings = '"& Cstr(Request.Form("txtFindings")) & "'"
					strSQL = strSQL & ", DxPreOp = '"& Cstr(Request.Form("txtDxPreOp")) & "'"
					strSQL = strSQL & ", DxPreOpOther = '"& Cstr(Request.Form("txtDxPreOpOther")) & "'"
					strSQL = strSQL & ", DxPostOp = '"& Cstr(Request.Form("txtDxPostOp")) & "'"
					strSQL = strSQL & ", DxPostOpOther = '"& Cstr(Request.Form("txtDxPostOpOther")) & "'"
					strSQL = strSQL & ", SpecimenOther = '"& Cstr(Request.Form("txtSpecimenOther")) & "'"
					strSQL = strSQL & ", Considerations = '"& Cstr(Request.Form("txtConsiderations")) & "'"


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

					If Len(Request.Form("txtOpDate"))>0 then
						Set oRS1 = Server.CreateObject("ADODB.Recordset")
						oRS1.Open "Select * from OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate='"&Request.Form("txtOpDate")&"'  ", oConn,1,3

					If oRS1.EOF then
					'Insert a procedure in OtherProc table
						strInsert = "Insert into OtherProc (PatientID, ServiceDate, Location, InOut, Proc1, Proc2, Proc3, Attending1, Attending2, Residents, Assistant, PrimDx"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '"&CStr(Request.Form("txtOpDate"))& "', 'UWMC', 'In','50320', '"&CStr(Request.Form("txtProc1"))& "', '"&CStr(Request.Form("txtProc2"))& "', '"&Cstr(Request.Form("cboSurgeon1ID"))&"', '"&Cstr(Request.Form("cboSurgeon2ID"))&"', '"&Cstr(Request.Form("txtResidentName"))&"', '"&Cstr(Request.Form("txtOtherSurgeon"))&"','Living Kidney Donor' "

						'Create the command object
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
						'Start building the SQL string to update insurance table
					strSQL = "UPDATE OtherProc SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", ServiceDate = '"&Cstr(Request.Form("txtOpDate"))&"'"
					strSQL = strSQL & ", Proc1 = '50320'"
					strSQL = strSQL & ", Proc2 = '"&Cstr(Request.Form("txtProc1"))&"'"
					strSQL = strSQL & ", Proc3 = '"&Cstr(Request.Form("txtProc2"))&"'"
					strSQL = strSQL & ", Attending1 = '"&Cstr(Request.Form("cboSurgeon1ID"))&"'"
					strSQL = strSQL & ", Attending2 = '"&Cstr(Request.Form("cboSurgeon2ID"))&"'"
					strSQL = strSQL & ", Residents = '"&Cstr(Request.Form("txtResidentName"))&"'"
					strSQL = strSQL & ", Assistant = '"&Cstr(Request.Form("txtOtherSurgeon"))&"'"
					strSQL = strSQL & ", PrimDx = 'Living Liver Donor'"
					'Set the Where clause
					strSQL = strSQL & " Where (PatientID="&Request.QueryString("ID")&" and ServiceDate='"&Request.Form("txtOpDate")&"') "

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
					oRS1.Close
					Set oRS1 = Nothing
					End If

                End If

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

				strSQL4 = "Select * from LDonorProc Where PatientID =" & Request.QueryString ("ID") &" and OpDate>'1/1/1980' "
				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				objRS4.Open strSQL4, Oconn, 1, 3
				Do While not objRS.EOF

				If not Len(objRS("DeathDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Died'"
					ElseIf 	objRS("Decision")="Denied"  or not Len(objRS("Transferred"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Inactive'"
					ElseIf 	not Len(objRS("Failure"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Graft Failure'"
					ElseIf not Len(objRS("TxDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Transplanted'"
					ElseIf (not objRS1.EOF and objRS("Organ")="Liver") or (not objRS1.EOF and objRS("Organ")="Kidney") or (not objRS4.EOF ) Then
						strSQL = "UPDATE Workup SET Status = 'Donated'"

					Else
						strSQL = "UPDATE Workup SET Status = 'In Workup'"
					End If

					'Set the Where clause
					strSQL = strSQL & " Where ReferralID =" & objRS("ReferralID") &" "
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

				objRS.MoveNext
				Loop
				objRS1.Close
				Set objRS1 = Nothing
				objRS4.Close
				Set objRS4 = Nothing


				objRS.Close
				Set objRS = Nothing
				Set objParm = Nothing
				Set objCmd = Nothing

				Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qLDonorProcPatient where PatientID =" & Request.QueryString("ID")&"  ", Oconn, 1, 3


					Attending = objRS("Surgeon1")
					Authenticator=objRS("TxAuthenticatedBy")
					AuthenticatorDate=objRS("TxAuthenticatedDate")
				%>
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form  action="transplant.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">
							<td ><p><font face="Arial Black">Recipient</font></p></td>
							<td  bgcolor="#dbdbdb">UWMC Recipient:</td>
							<td colspan="3">
					<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
					objRS4.Open "Select* from qRecipientDonor where (Eligible<>'No' or Eligible is NULL) and (Donated<>'No' or Donated is NULL)  and DonorPatientID =" & Request.QueryString("ID")&"  ", oConn, 1, 3%>
					<%if not objRS4.EOF then response.write objRS4("LastName")&", "&objRS4("FirstName")%>
					<%
						'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing
						%>
					</select></td>

						</tr>
						<tr></tr>
						<tr><td width="11%"></td>
							<td width="22%" bgcolor="#dbdbdb">Other Recipient:</td>
							<td width="22%"><Select name="txtOtherRecipient">
											<Option <% If objRS("OtherRecipient")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("OtherRecipient")="Children's Hospital" Then Response.Write "Selected"%>>Children's Hospital
											<Option <% If objRS("OtherRecipient")="Outside Hospital" Then Response.Write "Selected"%>>Outside Hospital

											</Select></td>
							<td width="22%"  bgcolor="#dbdbdb">Recipient Name:</td>
							<td width="23%"><input type=text name="txtRecipientName" size=25 value="<%=objRS("RecipientName")%>"></td>
						</tr>
						<tr></tr>
						<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
						objRS4.Open "Select* from qRecipientDonor where (Eligible<>'No' or (Eligible is NULL))  and DonorPatientID =" & Request.QueryString("ID")&"  ", oConn, 1, 3

						If objRS4.EOF then%>
						<tr><td width="11%"></td>
							<td width="22%" bgcolor="#dbdbdb">Recipient Status:</td>
							<td colspan="3"><input type=text name="txtOtherRecipientStatus" size=65 value="<%=objRS("OtherRecipientStatus")%>"></td>
						</tr>
						<tr></tr>
						<%End If%>
						<%
						'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing
						%>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td ><p><font face="Arial Black">Diagnosis</font></p></td>
							<td  bgcolor="#dbdbdb" colspan="2">Pre-op: <Select name=txtDxPreOp >
											<Option <% If objRS("DxPreOp")="Living Liver Donor" Then Response.Write "Selected"%>>Living Liver Donor
											<Option <% If objRS("DxPreOp")="" Then Response.Write "Selected"%>>
											</Select></td>
							<td  bgcolor="#dbdbdb" colspan="2">Other:<input type=text name="txtDxPreOpOther" size=40 value="<%=objRS("DxPreOpOther")%>" > </td>

						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td  bgcolor="#dbdbdb" colspan="2">Post-op: <Select name=txtDxPostOp >
											<Option <% If objRS("DxPostOp")="Living Liver Donor" Then Response.Write "Selected"%>>Living Liver Donor
											<Option <% If objRS("DxPostOp")="" Then Response.Write "Selected"%>>
											</Select></td>
							<td  bgcolor="#dbdbdb" colspan="2">Other:<input type=text name="txtDxPostOpOther" size=40 value="<%=objRS("DxPostOpOther")%>" > </td>

						</tr>
						<tr></tr>
						<tr>
							<td ><p><font face="Arial Black">Operation</font></p></td>
							<td  bgcolor="#dbdbdb">Date:<input type=text name="txtOpDate" onBlur="validate_date(this,'Date')"  size=10 value=<%=objRS("OpDate")%>></td>
							<td bgcolor="#dbdbdb" align="right">Start Time:<input type=text name=txtStartTime size=5 value=<%=objRS("StartTimeonly")%>>  End Time:</td>
							<td  bgcolor="#dbdbdb"><input type=text name=txtEndTime size=5 value=<%=objRS("EndTimeonly")%>> </td>
							<td>UNOS Donor ID<input type=text name=txtUNOSID size=9 value=<%=objRS("UNOSID")%>></td>
						</tr>
						<tr></tr>
						<tr><td width="23%"></td>
							<td width="22%" bgcolor="#dbdbdb">Type of Operation:</td>
							<td width="22%"><Select name=txtTypeOP>
											<Option <% If objRS("TypeOP")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TypeOP")="Right Hepatectomy" Then Response.Write "Selected"%>>Right Hepatectomy
											<Option <% If objRS("TypeOP")="Left Hepatectomy" Then Response.Write "Selected"%>>Left Hepatectomy
											</Select></td>
							<td width="10%"  bgcolor="#dbdbdb">Specimen removed:</td>
							<td width="23%"><Select name=txtWhereRemoved>
											<Option <% If objRS("WhereRemoved")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("WhereRemoved")="Left Lateral Segment" Then Response.Write "Selected"%>>Left Lateral Segment
											<Option <% If objRS("WhereRemoved")="Left Lobe without MHV" Then Response.Write "Selected"%>>Left Lobe without MHV
											<Option <% If objRS("WhereRemoved")="Left Lobe with MHV" Then Response.Write "Selected"%>>Left Lobe with MHV
											<Option <% If objRS("WhereRemoved")="Right Lobe without MHV" Then Response.Write "Selected"%>>Right Lobe without MHV
											<Option <% If objRS("WhereRemoved")="Right Lobe with MHV" Then Response.Write "Selected"%>>Right Lobe with MHV
											</Select></td>
						</tr>
						<tr></tr>


						<tr><td></td>
							<td colspan="2"></td>
							<td  bgcolor="#dbdbdb">Other Specimen:</td>
							<td ><input type=text name="txtSpecimenOther" size=35 value="<%=objRS("SpecimenOther")%>" ></td>

						</tr>

						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" colspan="2">Conversion from Laparoscopic to Open:
							<input type=radio name=txtConversion value="Yes" <% If objRS("Conversion")="Yes" Then Response.Write "CHECKED"%>>Yes
							<input type=radio name=txtConversion value="No" <% If objRS("Conversion")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td bgcolor="#dbdbdb">Reason aborted:</td>
							<td ><input type=text name="txtReasonAborted" size=30 value="<%=objRS("ReasonAborted")%>"></td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td  bgcolor="#dbdbdb">Type of Incision:</td>
							<td ><Select name=txtIncisionType>
											<Option <% If objRS("IncisionType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("IncisionType")="Flank" Then Response.Write "Selected"%>>Flank
											<Option <% If objRS("IncisionType")="Subcostal" Then Response.Write "Selected"%>>Subcostal
											<Option <% If objRS("IncisionType")="Midline" Then Response.Write "Selected"%>>Midline
											</Select>
											Other: <input type=text name="txtIncisionTypeOther" size=20 value="<%=objRS("IncisionTypeOther")%>"></td>
							<td bgcolor="#dbdbdb">Surgical Area:</td>
							<td ><Select name=txtSurgicalArea>
											<Option <% If objRS("SurgicalArea")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("SurgicalArea")="Intraperitioneal" Then Response.Write "Selected"%>>Intraperitioneal
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" >Other</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY Code", Oconn, 1, 3
								%>
							<td colspan="3"><select name=txtProc1>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Code")%>" <% If objRS("Proc1")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" >Procedures:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY Code", Oconn, 1, 3
								%>
							<td colspan="3"><select name=txtProc2>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Code")%>" <% If objRS("Proc2")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr>
								<td><font face="Arial Black">Donor ABO Checked By:</font>

								<%If Len(objRS("ABOCheck1"))>0 then%>
								<%=objRS("ABOCheck1")%>
								<input type=hidden name="txtABOCheck1" value="<%=objRS("ABOCheck1")%>" >
								<%Else%>
								<input type=text name="txtABOCheck1" size=10 value="<%=objRS("ABOCheck1")%>" >
								<%end if%>
								and
								<%If Len(objRS("ABOCheck2"))>0 then%>
								<%=objRS("ABOCheck2")%>
								<input type=hidden name="txtABOCheck2" value="<%=objRS("ABOCheck2")%>" >
								<%Else%>
								<input type=text name="txtABOCheck2" size=10 value="<%=objRS("ABOCheck2")%>" >
								<%end if%>
								on
								<%If Len(objRS("ABOCheckDate"))>0 then %>
								<%=objRS("ABOCheckDate")%>
								<input type=hidden name="txtABOCheckDate" value="<%=objRS("ABOCheckDate")%>" >
								<%Else%>
								<input type=text name="txtABOCheckDate" size=20 value="<%=objRS("ABOCheckDate")%>">
								<%end If%>
								</td></tr>
							</table>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="20%"><p><font face="Arial Black">Surgical Team</font></p></td>
							<td width="18%" bgcolor="#dbdbdb">Primary Surgeon</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings where Surgeon = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td width="22%"><select name=cboSurgeon1ID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("Surgeon1ID")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td width="20%" bgcolor="#dbdbdb">Secondary Surgeon</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings where Surgeon = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td width="20%"><select name=cboSurgeon2ID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("Surgeon2ID")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select>
							<input type=checkbox name="txtScrubbed1" value=1  <%if objRS("Scrubbed1") then Response.Write "CHECKED"%>>Assisted due to lack of qualified resident</td>
						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Resident Name</td>
							<td><input type=text name="txtResidentName" size=15 value="<%=objRS("ResidentName")%>"></td>
							<td bgcolor="#dbdbdb">Other Name</td>
							<td><input type=text name="txtOtherSurgeon" size=15 value="<%=objRS("OtherSurgeon")%>"></td>
						</tr>

					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td width="20%"><p><font face="Arial Black">Surgical Management</font></p></td>

							<td colspan="2" bgcolor="#dbdbdb">Other Findings</td>
							<td colspan="4" ><textarea rows=20 cols=60 name=txtFindings ><%=objRS("Findings")%></textarea>
							</td>
					</tr>
					<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb">Estimated Blood Loss</td>
							<td  ><input type=text name="txtBloodLoss" size=2 value="<%=objRS("BloodLoss")%>"> ccs</td>
							<td>X Clamp Time: <input type=text name="txtXClampTime" size=5 value="<%=objRS("XClampTime")%>"></td>
							<td  bgcolor="#dbdbdb">Was blood transfused?</td>
							<td colspan="1">
							<input type=radio name=txtTransfused value="Yes" <% If objRS("Transfused")="Yes" Then Response.Write "CHECKED"%>>Yes
							<input type=radio name=txtTransfused value="No" <% If objRS("Transfused")="No" Then Response.Write "CHECKED"%>>No
							</td>
					</tr>
						<tr><td></td>
							<td>If Yes,</td>
							<td colspan="5" >PRBC<input type=text name="txtPRBC" size=5 value="<%=objRS("PRBC")%>">ccs,
							whole blood<input type=text name="txtWholeBlood" size=5 value="<%=objRS("WholeBlood")%>">ccs,
							FFP<input type=text name="txtFFP" size=5 value="<%=objRS("FFP")%>">ccs,
							Plts<input type=text name="txtPlts" size=5 value="<%=objRS("Plts")%>">ccs,
							Cell-Saver Blood<input type=text name="txtCellSaver" size=5 value="<%=objRS("CellSaver")%>">ccs
							</td>
					</tr>

					<tr></tr>
						<tr><td></td>
							<td  bgcolor="#dbdbdb">Condition</td>
							<td colspan="2"><Select name=txtCondition>
											<Option <% If objRS("Condition")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Condition")="Stable" Then Response.Write "Selected"%>>Stable
											<Option <% If objRS("Condition")="Unstable" Then Response.Write "Selected"%>>Unstable
											</Select></td>
							<td  bgcolor="#dbdbdb">Disposition</td>
							<td colspan="2"><Select name=txtDisposition>
											<Option <% If objRS("Disposition")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Disposition")="ICU" Then Response.Write "Selected"%>>ICU
											<Option <% If objRS("Disposition")="Recovery room" Then Response.Write "Selected"%>>Recovery room
											<Option <% If objRS("Disposition")="Hospital room" Then Response.Write "Selected"%>>Hospital room
											</Select></td>
					</tr>
					<tr></tr>
					<tr><td width="20%"><p><font face="Arial Black">Other Considerations</font></p></td>
							<td colspan="6"><textarea rows=20 cols=60 name=txtConsiderations ID="Textarea1"><%=objRS("Considerations")%></textarea></td>

						</tr>
					</table>
					<hr color="#191995">


		<%			'Verify user access rights

					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= False
					Set UserRS1=Server.CreateObject("ADODB.recordset")
					Set UserRS1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "' and (Job = 'MD' or Job ='Nurse') and Inactive = 0")

                    If not UserRS1.EOF then
                    FullAccess= True
                    End if
					UserRS1.Close
					Set UserRS1=Nothing
						%>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>

							<td >
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="Save">
							<Input Type="reset" Value="Reset">
							<%End if%>
							</form></td>

						</tr>
					</table>


			<font face="Arial Black">Living Liver Procurement Note</font>
			<%if Len(Authenticator)>0 then%>
			<br>Authenticated by <%=Authenticator%> on <%=AuthenticatorDate%>
			<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>
			<br>
			<%End If%>
			<table><tr>
					<td><form target="report" action="../reports/LProcurmtNote.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
					<input type=submit name=btnSubmit value="Printable" ></form></td>

				<%If UserRS("username")=Attending  then%>
					<td><form target="report" action="../reports/LProcurmtNoteMind.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form4">
					<input type=submit name=btnSubmit value="Preview and Authenticate" ></form></td>
				<%End IF%>
				</tr>
				</table>

					<br>


				<%


		'Close and dereference database objects
					UserRS.Close
					Set UserRS=Nothing

				objRS.Close
				Set objRS = Nothing


       End If

       objRS5.Close
	Set objRS5 = Nothing



' *******************************************************************************************************
' * Step3: Update Referral status in Workup table of each referral for the patient
' *******************************************************************************************************
	Else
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
					'objCmd5.Execute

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
					'objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing

				End If

					objRS4.Close
					Set objRS4 = Nothing
		End If

		If Len(objRS("PancreasType"))>0 then
				strSQL4 = "Select * from Events Where PatientID =" & Request.QueryString ("ID") &" and ( Type='Pancreas graft loss') and EventDate>'"&objRS("TxDate")&"' "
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
					'objCmd5.Execute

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
					'objCmd5.Execute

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
					'objCmd5.Execute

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
					'objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing

				End If

					objRS4.Close
					Set objRS4 = Nothing
		End If

		If Len(objRS("IntestineType"))>0 then
				strSQL4 = "Select * from Events Where PatientID =" & Request.QueryString ("ID") &" and Type='Intestine graft loss' and EventDate>'"&objRS("TxDate")&"' "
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
					'objCmd5.Execute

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
					'objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing

				End If

					objRS4.Close
					Set objRS4 = Nothing
		End If

					If not Len(objRS("DeathDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Died'"
					ElseIf 	objRS("Decision")="Denied"  or not Len(objRS("Transferred"))=0 Then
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
' * Step2: Display the referrals list of a selected patient from scrollbar
' *******************************************************************************************************
				If Request.Form("Action") = "Add Transplant" Then

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.form("txtRefID")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

						adCmdText = 1
						'Start building the SQL string

						strInsert = "Insert into Transplants (PatientID, ReferralID, TxDate"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", " &CStr(Request.Form("txtRefID")) & ", '"&CStr(Request.Form("txtTxDate"))& "' "
					If not objRS.EOF then
						'Add the value if present
						If Len(objRS("cmHeight"))>0 Then
						strInsert = strInsert & ", TxHeight"
						strValues = strValues &", "&Round(objRS("cmHeight"),0)
						End If

						If Len(objRS("kgWeight"))>0 Then
						strInsert = strInsert & ", TxWeight"
						strValues = strValues &", "& objRS("kgWeight")
						End If

						If Len(objRS("EPTSScore"))>0 Then
						strInsert = strInsert & ", EPTSScore"
						strValues = strValues &", "&Round(objRS("EPTSScore"),0)
						End If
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

						Dim maxnum
						'Get autonumber field value of record just inserted
						strSQL="SELECT Max(TxID) AS maxnum FROM Transplants"
						Set objRS3 = oConn.Execute(strSQL)
						maxnum = objRS3("maxnum").Value
						Set objRS3 = Nothing

						adCmdText = 1

						Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute

						If objRS("Organ")="Liver" Then

							'Start building the SQL string
							strInsert = "Insert into TxLClinical (TxID"
							strValues = "Values (" &CStr(maxnum) & " "

							'Create the command object
							Set objCmd = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							Set objCmd.ActiveConnection = oConn
							objCmd.CommandText = strInsert &") "& strValues &")"
							objCmd.CommandType = adCmdText

							'Execute the command
							objCmd.Execute
							'Close and dereference database objects
							Set objCmd = Nothing


							'Sent notification email

						        Set myMail=CreateObject("CDO.Message")
							        myMail.Subject="MAX: Recent Transplant"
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

							        If objRS1.EOF then
								        ProviderSection="None"
							        Else
								        ProviderSection=""
								        Do While Not objRS1.EOF

								        ProviderSection=ProviderSection & objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
								        if len(objRS1("Address1"))>0 then ProviderSection=ProviderSection & vbCrlf & objRS1("Address1")
								        if len(objRS1("Address2"))>0 then ProviderSection=ProviderSection & vbCrlf & objRS1("Address2")
								        ProviderSection=ProviderSection & vbCrlf & objRS1("City")&", "&objRS1("State")&" "&objRS1("Zip")
								        ProviderSection=ProviderSection & vbCrlf & "Phone: "&objRS1("Phone")
								        ProviderSection=ProviderSection & vbCrlf & "Email: "&objRS1("Email")
								        ProviderSection=ProviderSection & vbCrlf & " "&objRS1("Comments")& vbCrlf & vbCrlf

								        objRS1.MoveNext
								        Loop


							        End IF


							        myMail.TextBody=objRS("LastName")&", "&objRS("FirstName")&" U"&objRS("HospitalNum")&" received a liver transplant on "&Request.Form("txtTxDate")&_
							        vbCrlf&vbCrlf&"Notify their referring physicians:"&_
							        vbCrlf&ProviderSection

							        Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							        objRS3.Open "Select  email  from qNurseEmail where ReferralID='" &Request.Form("txtRefID")&"' ", Oconn, 1, 3
							        If Len(objRS3("Email"))>0 then

							        myMail.To=objRS3("Email")&"; kwicks@uw.edu"
							        'myMail.To="mpeccoud@u.washington.edu"
							        myMail.Send

							        End If

							        objRS3.Close
							        Set objRS3 = Nothing
							        set myMail=nothing


						 'Sent Pharmacist notification email

						        Set myMail=CreateObject("CDO.Message")
							        myMail.Subject="MAX: Insurance Assessment"
							        myMail.From=Session("user_id")&"@u.washington.edu"
							        myMail.Cc="eclemens@uw.edu; sprinkle@uw.edu; lydsun@uw.edu"

							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							        'Name or IP of Remote SMTP Server
							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							        'Server port (typically 25)
							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							        myMail.Configuration.Fields.Update

							        myMail.TextBody=objRS("LastName")&", "&objRS("FirstName")&" U"&objRS("HospitalNum")&" received a liver transplant on "&Request.Form("txtTxDate")&_
							        vbCrlf&vbCrlf&"Please check copays/pa requirement/specialty pharmacy requirement for the following medications:"&_
							        vbCrlf&vbCrlf&"valganciclovir 450mg #120 / 30"&_
							        vbCrlf&vbCrlf&"tacrolimus 1mg #120 / 30"&_
							        vbCrlf&vbCrlf&"mycophenolate mofetil 500mg #60 / 30 "&_
							        vbCrlf&vbCrlf&"Thank you!"


							        myMail.To="ptassts@uw.edu; ssulliv1@uw.edu; pbayou@uw.edu"
							        'myMail.To="mpeccoud@u.washington.edu"
							        myMail.Send

							        set myMail=nothing



					    ElseIf objRS("Organ")="Intestine" Then

							'Start building the SQL string
							strInsert = "Insert into TxIClinical (TxID"
							strValues = "Values (" &CStr(maxnum) & " "

							'Create the command object
							Set objCmd = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							Set objCmd.ActiveConnection = oConn
							objCmd.CommandText = strInsert &") "& strValues &")"
							objCmd.CommandType = adCmdText

							'Execute the command
							objCmd.Execute
							'Close and dereference database objects
							Set objCmd = Nothing


							'Sent notification email

						        Set myMail=CreateObject("CDO.Message")
							        myMail.Subject="MAX: Recent Transplant"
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

							        If objRS1.EOF then
								        ProviderSection="None"
							        Else
								        ProviderSection=""
								        Do While Not objRS1.EOF

								        ProviderSection=ProviderSection & objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
								        if len(objRS1("Address1"))>0 then ProviderSection=ProviderSection & vbCrlf & objRS1("Address1")
								        if len(objRS1("Address2"))>0 then ProviderSection=ProviderSection & vbCrlf & objRS1("Address2")
								        ProviderSection=ProviderSection & vbCrlf & objRS1("City")&", "&objRS1("State")&" "&objRS1("Zip")
								        ProviderSection=ProviderSection & vbCrlf & "Phone: "&objRS1("Phone")
								        ProviderSection=ProviderSection & vbCrlf & "Email: "&objRS1("Email")
								        ProviderSection=ProviderSection & vbCrlf & " "&objRS1("Comments")& vbCrlf & vbCrlf

								        objRS1.MoveNext
								        Loop


							        End IF


							        myMail.TextBody=objRS("LastName")&", "&objRS("FirstName")&" U"&objRS("HospitalNum")&" received an intestine transplant on "&Request.Form("txtTxDate")&_
							        vbCrlf&vbCrlf&"Notify their referring physicians:"&_
							        vbCrlf&ProviderSection

							        Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							        objRS3.Open "Select  email  from qNurseEmail where ReferralID='" &Request.Form("txtRefID")&"' ", Oconn, 1, 3
							        If Len(objRS3("Email"))>0 then

							        myMail.To=objRS3("Email")&"; kwicks@uw.edu"
							        'myMail.To="mpeccoud@u.washington.edu"
							        'myMail.To=objRS3("Email")
							        myMail.Send

							        End If

							        objRS3.Close
							        Set objRS3 = Nothing
							        set myMail=nothing


							   'Sent Pharmacist notification email

						        Set myMail=CreateObject("CDO.Message")
							        myMail.Subject="MAX: Insurance Assessment"
							        myMail.From=Session("user_id")&"@u.washington.edu"
							        myMail.Cc="eclemens@uw.edu; sprinkle@uw.edu; lydsun@uw.edu"

							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							        'Name or IP of Remote SMTP Server
							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							        'Server port (typically 25)
							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							        myMail.Configuration.Fields.Update

							        myMail.TextBody=objRS("LastName")&", "&objRS("FirstName")&" U"&objRS("HospitalNum")&" received an intestine transplant on "&Request.Form("txtTxDate")&_
							        vbCrlf&vbCrlf&"Please check copays/pa requirement/specialty pharmacy requirement for the following medications:"&_
							        vbCrlf&vbCrlf&"valganciclovir 450mg #30 / 30"&_
							        vbCrlf&vbCrlf&"tacrolimus 1mg #120 / 30"&_
							        vbCrlf&vbCrlf&"mycophenolate mofetil 500mg #60 / 30 "&_
							        vbCrlf&vbCrlf&"Thank you!"


							        myMail.To="ptassts@uw.edu; ssulliv1@uw.edu; pbayou@uw.edu"
							        'myMail.To="mpeccoud@u.washington.edu"
							        myMail.Send

							        set myMail=nothing


						ElseIf objRS("Organ")="Kidney" or objRS("Organ")="Kidney&Pancreas" Then
							'Start building the SQL string
							strInsert = "Insert into TxKClinical (TxID"
							strValues = "Values (" &CStr(maxnum) & " "

							'Create the command object
							Set objCmd = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							Set objCmd.ActiveConnection = oConn
							objCmd.CommandText = strInsert &") "& strValues &")"
							objCmd.CommandType = adCmdText

							'Execute the command
							objCmd.Execute
							'Close and dereference database objects
							Set objCmd = Nothing


							                'Sent notification email

					                Set myMail=CreateObject("CDO.Message")
							                myMail.Subject="MAX: Recent Transplant"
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

							                If objRS1.EOF then
								                ProviderSection="None"
							                Else
								                ProviderSection=""
								                Do While Not objRS1.EOF

								                ProviderSection=ProviderSection & objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
								                if len(objRS1("Address1"))>0 then ProviderSection=ProviderSection & vbCrlf & objRS1("Address1")
								                if len(objRS1("Address2"))>0 then ProviderSection=ProviderSection & vbCrlf & objRS1("Address2")
								                ProviderSection=ProviderSection & vbCrlf & objRS1("City")&", "&objRS1("State")&" "&objRS1("Zip")
								                ProviderSection=ProviderSection & vbCrlf & "Phone: "&objRS1("Phone")
								                ProviderSection=ProviderSection & vbCrlf & "Email: "&objRS1("Email")
								                ProviderSection=ProviderSection & vbCrlf & " "&objRS1("Comments")& vbCrlf & vbCrlf

								                objRS1.MoveNext
								                Loop

                          	                End IF



							                myMail.TextBody=objRS("LastName")&", "&objRS("FirstName")&" U"&objRS("HospitalNum")&" received a "&objRS("Organ")&" transplant on "&Request.Form("txtTxDate")&_
							                vbCrlf&vbCrlf&"Notify their referring physicians:"&_
							                vbCrlf&ProviderSection



							                Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							                objRS3.Open "Select  email  from qNurseEmail where ReferralID='" &Request.Form("txtRefID")&"' ", Oconn, 1, 3
							                If Len(objRS3("Email"))>0 then

							                    myMail.To=objRS3("Email")&"; kamis@u.washington.edu; chavilan@u.washington.edu; laurstap@u.washington.edu; hchen1@u.washington.edu; jharder@u.washington.edu; mkr9@uw.edu; zorneb@u.washington.edu; kwicks@uw.edu"
                    							'myMail.To="mpeccoud@u.washington.edu"


							                myMail.Send

							                End If

							                objRS3.Close
							                Set objRS3 = Nothing
							                set myMail = Nothing

							                'Sent Pharmacist notification email

						        Set myMail=CreateObject("CDO.Message")
							        myMail.Subject="MAX: Insurance Assessment"
							        myMail.From=Session("user_id")&"@u.washington.edu"
							        myMail.Cc="eclemens@uw.edu; sprinkle@uw.edu; lydsun@uw.edu"

							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							        'Name or IP of Remote SMTP Server
							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							        'Server port (typically 25)
							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							        myMail.Configuration.Fields.Update

							        myMail.TextBody=objRS("LastName")&", "&objRS("FirstName")&" U"&objRS("HospitalNum")&" received a "&objRS("Organ")&" transplant on "&Request.Form("txtTxDate")&_

							        vbCrlf&vbCrlf&"Please check copays/pa requirement/specialty pharmacy requirement for the following medications:"&_
							        vbCrlf&vbCrlf&"valganciclovir 450mg #30 / 30"&_
							        vbCrlf&vbCrlf&"tacrolimus 1mg #120 / 30"&_
							        vbCrlf&vbCrlf&"mycophenolic acid 720mg #60 / 30  "&_
							        vbCrlf&vbCrlf&"Thank you!"


							        myMail.To="ptassts@uw.edu; ssulliv1@uw.edu; pbayou@uw.edu"
							        'myMail.To="mpeccoud@u.washington.edu"
							        myMail.Send

							        set myMail=nothing


				                'sent email if patient on SOLIRIS

				                        If InStr(objRS("Alert"),"Eculizumab")>0 or InStr(objRS("Alert"),"Soliris")>0  then

				                            Set myMail2=CreateObject("CDO.Message")
							                myMail2.Subject="MAX: Recent Transplant - SOLIRIS Patient"
							                myMail2.From=Session("user_id")&"@u.washington.edu"
							                myMail2.Cc=Session("user_id")&"@u.washington.edu"

							                myMail2.Configuration.Fields.Item _
							                ("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							                'Name or IP of Remote SMTP Server
							                myMail2.Configuration.Fields.Item _
							                ("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							                'Server port (typically 25)
							                myMail2.Configuration.Fields.Item _
							                ("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							                myMail2.Configuration.Fields.Update


							                myMail2.TextBody=objRS("LastName")&", "&objRS("FirstName")&" U"&objRS("HospitalNum")&" received a "&objRS("Organ")&" transplant on "&Request.Form("txtTxDate")&" may need soliris - check with attending"



							                Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							                objRS3.Open "Select  email  from qNurseEmail where ReferralID='" &Request.Form("txtRefID")&"' ", Oconn, 1, 3
							                If Len(objRS3("Email"))>0 then


							                    myMail2.To=objRS3("Email")&"; chavilan@u.washington.edu; mkr9@uw.edu; laurstap@u.washington.edu; hchen1@u.washington.edu"
                    							'myMail2.To="mpeccoud@u.washington.edu"

							                myMail2.Send

						                    End If

							                objRS3.Close
							                Set objRS3 = Nothing
							                set myMail2=nothing
                                End If


						ElseIf objRS("Organ")="Pancreas" or objRS("Organ")="Kidney&Pancreas" Then
							'Start building the SQL string
							strInsert = "Insert into TxPClinical (TxID"
							strValues = "Values (" &CStr(maxnum) & " "

							'Create the command object
							Set objCmd = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							Set objCmd.ActiveConnection = oConn
							objCmd.CommandText = strInsert &") "& strValues &")"
							objCmd.CommandType = adCmdText

							'Execute the command
							objCmd.Execute
							'Close and dereference database objects
							Set objCmd = Nothing



							'Sent notification email

					                Set myMail=CreateObject("CDO.Message")
							                myMail.Subject="MAX: Recent Transplant"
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

							                If objRS1.EOF then
								                ProviderSection="None"
							                Else
								                ProviderSection=""
								                Do While Not objRS1.EOF

								                ProviderSection=ProviderSection & objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
								                if len(objRS1("Address1"))>0 then ProviderSection=ProviderSection & vbCrlf & objRS1("Address1")
								                if len(objRS1("Address2"))>0 then ProviderSection=ProviderSection & vbCrlf & objRS1("Address2")
								                ProviderSection=ProviderSection & vbCrlf & objRS1("City")&", "&objRS1("State")&" "&objRS1("Zip")
								                ProviderSection=ProviderSection & vbCrlf & "Phone: "&objRS1("Phone")
								                ProviderSection=ProviderSection & vbCrlf & "Email: "&objRS1("Email")
								                ProviderSection=ProviderSection & vbCrlf & " "&objRS1("Comments")& vbCrlf & vbCrlf

								                objRS1.MoveNext
								                Loop

                          	                End IF



							                myMail.TextBody=objRS("LastName")&", "&objRS("FirstName")&" U"&objRS("HospitalNum")&" received a "&objRS("Organ")&" transplant on "&Request.Form("txtTxDate")&_
							                vbCrlf&vbCrlf&"Notify their referring physicians:"&_
							                vbCrlf&ProviderSection



							                Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							                objRS3.Open "Select  email  from qNurseEmail where ReferralID='" &Request.Form("txtRefID")&"' ", Oconn, 1, 3
							                If Len(objRS3("Email"))>0 then

							                    myMail.To=objRS3("Email")&"; kamis@u.washington.edu; chavilan@u.washington.edu; laurstap@u.washington.edu; hchen1@u.washington.edu; jharder@u.washington.edu; mkr9@uw.edu; zorneb@u.washington.edu; kwicks@uw.edu"
                    							'myMail.To="mpeccoud@u.washington.edu"


							                myMail.Send

							                End If

							                objRS3.Close
							                Set objRS3 = Nothing
							                set myMail = Nothing


							                  Set myMail=CreateObject("CDO.Message")
							        myMail.Subject="MAX: Insurance Assessment"
							        myMail.From=Session("user_id")&"@u.washington.edu"
							        myMail.Cc="eclemens@uw.edu; sprinkle@uw.edu; lydsun@uw.edu"

							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							        'Name or IP of Remote SMTP Server
							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							        'Server port (typically 25)
							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							        myMail.Configuration.Fields.Update

							        myMail.TextBody=objRS("LastName")&", "&objRS("FirstName")&" U"&objRS("HospitalNum")&" received a "&objRS("Organ")&" transplant on "&Request.Form("txtTxDate")&_

							        vbCrlf&vbCrlf&"Please check copays/pa requirement/specialty pharmacy requirement for the following medications:"&_
							        vbCrlf&vbCrlf&"valganciclovir 450mg #30 / 30"&_
							        vbCrlf&vbCrlf&"tacrolimus 1mg #120 / 30"&_
							        vbCrlf&vbCrlf&"mycophenolic acid 720mg #60 / 30  "&_
							        vbCrlf&vbCrlf&"Thank you!"


							        myMail.To="ptassts@uw.edu; ssulliv1@uw.edu; pbayou@uw.edu"
							        'myMail.To="mpeccoud@u.washington.edu"
							        myMail.Send

							        set myMail=nothing


				                'sent email if patient on SOLIRIS

				                        If InStr(objRS("Alert"),"Eculizumab")>0 or InStr(objRS("Alert"),"Soliris")>0  then

				                            Set myMail2=CreateObject("CDO.Message")
							                myMail2.Subject="MAX: Recent Transplant - SOLIRIS Patient"
							                myMail2.From=Session("user_id")&"@u.washington.edu"
							                myMail2.Cc=Session("user_id")&"@u.washington.edu"

							                myMail2.Configuration.Fields.Item _
							                ("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							                'Name or IP of Remote SMTP Server
							                myMail2.Configuration.Fields.Item _
							                ("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							                'Server port (typically 25)
							                myMail2.Configuration.Fields.Item _
							                ("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							                myMail2.Configuration.Fields.Update


							                myMail2.TextBody=objRS("LastName")&", "&objRS("FirstName")&" U"&objRS("HospitalNum")&" received a "&objRS("Organ")&" transplant on "&Request.Form("txtTxDate")&" may need soliris - check with attending"



							                Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							                objRS3.Open "Select  email  from qNurseEmail where ReferralID='" &Request.Form("txtRefID")&"' ", Oconn, 1, 3
							                If Len(objRS3("Email"))>0 then


							                    myMail2.To=objRS3("Email")&"; chavilan@u.washington.edu; mkr9@uw.edu; laurstap@u.washington.edu; hchen1@u.washington.edu"
                    							'myMail2.To="mpeccoud@u.washington.edu"

							                myMail2.Send

						                    End If

							                objRS3.Close
							                Set objRS3 = Nothing
							                set myMail2=nothing
                                End If


						ElseIf objRS("Organ")="Pancreas Islet" or objRS("Organ")="Kidney&Pancreas Islet" Then
							'Start building the SQL string
							strInsert = "Insert into TxIsletClinical (TxID, DonorNumber"
							strValues = "Values (" &CStr(maxnum) & ", 1 "

							'Create the command object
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
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing

				'MELD Score Exception patient need to sent in the Post-tx path report to the UNOS Policy Compliance Department
				 'Add just one reminder
					If objRS("HCCCriteria")="Yes" or Len(objRS("ExceptionDx"))>0 then
						'Set required variables
						adCmdText = 1

						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date&"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'UNOS reporting: post-transplant pathology report to the UNOS Policy Compliance Department'"

						'Create the command object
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


				'6 months follow-up reminder
						'Add one reminder for 6month follow-up then reminder is added when this one gets deleted in Reminder Screen until post-tx status ends.

						'Set required variables
						'adCmdText = 1

						'Start building the SQL string
						'strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						'strValues = "Values (" &Request.QueryString("ID")& _
						'			",'"&DateAdd("m", 6, CDate(Request.Form("txtTxDate")))&"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Patient needs 6 months follow-up visit'"

						'Create the command object
						'Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						'Set objCmd.ActiveConnection = oConn
						'objCmd.CommandText = strInsert &") "& strValues &")"
						'objCmd.CommandType = adCmdText

						'Execute the command
						'objCmd.Execute
						'Close and dereference database objects
						'Set objCmd = Nothing

						If objRS("EBVIgG")="Negative" then
							'3 months post-tx reminder
							'Add one reminder for 3month post-tx to call Ajit when recipient EBVIgG negative .

							'Set required variables
							adCmdText = 1

							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
							strValues = "Values (" &Request.QueryString("ID")& _
									",'"&DateAdd("m", 3, CDate(Request.Form("txtTxDate")))&"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Call Ajit, patient is EBVIgG negative and 3 months post-tx.'"

							'Create the command object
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

		' if TB treatment required for post tx care in ID screen insert an ID review


		                Set objRS1 =  Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select  TBPostTxTreat,EBVPostTxTreat, CMVAb, PatientID from IDClinical where (PatientID =" & Request.QueryString("ID")&")  ", oConn, 1, 3
                       if not objRS1.EOF then


                        If objRS1("TBPostTxTreat")="Yes" then

		                'Start building the SQL string
						strInsert = "Insert into IDReview (PatientID"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

						strInsert = strInsert & ", CultureDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtTxDate"))&"' "


						strInsert = strInsert & ", Result"
						strValues = strValues &", 'Post transplant TB treatment required' "

						strInsert = strInsert & ", Removed"
						strValues = strValues &", '0' "

						'Create the command object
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


						If objRS1("EBVPostTxTreat")="Yes" then

		                'Start building the SQL string
						strInsert = "Insert into IDReview (PatientID"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

						strInsert = strInsert & ", CultureDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtTxDate"))&"' "


						strInsert = strInsert & ", Result"
						strValues = strValues &", 'Post transplant EBV consult required' "

						strInsert = strInsert & ", Removed"
						strValues = strValues &", '0' "

						'Create the command object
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


		'Insert a procedure in OtherProc table
						strInsert = "Insert into OtherProc (PatientID, ServiceDate, Location, InOut"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '"&CStr(Request.Form("txtTxDate"))& "', 'UWMC', 'In' "
					If not objRS.EOF then
						'Add the value if present
						If objRS("Organ")="Liver" or objRS("Organ")="Intestine" Then
						strInsert = strInsert & ", PrimDx"
						strValues = strValues &", '"& objRS("PrimDx")&"'"
						Else
						strInsert = strInsert & ", PrimDx"
						strValues = strValues &", '"& objRS("KPrimDx")&"'"
						End If

						'Add the value if present
						If objRS("Organ")="Liver" or objRS("Organ")="Intestine" Then
						strInsert = strInsert & ", SecDx"
						strValues = strValues &", '"& objRS("SecDx")&"'"
						Else
						strInsert = strInsert & ", SecDx"
						strValues = strValues &", '"& objRS("PPrimDx")&"'"
						End If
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


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

					End If
' *******************************************************************************************************
' * Step4: Display the tx list
' *******************************************************************************************************

					'Verify user access rights

					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing


					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qOnlyTx"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute%>

					<p>Select a Transplant Date for corresponding Transplant information</p>
							<Table border=1 >
							<th  bgcolor="#dbdbdb" align="center">Transplant Date<font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Referral Date<font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Organ Type</th>
							<th bgcolor="#dbdbdb" align="center">RN</th>
							<th bgcolor="#dbdbdb" align="center">Referral Status</th>
							<th bgcolor="#dbdbdb" align="center">Admit Date</th>

					<%If FullAccess then%>
							<TR>

							<form onsubmit="return formvalidation(this)" action="transplant.asp?Referral=<%=Request.Form ("txtRefID")%>&ID=<%=Request.QueryString("ID")%>" method="post" name="frmAdd">
							<input type="hidden" name="Action" value="Add Transplant">
							<TD align="center"><input type=text name="txtTxDate" onBlur="validate_date(this,'TxDate')" maxlength=10 size=10></TD>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" and (NephrologyOnly=0 or NephrologyOnly is null  )  and Status <> 'Inactive' ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<TD colspan="3" align="center">
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							</TD>
							<TD colspan="2" align="center">

									<Input type="submit" name=btnSubmit value="Add Transplant">
                            </form>
							</TD>
							</TR>

						<%End If%>
							<%
							Do While not objRS.EOF%>


							<TR>
							<TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=tx&page=vbs/transplant/logistic.asp&Referral=<%=objRS("ReferralID")%>&ID=<%=objRS("PatientID")%>&Tx=<%=objRS("TxID")%>&MRN=U<%=objRS("HospitalNum")%>><%=objRS("TxDate")%></a></TD>
							<TD align="center"><%=objRS("ReferralDate")%> &nbsp; </TD>
							<TD align="center"><%=objRS("Organ")%> &nbsp; </TD>
							<TD align="center"><%=Left(objRS("EmployFName"),1)&""&objRS("EmployMInitial")&""&Left(objRS("EmployLName"),1)%> &nbsp; </TD>
							<TD align="center"><%=objRS("Status")%> &nbsp; </TD>
							<TD align="center"><%=objRS("AdmitDate")%> &nbsp; </TD>
							</TR>
							<%objRS.MoveNext
							Loop%>

							</table>
						<%objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing


					if Session("user_id")="mpeccoud" or Session("user_id")="baktha" or Session("user_id")="ynguyen6" then %>
					<br /><br /><form target="report" action="ABOVerificationForm.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
					<input type=submit name=btnSubmit value="Verification of Donor & Recipient ABO Form" ID="Submit15">
					</form>
					<%End if
		End If

					objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</td>
			</tr>
		</table>
	</body>

</html>

