<%Option Explicit%>
<html>
	<head>
		<title>MAX</title>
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


<!-- Original:  Nannette Thacker -->
<!-- http://www.shiningstar.net -->
<!-- Begin
function checkNumeric(objName,minval, maxval,comma,period,hyphen)
{
	var numberfield = objName;
	if (chkNumeric(objName,minval,maxval,comma,period,hyphen) == false)
	{
		numberfield.select();
		numberfield.focus();
		return false;
	}
	else
	{
		return true;
	}
}

function chkNumeric(objName,minval,maxval,comma,period,hyphen)
{
// only allow 0-9 be entered, plus any values passed
// (can be in any order, and don't have to be comma, period, or hyphen)
// if all numbers allow commas, periods, hyphens or whatever,
// just hard code it here and take out the passed parameters
var checkOK = "0123456789" + comma + period + hyphen;
var checkStr = objName;
var allValid = true;
var decPoints = 0;
var allNum = "";

for (i = 0;  i < checkStr.value.length;  i++)
{
ch = checkStr.value.charAt(i);
for (j = 0;  j < checkOK.length;  j++)
if (ch == checkOK.charAt(j))
break;
if (j == checkOK.length)
{
allValid = false;
break;
}
if (ch != ",")
allNum += ch;
}
if (!allValid)
{
alertsay = "Please enter only these values \""
alertsay = alertsay + checkOK + "\" in the \"" + checkStr.name + "\" field."
alert(alertsay);
return (false);
}

// set the minimum and maximum
var chkVal = allNum;
var prsVal = parseInt(allNum);
if (chkVal != "" && !(prsVal >= minval && prsVal <= maxval))
{
alertsay = "Please enter a value greater than or "
alertsay = alertsay + "equal to \"" + minval + "\" and less than or "
alertsay = alertsay + "equal to \"" + maxval + "\" in the \"" + checkStr.name + "\" field."
alert(alertsay);
return (false);
}
}
//  End -->


</SCRIPT>	
		
	</head>
	<body bgcolor=white>
					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS1
					Dim objRS4
					Dim objCmd
					Dim objParm2
					Dim ObjRS2
					Dim objParm
					Dim objCmd1
					Dim objParm1
					Dim ObjRS
					Dim Counter
					Dim UserRS
					Dim FullAccess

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
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")
					%>
				<%
' *******************************************************************************************************
' * Step1: Display letters of a selected hepatology patient
' *******************************************************************************************************
		Set objRS1 =  Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select ReferralDate from Workup where PatientID=" &Request.QueryString("ID")&" and HepatologyOnly=1 ", Oconn, 1, 3
		If objRS2("PatientType")="Hepatology" or not objRS1.EOF Then
		%>
					<table border=0 cellpadding="0" cellspacing="0" width="600" ID="Table1">
						<tr valign=top><form target="report" action="letterHepNotReachedFUFax.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
						<td><font face="Arial Black">Fax Referral Status - Unable to Reach for Follow-up</font>
							</td>
							<td>Referred on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate desc", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select5">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit2"></form></td>
						</tr>
					</table>
		<%end If

		'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

' *******************************************************************************************************
' * Step2: Display letters of a selected nephrology patient
' *******************************************************************************************************
		Set objRS1 =  Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select ReferralDate from Workup where PatientID=" &Request.QueryString("ID")&" and NephrologyOnly=1 ", Oconn, 1, 3
		If objRS2("PatientType")="Nephrology" or not objRS1.EOF Then
		%>
			<table border=0 cellpadding="0" cellspacing="0" width="600" ID="Table2">
				<tr valign=top><form target="report" action="letterNephNotReachedFax.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form7">
				<td><font face="Arial Black">Fax Referral Status - Unable to Reach</font>
							</td>
							<td>Referred on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate desc", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select7">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit7"></form></td>
				</tr>
			<tr valign=top><form target="report" action="letterNephAppointFax.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form8">
				<td><font face="Arial Black">Appointment Notification Fax</font></td>
							<td>Referred on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate desc", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select8">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit8"></form></td>
				</tr>
				<tr valign=top><form target="report" action="letterNephFUFax.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form9">
						<td><font face="Arial Black">Visit Follow-up Fax</font></td>
							<td>Referred on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate desc", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select9">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit9"></form></td>
						</tr>
						<tr valign=top><form target="report" action="letterNephNotReachedFUFax.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form10">
						<td><font face="Arial Black">Fax Referral Status - Unable to Reach for Follow-up</font>
							</td>
							<td>Referred on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate desc", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select10">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit10"></form></td>
				</tr>
		<%end If

		'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

