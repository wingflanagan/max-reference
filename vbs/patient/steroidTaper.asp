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
					Dim i
					Dim jDate
					Dim iblank
					Dim ioption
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
					Dim adParamInput

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")%>



					<%adCmdStoredProc = 4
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
If Request.Form("Action") = "LiverTaper" Then

			If Request.Form("LiverAction") = "Save" Then
					'Set required variables
					adCmdText = 1
					'Start building the SQL string
					strInsert = "Insert into SteroidTaper (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID"))

					strInsert = strInsert & ", LastChange"
					strValues = strValues &", '" & Cstr(Date)&"' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtStartDate"))&"' "
					strInsert = strInsert & ", Organ"
					strValues = strValues &", 'Liver' "

					strInsert = strInsert & ", Weight"
					strValues = strValues &", " & Cdbl(Request.Form("txtWeight"))&" "

					If Request.Form("txtHepB")="True" Then
						strInsert = strInsert & ", HepB"
						strValues = strValues &", 1 "
					Else
					strInsert = strInsert & ", HepB"
						strValues = strValues &", 0 "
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

			End If%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td align="center"><form action="protocols.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>&VID=<%=Request.QueryString ("VID")%>" method=post name=frmDisplay>
									<input type=submit name=btnSubmit value="Protocols"></form></td>
							</tr>
					</table>
					<% Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From SteroidTaper Where PatientID="&Request.QueryString("ID")&" and Organ='Liver' order by TaperID desc" , oConn, 1, 3
				If objRS1.EOF then
						Set objRS3 = Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select * From Transplants Where PatientID="&Request.QueryString("ID")&" and LiverType is not null order by TxDate desc" , oConn, 1, 3
						If objRS3.EOF then%>
				<font face="Arial Black">Enter the following Parameters for Liver Transplant</font>

					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr><form action="steroidTaper.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString ("IPID")%>&VID=<%=Request.QueryString ("VID")%>" method=post >
								<input type="hidden" name="LiverAction" value="Save">
								<input type="hidden" name="Action" value="LiverTaper">
							<td width="15%" bgcolor="#dbdbdb">Start Date <font color="Red">*</font></td>
							<td><input type=text name=txtStartDate size=9></td>
							<td width="17%" bgcolor="#dbdbdb">Patient Weight <font color="Red">*</font></td>
							<td><input type=text name=txtWeight  size=9>kg</td>
							<td align="center" width="10%" bgcolor="#dbdbdb">Hep B? <font color="Red">*</font></td>
							<td ><input type=radio name=txtHepB value=1> Yes
								<input type=radio name=txtHepB value=0> No
							</td>
							<td><input type=submit name=btnSubmit value="Save"></td>
						</tr>
					</table></form>
				<%Else
						'Set required variables
							adCmdText = 1
							'Start building the SQL string
							strInsert = "Insert into SteroidTaper (PatientID"
							strValues = "Values (" &CStr(Request.QueryString("ID"))

							strInsert = strInsert & ", LastChange"
							strValues = strValues &", '" & Cstr(Date)&"' "

							strInsert = strInsert & ", StartDate"
							strValues = strValues &", '" & Cstr(objRS3("TxDate"))&"' "
							strInsert = strInsert & ", Organ"
							strValues = strValues &", 'Liver' "

							If Len(objRS3("TxWeight"))>0 then
							strInsert = strInsert & ", Weight"
							strValues = strValues &", " & Cdbl(objRS3("TxWeight"))&" "
							End IF

							strInsert = strInsert & ", HepB"
							strValues = strValues &", 0 "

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

							objRS1.Close
						Set objRS1 = Nothing

							Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From SteroidTaper Where PatientID="&Request.QueryString("ID")&" and Organ='Liver' order by TaperID desc" , oConn, 1, 3
				%>


							<font face="Arial Black">Enter the following Parameters Liver Transplant (Last update on <%=objRS1("LastChange")%>)</font>

					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr><form action="steroidTaper.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString ("IPID")%>&VID=<%=Request.QueryString ("VID")%>" method=post >
								<input type="hidden" name="LiverAction" value="Save">
								<input type="hidden" name="Action" value="LiverTaper">
							<td width="15%" bgcolor="#dbdbdb">Start Date <font color="Red">*</font></td>
							<td><input type=text name=txtStartDate onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS1("StartDate")%> size=9></td>
							<td width="17%" bgcolor="#dbdbdb">Patient Weight <font color="Red">*</font></td>
							<td><input type=text name=txtWeight  size=9 maxlength=6 value="<%=objRS1("Weight")%>">kg</td>
							<td align="center" width="10%" bgcolor="#dbdbdb">Hep B? <font color="Red">*</font></td>
							<td ><input type=radio name=txtHepB value=1 <%If objRS1("HepB")="True" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtHepB value=0 <%If objRS1("HepB")="False" Then Response.Write "CHECKED"%>> No
							</td>
							<td><input type=submit name=btnSubmit value="Save"></td>
						</tr>
					</table></form>
					<Table border=1 cellpadding="0" cellspacing="0" width="70%">
						<tr><td width="60%" bgcolor="#dbdbdb">Date</td>
							<td width="40%" bgcolor="#dbdbdb" align="center">Steroid Dose</td>
						</tr>
						<tr>
							<td>Day 0: <%=objRS1("StartDate")%></td>
							<td align="center">1.5mg/kg = <%=objRS1("Weight")*1.5%>mg</td>
						</tr>
						<tr>
							<td>Day 1: <%=objRS1("StartDate")+1%></td>
							<td align="center">1.5mg/kg = <%=objRS1("Weight")*1.5%>mg</td>
						</tr>
						<tr>
							<td>Day 2: <%=objRS1("StartDate")+2%></td>
							<td align="center">1.5mg/kg = <%=objRS1("Weight")*1.5%>mg</td>
						</tr>
						<tr>
							<td>Day 3: <%=objRS1("StartDate")+3%></td>
							<td align="center">1.5mg/kg = <%=objRS1("Weight")*1.5%>mg</td>
						</tr>
						<tr>
							<td>Day 4-5: <%=objRS1("StartDate")+4%>-<%=objRS1("StartDate")+5%></td>
							<td align="center">1mg/kg = <%=objRS1("Weight")*1%>mg</td>
						</tr>
						<tr>
							<td>Day 6-7: <%=objRS1("StartDate")+6%>-<%=objRS1("StartDate")+7%></td>
							<td align="center">0.5mg/kg = <%=objRS1("Weight")*0.5%>mg</td>
						</tr>
						<tr>
							<td>Day 8-10: <%=objRS1("StartDate")+8%>-<%=objRS1("StartDate")+10%></td>
							<td align="center">0.4mg/kg = <%=objRS1("Weight")*0.4%>mg</td>
						</tr>
						<tr>
							<td>Day 11-15: <%=objRS1("StartDate")+11%>-<%=objRS1("StartDate")+15%></td>
							<td align="center">0.3mg/kg = <%=objRS1("Weight")*0.3%>mg</td>
						</tr>
						<tr>
							<td>Day 16-30: <%=objRS1("StartDate")+16%>-<%=objRS1("StartDate")+30%></td>
							<td align="center">0.25mg/kg = <%=objRS1("Weight")*0.25%>mg</td>
						</tr>
						<tr>
							<td>Day 31-44: <%=objRS1("StartDate")+31%>-<%=objRS1("StartDate")+44%></td>
							<td align="center">0.2mg/kg = <%=objRS1("Weight")*0.2%>mg</td>
						</tr>
						<tr>
							<td>Day 45-60: <%=objRS1("StartDate")+45%>-<%=objRS1("StartDate")+60%></td>
							<td align="center">0.15mg/kg = <%=objRS1("Weight")*0.15%>mg</td>
						</tr>
						<tr>
							<td>Day 61-90: <%=objRS1("StartDate")+61%>-<%=objRS1("StartDate")+90%></td>
							<td align="center">0.125mg/kg = <%=objRS1("Weight")*0.125%>mg</td>
						</tr>
						<tr>
							<td>Day 91-120: <%=objRS1("StartDate")+91%>-<%=objRS1("StartDate")+120%></td>
							<td align="center">0.2mg/kg = <%=objRS1("Weight")*0.2%>mg</td>
						</tr>
						<tr>
							<td>Day 121-150: <%=objRS1("StartDate")+121%>-<%=objRS1("StartDate")+150%></td>
							<td align="center">0.15mg/kg = <%=objRS1("Weight")*0.15%>mg</td>
						</tr>
						<tr>
							<td>Day 151-180: <%=objRS1("StartDate")+151%>-<%=objRS1("StartDate")+180%></td>
							<td align="center">0.125mg/kg = <%=objRS1("Weight")*0.125%>mg</td>
						</tr>
						<tr>
							<td>Day 181-365: <%=objRS1("StartDate")+181%>-<%=objRS1("StartDate")+365%></td>
							<td align="center">0.1mg/kg = <%=objRS1("Weight")*0.1%>mg</td>
						</tr>
						<tr>
							<td>Day >365: ><%=objRS1("StartDate")+365%></td>
							<td align="center">0.1mg/kg = <%=objRS1("Weight")*0.1%>mg</td>
						</tr>
					</table>

						<%End If
						objRS3.Close
						Set objRS3 = Nothing
				Else	%>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr><form action="steroidTaper.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString ("IPID")%>&VID=<%=Request.QueryString ("VID")%>" method=post >
								<input type="hidden" name="LiverAction" value="Save">
								<input type="hidden" name="Action" value="LiverTaper">
							<td width="15%" bgcolor="#dbdbdb">Start Date <font color="Red">*</font></td>
							<td><input type=text name=txtStartDate value=<%=objRS1("StartDate")%> size=9></td>
							<td width="17%" bgcolor="#dbdbdb">Patient Weight <font color="Red">*</font></td>
							<td><input type=text name=txtWeight  size=9 value="<%=objRS1("Weight")%>">kg</td>
							<td align="center" width="10%" bgcolor="#dbdbdb">Hep B? <font color="Red">*</font></td>
							<td ><input type=radio name=txtHepB value=True <%If objRS1("HepB")="True" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtHepB value=False <%If objRS1("HepB")="False" Then Response.Write "CHECKED"%>> No
							</td>
							<td><input type=submit name=btnSubmit value="Save"></td>
						</tr>
					</table></form>

					<%If objRS1("HepB")="False" then%>
					<Table border=1 cellpadding="0" cellspacing="0" width="70%">
						<tr><td width="60%" bgcolor="#dbdbdb">Date</td>
							<td width="40%" bgcolor="#dbdbdb" align="center">Steroid Dose</td>
						</tr>
						<tr>
							<td>Day 0: <%=objRS1("StartDate")%></td>
							<td align="center">1.5mg/kg = <%=objRS1("Weight")*1.5%>mg</td>
						</tr>
						<tr>
							<td>Day 1: <%=objRS1("StartDate")+1%></td>
							<td align="center">1.5mg/kg = <%=objRS1("Weight")*1.5%>mg</td>
						</tr>
						<tr>
							<td>Day 2: <%=objRS1("StartDate")+2%></td>
							<td align="center">1.5mg/kg = <%=objRS1("Weight")*1.5%>mg</td>
						</tr>
						<tr>
							<td>Day 3: <%=objRS1("StartDate")+3%></td>
							<td align="center">1.5mg/kg = <%=objRS1("Weight")*1.5%>mg</td>
						</tr>
						<tr>
							<td>Day 4-5: <%=objRS1("StartDate")+4%>-<%=objRS1("StartDate")+5%></td>
							<td align="center">1mg/kg = <%=objRS1("Weight")*1%>mg</td>
						</tr>
						<tr>
							<td>Day 6-7: <%=objRS1("StartDate")+6%>-<%=objRS1("StartDate")+7%></td>
							<td align="center">0.5mg/kg = <%=objRS1("Weight")*0.5%>mg</td>
						</tr>
						<tr>
							<td>Day 8-10: <%=objRS1("StartDate")+8%>-<%=objRS1("StartDate")+10%></td>
							<td align="center">0.4mg/kg = <%=objRS1("Weight")*0.4%>mg</td>
						</tr>
						<tr>
							<td>Day 11-15: <%=objRS1("StartDate")+11%>-<%=objRS1("StartDate")+15%></td>
							<td align="center">0.3mg/kg = <%=objRS1("Weight")*0.3%>mg</td>
						</tr>
						<tr>
							<td>Day 16-30: <%=objRS1("StartDate")+16%>-<%=objRS1("StartDate")+30%></td>
							<td align="center">0.25mg/kg = <%=objRS1("Weight")*0.25%>mg</td>
						</tr>
						<tr>
							<td>Day 31-44: <%=objRS1("StartDate")+31%>-<%=objRS1("StartDate")+44%></td>
							<td align="center">0.2mg/kg = <%=objRS1("Weight")*0.2%>mg</td>
						</tr>
						<tr>
							<td>Day 45-60: <%=objRS1("StartDate")+45%>-<%=objRS1("StartDate")+60%></td>
							<td align="center">0.15mg/kg = <%=objRS1("Weight")*0.15%>mg</td>
						</tr>
						<tr>
							<td>Day 61-90: <%=objRS1("StartDate")+61%>-<%=objRS1("StartDate")+90%></td>
							<td align="center">0.125mg/kg = <%=objRS1("Weight")*0.125%>mg</td>
						</tr>
						<tr>
							<td>Day 91-120: <%=objRS1("StartDate")+91%>-<%=objRS1("StartDate")+120%></td>
							<td align="center">0.2mg/kg = <%=objRS1("Weight")*0.2%>mg</td>
						</tr>
						<tr>
							<td>Day 121-150: <%=objRS1("StartDate")+121%>-<%=objRS1("StartDate")+150%></td>
							<td align="center">0.15mg/kg = <%=objRS1("Weight")*0.15%>mg</td>
						</tr>
						<tr>
							<td>Day 151-180: <%=objRS1("StartDate")+151%>-<%=objRS1("StartDate")+180%></td>
							<td align="center">0.125mg/kg = <%=objRS1("Weight")*0.125%>mg</td>
						</tr>
						<tr>
							<td>Day 181-365: <%=objRS1("StartDate")+181%>-<%=objRS1("StartDate")+365%></td>
							<td align="center">0.1mg/kg = <%=objRS1("Weight")*0.1%>mg</td>
						</tr>
						<tr>
							<td>Day >365: ><%=objRS1("StartDate")+365%></td>
							<td align="center">0.1mg/kg = <%=objRS1("Weight")*0.1%>mg</td>
						</tr>
					</table>
					<%Else%>
					<Table border=1 cellpadding="0" cellspacing="0" width="70%">
						<tr><td width="50%" bgcolor="#dbdbdb">Date</td>
							<td width="50%" bgcolor="#dbdbdb" align="center">Steroid Dose</td>
						</tr>
						<tr>
							<td>Day 0: <%=objRS1("StartDate")%></td>
							<td align="center">1.5mg/kg = <%=objRS1("Weight")*1.5%>mg</td>
						</tr>
						<tr>
							<td>Day 1: <%=objRS1("StartDate")+1%></td>
							<td align="center">1.5mg/kg = <%=objRS1("Weight")*1.5%>mg</td>
						</tr>
						<tr>
							<td>Day 2: <%=objRS1("StartDate")+2%></td>
							<td align="center">1mg/kg = <%=objRS1("Weight")*1%>mg</td>
						</tr>
						<tr>
							<td>Day 3: <%=objRS1("StartDate")+3%></td>
							<td align="center">0.75mg/kg = <%=objRS1("Weight")*0.75%>mg</td>
						</tr>
						<tr>
							<td>Day 4: <%=objRS1("StartDate")+4%></td>
							<td align="center">0.5mg/kg = <%=objRS1("Weight")*0.5%>mg</td>
						</tr>
						<tr>
							<td>Day 5-7: <%=objRS1("StartDate")+5%>-<%=objRS1("StartDate")+7%></td>
							<td align="center">0.4mg/kg = <%=objRS1("Weight")*0.4%>mg</td>
						</tr>
						<tr>
							<td>Day 8-10: <%=objRS1("StartDate")+8%>-<%=objRS1("StartDate")+10%></td>
							<td align="center">0.3mg/kg = <%=objRS1("Weight")*0.3%>mg</td>
						</tr>
						<tr>
							<td>Day 11-13: <%=objRS1("StartDate")+11%>-<%=objRS1("StartDate")+13%></td>
							<td align="center">0.2mg/kg = <%=objRS1("Weight")*0.2%>mg</td>
						</tr>
						<tr>
							<td>Day 14-16: <%=objRS1("StartDate")+14%>-<%=objRS1("StartDate")+16%></td>
							<td align="center">0.125mg/kg = <%=objRS1("Weight")*0.125%>mg</td>
						</tr>
						<tr>
							<td>Day 17-19: <%=objRS1("StartDate")+17%>-<%=objRS1("StartDate")+19%></td>
							<td align="center">0.175mg/kg = <%=objRS1("Weight")*0.175%>mg</td>
						</tr>
						<tr>
							<td>Day 20-24: <%=objRS1("StartDate")+20%>-<%=objRS1("StartDate")+24%></td>
							<td align="center">0.125mg/kg = <%=objRS1("Weight")*0.125%>mg</td>
						</tr>
						<tr>
							<td>Day 25-31: <%=objRS1("StartDate")+25%>-<%=objRS1("StartDate")+31%></td>
							<td align="center">To withdrawal at 1 month post-op</td>
						</tr>
					</table>
					<%end If
				End If
				'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing

