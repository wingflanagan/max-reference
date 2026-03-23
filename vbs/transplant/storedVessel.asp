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
		if (emptyvalidation(txtExtraVesselUsed,"The Question on Extra Donor Vessels Used is not answered")==false) {txtExtraVesselUsed.focus(); return false;};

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
					Dim objRS5
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim oConn
					Dim ColdMinutes
					Dim ColdHours
					Dim ColdRealMinutes
					Dim TotalMinutes
					Dim TotalHours
					Dim TotalRealMinutes
					Dim idonor
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim strSQL3
					Dim strSQL4
					Dim strSQL5
					Dim objParm
					Dim objParm1
					Dim myMail
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim conn_mind
					Dim MindRS
					Dim adVarChar
					Dim adDate

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfoReferral"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDReferral"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("Referral")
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
					<hr>
				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					FullAccess= False
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Attendings WHERE UserLogin = '" &Session("user_id")& "' and Surgeon = 1 and Inactive = 0")

                    If not UserRS.EOF then
                    FullAccess= True
                    End if
					UserRS.Close
					Set UserRS=Nothing


				Set objRS = Server.CreateObject("ADODB.Recordset")
				strSQL = "Select LastChange,KidneyType, PancreasType, LiverType,IntestineType, TxDate, ExtraVesselUsed, Surgeon1ID  from Transplants where (TxID =" & Request.QueryString("Tx")&") "
				'Open the recordset getting the details
				objRS.Open strSQL, Oconn, 1, 3


			If Request.Form("Action") = "Update" Then



					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Transplants SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", ExtraVesselUsed = '"& Cstr(Request.Form("txtExtraVesselUsed")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (TxID =" & Request.QueryString("Tx")&") "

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

					objRS.Requery






				If Request.Form("btnSubmitEmail") = "Save and Email" Then

					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from VesselStorage Where UsedByTxID is Null and DiscardDate is Null", oConn,1,3

					Do While not objRS1.EOF
						If Len(Request.Form("txtUsedDate"&objRS1("VesselID")))>0  Then
							'Start building the SQL string to update insurance table
							strSQL = "UPDATE VesselStorage SET "

							'Add the value to the SQL string
							strSQL = strSQL & " UsedDate = '"& Cstr(Request.Form("txtUsedDate"&objRS1("VesselID")))&"'"
							strSQL = strSQL & ", UsedByTxID = "& Cint(Request.QueryString("Tx"))



							'Set the Where clause
							strSQL = strSQL & " Where (VesselID =" & objRS1("VesselID")&") "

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





							'Dim myMail
							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Notification of Donor Vessels Used"
							myMail.From=Session("user_id")&"@u.washington.edu"
							myMail.Cc=Session("user_id")&"@u.washington.edu"

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update

							strSQL4 = "Select * from VesselStorage Where (VesselID =" & objRS1("VesselID")&") "
							Set objRS4 = Server.CreateObject("ADODB.Recordset")
							objRS4.Open strSQL4, Oconn, 1, 3

							Dim UsingProgram
							If Len(objRS("KidneyType"))>0  And Len(objRS("PancreasType"))>0 Then
							UsingProgram= "Kidney/Pancreas"
							ElseIf Len(objRS("KidneyType"))>0 Then
							UsingProgram= "Kidney"
							ElseIf Len(objRS("PancreasType"))>0 Then
							UsingProgram= "Pancreas"
							Elseif Len(objRS("LiverType"))>0 then
							UsingProgram= "Liver"
							Else
							UsingProgram= "Intestine"
							End IF

							Dim CMV
							Dim EBV
							Dim HCV
							Dim HBcAb
							Dim HBsAg
							Dim HBsAb
							Set objRS3 = Server.CreateObject("ADODB.Recordset")
								If objRS4("OrganDonated")="Liver" then
								strSQL3 = "Select * from TxLClinical Where LCadaverUNOSID ='" & objRS4("UNOSID")&"' "
								objRS3.Open strSQL3, Oconn, 1, 3
								If not objRS3.EOF then
								If Len(objRS3("LCMV"))>0 then CMV="CMV "&objRS3("LCMV")&", "
								If Len(objRS3("LEBV"))>0 then EBV="EBV "&objRS3("LEBV")&", "
								If Len(objRS3("LHCV"))>0 then HCV="HCV "&objRS3("LHCV")&", "
								If Len(objRS3("LHBcAbV"))>0 then HBcAb="HBcAb "&objRS3("LHBcAbV")&", "
								If Len(objRS3("LHBsAgV"))>0 then HBsAg="HBsAg "&objRS3("LHBsAgV")&", "
								If Len(objRS3("LHBsAbV"))>0 then HBsAb="HBsAb "&objRS3("LHBsAbV")&", "
								End If

								ElseIf objRS4("OrganDonated")="Intestine" then
								strSQL3 = "Select * from TxIClinical Where ICadaverUNOSID ='" & objRS4("UNOSID")&"' "
								objRS3.Open strSQL3, Oconn, 1, 3
								If not objRS3.EOF then
								If Len(objRS3("ICMV"))>0 then CMV="CMV "&objRS3("ICMV")&", "
								If Len(objRS3("IEBV"))>0 then EBV="EBV "&objRS3("IEBV")&", "
								If Len(objRS3("IHCV"))>0 then HCV="HCV "&objRS3("IHCV")&", "
								If Len(objRS3("IHBcAbV"))>0 then HBcAb="HBcAb "&objRS3("IHBcAbV")&", "
								If Len(objRS3("IHBsAgV"))>0 then HBsAg="HBsAg "&objRS3("IHBsAgV")&", "
								If Len(objRS3("IHBsAbV"))>0 then HBsAb="HBsAb "&objRS3("IHBsAbV")&", "
								End If

								ElseIf objRS4("OrganDonated")="Pancreas" then
								strSQL3 = "Select * from TxPClinical Where PCadaverUNOSID ='" & objRS4("UNOSID")&"' "
								objRS3.Open strSQL3, Oconn, 1, 3
								If not objRS3.EOF then
								If Len(objRS3("PCMV"))>0 then CMV="CMV "&objRS3("PCMV")&", "
								If Len(objRS3("PEBV"))>0 then EBV="EBV "&objRS3("PEBV")&", "
								If Len(objRS3("PHCV"))>0 then HCV="HCV "&objRS3("PHCV")&", "
								If Len(objRS3("PHBcAbV"))>0 then HBcAb="HBcAb "&objRS3("PHBcAbV")&", "
								If Len(objRS3("PHBsAgV"))>0 then HBsAg="HBsAg "&objRS3("PHBsAgV")&", "
								If Len(objRS3("PHBsAbV"))>0 then HBsAb="HBsAb "&objRS3("PHBsAbV")&", "
								End If

								else
								strSQL3 = "Select * from TxKClinical Where KCadaverUNOSID ='"&objRS4("UNOSID")&"' "
								objRS3.Open strSQL3, Oconn, 1, 3
								If not objRS3.EOF then
								If Len(objRS3("KCMV"))>0 then CMV="CMV "&objRS3("KCMV")&", "
								If Len(objRS3("KEBV"))>0 then EBV="EBV "&objRS3("KEBV")&", "
								If Len(objRS3("KHCV"))>0 then HCV="HCV "&objRS3("KHCV")&", "
								If Len(objRS3("KHBcAbV"))>0 then HBcAb="HBcAb "&objRS3("KHBcAbV")&", "
								If Len(objRS3("KHBsAgV"))>0 then HBsAg="HBsAg "&objRS3("KHBsAgV")&", "
								If Len(objRS3("KHBsAbV"))>0 then HBsAb="HBsAb "&objRS3("KHBsAbV")&", "
								End If

								End If

								Dim OriginalDonor
								Dim TransplantPatient
								Set objRS5 = Server.CreateObject("ADODB.Recordset")
								strSQL5 = "Select PatientID, TxID from Transplants Where (TxID ="&objRS3("TxID")&") "
								objRS5.Open strSQL5, Oconn, 1, 3
								TransplantPatient = Cstr(objRS5("PatientID"))
								If Request.QueryString ("ID")=TransplantPatient then
								OriginalDonor="Yes"
								Else
								OriginalDonor="No"
								End IF
								objRS5.Close
								Set objRS5 = Nothing

							objRS3.Close
							Set objRS3 = Nothing


							Dim ExtraLine
							Dim Case3
							If (HCV="HCV POS, " or HBcAb="HBcAb POS, " or HBsAg="HBsAg POS, " or HBsAb="HBsAb POS, " ) and OriginalDonor="No" then
							Case3=True
							ExtraLine="Notify: Surgeon to MPSC because vessel used from hepatitis positive donor into a recipient that was not the orginal recipient"
							End If

							Dim Case4
							If UsingProgram <> objRS4("OrganDonated") then
							Case4=True
							ExtraLine="Notify: Surgeon to MPSC because vessel used by a transplant program that was stored by another transplant program"
							End IF
							If Case3 and Case4 then
							ExtraLine="Notify: Surgeon to MPSC because vessel used from hepatitis positive donor into a recipient that was not the orginal recipient AND vessel used by a transplant program that was stored by another transplant program"
							End If

							myMail.TextBody="Date: "&objRS4("UsedDate")&vbCrlf&"Extra Vessel Used "&_
							objRS4("Vessel")&" "&objRS4("OtherVessel")&vbCrlf&"Donor UNOS #: "&_
							objRS4("UNOSID")&vbCrlf&"Original Donor to this Recipient? "&_
							OriginalDonor&vbCrlf&"Hepatitis Serologies of donor: "&_
							CMV&EBV&_
							HCV&_
							HBcAb&_
							HBsAg&_
							HBsAb&vbCrlf&"Tissue stored by what program? "&_
							objRS4("OrganDonated")&vbCrlf&"Tissue used by what program? "&_
							UsingProgram&vbCrlf&"Recipient: "&_
							objRS2("LastName")&", "&objRS2("FirstName")&" "&objRS2("HospitalNum")&_
							vbCrlf&"Notify: OPTN(via UNET at time of delisting)"&_
							vbCrlf&"Notify: OPO(via email from program assistants)"&_
							vbCrlf&ExtraLine

							Dim SurgeonEmail
							If  Len(objRS("Surgeon1ID"))>0 then
							Set objRS3 = Server.CreateObject("ADODB.Recordset")
							strSQL3 = "Select * from Attendings where UPIN='" &objRS("Surgeon1ID")&"' "
							objRS3.Open strSQL3, Oconn, 1, 3
							SurgeonEmail=objRS3("AttendingEmail")
							objRS3.Close
							Set objRS3 = Nothing
							End If

							Set objRS5 = Server.CreateObject("ADODB.Recordset")
							strSQL5 = "Select * from VesselEmails "
							objRS5.Open strSQL5, Oconn, 1, 3

							If Case3 or Case4 then
							myMail.To=objRS5("OPO")&"; "&objRS5("OPTN")&"; "&objRS5("MPSC")&"; mpeccoud@uw.edu; "&SurgeonEmail
							Else
							myMail.To=objRS5("OPO")&"; "&objRS5("OPTN")&"; mpeccoud@uw.edu; "&SurgeonEmail
							End If



							objRS5.Close
							Set objRS5 = Nothing

							myMail.Send
							set myMail=nothing
							objRS4.Close
							Set objRS4 = Nothing

						End If


					objRS1.MoveNext
					Loop

					objRS1.Close
					Set objRS1 = Nothing

				End If


		End If

				%>


					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form onsubmit="return formvalidation(this)"  action="storedVessel.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<%If Len(objRS("KidneyType"))>0  And Len(objRS("PancreasType"))>0 Then%>
							<td><p>Organ: <font color="Red"><%="Kidney "&objRS("KidneyType")&"/Pancreas "& objRS("PancreasType")%></font></p></td>
							<%ElseIf Len(objRS("KidneyType"))>0 Then %>
							<td><p>Organ: <font color="Red"><%="Kidney "&objRS("KidneyType")%></font></p></td>
							<%ElseIf Len(objRS("PancreasType"))>0 Then %>
							<td><p>Organ: <font color="Red"><%="Pancreas "& objRS("PancreasType")%></font></p></td>
							<%ElseIf Len(objRS("LiverType"))>0 Then %>
							<td><p>Organ: <font color="Red"><%="Liver "& objRS("LiverType")%></font></p></td>
							<%ElseIf Len(objRS("IntestineType"))>0 Then %>
							<td><p>Organ: <font color="Red"><%="Intestine "& objRS("IntestineType")%></font></p></td>
							<%End If%>
							<td><p>Tx on: <font color="Red"><%=objRS("TxDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					Were stored extra donor vessels used?<font color="Red">*</font>
					<input type=radio name=txtExtraVesselUsed value="No" <% If IsNull(objRS("ExtraVesselUsed")) or Len(objRS("ExtraVesselUsed"))=0 or objRS("ExtraVesselUsed")="No" Then Response.Write "CHECKED"%>> No
					<input type=radio name=txtExtraVesselUsed value="Yes" <% If objRS("ExtraVesselUsed")="Yes" Then Response.Write "CHECKED"%>> Yes
					<i>(complete the below Vessels Available form and save)</i>
					<input type="hidden" name="PreviousExtraVesselUsed" value="<%=objRS("ExtraVesselUsed")%>">

				<%	objRS.Close
					Set objRS = Nothing

					strSQL4 = "Select * from VesselStorage Where (UsedByTxID =" & Request.QueryString("Tx")&") "
					Set objRS4 = Server.CreateObject("ADODB.Recordset")
					objRS4.Open strSQL4, Oconn, 1, 3
					If not objRS4.EOF then%>
					<br><font face="Arial Black">Vessel Used</font>
					<Table border=1 cellpadding="0" cellspacing="0"  >
							<tr> <td bgcolor="#dbdbdb"  align="center">Used Date</td>

								<td bgcolor="#dbdbdb"  align="center">UNOSID #</td>
								<td bgcolor="#dbdbdb"  align="center">Label #</td>
								<td bgcolor="#dbdbdb"  align="center">Type</td>
								<td bgcolor="#dbdbdb"  align="center">Date stored</td>
								<td bgcolor="#dbdbdb"  align="center" >How stored</td>
								<td bgcolor="#dbdbdb"  align="center">Location</td>
							</tr>
					<%Do While not objRS4.EOF%>
							<tr>	<td align="center"><%=objRS4("UsedDate")%></td>

								<td align="center"><%=objRS4("UNOSID")%>&nbsp;</td>
								<td align="center"><%=objRS4("Label")%>&nbsp;</td>
								<td align="center"><%=objRS4("Vessel")&" "&objRS4("OtherVessel")%>&nbsp;</td>
								<td align="center"><%=objRS4("StorageDate")%>&nbsp;</td>
								<td align="center"><%=objRS4("PreservationFluid")%>&nbsp;</td>
								<td align="center"><%=objRS4("Location")%>&nbsp;</td>

							</tr>
						<%objRS4.MoveNext
						Loop%>
					</table>



					<%End If
					objRS4.Close
					Set objRS4 = Nothing%>
					<br>

					<font face="Arial Black" color="red">It is mandatory that any new viral
					studies from previous recipients of this donor tissue be reviewed before using these vessels.</font><br><br>
					<font face="Arial Black" color="red">These vessels cannot be used other than for the implantation or
					modification of a solid organ transplant. </font><br><br>
					<font face="Arial Black" color="red">OPTN and LifeCenter must be notified when any vessel is used. </font><br><br>

					<font face="Arial Black">Vessels Available</font>
					<Table border=1 cellpadding="0" cellspacing="0"  >
							<tr> <td bgcolor="#dbdbdb"  align="center">Used Date<font color="Red">*</font></td>
								<td bgcolor="#dbdbdb"  align="center">UNOSID #</td>
								<td bgcolor="#dbdbdb"  align="center">Label #</td>
								<td bgcolor="#dbdbdb"  align="center">Type</td>
								<td bgcolor="#dbdbdb"  align="center">Date stored</td>
								<td bgcolor="#dbdbdb"  align="center" >How stored</td>

								<td bgcolor="#dbdbdb"  align="center">Location</td>
								<td bgcolor="#dbdbdb" align="center">Donor ABO</td>
								<td bgcolor="#dbdbdb" align="center">Donor Serologies</td>
							</tr>
					<%strSQL4 = "Select * from qLTxVesselUNOSID Where UsedByTxID is Null and DiscardDate is Null order by UNOSID asc"
					Set objRS4 = Server.CreateObject("ADODB.Recordset")
					objRS4.Open strSQL4, Oconn, 1, 3

					Do While not objRS4.EOF%>
							<tr>	<td align="center"><input type=text name="txtUsedDate<%=objRS4("VesselID")%>" size=10 onBlur="validate_date(this,'Used Date')" ></td>
								<td align="center"><%=objRS4("UNOSID")%>&nbsp;</td>
								<td align="center"><%=objRS4("Label")%>&nbsp;</td>
								<td align="center"><%=objRS4("Vessel")&" "&objRS4("OtherVessel")%>&nbsp;</td>
								<td align="center"><%=objRS4("StorageDate")%>&nbsp;</td>
								<td align="center"><%=objRS4("PreservationFluid")%>&nbsp;</td>

								<td align="center"><%=objRS4("Location")%>&nbsp;</td>
								<td align="center"><%=objRS4("LABO")&" "&objRS4("LRh")%>&nbsp;</td>
								<td align="center"><%If Len(objRS4("LCMV"))>0 then response.write" CMV: "&objRS4("LCMV")%>
									<%If Len(objRS4("LEBV"))>0 then response.write" EBV:"&objRS4("LEBV")%>
									<%If Len(objRS4("LHCV"))>0 then response.write" HCV:"&objRS4("LHCV")%>
									<%If Len(objRS4("LHBcAbV"))>0 then response.write" HBcAb:"&objRS4("LHBcAbV")%>
									<%If Len(objRS4("LHBsAgV"))>0 then response.write" HBsAg:"&objRS4("LHBsAgV")%>
									<%If Len(objRS4("LHBsAbV"))>0 then response.write" HBsAb:"&objRS4("LHBsAbV")%>
								&nbsp;</td>
							</tr>



							<tr>  <td align="center"></td>
								<td ></td>
								<td colspan="2" ></td>
								<td colspan="2">Liver Donor for <a href="../transplant/donor.asp?ID=<%=objRS4("PatientID")%>&Referral=<%=objRS4("ReferralID")%>&Tx=<%=objRS4("TxID")%>"><%=objRS4("LastName")&", "&objRS4("FirstName")%></td>
								<td colspan="3">New serologies since tx:
				<%Set objRS3 = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('HBVPQR','IUAB','HCQNR', 'HCPCGR', 'HBAG','BSAB','BCAB', 'HCABR','H12ER', 'EBVIGG','EBVIGM','EBVNA','EBVSAM','EBVQNR','CMVQNR','CMVRES')  and (pat_no = 'U"&Left(objRS4("HospitalNum"),1)&Mid(objRS4("HospitalNum"),3,2)&Mid(objRS4("HospitalNum"),6,2)&Right(objRS4("HospitalNum"),2)&"') and collect_dttm >'"&objRS4("TxDate")&"' order by LabDate desc")

				Do while not objRS3.EOF
				If Len(objRS3("LabValue"))>0 then%>
				<%if objRS3("code")="HBVPQR" then response.write", HB PCR Quant:"&objRS3("LabValue")%>
				<%if objRS3("code")="IUAB" then response.write", HB sAb: "&objRS3("LabValue")%>
				<%if objRS3("code")="HBAG" then response.write", HB sAg: "&objRS3("LabValue")%>
				<%if objRS3("code")="BSAB" then response.write", HB sAb: "&objRS3("LabValue")%>
				<%if objRS3("code")="BCAB" then response.write", HB cAb: "&objRS3("LabValue")%>
				<%if objRS3("code")="HCABR" then response.write", HC Ab: "&objRS3("LabValue")%>
				<%if objRS3("code")="HCQNR" then response.write", HC RNA Quant: "&objRS3("LabValue")%>
				<%if objRS3("code")="HCPCGR" then response.write", HC RNA Genotype: "&objRS3("LabValue")%>
				<%if objRS3("code")="H12ER" then response.write", HIV 1-2: "&objRS3("LabValue")%>
				<%if objRS3("code")="EBVIGG" then response.write", EBV IgG: "&objRS3("LabValue")%>
				<%if objRS3("code")="EBVIGM" then response.write", EBV IgM: "&objRS3("LabValue")%>
				<%if objRS3("code")="EBVNA" then response.write", EBV NA: "&objRS3("LabValue")%>
				<%if objRS3("code")="EBVSAM" then response.write", EBV DNA: "&objRS3("LabValue")%>
				<%if objRS3("code")="EBVQNR" then response.write", EBV Quant: "&objRS3("LabValue")%>
				<%if objRS3("code")="CMVRES" then response.write", CMV Ab: "&objRS3("LabValue")%>
				<%if objRS3("code")="CMVQNR" then response.write", CMV Quant: "&objRS3("LabValue")%>
				<%End If

				objRS3.MoveNext
				Loop

				objRS3.Close
				Set objRS3 = Nothing%>
				<br>New cultures:
					<%

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, vw_lab_result_mcode.mcode,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE vw_lab_result_mcode.mcode ='CULT' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS4("HospitalNum"),1)&Mid(objRS4("HospitalNum"),3,2)&Mid(objRS4("HospitalNum"),6,2)&Right(objRS4("HospitalNum"),2)&"' and lab_batt.collect_dttm between dateadd(d,-1,'"&objRS4("TxDate")&"') and dateadd(d,1,'"&objRS4("TxDate")&"')")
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
					objRS.Open "Select * From Cultures Where PatientID="&Request.QueryString("ID")&" and CultureDate between DateAdd(day,-1,'"&objRS4("TxDate")&"') and  DateAdd(day,1,'"&objRS4("TxDate")&"') " , oConn, 1, 3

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
					Do while not objRS1.EOF

						response.write objRS1("Site")&": "&objRS1("Result")&".<br>"

					objRS1.MoveNext
					Loop


						MindRS.Close
						Set MindRS = Nothing


						objRS1.Close
						Set objRS1 = Nothing
						objRS.Close
						Set objRS = Nothing
					%>


								</td>
							</tr>
							<%
							Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from qVesselsUsedBy Where UNOSID ='" & objRS4("UNOSID")&"' ", oConn,1,3

							%>
							<%Do While ( (not objRS1.EOF) )%>
							<tr>  <td></td>
								<td align="center" >&nbsp;</td>
								<td colspan="2" align="center">&nbsp;</td>
								<td colspan="2">
									<%If not objRS1.EOF then%>
										Donor vessel also used in <a href="../transplant/donor.asp?ID=<%=objRS1("PatientID")%>&Referral=<%=objRS1("ReferralID")%>&Tx=<%=objRS1("TxID")%>"><%=objRS1("LastName")&", "&objRS1("FirstName")%>
									<%End If%>
								&nbsp;</td>
								<td colspan="3">
						<%If not objRS1.EOF then%>
						New serologies:
						<%Set objRS = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('HBVPQR','IUAB','HCQNR', 'HCPCGR', 'HBAG','BSAB','BCAB', 'HCABR','H12ER', 'EBVIGG','EBVIGM','EBVNA','EBVSAM','EBVQNR','CMVQNR','CMVRES')  and (pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"') and collect_dttm >'"&objRS1("UsedDate")&"' order by LabDate desc")

						Do while not objRS.EOF
						If Len(objRS("LabValue"))>0 then%>
						<%if objRS("code")="HBVPQR" then response.write", HB PCR Quant:"&objRS("LabValue")%>
						<%if objRS("code")="IUAB" then response.write", HB sAb: "&objRS("LabValue")%>
						<%if objRS("code")="HBAG" then response.write", HB sAg: "&objRS("LabValue")%>
						<%if objRS("code")="BSAB" then response.write", HB sAb: "&objRS("LabValue")%>
						<%if objRS("code")="BCAB" then response.write", HB cAb: "&objRS("LabValue")%>
						<%if objRS("code")="HCABR" then response.write", HC Ab: "&objRS("LabValue")%>
						<%if objRS("code")="HCQNR" then response.write", HC RNA Quant: "&objRS("LabValue")%>
						<%if objRS("code")="HCPCGR" then response.write", HC RNA Genotype: "&objRS("LabValue")%>
						<%if objRS("code")="H12ER" then response.write", HIV 1-2: "&objRS("LabValue")%>
						<%if objRS("code")="EBVIGG" then response.write", EBV IgG: "&objRS("LabValue")%>
						<%if objRS("code")="EBVIGM" then response.write", EBV IgM: "&objRS("LabValue")%>
						<%if objRS("code")="EBVNA" then response.write", EBV NA: "&objRS("LabValue")%>
						<%if objRS("code")="EBVSAM" then response.write", EBV DNA: "&objRS("LabValue")%>
						<%if objRS("code")="EBVQNR" then response.write", EBV Quant: "&objRS("LabValue")%>
						<%if objRS("code")="CMVRES" then response.write", CMV Ab: "&objRS("LabValue")%>
						<%if objRS("code")="CMVQNR" then response.write", CMV Quant: "&objRS("LabValue")%>
						<%End If

						objRS.MoveNext
						Loop

						objRS.Close
						Set objRS = Nothing

						End IF%>



							&nbsp;</td>

							</tr>


							<%
							if not objRS1.EOF then objRS1.MoveNext
							Loop


							objRS1.Close
							Set objRS1 = Nothing%>
							<tr><td colspan="11" ><font color="Red">===============================================================================</font></td></tr>

						<%objRS4.MoveNext
						Loop

					'Close and dereference database objects
					objRS4.Close
					Set objRS4 = Nothing
					%>

					<%strSQL4 = "Select * from qKTxVesselUNOSID Where UsedByTxID is Null and DiscardDate is Null order by UNOSID asc"
					Set objRS4 = Server.CreateObject("ADODB.Recordset")
					objRS4.Open strSQL4, Oconn, 1, 3

					Do While not objRS4.EOF%>
							<tr>	<td align="center"><input type=text name="txtUsedDate<%=objRS4("VesselID")%>" size=10 onBlur="validate_date(this,'Used Date')" ></td>

								<td align="center"><%=objRS4("UNOSID")%>&nbsp;</td>
								<td align="center"><%=objRS4("Label")%>&nbsp;</td>
								<td align="center"><%=objRS4("Vessel")&" "&objRS4("OtherVessel")%>&nbsp;</td>
								<td align="center"><%=objRS4("StorageDate")%>&nbsp;</td>
								<td align="center"><%=objRS4("PreservationFluid")%>&nbsp;</td>

								<td align="center"><%=objRS4("Location")%>&nbsp;</td>
								<td align="center"><%=objRS4("KABO")&" "&objRS4("KRh")%>&nbsp;</td>
								<td align="center"><%If Len(objRS4("KCMV"))>0 then response.write" CMV: "&objRS4("KCMV")%>
									<%If Len(objRS4("KEBV"))>0 then response.write" EBV:"&objRS4("KEBV")%>
									<%If Len(objRS4("KHCV"))>0 then response.write" HCV:"&objRS4("KHCV")%>
									<%If Len(objRS4("KHBcAbV"))>0 then response.write" HBcAb:"&objRS4("KHBcAbV")%>
									<%If Len(objRS4("KHBsAgV"))>0 then response.write" HBsAg:"&objRS4("KHBsAgV")%>
									<%If Len(objRS4("KHBsAbV"))>0 then response.write" HBsAb:"&objRS4("KHBsAbV")%>
								&nbsp;</td>
							</tr>



							<tr>  <td align="center"></td>
								<td >Date checked</td>
								<td colspan="2""  align="center"></td>
								<td colspan="2">Kidney Donor for <a href="../transplant/donor.asp?ID=<%=objRS4("PatientID")%>&Referral=<%=objRS4("ReferralID")%>&Tx=<%=objRS4("TxID")%>"><%=objRS4("LastName")&", "&objRS4("FirstName")%></td>
								<td colspan="3">New serologies since tx:
				<%Set objRS3 = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('HBVPQR','IUAB','HCQNR', 'HCPCGR', 'HBAG','BSAB','BCAB', 'HCABR','H12ER', 'EBVIGG','EBVIGM','EBVNA','EBVSAM','EBVQNR','CMVQNR','CMVRES')  and (pat_no = 'U"&Left(objRS4("HospitalNum"),1)&Mid(objRS4("HospitalNum"),3,2)&Mid(objRS4("HospitalNum"),6,2)&Right(objRS4("HospitalNum"),2)&"') and collect_dttm >'"&objRS4("TxDate")&"' order by LabDate desc")

				Do while not objRS3.EOF
				If Len(objRS3("LabValue"))>0 then%>
				<%if objRS3("code")="HBVPQR" then response.write", HB PCR Quant:"&objRS3("LabValue")%>
				<%if objRS3("code")="IUAB" then response.write", HB sAb: "&objRS3("LabValue")%>
				<%if objRS3("code")="HBAG" then response.write", HB sAg: "&objRS3("LabValue")%>
				<%if objRS3("code")="BSAB" then response.write", HB sAb: "&objRS3("LabValue")%>
				<%if objRS3("code")="BCAB" then response.write", HB cAb: "&objRS3("LabValue")%>
				<%if objRS3("code")="HCABR" then response.write", HC Ab: "&objRS3("LabValue")%>
				<%if objRS3("code")="HCQNR" then response.write", HC RNA Quant: "&objRS3("LabValue")%>
				<%if objRS3("code")="HCPCGR" then response.write", HC RNA Genotype: "&objRS3("LabValue")%>
				<%if objRS3("code")="H12ER" then response.write", HIV 1-2: "&objRS3("LabValue")%>
				<%if objRS3("code")="EBVIGG" then response.write", EBV IgG: "&objRS3("LabValue")%>
				<%if objRS3("code")="EBVIGM" then response.write", EBV IgM: "&objRS3("LabValue")%>
				<%if objRS3("code")="EBVNA" then response.write", EBV NA: "&objRS3("LabValue")%>
				<%if objRS3("code")="EBVSAM" then response.write", EBV DNA: "&objRS3("LabValue")%>
				<%if objRS3("code")="EBVQNR" then response.write", EBV Quant: "&objRS3("LabValue")%>
				<%if objRS3("code")="CMVRES" then response.write", CMV Ab: "&objRS3("LabValue")%>
				<%if objRS3("code")="CMVQNR" then response.write", CMV Quant: "&objRS3("LabValue")%>
				<%End If

				objRS3.MoveNext
				Loop

				objRS3.Close
				Set objRS3 = Nothing%>

				<br>New cultures:
					<%

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, vw_lab_result_mcode.mcode,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE vw_lab_result_mcode.mcode ='CULT' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS4("HospitalNum"),1)&Mid(objRS4("HospitalNum"),3,2)&Mid(objRS4("HospitalNum"),6,2)&Right(objRS4("HospitalNum"),2)&"' and lab_batt.collect_dttm between dateadd(d,-1,'"&objRS4("TxDate")&"') and dateadd(d,1,'"&objRS4("TxDate")&"')")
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
					objRS.Open "Select * From Cultures Where PatientID="&Request.QueryString("ID")&" and CultureDate between DateAdd(day,-1,'"&objRS4("TxDate")&"') and  DateAdd(day,1,'"&objRS4("TxDate")&"') " , oConn, 1, 3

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
					Do while not objRS1.EOF

						response.write objRS1("Site")&": "&objRS1("Result")&".<br>"

					objRS1.MoveNext
					Loop


						MindRS.Close
						Set MindRS = Nothing


						objRS1.Close
						Set objRS1 = Nothing
						objRS.Close
						Set objRS = Nothing
					%>


								</td>
							</tr>
							<%
							Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from qVesselsUsedBy Where UNOSID ='" & objRS4("UNOSID")&"' ", oConn,1,3


							%>
							<%Do While ((not objRS1.EOF) )%>
							<tr>  <td></td>
								<td align="center" >&nbsp;</td>
								<td colspan="2" align="center">&nbsp;</td>
								<td colspan="2">
									<%If not objRS1.EOF then%>
										Donor vessel also used in <a href="../transplant/donor.asp?ID=<%=objRS1("PatientID")%>&Referral=<%=objRS1("ReferralID")%>&Tx=<%=objRS1("TxID")%>"><%=objRS1("LastName")&", "&objRS1("FirstName")%>
									<%End If%>
								&nbsp;</td>
								<td colspan="3">
						<%If not objRS1.EOF then%>
						New serologies:
						<% Set objRS = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('HBVPQR','IUAB','HCQNR', 'HCPCGR', 'HBAG','BSAB','BCAB', 'HCABR','H12ER', 'EBVIGG','EBVIGM','EBVNA','EBVSAM','EBVQNR','CMVQNR','CMVRES')  and (pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"') and collect_dttm >'"&objRS1("UsedDate")&"' order by LabDate desc")

						Do while not objRS.EOF
						If Len(objRS("LabValue"))>0 then%>
						<%if objRS("code")="HBVPQR" then response.write", HB PCR Quant:"&objRS("LabValue")%>
						<%if objRS("code")="IUAB" then response.write", HB sAb: "&objRS("LabValue")%>
						<%if objRS("code")="HBAG" then response.write", HB sAg: "&objRS("LabValue")%>
						<%if objRS("code")="BSAB" then response.write", HB sAb: "&objRS("LabValue")%>
						<%if objRS("code")="BCAB" then response.write", HB cAb: "&objRS("LabValue")%>
						<%if objRS("code")="HCABR" then response.write", HC Ab: "&objRS("LabValue")%>
						<%if objRS("code")="HCQNR" then response.write", HC RNA Quant: "&objRS("LabValue")%>
						<%if objRS("code")="HCPCGR" then response.write", HC RNA Genotype: "&objRS("LabValue")%>
						<%if objRS("code")="H12ER" then response.write", HIV 1-2: "&objRS("LabValue")%>
						<%if objRS("code")="EBVIGG" then response.write", EBV IgG: "&objRS("LabValue")%>
						<%if objRS("code")="EBVIGM" then response.write", EBV IgM: "&objRS("LabValue")%>
						<%if objRS("code")="EBVNA" then response.write", EBV NA: "&objRS("LabValue")%>
						<%if objRS("code")="EBVSAM" then response.write", EBV DNA: "&objRS("LabValue")%>
						<%if objRS("code")="EBVQNR" then response.write", EBV Quant: "&objRS("LabValue")%>
						<%if objRS("code")="CMVRES" then response.write", CMV Ab: "&objRS("LabValue")%>
						<%if objRS("code")="CMVQNR" then response.write", CMV Quant: "&objRS("LabValue")%>
						<%End If

						objRS.MoveNext
						Loop

						objRS.Close
						Set objRS = Nothing
						End IF%>



							&nbsp;</td>

							</tr>


							<%
							if not objRS1.EOF then objRS1.MoveNext
							Loop


							objRS1.Close
							Set objRS1 = Nothing%>
							<tr><td colspan="11" ><font color="Red">===============================================================================</font></td></tr>

						<%objRS4.MoveNext
						Loop

					'Close and dereference database objects
					objRS4.Close
					Set objRS4 = Nothing
					%>

					<%strSQL4 = "Select * from qKPTxVesselUNOSID Where UsedByTxID is Null and DiscardDate is Null order by UNOSID asc"
					Set objRS4 = Server.CreateObject("ADODB.Recordset")
					objRS4.Open strSQL4, Oconn, 1, 3

					Do While not objRS4.EOF%>
							<tr>	<td align="center"><input type=text name="txtUsedDate<%=objRS4("VesselID")%>" size=10 onBlur="validate_date(this,'Used Date')" ></td>

								<td align="center"><%=objRS4("UNOSID")%>&nbsp;</td>
								<td align="center"><%=objRS4("Label")%>&nbsp;</td>
								<td align="center"><%=objRS4("Vessel")&" "&objRS4("OtherVessel")%>&nbsp;</td>
								<td align="center"><%=objRS4("StorageDate")%>&nbsp;</td>
								<td align="center"><%=objRS4("PreservationFluid")%>&nbsp;</td>

								<td align="center"><%=objRS4("Location")%>&nbsp;</td>
								<td align="center"><%=objRS4("KABO")&" "&objRS4("KRh")%>&nbsp;</td>
								<td align="center"><%If Len(objRS4("KCMV"))>0 then response.write" CMV: "&objRS4("KCMV")%>
									<%If Len(objRS4("KEBV"))>0 then response.write" EBV:"&objRS4("KEBV")%>
									<%If Len(objRS4("KHCV"))>0 then response.write" HCV:"&objRS4("KHCV")%>
									<%If Len(objRS4("KHBcAbV"))>0 then response.write" HBcAb:"&objRS4("KHBcAbV")%>
									<%If Len(objRS4("KHBsAgV"))>0 then response.write" HBsAg:"&objRS4("KHBsAgV")%>
									<%If Len(objRS4("KHBsAbV"))>0 then response.write" HBsAb:"&objRS4("KHBsAbV")%>
								&nbsp;</td>
							</tr>



							<tr>  <td align="center"></td>
								<td  align="center"></td>
								<td colspan="2"  align="center"></td>
								<td colspan="2">Kidney/Pancreas Donor for <a href="../transplant/donor.asp?ID=<%=objRS4("PatientID")%>&Referral=<%=objRS4("ReferralID")%>&Tx=<%=objRS4("TxID")%>"><%=objRS4("LastName")&", "&objRS4("FirstName")%></td>
								<td colspan="3">New serologies since tx:
				<%Set objRS3 = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('HBVPQR','IUAB','HCQNR', 'HCPCGR', 'HBAG','BSAB','BCAB', 'HCABR','H12ER', 'EBVIGG','EBVIGM','EBVNA','EBVSAM','EBVQNR','CMVQNR','CMVRES')  and (pat_no = 'U"&Left(objRS4("HospitalNum"),1)&Mid(objRS4("HospitalNum"),3,2)&Mid(objRS4("HospitalNum"),6,2)&Right(objRS4("HospitalNum"),2)&"') and collect_dttm >'"&objRS4("TxDate")&"' order by LabDate desc")

				Do while not objRS3.EOF
				If Len(objRS3("LabValue"))>0 then%>
				<%if objRS3("code")="HBVPQR" then response.write", HB PCR Quant:"&objRS3("LabValue")%>
				<%if objRS3("code")="IUAB" then response.write", HB sAb: "&objRS3("LabValue")%>
				<%if objRS3("code")="HBAG" then response.write", HB sAg: "&objRS3("LabValue")%>
				<%if objRS3("code")="BSAB" then response.write", HB sAb: "&objRS3("LabValue")%>
				<%if objRS3("code")="BCAB" then response.write", HB cAb: "&objRS3("LabValue")%>
				<%if objRS3("code")="HCABR" then response.write", HC Ab: "&objRS3("LabValue")%>
				<%if objRS3("code")="HCQNR" then response.write", HC RNA Quant: "&objRS3("LabValue")%>
				<%if objRS3("code")="HCPCGR" then response.write", HC RNA Genotype: "&objRS3("LabValue")%>
				<%if objRS3("code")="H12ER" then response.write", HIV 1-2: "&objRS3("LabValue")%>
				<%if objRS3("code")="EBVIGG" then response.write", EBV IgG: "&objRS3("LabValue")%>
				<%if objRS3("code")="EBVIGM" then response.write", EBV IgM: "&objRS3("LabValue")%>
				<%if objRS3("code")="EBVNA" then response.write", EBV NA: "&objRS3("LabValue")%>
				<%if objRS3("code")="EBVSAM" then response.write", EBV DNA: "&objRS3("LabValue")%>
				<%if objRS3("code")="EBVQNR" then response.write", EBV Quant: "&objRS3("LabValue")%>
				<%if objRS3("code")="CMVRES" then response.write", CMV Ab: "&objRS3("LabValue")%>
				<%if objRS3("code")="CMVQNR" then response.write", CMV Quant: "&objRS3("LabValue")%>
				<%End If

				objRS3.MoveNext
				Loop

				objRS3.Close
				Set objRS3 = Nothing%>

				<br>New cultures:
					<%

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, vw_lab_result_mcode.mcode,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE vw_lab_result_mcode.mcode ='CULT' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS4("HospitalNum"),1)&Mid(objRS4("HospitalNum"),3,2)&Mid(objRS4("HospitalNum"),6,2)&Right(objRS4("HospitalNum"),2)&"' and lab_batt.collect_dttm between date('"&objRS4("TxDate")&"')-date('1 days') and date('"&objRS4("TxDate")&"')+date('1 days')  ")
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
					objRS.Open "Select * From Cultures Where PatientID="&Request.QueryString("ID")&" and CultureDate between DateAdd(day,-1,'"&objRS4("TxDate")&"') and  DateAdd(day,1,'"&objRS4("TxDate")&"') " , oConn, 1, 3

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
					Do while not objRS1.EOF

						response.write objRS1("Site")&": "&objRS1("Result")&".<br>"

					objRS1.MoveNext
					Loop


						MindRS.Close
						Set MindRS = Nothing


						objRS1.Close
						Set objRS1 = Nothing
						objRS.Close
						Set objRS = Nothing
					%>


								</td>
							</tr>
							<%
							Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from qVesselsUsedBy Where UNOSID ='" & objRS4("UNOSID")&"' ", oConn,1,3

							%>
							<%Do While ( (not objRS1.EOF) )%>
							<tr>  <td></td>
								<td align="center" >&nbsp;</td>
								<td colspan="2" align="center">&nbsp;</td>
								<td colspan="2">
									<%If not objRS1.EOF then%>
										Donor vessel also used in <a href="../transplant/donor.asp?ID=<%=objRS1("PatientID")%>&Referral=<%=objRS1("ReferralID")%>&Tx=<%=objRS1("TxID")%>"><%=objRS1("LastName")&", "&objRS1("FirstName")%>
									<%End If%>
								&nbsp;</td>
								<td colspan="3">
						<%If not objRS1.EOF then%>
						New serologies:
						<%
						 Set objRS = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('HBVPQR','IUAB','HCQNR', 'HCPCGR', 'HBAG','BSAB','BCAB', 'HCABR','H12ER', 'EBVIGG','EBVIGM','EBVNA','EBVSAM','EBVQNR','CMVQNR','CMVRES')  and (pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"') and collect_dttm >'"&objRS1("UsedDate")&"' order by LabDate desc")

						Do while not objRS.EOF
						If Len(objRS("LabValue"))>0 then%>
						<%if objRS("code")="HBVPQR" then response.write", HB PCR Quant:"&objRS("LabValue")%>
						<%if objRS("code")="IUAB" then response.write", HB sAb: "&objRS("LabValue")%>
						<%if objRS("code")="HBAG" then response.write", HB sAg: "&objRS("LabValue")%>
						<%if objRS("code")="BSAB" then response.write", HB sAb: "&objRS("LabValue")%>
						<%if objRS("code")="BCAB" then response.write", HB cAb: "&objRS("LabValue")%>
						<%if objRS("code")="HCABR" then response.write", HC Ab: "&objRS("LabValue")%>
						<%if objRS("code")="HCQNR" then response.write", HC RNA Quant: "&objRS("LabValue")%>
						<%if objRS("code")="HCPCGR" then response.write", HC RNA Genotype: "&objRS("LabValue")%>
						<%if objRS("code")="H12ER" then response.write", HIV 1-2: "&objRS("LabValue")%>
						<%if objRS("code")="EBVIGG" then response.write", EBV IgG: "&objRS("LabValue")%>
						<%if objRS("code")="EBVIGM" then response.write", EBV IgM: "&objRS("LabValue")%>
						<%if objRS("code")="EBVNA" then response.write", EBV NA: "&objRS("LabValue")%>
						<%if objRS("code")="EBVSAM" then response.write", EBV DNA: "&objRS("LabValue")%>
						<%if objRS("code")="EBVQNR" then response.write", EBV Quant: "&objRS("LabValue")%>
						<%if objRS("code")="CMVRES" then response.write", CMV Ab: "&objRS("LabValue")%>
						<%if objRS("code")="CMVQNR" then response.write", CMV Quant: "&objRS("LabValue")%>
						<%End If

						objRS.MoveNext
						Loop

						objRS.Close
						Set objRS = Nothing
						End IF%>



							&nbsp;</td>

							</tr>


							<%
							if not objRS1.EOF then objRS1.MoveNext
							Loop



							objRS1.Close
							Set objRS1 = Nothing%>
							<tr><td colspan="11" ><font color="Red">===============================================================================</font></td></tr>

						<%objRS4.MoveNext
						Loop

					'Close and dereference database objects
					objRS4.Close
					Set objRS4 = Nothing
					%>

					<%strSQL4 = "Select * from qPTxVesselUNOSID Where UsedByTxID is Null and DiscardDate is Null order by UNOSID asc"
					Set objRS4 = Server.CreateObject("ADODB.Recordset")
					objRS4.Open strSQL4, Oconn, 1, 3

					Do While not objRS4.EOF%>
							<tr>	<td align="center"><input type=text name="txtUsedDate<%=objRS4("VesselID")%>" size=10 onBlur="validate_date(this,'Used Date')" ></td>

								<td align="center"><%=objRS4("UNOSID")%>&nbsp;</td>
								<td align="center"><%=objRS4("Label")%>&nbsp;</td>
								<td align="center"><%=objRS4("Vessel")&" "&objRS4("OtherVessel")%>&nbsp;</td>
								<td align="center"><%=objRS4("StorageDate")%>&nbsp;</td>
								<td align="center"><%=objRS4("PreservationFluid")%>&nbsp;</td>

								<td align="center"><%=objRS4("Location")%>&nbsp;</td>
								<td align="center"><%=objRS4("PABO")&" "&objRS4("PRh")%>&nbsp;</td>
								<td align="center"><%If Len(objRS4("PCMV"))>0 then response.write" CMV: "&objRS4("PCMV")%>
									<%If Len(objRS4("PEBV"))>0 then response.write" EBV:"&objRS4("PEBV")%>
									<%If Len(objRS4("PHCV"))>0 then response.write" HCV:"&objRS4("PHCV")%>
									<%If Len(objRS4("PHBcAbV"))>0 then response.write" HBcAb:"&objRS4("PHBcAbV")%>
									<%If Len(objRS4("PHBsAgV"))>0 then response.write" HBsAg:"&objRS4("PHBsAgV")%>
									<%If Len(objRS4("PHBsAbV"))>0 then response.write" HBsAb:"&objRS4("PHBsAbV")%>
								&nbsp;</td>
							</tr>



							<tr>  <td align="center"></td>
								<td  align="center"></td>
								<td colspan="2" align="center"></td>
								<td colspan="2">Pancreas Donor for <a href="../transplant/donor.asp?ID=<%=objRS4("PatientID")%>&Referral=<%=objRS4("ReferralID")%>&Tx=<%=objRS4("TxID")%>"><%=objRS4("LastName")&", "&objRS4("FirstName")%></td>
								<td colspan="3">New serologies since tx:
				<%Set objRS3 = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('HBVPQR','IUAB','HCQNR', 'HCPCGR', 'HBAG','BSAB','BCAB', 'HCABR','H12ER', 'EBVIGG','EBVIGM','EBVNA','EBVSAM','EBVQNR','CMVQNR','CMVRES')  and (pat_no = 'U"&Left(objRS4("HospitalNum"),1)&Mid(objRS4("HospitalNum"),3,2)&Mid(objRS4("HospitalNum"),6,2)&Right(objRS4("HospitalNum"),2)&"') and collect_dttm >'"&objRS4("TxDate")&"' order by LabDate desc")

				Do while not objRS3.EOF
				If Len(objRS3("LabValue"))>0 then%>
				<%if objRS3("code")="HBVPQR" then response.write", HB PCR Quant:"&objRS3("LabValue")%>
				<%if objRS3("code")="IUAB" then response.write", HB sAb: "&objRS3("LabValue")%>
				<%if objRS3("code")="HBAG" then response.write", HB sAg: "&objRS3("LabValue")%>
				<%if objRS3("code")="BSAB" then response.write", HB sAb: "&objRS3("LabValue")%>
				<%if objRS3("code")="BCAB" then response.write", HB cAb: "&objRS3("LabValue")%>
				<%if objRS3("code")="HCABR" then response.write", HC Ab: "&objRS3("LabValue")%>
				<%if objRS3("code")="HCQNR" then response.write", HC RNA Quant: "&objRS3("LabValue")%>
				<%if objRS3("code")="HCPCGR" then response.write", HC RNA Genotype: "&objRS3("LabValue")%>
				<%if objRS3("code")="H12ER" then response.write", HIV 1-2: "&objRS3("LabValue")%>
				<%if objRS3("code")="EBVIGG" then response.write", EBV IgG: "&objRS3("LabValue")%>
				<%if objRS3("code")="EBVIGM" then response.write", EBV IgM: "&objRS3("LabValue")%>
				<%if objRS3("code")="EBVNA" then response.write", EBV NA: "&objRS3("LabValue")%>
				<%if objRS3("code")="EBVSAM" then response.write", EBV DNA: "&objRS3("LabValue")%>
				<%if objRS3("code")="EBVQNR" then response.write", EBV Quant: "&objRS3("LabValue")%>
				<%if objRS3("code")="CMVRES" then response.write", CMV Ab: "&objRS3("LabValue")%>
				<%if objRS3("code")="CMVQNR" then response.write", CMV Quant: "&objRS3("LabValue")%>
				<%End If

				objRS3.MoveNext
				Loop

				objRS3.Close
				Set objRS3 = Nothing%>

				<br>New cultures:
					<%

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, vw_lab_result_mcode.mcode,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE vw_lab_result_mcode.mcode ='CULT' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS4("HospitalNum"),1)&Mid(objRS4("HospitalNum"),3,2)&Mid(objRS4("HospitalNum"),6,2)&Right(objRS4("HospitalNum"),2)&"' and lab_batt.collect_dttm between dateadd(d,-1,'"&objRS4("TxDate")&"') and dateadd(d,1,'"&objRS4("TxDate")&"')")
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
					objRS.Open "Select * From Cultures Where PatientID="&Request.QueryString("ID")&" and CultureDate between DateAdd(day,-1,'"&objRS4("TxDate")&"') and  DateAdd(day,1,'"&objRS4("TxDate")&"') " , oConn, 1, 3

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
					Do while not objRS1.EOF

						response.write objRS1("Site")&": "&objRS1("Result")&".<br>"

					objRS1.MoveNext
					Loop


						MindRS.Close
						Set MindRS = Nothing


						objRS1.Close
						Set objRS1 = Nothing
						objRS.Close
						Set objRS = Nothing
					%>

								</td>
							</tr>
							<%
							Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from qVesselsUsedBy Where UNOSID ='" & objRS4("UNOSID")&"' ", oConn,1,3


							%>
							<%Do While ( (not objRS1.EOF) )%>
							<tr>  <td></td>
								<td align="center" >&nbsp;</td>
								<td colspan="2">&nbsp;</td>
								<td colspan="2">
									<%If not objRS1.EOF then%>
										Donor vessel also used in <a href="../transplant/donor.asp?ID=<%=objRS1("PatientID")%>&Referral=<%=objRS1("ReferralID")%>&Tx=<%=objRS1("TxID")%>"><%=objRS1("LastName")&", "&objRS1("FirstName")%>
									<%End If%>
								&nbsp;</td>
								<td colspan="3">
						<%If not objRS1.EOF then%>
						New serologies:
						<%Set objRS = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('HBVPQR','IUAB','HCQNR', 'HCPCGR', 'HBAG','BSAB','BCAB', 'HCABR','H12ER', 'EBVIGG','EBVIGM','EBVNA','EBVSAM','EBVQNR','CMVQNR','CMVRES')  and (pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"') and collect_dttm >'"&objRS1("UsedDate")&"' order by LabDate desc")

						Do while not objRS.EOF
						If Len(objRS("LabValue"))>0 then%>
						<%if objRS("code")="HBVPQR" then response.write", HB PCR Quant:"&objRS("LabValue")%>
						<%if objRS("code")="IUAB" then response.write", HB sAb: "&objRS("LabValue")%>
						<%if objRS("code")="HBAG" then response.write", HB sAg: "&objRS("LabValue")%>
						<%if objRS("code")="BSAB" then response.write", HB sAb: "&objRS("LabValue")%>
						<%if objRS("code")="BCAB" then response.write", HB cAb: "&objRS("LabValue")%>
						<%if objRS("code")="HCABR" then response.write", HC Ab: "&objRS("LabValue")%>
						<%if objRS("code")="HCQNR" then response.write", HC RNA Quant: "&objRS("LabValue")%>
						<%if objRS("code")="HCPCGR" then response.write", HC RNA Genotype: "&objRS("LabValue")%>
						<%if objRS("code")="H12ER" then response.write", HIV 1-2: "&objRS("LabValue")%>
						<%if objRS("code")="EBVIGG" then response.write", EBV IgG: "&objRS("LabValue")%>
						<%if objRS("code")="EBVIGM" then response.write", EBV IgM: "&objRS("LabValue")%>
						<%if objRS("code")="EBVNA" then response.write", EBV NA: "&objRS("LabValue")%>
						<%if objRS("code")="EBVSAM" then response.write", EBV DNA: "&objRS("LabValue")%>
						<%if objRS("code")="EBVQNR" then response.write", EBV Quant: "&objRS("LabValue")%>
						<%if objRS("code")="CMVRES" then response.write", CMV Ab: "&objRS("LabValue")%>
						<%if objRS("code")="CMVQNR" then response.write", CMV Quant: "&objRS("LabValue")%>
						<%End If

						objRS.MoveNext
						Loop

						objRS.Close
						Set objRS = Nothing

						End IF%>



							&nbsp;</td>

							</tr>


							<%
							if not objRS1.EOF then objRS1.MoveNext
							Loop


							objRS1.Close
							Set objRS1 = Nothing%>

						<tr><td colspan="11" ><font color="Red">===============================================================================</font></td></tr>

						<%objRS4.MoveNext
						Loop

					'Close and dereference database objects
					objRS4.Close
					Set objRS4 = Nothing
					%>

					</table>



					<hr>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
								<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmitEmail value="Save and Email">

								<%end If%>
							</form></td>


						</tr>
					</table>
					<b>Click "Save and Email" to email also information about the new vessel used from storage for proper notification</B>

				<%

		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
		conn_mind.Close
		Set conn_mind = Nothing

		oConn.Close
		Set oConn = Nothing
			%>
					</p>
			<p><font class="update" size="2">Per UNOS Policies 16 Vessel Recovery, Storage, and Transplant.</font>


				</td>
			</tr>
		</table>
	</body>

</html>