' *******************************************************************************************************
' * Step1: Display reports of a selected Recipient
' *******************************************************************************************************
			If objRS2("PatientType")="Tx Patient" or objRS2("PatientType")="Outside Tx" or objRS2("PatientType")="Liver Tumor" Then	%>

			<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute
							%>
					<table border=0 cellpadding="0" cellspacing="0" width="600">
					<tr bgcolor="#dbdbdb" valign=top><form target="report" action="letterCoverFax.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form4">
				<td><font face="Arial Black">Fax Cover Sheet</font></td>
							<td></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit5"></form></td>
				</tr>
			<tr  valign=top><form target="report" action="letterCoverFaxMD.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
				<td><font face="Arial Black">Fax Cover Sheet to MD</font></td>
							<td>To Physician:

							<select name="txtMDID" >
							<option></option>
					<%
					'Loop through the recordset adding each physician to the combo box
					Do While Not objRS1.EOF
					%>
					<option value=<%=objRS1("PhysicianID")%>  >
					<%=objRS1("LName")%>, <%=objRS1("FName")%></option>
					<%
					objRS1.MoveNext
					Loop

					%>
					<option value="All above">All above
					</select></td>
							<td></td>
				</tr>
				<tr valign=top>
				<td></td>
				<td>Referred on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate desc", Oconn, 1, 3
								%>
							<select name=txtRefID >
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							<br>From:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from Employees Where (Job='Nurse' or Job='PCC') and Inactive=0 Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<select name=txtNurseID ID="Select3">
							<option></option>
							<option value="742">Banky, Mindy</option>
							<option value="165">Foo, Melissa</option>
							<option value="776">Dang, Thanh</option>
							<option value="517">Gibbons, Karisa</option>
							<option value="544">Ranum, Kristina</option>
							<option value="630">Silva, Kushi</option>
							<option value="905">Syson, Melche</option>
							<option>- - - - - - - -</option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("EmployeeID")%>" >
							<%=objRS4("EmployLName")&", "& objRS4("EmployFName")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>

							</select></td>
				<td></td>
				</tr>
				<tr valign=top><td>Comments:</td>
					<td colspan="2">Pages:<input type=text name="txtPages"  size=5 ></td>
				</tr>
				<tr valign=top><td colspan="2">
					<textarea rows=4 cols=50 name="txtComments" ID="Textarea2"></textarea></td>
					<td><input type=submit name=btnSubmit value="View" ID="Submit3">
					
					</td></tr>
			<tr valign=top><td colspan="3" align="right">
					
					<input type=submit name=btnSubmit value="View and Add Communication" >
					</form>
					</td></tr>		
					
				   

			<tr bgcolor="#dbdbdb" valign=top><form target="report" action="letterForteo.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form5">
				<td><font face="Arial Black">Forteo Information Sheet</font></td>
							<td></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit11"></form></td>
			</tr>

			
				
					<tr valign=top><form target="report" action="postTxFax.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Transplant Notification Fax</font></td>
							<td>Transplanted on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate", Oconn, 1, 3
								%>
							<select name=txtTxID>
							<option></option>
							<%
							'Loop through the recordset adding each tx date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" >
							<%=objRS4("TxDate")&" for "%>
							<%If Len(objRS4("LiverType")) then response.write"L "%>
							<%If Len(objRS4("KidneyType")) then response.write"K "%>
							<%If Len(objRS4("PancreasType")) then response.write "P "%>
							tx</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							<br />
							To Provider:
							<%Set objRS1 = objCmd1.Execute %>
							<select name=txtMDID >
							<option></option>
					        <%
					        'Loop through the recordset adding each physician to the combo box
					        
					        Do While Not objRS1.EOF%>
					        <option value=<%=objRS1("PhysicianID")%>  >
					        <%=objRS1("LName")%>, <%=objRS1("FName")%></option>
					        <%
					        objRS1.MoveNext
					        Loop

					        
					        %>
					        </select>
							</td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
				
				<tr bgcolor="#dbdbdb" valign=top><form target="report" action="letterFUFax.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form6">
						<td><font face="Arial Black">Visit Follow-up Fax</font></td>
							<td>Referred on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate desc", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select6">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit6"></form></td>
						</tr>
				<tr valign=top><form target="report" action="postAppointFax.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Post Appointment Fax</font></td>
							<td>Referred on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate desc", Oconn, 1, 3
								%>
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>

					

						<tr bgcolor="#dbdbdb" valign=top><form target="report" action="letterYearlyListed.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form11">
						<td><font face="Arial Black">Patient Listed Yearly Update</font></td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate desc", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select4">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit4"></form></td>
						</tr>

						<tr valign=top><form target="report" action="letterYearlyStatus7.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form12">
						<td><font face="Arial Black">Patient Status 7 Yearly Update</font></td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate desc", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select11">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit13"></form></td>
						</tr>

						

						<tr bgcolor="#dbdbdb" valign=top><form target="report" action="letterDischargeMD.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
						<td><font face="Arial Black">Liver Surgery Clinic Discharge Letter</font></td>
							<td>Transplanted on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate", Oconn, 1, 3
								%>
							<select name=txtTxID ID="Select1">
							<option></option>
							<%
							'Loop through the recordset adding each tx date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" >
							<%=objRS4("TxDate")&" for "%>
							<%If Len(objRS4("LiverType")) then response.write"L "%>
							<%If Len(objRS4("KidneyType")) then response.write"K "%>
							<%If Len(objRS4("PancreasType")) then response.write "P "%>
							tx</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							<br />
							To Provider:
							<%Set objRS1 = objCmd1.Execute %>
							<select name=txtMDID >
							<option></option>
					        <%
					        'Loop through the recordset adding each physician to the combo box
					        
					        Do While Not objRS1.EOF%>
					        <option value=<%=objRS1("PhysicianID")%>  >
					        <%=objRS1("LName")%>, <%=objRS1("FName")%></option>
					        <%
					        objRS1.MoveNext
					        Loop

					        
					        %>
					        </select>
							</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit1"></form></td>
						</tr>
						
                        <tr valign=top><form target="report" action="letterKPDischargeMD.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form14">
						<td><font face="Arial Black">KP Surgery Clinic Discharge Letter</font></td>
							<td>Transplanted on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate", Oconn, 1, 3
								%>
							<select name=txtTxID ID="Select13">
							<option></option>
							<%
							'Loop through the recordset adding each tx date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" >
							<%=objRS4("TxDate")&" for "%>
							<%If Len(objRS4("LiverType")) then response.write"L "%>
							<%If Len(objRS4("KidneyType")) then response.write"K "%>
							<%If Len(objRS4("PancreasType")) then response.write "P "%>
							tx</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							<br />
							To Provider:
							<%Set objRS1 = objCmd1.Execute %>
							<select name=txtMDID >
							<option></option>
					        <%
					        'Loop through the recordset adding each physician to the combo box
					        
					        Do While Not objRS1.EOF%>
					        <option value=<%=objRS1("PhysicianID")%>  >
					        <%=objRS1("LName")%>, <%=objRS1("FName")%></option>
					        <%
					        objRS1.MoveNext
					        Loop

					        'Close and dereference database objects
					        objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing
					        %>
					        </select>
					        <br>From:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from Employees Where Job='Nurse' and Inactive=0 Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<select name=txtNurseID ID="Select12">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("EmployeeID")%>" >
							<%=objRS4("EmployFName")&" "& objRS4("EmployLName")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>

							</select>
							<br />On: <input type=text  onBlur="validate_date(this,'Date')" name="txtDate" size=15  >
							</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit15"></form></td>
						</tr>
						<tr bgcolor="#dbdbdb" valign=top><form target="report" action="letterFUMD.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Follow-up Evaluation Enclosed</font></td>
							<td>Transplanted on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate", Oconn, 1, 3
								%>
							<select name=txtTxID>
							<option></option>
							<%
							'Loop through the recordset adding each tx date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" >
							<%=objRS4("TxDate")&" for "%>
							<%If Len(objRS4("LiverType")) then response.write"L "%>
							<%If Len(objRS4("KidneyType")) then response.write"K "%>
							<%If Len(objRS4("PancreasType")) then response.write "P "%>
							tx</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr valign=top><form target="report" action="letterReferralRequestFax.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form3">
							<td><font face="Arial Black">KP LTFU Referral Request Fax</font></td>
							<td>Referred on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate desc", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select2">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>

							</td>
							<td></td>
						</tr>
						<tr valign=top><td colspan="2">Reason for Request:
							<br><textarea rows=4 cols=50 name="txtRefReason" ID="Textarea1"></textarea></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit12"></td></form>
						</tr>
						<tr bgcolor="#dbdbdb" valign=top><form target="report" action="letterMonthAnnivMD.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form3">
							<td><font face="Arial Black">PCP LTFU Liver Letters</font><input type=checkbox name="txtSpokane" value=1 >in Spokane</td><td>
							<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")
							objCmd1.Parameters.Append objParm1
							Set objRS1 = objCmd1.Execute
							%>
							Provider:
							<select name=txtMDID ID="Select3">
							<option></option>
							<%
							'Loop through the recordset adding each physician to the combo box
							Do While Not objRS1.EOF
							%>
							<option value="<%=objRS1("PhysicianID")%>" ><%=objRS1("LName")%>, <%=objRS1("FName")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing
							%>
							</select>
							</td>
							<td>
							<%If FullAccess then%>
							  <input type=submit name=btnSubmit value="View" ID="Submit3">
							<%end If%>
							</form></td>
						</tr>
						<tr valign=top><form target="report" action="letterMonthAnnivMDTele.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form15">
							<td><font face="Arial Black">PCP LTFU Liver Letters - Phone Visit</font></td><td>
							<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")
							objCmd1.Parameters.Append objParm1
							Set objRS1 = objCmd1.Execute
							%>
							Provider:
							<select name=txtMDID ID="Select15">
							<option></option>
							<%
							'Loop through the recordset adding each physician to the combo box
							Do While Not objRS1.EOF
							%>
							<option value="<%=objRS1("PhysicianID")%>" ><%=objRS1("LName")%>, <%=objRS1("FName")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing
							%>
							</select>
							</td>
							<td>
							<%If FullAccess then%>
							  <input type=submit name=btnSubmit value="View" ID="Submit17">
							<%end If%>
							</form></td>
						</tr>
						<tr  bgcolor="#dbdbdb"  valign=top><form target="report" action="faxMonthAnnivMD.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form4">
							<td ><font face="Arial Black">PCP LTFU Liver Cover Fax</font><input type=checkbox name="txtSpokane" value=1 >in Spokane</td><td>
							<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")
							objCmd1.Parameters.Append objParm1
							Set objRS1 = objCmd1.Execute
							%>
							Provider:
							<select name=txtMDID ID="Select4">
							<option></option>
							<%
							'Loop through the recordset adding each physician to the combo box
							Do While Not objRS1.EOF
							%>
							<option value="<%=objRS1("PhysicianID")%>" ><%=objRS1("LName")%>, <%=objRS1("FName")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing
							%>
							</select>
							</td>
							<td>
							<%If FullAccess then%>
							  <input type=submit name=btnSubmit value="View" ID="Submit4">
							<%end If%>
							</form></td>
						</tr>
					</table>
					<%
					
					ElseIf objRS2("PatientType")="Donor" then%>
					
					<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute
							%>
					<table border=0 cellpadding="0" cellspacing="0" width="600">
					<tr valign=top><form target="report" action="letterCoverFax.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form13">
				<td><font face="Arial Black">Fax Cover Sheet</font></td>
							<td></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit14"></form></td>
				</tr>
			<tr valign=top><form target="report" action="letterCoverFaxMD.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
				<td><font face="Arial Black">Fax Cover Sheet to MD</font></td>
							<td>To Physician:

							<select name=txtMDID >
							<option></option>
					<%
					'Loop through the recordset adding each physician to the combo box
					Do While Not objRS1.EOF
					%>
					<option value=<%=objRS1("PhysicianID")%>  >
					<%=objRS1("LName")%>, <%=objRS1("FName")%></option>
					<%
					objRS1.MoveNext
					Loop

					'Close and dereference database objects
					objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing
					%>
					</select></td>
							<td></td>
				</tr>
				<tr valign=top>
				<td></td>
				<td>Referred on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate desc", Oconn, 1, 3
								%>
							<select name=txtRefID >
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							<br>From:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from Employees Where (Job='Nurse' or Job='PCC') and Inactive=0 Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<select name=txtNurseID ID="Select14">
							<option></option>
							
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("EmployeeID")%>" >
							<%=objRS4("EmployFName")&" "& objRS4("EmployLName")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>

							</select></td>
				<td></td>
				</tr>
				<tr valign=top><td>Comments:</td>
					<td colspan="2">Pages:<input type=text name="txtPages"  size=5 ></td>
				</tr>
				<tr valign=top><td colspan="2">
					<textarea rows=4 cols=50 name="txtComments" ID="Textarea3"></textarea></td>
					<td><input type=submit name=btnSubmit value="View" ID="Submit16">
					
					</td></tr>
			<tr valign=top><td colspan="3" align="right">
					
					<input type=submit name=btnSubmit value="View and Add Communication" >
					</form>
					</td></tr>	
					
					</table>
					
					
					<%End If
					
					
					objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing
					oConn.Close
					Set oConn = Nothing%>
	</body>
</html>