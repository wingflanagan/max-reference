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
	<%
	' Verify user access rights
	Dim oConn
	Dim objRSNurse
	Dim UserRS
	Dim FullAccess
	Set oConn = Server.CreateObject("ADODB.connection")
	oConn.open Session("conn_max")
	Set UserRS = Server.CreateObject("ADODB.recordset")
	Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" & Session("user_id") & "'")
	FullAccess = UserRS("FullAccess")
	
	%>
	</head>
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			<tr>
				<td valign="top" width="597">
				    <table border=0 cellpadding="0" cellspacing="0" width="100%">
				        <tr><td colspan=3 align=center><h2>Tests And Appointments Scheduled</h2></td></tr>
				        <tr><form target="report" action="ListPreKPSchedule.asp" method=post name=frmDisplay ID="Form10">
							<td ><font face="Arial Black">Pre-Tx KP Weekly Schedule</font></td>
							<td colspan="2">	between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text16">
							and date <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text17"></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit9">
							<%end If%>
							</form></td>
						</tr>
						<tr><form target="report" action="ListTestsRadiologyPre.asp" method=post name=frmDisplay ID="Form2">
							<td ><font face="Arial Black">Pre-Tx Radiology Conference</font></td>
							<td colspan="2">	between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text1">
							and date <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text2"></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit14">
							<%end If%>
							</form></td>
						</tr>
						<tr><form target="report" action="ListTestsRadiologyPost.asp" method=post name=frmDisplay ID="Form1">
							<td ><font face="Arial Black">Post-Tx Radiology Conference</font></td>
							<td colspan="2">	between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text5">
							and date <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text6"></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit1">
							<%end If%>
							</form></td>
						</tr>
						<tr><form target="report" action="listTestsPathology.asp" method=post name=frmDisplay ID="Form3">
							<td ><font face="Arial Black">Pathology Conference</font></td>
							<td colspan="2">	between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text3">
							and date <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text4"></td>
							<td>
							
							<input type=submit name=btnSubmit value="View" ID="Submit2">
							
							</form></td>
						</tr>
						<tr><form target="report" action="listTestsUS.asp" method=post name=frmDisplay ID="Form4">
							<td ><font face="Arial Black">Ultrasound Schedule for Liver Tx</font></td>
							<td colspan="2">	between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text7">
							and date <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text8"></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit3">
							<%end If%>
							</form></td>
						</tr>
						<tr><form target="report" action="listTestsKBx.asp" method=post name=frmDisplay ID="Form5">
							<td ><font face="Arial Black">Bx Schedule for Post KP Tx</font></td>
							<td colspan="2">	between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text9">
							and date <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text10"></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit4">
							<%end If%>
							</form></td>
						</tr>
						<tr><form target="report" action="listTestsRequested.asp" method=post name=frmDisplay ID="Form6">
							<td ><font face="Arial Black">Tests Requested</font></td>
							<td colspan="2">	
							<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where Job='Nurse' and Inactive = 0 Order by EmployFName, EmployLName", Oconn, 1, 3
								%>
							assigned NC:<select name=txtNC>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option value="<%=objRSNurse("EmployeeID") %>"><%=Left(objRSNurse("EmployFName"),1)&""&objRSNurse("EmployMInitial")&""&Left(objRSNurse("EmployLName"),1)%></option>
							<%
							objRSNurse.MoveNext
							Loop

							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing

							%>
							</select>
							<br />For side:<select name=txtSide>
							                <option></option>
							                <Option>Hepatology
											<Option>Pre KP Tx
											<Option>Pre Liver Tx						
											<Option>Post KP Tx
											<Option>Post Liver Tx
											<Option>Donor
											<Option>Liver Donor
											<Option>LTFU Liver
											<Option>LTFU KP
											<Option>Other
											</Select>
							<br />due date between: <br />date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text11">
							and date <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text12"></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit5">
							<%end If%>
							</form></td>
						</tr>
						<tr><form target="report" action="listPostTxKPAppoint.asp" method=post name=frmDisplay ID="Form7">
							<td ><font face="Arial Black">Post KP Transplants and EPIC Visit</font></td>
							<td colspan="2">	
														
							<br />transplanted: <br />date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text13">
							and date <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text14"></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit6">
							<%end If%>
							</form></td>
						</tr>
						<tr><form target="report" action="listPreKPDiabeticAppoint.asp" method=post name=frmDisplay ID="Form8">
							<td ><font face="Arial Black">Pre KP Diabetic Patients and EPIC Visit</font></td>
							<td colspan="2">	
														
							<br />seen prior: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text15">
							</td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit7">
							<%end If%>
							</form></td>
						</tr>
						<tr><form target="report" action="listPreLPreAnesthesia.asp" method=post name=frmDisplay ID="Form9">
							<td colspan="3"><font face="Arial Black">Pre Liver Pre-Anesthesia Not Scheduled</font></td>
							
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit8">
							<%end If%>
							</form></td>
						</tr>
						<tr><td width="45%"></td>
							<td width="35%"></td>
							<td width="25%"></td>
							<td ></td>
						</tr>
					</table>
				</td>
			</tr>
		</table>
		
		<%UserRS.Close
	oConn.Close
	Set UserRS = Nothing
	Set oConn = Nothing %>
	</body>
</html>