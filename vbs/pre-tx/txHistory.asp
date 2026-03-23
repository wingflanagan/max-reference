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
					objCmd.CommandText = "qpagePatientInfoReferral"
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

			<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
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
						strSQL = strSQL & ", PreviousPIInfusion = '"& Cstr(Request.Form("txtPreviousPI")) & "' "
						'Add the value to the SQL strings
						If Len(Request.Form("txtNumLTx"))=0 Then
							strSQL = strSQL & ", NumLTx = Null"
						Else
							strSQL = strSQL & ", NumLTx = "& Cint(Request.Form("txtNumLTx"))
						End If
						If Len(Request.Form("txtNumKTx"))=0 Then
							strSQL = strSQL & ", NumKTx = Null"
						Else
							strSQL = strSQL & ", NumKTx = "& Cint(Request.Form("txtNumKTx"))
						End If
						If Len(Request.Form("txtNumPTx"))=0 Then
							strSQL = strSQL & ", NumPTx = Null"
						Else
							strSQL = strSQL & ", NumPTx = "& Cint(Request.Form("txtNumPTx"))
						End If
						If Len(Request.Form("txtNumSolidTx"))=0 Then
							strSQL = strSQL & ", NumSolidTx = Null"
						Else
							strSQL = strSQL & ", NumSolidTx = "& Cint(Request.Form("txtNumSolidTx"))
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
					
					If Len(Request.Form("txtDischargeDate"))>0 Then
					strInsert = strInsert & ", DischargeDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtDischargeDate")) & "' "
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
					
					If Len(Request.Form("txtMedicareInfo"))>0 Then
					strInsert = strInsert & ", MedicareInfo"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtMedicareInfo"))) & "' "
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
						
						If Len(Request.Form("txtDischargeDate"))=0 Then
							strSQL = strSQL & ", DischargeDate = Null"
							Else
							strSQL = strSQL & ", DischargeDate = '"& Cstr(Request.Form("txtDischargeDate")) & "'"
						End If
						strSQL = strSQL & ", MedicareInfo = '" &Cstr(newstr(Request.Form("txtMedicareInfo"))) & "'"
						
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

					Set objRS1 = objCmd1.Execute	%>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form action=txHistory.asp?ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%> method=post name=frmDisplay>
						<input type="hidden" name="Action" value="YNUpdate">
							<td width="22%" bgcolor="#dbdbdb">Previous Transplants:</td>
							<td width="20%">
								<input type=radio name=txtPrevious value="Yes" <% If objRS1("PreviousTx")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtPrevious value="No" <% If objRS1("PreviousTx")="No" Then Response.Write "CHECKED"%>> No
							</td>
							<%If objRS("Organ")="Liver" then%>
							<td width="30%" bgcolor="#dbdbdb"># Previous Liver Transplants:</td>
							<td width="28%">
								<Select name=txtNumLTx >
											<Option <% If objRS1("NumLTx")="0" Then Response.Write "Selected"%>>0
											<Option <% If objRS1("NumLTx")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS1("NumLTx")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS1("NumLTx")="3" Then Response.Write "Selected"%>>3
											</Select></td>
							</tr>
							<tr></tr>
							<tr>
								<td  bgcolor="#dbdbdb"><font color="Purple">Previous P Islet Infusion:</td>
								<td >
								<input type=radio name=txtPreviousPI value="Yes" <% If objRS1("PreviousPIInfusion")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtPreviousPI value="No" <% If objRS1("PreviousPIInfusion")="No" Then Response.Write "CHECKED"%>> No
								</td>
								<td></td>
								<td></td>
							</tr>
							<%ElseIf objRS("Organ")="Intestine" then%>
							<td width="30%" ></td></td>
							<td width="28%">
								</td>
							</tr>
							<tr></tr>
							<tr>
								<td  bgcolor="#dbdbdb"><font color="Purple">Previous P Islet Infusion:</td>
								<td >
								<input type=radio name=txtPreviousPI value="Yes" <% If objRS1("PreviousPIInfusion")="Yes" Then Response.Write "CHECKED"%> ID="Radio1"> Yes
								<input type=radio name=txtPreviousPI value="No" <% If objRS1("PreviousPIInfusion")="No" Then Response.Write "CHECKED"%> ID="Radio2"> No
								</td>
								<td></td>
								<td></td>
							</tr>
							<%Else%>
							<td width="38%" bgcolor="#dbdbdb"># Previous Kidney Transplants:</td>
							<td width="20%">
								<Select name=txtNumKTx >
											<Option <% If objRS1("NumKTx")="0" Then Response.Write "Selected"%>>0
											<Option <% If objRS1("NumKTx")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS1("NumKTx")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS1("NumKTx")="3" Then Response.Write "Selected"%>>3
											</Select></td>
							</tr>
							<tr></tr>
							<tr>
							<td  bgcolor="#dbdbdb"><font color="Purple">Previous P Islet Infusion:</td>
							<td >
								<input type=radio name=txtPreviousPI value="Yes" <% If objRS1("PreviousPIInfusion")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtPreviousPI value="No" <% If objRS1("PreviousPIInfusion")="No" Then Response.Write "CHECKED"%>> No
							</td>
							<td  bgcolor="#dbdbdb"># Previous Pancreas Transplants:</td>
							<td >
								<Select name=txtNumPTx >
											<Option <% If objRS1("NumPTx")="0" Then Response.Write "Selected"%>>0
											<Option <% If objRS1("NumPTx")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS1("NumPTx")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS1("NumPTx")="3" Then Response.Write "Selected"%>>3
											</Select></td>
							</tr>
							<tr></tr>
							<tr>
							<td </td>
							<td ></td>
							<td  bgcolor="#dbdbdb"># All Previous Solid Transplants:</td>
							<td >
								<Select name=txtNumSolidTx >
											<Option <% If objRS1("NumSolidTx")="0" Then Response.Write "Selected"%>>0
											<Option <% If objRS1("NumSolidTx")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS1("NumSolidTx")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS1("NumSolidTx")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS1("NumSolidTx")="4" Then Response.Write "Selected"%>>4
											</Select></td>
							</tr>
							<%End If%>
							<tr>
								<td colspan="4" align="left">
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<%End If%>
								</form></td>
							</tr>
						<tr>
							<td colspan="5"><p>If previous transplant NOT performed a UW, give the transplant date and failure date.</p></td>
						</tr>
					</table>
					<hr>
					<table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="15%" bgcolor="#dbdbdb"><font face="Arial Black" color="Purple">Organ</font></td>
							<td width="13%" bgcolor="#dbdbdb"><font face="Arial Black" color="Purple">Tx Date</font></td>
							<td width="13%" bgcolor="#dbdbdb"><font face="Arial Black" color="Purple">Date ST=</font></td>
							<td width="10%" bgcolor="#dbdbdb"><font face="Arial Black" color="Purple">Failure Date</font></td>
							<td width="40%" bgcolor="#dbdbdb"><font face="Arial Black" color="Purple">Tx Type/Facility</font></td>
							<td width="10%" bgcolor="#dbdbdb"><font face="Arial Black" color="Purple">Dicharge Date</font></td>
							<td width="10%" bgcolor="#dbdbdb"><font face="Arial Black" color="Purple">Medicare Info</font></td>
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
                            <td><input type=text name=txtDischargeDate onBlur="validate_date(this,'Discharge Date')" maxlength=10 size=8 value="<%=objRS1("DischargeDate")%>"></td>
							<td><textarea rows=2 cols=22 name=txtMedicareInfo><%=objRS1("MedicareInfo")%></textarea></td>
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
											<Option>Kidney&Pancreas
											<Option>Liver
											<Option>Lung
											<Option >Pancreas (Islet)
											<Option>Pancreas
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
								<td><input type=text name=txtDischargeDate size=8></td>
								<td><textarea rows=2 cols=22 name=txtMedicareInfo></textarea></td>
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

