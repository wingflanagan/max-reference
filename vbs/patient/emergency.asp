<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">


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
		if (emptyvalidation(txtFlagStartDate,"The Start Date for the flag is empty")==false) {txtFlagStartDate.focus(); return false;};
		if (emptyvalidation(txtFlagEndDate,"The End Date for the flag is empty")==false) {txtFlagEndDate.focus(); return false;};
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


	</head>



	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			

		<% 'Declare variables needed
					Dim oConn
					Dim strInsert
					Dim objCmd
					Dim objParm
					Dim objConn
					Dim strValues
					Dim strSQL
					Dim objRS1
					Dim objRS
					Dim strSQL1
					Dim strSQL2
					Dim adCmdText
					Dim objCmd3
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



			If Request.Form("FlagAction") = "UpdateFlag" Then

				'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					strSQL = strSQL & " Flag = '"& Cstr(newstr(Request.Form("txtFlag"))) & "' "
					If Len(Request.Form("txtFlagStartDate"))>0 Then
					strSQL = strSQL & ", FlagStartDate ='"& Cstr(Request.Form("txtFlagStartDate")) & "'"
					Else
					strSQL = strSQL & ", FlagStartDate =Null"
					End If
					If Len(Request.Form("txtFlagEndDate"))>0 Then
					strSQL = strSQL & ", FlagEndDate ='"& Cstr(Request.Form("txtFlagEndDate")) & "'"
					Else
					strSQL = strSQL & ", FlagEndDate =Null"
					End If
					strSQL = strSQL & ", Alert ='"& Cstr(newstr(Request.Form("txtAlert"))) & "'"
					strSQL = strSQL & ", EPICUpdate ='"& Cstr(newstr(Request.Form("txtEPICUpdate"))) & "'"
					
					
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


			End If

			If Len(Request.Form("Action")) = 0 Then
' *******************************************************************************************************
' * Step1: Display the emergency contacts of a selected patient from scroll bar
' *******************************************************************************************************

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
				
				<td valign="top" width="597">

					<p>

					<%
					'Set the SQL string
					Set objRS= Server.CreateObject("ADODB.recordset")
					strSQL = "Select * from EmergencyContacts Where PatientID =" & Request.QueryString ("ID") &" order by PriorityNumber "
					'Open the recordset getting the patient details
					objRS.Open strSQL, oConn, 1, 3%>

					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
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

					<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td><form  action="emergency.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="FlagAction" value="UpdateFlag">
							</td>
							<td ><font color="Red">Temporary Flag*:</font></td>
							<td><input type=text name="txtFlag" size=20 value="<%=objRS1("Flag")%>"></td>
							<td>Start Flag*:</td>
							<td><input type=text name="txtFlagStartDate" size=10 onBlur="validate_date(this,'Study Date')" maxlength=10 value="<%=objRS1("FlagStartDate")%>"></td>
							<td>End Flag*:</td>
							<td><input type=text name="txtFlagEndDate" size=10 onBlur="validate_date(this,'Study Date')" maxlength=10 value="<%=objRS1("FlagEndDate")%>"></td>
							<td>
							</td>
						</tr>
						
						<tr>
							<td>
							</td>
							<td ><font color="Red">Medical Alert:</font></td>
							<td colspan ="5"><input type=text name="txtAlert" size=65 maxlength=1000 value="<%=objRS1("Alert")%>"></td>
							
							<td>
														</td>
						</tr>
						<tr>
							<td></td>
							<td colspan ="6"><input type=checkbox name="txtEPICUpdate" value=1 <%if objRS1("EPICUpdate") then Response.Write "CHECKED"%>>  EPIC Demographics Updated
							</td>
							
							<td>
							</td>
						</tr>
						<tr><td></td>
						<td><%If FullAccess then%>
							<input type=submit name=btnSubmit value="Save">
							<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
							<% End If%></td></tr>
						
						</form>
					</table>

					<%Do While not objRS.EOF%>
					<!-- #include file="emergDisplay.inc" -->
					<%objRS.MoveNext
					Loop
					%>

					<%If FullAccess then%>
					<form action="addEmerg.asp" method="post" name="frmAdd">
					<input type="hidden" name="ID" value='<%=Request.QueryString("ID")%>'>
					<input type=submit name=btnSubmit value="Add New">
					</form>
					<%end If%>
					<%
					'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					objRS1.Close
					Set objRS1 = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing
					Set strSQL = Nothing
					Set strSQL1 = Nothing



