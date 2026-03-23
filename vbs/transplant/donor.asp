
<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">

<SCRIPT LANGUAGE="JavaScript">


        function formvalidationkidney(thisform)
		{
		with (thisform)
		{
		var radioObj = thisform.txtKHighRiskDonorViral 
		var len = radioObj.length
		var chosen = null;
		
		
		for (i = 0; i <len; i++){
		if (radioObj[i].checked){
		    chosen = radioObj[i].value
		    }
		}
		if  (chosen == null){
		alert("Data not saved. High Risk Donor not answered")
		}    
				
		}
		}

		function formvalidationliver(thisform)
		{
		with (thisform)
		{
		var radioObj = thisform.txtLHighRiskDonorViral 
		var len = radioObj.length
		var chosen = null;
		var radioVessel = thisform.txtLDonorVesselUsed 
		var len = radioVessel.length
		var chosenvessel = null;
		
		for (i = 0; i <len; i++){
		if (radioObj[i].checked){
		    chosen = radioObj[i].value
		    }
		}
		if  (chosen == null){
		alert("Data not saved. High Risk Donor not answered")
		}    
		for (i = 0; i <len; i++){
		if (radioVessel[i].checked){
		    chosenvessel = radioVessel[i].value
		    }
		}
		if  (chosenvessel == null){
		alert("Data not saved. Donor Vessel Used From Same Donor not answered")
		} 
		
		}
		}

        function formvalidationintestine(thisform)
		{
		with (thisform)
		{
		var radioObj = thisform.txtIHighRiskDonorViral 
		var len = radioObj.length
		var chosen = null;
		var radioVessel = thisform.txtIDonorVesselUsed 
		var len = radioVessel.length
		var chosenvessel = null;
		
		for (i = 0; i <len; i++){
		if (radioObj[i].checked){
		    chosen = radioObj[i].value
		    }
		}
		if  (chosen == null){
		alert("Data not saved. High Risk Donor not answered. ")
		}    
		for (i = 0; i <len; i++){
		if (radioVessel[i].checked){
		    chosenvessel = radioVessel[i].value
		    }
		}
		if  (chosenvessel == null){
		alert("Data not saved. Donor Vessel Used From Same Donor not answered")
		}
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
					Dim idonor
					Dim oConn
					Dim strValues
					Dim strSQL
					
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim myMail
					Dim objParm2
					Dim objParm3
					Dim objParm4
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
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
					Dim UserRS1
					
					Dim FullAccess
					FullAccess= False
					Set UserRS1=Server.CreateObject("ADODB.recordset")
					Set UserRS1 = oConn.Execute("SELECT * FROM Attendings WHERE UserLogin = '" &Session("user_id")& "' and Surgeon = 1 and Inactive = 0")
                    
                    If not UserRS1.EOF then
                    FullAccess= True
                    End if
					UserRS1.Close
					Set UserRS1=Nothing
					
					If Session("user_id")="mpeccoud" or Session("user_id")="kamis" or Session("user_id")="arich" or Session("user_id")="kwicks"  then
					FullAccess= True
					End If
					
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					

' *******************************************************************************************************
' * Step1: Display the donor data of a selected Liver Recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" and objRS2("Organ")="Liver" Then
		'Update requested from donor.asp'
			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1
				If Request.Form("txtConsentStoreVessel")="Yes" then

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from VesselStorage where OrganDonatedTxID="&Request.QueryString ("Tx")&"  ", oConn, 1, 3

					Do While not objRS1.EOF

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE VesselStorage SET "

						'Add the value to the SQL string
						strSQL = strSQL & " Vessel = '"& Cstr(Request.Form("txtVessel"&objRS1("VesselID")))&"'"

						If Len(Request.Form("txtStorageDate"&objRS1("VesselID")))=0 Then
							strSQL = strSQL & ", StorageDate = Null"
						Else
							strSQL = strSQL & ", StorageDate = '"& Cstr(Request.Form("txtStorageDate"&objRS1("VesselID")))&"'"
						End If

						strSQL = strSQL & ", OtherVessel = '"& Cstr(Request.Form("txtOtherVessel"&objRS1("VesselID")))&"'"
						strSQL = strSQL & ", Label = '"& Cstr(newstr(Request.Form("txtLabel"&objRS1("VesselID"))))&"'"
						
						strSQL = strSQL & ", PreservationFluid = '"& Cstr(newstr(Request.Form("txtPreservationFluid"&objRS1("VesselID"))))&"'"
						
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
					objRS1.MoveNext
					Loop


					If Len(Request.Form("txtNewVessel"))>0 and Len(Request.Form("txtNewStorageDate"))>0 and Len(Request.Form("txtLCadaverUNOSID"))>0 Then

						'Start building the SQL string
						strInsert = "Insert into VesselStorage (UNOSID, Vessel, OrganDonated, OrganDonatedTxID, Location"
						strValues = "Values ('"&CStr(Request.Form("txtLCadaverUNOSID"))&"', '" & Cstr(Request.Form("txtNewVessel"))&"','Liver', '"&Cstr(Request.QueryString ("Tx"))&"' ,'OR Refrigerator' "

						If Len(Request.Form("txtNewStorageDate"))>0 Then
						strInsert = strInsert & ", StorageDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewStorageDate"))&"' "
						End If

						strInsert = strInsert & ", OtherVessel"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherVessel"))&"' "


						strInsert = strInsert & ", Label"
						If Len(Request.Form("txtNewLabel"))>0 then
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewLabel")))&"' "
						Else
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtLCadaverUNOSID")))&"' "
						End If

						strInsert = strInsert & ", PreservationFluid"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewPreservationFluid")))&"' "
					
						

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
						
						If Len(Request.Form("txtNewVessel2"))>0 and Len(Request.Form("txtNewStorageDate2"))>0  and Len(Request.Form("txtLCadaverUNOSID"))>0 Then

						'Start building the SQL string
						strInsert = "Insert into VesselStorage (UNOSID, Vessel, OrganDonated, OrganDonatedTxID, Location"
						strValues = "Values ('"&CStr(Request.Form("txtLCadaverUNOSID"))&"', '" & Cstr(Request.Form("txtNewVessel2"))&"','Liver', '"&Cstr(Request.QueryString ("Tx"))&"' ,'OR Refrigerator' "

						If Len(Request.Form("txtNewStorageDate2"))>0 Then
						strInsert = strInsert & ", StorageDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewStorageDate2"))&"' "
						End If

						

						strInsert = strInsert & ", Label"
						If Len(Request.Form("txtNewLabel2"))>0 then
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewLabel2")))&"' "
						Else
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtLCadaverUNOSID")))&"' "
						End If

						strInsert = strInsert & ", PreservationFluid"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewPreservationFluid2")))&"' "
					
						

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
                        
                        objRS1.Close
					Set objRS1 = Nothing
					End If



				If Request.Form("LType")="Cadaveric Whole" or Request.Form("LType")="Orthotopic Cadaveric Whole" or Request.Form("LType")="Heterotopic Cadaveric Whole" Then

					'Set required variables
					adCmdText = 1
					
					
					If Len(Request.Form("txtLCheck1"))>0 and Len(Request.Form("txtLCheck2"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Donor/Recipient ABO Compatibility','"&Cstr(objRS2("TxDate"))&"', '"& Cstr(Request.Form("txtLCheck1"))&" and "& Cstr(Request.Form("txtLCheck2"))&"','"&  Cstr(Request.Form("txtLCheckDate")) & "'   "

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
						
					ElseIf Len(Request.Form("txtLCheck1"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Donor/Recipient ABO Compatibility','"&Cstr(objRS2("TxDate"))&"', '"& Cstr(Request.Form("txtLCheck1"))&"','"&  Cstr(Request.Form("txtLCheckDate")) & "'   "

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
						
					ElseIf Len(Request.Form("txtLCheck2"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Donor/Recipient ABO Compatibility','"&Cstr(objRS2("TxDate"))&"', '"& Cstr(Request.Form("txtLCheck2"))&"','"&  Cstr(Request.Form("txtLCheckDate")) & "'   "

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
					
					

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxLClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", LCadaverName = '"& Cstr(Request.Form("txtLCadaverName")) & "'"
					strSQL = strSQL & ", LCadaverUNOSID = '"& Cstr(Request.Form("txtLCadaverUNOSID")) & "'"
					strSQL = strSQL & ", LMatchID = '"& Cstr(Request.Form("txtLMatchID")) & "'"
					strSQL = strSQL & ", LDistance = '"& Cstr(Request.Form("txtLDistance")) & "'"
					If Len(Request.Form("txtLHeight"))=0 Then
						
						If Len(Request.Form("txtinLHeight"))=0 Then
						strSQL = strSQL & ", inLHeight = Null"
						Else
						strSQL = strSQL & ", inLHeight = "& CInt(Request.Form("txtinLHeight"))
						End If
					    If Len(Request.Form("txtftLHeight"))=0 Then
						strSQL = strSQL & ", ftLHeight = Null"
					    Else
						strSQL = strSQL & ", ftLHeight = "& CInt(Request.Form("txtftLHeight"))
					    End If
					    IF Len(Request.Form("txtftLHeight"))>0 or Len(Request.Form("txtinLHeight"))>0 then
					    strSQL = strSQL & ", LHeight = " &CInt(((Request.Form("txtftLHeight") * 12)+ Request.Form("txtinLHeight")) * 2.54)
					    else
					    strSQL = strSQL & ", LHeight = Null"
					    End If 
					Else
						strSQL = strSQL & ", LHeight = "& CInt(Request.Form("txtLHeight"))
					    If Len(Request.Form("txtinLHeight"))=0 Then
						strSQL = strSQL & ", inLHeight = " &CInt(((Request.Form("txtLHeight") /30.48)-Fix(Request.Form("txtLHeight") / 30.48))*12)
						Else
						strSQL = strSQL & ", inLHeight = "& CInt(Request.Form("txtinLHeight"))
						End If
					    If Len(Request.Form("txtftLHeight"))=0 Then
						strSQL = strSQL & ", ftLHeight = " &CInt(Fix(Request.Form("txtLHeight") / 30.48))
					    Else
						strSQL = strSQL & ", ftLHeight = "& CInt(Request.Form("txtftLHeight"))
					    End If
					End If
					If Len(Request.Form("txtLAge"))=0 Then
						strSQL = strSQL & ", LAge = Null"
					Else
						strSQL = strSQL & ", LAge = "& CInt(Request.Form("txtLAge"))
					End If
					strSQL = strSQL & ", LGender = '"& Cstr(Request.Form("txtLGender")) & "'"
					strSQL = strSQL & ", LRace = '"& Cstr(Request.Form("txtLRace")) & "'"
					If Len(Request.Form("txtLWeight"))=0 Then
						
						If Len(Request.Form("txtlbsLWeight"))=0 Then
						strSQL = strSQL & ", LWeight = Null"
						strSQL = strSQL & ", lbsLWeight = Null"
						Else
						strSQL = strSQL & ", LWeight = " &CDbl(Request.Form("txtlbsLWeight")/2.2)
						strSQL = strSQL & ", lbsLWeight = "& CInt(Request.Form("txtlbsLWeight"))
						End If
					Else
						strSQL = strSQL & ", LWeight = "& CDbl(Request.Form("txtLWeight"))
                        strSQL = strSQL & ", lbsLWeight = " &CInt(Request.Form("txtLWeight")*2.2)
					End If
					strSQL = strSQL & ", LiverBiopsied = '"& Cstr(Request.Form("txtLiverBiopsied")) & "'"
					If Len(Request.Form("txtFat"))=0 Then
						strSQL = strSQL & ", Fat = Null"
					Else
						strSQL = strSQL & ", Fat = "& CInt(Request.Form("txtFat"))
					End If
					strSQL = strSQL & ", Fibrosis = '"& Cstr(Request.Form("txtFibrosis")) & "'"
					strSQL = strSQL & ", Lymphocyte = '"& Cstr(Request.Form("txtLymphocyte")) & "'"

					strSQL = strSQL & ", LABO = '"& Cstr(Request.Form("txtLABO")) & "'"
					strSQL = strSQL & ", LRh = '"& Cstr(Request.Form("txtLRh")) & "'"
					If Len(Request.Form("txtLCheck1"))>0 then
					strSQL = strSQL & ", LCheck1 = '"& Cstr(Request.Form("txtLCheck1")) & "'"
					End If
					If Len(Request.Form("txtLCheck2"))>0 then
					strSQL = strSQL & ", LCheck2 = '"& Cstr(Request.Form("txtLCheck2")) & "'"
					End IF
					If Len(Request.Form("txtLCheckDate"))>0 then
					strSQL = strSQL & ", LCheckDate = '"&  Cstr(Request.Form("txtLCheckDate")) & "'"
					End IF
					strSQL = strSQL & ", LHLAA1 = '"& Cstr(Request.Form("txtLHLAA1")) & "'"
					strSQL = strSQL & ", LHLAA2 = '"& Cstr(Request.Form("txtLHLAA2")) & "'"
					strSQL = strSQL & ", LHLAB1 = '"& Cstr(Request.Form("txtLHLAB1")) & "'"
					strSQL = strSQL & ", LHLAB2 = '"& Cstr(Request.Form("txtLHLAB2")) & "'"
					strSQL = strSQL & ", LHLADR1 = '"& Cstr(Request.Form("txtLHLADR1")) & "'"
					strSQL = strSQL & ", LHLADR2 = '"& Cstr(Request.Form("txtLHLADR2")) & "'"
					strSQL = strSQL & ", LHLADR345_1 = '"& Cstr(Request.Form("txtLHLADR345_1")) & "'"
					strSQL = strSQL & ", LHLADR345_2 = '"& Cstr(Request.Form("txtLHLADR345_2")) & "'"
					strSQL = strSQL & ", LCMV = '"& Cstr(Request.Form("txtLCMV")) & "'"
					strSQL = strSQL & ", LHCV = '"& Cstr(Request.Form("txtLHCV")) & "'"
					strSQL = strSQL & ", LHCVNAT = '"& Cstr(Request.Form("txtLHCVNAT")) & "'"
					strSQL = strSQL & ", LEBV = '"& Cstr(Request.Form("txtLEBV")) & "'"
					strSQL = strSQL & ", LHBcAbV = '"& Cstr(Request.Form("txtLHBcAbV")) & "'"
					strSQL = strSQL & ", LHBsAgV = '"& Cstr(Request.Form("txtLHBsAgV")) & "'"
					strSQL = strSQL & ", LHBsAbV = '"& Cstr(Request.Form("txtLHBsAbV")) & "'"
					strSQL = strSQL & ", LRPR = '"& Cstr(Request.Form("txtLRPR")) & "'"
					strSQL = strSQL & ", LHIV = '"& Cstr(Request.Form("txtLHIV")) & "'"
					strSQL = strSQL & ", LHighRiskDonorViral = '"& Cstr(Request.Form("txtLHighRiskDonorViral")) & "'"
					If Request.Form("txtBrainDeath") = 1 Then
					strSQL = strSQL & ", BrainDeath = 1 "
					Else
					strSQL = strSQL & ", BrainDeath = 0 "
					End If
					strSQL = strSQL & ", DonorDeath = '"& Cstr(Request.Form("txtDonorDeath")) & "'"
					strSQL = strSQL & ", DonorDeathOther = '"& Cstr(Request.Form("txtDonorDeathOther")) & "'"
					strSQL = strSQL & ", LDonorTest = '"& Cstr(newstr(Request.Form("txtLDonorTest"))) & "'"
					
					If Request.Form("txtAsystole") = 1 Then
					strSQL = strSQL & ", Asystole = 1 "
					Else
					strSQL = strSQL & ", Asystole = 0 "
					End If
					If Request.Form("txtExpandedDonor") = 1 Then
					strSQL = strSQL & ", ExpandedDonor = 1 "
					Else
					strSQL = strSQL & ", ExpandedDonor = 0 "
					End If

					If Request.Form("chkWholeHAAConventional")=1 Then
						strSQL = strSQL & ", WholeHAAConventional = 1"
					Else
					strSQL = strSQL & ", WholeHAAConventional = 0"
					End If

					If Request.Form("chkWholeHAAHepOff")=1 Then
						strSQL = strSQL & ", WholeHAAHepOff = 1"
					Else
					strSQL = strSQL & ", WholeHAAHepOff = 0"
					End If

					If Request.Form("chkWholeHAAAberrant")=1 Then
						strSQL = strSQL & ", WholeHAAAberrant = 1"
					Else
					strSQL = strSQL & ", WholeHAAAberrant = 0"
					End If

					If Request.Form("chkWholeHAACeliom")=1 Then
						strSQL = strSQL & ", WholeHAACeliom = 1"
					Else
					strSQL = strSQL & ", WholeHAACeliom = 0"
					End If
					strSQL = strSQL & ", OtherHAA = '"& Cstr(Request.Form("txtOtherHAA")) & "'"
					If Len(Request.Form("txtLArteryAnatomy"))=0 Then
						strSQL = strSQL & ", LArteryAnatomy = Null"
					Else
						strSQL = strSQL & ", LArteryAnatomy = "& CInt(Request.Form("txtLArteryAnatomy"))
					End If
					strSQL = strSQL & ", LOnCarrelPatch = '"& Cstr(Request.Form("txtLOnCarrelPatch")) & "'"
					strSQL = strSQL & ", LArteryReconstruct = '"& Cstr(Request.Form("txtLArteryReconstruct")) & "'"
					strSQL = strSQL & ", Anastomosis = '"& Cstr(Request.Form("txtAnastomosis")) & "'"
					strSQL = strSQL & ", ConsentStoreVessel = '"& Cstr(Request.Form("txtConsentStoreVessel")) & "'"
					strSQL = strSQL & ", VesselOPO = '"& Cstr(Request.Form("txtVesselOPO")) & "'"
					If Len(Request.Form("txtConsentStoreVessel"))>0 and Request.Form("txtConsentStoreVessel")<>Request.Form("txtConsentStoreVesselPrevious") then
					strSQL = strSQL & ", ConsentStoreVesselCheck = '"& Cstr(UserRS("UserName")) & "'"
					End If
					strSQL = strSQL & ", LDonorVesselUsed = '"& Cstr(Request.Form("txtLDonorVesselUsed")) & "'"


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

				Else

					'Set required variables
					adCmdText = 1
					
					If Len(Request.Form("txtLCheck1"))>0 and Len(Request.Form("txtLCheck2"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Donor/Recipient ABO Compatibility','"&Cstr(objRS2("TxDate"))&"', '"& Cstr(Request.Form("txtLCheck1"))&" and "& Cstr(Request.Form("txtLCheck2"))&"','"&  Cstr(Request.Form("txtLCheckDate")) & "'   "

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
						
					ElseIf Len(Request.Form("txtLCheck1"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Donor/Recipient ABO Compatibility','"&Cstr(objRS2("TxDate"))&"', '"& Cstr(Request.Form("txtLCheck1"))&"','"&  Cstr(Request.Form("txtLCheckDate")) & "'   "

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
						
					ElseIf Len(Request.Form("txtLCheck2"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Donor/Recipient ABO Compatibility','"&Cstr(objRS2("TxDate"))&"', '"& Cstr(Request.Form("txtLCheck2"))&"','"&  Cstr(Request.Form("txtLCheckDate")) & "'   "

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxLClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", LLivingUNOSID = '"& Cstr(Request.Form("txtLLivingUNOSID")) & "'"
					strSQL = strSQL & ", LCadaverName = '"& Cstr(Request.Form("txtLCadaverName")) & "'"
					strSQL = strSQL & ", LCadaverUNOSID = '"& Cstr(Request.Form("txtLCadaverUNOSID")) & "'"
					strSQL = strSQL & ", LMatchID = '"& Cstr(Request.Form("txtLMatchID")) & "'"
					strSQL = strSQL & ", LDistance = '"& Cstr(Request.Form("txtLDistance")) & "'"
					If Len(Request.Form("txtLHeight"))=0 Then
						
						If Len(Request.Form("txtinLHeight"))=0 Then
						strSQL = strSQL & ", inLHeight = Null"
						Else
						strSQL = strSQL & ", inLHeight = "& CInt(Request.Form("txtinLHeight"))
						End If
					    If Len(Request.Form("txtftLHeight"))=0 Then
						strSQL = strSQL & ", ftLHeight = Null"
					    Else
						strSQL = strSQL & ", ftLHeight = "& CInt(Request.Form("txtftLHeight"))
					    End If
					    IF Len(Request.Form("txtftLHeight"))>0 or Len(Request.Form("txtinLHeight"))>0 then
					    strSQL = strSQL & ", LHeight = " &CInt(((Request.Form("txtftLHeight") * 12)+ Request.Form("txtinLHeight")) * 2.54)
					    else
					    strSQL = strSQL & ", LHeight = Null"
					    End If 
					Else
						strSQL = strSQL & ", LHeight = "& CInt(Request.Form("txtLHeight"))
					    If Len(Request.Form("txtinLHeight"))=0 Then
						strSQL = strSQL & ", inLHeight = " &CInt(((Request.Form("txtLHeight") /30.48)-Fix(Request.Form("txtLHeight") / 30.48))*12)
						Else
						strSQL = strSQL & ", inLHeight = "& CInt(Request.Form("txtinLHeight"))
						End If
					    If Len(Request.Form("txtftLHeight"))=0 Then
						strSQL = strSQL & ", ftLHeight = " &CInt(Fix(Request.Form("txtLHeight") / 30.48))
					    Else
						strSQL = strSQL & ", ftLHeight = "& CInt(Request.Form("txtftLHeight"))
					    End If
					End If
					If Len(Request.Form("txtLAge"))=0 Then
						strSQL = strSQL & ", LAge = Null"
					Else
						strSQL = strSQL & ", LAge = "& CInt(Request.Form("txtLAge"))
					End If
					strSQL = strSQL & ", LGender = '"& Cstr(Request.Form("txtLGender")) & "'"
					strSQL = strSQL & ", LRace = '"& Cstr(Request.Form("txtLRace")) & "'"
					If Len(Request.Form("txtLWeight"))=0 Then
						
						If Len(Request.Form("txtlbsLWeight"))=0 Then
						strSQL = strSQL & ", LWeight = Null"
						strSQL = strSQL & ", lbsLWeight = Null"
						Else
						strSQL = strSQL & ", LWeight = " &CDbl(Request.Form("txtlbsLWeight")/2.2)
						strSQL = strSQL & ", lbsLWeight = "& CInt(Request.Form("txtlbsLWeight"))
						End If
					Else
						strSQL = strSQL & ", LWeight = "& CDbl(Request.Form("txtLWeight"))
                        strSQL = strSQL & ", lbsLWeight = " &CInt(Request.Form("txtLWeight")*2.2)
					End If
					strSQL = strSQL & ", LiverBiopsied = '"& Cstr(Request.Form("txtLiverBiopsied")) & "'"
					If Len(Request.Form("txtFat"))=0 Then
						strSQL = strSQL & ", Fat = Null"
					Else
						strSQL = strSQL & ", Fat = "& CInt(Request.Form("txtFat"))
					End If
					strSQL = strSQL & ", Fibrosis = '"& Cstr(Request.Form("txtFibrosis")) & "'"
					strSQL = strSQL & ", Lymphocyte = '"& Cstr(Request.Form("txtLymphocyte")) & "'"

					strSQL = strSQL & ", LABO = '"& Cstr(Request.Form("txtLABO")) & "'"
					strSQL = strSQL & ", LRh = '"& Cstr(Request.Form("txtLRh")) & "'"
					If Len(Request.Form("txtLCheck1"))>0 then
					strSQL = strSQL & ", LCheck1 = '"& Cstr(Request.Form("txtLCheck1")) & "'"
					End IF
					If Len(Request.Form("txtLCheck2"))>0 then
					strSQL = strSQL & ", LCheck2 = '"& Cstr(Request.Form("txtLCheck2")) & "'"
					End If
					If Len(Request.Form("txtLCheckDate"))>0 then
					strSQL = strSQL & ", LCheckDate = '"&  Cstr(Request.Form("txtLCheckDate")) & "'"
					End IF
					strSQL = strSQL & ", LHLAA1 = '"& Cstr(Request.Form("txtLHLAA1")) & "'"
					strSQL = strSQL & ", LHLAA2 = '"& Cstr(Request.Form("txtLHLAA2")) & "'"
					strSQL = strSQL & ", LHLAB1 = '"& Cstr(Request.Form("txtLHLAB1")) & "'"
					strSQL = strSQL & ", LHLAB2 = '"& Cstr(Request.Form("txtLHLAB2")) & "'"
					strSQL = strSQL & ", LHLADR1 = '"& Cstr(Request.Form("txtLHLADR1")) & "'"
					strSQL = strSQL & ", LHLADR2 = '"& Cstr(Request.Form("txtLHLADR2")) & "'"
					strSQL = strSQL & ", LHLADR345_1 = '"& Cstr(Request.Form("txtLHLADR345_1")) & "'"
					strSQL = strSQL & ", LHLADR345_2 = '"& Cstr(Request.Form("txtLHLADR345_2")) & "'"
					strSQL = strSQL & ", LCMV = '"& Cstr(Request.Form("txtLCMV")) & "'"
					strSQL = strSQL & ", LHCV = '"& Cstr(Request.Form("txtLHCV")) & "'"
					strSQL = strSQL & ", LHCVNAT = '"& Cstr(Request.Form("txtLHCVNAT")) & "'"
					strSQL = strSQL & ", LEBV = '"& Cstr(Request.Form("txtLEBV")) & "'"
					strSQL = strSQL & ", LHBcAbV = '"& Cstr(Request.Form("txtLHBcAbV")) & "'"
					strSQL = strSQL & ", LHBsAgV = '"& Cstr(Request.Form("txtLHBsAgV")) & "'"
					strSQL = strSQL & ", LHBsAbV = '"& Cstr(Request.Form("txtLHBsAbV")) & "'"
					strSQL = strSQL & ", LRPR = '"& Cstr(Request.Form("txtLRPR")) & "'"
					strSQL = strSQL & ", LHIV = '"& Cstr(Request.Form("txtLHIV")) & "'"
					strSQL = strSQL & ", LHighRiskDonorViral = '"& Cstr(Request.Form("txtLHighRiskDonorViral")) & "'"
					strSQL = strSQL & ", LDonorTest = '"& Cstr(newstr(Request.Form("txtLDonorTest"))) & "'"
					strSQL = strSQL & ", PartialDonorProc = '"& Cstr(Request.Form("txtPartialDonorProc")) & "'"
					If Request.Form("chkSegment1")=1 Then
						strSQL = strSQL & ", Segment1 = 1"
					Else
					strSQL = strSQL & ", Segment1 = 0"
					End If
					If Request.Form("chkSegment2")=1 Then
						strSQL = strSQL & ", Segment2 = 1"
					Else
					strSQL = strSQL & ", Segment2 = 0"
					End If
					If Request.Form("chkSegment3")=1 Then
						strSQL = strSQL & ", Segment3 = 1"
					Else
					strSQL = strSQL & ", Segment3 = 0"
					End If
					If Request.Form("chkSegment4")=1 Then
						strSQL = strSQL & ", Segment4 = 1"
					Else
					strSQL = strSQL & ", Segment4 = 0"
					End If
					If Request.Form("chkSegment5")=1 Then
						strSQL = strSQL & ", Segment5 = 1"
					Else
					strSQL = strSQL & ", Segment5 = 0"
					End If
					If Request.Form("chkSegment6")=1 Then
						strSQL = strSQL & ", Segment6 = 1"
					Else
					strSQL = strSQL & ", Segment6 = 0"
					End If
					If Request.Form("chkSegment7")=1 Then
						strSQL = strSQL & ", Segment7 = 1"
					Else
					strSQL = strSQL & ", Segment7 = 0"
					End If
					If Request.Form("chkSegment8")=1 Then
						strSQL = strSQL & ", Segment8 = 1"
					Else
					strSQL = strSQL & ", Segment8 = 0"
					End If
					If Request.Form("chkHVALHep")=1 Then
						strSQL = strSQL & ", HVALHep = 1"
					Else
					strSQL = strSQL & ", HVALHep = 1"
					End If

					If Request.Form("chkHVAMHep")=1 Then
						strSQL = strSQL & ", HVAMHep = 1"
					Else
					strSQL = strSQL & ", HVAMHep = 0"
					End If

					If Request.Form("chkHVARHep")=1 Then
						strSQL = strSQL & ", HVARHep = 1"
					Else
					strSQL = strSQL & ", HVARHep = 0"
					End If

					If Request.Form("chkHVAAberrant")=1 Then
						strSQL = strSQL & ", HVAAberrant = 1"
					Else
					strSQL = strSQL & ", HVAAberrant = 0"
					End If
					If Request.Form("chkHVAIVC")=1 Then
						strSQL = strSQL & ", HVAIVC = 1"
					Else
					strSQL = strSQL & ", HVAIVC = 0"
					End If
					If Request.Form("chkPartialHAALHep")=1 Then
						strSQL = strSQL & ", PartialHAALHep = 1"
					Else
					strSQL = strSQL & ", PartialHAALHep = 0"
					End If
					If Request.Form("chkPartialHAARHep")=1 Then
						strSQL = strSQL & ", PartialHAARHep = 1"
					Else
					strSQL = strSQL & ", PartialHAARHep = 0"
					End If
					If Request.Form("chkPartialHAAOffLHep")=1 Then
						strSQL = strSQL & ", PartialHAAOffLHep = 1"
					Else
					strSQL = strSQL & ", PartialHAAOffLHep = 0"
					End If
					If Request.Form("chkPartialHAAOffRHep")=1 Then
						strSQL = strSQL & ", PartialHAAOffRHep = 1"
					Else
					strSQL = strSQL & ", PartialHAAOffRHep = 0"
					End If
					If Request.Form("chkPartialHAACommon")=1 Then
						strSQL = strSQL & ", PartialHAACommon = 1"
					Else
					strSQL = strSQL & ", PartialHAACommon = 0"
					End If
					If Request.Form("chkPartialHAACeliac")=1 Then
						strSQL = strSQL & ", PartialHAACeliac = 1"
					Else
					strSQL = strSQL & ", PartialHAACeliac = 0"
					End If
					If Request.Form("chkPartialHAAOther")=1 Then
						strSQL = strSQL & ", PartialHAAOther = 1"
					Else
					strSQL = strSQL & ", PartialHAAOther = 0"
					End If
					If Request.Form("chkPVALeft")=1 Then
						strSQL = strSQL & ", PVALeft = 1"
					Else
					strSQL = strSQL & ", PVALeft = 0"
					End If
					If Request.Form("chkPVARight")=1 Then
						strSQL = strSQL & ", PVARight = 1"
					Else
					strSQL = strSQL & ", PVARight = 0"
					End If
					If Request.Form("chkPVAMain")=1 Then
						strSQL = strSQL & ", PVAMain = 1"
					Else
					strSQL = strSQL & ", PVAMain = 0"
					End If
					If Request.Form("chkBDALeft")=1 Then
						strSQL = strSQL & ", BDALeft = 1"
					Else
					strSQL = strSQL & ", BDALeft = 0"
					End If
					If Request.Form("chkBDARight")=1 Then
						strSQL = strSQL & ", BDARight = 1"
					Else
					strSQL = strSQL & ", BDARight = 0"
					End If
					If Request.Form("chkBDAMain")=1 Then
						strSQL = strSQL & ", BDAMain = 1"
					Else
					strSQL = strSQL & ", BDAMain = 0"
					End If
					If Request.Form("chkBDAOffLeft")=1 Then
						strSQL = strSQL & ", BDAOffLeft = 1"
					Else
					strSQL = strSQL & ", BDAOffLeft = 0"
					End If
					If Request.Form("chkBDAOffRight")=1 Then
						strSQL = strSQL & ", BDAOffRight = 1"
					Else
					strSQL = strSQL & ", BDAOffRight = 0"
					End If
					If Request.Form("chkBDAOther")=1 Then
						strSQL = strSQL & ", BDAOther = 1"
					Else
					strSQL = strSQL & ", BDAOther = 0"
					End If
					strSQL = strSQL & ", LOnCarrelPatch = '"& Cstr(Request.Form("txtLOnCarrelPatch")) & "'"
					strSQL = strSQL & ", LArteryReconstruct = '"& Cstr(Request.Form("txtLArteryReconstruct")) & "'"
					strSQL = strSQL & ", ConsentStoreVessel = '"& Cstr(Request.Form("txtConsentStoreVessel")) & "'"
					strSQL = strSQL & ", VesselOPO = '"& Cstr(Request.Form("txtVesselOPO")) & "'"
					If Len(Request.Form("txtConsentStoreVessel"))>0 and Request.Form("txtConsentStoreVessel")<>Request.Form("txtConsentStoreVesselPrevious") then
					strSQL = strSQL & ", ConsentStoreVesselCheck = '"& Cstr(UserRS("UserName")) & "'"
					End If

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

				End If

				'If High Risk Donor add to ID Review and add Reminders
				If Request.Form("txtLHighRiskDonorViral")="Yes" then
							
							'Set required variables
							adCmdText = 1

														
							
							Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select* from IDReviewHighRiskDonors where PatientID = " & Request.QueryString("ID")&" and  TxID = " & Request.QueryString("Tx")&" ", oConn, 1, 3
							
							if objRS1.EOF then
							
							 
							'Start building the SQL string
							strInsert = "Insert into IDReviewHighRiskDonors (PatientID, TxID,  Organ, TxDate, Removed"
							strValues = "Values (" &Request.QueryString("ID")& _
									"," & Request.QueryString("Tx")&", 'Liver','"&objRS2("TxDate")&"', '0'"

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
							
							
							
							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate,ReminderFor"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '1-3 months high risk post-transplant labs due','"&DateAdd("m",3,objRS2("TxDate"))&"', 'Post Liver'"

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
							
							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate,ReminderFor"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '12 months high risk post-transplant labs due','"&DateAdd("m",12,objRS2("TxDate"))&"', 'Post Liver'"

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
							
							End IF
							objRS1.Close
					        Set objRS1 = Nothing
							
					End If	
					
					'If Hep C Ab+ Donor and Hep C NAT- Recipient
				    If Request.Form("txtLHCV")="POS" and objRS2("HCVRNA")="Negative" then
							
							'Set required variables
							adCmdText = 1

														
							
							Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select* from IDReviewHepCDonors where PatientID = " & Request.QueryString("ID")&" and  TxID = " & Request.QueryString("Tx")&" ", oConn, 1, 3
							
							if objRS1.EOF then
							
							 
							'Start building the SQL string
							strInsert = "Insert into IDReviewHepCDonors (PatientID, TxID,  Organ, TxDate, Removed"
							strValues = "Values (" &Request.QueryString("ID")& _
									"," & Request.QueryString("Tx")&", 'Liver','"&objRS2("TxDate")&"', '0'"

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
							
							
							
							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate,ReminderFor"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '1 month labs for HCV Ab+ Donor','"&DateAdd("m",1,objRS2("TxDate"))&"', 'Post Liver'"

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
							
							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate,ReminderFor"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '3 months labs for HCV Ab+ Donor','"&DateAdd("m",3,objRS2("TxDate"))&"', 'Post Liver'"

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
							
							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate,ReminderFor"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '6 months labs for HCV Ab+ Donor','"&DateAdd("m",6,objRS2("TxDate"))&"', 'Post Liver'"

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
							
							End IF
							objRS1.Close
					        Set objRS1 = Nothing
							
					End If	
					
					'If CMV Donor Pos and Recipient neg
					If Request.Form("txtLCMV")="POS" and objRS2("CMVAb")="Negative" then
							'3 months post-tx reminder
							'Add one reminder for 3month post-tx to call Ajit when donor CMV Pos and Recipient CMV Neg .

							'Set required variables
							adCmdText = 1

							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
							strValues = "Values (" &Request.QueryString("ID")& _
									",'"&DateAdd("m", 3, CDate(objRS2("TxDate")))&"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Call Ajit at 3 months post-tx because donor CMV positive and recipient CMV negative.'"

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

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qLTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Tx")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form onsubmit="return formvalidationliver(this)"  action="donor.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
									<input type="hidden" name="LType" value="<%=objRS("LiverType")%>">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%="Liver "&objRS("LiverType")%></font></p></td>
							<td><p>Tx on: <font color="Red"><%=objRS("TxDate")%></font></p></td>
					</tr>
					</table>
<%' *******************************************************************************************************
' *1st possibility: Living  Liver
' *******************************************************************************************************
			If objRS("LiverType")="Orthotopic Living Partial" or objRS("LiverType")="Heterotopic Living Partial" Then%>
				<hr color="#191995">
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr>
								<td><font face="Arial Black">Donor ABO and Recipient ABO Compatibility Checked By:</font>
								<%If Len(objRS("LCheck1"))>0 then%>
								<%=objRS("LCheck1")%>
								<%Else%>
								<input type=text name="txtLCheck1" size=10 value="<%=objRS("LCheck1")%>" > 
								<%end if%>
								and 
								<%If Len(objRS("LCheck2"))>0 then%>
								<%=objRS("LCheck2")%>
								<%Else%>
								<input type=text name="txtLCheck2" size=10 value="<%=objRS("LCheck2")%>" > 
								<%end if%>
								on
								<%If Len(objRS("LCheckDate"))>0 then %>
								<%=objRS("LCheckDate")%>
								<%Else%>
								<input type=text name="txtLCheckDate" size=20 value="<%=objRS("LCheckDate")%>"> 
								<%end If%>
								</td></tr>
							</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="18%"><p><font face="Arial Black">Liver Donor</font></p></td>
					
							<td width="16%" bgcolor="#dbdbdb">Name</td>
							<%If Len(objRS("LDonorPatientID"))>0 then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select * from qAllPatients Where PatientID =" & objRS("LDonorPatientID")&" ", oConn, 1, 3%>
							<td width="29%"><%=objRS5("LastName")%>, <%=objRS5("FirstName")%></td>
							<%objRS5.Close
								Set objRS5 = Nothing
							Else	%>
							<td width="29%"></td>
							<%End If%>
							<td width="19%" ><font color="Purple">UNOS DonorID:</font><input type=text name=txtLLivingUNOSID size=8 maxlength=50 value="<%=objRS("LLivingUNOSID")%>"></td>
							<td width="18%">Match ID:<input type=text name=txtLMatchID size=8 maxlength=50 value="<%=objRS("LMatchID")%>"></td>
						</tr>
						</table>
						


						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td width="18%"></td>
							<td width="12%" bgcolor="#dbdbdb">Height:</td>
							<td width="15%"><input type=text name=txtLHeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<%=objRS("LHeight")%>>cm.</td>
							<td width="12%" bgcolor="#dbdbdb">Weight:</td>
							<td width="15%"><input type=text name=txtLWeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<% If Len(objRS("LWeight"))>0 Then Response.Write Round(objRS("LWeight"),1)%>>kg.</td>
							<td width="12%"bgcolor="#dbdbdb">Age:</td>
							<td width="16%"><input type=text name=txtLAge onBlur="checkNumeric(this,0,100,'','','');" maxlength=3 size=5 value=<%=objRS("LAge")%>> years</td>
						</tr>
						<tr><td ></td>
							<td ></td>
							<td ><input type=text name=txtftLHeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<%=objRS("ftLHeight")%>>ft.</td>
							<td ><input type=text name=txtinLHeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<%=objRS("inLHeight")%>>in.</td>
							<td ><input type=text name=txtlbsLWeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<%=objRS("lbsLWeight")%>>lbs.</td>
							<td ></td>
							<td ></td>
						</tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td width="18%"></td>
							<td width="11%" bgcolor="#dbdbdb">ABO:</td>
							<td width="11%"><Select name=txtLABO >
											<Option <% If objRS("LABO")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LABO")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS("LABO")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("LABO")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("LABO")="AB" Then Response.Write "Selected"%>>AB
											<Option <% If objRS("LABO")="A1" Then Response.Write "Selected"%>>A1
											<Option <% If objRS("LABO")="A2" Then Response.Write "Selected"%>>A2
											<Option <% If objRS("LABO")="A1B" Then Response.Write "Selected"%>>A1B
											<Option <% If objRS("LABO")="A2B" Then Response.Write "Selected"%>>A2B
											</Select></td>
							<td bgcolor="#dbdbdb" width="12%">Rhesus:</td>
							<td width="48%"><input type=radio name=txtLRh value=POS <% If objRS("LRh")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtLRh value=NEG <% If objRS("LRh")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtLRh value=UNK <% If objRS("LRh")="UNK" Then Response.Write "CHECKED"%>>UNK</td>


						</tr>
						
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="18%"></td>
								<td width="12%"></td>
								<td width="8%">A</td>
								<td width="8%">A</td>
								<td width="16%">B&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;   B</td>
								<td width="16%">DR&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;  DR</td>
								<td width="16%">DR3/4/5&nbsp;   DR3/4/5</td>
								
							</tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">HLA:</td>
								<td><Select name=txtLHLAA1 >
											<Option <% If objRS("LHLAA1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LHLAA1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("LHLAA1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("LHLAA1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("LHLAA1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("LHLAA1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("LHLAA1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("LHLAA1")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("LHLAA1")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("LHLAA1")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("LHLAA1")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("LHLAA1")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("LHLAA1")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("LHLAA1")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("LHLAA1")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("LHLAA1")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("LHLAA1")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("LHLAA1")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("LHLAA1")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("LHLAA1")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("LHLAA1")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("LHLAA1")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("LHLAA1")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("LHLAA1")="69" Then Response.Write "Selected"%>>69
											<Option <% If objRS("LHLAA1")="74" Then Response.Write "Selected"%>>74
											<Option <% If objRS("LHLAA1")="80" Then Response.Write "Selected"%>>80
											<Option <% If objRS("LHLAA1")="203" Then Response.Write "Selected"%>>203
											<Option <% If objRS("LHLAA1")="210" Then Response.Write "Selected"%>>210
											<Option <% If objRS("LHLAA1")="2403" Then Response.Write "Selected"%>>2403
											</Select> </td>
								<td><Select name=txtLHLAA2 >
											<Option <% If objRS("LHLAA2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LHLAA2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("LHLAA2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("LHLAA2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("LHLAA2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("LHLAA2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("LHLAA2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("LHLAA2")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("LHLAA2")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("LHLAA2")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("LHLAA2")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("LHLAA2")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("LHLAA2")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("LHLAA2")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("LHLAA2")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("LHLAA2")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("LHLAA2")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("LHLAA2")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("LHLAA2")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("LHLAA2")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("LHLAA2")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("LHLAA2")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("LHLAA2")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("LHLAA2")="69" Then Response.Write "Selected"%>>69
											<Option <% If objRS("LHLAA2")="74" Then Response.Write "Selected"%>>74
											<Option <% If objRS("LHLAA2")="80" Then Response.Write "Selected"%>>80
											<Option <% If objRS("LHLAA2")="203" Then Response.Write "Selected"%>>203
											<Option <% If objRS("LHLAA2")="210" Then Response.Write "Selected"%>>210
											<Option <% If objRS("LHLAA2")="2403" Then Response.Write "Selected"%>>2403
											</Select> </td>
								<td><Select name=txtLHLAB1 >
											<Option <% If objRS("LHLAB1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LHLAB1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("LHLAB1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("LHLAB1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("LHLAB1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("LHLAB1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("LHLAB1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("LHLAB1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("LHLAB1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("LHLAB1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("LHLAB1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("LHLAB1")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("LHLAB1")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("LHLAB1")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("LHLAB1")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("LHLAB1")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("LHLAB1")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("LHLAB1")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("LHLAB1")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("LHLAB1")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("LHLAB1")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("LHLAB1")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("LHLAB1")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("LHLAB1")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("LHLAB1")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("LHLAB1")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("LHLAB1")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("LHLAB1")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("LHLAB1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("LHLAB1")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("LHLAB1")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("LHLAB1")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("LHLAB1")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("LHLAB1")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("LHLAB1")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("LHLAB1")="58" Then Response.Write "Selected"%>>58
											<Option <% If objRS("LHLAB1")="59" Then Response.Write "Selected"%>>59
											<Option <% If objRS("LHLAB1")="60" Then Response.Write "Selected"%>>60
											<Option <% If objRS("LHLAB1")="61" Then Response.Write "Selected"%>>61
											<Option <% If objRS("LHLAB1")="62" Then Response.Write "Selected"%>>62
											<Option <% If objRS("LHLAB1")="63" Then Response.Write "Selected"%>>63
											<Option <% If objRS("LHLAB1")="64" Then Response.Write "Selected"%>>64
											<Option <% If objRS("LHLAB1")="65" Then Response.Write "Selected"%>>65
											<Option <% If objRS("LHLAB1")="67" Then Response.Write "Selected"%>>67
											<Option <% If objRS("LHLAB1")="70" Then Response.Write "Selected"%>>70
											<Option <% If objRS("LHLAB1")="71" Then Response.Write "Selected"%>>71
											<Option <% If objRS("LHLAB1")="72" Then Response.Write "Selected"%>>72
											<Option <% If objRS("LHLAB1")="73" Then Response.Write "Selected"%>>73
											<Option <% If objRS("LHLAB1")="75" Then Response.Write "Selected"%>>75
											<Option <% If objRS("LHLAB1")="76" Then Response.Write "Selected"%>>76
											<Option <% If objRS("LHLAB1")="77" Then Response.Write "Selected"%>>77
											<Option <% If objRS("LHLAB1")="78" Then Response.Write "Selected"%>>78
											<Option <% If objRS("LHLAB1")="81" Then Response.Write "Selected"%>>81
											<Option <% If objRS("LHLAB1")="703" Then Response.Write "Selected"%>>703
											<Option <% If objRS("LHLAB1")="3901" Then Response.Write "Selected"%>>3901
											<Option <% If objRS("LHLAB1")="3902" Then Response.Write "Selected"%>>3902
											<Option <% If objRS("LHLAB1")="4005" Then Response.Write "Selected"%>>4005
											<Option <% If objRS("LHLAB1")="5102" Then Response.Write "Selected"%>>5102
											<Option <% If objRS("LHLAB1")="5103" Then Response.Write "Selected"%>>5103
											<Option <% If objRS("LHLAB1")="8201" Then Response.Write "Selected"%>>8201
											</Select> 
								<Select name=txtLHLAB2 >
											<Option <% If objRS("LHLAB2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LHLAB2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("LHLAB2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("LHLAB2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("LHLAB2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("LHLAB2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("LHLAB2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("LHLAB2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("LHLAB2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("LHLAB2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("LHLAB2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("LHLAB2")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("LHLAB2")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("LHLAB2")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("LHLAB2")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("LHLAB2")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("LHLAB2")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("LHLAB2")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("LHLAB2")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("LHLAB2")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("LHLAB2")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("LHLAB2")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("LHLAB2")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("LHLAB2")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("LHLAB2")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("LHLAB2")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("LHLAB2")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("LHLAB2")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("LHLAB2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("LHLAB2")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("LHLAB2")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("LHLAB2")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("LHLAB2")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("LHLAB2")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("LHLAB2")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("LHLAB2")="58" Then Response.Write "Selected"%>>58
											<Option <% If objRS("LHLAB2")="59" Then Response.Write "Selected"%>>59
											<Option <% If objRS("LHLAB2")="60" Then Response.Write "Selected"%>>60
											<Option <% If objRS("LHLAB2")="61" Then Response.Write "Selected"%>>61
											<Option <% If objRS("LHLAB2")="62" Then Response.Write "Selected"%>>62
											<Option <% If objRS("LHLAB2")="63" Then Response.Write "Selected"%>>63
											<Option <% If objRS("LHLAB2")="64" Then Response.Write "Selected"%>>64
											<Option <% If objRS("LHLAB2")="65" Then Response.Write "Selected"%>>65
											<Option <% If objRS("LHLAB2")="67" Then Response.Write "Selected"%>>67
											<Option <% If objRS("LHLAB2")="70" Then Response.Write "Selected"%>>70
											<Option <% If objRS("LHLAB2")="71" Then Response.Write "Selected"%>>71
											<Option <% If objRS("LHLAB2")="72" Then Response.Write "Selected"%>>72
											<Option <% If objRS("LHLAB2")="73" Then Response.Write "Selected"%>>73
											<Option <% If objRS("LHLAB2")="75" Then Response.Write "Selected"%>>75
											<Option <% If objRS("LHLAB2")="76" Then Response.Write "Selected"%>>76
											<Option <% If objRS("LHLAB2")="77" Then Response.Write "Selected"%>>77
											<Option <% If objRS("LHLAB2")="78" Then Response.Write "Selected"%>>78
											<Option <% If objRS("LHLAB2")="81" Then Response.Write "Selected"%>>81
											<Option <% If objRS("LHLAB2")="703" Then Response.Write "Selected"%>>703
											<Option <% If objRS("LHLAB2")="3901" Then Response.Write "Selected"%>>3901
											<Option <% If objRS("LHLAB2")="3902" Then Response.Write "Selected"%>>3902
											<Option <% If objRS("LHLAB2")="4005" Then Response.Write "Selected"%>>4005
											<Option <% If objRS("LHLAB2")="5102" Then Response.Write "Selected"%>>5102
											<Option <% If objRS("LHLAB2")="5103" Then Response.Write "Selected"%>>5103
											<Option <% If objRS("LHLAB2")="8201" Then Response.Write "Selected"%>>8201
											</Select> 
								</td>
								<td><Select name=txtLHLADR1 >
											<Option <% If objRS("LHLADR1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LHLADR1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("LHLADR1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("LHLADR1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("LHLADR1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("LHLADR1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("LHLADR1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("LHLADR1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("LHLADR1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("LHLADR1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("LHLADR1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("LHLADR1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("LHLADR1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("LHLADR1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("LHLADR1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("LHLADR1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("LHLADR1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("LHLADR1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("LHLADR1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("LHLADR1")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("LHLADR1")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("LHLADR1")="1404" Then Response.Write "Selected"%>>1404
											</Select> 
								<Select name=txtLHLADR2 >
											<Option <% If objRS("LHLADR2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LHLADR2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("LHLADR2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("LHLADR2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("LHLADR2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("LHLADR2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("LHLADR2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("LHLADR2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("LHLADR2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("LHLADR2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("LHLADR2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("LHLADR2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("LHLADR2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("LHLADR2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("LHLADR2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("LHLADR2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("LHLADR2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("LHLADR2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("LHLADR2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("LHLADR2")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("LHLADR2")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("LHLADR2")="1404" Then Response.Write "Selected"%>>1404
											</Select>
								</td>
                                <td><Select name=txtLHLADR345_1 >
											<Option <% If objRS("LHLADR345_1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LHLADR345_1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("LHLADR345_1")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("LHLADR345_1")="53" Then Response.Write "Selected"%>>53
											
											</Select> 
								<Select name=txtLHLADR345_2 >
											<Option <% If objRS("LHLADR345_2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LHLADR345_2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("LHLADR345_2")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("LHLADR345_2")="53" Then Response.Write "Selected"%>>53
											</Select>
								</td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">CMV:</td>
								<td colspan="3"><input type=radio name=txtLCMV value=POS <% If objRS("LCMV")="POS" or objRS("LCMV")="Positive" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtLCMV value=NEG <% If objRS("LCMV")="NEG" or objRS("LCMV")="Negative" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtLCMV value=UNK <% If objRS("LCMV")="UNK" or objRS("LCMV")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>

								<td colspan="3" bgcolor="#dbdbdb">EBV:</td>
								<td colspan="3"><input type=radio name=txtLEBV value=POS <% If objRS("LEBV")="POS" or objRS("LEBV")="Positive" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtLEBV value=NEG <% If objRS("LEBV")="NEG" or objRS("LEBV")="Negative"  Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtLEBV value=UNK <% If objRS("LEBV")="UNK" or objRS("LEBV")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>

							<tr></tr>
							<tr><td></td>

								<td colspan="3" bgcolor="#dbdbdb">Hep C:</td>
								<td colspan="3"><input type=radio name=txtLHCV value=POS <% If objRS("LHCV")="POS" or objRS("LHCV")="Positive" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtLHCV value=NEG <% If objRS("LHCV")="NEG" or objRS("LHCV")="Negative" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtLHCV value=UNK <% If objRS("LHCV")="UNK" or objRS("LHCV")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>

								<td colspan="3" bgcolor="#dbdbdb">Hep C NAT:</td>
								<td colspan="3"><input type=radio name=txtLHCVNAT value=POS <% If objRS("LHCVNAT")="POS" or objRS("LHCVNAT")="Positive" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtLHCVNAT value=NEG <% If objRS("LHCVNAT")="NEG" or objRS("LHCVNAT")="Negative" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtLHCVNAT value=UNK <% If objRS("LHCVNAT")="UNK" or objRS("LHCVNAT")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Hep B core antibody:</td>
								<td colspan="3"><input type=radio name=txtLHBcAbV value=POS <% If objRS("LHBcAbV")="POS" or objRS("LHBcAbV")="Positive" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtLHBcAbV value=NEG <% If objRS("LHBcAbV")="NEG" or objRS("LHBcAbV")="Negative" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtLHBcAbV value=UNK <% If objRS("LHBcAbV")="UNK" or objRS("LHBcAbV")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Hep B surface antigen:</td>
								<td colspan="3"><input type=radio name=txtLHBsAgV value=POS <% If objRS("LHBsAgV")="POS" or objRS("LHBsAgV")="Positive" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtLHBsAgV value=NEG <% If objRS("LHBsAgV")="NEG" or objRS("LHBsAgV")="Negative" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtLHBsAgV value=UNK <% If objRS("LHBsAgV")="UNK" or objRS("LHBsAgV")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Hep B surface antibody:</td>
								<td colspan="3"><input type=radio name=txtLHBsAbV value=POS <% If objRS("LHBsAbV")="POS" or objRS("LHBsAbV")="Positive" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtLHBsAbV value=NEG <% If objRS("LHBsAbV")="NEG" or objRS("LHBsAbV")="Negative" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtLHBsAbV value=UNK <% If objRS("LHBsAbV")="UNK" or objRS("LHBsAbV")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">HIV:</td>
								<td colspan="3"><input type=radio name=txtLHIV value=POS <% If objRS("LHIV")="POS" or objRS("LHIV")="Positive" Then Response.Write "CHECKED"%> ID="Radio47">POS
										<input type=radio name=txtLHIV value=NEG <% If objRS("LHIV")="NEG" or objRS("LHIV")="Negative" Then Response.Write "CHECKED"%> ID="Radio48">NEG
										<input type=radio name=txtLHIV value=UNK <% If objRS("LHIV")="UNK" or objRS("LHIV")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%> ID="Radio49">UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">RPR:</td>
								<td colspan="3"><input type=radio name=txtLRPR value=POS <% If objRS("LRPR")="POS" or objRS("LRPR")="Positive" Then Response.Write "CHECKED"%> ID="Radio50">POS
										<input type=radio name=txtLRPR value=NEG <% If objRS("LRPR")="NEG" or objRS("LRPR")="Negative" Then Response.Write "CHECKED"%> ID="Radio51">NEG
										<input type=radio name=txtLRPR value=UNK <% If objRS("LRPR")="UNK" or objRS("LRPR")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%> ID="Radio52">UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">High Risk Donor for other Viral Disease<font color="Red">*</font>:</td>
								<td colspan="3"><input type=radio name=txtLHighRiskDonorViral value=Yes <% If objRS("LHighRiskDonorViral")="Yes" Then Response.Write "CHECKED"%> >Yes
										<input type=radio name=txtLHighRiskDonorViral value=No <% If objRS("LHighRiskDonorViral")="No" Then Response.Write "CHECKED"%> >No
										</td>

							</tr>
							<tr></tr>
							<tr valign=top><td></td>
								<td colspan="3" bgcolor="#dbdbdb" nowrap>Additional Donor Testing:</td>
								<td colspan="3"><textarea rows=3 cols=40 maxlength=4000 name=txtLDonorTest><%=objRS("LDonorTest")%></textarea></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr></tr>
							<tr><td ></td>
								<td  bgcolor="#dbdbdb">Was donor liver biopsied?</td>
								<td><input type=radio name=txtLiverBiopsied value=Yes <% If objRS("LiverBiopsied")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtLiverBiopsied value=No <% If objRS("LiverBiopsied")="No" Then Response.Write "CHECKED"%>>No
								</td>
								<td></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td></td>
							<td  bgcolor="#dbdbdb" align="right">If biopsy done, results: Fat content </td>
							<td ><input type=text name=txtFat size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=7 value=<%=objRS("Fat")%>>%</td>

						</tr>
						<tr></tr>
						<tr><td  width="18%"></td>
							<td  width="30%"></td>
							<td width="35%" bgcolor="#dbdbdb" align="right">Fibrosis present?</td>
							<td width="17%"><input type=radio name=txtFibrosis value=Yes <% If objRS("Fibrosis")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtFibrosis value=No <% If objRS("Fibrosis")="No" Then Response.Write "CHECKED"%>>No
								</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td></td>
							<td bgcolor="#dbdbdb" align="right">Lymphocytic infiltrate?</td>
							<td ><input type=radio name=txtLymphocyte value=Yes <% If objRS("Lymphocyte")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtLymphocyte value=No <% If objRS("Lymphocyte")="No" Then Response.Write "CHECKED"%>>No
								</td>

						</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="10%"></td>
								<td><font face="Arial Black">Donor Procedure</font>
											<Select name=txtPartialDonorProc>
											<Option <% If objRS("PartialDonorProc")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PartialDonorProc")="In-situ donor" Then Response.Write "Selected"%>>In-situ donor
											<Option <% If objRS("PartialDonorProc")="Ex-situ donor" Then Response.Write "Selected"%>>Ex-situ donor
											</Select></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr>
								<td width="18%"></td>
								<td width="16%" bgcolor="#dbdbdb">Segments of graft:</td>
								<td width="66%">
									Segment 1<input type=checkbox name=chkSegment1 value=1
										<% If objRS("Segment1") then Response.Write "Checked"%>>
									Segment 2<input type=checkbox name=chkSegment2 value=1
										<% If objRS("Segment2") then Response.Write "Checked"%>>
									Segment 3<input type=checkbox name=chkSegment3 value=1
										<% If objRS("Segment3") then Response.Write "Checked"%>>
									Segment 4<input type=checkbox name=chkSegment4 value=1
										<% If objRS("Segment4") then Response.Write "Checked"%>>
									Segment 5<input type=checkbox name=chkSegment5 value=1
										<% If objRS("Segment5") then Response.Write "Checked"%>>
									Segment 6<input type=checkbox name=chkSegment6 value=1
										<% If objRS("Segment6") then Response.Write "Checked"%>>
									Segment 7<input type=checkbox name=chkSegment7 value=1
										<% If objRS("Segment7") then Response.Write "Checked"%>>
									Segment 8<input type=checkbox name=chkSegment8 value=1
										<% If objRS("Segment8") then Response.Write "Checked"%>>
									</td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="10%"></td>
								<td><font face="Arial Black">Hepatic Vein Anatomy</font></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="18%"></td>
								<td width="82%">
									Left hepatic<input type=checkbox name=chkHVALHep value=1
										<% If objRS("HVALHep") then Response.Write "Checked"%>>
									Middle hepatic<input type=checkbox name=chkHVAMHep value=1
										<% If objRS("HVAMHep") then Response.Write "Checked"%>>
									Right hepatic<input type=checkbox name=chkHVARHep value=1
										<% If objRS("HVARHep") then Response.Write "Checked"%>>
									Aberrant right hepatic<input type=checkbox name=chkHVAAberrant value=1
										<% If objRS("HVAAberrant") then Response.Write "Checked"%>>
									IVC<input type=checkbox name=chkHVAIVC value=1
										<% If objRS("HVAIVC") then Response.Write "Checked"%>>
									</td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="10%"></td>
								<td><font face="Arial Black">Hepatic Artery Anatomy</font></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr></tr>
							<tr><td width="18%"></td>
								<td width="82%">
									Left hepatic<input type=checkbox name=chkPartialHAALHep value=1
										<% If objRS("PartialHAALHep") then Response.Write "Checked"%>>
									Right hepatic<input type=checkbox name=chkPartialHAARHep value=1
										<% If objRS("PartialHAARHep") then Response.Write "Checked"%>>
									Artery off left hepatic<input type=checkbox name=chkPartialHAAOffLHep value=1
										<% If objRS("PartialHAAOffLHep") then Response.Write "Checked"%>>
									Artery off right hepatic<input type=checkbox name=chkPartialHAAOffRHep value=1
										<% If objRS("PartialHAAOffRHep") then Response.Write "Checked"%>>
									Common hepatic<input type=checkbox name=chkPartialHAACommon value=1
										<% If objRS("PartialHAACommon") then Response.Write "Checked"%>>
									Celiac trunk<input type=checkbox name=chkPartialHAACeliac value=1
										<% If objRS("PartialHAACeliac") then Response.Write "Checked"%>>
									Other<input type=checkbox name=chkPartialHAAOther value=1
										<% If objRS("PartialHAAOther") then Response.Write "Checked"%>>
									</td>
							</tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb" >On Carrel Patch?
								<input type=radio name=txtLOnCarrelPatch value=Yes <% If objRS("LOnCarrelPatch")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtLOnCarrelPatch value=No <% If objRS("LOnCarrelPatch")="No" Then Response.Write "CHECKED"%>>No</td>
							</tr>
							<tr></tr>
							<tr><td ></td>
								<td align="right">If No, how arteries reconstructed?
								<Select name=txtLArteryReconstruct >
											<Option <% If objRS("LArteryReconstruct")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LArteryReconstruct")="Kept separate" Then Response.Write "Selected"%>>Kept separate
											<Option <% If objRS("LArteryReconstruct")="Combined into one" Then Response.Write "Selected"%>>Combined into one
											<Option <% If objRS("LArteryReconstruct")="Other" Then Response.Write "Selected"%>>Other
											<Option <% If objRS("LArteryReconstruct")="N/A" Then Response.Write "Selected"%>>N/A
											</Select></td>
							</tr>

							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="10%"></td>
								<td><font face="Arial Black">Portal Vein Anatomy</font></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="18%"></td>
								<td width="82%">
									Left portal vein<input type=checkbox name=chkPVALeft value=1
										<% If objRS("PVALeft") then Response.Write "Checked"%>>
									Right portal vein<input type=checkbox name=chkPVARight value=1
										<% If objRS("PVARight") then Response.Write "Checked"%>>
									Main portal vein<input type=checkbox name=chkPVAMain value=1
										<% If objRS("PVAMain") then Response.Write "Checked"%>>
									</td>
							</tr>

							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="10%"></td>
								<td><font face="Arial Black">Bile Duct Anatomy</font></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="18%"></td>
								<td width="82%">
									Left bile duct<input type=checkbox name=chkBDALeft value=1
										<% If objRS("BDALeft") then Response.Write "Checked"%>>
									Right bile duct<input type=checkbox name=chkBDARight value=1
										<% If objRS("BDARight") then Response.Write "Checked"%>>
									Main bile duct<input type=checkbox name=chkBDAMain value=1
										<% If objRS("BDAMain") then Response.Write "Checked"%>>
									Bill duct off left bile duct<input type=checkbox name=chkBDAOffLeft value=1
										<% If objRS("BDAOffLeft") then Response.Write "Checked"%>>
									Bill duct off right bile duct<input type=checkbox name=chkBDAOffRight value=1
										<% If objRS("BDAOffRight") then Response.Write "Checked"%>>
									Other<input type=checkbox name=chkBDAOther value=1
										<% If objRS("BDAOther") then Response.Write "Checked"%>>
									</td>
							</tr>

							</table>
									

					

<%' *******************************************************************************************************
' *2nd possibility: Cadaveric Liver
' *******************************************************************************************************

			Else%>
					<hr color="#191995">
<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr>
								<td><font face="Arial Black">Donor ABO and Recipient ABO Compatibility Checked By:</font>
								<%If Len(objRS("LCheck1"))>0 then%>
								<%=objRS("LCheck1")%>
								<%Else%>
								<input type=text name="txtLCheck1" size=10 value="<%=objRS("LCheck1")%>" ID="Text16"> 
								<%end if%>
								and 
								<%If Len(objRS("LCheck2"))>0 then%>
								<%=objRS("LCheck2")%>
								<%Else%>
								<input type=text name="txtLCheck2" size=10 value="<%=objRS("LCheck2")%>" ID="Text17"> 
								<%end if%>
								on
								<%If Len(objRS("LCheckDate"))>0 then %>
								<%=objRS("LCheckDate")%>
								<%Else%>
								<input type=text name="txtLCheckDate" size=20 value="<%=objRS("LCheckDate")%>" ID="Text18"> 
								<%end If%>
								</td></tr>
							</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="18%"><p><font face="Arial Black">Liver Donor</font></p></td>

							<td width="19%" bgcolor="#dbdbdb"><font color="Purple">UNOS donor ID#<input type=text name="txtLCadaverUNOSID" size=13 value="<%=objRS("LCadaverUNOSID")%>"></td>
							
							<td width="18%" bgcolor="#dbdbdb"><font color="Purple">Match ID#<input type=text name="txtLMatchID" size=13 value="<%=objRS("LMatchID")%>"></td>
							<%If FullAccess  then%>
							<td width="16%" bgcolor="#dbdbdb">Race:</td>
							<td width="29%"><Select name=txtLRace >
											<Option <% If objRS("LRace")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LRace")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("LRace")="AK N" Then Response.Write "Selected"%>>AK N
											<Option <% If objRS("LRace")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("LRace")="H" Then Response.Write "Selected"%>>H
											<Option <% If objRS("LRace")="NA" Then Response.Write "Selected"%>>NA
											<Option <% If objRS("LRace")="PI" Then Response.Write "Selected"%>>PI
											<Option <% If objRS("LRace")="W" Then Response.Write "Selected"%>>W
											</Select></td>
										

						</tr>
						<tr></tr>
						<tr>
							<td ></td>

							<td bgcolor="#dbdbdb">Distance</td>
							<td><Select name=txtLDistance >
											<Option <% If objRS("LDistance")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LDistance")="Local OPO (Puget Sound)" Then Response.Write "Selected"%>>Local OPO (Puget Sound)
											<Option <% If objRS("LDistance")="Local OPO (Rest of WA/Idaho)" Then Response.Write "Selected"%>>Local OPO (Rest of WA/Idaho)
											<Option <% If objRS("LDistance")="Local OPO (Montana)" Then Response.Write "Selected"%>>Local OPO (Montana)
											<Option <% If objRS("LDistance")="Local OPO (Alaska)" Then Response.Write "Selected"%>>Local OPO (Alaska)
											<Option <% If objRS("LDistance")="Regional (Oregon)" Then Response.Write "Selected"%>>Regional (Oregon)
											<Option <% If objRS("LDistance")="Regional (Hawaii)" Then Response.Write "Selected"%>>Regional (Hawaii)
											<Option <% If objRS("LDistance")="National (all other)" Then Response.Write "Selected"%>>National (all other)
											</Select></td>
							<td ></td>
							<td ></td>

						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td width="18%"></td>
							<td width="8%" bgcolor="#dbdbdb">Height:</td>
							<td width="12%"><input type=text name=txtLHeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<%=objRS("LHeight")%>>cm.</td>
							<td width="8%" bgcolor="#dbdbdb">Weight:</td>
							<td width="12%"><input type=text name=txtLWeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<% If Len(objRS("LWeight"))>0 Then Response.Write Round(objRS("LWeight"),1)%>>kg.</td>
							<td width="8%"bgcolor="#dbdbdb">Age:</td>
							<td width="14%"><input type=text name=txtLAge onBlur="checkNumeric(this,0,100,'','','');" maxlength=3 size=3 value=<%=objRS("LAge")%>> years</td>
							<td width="8%"bgcolor="#dbdbdb">Gender:</td>
							<td width="12%"><Select name=txtLGender >
											<Option <% If objRS("LGender")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LGender")="Male" Then Response.Write "Selected"%>>Male
											<Option <% If objRS("LGender")="Female" Then Response.Write "Selected"%>>Female
											</Select></td>
						</tr>
						<tr><td ></td>
						<%end if %>	
							<td  bgcolor="#dbdbdb">Height:</td>
							<td ><input type=text name=txtftLHeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<%=objRS("ftLHeight")%>>ft.</td>
							<td ><input type=text name=txtinLHeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<%=objRS("inLHeight")%>>in.</td>
							<td ><input type=text name=txtlbsLWeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<%=objRS("lbsLWeight")%>>lbs.</td>
							<td ></td>
							<td ></td>
						</tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td width="18%"></td>
						
							<td width="11%" bgcolor="#dbdbdb">ABO:</td>
							<td width="11%"><Select name=txtLABO >
											<Option <% If objRS("LABO")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LABO")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS("LABO")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("LABO")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("LABO")="AB" Then Response.Write "Selected"%>>AB
											<Option <% If objRS("LABO")="A1" Then Response.Write "Selected"%>>A1
											<Option <% If objRS("LABO")="A2" Then Response.Write "Selected"%>>A2
											<Option <% If objRS("LABO")="A1B" Then Response.Write "Selected"%>>A1B
											<Option <% If objRS("LABO")="A2B" Then Response.Write "Selected"%>>A2B
											</Select></td>
							<td bgcolor="#dbdbdb" width="12%">Rhesus:</td>
							<td width="48%"><input type=radio name=txtLRh value=POS <% If objRS("LRh")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtLRh value=NEG <% If objRS("LRh")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtLRh value=UNK <% If objRS("LRh")="UNK" Then Response.Write "CHECKED"%>>UNK</td>


						</tr>
						
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="18%"></td>
								<td width="12%"></td>
								<td width="8%">A</td>
								<td width="8%">A</td>
								<td width="16%">B&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;   B</td>
								<td width="16%">DR&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;  DR</td>
								<td width="16%">DR3/4/5&nbsp;   DR3/4/5</td>
								
							</tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">HLA:</td>
								<td><Select name=txtLHLAA1 >
											<Option <% If objRS("LHLAA1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LHLAA1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("LHLAA1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("LHLAA1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("LHLAA1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("LHLAA1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("LHLAA1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("LHLAA1")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("LHLAA1")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("LHLAA1")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("LHLAA1")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("LHLAA1")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("LHLAA1")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("LHLAA1")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("LHLAA1")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("LHLAA1")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("LHLAA1")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("LHLAA1")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("LHLAA1")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("LHLAA1")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("LHLAA1")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("LHLAA1")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("LHLAA1")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("LHLAA1")="69" Then Response.Write "Selected"%>>69
											<Option <% If objRS("LHLAA1")="74" Then Response.Write "Selected"%>>74
											<Option <% If objRS("LHLAA1")="80" Then Response.Write "Selected"%>>80
											<Option <% If objRS("LHLAA1")="203" Then Response.Write "Selected"%>>203
											<Option <% If objRS("LHLAA1")="210" Then Response.Write "Selected"%>>210
											<Option <% If objRS("LHLAA1")="2403" Then Response.Write "Selected"%>>2403
											</Select> </td>
								<td><Select name=txtLHLAA2 >
											<Option <% If objRS("LHLAA2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LHLAA2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("LHLAA2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("LHLAA2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("LHLAA2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("LHLAA2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("LHLAA2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("LHLAA2")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("LHLAA2")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("LHLAA2")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("LHLAA2")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("LHLAA2")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("LHLAA2")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("LHLAA2")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("LHLAA2")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("LHLAA2")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("LHLAA2")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("LHLAA2")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("LHLAA2")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("LHLAA2")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("LHLAA2")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("LHLAA2")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("LHLAA2")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("LHLAA2")="69" Then Response.Write "Selected"%>>69
											<Option <% If objRS("LHLAA2")="74" Then Response.Write "Selected"%>>74
											<Option <% If objRS("LHLAA2")="80" Then Response.Write "Selected"%>>80
											<Option <% If objRS("LHLAA2")="203" Then Response.Write "Selected"%>>203
											<Option <% If objRS("LHLAA2")="210" Then Response.Write "Selected"%>>210
											<Option <% If objRS("LHLAA2")="2403" Then Response.Write "Selected"%>>2403
											</Select> </td>
								<td><Select name=txtLHLAB1 >
											<Option <% If objRS("LHLAB1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LHLAB1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("LHLAB1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("LHLAB1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("LHLAB1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("LHLAB1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("LHLAB1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("LHLAB1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("LHLAB1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("LHLAB1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("LHLAB1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("LHLAB1")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("LHLAB1")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("LHLAB1")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("LHLAB1")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("LHLAB1")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("LHLAB1")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("LHLAB1")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("LHLAB1")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("LHLAB1")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("LHLAB1")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("LHLAB1")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("LHLAB1")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("LHLAB1")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("LHLAB1")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("LHLAB1")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("LHLAB1")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("LHLAB1")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("LHLAB1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("LHLAB1")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("LHLAB1")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("LHLAB1")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("LHLAB1")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("LHLAB1")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("LHLAB1")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("LHLAB1")="58" Then Response.Write "Selected"%>>58
											<Option <% If objRS("LHLAB1")="59" Then Response.Write "Selected"%>>59
											<Option <% If objRS("LHLAB1")="60" Then Response.Write "Selected"%>>60
											<Option <% If objRS("LHLAB1")="61" Then Response.Write "Selected"%>>61
											<Option <% If objRS("LHLAB1")="62" Then Response.Write "Selected"%>>62
											<Option <% If objRS("LHLAB1")="63" Then Response.Write "Selected"%>>63
											<Option <% If objRS("LHLAB1")="64" Then Response.Write "Selected"%>>64
											<Option <% If objRS("LHLAB1")="65" Then Response.Write "Selected"%>>65
											<Option <% If objRS("LHLAB1")="67" Then Response.Write "Selected"%>>67
											<Option <% If objRS("LHLAB1")="70" Then Response.Write "Selected"%>>70
											<Option <% If objRS("LHLAB1")="71" Then Response.Write "Selected"%>>71
											<Option <% If objRS("LHLAB1")="72" Then Response.Write "Selected"%>>72
											<Option <% If objRS("LHLAB1")="73" Then Response.Write "Selected"%>>73
											<Option <% If objRS("LHLAB1")="75" Then Response.Write "Selected"%>>75
											<Option <% If objRS("LHLAB1")="76" Then Response.Write "Selected"%>>76
											<Option <% If objRS("LHLAB1")="77" Then Response.Write "Selected"%>>77
											<Option <% If objRS("LHLAB1")="78" Then Response.Write "Selected"%>>78
											<Option <% If objRS("LHLAB1")="81" Then Response.Write "Selected"%>>81
											<Option <% If objRS("LHLAB1")="703" Then Response.Write "Selected"%>>703
											<Option <% If objRS("LHLAB1")="3901" Then Response.Write "Selected"%>>3901
											<Option <% If objRS("LHLAB1")="3902" Then Response.Write "Selected"%>>3902
											<Option <% If objRS("LHLAB1")="4005" Then Response.Write "Selected"%>>4005
											<Option <% If objRS("LHLAB1")="5102" Then Response.Write "Selected"%>>5102
											<Option <% If objRS("LHLAB1")="5103" Then Response.Write "Selected"%>>5103
											<Option <% If objRS("LHLAB1")="8201" Then Response.Write "Selected"%>>8201
											</Select> 
								<Select name=txtLHLAB2 >
											<Option <% If objRS("LHLAB2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LHLAB2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("LHLAB2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("LHLAB2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("LHLAB2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("LHLAB2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("LHLAB2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("LHLAB2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("LHLAB2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("LHLAB2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("LHLAB2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("LHLAB2")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("LHLAB2")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("LHLAB2")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("LHLAB2")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("LHLAB2")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("LHLAB2")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("LHLAB2")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("LHLAB2")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("LHLAB2")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("LHLAB2")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("LHLAB2")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("LHLAB2")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("LHLAB2")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("LHLAB2")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("LHLAB2")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("LHLAB2")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("LHLAB2")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("LHLAB2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("LHLAB2")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("LHLAB2")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("LHLAB2")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("LHLAB2")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("LHLAB2")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("LHLAB2")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("LHLAB2")="58" Then Response.Write "Selected"%>>58
											<Option <% If objRS("LHLAB2")="59" Then Response.Write "Selected"%>>59
											<Option <% If objRS("LHLAB2")="60" Then Response.Write "Selected"%>>60
											<Option <% If objRS("LHLAB2")="61" Then Response.Write "Selected"%>>61
											<Option <% If objRS("LHLAB2")="62" Then Response.Write "Selected"%>>62
											<Option <% If objRS("LHLAB2")="63" Then Response.Write "Selected"%>>63
											<Option <% If objRS("LHLAB2")="64" Then Response.Write "Selected"%>>64
											<Option <% If objRS("LHLAB2")="65" Then Response.Write "Selected"%>>65
											<Option <% If objRS("LHLAB2")="67" Then Response.Write "Selected"%>>67
											<Option <% If objRS("LHLAB2")="70" Then Response.Write "Selected"%>>70
											<Option <% If objRS("LHLAB2")="71" Then Response.Write "Selected"%>>71
											<Option <% If objRS("LHLAB2")="72" Then Response.Write "Selected"%>>72
											<Option <% If objRS("LHLAB2")="73" Then Response.Write "Selected"%>>73
											<Option <% If objRS("LHLAB2")="75" Then Response.Write "Selected"%>>75
											<Option <% If objRS("LHLAB2")="76" Then Response.Write "Selected"%>>76
											<Option <% If objRS("LHLAB2")="77" Then Response.Write "Selected"%>>77
											<Option <% If objRS("LHLAB2")="78" Then Response.Write "Selected"%>>78
											<Option <% If objRS("LHLAB2")="81" Then Response.Write "Selected"%>>81
											<Option <% If objRS("LHLAB2")="703" Then Response.Write "Selected"%>>703
											<Option <% If objRS("LHLAB2")="3901" Then Response.Write "Selected"%>>3901
											<Option <% If objRS("LHLAB2")="3902" Then Response.Write "Selected"%>>3902
											<Option <% If objRS("LHLAB2")="4005" Then Response.Write "Selected"%>>4005
											<Option <% If objRS("LHLAB2")="5102" Then Response.Write "Selected"%>>5102
											<Option <% If objRS("LHLAB2")="5103" Then Response.Write "Selected"%>>5103
											<Option <% If objRS("LHLAB2")="8201" Then Response.Write "Selected"%>>8201
											</Select> 
								</td>
								<td><Select name=txtLHLADR1 >
											<Option <% If objRS("LHLADR1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LHLADR1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("LHLADR1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("LHLADR1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("LHLADR1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("LHLADR1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("LHLADR1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("LHLADR1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("LHLADR1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("LHLADR1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("LHLADR1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("LHLADR1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("LHLADR1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("LHLADR1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("LHLADR1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("LHLADR1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("LHLADR1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("LHLADR1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("LHLADR1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("LHLADR1")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("LHLADR1")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("LHLADR1")="1404" Then Response.Write "Selected"%>>1404
											</Select> 
								<Select name=txtLHLADR2 >
											<Option <% If objRS("LHLADR2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LHLADR2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("LHLADR2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("LHLADR2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("LHLADR2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("LHLADR2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("LHLADR2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("LHLADR2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("LHLADR2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("LHLADR2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("LHLADR2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("LHLADR2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("LHLADR2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("LHLADR2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("LHLADR2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("LHLADR2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("LHLADR2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("LHLADR2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("LHLADR2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("LHLADR2")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("LHLADR2")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("LHLADR2")="1404" Then Response.Write "Selected"%>>1404
											</Select>
								</td>
                                <td><Select name=txtLHLADR345_1 >
											<Option <% If objRS("LHLADR345_1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LHLADR345_1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("LHLADR345_1")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("LHLADR345_1")="53" Then Response.Write "Selected"%>>53
											
											</Select> 
								<Select name=txtLHLADR345_2 >
											<Option <% If objRS("LHLADR345_2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LHLADR345_2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("LHLADR345_2")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("LHLADR345_2")="53" Then Response.Write "Selected"%>>53
											</Select>
								</td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">CMV:</td>
								<td colspan="3"><input type=radio name=txtLCMV value=POS <% If objRS("LCMV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtLCMV value=NEG <% If objRS("LCMV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtLCMV value=UNK <% If objRS("LCMV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>

								<td colspan="3" bgcolor="#dbdbdb">EBV:</td>
								<td colspan="3"><input type=radio name=txtLEBV value=POS <% If objRS("LEBV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtLEBV value=NEG <% If objRS("LEBV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtLEBV value=UNK <% If objRS("LEBV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>

							<tr></tr>
							<tr><td></td>

								<td colspan="3" bgcolor="#dbdbdb">Hep C:</td>
								<td colspan="3"><input type=radio name=txtLHCV value=POS <% If objRS("LHCV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtLHCV value=NEG <% If objRS("LHCV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtLHCV value=UNK <% If objRS("LHCV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>

								<td colspan="3" bgcolor="#dbdbdb">Hep C NAT:</td>
								<td colspan="3"><input type=radio name=txtLHCVNAT value=POS <% If objRS("LHCVNAT")="POS" or objRS("LHCVNAT")="Positive" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtLHCVNAT value=NEG <% If objRS("LHCVNAT")="NEG" or objRS("LHCVNAT")="Negative" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtLHCVNAT value=UNK <% If objRS("LHCVNAT")="UNK" or objRS("LHCVNAT")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>

							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Hep B core antibody:</td>
								<td colspan="3"><input type=radio name=txtLHBcAbV value=POS <% If objRS("LHBcAbV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtLHBcAbV value=NEG <% If objRS("LHBcAbV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtLHBcAbV value=UNK <% If objRS("LHBcAbV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Hep B surface antigen:</td>
								<td colspan="3"><input type=radio name=txtLHBsAgV value=POS <% If objRS("LHBsAgV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtLHBsAgV value=NEG <% If objRS("LHBsAgV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtLHBsAgV value=UNK <% If objRS("LHBsAgV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Hep B surface antibody:</td>
								<td colspan="3"><input type=radio name=txtLHBsAbV value=POS <% If objRS("LHBsAbV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtLHBsAbV value=NEG <% If objRS("LHBsAbV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtLHBsAbV value=UNK <% If objRS("LHBsAbV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">HIV:</td>
								<td colspan="3"><input type=radio name=txtLHIV value=POS <% If objRS("LHIV")="POS" or objRS("LHIV")="Positive" Then Response.Write "CHECKED"%> ID="Radio53">POS
										<input type=radio name=txtLHIV value=NEG <% If objRS("LHIV")="NEG" or objRS("LHIV")="Negative" Then Response.Write "CHECKED"%> ID="Radio54">NEG
										<input type=radio name=txtLHIV value=UNK <% If objRS("LHIV")="UNK" or objRS("LHIV")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%> ID="Radio55">UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">RPR:</td>
								<td colspan="3"><input type=radio name=txtLRPR value=POS <% If objRS("LRPR")="POS" or objRS("LRPR")="Positive" Then Response.Write "CHECKED"%> ID="Radio56">POS
										<input type=radio name=txtLRPR value=NEG <% If objRS("LRPR")="NEG" or objRS("LRPR")="Negative" Then Response.Write "CHECKED"%> ID="Radio57">NEG
										<input type=radio name=txtLRPR value=UNK <% If objRS("LRPR")="UNK" or objRS("LRPR")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%> ID="Radio58">UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">High Risk Donor for other Viral Disease<font color="Red">*</font>:</td>
								<td colspan="3"><input type=radio name=txtLHighRiskDonorViral value=Yes <% If objRS("LHighRiskDonorViral")="Yes" Then Response.Write "CHECKED"%> ID="Radio59">Yes
										<input type=radio name=txtLHighRiskDonorViral value=No <% If objRS("LHighRiskDonorViral")="No" Then Response.Write "CHECKED"%> ID="Radio60">No
										</td>

							</tr>
							<tr></tr>
							<tr valign=top><td></td>
								<td colspan="3" bgcolor="#dbdbdb" nowrap>Additional Donor Testing:</td>
								<td colspan="3"><textarea rows=3 cols=40 maxlength=4000 name=txtLDonorTest><%=objRS("LDonorTest")%></textarea></td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">Brain Death:</td>
								<td><input type=checkbox name="txtBrainDeath" value=1 <%if objRS("BrainDeath") then Response.Write "CHECKED"%>></td>
								<td bgcolor="#dbdbdb">Asystole:</td>
								<td ><input type=checkbox name="txtAsystole" value=1 <%if objRS("Asystole") then Response.Write "CHECKED"%>></td>
								<td bgcolor="#dbdbdb">Expanded Donor:</td>
								<td ><input type=checkbox name="txtExpandedDonor" value=1 <%if objRS("ExpandedDonor") then Response.Write "CHECKED"%>></td>


							</tr>
							<tr></tr>
							<%If FullAccess  then%>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Donor Cause of Death:</td>
								<td colspan="4"><Select name=txtDonorDeath>
											<Option <% If objRS("DonorDeath")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DonorDeath")="Trauma" Then Response.Write "Selected"%>>Trauma
											<Option <% If objRS("DonorDeath")="CVA" Then Response.Write "Selected"%>>CVA
											<Option <% If objRS("DonorDeath")="Anoxia" Then Response.Write "Selected"%>>Anoxia
											<Option <% If objRS("DonorDeath")="Other" Then Response.Write "Selected"%>>Other
											</Select>
								<input type=text name="txtDonorDeathOther" size=35  value="<%=objRS("DonorDeathOther")%>"></td>

							</tr>
	                        <%end if %>	
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr></tr>
							<tr><td ></td>
								<td  bgcolor="#dbdbdb">Was donor liver biopsied?</td>
								<td><input type=radio name=txtLiverBiopsied value=Yes <% If objRS("LiverBiopsied")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtLiverBiopsied value=No <% If objRS("LiverBiopsied")="No" Then Response.Write "CHECKED"%>>No
								</td>
								<td></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td></td>
							<td  bgcolor="#dbdbdb" align="right">If biopsy done, results: Fat content </td>
							<td ><input type=text name=txtFat size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=7 value=<%=objRS("Fat")%>>%</td>

						</tr>
						<tr></tr>
						<tr><td  width="18%"></td>
							<td  width="30%"></td>
							<td width="35%" bgcolor="#dbdbdb" align="right">Fibrosis present?</td>
							<td width="17%"><input type=radio name=txtFibrosis value=Yes <% If objRS("Fibrosis")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtFibrosis value=No <% If objRS("Fibrosis")="No" Then Response.Write "CHECKED"%>>No
								</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td></td>
							<td bgcolor="#dbdbdb" align="right">Lymphocytic infiltrate?</td>
							<td ><input type=radio name=txtLymphocyte value=Yes <% If objRS("Lymphocyte")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtLymphocyte value=No <% If objRS("Lymphocyte")="No" Then Response.Write "CHECKED"%>>No
								</td>

						</tr>
							</table>
					<%If objRS("LiverType")="Orthotopic Cadaveric Partial" or objRS("LiverType")="Heterotopic Cadaveric Partial" Then%>

							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="10%"></td>
								<td><font face="Arial Black">Donor Procedure</font>
											<Select name=txtPartialDonorProc>
											<Option <% If objRS("PartialDonorProc")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PartialDonorProc")="In-situ donor" Then Response.Write "Selected"%>>In-situ donor
											<Option <% If objRS("PartialDonorProc")="Ex-situ donor" Then Response.Write "Selected"%>>Ex-situ donor
											</Select></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr>
								<td width="18%"></td>
								<td width="16%" bgcolor="#dbdbdb">Segments of graft:</td>
								<td width="66%">Segment 1<input type=checkbox name=chkSegment1 value=1
										<% If objRS("Segment1") then Response.Write "Checked"%>>
									Segment 2<input type=checkbox name=chkSegment2 value=1
										<% If objRS("Segment2") then Response.Write "Checked"%>>
									Segment 3<input type=checkbox name=chkSegment3 value=1
										<% If objRS("Segment3") then Response.Write "Checked"%>>
									Segment 4<input type=checkbox name=chkSegment4 value=1
										<% If objRS("Segment4") then Response.Write "Checked"%>>
									Segment 5<input type=checkbox name=chkSegment5 value=1
										<% If objRS("Segment5") then Response.Write "Checked"%>>
									Segment 6<input type=checkbox name=chkSegment6 value=1
										<% If objRS("Segment6") then Response.Write "Checked"%>>
									Segment 7<input type=checkbox name=chkSegment7 value=1
										<% If objRS("Segment7") then Response.Write "Checked"%>>
									Segment 8<input type=checkbox name=chkSegment8 value=1
										<% If objRS("Segment8") then Response.Write "Checked"%>>
									</td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="10%"></td>
								<td><font face="Arial Black">Hepatic Vein Anatomy</font></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="18%"></td>
								<td width="82%">
									Left hepatic<input type=checkbox name=chkHVALHep value=1
										<% If objRS("HVALHep") then Response.Write "Checked"%>>
									Middle hepatic<input type=checkbox name=chkHVAMHep value=1
										<% If objRS("HVAMHep") then Response.Write "Checked"%>>
									Right hepatic<input type=checkbox name=chkHVARHep value=1
										<% If objRS("HVARHep") then Response.Write "Checked"%>>
									Aberrant right hepatic<input type=checkbox name=chkHVAAberrant value=1
										<% If objRS("HVAAberrant") then Response.Write "Checked"%>>
									IVC<input type=checkbox name=chkHVAIVC value=1
										<% If objRS("HVAIVC") then Response.Write "Checked"%>>
									</td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="10%"></td>
								<td><font face="Arial Black">Hepatic Artery Anatomy</font></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr></tr>
							<tr><td width="18%"></td>
								<td width="82%">
									Left hepatic<input type=checkbox name=chkPartialHAALHep value=1
										<% If objRS("PartialHAALHep") then Response.Write "Checked"%>>
									Right hepatic<input type=checkbox name=chkPartialHAARHep value=1
										<% If objRS("PartialHAARHep") then Response.Write "Checked"%>>
									Artery off left hepatic<input type=checkbox name=chkPartialHAAOffLHep value=1
										<% If objRS("PartialHAAOffLHep") then Response.Write "Checked"%>>
									Artery off right hepatic<input type=checkbox name=chkPartialHAAOffRHep value=1
										<% If objRS("PartialHAAOffRHep") then Response.Write "Checked"%>>
									Common hepatic<input type=checkbox name=chkPartialHAACommon value=1
										<% If objRS("PartialHAACommon") then Response.Write "Checked"%>>
									Celiac trunk<input type=checkbox name=chkPartialHAACeliac value=1
										<% If objRS("PartialHAACeliac") then Response.Write "Checked"%>>
									Other<input type=checkbox name=chkPartialHAAOther value=1
										<% If objRS("PartialHAAOther") then Response.Write "Checked"%>>
									</td>
							</tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb" >On Carrel Patch?
								<input type=radio name=txtLOnCarrelPatch value=Yes <% If objRS("LOnCarrelPatch")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtLOnCarrelPatch value=No <% If objRS("LOnCarrelPatch")="No" Then Response.Write "CHECKED"%>>No</td>
							</tr>
							<tr></tr>
							<tr><td ></td>
								<td align="right">If No, how arteries reconstructed?
								<Select name=txtLArteryReconstruct >
											<Option <% If objRS("LArteryReconstruct")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LArteryReconstruct")="Kept separate" Then Response.Write "Selected"%>>Kept separate
											<Option <% If objRS("LArteryReconstruct")="Combined into one" Then Response.Write "Selected"%>>Combined into one
											<Option <% If objRS("LArteryReconstruct")="Other" Then Response.Write "Selected"%>>Other
											<Option <% If objRS("LArteryReconstruct")="N/A" Then Response.Write "Selected"%>>N/A
											</Select></td>
							</tr>

							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="10%"></td>
								<td><font face="Arial Black">Portal Vein Anatomy</font></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="18%"></td>
								<td width="82%">
									Left portal vein<input type=checkbox name=chkPVALeft value=1
										<% If objRS("PVALeft") then Response.Write "Checked"%>>
									Right portal vein<input type=checkbox name=chkPVARight value=1
										<% If objRS("PVARight") then Response.Write "Checked"%>>
									Main portal vein<input type=checkbox name=chkPVAMain value=1
										<% If objRS("PVAMain") then Response.Write "Checked"%>>
									</td>
							</tr>

							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="10%"></td>
								<td><font face="Arial Black">Bile Duct Anatomy</font></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="18%"></td>
								<td width="82%">
									Left bile duct<input type=checkbox name=chkBDALeft value=1
										<% If objRS("BDALeft") then Response.Write "Checked"%>>
									Right bile duct<input type=checkbox name=chkBDARight value=1
										<% If objRS("BDARight") then Response.Write "Checked"%>>
									Main bile duct<input type=checkbox name=chkBDAMain value=1
										<% If objRS("BDAMain") then Response.Write "Checked"%>>
									Bill duct off left bile duct<input type=checkbox name=chkBDAOffLeft value=1
										<% If objRS("BDAOffLeft") then Response.Write "Checked"%>>
									Bill duct off right bile duct<input type=checkbox name=chkBDAOffRight value=1
										<% If objRS("BDAOffRight") then Response.Write "Checked"%>>
									Other<input type=checkbox name=chkBDAOther value=1
										<% If objRS("BDAOther") then Response.Write "Checked"%>>
									</td>
							</tr>

							</table>
						<%Else%>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="10%"></td>
								<td><font face="Arial Black">Hepatic Artery Anatomy</font></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr></tr>
							<tr><td width="18%"></td>
								<td width="82%">
									Conventional<input type=checkbox name=chkWholeHAAConventional value=1
										<% If objRS("WholeHAAConventional") then Response.Write "Checked"%>>
									Left hepatic off left gastric<input type=checkbox name=chkWholeHAAHepOff value=1
										<% If objRS("WholeHAAHepOff") then Response.Write "Checked"%>>
									Aberrant right hepatic<input type=checkbox name=chkWholeHAAAberrant value=1
										<% If objRS("WholeHAAAberrant") then Response.Write "Checked"%>>
									Celiomesenteric<input type=checkbox name=chkWholeHAACeliom value=1
										<% If objRS("WholeHAACeliom") then Response.Write "Checked"%>>
									Other: <input type=text name="txtOtherHAA" size=25 value="<%=objRS("OtherHAA")%>">
									</td>
							</tr>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="18%"></td>
								<td width="30%" bgcolor="#dbdbdb" >On Carrel Patch?</td>
								<td width="52%"><input type=radio name=txtLOnCarrelPatch value=Yes <% If objRS("LOnCarrelPatch")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtLOnCarrelPatch value=No <% If objRS("LOnCarrelPatch")="No" Then Response.Write "CHECKED"%>>No</td>

							</tr>
							<tr></tr>
							<tr><td ></td>

								<td bgcolor="#dbdbdb" align="right">If No, how many arteries?</td>
								<td><input type=text name=txtLArteryAnatomy size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=5 value=<%=objRS("LArteryAnatomy")%>>
								</td>
							</tr>
							<tr><td ></td>

								<td bgcolor="#dbdbdb" align="right">How arteries reconstructed?</td>
								<td><Select name=txtLArteryReconstruct >
											<Option <% If objRS("LArteryReconstruct")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LArteryReconstruct")="Kept separate" Then Response.Write "Selected"%>>Kept separate
											<Option <% If objRS("LArteryReconstruct")="Combined into one" Then Response.Write "Selected"%>>Combined into one
											<Option <% If objRS("LArteryReconstruct")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							</tr>
							<tr><td ></td>

								<td bgcolor="#dbdbdb" align="right">Used for the anastomosis?</td>
								<td><Select name=txtAnastomosis >
											<Option <% If objRS("Anastomosis")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Anastomosis")="Proper hepatic artery" Then Response.Write "Selected"%>>Proper hepatic artery
											<Option <% If objRS("Anastomosis")="Bifurcation of g.d.a. and common hepatic artery" Then Response.Write "Selected"%>>Bifurcation of g.d.a. and common hepatic artery
											<Option <% If objRS("Anastomosis")="Common hepatic artery" Then Response.Write "Selected"%>>Common hepatic artery
											<Option <% If objRS("Anastomosis")="Bifurcation of celiac trunk and splenic artery" Then Response.Write "Selected"%>>Bifurcation of celiac trunk and splenic artery
											<Option <% If objRS("Anastomosis")="Celiac trunk" Then Response.Write "Selected"%>>Celiac trunk
											<Option <% If objRS("Anastomosis")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							</tr>
							</table>
				

						<%End If
					%>
					<hr color="#191995">
				<font face="Arial Black">Donor Vessel Used From Same Donor</font><font color="Red">*</font>
				
					<input type=radio name=txtLDonorVesselUsed value="No" <% If objRS("LDonorVesselUsed")="No" Then Response.Write "CHECKED"%>> No
					<input type=radio name=txtLDonorVesselUsed value="Yes" <% If objRS("LDonorVesselUsed")="Yes" Then Response.Write "CHECKED"%>> Yes
					<br /><br /><i>Discard remaining vessels if box has been opened.</i>
				<hr color="#191995">
				<font face="Arial Black">Donor Vessel Stored</font>
				<% If objRS("ConsentStoreVessel")="Yes" and objRS("LHIV")="POS" Then %>
				<br /><font color=red>VESSELS CANNOT BE STORED FOR HIV POS DONOR</font>
				<%end If %>
				<% If objRS("ConsentStoreVessel")="Yes" and objRS("LHCV")="POS" Then %>
				<br /><font color=red>VESSELS CANNOT BE STORED FOR HCV POS DONOR</font>
				<%end If %>
				<% If objRS("ConsentStoreVessel")="Yes" and objRS("LHBsAgV")="POS" Then %>
				<br /><font color=red>VESSELS CANNOT BE STORED FOR HBVAntigen POS DONOR</font>
				<%end If %>
					<br>Consent obtained by procuring OPO <input type=text name=txtVesselOPO size=12 value="<%=objRS("VesselOPO")%>" > to store vessels?<font color="Red">*</font>
					<input type=radio name=txtConsentStoreVessel value="No" <% If objRS("ConsentStoreVessel")="No" Then Response.Write "CHECKED"%>> No
					<input type=radio name=txtConsentStoreVessel value="Yes" <% If objRS("ConsentStoreVessel")="Yes" Then Response.Write "CHECKED"%>> Yes (Enter below)
					<input type="hidden" name="txtConsentStoreVesselPrevious" value="<%=objRS("ConsentStoreVessel")%>" >
					<br>
					Consent info entered by: <%=objRS("ConsentStoreVesselCheck")%>
					<br>
					<% If objRS("ConsentStoreVessel")="Yes" and objRS("LHIV")<>"POS" and objRS("LHCV")<>"POS" and objRS("LHBsAgV")<>"POS" Then %>
					<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from VesselStorage Where OrganDonatedTxID="&Request.QueryString ("Tx")&" ", oConn, 1, 3 %>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td bgcolor="#dbdbdb" width="30%" align="center">Vessel <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="20%" align="center">X-Clamped Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="10%" align="center">Label#</td>
								<td bgcolor="#dbdbdb" width="30%" align="center">Preservation Fluid</td>
							</tr>
					<%if objRS4.EOF then %>		
							<tr>
								<td align="center"><Select name="txtNewVessel">
											<Option>Iliac vein
											<Option>Iliac artery
											</Select>
											</td>
							
								<td align="center"><input type=text name=txtNewStorageDate onBlur="validate_date(this,'Storage Date')" maxlength=10 size=10 ></td>
								<%If len(objRS("LCadaverUNOSID"))>0 then%>
								<td align="center"><input type=text name=txtNewLabel maxlength=50 size=10 value='<%=objRS("LCadaverUNOSID")%>' ></td>
								<%Else%>
								<td align="center"><i>UNOS DonorID #</i></td>
								<%End If%>
								<td align="center"> <Select name="txtNewPreservationFluid">
											<Option>
											<Option>HTK
											<Option>UW
									</select></td>
							</tr>
							<tr>
								<td align="center"><Select name="txtNewVessel2">
											<Option>Iliac artery
											<Option>Iliac vein
											
											</Select>
											</td>
							
								<td align="center"><input type=text name=txtNewStorageDate2 onBlur="validate_date(this,'Storage Date')" maxlength=10 size=10 ></td>
								<%If len(objRS("LCadaverUNOSID"))>0 then%>
								<td align="center"><input type=text name=txtNewLabel2 maxlength=50 size=10 value='<%=objRS("LCadaverUNOSID")%>' ></td>
								<%Else%>
								<td align="center"><i>UNOS DonorID #</i></td>
								<%End If%>
								<td align="center"> <Select name="txtNewPreservationFluid2">
											<Option>
											<Option>HTK
											<Option>UW
									</select></td>
							</tr>
							<%Else%>
							<tr>
								<td align="center"><Select name="txtNewVessel">
											<Option>
											<Option>Iliac artery
											<Option>Iliac vein
											</Select>
											</td>
							
								<td align="center"><input type=text name=txtNewStorageDate onBlur="validate_date(this,'Storage Date')" maxlength=10 size=10 ></td>
								<td align="center"><input type=text name=txtNewLabel maxlength=50 size=10 ></td>
								<td align="center"> <Select name="txtNewPreservationFluid">
											<Option>
											<Option>HTK
											<Option>UW
									</select></td>
							</tr>
							<%Do While not objRS4.EOF%>
							<tr>
								<td align="center"> <Select name="txtVessel<%=objRS4("VesselID")%>" >
											<Option <% If objRS4("Vessel")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("Vessel")="Iliac vein" Then Response.Write "Selected"%>>Iliac vein
											<Option <% If objRS4("Vessel")="Iliac artery" Then Response.Write "Selected"%>>Iliac artery
											<Option <% If objRS4("Vessel")="Inferior vena cava" Then Response.Write "Selected"%>>Inferior vena cava
											<Option <% If objRS4("Vessel")="Aorta" Then Response.Write "Selected"%>>Aorta
											<Option <% If objRS4("Vessel")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select>
										<input type=text name="txtOtherVessel<%=objRS4("VesselID")%>" maxlength=50 size=20 value="<%=objRS4("OtherVessel")%>"></td>
							
								<td align="center"><input type=text name="txtStorageDate<%=objRS4("VesselID")%>" size=10 onBlur="validate_date(this,'Storage Date')" maxlength=10 value="<%=objRS4("StorageDate")%>"></td>
								<td align="center"><input type=text name="txtLabel<%=objRS4("VesselID")%>" maxlength=50 size=10 value="<%=objRS4("Label")%>"></td>
								<td align="center"> <Select name="txtPreservationFluid<%=objRS4("VesselID")%>" >
											<Option <% If objRS4("PreservationFluid")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("PreservationFluid")="HTK" Then Response.Write "Selected"%>>HTK
											<Option <% If objRS4("PreservationFluid")="UW" Then Response.Write "Selected"%>>UW
											</select></td>
								</tr>
							<%objRS4.MoveNext
							Loop%>
							<%end if %>
						</table>
						<%objRS4.Close
						Set objRS4 = Nothing
						End If
				End If			%>

				<hr>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
								<td>
								<%If FullAccess  then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
							<td align="right"><form action="logistic.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay>
									<input type=submit name=btnSubmit value="Back"></form></td>

						</tr>
					</table>
				<%'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step1: Display the donor data of a selected Intestine Recipient from scroll bar
' *******************************************************************************************************
			elseIf not objRS2("PatientType")="Donor" and objRS2("Organ")="Intestine" Then
		'Update requested from donor.asp'
			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1
				If Request.Form("txtConsentStoreVessel")="Yes" then

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from VesselStorage where OrganDonatedTxID="&Request.QueryString ("Tx")&"  ", oConn, 1, 3

					Do While not objRS1.EOF

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE VesselStorage SET "

						'Add the value to the SQL string
						strSQL = strSQL & " Vessel = '"& Cstr(Request.Form("txtVessel"&objRS1("VesselID")))&"'"

						If Len(Request.Form("txtStorageDate"&objRS1("VesselID")))=0 Then
							strSQL = strSQL & ", StorageDate = Null"
						Else
							strSQL = strSQL & ", StorageDate = '"& Cstr(Request.Form("txtStorageDate"&objRS1("VesselID")))&"'"
						End If

						strSQL = strSQL & ", OtherVessel = '"& Cstr(Request.Form("txtOtherVessel"&objRS1("VesselID")))&"'"
						strSQL = strSQL & ", Label = '"& Cstr(newstr(Request.Form("txtLabel"&objRS1("VesselID"))))&"'"
						
						strSQL = strSQL & ", PreservationFluid = '"& Cstr(newstr(Request.Form("txtPreservationFluid"&objRS1("VesselID"))))&"'"
						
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
					objRS1.MoveNext
					Loop


					If Len(Request.Form("txtNewVessel"))>0 and Len(Request.Form("txtNewStorageDate"))>0  and Len(Request.Form("txtLCadaverUNOSID"))>0 Then

						'Start building the SQL string
						strInsert = "Insert into VesselStorage (UNOSID, Vessel, OrganDonated, OrganDonatedTxID, Location"
						strValues = "Values ('"&CStr(Request.Form("txtLCadaverUNOSID"))&"', '" & Cstr(Request.Form("txtNewVessel"))&"','Liver', '"&Cstr(Request.QueryString ("Tx"))&"' ,'OR Refrigerator' "

						If Len(Request.Form("txtNewStorageDate"))>0 Then
						strInsert = strInsert & ", StorageDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewStorageDate"))&"' "
						End If

						

						strInsert = strInsert & ", Label"
						If Len(Request.Form("txtNewLabel"))>0 then
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewLabel")))&"' "
						Else
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtLCadaverUNOSID")))&"' "
						End If

						strInsert = strInsert & ", PreservationFluid"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewPreservationFluid")))&"' "
					
						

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
						
						
						If Len(Request.Form("txtNewVessel2"))>0 and Len(Request.Form("txtNewStorageDate2"))>0  and Len(Request.Form("txtLCadaverUNOSID"))>0 Then

						'Start building the SQL string
						strInsert = "Insert into VesselStorage (UNOSID, Vessel, OrganDonated, OrganDonatedTxID, Location"
						strValues = "Values ('"&CStr(Request.Form("txtLCadaverUNOSID"))&"', '" & Cstr(Request.Form("txtNewVessel2"))&"','Liver', '"&Cstr(Request.QueryString ("Tx"))&"' ,'OR Refrigerator' "

						If Len(Request.Form("txtNewStorageDate2"))>0 Then
						strInsert = strInsert & ", StorageDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewStorageDate2"))&"' "
						End If

						

						strInsert = strInsert & ", Label"
						If Len(Request.Form("txtNewLabel2"))>0 then
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewLabel2")))&"' "
						Else
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtLCadaverUNOSID")))&"' "
						End If

						strInsert = strInsert & ", PreservationFluid"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewPreservationFluid2")))&"' "
					
						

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
                    objRS1.Close
					Set objRS1 = Nothing
					End If



				

					'Set required variables
					adCmdText = 1
					
					
					If Len(Request.Form("txtLCheck1"))>0 and Len(Request.Form("txtLCheck2"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Donor/Recipient ABO Compatibility','"&Cstr(objRS2("TxDate"))&"', '"& Cstr(Request.Form("txtLCheck1"))&" and "& Cstr(Request.Form("txtLCheck2"))&"','"&  Cstr(Request.Form("txtLCheckDate")) & "'   "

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
						
					ElseIf Len(Request.Form("txtLCheck1"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Donor/Recipient ABO Compatibility','"&Cstr(objRS2("TxDate"))&"', '"& Cstr(Request.Form("txtLCheck1"))&"','"&  Cstr(Request.Form("txtLCheckDate")) & "'   "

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
						
					ElseIf Len(Request.Form("txtLCheck2"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Donor/Recipient ABO Compatibility','"&Cstr(objRS2("TxDate"))&"', '"& Cstr(Request.Form("txtLCheck2"))&"','"&  Cstr(Request.Form("txtLCheckDate")) & "'   "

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
					
					

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxIClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					
					strSQL = strSQL & ", ICadaverUNOSID = '"& Cstr(Request.Form("txtICadaverUNOSID")) & "'"
					strSQL = strSQL & ", IMatchID = '"& Cstr(Request.Form("txtIMatchID")) & "'"
					strSQL = strSQL & ", IDistance = '"& Cstr(Request.Form("txtIDistance")) & "'"
					If Len(Request.Form("txtIHeight"))=0 Then
						
						If Len(Request.Form("txtinIHeight"))=0 Then
						strSQL = strSQL & ", inIHeight = Null"
						Else
						strSQL = strSQL & ", inIHeight = "& CInt(Request.Form("txtinIHeight"))
						End If
					    If Len(Request.Form("txtftIHeight"))=0 Then
						strSQL = strSQL & ", ftIHeight = Null"
					    Else
						strSQL = strSQL & ", ftIHeight = "& CInt(Request.Form("txtftIHeight"))
					    End If
					    IF Len(Request.Form("txtftIHeight"))>0 or Len(Request.Form("txtinIHeight"))>0 then
					    strSQL = strSQL & ", IHeight = " &CInt(((Request.Form("txtftIHeight") * 12)+ Request.Form("txtinIHeight")) * 2.54)
					    else
					    strSQL = strSQL & ", IHeight = Null"
					    End If 
					Else
						strSQL = strSQL & ", IHeight = "& CInt(Request.Form("txtIHeight"))
					    If Len(Request.Form("txtinIHeight"))=0 Then
						strSQL = strSQL & ", inIHeight = " &CInt(((Request.Form("txtIHeight") /30.48)-Fix(Request.Form("txtIHeight") / 30.48))*12)
						Else
						strSQL = strSQL & ", inIHeight = "& CInt(Request.Form("txtinIHeight"))
						End If
					    If Len(Request.Form("txtftIHeight"))=0 Then
						strSQL = strSQL & ", ftIHeight = " &CInt(Fix(Request.Form("txtIHeight") / 30.48))
					    Else
						strSQL = strSQL & ", ftIHeight = "& CInt(Request.Form("txtftIHeight"))
					    End If
					End If
					If Len(Request.Form("txtIAge"))=0 Then
						strSQL = strSQL & ", IAge = Null"
					Else
						strSQL = strSQL & ", IAge = "& CInt(Request.Form("txtIAge"))
					End If
					strSQL = strSQL & ", IGender = '"& Cstr(Request.Form("txtIGender")) & "'"
					strSQL = strSQL & ", IRace = '"& Cstr(Request.Form("txtIRace")) & "'"
					If Len(Request.Form("txtIWeight"))=0 Then
						
						If Len(Request.Form("txtlbsIWeight"))=0 Then
						strSQL = strSQL & ", IWeight = Null"
						strSQL = strSQL & ", lbsIWeight = Null"
						Else
						strSQL = strSQL & ", IWeight = " &CDbl(Request.Form("txtlbsIWeight")/2.2)
						strSQL = strSQL & ", lbsIWeight = "& CInt(Request.Form("txtlbsIWeight"))
						End If
					Else
						strSQL = strSQL & ", IWeight = "& CDbl(Request.Form("txtIWeight"))
                        strSQL = strSQL & ", lbsIWeight = " &CInt(Request.Form("txtIWeight")*2.2)
					End If
					strSQL = strSQL & ", IntestineBiopsied = '"& Cstr(Request.Form("txtIntestineBiopsied")) & "'"
					If Len(Request.Form("txtFat"))=0 Then
						strSQL = strSQL & ", Fat = Null"
					Else
						strSQL = strSQL & ", Fat = "& CInt(Request.Form("txtFat"))
					End If
					strSQL = strSQL & ", Fibrosis = '"& Cstr(Request.Form("txtFibrosis")) & "'"
					strSQL = strSQL & ", Lymphocyte = '"& Cstr(Request.Form("txtLymphocyte")) & "'"

					strSQL = strSQL & ", IABO = '"& Cstr(Request.Form("txtIABO")) & "'"
					strSQL = strSQL & ", IRh = '"& Cstr(Request.Form("txtIRh")) & "'"
					If Len(Request.Form("txtICheck1"))>0 then
					strSQL = strSQL & ", ICheck1 = '"& Cstr(Request.Form("txtICheck1")) & "'"
					End If
					If Len(Request.Form("txtICheck2"))>0 then
					strSQL = strSQL & ", ICheck2 = '"& Cstr(Request.Form("txtICheck2")) & "'"
					End IF
					If Len(Request.Form("txtICheckDate"))>0 then
					strSQL = strSQL & ", ICheckDate = '"&  Cstr(Request.Form("txtICheckDate")) & "'"
					End IF
					strSQL = strSQL & ", IHLAA1 = '"& Cstr(Request.Form("txtIHLAA1")) & "'"
					strSQL = strSQL & ", IHLAA2 = '"& Cstr(Request.Form("txtIHLAA2")) & "'"
					strSQL = strSQL & ", IHLAB1 = '"& Cstr(Request.Form("txtIHLAB1")) & "'"
					strSQL = strSQL & ", IHLAB2 = '"& Cstr(Request.Form("txtIHLAB2")) & "'"
					strSQL = strSQL & ", IHLADR1 = '"& Cstr(Request.Form("txtIHLADR1")) & "'"
					strSQL = strSQL & ", IHLADR2 = '"& Cstr(Request.Form("txtIHLADR2")) & "'"
					strSQL = strSQL & ", ICMV = '"& Cstr(Request.Form("txtICMV")) & "'"
					strSQL = strSQL & ", IHCV = '"& Cstr(Request.Form("txtIHCV")) & "'"
					strSQL = strSQL & ", IHCVNAT = '"& Cstr(Request.Form("txtIHCVNAT")) & "'"
					strSQL = strSQL & ", IEBV = '"& Cstr(Request.Form("txtIEBV")) & "'"
					strSQL = strSQL & ", IHBcAbV = '"& Cstr(Request.Form("txtIHBcAbV")) & "'"
					strSQL = strSQL & ", IHBsAgV = '"& Cstr(Request.Form("txtIHBsAgV")) & "'"
					strSQL = strSQL & ", IHBsAbV = '"& Cstr(Request.Form("txtIHBsAbV")) & "'"
					strSQL = strSQL & ", IRPR = '"& Cstr(Request.Form("txtIRPR")) & "'"
					strSQL = strSQL & ", IHIV = '"& Cstr(Request.Form("txtIHIV")) & "'"
					strSQL = strSQL & ", IHighRiskDonorViral = '"& Cstr(Request.Form("txtIHighRiskDonorViral")) & "'"
					If Request.Form("txtBrainDeath") = 1 Then
					strSQL = strSQL & ", BrainDeath = 1 "
					Else
					strSQL = strSQL & ", BrainDeath = 0 "
					End If
					strSQL = strSQL & ", DonorDeath = '"& Cstr(Request.Form("txtDonorDeath")) & "'"
					strSQL = strSQL & ", DonorDeathOther = '"& Cstr(Request.Form("txtDonorDeathOther")) & "'"
					strSQL = strSQL & ", IDonorTest = '"& Cstr(newstr(Request.Form("txtIDonorTest"))) & "'"
					
					If Request.Form("txtAsystole") = 1 Then
					strSQL = strSQL & ", Asystole = 1 "
					Else
					strSQL = strSQL & ", Asystole = 0 "
					End If
					If Request.Form("txtExpandedDonor") = 1 Then
					strSQL = strSQL & ", ExpandedDonor = 1 "
					Else
					strSQL = strSQL & ", ExpandedDonor = 0 "
					End If

					If Request.Form("chkWholeHAAConventional")=1 Then
						strSQL = strSQL & ", WholeHAAConventional = 1"
					Else
					strSQL = strSQL & ", WholeHAAConventional = 0"
					End If

					If Request.Form("chkWholeHAAHepOff")=1 Then
						strSQL = strSQL & ", WholeHAAHepOff = 1"
					Else
					strSQL = strSQL & ", WholeHAAHepOff = 0"
					End If

					If Request.Form("chkWholeHAAAberrant")=1 Then
						strSQL = strSQL & ", WholeHAAAberrant = 1"
					Else
					strSQL = strSQL & ", WholeHAAAberrant = 0"
					End If

					If Request.Form("chkWholeHAACeliom")=1 Then
						strSQL = strSQL & ", WholeHAACeliom = 1"
					Else
					strSQL = strSQL & ", WholeHAACeliom = 0"
					End If
					strSQL = strSQL & ", OtherHAA = '"& Cstr(Request.Form("txtOtherHAA")) & "'"
					If Len(Request.Form("txtIArteryAnatomy"))=0 Then
						strSQL = strSQL & ", IArteryAnatomy = Null"
					Else
						strSQL = strSQL & ", IArteryAnatomy = "& CInt(Request.Form("txtIArteryAnatomy"))
					End If
					strSQL = strSQL & ", IOnCarrelPatch = '"& Cstr(Request.Form("txtIOnCarrelPatch")) & "'"
					strSQL = strSQL & ", IArteryReconstruct = '"& Cstr(Request.Form("txtIArteryReconstruct")) & "'"
					strSQL = strSQL & ", Anastomosis = '"& Cstr(Request.Form("txtAnastomosis")) & "'"
					strSQL = strSQL & ", ConsentStoreVessel = '"& Cstr(Request.Form("txtConsentStoreVessel")) & "'"
					strSQL = strSQL & ", VesselOPO = '"& Cstr(Request.Form("txtVesselOPO")) & "'"
					If Len(Request.Form("txtConsentStoreVessel"))>0 and Request.Form("txtConsentStoreVessel")<>Request.Form("txtConsentStoreVesselPrevious") then
					strSQL = strSQL & ", ConsentStoreVesselCheck = '"& Cstr(UserRS("UserName")) & "'"
					End If
					strSQL = strSQL & ", IDonorVesselUsed = '"& Cstr(Request.Form("txtIDonorVesselUsed")) & "'"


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

				

				'add reminder
				If Request.Form("txtIHighRiskDonorViral")="Yes" then
							
							
							Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select* from IDReviewHighRiskDonors where  PatientID = " & Request.QueryString("ID")&" and  TxID = " & Request.QueryString("Tx")&" ", oConn, 1, 3
							
							if objRS1.EOF then
							
							 'Set required variables
							adCmdText = 1

							'Start building the SQL string
							strInsert = "Insert into IDReviewHighRiskDonors (PatientID, TxID,  Organ, TxDate, Removed"
							strValues = "Values (" &Request.QueryString("ID")& _
									"," & Request.QueryString("Tx")&", 'Intestine','"&objRS2("TxDate")&"', '0'"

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
							
							
							
							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '1-3 months high risk post-transplant labs due','"&DateAdd("m",3,objRS2("TxDate"))&"'"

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
							
							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '12 months high risk post-transplant labs due','"&DateAdd("m",12,objRS2("TxDate"))&"'"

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
							
							End IF
							objRS1.Close
					        Set objRS1 = Nothing
							
							
					End If	
					
					'If Hep C Ab+ Donor and Hep C NAT- Recipient
				    If Request.Form("txtIHCV")="POS" and objRS2("HCVRNA")="Negative" then
							
							'Set required variables
							adCmdText = 1

														
							
							Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select* from IDReviewHepCDonors where PatientID = " & Request.QueryString("ID")&" and  TxID = " & Request.QueryString("Tx")&" ", oConn, 1, 3
							
							if objRS1.EOF then
							
							 
							'Start building the SQL string
							strInsert = "Insert into IDReviewHepCDonors (PatientID, TxID,  Organ, TxDate, Removed"
							strValues = "Values (" &Request.QueryString("ID")& _
									"," & Request.QueryString("Tx")&", 'Intestine','"&objRS2("TxDate")&"', '0'"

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
							
							
							
							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '1 month labs for HCV Ab+ Donor','"&DateAdd("m",1,objRS2("TxDate"))&"'"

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
							
							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '3 months labs for HCV Ab+ Donor','"&DateAdd("m",3,objRS2("TxDate"))&"'"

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
							
							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '6 months labs for HCV Ab+ Donor','"&DateAdd("m",6,objRS2("TxDate"))&"'"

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
							
							End IF
							objRS1.Close
					        Set objRS1 = Nothing
							
					End If	
					
					
					If Request.Form("txtLCMV")="POS" and objRS2("CMVAb")="Negative" then
							'3 months post-tx reminder
							'Add one reminder for 3month post-tx to call Ajit when donor CMV Pos and Recipient CMV Neg .

							'Set required variables
							adCmdText = 1

							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
							strValues = "Values (" &Request.QueryString("ID")& _
									",'"&DateAdd("m", 3, CDate(objRS2("TxDate")))&"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Call Ajit at 3 months post-tx because donor CMV positive and recipient CMV negative.'"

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

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qTxIClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTransplant"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Tx")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form onsubmit="return formvalidationintestine(this)"  action="donor.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%="Intestine "&objRS("IntestineType")%></font></p></td>
							<td><p>Tx on: <font color="Red"><%=objRS("TxDate")%></font></p></td>
					</tr>
					</table>

<%' ******************************************************************************************************
' * Cadaveric Intestine
' *******************************************************************************************************

		%>
					<hr color="#191995">
<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr>
								<td><font face="Arial Black">Donor ABO and Recipient ABO Compatibility Checked By:</font>
								<%If Len(objRS("ICheck1"))>0 then%>
								<%=objRS("ICheck1")%>
								<%Else%>
								<input type=text name="txtICheck1" size=10 value="<%=objRS("ICheck1")%>" ID="Text9"> 
								<%end if%>
								and 
								<%If Len(objRS("ICheck2"))>0 then%>
								<%=objRS("ICheck2")%>
								<%Else%>
								<input type=text name="txtICheck2" size=10 value="<%=objRS("ICheck2")%>" ID="Text10"> 
								<%end if%>
								on
								<%If Len(objRS("ICheckDate"))>0 then %>
								<%=objRS("ICheckDate")%>
								<%Else%>
								<input type=text name="txtICheckDate" size=20 value="<%=objRS("ICheckDate")%>" ID="Text11"> 
								<%end If%>
								</td></tr>
							</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="18%"><p><font face="Arial Black">Intestine Donor</font></p></td>

							<td width="19%" bgcolor="#dbdbdb"><font color="Purple">UNOS donor ID#<input type=text name="txtICadaverUNOSID" size=13 value="<%=objRS("ICadaverUNOSID")%>"></td>
						<%If FullAccess  then%>	
							<td width="19%" bgcolor="#dbdbdb">Match ID#<input type=text name="txtIMatchID" size=13 value="<%=objRS("IMatchID")%>"></td>
							<td width="16%" bgcolor="#dbdbdb">Race:</td>
							<td width="29%"><Select name=txtIRace >
											<Option <% If objRS("IRace")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("IRace")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("IRace")="AK N" Then Response.Write "Selected"%>>AK N
											<Option <% If objRS("IRace")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("IRace")="H" Then Response.Write "Selected"%>>H
											<Option <% If objRS("IRace")="NA" Then Response.Write "Selected"%>>NA
											<Option <% If objRS("IRace")="PI" Then Response.Write "Selected"%>>PI
											<Option <% If objRS("IRace")="W" Then Response.Write "Selected"%>>W
											</Select></td>

						</tr>
						<tr></tr>
						<tr>
							<td ></td>

							<td bgcolor="#dbdbdb">Distance</td>
							<td><Select name=txtIDistance >
											<Option <% If objRS("IDistance")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("IDistance")="Local OPO (Puget Sound)" Then Response.Write "Selected"%>>Local OPO (Puget Sound)
											<Option <% If objRS("IDistance")="Local OPO (Rest of WA/Idaho)" Then Response.Write "Selected"%>>Local OPO (Rest of WA/Idaho)
											<Option <% If objRS("IDistance")="Local OPO (Montana)" Then Response.Write "Selected"%>>Local OPO (Montana)
											<Option <% If objRS("IDistance")="Local OPO (Alaska)" Then Response.Write "Selected"%>>Local OPO (Alaska)
											<Option <% If objRS("IDistance")="Regional (Oregon)" Then Response.Write "Selected"%>>Regional (Oregon)
											<Option <% If objRS("IDistance")="Regional (Hawaii)" Then Response.Write "Selected"%>>Regional (Hawaii)
											<Option <% If objRS("IDistance")="National (all other)" Then Response.Write "Selected"%>>National (all other)
											</Select></td>
							<td ></td>
							<td ></td>

						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td width="18%"></td>
							<td width="8%" bgcolor="#dbdbdb">Height:</td>
							<td width="12%"><input type=text name=txtIHeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<%=objRS("IHeight")%>>cm.</td>
							<td width="8%" bgcolor="#dbdbdb">Weight:</td>
							<td width="12%"><input type=text name=txtIWeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<% If Len(objRS("IWeight"))>0 Then Response.Write Round(objRS("IWeight"),1)%>>kg.</td>
							<td width="8%"bgcolor="#dbdbdb">Age:</td>
							<td width="14%"><input type=text name=txtIAge onBlur="checkNumeric(this,0,100,'','','');" maxlength=3 size=3 value=<%=objRS("IAge")%>> years</td>
							<td width="8%"bgcolor="#dbdbdb">Gender:</td>
							<td width="12%"><Select name=txtIGender >
											<Option <% If objRS("IGender")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("IGender")="Male" Then Response.Write "Selected"%>>Male
											<Option <% If objRS("IGender")="Female" Then Response.Write "Selected"%>>Female
											</Select></td>
						</tr>
						<tr><td ></td>
						<%end if %>
							<td bgcolor="#dbdbdb">Height:</td>
							<td ><input type=text name=txtftIHeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<%=objRS("ftIHeight")%>>ft.</td>
							<td ><input type=text name=txtinIHeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<%=objRS("inIHeight")%>>in.</td>
							<td ><input type=text name=txtlbsIWeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<%=objRS("lbsIWeight")%>>lbs.</td>
							<td ></td>
							<td ></td>
						</tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td width="18%"></td>
						
							<td width="11%" bgcolor="#dbdbdb">ABO:</td>
							<td width="11%"><Select name=txtIABO >
											<Option <% If objRS("IABO")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("IABO")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS("IABO")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("IABO")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("IABO")="AB" Then Response.Write "Selected"%>>AB
											<Option <% If objRS("IABO")="A1" Then Response.Write "Selected"%>>A1
											<Option <% If objRS("IABO")="A2" Then Response.Write "Selected"%>>A2
											<Option <% If objRS("IABO")="A1B" Then Response.Write "Selected"%>>A1B
											<Option <% If objRS("IABO")="A2B" Then Response.Write "Selected"%>>A2B
											</Select></td>
							<td bgcolor="#dbdbdb" width="12%">Rhesus:</td>
							<td width="48%"><input type=radio name=txtIRh value=POS <% If objRS("IRh")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtIRh value=NEG <% If objRS("IRh")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtIRh value=UNK <% If objRS("IRh")="UNK" Then Response.Write "CHECKED"%>>UNK</td>


						</tr>
						
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="18%"></td>
								<td width="9%"></td>
								<td width="12%">A</td>
								<td width="12%">A</td>
								<td width="12%">B</td>
								<td width="11%">B</td>
								<td width="13%">DR</td>
								<td width="13%">DR</td>
							</tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">HLA:</td>
								<td><Select name=txtIHLAA1 >
											<Option <% If objRS("IHLAA1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("IHLAA1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("IHLAA1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("IHLAA1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("IHLAA1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("IHLAA1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("IHLAA1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("IHLAA1")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("IHLAA1")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("IHLAA1")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("IHLAA1")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("IHLAA1")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("IHLAA1")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("IHLAA1")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("IHLAA1")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("IHLAA1")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("IHLAA1")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("IHLAA1")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("IHLAA1")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("IHLAA1")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("IHLAA1")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("IHLAA1")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("IHLAA1")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("IHLAA1")="69" Then Response.Write "Selected"%>>69
											<Option <% If objRS("IHLAA1")="74" Then Response.Write "Selected"%>>74
											<Option <% If objRS("IHLAA1")="80" Then Response.Write "Selected"%>>80
											<Option <% If objRS("IHLAA1")="203" Then Response.Write "Selected"%>>203
											<Option <% If objRS("IHLAA1")="210" Then Response.Write "Selected"%>>210
											<Option <% If objRS("IHLAA1")="2403" Then Response.Write "Selected"%>>2403
											</Select> </td>
								<td><Select name=txtIHLAA2 >
											<Option <% If objRS("IHLAA2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("IHLAA2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("IHLAA2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("IHLAA2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("IHLAA2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("IHLAA2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("IHLAA2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("IHLAA2")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("IHLAA2")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("IHLAA2")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("IHLAA2")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("IHLAA2")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("IHLAA2")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("IHLAA2")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("IHLAA2")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("IHLAA2")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("IHLAA2")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("IHLAA2")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("IHLAA2")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("IHLAA2")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("IHLAA2")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("IHLAA2")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("IHLAA2")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("IHLAA2")="69" Then Response.Write "Selected"%>>69
											<Option <% If objRS("IHLAA2")="74" Then Response.Write "Selected"%>>74
											<Option <% If objRS("IHLAA2")="80" Then Response.Write "Selected"%>>80
											<Option <% If objRS("IHLAA2")="203" Then Response.Write "Selected"%>>203
											<Option <% If objRS("IHLAA2")="210" Then Response.Write "Selected"%>>210
											<Option <% If objRS("IHLAA2")="2403" Then Response.Write "Selected"%>>2403
											</Select> </td>
								<td><Select name=txtIHLAB1 >
											<Option <% If objRS("IHLAB1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("IHLAB1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("IHLAB1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("IHLAB1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("IHLAB1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("IHLAB1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("IHLAB1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("IHLAB1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("IHLAB1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("IHLAB1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("IHLAB1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("IHLAB1")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("IHLAB1")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("IHLAB1")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("IHLAB1")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("IHLAB1")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("IHLAB1")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("IHLAB1")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("IHLAB1")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("IHLAB1")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("IHLAB1")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("IHLAB1")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("IHLAB1")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("IHLAB1")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("IHLAB1")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("IHLAB1")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("IHLAB1")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("IHLAB1")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("IHLAB1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("IHLAB1")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("IHLAB1")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("IHLAB1")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("IHLAB1")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("IHLAB1")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("IHLAB1")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("IHLAB1")="58" Then Response.Write "Selected"%>>58
											<Option <% If objRS("IHLAB1")="59" Then Response.Write "Selected"%>>59
											<Option <% If objRS("IHLAB1")="60" Then Response.Write "Selected"%>>60
											<Option <% If objRS("IHLAB1")="61" Then Response.Write "Selected"%>>61
											<Option <% If objRS("IHLAB1")="62" Then Response.Write "Selected"%>>62
											<Option <% If objRS("IHLAB1")="63" Then Response.Write "Selected"%>>63
											<Option <% If objRS("IHLAB1")="64" Then Response.Write "Selected"%>>64
											<Option <% If objRS("IHLAB1")="65" Then Response.Write "Selected"%>>65
											<Option <% If objRS("IHLAB1")="67" Then Response.Write "Selected"%>>67
											<Option <% If objRS("IHLAB1")="70" Then Response.Write "Selected"%>>70
											<Option <% If objRS("IHLAB1")="71" Then Response.Write "Selected"%>>71
											<Option <% If objRS("IHLAB1")="72" Then Response.Write "Selected"%>>72
											<Option <% If objRS("IHLAB1")="73" Then Response.Write "Selected"%>>73
											<Option <% If objRS("IHLAB1")="75" Then Response.Write "Selected"%>>75
											<Option <% If objRS("IHLAB1")="76" Then Response.Write "Selected"%>>76
											<Option <% If objRS("IHLAB1")="77" Then Response.Write "Selected"%>>77
											<Option <% If objRS("IHLAB1")="78" Then Response.Write "Selected"%>>78
											<Option <% If objRS("IHLAB1")="81" Then Response.Write "Selected"%>>81
											<Option <% If objRS("IHLAB1")="703" Then Response.Write "Selected"%>>703
											<Option <% If objRS("IHLAB1")="3901" Then Response.Write "Selected"%>>3901
											<Option <% If objRS("IHLAB1")="3902" Then Response.Write "Selected"%>>3902
											<Option <% If objRS("IHLAB1")="4005" Then Response.Write "Selected"%>>4005
											<Option <% If objRS("IHLAB1")="5102" Then Response.Write "Selected"%>>5102
											<Option <% If objRS("IHLAB1")="5103" Then Response.Write "Selected"%>>5103
											<Option <% If objRS("IHLAB1")="8201" Then Response.Write "Selected"%>>8201
											</Select> </td>
								<td><Select name=txtIHLAB2 >
											<Option <% If objRS("IHLAB2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("IHLAB2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("IHLAB2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("IHLAB2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("IHLAB2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("IHLAB2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("IHLAB2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("IHLAB2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("IHLAB2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("IHLAB2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("IHLAB2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("IHLAB2")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("IHLAB2")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("IHLAB2")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("IHLAB2")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("IHLAB2")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("IHLAB2")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("IHLAB2")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("IHLAB2")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("IHLAB2")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("IHLAB2")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("IHLAB2")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("IHLAB2")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("IHLAB2")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("IHLAB2")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("IHLAB2")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("IHLAB2")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("IHLAB2")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("IHLAB2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("IHLAB2")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("IHLAB2")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("IHLAB2")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("IHLAB2")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("IHLAB2")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("IHLAB2")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("IHLAB2")="58" Then Response.Write "Selected"%>>58
											<Option <% If objRS("IHLAB2")="59" Then Response.Write "Selected"%>>59
											<Option <% If objRS("IHLAB2")="60" Then Response.Write "Selected"%>>60
											<Option <% If objRS("IHLAB2")="61" Then Response.Write "Selected"%>>61
											<Option <% If objRS("IHLAB2")="62" Then Response.Write "Selected"%>>62
											<Option <% If objRS("IHLAB2")="63" Then Response.Write "Selected"%>>63
											<Option <% If objRS("IHLAB2")="64" Then Response.Write "Selected"%>>64
											<Option <% If objRS("IHLAB2")="65" Then Response.Write "Selected"%>>65
											<Option <% If objRS("IHLAB2")="67" Then Response.Write "Selected"%>>67
											<Option <% If objRS("IHLAB2")="70" Then Response.Write "Selected"%>>70
											<Option <% If objRS("IHLAB2")="71" Then Response.Write "Selected"%>>71
											<Option <% If objRS("IHLAB2")="72" Then Response.Write "Selected"%>>72
											<Option <% If objRS("IHLAB2")="73" Then Response.Write "Selected"%>>73
											<Option <% If objRS("IHLAB2")="75" Then Response.Write "Selected"%>>75
											<Option <% If objRS("IHLAB2")="76" Then Response.Write "Selected"%>>76
											<Option <% If objRS("IHLAB2")="77" Then Response.Write "Selected"%>>77
											<Option <% If objRS("IHLAB2")="78" Then Response.Write "Selected"%>>78
											<Option <% If objRS("IHLAB2")="81" Then Response.Write "Selected"%>>81
											<Option <% If objRS("IHLAB2")="703" Then Response.Write "Selected"%>>703
											<Option <% If objRS("IHLAB2")="3901" Then Response.Write "Selected"%>>3901
											<Option <% If objRS("IHLAB2")="3902" Then Response.Write "Selected"%>>3902
											<Option <% If objRS("IHLAB2")="4005" Then Response.Write "Selected"%>>4005
											<Option <% If objRS("IHLAB2")="5102" Then Response.Write "Selected"%>>5102
											<Option <% If objRS("IHLAB2")="5103" Then Response.Write "Selected"%>>5103
											<Option <% If objRS("IHLAB2")="8201" Then Response.Write "Selected"%>>8201
											</Select> </td>
								</td>
								<td><Select name=txtIHLADR1 >
											<Option <% If objRS("IHLADR1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("IHLADR1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("IHLADR1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("IHLADR1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("IHLADR1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("IHLADR1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("IHLADR1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("IHLADR1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("IHLADR1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("IHLADR1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("IHLADR1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("IHLADR1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("IHLADR1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("IHLADR1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("IHLADR1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("IHLADR1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("IHLADR1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("IHLADR1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("IHLADR1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("IHLADR1")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("IHLADR1")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("IHLADR1")="1404" Then Response.Write "Selected"%>>1404
											</Select> </td>
								<td><Select name=txtIHLADR2 >
											<Option <% If objRS("IHLADR2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("IHLADR2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("IHLADR2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("IHLADR2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("IHLADR2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("IHLADR2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("IHLADR2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("IHLADR2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("IHLADR2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("IHLADR2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("IHLADR2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("IHLADR2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("IHLADR2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("IHLADR2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("IHLADR2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("IHLADR2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("IHLADR2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("IHLADR2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("IHLADR2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("IHLADR2")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("IHLADR2")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("IHLADR2")="1404" Then Response.Write "Selected"%>>1404
											</Select>
								</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">CMV:</td>
								<td colspan="3"><input type=radio name=txtICMV value=POS <% If objRS("ICMV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtICMV value=NEG <% If objRS("ICMV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtICMV value=UNK <% If objRS("ICMV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>

								<td colspan="3" bgcolor="#dbdbdb">EBV:</td>
								<td colspan="3"><input type=radio name=txtIEBV value=POS <% If objRS("IEBV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtIEBV value=NEG <% If objRS("IEBV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtIEBV value=UNK <% If objRS("IEBV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>

							<tr></tr>
							<tr><td></td>

								<td colspan="3" bgcolor="#dbdbdb">Hep C:</td>
								<td colspan="3"><input type=radio name=txtIHCV value=POS <% If objRS("IHCV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtIHCV value=NEG <% If objRS("IHCV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtIHCV value=UNK <% If objRS("IHCV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>

								<td colspan="3" bgcolor="#dbdbdb">Hep C NAT:</td>
								<td colspan="3"><input type=radio name=txtIHCVNAT value=POS <% If objRS("IHCVNAT")="POS" or objRS("IHCVNAT")="Positive" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtIHCVNAT value=NEG <% If objRS("IHCVNAT")="NEG" or objRS("IHCVNAT")="Negative" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtIHCVNAT value=UNK <% If objRS("IHCVNAT")="UNK" or objRS("IHCVNAT")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>

							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Hep B core antibody:</td>
								<td colspan="3"><input type=radio name=txtIHBcAbV value=POS <% If objRS("IHBcAbV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtIHBcAbV value=NEG <% If objRS("IHBcAbV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtIHBcAbV value=UNK <% If objRS("IHBcAbV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Hep B surface antigen:</td>
								<td colspan="3"><input type=radio name=txtIHBsAgV value=POS <% If objRS("IHBsAgV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtIHBsAgV value=NEG <% If objRS("IHBsAgV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtIHBsAgV value=UNK <% If objRS("IHBsAgV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Hep B surface antibody:</td>
								<td colspan="3"><input type=radio name=txtIHBsAbV value=POS <% If objRS("IHBsAbV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtIHBsAbV value=NEG <% If objRS("IHBsAbV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtIHBsAbV value=UNK <% If objRS("IHBsAbV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">HIV:</td>
								<td colspan="3"><input type=radio name=txtIHIV value=POS <% If objRS("IHIV")="POS" or objRS("IHIV")="Positive" Then Response.Write "CHECKED"%> ID="Radio17">POS
										<input type=radio name=txtIHIV value=NEG <% If objRS("IHIV")="NEG" or objRS("IHIV")="Negative" Then Response.Write "CHECKED"%> ID="Radio18">NEG
										<input type=radio name=txtIHIV value=UNK <% If objRS("IHIV")="UNK" or objRS("IHIV")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%> ID="Radio19">UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">RPR:</td>
								<td colspan="3"><input type=radio name=txtIRPR value=POS <% If objRS("IRPR")="POS" or objRS("IRPR")="Positive" Then Response.Write "CHECKED"%> ID="Radio20">POS
										<input type=radio name=txtIRPR value=NEG <% If objRS("IRPR")="NEG" or objRS("IRPR")="Negative" Then Response.Write "CHECKED"%> ID="Radio21">NEG
										<input type=radio name=txtIRPR value=UNK <% If objRS("IRPR")="UNK" or objRS("IRPR")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%> ID="Radio22">UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">High Risk Donor for other Viral Disease<font color="Red">*</font>:</td>
								<td colspan="3"><input type=radio name=txtIHighRiskDonorViral value=Yes <% If objRS("IHighRiskDonorViral")="Yes" Then Response.Write "CHECKED"%> ID="Radio1">Yes
										<input type=radio name=txtIHighRiskDonorViral value=No <% If objRS("IHighRiskDonorViral")="No" Then Response.Write "CHECKED"%> ID="Radio2">No
										</td>

							</tr>
							<tr></tr>
							<tr valign=top><td></td>
								<td colspan="3" bgcolor="#dbdbdb" nowrap>Additional Donor Testing:</td>
								<td colspan="3"><textarea rows=3 cols=40 maxlength=4000 name=txtIDonorTest><%=objRS("IDonorTest")%></textarea></td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb">Brain Death:</td>
								<td><input type=checkbox name="txtBrainDeath" value=1 <%if objRS("BrainDeath") then Response.Write "CHECKED"%>></td>
								<td bgcolor="#dbdbdb">Asystole:</td>
								<td ><input type=checkbox name="txtAsystole" value=1 <%if objRS("Asystole") then Response.Write "CHECKED"%>></td>
								<td bgcolor="#dbdbdb">Expanded Donor:</td>
								<td ><input type=checkbox name="txtExpandedDonor" value=1 <%if objRS("ExpandedDonor") then Response.Write "CHECKED"%>></td>


							</tr>
							<tr></tr>
							<%If FullAccess  then%>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb">Donor Cause of Death:</td>
								<td colspan="5"><Select name=txtDonorDeath>
											<Option <% If objRS("DonorDeath")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DonorDeath")="Trauma" Then Response.Write "Selected"%>>Trauma
											<Option <% If objRS("DonorDeath")="CVA" Then Response.Write "Selected"%>>CVA
											<Option <% If objRS("DonorDeath")="Anoxia" Then Response.Write "Selected"%>>Anoxia
											<Option <% If objRS("DonorDeath")="Other" Then Response.Write "Selected"%>>Other
											</Select>
								<input type=text name="txtDonorDeathOther" size=35  value="<%=objRS("DonorDeathOther")%>"></td>

							</tr>
	                        <%end if %>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr></tr>
							<tr><td ></td>
								<td  bgcolor="#dbdbdb">Was donor Intestine biopsied?</td>
								<td><input type=radio name=txtIntestineBiopsied value=Yes <% If objRS("IntestineBiopsied")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtIntestineBiopsied value=No <% If objRS("IntestineBiopsied")="No" Then Response.Write "CHECKED"%>>No
								</td>
								<td></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td></td>
							<td  bgcolor="#dbdbdb" align="right">If biopsy done, results: Fat content </td>
							<td ><input type=text name=txtFat size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=7 value=<%=objRS("Fat")%>>%</td>

						</tr>
						<tr></tr>
						<tr><td  width="18%"></td>
							<td  width="30%"></td>
							<td width="35%" bgcolor="#dbdbdb" align="right">Fibrosis present?</td>
							<td width="17%"><input type=radio name=txtFibrosis value=Yes <% If objRS("Fibrosis")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtFibrosis value=No <% If objRS("Fibrosis")="No" Then Response.Write "CHECKED"%>>No
								</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td></td>
							<td bgcolor="#dbdbdb" align="right">Lymphocytic infiltrate?</td>
							<td ><input type=radio name=txtLymphocyte value=Yes <% If objRS("Lymphocyte")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtLymphocyte value=No <% If objRS("Lymphocyte")="No" Then Response.Write "CHECKED"%>>No
								</td>

						</tr>
							</table>
					
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="10%"></td>
								<td><font face="Arial Black">Hepatic Artery Anatomy</font></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr></tr>
							<tr><td width="18%"></td>
								<td width="82%">
									Conventional<input type=checkbox name=chkWholeHAAConventional value=1
										<% If objRS("WholeHAAConventional") then Response.Write "Checked"%>>
									Left hepatic off left gastric<input type=checkbox name=chkWholeHAAHepOff value=1
										<% If objRS("WholeHAAHepOff") then Response.Write "Checked"%>>
									Aberrant right hepatic<input type=checkbox name=chkWholeHAAAberrant value=1
										<% If objRS("WholeHAAAberrant") then Response.Write "Checked"%>>
									Celiomesenteric<input type=checkbox name=chkWholeHAACeliom value=1
										<% If objRS("WholeHAACeliom") then Response.Write "Checked"%>>
									Other: <input type=text name="txtOtherHAA" size=25 value="<%=objRS("OtherHAA")%>">
									</td>
							</tr>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="18%"></td>
								<td width="30%" bgcolor="#dbdbdb" >On Carrel Patch?</td>
								<td width="52%"><input type=radio name=txtIOnCarrelPatch value=Yes <% If objRS("IOnCarrelPatch")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtIOnCarrelPatch value=No <% If objRS("IOnCarrelPatch")="No" Then Response.Write "CHECKED"%>>No</td>

							</tr>
							<tr></tr>
							<tr><td ></td>

								<td bgcolor="#dbdbdb" align="right">If No, how many arteries?</td>
								<td><input type=text name=txtIArteryAnatomy size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=5 value=<%=objRS("IArteryAnatomy")%>>
								</td>
							</tr>
							<tr><td ></td>

								<td bgcolor="#dbdbdb" align="right">How arteries reconstructed?</td>
								<td><Select name=txtIArteryReconstruct >
											<Option <% If objRS("IArteryReconstruct")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("IArteryReconstruct")="Kept separate" Then Response.Write "Selected"%>>Kept separate
											<Option <% If objRS("IArteryReconstruct")="Combined into one" Then Response.Write "Selected"%>>Combined into one
											<Option <% If objRS("IArteryReconstruct")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							</tr>
							<tr><td ></td>

								<td bgcolor="#dbdbdb" align="right">Used for the anastomosis?</td>
								<td><Select name=txtAnastomosis >
											<Option <% If objRS("Anastomosis")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Anastomosis")="Proper hepatic artery" Then Response.Write "Selected"%>>Proper hepatic artery
											<Option <% If objRS("Anastomosis")="Bifurcation of g.d.a. and common hepatic artery" Then Response.Write "Selected"%>>Bifurcation of g.d.a. and common hepatic artery
											<Option <% If objRS("Anastomosis")="Common hepatic artery" Then Response.Write "Selected"%>>Common hepatic artery
											<Option <% If objRS("Anastomosis")="Bifurcation of celiac trunk and splenic artery" Then Response.Write "Selected"%>>Bifurcation of celiac trunk and splenic artery
											<Option <% If objRS("Anastomosis")="Celiac trunk" Then Response.Write "Selected"%>>Celiac trunk
											<Option <% If objRS("Anastomosis")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							</tr>
							</table>
				<hr color="#191995">
				<font face="Arial Black">Donor Vessel Used From Same Donor</font><font color="Red">*</font>
				
					<input type=radio name=txtIDonorVesselUsed value="No" <% If objRS("IDonorVesselUsed")="No" Then Response.Write "CHECKED"%>> No
					<input type=radio name=txtIDonorVesselUsed value="Yes" <% If objRS("IDonorVesselUsed")="Yes" Then Response.Write "CHECKED"%>> Yes
					<br /><br /><i>Discard remaining vessels if box has been opened.</i>
				

				<hr color="#191995">
				<font face="Arial Black">Donor Vessel Stored</font>
				<% If objRS("ConsentStoreVessel")="Yes" and objRS("IHIV")="POS" Then %>
				<br /><font color=red>VESSELS CANNOT BE STORED FOR HIV POS DONOR</font>
				<%end If %>
				<% If objRS("ConsentStoreVessel")="Yes" and objRS("IHCV")="POS" Then %>
				<br /><font color=red>VESSELS CANNOT BE STORED FOR HCV POS DONOR</font>
				<%end If %>
				<% If objRS("ConsentStoreVessel")="Yes" and objRS("IHBsAgV")="POS" Then %>
				<br /><font color=red>VESSELS CANNOT BE STORED FOR HBVAntigen POS DONOR</font>
				<%end If %>
					<br>Consent obtained by procuring OPO <input type=text name=txtVesselOPO size=12 value="<%=objRS("VesselOPO")%>" > to store vessels?<font color="Red">*</font>
					<input type=radio name=txtConsentStoreVessel value="No" <% If objRS("ConsentStoreVessel")="No" Then Response.Write "CHECKED"%>> No
					<input type=radio name=txtConsentStoreVessel value="Yes" <% If objRS("ConsentStoreVessel")="Yes" Then Response.Write "CHECKED"%>> Yes (Enter below)
					<input type="hidden" name="txtConsentStoreVesselPrevious" value="<%=objRS("ConsentStoreVessel")%>" >
					<br>
					Consent info entered by: <%=objRS("ConsentStoreVesselCheck")%>
					<br>
					
					<% If objRS("ConsentStoreVessel")="Yes" and objRS("IHIV")<>"POS" and objRS("IHCV")<>"POS" and objRS("IHBsAgV")<>"POS" Then %>
					
					<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from VesselStorage Where OrganDonatedTxID="&Request.QueryString ("Tx")&" ", oConn, 1, 3
							 %>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td bgcolor="#dbdbdb" width="30%" align="center">Vessel <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="20%" align="center">X-Clamped Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="10%" align="center">Label#</td>
								<td bgcolor="#dbdbdb" width="30%" align="center">Preservation Fluid</td>
							</tr>
						<%if objRS4.EOF then %>	
							<tr>
								<td align="center"><Select name="txtNewVessel">
											<Option>Iliac vein
											<Option>Iliac artery
											
											</Select>
											</td>
								
								<td align="center"><input type=text name=txtNewStorageDate onBlur="validate_date(this,'Storage Date')" maxlength=10 size=10 ></td>
								<%If len(objRS("LCadaverUNOSID"))>0 then%>
								<td align="center"><input type=text name=txtNewLabel maxlength=50 size=10 value='<%=objRS("LCadaverUNOSID")%>' ></td>
								<%Else%>
								<td align="center"><i>UNOS DonorID #</i></td>
								<%End If%>
								<td align="center"> <Select name="txtNewPreservationFluid">
											<Option>
											<Option>HTK
											<Option>UW
									</select></td>
							</tr>
							<tr>
								<td align="center"><Select name="txtNewVessel2">
											<Option>Iliac artery
											<Option>Iliac vein
											</Select>
											</td>
								
								<td align="center"><input type=text name=txtNewStorageDate2 onBlur="validate_date(this,'Storage Date')" maxlength=10 size=10 ></td>
								<%If len(objRS("LCadaverUNOSID"))>0 then%>
								<td align="center"><input type=text name=txtNewLabel2 maxlength=50 size=10 value='<%=objRS("LCadaverUNOSID")%>' ></td>
								<%Else%>
								<td align="center"><i>UNOS DonorID #</i></td>
								<%End If%>
								<td align="center"> <Select name="txtNewPreservationFluid2">
											<Option>
											<Option>HTK
											<Option>UW
									</select></td>
							</tr>
							<%Else%>
							<tr>
								<td align="center"><Select name="txtNewVessel">
											<Option>
											<Option>Iliac artery
											<Option>Iliac vein
											</Select>
											</td>
							
								<td align="center"><input type=text name=txtNewStorageDate onBlur="validate_date(this,'Storage Date')" maxlength=10 size=10 ></td>
								<td align="center"><input type=text name=txtNewLabel maxlength=50 size=10 ></td>
								<td align="center"> <Select name="txtNewPreservationFluid">
											<Option>
											<Option>HTK
											<Option>UW
									</select></td>
							</tr>
							<%Do While not objRS4.EOF%>
							<tr>
								<td align="center"> <Select name="txtVessel<%=objRS4("VesselID")%>" >
											<Option <% If objRS4("Vessel")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("Vessel")="Iliac vein" Then Response.Write "Selected"%>>Iliac vein
											<Option <% If objRS4("Vessel")="Iliac artery" Then Response.Write "Selected"%>>Iliac artery
											<Option <% If objRS4("Vessel")="Inferior vena cava" Then Response.Write "Selected"%>>Inferior vena cava
											<Option <% If objRS4("Vessel")="Aorta" Then Response.Write "Selected"%>>Aorta
											<Option <% If objRS4("Vessel")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select>
										<input type=text name="txtOtherVessel<%=objRS4("VesselID")%>" maxlength=50 size=20 value="<%=objRS4("OtherVessel")%>"></td>
								
								<td align="center"><input type=text name="txtStorageDate<%=objRS4("VesselID")%>" size=10 onBlur="validate_date(this,'Storage Date')" maxlength=10 value="<%=objRS4("StorageDate")%>"></td>
								<td align="center"><input type=text name="txtLabel<%=objRS4("VesselID")%>" maxlength=50 size=10 value="<%=objRS4("Label")%>"></td>
								<td align="center"> <Select name="txtPreservationFluid<%=objRS4("VesselID")%>" >
											<Option <% If objRS4("PreservationFluid")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("PreservationFluid")="HTK" Then Response.Write "Selected"%>>HTK
											<Option <% If objRS4("PreservationFluid")="UW" Then Response.Write "Selected"%>>UW
											</select></td>
								</tr>
							<%objRS4.MoveNext
							Loop%>
							<%end if %>
						</table>
						<%objRS4.Close
						Set objRS4 = Nothing
						End If
						%>

				<hr>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
								<td>
								<%If FullAccess  then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
							<td align="right"><form action="logistic.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay>
									<input type=submit name=btnSubmit value="Back"></form></td>

						</tr>
					</table>
				<%'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step2: Display the Organ Matching data of a selected KP Recipient from scroll bar
' *******************************************************************************************************
			ElseIf not objRS2("PatientType")="Donor" and (objRS2("Organ")="Kidney" or objRS2("Organ")="Pancreas" or objRS2("Organ")="Pancreas Islet" or objRS2("Organ")="Kidney&Pancreas" or objRS2("Organ")="Kidney&Pancreas Islet") Then
	'Update requested from donor.asp'
			If Request.Form("Action") = "Update" Then


					'Set required variables
					adCmdText = 1
					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from VesselStorage where OrganDonatedTxID='"&Request.QueryString ("Tx")&"'  ", oConn, 1, 3
						
					
					Do While not objRS1.EOF

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE VesselStorage SET "

						'Add the value to the SQL string
						strSQL = strSQL & " Vessel = '"& Cstr(Request.Form("txtVessel"&objRS1("VesselID")))&"'"

						If Len(Request.Form("txtStorageDate"&objRS1("VesselID")))=0 Then
							strSQL = strSQL & ", StorageDate = Null"
						Else
							strSQL = strSQL & ", StorageDate = '"& Cstr(Request.Form("txtStorageDate"&objRS1("VesselID")))&"'"
						End If

						strSQL = strSQL & ", OtherVessel = '"& Cstr(Request.Form("txtOtherVessel"&objRS1("VesselID")))&"'"
						strSQL = strSQL & ", Label = '"& Cstr(newstr(Request.Form("txtLabel"&objRS1("VesselID"))))&"'"
						
						strSQL = strSQL & ", PreservationFluid = '"& Cstr(newstr(Request.Form("txtPreservationFluid"&objRS1("VesselID"))))&"'"
						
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
					objRS1.MoveNext
					Loop


					If Len(Request.Form("txtNewVessel"))>0 and Len(Request.Form("txtNewStorageDate"))>0  and (Len(Request.Form("txtKCadaverUNOSID"))>0 or Len(Request.Form("txtPCadaverUNOSID"))>0 ) Then

						'Start building the SQL string
						If Len(Request.Form("txtKCadaverUNOSID"))>0 then
							If Len(Request.Form("PType"))>0 Then
							strInsert = "Insert into VesselStorage (UNOSID, Vessel, OrganDonated, OrganDonatedTxID,Location"
							strValues = "Values ('"&CStr(Request.Form("txtKCadaverUNOSID"))&"', '" & Cstr(Request.Form("txtNewVessel"))&"','Kidney/Pancreas','"&Cstr(Request.QueryString ("Tx"))&"', 'OR Refrigerator' "
							Else
							strInsert = "Insert into VesselStorage (UNOSID, Vessel, OrganDonated, OrganDonatedTxID,Location"
							strValues = "Values ('"&CStr(Request.Form("txtKCadaverUNOSID"))&"', '" & Cstr(Request.Form("txtNewVessel"))&"','Kidney', '"&Cstr(Request.QueryString ("Tx"))&"', 'OR Refrigerator' "
							
							End If
						Else	
						strInsert = "Insert into VesselStorage (UNOSID, Vessel, OrganDonated, OrganDonatedTxID,Location"
						strValues = "Values ('"&CStr(Request.Form("txtPCadaverUNOSID"))&"', '" & Cstr(Request.Form("txtNewVessel"))&"','Pancreas', '"&Cstr(Request.QueryString ("Tx"))&"', 'OR Refrigerator' "
						End If

								
						If Len(Request.Form("txtNewStorageDate"))>0 Then
						strInsert = strInsert & ", StorageDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewStorageDate"))&"' "
						End If

						

						strInsert = strInsert & ", Label"
						If Len(Request.Form("txtNewLabel"))>0 then
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewLabel")))&"' "
						Else
							If Len(Request.Form("txtKCadaverUNOSID"))>0 then
							strValues = strValues &", '" & Cstr(newstr(Request.Form("txtKCadaverUNOSID")))&"' "
							Else
							strValues = strValues &", '" & Cstr(newstr(Request.Form("txtPCadaverUNOSID")))&"' "
							End If
						End If


						strInsert = strInsert & ", PreservationFluid"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewPreservationFluid")))&"' "
					
						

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
					
					
					If Len(Request.Form("txtNewVessel2"))>0 and Len(Request.Form("txtNewStorageDate2"))>0  and (Len(Request.Form("txtKCadaverUNOSID"))>0 or Len(Request.Form("txtPCadaverUNOSID"))>0 ) Then

						'Start building the SQL string
						If Len(Request.Form("txtKCadaverUNOSID"))>0 then
							If Len(Request.Form("PType"))>0 Then
							strInsert = "Insert into VesselStorage (UNOSID, Vessel, OrganDonated, OrganDonatedTxID,Location"
							strValues = "Values ('"&CStr(Request.Form("txtKCadaverUNOSID"))&"', '" & Cstr(Request.Form("txtNewVessel2"))&"','Kidney/Pancreas','"&Cstr(Request.QueryString ("Tx"))&"', 'OR Refrigerator' "
							Else
							strInsert = "Insert into VesselStorage (UNOSID, Vessel, OrganDonated, OrganDonatedTxID,Location"
							strValues = "Values ('"&CStr(Request.Form("txtKCadaverUNOSID"))&"', '" & Cstr(Request.Form("txtNewVessel2"))&"','Kidney', '"&Cstr(Request.QueryString ("Tx"))&"', 'OR Refrigerator' "
							
							End If
						Else	
						strInsert = "Insert into VesselStorage (UNOSID, Vessel, OrganDonated, OrganDonatedTxID,Location"
						strValues = "Values ('"&CStr(Request.Form("txtPCadaverUNOSID"))&"', '" & Cstr(Request.Form("txtNewVessel2"))&"','Pancreas', '"&Cstr(Request.QueryString ("Tx"))&"', 'OR Refrigerator' "
						End If

								
						If Len(Request.Form("txtNewStorageDate2"))>0 Then
						strInsert = strInsert & ", StorageDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewStorageDate2"))&"' "
						End If

						

						strInsert = strInsert & ", Label"
						If Len(Request.Form("txtNewLabel2"))>0 then
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewLabel2")))&"' "
						Else
							If Len(Request.Form("txtKCadaverUNOSID"))>0 then
							strValues = strValues &", '" & Cstr(newstr(Request.Form("txtKCadaverUNOSID")))&"' "
							Else
							strValues = strValues &", '" & Cstr(newstr(Request.Form("txtPCadaverUNOSID")))&"' "
							End If
						End If


						strInsert = strInsert & ", PreservationFluid"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewPreservationFluid2")))&"' "
					
						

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





				If Len(Request.Form("KType"))>0 Then

					'Set required variables
					adCmdText = 1
					
					If Len(Request.Form("txtKCheck1"))>0 and Len(Request.Form("txtKCheck2"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Donor/Recipient ABO Compatibility','"&Cstr(objRS2("TxDate"))&"', '"& Cstr(Request.Form("txtKCheck1"))&" and "& Cstr(Request.Form("txtKCheck2"))&"','"&  Cstr(Request.Form("txtKCheckDate")) & "'   "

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
						
					ElseIf Len(Request.Form("txtKCheck1"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Donor/Recipient ABO Compatibility','"&Cstr(objRS2("TxDate"))&"', '"& Cstr(Request.Form("txtKCheck1"))&"','"&  Cstr(Request.Form("txtKCheckDate")) & "'   "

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
						
					ElseIf Len(Request.Form("txtKCheck2"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Donor/Recipient ABO Compatibility','"&Cstr(objRS2("TxDate"))&"', '"& Cstr(Request.Form("txtKCheck2"))&"','"&  Cstr(Request.Form("txtKCheckDate")) & "'   "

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxKClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					strSQL = strSQL & ", KLivingUNOSID = '"& Cstr(Request.Form("txtKLivingUNOSID")) & "'"
					strSQL = strSQL & ", KCadaverName = '"& Cstr(Request.Form("txtKCadaverName")) & "'"
					strSQL = strSQL & ", KCadaverUNOSID = '"& Cstr(Request.Form("txtKCadaverUNOSID")) & "'"
					strSQL = strSQL & ", KMatchID = '"& Cstr(Request.Form("txtKMatchID")) & "'"
					strSQL = strSQL & ", KDistance = '"& Cstr(Request.Form("txtKDistance")) & "'"
					strSQL = strSQL & ", KDPI = '"& Cstr(Request.Form("txtKDPI")) & "'"
					strSQL = strSQL & ", DonorDialysis = '"& Cstr(Request.Form("txtDonorDialysis")) & "'"
					If Len(Request.Form("txtKHeight"))=0 Then
						
						If Len(Request.Form("txtinKHeight"))=0 Then
						strSQL = strSQL & ", inKHeight = Null"
						Else
						strSQL = strSQL & ", inKHeight = "& CInt(Request.Form("txtinKHeight"))
						End If
					    If Len(Request.Form("txtftKHeight"))=0 Then
						strSQL = strSQL & ", ftKHeight = Null"
					    Else
						strSQL = strSQL & ", ftKHeight = "& CInt(Request.Form("txtftKHeight"))
					    End If
					    IF Len(Request.Form("txtftKHeight"))>0 or Len(Request.Form("txtinKHeight"))>0 then
					    strSQL = strSQL & ", KHeight = " &CInt(((Request.Form("txtftKHeight") * 12)+ Request.Form("txtinKHeight")) * 2.54)
					    else
					    strSQL = strSQL & ", KHeight = Null"
					    End If 
					Else
						strSQL = strSQL & ", KHeight = "& CInt(Request.Form("txtKHeight"))
					    If Len(Request.Form("txtinKHeight"))=0 Then
						strSQL = strSQL & ", inKHeight = " &CInt(((Request.Form("txtKHeight") /30.48)-Fix(Request.Form("txtKHeight") / 30.48))*12)
						Else
						strSQL = strSQL & ", inKHeight = "& CInt(Request.Form("txtinKHeight"))
						End If
					    If Len(Request.Form("txtftKHeight"))=0 Then
						strSQL = strSQL & ", ftKHeight = " &CInt(Fix(Request.Form("txtKHeight") / 30.48))
					    Else
						strSQL = strSQL & ", ftKHeight = "& CInt(Request.Form("txtftKHeight"))
					    End If
					End If

					If Len(Request.Form("txtKWeight"))=0 Then
						
						If Len(Request.Form("txtlbsKWeight"))=0 Then
						strSQL = strSQL & ", KWeight = Null"
						strSQL = strSQL & ", lbsKWeight = Null"
						Else
						strSQL = strSQL & ", KWeight = " &CDbl(Request.Form("txtlbsKWeight")/2.2)
						strSQL = strSQL & ", lbsKWeight = "& CInt(Request.Form("txtlbsKWeight"))
						End If
					Else
						strSQL = strSQL & ", KWeight = "& CDbl(Request.Form("txtKWeight"))
                        strSQL = strSQL & ", lbsKWeight = " &CInt(Request.Form("txtKWeight")*2.2)
					End If
					If Len(Request.Form("txtKAge"))=0 Then
						strSQL = strSQL & ", KAge = Null"
					Else
						strSQL = strSQL & ", KAge = "& CInt(Request.Form("txtKAge"))
					End If
					strSQL = strSQL & ", KGender = '"& Cstr(Request.Form("txtKGender")) & "'"
					strSQL = strSQL & ", KRace = '"& Cstr(Request.Form("txtKRace")) & "'"
					strSQL = strSQL & ", CadaverBx = '"& Cstr(Request.Form("txtCadaverBx")) & "'"
					strSQL = strSQL & ", Fibrosis = '"& Cstr(Request.Form("txtFibrosis")) & "'"
					strSQL = strSQL & ", Arteriolosclerosis = '"& Cstr(Request.Form("txtArteriolosclerosis")) & "'"
					If Len(Request.Form("txtGlomerusclerosis"))=0 Then
						strSQL = strSQL & ", Glomerusclerosis = Null"
					Else
						strSQL = strSQL & ", Glomerusclerosis = "& CInt(Request.Form("txtGlomerusclerosis"))
					End If
					strSQL = strSQL & ", KABO = '"& Cstr(Request.Form("txtKABO")) & "'"
					strSQL = strSQL & ", KRh = '"& Cstr(Request.Form("txtKRh")) & "'"
					If Len(Request.Form("txtKCheck1"))>0 then
					strSQL = strSQL & ", KCheck1 = '"& Cstr(Request.Form("txtKCheck1")) & "'"
					End IF
					If Len(Request.Form("txtKCheck2"))>0 then
					strSQL = strSQL & ", KCheck2 = '"& Cstr(Request.Form("txtKCheck2")) & "'"
					End If
					If Len(Request.Form("txtKCheckDate"))>0 then
					strSQL = strSQL & ", KCheckDate = '"&  Cstr(Request.Form("txtKCheckDate")) & "'"
					End IF
					strSQL = strSQL & ", KHLAA1 = '"& Cstr(Request.Form("txtKHLAA1")) & "'"
					strSQL = strSQL & ", KHLAA2 = '"& Cstr(Request.Form("txtKHLAA2")) & "'"
					strSQL = strSQL & ", KHLAB1 = '"& Cstr(Request.Form("txtKHLAB1")) & "'"
					strSQL = strSQL & ", KHLAB2 = '"& Cstr(Request.Form("txtKHLAB2")) & "'"
					strSQL = strSQL & ", KHLADR1 = '"& Cstr(Request.Form("txtKHLADR1")) & "'"
					strSQL = strSQL & ", KHLADR2 = '"& Cstr(Request.Form("txtKHLADR2")) & "'"
					strSQL = strSQL & ", KCMV = '"& Cstr(Request.Form("txtKCMV")) & "'"
					strSQL = strSQL & ", KEBV = '"& Cstr(Request.Form("txtKEBV")) & "'"
					strSQL = strSQL & ", KHCV = '"& Cstr(Request.Form("txtKHCV")) & "'"
					strSQL = strSQL & ", KHCVNAT = '"& Cstr(Request.Form("txtKHCVNAT")) & "'"
					strSQL = strSQL & ", KHBcAbV = '"& Cstr(Request.Form("txtKHBcAbV")) & "'"
					strSQL = strSQL & ", KHBsAgV = '"& Cstr(Request.Form("txtKHBsAgV")) & "'"
					strSQL = strSQL & ", KHBsAbV = '"& Cstr(Request.Form("txtKHBsAbV")) & "'"
					strSQL = strSQL & ", KHIV = '"& Cstr(Request.Form("txtKHIV")) & "'"
					strSQL = strSQL & ", KRPR = '"& Cstr(Request.Form("txtKRPR")) & "'"
					strSQL = strSQL & ", KHighRiskDonorViral = '"& Cstr(Request.Form("txtKHighRiskDonorViral")) & "'"
					If Request.Form("txtKHighRiskDonorViral")="Yes" then
					strSQL = strSQL & ", OnListKHRiskDonor = 1 "
					End If
					
					strSQL = strSQL & ", KDonorTest = '"& Cstr(newstr(Request.Form("txtKDonorTest"))) & "'"
					strSQL = strSQL & ", KDonorPSBCAccount = '"& Cstr(newstr(Request.Form("txtKDonorPSBCAccount"))) & "'"
					
					If Request.Form("txtBrainDeath") = 1 Then
					strSQL = strSQL & ", BrainDeath = 1 "
					Else
					strSQL = strSQL & ", BrainDeath = 0 "
					End If
					strSQL = strSQL & ", DonorDeath = '"& Cstr(Request.Form("txtDonorDeath")) & "'"
					strSQL = strSQL & ", DonorDeathOther = '"& Cstr(Request.Form("txtDonorDeathOther")) & "'"
					

					If Request.Form("txtAsystole") = 1 Then
					strSQL = strSQL & ", Asystole = 1 "
					Else
					strSQL = strSQL & ", Asystole = 0 "
					End If
					If Request.Form("txtExpandedDonor") = 1 Then
					strSQL = strSQL & ", ExpandedDonor = 1 "
					Else
					strSQL = strSQL & ", ExpandedDonor = 0 "
					End If

					If Len(Request.Form("txtArteryAnatomy"))=0 Then
						strSQL = strSQL & ", ArteryAnatomy = Null"
					Else
						strSQL = strSQL & ", ArteryAnatomy = "& CInt(Request.Form("txtArteryAnatomy"))
					End If
					strSQL = strSQL & ", OnCarrelPatch = '"& Cstr(Request.Form("txtOnCarrelPatch")) & "'"
					strSQL = strSQL & ", ArteryReconstruct = '"& Cstr(Request.Form("txtArteryReconstruct")) & "'"
					If Len(Request.Form("txtVeinAnatomy"))=0 Then
						strSQL = strSQL & ", VeinAnatomy = Null"
					Else
						strSQL = strSQL & ", VeinAnatomy = "& CInt(Request.Form("txtVeinAnatomy"))
					End If
					strSQL = strSQL & ", VeinReconstruct = '"& Cstr(Request.Form("txtVeinReconstruct")) & "'"
					If Len(Request.Form("txtUreter"))=0 Then
						strSQL = strSQL & ", Ureter = Null"
					Else
						strSQL = strSQL & ", Ureter = "& CInt(Request.Form("txtUreter"))
					End If
					strSQL = strSQL & ", UreterReconstruct = '"& Cstr(Request.Form("txtUreterReconstruct")) & "'"
					If Len(Request.Form("txt2ndLArteryAnatomy"))=0 Then
						strSQL = strSQL & ", [2ndLArteryAnatomy] = Null"
					Else
						strSQL = strSQL & ", [2ndLArteryAnatomy] = "& CInt(Request.Form("txt2ndLArteryAnatomy"))
					End If
					strSQL = strSQL & ", [2ndLOnCarrelPatch] = '"& Cstr(Request.Form("txt2ndLOnCarrelPatch")) & "'"
					strSQL = strSQL & ", [2ndLArteryReconstruct] = '"& Cstr(Request.Form("txt2ndLArteryReconstruct")) & "'"
					If Len(Request.Form("txt2ndLVeinAnatomy"))=0 Then
						strSQL = strSQL & ", [2ndLVeinAnatomy] = Null"
					Else
						strSQL = strSQL & ", [2ndLVeinAnatomy] = "& CInt(Request.Form("txt2ndLVeinAnatomy"))
					End If
					strSQL = strSQL & ", [2ndLVeinReconstruct] = '"& Cstr(Request.Form("txt2ndLVeinReconstruct")) & "'"
					If Len(Request.Form("txt2ndLUreter"))=0 Then
						strSQL = strSQL & ", [2ndLUreter] = Null"
					Else
						strSQL = strSQL & ", [2ndLUreter] = "& CInt(Request.Form("txt2ndLUreter"))
					End If
					strSQL = strSQL & ", [2ndLUreterReconstruct] = '"& Cstr(Request.Form("txt2ndLUreterReconstruct")) & "'"
					strSQL = strSQL & ", ConsentStoreVessel = '"& Cstr(Request.Form("txtKConsentStoreVessel")) & "'"
					strSQL = strSQL & ", VesselOPO = '"& Cstr(Request.Form("txtVesselOPO")) & "'"
					If Len(Request.Form("txtKConsentStoreVessel"))>0 and Request.Form("txtKConsentStoreVessel")<>Request.Form("txtConsentStoreVesselPrevious") then
					strSQL = strSQL & ", ConsentStoreVesselCheck = '"& Cstr(UserRS("UserName")) & "'"
					End If
					strSQL = strSQL & ", KDonorVesselUsed = '"& Cstr(Request.Form("txtKDonorVesselUsed")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (TxID ='" & Request.QueryString("Tx")&"') "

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

				If (Request.Form("KType")="Cadaveric" or Request.Form("KType")="Left Cadaveric" or Request.Form("KType")="Right Cadaveric" or Request.Form("KType")="Right&Left Cadaveric") AND Request.Form("PType")="Cadaveric" Then

					'Set required variables
					adCmdText = 1
					
					If Len(Request.Form("txtPCheck1"))>0 and Len(Request.Form("txtPCheck2"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Donor/Recipient ABO Compatibility','"&Cstr(objRS2("TxDate"))&"', '"& Cstr(Request.Form("txtPCheck1"))&" and "& Cstr(Request.Form("txtPCheck2"))&"','"&  Cstr(Request.Form("txtPCheckDate")) & "'   "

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
						
					ElseIf Len(Request.Form("txtPCheck1"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Donor/Recipient ABO Compatibility','"&Cstr(objRS2("TxDate"))&"', '"& Cstr(Request.Form("txtPCheck1"))&"','"&  Cstr(Request.Form("txtPCheckDate")) & "'   "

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
						
					ElseIf Len(Request.Form("txtPCheck2"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Donor/Recipient ABO Compatibility','"&Cstr(objRS2("TxDate"))&"', '"& Cstr(Request.Form("txtPCheck2"))&"','"&  Cstr(Request.Form("txtPCheckDate")) & "'   "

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxPClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", PLivingUNOSID = '"& Cstr(Request.Form("txtPLivingUNOSID")) & "'"
					strSQL = strSQL & ", PCadaverName = '"& Cstr(Request.Form("txtKCadaverName")) & "'"
					strSQL = strSQL & ", PCadaverUNOSID = '"& Cstr(Request.Form("txtKCadaverUNOSID")) & "'"
					strSQL = strSQL & ", PDistance = '"& Cstr(Request.Form("txtPDistance")) & "'"
					strSQL = strSQL & ", PMatchID= '"& Cstr(Request.Form("txtPMatchID")) & "'"
					
					If Len(Request.Form("txtKHeight"))=0 Then
						strSQL = strSQL & ", PHeight = Null"
					Else
						strSQL = strSQL & ", PHeight = "& CInt(Request.Form("txtKHeight"))
					End If

					If Len(Request.Form("txtKWeight"))=0 Then
						strSQL = strSQL & ", PWeight = Null"
					Else
						strSQL = strSQL & ", PWeight = "& CDbl(Request.Form("txtKWeight"))

					End If
					If Len(Request.Form("txtKAge"))=0 Then
						strSQL = strSQL & ", PAge = Null"
					Else
						strSQL = strSQL & ", PAge = "& CInt(Request.Form("txtKAge"))
					End If
					strSQL = strSQL & ", PGender = '"& Cstr(Request.Form("txtKGender")) & "'"
					strSQL = strSQL & ", PRace = '"& Cstr(Request.Form("txtKRace")) & "'"
					strSQL = strSQL & ", PABO = '"& Cstr(Request.Form("txtKABO")) & "'"
					strSQL = strSQL & ", PRh = '"& Cstr(Request.Form("txtKRh")) & "'"
					If Len(Request.Form("txtPCheck1"))>0 then
					strSQL = strSQL & ", PCheck1 = '"& Cstr(Request.Form("txtPCheck1")) & "'"
					End IF
					If Len(Request.Form("txtPCheck2"))>0 then
					strSQL = strSQL & ", PCheck2 = '"& Cstr(Request.Form("txtPCheck2")) & "'"
					End If
					If Len(Request.Form("txtPCheckDate"))>0 then
					strSQL = strSQL & ", PCheckDate = '"& Cstr(Request.Form("txtPCheckDate")) & "'"
					End If
					strSQL = strSQL & ", PHLAA1 = '"& Cstr(Request.Form("txtKHLAA1")) & "'"
					strSQL = strSQL & ", PHLAA2 = '"& Cstr(Request.Form("txtKHLAA2")) & "'"
					strSQL = strSQL & ", PHLAB1 = '"& Cstr(Request.Form("txtKHLAB1")) & "'"
					strSQL = strSQL & ", PHLAB2 = '"& Cstr(Request.Form("txtKHLAB2")) & "'"
					strSQL = strSQL & ", PHLADR1 = '"& Cstr(Request.Form("txtKHLADR1")) & "'"
					strSQL = strSQL & ", PHLADR2 = '"& Cstr(Request.Form("txtKHLADR2")) & "'"
					strSQL = strSQL & ", PCMV = '"& Cstr(Request.Form("txtKCMV")) & "'"
					strSQL = strSQL & ", PEBV = '"& Cstr(Request.Form("txtPEBV")) & "'"
					strSQL = strSQL & ", PHCV = '"& Cstr(Request.Form("txtKHCV")) & "'"
					strSQL = strSQL & ", PHCVNAT = '"& Cstr(Request.Form("txtKHCVNAT")) & "'"
					strSQL = strSQL & ", PHBcAbV = '"& Cstr(Request.Form("txtKHBcAbV")) & "'"
					strSQL = strSQL & ", PHBsAgV = '"& Cstr(Request.Form("txtKHBsAgV")) & "'"
					strSQL = strSQL & ", PHBsAbV = '"& Cstr(Request.Form("txtKHBsAbV")) & "'"
					strSQL = strSQL & ", PHIV = '"& Cstr(Request.Form("txtPHIV")) & "'"
					strSQL = strSQL & ", PRPR = '"& Cstr(Request.Form("txtPRPR")) & "'"
					strSQL = strSQL & ", PHighRiskDonorViral = '"& Cstr(Request.Form("txtKHighRiskDonorViral")) & "'"
					
					strSQL = strSQL & ", SplenicArtery = '"& Cstr(Request.Form("txtSplenicArtery")) & "'"
					strSQL = strSQL & ", GDA = '"& Cstr(Request.Form("txtGDA")) & "'"
					strSQL = strSQL & ", GDAReconstruct = '"& Cstr(Request.Form("txtGDAReconstruct")) & "'"
					strSQL = strSQL & ", PortalVein = '"& Cstr(Request.Form("txtPortalVein")) & "'"
					strSQL = strSQL & ", VeinExtension = '"& Cstr(Request.Form("txtVeinExtension")) & "'"
					strSQL = strSQL & ", OtherVein = '"& Cstr(Request.Form("txtOtherVein")) & "'"
					strSQL = strSQL & ", DuctDrainage = '"& Cstr(Request.Form("txtDuctDrainage")) & "'"
					strSQL = strSQL & ", OtherDuctDrainage = '"& Cstr(Request.Form("txtOtherDuctDrainage")) & "'"
					If Request.Form("txtBrainDeath") = 1 Then
					strSQL = strSQL & ", PBrainDeath = 1 "
					Else
					strSQL = strSQL & ", PBrainDeath = 0 "
					End If
					strSQL = strSQL & ", PDonorDeath = '"& Cstr(Request.Form("txtDonorDeath")) & "'"
					strSQL = strSQL & ", PDonorDeathOther = '"& Cstr(Request.Form("txtDonorDeathOther")) & "'"
					

					If Request.Form("txtAsystole") = 1 Then
					strSQL = strSQL & ", PAsystole = 1 "
					Else
					strSQL = strSQL & ", PAsystole = 0 "
					End If
					If Request.Form("txtExpandedDonor") = 1 Then
					strSQL = strSQL & ", PExpandedDonor = 1 "
					Else
					strSQL = strSQL & ", PExpandedDonor = 0 "
					End If
					strSQL = strSQL & ", ConsentStoreVessel = '"& Cstr(Request.Form("txtPConsentStoreVessel")) & "'"
					strSQL = strSQL & ", VesselOPO = '"& Cstr(Request.Form("txtVesselOPO")) & "'"
					If Len(Request.Form("txtPConsentStoreVessel"))>0 and Request.Form("txtPConsentStoreVessel")<>Request.Form("txtConsentStoreVesselPrevious") then
					strSQL = strSQL & ", ConsentStoreVesselCheck = '"& Cstr(UserRS("UserName")) & "'"
					End If
					strSQL = strSQL & ", PDonorVesselUsed = '"& Cstr(Request.Form("txtPDonorVesselUsed")) & "'"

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

				End If

				If (Len(Request.Form("KType"))=0 or Request.Form("KType")="Living Related" or Request.Form("KType")="Left Living Related" or Request.Form("KType")="Right Living Related" or Request.Form("KType")="Living Unrelated" or Request.Form("KType")="Left Living Unrelated" or Request.Form("KType")="Right Living Unrelated") and Request.Form("PType")="Cadaveric" Then

					'Set required variables
					adCmdText = 1
					
					If Len(Request.Form("txtPCheck1"))>0 and Len(Request.Form("txtPCheck2"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Donor/Recipient ABO Compatibility','"&Cstr(objRS2("TxDate"))&"', '"& Cstr(Request.Form("txtPCheck1"))&" and "& Cstr(Request.Form("txtPCheck2"))&"','"&  Cstr(Request.Form("txtPCheckDate")) & "'   "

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
						
					ElseIf Len(Request.Form("txtPCheck1"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Donor/Recipient ABO Compatibility','"&Cstr(objRS2("TxDate"))&"', '"& Cstr(Request.Form("txtPCheck1"))&"','"&  Cstr(Request.Form("txtPCheckDate")) & "'   "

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
						
					ElseIf Len(Request.Form("txtPCheck2"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Donor/Recipient ABO Compatibility','"&Cstr(objRS2("TxDate"))&"', '"& Cstr(Request.Form("txtPCheck2"))&"','"&  Cstr(Request.Form("txtPCheckDate")) & "'   "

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxPClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", PCadaverName = '"& Cstr(Request.Form("txtPCadaverName")) & "'"
					strSQL = strSQL & ", PCadaverUNOSID = '"& Cstr(Request.Form("txtPCadaverUNOSID")) & "'"
					strSQL = strSQL & ", PDistance = '"& Cstr(Request.Form("txtPDistance")) & "'"
					strSQL = strSQL & ", PMatchID = '"& Cstr(Request.Form("txtPMatchID")) & "'"
					If Len(Request.Form("txtPHeight"))=0 Then
						strSQL = strSQL & ", PHeight = Null"
					Else
						strSQL = strSQL & ", PHeight = "& CInt(Request.Form("txtPHeight"))
					End If

					If Len(Request.Form("txtPWeight"))=0 Then
						strSQL = strSQL & ", PWeight = Null"
					Else
						strSQL = strSQL & ", PWeight = "& CDbl(Request.Form("txtPWeight"))

					End If
					If Len(Request.Form("txtPAge"))=0 Then
						strSQL = strSQL & ", PAge = Null"
					Else
						strSQL = strSQL & ", PAge = "& CInt(Request.Form("txtPAge"))
					End If
					strSQL = strSQL & ", PGender = '"& Cstr(Request.Form("txtPGender")) & "'"

					strSQL = strSQL & ", PABO = '"& Cstr(Request.Form("txtPABO")) & "'"
					strSQL = strSQL & ", PRh = '"& Cstr(Request.Form("txtPRh")) & "'"
					If Len(Request.Form("txtPCheck1"))>0 then
					strSQL = strSQL & ", PCheck1 = '"& Cstr(Request.Form("txtPCheck1")) & "'"
					end If
					If Len(Request.Form("txtPCheck2"))>0 then
					strSQL = strSQL & ", PCheck2 = '"& Cstr(Request.Form("txtPCheck2")) & "'"
					end If
					If Len(Request.Form("txtPCheckDate"))>0 then
					strSQL = strSQL & ", PCheckDate = '"&  Cstr(Request.Form("txtPCheckDate")) & "'"
					End IF
					strSQL = strSQL & ", PHLAA1 = '"& Cstr(Request.Form("txtPHLAA1")) & "'"
					strSQL = strSQL & ", PHLAA2 = '"& Cstr(Request.Form("txtPHLAA2")) & "'"
					strSQL = strSQL & ", PHLAB1 = '"& Cstr(Request.Form("txtPHLAB1")) & "'"
					strSQL = strSQL & ", PHLAB2 = '"& Cstr(Request.Form("txtPHLAB2")) & "'"
					strSQL = strSQL & ", PHLADR1 = '"& Cstr(Request.Form("txtPHLADR1")) & "'"
					strSQL = strSQL & ", PHLADR2 = '"& Cstr(Request.Form("txtPHLADR2")) & "'"
					strSQL = strSQL & ", PCMV = '"& Cstr(Request.Form("txtPCMV")) & "'"
					strSQL = strSQL & ", PEBV = '"& Cstr(Request.Form("txtPEBV")) & "'"
					strSQL = strSQL & ", PHCV = '"& Cstr(Request.Form("txtPHCV")) & "'"
					strSQL = strSQL & ", PHCVNAT = '"& Cstr(Request.Form("txtPHCVNAT")) & "'"
					strSQL = strSQL & ", PHBcAbV = '"& Cstr(Request.Form("txtPHBcAbV")) & "'"
					strSQL = strSQL & ", PHBsAgV = '"& Cstr(Request.Form("txtPHBsAgV")) & "'"
					strSQL = strSQL & ", PHBsAbV = '"& Cstr(Request.Form("txtPHBsAbV")) & "'"
					strSQL = strSQL & ", PHIV = '"& Cstr(Request.Form("txtPHIV")) & "'"
					strSQL = strSQL & ", PRPR = '"& Cstr(Request.Form("txtPRPR")) & "'"
					strSQL = strSQL & ", PHighRiskDonorViral = '"& Cstr(Request.Form("txtPHighRiskDonorViral")) & "'"
					strSQL = strSQL & ", SplenicArtery = '"& Cstr(Request.Form("txtSplenicArtery")) & "'"
					strSQL = strSQL & ", GDA = '"& Cstr(Request.Form("txtGDA")) & "'"
					strSQL = strSQL & ", GDAReconstruct = '"& Cstr(Request.Form("txtGDAReconstruct")) & "'"
					strSQL = strSQL & ", PortalVein = '"& Cstr(Request.Form("txtPortalVein")) & "'"
					strSQL = strSQL & ", VeinExtension = '"& Cstr(Request.Form("txtVeinExtension")) & "'"
					strSQL = strSQL & ", OtherVein = '"& Cstr(Request.Form("txtOtherVein")) & "'"
					strSQL = strSQL & ", DuctDrainage = '"& Cstr(Request.Form("txtDuctDrainage")) & "'"
					strSQL = strSQL & ", OtherDuctDrainage = '"& Cstr(Request.Form("txtOtherDuctDrainage")) & "'"
					If Request.Form("txtPBrainDeath") = 1 Then
					strSQL = strSQL & ", PBrainDeath = 1 "
					Else
					strSQL = strSQL & ", PBrainDeath = 0 "
					End If
					strSQL = strSQL & ", PDonorDeath = '"& Cstr(Request.Form("txtPDonorDeath")) & "'"
					strSQL = strSQL & ", PDonorDeathOther = '"& Cstr(Request.Form("txtPDonorDeathOther")) & "'"
					

					If Request.Form("txtPAsystole") = 1 Then
					strSQL = strSQL & ", PAsystole = 1 "
					Else
					strSQL = strSQL & ", PAsystole = 0 "
					End If
					If Request.Form("txtPExpandedDonor") = 1 Then
					strSQL = strSQL & ", PExpandedDonor = 1 "
					Else
					strSQL = strSQL & ", PExpandedDonor = 0 "
					End If
					strSQL = strSQL & ", ConsentStoreVessel = '"& Cstr(Request.Form("txtPConsentStoreVessel")) & "'"
					strSQL = strSQL & ", VesselOPO = '"& Cstr(Request.Form("txtVesselOPO")) & "'"
					If Len(Request.Form("txtPConsentStoreVessel"))>0 and Request.Form("txtPConsentStoreVessel")<>Request.Form("txtConsentStoreVesselPrevious") then
					strSQL = strSQL & ", ConsentStoreVesselCheck = '"& Cstr(UserRS("UserName")) & "'"
					End If
					strSQL = strSQL & ", PDonorVesselUsed = '"& Cstr(Request.Form("txtPDonorVesselUsed")) & "'"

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

				End If

				If (Len(Request.Form("KType"))=0 or Request.Form("KType")="Cadaveric" or Request.Form("KType")="Left Cadaveric" or Request.Form("KType")="Right Cadaveric" or Request.Form("KType")="Right&Left Cadaveric") and (Request.Form("PType")="Living Related" or Request.Form("PType")="Living Unrelated") Then

					'Set required variables
					adCmdText = 1
					
					If Len(Request.Form("txtPCheck1"))>0 and Len(Request.Form("txtPCheck2"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Donor/Recipient ABO Compatibility','"&Cstr(objRS2("TxDate"))&"', '"& Cstr(Request.Form("txtPCheck1"))&" and "& Cstr(Request.Form("txtPCheck2"))&"','"&  Cstr(Request.Form("txtPCheckDate")) & "'   "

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
						
					ElseIf Len(Request.Form("txtPCheck1"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Donor/Recipient ABO Compatibility','"&Cstr(objRS2("TxDate"))&"', '"& Cstr(Request.Form("txtPCheck1"))&"','"&  Cstr(Request.Form("txtPCheckDate")) & "'   "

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
						
					ElseIf Len(Request.Form("txtPCheck2"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy, Comment"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Donor/Recipient ABO Compatibility','"&Cstr(objRS2("TxDate"))&"', '"& Cstr(Request.Form("txtPCheck2"))&"','"&  Cstr(Request.Form("txtPCheckDate")) & "'   "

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxPClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", PLivingUNOSID = '"& Cstr(Request.Form("txtPLivingUNOSID")) & "'"
					strSQL = strSQL & ", PCadaverName = '"& Cstr(Request.Form("txtPCadaverName")) & "'"
					strSQL = strSQL & ", PDistance = '"& Cstr(Request.Form("txtPDistance")) & "'"
					strSQL = strSQL & ", PMatchID = '"& Cstr(Request.Form("txtPMatchID")) & "'"
					
					If Len(Request.Form("txtPHeight"))=0 Then
						strSQL = strSQL & ", PHeight = Null"
					Else
						strSQL = strSQL & ", PHeight = "& CInt(Request.Form("txtPHeight"))
					End If

					If Len(Request.Form("txtPWeight"))=0 Then
						strSQL = strSQL & ", PWeight = Null"
					Else
						strSQL = strSQL & ", PWeight = "& CDbl(Request.Form("txtPWeight"))

					End If
					If Len(Request.Form("txtPAge"))=0 Then
						strSQL = strSQL & ", PAge = Null"
					Else
						strSQL = strSQL & ", PAge = "& CInt(Request.Form("txtPAge"))
					End If
					strSQL = strSQL & ", PGender = '"& Cstr(Request.Form("txtPGender")) & "'"
					strSQL = strSQL & ", PRace = '"& Cstr(Request.Form("txtPRace")) & "'"
					strSQL = strSQL & ", PABO = '"& Cstr(Request.Form("txtPABO")) & "'"
					strSQL = strSQL & ", PRh = '"& Cstr(Request.Form("txtPRh")) & "'"
					If Len(Request.Form("txtPCheck1"))>0 then
					strSQL = strSQL & ", PCheck1 = '"& Cstr(Request.Form("txtPCheck1")) & "'"
					end if
					If Len(Request.Form("txtPCheck2"))>0 then
					strSQL = strSQL & ", PCheck2 = '"& Cstr(Request.Form("txtPCheck2")) & "'"
					end If
					If Len(Request.Form("txtPCheckDate"))>0 then
					strSQL = strSQL & ", PCheckDate = '"&  Cstr(Request.Form("txtPCheckDate")) & "'"
					End IF
					strSQL = strSQL & ", PHLAA1 = '"& Cstr(Request.Form("txtPHLAA1")) & "'"
					strSQL = strSQL & ", PHLAA2 = '"& Cstr(Request.Form("txtPHLAA2")) & "'"
					strSQL = strSQL & ", PHLAB1 = '"& Cstr(Request.Form("txtPHLAB1")) & "'"
					strSQL = strSQL & ", PHLAB2 = '"& Cstr(Request.Form("txtPHLAB2")) & "'"
					strSQL = strSQL & ", PHLADR1 = '"& Cstr(Request.Form("txtPHLADR1")) & "'"
					strSQL = strSQL & ", PHLADR2 = '"& Cstr(Request.Form("txtPHLADR2")) & "'"
					strSQL = strSQL & ", PCMV = '"& Cstr(Request.Form("txtPCMV")) & "'"
					strSQL = strSQL & ", PEBV = '"& Cstr(Request.Form("txtPEBV")) & "'"
					strSQL = strSQL & ", PHCV = '"& Cstr(Request.Form("txtPHCV")) & "'"
					strSQL = strSQL & ", PHCVNAT = '"& Cstr(Request.Form("txtPHCVNAT")) & "'"
					strSQL = strSQL & ", PHBcAbV = '"& Cstr(Request.Form("txtPHBcAbV")) & "'"
					strSQL = strSQL & ", PHBsAgV = '"& Cstr(Request.Form("txtPHBsAgV")) & "'"
					strSQL = strSQL & ", PHBsAbV = '"& Cstr(Request.Form("txtPHBsAbV")) & "'"
					strSQL = strSQL & ", PHIV = '"& Cstr(Request.Form("txtPHIV")) & "'"
					strSQL = strSQL & ", PRPR = '"& Cstr(Request.Form("txtPRPR")) & "'"
					strSQL = strSQL & ", SplenicArtery = '"& Cstr(Request.Form("txtSplenicArtery")) & "'"
					strSQL = strSQL & ", GDA = '"& Cstr(Request.Form("txtGDA")) & "'"
					strSQL = strSQL & ", GDAReconstruct = '"& Cstr(Request.Form("txtGDAReconstruct")) & "'"
					strSQL = strSQL & ", PortalVein = '"& Cstr(Request.Form("txtPortalVein")) & "'"
					strSQL = strSQL & ", VeinExtension = '"& Cstr(Request.Form("txtVeinExtension")) & "'"
					strSQL = strSQL & ", OtherVein = '"& Cstr(Request.Form("txtOtherVein")) & "'"
					strSQL = strSQL & ", DuctDrainage = '"& Cstr(Request.Form("txtDuctDrainage")) & "'"
					strSQL = strSQL & ", OtherDuctDrainage = '"& Cstr(Request.Form("txtOtherDuctDrainage")) & "'"
					strSQL = strSQL & ", ConsentStoreVessel = '"& Cstr(Request.Form("txtPConsentStoreVessel")) & "'"
					strSQL = strSQL & ", VesselOPO = '"& Cstr(Request.Form("txtVesselOPO")) & "'"
					If Len(Request.Form("txtPConsentStoreVessel"))>0 and Request.Form("txtPConsentStoreVessel")<>Request.Form("txtConsentStoreVesselPrevious") then
					strSQL = strSQL & ", ConsentStoreVesselCheck = '"& Cstr(UserRS("UserName")) & "'"
					End If
					strSQL = strSQL & ", PDonorVesselUsed = '"& Cstr(Request.Form("txtPDonorVesselUsed")) & "'"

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
				End If

				If Request.Form("PType")="Islet Cells"  Then
					'Set required variables
					adCmdText = 1

					For idonor=1 to Request.Form("DIsletNumber")

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxIsletClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", Pretreatment = '"& Cstr(Request.Form("txtPretreatment"&idonor))&"'"
					strSQL = strSQL & ", CultureDays = '"& Cstr(Request.Form("txtCultureDays"&idonor))&"'"
					strSQL = strSQL & ", IsletNumber = '"& Cstr(Request.Form("txtIsletNumber"&idonor))&"'"
					strSQL = strSQL & ", IEQ = '"& Cstr(Request.Form("txtIEQ"&idonor))&"'"
					strSQL = strSQL & ", Purity = '"& Cstr(Request.Form("txtPurity"&idonor))&"'"

					'Set the Where clause
					strSQL = strSQL & " Where (TxID =" & Request.QueryString("Tx")&" and DonorNumber="&idonor&") "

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

					Next

				End If
				
				
				If Request.Form("txtKHighRiskDonorViral")="Yes" then
													
							
							Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select* from IDReviewHighRiskDonors where PatientID = " & Request.QueryString("ID")&" and  TxID = " & Request.QueryString("Tx")&" ", oConn, 1, 3
							
							if objRS1.EOF then
							
							 'Set required variables
							adCmdText = 1

							'Start building the SQL string
							strInsert = "Insert into IDReviewHighRiskDonors (PatientID, TxID,  Organ, TxDate, Removed"
							strValues = "Values (" &Request.QueryString("ID")& _
									"," & Request.QueryString("Tx")&", 'Kidney','"&objRS2("TxDate")&"', '0'"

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
							
							
							
							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '1-3 months high risk post-transplant labs due','"&DateAdd("m",3,objRS2("TxDate"))&"'"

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
							
							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '12 months high risk post-transplant labs due','"&DateAdd("m",12,objRS2("TxDate"))&"'"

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
							
							End IF
							objRS1.Close
					        Set objRS1 = Nothing
							
					End If	
					
					'If Hep C Ab+ Donor and Hep C NAT- Recipient
				    If Request.Form("txtKHCV")="POS" and objRS2("HCVRNA")="Negative" then
							
							'Set required variables
							adCmdText = 1

														
							
							Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select* from IDReviewHepCDonors where PatientID = " & Request.QueryString("ID")&" and  TxID = " & Request.QueryString("Tx")&" ", oConn, 1, 3
							
							if objRS1.EOF then
							
							 
							'Start building the SQL string
							strInsert = "Insert into IDReviewHepCDonors (PatientID, TxID,  Organ, TxDate, Removed"
							strValues = "Values (" &Request.QueryString("ID")& _
									"," & Request.QueryString("Tx")&", 'Kidney','"&objRS2("TxDate")&"', '0'"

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
							
							
							
							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '1 month labs for HCV Ab+ Donor','"&DateAdd("m",1,objRS2("TxDate"))&"'"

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
							
							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '3 months labs for HCV Ab+ Donor','"&DateAdd("m",3,objRS2("TxDate"))&"'"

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
							
							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '6 months labs for HCV Ab+ Donor','"&DateAdd("m",6,objRS2("TxDate"))&"'"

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
							
							End IF
							objRS1.Close
					        Set objRS1 = Nothing
							
					End If	
					
					If Request.Form("txtPHighRiskDonorViral")="Yes" then
													
							
							Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select* from IDReviewHighRiskDonors where PatientID = " & Request.QueryString("ID")&" and  TxID = " & Request.QueryString("Tx")&" ", oConn, 1, 3
							
							if objRS1.EOF then
							
							 'Set required variables
							adCmdText = 1

							'Start building the SQL string
							strInsert = "Insert into IDReviewHighRiskDonors (PatientID, TxID,  Organ, TxDate, Removed"
							strValues = "Values (" &Request.QueryString("ID")& _
									"," & Request.QueryString("Tx")&", 'Pancreas','"&objRS2("TxDate")&"', '0'"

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
							
							
							
							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '1-3 months high risk post-transplant labs due','"&DateAdd("m",3,objRS2("TxDate"))&"'"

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
							
							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '12 months high risk post-transplant labs due','"&DateAdd("m",12,objRS2("TxDate"))&"'"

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
							
							End IF
							objRS1.Close
					        Set objRS1 = Nothing
							
					End If	
					
					'If Hep C Ab+ Donor and Hep C NAT- Recipient
				    If Request.Form("txtPHCV")="POS" and objRS2("HCVRNA")="Negative" then
							
							'Set required variables
							adCmdText = 1

														
							
							Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select* from IDReviewHepCDonors where PatientID = " & Request.QueryString("ID")&" and  TxID = " & Request.QueryString("Tx")&" ", oConn, 1, 3
							
							if objRS1.EOF then
							
							 
							'Start building the SQL string
							strInsert = "Insert into IDReviewHepCDonors (PatientID, TxID,  Organ, TxDate, Removed"
							strValues = "Values (" &Request.QueryString("ID")& _
									"," & Request.QueryString("Tx")&", 'Pancreas','"&objRS2("TxDate")&"', '0'"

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
							
							
							
							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '1 month labs for HCV Ab+ Donor','"&DateAdd("m",1,objRS2("TxDate"))&"'"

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
							
							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '3 months labs for HCV Ab+ Donor','"&DateAdd("m",3,objRS2("TxDate"))&"'"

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
							
							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '6 months labs for HCV Ab+ Donor','"&DateAdd("m",6,objRS2("TxDate"))&"'"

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
							
							End IF
							objRS1.Close
					        Set objRS1 = Nothing
							
					End If	
				
				
				
			End If

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qKPTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Tx")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form onsubmit="return formvalidationkidney(this)"  action="donor.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("tx")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
									<input type="hidden" name="KType" value="<%=objRS("KidneyType")%>">
									<input type="hidden" name="PType" value="<%=objRS("PancreasType")%>">
									<input type="hidden" name="DIsletNumber" value="<%=objRS("NumberIsletDonors")%>">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<%If Len(objRS("KidneyType"))>0  And Len(objRS("PancreasType"))>0 Then%>
							<td><p>Organ: <font color="Red"><%="Kidney "&objRS("KidneyType")&"/Pancreas "& objRS("PancreasType")%></font></p></td>
							<%ElseIf Len(objRS("KidneyType"))>0 Then %>
							<td><p>Organ: <font color="Red"><%="Kidney "&objRS("KidneyType")%></font></p></td>
							<%ElseIf Len(objRS("PancreasType"))>0 Then %>
							<td><p>Organ: <font color="Red"><%="Pancreas "& objRS("PancreasType")%></font></p></td>
							<%End If%>
							<td><p>Tx on: <font color="Red"><%=objRS("TxDate")%></font></p></td>
					</tr>
					</table>
<%' *******************************************************************************************************
' *1st possibility: Cadaveric Kidney
' *******************************************************************************************************

			If objRS("KidneyType")="Cadaveric" or objRS("KidneyType")="Left Cadaveric" or objRS("KidneyType")="Right Cadaveric" or objRS("KidneyType")="Right&Left Cadaveric" Then%>
					<hr color="#191995">
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr>
								<td><font face="Arial Black" size=1.5>Donor ABO and Recipient ABO Compatibility Checked By:</font>
								<%If Len(objRS("KCheck1"))>0 then%>
								<%=objRS("KCheck1")%>
								<%Else%>
								<input type=text name="txtKCheck1" size=10 value="<%=objRS("KCheck1")%>" ID="Text2"> 
								<%end if%>
								and 
								<%If Len(objRS("KCheck2"))>0 then%>
								<%=objRS("KCheck2")%>
								<%Else%>
								<input type=text name="txtKCheck2" size=10 value="<%=objRS("KCheck2")%>" ID="Text1"> 
								<%end if%>
								on
								<%If Len(objRS("KCheckDate"))>0 then %>
								<%=objRS("KCheckDate")%>
								<%Else%>
								<input type=text name="txtKCheckDate" size=20 value="<%=objRS("KCheckDate")%>" ID="Text12"> 
								<%end If%>
								</td>
							</tr>
							</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="20%"><p><font face="Arial Black">Kidney Donor</font></p></td>

							<td width="18%" bgcolor="#dbdbdb"><font color="Purple">UNOS donor ID#<input type=text name="txtKCadaverUNOSID" size=13 value="<%=objRS("KCadaverUNOSID")%>"></td>
							<%If FullAccess  then%>
							<td width="17%" bgcolor="#dbdbdb">Match ID#<input type=text name="txtKMatchID" size=13 value="<%=objRS("KMatchID")%>"></td>
							<td width="16%" bgcolor="#dbdbdb">Race:</td>
							<td width="29%"><Select name=txtKRace >
											<Option <% If objRS("KRace")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KRace")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("KRace")="AK N" Then Response.Write "Selected"%>>AK N
											<Option <% If objRS("KRace")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("KRace")="H" Then Response.Write "Selected"%>>H
											<Option <% If objRS("KRace")="NA" Then Response.Write "Selected"%>>NA
											<Option <% If objRS("KRace")="PI" Then Response.Write "Selected"%>>PI
											<Option <% If objRS("KRace")="W" Then Response.Write "Selected"%>>W
											</Select></td>

						</tr>
						<tr></tr>
						<tr>
							<td ></td>

							<td bgcolor="#dbdbdb">Distance</td>
							<td><Select name=txtKDistance >
											<Option <% If objRS("KDistance")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KDistance")="Local OPO (Puget Sound)" Then Response.Write "Selected"%>>Local OPO (Puget Sound)
											<Option <% If objRS("KDistance")="Local OPO (Rest of WA/Idaho)" Then Response.Write "Selected"%>>Local OPO (Rest of WA/Idaho)
											<Option <% If objRS("KDistance")="Local OPO (Montana)" Then Response.Write "Selected"%>>Local OPO (Montana)
											<Option <% If objRS("KDistance")="Local OPO (Alaska)" Then Response.Write "Selected"%>>Local OPO (Alaska)
											<Option <% If objRS("KDistance")="Regional (Oregon)" Then Response.Write "Selected"%>>Regional (Oregon)
											<Option <% If objRS("KDistance")="Regional (Hawaii)" Then Response.Write "Selected"%>>Regional (Hawaii)
											<Option <% If objRS("KDistance")="National (all other)" Then Response.Write "Selected"%>>National (all other)
											</Select></td>
							<td ></td>
							<td ></td>
                      
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td width="20%"></td>
							<td width="8%" bgcolor="#dbdbdb">Height:</td>
							<td width="12%"><input type=text name=txtKHeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<%=objRS("KHeight")%>>cm.</td>
							<td width="8%" bgcolor="#dbdbdb">Weight:</td>
							<td width="11%"><input type=text name=txtKWeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<% If Len(objRS("KWeight"))>0 Then Response.Write Round(objRS("KWeight"),1)%>>kg.</td>
							<td width="8%"bgcolor="#dbdbdb">Age:</td>
							<td width="13%"><input type=text name=txtKAge onBlur="checkNumeric(this,0,100,'','','');" maxlength=3 size=3 value=<%=objRS("KAge")%>> years</td>
							<td width="8%"bgcolor="#dbdbdb">Gender:</td>
							<td width="14%"><Select name=txtKGender >
											<Option <% If objRS("KGender")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KGender")="Male" Then Response.Write "Selected"%>>Male
											<Option <% If objRS("KGender")="Female" Then Response.Write "Selected"%>>Female
											</Select></td>
						</tr>
						<tr><td ></td>
						<%end if %>	
							<td bgcolor="#dbdbdb">Height:</td>
							<td ><input type=text name=txtftKHeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<%=objRS("ftKHeight")%>>ft.</td>
							<td ><input type=text name=txtinKHeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<%=objRS("inKHeight")%>>in.</td>
							<td ><input type=text name=txtlbsKWeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<%=objRS("lbsKWeight")%>>lbs.</td>
							<td ></td>
							<td ></td>
						
						</tr>
						<TR></tr>
						</TABLE>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td width="20%"></td>
							<td width="16%"></td>
							<td  width="29%"></td>
							<td width="18%"  ></td>
							<td width="17%"></td>
						</tr>


						<tr><td></td>
							<td colspan="2"  bgcolor="#dbdbdb"><font color="Purple">Biopsy of donor kidney performed at tx center:</td>
							<td colspan="2"><Select name=txtCadaverBx>
											<Option <% If objRS("CadaverBx")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CadaverBx")="No Biopsy Done" Then Response.Write "Selected"%>>No Biopsy Done
											<Option <% If objRS("CadaverBx")="Frozen L Kidney" Then Response.Write "Selected"%>>Frozen L Kidney
											<Option <% If objRS("CadaverBx")="Permanent L Kidney" Then Response.Write "Selected"%>>Permanent L Kidney
											<Option <% If objRS("CadaverBx")="Frozen R Kidney" Then Response.Write "Selected"%>>Frozen R Kidney
											<Option <% If objRS("CadaverBx")="Permanent R Kidney" Then Response.Write "Selected"%>>Permanent R Kidney
											<Option <% If objRS("CadaverBx")="Frozen En-bloc" Then Response.Write "Selected"%>>Frozen En-bloc
											<Option <% If objRS("CadaverBx")="Permanent En-bloc" Then Response.Write "Selected"%>>Permanent En-bloc
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td  bgcolor="#dbdbdb" align="right" colspan="2">If biopsy done, results: Glomerusclerosis</td>
							<td colspan="2"><input type=text name=txtGlomerusclerosis size=5 value=<%=objRS("Glomerusclerosis")%>>%</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td></td>
							<td bgcolor="#dbdbdb" align="right">Fibrosis</td>
							<td colspan="2"><Select name=txtFibrosis>
											<Option <% If objRS("Fibrosis")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Fibrosis")="None" Then Response.Write "Selected"%>>None
											<Option <% If objRS("Fibrosis")="Mild" Then Response.Write "Selected"%>>Mild
											<Option <% If objRS("Fibrosis")="Moderate" Then Response.Write "Selected"%>>Moderate
											<Option <% If objRS("Fibrosis")="Large" Then Response.Write "Selected"%>>Large
											<Option <% If objRS("Fibrosis")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td></td>
							<td bgcolor="#dbdbdb" align="right">Arteriolosclerosis</td>
							<td colspan="2"><Select name=txtArteriolosclerosis>
											<Option <% If objRS("Arteriolosclerosis")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Arteriolosclerosis")="None" Then Response.Write "Selected"%>>None
											<Option <% If objRS("Arteriolosclerosis")="Mild" Then Response.Write "Selected"%>>Mild
											<Option <% If objRS("Arteriolosclerosis")="Moderate" Then Response.Write "Selected"%>>Moderate
											<Option <% If objRS("Arteriolosclerosis")="Large" Then Response.Write "Selected"%>>Large
											<Option <% If objRS("Arteriolosclerosis")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>

						</tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td width="20%"></td>
							<td width="10%" bgcolor="#dbdbdb">ABO:</td>
							<td width="10%"><Select name=txtKABO >
											<Option <% If objRS("KABO")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KABO")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS("KABO")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("KABO")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("KABO")="AB" Then Response.Write "Selected"%>>AB
											<Option <% If objRS("KABO")="A1" Then Response.Write "Selected"%>>A1
											<Option <% If objRS("KABO")="A2" Then Response.Write "Selected"%>>A2
											<Option <% If objRS("KABO")="A1B" Then Response.Write "Selected"%>>A1B
											<Option <% If objRS("KABO")="A2B" Then Response.Write "Selected"%>>A2B
											</Select></td>
							<td bgcolor="#dbdbdb" width="10%">Rhesus:</td>
							<td width="50%"><input type=radio name=txtKRh value=POS <% If objRS("KRh")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtKRh value=NEG <% If objRS("KRh")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtKRh value=UNK <% If objRS("KRh")="UNK" Then Response.Write "CHECKED"%>>UNK</td>


						</tr>
						
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="18%"></td>
								<td width="9%"></td>
								<td width="10%">A</td>
								<td width="10%">A</td>
								<td width="10%">B</td>
								<td width="10%">B</td>
								<td width="10%">DR</td>
								<td width="13%">DR</td>
							</tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">HLA:</td>
								<td><Select name=txtKHLAA1 >
											<Option <% If objRS("KHLAA1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KHLAA1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("KHLAA1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("KHLAA1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("KHLAA1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("KHLAA1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("KHLAA1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("KHLAA1")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("KHLAA1")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("KHLAA1")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("KHLAA1")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("KHLAA1")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("KHLAA1")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("KHLAA1")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("KHLAA1")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("KHLAA1")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("KHLAA1")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("KHLAA1")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("KHLAA1")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("KHLAA1")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("KHLAA1")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("KHLAA1")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("KHLAA1")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("KHLAA1")="69" Then Response.Write "Selected"%>>69
											<Option <% If objRS("KHLAA1")="74" Then Response.Write "Selected"%>>74
											<Option <% If objRS("KHLAA1")="80" Then Response.Write "Selected"%>>80
											<Option <% If objRS("KHLAA1")="203" Then Response.Write "Selected"%>>203
											<Option <% If objRS("KHLAA1")="210" Then Response.Write "Selected"%>>210
											<Option <% If objRS("KHLAA1")="2403" Then Response.Write "Selected"%>>2403
											</Select> </td>
								<td><Select name=txtKHLAA2 >
											<Option <% If objRS("KHLAA2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KHLAA2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("KHLAA2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("KHLAA2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("KHLAA2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("KHLAA2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("KHLAA2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("KHLAA2")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("KHLAA2")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("KHLAA2")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("KHLAA2")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("KHLAA2")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("KHLAA2")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("KHLAA2")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("KHLAA2")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("KHLAA2")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("KHLAA2")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("KHLAA2")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("KHLAA2")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("KHLAA2")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("KHLAA2")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("KHLAA2")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("KHLAA2")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("KHLAA2")="69" Then Response.Write "Selected"%>>69
											<Option <% If objRS("KHLAA2")="74" Then Response.Write "Selected"%>>74
											<Option <% If objRS("KHLAA2")="80" Then Response.Write "Selected"%>>80
											<Option <% If objRS("KHLAA2")="203" Then Response.Write "Selected"%>>203
											<Option <% If objRS("KHLAA2")="210" Then Response.Write "Selected"%>>210
											<Option <% If objRS("KHLAA2")="2403" Then Response.Write "Selected"%>>2403
											</Select> </td>
								<td><Select name=txtKHLAB1 >
											<Option <% If objRS("KHLAB1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KHLAB1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("KHLAB1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("KHLAB1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("KHLAB1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("KHLAB1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("KHLAB1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("KHLAB1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("KHLAB1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("KHLAB1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("KHLAB1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("KHLAB1")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("KHLAB1")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("KHLAB1")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("KHLAB1")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("KHLAB1")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("KHLAB1")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("KHLAB1")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("KHLAB1")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("KHLAB1")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("KHLAB1")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("KHLAB1")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("KHLAB1")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("KHLAB1")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("KHLAB1")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("KHLAB1")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("KHLAB1")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("KHLAB1")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("KHLAB1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("KHLAB1")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("KHLAB1")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("KHLAB1")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("KHLAB1")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("KHLAB1")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("KHLAB1")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("KHLAB1")="58" Then Response.Write "Selected"%>>58
											<Option <% If objRS("KHLAB1")="59" Then Response.Write "Selected"%>>59
											<Option <% If objRS("KHLAB1")="60" Then Response.Write "Selected"%>>60
											<Option <% If objRS("KHLAB1")="61" Then Response.Write "Selected"%>>61
											<Option <% If objRS("KHLAB1")="62" Then Response.Write "Selected"%>>62
											<Option <% If objRS("KHLAB1")="63" Then Response.Write "Selected"%>>63
											<Option <% If objRS("KHLAB1")="64" Then Response.Write "Selected"%>>64
											<Option <% If objRS("KHLAB1")="65" Then Response.Write "Selected"%>>65
											<Option <% If objRS("KHLAB1")="67" Then Response.Write "Selected"%>>67
											<Option <% If objRS("KHLAB1")="70" Then Response.Write "Selected"%>>70
											<Option <% If objRS("KHLAB1")="71" Then Response.Write "Selected"%>>71
											<Option <% If objRS("KHLAB1")="72" Then Response.Write "Selected"%>>72
											<Option <% If objRS("KHLAB1")="73" Then Response.Write "Selected"%>>73
											<Option <% If objRS("KHLAB1")="75" Then Response.Write "Selected"%>>75
											<Option <% If objRS("KHLAB1")="76" Then Response.Write "Selected"%>>76
											<Option <% If objRS("KHLAB1")="77" Then Response.Write "Selected"%>>77
											<Option <% If objRS("KHLAB1")="78" Then Response.Write "Selected"%>>78
											<Option <% If objRS("KHLAB1")="81" Then Response.Write "Selected"%>>81
											<Option <% If objRS("KHLAB1")="703" Then Response.Write "Selected"%>>703
											<Option <% If objRS("KHLAB1")="3901" Then Response.Write "Selected"%>>3901
											<Option <% If objRS("KHLAB1")="3902" Then Response.Write "Selected"%>>3902
											<Option <% If objRS("KHLAB1")="4005" Then Response.Write "Selected"%>>4005
											<Option <% If objRS("KHLAB1")="5102" Then Response.Write "Selected"%>>5102
											<Option <% If objRS("KHLAB1")="5103" Then Response.Write "Selected"%>>5103
											<Option <% If objRS("KHLAB1")="8201" Then Response.Write "Selected"%>>8201
											</Select> </td>
								<td><Select name=txtKHLAB2 >
											<Option <% If objRS("KHLAB2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KHLAB2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("KHLAB2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("KHLAB2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("KHLAB2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("KHLAB2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("KHLAB2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("KHLAB2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("KHLAB2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("KHLAB2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("KHLAB2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("KHLAB2")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("KHLAB2")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("KHLAB2")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("KHLAB2")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("KHLAB2")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("KHLAB2")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("KHLAB2")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("KHLAB2")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("KHLAB2")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("KHLAB2")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("KHLAB2")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("KHLAB2")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("KHLAB2")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("KHLAB2")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("KHLAB2")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("KHLAB2")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("KHLAB2")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("KHLAB2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("KHLAB2")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("KHLAB2")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("KHLAB2")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("KHLAB2")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("KHLAB2")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("KHLAB2")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("KHLAB2")="58" Then Response.Write "Selected"%>>58
											<Option <% If objRS("KHLAB2")="59" Then Response.Write "Selected"%>>59
											<Option <% If objRS("KHLAB2")="60" Then Response.Write "Selected"%>>60
											<Option <% If objRS("KHLAB2")="61" Then Response.Write "Selected"%>>61
											<Option <% If objRS("KHLAB2")="62" Then Response.Write "Selected"%>>62
											<Option <% If objRS("KHLAB2")="63" Then Response.Write "Selected"%>>63
											<Option <% If objRS("KHLAB2")="64" Then Response.Write "Selected"%>>64
											<Option <% If objRS("KHLAB2")="65" Then Response.Write "Selected"%>>65
											<Option <% If objRS("KHLAB2")="67" Then Response.Write "Selected"%>>67
											<Option <% If objRS("KHLAB2")="70" Then Response.Write "Selected"%>>70
											<Option <% If objRS("KHLAB2")="71" Then Response.Write "Selected"%>>71
											<Option <% If objRS("KHLAB2")="72" Then Response.Write "Selected"%>>72
											<Option <% If objRS("KHLAB2")="73" Then Response.Write "Selected"%>>73
											<Option <% If objRS("KHLAB2")="75" Then Response.Write "Selected"%>>75
											<Option <% If objRS("KHLAB2")="76" Then Response.Write "Selected"%>>76
											<Option <% If objRS("KHLAB2")="77" Then Response.Write "Selected"%>>77
											<Option <% If objRS("KHLAB2")="78" Then Response.Write "Selected"%>>78
											<Option <% If objRS("KHLAB2")="81" Then Response.Write "Selected"%>>81
											<Option <% If objRS("KHLAB2")="703" Then Response.Write "Selected"%>>703
											<Option <% If objRS("KHLAB2")="3901" Then Response.Write "Selected"%>>3901
											<Option <% If objRS("KHLAB2")="3902" Then Response.Write "Selected"%>>3902
											<Option <% If objRS("KHLAB2")="4005" Then Response.Write "Selected"%>>4005
											<Option <% If objRS("KHLAB2")="5102" Then Response.Write "Selected"%>>5102
											<Option <% If objRS("KHLAB2")="5103" Then Response.Write "Selected"%>>5103
											<Option <% If objRS("KHLAB2")="8201" Then Response.Write "Selected"%>>8201
											</Select> </td>
								</td>
								<td><Select name=txtKHLADR1 >
											<Option <% If objRS("KHLADR1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KHLADR1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("KHLADR1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("KHLADR1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("KHLADR1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("KHLADR1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("KHLADR1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("KHLADR1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("KHLADR1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("KHLADR1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("KHLADR1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("KHLADR1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("KHLADR1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("KHLADR1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("KHLADR1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("KHLADR1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("KHLADR1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("KHLADR1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("KHLADR1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("KHLADR1")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("KHLADR1")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("KHLADR1")="1404" Then Response.Write "Selected"%>>1404
											</Select> </td>
								<td><Select name=txtKHLADR2 >
											<Option <% If objRS("KHLADR2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KHLADR2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("KHLADR2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("KHLADR2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("KHLADR2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("KHLADR2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("KHLADR2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("KHLADR2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("KHLADR2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("KHLADR2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("KHLADR2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("KHLADR2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("KHLADR2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("KHLADR2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("KHLADR2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("KHLADR2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("KHLADR2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("KHLADR2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("KHLADR2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("KHLADR2")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("KHLADR2")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("KHLADR2")="1404" Then Response.Write "Selected"%>>1404
											</Select>
								</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">CMV:</td>
								<td colspan="3"><input type=radio name=txtKCMV value=POS <% If objRS("KCMV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtKCMV value=NEG <% If objRS("KCMV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtKCMV value=UNK <% If objRS("KCMV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>

								<td colspan="3" bgcolor="#dbdbdb">EBV:</td>
								<td colspan="3"><input type=radio name=txtKEBV value=POS <% If objRS("KEBV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtKEBV value=NEG <% If objRS("KEBV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtKEBV value=UNK <% If objRS("KEBV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>

								<td colspan="3" bgcolor="#dbdbdb">Hep C:</td>
								<td colspan="3"><input type=radio name=txtKHCV value=POS <% If objRS("KHCV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtKHCV value=NEG <% If objRS("KHCV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtKHCV value=UNK <% If objRS("KHCV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>

								<td colspan="3" bgcolor="#dbdbdb">Hep C NAT:</td>
								<td colspan="3"><input type=radio name=txtKHCVNAT value=POS <% If objRS("KHCVNAT")="POS" or objRS("KHCVNAT")="Positive" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtKHCVNAT value=NEG <% If objRS("KHCVNAT")="NEG" or objRS("KHCVNAT")="Negative" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtKHCVNAT value=UNK <% If objRS("KHCVNAT")="UNK" or objRS("KHCVNAT")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>

							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Hep B core antibody:</td>
								<td colspan="3"><input type=radio name=txtKHBcAbV value=POS <% If objRS("KHBcAbV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtKHBcAbV value=NEG <% If objRS("KHBcAbV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtKHBcAbV value=UNK <% If objRS("KHBcAbV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Hep B surface antigen:</td>
								<td colspan="3"><input type=radio name=txtKHBsAgV value=POS <% If objRS("KHBsAgV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtKHBsAgV value=NEG <% If objRS("KHBsAgV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtKHBsAgV value=UNK <% If objRS("KHBsAgV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>

							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Hep B surface antibody:</td>
								<td colspan="3"><input type=radio name=txtKHBsAbV value=POS <% If objRS("KHBsAbV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtKHBsAbV value=NEG <% If objRS("KHBsAbV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtKHBsAbV value=UNK <% If objRS("KHBsAbV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">HIV:</td>
								<td colspan="3"><input type=radio name=txtKHIV value=POS <% If objRS("KHIV")="POS" or objRS("KHIV")="Positive" Then Response.Write "CHECKED"%> ID="Radio23">POS
										<input type=radio name=txtKHIV value=NEG <% If objRS("KHIV")="NEG" or objRS("KHIV")="Negative" Then Response.Write "CHECKED"%> ID="Radio24">NEG
										<input type=radio name=txtKHIV value=UNK <% If objRS("KHIV")="UNK" or objRS("KHIV")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%> ID="Radio25">UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">RPR:</td>
								<td colspan="3"><input type=radio name=txtKRPR value=POS <% If objRS("KRPR")="POS" or objRS("KRPR")="Positive" Then Response.Write "CHECKED"%> ID="Radio26">POS
										<input type=radio name=txtKRPR value=NEG <% If objRS("KRPR")="NEG" or objRS("KRPR")="Negative" Then Response.Write "CHECKED"%> ID="Radio27">NEG
										<input type=radio name=txtKRPR value=UNK <% If objRS("KRPR")="UNK" or objRS("KRPR")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%> ID="Radio28">UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">High Risk Donor for other Viral Disease<font color="Red">*</font>:</td>
								<td colspan="3"><input type=radio name=txtKHighRiskDonorViral value=Yes <% If objRS("KHighRiskDonorViral")="Yes" Then Response.Write "CHECKED"%> ID="Radio3">Yes
										<input type=radio name=txtKHighRiskDonorViral value=No <% If objRS("KHighRiskDonorViral")="No" Then Response.Write "CHECKED"%> ID="Radio4">No
										</td>

							</tr>
							<tr></tr>
							<tr valign=top><td></td>
								<td colspan="3" bgcolor="#dbdbdb" nowrap>Additional Donor Testing:</td>
								<td colspan="3"><textarea rows=3 cols=40 maxlength=4000 name=txtKDonorTest><%=objRS("KDonorTest")%></textarea></td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb">Brain Death:</td>
								<td><input type=checkbox name="txtBrainDeath" value=1 <%if objRS("BrainDeath") then Response.Write "CHECKED"%>></td>
								<td bgcolor="#dbdbdb">Asystole:</td>
								<td ><input type=checkbox name="txtAsystole" value=1 <%if objRS("Asystole") then Response.Write "CHECKED"%>></td>
								<td bgcolor="#dbdbdb">Expanded Donor:</td>
								<td ><input type=checkbox name="txtExpandedDonor" value=1 <%if objRS("ExpandedDonor") then Response.Write "CHECKED"%>></td>


							</tr>
							<%If FullAccess  then%>
							<tr></tr>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb">Donor Cause of Death:</td>
								<td colspan="5" ><Select name=txtDonorDeath>
											<Option <% If objRS("DonorDeath")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DonorDeath")="Trauma" Then Response.Write "Selected"%>>Trauma
											<Option <% If objRS("DonorDeath")="CVA" Then Response.Write "Selected"%>>CVA
											<Option <% If objRS("DonorDeath")="Anoxia" Then Response.Write "Selected"%>>Anoxia
											<Option <% If objRS("DonorDeath")="Other" Then Response.Write "Selected"%>>Other
											</Select>
								<input type=text name="txtDonorDeathOther" size=35  value="<%=objRS("DonorDeathOther")%>"></td>

							</tr>
							<%end if %>
                            <tr></tr>
							<tr><td></td>
								<td  bgcolor="#dbdbdb">KDPI:</td>
								<td ><input type=text name="txtKDPI" maxlength=10 size=8  value="<%=objRS("KDPI")%>"></td>
								<td></td>
                                <td  bgcolor="#dbdbdb">Donor on dialysis:</td>
								<td colspan="2">
								<input type=radio name=txtDonorDialysis value="No" <% If objRS("DonorDialysis")="No" Then Response.Write "CHECKED"%>> No
					            <input type=radio name=txtDonorDialysis value="Yes" <% If objRS("DonorDialysis")="Yes" Then Response.Write "CHECKED"%>> Yes
					            </td>
								    
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">

							<tr><td width="10%"></td>
								<td><font face="Arial Black">Renal Artery Anatomy</font></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><%If objRS("KidneyType")="Right&Left Cadaveric" Then %>
								<td width="16%">Right Kidney</td>
								<%Else%>
								<td width="16%"></td>
								<%End If%>
								<td bgcolor="#dbdbdb" width="20%">Number of arteries:</td>
								<td width="5%"><input type=text name=txtArteryAnatomy onBlur="checkNumeric(this,0,100,'','.','');" maxlength=7 size=5 value=<%=objRS("ArteryAnatomy")%>></td>
								<td bgcolor="#dbdbdb" width="35%">On Carrel Patch?</td>
								<td width="25%"><input type=radio name=txtOnCarrelPatch value=Yes <% If objRS("OnCarrelPatch")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtOnCarrelPatch value=No <% If objRS("OnCarrelPatch")="No" Then Response.Write "CHECKED"%>>No</td>
							</tr>
							<tr></tr>
							<tr><td colspan="3"></td>
								<td  bgcolor="#dbdbdb">If No, how arteries reconstructed?</td>
								<td ><Select name=txtArteryReconstruct >
											<Option <% If objRS("ArteryReconstruct")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ArteryReconstruct")="Kept separate" Then Response.Write "Selected"%>>Kept separate
											<Option <% If objRS("ArteryReconstruct")="Combined into one" Then Response.Write "Selected"%>>Combined into one
											<Option <% If objRS("ArteryReconstruct")="Other" Then Response.Write "Selected"%>>Other
											<Option <% If objRS("ArteryReconstruct")="N/A" Then Response.Write "Selected"%>>N/A
											</Select></td>
							</tr>
							<%If objRS("KidneyType")="Right&Left Cadaveric" Then %>
							<tr></tr>
							<tr>
								<td width="16%">Left Kidney</td>
								<td bgcolor="#dbdbdb" width="20%">Number of arteries:</td>
								<td width="5%"><input type=text name=txt2ndLArteryAnatomy size=5 value=<%=objRS("2ndLArteryAnatomy")%>></td>
								<td bgcolor="#dbdbdb" width="35%">On Carrel Patch?</td>
								<td width="25%"><input type=radio name=txt2ndLOnCarrelPatch value=Yes <% If objRS("2ndLOnCarrelPatch")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txt2ndLOnCarrelPatch value=No <% If objRS("2ndLOnCarrelPatch")="No" Then Response.Write "CHECKED"%>>No</td>
							</tr>
							<tr></tr>
							<tr><td colspan="3"></td>
								<td  bgcolor="#dbdbdb">If No, how arteries reconstructed?</td>
								<td ><Select name=txt2ndLArteryReconstruct >
											<Option <% If objRS("2ndLArteryReconstruct")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("2ndLArteryReconstruct")="Kept separate" Then Response.Write "Selected"%>>Kept separate
											<Option <% If objRS("2ndLArteryReconstruct")="Combined into one" Then Response.Write "Selected"%>>Combined into one
											<Option <% If objRS("2ndLArteryReconstruct")="Other" Then Response.Write "Selected"%>>Other
											<Option <% If objRS("2ndLArteryReconstruct")="N/A" Then Response.Write "Selected"%>>N/A
											</Select></td>
							</tr>
							<%End If%>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="10%"></td>
								<td><font face="Arial Black">Renal Vein Anatomy</font></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr></tr>
							<tr><%If objRS("KidneyType")="Right&Left Cadaveric" Then %>
								<td width="16%">Right Kidney</td>
								<%Else%>
								<td width="16%"></td>
								<%End If%>
								<td bgcolor="#dbdbdb" width="20%">Number of veins:</td>
								<td width="5%"><input type=text name=txtVeinAnatomy size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=7 value=<%=objRS("VeinAnatomy")%>></td>
								<td width="35%" bgcolor="#dbdbdb">If > 1, how veins reconstructed?</td>
								<td width="25%"><Select name=txtVeinReconstruct >
											<Option <% If objRS("VeinReconstruct")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("VeinReconstruct")="All ligated but one" Then Response.Write "Selected"%>>All ligated but one
											<Option <% If objRS("VeinReconstruct")="Combined into one" Then Response.Write "Selected"%>>Combined into one
											<Option <% If objRS("VeinReconstruct")="Other" Then Response.Write "Selected"%>>Other
											<Option <% If objRS("VeinReconstruct")="N/A" Then Response.Write "Selected"%>>N/A
											</Select></td>
							</tr>
							<%If objRS("KidneyType")="Right&Left Cadaveric" Then %>
							<tr></tr>
							<tr><td width="16%">Left Kidney</td>
								<td bgcolor="#dbdbdb" width="20%">Number of veins:</td>
								<td width="5%"><input type=text name=txt2ndLVeinAnatomy size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=7 value=<%=objRS("2ndLVeinAnatomy")%>></td>
								<td width="35%" bgcolor="#dbdbdb">If > 1, how veins reconstructed?</td>
								<td width="25%"><Select name=txt2ndLVeinReconstruct >
											<Option <% If objRS("2ndLVeinReconstruct")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("2ndLVeinReconstruct")="All ligated but one" Then Response.Write "Selected"%>>All ligated but one
											<Option <% If objRS("2ndLVeinReconstruct")="Combined into one" Then Response.Write "Selected"%>>Combined into one
											<Option <% If objRS("2ndLVeinReconstruct")="Other" Then Response.Write "Selected"%>>Other
											<Option <% If objRS("2ndLVeinReconstruct")="N/A" Then Response.Write "Selected"%>>N/A
											</Select></td>
							</tr>
							<%End If%>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="10%"></td>
								<td><font face="Arial Black">Ureter</font></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr></tr>
							<tr><%If objRS("KidneyType")="Right&Left Cadaveric" Then %>
								<td width="16%">Right Kidney</td>
								<%Else%>
								<td width="16%"></td>
								<%End If%>
								<td bgcolor="#dbdbdb" width="20%">Number of ureters:</td>
								<td width="5%"><input type=text name=txtUreter size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=7 value=<%=objRS("Ureter")%>></td>
								<td width="35%" bgcolor="#dbdbdb">If > 1, how ureters reconstructed?</td>
								<td width="25%"><Select name=txtUreterReconstruct >
											<Option <% If objRS("UreterReconstruct")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("UreterReconstruct")="Kept separate" Then Response.Write "Selected"%>>Kept separate
											<Option <% If objRS("UreterReconstruct")="Combined into one" Then Response.Write "Selected"%>>Combined into one
											<Option <% If objRS("UreterReconstruct")="Other" Then Response.Write "Selected"%>>Other
											<Option <% If objRS("UreterReconstruct")="N/A" Then Response.Write "Selected"%>>N/A
											</Select></td>
							</tr>
							<%If objRS("KidneyType")="Right&Left Cadaveric" Then %>
							<tr></tr>
							<tr><td width="16%">Left Kidney</td>
								<td bgcolor="#dbdbdb" width="20%">Number of ureters:</td>
								<td width="5%"><input type=text name=txt2ndLUreter size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=7 value=<%=objRS("2ndLUreter")%>></td>
								<td width="35%" bgcolor="#dbdbdb">If > 1, how ureters reconstructed?</td>
								<td width="25%"><Select name=txt2ndLUreterReconstruct >
											<Option <% If objRS("2ndLUreterReconstruct")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("2ndLUreterReconstruct")="Kept separate" Then Response.Write "Selected"%>>Kept separate
											<Option <% If objRS("2ndLUreterReconstruct")="Combined into one" Then Response.Write "Selected"%>>Combined into one
											<Option <% If objRS("2ndLUreterReconstruct")="Other" Then Response.Write "Selected"%>>Other
											<Option <% If objRS("2ndLUreterReconstruct")="N/A" Then Response.Write "Selected"%>>N/A
											</Select></td>
							</tr>
							<%End if%>
							</table>
				



						
				
				<% If objRS("PancreasType")="Cadaveric" Then
				Else%>
				<hr color="#191995">
				<font face="Arial Black">Donor Vessel Used From Same Donor</font><font color="Red">*</font>
				
					<input type=radio name=txtKDonorVesselUsed value="No" <% If objRS("KDonorVesselUsed")="No" Then Response.Write "CHECKED"%>> No
					<input type=radio name=txtKDonorVesselUsed value="Yes" <% If objRS("KDonorVesselUsed")="Yes" Then Response.Write "CHECKED"%>> Yes
					<br /><br /><i>Discard remaining vessels if box has been opened.</i>
				
				<hr color="#191995">
				<font face="Arial Black">Donor Vessel Stored</font>
				<% If objRS("ConsentStoreVessel")="Yes" and objRS("KHIV")="POS" Then %>
				<br /><font color=red>VESSELS CANNOT BE STORED FOR HIV POS DONOR</font>
				<%end If %>
				<% If objRS("ConsentStoreVessel")="Yes" and objRS("KHCV")="POS" Then %>
				<br /><font color=red>VESSELS CANNOT BE STORED FOR HCV POS DONOR</font>
				<%end If %>
				<% If objRS("ConsentStoreVessel")="Yes" and objRS("KHBsAgV")="POS" Then %>
				<br /><font color=red>VESSELS CANNOT BE STORED FOR HBVAntigen POS DONOR</font>
				<%end If %>
					<br>Consent obtained by procuring OPO <input type=text name=txtVesselOPO size=12 value="<%=objRS("VesselOPO")%>" > to store vessels?<font color="Red">*</font>
					<input type=radio name=txtKConsentStoreVessel value="No" <% If objRS("ConsentStoreVessel")="No" Then Response.Write "CHECKED"%>> No
					<input type=radio name=txtKConsentStoreVessel value="Yes" <% If objRS("ConsentStoreVessel")="Yes" Then Response.Write "CHECKED"%>> Yes (Enter below)
					<input type="hidden" name="txtConsentStoreVesselPrevious" value="<%=objRS("ConsentStoreVessel")%>" >
					<br>
					Consent info entered by: <%=objRS("ConsentStoreVesselCheck")%>
					<br>
					<% If objRS("ConsentStoreVessel")="Yes" and objRS("KHIV")<>"POS" and objRS("KHCV")<>"POS" and objRS("KHBsAgV")<>"POS" Then %>
					
					<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from VesselStorage Where OrganDonatedTxID="&Request.QueryString ("Tx")&" ", oConn, 1, 3
							%>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td bgcolor="#dbdbdb" width="30%" align="center">Vessel <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="20%" align="center">X-Clamped Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="10%" align="center">Label#</td>
								<td bgcolor="#dbdbdb" width="30%" align="center">Preservation Fluid</td>
							</tr>
							<tr>
								<td align="center"><Select name="txtNewVessel">
											<Option>Iliac vein
											<Option>Iliac artery
											
											</Select>
											</td>
								
								<td align="center"><input type=text name=txtNewStorageDate onBlur="validate_date(this,'Storage Date')" maxlength=10 size=10 ></td>
								<%If len(objRS("KCadaverUNOSID"))>0 then%>
								<td align="center"><input type=text name=txtNewLabel maxlength=50 size=10 value='<%=objRS("KCadaverUNOSID")%>' ></td>
								<%Else%>
								<td align="center"><i>UNOS DonorID #</i></td>
								<%End If%>
								<td align="center"><Select name="txtNewPreservationFluid">
											<Option>
											<Option>HTK
											<Option>UW
									</select></td>
							</tr>
							<%if objRS4.EOF then %>
							<tr>
								<td align="center"><Select name="txtNewVessel2">
											<Option>Iliac artery
											<Option>Iliac vein
											</Select>
											</td>
								
								<td align="center"><input type=text name=txtNewStorageDate2 onBlur="validate_date(this,'Storage Date')" maxlength=10 size=10 ></td>
								<%If len(objRS("KCadaverUNOSID"))>0 then%>
								<td align="center"><input type=text name=txtNewLabel2 maxlength=50 size=10 value='<%=objRS("KCadaverUNOSID")%>' ></td>
								<%Else%>
								<td align="center"><i>UNOS DonorID #</i></td>
								<%End If%>
								<td align="center"><Select name="txtNewPreservationFluid2">
											<Option>
											<Option>HTK
											<Option>UW
									</select></td>
							</tr>
							
							<%Else%>
							<tr>
								<td align="center"><Select name="txtNewVessel">
											<Option>
											<Option>Iliac artery
											<Option>Iliac vein
											</Select>
											</td>
							
								<td align="center"><input type=text name=txtNewStorageDate onBlur="validate_date(this,'Storage Date')" maxlength=10 size=10 ></td>
								<td align="center"><input type=text name=txtNewLabel maxlength=50 size=10 ></td>
								<td align="center"> <Select name="txtNewPreservationFluid">
											<Option>
											<Option>HTK
											<Option>UW
									</select></td>
							</tr>
							<%Do While not objRS4.EOF%>
							<tr>
								<td align="center"><Select name="txtVessel<%=objRS4("VesselID")%>" >
											<Option <% If objRS4("Vessel")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("Vessel")="Iliac vein" Then Response.Write "Selected"%>>Iliac vein
											<Option <% If objRS4("Vessel")="Iliac artery" Then Response.Write "Selected"%>>Iliac artery
											<Option <% If objRS4("Vessel")="Inferior vena cava" Then Response.Write "Selected"%>>Inferior vena cava
											<Option <% If objRS4("Vessel")="Aorta" Then Response.Write "Selected"%>>Aorta
											<Option <% If objRS4("Vessel")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select>
										<input type=text name="txtOtherVessel<%=objRS4("VesselID")%>" maxlength=50 size=20 value="<%=objRS4("OtherVessel")%>"></td>
								
								<td align="center"><input type=text name="txtStorageDate<%=objRS4("VesselID")%>" size=10 onBlur="validate_date(this,'Storage Date')" maxlength=10 value="<%=objRS4("StorageDate")%>"></td>
								<td align="center"><input type=text name="txtLabel<%=objRS4("VesselID")%>" maxlength=50 size=10 value="<%=objRS4("Label")%>"></td>
								<td align="center"><Select name="txtPreservationFluid<%=objRS4("VesselID")%>" >
											<Option <% If objRS4("PreservationFluid")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("PreservationFluid")="HTK" Then Response.Write "Selected"%>>HTK
											<Option <% If objRS4("PreservationFluid")="UW" Then Response.Write "Selected"%>>UW
											</select></td>

							</tr>
							<%objRS4.MoveNext
							Loop%>
							<%end if %>
						</table>
						<%objRS4.Close
						Set objRS4 = Nothing
						End If	
						
						End If%>

				

					<%End IF

' *******************************************************************************************************
' *2nd possibility: Living Kidney
' *******************************************************************************************************

					If objRS("KidneyType")="Living Related" or objRS("KidneyType")="Left Living Related" or objRS("KidneyType")="Right Living Related" or objRS("KidneyType")="Right Living Unrelated" or objRS("KidneyType")="Left Living Unrelated" or objRS("KidneyType")="Living Unrelated" Then%>
					<hr color="#191995">
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr>
								<td><font face="Arial Black">Donor ABO and Recipient ABO Compatibility Checked By:</font>
								<%If Len(objRS("KCheck1"))>0 then%>
								<%=objRS("KCheck1")%>
								<%Else%>
								<input type=text name="txtKCheck1" size=10 value="<%=objRS("KCheck1")%>" ID="Text3"> 
								<%end if%>
								and 
								<%If Len(objRS("KCheck2"))>0 then%>
								<%=objRS("KCheck2")%>
								<%Else%>
								<input type=text name="txtKCheck2" size=10 value="<%=objRS("KCheck2")%>" ID="Text4"> 
								<%end if%>
								on
								<%If Len(objRS("KCheckDate"))>0 then %>
								<%=objRS("KCheckDate")%>
								<%Else%>
								<input type=text name="txtKCheckDate" size=20 value="<%=objRS("KCheckDate")%>" ID="Text13"> 
								<%end If%>
								</td></tr>
							</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="20%"><p><font face="Arial Black">Kidney Donor</font></p></td>
						<%If FullAccess  then%>	
							<td width="16%" bgcolor="#dbdbdb">Name</td>
							<%If Len(objRS("KDonorPatientID"))>0 then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select * from qAllPatients Where PatientID =" & objRS("KDonorPatientID")&" ", oConn, 1, 3%>
							<td width="29%"><%=objRS5("LastName")%>, <%=objRS5("FirstName")%></td>
							<%objRS5.Close
								Set objRS5 = Nothing
								Else%>
							<td width="29%"></td>
							<%End If	%>
						<%End if%>	
							<td width="18%" bgcolor="#dbdbdb"><font color="Purple">UNOS DonorID:</td>
							<%If Len(objRS("KLivingUNOSID"))>0 then%>
							<td width="17%"><input type=text name=txtKLivingUNOSID size=8 value="<%=objRS("KLivingUNOSID")%>"></td>
							<%Else%>
							<td width="17%"><input type=text name=txtKLivingUNOSID size=8 value="<%=objRS("UNOSID")%>"></td>
							<%End If%>					
							</tr>
						<tr></tr>
					
						<tr><td></td>
							<td  bgcolor="#dbdbdb">Height:</td>
							<td ><input type=text name=txtKHeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<%=objRS("KHeight")%>>cm.</td>
							<td bgcolor="#dbdbdb">Weight:</td>
							<td ><input type=text name=txtKWeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<% If Len(objRS("KWeight"))>0 Then Response.Write Round(objRS("KWeight"),1)%>>kg.</td>
						</tr>
						<tr><td ></td>
							<td ></td>
							<td ><input type=text name=txtftKHeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<%=objRS("ftKHeight")%>>ft.</td>
							<td ><input type=text name=txtinKHeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<%=objRS("inKHeight")%>>in.</td>
							<td ><input type=text name=txtlbsKWeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<%=objRS("lbsKWeight")%>>lbs.</td>
							
						</tr>
					
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td width="20%"></td>
							<td width="10%" bgcolor="#dbdbdb">ABO:</td>
							<td width="10%"><Select name=txtKABO >
											<Option <% If objRS("KABO")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KABO")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS("KABO")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("KABO")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("KABO")="AB" Then Response.Write "Selected"%>>AB
											<Option <% If objRS("KABO")="A1" Then Response.Write "Selected"%>>A1
											<Option <% If objRS("KABO")="A2" Then Response.Write "Selected"%>>A2
											<Option <% If objRS("KABO")="A1B" Then Response.Write "Selected"%>>A1B
											<Option <% If objRS("KABO")="A2B" Then Response.Write "Selected"%>>A2B
											</Select></td>
							<td bgcolor="#dbdbdb" width="10%">Rhesus:</td>
							<td width="50%"><input type=radio name=txtKRh value=POS <% If objRS("KRh")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtKRh value=NEG <% If objRS("KRh")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtKRh value=UNK <% If objRS("KRh")="UNK" Then Response.Write "CHECKED"%>>UNK</td>


						</tr>
						

					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="18%"></td>
								<td width="9%"></td>
								<td width="10%">A</td>
								<td width="10%">A</td>
								<td width="10%">B</td>
								<td width="10%">B</td>
								<td width="10%">DR</td>
								<td width="13%">DR</td>
							</tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">HLA:</td>
								<td><Select name=txtKHLAA1 >
											<Option <% If objRS("KHLAA1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KHLAA1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("KHLAA1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("KHLAA1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("KHLAA1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("KHLAA1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("KHLAA1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("KHLAA1")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("KHLAA1")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("KHLAA1")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("KHLAA1")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("KHLAA1")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("KHLAA1")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("KHLAA1")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("KHLAA1")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("KHLAA1")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("KHLAA1")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("KHLAA1")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("KHLAA1")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("KHLAA1")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("KHLAA1")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("KHLAA1")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("KHLAA1")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("KHLAA1")="69" Then Response.Write "Selected"%>>69
											<Option <% If objRS("KHLAA1")="74" Then Response.Write "Selected"%>>74
											<Option <% If objRS("KHLAA1")="80" Then Response.Write "Selected"%>>80
											<Option <% If objRS("KHLAA1")="203" Then Response.Write "Selected"%>>203
											<Option <% If objRS("KHLAA1")="210" Then Response.Write "Selected"%>>210
											<Option <% If objRS("KHLAA1")="2403" Then Response.Write "Selected"%>>2403
											</Select> </td>
								<td><Select name=txtKHLAA2 >
											<Option <% If objRS("KHLAA2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KHLAA2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("KHLAA2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("KHLAA2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("KHLAA2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("KHLAA2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("KHLAA2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("KHLAA2")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("KHLAA2")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("KHLAA2")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("KHLAA2")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("KHLAA2")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("KHLAA2")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("KHLAA2")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("KHLAA2")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("KHLAA2")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("KHLAA2")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("KHLAA2")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("KHLAA2")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("KHLAA2")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("KHLAA2")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("KHLAA2")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("KHLAA2")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("KHLAA2")="69" Then Response.Write "Selected"%>>69
											<Option <% If objRS("KHLAA2")="74" Then Response.Write "Selected"%>>74
											<Option <% If objRS("KHLAA2")="80" Then Response.Write "Selected"%>>80
											<Option <% If objRS("KHLAA2")="203" Then Response.Write "Selected"%>>203
											<Option <% If objRS("KHLAA2")="210" Then Response.Write "Selected"%>>210
											<Option <% If objRS("KHLAA2")="2403" Then Response.Write "Selected"%>>2403
											</Select> </td>
								<td><Select name=txtKHLAB1 >
											<Option <% If objRS("KHLAB1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KHLAB1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("KHLAB1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("KHLAB1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("KHLAB1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("KHLAB1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("KHLAB1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("KHLAB1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("KHLAB1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("KHLAB1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("KHLAB1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("KHLAB1")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("KHLAB1")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("KHLAB1")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("KHLAB1")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("KHLAB1")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("KHLAB1")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("KHLAB1")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("KHLAB1")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("KHLAB1")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("KHLAB1")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("KHLAB1")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("KHLAB1")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("KHLAB1")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("KHLAB1")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("KHLAB1")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("KHLAB1")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("KHLAB1")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("KHLAB1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("KHLAB1")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("KHLAB1")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("KHLAB1")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("KHLAB1")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("KHLAB1")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("KHLAB1")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("KHLAB1")="58" Then Response.Write "Selected"%>>58
											<Option <% If objRS("KHLAB1")="59" Then Response.Write "Selected"%>>59
											<Option <% If objRS("KHLAB1")="60" Then Response.Write "Selected"%>>60
											<Option <% If objRS("KHLAB1")="61" Then Response.Write "Selected"%>>61
											<Option <% If objRS("KHLAB1")="62" Then Response.Write "Selected"%>>62
											<Option <% If objRS("KHLAB1")="63" Then Response.Write "Selected"%>>63
											<Option <% If objRS("KHLAB1")="64" Then Response.Write "Selected"%>>64
											<Option <% If objRS("KHLAB1")="65" Then Response.Write "Selected"%>>65
											<Option <% If objRS("KHLAB1")="67" Then Response.Write "Selected"%>>67
											<Option <% If objRS("KHLAB1")="70" Then Response.Write "Selected"%>>70
											<Option <% If objRS("KHLAB1")="71" Then Response.Write "Selected"%>>71
											<Option <% If objRS("KHLAB1")="72" Then Response.Write "Selected"%>>72
											<Option <% If objRS("KHLAB1")="73" Then Response.Write "Selected"%>>73
											<Option <% If objRS("KHLAB1")="75" Then Response.Write "Selected"%>>75
											<Option <% If objRS("KHLAB1")="76" Then Response.Write "Selected"%>>76
											<Option <% If objRS("KHLAB1")="77" Then Response.Write "Selected"%>>77
											<Option <% If objRS("KHLAB1")="78" Then Response.Write "Selected"%>>78
											<Option <% If objRS("KHLAB1")="81" Then Response.Write "Selected"%>>81
											<Option <% If objRS("KHLAB1")="703" Then Response.Write "Selected"%>>703
											<Option <% If objRS("KHLAB1")="3901" Then Response.Write "Selected"%>>3901
											<Option <% If objRS("KHLAB1")="3902" Then Response.Write "Selected"%>>3902
											<Option <% If objRS("KHLAB1")="4005" Then Response.Write "Selected"%>>4005
											<Option <% If objRS("KHLAB1")="5102" Then Response.Write "Selected"%>>5102
											<Option <% If objRS("KHLAB1")="5103" Then Response.Write "Selected"%>>5103
											<Option <% If objRS("KHLAB1")="8201" Then Response.Write "Selected"%>>8201
											</Select> </td>
								<td><Select name=txtKHLAB2 >
											<Option <% If objRS("KHLAB2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KHLAB2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("KHLAB2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("KHLAB2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("KHLAB2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("KHLAB2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("KHLAB2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("KHLAB2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("KHLAB2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("KHLAB2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("KHLAB2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("KHLAB2")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("KHLAB2")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("KHLAB2")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("KHLAB2")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("KHLAB2")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("KHLAB2")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("KHLAB2")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("KHLAB2")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("KHLAB2")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("KHLAB2")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("KHLAB2")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("KHLAB2")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("KHLAB2")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("KHLAB2")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("KHLAB2")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("KHLAB2")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("KHLAB2")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("KHLAB2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("KHLAB2")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("KHLAB2")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("KHLAB2")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("KHLAB2")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("KHLAB2")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("KHLAB2")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("KHLAB2")="58" Then Response.Write "Selected"%>>58
											<Option <% If objRS("KHLAB2")="59" Then Response.Write "Selected"%>>59
											<Option <% If objRS("KHLAB2")="60" Then Response.Write "Selected"%>>60
											<Option <% If objRS("KHLAB2")="61" Then Response.Write "Selected"%>>61
											<Option <% If objRS("KHLAB2")="62" Then Response.Write "Selected"%>>62
											<Option <% If objRS("KHLAB2")="63" Then Response.Write "Selected"%>>63
											<Option <% If objRS("KHLAB2")="64" Then Response.Write "Selected"%>>64
											<Option <% If objRS("KHLAB2")="65" Then Response.Write "Selected"%>>65
											<Option <% If objRS("KHLAB2")="67" Then Response.Write "Selected"%>>67
											<Option <% If objRS("KHLAB2")="70" Then Response.Write "Selected"%>>70
											<Option <% If objRS("KHLAB2")="71" Then Response.Write "Selected"%>>71
											<Option <% If objRS("KHLAB2")="72" Then Response.Write "Selected"%>>72
											<Option <% If objRS("KHLAB2")="73" Then Response.Write "Selected"%>>73
											<Option <% If objRS("KHLAB2")="75" Then Response.Write "Selected"%>>75
											<Option <% If objRS("KHLAB2")="76" Then Response.Write "Selected"%>>76
											<Option <% If objRS("KHLAB2")="77" Then Response.Write "Selected"%>>77
											<Option <% If objRS("KHLAB2")="78" Then Response.Write "Selected"%>>78
											<Option <% If objRS("KHLAB2")="81" Then Response.Write "Selected"%>>81
											<Option <% If objRS("KHLAB2")="703" Then Response.Write "Selected"%>>703
											<Option <% If objRS("KHLAB2")="3901" Then Response.Write "Selected"%>>3901
											<Option <% If objRS("KHLAB2")="3902" Then Response.Write "Selected"%>>3902
											<Option <% If objRS("KHLAB2")="4005" Then Response.Write "Selected"%>>4005
											<Option <% If objRS("KHLAB2")="5102" Then Response.Write "Selected"%>>5102
											<Option <% If objRS("KHLAB2")="5103" Then Response.Write "Selected"%>>5103
											<Option <% If objRS("KHLAB2")="8201" Then Response.Write "Selected"%>>8201
											</Select> </td>
								</td>
								<td><Select name=txtKHLADR1 >
											<Option <% If objRS("KHLADR1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KHLADR1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("KHLADR1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("KHLADR1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("KHLADR1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("KHLADR1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("KHLADR1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("KHLADR1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("KHLADR1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("KHLADR1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("KHLADR1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("KHLADR1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("KHLADR1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("KHLADR1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("KHLADR1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("KHLADR1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("KHLADR1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("KHLADR1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("KHLADR1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("KHLADR1")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("KHLADR1")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("KHLADR1")="1404" Then Response.Write "Selected"%>>1404
											</Select> </td>
								<td><Select name=txtKHLADR2 >
											<Option <% If objRS("KHLADR2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KHLADR2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("KHLADR2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("KHLADR2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("KHLADR2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("KHLADR2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("KHLADR2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("KHLADR2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("KHLADR2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("KHLADR2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("KHLADR2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("KHLADR2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("KHLADR2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("KHLADR2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("KHLADR2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("KHLADR2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("KHLADR2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("KHLADR2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("KHLADR2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("KHLADR2")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("KHLADR2")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("KHLADR2")="1404" Then Response.Write "Selected"%>>1404
											</Select>
								</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Bloodworks NW Acct#:</td>
								<td colspan="3"><input type=text name="txtKDonorPSBCAccount" maxlength=50 size=10 value="<%=objRS("KDonorPSBCAccount")%>"></td>

							</tr>
							
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">CMV:</td>
								<td colspan="3"><input type=radio name=txtKCMV value=POS <% If objRS("KCMV")="POS" or objRS("KCMV")="Positive" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtKCMV value=NEG <% If objRS("KCMV")="NEG" or objRS("KCMV")="Negative" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtKCMV value=UNK <% If objRS("KCMV")="UNK" or objRS("KCMV")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>

								<td colspan="3" bgcolor="#dbdbdb">EBV:</td>
								<td colspan="3"><input type=radio name=txtKEBV value=POS <% If objRS("KEBV")="POS" or objRS("KEBV")="Positive" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtKEBV value=NEG <% If objRS("KEBV")="NEG" or objRS("KEBV")="Negative"  Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtKEBV value=UNK <% If objRS("KEBV")="UNK" or objRS("KEBV")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>

							<tr></tr>
							<tr><td></td>

								<td colspan="3" bgcolor="#dbdbdb">Hep C:</td>
								<td colspan="3"><input type=radio name=txtKHCV value=POS <% If objRS("KHCV")="POS" or objRS("KHCV")="Positive" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtKHCV value=NEG <% If objRS("KHCV")="NEG" or objRS("KHCV")="Negative" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtKHCV value=UNK <% If objRS("KHCV")="UNK" or objRS("KHCV")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>

								<td colspan="3" bgcolor="#dbdbdb">Hep C NAT:</td>
								<td colspan="3"><input type=radio name=txtKHCVNAT value=POS <% If objRS("KHCVNAT")="POS" or objRS("KHCVNAT")="Positive" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtKHCVNAT value=NEG <% If objRS("KHCVNAT")="NEG" or objRS("KHCVNAT")="Negative" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtKHCVNAT value=UNK <% If objRS("KHCVNAT")="UNK" or objRS("KHCVNAT")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Hep B core antibody:</td>
								<td colspan="3"><input type=radio name=txtKHBcAbV value=POS <% If objRS("KHBcAbV")="POS" or objRS("KHBcAbV")="Positive" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtKHBcAbV value=NEG <% If objRS("KHBcAbV")="NEG" or objRS("KHBcAbV")="Negative" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtKHBcAbV value=UNK <% If objRS("KHBcAbV")="UNK" or objRS("KHBcAbV")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Hep B surface antigen:</td>
								<td colspan="3"><input type=radio name=txtKHBsAgV value=POS <% If objRS("KHBsAgV")="POS" or objRS("KHBsAgV")="Positive" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtKHBsAgV value=NEG <% If objRS("KHBsAgV")="NEG" or objRS("KHBsAgV")="Negative" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtKHBsAgV value=UNK <% If objRS("KHBsAgV")="UNK" or objRS("KHBsAgV")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Hep B surface antibody:</td>
								<td colspan="3"><input type=radio name=txtKHBsAbV value=POS <% If objRS("KHBsAbV")="POS" or objRS("KHBsAbV")="Positive" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtKHBsAbV value=NEG <% If objRS("KHBsAbV")="NEG" or objRS("KHBsAbV")="Negative" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtKHBsAbV value=UNK <% If objRS("KHBsAbV")="UNK" or objRS("KHBsAbV")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">HIV:</td>
								<td colspan="3"><input type=radio name=txtKHIV value=POS <% If objRS("KHIV")="POS" or objRS("KHIV")="Positive" Then Response.Write "CHECKED"%> ID="Radio29">POS
										<input type=radio name=txtKHIV value=NEG <% If objRS("KHIV")="NEG" or objRS("KHIV")="Negative" Then Response.Write "CHECKED"%> ID="Radio30">NEG
										<input type=radio name=txtKHIV value=UNK <% If objRS("KHIV")="UNK" or objRS("KHIV")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%> ID="Radio31">UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">RPR:</td>
								<td colspan="3"><input type=radio name=txtKRPR value=POS <% If objRS("KRPR")="POS" or objRS("KRPR")="Positive" Then Response.Write "CHECKED"%> ID="Radio32">POS
										<input type=radio name=txtKRPR value=NEG <% If objRS("KRPR")="NEG" or objRS("KRPR")="Negative" Then Response.Write "CHECKED"%> ID="Radio33">NEG
										<input type=radio name=txtKRPR value=UNK <% If objRS("KRPR")="UNK" or objRS("KRPR")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%> ID="Radio34">UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">High Risk Donor for other Viral Disease<font color="Red">*</font>:</td>
								<td colspan="3"><input type=radio name=txtKHighRiskDonorViral value=Yes <% If objRS("KHighRiskDonorViral")="Yes" Then Response.Write "CHECKED"%> ID="Radio5">Yes
										<input type=radio name=txtKHighRiskDonorViral value=No <% If objRS("KHighRiskDonorViral")="No" Then Response.Write "CHECKED"%> ID="Radio6">No
										</td>

							</tr>
							<tr></tr>
							<tr valign=top><td></td>
								<td colspan="3" bgcolor="#dbdbdb" nowrap>Additional Donor Testing:</td>
								<td colspan="3"><textarea rows=3 cols=40 maxlength=4000 name=txtKDonorTest><%=objRS("KDonorTest")%></textarea></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">

							<tr><td width="10%"></td>
								<td><font face="Arial Black">Renal Artery Anatomy</font></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="16%"></td>
								<td bgcolor="#dbdbdb" width="20%">Number of arteries:</td>
								<td width="5%"><input type=text name=txtArteryAnatomy size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=7 value=<%=objRS("ArteryAnatomy")%>></td>
								<td bgcolor="#dbdbdb" width="35%">On Carrel Patch?</td>
								<td width="25%"><input type=radio name=txtOnCarrelPatch value=Yes <% If objRS("OnCarrelPatch")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtOnCarrelPatch value=No <% If objRS("OnCarrelPatch")="No" Then Response.Write "CHECKED"%>>No</td>
							</tr>
							<tr></tr>
							<tr><td colspan="3"></td>
								<td  bgcolor="#dbdbdb">If No, how arteries reconstructed?</td>
								<td ><Select name=txtArteryReconstruct >
											<Option <% If objRS("ArteryReconstruct")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ArteryReconstruct")="Kept separate" Then Response.Write "Selected"%>>Kept separate
											<Option <% If objRS("ArteryReconstruct")="Combined into one" Then Response.Write "Selected"%>>Combined into one
											<Option <% If objRS("ArteryReconstruct")="Other" Then Response.Write "Selected"%>>Other
											<Option <% If objRS("ArteryReconstruct")="N/A" Then Response.Write "Selected"%>>N/A
											</Select></td>
							</tr>

							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="10%"></td>
								<td><font face="Arial Black">Renal Vein Anatomy</font></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr></tr>
							<tr><td width="16%"></td>
								<td bgcolor="#dbdbdb" width="20%">Number of veins:</td>
								<td width="5%"><input type=text name=txtVeinAnatomy size=5 value=<%=objRS("VeinAnatomy")%>></td>
								<td width="35%" bgcolor="#dbdbdb">If > 1, how veins reconstructed?</td>
								<td width="25%"><Select name=txtVeinReconstruct >
											<Option <% If objRS("VeinReconstruct")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("VeinReconstruct")="All ligated but one" Then Response.Write "Selected"%>>All ligated but one
											<Option <% If objRS("VeinReconstruct")="Combined into one" Then Response.Write "Selected"%>>Combined into one
											<Option <% If objRS("VeinReconstruct")="Other" Then Response.Write "Selected"%>>Other
											<Option <% If objRS("VeinReconstruct")="N/A" Then Response.Write "Selected"%>>N/A
											</Select></td>
							</tr>

							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="10%"></td>
								<td><font face="Arial Black">Ureter</font></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr></tr>
							<tr><td width="16%"></td>
								<td bgcolor="#dbdbdb" width="20%">Number of ureters:</td>
								<td width="5%"><input type=text name=txtUreter size=5 value=<%=objRS("Ureter")%>></td>
								<td width="35%" bgcolor="#dbdbdb">If > 1, how ureters reconstructed?</td>
								<td width="25%"><Select name=txtUreterReconstruct >
											<Option <% If objRS("UreterReconstruct")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("UreterReconstruct")="Kept separate" Then Response.Write "Selected"%>>Kept separate
											<Option <% If objRS("UreterReconstruct")="Combined into one" Then Response.Write "Selected"%>>Combined into one
											<Option <% If objRS("UreterReconstruct")="Other" Then Response.Write "Selected"%>>Other
											<Option <% If objRS("UreterReconstruct")="N/A" Then Response.Write "Selected"%>>N/A
											</Select></td>
							</tr>

							</table>
				

					<%End IF

' *******************************************************************************************************
' *3rd possibility: Cadaveric Kidney and Cadaveric Pancreas
' *******************************************************************************************************

					If (objRS("KidneyType")="Cadaveric" or objRS("KidneyType")="Left Cadaveric" or objRS("KidneyType")="Right Cadaveric" or objRS("KidneyType")="Right&Left Cadaveric") AND objRS("PancreasType")="Cadaveric" Then	%>
						<hr color="#191995">

						
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr>
							<td width="20%"><p><font face="Arial Black">Pancreas Donor</font></p></td>
							<td width="80%"></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">

							<tr><td width="10%"></td>
								<td><font face="Arial Black">Arterial Anatomy</font></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="16%"></td>
								<td bgcolor="#dbdbdb" width="20%">Splenic artery</td>
								<td width="20%"><input type=radio name=txtSplenicArtery value=Yes <% If objRS("SplenicArtery")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtSplenicArtery value=No <% If objRS("SplenicArtery")="No" Then Response.Write "CHECKED"%>>No</td>
								<td bgcolor="#dbdbdb" width="24%">SMA</td>
								<td width="20%"><input type=radio name=txtGDA value=Yes <% If objRS("GDA")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtGDA value=No <% If objRS("GDA")="No" Then Response.Write "CHECKED"%>>No</td>
							</tr>
							<tr></tr>
							<tr><td colspan="2"></td>
								<td colspan="2" bgcolor="#dbdbdb">If No, how arteries reconstructed?</td>
								<td ><Select name=txtGDAReconstruct >
											<Option <% If objRS("GDAReconstruct")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("GDAReconstruct")="On common carrel patch" Then Response.Write "Selected"%>>On common carrel patch
											<Option <% If objRS("GDAReconstruct")="With y extension" Then Response.Write "Selected"%>>With y extension
											<Option <% If objRS("GDAReconstruct")="Other" Then Response.Write "Selected"%>>Other
											<Option <% If objRS("GDAReconstruct")="N/A" Then Response.Write "Selected"%>>N/A
											</Select></td>
							</tr>
							<tr></tr>
							<tr><td ></td>
								<td bgcolor="#dbdbdb" >Portal vein</td>
								<td><input type=radio name=txtPortalVein value=Yes <% If objRS("PortalVein")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtPortalVein value=No <% If objRS("PortalVein")="No" Then Response.Write "CHECKED"%>>No</td>
								<td bgcolor="#dbdbdb">Extension required?</td>
								<td ><input type=radio name=txtVeinExtension value=Yes <% If objRS("VeinExtension")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtVeinExtension value=No <% If objRS("VeinExtension")="No" Then Response.Write "CHECKED"%>>No</td>

							</tr>
							<tr></tr>
							<tr><td ></td>
								<td bgcolor="#dbdbdb" >Other vein</td>
								<td colspan="3"><input type=text name="txtOtherVein" maxlength=50 size=20 value="<%=objRS("OtherVein")%>"></td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb" >Ductal Drainage</td>
								<td ><Select name=txtDuctDrainage >
											<Option <% If objRS("DuctDrainage")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DuctDrainage")="Duodenum" Then Response.Write "Selected"%>>Duodenum
											<Option <% If objRS("DuctDrainage")="Pancreatic duct" Then Response.Write "Selected"%>>Pancreatic duct
											</Select></td>
								<td bgcolor="#dbdbdb" >Other Ductal Drainage Specify:</td>
								<td ><input type=text name="txtOtherDuctDrainage" size=20 maxlength=50 value="<%=objRS("OtherDuctDrainage")%>"></td>

							</tr>
							</table>
					
                    <hr color="#191995">
				<font face="Arial Black">Donor Vessel Used From Same Donor</font><font color="Red">*</font>
				
					<input type=radio name=txtPDonorVesselUsed value="No" <% If objRS("PDonorVesselUsed")="No" Then Response.Write "CHECKED"%>> No
					<input type=radio name=txtPDonorVesselUsed value="Yes" <% If objRS("PDonorVesselUsed")="Yes" Then Response.Write "CHECKED"%>> Yes
					<br /><br /><i>Discard remaining vessels if box has been opened.</i>
				
					<hr color="#191995">
				<font face="Arial Black">Donor Vessel Stored</font>
				<% If objRS("ConsentStoreVessel")="Yes" and objRS("PHIV")="POS" Then %>
				<br /><font color=red>VESSELS CANNOT BE STORED FOR HIV POS DONOR</font>
				<%end If %>
				<% If objRS("ConsentStoreVessel")="Yes" and objRS("PHCV")="POS" Then %>
				<br /><font color=red>VESSELS CANNOT BE STORED FOR HCV POS DONOR</font>
				<%end If %>
				<% If objRS("ConsentStoreVessel")="Yes" and objRS("PHBsAgV")="POS" Then %>
				<br /><font color=red>VESSELS CANNOT BE STORED FOR HBVAntigen POS DONOR</font>
				<%end If %>
					<br>Consent obtained by procuring OPO <input type=text name=txtVesselOPO size=12 value="<%=objRS("VesselOPO")%>" > to store vessels?<font color="Red">*</font>
					<input type=radio name=txPConsentStoreVessel value="No" <% If objRS("ConsentStoreVessel")="No" Then Response.Write "CHECKED"%>> No
					<input type=radio name=txtPConsentStoreVessel value="Yes" <% If objRS("ConsentStoreVessel")="Yes" Then Response.Write "CHECKED"%>> Yes (Enter below)
					<input type="hidden" name="txtConsentStoreVesselPrevious" value="<%=objRS("ConsentStoreVessel")%>" >
					<br>
					Consent info entered by: <%=objRS("ConsentStoreVesselCheck")%>
					<br>
					<% If objRS("ConsentStoreVessel")="Yes" and objRS("PHIV")<>"POS" and objRS("PHCV")<>"POS" and objRS("PHBsAgV")<>"POS" Then %>
					
					<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from VesselStorage Where OrganDonatedTxID="&Request.QueryString ("Tx")&"  ", oConn, 1, 3
							%>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td bgcolor="#dbdbdb" width="30%" align="center">Vessel <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="20%" align="center">X-Clamped Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="10%" align="center">Label#</td>
								<td bgcolor="#dbdbdb" width="30%" align="center">Preservation Fluid</td>
							</tr>
							
					<%if objRS4.EOF then %>		
							<tr>
								<td align="center"><Select name="txtNewVessel">
											<Option>Iliac vein
											<Option>Iliac artery
											
											</Select>
										</td>
							
								<td align="center"><input type=text name=txtNewStorageDate onBlur="validate_date(this,'Storage Date')" maxlength=10 size=10 ></td>
								<%If len(objRS("KCadaverUNOSID"))>0 then%>
								<td align="center"><input type=text name=txtNewLabel maxlength=50 size=10 value='<%=objRS("KCadaverUNOSID")%>' ></td>
								<%Else%>
								<td align="center"><i>UNOS DonorID #</i></td>
								<%End If%>
								<td align="center"><Select name="txtNewPreservationFluid">
											<Option>
											<Option>HTK
											<Option>UW
									</select></td>
							</tr>
							<tr>
								<td align="center"><Select name="txtNewVessel2">
											<Option>Iliac artery
											<Option>Iliac vein
											</Select>
										</td>
							
								<td align="center"><input type=text name=txtNewStorageDate2 onBlur="validate_date(this,'Storage Date')" maxlength=10 size=10 ></td>
								<%If len(objRS("KCadaverUNOSID"))>0 then%>
								<td align="center"><input type=text name=txtNewLabel2 maxlength=50 size=10 value='<%=objRS("KCadaverUNOSID")%>' ></td>
								<%Else%>
								<td align="center"><i>UNOS DonorID #</i></td>
								<%End If%>
								<td align="center"><Select name="txtNewPreservationFluid2">
											<Option>
											<Option>HTK
											<Option>UW
									</select></td>
							</tr>
							
							<%Else%>
							<tr>
								<td align="center"><Select name="txtNewVessel">
											<Option>
											<Option>Iliac artery
											<Option>Iliac vein
											</Select>
											</td>
							
								<td align="center"><input type=text name=txtNewStorageDate onBlur="validate_date(this,'Storage Date')" maxlength=10 size=10 ></td>
								<td align="center"><input type=text name=txtNewLabel maxlength=50 size=10 ></td>
								<td align="center"> <Select name="txtNewPreservationFluid">
											<Option>
											<Option>HTK
											<Option>UW
									</select></td>
							</tr>
							<%Do While not objRS4.EOF%>
							<tr>
								<td align="center"><Select name="txtVessel<%=objRS4("VesselID")%>" >
											<Option <% If objRS4("Vessel")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("Vessel")="Iliac vein" Then Response.Write "Selected"%>>Iliac vein
											<Option <% If objRS4("Vessel")="Iliac artery" Then Response.Write "Selected"%>>Iliac artery
											<Option <% If objRS4("Vessel")="Inferior vena cava" Then Response.Write "Selected"%>>Inferior vena cava
											<Option <% If objRS4("Vessel")="Aorta" Then Response.Write "Selected"%>>Aorta
											<Option <% If objRS4("Vessel")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select>
										<input type=text name="txtOtherVessel<%=objRS4("VesselID")%>" maxlength=50 size=20 value="<%=objRS4("OtherVessel")%>"></td>
							
								<td align="center"><input type=text name="txtStorageDate<%=objRS4("VesselID")%>" size=10 onBlur="validate_date(this,'Storage Date')" maxlength=10 value="<%=objRS4("StorageDate")%>"></td>
								<td align="center"><input type=text name="txtLabel<%=objRS4("VesselID")%>" maxlength=50 size=10 value="<%=objRS4("Label")%>"></td>
								<td align="center"><Select name="txtPreservationFluid<%=objRS4("VesselID")%>" >
											<Option <% If objRS4("PreservationFluid")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("PreservationFluid")="HTK" Then Response.Write "Selected"%>>HTK
											<Option <% If objRS4("PreservationFluid")="UW" Then Response.Write "Selected"%>>UW
											</select></td>

							</tr>
							<%objRS4.MoveNext
							Loop%>
							<%end if %>
						</table>
						<%objRS4.Close
						Set objRS4 = Nothing
						End If
							%>

				

					<%

' *******************************************************************************************************
' *4th and 5th possibility: No Kidney and Cadaveric Pancreas.  Living Kidney and Cadaveric Pancreas
' *******************************************************************************************************


					ElseIf (objRS("PancreasType")="Cadaveric") or ((objRS("KidneyType")="Living Related" or objRS("KidneyType")="Left Living Related" or objRS("KidneyType")="Right Living Related" or objRS("KidneyType")="Living Unrelated" or objRS("KidneyType")="Left Living Unrelated" or objRS("KidneyType")="Right Living Unrelated") and objRS("PancreasType")="Cadaveric")  Then	%>
						<hr color="#191995">
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr>
								<td><font face="Arial Black">Donor ABO and Recipient ABO Compatibility Checked By:</font>
								<%If Len(objRS("PCheck1"))>0 then%>
								<%=objRS("PCheck1")%>
								<%Else%>
								<input type=text name="txtPCheck1" size=10 value="<%=objRS("PCheck1")%>" ID="Text5"> 
								<%end if%>
								and 
								<%If Len(objRS("PCheck2"))>0 then%>
								<%=objRS("PCheck2")%>
								<%Else%>
								<input type=text name="txtPCheck2" size=10 value="<%=objRS("PCheck2")%>" ID="Text6"> 
								<%end if%>
								on
								<%If Len(objRS("PCheckDate"))>0 then %>
								<%=objRS("PCheckDate")%>
								<%Else%>
								<input type=text name="txtPCheckDate" size=20 value="<%=objRS("PCheckDate")%>" ID="Text14"> 
								<%end If%>
								</td></tr>
							</table>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="20%"><p><font face="Arial Black">Pancreas Donor</font></p></td>

							<td width="18%" bgcolor="#dbdbdb"><font color="Purple">UNOS donor ID#<input type=text name="txtPCadaverUNOSID" maxlength=50 size=13 value="<%=objRS("PCadaverUNOSID")%>"></td>
							<%If FullAccess  then%>
							<td width="17%" bgcolor="#dbdbdb">Match ID#<input type=text name="txtPMatchID" maxlength=50 size=13 value="<%=objRS("PMatchID")%>"></td>
							<td width="16%" bgcolor="#dbdbdb">Race:</td>
							<td width="29%"><Select name=txtPRace >
											<Option <% If objRS("PRace")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PRace")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("PRace")="AK N" Then Response.Write "Selected"%>>AK N
											<Option <% If objRS("PRace")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("PRace")="H" Then Response.Write "Selected"%>>H
											<Option <% If objRS("PRace")="NA" Then Response.Write "Selected"%>>NA
											<Option <% If objRS("PRace")="PI" Then Response.Write "Selected"%>>PI
											<Option <% If objRS("PRace")="W" Then Response.Write "Selected"%>>W
											</Select></td>
					</tr>
					<tr></tr>
						<tr>
							<td ></td>

							<td bgcolor="#dbdbdb">Distance</td>
							<td><Select name=txtPDistance >
											<Option <% If objRS("PDistance")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PDistance")="Local OPO (Puget Sound)" Then Response.Write "Selected"%>>Local OPO (Puget Sound)
											<Option <% If objRS("PDistance")="Local OPO (Rest of WA/Idaho)" Then Response.Write "Selected"%>>Local OPO (Rest of WA/Idaho)
											<Option <% If objRS("PDistance")="Local OPO (Montana)" Then Response.Write "Selected"%>>Local OPO (Montana)
											<Option <% If objRS("PDistance")="Local OPO (Alaska)" Then Response.Write "Selected"%>>Local OPO (Alaska)
											<Option <% If objRS("PDistance")="Regional (Oregon)" Then Response.Write "Selected"%>>Regional (Oregon)
											<Option <% If objRS("PDistance")="Regional (Hawaii)" Then Response.Write "Selected"%>>Regional (Hawaii)
											<Option <% If objRS("PDistance")="National (all other)" Then Response.Write "Selected"%>>National (all other)
											</Select></td>
							<td ></td>
							<td ></td>
                      
						</tr>
					</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td width="20%"></td>
							<td width="8%" bgcolor="#dbdbdb">Height:</td>
							<td width="12%"><input type=text name=txtPHeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<%=objRS("PHeight")%>>cm.</td>
							<td width="8%" bgcolor="#dbdbdb">Weight:</td>
							<td width="11%"><input type=text name=txtPWeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<% If Len(objRS("PWeight"))>0 Then Response.Write Round(objRS("PWeight"),1)%>>kg.</td>
							<td width="8%"bgcolor="#dbdbdb">Age:</td>
							<td width="13%"><input type=text name=txtPAge onBlur="checkNumeric(this,0,100,'','','');" maxlength=3 size=3 value=<%=objRS("PAge")%>> years</td>
							<td width="8%"bgcolor="#dbdbdb">Gender:</td>
							<td width="14%"><Select name=txtPGender >
											<Option <% If objRS("PGender")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PGender")="Male" Then Response.Write "Selected"%>>Male
											<Option <% If objRS("PGender")="Female" Then Response.Write "Selected"%>>Female
											</Select></td>
					 <%end if %>
						</tr>
						<TR></tr>
						</TABLE>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td width="20%"></td>
							<td width="10%" bgcolor="#dbdbdb">ABO:</td>
							<td width="10%"><Select name=txtPABO >
											<Option <% If objRS("PABO")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PABO")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS("PABO")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("PABO")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("PABO")="AB" Then Response.Write "Selected"%>>AB
											<Option <% If objRS("PABO")="A1" Then Response.Write "Selected"%>>A1
											<Option <% If objRS("PABO")="A2" Then Response.Write "Selected"%>>A2
											<Option <% If objRS("PABO")="A1B" Then Response.Write "Selected"%>>A1B
											<Option <% If objRS("PABO")="A2B" Then Response.Write "Selected"%>>A2B
											</Select></td>
							<td bgcolor="#dbdbdb" width="10%">Rhesus:</td>
							<td width="50%"><input type=radio name=txtPRh value=POS <% If objRS("PRh")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtPRh value=NEG <% If objRS("PRh")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtPRh value=UNK <% If objRS("PRh")="UNK" Then Response.Write "CHECKED"%>>UNK</td>


						</tr>
						

					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="18%"></td>
								<td width="9%"></td>
								<td width="10%">A</td>
								<td width="10%">A</td>
								<td width="10%">B</td>
								<td width="10%">B</td>
								<td width="10%">DR</td>
								<td width="13%">DR</td>
							</tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">HLA:</td>
								<td><Select name=txtPHLAA1 >
											<Option <% If objRS("PHLAA1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PHLAA1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("PHLAA1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("PHLAA1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("PHLAA1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("PHLAA1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("PHLAA1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("PHLAA1")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("PHLAA1")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("PHLAA1")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("PHLAA1")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("PHLAA1")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("PHLAA1")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("PHLAA1")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("PHLAA1")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("PHLAA1")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("PHLAA1")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("PHLAA1")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("PHLAA1")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("PHLAA1")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("PHLAA1")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("PHLAA1")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("PHLAA1")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("PHLAA1")="69" Then Response.Write "Selected"%>>69
											<Option <% If objRS("PHLAA1")="74" Then Response.Write "Selected"%>>74
											<Option <% If objRS("PHLAA1")="80" Then Response.Write "Selected"%>>80
											<Option <% If objRS("PHLAA1")="203" Then Response.Write "Selected"%>>203
											<Option <% If objRS("PHLAA1")="210" Then Response.Write "Selected"%>>210
											<Option <% If objRS("PHLAA1")="2403" Then Response.Write "Selected"%>>2403
											</Select> </td>
								<td><Select name=txtPHLAA2 >
											<Option <% If objRS("PHLAA2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PHLAA2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("PHLAA2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("PHLAA2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("PHLAA2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("PHLAA2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("PHLAA2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("PHLAA2")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("PHLAA2")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("PHLAA2")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("PHLAA2")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("PHLAA2")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("PHLAA2")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("PHLAA2")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("PHLAA2")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("PHLAA2")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("PHLAA2")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("PHLAA2")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("PHLAA2")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("PHLAA2")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("PHLAA2")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("PHLAA2")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("PHLAA2")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("PHLAA2")="69" Then Response.Write "Selected"%>>69
											<Option <% If objRS("PHLAA2")="74" Then Response.Write "Selected"%>>74
											<Option <% If objRS("PHLAA2")="80" Then Response.Write "Selected"%>>80
											<Option <% If objRS("PHLAA2")="203" Then Response.Write "Selected"%>>203
											<Option <% If objRS("PHLAA2")="210" Then Response.Write "Selected"%>>210
											<Option <% If objRS("PHLAA2")="2403" Then Response.Write "Selected"%>>2403
											</Select> </td>
								<td><Select name=txtPHLAB1 >
											<Option <% If objRS("PHLAB1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PHLAB1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("PHLAB1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("PHLAB1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("PHLAB1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("PHLAB1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("PHLAB1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("PHLAB1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("PHLAB1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("PHLAB1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("PHLAB1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("PHLAB1")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("PHLAB1")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("PHLAB1")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("PHLAB1")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("PHLAB1")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("PHLAB1")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("PHLAB1")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("PHLAB1")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("PHLAB1")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("PHLAB1")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("PHLAB1")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("PHLAB1")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("PHLAB1")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("PHLAB1")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("PHLAB1")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("PHLAB1")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("PHLAB1")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("PHLAB1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("PHLAB1")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("PHLAB1")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("PHLAB1")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("PHLAB1")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("PHLAB1")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("PHLAB1")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("PHLAB1")="58" Then Response.Write "Selected"%>>58
											<Option <% If objRS("PHLAB1")="59" Then Response.Write "Selected"%>>59
											<Option <% If objRS("PHLAB1")="60" Then Response.Write "Selected"%>>60
											<Option <% If objRS("PHLAB1")="61" Then Response.Write "Selected"%>>61
											<Option <% If objRS("PHLAB1")="62" Then Response.Write "Selected"%>>62
											<Option <% If objRS("PHLAB1")="63" Then Response.Write "Selected"%>>63
											<Option <% If objRS("PHLAB1")="64" Then Response.Write "Selected"%>>64
											<Option <% If objRS("PHLAB1")="65" Then Response.Write "Selected"%>>65
											<Option <% If objRS("PHLAB1")="67" Then Response.Write "Selected"%>>67
											<Option <% If objRS("PHLAB1")="70" Then Response.Write "Selected"%>>70
											<Option <% If objRS("PHLAB1")="71" Then Response.Write "Selected"%>>71
											<Option <% If objRS("PHLAB1")="72" Then Response.Write "Selected"%>>72
											<Option <% If objRS("PHLAB1")="73" Then Response.Write "Selected"%>>73
											<Option <% If objRS("PHLAB1")="75" Then Response.Write "Selected"%>>75
											<Option <% If objRS("PHLAB1")="76" Then Response.Write "Selected"%>>76
											<Option <% If objRS("PHLAB1")="77" Then Response.Write "Selected"%>>77
											<Option <% If objRS("PHLAB1")="78" Then Response.Write "Selected"%>>78
											<Option <% If objRS("PHLAB1")="81" Then Response.Write "Selected"%>>81
											<Option <% If objRS("PHLAB1")="703" Then Response.Write "Selected"%>>703
											<Option <% If objRS("PHLAB1")="3901" Then Response.Write "Selected"%>>3901
											<Option <% If objRS("PHLAB1")="3902" Then Response.Write "Selected"%>>3902
											<Option <% If objRS("PHLAB1")="4005" Then Response.Write "Selected"%>>4005
											<Option <% If objRS("PHLAB1")="5102" Then Response.Write "Selected"%>>5102
											<Option <% If objRS("PHLAB1")="5103" Then Response.Write "Selected"%>>5103
											<Option <% If objRS("PHLAB1")="8201" Then Response.Write "Selected"%>>8201
											</Select> </td>
								<td><Select name=txtPHLAB2 >
											<Option <% If objRS("PHLAB2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PHLAB2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("PHLAB2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("PHLAB2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("PHLAB2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("PHLAB2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("PHLAB2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("PHLAB2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("PHLAB2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("PHLAB2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("PHLAB2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("PHLAB2")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("PHLAB2")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("PHLAB2")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("PHLAB2")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("PHLAB2")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("PHLAB2")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("PHLAB2")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("PHLAB2")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("PHLAB2")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("PHLAB2")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("PHLAB2")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("PHLAB2")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("PHLAB2")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("PHLAB2")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("PHLAB2")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("PHLAB2")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("PHLAB2")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("PHLAB2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("PHLAB2")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("PHLAB2")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("PHLAB2")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("PHLAB2")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("PHLAB2")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("PHLAB2")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("PHLAB2")="58" Then Response.Write "Selected"%>>58
											<Option <% If objRS("PHLAB2")="59" Then Response.Write "Selected"%>>59
											<Option <% If objRS("PHLAB2")="60" Then Response.Write "Selected"%>>60
											<Option <% If objRS("PHLAB2")="61" Then Response.Write "Selected"%>>61
											<Option <% If objRS("PHLAB2")="62" Then Response.Write "Selected"%>>62
											<Option <% If objRS("PHLAB2")="63" Then Response.Write "Selected"%>>63
											<Option <% If objRS("PHLAB2")="64" Then Response.Write "Selected"%>>64
											<Option <% If objRS("PHLAB2")="65" Then Response.Write "Selected"%>>65
											<Option <% If objRS("PHLAB2")="67" Then Response.Write "Selected"%>>67
											<Option <% If objRS("PHLAB2")="70" Then Response.Write "Selected"%>>70
											<Option <% If objRS("PHLAB2")="71" Then Response.Write "Selected"%>>71
											<Option <% If objRS("PHLAB2")="72" Then Response.Write "Selected"%>>72
											<Option <% If objRS("PHLAB2")="73" Then Response.Write "Selected"%>>73
											<Option <% If objRS("PHLAB2")="75" Then Response.Write "Selected"%>>75
											<Option <% If objRS("PHLAB2")="76" Then Response.Write "Selected"%>>76
											<Option <% If objRS("PHLAB2")="77" Then Response.Write "Selected"%>>77
											<Option <% If objRS("PHLAB2")="78" Then Response.Write "Selected"%>>78
											<Option <% If objRS("PHLAB2")="81" Then Response.Write "Selected"%>>81
											<Option <% If objRS("PHLAB2")="703" Then Response.Write "Selected"%>>703
											<Option <% If objRS("PHLAB2")="3901" Then Response.Write "Selected"%>>3901
											<Option <% If objRS("PHLAB2")="3902" Then Response.Write "Selected"%>>3902
											<Option <% If objRS("PHLAB2")="4005" Then Response.Write "Selected"%>>4005
											<Option <% If objRS("PHLAB2")="5102" Then Response.Write "Selected"%>>5102
											<Option <% If objRS("PHLAB2")="5103" Then Response.Write "Selected"%>>5103
											<Option <% If objRS("PHLAB2")="8201" Then Response.Write "Selected"%>>8201
											</Select> </td>
								</td>
								<td><Select name=txtPHLADR1 >
											<Option <% If objRS("PHLADR1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PHLADR1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("PHLADR1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("PHLADR1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("PHLADR1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("PHLADR1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("PHLADR1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("PHLADR1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("PHLADR1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("PHLADR1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("PHLADR1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("PHLADR1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("PHLADR1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("PHLADR1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("PHLADR1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("PHLADR1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("PHLADR1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("PHLADR1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("PHLADR1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("PHLADR1")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("PHLADR1")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("PHLADR1")="1404" Then Response.Write "Selected"%>>1404
											</Select> </td>
								<td><Select name=txtPHLADR2 >
											<Option <% If objRS("PHLADR2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PHLADR2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("PHLADR2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("PHLADR2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("PHLADR2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("PHLADR2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("PHLADR2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("PHLADR2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("PHLADR2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("PHLADR2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("PHLADR2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("PHLADR2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("PHLADR2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("PHLADR2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("PHLADR2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("PHLADR2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("PHLADR2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("PHLADR2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("PHLADR2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("PHLADR2")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("PHLADR2")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("PHLADR2")="1404" Then Response.Write "Selected"%>>1404
											</Select>
								</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">CMV:</td>
								<td colspan="3"><input type=radio name=txtPCMV value=POS <% If objRS("PCMV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtPCMV value=NEG <% If objRS("PCMV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtPCMV value=UNK <% If objRS("PCMV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>

								<td colspan="3" bgcolor="#dbdbdb">EBV:</td>
								<td colspan="3"><input type=radio name=txtPEBV value=POS <% If objRS("PEBV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtPEBV value=NEG <% If objRS("PEBV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtPEBV value=UNK <% If objRS("PEBV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>

								<td colspan="3" bgcolor="#dbdbdb">Hep C:</td>
								<td colspan="3"><input type=radio name=txtPHCV value=POS <% If objRS("PHCV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtPHCV value=NEG <% If objRS("PHCV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtPHCV value=UNK <% If objRS("PHCV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>

								<td colspan="3" bgcolor="#dbdbdb">Hep C NAT:</td>
								<td colspan="3"><input type=radio name=txtPHCVNAT value=POS <% If objRS("PHCVNAT")="POS" or objRS("PHCVNAT")="Positive" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtPHCVNAT value=NEG <% If objRS("PHCVNAT")="NEG" or objRS("PHCVNAT")="Negative" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtPHCVNAT value=UNK <% If objRS("PHCVNAT")="UNK" or objRS("PHCVNAT")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>

							<tr></tr>

							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Hep B core antibody:</td>
								<td colspan="3"><input type=radio name=txtPHBcAbV value=POS <% If objRS("PHBcAbV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtPHBcAbV value=NEG <% If objRS("PHBcAbV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtPHBcAbV value=UNK <% If objRS("PHBcAbV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Hep B surface antigen:</td>
								<td colspan="3"><input type=radio name=txtPHBsAgV value=POS <% If objRS("PHBsAgV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtPHBsAgV value=NEG <% If objRS("PHBsAgV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtPHBsAgV value=UNK <% If objRS("PHBsAgV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Hep B surface antibody:</td>
								<td colspan="3"><input type=radio name=txtPHBsAbV value=POS <% If objRS("PHBsAbV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtPHBsAbV value=NEG <% If objRS("PHBsAbV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtPHBsAbV value=UNK <% If objRS("PHBsAbV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">HIV:</td>
								<td colspan="3"><input type=radio name=txtPHIV value=POS <% If objRS("PHIV")="POS" or objRS("PHIV")="Positive" Then Response.Write "CHECKED"%> ID="Radio35">POS
										<input type=radio name=txtPHIV value=NEG <% If objRS("PHIV")="NEG" or objRS("PHIV")="Negative" Then Response.Write "CHECKED"%> ID="Radio36">NEG
										<input type=radio name=txtPHIV value=UNK <% If objRS("PHIV")="UNK" or objRS("PHIV")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%> ID="Radio37">UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">RPR:</td>
								<td colspan="3"><input type=radio name=txtPRPR value=POS <% If objRS("PRPR")="POS" or objRS("PRPR")="Positive" Then Response.Write "CHECKED"%> ID="Radio38">POS
										<input type=radio name=txtPRPR value=NEG <% If objRS("PRPR")="NEG" or objRS("PRPR")="Negative" Then Response.Write "CHECKED"%> ID="Radio39">NEG
										<input type=radio name=txtPRPR value=UNK <% If objRS("PRPR")="UNK" or objRS("PRPR")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%> ID="Radio40">UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">High Risk Donor for other Viral Disease<font color="Red">*</font>:</td>
								<td colspan="3"><input type=radio name=txtPHighRiskDonorViral value=Yes <% If objRS("PHighRiskDonorViral")="Yes" Then Response.Write "CHECKED"%> ID="Radio7">Yes
										<input type=radio name=txtPHighRiskDonorViral value=No <% If objRS("PHighRiskDonorViral")="No" Then Response.Write "CHECKED"%> ID="Radio8">No
										</td>

							</tr>
							<tr></tr>

							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb">Brain Death:</td>
								<td><input type=checkbox name="txtPBrainDeath" value=1 <%if objRS("PBrainDeath") then Response.Write "CHECKED"%>></td>
								<td bgcolor="#dbdbdb">Asystole:</td>
								<td ><input type=checkbox name="txtPAsystole" value=1 <%if objRS("PAsystole") then Response.Write "CHECKED"%>></td>
								<td bgcolor="#dbdbdb">ExpandedDonor:</td>
								<td><input type=checkbox name="txtPExpandedDonor" value=1 <%if objRS("PExpandedDonor") then Response.Write "CHECKED"%>></td>


							</tr>
							<tr></tr>
							<%If FullAccess  then%>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb">Donor Cause of Death:</td>
								<td colspan="5"><Select name=txtPDonorDeath>
											<Option <% If objRS("PDonorDeath")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PDonorDeath")="Trauma" Then Response.Write "Selected"%>>Trauma
											<Option <% If objRS("PDonorDeath")="CVA" Then Response.Write "Selected"%>>CVA
											<Option <% If objRS("PDonorDeath")="Anoxia" Then Response.Write "Selected"%>>Anoxia
											<Option <% If objRS("PDonorDeath")="Other" Then Response.Write "Selected"%>>Other
											</Select>
								<input type=text name="txtPDonorDeathOther" size=35  value="<%=objRS("PDonorDeathOther")%>"></td>

							</tr>
                            <%end if %>
							</table>

							<Table border=0 cellpadding="0" cellspacing="0" width="100%">

							<tr><td width="10%"></td>
								<td><font face="Arial Black">Arterial Anatomy</font></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="16%"></td>
								<td bgcolor="#dbdbdb" width="20%">Splenic artery</td>
								<td width="20%"><input type=radio name=txtSplenicArtery value=Yes <% If objRS("SplenicArtery")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtSplenicArtery value=No <% If objRS("SplenicArtery")="No" Then Response.Write "CHECKED"%>>No</td>
								<td bgcolor="#dbdbdb" width="24%">SMA</td>
								<td width="20%"><input type=radio name=txtGDA value=Yes <% If objRS("GDA")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtGDA value=No <% If objRS("GDA")="No" Then Response.Write "CHECKED"%>>No</td>
							</tr>
							<tr></tr>
							<tr><td colspan="2"></td>
								<td colspan="2" bgcolor="#dbdbdb">If No, how arteries reconstructed?</td>
								<td ><Select name=txtGDAReconstruct >
											<Option <% If objRS("GDAReconstruct")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("GDAReconstruct")="On common carrel patch" Then Response.Write "Selected"%>>On common carrel patch
											<Option <% If objRS("GDAReconstruct")="With y extension" Then Response.Write "Selected"%>>With y extension
											<Option <% If objRS("GDAReconstruct")="Other" Then Response.Write "Selected"%>>Other
											<Option <% If objRS("GDAReconstruct")="N/A" Then Response.Write "Selected"%>>N/A
											</Select></td>
							</tr>
							<tr></tr>
							<tr><td ></td>
								<td bgcolor="#dbdbdb" >Portal vein</td>
								<td><input type=radio name=txtPortalVein value=Yes <% If objRS("PortalVein")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtPortalVein value=No <% If objRS("PortalVein")="No" Then Response.Write "CHECKED"%>>No</td>
								<td bgcolor="#dbdbdb">Extension required?</td>
								<td ><input type=radio name=txtVeinExtension value=Yes <% If objRS("VeinExtension")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtVeinExtension value=No <% If objRS("VeinExtension")="No" Then Response.Write "CHECKED"%>>No</td>

							</tr>
							<tr></tr>
							<tr><td ></td>
								<td bgcolor="#dbdbdb" >Other vein</td>
								<td colspan="3"><input type=text name="txtOtherVein" size=20 maxlength=50 value="<%=objRS("OtherVein")%>"></td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb" >Ductal Drainage</td>
								<td ><Select name=txtDuctDrainage >
											<Option <% If objRS("DuctDrainage")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DuctDrainage")="Duodenum" Then Response.Write "Selected"%>>Duodenum
											<Option <% If objRS("DuctDrainage")="Pancreatic duct" Then Response.Write "Selected"%>>Pancreatic duct
											</Select></td>
								<td bgcolor="#dbdbdb" >Other Ductal Drainage Specify:</td>
								<td ><input type=text name="txtOtherDuctDrainage" size=20 maxlength=50 value="<%=objRS("OtherDuctDrainage")%>"></td>

							</tr>
							</table>
					<hr color="#191995">
				<font face="Arial Black">Donor Vessel Used From Same Donor</font><font color="Red">*</font>
				
					<input type=radio name=txtPDonorVesselUsed value="No" <% If objRS("PDonorVesselUsed")="No" Then Response.Write "CHECKED"%>> No
					<input type=radio name=txtPDonorVesselUsed value="Yes" <% If objRS("PDonorVesselUsed")="Yes" Then Response.Write "CHECKED"%>> Yes
					<br /><br /><i>Discard remaining vessels if box has been opened.</i>
				

					<hr color="#191995">
				<font face="Arial Black">Donor Vessel Stored</font>
				<% If objRS("ConsentStoreVessel")="Yes" and objRS("PHIV")="POS" Then %>
				<br /><font color=red>VESSELS CANNOT BE STORED FOR HIV POS DONOR</font>
				<%end If %>
				<% If objRS("ConsentStoreVessel")="Yes" and objRS("PHCV")="POS" Then %>
				<br /><font color=red>VESSELS CANNOT BE STORED FOR HCV POS DONOR</font>
				<%end If %>
				<% If objRS("ConsentStoreVessel")="Yes" and objRS("PHBsAgV")="POS" Then %>
				<br /><font color=red>VESSELS CANNOT BE STORED FOR HBVAntigen POS DONOR</font>
				<%end If %>
					<br>Consent obtained by procuring OPO <input type=text name=txtVesselOPO size=12 value="<%=objRS("PVesselOPO")%>" > to store vessels?<font color="Red">*</font>
					<input type=radio name=txtPConsentStoreVessel value="No" <% If objRS("PConsentStoreVessel")="No" Then Response.Write "CHECKED"%>> No
					<input type=radio name=txtPConsentStoreVessel value="Yes" <% If objRS("PConsentStoreVessel")="Yes" Then Response.Write "CHECKED"%>> Yes (Enter below)
					<input type="hidden" name="txtConsentStoreVesselPrevious" value="<%=objRS("PConsentStoreVessel")%>" >
					<br>
					Consent info entered by: <%=objRS("PConsentStoreVesselCheck")%>
					<br>
					<% If objRS("ConsentStoreVessel")="Yes" and objRS("PHIV")<>"POS" and objRS("PHCV")<>"POS" and objRS("PHBsAgV")<>"POS" Then %>
					
					<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from VesselStorage Where OrganDonatedTxID="&Request.QueryString ("Tx")&"  ", oConn, 1, 3
							%>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td bgcolor="#dbdbdb" width="30%" align="center">Vessel <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="20%" align="center">X-Clamped Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="10%" align="center">Label#</td>
								<td bgcolor="#dbdbdb" width="30%" align="center">Preservation Fluid</td>
							</tr>
					<%if objRS4.EOF then %>		
							<tr>
								<td align="center"><Select name="txtNewVessel">
											<Option>Iliac vein
											<Option>Iliac artery
											
											</Select>
											</td>
						
								<td align="center"><input type=text name=txtNewStorageDate onBlur="validate_date(this,'Storage Date')" maxlength=10 size=10 ></td>
								<%If len(objRS("PCadaverUNOSID"))>0 then%>
								<td align="center"><input type=text name=txtNewLabel maxlength=50 size=10 value='<%=objRS("PCadaverUNOSID")%>' ></td>
								<%Else%>
								<td align="center"><i>UNOS DonorID #</i></td>
								<%End If%>
								<td align="center"><Select name="txtNewPreservationFluid">
											<Option>
											<Option>HTK
											<Option>UW
									</select></td>
							</tr>
							<tr>
								<td align="center"><Select name="txtNewVessel2">
											<Option>Iliac artery
											<Option>Iliac vein
											</Select>
											</td>
						
								<td align="center"><input type=text name=txtNewStorageDate2 onBlur="validate_date(this,'Storage Date')" maxlength=10 size=10 ></td>
								<%If len(objRS("PCadaverUNOSID"))>0 then%>
								<td align="center"><input type=text name=txtNewLabel2 maxlength=50 size=10 value='<%=objRS("PCadaverUNOSID")%>' ></td>
								<%Else%>
								<td align="center"><i>UNOS DonorID #</i></td>
								<%End If%>
								<td align="center"><Select name="txtNewPreservationFluid2">
											<Option>
											<Option>HTK
											<Option>UW
									</select></td>
							</tr>
							
							<%Else%>
							<tr>
								<td align="center"><Select name="txtNewVessel">
											<Option>
											<Option>Iliac artery
											<Option>Iliac vein
											</Select>
											</td>
							
								<td align="center"><input type=text name=txtNewStorageDate onBlur="validate_date(this,'Storage Date')" maxlength=10 size=10 ></td>
								<td align="center"><input type=text name=txtNewLabel maxlength=50 size=10 ></td>
								<td align="center"> <Select name="txtNewPreservationFluid">
											<Option>
											<Option>HTK
											<Option>UW
									</select></td>
							</tr>
							<%Do While not objRS4.EOF%>
							<tr>
								<td align="center"><Select name="txtVessel<%=objRS4("VesselID")%>" >
											<Option <% If objRS4("Vessel")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("Vessel")="Iliac vein" Then Response.Write "Selected"%>>Iliac vein
											<Option <% If objRS4("Vessel")="Iliac artery" Then Response.Write "Selected"%>>Iliac artery
											<Option <% If objRS4("Vessel")="Inferior vena cava" Then Response.Write "Selected"%>>Inferior vena cava
											<Option <% If objRS4("Vessel")="Aorta" Then Response.Write "Selected"%>>Aorta
											<Option <% If objRS4("Vessel")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select>
										<input type=text name="txtOtherVessel<%=objRS4("VesselID")%>" maxlength=50 size=20 value="<%=objRS4("OtherVessel")%>"></td>
								
								<td align="center"><input type=text name="txtStorageDate<%=objRS4("VesselID")%>" size=10 onBlur="validate_date(this,'Storage Date')" maxlength=10 value="<%=objRS4("StorageDate")%>"></td>
								<td align="center"><input type=text name="txtLabel<%=objRS4("VesselID")%>" maxlength=50 size=10 value="<%=objRS4("Label")%>"></td>
								<td align="center"><Select name="txtPreservationFluid<%=objRS4("VesselID")%>" >
											<Option <% If objRS4("PreservationFluid")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("PreservationFluid")="HTK" Then Response.Write "Selected"%>>HTK
											<Option <% If objRS4("PreservationFluid")="UW" Then Response.Write "Selected"%>>UW
											</select></td>

							</tr>
							<%objRS4.MoveNext
							Loop%>
							<%end if %>
						</table>
						<%objRS4.Close
						Set objRS4 = Nothing
						End If	%>

		

					<%

' *******************************************************************************************************
' *6th and 7th possibilities:  No Kidney and Living Pancreas.  Cadaveric Kidney and Living Pancreas
' *******************************************************************************************************
					ElseIf ((objRS("PancreasType")="Living Related" or objRS("PancreasType")="Living Unrelated")) or ((objRS("KidneyType")="Cadaveric" or objRS("KidneyType")="Left Cadaveric" or objRS("KidneyType")="Right Cadaveric" or objRS("KidneyType")="Right&Left Cadaveric") and (objRS("PancreasType")="Living Related" or objRS("PancreasType")="Living Unrelated")) Then	%>
						<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr>
								<td><font face="Arial Black">Donor ABO and Recipient ABO Compatibility Checked By:</font>
								<%If Len(objRS("PCheck1"))>0 then%>
								<%=objRS("PCheck1")%>
								<%Else%>
								<input type=text name="txtPCheck1" size=10 value="<%=objRS("PCheck1")%>" ID="Text7"> 
								<%end if%>
								and 
								<%If Len(objRS("PCheck2"))>0 then%>
								<%=objRS("PCheck2")%>
								<%Else%>
								<input type=text name="txtPCheck2" size=10 value="<%=objRS("PCheck2")%>" ID="Text8"> 
								<%end if%>
								on
								<%If Len(objRS("PCheckDate"))>0 then %>
								<%=objRS("PCheckDate")%>
								<%Else%>
								<input type=text name="txtPCheckDate" size=20 value="<%=objRS("PCheckDate")%>" ID="Text15"> 
								<%end If%>
								</td></tr>
							</table>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="20%"><p><font face="Arial Black">Pancreas Donor</font></p></td>
							
							<td width="16%" bgcolor="#dbdbdb">Name</td>
							<%If Len(objRS("PDonorPatientID"))>0 then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select * from qAllPatients Where PatientID =" & objRS("PDonorPatientID")&" ", oConn, 1, 3%>
							<td width="29%"><%=objRS5("LastName")%>, <%=objRS5("FirstName")%></td>
							<%objRS5.Close
								Set objRS5 = Nothing
							Else	%>
							<td width="29%"></td>
							<%End If%>
							<td width="18%" bgcolor="#dbdbdb"><font color="Purple">UNOS DonorID:</td>
							<td width="17%"><input type=text name=txtPLivingUNOSID size=8 value="<%=objRS("PLivingUNOSID")%>"></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td  bgcolor="#dbdbdb">Height:</td>
							<td ><input type=text name=txtPHeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<%=objRS("PHeight")%>>cm.</td>
							<td bgcolor="#dbdbdb">Weight:</td>
							<td ><input type=text name=txtPWeight onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 size=5 value=<% If Len(objRS("PWeight"))>0 Then Response.Write Round(objRS("PWeight"),1)%>>kg.</td>
						</tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td width="20%"></td>
							<td width="10%" bgcolor="#dbdbdb">ABO:</td>
							<td width="10%"><Select name=txtPABO >
											<Option <% If objRS("PABO")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PABO")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS("PABO")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("PABO")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("PABO")="AB" Then Response.Write "Selected"%>>AB
											<Option <% If objRS("PABO")="A1" Then Response.Write "Selected"%>>A1
											<Option <% If objRS("PABO")="A2" Then Response.Write "Selected"%>>A2
											<Option <% If objRS("PABO")="A1B" Then Response.Write "Selected"%>>A1B
											<Option <% If objRS("PABO")="A2B" Then Response.Write "Selected"%>>A2B
											</Select></td>
							<td bgcolor="#dbdbdb" width="10%">Rhesus:</td>
							<td width="50%"><input type=radio name=txtPRh value=POS <% If objRS("PRh")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtPRh value=NEG <% If objRS("PRh")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtPRh value=UNK <% If objRS("PRh")="UNK" Then Response.Write "CHECKED"%>>UNK</td>


						</tr>
						

					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="18%"></td>
								<td width="9%"></td>
								<td width="10%">A</td>
								<td width="10%">A</td>
								<td width="10%">B</td>
								<td width="10%">B</td>
								<td width="10%">DR</td>
								<td width="13%">DR</td>
							</tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">HLA:</td>
								<td><Select name=txtPHLAA1 >
											<Option <% If objRS("PHLAA1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PHLAA1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("PHLAA1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("PHLAA1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("PHLAA1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("PHLAA1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("PHLAA1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("PHLAA1")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("PHLAA1")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("PHLAA1")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("PHLAA1")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("PHLAA1")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("PHLAA1")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("PHLAA1")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("PHLAA1")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("PHLAA1")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("PHLAA1")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("PHLAA1")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("PHLAA1")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("PHLAA1")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("PHLAA1")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("PHLAA1")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("PHLAA1")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("PHLAA1")="69" Then Response.Write "Selected"%>>69
											<Option <% If objRS("PHLAA1")="74" Then Response.Write "Selected"%>>74
											<Option <% If objRS("PHLAA1")="80" Then Response.Write "Selected"%>>80
											<Option <% If objRS("PHLAA1")="203" Then Response.Write "Selected"%>>203
											<Option <% If objRS("PHLAA1")="210" Then Response.Write "Selected"%>>210
											<Option <% If objRS("PHLAA1")="2403" Then Response.Write "Selected"%>>2403
											</Select> </td>
								<td><Select name=txtPHLAA2 >
											<Option <% If objRS("PHLAA2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PHLAA2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("PHLAA2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("PHLAA2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("PHLAA2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("PHLAA2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("PHLAA2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("PHLAA2")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("PHLAA2")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("PHLAA2")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("PHLAA2")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("PHLAA2")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("PHLAA2")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("PHLAA2")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("PHLAA2")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("PHLAA2")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("PHLAA2")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("PHLAA2")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("PHLAA2")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("PHLAA2")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("PHLAA2")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("PHLAA2")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("PHLAA2")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("PHLAA2")="69" Then Response.Write "Selected"%>>69
											<Option <% If objRS("PHLAA2")="74" Then Response.Write "Selected"%>>74
											<Option <% If objRS("PHLAA2")="80" Then Response.Write "Selected"%>>80
											<Option <% If objRS("PHLAA2")="203" Then Response.Write "Selected"%>>203
											<Option <% If objRS("PHLAA2")="210" Then Response.Write "Selected"%>>210
											<Option <% If objRS("PHLAA2")="2403" Then Response.Write "Selected"%>>2403
											</Select> </td>
								<td><Select name=txtPHLAB1 >
											<Option <% If objRS("PHLAB1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PHLAB1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("PHLAB1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("PHLAB1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("PHLAB1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("PHLAB1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("PHLAB1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("PHLAB1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("PHLAB1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("PHLAB1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("PHLAB1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("PHLAB1")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("PHLAB1")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("PHLAB1")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("PHLAB1")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("PHLAB1")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("PHLAB1")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("PHLAB1")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("PHLAB1")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("PHLAB1")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("PHLAB1")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("PHLAB1")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("PHLAB1")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("PHLAB1")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("PHLAB1")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("PHLAB1")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("PHLAB1")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("PHLAB1")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("PHLAB1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("PHLAB1")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("PHLAB1")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("PHLAB1")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("PHLAB1")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("PHLAB1")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("PHLAB1")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("PHLAB1")="58" Then Response.Write "Selected"%>>58
											<Option <% If objRS("PHLAB1")="59" Then Response.Write "Selected"%>>59
											<Option <% If objRS("PHLAB1")="60" Then Response.Write "Selected"%>>60
											<Option <% If objRS("PHLAB1")="61" Then Response.Write "Selected"%>>61
											<Option <% If objRS("PHLAB1")="62" Then Response.Write "Selected"%>>62
											<Option <% If objRS("PHLAB1")="63" Then Response.Write "Selected"%>>63
											<Option <% If objRS("PHLAB1")="64" Then Response.Write "Selected"%>>64
											<Option <% If objRS("PHLAB1")="65" Then Response.Write "Selected"%>>65
											<Option <% If objRS("PHLAB1")="67" Then Response.Write "Selected"%>>67
											<Option <% If objRS("PHLAB1")="70" Then Response.Write "Selected"%>>70
											<Option <% If objRS("PHLAB1")="71" Then Response.Write "Selected"%>>71
											<Option <% If objRS("PHLAB1")="72" Then Response.Write "Selected"%>>72
											<Option <% If objRS("PHLAB1")="73" Then Response.Write "Selected"%>>73
											<Option <% If objRS("PHLAB1")="75" Then Response.Write "Selected"%>>75
											<Option <% If objRS("PHLAB1")="76" Then Response.Write "Selected"%>>76
											<Option <% If objRS("PHLAB1")="77" Then Response.Write "Selected"%>>77
											<Option <% If objRS("PHLAB1")="78" Then Response.Write "Selected"%>>78
											<Option <% If objRS("PHLAB1")="81" Then Response.Write "Selected"%>>81
											<Option <% If objRS("PHLAB1")="703" Then Response.Write "Selected"%>>703
											<Option <% If objRS("PHLAB1")="3901" Then Response.Write "Selected"%>>3901
											<Option <% If objRS("PHLAB1")="3902" Then Response.Write "Selected"%>>3902
											<Option <% If objRS("PHLAB1")="4005" Then Response.Write "Selected"%>>4005
											<Option <% If objRS("PHLAB1")="5102" Then Response.Write "Selected"%>>5102
											<Option <% If objRS("PHLAB1")="5103" Then Response.Write "Selected"%>>5103
											<Option <% If objRS("PHLAB1")="8201" Then Response.Write "Selected"%>>8201
											</Select> </td>
								<td><Select name=txtPHLAB2 >
											<Option <% If objRS("PHLAB2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PHLAB2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("PHLAB2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("PHLAB2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("PHLAB2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("PHLAB2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("PHLAB2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("PHLAB2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("PHLAB2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("PHLAB2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("PHLAB2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("PHLAB2")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("PHLAB2")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("PHLAB2")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("PHLAB2")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("PHLAB2")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("PHLAB2")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("PHLAB2")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("PHLAB2")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("PHLAB2")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("PHLAB2")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("PHLAB2")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("PHLAB2")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("PHLAB2")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("PHLAB2")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("PHLAB2")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("PHLAB2")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("PHLAB2")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("PHLAB2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("PHLAB2")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("PHLAB2")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("PHLAB2")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("PHLAB2")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("PHLAB2")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("PHLAB2")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("PHLAB2")="58" Then Response.Write "Selected"%>>58
											<Option <% If objRS("PHLAB2")="59" Then Response.Write "Selected"%>>59
											<Option <% If objRS("PHLAB2")="60" Then Response.Write "Selected"%>>60
											<Option <% If objRS("PHLAB2")="61" Then Response.Write "Selected"%>>61
											<Option <% If objRS("PHLAB2")="62" Then Response.Write "Selected"%>>62
											<Option <% If objRS("PHLAB2")="63" Then Response.Write "Selected"%>>63
											<Option <% If objRS("PHLAB2")="64" Then Response.Write "Selected"%>>64
											<Option <% If objRS("PHLAB2")="65" Then Response.Write "Selected"%>>65
											<Option <% If objRS("PHLAB2")="67" Then Response.Write "Selected"%>>67
											<Option <% If objRS("PHLAB2")="70" Then Response.Write "Selected"%>>70
											<Option <% If objRS("PHLAB2")="71" Then Response.Write "Selected"%>>71
											<Option <% If objRS("PHLAB2")="72" Then Response.Write "Selected"%>>72
											<Option <% If objRS("PHLAB2")="73" Then Response.Write "Selected"%>>73
											<Option <% If objRS("PHLAB2")="75" Then Response.Write "Selected"%>>75
											<Option <% If objRS("PHLAB2")="76" Then Response.Write "Selected"%>>76
											<Option <% If objRS("PHLAB2")="77" Then Response.Write "Selected"%>>77
											<Option <% If objRS("PHLAB2")="78" Then Response.Write "Selected"%>>78
											<Option <% If objRS("PHLAB2")="81" Then Response.Write "Selected"%>>81
											<Option <% If objRS("PHLAB2")="703" Then Response.Write "Selected"%>>703
											<Option <% If objRS("PHLAB2")="3901" Then Response.Write "Selected"%>>3901
											<Option <% If objRS("PHLAB2")="3902" Then Response.Write "Selected"%>>3902
											<Option <% If objRS("PHLAB2")="4005" Then Response.Write "Selected"%>>4005
											<Option <% If objRS("PHLAB2")="5102" Then Response.Write "Selected"%>>5102
											<Option <% If objRS("PHLAB2")="5103" Then Response.Write "Selected"%>>5103
											<Option <% If objRS("PHLAB2")="8201" Then Response.Write "Selected"%>>8201
											</Select> </td>
								</td>
								<td><Select name=txtPHLADR1 >
											<Option <% If objRS("PHLADR1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PHLADR1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("PHLADR1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("PHLADR1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("PHLADR1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("PHLADR1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("PHLADR1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("PHLADR1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("PHLADR1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("PHLADR1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("PHLADR1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("PHLADR1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("PHLADR1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("PHLADR1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("PHLADR1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("PHLADR1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("PHLADR1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("PHLADR1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("PHLADR1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("PHLADR1")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("PHLADR1")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("PHLADR1")="1404" Then Response.Write "Selected"%>>1404
											</Select> </td>
								<td><Select name=txtPHLADR2 >
											<Option <% If objRS("PHLADR2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PHLADR2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("PHLADR2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("PHLADR2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("PHLADR2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("PHLADR2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("PHLADR2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("PHLADR2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("PHLADR2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("PHLADR2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("PHLADR2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("PHLADR2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("PHLADR2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("PHLADR2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("PHLADR2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("PHLADR2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("PHLADR2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("PHLADR2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("PHLADR2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("PHLADR2")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("PHLADR2")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("PHLADR2")="1404" Then Response.Write "Selected"%>>1404
											</Select>
								</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">CMV:</td>
								<td colspan="3"><input type=radio name=txtPCMV value=POS <% If objRS("PCMV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtPCMV value=NEG <% If objRS("PCMV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtPCMV value=UNK <% If objRS("PCMV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>

								<td colspan="3" bgcolor="#dbdbdb">EBV:</td>
								<td colspan="3"><input type=radio name=txtPEBV value=POS <% If objRS("PEBV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtPEBV value=NEG <% If objRS("PEBV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtPEBV value=UNK <% If objRS("PEBV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>

								<td colspan="3" bgcolor="#dbdbdb">Hep C:</td>
								<td colspan="3"><input type=radio name=txtPHCV value=POS <% If objRS("PHCV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtPHCV value=NEG <% If objRS("PHCV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtPHCV value=UNK <% If objRS("PHCV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>

								<td colspan="3" bgcolor="#dbdbdb">Hep C NAT:</td>
								<td colspan="3"><input type=radio name=txtPHCVNAT value=POS <% If objRS("PHCVNAT")="POS" or objRS("PHCVNAT")="Positive" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtPHCVNAT value=NEG <% If objRS("PHCVNAT")="NEG" or objRS("PHCVNAT")="Negative" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtPHCVNAT value=UNK <% If objRS("PHCVNAT")="UNK" or objRS("PHCVNAT")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>

							<tr></tr>

							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Hep B core antibody:</td>
								<td colspan="3"><input type=radio name=txtPHBcAbV value=POS <% If objRS("PHBcAbV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtPHBcAbV value=NEG <% If objRS("PHBcAbV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtPHBcAbV value=UNK <% If objRS("PHBcAbV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Hep B surface antigen:</td>
								<td colspan="3"><input type=radio name=txtPHBsAgV value=POS <% If objRS("PHBsAgV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtPHBsAgV value=NEG <% If objRS("PHBsAgV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtPHBsAgV value=UNK <% If objRS("PHBsAgV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Hep B surface antibody:</td>
								<td colspan="3"><input type=radio name=txtPHBsAbV value=POS <% If objRS("PHBsAbV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtPHBsAbV value=NEG <% If objRS("PHBsAbV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtPHBsAbV value=UNK <% If objRS("PHBsAbV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">HIV:</td>
								<td colspan="3"><input type=radio name=txtPHIV value=POS <% If objRS("PHIV")="POS" or objRS("PHIV")="Positive" Then Response.Write "CHECKED"%> ID="Radio41">POS
										<input type=radio name=txtPHIV value=NEG <% If objRS("PHIV")="NEG" or objRS("PHIV")="Negative" Then Response.Write "CHECKED"%> ID="Radio42">NEG
										<input type=radio name=txtPHIV value=UNK <% If objRS("PHIV")="UNK" or objRS("PHIV")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%> ID="Radio43">UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">RPR:</td>
								<td colspan="3"><input type=radio name=txtPRPR value=POS <% If objRS("PRPR")="POS" or objRS("PRPR")="Positive" Then Response.Write "CHECKED"%> ID="Radio44">POS
										<input type=radio name=txtPRPR value=NEG <% If objRS("PRPR")="NEG" or objRS("PRPR")="Negative" Then Response.Write "CHECKED"%> ID="Radio45">NEG
										<input type=radio name=txtPRPR value=UNK <% If objRS("PRPR")="UNK" or objRS("PRPR")="UNK/Cannot Disclose" Then Response.Write "CHECKED"%> ID="Radio46">UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">High Risk Donor for other Viral Disease<font color="Red">*</font>:</td>
								<td colspan="3"><input type=radio name=txtPHighRiskDonorViral value=Yes <% If objRS("PHighRiskDonorViral")="Yes" Then Response.Write "CHECKED"%> ID="Radio9">Yes
										<input type=radio name=txtPHighRiskDonorViral value=No <% If objRS("PHighRiskDonorViral")="No" Then Response.Write "CHECKED"%> ID="Radio10">No
										</td>

							</tr>
							</table>

							<Table border=0 cellpadding="0" cellspacing="0" width="100%">

							<tr><td width="10%"></td>
								<td><font face="Arial Black">Arterial Anatomy</font></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="16%"></td>
								<td bgcolor="#dbdbdb" width="20%">Splenic artery</td>
								<td width="20%"><input type=radio name=txtSplenicArtery value=Yes <% If objRS("SplenicArtery")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtSplenicArtery value=No <% If objRS("SplenicArtery")="No" Then Response.Write "CHECKED"%>>No</td>
								<td bgcolor="#dbdbdb" width="24%">SMA</td>
								<td width="20%"><input type=radio name=txtGDA value=Yes <% If objRS("GDA")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtGDA value=No <% If objRS("GDA")="No" Then Response.Write "CHECKED"%>>No</td>
							</tr>
							<tr></tr>
							<tr><td colspan="2"></td>
								<td colspan="2" bgcolor="#dbdbdb">If No, how arteries reconstructed?</td>
								<td ><Select name=txtGDAReconstruct >
											<Option <% If objRS("GDAReconstruct")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("GDAReconstruct")="On common carrel patch" Then Response.Write "Selected"%>>On common carrel patch
											<Option <% If objRS("GDAReconstruct")="With y extension" Then Response.Write "Selected"%>>With y extension
											<Option <% If objRS("GDAReconstruct")="Other" Then Response.Write "Selected"%>>Other
											<Option <% If objRS("GDAReconstruct")="N/A" Then Response.Write "Selected"%>>N/A
											</Select></td>
							</tr>
							<tr></tr>
							<tr><td ></td>
								<td bgcolor="#dbdbdb" >Portal vein</td>
								<td><input type=radio name=txtPortalVein value=Yes <% If objRS("PortalVein")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtPortalVein value=No <% If objRS("PortalVein")="No" Then Response.Write "CHECKED"%>>No</td>
								<td bgcolor="#dbdbdb">Extension required?</td>
								<td ><input type=radio name=txtVeinExtension value=Yes <% If objRS("VeinExtension")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtVeinExtension value=No <% If objRS("VeinExtension")="No" Then Response.Write "CHECKED"%>>No</td>

							</tr>
							<tr></tr>
							<tr><td ></td>
								<td bgcolor="#dbdbdb" >Other vein</td>
								<td colspan="3"><input type=text name="txtOtherVein" size=20 maxlength=50 value="<%=objRS("OtherVein")%>"></td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb" >Ductal Drainage</td>
								<td ><Select name=txtDuctDrainage >
											<Option <% If objRS("DuctDrainage")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DuctDrainage")="Duodenum" Then Response.Write "Selected"%>>Duodenum
											<Option <% If objRS("DuctDrainage")="Pancreatic duct" Then Response.Write "Selected"%>>Pancreatic duct
											</Select></td>
								<td bgcolor="#dbdbdb" >Other Ductal Drainage Specify:</td>
								<td ><input type=text name="txtOtherDuctDrainage" size=20 maxlength=50 value="<%=objRS("OtherDuctDrainage")%>"></td>

							</tr>
							</table>

						
		

					<%End IF

' *****************************************************************************************************************************************
' *8th and 9th and 10th possibilities:  No Kidney and Islet Pancreas.  Cadaveric Kidney and Islet Pancreas.  Living Kidney and Islet Pancreas
' *****************************************************************************************************************************************
					If objRS("PancreasType")="Islet Cells"  Then	%>
						<hr color="#191995">
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><p><font face="Arial Black">Pancreas Islet Donors</font></p></td>
						</tr>
					</table>
					<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
					objRS4.Open "Select* from TxIsletClinical where (TxID =" & Request.QueryString("Tx")&") order by DonorNumber", oConn, 1, 3
					Do While Not objRS4.EOF%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td width="18%">Donor Number <%=objRS4("DonorNumber")%></td>
								<td bgcolor="#dbdbdb" width="15%">Pretreatment</td>
								<td width="23%"><Select name="txtPretreatment<%=objRS4("DonorNumber")%>" >
											<Option <% If objRS4("Pretreatment")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("Pretreatment")="Fresh" Then Response.Write "Selected"%>>Fresh
											<Option <% If objRS4("Pretreatment")="Culture" Then Response.Write "Selected"%>>Culture
											<Option <% If objRS4("Pretreatment")="Cryo" Then Response.Write "Selected"%>>Cryo
											</Select></td>
								<td bgcolor="#dbdbdb" width="18%">If cultured : days</td>
								<td width="26%"><input type=text name="txtCultureDays<%=objRS4("DonorNumber")%>" size=12 value="<%=objRS4("CultureDays")%>"></td>
						</tr>
						<tr></tr>
						<tr><td ></td>
								<td bgcolor="#dbdbdb">Islet number</td>
								<td><input type=text name="txtIsletNumber<%=objRS4("DonorNumber")%>" maxlength=50 size=12 value="<%=objRS4("IsletNumber")%>"></td>
								<td bgcolor="#dbdbdb">Islet equival., IEQ</td>
								<td><input type=text name="txtIEQ<%=objRS4("DonorNumber")%>" maxlength=50 size=12 value="<%=objRS4("IEQ")%>"></td>
						</tr>
						<tr></tr>
						<tr><td ></td>
								<td ></td>
								<td></td>
								<td bgcolor="#dbdbdb">Islet purity (96)</td>
								<td><input type=text name="txtPurity<%=objRS4("DonorNumber")%>" maxlength=50 size=12 value="<%=objRS4("Purity")%>"></td>

						</tr>
						<tr></tr>
					</table>

					<%objRS4.MoveNext
					Loop

					'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing%>

					<%End IF%>

					<hr>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
								<td>
								<%If FullAccess  then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
							<td align="right"><form action="logistic.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay>
									<input type=submit name=btnSubmit value="Back"></form></td>

						</tr>
					</table>


				<%'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

' *******************************************************************************************************
' * Step3: Display the Organ Matching data of a selected Donor from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" Then


		End If

		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing


		UserRS.Close
		Set UserRS=Nothing
	
		oConn.Close
		Set oConn = Nothing
			%>
					</p>
				<p><font class="update" size="2">For UNOS Policies 5.7 Vessel Recovery, Storage, and Transplant see UWMC
			Liver Transplant Guideline XI. J) UNOS Vessel Storage Policy at 
			<a target=UNOSpolicy href="https://depts.washington.edu/surgdiv/transplantation/liver/11-donor.html">https://depts.washington.edu/surgdiv/transplantation/liver/11-donor.html</a>.</font>


					</td>
			</tr>
		</table>
	</body>

</html>

