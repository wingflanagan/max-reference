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
		if (emptyvalidation(txtConsentDate,"The Consent Date is empty")==false) {txtConsentDate.focus(); return false;};
		if (txtConsented.checkedindex == 1) {alert('The patient did NOT consent');txtConsented.focus(); return false;};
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
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim onlyNumber
					Dim strSQL3
					Dim strSQL4
					Dim strSQL5
					Dim objCmd5
					Dim objParm
					Dim objParm1
					Dim oRS1
					Dim objParm2
					Dim objParm4
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim MAXPatientNIDANumber
					Dim MAXSpecimenNumber
					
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
					<hr color="#191995">
				<%'Verify user access rights	
					Dim NIDARS
					Dim NIDAAccess
					Set NIDARS=Server.CreateObject("ADODB.recordset")
					Set NIDARS = oConn.Execute("SELECT * FROM ResearchAccess WHERE UserLogin = '" &Session("user_id")& "'")	
					
					If NIDARS.EOF then
					NIDAAccess=False
					Else
					NIDAAccess= NIDARS("NIDAFullAccess")	
					End IF

					NIDARS.Close
					Set NIDARS=Nothing	

			If NIDAAccess then


' *******************************************************************************************************
' * Step1: Display the NIDA data for authorized users
' *******************************************************************************************************
			
