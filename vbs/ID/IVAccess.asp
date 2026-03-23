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
					
				<td valign="top" width="597">

					<table border="0" cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td colspan="3" align=center><Font color="#191995" face="Arial Black" >INFECTIOUS DISEASE CLINIC</td></tr>
						<tr bgcolor="#dbdbdb" align="right">
						<td  align="left" width="45%">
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
				
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From max_adm.IVAccess Where PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3

				Do While not objRS1.EOF
					
						

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE max_adm.IVAccess SET "

						'Add the value to the SQL string
						strSQL = strSQL & " Result = '"& Cstr(newstr(Request.Form("txtResult"&objRS1("AccessID"))))&"'"

						If Len(Request.Form("txtRemovalDate"&objRS1("AccessID")))=0 Then
							strSQL = strSQL & ",RemovalDate = Null"
						Else
							strSQL = strSQL & ", RemovalDate = '"& Cstr(Request.Form("txtRemovalDate"&objRS1("AccessID")))&"'"
						End If

						strSQL = strSQL & ", RemovedBy = '"& Cstr(newstr(Request.Form("txtRemovedBy"&objRS1("AccessID"))))&"'"
						

						'Set the Where clause
						strSQL = strSQL & " Where (AccessID =" & objRS1("AccessID")&") "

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


				If Len(Request.Form("txtNewDate"))>0 and Len(Request.Form("txtNewType"))>0  Then
					'Start building the SQL string
					strInsert = "Insert into max_adm.IVAccess (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

					strInsert = strInsert & ", InsertionDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDate"))&"' "

					strInsert = strInsert & ", Type"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewType"))&"' "


					If Len(Request.Form("txtNewResult"))>0 Then
					strInsert = strInsert & ", Result"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewResult")))&"' "
					End If
					
					If Len(Request.Form("txtNewDoneBy"))>0 Then
					strInsert = strInsert & ", DoneBy"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewDoneBy")))&"' "
					End If

					If Len(Request.Form("txtNewRemovedBy"))>0 Then
					strInsert = strInsert & ", RemovedBy"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewRemovedBy")))&"' "
					End If
					If Len(Request.Form("txtNewRemovalDate"))>0 then
					strInsert = strInsert & ", RemovalDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewRemovalDate"))&"' "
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
				
					

			End If	%>

					<font face="Arial Black">IV Access</font>
					<%
						

					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From max_adm.IVAccess Where PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3

					

						%>

					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<form action="IVAccess.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Save">
						<tr>
							<td width="12%" bgcolor="#dbdbdb">Insertion Date<font color="Red">*</font></td>
							<td align="center" width="18%" bgcolor="#dbdbdb">Inserted By<font color="Red">*</font></td>
							<td align="center" width="20%" bgcolor="#dbdbdb">IV Type <font color="Red">*</font></td>
							<td align="center" width="50%" bgcolor="#dbdbdb">Comments </td>
							<td align="center" width="18%" bgcolor="#dbdbdb">Removal Date</td>
							<td align="center" width="18%" bgcolor="#dbdbdb">Removed By</td>
						</tr>

					<%'Verify user access rights
					Dim UserRS
					Dim IDFullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					IDFullAccess= UserRS("IDFullAccess")
					UserRS.Close
					Set UserRS=Nothing
					If IDFullAccess then%>
						<tr>
							<td><input type=text name=txtNewDate onBlur="validate_date(this,'Date')" maxlength=10 size=9></td>
							<td><input type=text name="txtNewDoneBy" size=22 maxlength=50 ID="Text2"></td>
							<td align="center">	<Select name=txtNewType >
											<Option >
											<Option >HICKMAN
											<Option >PICC
											<option>PORT
											<option>Other
											</Select>
							</td>

							<td align="center"><textarea rows=2 cols=40 name="txtNewResult"></textarea></td>
							<td><input type=text name=txtNewRemovalDate onBlur="validate_date(this,'Date')" maxlength=10 size=9 ID="Text3"></td>
							<td><input type=text name="txtNewRemovedBy" size=22 maxlength=50 ID="Text1"></td>
						</tr>
						<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">

					<%End If%>

						<%Do While not objRS1.EOF %>
						<tr>
							<td><%=objRS1("InsertionDate")%> </td>
							<td align="center"><%=objRS1("DoneBy")%>&nbsp;</td>
							<td align="center"><%=objRS1("Type")%></td>
							<td align="center"><textarea rows=2 cols=40 name="txtResult<%=objRS1("AccessID")%>" ><%=objRS1("Result")%></textarea>&nbsp;</td>
							<td align="center"><input type=text name="txtRemovalDate<%=objRS1("AccessID")%>" size=10 onBlur="validate_date(this,'Removal Date')" maxlength=10 value="<%=objRS1("RemovalDate")%>" >&nbsp;</td>
							<td align="center"><input type=text name="txtRemovedBy<%=objRS1("AccessID")%>" maxlength=500 size=22 value="<%=objRS1("RemovedBy")%>" >&nbsp;</td>
							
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

		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>
