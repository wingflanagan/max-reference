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
			
			<tr>

					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRSNC
					Dim objRS3
					Dim objRS4
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim oConn
					Dim iDate
					Dim jDate
					Dim iblank
					Dim iAdd
					Dim previousValue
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
					Dim adVarChar
				    Dim adDate
					Dim adParamInput
					Dim textResult
					Dim conn_mind
					Dim MindRS
					Dim MindRS1
					dim MindRS2
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

                    Set objRSNC =  Server.CreateObject("ADODB.Recordset")
					objRSNC.Open "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", oConn, 1, 3
                    
	
				
					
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

			If Request.Form("Action") = "Save" Then

				'Set required variables
				adCmdText = 1



				If Len(Request.Form("txtNewDate"))>0 Then
				
			
				    textResult = ""
				    If Len(Request.Form("txtNewResults"))>0 then
				    textResult = "DSA: "&Cstr(newstr(Request.Form("txtNewResults")))
				    End IF
				    If Len(Request.Form("txtNewAlloResults"))>0 then
				    textResult = textResult &" AlloSure: "&Cstr(newstr(Request.Form("txtNewAlloResults")))
				    ENd If
				    If Len(Request.Form("txtNewProsperaResults"))>0 then
				    textResult = textResult &" Prospera: "&Cstr(newstr(Request.Form("txtNewProsperaResults")))
				    ENd If
				    If Len(Request.Form("txtNewTrugrafResults"))>0 then
				    textResult = textResult &" Trugraf: "&Cstr(newstr(Request.Form("txtNewTrugrafResults")))
				    ENd If
				    If Len(Request.Form("txtNewTRACResults"))>0 then
				    textResult = textResult &" TRAC: "&Cstr(newstr(Request.Form("txtNewTRACResults")))
				    ENd If
				    
				     strInsert = "INSERT INTO Communication (PatientID, ComDate, EmployeeID, Type, Message"
						strValues = "Values ('" &CStr(Request.QueryString("ID")) &"','"&Date()& "','" &objRSNC("EmployeeID")& "','Medical Info','Sample date: "&Cstr(Request.Form("txtNewDate"))&" "&textResult&"'  "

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
				
				
				
					'Start building the SQL string
					strInsert = "Insert into DSAResults (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

					strInsert = strInsert & ", SampleDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDate"))&"' "

					
					If Len(Request.Form("txtNewResults"))>0 Then
					strInsert = strInsert & ", Results"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewResults")))&"' "
					End If
					
					If Len(Request.Form("txtNewAlloResults"))>0 Then
					strInsert = strInsert & ", AlloSureResults"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewAlloResults")))&"' "
					End If
					
					If Len(Request.Form("txtNewProsperaResults"))>0 Then
					strInsert = strInsert & ", ProsperaResults"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewProsperaResults")))&"' "
					End If
					
					If Len(Request.Form("txtNewTrugrafResults"))>0 Then
					strInsert = strInsert & ", TrugrafResults"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewTrugrafResults")))&"' "
					End If
					
					If Len(Request.Form("txtNewTRACResults"))>0 Then
					strInsert = strInsert & ", TRACResults"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewTRACResults")))&"' "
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
				
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * From DSAResults Where PatientID="&Request.QueryString("ID")&" order by SampleDate desc" , oConn, 1, 3 
				
				Do While not objRS1.EOF
				
				    If Len(Request.Form("txtResults"&objRS1("TestID")))>0 then
				        'Start building the SQL string to update insurance table
					        strSQL = "UPDATE DSAResults SET "

					        'Add the value to the SQL string
					        strSQL = strSQL & "PatientID = '"&Request.QueryString("ID")& "'"
					        strSQL = strSQL & ", Results = '"& Cstr(Request.Form("txtResults"&objRS1("TestID")))&"'"
					        
					        'Set the Where clause
					        strSQL = strSQL & " Where (TestID =" & objRS1("TestID")&") "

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
					        
					        
					         strInsert = "INSERT INTO Communication (PatientID, ComDate, EmployeeID, Type, Message"
						        strValues = "Values ('" &CStr(Request.QueryString("ID")) &"','"&Date()& "','" &objRSNC("EmployeeID")& "','Medical Info','Sample date: "&Cstr(objRS1("SampleDate"))&" DSA: "& Cstr(Request.Form("txtResults"&objRS1("TestID")))&"'  "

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
				    
				    If Len(Request.Form("txtAlloSureResults"&objRS1("TestID")))>0 then
				    
				        'Start building the SQL string to update insurance table
					        strSQL = "UPDATE DSAResults SET "

					        'Add the value to the SQL string
					        strSQL = strSQL & "PatientID = '"&Request.QueryString("ID")& "'"
					        strSQL = strSQL & ", AlloSureResults = '"& Cstr(Request.Form("txtAlloSureResults"&objRS1("TestID")))&"'"
					        
					        'Set the Where clause
					        strSQL = strSQL & " Where (TestID =" & objRS1("TestID")&") "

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
					        
					        strInsert = "INSERT INTO Communication (PatientID, ComDate, EmployeeID, Type, Message"
						        strValues = "Values ('" &CStr(Request.QueryString("ID")) &"','"&Date()& "','" &objRSNC("EmployeeID")& "','Medical Info','Sample date: "&Cstr(objRS1("SampleDate"))&" AlloSure: "& Cstr(Request.Form("txtAlloSureResults"&objRS1("TestID")))&"'  "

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
				    
				    
				     If Len(Request.Form("txtProsperaResults"&objRS1("TestID")))>0 then
				    
				        'Start building the SQL string to update insurance table
					        strSQL = "UPDATE DSAResults SET "

					        'Add the value to the SQL string
					        strSQL = strSQL & "PatientID = '"&Request.QueryString("ID")& "'"
					        strSQL = strSQL & ", ProsperaResults = '"& Cstr(Request.Form("txtProsperaResults"&objRS1("TestID")))&"'"
					        
					        'Set the Where clause
					        strSQL = strSQL & " Where (TestID =" & objRS1("TestID")&") "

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
					        
					        strInsert = "INSERT INTO Communication (PatientID, ComDate, EmployeeID, Type, Message"
						        strValues = "Values ('" &CStr(Request.QueryString("ID")) &"','"&Date()& "','" &objRSNC("EmployeeID")& "','Medical Info','Sample date: "&Cstr(objRS1("SampleDate"))&" Prospera: "& Cstr(Request.Form("txtProsperaResults"&objRS1("TestID")))&"'  "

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
				    
				    If Len(Request.Form("txtTrugrafResults"&objRS1("TestID")))>0 then
				    
				        'Start building the SQL string to update insurance table
					        strSQL = "UPDATE DSAResults SET "

					        'Add the value to the SQL string
					        strSQL = strSQL & "PatientID = '"&Request.QueryString("ID")& "'"
					        strSQL = strSQL & ", TrugrafResults = '"& Cstr(Request.Form("txtTrugrafResults"&objRS1("TestID")))&"'"
					        
					        'Set the Where clause
					        strSQL = strSQL & " Where (TestID =" & objRS1("TestID")&") "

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
					        
					        strInsert = "INSERT INTO Communication (PatientID, ComDate, EmployeeID, Type, Message"
						        strValues = "Values ('" &CStr(Request.QueryString("ID")) &"','"&Date()& "','" &objRSNC("EmployeeID")& "','Medical Info','Sample date: "&Cstr(objRS1("SampleDate"))&" Trugraf: "& Cstr(Request.Form("txtTrugrafResults"&objRS1("TestID")))&"'  "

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
				    
				    If Len(Request.Form("txtTRACResults"&objRS1("TestID")))>0 then
				    
				        'Start building the SQL string to update insurance table
					        strSQL = "UPDATE DSAResults SET "

					        'Add the value to the SQL string
					        strSQL = strSQL & "PatientID = '"&Request.QueryString("ID")& "'"
					        strSQL = strSQL & ", TRACResults = '"& Cstr(Request.Form("txtTRACResults"&objRS1("TestID")))&"'"
					        
					        'Set the Where clause
					        strSQL = strSQL & " Where (TestID =" & objRS1("TestID")&") "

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
					        
					        strInsert = "INSERT INTO Communication (PatientID, ComDate, EmployeeID, Type, Message"
						        strValues = "Values ('" &CStr(Request.QueryString("ID")) &"','"&Date()& "','" &objRSNC("EmployeeID")& "','Medical Info','Sample date: "&Cstr(objRS1("SampleDate"))&" TRAC: "& Cstr(Request.Form("txtTRACResults"&objRS1("TestID")))&"'  "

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
				
				objRS1.MoveNext
				Loop
				objRS1.Close
				Set objRS1 = Nothing

			End If	%>

					<font face="Arial Black">Donor Specific Antibody DSA/AlloSure/Prospera/Trugraf/TRAC Results</font>
					<br /><br />

					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<form action="dsa.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Save">
						<tr>
							<td width="10%" bgcolor="#dbdbdb">Sample Date <font color="Red">*</font></td>
							<td align="center" width="20%" bgcolor="#dbdbdb">DSA Results</td>
                            <td align="center" width="20%" bgcolor="#dbdbdb">AlloSure Results</td>
                            <td align="center" width="20%" bgcolor="#dbdbdb">Prospera Results</td>
                            <td align="center" width="20%" bgcolor="#dbdbdb">Trugraf Results</td>
                            <td align="center" width="10%" bgcolor="#dbdbdb">TRAC Results</td>
						</tr>

					<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing
					If FullAccess then%>
						<tr>
							<td><input type=text name=txtNewDate onBlur="validate_date(this,'Date')" maxlength=10 size=8></td>
							<td align="center"><textarea rows=2 cols=20 name="txtNewResults"></textarea></td>
                            <td align="center"><textarea rows=2 cols=20 name="txtNewAlloResults"></textarea></td>
                            <td align="center"><textarea rows=2 cols=20 name="txtNewProsperaResults"></textarea></td>
                            <td align="center"><textarea rows=2 cols=20 name="txtNewTrugrafResults"></textarea></td>
                            <td align="center"><textarea rows=2 cols=20 name="txtNewTRACResults"></textarea></td>
						</tr>
						<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">

					<%End If%>

                    <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From DSAResults Where PatientID="&Request.QueryString("ID")&" order by SampleDate desc" , oConn, 1, 3 %>
						<%Do While not objRS1.EOF %>
						<tr>
							<td align="center"><%=objRS1("SampleDate")%> </td>
							<%if len(objRS1("Results"))>0 then %>
							<td align="center"><%=objRS1("Results")%></td>
							<%else %>
							<td align="center"><textarea rows=2 cols=20 name="txtResults<%=objRS1("TestID")%>"><%=objRS1("Results")%></textarea></td>
							<%end if %>
							<%if len(objRS1("AlloSureResults"))>0 then %>
							<td align="center"><%=objRS1("AlloSureResults")%></td>
							<%else %>
							<td align="center"><textarea rows=2 cols=20 name="txtAlloSureResults<%=objRS1("TestID")%>"><%=objRS1("AlloSureResults")%></textarea></td>
							<%end if %>
                            <%if len(objRS1("ProsperaResults"))>0 then %>
							<td align="center"><%=objRS1("ProsperaResults")%></td>
							<%else %>
							<td align="center"><textarea rows=2 cols=20 name="txtProsperaResults<%=objRS1("TestID")%>"><%=objRS1("ProsperaResults")%></textarea></td>
							<%end if %>
							
							<%if len(objRS1("TrugrafResults"))>0 then %>
							<td align="center"><%=objRS1("TrugrafResults")%></td>
							<%else %>
							<td align="center"><textarea rows=2 cols=20 name="txtTrugrafResults<%=objRS1("TestID")%>"><%=objRS1("TrugrafResults")%></textarea></td>
							<%end if %>
							
							<%if len(objRS1("TRACResults"))>0 then %>
							<td align="center"><%=objRS1("TRACResults")%></td>
							<%else %>
							<td align="center"><textarea rows=2 cols=20 name="txtTRACResults<%=objRS1("TestID")%>"><%=objRS1("TRACResults")%></textarea></td>
							<%end if %>
						</tr>
						<%objRS1.MoveNext
						Loop%>

					</table>
					<br>

						</form>



				<%	'Close and dereference database objects

						

						objRS1.Close
						Set objRS1 = Nothing
					

		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
		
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