' *******************************************************************************************************
' * Step1-1: No record for NIDA project in Table ResearchConsent for the patient
' *******************************************************************************************************


				If Request.Form("Action") = "Add" Then

					adCmdText = 1
					'Start building the SQL string
					strInsert = "Insert into ResearchConsent (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

					strInsert = strInsert & ", ConsentDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtConsentDate"))&"' "
					
					If len(Request.Form("txtEnrollDate"))>0 then
					strInsert = strInsert & ", EnrollDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtEnrollDate"))&"' "
					End If

					strInsert = strInsert & ", Project"
					strValues = strValues &", 'NIDA' "

					strInsert = strInsert & ", Question1"
					strValues = strValues &", '" & Cstr(Request.Form("txtQuestion1"))&"' "

					strInsert = strInsert & ", Question2"
					strValues = strValues &", '" & Cstr(Request.Form("txtQuestion2"))&"' "

					strInsert = strInsert & ", Question3"
					strValues = strValues &", '" & Cstr(Request.Form("txtQuestion3"))&"' "

					strInsert = strInsert & ", Question4"
					strValues = strValues &", '" & Cstr(Request.Form("txtQuestion4"))&"' "

					strInsert = strInsert & ", Q5STD"
					strValues = strValues &", '" & Cstr(Request.Form("txtQ5STD"))&"' "

					strInsert = strInsert & ", Q5HIV"
					strValues = strValues &", '" & Cstr(Request.Form("txtQ5HIV"))&"' "
					
					strInsert = strInsert & ", Q5Psych"
					strValues = strValues &", '" & Cstr(Request.Form("txtQ5Psych"))&"' "
					
					strInsert = strInsert & ", Q5Drug"
					strValues = strValues &", '" & Cstr(Request.Form("txtQ5Drug"))&"' "
					

					strInsert = strInsert & ", Consented"
					strValues = strValues &", '" & Cstr(Request.Form("txtConsented"))&"' "

					strInsert = strInsert & ", ReferralID"
					strValues = strValues &", '" & Cstr(Request.Form("txtRefID"))&"' "

					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtComment"))&"' "

					strInsert = strInsert & ", Created"
					strValues = strValues &", '" &  Cstr(Date) &"' "
		
					strInsert = strInsert & ", Creator"
					strValues = strValues &", '" &Session("user_id")& "' "

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					Dim maxnumID
					'Get autonumber field value of record just inserted
					strSQL="SELECT Max(ConsentID) AS maxnum FROM ResearchConsent"
					Set objRS1 = oConn.Execute(strSQL)
					maxnumID = objRS1("maxnum").Value

					'Close and dereference database objects
					Set objCmd = Nothing
					objRS1.Close
					Set objRS1=Nothing

					If Len(Request.Form("txtNewSpecimenType"))>0 then

						'Start building the SQL string
						strInsert = "Insert into NIDA (ConsentID"
						strValues = "Values (" &maxnumID& " "

						strInsert = strInsert & ", SpecimenNumber"
						If Len(Request.Form("txtKnownSpecimenNumber"))=10 then
						strValues = strValues &", '" & Cstr(Request.Form("txtKnownSpecimenNumber"))&"' "
						Else
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSpecimenNumber"))&"' "
						End If
		
						strInsert = strInsert & ", PatientNIDANumber"
						If Len(Request.Form("txtKnownSpecimenNumber"))=10 then
						strValues = strValues &", '" & Cstr(Mid(Request.Form("txtKnownSpecimenNumber"),4,4))&"' "
						Else
						strValues = strValues &", '" & Cstr(Request.Form("txtNewPatientNIDANumber"))&"' "
						End If

						strInsert = strInsert & ", SpecimenType"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSpecimenType"))&"' "

						If Len(Request.Form("txtNewCollectDate"))>0 Then
						strInsert = strInsert & ", CollectDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewCollectDate"))&"' "
						End If
						
						strInsert = strInsert & ", ReasonSpecimen"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewReasonSpecimen"))&"' "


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
				End IF		

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")
					
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qNIDAConsent"
					objCmd3.CommandType = adCmdStoredProc
					
					objParm.Name = "IDPatient"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = objRS2("PatientID")
				
					objCmd3.Parameters.Append objParm
										
					Set objRS = objCmd3.Execute
					
					If objRS.EOF then%>	
					
					<form onsubmit="return formvalidation(this)" action="NIDA.asp?ID=<%=objRS2("PatientID")%>" method=post name=frmDisplay>
						<input type="hidden" name="Action" value="Add">	
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td width="12%"><font face="Arial Black">Consent</font></td>
								<td width="38%" bgcolor="#dbdbdb">1. Enter info into computer database?</td>
								<td width="50%"><input type=radio name=txtQuestion1 value=1 >Yes
										<input type=radio checked name=txtQuestion1 value=0 >No</td>
						</tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">2. Share info with other researchers?</td>
								<td><input type=radio name=txtQuestion2 value=1 >Yes
									<input type=radio checked name=txtQuestion2 value=0 >No</td> </tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">3. Contact me if info discovered affecting my health?</td>
								<td><input type=radio name=txtQuestion3 value=1 >Yes
									<input type=radio checked name=txtQuestion3 value=0 >No</td> </tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">4. Re-contact me about further research projects?</td>
								<td><input type=radio name=txtQuestion4 value=1 >Yes
									<input type=radio checked name=txtQuestion4 value=0 >No</td> </tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">5. The patient does NOT give permission to release the specific information listed here:</td>
								<td><input type=checkbox name="txtQ5STD" value=1 >Sexually transmitted disease
								<br><input type=checkbox name="txtQ5HIV" value=1 ID="Checkbox1">AIDS or HIV
								<br><input type=checkbox name="txtQ5Psych" value=1 ID="Checkbox2">Behavioral or mental health/illness, including psychotherapy notes
								<br><input type=checkbox name="txtQ5Drug" value=1 ID="Checkbox3">Drug or alcohol, diagnosis, or treatment</td> </tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">Is Patient consented? <font color="Red">*</font></td>
								<td><input type=radio name=txtConsented value=1 >Yes
									<input type=radio checked name=txtConsented value=0 >No
									Date of Consent<font color="Red">*</font>: <input type=text name=txtConsentDate onBlur="validate_date(this,'Consent Date')" maxlength=10 size=10></td> 

						</tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">Enrollment Date:</td>
								<td><input type=text name=txtEnrollDate onBlur="validate_date(this,'Consent Date')" maxlength=10 size=10></td> 

						</tr>

						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Provide NIDA Referral info from</td>
							<td><%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &objRS2("PatientID")&" ORDER BY ReferralDate", Oconn, 1, 3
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
						</tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb" colspan="2">Comment:
								<input type=text name="txtComment"  size=70></td> 

						</tr>

						</table>
					<%strSQL= "SELECT MAX(PatientNIDANumber)AS maxnum from NIDA"
					SET objRSMAX = Oconn.Execute(strSQL)
					If Len(objRSMAX("maxnum"))>0 then
					onlyNumber=1+objRSMAX("maxnum").value
						if len(onlyNumber)=1 then
						MAXPatientNIDANumber = Cstr("000"&onlyNumber)
						elseif len(onlyNumber)=2 then
						MAXPatientNIDANumber = Cstr("00"&onlyNumber)
						elseif len(onlyNumber)=3 then
						MAXPatientNIDANumber = Cstr("0"&onlyNumber)
						elseif len(onlyNumber)=4 then
						MAXPatientNIDANumber = onlyNumber
						End If
					Else
					MAXPatientNIDANumber="0001"
					onlyNumber=1
					
					End IF
					objRSMAX.close
					Set objRSMAX=Nothing%>
					<hr>	
					<font face="Arial Black">Specimen collected</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td bgcolor="#dbdbdb" width="18%" align="center">Specimen# <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="18%" align="center">Type <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="15%" align="center">Date collected</td>
								<td bgcolor="#dbdbdb" width="15%" align="center">Reason of Specimen</td>
							</tr>
							<tr><td>10-<%=MAXPatientNIDANumber%>-01<input type=hidden name="txtNewSpecimenNumber" value="10-<%=MAXPatientNIDANumber%>-01">
								<input type=hidden name="txtNewPatientNIDANumber" value="<%=onlyNumber%>"> or <input type=text name="txtKnownSpecimenNumber" value=10- maxlength=10 size=10></td>
								<td align="center"><Select name="txtNewSpecimenType">
											<Option>
											<Option>Blood Cells
											<Option>Explant
											<Option>Liver Biopsy
											<Option>Plasma
											<Option>Serum
											<Option>Urine
											<Option>Pending
										</Select>
								<td align="center"><input type=text name=txtNewCollectDate onBlur="validate_date(this,'Collect Date')" maxlength=10 size=10 ></td>
								<td align="center"><Select name="txtNewReasonSpecimen">
											<Option>
											<Option>Protocol
											<Option>Abnormal LFTs
											<Option>Abnormal Test
											<Option>Follow-up Rejection
											</Select></td>
							</tr>
					</table>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
							</form></td>
						

							
						</tr>
					</table>

					<%Else
