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
			

		<% 'Declare variables needed
					Dim strInsert
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim objParm2
					Dim objParm
					Dim oConn
					Dim objConn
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
					Dim objCmd5
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim strSQL3
					Dim strSQL4
					Dim strSQL5
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function%>

				<%Set oConn = Server.CreateObject("ADODB.connection")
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
					
	If Request.Form("Action") = "Update" Then
	
					'Set required variables
				adCmdText = 1

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from Workup where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

				Do While not objRS1.EOF
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Workup SET "

					strSQL = strSQL & "WLastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtTransferred"&objRS1("ReferralID")))=0 Then
						strSQL = strSQL & ", Transferred = Null"
					Else
						strSQL = strSQL & ", Transferred = '"
						strSQL = strSQL & Cstr(Request.Form("txtTransferred"&objRS1("ReferralID"))) & "'"
					End If
					strSQL = strSQL & ", TransferList = '" &Cstr(Request.Form("txtTransferList"&objRS1("ReferralID"))) & "'"
					strSQL = strSQL & ", TransferReason = '" &Cstr(newstr(Request.Form("txtTransferReason"&objRS1("ReferralID")))) & "'"
					

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & objRS1("ReferralID")&") "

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
	
	End IF				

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

				strSQL5 = "Select * from KDonorProc Where PatientID =" & Request.QueryString ("ID") &" and OpDate>'1/1/1980' "
				Set objRS5 = Server.CreateObject("ADODB.Recordset")
				objRS5.Open strSQL5, Oconn, 1, 3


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
if objRS2("PatientType")="Outside Tx" then
Else
					If not Len(objRS("DeathDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Died'"
					ElseIf 	objRS("Decision")="Denied" or not Len(objRS("Transferred"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Inactive'"
					ElseIf 	not Len(objRS("Failure"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Graft Failure'"
					ElseIf not Len(objRS("TxDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Transplanted'"
					ElseIf (not objRS1.EOF and objRS("Organ")="Liver") or (not objRS1.EOF and objRS("Organ")="Kidney") or (not objRS1.EOF and objRS("Organ")="Kidney/Pancreas") or (not objRS5.EOF) Then
						strSQL = "UPDATE Workup SET Status = 'Donated'"
					ElseIf (not objRS3.EOF and not Len(objRS3("StopDate"))=0) Then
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

End If

				objRS3.Close
				Set objRS3 = Nothing

				objRS.MoveNext
				Loop

				objRS1.Close
					Set objRS1 = Nothing
				objRS5.Close
				Set objRS5 = Nothing


				objRS.Close
				Set objRS = Nothing
				Set objParm = Nothing
				Set objCmd = Nothing
' *******************************************************************************************************
' * Step2: Display the referrals list of a selected patient from scrollbar
' *******************************************************************************************************


					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qPreTx"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute
					
					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing

					%>

				<form action="inactiveReferral.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay >
							<input type="hidden" name="Action" value="Update" >
		
				<Table border=1 >
						<th  bgcolor="#dbdbdb" align="center">Referral Date </th>
						<th bgcolor="#dbdbdb" align="center">Organ Type </th>
						<%If objRS.EOF then%>

						<%ElseIf objRS("PatientType")="Donor" Then%>
							<th bgcolor="#dbdbdb" align="center">Referral Status</th>
							<th bgcolor="#dbdbdb" align="center">Inactive Date <font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Reason</th>
							<th bgcolor="#dbdbdb" align="center">Other Reason</th>
						<%Else%>

						<th bgcolor="#dbdbdb" align="center">Referral Status</th>
						<th bgcolor="#dbdbdb" align="center">Inactive Date <font color="Red">*</font></th>
						<th bgcolor="#dbdbdb" align="center">Reason</th>
						<th bgcolor="#dbdbdb" align="center">Other Reason</th>
						<%End If%>
						<%Do While not objRS.EOF%>
						<TR>
						<TD align="center"><%=objRS("ReferralDate")%></TD>
						<TD align="center"><%=objRS("Organ")%> &nbsp; </TD>
						<%If objRS("PatientType")="Donor" Then%>
							<TD align="center"><%=objRS("Status")%> &nbsp; </TD>
							<TD align="center"><input type=text name=txtTransferred<%=objRS("ReferralID")%> size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("Transferred")%> ></TD>
							<TD align="center"><Select name=txtTransferList<%=objRS("ReferralID")%> ID="Select1">
											<Option <% If objRS("TransferList")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TransferList")="ABO incompatibility" Then Response.Write "Selected"%>>ABO incompatibility
											<Option <% If objRS("TransferList")="Age" Then Response.Write "Selected"%>>Age
											<Option <% If objRS("TransferList")="Abnormal labs" Then Response.Write "Selected"%>>Abnormal labs
											<Option <% If objRS("TransferList")="Positive crossmatch" Then Response.Write "Selected"%>>Positive crossmatch
											<Option <% If objRS("TransferList")="Obesity" Then Response.Write "Selected"%>>Obesity
											<Option <% If objRS("TransferList")="Hypertension" Then Response.Write "Selected"%>>Hypertension
											<Option <% If objRS("TransferList")="Pre-diabetes" Then Response.Write "Selected"%>>Pre-diabetes
											<Option <% If objRS("TransferList")="Proteinuria" Then Response.Write "Selected"%>>Proteinuria
											<Option <% If objRS("TransferList")="Hematuria" Then Response.Write "Selected"%>>Hematuria
											<Option <% If objRS("TransferList")="Medically ruled out" Then Response.Write "Selected"%>>Medically ruled out
											<Option <% If objRS("TransferList")="Financial" Then Response.Write "Selected"%>>Financial
											<Option <% If objRS("TransferList")="Psychosocial" Then Response.Write "Selected"%>>Psychosocial
											<Option <% If objRS("TransferList")="Smoking" Then Response.Write "Selected"%>>Smoking
											<Option <% If objRS("TransferList")="Not interested" Then Response.Write "Selected"%>>Not interested
											<Option <% If objRS("TransferList")="Recipient had CAD tx" Then Response.Write "Selected"%>>Recipient had CAD tx
											<Option <% If objRS("TransferList")="Recipient had another LD tx" Then Response.Write "Selected"%>>Recipient had another LD tx
											<Option <% If objRS("TransferList")="Recipient denied" Then Response.Write "Selected"%>>Recipient denied
											<Option <% If objRS("TransferList")="Recipient withdrew" Then Response.Write "Selected"%>>Recipient withdrew
											<Option <% If objRS("TransferList")="Transferred to another medical center" Then Response.Write "Selected"%>>Transferred to another medical center
											<Option <% If objRS("TransferList")="Moved to another state" Then Response.Write "Selected"%>>Moved to another state
											<Option <% If objRS("TransferList")="No contact/response" Then Response.Write "Selected"%>>No contact/response
											<Option <% If objRS("TransferList")="Not stated" Then Response.Write "Selected"%>>Not stated
											</Select> </TD>
							<TD align="center"><textarea rows=2 cols=25 name=txtTransferReason<%=objRS("ReferralID")%> ID="Textarea1"><%=objRS("TransferReason")%></textarea> </TD>
						<%Else%>

						<TD align="center"><%=objRS("Status")%> &nbsp; </TD>
						<TD align="center"><input type=text name=txtTransferred<%=objRS("ReferralID")%> size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("Transferred")%> ></TD>
						
						<TD align="center"><Select name=txtTransferList<%=objRS("ReferralID")%> >
											<Option <% If objRS("TransferList")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TransferList")="Not interested" Then Response.Write "Selected"%>>Not interested
											<Option <% If objRS("TransferList")="Not a candidate" Then Response.Write "Selected"%>>Not a candidate
											<Option <% If objRS("TransferList")="Medically too ill" Then Response.Write "Selected"%>>Medically too ill
											<Option <% If objRS("TransferList")="Too early" Then Response.Write "Selected"%>>Too early
											<Option <% If objRS("TransferList")="High BMI" Then Response.Write "Selected"%>>High BMI
											<Option <% If objRS("TransferList")="Out of criteria HCC" Then Response.Write "Selected"%>>Out of criteria HCC
											<Option <% If objRS("TransferList")="Unable to comply with UWMC policies" Then Response.Write "Selected"%>>Unable to comply with UWMC policies
											<Option <% If objRS("TransferList")="Transfer to another transplant program" Then Response.Write "Selected"%>>Transfer to another transplant program
											<Option <% If objRS("TransferList")="Moved to another state" Then Response.Write "Selected"%>>Moved to another state
											<Option <% If objRS("TransferList")="No contact/response" Then Response.Write "Selected"%>>No contact/response
											<Option <% If objRS("TransferList")="Died" Then Response.Write "Selected"%>>Died
											<Option <% If objRS("TransferList")="Not stated" Then Response.Write "Selected"%>>Not stated
											</Select> </TD>
						<TD align="center"><textarea rows=2 cols=25 name=txtTransferReason<%=objRS("ReferralID")%> ><%=objRS("TransferReason")%></textarea> </TD>
						<%End If%>
						</TR>
							<%objRS.MoveNext
						Loop%>
					</table>
					<br>
					<%If FullAccess then%>
					
					            <input type=submit name=btnSubmit value="Save" >
								<Input Type="reset" Value="Reset" >
							</form>
						<%If objRS2("PatientType")="Donor" Then%>
						<%else%>
						     <br /><br /> 
						       <form target="report"  action="../reports/letterInableContact.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay >
						       <input type=submit name=btnSubmit value="Unable to Contact Letter" >
						      to Referring Provider, if closing the referral </form>
					
						       <form target="report"  action="../reports/letter30DaysWarning.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay >
						       <input type=submit name=btnSubmit value="30 Days Warning Letter" >
						      to patient </form>
						    
						       <form target="report"  action="../reports/letterTerminatedRef.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay >
						       <input type=submit name=btnSubmit value="Termination Letter" >
						      to patient </form>
						<%End If%>		
									
					<%End If%>
						

					

				<%

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing
		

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

