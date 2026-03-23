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
					Dim strSQL3
					Dim iAdd
					Dim previousValue
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim Diagnosis1
					Dim Diagnosis2
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim Calcul4point5
				    Dim Calcul2lobes
				    Dim CalculMacro
				    Dim CalculDiff
				    Dim CalculPCR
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
					
					
					<%'Verify user access rights
					Dim UserRS
					Dim BiopsyAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					BiopsyAccess= UserRS("FullBiopsy")
					
					Dim UserRS1
					Set UserRS1=Server.CreateObject("ADODB.recordset")
					Set UserRS1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")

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
			<%	Set objRS = Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select TxDate, ReferralID, LiverType, KidneyType, PancreasType From Transplants Where Len(LiverType)>0 and PatientID="&Request.QueryString("ID")&" order by TxDate Desc" , oConn, 1, 3
				Diagnosis1=" "
				Diagnosis2=" "
			If not objRS.EOF then
				Set objRS3 = Server.CreateObject("ADODB.Recordset")
					
					If Len(objRS("LiverType"))>0 then
						strSQL3 = "Select PrimDx, SecDx, PrimDxSpecify, SecDxSpecify from PreTxLClinical Where (ReferralID =" & objRS("ReferralID")&")"
						objRS3.Open strSQL3, Oconn, 1, 3
						If not objRS3.EOF then
						Diagnosis1=objRS3("PrimDx")&" "&objRS3("PrimDxSpecify")
						Diagnosis2=objRS3("SecDx")&" "&objRS3("SecDxSpecify")
						End If
					Else
						strSQL3 = "Select KPrimDx, PPrimDx, KPrimDxSpecify, PPrimDxSpecify from PreTxKPClinical Where (ReferralID =" & objRS("ReferralID")&")"
						objRS3.Open strSQL3, Oconn, 1, 3
						If not objRS3.EOF then
						Diagnosis1=objRS3("KPrimDx")&" "&objRS3("KPrimDxSpecify")
						Diagnosis2=objRS3("PPrimDx")&" "&objRS3("PPrimDxSpecify")
						End If
					End If
							
				objRS3.Close
				Set objRS3 = Nothing%>

				<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr> <td><p>Liver Tx Date: <font color="Red"><%=objRS("TxDate")%></font></p></td>
							<td><p>Days from Tx: <font color="Red"><%=Date-objRS("TxDate")%></font></p></td>
							<td><p>Diagnosis: <font color="Red"><%=Diagnosis1&" "&Diagnosis2%></font></p></td>
					</tr>
					</table>

			
				<hr color="#191995">


			<%End IF

			objRS.Close
			Set objRS = Nothing
			
			


			If Request.Form("Action") = "Save" Then

				'Set required variables
				adCmdText = 1

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from Biopsy where BiopsyType='Liver' and (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

				Do While not objRS1.EOF
				
				if IsNull(objRS1("Confirmed")) then 
				
				'Start building the SQL string to update insurance table
				strSQL = "UPDATE Biopsy SET "

				'Add the value to the SQL string
				strSQL = strSQL & "BiopsyDate = '"& Cstr(Request.Form("txtBiopsyDate"&objRS1("BiopsyID"))) & "'"

				If Len(Request.Form("txtFibrosisGrade"&objRS1("BiopsyID")))>0 then
				strSQL = strSQL & ", FibrosisGrade = '"& Cstr(Request.Form("txtFibrosisGrade"&objRS1("BiopsyID"))) & "'"
				Else
				strSQL = strSQL & ", FibrosisGrade = Null"
				End If
				If Len(Request.Form("txtFibrosisStage"&objRS1("BiopsyID")))>0 then
				strSQL = strSQL & ", FibrosisStage = '"& Cstr(Request.Form("txtFibrosisStage"&objRS1("BiopsyID"))) & "'"
				Else
				strSQL = strSQL & ", FibrosisStage = Null"
				End If

				strSQL = strSQL & ", Rejection = '"& Cstr(Request.Form("txtRejection"&objRS1("BiopsyID")))&"'"
				strSQL = strSQL & ", Steatosis = '"& Cstr(Request.Form("txtSteatosis"&objRS1("BiopsyID")))&"'"
				strSQL = strSQL & ", SteatosisPercent = '"& Cstr(Request.Form("txtSteatosisPercent"&objRS1("BiopsyID")))&"' "
				strSQL = strSQL & ", Comment = '"& Cstr(newstr(Request.Form("txtComment"&objRS1("BiopsyID"))))&"'"
				If Request.Form("txtConfirmed"&objRS1("BiopsyID")) = 1 Then
					strSQL = strSQL & ", Confirmed = 1 "
					strSQL = strSQL & ", ConfirmedBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
				End If

				'Set the Where clause
				strSQL = strSQL & " Where (BiopsyID =" & objRS1("BiopsyID")&") "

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
				End IF
				objRS1.MoveNext
				Loop

				objRS1.Close
				Set objRS1 = Nothing
				If Len(Request.Form("txtNewLiverBiopsyDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Biopsy (PatientID, BiopsyType"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Liver' "

					strInsert = strInsert & ", BiopsyDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewLiverBiopsyDate"))&"' "

					If Len(Request.Form("txtNewLiverFibrosisStage"))>0 Then
					strInsert = strInsert & ", FibrosisStage"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewLiverFibrosisStage"))&"' "
					End If

					If Len(Request.Form("txtNewLiverFibrosisGrade"))>0 Then
					strInsert = strInsert & ", FibrosisGrade"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewLiverFibrosisGrade"))&"' "
					End If


					strInsert = strInsert & ", Rejection"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewLiverRejection"))&"' "

					strInsert = strInsert & ", Steatosis"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewLiverSteatosis"))&"' "
			

					strInsert = strInsert & ", SteatosisPercent"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewLiverSteatosisPercent"))&"' "
			

					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewLivercomment")))&"' "
				
					If Request.Form("txtNewConfirmed") = 1 Then
					strInsert = strInsert & ", Confirmed"
					strValues = strValues &", 1" 
					
					strInsert = strInsert & ", ConfirmedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'" 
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
        End If
        
        If Request.Form("Action") = "SaveExplant" Then

			'Save UNOS Liver pathology information in TxLClinical	

             if Len(Request.Form("txtTxID"))>0 then 
             
                    'Email notification of Save to NCs and Yen
                    
                    
 							Dim myMail
							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="You have a message in MAX"
							myMail.From=userRS1("Email")
							myMail.Cc=userRS1("Email")

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update
							
							myMail.TextBody="UNOS Liver Recipient Explant Pathology data saved for patient "&newstr(objRS2("Firstname"))&" "&objRS2("Lastname")&" U"&Replace(Replace(objRS2("HospitalNum"), "#", "''"), CHR(34), "&pound;")
							
							
							myMail.To="dlpectol@u.washington.edu; boyerjen@u.washington.edu; mpeccoud@u.washington.edu"
							'myMail.To="mpeccoud@u.washington.edu"

							myMail.Send
							set myMail=nothing
                    
             
                     'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxLClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", ExplantHCC = '"& Cstr(Request.Form("txtExplantHCC")) & "'"
					strSQL = strSQL & ", ExplantTumors = '"& Cstr(Request.Form("txtExplantTumors")) & "'"
					If Len(Request.Form("txtTumor1Size"))=0 Then
						strSQL = strSQL & ", Tumor1Size = Null"
					Else
						strSQL = strSQL & ", Tumor1Size = "& CDbl(Request.Form("txtTumor1Size"))
					End If
					strSQL = strSQL & ", Tumor1Location = '"& Cstr(Request.Form("txtTumor1Location")) & "'"
					strSQL = strSQL & ", Tumor1Necrosis = '"& Cstr(Request.Form("txtTumor1Necrosis")) & "'"
					If Len(Request.Form("txtTumor2Size"))=0 Then
						strSQL = strSQL & ", Tumor2Size = Null"
					Else
						strSQL = strSQL & ", Tumor2Size = "& CDbl(Request.Form("txtTumor2Size"))
					End If
					If Len(Request.Form("txtTumor3Size"))=0 Then
						strSQL = strSQL & ", Tumor3Size = Null"
					Else
						strSQL = strSQL & ", Tumor3Size = "& CDbl(Request.Form("txtTumor3Size"))
					End If
					strSQL = strSQL & ", Tumor2Location = '"& Cstr(Request.Form("txtTumor2Location")) & "'"
					strSQL = strSQL & ", Tumor2Necrosis = '"& Cstr(Request.Form("txtTumor2Necrosis")) & "'"
					
					strSQL = strSQL & ", Tumor3Location = '"& Cstr(Request.Form("txtTumor3Location")) & "'"
					strSQL = strSQL & ", Tumor3Necrosis = '"& Cstr(Request.Form("txtTumor3Necrosis")) & "'"
					If Len(Request.Form("txtTumor4Size"))=0 Then
						strSQL = strSQL & ", Tumor4Size = Null"
					Else
						strSQL = strSQL & ", Tumor4Size = "& CDbl(Request.Form("txtTumor4Size"))
					End If
					If Len(Request.Form("txtTumor5Size"))=0 Then
						strSQL = strSQL & ", Tumor5Size = Null"
					Else
						strSQL = strSQL & ", Tumor5Size = "& CDbl(Request.Form("txtTumor5Size"))
					End If
					strSQL = strSQL & ", Tumor4Location = '"& Cstr(Request.Form("txtTumor4Location")) & "'"
					strSQL = strSQL & ", Tumor4Necrosis = '"& Cstr(Request.Form("txtTumor4Necrosis")) & "'"
					
					strSQL = strSQL & ", Tumor5Location = '"& Cstr(Request.Form("txtTumor5Location")) & "'"
					strSQL = strSQL & ", Tumor5Necrosis = '"& Cstr(Request.Form("txtTumor5Necrosis")) & "'"
					strSQL = strSQL & ", TumorWorstDiff = '"& Cstr(Request.Form("txtTumorWorstDiff")) & "'"
					strSQL = strSQL & ", TumorVascInv = '"& Cstr(Request.Form("txtTumorVascInv")) & "'"
					strSQL = strSQL & ", ExtrahepSpread = '"& Cstr(Request.Form("txtExtrahepSpread")) & "'"
					strSQL = strSQL & ", SatelliteLesion = '"& Cstr(Request.Form("txtSatelliteLesion")) & "'"
					strSQL = strSQL & ", LymphNodeInvolved = '"& Cstr(Request.Form("txtLymphNodeInvolved")) & "'"
					strSQL = strSQL & ", PretxHCC = '"& Cstr(Request.Form("txtPretxHCC")) & "'"
					If Len(Request.Form("txtHCCSurveillance"))>0 then
					        If Request.Form("txtHCCSurveillance") = 1 Then
					        strSQL = strSQL & ", HCCSurveillance = 1 "
					        end if
					        If Request.Form("txtHCCSurveillance") = 0 Then
					        strSQL = strSQL & ", HCCSurveillance = 0 "
				            End If
				    End IF  
				    If Len(Request.Form("txtSirolimusTreatmt"))>0 then      
				            If Request.Form("txtSirolimusTreatmt") = 1 Then
					        strSQL = strSQL & ", SirolimusTreatmt = 1 "
					        end if
					        If Request.Form("txtSirolimusTreatmt") = 0 Then
					        strSQL = strSQL & ", SirolimusTreatmt = 0 "
				            End If
				    End If        
				    If Len(Request.Form("txtTumorSup4point5"))>0 then
				            If Request.Form("txtTumorSup4point5") = 1 Then
					        strSQL = strSQL & ", TumorSup4point5 = 1 "
					        end if
					        If Request.Form("txtTumorSup4point5") = 0 Then
					        strSQL = strSQL & ", TumorSup4point5 = 0 "
				            End If
				    End If
				    If Len(Request.Form("txtTumor2Lobes"))>0 then
				            If Request.Form("txtTumor2Lobes") = 1 Then
					        strSQL = strSQL & ", Tumor2Lobes = 1 "
					        end if
					        If Request.Form("txtTumor2Lobes") = 0 Then
					        strSQL = strSQL & ", Tumor2Lobes = 0 "
				            End If
				    End IF    
				    If Len(Request.Form("txtMacroinvasion"))>0 then    
				            If Request.Form("txtMacroinvasion") = 1 Then
					        strSQL = strSQL & ", Macroinvasion = 1 "
					        end if
					        If Request.Form("txtMacroinvasion") = 0 Then
					        strSQL = strSQL & ", Macroinvasion = 0 "
				            End If
				    End IF
				    If Len(Request.Form("txtWellDiffTumor"))>0 then
				            If Request.Form("txtWellDiffTumor") = 1 Then
					        strSQL = strSQL & ", WellDiffTumor = 1 "
					        end if
					        If Request.Form("txtWellDiffTumor") = 0 Then
					        strSQL = strSQL & ", WellDiffTumor = 0 "
				            End If
				     End If       
				 				    
				    'calcul PCR Score
				    If Len(Request.Form("txtTumorSup4point5"))>0 and Len(Request.Form("txtTumor2Lobes"))>0 and Len(Request.Form("txtMacroinvasion"))>0 and Len(Request.Form("txtWellDiffTumor"))>0 then
				            Calcul4point5 = Request.Form("txtTumorSup4point5")
				            If Request.Form("txtTumor2Lobes") = 1 Then
				                 Calcul2lobes = 2
				            Else
				                 Calcul2lobes = 0
				            End If     
				            If Request.Form("txtMacroinvasion") = 1 Then
				                CalculMacro = 3
				            Else
				                CalculMacro = 0
				            End If      
				            If Request.Form("txtWellDiffTumor") = 1 Then
				                CalculDiff = -3
				            Else
				                CalculDiff = 0
				            End If    
				            CalculPCR =  Calcul4point5 + Calcul2lobes + CalculMacro + CalculDiff
				            strSQL = strSQL & ", PCRScore = '"& Cstr(CalculPCR) & "'"
				    Else
				      strSQL = strSQL & ", PCRScore = '"& Cstr(Request.Form("txtPCRScore")) & "'"
				    End If
				    strSQL = strSQL & ", ExplantPathBy='"& Cstr(UserRS("UserName"))&" "&Date&"' "
				    
				
					'Set the Where clause
					strSQL = strSQL & " Where (TxID =" & Request.Form("txtTxID")&") "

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
					
					If Request.Form("txtHCCSurveillance") = 1 Then
					
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					
					strSQL = strSQL & " Alert ='"&objRS2("Alert")&" HCC surveillance required. '"
					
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
					
					objRS2.Requery
					
					End If
					
					If Request.Form("txtSirolimusTreatmt") = 1 Then
					
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					
					strSQL = strSQL & " Alert ='"&objRS2("Alert")&" Sirolimus should be considered. '"
					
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
					
					End If
             End If   

			End If%>
			
			
		<%	If Request.Form("Action") = "SaveKidney" Then

				'Set required variables
				adCmdText = 1

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from Biopsy where BiopsyType='Kidney' and (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

				Do While not objRS1.EOF
				
			
				
				'Start building the SQL string to update insurance table
				strSQL = "UPDATE Biopsy SET "

				'Add the value to the SQL string
				strSQL = strSQL & "BiopsyDate = '"& Cstr(Request.Form("txtBiopsyDate"&objRS1("BiopsyID"))) & "'"

				If Len(Request.Form("txtPreHCT"&objRS1("BiopsyID")))>0 then
				strSQL = strSQL & ", PreHCT = '"& Cstr(Request.Form("txtPreHCT"&objRS1("BiopsyID"))) & "'"
				Else
				strSQL = strSQL & ", PreHCT = Null"
				End If
				If Len(Request.Form("txtPasses"&objRS1("BiopsyID")))>0 then
				strSQL = strSQL & ", Passes = '"& Cstr(Request.Form("txtPasses"&objRS1("BiopsyID"))) & "'"
				Else
				strSQL = strSQL & ", Passes = Null"
				End If

				strSQL = strSQL & ", PreBP = '"& Cstr(Request.Form("txtPreBP"&objRS1("BiopsyID"))) & "'"
				If Request.Form("txtHematoma"&objRS1("BiopsyID")) = 1 Then
					strSQL = strSQL & ", Hematoma = 1 "
				else
				strSQL = strSQL & ", Hematoma = 0 "	
				End If
				If Request.Form("txtAVF"&objRS1("BiopsyID")) = 1 Then
					strSQL = strSQL & ", AVF = 1 "
				else
				strSQL = strSQL & ", AVF = 0 "	
				End If
				If Request.Form("txtKRejection"&objRS1("BiopsyID")) = 1 Then
					strSQL = strSQL & ", KRejection = 1 "
					else
					strSQL = strSQL & ", KRejection = 0 "
				End If
				If Request.Form("txtTime0"&objRS1("BiopsyID")) = 1 Then
					strSQL = strSQL & ", Time0 = 1 "
					else
					strSQL = strSQL & ", Time0 = 0 "
				End If
				strSQL = strSQL & ", Comment = '"& Cstr(newstr(Request.Form("txtComment"&objRS1("BiopsyID"))))&"'"
				strSQL = strSQL & ", Diagnosis1 = '"& Cstr(newstr(Request.Form("txtDiagnosis1"&objRS1("BiopsyID"))))&"'"
				strSQL = strSQL & ", Diagnosis2 = '"& Cstr(newstr(Request.Form("txtDiagnosis2"&objRS1("BiopsyID"))))&"'"
				strSQL = strSQL & ", Diagnosis3 = '"& Cstr(newstr(Request.Form("txtDiagnosis3"&objRS1("BiopsyID"))))&"'"
				strSQL = strSQL & ", Diagnosis4 = '"& Cstr(newstr(Request.Form("txtDiagnosis4"&objRS1("BiopsyID"))))&"'"
				strSQL = strSQL & ", Nephrologist = '"& Cstr(newstr(Request.Form("txtNephrologist"&objRS1("BiopsyID"))))&"'"
				

				'Set the Where clause
				strSQL = strSQL & " Where (BiopsyID =" & objRS1("BiopsyID")&") "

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
				
				
				If Len(Request.Form("txtNewBiopsyDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Biopsy (PatientID, BiopsyType"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Kidney' "

					strInsert = strInsert & ", BiopsyDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewBiopsyDate"))&"' "

					If Len(Request.Form("txtNewPreHCT"))>0 Then
					strInsert = strInsert & ", PreHCT"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewPreHCT"))&"' "
					End If

					If Len(Request.Form("txtNewPasses"))>0 Then
					strInsert = strInsert & ", Passes"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewPasses"))&"' "
					End If


					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComment")))&"' "
				
					strInsert = strInsert & ", PreBP"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewPreBP"))&"' "
			

					strInsert = strInsert & ",Diagnosis1"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiagnosis1"))&"' "
			
					strInsert = strInsert & ",Diagnosis2"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiagnosis2"))&"' "
			
					strInsert = strInsert & ",Diagnosis3"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiagnosis3"))&"' "
					strInsert = strInsert & ",Diagnosis4"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiagnosis4"))&"' "
					
					strInsert = strInsert & ", Nephrologist"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewNephrologist")))&"' "
				
					If Request.Form("txtNewHematoma") = 1 Then
					strInsert = strInsert & ", Hematoma"
					strValues = strValues &", 1" 
					
					End If
					
					If Request.Form("txtNewAVF") = 1 Then
					strInsert = strInsert & ", AVF"
					strValues = strValues &", 1" 
					
					End If
					
					If Request.Form("txtNewKRejection") = 1 Then
					strInsert = strInsert & ", KRejection"
					strValues = strValues &", 1" 
					
					End If
					
					If Request.Form("txtNewTime0") = 1 Then
					strInsert = strInsert & ", Time0"
					strValues = strValues &", 1" 
					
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

				

			End If%>


					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
					<form action="biopsy.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Save">
					
					<%If BiopsyAccess then%>


					<input type=submit name=btnSubmit value="Save Liver Bx">
								<Input Type="reset" Value="Reset">

					<%End If%>
						<tr><td colspan="6"><font face="Arial Black">Liver Biopsy</font></td>
						</tr>
						<tr>
							<td width="12%" bgcolor="#dbdbdb">Date Occurred<font color="Red">*</font></td>
							<td align="center" width="12%" bgcolor="#dbdbdb">Grade</td>
							<td align="center" width="12%" bgcolor="#dbdbdb">Stage</td>
							<td align="center" width="14%" bgcolor="#dbdbdb">Rejection</td>
							<td align="center" width="30%" bgcolor="#dbdbdb">Steatosis</td>
							<td align="center" width="20%" bgcolor="#dbdbdb">Comments</td>
							<td align="center" width="20%" bgcolor="#dbdbdb">Confirmed by Pathologist</td>
						</tr>
					<%	Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Biopsy Where PatientID="&Request.QueryString("ID")&" and BiopsyType='Liver' order by BiopsyDate Desc" , oConn, 1, 3%>
					
						<tr>
							<td><input type=text name=txtNewLiverBiopsyDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewLiverFibrosisGrade>
											<Option value="">
											<Option value="0">0
											<Option value="1">1
											<Option value="2">2
											<Option value="3">3
											<Option value="4">4
											</Select>
											</td>
							<td align="center"><Select name=txtNewLiverFibrosisStage>
											<Option value="">
											<Option value="0">0
											<Option value="1">1
											<Option value="2">2
											<Option value="3">3
											<Option value="4">4
											</Select>
											</td>

							<td align="center"><Select name="txtNewLiverRejection">
											<Option value="">
											<Option value="None">None
											<Option value="Focal mild">Focal mild
											<Option value="Mild">Mild
											<Option value="Moderate">Moderate
											<Option value="Severe">Severe
											<Option value="Possible ductopenic">Possible ductopenic
											<Option value="Ductopenic">Ductopenic
											<Option value="Cannot rule out">Cannot rule out
										</Select></td>
							<td align="center"><Select name="txtNewLiverSteatosis">
											<Option value="">
											<Option value="None">None
											<Option value="Present">Present
									</Select><br>If Present then <input type=text name="txtNewLiverSteatosisPercent" size=4 maxlength=20>%</td>
							<td><textarea rows=3 cols=25 name="txtNewLiverComment"></textarea></td>
							<td align="center"><input type=checkbox name="txtNewConfirmed" value=1 >	</td>
						</tr>
						<%Do While not objRS1.EOF %>
						<%if objRS1("Confirmed") then%>
							<tr>
							<td><%=objRS1("BiopsyDate")%>&nbsp;</td>
							<td align="center"><%=objRS1("FibrosisGrade")%>&nbsp;</td>
							<td align="center"><%=objRS1("FibrosisStage")%>&nbsp;</td>

							<td align="center"><%=objRS1("Rejection")%>&nbsp;</td>
							<td align="center"><%=objRS1("Steatosis")%><%if Len(objRS1("SteatosisPercent"))>0 then response.write "<br>"&objRS1("SteatosisPercent")&"%"%>&nbsp;</td>
								<td align="center"><%=objRS1("Comment")%>&nbsp;</td>
							<td align="center">	<font face=Wingdings size=+1>ü</font><%=objRS1("ConfirmedBy")%>	&nbsp;	</td>
						</tr>
						<%Else%>
						<tr>
							<td><input type=text name=txtBiopsyDate<%=objRS1("BiopsyID")%> value="<%=objRS1("BiopsyDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name="txtFibrosisGrade<%=objRS1("BiopsyID")%>">
											<Option <% If objRS1("FibrosisGrade")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("FibrosisGrade")="0" Then Response.Write "Selected"%>>0
											<Option <% If objRS1("FibrosisGrade")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS1("FibrosisGrade")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS1("FibrosisGrade")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS1("FibrosisGrade")="4" Then Response.Write "Selected"%>>4
											</Select></td>
							<td align="center"><Select name="txtFibrosisStage<%=objRS1("BiopsyID")%>">
											<Option <% If objRS1("FibrosisStage")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("FibrosisStage")="0" Then Response.Write "Selected"%>>0
											<Option <% If objRS1("FibrosisStage")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS1("FibrosisStage")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS1("FibrosisStage")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS1("FibrosisStage")="4" Then Response.Write "Selected"%>>4
											</Select></td>

							<td align="center"><Select name="txtRejection<%=objRS1("BiopsyID")%>">
											<Option <% If objRS1("Rejection")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Rejection")="None" Then Response.Write "Selected"%>>None
											<Option <% If objRS1("Rejection")="Focal mild" Then Response.Write "Selected"%>>Focal mild
											<Option <% If objRS1("Rejection")="Mild" Then Response.Write "Selected"%>>Mild
											<Option <% If objRS1("Rejection")="Moderate" Then Response.Write "Selected"%>>Moderate
											<Option <% If objRS1("Rejection")="Severe" Then Response.Write "Selected"%>>Severe
											<Option <% If objRS1("Rejection")="Possible ductopenic" Then Response.Write "Selected"%>>Possible ductopenic
											<Option <% If objRS1("Rejection")="Ductopenic" Then Response.Write "Selected"%>>Ductopenic
											<Option <% If objRS1("Rejection")="Cannot rule out" Then Response.Write "Selected"%>>Cannot rule out
											</Select></td>
							<td align="center"><Select name="txtSteatosis<%=objRS1("BiopsyID")%>">
											<Option <% If objRS1("Steatosis")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Steatosis")="None" Then Response.Write "Selected"%>>None
											<Option <% If objRS1("Steatosis")="Present" Then Response.Write "Selected"%>>Present
									</Select><br>If Present then <input type=text name="txtSteatosisPercent<%=objRS1("BiopsyID")%>" value="<%=objRS1("SteatosisPercent")%>"  size=4 maxlength=20>%</td>
								<td align="center"><textarea rows=3 cols=25 name="txtComment<%=objRS1("BiopsyID")%>"><%=objRS1("Comment")%></textarea></td>
							<td align="center">
									<input type=checkbox name="txtConfirmed<%=objRS1("BiopsyID")%>" value=1 >
							
						</td>
						</tr>
						<%end If%>
						<%objRS1.MoveNext
						Loop
					objRS1.Close
					Set objRS1 = Nothing%>

					</table>
					</Form>
					<hr color="#191995">
					<%
					Set objRS= Server.CreateObject("ADODB.recordset")
					objRS.Open "Select * from max_adm.qLiverTransplants Where PatientID =" & Request.QueryString ("ID") &" order by TxDate desc ", Oconn, 1, 3
					
				If not objRS.EOF then %>
				
					<form action="biopsy.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="SaveExplant">
													
				<font face="Arial Black">UNOS Liver Recipient Explant Pathology</font>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<input type="hidden" name="txtTxID" value=<%=objRS("TxID")%>>
						<tr>
							<td colspan="3" bgcolor="#dbdbdb">Was evidence of HCC found in the explant?<font color="Red">*</font></td>
							<td ><input type=radio name=txtExplantHCC value="Yes" <% If objRS("ExplantHCC")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtExplantHCC value="No" <% If objRS("ExplantHCC")="No" Then Response.Write "CHECKED"%>> No
								</td>
							<td  bgcolor="#dbdbdb">Number of Tumors:</td>	
							<td><Select name=txtExplantTumors >
											<Option <% If objRS("ExplantTumors")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ExplantTumors")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("ExplantTumors")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("ExplantTumors")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("ExplantTumors")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("ExplantTumors")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("ExplantTumors")=">5" Then Response.Write "Selected"%>>>5
											<Option <% If objRS("ExplantTumors")="Infiltrative" Then Response.Write "Selected"%>>Infiltrative
											</Select></td>
						</tr>
						<tr></tr>
						<tr>
							<td width="17%"  bgcolor="#dbdbdb">Tumor#1 size:</td>
							<td width="16%"><input type=text name="txtTumor1Size" size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=5 value="<%=objRS("Tumor1Size")%>">cm.</td>
							<td width="12%" bgcolor="#dbdbdb">Location:</td>
							<td width="16%"><Select name=txtTumor1Location >
											<Option <% If objRS("Tumor1Location")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Tumor1Location")="Right Lobe" Then Response.Write "Selected"%>>Right Lobe
											<Option <% If objRS("Tumor1Location")="Left Lobe" Then Response.Write "Selected"%>>Left Lobe
											</Select>		</td>
							<td width="20%" bgcolor="#dbdbdb">Necrosis:</td>
							<td width="19%"><Select name=txtTumor1Necrosis >
											<Option <% If objRS("Tumor1Necrosis")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Tumor1Necrosis")="None" Then Response.Write "Selected"%>>None
											<Option <% If objRS("Tumor1Necrosis")="Incomplete" Then Response.Write "Selected"%>>Incomplete
											<Option <% If objRS("Tumor1Necrosis")="Complete" Then Response.Write "Selected"%>>Complete
											</Select></td>
						</tr>	
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Tumor#2 size:</td>
							<td ><input type=text name="txtTumor2Size" size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=5 value="<%=objRS("Tumor2Size")%>">cm.</td>
							<td  bgcolor="#dbdbdb">Location:</td>
							<td ><Select name=txtTumor2Location >
											<Option <% If objRS("Tumor2Location")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Tumor2Location")="Right Lobe" Then Response.Write "Selected"%>>Right Lobe
											<Option <% If objRS("Tumor2Location")="Left Lobe" Then Response.Write "Selected"%>>Left Lobe
											</Select>		</td>
							<td  bgcolor="#dbdbdb">Necrosis:</td>
							<td ><Select name=txtTumor2Necrosis >
											<Option <% If objRS("Tumor2Necrosis")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Tumor2Necrosis")="None" Then Response.Write "Selected"%>>None
											<Option <% If objRS("Tumor2Necrosis")="Incomplete" Then Response.Write "Selected"%>>Incomplete
											<Option <% If objRS("Tumor2Necrosis")="Complete" Then Response.Write "Selected"%>>Complete
											</Select></td>
						</tr>	
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Tumor#3 size:</td>
							<td ><input type=text name="txtTumor3Size" size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=5 value="<%=objRS("Tumor3Size")%>">cm.</td>
							<td  bgcolor="#dbdbdb">Location:</td>
							<td ><Select name=txtTumor3Location >
											<Option <% If objRS("Tumor3Location")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Tumor3Location")="Right Lobe" Then Response.Write "Selected"%>>Right Lobe
											<Option <% If objRS("Tumor3Location")="Left Lobe" Then Response.Write "Selected"%>>Left Lobe
											</Select>		</td>
							<td  bgcolor="#dbdbdb">Necrosis:</td>
							<td ><Select name=txtTumor3Necrosis >
											<Option <% If objRS("Tumor3Necrosis")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Tumor3Necrosis")="None" Then Response.Write "Selected"%>>None
											<Option <% If objRS("Tumor3Necrosis")="Incomplete" Then Response.Write "Selected"%>>Incomplete
											<Option <% If objRS("Tumor3Necrosis")="Complete" Then Response.Write "Selected"%>>Complete
											</Select></td>
						</tr>	
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Tumor#4 size:</td>
							<td ><input type=text name="txtTumor4Size" size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=5 value="<%=objRS("Tumor4Size")%>">cm.</td>
							<td  bgcolor="#dbdbdb">Location:</td>
							<td ><Select name=txtTumor4Location >
											<Option <% If objRS("Tumor4Location")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Tumor4Location")="Right Lobe" Then Response.Write "Selected"%>>Right Lobe
											<Option <% If objRS("Tumor4Location")="Left Lobe" Then Response.Write "Selected"%>>Left Lobe
											</Select>		</td>
							<td  bgcolor="#dbdbdb">Necrosis:</td>
							<td ><Select name=txtTumor4Necrosis >
											<Option <% If objRS("Tumor4Necrosis")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Tumor4Necrosis")="None" Then Response.Write "Selected"%>>None
											<Option <% If objRS("Tumor4Necrosis")="Incomplete" Then Response.Write "Selected"%>>Incomplete
											<Option <% If objRS("Tumor4Necrosis")="Complete" Then Response.Write "Selected"%>>Complete
											</Select></td>
						</tr>	
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Tumor#5 size:</td>
							<td ><input type=text name="txtTumor5Size" size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=5 value="<%=objRS("Tumor5Size")%>">cm.</td>
							<td  bgcolor="#dbdbdb">Location:</td>
							<td ><Select name=txtTumor5Location >
											<Option <% If objRS("Tumor5Location")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Tumor5Location")="Right Lobe" Then Response.Write "Selected"%>>Right Lobe
											<Option <% If objRS("Tumor5Location")="Left Lobe" Then Response.Write "Selected"%>>Left Lobe
											</Select>		</td>
							<td  bgcolor="#dbdbdb">Necrosis:</td>
							<td ><Select name=txtTumor5Necrosis >
											<Option <% If objRS("Tumor5Necrosis")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Tumor5Necrosis")="None" Then Response.Write "Selected"%>>None
											<Option <% If objRS("Tumor5Necrosis")="Incomplete" Then Response.Write "Selected"%>>Incomplete
											<Option <% If objRS("Tumor5Necrosis")="Complete" Then Response.Write "Selected"%>>Complete
											</Select></td>
						</tr>	
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Worst Tumor Differentiation:</td>
							<td ><Select name=txtTumorWorstDiff >
											<Option <% If objRS("TumorWorstDiff")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TumorWorstDiff")="Well" Then Response.Write "Selected"%>>Well
											<Option <% If objRS("TumorWorstDiff")="Moderate" Then Response.Write "Selected"%>>Moderate
											<Option <% If objRS("TumorWorstDiff")="Poor" Then Response.Write "Selected"%>>Poor
											<Option <% If objRS("TumorWorstDiff")="Complete Tumor Necrosis" Then Response.Write "Selected"%>>Complete Tumor Necrosis
											</Select>		</td>
							<td  bgcolor="#dbdbdb">Vascular Invasion:</td>
							<td ><Select name=txtTumorVascInv >
											<Option <% If objRS("TumorVascInv")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TumorVascInv")="None" Then Response.Write "Selected"%>>None
											<Option <% If objRS("TumorVascInv")="Microvascular" Then Response.Write "Selected"%>>Microvascular
											<Option <% If objRS("TumorVascInv")="Macrovascular" Then Response.Write "Selected"%>>Macrovascular
											</Select></td>
							<td bgcolor="#dbdbdb">Lymph Node Involvement?</td>
							<td ><input type=radio name=txtLymphNodeInvolved value="Yes" <% If objRS("LymphNodeInvolved")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtLymphNodeInvolved value="No" <% If objRS("LymphNodeInvolved")="No" Then Response.Write "CHECKED"%>> No
								</td>				
						</tr>	
						<tr></tr>
						<tr>
						<td bgcolor="#dbdbdb">Other Extrahepatic Spread?</td>
							<td ><input type=radio name=txtExtrahepSpread value="Yes" <% If objRS("ExtrahepSpread")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtExtrahepSpread value="No" <% If objRS("ExtrahepSpread")="No" Then Response.Write "CHECKED"%>> No
								</td>
						<td bgcolor="#dbdbdb">Satellite Lesions?</td>
							<td ><input type=radio name=txtSatelliteLesion value="Yes" <% If objRS("SatelliteLesion")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtSatelliteLesion value="No" <% If objRS("SatelliteLesion")="No" Then Response.Write "CHECKED"%>> No
								</td>
						<td bgcolor="#dbdbdb">Pre-tx Treatment for HCC?</td>
							<td ><input type=radio name=txtPretxHCC value="Yes" <% If objRS("PretxHCC")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtPretxHCC value="No" <% If objRS("PretxHCC")="No" Then Response.Write "CHECKED"%>> No
								</td>
												
						</tr>	
						<tr><td colspan="4"><b>HCC SCORING SYSTEM</b></td></tr>
						<tr>
						<td bgcolor="#dbdbdb">Tumor>=4.5cm:</td>
							<td ><input type=radio name=txtTumorSup4point5 value=1 <% If objRS("TumorSup4point5") Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtTumorSup4point5 value=0 <% If objRS("TumorSup4point5")=False Then Response.Write "CHECKED"%>> No
								</td>
						    <td bgcolor="#dbdbdb" colspan="2">Requires HCC Surveillance?</td>
							<td colspan="2"><input type=radio name=txtHCCSurveillance value=1 <% If objRS("HCCSurveillance") Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtHCCSurveillance value=0 <% If objRS("HCCSurveillance")=0 Then Response.Write "CHECKED"%>> No
								</td>
								
						</tr>
						<tr></tr>
						<tr>
						<td bgcolor="#dbdbdb">Tumor in both lobes:</td>
							<td ><input type=radio name=txtTumor2Lobes value=1 <% If objRS("Tumor2Lobes") Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtTumor2Lobes value=0 <% If objRS("Tumor2Lobes")=False Then Response.Write "CHECKED"%>> No
								</td>
						    <td bgcolor="#dbdbdb" colspan="2">Should Sirolimus be considered?</td>
							<td colspan="2"><input type=radio name=txtSirolimusTreatmt value=1 <% If objRS("SirolimusTreatmt") Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtSirolimusTreatmt value=0 <% If not objRS("SirolimusTreatmt") Then Response.Write "CHECKED"%>> No
								</td>
								
						</tr>	
						<tr></tr>
						
						<tr>
						<td bgcolor="#dbdbdb">Macroinvasion:</td>
							<td ><input type=radio name=txtMacroinvasion value=1 <% If objRS("Macroinvasion") Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtMacroinvasion value=0 <% If  objRS("Macroinvasion")=False Then Response.Write "CHECKED"%>> No
								</td>
						    <td  colspan="4"></td>
								
						</tr>	
						<tr></tr>
						<tr>
						<td bgcolor="#dbdbdb">Only weel-differentiated tumor grade:</td>
							<td ><input type=radio name=txtWellDiffTumor value=1 <% If objRS("WellDiffTumor") Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtWellDiffTumor value=0 <% If objRS("WellDiffTumor")=False Then Response.Write "CHECKED"%>> No
								</td>
						    <td  colspan="4"></td>
								
						</tr>	
						<tr></tr>
						<tr>
						<td bgcolor="#dbdbdb">PCR Score:</td>
							<td ><input type=text name="txtPCRScore" size=5  maxlength=50 value="<%=objRS("PCRScore")%>"></td>
						    <td colspan="4" align="right"><i><%If len(objRS("ExplantPathBy"))>0 then response.write "Last saved by: "&objRS("ExplantPathBy") %></i></td>
								
						</tr>					
					</Table>
					
					<hr />
					<%If BiopsyAccess then%>
					<input type=submit name=btnSubmit value="Save UNOS Explant">
								<Input Type="reset" Value="Reset">
				    <%end if %>
					
					
					<%
					End If 
					
					objRS.Close
					Set objRS = Nothing %>
					
					</form>
					<hr color="#191995">
				<%	Set objRS = Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select TxDate, ReferralID, LiverType, KidneyType, PancreasType From Transplants Where Len(KidneyType)>0 and PatientID="&Request.QueryString("ID")&" order by TxDate Desc" , oConn, 1, 3
				Diagnosis1=" "
				Diagnosis2=" "
			If not objRS.EOF then
				Set objRS3 = Server.CreateObject("ADODB.Recordset")
					
						strSQL3 = "Select KPrimDx, PPrimDx, KPrimDxSpecify, PPrimDxSpecify from PreTxKPClinical Where (ReferralID =" & objRS("ReferralID")&")"
						objRS3.Open strSQL3, Oconn, 1, 3
						If not objRS3.EOF then
						Diagnosis1=objRS3("KPrimDx")&" "&objRS3("KPrimDxSpecify")
						Diagnosis2=objRS3("PPrimDx")&" "&objRS3("PPrimDxSpecify")
						End If
					
							
				objRS3.Close
				Set objRS3 = Nothing%>

				<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr> <td><p>Kidney Tx Date: <font color="Red"><%=objRS("TxDate")%></font></p></td>
							<td><p>Days from Tx: <font color="Red"><%=Date-objRS("TxDate")%></font></p></td>
							<td><p>Diagnosis: <font color="Red"><%=Diagnosis1&" "&Diagnosis2%></font></p></td>
					</tr>
					</table>

			
				<hr color="#191995">


			<%End IF

			objRS.Close
			Set objRS = Nothing%>

<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
					<form action="biopsy.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
									<input type="hidden" name="Action" value="SaveKidney" ID="Hidden1">
					
					<%If BiopsyAccess then%>


					<input type=submit name=btnSubmit value="Save Kidney" ID="Submit1">
								<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset1">

					<%End If%>
						<tr><td colspan="6"><font face="Arial Black">Kidney Biopsy</font></td>
						</tr>
						<tr>
							<td width="10%" bgcolor="#dbdbdb">Date Occurred<font color="Red">*</font></td>
							<td align="center" width="10%" bgcolor="#dbdbdb">HCT Pre</td>
							<td align="center" width="10%" bgcolor="#dbdbdb">BP Pre</td>
							<td align="center" width="10%" bgcolor="#dbdbdb"># Passes</td>
							<td align="center" width="10%" bgcolor="#dbdbdb">Hematoma</td>
							<td align="center" width="10%" bgcolor="#dbdbdb">AVF</td>
							<td align="center" width="14%" bgcolor="#dbdbdb">Rejection</td>
							<td align="center" width="10%" bgcolor="#dbdbdb">Time 0</td>
							<td align="center" width="20%" bgcolor="#dbdbdb">Diagnosis</td>
							<td align="center" width="10%" bgcolor="#dbdbdb">MD</td>
							<td align="center" width="10%" bgcolor="#dbdbdb">Comments</td>
							
						</tr>
					<%	Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Biopsy Where PatientID="&Request.QueryString("ID")&" and BiopsyType='Kidney' order by BiopsyDate Desc" , oConn, 1, 3%>
					
						<tr>
							<td><input type=text name=txtNewBiopsyDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text1"></td>
							<td align="center"><input type=text name="txtNewPreHCT" size=4 maxlength=20 ID="Text5"></td>
							<td align="center"><input type=text name="txtNewPreBP" size=4 maxlength=20 ID="Text6"></td>
							<td align="center"><Select name=txtNewPasses ID="Select1">
											<Option value="">
											<Option value="0">0
											<Option value="1">1
											<Option value="2">2
											<Option value="3">3
											<Option value="4">4
											</Select>
											</td>
							<td align="center"><input type=checkbox name="txtNewHematoma" value=1 ID="Checkbox3">	</td>				
							<td align="center"><input type=checkbox name="txtNewAVF" value=1 ID="Checkbox4">	</td>				
							<td align="center"><input type=checkbox name="txtNewKRejection" value=1 ID="Checkbox1">	</td>				
							
							<td align="center"><input type=checkbox name="txtNewTime0" value=1 ID="Checkbox6">	</td>				
							<td align="center">			
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Diagnosis from PathDiagnosis ORDER BY Diagnosis", Oconn, 1, 3
								%>
							<select name="txtNewDiagnosis1" ID="Select4">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Diagnosis")%>" >
							<%=objRS3("Diagnosis")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select>
									<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Diagnosis from PathDiagnosis ORDER BY Diagnosis", Oconn, 1, 3
								%>
							<select name="txtNewDiagnosis2" ID="Select2">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Diagnosis")%>" >
							<%=objRS3("Diagnosis")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Diagnosis from PathDiagnosis ORDER BY Diagnosis", Oconn, 1, 3
								%>
							<select name="txtNewDiagnosis3" ID="Select9">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Diagnosis")%>" >
							<%=objRS3("Diagnosis")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Diagnosis from PathDiagnosis ORDER BY Diagnosis", Oconn, 1, 3
								%>
							<select name="txtNewDiagnosis4" ID="Select3">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Diagnosis")%>" >
							<%=objRS3("Diagnosis")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select>
							</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name from Attendings ORDER BY Name", Oconn, 1, 3
								%>
							<td align="center"><select name="txtNewNephrologist" >
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Name")%>" >
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>	
							<td><textarea rows=3 cols=25 name="txtNewComment" ID="Textarea1"></textarea></td>
								
						</tr>
						<%Do While not objRS1.EOF %>
						
						<tr>
							<td><input type=text name=txtBiopsyDate<%=objRS1("BiopsyID")%> value="<%=objRS1("BiopsyDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text3"></td>
							<td align="center"><input type=text name="txtPreHCT<%=objRS1("BiopsyID")%>" value="<%=objRS1("PreHCT")%>" size=4 maxlength=20 ID="Text2"></td>
							<td align="center"><input type=text name="txtPreBP<%=objRS1("BiopsyID")%>" value="<%=objRS1("PreBP")%>" size=4 maxlength=20 ID="Text7"></td>
							<td align="center"><Select name=txtPasses<%=objRS1("BiopsyID")%> >
											<Option <% If objRS1("Passes")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Passes")="0" Then Response.Write "Selected"%>>0
											<Option <% If objRS1("Passes")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS1("Passes")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS1("Passes")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS1("Passes")="4" Then Response.Write "Selected"%>>4
											</Select>
											</td>
							<td align="center"><input type=checkbox name="txtHematoma<%=objRS1("BiopsyID")%>" value=1 <% If objRS1("Hematoma") Then Response.Write "CHECKED"%>>	</td>				
							<td align="center"><input type=checkbox name="txtAVF<%=objRS1("BiopsyID")%>" value=1 <% If objRS1("AVF") Then Response.Write "CHECKED"%>>	</td>				
							<td align="center"><input type=checkbox name="txtKRejection<%=objRS1("BiopsyID")%>" value=1 <% If objRS1("KRejection") Then Response.Write "CHECKED"%> ID="Checkbox2">	</td>	
						
							<td align="center"><input type=checkbox name="txtTime0<%=objRS1("BiopsyID")%>" value=1 <% If objRS1("Time0") Then Response.Write "CHECKED"%>>	</td>				
							<td align="center">			
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Diagnosis from PathDiagnosis ORDER BY Diagnosis", Oconn, 1, 3
								%>
							<select name="txtDiagnosis1<%=objRS1("BiopsyID")%>" ID="Select5">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Diagnosis")%>" <% If objRS1("Diagnosis1")=objRS3("Diagnosis") Then Response.Write "Selected"%>>
							<%=objRS3("Diagnosis")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select>
									<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Diagnosis from PathDiagnosis ORDER BY Diagnosis", Oconn, 1, 3
								%>
							<select name="txtDiagnosis2<%=objRS1("BiopsyID")%>" ID="Select6">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Diagnosis")%>" <% If objRS1("Diagnosis2")=objRS3("Diagnosis") Then Response.Write "Selected"%>>
							<%=objRS3("Diagnosis")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Diagnosis from PathDiagnosis ORDER BY Diagnosis", Oconn, 1, 3
								%>
							<select name="txtDiagnosis3<%=objRS1("BiopsyID")%>" >
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Diagnosis")%>" <% If objRS1("Diagnosis3")=objRS3("Diagnosis") Then Response.Write "Selected"%>>
							<%=objRS3("Diagnosis")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Diagnosis from PathDiagnosis ORDER BY Diagnosis", Oconn, 1, 3
								%>
							<select name="txtDiagnosis4<%=objRS1("BiopsyID")%>" ID="Select7">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Diagnosis")%>" <% If objRS1("Diagnosis4")=objRS3("Diagnosis") Then Response.Write "Selected"%>>
							<%=objRS3("Diagnosis")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name from Attendings ORDER BY Name", Oconn, 1, 3
								%>
							<td align="center"><select name="txtNephrologist<%=objRS1("BiopsyID")%>" ID="Select10">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Name")%>" <% If objRS1("Nephrologist")=objRS3("Name") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>	
							<td align="center"><textarea rows=3 cols=25 name="txtComment<%=objRS1("BiopsyID")%>" ID="Textarea2"><%=objRS1("Comment")%></textarea></td>
								</tr>
						
						<%objRS1.MoveNext
						Loop
					objRS1.Close
					Set objRS1 = Nothing%>

					</table>
					<br>
					

					</form>



				<%	'Close and dereference database objects
				
				UserRS.Close
					Set UserRS=Nothing
					UserRS1.Close
					Set UserRS1=Nothing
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

