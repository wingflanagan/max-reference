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
</script>

	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			
			<% 'Declare variables needed
					Dim oConn
					Dim strInsert
					Dim objConn
					Dim objCmd
					Dim objParm
					Dim objCmd2
					Dim objCmd5
					Dim strValues
					Dim strSQL
					Dim objRS1
					Dim objRS
					Dim objRS2
					Dim objRS3
					Dim strSQL1
					Dim strSQL2
					Dim strSQL5
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function



			If Len(Request.Form("Action")) = 0 and Len(Request.QueryString("PhysID"))=0 Then
' *******************************************************************************************************
' * Step1: Display the care providers of a selected patient from scroll bar
' *******************************************************************************************************
					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qpagePatientInfo"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")
					objCmd.Parameters.Append objParm

					Set objRS1 = objCmd.Execute%>
			<tr>
				
				<td valign="top" width="597"><%


					%>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb">
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS1("LastName")%>, <%=objRS1("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS1("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS1("HospitalNum")%>  DOB: <%=objRS1("DOB")%></b></Font></td>
							</tr>
					</table>
					<%

					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Dim HTNFullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")
					HTNFullAccess= UserRS("HTNFullAccess")
					UserRS.Close
					Set UserRS=Nothing


					'Set the SQL2 string
					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qProviders"
					objCmd2.CommandType = adCmdStoredProc
					objCmd2.Parameters.Append objParm

					Set objRS2 = objCmd2.Execute

					Do While not objRS2.EOF
					%>
				<form action="providers.asp?ID=<%=Request.QueryString ("ID")%>" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">
					<input type="hidden" name="ID" value=<%=Request.QueryString ("ID")%>>
					<input type="hidden" name="PhyID" value=<%=objRS2 ("PhysicianID")%>>
					<hr color="#191995">
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><%=objRS2("LName")%>, <%=objRS2("FName")%>, <%=objRS2("Prefixe")%>
								
								<spacer>NPI: <%=objRS2("NPI")%></td>
							<td colspan="6"> </td>
						</tr>
						 <tr> <td > Specialty: <%=objRS2("Specialty")%> </td>
							<td colspan="6"> </td>
						 </tr>
						<tr> <td > <%=objRS2("Address1")%> </td>
							 <td colspan="3"> </td>
							 <td><font size="-2">UW</td>
							 <td><font size="-2"></td>
							<td><font size="-2">Resp.</td>
							
							<td><font size="-2">Resp.</td>
							<td><font size="-2">UW</td>
							<td></td>
						</tr>
						<tr>
							<td><%=objRS2("Address2")%></td>
							<td colspan="2"></td>
							<td><font size="-2">Primary</td>
							<td><font size="-2">Primary</td>
							<td><font size="-2">UW</td>
							<td><font size="-2">Immuno</td>
							
							<td><font size="-2">Charity</td>
							<td><font size="-2">Mailorder</td>
							<td></td>
						</tr>
						<tr>
							<td><%=objRS2("City")%>, <%=objRS2("State")%>
								<spacer><%=objRS2("Zip")%>
								<spacer><%=objRS2("Country")%></td>
							<td><font size="-2">Referring</td>
							<td><font size="-2">PCP</td>
							<td><font size="-2">GI</td>
							<td><font size="-2">Nephrologist</td>
							<td><font size="-2">Study</td>
							<td><font size="-2">Rx</td>
							<td><font size="-2">Rx</td>
							<td><font size="-2">Pharmacy</td>
							<td><font size="-2">Inactive</td>
						</tr>
						<tr>
							<td>Phone: <%=objRS2("Phone")%>
									<spacer>Fax: <%=objRS2("Fax")%></td>
							<td align="center">
									<input type=checkbox name=chkReferring value=1
										<% If objRS2("Referring")=True then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkPCP value=1
										<% If objRS2("PCP") then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkPrimGI value=1
										<% If objRS2("PrimGI") then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkUWPrimNeph value=1
										<% If objRS2("UWPrimNeph") then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkUWStudy value=1
										<% If objRS2("UWStudy") then Response.Write "Checked"%>></td>						
							<td align="center">
									<input type=checkbox name=chkImmunoRx value=1
										<% If objRS2("ImmunoRx") then Response.Write "Checked"%>></td>
							
							<td align="center">
									<input type=checkbox name=chkCharityRx value=1
										<% If objRS2("CharityRx") then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkUWMailorder value=1
										<% If objRS2("UWMailorder") then Response.Write "Checked"%>></td>			
							<td align="center">
								<input type=checkbox name=chkInactive value=1
										<% If objRS2("Inactive") then Response.Write "Checked"%>></td>
						</tr>
						<tr>
							<td>Email: <%=objRS2("Email")%></td>
							<td colspan="6"></td>
						</tr>
						<tr>
							<td>Comments: <%=objRS2("Comments")%></td>
							<td colspan="6">Note: <input type=text name=txtNote  size="35" value='<%=objRS2("Note")%>' ID="Text1"></td>
						</tr>
						<tr>
							<td><%If objRS2("CareEverywhere") then response.write "Uses CareEverywhere"%></td>
							<td colspan="6"></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="6">
								<%If FullAccess or HTNFullAccess   then%>
								<Input type=submit name=btnSubmit value=Save ID="Submit1">
								<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset1">
								<%End If%>
							</td>
						</tr>
						<tr><td colspan="7"><input type="button" value="Edit" onClick="window.location.href='editPhysician.asp?PID=<%=objRS2("PhysicianID")%>&ID=<%=Request.QueryString("ID")%>' " ></td></tr>
					</table>
					<p>
				</form>
				<%


					objRS2.MoveNext
				Loop
				%>
				<%If FullAccess or HTNFullAccess  then%>
					<form action="addProvider.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmAdd">
					<input type="hidden" name="ID" value='<%=Request.QueryString("ID")%>'>
					<input type="submit" name="btnSubmit" value="Add Provider">
					</form>
				<%End If%>
				<%
					'Close and dereference database objects
					objRS2.Close
					Set objRS2 = Nothing
					objRS1.Close
					Set objRS1 = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing
					Set objCmd2 = Nothing
					oConn.Close
					Set oConn = Nothing

' *******************************************************************************************************
' * Step2: Display the updated Providers of a selected patient when Save is pressed
' *******************************************************************************************************
		ElseIf Request.Form("Action") = "Update" Then


			

					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strSQL = "UPDATE Providers SET"

					'Set the first parameter flag to true
					blnFirstParameter = True

					If Len(Request.Form("txtRecReq"))=0 Then
						'Add the value to the SQL string
						If blnFirstParameter Then
						strSQL = strSQL & " RecordsReq = Null"
						Else
						strSQL = strSQL & ", RecordsReq = Null"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					Else If blnFirstParameter Then
						strSQL = strSQL & " RecordsReq = '"
						Else
						strSQL = strSQL & ", RecordsReq = '"
						End If
						strSQL = strSQL & Cstr(Request.Form("txtRecReq")) & "'"
						'Set the first parameter flag to false
						blnFirstParameter = False
					End If
					
					If blnFirstParameter Then
						strSQL = strSQL & " Note = '"
						Else
						strSQL = strSQL & ", Note = '"
						End If
						strSQL = strSQL & Cstr(Request.Form("txtNote")) & "'"
						'Set the first parameter flag to false
						blnFirstParameter = False

					
                    'Add the value if checked to the SQL string
					If Request.Form("chkUWPrimNeph")=1 Then
						If blnFirstParameter Then
						strSQL = strSQL & " UWPrimNeph = 1"
						Else
						strSQL = strSQL & ", UWPrimNeph = 1"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					Else
						If blnFirstParameter Then
						strSQL = strSQL & " UWPrimNeph = 0"
						Else
						strSQL = strSQL & ", UWPrimNeph = 0"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					End If
					
					
					 'Add the value if checked to the SQL string
					If Request.Form("chkUWStudy")=1 Then
						If blnFirstParameter Then
						strSQL = strSQL & " UWStudy = 1"
						Else
						strSQL = strSQL & ", UWStudy = 1"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					Else
						If blnFirstParameter Then
						strSQL = strSQL & " UWStudy = 0"
						Else
						strSQL = strSQL & ", UWStudy = 0"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					End If
					
					
					'Add the value if checked to the SQL string
					If Request.Form("chkPCP")=1 Then
						If blnFirstParameter Then
						strSQL = strSQL & " PCP = 1"
						Else
						strSQL = strSQL & ", PCP = 1"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					Else
						If blnFirstParameter Then
						strSQL = strSQL & " PCP = 0"
						Else
						strSQL = strSQL & ", PCP = 0"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					End If
					
					'Add the value if checked to the SQL string
					If Request.Form("chkPrimGI")=1 Then
						If blnFirstParameter Then
						strSQL = strSQL & " PrimGI = 1"
						Else
						strSQL = strSQL & ", PrimGI = 1"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					Else
						If blnFirstParameter Then
						strSQL = strSQL & " PrimGI = 0"
						Else
						strSQL = strSQL & ", PrimGI = 0"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					End If
					
					'Add the value if checked to the SQL string
					If Request.Form("chkCharityRx")=1 Then
						If blnFirstParameter Then
						strSQL = strSQL & " CharityRx = 1"
						Else
						strSQL = strSQL & ", CharityRx = 1"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					Else
						If blnFirstParameter Then
						strSQL = strSQL & " CharityRx = 0"
						Else
						strSQL = strSQL & ", CharityRx = 0"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					End If
					
					If Request.Form("chkUWMailorder")=1 Then
						If blnFirstParameter Then
						strSQL = strSQL & " UWMailorder = 1"
						Else
						strSQL = strSQL & ", UWMailorder = 1"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					Else
						If blnFirstParameter Then
						strSQL = strSQL & " UWMailorder = 0"
						Else
						strSQL = strSQL & ", UWMailorder = 0"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					End If
					
					'Add the value if checked to the SQL string
					If Request.Form("chkImmunoRx")=1 Then
						If blnFirstParameter Then
						strSQL = strSQL & " ImmunoRx = 1"
						Else
						strSQL = strSQL & ", ImmunoRx = 1"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					Else
						If blnFirstParameter Then
						strSQL = strSQL & " ImmunoRx = 0"
						Else
						strSQL = strSQL & ", ImmunoRx = 0"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					End If

					'Add the value if checked to the SQL string
					If Request.Form("chkReferring")=1 Then
						If blnFirstParameter Then
						strSQL = strSQL & " Referring = 1"
						Else
						strSQL = strSQL & ", Referring = 1"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					Else
						If blnFirstParameter Then
						strSQL = strSQL & " Referring = 0"
						Else
						strSQL = strSQL & ", Referring = 0"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					End If

					'Add the value if checked to the SQL string
					If Request.Form("chkInactive")=1 Then
						If blnFirstParameter Then
						strSQL = strSQL & " Inactive = 1"
						Else
						strSQL = strSQL & ", Inactive = 1"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					
					End If

					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.Form("ID") &") AND Inactive = 0 AND (PhysicianID =" & Request.Form("PhyID") &") "

					'Create and open the database object
					Set objConn = Server.CreateObject("ADODB.Connection")
					objConn.open Session("conn_max")

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = objConn
					objCmd.CommandText = strSQL
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					'Close and dereference database objects
					Set objCmd = Nothing

		'if referring provider changes update automatically Initial Contact referring provider
					If Request.Form("chkReferring")=1 and Request.Form("chkInactive")=0 Then
						'Start building the SQL string
						strSQL5 = "UPDATE Workup set ProviderCalling="&Request.Form("PhyID")&" Where PatientID ="&Request.Form("ID")&" "
						
						'Create the command object
						Set objCmd5 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd5.ActiveConnection = objConn
						objCmd5.CommandText = strSQL5
						objCmd5.CommandType = adCmdText

						'Execute the command
						objCmd5.Execute

						'Close and dereference database objects
						Set objCmd5 = Nothing
	
					End If

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = objConn
					objCmd.CommandText = "qpagePatientInfo"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("ID")
					objCmd.Parameters.Append objParm

					Set objRS1 = objCmd.Execute%>

			<tr>
				
				<td valign="top" width="597">
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb">
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS1("LastName")%>, <%=objRS1("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS1("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS1("HospitalNum")%>  DOB: <%=objRS1("DOB")%></b></Font></td>
							</tr>
					</table>
					<%
					'Set the SQL2 string
					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = objConn
					objCmd2.CommandText = "qProviders"
					objCmd2.CommandType = adCmdStoredProc
					objCmd2.Parameters.Append objParm

					Set objRS2 = objCmd2.Execute

					Do While not objRS2.EOF
					%>
				<form action="providers.asp?ID=<%=Request.Form("ID")%>" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">
					<input type="hidden" name="ID" value=<%=Request.Form ("ID")%>>
					<input type="hidden" name="PhyID" value=<%=objRS2 ("PhysicianID")%>>
					<hr color="#191995">
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><%=objRS2("LName")%>, <%=objRS2("FName")%>, <%=objRS2("Prefixe")%>
								
								<spacer>NPI: <%=objRS2("NPI")%></td>
							<td colspan="6"> </td>
						</tr>
						 <tr> <td > Specialty: <%=objRS2("Specialty")%> </td>
							<td colspan="6"> </td>
						 </tr>
						<tr> <td > <%=objRS2("Address1")%> </td>
							 <td colspan="3"> </td>
							 <td><font size="-2">UW</td>
							 <td><font size="-2"></td>
							<td><font size="-2">Resp.</td>
							
							<td><font size="-2">Resp.</td>
							<td><font size="-2">UW</td>
							<td></td>
						</tr>
						<tr>
							<td><%=objRS2("Address2")%></td>
							<td colspan="2"></td>
							<td><font size="-2">Primary</td>
							<td><font size="-2">Primary</td>
							<td><font size="-2">UW</td>
							<td><font size="-2">Immuno</td>
							<td><font size="-2">Charity</td>
							<td><font size="-2">Mailorder</td>
							<td></td>
						</tr>
						<tr>
							<td><%=objRS2("City")%>, <%=objRS2("State")%>
								<spacer><%=objRS2("Zip")%>
								<spacer><%=objRS2("Country")%></td>
							<td><font size="-2">Referring</td>
							<td><font size="-2">PCP</td>
							<td><font size="-2">GI</td>
							<td><font size="-2">Nephrologist</td>
							<td><font size="-2">Study</td>
							<td><font size="-2">Rx</td>
							<td><font size="-2">Rx</td>
							<td><font size="-2">Pharmacy</td>
							<td><font size="-2">Inactive</td>
						</tr>
						<tr>
							<td>Phone: <%=objRS2("Phone")%>
									<spacer>Fax: <%=objRS2("Fax")%></td>
							<td align="center">
									<input type=checkbox name=chkReferring value=1
										<% If objRS2("Referring")=True then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkPCP value=1
										<% If objRS2("PCP") then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkPrimGI value=1
										<% If objRS2("PrimGI") then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkUWPrimNeph value=1
										<% If objRS2("UWPrimNeph") then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkUWStudy value=1
										<% If objRS2("UWStudy") then Response.Write "Checked"%>></td>			
							<td align="center">
									<input type=checkbox name=chkImmunoRx value=1
										<% If objRS2("ImmunoRx") then Response.Write "Checked"%>></td>
							
							<td align="center">
									<input type=checkbox name=chkCharityRx value=1
										<% If objRS2("CharityRx") then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkUWMailorder value=1
										<% If objRS2("UWMailorder") then Response.Write "Checked"%>></td>			
							<td align="center">
								<input type=checkbox name=chkInactive value=1
										<% If objRS2("Inactive") then Response.Write "Checked"%>></td>
						</tr>
						<tr>
							<td>Email: <%=objRS2("Email")%></td>
							<td colspan="6"></td>
						</tr>
						<tr>
							<td>Comments: <%=objRS2("Comments")%></td>
							<td colspan="6">Note: <input type=text name=txtNote  size="35" value='<%=objRS2("Note")%>' ID="Text2"></td>
						</tr>
						<tr>
							<td><%If objRS2("CareEverywhere") then response.write "Uses CareEverywhere"%></td>
							<td colspan="6"></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="6">
								
								<Input type=submit name=btnSubmit value=Save ID="Submit2">
								<Input Type="reset" Value="Reset" ID="Reset2" NAME="Reset1">
								
							</td>
						</tr>
						<tr><td colspan="7"><input type="button" value="Edit" onClick="window.location.href='editPhysician.asp?PID=<%=objRS2("PhysicianID")%>&ID=<%=Request.QueryString("ID")%>' " ID="Button1" NAME="Button1"></td></tr>
					
					</table>
					<p>
				</form>
				<%

					objRS2.MoveNext
				Loop
				%>
					<form action="addProvider.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmAdd">
					<input type="hidden" name="ID" value='<%=Request.Form("ID")%>'>
					<input type="submit" name="btnSubmit" value="Add Provider">
					</form>
				<%
					'Close and dereference database objects
					objRS2.Close
					Set objRS2 = Nothing
					objRS1.Close
					Set objRS1 = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing
					Set objCmd2 = Nothing
					objConn.Close
					Set objConn = Nothing


' *******************************************************************************************************
' * Step3: Display the updated Physicians of a selected patient from updatePhysician.asp
' *******************************************************************************************************
		ElseIf Request.Form("Action") = "UpdatePhy" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strSQL = "UPDATE Physicians SET"

					'Set the first parameter flag to true
					blnFirstParameter = True

					'Add the value to the SQL string
					strSQL = strSQL & " LName = '" &Cstr(newstr(Request.Form("txtLName"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " FName = '"
					Else
					strSQL = strSQL & ", FName = '"
					End If
					strSQL = strSQL &	 Cstr(Request.Form("txtFName")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Prefixe = '"
					Else
					strSQL = strSQL & ", Prefixe = '"
					End If
					strSQL = strSQL &	Cstr(Request.Form("txtPrefixe")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " NPI = '"
					Else
					strSQL = strSQL & ", NPI = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtNPI")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False


					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Address1 = '"
					Else
					strSQL = strSQL & ", Address1 = '"
					End If
					strSQL = strSQL &Cstr(newstr(Request.Form("txtAddress1"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Address2 = '"
					Else
					strSQL = strSQL & ", Address2 = '"
					End If
					strSQL = strSQL &Cstr(newstr(Request.Form("txtAddress2"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Specialty = '"
					Else
					strSQL = strSQL & ", Specialty = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtSpecialty")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Phone = '"
					Else
					strSQL = strSQL & ", Phone = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtPhone")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " City = '"
					Else
					strSQL = strSQL & ", City = '"
					End If
					strSQL = strSQL &Cstr(newstr(Request.Form("txtCity"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Fax = '"
					Else
					strSQL = strSQL & ", Fax = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtFax")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " State = '"
					Else
					strSQL = strSQL & ", State = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtState")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Zip = '"
					Else
					strSQL = strSQL & ", Zip = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtZip")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Email = '"
					Else
					strSQL = strSQL & ", Email = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtEmail")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Country = '"
					Else
					strSQL = strSQL & ", Country = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtCountry")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Comments = '"
					Else
					strSQL = strSQL & ", Comments = '"
					End If
					strSQL = strSQL &Cstr(newstr(Request.Form("txtComments"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False
					
					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " CareEverywhere = "
					Else
					strSQL = strSQL & ", CareEverywhere = "
					End If
					If Request.Form("txtCareEverywhere") = 1 Then
					strSQL = strSQL & " 1 "
					Else
					strSQL = strSQL & " 0 "
					End If

					'Set the Where clause
					strSQL = strSQL & " Where PhysicianID =" & Request.Form("PhyID") &" "

					'Create and open the database object
					Set objConn = Server.CreateObject("ADODB.Connection")
					objConn.open Session("conn_max")

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = objConn
					objCmd.CommandText = strSQL
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					'Close and dereference database objects
					Set objCmd = Nothing

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = objConn
					objCmd.CommandText = "qpagePatientInfo"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("ID")
					objCmd.Parameters.Append objParm

					Set objRS1 = objCmd.Execute
					%>

			<tr>
				
				<td valign="top" width="597">
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb">
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS1("LastName")%>, <%=objRS1("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS1("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS1("HospitalNum")%>  DOB: <%=objRS1("DOB")%></b></Font></td>
							</tr>
					</table>
					<%
					'Set the SQL2 string
					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = objConn
					objCmd2.CommandText = "qProviders"
					objCmd2.CommandType = adCmdStoredProc
					objCmd2.Parameters.Append objParm

					Set objRS2 = objCmd2.Execute

					Do While not objRS2.EOF
					%>
				<form action="providers.asp?ID=<%=Request.Form("ID")%>" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">
					<input type="hidden" name="ID" value=<%=Request.Form ("ID")%>>
					<input type="hidden" name="PhyID" value=<%=objRS2 ("PhysicianID")%>>
					<hr color="#191995">
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><%=objRS2("LName")%>, <%=objRS2("FName")%>, <%=objRS2("Prefixe")%>
								
								<spacer>NPI: <%=objRS2("NPI")%></td>
							<td colspan="6"> </td>
						</tr>
						 <tr> <td > Specialty: <%=objRS2("Specialty")%> </td>
							<td colspan="6"> </td>
						 </tr>
						<tr> <td > <%=objRS2("Address1")%> </td>
							 <td colspan="3"> </td>
							 <td><font size="-2">UW</td>
							<td><font size="-2">Resp.</td>
							<td><font size="-2"></td>
							<td><font size="-2">Resp.</td>
							<td><font size="-2">UW</td>
							<td></td>
						</tr>
						<tr>
							<td><%=objRS2("Address2")%></td>
							<td colspan="2"></td>
							<td><font size="-2">Primary</td>
							<td><font size="-2">Primary</td>
							<td><font size="-2">UW</td>
							<td><font size="-2">Immuno</td>
							<td><font size="-2">Charity</td>
							<td><font size="-2">Mailorder</td>
							<td></td>
						</tr>
						<tr>
							<td><%=objRS2("City")%>, <%=objRS2("State")%>
								<spacer><%=objRS2("Zip")%>
								<spacer><%=objRS2("Country")%></td>
							<td><font size="-2">Referring</td>
							<td><font size="-2">PCP</td>
							<td><font size="-2">GI</td>
							<td><font size="-2">Nephrologist</td>
							<td><font size="-2">Study</td>
							<td><font size="-2">Rx</td>
							<td><font size="-2">Rx</td>
							<td><font size="-2">Pharmacy</td>
							<td><font size="-2">Inactive</td>
						</tr>
						<tr>
							<td>Phone: <%=objRS2("Phone")%>
									<spacer>Fax: <%=objRS2("Fax")%></td>
							<td align="center">
									<input type=checkbox name=chkReferring value=1
										<% If objRS2("Referring")=True then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkPCP value=1
										<% If objRS2("PCP") then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkPrimGI value=1
										<% If objRS2("PrimGI") then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkUWPrimNeph value=1
										<% If objRS2("UWPrimNeph") then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkUWStudy value=1
										<% If objRS2("UWStudy") then Response.Write "Checked"%>></td>						
							<td align="center">
									<input type=checkbox name=chkImmunoRx value=1
										<% If objRS2("ImmunoRx") then Response.Write "Checked"%>></td>
							
							<td align="center">
									<input type=checkbox name=chkCharityRx value=1
										<% If objRS2("CharityRx") then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkUWMailorder value=1
										<% If objRS2("UWMailorder") then Response.Write "Checked"%>></td>			
							<td align="center">
								<input type=checkbox name=chkInactive value=1
										<% If objRS2("Inactive") then Response.Write "Checked"%>></td>
						</tr>
						<tr>
							<td>Email: <%=objRS2("Email")%></td>
							<td colspan="6"></td>
						</tr>
						<tr>
							<td>Comments: <%=objRS2("Comments")%></td>
							<td colspan="6">Note: <input type=text name=txtNote  size="35" value='<%=objRS2("Note")%>' ID="Text3"></td>
						</tr>
						<tr>
							<td><%If objRS2("CareEverywhere") then response.write "Uses CareEverywhere"%></td>
							<td colspan="6"></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="6">
								
								<Input type=submit name=btnSubmit value=Save ID="Submit3">
								<Input Type="reset" Value="Reset" ID="Reset3" NAME="Reset3">
							
							</td>
						</tr>
						<tr><td colspan="7"><input type="button" value="Edit" onClick="window.location.href='editPhysician.asp?PID=<%=objRS2("PhysicianID")%>&ID=<%=Request.QueryString("ID")%>' " ID="Button2" NAME="Button2"></td></tr>
					
					</table>
					<p>
				</form>
				<%

					objRS2.MoveNext
				Loop
				%>
					<form action="addProvider.asp?ID=<%=Request.Form("ID")%>" method="post" name="frmAdd">
					<input type="hidden" name="ID" value='<%=Request.Form("ID")%>'>
					<input type="submit" name="btnSubmit" value="Add Provider">
					</form>
				<%
					'Close and dereference database objects
					objRS2.Close
					Set objRS2 = Nothing
					objRS1.Close
					Set objRS1 = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing
					Set objCmd2 = Nothing
					objConn.Close
					Set objConn = Nothing

' *******************************************************************************************************
' * Step4: Display the added existing provider from addProvider.asp
' *******************************************************************************************************
		ElseIf Len(Request.QueryString("PhysID"))>0 Then
					%>
			<tr>
				
				<td valign="top" width="597">
				<%
				
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into Providers (PatientID, PhysicianID) Values (" &CStr(Request.QueryString("ID")) & "," &CStr(Request.QueryString("PhysID"))&")"

					'Create and open the database object
					Set objConn = Server.CreateObject("ADODB.Connection")
					objConn.open Session("conn_max")

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = objConn
					objCmd.CommandText = strInsert
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					'Close and dereference database objects
					Set objCmd = Nothing

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = objConn
					objCmd.CommandText = "qpagePatientInfo"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")
					objCmd.Parameters.Append objParm

					Set objRS1 = objCmd.Execute
					%>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb">
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS1("LastName")%>, <%=objRS1("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS1("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS1("HospitalNum")%>  DOB: <%=objRS1("DOB")%></b></Font></td>
							</tr>
					</table>
					<%
					'Set the SQL2 string
					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = objConn
					objCmd2.CommandText = "qProviders"
					objCmd2.CommandType = adCmdStoredProc
					objCmd2.Parameters.Append objParm

					Set objRS2 = objCmd2.Execute

					Do While not objRS2.EOF
					%>
				<form action="providers.asp?ID=<%=Request.QueryString ("ID")%>" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">
					<input type="hidden" name="ID" value=<%=Request.QueryString ("ID")%>>
					<input type="hidden" name="PhyID" value=<%=objRS2 ("PhysicianID")%>>
					<hr color="#191995">
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><%=objRS2("LName")%>, <%=objRS2("FName")%>, <%=objRS2("Prefixe")%>
								
								<spacer>NPI: <%=objRS2("NPI")%></td>
							<td colspan="6"> </td>
						</tr>
						 <tr> <td > Specialty: <%=objRS2("Specialty")%> </td>
							<td colspan="6"> </td>
						 </tr>
						<tr> <td > <%=objRS2("Address1")%> </td>
							 <td colspan="3"> </td>
							 <td><font size="-2">UW</td>
							<td><font size="-2"></td>
							<td><font size="-2">Resp.</td>
							<td><font size="-2">Resp.</td>
							<td><font size="-2">UW</td>
							<td></td>
						</tr>
						<tr>
							<td><%=objRS2("Address2")%></td>
							<td colspan="2"></td>
							<td><font size="-2">Primary</td>
							<td><font size="-2">Primary</td>
							<td><font size="-2">UW</td>
							<td><font size="-2">Immuno</td>
							<td><font size="-2">Charity</td>
							<td><font size="-2">Mailorder</td>
							<td></td>
						</tr>
						<tr>
							<td><%=objRS2("City")%>, <%=objRS2("State")%>
								<spacer><%=objRS2("Zip")%>
								<spacer><%=objRS2("Country")%></td>
							<td><font size="-2">Referring</td>
							<td><font size="-2">PCP</td>
							<td><font size="-2">GI</td>
							<td><font size="-2">Nephrologist</td>
							<td><font size="-2">Study</td>
							<td><font size="-2">Rx</td>
							<td><font size="-2">Rx</td>
							<td><font size="-2">Pharmacy</td>
							<td><font size="-2">Inactive</td>
						</tr>
						<tr>
							<td>Phone: <%=objRS2("Phone")%>
									<spacer>Fax: <%=objRS2("Fax")%></td>
							<td align="center">
									<input type=checkbox name=chkReferring value=1
										<% If objRS2("Referring")=True then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkPCP value=1
										<% If objRS2("PCP") then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkPrimGI value=1
										<% If objRS2("PrimGI") then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkUWPrimNeph value=1
										<% If objRS2("UWPrimNeph") then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkUWStudy value=1
										<% If objRS2("UWStudy") then Response.Write "Checked"%>></td>						
							<td align="center">
									<input type=checkbox name=chkImmunoRx value=1
										<% If objRS2("ImmunoRx") then Response.Write "Checked"%>></td>
							
							<td align="center">
									<input type=checkbox name=chkCharityRx value=1
										<% If objRS2("CharityRx") then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkUWMailorder value=1
										<% If objRS2("UWMailorder") then Response.Write "Checked"%>></td>			
							<td align="center">
								<input type=checkbox name=chkInactive value=1
										<% If objRS2("Inactive") then Response.Write "Checked"%>></td>
						</tr>
						<tr>
							<td>Email: <%=objRS2("Email")%></td>
							<td colspan="6"></td>
						</tr>
						<tr>
							<td>Comments: <%=objRS2("Comments")%></td>
							<td colspan="6">Note: <input type=text name=txtNote  size="35" value='<%=objRS2("Note")%>' ID="Text4"></td>
						</tr>
						<tr>
							<td><%If objRS2("CareEverywhere") then response.write "Uses CareEverywhere"%></td>
							<td colspan="6"></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="6">
								
								<Input type=submit name=btnSubmit value=Save ID="Submit4">
								<Input Type="reset" Value="Reset" ID="Reset4" NAME="Reset4">
							
							</td>
						</tr>
						<tr><td colspan="7"><input type="button" value="Edit" onClick="window.location.href='editPhysician.asp?PID=<%=objRS2("PhysicianID")%>&ID=<%=Request.QueryString("ID")%>' " ID="Button3" NAME="Button3"></td></tr>
					
					</table>
					<p>
				</form>
				<%

					objRS2.MoveNext
				Loop
				%>
					<form action="addProvider.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmAdd">
					<input type="hidden" name="ID" value='<%=Request.QueryString("ID")%>'>
					<input type="submit" name="btnSubmit" value="Add Provider">
					</form>
				<%
					'Close and dereference database objects
					objRS2.Close
					Set objRS2 = Nothing
					objRS1.Close
					Set objRS1 = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing
					Set objCmd2 = Nothing
					objConn.Close
					Set objConn = Nothing
				

' *******************************************************************************************************
' * Step5: Add the new Physician of a selected patient from addProvider.asp
' *******************************************************************************************************
		ElseIf Request.Form("Action") = "AddNew" Then
					%>
			<tr>
				
				<td valign="top" width="597"><%
				If 	Len(Request.Form("txtLName"))=0 or Len(Request.Form("txtFName"))=0 Then
					Response.Write "<p>You must enter a Last Name and a First Name"
					Response.Write "<BR> Click Back</p>"
				Else
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into Physicians (LName, FName"
					strValues = "Values ('" &CStr(newstr(Request.Form("txtLName"))) & _
								"','" &CStr(Request.Form("txtFName") )&"'"

					'Add the value if present
					If Len(Request.Form("txtPrefixe"))>0 Then
					strInsert = strInsert & ", Prefixe"
					strValues = strValues &", '"& Cstr(Request.Form("txtPrefixe")) & "'"
					End If

					
					strInsert = strInsert & ", UPIN"
					strValues = strValues &", '*****'"
					

					'Add the value if present
					If Len(Request.Form("txtNPI"))>0 Then
					strInsert = strInsert & ", NPI"
					strValues = strValues &", '"& Cstr(Request.Form("txtNPI")) & "'"
					End If



					'Add the value if present
					If Len(Request.Form("txtAddress1"))>0 Then
					strInsert = strInsert & ", Address1"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtAddress1"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtAddress2"))>0 Then
					strInsert = strInsert & ", Address2"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtAddress2"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtPhone"))>0 Then
					strInsert = strInsert & ", Phone"
					strValues = strValues &", '"& Cstr(Request.Form("txtPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtEmail"))>0 Then
					strInsert = strInsert & ", Email"
					strValues = strValues &", '"& Cstr(Request.Form("txtEmail")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtSpecialty"))>0 Then
					strInsert = strInsert & ", Specialty"
					strValues = strValues &", '"& Cstr(Request.Form("txtSpecialty")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtComments"))>0 Then
					strInsert = strInsert & ", Comments"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtComments"))) & "'"
					End If
					
					If Request.Form("txtCareEverywhere") = 1 Then
					strInsert = strInsert & ", CareEverywhere"
					strValues = strValues &", 1 "
					Else
					strInsert = strInsert & ", CareEverywhere"
					strValues = strValues &", 0  "
					End If

					'Add the value if present
					If Len(Request.Form("txtCity"))>0 Then
					strInsert = strInsert & ", City"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtCity"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtFax"))>0 Then
					strInsert = strInsert & ", Fax"
					strValues = strValues &", '"& Cstr(Request.Form("txtFax")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtState"))>0 Then
					strInsert = strInsert & ", State"
					strValues = strValues &", '"& Cstr(Request.Form("txtState")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtZip"))>0 Then
					strInsert = strInsert & ", Zip"
					strValues = strValues &", '"& Cstr(Request.Form("txtZip")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCountry"))>0 Then
					strInsert = strInsert & ", Country"
					strValues = strValues &", '"& Cstr(Request.Form("txtCountry")) & "'"
					End If

					'Create and open the database object
					Set objConn = Server.CreateObject("ADODB.Connection")
					objConn.open Session("conn_max")

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = objConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					Dim maxnum
					'Get autonumber field value of record just inserted
					strSQL="SELECT Max(PhysicianID) AS maxnum FROM Physicians"
					Set objRS3 = objConn.Execute(strSQL)
					maxnum = objRS3("maxnum").Value

					'Close and dereference database objects
					Set objCmd = Nothing

					'Start building the SQL string
					strInsert = "Insert into Providers (PatientID, PhysicianID) Values (" &CStr(Request.Form("ID")) & "," & maxnum &")"
					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = objConn
					objCmd.CommandText = strInsert
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					'Close and dereference database objects
					Set objCmd = Nothing

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = objConn
					objCmd.CommandText = "qpagePatientInfo"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("ID")
					objCmd.Parameters.Append objParm

					Set objRS1 = objCmd.Execute
					%>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb">
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS1("LastName")%>, <%=objRS1("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS1("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS1("HospitalNum")%>  DOB: <%=objRS1("DOB")%></b></Font></td>
							</tr>
					</table>
					<%
					'Set the SQL2 string
					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = objConn
					objCmd2.CommandText = "qProviders"
					objCmd2.CommandType = adCmdStoredProc
					objCmd2.Parameters.Append objParm

					Set objRS2 = objCmd2.Execute

					Do While not objRS2.EOF
					%>
					<form action="providers.asp?ID=<%=Request.Form("ID")%>" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">
					<input type="hidden" name="ID" value='<%=Request.Form ("ID")%>'>
					<input type="hidden" name="PhyID" value='<%=objRS2 ("PhysicianID")%>'>
					<hr color="#191995">
				<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><%=objRS2("LName")%>, <%=objRS2("FName")%>, <%=objRS2("Prefixe")%>
								
								<spacer>NPI: <%=objRS2("NPI")%></td>
							<td colspan="6"> </td>
						</tr>
						 <tr> <td > Specialty: <%=objRS2("Specialty")%> </td>
							<td colspan="6"> </td>
						 </tr>
						<tr> <td > <%=objRS2("Address1")%> </td>
							 <td colspan="3"> </td>
							 <td><font size="-2">UW</td>
							<td><font size="-2"></td>
							<td><font size="-2">Resp.</td>
							<td><font size="-2">Resp.</td>
							<td><font size="-2">UW</td>
							<td></td>
						</tr>
						<tr>
							<td><%=objRS2("Address2")%></td>
							<td colspan="2"></td>
							<td><font size="-2">Primary</td>
							<td><font size="-2">Primary</td>
							<td><font size="-2">UW</td>
							<td><font size="-2">Immuno</td>
							<td><font size="-2">Charity</td>
							<td><font size="-2">Mailorder</td>
							<td></td>
						</tr>
						<tr>
							<td><%=objRS2("City")%>, <%=objRS2("State")%>
								<spacer><%=objRS2("Zip")%>
								<spacer><%=objRS2("Country")%></td>
							<td><font size="-2">Referring</td>
							<td><font size="-2">PCP</td>
							<td><font size="-2">GI</td>
							<td><font size="-2">Nephrologist</td>
							<td><font size="-2">Study</td>
							<td><font size="-2">Rx</td>
							<td><font size="-2">Rx</td>
							<td><font size="-2">Pharmacy</td>
							<td><font size="-2">Inactive</td>
						</tr>
						<tr>
							<td>Phone: <%=objRS2("Phone")%>
									<spacer>Fax: <%=objRS2("Fax")%></td>
							<td align="center">
									<input type=checkbox name=chkReferring value=1
										<% If objRS2("Referring")=True then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkPCP value=1
										<% If objRS2("PCP") then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkPrimGI value=1
										<% If objRS2("PrimGI") then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkUWPrimNeph value=1
										<% If objRS2("UWPrimNeph") then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkUWStudy value=1
										<% If objRS2("UWStudy") then Response.Write "Checked"%>></td>						
							<td align="center">
									<input type=checkbox name=chkImmunoRx value=1
										<% If objRS2("ImmunoRx") then Response.Write "Checked"%>></td>
							
							<td align="center">
									<input type=checkbox name=chkCharityRx value=1
										<% If objRS2("CharityRx") then Response.Write "Checked"%>></td>
							<td align="center">
									<input type=checkbox name=chkUWMailorder value=1
										<% If objRS2("UWMailorder") then Response.Write "Checked"%>></td>			
							<td align="center">
								<input type=checkbox name=chkInactive value=1
										<% If objRS2("Inactive") then Response.Write "Checked"%>></td>
						</tr>
						<tr>
							<td>Email: <%=objRS2("Email")%></td>
							<td colspan="6"></td>
						</tr>
						<tr>
							<td>Comments: <%=objRS2("Comments")%></td>
							<td colspan="6">Note: <input type=text name=txtNote  size="35" value='<%=objRS2("Note")%>' ID="Text5"></td>
						</tr>
						<tr>
							<td><%If objRS2("CareEverywhere") then response.write "Uses CareEverywhere"%></td>
							<td colspan="6"></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="6">
								
								<Input type=submit name=btnSubmit value=Save ID="Submit5">
								<Input Type="reset" Value="Reset" ID="Reset5" NAME="Reset5">
							
							</td>
						</tr>
						<tr><td colspan="7"><input type="button" value="Edit" onClick="window.location.href='editPhysician.asp?PID=<%=objRS2("PhysicianID")%>&ID=<%=Request.QueryString("ID")%>' " ID="Button4" NAME="Button4"></td></tr>
					
					</table>
					<p>
				</form>
				<%

					objRS2.MoveNext
				Loop
				%>
					<form action="addProvider.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmAdd">
					<input type="hidden" name="ID" value='<%=Request.Form("ID")%>'>
					<input type="submit" name="btnSubmit" value="Add Provider">
					</form>
					<%
					'Close and dereference database objects
					objRS3.Close
					Set objRS3 = Nothing
					objRS1.Close
					Set objRS1 = Nothing
					objRS2.Close
					Set objRS2 = Nothing

					Set objParm = Nothing
					Set objCmd = Nothing
					objConn.Close
					Set objConn = Nothing

			End If



			End If
					%>
					</td>
			</tr>
		</table>
	</body>

</html>