' *******************************************************************************************************
' * Step2: Display the updated emergency contacts of a selected patient from updateEmerg.asp
' *******************************************************************************************************
		ElseIf Request.Form("Action") = "Update" Then
					%>
				<tr>
				
				<td valign="top" width="597">

					<p>
				<%
				If 	Len(Request.Form("txtLName"))=0 or Len(Request.Form("txtFName"))=0 Then
					Response.Write "You must enter a Last Name and a First Name"
					Response.Write "<BR> Click Back"
				Else

					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strSQL = "UPDATE EmergencyContacts SET"

					'Set the first parameter flag to true
					blnFirstParameter = True

					'Add the value to the SQL string
					strSQL = strSQL & " LastName = '" & Cstr(newstr(Request.Form("txtLName"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " FirstName = '"
					Else
					strSQL = strSQL & ", FirstName = '"
					End If
					strSQL = strSQL &	 Cstr(Request.Form("txtFName")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " MiddleName = '"
					Else
					strSQL = strSQL & ", MiddleName = '"
					End If
					strSQL = strSQL &	Cstr(Request.Form("txtMName")) & "'"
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
					strSQL = strSQL & " Relationship = '"
					Else
					strSQL = strSQL & ", Relationship = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtRelation")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Address = '"
					Else
					strSQL = strSQL & ", Address = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtAddress")) & "'"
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
					strSQL = strSQL & " HomePhone = '"
					Else
					strSQL = strSQL & ", HomePhone = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtHPhone")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " City = '"
					Else
					strSQL = strSQL & ", City = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtCity")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " WorkPhone = '"
					Else
					strSQL = strSQL & ", WorkPhone = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtWPhone")) & "'"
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
					strSQL = strSQL & " OtherPhone = '"
					Else
					strSQL = strSQL & ", OtherPhone = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtOPhone")) & "'"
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
					strSQL = strSQL & " PriorityNumber = '"
					Else
					strSQL = strSQL & ", PriorityNumber = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtPriorityNumber")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

			
					'Set the Where clause
					strSQL = strSQL & " Where EmergID =" & Request.Form("RecordID") &" "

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

					'Set the SQL string
					Set objRS= Server.CreateObject("ADODB.recordset")
					strSQL = "Select * from EmergencyContacts Where PatientID =" & Request.Form ("ID") &" order by PriorityNumber "
					'Open the recordset getting the patient details
					objRS.Open strSQL, objConn, 1, 3%>

					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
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
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td><form  action="emergency.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="FlagAction" value="UpdateFlag">
							</td>
							<td ><font color="Red">Temporary Flag*:</font></td>
							<td><input type=text name="txtFlag" size=20 value="<%=objRS1("Flag")%>"></td>
							<td>Start Flag*:</td>
							<td><input type=text name="txtFlagStartDate" size=10 onBlur="validate_date(this,'Study Date')" maxlength=10 value="<%=objRS1("FlagStartDate")%>"></td>
							<td>End Flag*:</td>
							<td><input type=text name="txtFlagEndDate" size=10 onBlur="validate_date(this,'Study Date')" maxlength=10 value="<%=objRS1("FlagEndDate")%>"></td>
							<td></td>
						</tr>
						
						<tr>
							<td>
							</td>
							<td ><font color="Red">Medical Alert:</font></td>
							<td colspan ="5"><input type=text name="txtAlert" size=65 maxlength=1000 value="<%=objRS1("Alert")%>"></td>
							
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="Save">
							<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
							<% End If%>
							</td>
						</tr>
						
						</form>
					</table>

					<%Do While not objRS.EOF%>
					<!-- #include file="emergDisplay.inc" -->
					<%objRS.MoveNext
					Loop
					%>
					<form action="addEmerg.asp" method="post" name="frmAdd">
					<input type="hidden" name="ID" value='<%=Request.Form("ID")%>'>
					<input type=submit name=btnSubmit value="Add New">
					</form>
					<%
					'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					objRS1.Close
					Set objRS1 = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing
					objConn.Close
					Set objConn = Nothing
		End If



