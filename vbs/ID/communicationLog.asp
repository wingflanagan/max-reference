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
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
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
					Function newstrpound(str)
					newstrpound = Replace(Replace(str, "#", "''"), CHR(34), "&pound;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
					
					'Verify user access rights
					Dim UserRS
					Dim UserRS1
					Dim IDFullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					IDFullAccess= UserRS("IDFullAccess")
				
					Set UserRS1=Server.CreateObject("ADODB.recordset")
					Set UserRS1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qpagePatientInfo"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute
					%>
			<tr>
			<p>
				
				<td valign="top" width="597">

				
					<table border="0" cellpadding="0" cellspacing="0" width="100%"  ID="Table3">
						<tr><td colspan="3" align=center><Font color="#191995" face="Arial Black" >INFECTIOUS DISEASE CLINIC</td></tr>
						<tr bgcolor="#dbdbdb" align="right">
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

			<%
' *******************************************************************************************************
' * Step1: Display the list of Communication Log of a selected Patient from scroll bar
' *******************************************************************************************************
	If Len(Request.QueryString("Message")) = 0 Then


			If Request.Form("Action") = "Email" then
			
			
		
 							Dim myMail
							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="You have a message in MAX on "&_
							objRS("LastName")&", "&objRS("FirstName")
							myMail.From=userRS1("Email")
							myMail.Cc=userRS1("Email")
				
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2 
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25 

							myMail.Configuration.Fields.Update
							If Len(Request.Form("Message"))>0 Then
							myMail.TextBody=request.form("Type")&" on "&request.form("ComDate")&" for patient U"&NewSTRpound(objRS("HospitalNum"))&": "&NewSTR(request.form("Message"))
							else
							myMail.TextBody=request.form("Type")&" on "&request.form("ComDate")&" for patient U"&NewSTRpound(objRS("HospitalNum"))
							End If
							
							If Len(Request.form("EmailAddress"))>0 then
							myMail.To=Request.form("EmailAddress")
							Else
							myMail.To=""
							End If
							
							myMail.Send
							set myMail=nothing

				
			End if
	

			If Request.Form("Action") = "Add" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					If Len(Request.Form("txtComDate"))>0 Then
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtComDate")) & "' "
					End If

					If Len(Request.Form("cboEmployeeID"))>0 Then
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(Request.Form("cboEmployeeID")) & "' "
					End If

					If Len(Request.Form("txtType"))>0 Then
					strInsert = strInsert & ", Type"
					strValues = strValues &", '"& Cstr(Request.Form("txtType")) & "' "
					End If

					If Len(Request.Form("txtMessage"))>0 Then
					strInsert = strInsert & ", Message"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtMessage"))) & "' "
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
				If Request.Form("Action") = "Update" Then
					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Communication SET "

					'Add the value to the SQL string
					strSQL = strSQL & "PatientID = "& Cstr(Request.QueryString("ID")) & " "
					If Len(Request.Form("txtComDate"))=0 Then
						strSQL = strSQL & ", ComDate = Null"
					Else
						strSQL = strSQL & ", ComDate = '" & Cstr(Request.Form("txtComDate")) & "'"
					End If
					If Len(Request.Form("cboEmployeeID"))=0 Then
						strSQL = strSQL & ", EmployeeID = Null "
					Else strSQL = strSQL & ", EmployeeID = " &Cstr(Request.Form("cboEmployeeID")) & " "
					End If

					strSQL = strSQL & ", Type = '"& Cstr(Request.Form("txtType")) & "'"
					If Len(Request.Form("txtMessage"))>0 Then
					strSQL = strSQL & ", Message = '" &Cstr(newstr(Request.Form("txtMessage"))) & "' "
					End If
					'Set the Where clause
					strSQL = strSQL & " Where ComID =" & Request.Form("CommunicationID") &" "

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
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = "qCommunication"
					objCmd1.CommandType = adCmdStoredProc

					objParm1.Name = "ID"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("ID")
					objCmd1.Parameters.Append objParm1

					Set objRS1 = objCmd1.Execute	%>
					<font face="Arial Black">Communication Log</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						<td  bgcolor="#dbdbdb" align="center">Date <font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">Employee</td>
						<td  bgcolor="#dbdbdb" align="center">Type</td>
						<td  bgcolor="#dbdbdb" align="center">Message</td>
						<td colspan="2" bgcolor="#dbdbdb" align="center">Time/Date Stamp</td>
						</tr>

		<%If IDFullAccess and not UserRS1.EOF then%>	

					<form action=communicationLog.asp?ID=<%=Request.QueryString("ID")%> method=post name=frmDisplay>
					<input type=hidden name=Action value=Add>
					<tr>
						<td width="13%" ><input type=text name=txtComDate size=8 value="<%=Date%>" onBlur="validate_date(this,'Date')" maxlength=10></td>
						<%Set objRS2 =  Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * from Employees where Inactive=0 and EmployeeLogin ='" &Session("user_id")& "' ", Oconn, 1, 3
								%>
							<td width="15%" >
							<input type=hidden name=cboEmployeeID value="<%=objRS2("EmployeeID")%>" >
							<%=objRS2("EmployLName")&", "& objRS2("EmployFName")%>
							<%

							'Close and dereference database objects
							objRS2.Close
							Set objRS2 = Nothing

							%>
							</select></td>
						<td width="15%" ><Select name="txtType" >
										<Option >
										<Option >Referral
										<Option >Action
										<option>Chart in review
										<Option >Email message
										<Option >Financial
										<Option >Letter sent
										<Option >Medical info
										<Option>Phone message
										<Option>Prescription refill
										<Option>Donor Screening
										
									</Select></td>
						<td width="40%" ><textarea rows=3 cols=25 name=txtMessage></textarea></td>
						<td width="8%"></td>
						<td width="9%" ><input type=submit name=btnSubmit value="Save">
							<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
							</form></td>
					</tr>
				<%End If%>
						<%Do While not objRS1.EOF%>
						<TR>

							<td align="center"><%=objRS1("ComDate")%></td>

							<td align="center"><%=objRS1("EmployLName")&", "& objRS1("EmployFName")%></td>
							<td align="center"><%=objRS1("Type")%></td>
							<td height="50" ><%=objRS1("Message")%></td>
							<td align="center"><%=objRS1("CreationDate")%></td>
						
							
							<td align="center"><a href="mailto:?subject=You have a message in MAX on <%=objRS("LastName")%>, <%=objRS("FirstName")%>&body=<%=objRS1("Type")%> on <%=objRS1("ComDate")%> for patient U<%=NewStrpound(objRS("HospitalNum"))%>: <%If len(objRS1("Message"))>0 then response.Write NewStr(objRS1("Message"))%>">open email</a>
							
							</td>

						</TR>
							<%objRS1.MoveNext
						Loop

						objRS1.Close
						Set objRS1 = Nothing
						Set objParm1 = Nothing
						Set objCmd1 = Nothing	%>


					</table>

			<form target="report" action="../reports/communicationReport.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
			<input type=submit name=btnSubmit value="Printable Report"></form>

			<%End If


					'Close and dereference database objects
						objRS.Close
						Set objRS = Nothing
						Set objParm = Nothing
						Set objCmd = Nothing
						UserRS.Close
						Set UserRS=Nothing
						UserRS1.Close
						Set UserRS1=Nothing
						oConn.Close
						Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