' *******************************************************************************************************
' * Step1-2: A record is found for NIDA project in Table ResearchConsent for the patient
' *******************************************************************************************************

				If Request.Form("Action") = "Update" Then

					

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE ResearchConsent SET "

					'Add the value to the SQL string
					strSQL = strSQL & "ConsentDate = '" &Cstr(Request.Form("txtConsentDate")) & "'"
					If Len(Request.Form("txtEnrollDate"))>0 then
					strSQL = strSQL & ", EnrollDate = '" &Cstr(Request.Form("txtEnrollDate")) & "'"
					else
					strSQL = strSQL & ", EnrollDate = Null"
					End If
					strSQL = strSQL & ", Consented = '" &Cstr(Request.Form("txtConsented")) & "'"
					strSQL = strSQL & ", Question1 = '" &Cstr(Request.Form("txtQuestion1")) & "'"
					strSQL = strSQL & ", Question2 = '"& Cstr(Request.Form("txtQuestion2")) & "'"
					strSQL = strSQL & ", Question3 = '"& Cstr(Request.Form("txtQuestion3")) & "'"
					strSQL = strSQL & ", Question4 = '"& Cstr(Request.Form("txtQuestion4")) & "'"
					strSQL = strSQL & ", Q5STD = '"& Cstr(Request.Form("txtQ5STD")) & "'"
					strSQL = strSQL & ", Q5HIV = '"& Cstr(Request.Form("txtQ5HIV")) & "'"
					strSQL = strSQL & ", Q5Psych = '"& Cstr(Request.Form("txtQ5Psych")) & "'"
					strSQL = strSQL & ", Q5Drug = '"& Cstr(Request.Form("txtQ5Drug")) & "'"
					strSQL = strSQL & ", Comment = '"& Cstr(Request.Form("txtComment")) & "'"
					strSQL = strSQL & ", ReferralID = '"& Cstr(Request.Form("txtRefID")) & "'"
					
					'Set the Where clause
					strSQL = strSQL & " Where (ConsentID =" & objRS("ConsentID")&" ) "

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

					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from NIDA Where ConsentID =" & objRS("ConsentID")&" ", oConn,1,3

					Do While not objRS1.EOF

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE NIDA SET "

						'Add the value to the SQL string
						'strSQL = strSQL & " SpecimenNumber = '"& Cstr(Request.Form("txtSpecimenNumber"&objRS1("SpecimenID")))&"'"

						If Len(Request.Form("txtCollectDate"&objRS1("SpecimenID")))=0 Then
							strSQL = strSQL & " CollectDate = Null"
						Else
							strSQL = strSQL & " CollectDate = '"& Cstr(Request.Form("txtCollectDate"&objRS1("SpecimenID")))&"'"
						End If

						strSQL = strSQL & ", SpecimenType = '"& Cstr(Request.Form("txtSpecimenType"&objRS1("SpecimenID")))&"'"
						strSQL = strSQL & ", ReasonSpecimen = '"& Cstr(Request.Form("txtReasonSpecimen"&objRS1("SpecimenID")))&"'"
						

						'Set the Where clause
						strSQL = strSQL & " Where (SpecimenID =" & objRS1("SpecimenID")&") "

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


						Set objRS3 = Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select * from NIDASent Where SpecimenID =" & objRS1("SpecimenID")&" ", oConn,1,3

							Do While not objRS3.EOF

							'Start building the SQL string to update insurance table
							strSQL = "UPDATE NIDASent SET "

							'Add the value to the SQL string
							strSQL = strSQL & " Storage = '"& Cstr(Request.Form("txtStorage"&objRS3("SpecimenSentID")))&"'"

							If Len(Request.Form("txtSentDate"&objRS3("SpecimenSentID")))=0 Then
							strSQL = strSQL & ", SentDate = Null"
							Else
							strSQL = strSQL & ", SentDate = '"& Cstr(Request.Form("txtSentDate"&objRS3("SpecimenSentID")))&"'"
							End If

							strSQL = strSQL & ", RoomNumber = '"& Cstr(Request.Form("txtRoomNumber"&objRS3("SpecimenSentID")))&"'"
							strSQL = strSQL & ", SentTo = '"& Cstr(Request.Form("txtSentTo"&objRS3("SpecimenSentID")))&"'"
							strSQL = strSQL & ", SentToWhom = '"& Cstr(Request.Form("txtSentToWhom"&objRS3("SpecimenSentID")))&"'"
							strSQL = strSQL & ", ShelfNumber = '"& Cstr(Request.Form("txtShelfNumber"&objRS3("SpecimenSentID")))&"'"
							strSQL = strSQL & ", TrayNumber = '"& Cstr(Request.Form("txtTrayNumber"&objRS3("SpecimenSentID")))&"'"
							strSQL = strSQL & ", BoxNumber = '"& Cstr(Request.Form("txtBoxNumber"&objRS3("SpecimenSentID")))&"'"
							strSQL = strSQL & ", SpaceNumber = '"& Cstr(Request.Form("txtSpaceNumber"&objRS3("SpecimenSentID")))&"'"
							
							'Set the Where clause
							strSQL = strSQL & " Where (SpecimenSentID =" & objRS3("SpecimenSentID")&") "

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
							objRS3.MoveNext
							Loop

						objRS3.Close
						Set objRS3 = Nothing

						If Len(Request.Form("txtNewStorage"&objRS1("SpecimenID")))>0 Then
						

						adCmdText = 1
						
						'Start building the SQL string
						strInsert = "Insert into NIDASent (SpecimenID"
						strValues = "Values (" &CStr(ObjRS1("SpecimenID")) & " "

						strInsert = strInsert & ", Storage"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewStorage"&objRS1("SpecimenID")))&"' "

						strInsert = strInsert & ", RoomNumber"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewRoomNumber"&objRS1("SpecimenID")))&"' "

						If Len(Request.Form("txtNewSentDate"&objRS1("SpecimenID")))>0 Then
						strInsert = strInsert & ", SentDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSentDate"&objRS1("SpecimenID")))&"' "
						End If
						
						strInsert = strInsert & ", SentTo"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSentTo"&objRS1("SpecimenID")))&"' "

						strInsert = strInsert & ", SentToWhom"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSentToWhom"&objRS1("SpecimenID")))&"' "

						strInsert = strInsert & ", ShelfNumber"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewShelfNumber"&objRS1("SpecimenID")))&"' "

						strInsert = strInsert & ", TrayNumber"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTrayNumber"&objRS1("SpecimenID")))&"' "

						strInsert = strInsert & ", BoxNumber"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewBoxNumber"&objRS1("SpecimenID")))&"' "

						strInsert = strInsert & ", SpaceNumber"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSpaceNumber"&objRS1("SpecimenID")))&"' "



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

					objRS1.MoveNext
					Loop

					objRS1.Close
					Set objRS1 = Nothing

					If Len(Request.Form("txtNewSpecimenType"))>0 Then
						adCmdText = 1
						
						'Start building the SQL string
						strInsert = "Insert into NIDA (ConsentID"
						strValues = "Values (" &CStr(ObjRS("ConsentID")) & " "

						strInsert = strInsert & ", SpecimenNumber"
						If Len(Request.Form("txtKnownSpecimenNumber"))=10 then
						strValues = strValues &", '" & Cstr(Request.Form("txtKnownSpecimenNumber"))&"' "
						Else
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSpecimenNumber"))&"' "
						End If


						strInsert = strInsert & ", PatientNIDANumber"
						If Len(Request.Form("txtKnownSpecimenNumber"))=10 then
						strValues = strValues &", '" & Cstr(Mid(Request.Form("txtKnownSpecimenNumber"),4,4))&"' "
						Else
						strValues = strValues &", '" & Cstr(Request.Form("txtNewPatientNIDANumber"))&"' "
						End If

						strInsert = strInsert & ", SpecimenType"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSpecimenType"))&"' "

						If Len(Request.Form("txtNewCollectDate"))>0 Then
						strInsert = strInsert & ", CollectDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewCollectDate"))&"' "
						End If

						strInsert = strInsert & ", ReasonSpecimen"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewReasonSpecimen"))&"' "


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
				
					
								
					objRS.requery
		End If
