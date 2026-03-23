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
					Dim FSO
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


					If Len(Request.QueryString ("IPID"))>0 Then
					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpageInPatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IPID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("IPID")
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

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><p>Admit Date: <font color="Red"><%=objRS2("AdmitDate")%></font></p></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
							<td ><p>Admit Reason: <font color="Red"><%=objRS2("Reason")%></font></p></td>

					</tr>
					</table>
					<hr color="#191995">
			<%ElseIf Len(Request.QueryString ("VID"))>0 Then
				Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientFUVisit"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "VID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("VID")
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
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><p>Visit Date: <font color="Red"><%=objRS2("VisitDate")%></font></p></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
							<td ><p>Physician: <font color="Red"><%=objRS2("FName")&" "&objRS2("LName")%></font></p></td>

					</tr>
					</table>
					<hr color="#191995">
			<%Else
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
			<%End If

			If Request.Form("Action") = "Save" Then

				'Set required variables
				adCmdText = 1



				If Len(Request.Form("txtNewDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Cultures (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

					strInsert = strInsert & ", CultureDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDate"))&"' "

					strInsert = strInsert & ", Site"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSite"))&"' "


					If Len(Request.Form("txtNewResult"))>0 Then
					strInsert = strInsert & ", Result"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewResult")))&"' "
					End If

					If Len(Request.Form("txtNewComments"))>0 Then
					strInsert = strInsert & ", Comments"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "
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

					<font face="Arial Black">Cultures</font>
					<%
						Set FSO = CreateObject("Scripting.FileSystemObject")
						Set conn_mind = Server.CreateObject("ADODB.Connection")
						conn_mind.Open Session("conn_mind")

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, vw_lab_result_mcode.mcode,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE vw_lab_result_mcode.mcode ='CULT' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' ")
					adVarChar = 200
					adInteger = 3
					adDate = 7

					'Our PatientID field
       					 objRS1.Fields.Append "PatientID", adInteger, 20

					'Our result field
        				objRS1.Fields.Append "Result", adVarChar, 2500

					'Our site field
        				objRS1.Fields.Append "Site", adVarChar, 150

					'Our LabDate field
        				objRS1.Fields.Append "CultureDate", adDate, 50

					'Open the recordset
					objRS1.Open


					'Loop through the recordset MindRS adding each record to the objRS1
					Do While Not MindRS.EOF
					If Len(MindRS("lab_result_txt")) >0 Then
						'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("Result") = MindRS("lab_result_txt")
							objRS1("Site") = MindRS("specimen_type")
							objRS1("CultureDate") = MindRS("collect_dttm")
							objRS1.Update
        				End If
					MindRS.MoveNext
					Loop

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From Cultures Where PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3

					'Loop through the recordset objRS adding each record to the objRS1
					Do While Not objRS.EOF
					'Create a new row in our recordset
     					  	 objRS1.AddNew
     					  	objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      		 objRS1("Result") = objRS("Result")
						objRS1("Site") = objRS("Site")
						objRS1("CultureDate") = objRS("CultureDate")
        					objRS1.Update

					objRS.MoveNext
					Loop


					objRS1.Sort = "CultureDate desc"

						%>
                    <br /><br /> <a href="culturecheck.asp" target="_blank">Check all new culture results for post-tx</a>
                    <br /><br />
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<form action="culture.asp?IPID=<%=Request.QueryString ("IPID")%>&ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString ("VID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Save">
						<tr>
							<td width="12%" bgcolor="#dbdbdb">Date <font color="Red">*</font></td>
							<td align="center" width="30%" bgcolor="#dbdbdb">Site <font color="Red">*</font></td>
							<td align="center" width="58%" bgcolor="#dbdbdb">Result</td>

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
							<td><input type=text name=txtNewDate onBlur="validate_date(this,'Date')" maxlength=10 size=9></td>
							<td align="center">
							<input type=text name="txtNewSite" size=22 maxlength=50></td>

							<td align="center"><textarea rows=2 cols=40 name="txtNewResult"></textarea></td>

						</tr>
						<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">

					<%End If%>

						<%Do While not objRS1.EOF %>
						<tr>
							<td><%=objRS1("CultureDate")%> </td>
							<td align="center"><%=objRS1("Site")%></td>

							<td align="center"><%=objRS1("Result")%></td>

						</tr>
						<%objRS1.MoveNext
						Loop%>

					</table>
					<br>

						</form>



				<%	'Close and dereference database objects

						MindRS.Close
						Set MindRS = Nothing
						conn_mind.Close
						Set conn_mind = Nothing
						Set FSO = Nothing

						objRS1.Close
						Set objRS1 = Nothing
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
