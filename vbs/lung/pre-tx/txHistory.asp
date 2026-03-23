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

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qLungpagePatientInfoReferral"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute
					%>
		<tr>

				<td valign="top" width="597">

					<p>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS("LastName")%>, <%=objRS("FirstName")&" "&Left(objRS("MiddleName"),1)%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS("HospitalNum")%>  DOB: <%=objRS("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>

			<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("LungFullAccess")
					UserRS.Close
					Set UserRS=Nothing


' *******************************************************************************************************
' * Step1: Display the transplant history of a selected Recipient Patient from scroll bar
' *******************************************************************************************************
			If not objRS("PatientType")="Donor" Then
		' *******************************************************************************************************
		' * Step2: Update in PatientDemographic if previous tx history is Y/N
		' *******************************************************************************************************
			If Request.Form("Action") = "YNUpdate" Then

						'Set required variables
						adCmdText = 1

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE PatientDemographic SET "

						'Add the value to the SQL string
						strSQL = strSQL & "PreviousTx = '"& Cstr(Request.Form("txtPrevious")) & "' "
						strSQL = strSQL & ", PreviousLungTx = '"& Cstr(Request.Form("txtPreviousLungTx")) & "' "
						'Add the value to the SQL strings
						If Len(Request.Form("txtNumLungTx"))=0 Then
							strSQL = strSQL & ", NumLungTx = Null"
						Else
							strSQL = strSQL & ", NumLungTx = "& Cint(Request.Form("txtNumLungTx"))
						End If

						'Set the Where clause
						strSQL = strSQL & " Where (PatientID =" &  Request.QueryString("ID") &") "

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
					strSQL = "UPDATE PreTxLungClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", PrevLungSurg = '" &Cstr(newstr(Request.Form("txtPrevLungSurg"))) & "'"
					strSQL = strSQL & ", PrevLungSurgSpec = '" &Cstr(newstr(Request.Form("txtPrevLungSurgSpec"))) & "'"
					strSQL = strSQL & ", PrevCardiacSurg = '" &Cstr(newstr(Request.Form("txtPrevCardiacSurg"))) & "'"
					strSQL = strSQL & ", PrevCardiacSurgSpec = '" &Cstr(newstr(Request.Form("txtPrevCardiacSurgSpec"))) & "'"
					strSQL = strSQL & ", PrevAbdSurg = '" &Cstr(newstr(Request.Form("txtPrevAbdSurg"))) & "'"
					strSQL = strSQL & ", PrevAbdSurgDetail = '" &Cstr(newstr(Request.Form("txtPrevAbdSurgDetail"))) & "'"
					If Request.Form("txtPrevPneureduction") = 1 Then
					strSQL = strSQL & ", PrevPneureduction = 1 "
					Else
					strSQL = strSQL & ", PrevPneureduction = 0 "
					End If
					If Request.Form("txtPrevPTSurgNodule") = 1 Then
					strSQL = strSQL & ", PrevPTSurgNodule = 1 "
					Else
					strSQL = strSQL & ", PrevPTSurgNodule = 0 "
					End If
					If Request.Form("txtPrevPTDecortication") = 1 Then
					strSQL = strSQL & ", PrevPTDecortication = 1 "
					Else
					strSQL = strSQL & ", PrevPTDecortication = 0 "
					End If
					If Request.Form("txtPrevPneumonectomy") = 1 Then
					strSQL = strSQL & ", PrevPneumonectomy = 1 "
					Else
					strSQL = strSQL & ", PrevPneumonectomy = 0 "
					End If

					If Request.Form("txtPrevLobectomy") = 1 Then
					strSQL = strSQL & ", PrevLobectomy = 1 "
					Else
					strSQL = strSQL & ", PrevLobectomy = 0 "
					End If
					If Request.Form("txtPrevLThoracotomy") = 1 Then
					strSQL = strSQL & ", PrevLThoracotomy = 1 "
					Else
					strSQL = strSQL & ", PrevLThoracotomy = 0 "
					End If
					If Request.Form("txtPrevRThoracotomy") = 1 Then
					strSQL = strSQL & ", PrevRThoracotomy = 1 "
					Else
					strSQL = strSQL & ", PrevRThoracotomy = 0 "
					End If

					If Request.Form("txtPrevLThoracoscopy") = 1 Then
					strSQL = strSQL & ", PrevLThoracoscopy = 1 "
					Else
					strSQL = strSQL & ", PrevLThoracoscopy = 0 "
					End If
					If Request.Form("txtPrevRThoracoscopy") = 1 Then
					strSQL = strSQL & ", PrevRThoracoscopy = 1 "
					Else
					strSQL = strSQL & ", PrevRThoracoscopy = 0 "
					End If

					If Request.Form("txtPrevCABG") = 1 Then
					strSQL = strSQL & ", PrevCABG = 1 "
					Else
					strSQL = strSQL & ", PrevCABG = 0 "
					End If
					If Request.Form("txtPrevValveRep") = 1 Then
					strSQL = strSQL & ", PrevValveRep = 1 "
					Else
					strSQL = strSQL & ", PrevValveRep = 0 "
					End If
					If Request.Form("txtPrevCongenital") = 1 Then
					strSQL = strSQL & ", PrevCongenital = 1 "
					Else
					strSQL = strSQL & ", PrevCongenital = 0 "
					End If
					If Request.Form("txtPrevLVentRemodel") = 1 Then
					strSQL = strSQL & ", PrevLVentRemodel = 1 "
					Else
					strSQL = strSQL & ", PrevLVentRemodel = 0 "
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


			End If
		' *******************************************************************************************************
		' * Step3: Add new reocrds in PreviousTX
		' *******************************************************************************************************
				If Request.Form("Action") = "Add" Then
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into PreviousTX (PatientID, LastChange "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &", '"& Cstr(Date) & "' "

					'Add the value if present
					If Len(Request.Form("txtTxDate"))>0 Then
					strInsert = strInsert & ", TxDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtTxDate")) & "' "
					End If

					If Len(Request.Form("txtGFailureDate"))>0 Then
					strInsert = strInsert & ", GFailureDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtGFailureDate")) & "' "
					End If

					If Len(Request.Form("txtOrgan"))>0 Then
					strInsert = strInsert & ", Organ"
					strValues = strValues &", '"& Cstr(Request.Form("txtOrgan")) & "' "
					End If

					If Len(Request.Form("txtDateST"))>0 Then
					strInsert = strInsert & ", DateST"
					strValues = strValues &", '"& Cstr(Request.Form("txtDateST")) & "' "
					End If

					If Len(Request.Form("txtComments"))>0 Then
					strInsert = strInsert & ", Comments"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtComments"))) & "' "
					End If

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
		' *******************************************************************************************************
		' * Step4: Update PreviousTX table if existing records
		' *******************************************************************************************************
				If Request.Form("Action") = "Update" Then
						'Set required variables
						adCmdText = 1

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE PreviousTX SET "

						'Add the value to the SQL string
						strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
						'Add the value to the SQL strings

						If Len(Request.Form("txtTxDate"))=0 Then
							strSQL = strSQL & ", TxDate = Null"
							Else
							strSQL = strSQL & ", TxDate = '"& Cstr(Request.Form("txtTxDate")) & "'"
						End If
						strSQL = strSQL & ", DateST = '" &Cstr(Request.Form("txtDateST")) & "' "
						strSQL = strSQL & ", Organ = '" &Cstr(Request.Form("txtOrgan")) & "' "

						If Len(Request.Form("txtGFailureDate"))=0 Then
							strSQL = strSQL & ", GFailureDate = Null"
							Else
							strSQL = strSQL & ", GFailureDate = '"& Cstr(Request.Form("txtGFailureDate")) & "'"
						End If
						strSQL = strSQL & ", Comments = '" &Cstr(newstr(Request.Form("txtComments"))) & "'"
						'Set the Where clause
						strSQL = strSQL & " Where (TxID =" & Request.Form("TransplantID") &") "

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

		' *******************************************************************************************************
		' * Step5: Edit transplant history screen
		' *******************************************************************************************************

					Set objCmd1 = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = "qTxHistory"
					objCmd1.CommandType = adCmdStoredProc

					objParm1.Name = "ID"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("ID")
					objCmd1.Parameters.Append objParm1

					Set objRS1 = objCmd1.Execute
					objRS.Requery %>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<form action=txHistory.asp?ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%> method=post name=frmDisplay>
						<input type="hidden" name="Action" value="YNUpdate">
					<tr>	<td ><font face="Arial Black">Surgical History</font></td>
								<td ></td>
					</tr>
					<tr ></tr>
					<tr><td width="35%" bgcolor="#dbdbdb">Prior Lung Surgery (non-transplant):</td>
							<td width="65%">
								<input type=radio name=txtPrevLungSurg value="Yes" <% If objRS("PrevLungSurg")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtPrevLungSurg value="No" <% If objRS("PrevLungSurg")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtPrevLungSurg value="Unk" <% If objRS("PrevLungSurg")="Unk" Then Response.Write "CHECKED"%>> Unk
							</td>
					</tr>
					<tr></tr>
					<tr><td align="right"></td>
							<td >
							<input type=checkbox name="txtPrevPneureduction" value=1 <%if objRS("PrevPneureduction") then Response.Write "CHECKED"%>>Pneumoreduction
							<br><input type=checkbox name="txtPrevPTSurgNodule" value=1 <%if objRS("PrevPTSurgNodule") then Response.Write "CHECKED"%>>Pneumothorax Surgery-Nodule
							<br><input type=checkbox name="txtPrevPTDecortication" value=1 <%if objRS("PrevPTDecortication") then Response.Write "CHECKED"%>>Pneumothorax Decortication
							<br><input type=checkbox name="txtPrevPneumonectomy" value=1 <%if objRS("PrevPneumonectomy") then Response.Write "CHECKED"%>>Pneumonectomy
							<br><input type=checkbox name="txtPrevLobectomy" value=1 <%if objRS("PrevLobectomy") then Response.Write "CHECKED"%>>Lobectomy
							<br><input type=checkbox name="txtPrevLThoracotomy" value=1 <%if objRS("PrevLThoracotomy") then Response.Write "CHECKED"%>>Left Thoracotomy
							<br><input type=checkbox name="txtPrevRThoracotomy" value=1 <%if objRS("PrevRThoracotomy") then Response.Write "CHECKED"%>>Right Thoracotomy
							<br><input type=checkbox name="txtPrevLThoracoscopy" value=1 <%if objRS("PrevLThoracoscopy") then Response.Write "CHECKED"%> ID="Checkbox1">Left Thoracoscopy
							<br><input type=checkbox name="txtPrevRThoracoscopy" value=1 <%if objRS("PrevRThoracoscopy") then Response.Write "CHECKED"%> ID="Checkbox2">Right Thoracoscopy
							</td>
					</tr>
					<tr></tr>
					<tr><td align="right">Other, Specify:</td>
							<td ><input type=text name=txtPrevLungSurgSpec maxlength=500 size=60 value="<%=objRS("PrevLungSurgSpec")%>"></td>
					</tr>
					<tr ></tr>
					<tr><td bgcolor="#dbdbdb">Prior Cardiac Surgery (non-tx):</td>
							<td>
								<input type=radio name=txtPrevCardiacSurg value="Yes" <% If objRS("PrevCardiacSurg")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtPrevCardiacSurg value="No" <% If objRS("PrevCardiacSurg")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtPrevCardiacSurg value="Unk" <% If objRS("PrevCardiacSurg")="Unk" Then Response.Write "CHECKED"%>> Unk
							</td>
					</tr>
					<tr></tr>
					<tr><td align="right"></td>
							<td >
							<input type=checkbox name="txtPrevCABG" value=1 <%if objRS("PrevCABG") then Response.Write "CHECKED"%>>CABG
							<br><input type=checkbox name="txtPrevValveRep" value=1 <%if objRS("PrevValveRep") then Response.Write "CHECKED"%>>Valve Replacement/Repair
							<br><input type=checkbox name="txtPrevCongenital" value=1 <%if objRS("PrevCongenital") then Response.Write "CHECKED"%>>Congenital
							<br><input type=checkbox name="txtPrevLVentRemodel" value=1 <%if objRS("PrevLVentRemodel") then Response.Write "CHECKED"%>>Left Ventricular Remodeling
							</td>
					</tr>
					<tr></tr>
					<tr><td align="right">Other, Specify:</td>
							<td ><input type=text name=txtPrevCardiacSurgSpec maxlength=500 size=60 value="<%=objRS("PrevCardiacSurgSpec")%>"></td>
					</tr>

					<tr ></tr>
					<tr><td bgcolor="#dbdbdb">Prior Abdominal Surgery (non-tx):</td>
							<td>
								<input type=radio name=txtPrevAbdSurg value="Yes" <% If objRS("PrevAbdSurg")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtPrevAbdSurg value="No" <% If objRS("PrevAbdSurg")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtPrevAbdSurg value="Unk" <% If objRS("PrevAbdSurg")="Unk" Then Response.Write "CHECKED"%>> Unk
							</td>
					</tr>
					<tr></tr>
					<tr><td align="right">Details:</td>
							<td ><input type=text name=txtPrevAbdSurgDetail maxlength=500 size=60 value="<%=objRS("PrevAbdSurgDetail")%>"></td>
					</tr>

					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>	<td ><font face="Arial Black">Transplant History</font></td>
								<td ></td>
						</tr>
						<tr ></tr>

						<tr><td  bgcolor="#dbdbdb">Previous Transplants:</td>
							<td >
								<input type=radio name=txtPrevious value="Yes" <% If objRS1("PreviousTx")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtPrevious value="No" <% If objRS1("PreviousTx")="No" Then Response.Write "CHECKED"%>> No
							</td>


							</tr>
							<tr></tr>
							<tr>
								<td  bgcolor="#dbdbdb">Previous Lung Transplant:</td>
								<td >
								<input type=radio name=txtNumLungTx value="1" <% If objRS1("NumLungTx")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtNumLungTx value="0" <% If objRS1("NumLungTx")="0" Then Response.Write "CHECKED"%>> No
								. If Yes, type of transplant <Select name=txtPreviousLungTx >
									<Option <% If objRS1("PreviousLungTx")="" Then Response.Write "Selected"%>>
									<Option <% If objRS1("PreviousLungTx")="Left" Then Response.Write "Selected"%>>Left
									<Option <% If objRS1("PreviousLungTx")="Right" Then Response.Write "Selected"%>>Right
									<Option <% If objRS1("PreviousLungTx")="Bilateral" Then Response.Write "Selected"%>>Bilateral
									</Select></td>
							</tr>


					</table>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%End If%>
								</form></td>

						</tr>
					</table>

					<hr>

					List all previous transplants

					<table border=1 cellpadding="0" cellspacing="0" width="100%">

						<tr>
							<td width="15%" bgcolor="#dbdbdb"><font face="Arial Black">Organ</font></td>
							<td width="13%" bgcolor="#dbdbdb"><font face="Arial Black">Tx Date</font></td>
							<td width="13%" bgcolor="#dbdbdb"><font face="Arial Black">Date ST=</font></td>
							<td width="10%" bgcolor="#dbdbdb"><font face="Arial Black">Failure Date</font></td>
							<td width="40%" bgcolor="#dbdbdb"><font face="Arial Black">Where/Comments</font></td>
							<td width="9%"></td>
						</tr>
					<%If not Len(objRS1("TxID"))=0 Then
						Do While not objRS1.EOF%>
						<tr>
						<form action=txHistory.asp?ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%> method=post name=frmDisplay>
						<input type="hidden" name="Action" value="Update">
						<Input type="hidden" name="TransplantID" value=<%=objRS1("TxID")%>>

								<td><Select name=txtOrgan >
											<Option <% If objRS1("Organ")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Organ")="Bone Marrow" Then Response.Write "Selected"%>>Bone Marrow
											<Option <% If objRS1("Organ")="Heart" Then Response.Write "Selected"%>>Heart
											<Option <% If objRS1("Organ")="Intestine" Then Response.Write "Selected"%>>Intestine
											<Option <% If objRS1("Organ")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option <% If objRS1("Organ")="Liver" Then Response.Write "Selected"%>>Liver
											<Option <% If objRS1("Organ")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS1("Organ")="Pancreas (Islet)" Then Response.Write "Selected"%>>Pancreas (Islet)
											<Option <% If objRS1("Organ")="Pancreas" Then Response.Write "Selected"%>>Pancreas
											<Option <% If objRS1("Organ")="Kidney&Pancreas" Then Response.Write "Selected"%>>Kidney&Pancreas
											</Select></td>
								<td><input type=text name=txtTxDate onBlur="validate_date(this,'Transplant Date')" maxlength=10 size=8 value="<%=objRS1("TxDate")%>"></td>
								<td><Select name=txtDateST >
											<Option <% If objRS1("DateST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("DateST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS1("DateST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS1("DateST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS1("DateST")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
							<td><input type=text name=txtGFailureDate onBlur="validate_date(this,'Failure Date')" maxlength=10 size=8 value="<%=objRS1("GFailureDate")%>"></td>
							<td><textarea rows=2 cols=22 name=txtComments><%=objRS1("Comments")%></textarea></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="Save">
							<%End If%>
								</form></td>
						</tr>
						<%objRS1.MoveNext
						Loop

						objRS1.Close
						Set objRS1 = Nothing
						Set objParm1 = Nothing
						Set objCmd1 = Nothing
					End IF	%>
						<form action=txHistory.asp?ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%> method=post name=frmDisplay>
						<input type=hidden name=Action value=Add>
						<tr>
								<td><Select name=txtOrgan >
											<Option>
											<Option>Bone Marrow
											<Option>Heart
											<Option>Intestine
											<Option>Kidney
											<Option>Liver
											<Option>Lung
											<Option >Pancreas (Islet)
											<Option>Pancreas
											<Option>Kidney&Pancreas
											</Select></td>
								<td><input type=text name=txtTxDate size=8></td>
								<td><Select name=txtDateST >
											<Option>
											<Option>Missing
											<Option>Unknown
											<Option >N/A
											<Option>Not Done
											</Select></td>
								<td><input type=text name=txtGFailureDate size=8></td>
								<td><textarea rows=2 cols=22 name=txtComments></textarea></td>
								<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<%End If%>
							</form></td>
						</tr>

					</table>

					<%

' *******************************************************************************************************
' * Step2: Display the list of recipients of a selected Donor Patient from scroll bar
' *******************************************************************************************************

		ElseIf objRS("PatientType")="Donor" Then%>
			<p>Not available for Donors</p>
	<%End If
		'Close and dereference database objects
			objRS.Close
			Set objRS = Nothing
			Set objParm = Nothing
			Set objCmd = Nothing

			oConn.Close
			Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

