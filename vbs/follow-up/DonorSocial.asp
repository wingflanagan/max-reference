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
		if (emptyvalidation(txtNewVisitDate,"The Visit Date is empty")==false) {txtNewVisitDate.focus(); return false;};
		if (txtNewProgram.selectedIndex == 0) {alert('The Program is empty'); txtNewProgram.focus(); return false;};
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
<%Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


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
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			
			<tr>
				
				<td valign="top" width="597">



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

					%>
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
				<%
			


	If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE FUVisits SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					
					strSQL = strSQL & ", IDAName = '"& Cstr(Request.Form("txtIDAName"))&"'"
					If Len(Request.Form("txtIDADate"))>0 Then
						strSQL = strSQL & ", IDADate = '"& Cstr(Request.Form("txtIDADate"))&"'"
					End If
					strSQL = strSQL & ", IDAContact = '"& Cstr(Request.Form("txtIDAContact"))&"'"
					strSQL = strSQL & ", LossInsurance = '" &Cstr(Request.Form("txtLossInsurance")) & "' "
					strSQL = strSQL & ", IDAInsuranceSpecify = '" &Cstr(newstr(Request.Form("txtIDAInsuranceSpecify"))) & "' "
					strSQL = strSQL & ", IDALifeIns = '" &Cstr(Request.Form("txtIDALifeIns")) & "' "
					strSQL = strSQL & ", IDALifeInsSpecify = '" &Cstr(newstr(Request.Form("txtIDALifeInsSpecify"))) & "' "
					strSQL = strSQL & ", IDANote = '" &Cstr(newstr(Request.Form("txtIDANote"))) & "' "

					'Set the Where clause
					strSQL = strSQL & " Where (VisitID =" & Request.QueryString("VID")&") "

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
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					
					strSQL = strSQL & " EmploymentStatus = '" &Cstr(Request.Form("txtEmplStatus")) & "' "
					strSQL = strSQL & ", Working = '" &Cstr(Request.Form("txtWorking")) & "'"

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
					
					
					'Insert regulation item 
					If Len(Request.Form("txtIDADate"))>0 Then
					        strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						    strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Independent Donor Advocate Follow-Up','" & Cstr(Request.Form("txtIDADate"))&"', '"& Cstr(Request.Form("txtIDAName"))&"'  "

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
					

					Set objRS2 = objCmd2.Execute
					
		End If
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From FUVisits Where VisitID="&Request.QueryString("VID")&" " , oConn, 1, 3%>


				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
						<tr><form action="donorSocial.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString("VID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">

							<td width="19%"><p><font face="Arial Black">Donor Advocate</font></p></td>
							<td width="19%" bgcolor="#dbdbdb">Name</td>
							<td width="62%"><Select name=txtIDAName>
											<Option <% If objRS("IDAName")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("IDAName")="Kayla Zeiss" or objRS("IDAName")="Kay Zeiss" Then Response.Write "Selected"%>>Kay Zeiss
											<Option <% If objRS("IDAName")="Paige Kayihan" Then Response.Write "Selected"%>>Paige Kayihan
											</Select></td>
							</tr>
							<tr></tr>
							<tr><td></td>
							<td bgcolor="#dbdbdb">Contact Date<font color="Red">*</font></td>
							<%if len(objRS("IDADate"))>0 then %>
							<td><%=objRS("IDADate")%></td>
							<%else %>
							<td ><input type=text name=txtIDADate onBlur="validate_date(this,'Contact Date')" maxlength=10  size=9 value=<%=objRS("IDADate")%>></td>
                            <%end if %>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Contact via</td>
							<td ><Select name=txtIDAContact>
											<Option <% If objRS("IDAContact")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("IDAContact")="Clinic visit" Then Response.Write "Selected"%>>Clinic visit
											<Option <% If objRS("IDAContact")="Telephone" Then Response.Write "Selected"%>>Telephone
											</Select>
							</td>

						</tr>
						<tr></tr>
						</table>

				
				
					
						<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
						<tr><td width="19%"><p><font face="Arial Black">Since Last</font></p></td>
							<td width="19%" bgcolor="#dbdbdb">Working for Income:</td>
							<td width="62%"><input type=radio name=txtWorking value=Yes <% If objRS2("Working")="Yes" Then Response.Write "CHECKED"%>>Yes
							<input type=radio name=txtWorking value=No <% If objRS2("Working")="No" Then Response.Write "CHECKED"%>>No
							<input type=radio name=txtWorking value=Unk <% If objRS2("Working")="Unk" Then Response.Write "CHECKED"%>>Unk
							</td>
							
						</tr>
					<tr></tr>
						<tr><td><p><font face="Arial Black">Report</font></p></td>
							<td bgcolor="#dbdbdb">Employment Status</td>
							<td ><Select name=txtEmplStatus >
											<Option <% If objRS2("EmploymentStatus")="" Then Response.Write "Selected"%>>
											<Option <% If objRS2("EmploymentStatus")="Working Full Time" Then Response.Write "Selected"%>>Working Full Time
											<Option <% If objRS2("EmploymentStatus")="Working Part Time by Choice" or objRS2("EmploymentStatus")="Working Part Time due to Patient Choice" Then Response.Write "Selected"%>>Working Part Time due to Patient Choice
											<Option <% If objRS2("EmploymentStatus")="Working Part Time due to Disease" or objRS2("EmploymentStatus")="Working Part Time due to Demands of Treatment" Then Response.Write "Selected"%>>Working Part Time due to Demands of Treatment
											<Option <% If objRS2("EmploymentStatus")="Working Part Time due to Disability" Then Response.Write "Selected"%>>Working Part Time due to Disability
											<Option <% If objRS2("EmploymentStatus")="Working Part Time due to Insurance Conflict" Then Response.Write "Selected"%>>Working Part Time due to Insurance Conflict
											<Option <% If objRS2("EmploymentStatus")="Working Part Time due to Inability to Find Full Time Work" Then Response.Write "Selected"%>>Working Part Time due to Inability to Find Full Time Work
											<Option <% If objRS2("EmploymentStatus")="Working Part Time Reason Unknown" Then Response.Write "Selected"%>>Working Part Time Reason Unknown
											<Option <% If objRS2("EmploymentStatus")="Working, Part Time vs. Full Time Unknown" Then Response.Write "Selected"%>>Working, Part Time vs. Full Time Unknown
											<Option value="Insurance Conflict" <% If objRS2("EmploymentStatus")="Insurance Conflict" Then Response.Write "Selected"%>>Not Working due to Insurance Conflict
											<Option value="Patient Choice - Homemaker" <% If objRS2("EmploymentStatus")="Patient Choice - Homemaker" Then Response.Write "Selected"%>>Not Working Patient Choice - Homemaker
											<Option value="Patient Choice - Student Full Time/Part Time" <% If objRS2("EmploymentStatus")="Patient Choice - Student Full Time/Part Time" Then Response.Write "Selected"%>>Not Working Patient Choice - Student Full Time/Part Time
											<Option value="Demands of Treatment" <% If objRS2("EmploymentStatus")="Not Working due to Disease" or objRS2("EmploymentStatus")="Demands of Treatment" Then Response.Write "Selected"%>>Not Working Demands of Treatment
											<Option <% If objRS2("EmploymentStatus")="Not Working Unable to find Employment" or objRS2("EmploymentStatus")="Inability to Find Work" Then Response.Write "Selected"%>>Inability to Find Work
											<Option value="Patient Choice - Other" <% If objRS2("EmploymentStatus")="Not Working by Choice" or objRS2("EmploymentStatus")="Patient Choice - Other" Then Response.Write "Selected"%>>Not Working Patient Choice - Other
											<Option <% If objRS2("EmploymentStatus")="Disability" Then Response.Write "Selected"%>>Disability
											<Option <% If objRS2("EmploymentStatus")="Retired" or objRS2("EmploymentStatus")="Patient Choice - Retired" Then Response.Write "Selected"%>>Patient Choice - Retired
											<Option <% If objRS2("EmploymentStatus")="Not Applicable - Hospitalized" Then Response.Write "Selected"%>>Not Applicable - Hospitalized
											<Option <% If objRS2("EmploymentStatus")="Unknown" or objRS2("EmploymentStatus")="Not Working Reason Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
							</tr>
					<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Loss of Medical Insurance Due to Donation?</td>
							<td ><input type=radio name=txtLossInsurance value=Yes <% If objRS("LossInsurance")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtLossInsurance value=No <% If objRS("LossInsurance")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtLossInsurance value=Unk <% If objRS("LossInsurance")="Unk" Then Response.Write "CHECKED"%>>Unk
						        Specify:<input type=text name="txtIDAInsuranceSpecify" size=20 maxlength=50 value="<%=objRS("IDAInsuranceSpecify")%>"></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Difficulties with Life Insurance?</td>
							<td ><input type=radio name=txtIDALifeIns value=Yes <% If objRS("IDALifeIns")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtIDALifeIns value=No <% If objRS("IDALifeIns")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtIDALifeIns value=Unk <% If objRS("IDALifeIns")="Unk" Then Response.Write "CHECKED"%>>Unk
						        Specify:<input type=text name="txtIDALifeInsSpecify" size=20 maxlength=50 value="<%=objRS("IDALifeInsSpecify")%>"></td>
						</tr>
						<tr>
						
							<td ><p><font face="Arial Black">Other Note</font></p></td>
							<td colspan="2"><textarea rows=5 cols=55 name=txtIDANote><%=objRS("IDANote")%></textarea></td>

						</tr>
						
					</table>
					<hr color="#191995">
<%
				'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing
					If FullAccess then%>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>

							<td ><input type=submit name=btnSubmit value="Save"></form></td>

						</tr>
					</table>
					<%End If%>
					<br>


			<%


		'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing


		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		oConn.Close
		Set oConn = Nothing%>


					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