' *******************************************************************************************************
' * Step3: Display the new emergency contact  from addEmerg.html
' *******************************************************************************************************
		ElseIf Request.Form("Action") = "Add" Then
					%>
				<tr>
				
				<td valign="top" width="597">

					<p>
				<%
				If 	Len(Request.Form("txtLName"))=0 or Len(Request.Form("txtFName"))=0 Then
					Response.Write "You must enter a Last Name and a First Name"
					Response.Write "<BR> Click Back"
				Else
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into EmergencyContacts (PatientID, LastName, FirstName"
					strValues = "Values (" &CStr(Request.Form("ID")) & ",'" &CStr(newstr(Request.Form("txtLName"))) & _
								"','" &CStr(Request.Form("txtFName") )&"'"

					'Add the value if present
					If Len(Request.Form("txtMName"))>0 Then
					strInsert = strInsert & ", MiddleName"
					strValues = strValues &", '"& Cstr(Request.Form("txtMName")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtRelation"))>0 Then
					strInsert = strInsert & ", Relationship"
					strValues = strValues &", '"& Cstr(Request.Form("txtRelation")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtAddress"))>0 Then
					strInsert = strInsert & ", Address"
					strValues = strValues &", '"& Cstr(Request.Form("txtAddress")) & "'"
					End If
					
					'Add the value if present
					If Len(Request.Form("txtEmail"))>0 Then
					strInsert = strInsert & ", Email"
					strValues = strValues &", '"& Cstr(Request.Form("txtEmail")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtHPhone"))>0 Then
					strInsert = strInsert & ", HomePhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtHPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtComments"))>0 Then
					strInsert = strInsert & ", Comments"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtComments"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCity"))>0 Then
					strInsert = strInsert & ", City"
					strValues = strValues &", '"& Cstr(Request.Form("txtCity")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtWPhone"))>0 Then
					strInsert = strInsert & ", WorkPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtWPhone")) & "'"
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
					If Len(Request.Form("txtOPhone"))>0 Then
					strInsert = strInsert & ", OtherPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtOPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtPriorityNumber"))>0 Then
					strInsert = strInsert & ", PriorityNumber"
					strValues = strValues &", '"& Cstr(Request.Form("txtPriorityNumber")) & "'"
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

					'Close and dereference database objects
					Set objCmd = Nothing

					Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL2 = "Select * from EmergencyContacts Where PatientID ="  & Request.Form("ID") &" order by PriorityNumber "
					'Open the recordset getting the patient details
					objRS.Open strSQL2, objConn, 1, 3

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
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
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
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td><form  action="emergency.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="FlagAction" value="UpdateFlag">
							</td>
							<td ><font color="Red">Temporary Flag*:</font></td>
							<td><input type=text name="txtFlag" size=20 value="<%=objRS1("Flag")%>"></td>
							<td>Start Flag*:</td>
							<td><input type=text name="txtFlagStartDate" size=10 onBlur="validate_date(this,'Study Date')" maxlength=10 value="<%=objRS1("FlagStartDate")%>"></td>
							<td>End Flag*:</td>
							<td><input type=text name="txtFlagEndDate" size=10 onBlur="validate_date(this,'Study Date')" maxlength=10 value="<%=objRS1("FlagEndDate")%>"></td>
							<td></td>
						<tr>
						<tr>
							<td>
							</td>
							<td ><font color="Red">Medical Alert:</font></td>
							<td colspan ="5"><input type=text name="txtAlert" size=65 maxlength=1000 value="<%=objRS1("Alert")%>"></td>
							
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="Save">
							<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
							<% End If%>
							</td>
						</tr>
						
						</form>
					</table>

					<%Do While not objRS.EOF%>
					<!-- #include file="emergDisplay.inc" -->
					<%objRS.MoveNext
					Loop
					%>
					<form action="addEmerg.asp" method="post" name="frmAdd">
					<input type="hidden" name="ID" value='<%=Request.Form("ID")%>'>
					<input type=submit name=btnSubmit value="Add New">
					</form>
					<%
					'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					objRS1.Close
					Set objRS1 = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing

					objConn.Close
					Set objConn = Nothing
			End If
			End If
		oConn.Close
		Set oConn = Nothing				%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