%>
					<form onsubmit="return formvalidation(this)" action="NIDA.asp?ID=<%=objRS2("PatientID")%>" method=post name=frmDisplay>
						<input type="hidden" name="Action" value="Update">	
					

					
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td width="12%"><font face="Arial Black">Consent</font></td>
								<td width="38%" bgcolor="#dbdbdb">1. Enter info into computer database?</td>
								<td width="50%"><input type=radio name=txtQuestion1 value=1 <% If objRS("Question1")="True" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtQuestion1 value=0 <% If objRS("Question1")="False" Then Response.Write "CHECKED"%>> No</td>
						</tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">2. Share info with other researchers?</td>
								<td><input type=radio name=txtQuestion2 value=1 <% If objRS("Question2")="True" Then Response.Write "CHECKED"%>> Yes
									<input type=radio name=txtQuestion2 value=0 <% If objRS("Question2")="False" Then Response.Write "CHECKED"%>> No</td> </tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">3. Contact me if info discovered affecting my health?</td>
								<td><input type=radio name=txtQuestion3 value=1 <% If objRS("Question3")="True" Then Response.Write "CHECKED"%>> Yes
									<input type=radio name=txtQuestion3 value=0 <% If objRS("Question3")="False" Then Response.Write "CHECKED"%>> No</td> </tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">4. Re-contact me about further research projects?</td>
								<td><input type=radio name=txtQuestion4 value=1 <% If objRS("Question4")="True" Then Response.Write "CHECKED"%>> Yes
									<input type=radio name=txtQuestion4 value=0 <% If objRS("Question4")="False" Then Response.Write "CHECKED"%>> No</td> </tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">5. The patient does NOT give permission to release the specific information listed here:</td>
								<td><input type=checkbox name="txtQ5STD" value=1 <%if objRS("Q5STD") then Response.Write "CHECKED"%>>Sexually transmitted disease
								<br><input type=checkbox name="txtQ5HIV" value=1 <%if objRS("Q5HIV") then Response.Write "CHECKED"%>>AIDS or HIV
								<br><input type=checkbox name="txtQ5Psych" value=1 <%if objRS("Q5Psych") then Response.Write "CHECKED"%>>Behavioral or mental health/illness, including psychotherapy notes
								<br><input type=checkbox name="txtQ5Drug" value=1 <%if objRS("Q5Drug") then Response.Write "CHECKED"%>>Drug or alcohol, diagnosis, or treatment</td> </tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">Is Patient consented? <font color="Red">*</font></td>
								<td><input type=radio name=txtConsented value=1 <% If objRS("Consented")="True" Then Response.Write "CHECKED"%>> Yes
									<input type=radio name=txtConsented value=0 <% If objRS("Consented")="False" Then Response.Write "CHECKED"%>> No
									Date of Consent<font color="Red">*</font>: <input type=text name=txtConsentDate onBlur="validate_date(this,'Consent Date')" maxlength=10 size=10 value=<%=objRS("ConsentDate")%>></td> 

						</tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb" >Enrollment Date:</td>
								<td><input type=text name=txtEnrollDate onBlur="validate_date(this,'Consent Date')" maxlength=10 size=10 value=<%=objRS("EnrollDate")%>></td> 

						</tr>

						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Provide NIDA Referral info from</td>
							<td><%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &objRS2("PatientID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" <% If objRS("ReferralID")=objRS4("ReferralID") Then Response.Write "Selected"%>>
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb" colspan="2" >Comment:
								<input type=text name=txtComment size=70 value="<%=objRS("Comment")%>"></td> 

						</tr>


						</table>
					
					<hr>	
					
					<%
					strSQL4 = "Select * from NIDA Where ConsentID =" & objRS("ConsentID") &" order by PatientNIDANumber desc, CollectDate Desc"
					Set objRS4 = Server.CreateObject("ADODB.Recordset")
					objRS4.Open strSQL4, Oconn, 1, 3

					%>

					<%if objRS4.EOF then

						strSQL= "SELECT MAX(PatientNIDANumber)AS maxnum from NIDA"
						SET objRSMAX = Oconn.Execute(strSQL)
						If Len(objRSMAX("maxnum"))>0 then
						
							onlyNumber=1+objRSMAX("maxnum").value
							if len(onlyNumber)=1 then
							MAXPatientNIDANumber = Cstr("000"&onlyNumber)
							elseif len(onlyNumber)=2 then
							MAXPatientNIDANumber = Cstr("00"&onlyNumber)
							elseif len(onlyNumber)=3 then
							MAXPatientNIDANumber = Cstr("0"&onlyNumber)
							elseif len(onlyNumber)=4 then
							MAXPatientNIDANumber = onlyNumber
							End If
						Else
						onlyNumber=1
						MAXPatientNIDANumber="0001"
						
						End IF
						objRSMAX.close
						Set objRSMAX=Nothing
					Else
						onlyNumber=0
						strSQL= "SELECT Max(Right(SpecimenNumber,2)) AS maxnum from NIDA Where ConsentID =" & objRS("ConsentID") &" and PatientNIDANumber=" & objRS4("PatientNIDANumber") &" "
						SET objRSMAX = Oconn.Execute(strSQL)
						MAXSpecimenNumber=objRSMAX("maxnum").value
						onlyNumber=1+MAXSpecimenNumber
						If onlyNumber<10 then
							MAXSpecimenNumber = Left(objRS4("SpecimenNumber"),8)&"0"&onlyNumber
						Else	
							MAXSpecimenNumber = Left(objRS4("SpecimenNumber"),8)&onlyNumber
						End If
													
						objRSMAX.close
						Set objRSMAX=Nothing

					End IF%>

					<font face="Arial Black">Specimen collected</font>
					<br><input type=submit name=btnSubmit value="Save">
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td bgcolor="#dbdbdb" width="18%" align="center">Specimen# <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="18%" align="center">Type <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="15%" align="center">Date collected</td>
								<td bgcolor="#dbdbdb" width="30%" align="center">Reason of Specimen</td>
								<td width="15%"></td>
								<td width="35%"></td>
							</tr>
							<%If onlyNumber<10000 then%>
							<tr>
								<%if objRS4.EOF then%>
								<td>10-<%=MAXPatientNIDANumber%>-01<input type=hidden name="txtNewSpecimenNumber" value="10-<%=MAXPatientNIDANumber%>-01">
								<input type=hidden name="txtNewPatientNIDANumber" value="<%=onlyNumber%>"> or <input type=text name="txtKnownSpecimenNumber" value=10- maxlength=10 size=10></td>
								<%Else%>
								<td><%=MAXSpecimenNumber%><input type=hidden name="txtNewSpecimenNumber" value="<%=MAXSpecimenNumber %>">
								<input type=hidden name="txtNewPatientNIDANumber" value="<%=objRS4("PatientNIDANumber")%>"> or <input type=text name="txtKnownSpecimenNumber" value=10- maxlength=10 size=10></td>
								<%end If%>

								<td align="center"><Select name="txtNewSpecimenType">
											<Option>
											<Option>Blood Cells
											<Option>Explant
											<Option>Liver Biopsy
											<Option>Plasma
											<Option>Serum
											<Option>Urine
											<Option>Pending
										</Select></td>
								<td align="center"><input type=text name="txtNewCollectDate" onBlur="validate_date(this,'Collect Date')" maxlength=10 size=10 ></td>
								<td align="center"><Select name="txtNewReasonSpecimen">
											<Option>
											<Option>Protocol
											<Option>Abnormal LFTs
											<Option>Abnormal Test
											<Option>Follow-up Rejection
											</Select></td>
								<td></td>
								<td></td>	
							</tr>
							<%End If%>
							<%Do While not objRS4.EOF%>
							<tr>
								<td align="center"><%=objRS4("SpecimenNumber")%></td>
								<td align="center"><Select name="txtSpecimenType<%=objRS4("SpecimenID")%>" >
											<Option <% If objRS4("SpecimenType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("SpecimenType")="Blood Cells" Then Response.Write "Selected"%>>Blood Cells
											<Option <% If objRS4("SpecimenType")="Explant" Then Response.Write "Selected"%>>Explant
											<Option <% If objRS4("SpecimenType")="Liver Biopsy" Then Response.Write "Selected"%>>Liver Biopsy
											<Option <% If objRS4("SpecimenType")="Plasma" Then Response.Write "Selected"%>>Plasma
											<Option <% If objRS4("SpecimenType")="Serum" Then Response.Write "Selected"%>>Serum
											<Option <% If objRS4("SpecimenType")="Urine" Then Response.Write "Selected"%>>Urine
											<Option <% If objRS4("SpecimenType")="Pending" Then Response.Write "Selected"%>>Pending
											</Select></td>
								<td align="center"><input type=text name="txtCollectDate<%=objRS4("SpecimenID")%>" size=10 onBlur="validate_date(this,'Collect Date')" maxlength=10 value="<%=objRS4("CollectDate")%>"></td>
								<td align="center"><Select name="txtReasonSpecimen<%=objRS4("SpecimenID")%>" >
											<Option <% If objRS4("ReasonSpecimen")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("ReasonSpecimen")="Protocol" Then Response.Write "Selected"%>>Protocol
											<Option <% If objRS4("ReasonSpecimen")="Abnormal LFTs" Then Response.Write "Selected"%>>Abnormal LFTs
											<Option <% If objRS4("ReasonSpecimen")="Abnormal Test" Then Response.Write "Selected"%>>Abnormal Test
											<Option <% If objRS4("ReasonSpecimen")="Follow-up Rejection" Then Response.Write "Selected"%>>Follow-up Rejection
											</Select></td>
								<td></td>
								<td></td>
							</tr>

							<%
							strSQL3 = "Select * from NIDASent Where SpecimenID =" & objRS4("SpecimenID") &" order by SentDate Desc"
							Set objRS3 = Server.CreateObject("ADODB.Recordset")
							objRS3.Open strSQL3, Oconn, 1, 3%>
							<tr><td align="center"></td>
								<td bgcolor="#dbdbdb"  align="center">Stored in<font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" colspan="2" align="center">Location</td>
								<td bgcolor="#dbdbdb"  align="center">Date Sent</td>
								<td bgcolor="#dbdbdb" align="center">Sent To</td>
								
							</tr>
							<tr><td></td>
								<td><select name="txtNewStorage<%=objRS4("SpecimenID")%>">
											<Option>
											<Option>FF
											<Option>OCT
											<Option>RL
											<Option>Frozen
										</Select></td>
								<td colspan="2">Room<select name="txtNewRoomNumber<%=objRS4("SpecimenID")%>" >
											<Option>
											<Option>BB402
											<Option>RR101
									</Select>Shelf<input type=text name="txtNewShelfNumber<%=objRS4("SpecimenID")%>" maxlength=4 size=1>
									Tray<input type=text name="txtNewTrayNumber<%=objRS4("SpecimenID")%>" maxlength=4 size=1>Box<input type=text name="txtNewBoxNumber<%=objRS4("SpecimenID")%>" maxlength=4 size=1>Space<input type=text name="txtNewSpaceNumber<%=objRS4("SpecimenID")%>" maxlength=4 size=1></td>
							<%If objRS("Question2")=0 then%>	
							<td colspan="2">UNABLE TO SEND TISSUE</td>
							<%Else%>
								<td align="center"><input type=text name="txtNewSentDate<%=objRS4("SpecimenID")%>" onBlur="validate_date(this,'Sent Date')" maxlength=10 size=10 ></td>
								<td><select name="txtNewSentTo<%=objRS4("SpecimenID")%>" >
											<Option>
											<Option>Brentnall

											<Option>NIDA
											<Option>Thummel
											<Option>Other
										</Select><input type=text name="txtNewSentToWhom<%=objRS4("SpecimenID")%>" maxlength=50 size=20 ></td>
							<%End If%>
							</tr>

							<%Do While not objRS3.EOF%>
							<tr><td></td>
								<td><select name="txtStorage<%=objRS3("SpecimenSentID")%>">
											<Option <% If objRS3("Storage")="" Then Response.Write "Selected"%>>
											<Option <% If objRS3("Storage")="FF" Then Response.Write "Selected"%>>FF
											<Option <% If objRS3("Storage")="OCT" Then Response.Write "Selected"%>>OCT
											<Option <% If objRS3("Storage")="RL" Then Response.Write "Selected"%>>RL
											<Option <% If objRS3("Storage")="Frozen" Then Response.Write "Selected"%>>Frozen
											</Select></td>
								<td colspan="2" >Room<select name="txtRoomNumber<%=objRS3("SpecimenSentID")%>" >
											<Option <% If objRS3("RoomNumber")="" Then Response.Write "Selected"%>>
											<Option <% If objRS3("RoomNumber")="BB402" Then Response.Write "Selected"%>>BB402
											<Option <% If objRS3("RoomNumber")="RR101" Then Response.Write "Selected"%>>RR101
											</Select> Shelf<input type=text name="txtShelfNumber<%=objRS3("SpecimenSentID")%>" maxlength=4 size=1 value="<%=objRS3("ShelfNumber")%>">
									Tray<input type=text name="txtTrayNumber<%=objRS3("SpecimenSentID")%>" maxlength=4 size=1 value="<%=objRS3("TrayNumber")%>">Box<input type=text name="txtBoxNumber<%=objRS3("SpecimenSentID")%>" maxlength=4 size=1 value="<%=objRS3("BoxNumber")%>">Space<input type=text name="txtSpaceNumber<%=objRS3("SpecimenSentID")%>" maxlength=4 size=1 value="<%=objRS3("SpaceNumber")%>"></td>
								<%If objRS("Question2")=0 then%>	
								<td colspan="2">UNABLE TO SEND TISSUE</td>
								<%Else%>
								<td align="center"><input type=text name="txtSentDate<%=objRS3("SpecimenSentID")%>"  onBlur="validate_date(this,'Sent Date')" maxlength=10 size=10 value="<%=objRS3("SentDate")%>" ></td>
								<td  ><select name="txtSentTo<%=objRS3("SpecimenSentID")%>" >
											<Option <% If objRS3("SentTo")="" Then Response.Write "Selected"%>>
											<Option <% If objRS3("SentTo")="Brentnall" Then Response.Write "Selected"%>>Brentnall
											<Option <% If objRS3("SentTo")="NIDA" Then Response.Write "Selected"%>>NIDA
											<Option <% If objRS3("SentTo")="Thummel" Then Response.Write "Selected"%>>Thummel
											<Option <% If objRS3("SentTo")="Other" Then Response.Write "Selected"%>>Other
											</Select><input type=text name="txtSentToWhom<%=objRS3("SpecimenSentID")%>" maxlength=50 size=20 value="<%=objRS3("SentToWhom")%>"></td>
								<%End If%>
							</tr>

							<%objRS3.MoveNext
							Loop

							objRS3.Close
							Set objRS3 = Nothing%>


							<%objRS4.MoveNext
							Loop%>
						</table>
						<%objRS4.Close
						Set objRS4 = Nothing
						
						%>

					<hr>
				<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
							</form></td>
						
						</tr>
					</table>
					
				<%End IF%>

					
					
						
				<%

					'Close and dereference database objects
										
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing	
					Set objCmd3 = Nothing	



				
			Else

' *******************************************************************************************************
' * Step2: Display the  message for unauthorized users 
' *******************************************************************************************************
					%>

					<Font color="red">You don't have IRB approval for the Tissue Repository for the Study of Liver Disease project. 
					<br>Contact the project director for authorization.</font>

			<%End IF%>

		
			
		
		<%objRS2.Close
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