ElseIf Request.Form("Action") = "PancreasTaper" Then
		If Request.Form("PancreasAction") = "Save" Then
					'Set required variables
					adCmdText = 1
					'Start building the SQL string
					strInsert = "Insert into SteroidTaper (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID"))

					strInsert = strInsert & ", LastChange"
					strValues = strValues &", '" & Cstr(Date)&"' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtStartDate"))&"' "
					strInsert = strInsert & ", Organ"
					strValues = strValues &", 'Pancreas' "

					strInsert = strInsert & ", Weight"
					strValues = strValues &", " & Cdbl(Request.Form("txtWeight"))&" "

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

			End If%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td align="center"><form action="protocols.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>&VID=<%=Request.QueryString ("VID")%>" method=post name=frmDisplay>
									<input type=submit name=btnSubmit value="Protocols"></form></td>
							</tr>
					</table>
					<% Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From SteroidTaper Where PatientID="&Request.QueryString("ID")&" and Organ='Pancreas' order by TaperID desc" , oConn, 1, 3
				If objRS1.EOF then
						Set objRS3 = Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select * From Transplants Where PatientID="&Request.QueryString("ID")&" and PancreasType is not null order by TxDate desc" , oConn, 1, 3
						If objRS3.EOF then%>
				<font face="Arial Black">Enter the following Parameters for Pancreas Transplant</font>

					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr><form action="steroidTaper.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString ("IPID")%>&VID=<%=Request.QueryString ("VID")%>" method=post >
								<input type="hidden" name="PancreasAction" value="Save">
								<input type="hidden" name="Action" value="PancreasTaper">
							<td width="15%" bgcolor="#dbdbdb">Start Date <font color="Red">*</font></td>
							<td><input type=text name=txtStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td width="17%" bgcolor="#dbdbdb">Patient Weight <font color="Red">*</font></td>
							<td><input type=text name=txtWeight maxlength=6  size=9>kg</td>

							<td><input type=submit name=btnSubmit value="Save"></td>
						</tr>
					</table></form>
						<%Else
						'Set required variables
							adCmdText = 1
							'Start building the SQL string
							strInsert = "Insert into SteroidTaper (PatientID"
							strValues = "Values (" &CStr(Request.QueryString("ID"))

							strInsert = strInsert & ", LastChange"
							strValues = strValues &", '" & Cstr(Date)&"' "

							strInsert = strInsert & ", StartDate"
							strValues = strValues &", '" & Cstr(objRS3("TxDate"))&"' "
							strInsert = strInsert & ", Organ"
							strValues = strValues &", 'Pancreas' "

							If Len(objRS3("TxWeight"))>0 then
							strInsert = strInsert & ", Weight"
							strValues = strValues &", " & Cdbl(objRS3("TxWeight"))&" "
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

							objRS1.Close
						Set objRS1 = Nothing

							Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From SteroidTaper Where PatientID="&Request.QueryString("ID")&" and Organ='Pancreas' order by TaperID desc" , oConn, 1, 3
				%>

							<font face="Arial Black">Enter the following Parameters Pancreas Transplant (Last update on <%=objRS1("LastChange")%>)</font>

					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr><form action="steroidTaper.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString ("IPID")%>&VID=<%=Request.QueryString ("VID")%>" method=post >
								<input type="hidden" name="PancreasAction" value="Save">
								<input type="hidden" name="Action" value="PancreasTaper">
							<td width="15%" bgcolor="#dbdbdb">Start Date <font color="Red">*</font></td>
							<td><input type=text name=txtStartDate value=<%=objRS1("StartDate")%> size=9></td>
							<td width="17%" bgcolor="#dbdbdb">Patient Weight <font color="Red">*</font></td>
							<td><input type=text name=txtWeight  size=9 value="<%=objRS1("Weight")%>">kg</td>

							<td><input type=submit name=btnSubmit value="Save"></td>
						</tr>
					</table></form>
					<Table border=1 cellpadding="0" cellspacing="0" width="70%">
						<tr><td width="60%" bgcolor="#dbdbdb">Date</td>
							<td width="40%" bgcolor="#dbdbdb" align="center">Steroid Dose</td>
						</tr>
						<tr>
							<td>Day 0: <%=objRS1("StartDate")%></td>
							<td align="center">1mg/kg = <%=objRS1("Weight")%>mg</td>
						</tr>
						<tr>
							<td>Day 1: <%=objRS1("StartDate")+1%></td>
							<td align="center">1mg/kg = <%=objRS1("Weight")*1%>mg</td>
						</tr>
						<tr>
							<td>Day 2: <%=objRS1("StartDate")+2%></td>
							<td align="center">0.5mg/kg = <%=objRS1("Weight")*0.5%>mg</td>
						</tr>
						<tr>
							<td>Day 3: <%=objRS1("StartDate")+3%></td>
							<td align="center">0.25mg/kg = <%=objRS1("Weight")*0.25%>mg</td>
						</tr>
						<tr>
							<td>Day 4: <%=objRS1("StartDate")+4%></td>
							<td align="center">0.2mg/kg = <%=objRS1("Weight")*0.2%>mg</td>
						</tr>
						<tr>
							<td>Day 5: <%=objRS1("StartDate")+5%></td>
							<td align="center">0.35mg/kg = <%=objRS1("Weight")*0.35%>mg</td>
						</tr>
						<tr>
							<td>Day 6: <%=objRS1("StartDate")+6%></td>
							<td align="center">0.3mg/kg = <%=objRS1("Weight")*0.3%>mg</td>
						</tr>
						<tr>
							<td>Day 7: <%=objRS1("StartDate")+7%></td>
							<td align="center">0.2mg/kg = <%=objRS1("Weight")*0.2%>mg</td>
						</tr>
						<tr>
							<td>Day 8-14: <%=objRS1("StartDate")+8%>-<%=objRS1("StartDate")+14%></td>
							<td align="center">0.15mg/kg = <%=objRS1("Weight")*0.15%>mg</td>
						</tr>
						<tr>
							<td>Day 15-21: <%=objRS1("StartDate")+15%>-<%=objRS1("StartDate")+21%></td>
							<td align="center">0.125mg/kg = <%=objRS1("Weight")*0.125%>mg</td>
						</tr>
						<tr>
							<td>Day 22-28: <%=objRS1("StartDate")+22%>-<%=objRS1("StartDate")+28%></td>
							<td align="center">0.1mg/kg = <%=objRS1("Weight")*0.1%>mg</td>
						</tr>
						<tr>
							<td>Day >29: ><%=objRS1("StartDate")+29%></td>
							<td align="center">5mg/kg = <%=objRS1("Weight")*5%>mg</td>
						</tr>
					</table>

						<%End If
						objRS3.Close
						Set objRS3 = Nothing
				Else%>
					<font face="Arial Black">Enter the following Parameters Pancreas Transplant (Last update on <%=objRS1("LastChange")%>)</font>

					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr><form action="steroidTaper.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString ("IPID")%>&VID=<%=Request.QueryString ("VID")%>" method=post >
								<input type="hidden" name="PancreasAction" value="Save">
								<input type="hidden" name="Action" value="PancreasTaper">
							<td width="15%" bgcolor="#dbdbdb">Start Date <font color="Red">*</font></td>
							<td><input type=text name=txtStartDate value=<%=objRS1("StartDate")%> size=9></td>
							<td width="17%" bgcolor="#dbdbdb">Patient Weight <font color="Red">*</font></td>
							<td><input type=text name=txtWeight  size=9 value="<%=objRS1("Weight")%>">kg</td>

							<td><input type=submit name=btnSubmit value="Save"></td>
						</tr>
					</table></form>
					<Table border=1 cellpadding="0" cellspacing="0" width="70%">
						<tr><td width="60%" bgcolor="#dbdbdb">Date</td>
							<td width="40%" bgcolor="#dbdbdb" align="center">Steroid Dose</td>
						</tr>
						<tr>
							<td>Day 0: <%=objRS1("StartDate")%></td>
							<td align="center">1mg/kg = <%=objRS1("Weight")%>mg</td>
						</tr>
						<tr>
							<td>Day 1: <%=objRS1("StartDate")+1%></td>
							<td align="center">1mg/kg = <%=objRS1("Weight")*1%>mg</td>
						</tr>
						<tr>
							<td>Day 2: <%=objRS1("StartDate")+2%></td>
							<td align="center">0.5mg/kg = <%=objRS1("Weight")*0.5%>mg</td>
						</tr>
						<tr>
							<td>Day 3: <%=objRS1("StartDate")+3%></td>
							<td align="center">0.25mg/kg = <%=objRS1("Weight")*0.25%>mg</td>
						</tr>
						<tr>
							<td>Day 4: <%=objRS1("StartDate")+4%></td>
							<td align="center">0.2mg/kg = <%=objRS1("Weight")*0.2%>mg</td>
						</tr>
						<tr>
							<td>Day 5: <%=objRS1("StartDate")+5%></td>
							<td align="center">0.35mg/kg = <%=objRS1("Weight")*0.35%>mg</td>
						</tr>
						<tr>
							<td>Day 6: <%=objRS1("StartDate")+6%></td>
							<td align="center">0.3mg/kg = <%=objRS1("Weight")*0.3%>mg</td>
						</tr>
						<tr>
							<td>Day 7: <%=objRS1("StartDate")+7%></td>
							<td align="center">0.2mg/kg = <%=objRS1("Weight")*0.2%>mg</td>
						</tr>
						<tr>
							<td>Day 8-14: <%=objRS1("StartDate")+8%>-<%=objRS1("StartDate")+14%></td>
							<td align="center">0.15mg/kg = <%=objRS1("Weight")*0.15%>mg</td>
						</tr>
						<tr>
							<td>Day 15-21: <%=objRS1("StartDate")+15%>-<%=objRS1("StartDate")+21%></td>
							<td align="center">0.125mg/kg = <%=objRS1("Weight")*0.125%>mg</td>
						</tr>
						<tr>
							<td>Day 22-28: <%=objRS1("StartDate")+22%>-<%=objRS1("StartDate")+28%></td>
							<td align="center">0.1mg/kg = <%=objRS1("Weight")*0.1%>mg</td>
						</tr>
						<tr>
							<td>Day >29: ><%=objRS1("StartDate")+29%></td>
							<td align="center">5mg/kg = <%=objRS1("Weight")*5%>mg</td>
						</tr>
					</table>

				<%End If
				'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing

End If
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

