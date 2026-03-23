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
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim oConn
					Dim oRS1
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
					
					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing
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
				
				
				 'Start building the SQL string to update PatientDemo table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					
					strSQL = strSQL & "SWFlagFromSW ='"&Cstr(newstr(Request.Form("txtSWFlagFromSW"))) & "' "
					strSQL = strSQL & ", SWFlagFromNC ='"&Cstr(newstr(Request.Form("txtSWFlagFromNC"))) & "' "
					strSQL = strSQL & ", SWFlagFromMD ='"&Cstr(newstr(Request.Form("txtSWFlagFromMD"))) & "' "
					strSQL = strSQL & ", SWFlagFromPsych ='"&Cstr(newstr(Request.Form("txtSWFlagFromPsych"))) & "' "
					strSQL = strSQL & ", SWFlagFromNutrition ='"&Cstr(newstr(Request.Form("txtSWFlagFromNutrition"))) & "' "
															
					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" &Request.QueryString("ID")&") "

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
					
					Set objRS2 = objCmd2.Execute
				
				
				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from CaregiverContacts where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

				Do While not objRS1.EOF
					'Start building the SQL string
					strSQL = "UPDATE CaregiverContacts SET"

					'Set the first parameter flag to true
					blnFirstParameter = True

					'Add the value to the SQL string
					strSQL = strSQL & " LastName = '" & Cstr(newstr(Request.Form("txtLName"&objRS1("GiverID")))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " FirstName = '"
					Else
					strSQL = strSQL & ", FirstName = '"
					End If
					strSQL = strSQL &	 Cstr(Request.Form("txtFName"&objRS1("GiverID"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Relationship = '"
					Else
					strSQL = strSQL & ", Relationship = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtRelation"&objRS1("GiverID"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " HomePhone = '"
					Else
					strSQL = strSQL & ", HomePhone = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtHPhone"&objRS1("GiverID"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					
					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Comments = '"
					Else
					strSQL = strSQL & ", Comments = '"
					End If
					strSQL = strSQL &Cstr(newstr(Request.Form("txtComments"&objRS1("GiverID")))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					
					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " OtherPhone = '"
					Else
					strSQL = strSQL & ", OtherPhone = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtOPhone"&objRS1("GiverID"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					
					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " PriorityNumber = '"
					Else
					strSQL = strSQL & ", PriorityNumber = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtPriorityNumber"&objRS1("GiverID"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

			
					'Set the Where clause
					strSQL = strSQL & " Where GiverID =" & objRS1("GiverID") &" "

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
					
				
				objRS1.MoveNext
				Loop
				
				objRS1.Close
				Set objRS1 = Nothing
                    
				

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from SWFollowup where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

				Do While not objRS1.EOF
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE SWFollowup SET "

					'Add the value to the SQL string
					strSQL = strSQL & "SWDueDate = '"& Cstr(Request.Form("txtSWDueDate"&objRS1("SWID")))&"'"

					If Len(Request.Form("txtEncounterDate"&objRS1("SWID")))=0 Then
						strSQL = strSQL & ", EncounterDate = Null"
					Else
						strSQL = strSQL & ", EncounterDate = '"& Cstr(Request.Form("txtEncounterDate"&objRS1("SWID")))&"'"
					End If
					strSQL = strSQL & ", SWorker = '"& Cstr(Request.Form("cboEmployeeID"&objRS1("SWID")))&"'"
                    strSQL = strSQL & ", EncounterMean = '"& Cstr(newstr(Request.Form("txtEncounterMean"&objRS1("SWID"))))&"'"
                    strSQL = strSQL & ", SWReason = '"& Cstr(newstr(Request.Form("txtSWReason"&objRS1("SWID"))))&"'"
                    strSQL = strSQL & ", SWFindings = '"& Cstr(newstr(Request.Form("txtSWFindings"&objRS1("SWID"))))&"'"

				
				'Post note in Communication and SavedBy 
				If Len(Request.Form("btnSubmit"&objRS1("SWID")))>0 and Len(Request.Form("txtSWDueDate"&objRS1("SWID")))>0 and Len(Request.Form("txtEncounterDate"&objRS1("SWID")))=0 Then
				            
				           			
				            Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	                        objRS4.Open "Select * from Employees Where EmployeeLogin = '" &Session("user_id")& "' ", Oconn, 1, 3
	
	                        strSQL = strSQL & ", CommunicatedBy = '"&objRS4("EmployFName")&" "&objRS4("EmployLName")&" "&Date() & "' "
				
	
				           'Set required variables
					        adCmdText = 1
        					
	                        'Start building the SQL string
					        strInsert = "Insert into Communication (PatientID "
					        strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					        'Add the value if present
					        strInsert = strInsert & ", ComDate"
					        strValues = strValues &", '"&Date() & "' "
        					
					        strInsert = strInsert & ", EmployeeID"
					        strValues = strValues &", '"& Cstr(objRS4("EmployeeID")) & "' "
        				
					        strInsert = strInsert & ", Type"
					        strValues = strValues &", 'Action' "
        					
					        strInsert = strInsert & ", Message"
					        strValues = strValues &", 'Social work follow-up due on "&Request.Form("txtSWDueDate"&objRS1("SWID"))& ": "&Request.Form("txtSWReason"&objRS1("SWID"))&"'  "
					        
					        'Create the command object
					        Set objCmd1 = Server.CreateObject("ADODB.Command")

					        'Set the command object properties
					        Set objCmd1.ActiveConnection = oConn
					        objCmd1.CommandText = strInsert &") "& strValues &")"
					        objCmd1.CommandType = adCmdText

					        'Execute the command
					        objCmd1.Execute

					        'Close and dereference database objects
					        Set objCmd1 = Nothing      
					        
					        objRS4.Close
				            Set objRS4 = Nothing  
				
				End If
				
				
				
				'Post note in Communication and SavedBy 
				If Len(Request.Form("btnSubmit"&objRS1("SWID")))>0 and Len(Request.Form("txtEncounterDate"&objRS1("SWID")))>0 Then
				            
				           			
				            Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	                        objRS4.Open "Select * from Employees Where EmployeeLogin = '" &Session("user_id")& "' ", Oconn, 1, 3
	
	                        strSQL = strSQL & ", SavedBy = '"&objRS4("EmployFName")&" "&objRS4("EmployLName")&" "&Date() & "' "
				
	
				           'Set required variables
					        adCmdText = 1
        					
	                        'Start building the SQL string
					        strInsert = "Insert into Communication (PatientID "
					        strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					        'Add the value if present
					        strInsert = strInsert & ", ComDate"
					        strValues = strValues &", '"&Date() & "' "
        					
					        strInsert = strInsert & ", EmployeeID"
					        strValues = strValues &", '"& Cstr(objRS4("EmployeeID")) & "' "
        				
					        strInsert = strInsert & ", Type"
					        strValues = strValues &", 'Action' "
        					
					        strInsert = strInsert & ", Message"
					        strValues = strValues &", 'Social work follow-up on "&Request.Form("txtEncounterDate"&objRS1("SWID"))& " by "&Request.Form("txtEncounterMean"&objRS1("SWID"))&": "&Request.Form("txtSWFindings"&objRS1("SWID"))&"'  "
					        
					        'Create the command object
					        Set objCmd1 = Server.CreateObject("ADODB.Command")

					        'Set the command object properties
					        Set objCmd1.ActiveConnection = oConn
					        objCmd1.CommandText = strInsert &") "& strValues &")"
					        objCmd1.CommandType = adCmdText

					        'Execute the command
					        objCmd1.Execute

					        'Close and dereference database objects
					        Set objCmd1 = Nothing      
					        
					        objRS4.Close
				            Set objRS4 = Nothing  
				
				End If
				
				
				        'Set the Where clause
					strSQL = strSQL & " Where (SWID =" & objRS1("SWID")&") "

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

				If Len(Request.Form("txtNewSWDueDate"))>0 Then

					'Start building the SQL string
					strInsert = "Insert into SWFollowup (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

					strInsert = strInsert & ", SWDueDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSWDueDate"))&"' "

					If Len(Request.Form("cboEmployeeID"))>0 Then
					strInsert = strInsert & ", SWorker"
					strValues = strValues &", '" & Cstr(Request.Form("cboEmployeeID"))&"' "
					End If

					If Len(Request.Form("txtNewEncounterDate"))>0 Then
					strInsert = strInsert & ", EncounterDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewEncounterDate"))&"' "
					End If

					strInsert = strInsert & ", EncounterMean"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewEncounterMean"))&"' "
					
					strInsert = strInsert & ", SWReason"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewSWReason")))&"' "

                    strInsert = strInsert & ", SWFindings"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewSWFindings")))&"' "

					
					
					'Create the command object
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
			
			If Len(Request.Form("txtFNameNew"))>0 or Len(Request.Form("txtLNameNew"))>0 Then

					'Start building the SQL string
					strInsert = "Insert into CaregiverContacts (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

					
					If Len(Request.Form("txtPriorityNumberNew"))>0 Then
					strInsert = strInsert & ", PriorityNumber"
					strValues = strValues &", '" & Cstr(Request.Form("txtPriorityNumberNew"))&"' "
					End If

					
					strInsert = strInsert & ", FirstName"
					strValues = strValues &", '" & Cstr(Request.Form("txtFNameNew"))&"' "
					
					strInsert = strInsert & ", LastName"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtLNameNew")))&"' "

                    strInsert = strInsert & ", Relationship"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtRelationNew")))&"' "
					
					strInsert = strInsert & ", HomePhone"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtHPhoneNew")))&"' "
					
					strInsert = strInsert & ", OtherPhone"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtOPhoneNew")))&"' "
					
					strInsert = strInsert & ", Comments"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtCommentsNew")))&"' "

					
					
					'Create the command object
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

					%>
					
					<form action="SWFollowup.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">
					<font face="Arial Black">Flags</font>
					<Table border=1 >
                        <tr>
                        <td bgcolor="#dbdbdb"><b>Social Work</td>
                        <td><textarea rows=2 cols=60 name="txtSWFlagFromSW" maxlength="4000"><%=objRS2("SWFlagFromSW")%></textarea></td>
                        </tr>
                        <tr>
                        <td bgcolor="#dbdbdb"><b>Nurse Coordinator</td>
                        <td><textarea rows=2 cols=60 name="txtSWFlagFromNC" maxlength="4000"><%=objRS2("SWFlagFromNC")%></textarea></td>
                        </tr>
                        <tr>
                        <td bgcolor="#dbdbdb"><b>Attending/Nurse Practitioner</td>
                        <td><textarea rows=2 cols=60 name="txtSWFlagFromMD" maxlength="4000"><%=objRS2("SWFlagFromMD")%></textarea></td>
                         </tr>
                        <tr>
                        <td bgcolor="#dbdbdb"><b>Psychiatrist</td>
                        <td><textarea rows=2 cols=60 name="txtSWFlagFromPsych" maxlength="4000"><%=objRS2("SWFlagFromPsych")%></textarea></td>
                        </tr>
                        <tr>
                        <td bgcolor="#dbdbdb"><b>Nutritionist</td>
                        <td><textarea rows=2 cols=60 name="txtSWFlagFromNutrition" maxlength="4000"><%=objRS2("SWFlagFromNutrition")%></textarea></td>
                        </tr>
                    </table>    		
					<hr color="#191995" >		
                    <font face="Arial Black">Recipient's Designated Caregivers</font>
                    
                    <%Set objRS =  Server.CreateObject("ADODB.Recordset")
				    objRS.Open "Select*  from CaregiverContacts Where PatientID =" & Request.QueryString ("ID") &" order by PriorityNumber ", oConn, 1, 3 %>
				    
				   <Table border=1 >
                        <tr>
							<td  bgcolor="#dbdbdb" align="center"><b>Priority <font color="Red">*</font></td>
							<td  bgcolor="#dbdbdb" align="center"><b>Firstname <font color="Red">*</font></td>
							<td bgcolor="#dbdbdb" align="center"><b>Lastname<font color="Red">*</font></td>
							<td bgcolor="#dbdbdb" align="center"><b>Relationship </td>
							<td bgcolor="#dbdbdb" align="center"><b>Home Phone </td>
							<td bgcolor="#dbdbdb" align="center"><b>Cell Phone</td>
							<td bgcolor="#dbdbdb" align="center"><b>Comment</td>
				       </tr>
				    <tr>
					    <td><input type=text name="txtPriorityNumberNew" size=2 ></td>
					    <td><input type=text name="txtFNameNew" size=22 maxlength=50></td>
					    <td><input type=text name="txtLNameNew" size=22 maxlength=50></td>
					    <td ><Select name="txtRelationNew" >
											<Option >
											<Option >Parent
											<Option >Child
											<Option >Identical Twin
											<Option >Full Sibling
											<Option >Half Sibling
											<Option >Other Relative
											<Option >Spouse
											<Option >Significant Other
											<Option >Friend
											<Option >Domestic Partner
											<Option >Guarantor
											<Option >Legal next of kin
											<Option >Legal guardian
											<Option >Person to notify
											<Option >Other
											</Select>
									</td>
						<td><input type=text name="txtHPhoneNew" size=15 maxlength=17 ></td>	
						<td ><input type=text name="txtOPhoneNew" size=15 maxlength=17 ></td>	
						<td ><input type=text name="txtCommentsNew" size=40 maxlength=50></td>
					</tr>   
				    <%Do While not objRS.EOF%>
					<tr>
					    <td><input type=text name="txtPriorityNumber<%=objRS("GiverID")%>" size=2 value="<%=objRS("PriorityNumber")%>"></td>
					    <td><input type=text name="txtFName<%=objRS("GiverID")%>" size=22 maxlength=50	value="<%=objRS("FirstName")%>"></td>
					    <td><input type=text name="txtLName<%=objRS("GiverID")%>" size=22 maxlength=50	value="<%=objRS("LastName")%>"></td>
					    <td ><Select name="txtRelation<%=objRS("GiverID")%>" >
											<Option <% If objRS("Relationship")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Relationship")="Parent" Then Response.Write "Selected"%>>Parent
											<Option <% If objRS("Relationship")="Child" Then Response.Write "Selected"%>>Child
											<Option <% If objRS("Relationship")="Identical Twin" Then Response.Write "Selected"%>>Identical Twin
											<Option <% If objRS("Relationship")="Full Sibling" Then Response.Write "Selected"%>>Full Sibling
											<Option <% If objRS("Relationship")="Half Sibling" Then Response.Write "Selected"%>>Half Sibling
											<Option <% If objRS("Relationship")="Other Relative" Then Response.Write "Selected"%>>Other Relative
											<Option <% If objRS("Relationship")="Spouse" Then Response.Write "Selected"%>>Spouse
											<Option <% If objRS("Relationship")="Significant Other" Then Response.Write "Selected"%>>Significant Other
											<Option <% If objRS("Relationship")="Friend" Then Response.Write "Selected"%>>Friend
											<Option <% If objRS("Relationship")="Domestic Partner" Then Response.Write "Selected"%>>Domestic Partner
											<Option <% If objRS("Relationship")="Guarantor" Then Response.Write "Selected"%>>Guarantor
											<Option <% If objRS("Relationship")="Legal next of kin" Then Response.Write "Selected"%>>Legal next of kin
											<Option <% If objRS("Relationship")="Legal guardian" Then Response.Write "Selected"%>>Legal guardian
											<Option <% If objRS("Relationship")="Person to notify" Then Response.Write "Selected"%>>Person to notify
											<Option <% If objRS("Relationship")="Other" Then Response.Write "Selected"%>>Other
											</Select>
									</td>
						<td><input type=text name="txtHPhone<%=objRS("GiverID")%>" size=15 maxlength=17 value="<%=objRS("HomePhone")%>"></td>	
						<td ><input type=text name="txtOPhone<%=objRS("GiverID")%>" size=15 maxlength=17 value="<%=objRS("OtherPhone")%>"></td>	
						<td ><input type=text name="txtComments<%=objRS("GiverID")%>" size=40 maxlength=17 value="<%=objRS("Comments")%>"></td>	
					</tr>
					
					
					<%objRS.MoveNext
					Loop
					%>
				    </Table>
				    <%objRS.Close
					Set objRS = Nothing %>

                    <hr color="#191995" >
            
                    <font face="Arial Black">Social Work Follow-up</font>

					
							
					<%Set objRS =  Server.CreateObject("ADODB.Recordset")
				    objRS.Open "Select* from SWFollowup where (PatientID =" & Request.QueryString("ID")&") order by SWDueDate desc ", oConn, 1, 3 %>
							
					<Table border=1 >
                        <tr>
							<td  bgcolor="#dbdbdb" align="center"><b>Due Date <font color="Red">*</font></td>
							<td bgcolor="#dbdbdb" align="center"><b>Reason</td>
							<td bgcolor="#dbdbdb" align="center"><b>Social Worker <font color="Red">*</font></td>
							<td bgcolor="#dbdbdb" align="center"><b>Followup Date <font color="Red">*</font></td>
							<td bgcolor="#dbdbdb" align="center"><b>Mean <font color="Red">*</font></td>
							<td bgcolor="#dbdbdb" align="center"><b>Finding</td>
							<td bgcolor="#dbdbdb" align="center"></td>
						</tr>	
						<%If FullAccess then%>
							<TR>
							<TD align="center"><input type=text name=txtNewSWDueDate size=10 onBlur="validate_date(this,'Date')" maxlength=10></TD>
							<td><textarea rows=3 cols=20 name=txtNewSWReason></textarea></td>
							
							
							<td><%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select * from Employees where Inactive=0 and job='SW' ORDER BY EmployFName", Oconn, 1, 3
									%>
								<select name=cboEmployeeID>
								<option></option>
								<%
								'Loop through the recordset adding each coordinators to the combo box
								Do While Not objRS3.EOF%>
								<option value="<%=objRS3("EmployeeID")%>" <%If objRS3("EmployeeID")="89" Then Response.Write "Selected"%>>
								<%=objRS3("EmployFName")%></option>
								<%
								objRS3.MoveNext
								Loop

								'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								%>
								</select>	</td>
							<TD align="center"><input type=text name=txtNewEncounterDate size=10 onBlur="validate_date(this,'Followup Date')" maxlength=10></TD>
							<TD align="center"><Select name=txtNewEncounterMean>
											<Option value="">
											<Option value="Email">Email
											<Option value="Phone Call">Phone Call
											<Option value="Letter">Letter
											<Option value="Clinic Visit">Clinic Visit
											
											</Select></TD>
							<td><textarea rows=3 cols=50 name=txtNewSWFindings></textarea></td>
							<td>&nbsp;</td>
							</TR>
						<%End If%>
							<%Do While not objRS.EOF%>
							<TR>
							<TD align="center"><input type=text name=txtSWDueDate<%=objRS("SWID")%> size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("SWDueDate")%>></TD>
							<%if Len(objRS("CommunicatedBy"))>0 then %>
							<td><textarea rows=3 cols=20 name="txtSWReason<%=objRS("SWID")%>"><%=objRS("SWReason")%></textarea><br /><i><font size=-2>sent in communication by <%=objRS("CommunicatedBy") %></font></i></td>
							<%else %>
							<td><textarea rows=3 cols=20 name="txtSWReason<%=objRS("SWID")%>"><%=objRS("SWReason")%></textarea></td>
							<%end if%>
							<td><%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select * from Employees where Inactive=0 and job='SW' ORDER BY EmployFName", Oconn, 1, 3
									%>
								<select name="cboEmployeeID<%=objRS("SWID")%>">
								<option></option>
								<%
								'Loop through the recordset adding each coordinators to the combo box
								Do While Not objRS3.EOF%>
								<option value="<%=objRS3("EmployeeID")%>"  <%If objRS("SWorker")=Cstr(objRS3("EmployeeID")) Then Response.Write "Selected"%>>
								<%=objRS3("EmployFName")%></option>
								<%
								objRS3.MoveNext
								Loop

								'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								%>
								</select>	</td>
							<TD align="center"><input type=text name=txtEncounterDate<%=objRS("SWID")%> size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("EncounterDate")%>></TD>
							<TD align="center"><Select name="txtEncounterMean<%=objRS("SWID")%>">
											<Option value="" <%If objRS("EncounterMean")="" Then Response.Write "Selected"%>>
											<Option value="Email" <%If objRS("EncounterMean")="Email" Then Response.Write "Selected"%>>Email
											<Option value="Phone Call" <%If objRS("EncounterMean")="Phone Call" Then Response.Write "Selected"%>>Phone Call
											<Option value="Letter" <%If objRS("EncounterMean")="Letter" Then Response.Write "Selected"%>>Letter
											<Option value="Clinic Visit" <%If objRS("EncounterMean")="Clinic Visit" Then Response.Write "Selected"%>>Clinic Visit
											
											</Select></TD>
							<td><textarea rows=3 cols=50 name="txtSWFindings<%=objRS("SWID")%>"><%=objRS("SWFindings")%></textarea></td>
							<%if Len(objRS("SavedBy"))>0 then %>
							<td><i><font size=-2>by <%=objRS("SavedBy") %></i></font></td>
							<%else %>
							<td><input type=submit name="btnSubmit<%=objRS("SWID")%>" value="Add in Communication"></td>
							<%end if %>
							</TR>
							
                            							
							<%objRS.MoveNext
							Loop%>
					</table>
					<br>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr><td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
							<td><form target="report" action="../reports/listSWDuePatient.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type=submit name=btnSubmit value="All Due Patients"></form></td>
						</tr><hr>
					</table>
					

				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
				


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

