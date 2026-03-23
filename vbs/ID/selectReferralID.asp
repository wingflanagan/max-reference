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
		if (emptyvalidation(txtRefDate,"The Referral Date is empty")==false) {txtRefDate.focus(); return false;};
		if (emptyvalidation(txtLName,"The Last Name of the patient is empty")==false) {txtLName.focus(); return false;};
		if (emptyvalidation(txtFName,"The First Name of the patient is empty")==false) {txtFName.focus(); return false;};
		if (emptyvalidation(txtHospitalNum1,"The Hospital Number is empty")==false) {txtHospitalNum1.focus(); return false;};
		if (emptyvalidation(txtHospitalNum2,"The Hospital Number is incompleted")==false) {txtHospitalNum2.focus(); return false;};
		if (emptyvalidation(txtHospitalNum3,"The Hospital Number is incompleted")==false) {txtHospitalNum3.focus(); return false;};
		if (emptyvalidation(txtHospitalNum4,"The Hospital Number is incompleted")==false) {txtHospitalNum4.focus(); return false;};
		if (emptyvalidation(txtDOBNum,"The Birth Date is empty")==false) {txtDOBNum.focus(); return false;};
		if (txtType.selectedIndex == 0) {alert('The Type is empty');txtType.focus(); return false;};
		if (txtPatientStatus.selectedIndex == 0) {alert('The Patient Status is empty');txtPatientStatus.focus(); return false;};
		if (txtOrgan.selectedIndex == 0) {alert('The Organ is empty');txtOrgan.focus(); return false;};
		}
		}


<!-- Hide script from old browsers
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

// End script hiding -->


	</SCRIPT>
	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">


		<% 'Declare variables needed
					Dim strInsert
					Dim oConn
					dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim objParm1
					Dim objParm2
					Dim objRS2
					Dim objRS
					Dim objRS3
					Dim objRS1
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim oRS1
					Dim objCmd3
					Dim strValues
					Dim strSQL
					Dim strSQL2
					Dim strSQL3
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim maxnum2
					Dim MRN

	Function newstr(str)
		newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
	End Function		%>

	<%Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
	'Verify user access rights
					Dim UserRS
					Dim IDFullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					IDFullAccess= UserRS("IDFullAccess")



' *******************************************************************************************************
' * Step1: Display the updated InitialContact of a selected patient from slectReferralID.asp
' *******************************************************************************************************
	If Request.Form("Action") = "Update" Then


				If Len(Request.Form("txtRefDate"))=0 or Len(Request.Form("txtLName"))=0 or Len(Request.Form("txtFName"))=0 or Len(Request.Form("txtHospitalNum"))=0 or Len(Request.Form("txtDOBNum"))=0  Then
				Response.Write "<p>You must enter "
					If Len(Request.Form("txtRefDate"))=0 then response.write"a Referral Date, "
					If Len(Request.Form("txtLName"))=0 then response.write"a Last Name, "
					If Len(Request.Form("txtFName"))=0 then response.write"a First Name, "
					If Len(Request.Form("txtHospitalNum"))=0 then response.write"a Hospital number if existing, "
					If Len(Request.Form("txtDOBNum"))=0 then response.write"a Birth Date, "

				Response.Write "<BR> Click Back</p>"
				Else
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					strSQL = strSQL & " IDPatient = 1"
					strSQL = strSQL & ", LastName = '" & Cstr(newstr(Request.Form("txtLName"))) & "'"
					strSQL = strSQL & ", FirstName = '"& Cstr(Request.Form("txtFName")) & "'"
					strSQL = strSQL & ", MiddleName = '" &Cstr(Request.Form("txtMName")) & "' "
					strSQL = strSQL & ", HospitalNum = '" &Cstr(Request.Form("txtHospitalNum")) & "'"
					If Len(Request.Form("txtDOBNum"))=0 Then
						strSQL = strSQL & ", DOB = Null"
					Else strSQL = strSQL & ", DOB = '" &Cstr(Request.Form("txtDOBNum")) & "' "
					End If
					strSQL = strSQL & ", Gender = '" &Cstr(Request.Form("txtGender")) & "'"
					strSQL = strSQL & ", PrimLanguage = '" &Cstr(Request.Form("txtLanguage")) & "'"
					If Request.Form("chkInterpreter")=1 Then
						strSQL = strSQL & ", Interpreter = 1"
					Else
						strSQL = strSQL & ", Interpreter = 0"
					End If

					strSQL = strSQL & ", Address = '" &Cstr(Request.Form("txtAddress")) & "'"
					strSQL = strSQL & ", City = '" &Cstr(Request.Form("txtCity")) & "'"
					strSQL = strSQL & ", State = '" &Cstr(Request.Form("txtState")) & "'"
					strSQL = strSQL & ", Zip = '" &Cstr(Request.Form("txtZip")) & "'"
					strSQL = strSQL & ", HomePhone = '" &Cstr(Request.Form("txtHPhone")) & "'"
					strSQL = strSQL & ", email = '" &Cstr(Request.Form("txtemail")) & "'"
					strSQL = strSQL & ", WorkPhone = '" &Cstr(Request.Form("txtWPhone")) & "'"
					strSQL = strSQL & ", Pager = '" &Cstr(Request.Form("txtPager")) & "'"
					strSQL = strSQL & ", Fax = '" &Cstr(Request.Form("txtFax")) & "'"
					strSQL = strSQL & ", CellPhone = '" &Cstr(Request.Form("txtCellPhone")) & "'"
					strSQL = strSQL & ", Pharmacy = '" &Cstr(newstr(Request.Form("txtPharmacy"))) & "'"
					strSQL = strSQL & ", Laboratory = '" &Cstr(newstr(Request.Form("txtLaboratory"))) & "'"


					'Set the Where clause
					strSQL = strSQL & " Where PatientID ="& Request.Form("ID")&" "



					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strSQL
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					'Close and dereference database objects
					Set objCmd = Nothing


					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select * from max_adm.WorkupID Where PatientID =" & Request.Form("ID")&" ", oConn,1,3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into max_adm.WorkupID (PatientID) Values (" &CStr(Request.Form("ID"))& " )"

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
					End If
					oRS1.Close
					Set oRS1 = Nothing

					'Start building the SQL string
					strSQL = "UPDATE max_adm.WorkupID SET "

					'Add the value to the SQL string
					 strSQL = strSQL & "ReferralDate = '" &Cstr(Request.Form("txtRefDate")) & "' "
					strSQL = strSQL & ", Origin = '" &Cstr(Request.Form("txtOrigin")) & "'"
					strSQL = strSQL & ", Type = '" &Cstr(Request.Form("txtType")) & "'"
					strSQL = strSQL & ", DirectRef = '" &Cstr(Request.Form("txtRefDirected"))&"' "
					strSQL = strSQL & ", SurgeonNPI = '" &Cstr(Request.Form("cboNPI")) & "'"
					strSQL = strSQL & ", Diagnosis = '" &Cstr(newstr(Request.Form("txtDiagnosis"))) & "'"
					strSQL = strSQL & ", Location = '" &Cstr(newstr(Request.Form("txtLocation"))) & "'"
					strSQL = strSQL & ", Modifiers = '" &Cstr(newstr(Request.Form("txtModifiers"))) & "'"
					strSQL = strSQL & ", HomeNursing = '" &Cstr(newstr(Request.Form("txtHomeNursing"))) & "'"

					strSQL = strSQL & ", OtherReason = '" &Cstr(newstr(Request.Form("txtOtherReason"))) & "'"
					strSQL = strSQL & ", Insurance = '" &Cstr(newstr(Request.Form("txtInsurance"))) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where PatientID ="& Request.Form("ID")&" "


					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strSQL
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					'Close and dereference database objects
					Set objCmd = Nothing
					%>
					<script language=javascript>
					  top.location.href='<%=Session("max2Url")%>default.aspx?tab=demog&MRN=U<%=Replace(Request.Form("txtHospitalNum"),"#","")%>&page=vbs/patient/demographic.asp&ID=<%=Request.Form("ID")%>';
					</script>
					<%
			End If
' *******************************************************************************************************
' * Step2: Display the new referral of the patient from addReferralID.asp
' *******************************************************************************************************
		ElseIf Request.Form("Action") = "Add" Then

					'Set required variables
					adCmdText = 1
					MRN = CStr(Request.Form("txtHospitalNum1"))&"-"&CStr(Request.Form("txtHospitalNum2"))&"-"&CStr(Request.Form("txtHospitalNum3"))&"-"&CStr(Request.Form("txtHospitalNum4"))

					'Start building the SQL string
					strInsert = "Insert into PatientDemographic (LastName, FirstName, PatientType, HospitalNum"
					strValues = "Values ('" &CStr(newstr(Request.Form("txtLName"))) & _
								"','" &CStr(Request.Form("txtFName") )&_
								"','Infectious Disease','" & MRN & "'"

					'Add the value if present
					If Len(Request.Form("txtMName"))>0 Then
					strInsert = strInsert & ", MiddleName"
					strValues = strValues &", '"& Cstr(Request.Form("txtMName")) & "'"
					End If

					strInsert = strInsert & ", IDPatient"
					strValues = strValues &", '1'"


					'Add the value if present
					If Len(Request.Form("txtDOBNum"))>0 Then
					strInsert = strInsert & ", DOB"
					strValues = strValues &", '"& Cstr(Request.Form("txtDOBNum")) & "'"
					End If

					If Len(Request.Form("txtGender"))>0 Then
					strInsert = strInsert & ", Gender"
					strValues = strValues &", '"& Cstr(Request.Form("txtGender")) & "'"
					End If

					If Len(Request.Form("txtLanguage"))>0 Then
					strInsert = strInsert & ", PrimLanguage"
					strValues = strValues &", '"& Cstr(Request.Form("txtLanguage")) & "'"
					End If

					If Request.Form("chkInterpreter")=1 Then
					strInsert = strInsert & ", Interpreter"
					strValues = strValues &", 1"
					Else
					strInsert = strInsert & ", Interpreter"
					strValues = strValues &", 0"
					End If




					'Add the value if present
					If Len(Request.Form("txtHPhone"))>0 Then
					strInsert = strInsert & ", HomePhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtHPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtemail"))>0 Then
					strInsert = strInsert & ", email"
					strValues = strValues &", '"& Cstr(Request.Form("txtemail")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtWPhone"))>0 Then
					strInsert = strInsert & ", WorkPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtWPhone")) & "'"
					End If



					'Add the value if present
					If Len(Request.Form("txtPager"))>0 Then
					strInsert = strInsert & ", Pager"
					strValues = strValues &", '"& Cstr(Request.Form("txtPager")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtFax"))>0 Then
					strInsert = strInsert & ", Fax"
					strValues = strValues &", '"& Cstr(Request.Form("txtFax")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCellPhone"))>0 Then
					strInsert = strInsert & ", CellPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtCellPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtState"))>0 Then
					strInsert = strInsert & ", State"
					strValues = strValues &", '"& Cstr(Request.Form("txtState")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtZip"))>0 Then
					strInsert = strInsert & ", Zip"
					strValues = strValues &", '"& Cstr(Request.Form("txtZip")) & "'"
					End If

					If Len(Request.Form("txtCity"))>0 Then
					strInsert = strInsert & ", City"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtCity"))) & "'"
					End If

					If Len(Request.Form("txtAddress"))>0 Then
					strInsert = strInsert & ", Address"
					strValues = strValues &", '"& Cstr(Request.Form("txtAddress")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtLaboratory"))>0 Then
					strInsert = strInsert & ", Laboratory"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtLaboratory"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtPharmacy"))>0 Then
					strInsert = strInsert & ", Pharmacy"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtPharmacy"))) & "'"
					End If




					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					Dim maxnum
					'Get autonumber field value of record just inserted
					strSQL="SELECT Max(PatientID) AS maxnum FROM PatientDemographic"
					Set objRS1 = oConn.Execute(strSQL)
					maxnum = objRS1("maxnum").Value


					'Close and dereference database objects
					Set objCmd = Nothing

					'Set required variables
					adCmdText = 1

					'Start building the SQL string


					strInsert = "Insert into max_adm.WorkupID (PatientID"
					strValues = "Values ("&maxnum&" "


					'Add the value if present
					If Len(Request.Form("txtRefDate"))>0 Then
					strInsert = strInsert & ", ReferralDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtRefDate")) & "' "
					End If


					'Add the value if present
					If Len(Request.Form("txtOrigin"))>0 Then
					strInsert = strInsert & ", Origin"
					strValues = strValues &", '"& Cstr(Request.Form("txtOrigin")) & "'"
					End If

					If Len(Request.Form("txtType"))>0 Then
					strInsert = strInsert & ", Type"
					strValues = strValues &", '"& Cstr(Request.Form("txtType")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtRefDirected"))>0 Then
					strInsert = strInsert & ", DirectRef"
					strValues = strValues &", '"& Cstr(Request.Form("txtRefDirected")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("cboNPI"))>0 Then
					strInsert = strInsert & ", SurgeonNPI"
					strValues = strValues &", '"& Cstr(Request.Form("cboNPI")) & "'"
					End If


					'Add the value if present
					If Len(Request.Form("txtDiagnosis"))>0 Then
					strInsert = strInsert & ", Diagnosis"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtDiagnosis"))) & "'"
					End If

					If Len(Request.Form("txtLocation"))>0 Then
					strInsert = strInsert & ", Location"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtLocation"))) & "'"
					End If

					If Len(Request.Form("txtModifiers"))>0 Then
					strInsert = strInsert & ", Modifiers"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtModifiers"))) & "'"
					End If

					If Len(Request.Form("txtHomeNursing"))>0 Then
					strInsert = strInsert & ", HomeNursing"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtHomeNursing"))) & "'"
					End If

					If Len(Request.Form("txtOtherReason"))>0 Then
					strInsert = strInsert & ", OtherReason"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtOtherReason"))) & "'"
					End If

					If Len(Request.Form("txtInsurance"))>0 Then
					strInsert = strInsert & ", Insurance"
					strValues = strValues &", '"& Cstr(Request.Form("txtInsurance")) & "'"
					End If

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					objRS1.Close
					Set objRS1 = Nothing
					%>
					<script language=javascript>
					  top.location.href='<%=Session("max2Url")%>default.aspx?tab=demog&MRN=U<%=Replace(MRN,"#","")%>&page=vbs/patient/demographic.asp&ID=<%=maxnum%>';
					</script>
					<%
		End If
					Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					If Len(Request.Form("ID"))>0 then
					strSQL2 = "Select * from max_adm.qLookInitialID Where PatientID =" &Request.Form("ID")&" "
					elseIf Len(Request.querystring("ID"))>0 then
					strSQL2 = "Select * from max_adm.qLookInitialID Where PatientID =" &Request.querystring("ID")&" "
					else
					strSQL2 = "Select * from max_adm.qLookInitialID Where PatientID =" & maxnum &" "
					End If
					'Open the recordset getting the patient details
					objRS.Open strSQL2, oConn, 1, 3

				%>
				<tr>

				<td valign="top" width="597">

				<table border="0" cellpadding="0" cellspacing="0" width="100%"  ID="Table3">
						<tr bgcolor="#dbdbdb" align="right">
							<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS("LastName")%>, <%=objRS("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS("HospitalNum")%>  DOB: <%=objRS("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>

					<p>
					<form onsubmit="return formvalidation(this)" action="selectReferralID.asp?ID=<%=objRS("PatientID")%>" method="post" name="frmAdd" ID="Form1">
					<input type="hidden" name="Action" value="Update" ID="Hidden1">

					<table border="0" cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td colspan="8"><p><font color="#191995">Referral Information</font></font></p></td></tr>
						<tr><td colspan="8"><hr color="#191995"></td></tr>
						<tr>
							<td bgcolor="#dbdbdb" width="18%">Referral Date <font color="Red">*</font>: </td>
							<td width="9%"><input type=text name=txtRefDate size=10 onBlur="validate_date(this,'Referral Date')" maxlength=10 value=<%=objRS("ReferralDate")%>></td>
							<td width="1%"></td>
							<td bgcolor="#dbdbdb" width="18%">Referral Origin: </td>
							<td width="18%"><Select name="txtOrigin" >
											<Option <% If objRS("Origin")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Origin")="UW Transplant" Then Response.Write "Selected"%>>UW Transplant
											<Option <% If objRS("Origin")="UW General" Then Response.Write "Selected"%>>UW General
											<Option <% If objRS("Origin")="UWP" Then Response.Write "Selected"%>>UWP
											<Option <% If objRS("Origin")="HMC General" Then Response.Write "Selected"%>>HMC General
											<Option <% If objRS("Origin")="SCCA" Then Response.Write "Selected"%>>SCCA
											<Option <% If objRS("Origin")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							<td width="1%"></td>
							<td bgcolor="#dbdbdb" width="20%">Referral Type: </td>
							<td width="15%"><Select name="txtType" >
											<Option <% If objRS("Type")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Type")="New Consult" Then Response.Write "Selected"%>>New Consult
											<Option <% If objRS("Type")="Return" Then Response.Write "Selected"%>>Return
											<Option <% If objRS("Type")="Inpatient F/U" Then Response.Write "Selected"%>>Inpatient F/U
											</Select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="4">Is Referral directed to specific attending?</td>
							<td ><input type=radio name=txtRefDirected value=Yes <% If objRS("DirectRef")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtRefDirected  value=No <% If objRS("DirectRef")="No" Then Response.Write "CHECKED"%>> No</td>
							<td></td>
							<td  bgcolor="#dbdbdb">Attending: </td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, NPI from max_adm.IDAttendings where Inactive=0 ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboNPI ID="Select3">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("NPI")%>" <% If objRS("SurgeonNPI")=objRS3("NPI") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>

						<tr>
							<td  colspan="8" bgcolor="#dbdbdb" >Diagnosis:
							<Select name="txtDiagnosis" >
											<Option <% If objRS("Diagnosis")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Diagnosis")="Abscess" Then Response.Write "Selected"%>>Abscess
											<Option <% If objRS("Diagnosis")="Bacteremia" Then Response.Write "Selected"%>>Bacteremia
											<Option <% If objRS("Diagnosis")="Cellulitis" Then Response.Write "Selected"%>>Cellulitis
											<Option <% If objRS("Diagnosis")="Diarrhea" Then Response.Write "Selected"%>>Diarrhea
											<Option <% If objRS("Diagnosis")="Endocarditis" Then Response.Write "Selected"%>>Endocarditis
											<Option <% If objRS("Diagnosis")="FUO" Then Response.Write "Selected"%>>FUO
											<Option <% If objRS("Diagnosis")="Osteomyelitis" Then Response.Write "Selected"%>>Osteomyelitis
											<Option <% If objRS("Diagnosis")="Rash" Then Response.Write "Selected"%>>Rash
											<Option <% If objRS("Diagnosis")="UTI" Then Response.Write "Selected"%>>UTI
											<Option <% If objRS("Diagnosis")="Other" Then Response.Write "Selected"%>>Other
											</Select>
							Location:
							<Select name="txtLocation" ID="Select1">
											<Option <% If objRS("Location")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Location")="Bone" Then Response.Write "Selected"%>>Bone
											<Option <% If objRS("Location")="CNS" Then Response.Write "Selected"%>>CNS
											<Option <% If objRS("Location")="ENT" Then Response.Write "Selected"%>>ENT
											<Option <% If objRS("Location")="GI" Then Response.Write "Selected"%>>GI
											<Option <% If objRS("Location")="GU" Then Response.Write "Selected"%>>GU
											<Option <% If objRS("Location")="Joint" Then Response.Write "Selected"%>>Joint
											<Option <% If objRS("Location")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS("Location")="Skin/Soft Tissue" Then Response.Write "Selected"%>>Skin/Soft Tissue
											<Option <% If objRS("Location")="Other" Then Response.Write "Selected"%>>Other
											</Select>
							Modifiers:
							<Select name="txtModifiers" ID="Select2">
											<Option <% If objRS("Modifiers")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Modifiers")="Catheter-Associated" Then Response.Write "Selected"%>>Catheter-Associated
											<Option <% If objRS("Modifiers")="Hardware-Associated" Then Response.Write "Selected"%>>Hardware-Associated
											<Option <% If objRS("Modifiers")="Nosocomial" Then Response.Write "Selected"%>>Nosocomial
											<Option <% If objRS("Modifiers")="Travel-Associated" Then Response.Write "Selected"%>>Travel-Associated
											<Option <% If objRS("Modifiers")="Other" Then Response.Write "Selected"%>>Other
											</Select>
								<br>Other:<br><textarea rows=3 cols=70 name=txtOtherReason ><%=objRS("OtherReason")%></textarea></td>
						</tr>

					</table>
					<br>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td colspan="8"><p><font color="#191995">Patient Information</font></p></td></tr>
						<tr><td colspan="8"><hr color="#191995"></td></tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="3">Last Name <font color="Red">*</font></td>
							<td ></td>
							<td  bgcolor="#dbdbdb" >First Name <font color="Red">*</font></td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Middle Name</td>
						</tr>
						<tr>
							<td colspan="3"><input type=text name=txtLName size=33 maxlength=50 value="<%=objRS("LastName")%>"></td>
							<td ></td>
							<td ><input type=text name=txtFName size=22 maxlength=50 value="<%=objRS("FirstName")%>"></td>
							<td ></td>
							<td ><input type=text name=txtMName size=23 maxlength=50 value="<%=objRS("MiddleName")%>"></td>
						</tr>
						<tr>
							<td width="30%" bgcolor="#dbdbdb" >Hospital Number<font color="Red">*</font></td>
							<td width="2%" ></td>
							<td width="15%" bgcolor="#dbdbdb" >Birth Date <font color="Red">*</font></td>
							<td width="2%" ></td>
							<td width="29%" bgcolor="#dbdbdb">Gender</td>
							<td width="2%" ></td>
							<td width="20%" bgcolor="#dbdbdb"></td>
						</tr>
						<tr>
							<td >U<input type=text name=txtHospitalNum maxlength=10 onBlur="UValidation(this)" size=14 value="<%=objRS("HospitalNum")%>" ID="Text1"></td>
							<td ></td>
							<td ><input type=text name=txtDOBNum size=13 maxlength=10 value="<%=objRS("DOB")%>" ID="Text3"></td>
							<td ></td>
							<td ><input type=radio name=txtGender value=F <% If objRS("Gender")="F" Then Response.Write "CHECKED"%>> Female
								<input type=radio name=txtGender value=M <% If objRS("Gender")="M" Then Response.Write "CHECKED"%>> Male
							</td>
								<td></td>
								<td ></td>
							</tr>
							<tr>
							<td colspan="5" bgcolor="#dbdbdb">Language</td>
							<td></td>
							<td bgcolor="#dbdbdb">Insurance Co.</td>

						</tr>
						<tr>
							<td ><input type=text name=txtLanguage size=20 maxlength=50 value="<%=objRS("PrimLanguage")%>"></td>
							<td ></td>
							<td colspan="3">Interpreter  needed? <input type=checkbox name=chkInterpreter value=1 <% If objRS("Interpreter") Then Response.Write "CHECKED"%>></td>
							<td></td>
							<td><input type=text name=txtInsurance size=23 value="<%=objRS("Insurance")%>"></td>
						</tr>
						</table>


						<br>
						<table border="0" cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr><td colspan="8"><p><font color="#191995">How to contact patient</font>
						</p></td></tr>
						<tr><td colspan="8"><hr color="#191995"></td></tr>
						<tr>
							<td bgcolor="#dbdbdb" width="15%">Home Phone: </td>
							<td width="17%"><input type=text name=txtHPhone size=15  maxlength=17 value="<%=objRS("HomePhone")%>"></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" width="15%">Cell Phone: </td>
							<td width="17%"><input type=text name=txtCellPhone size=15 maxlength=17 value="<%=objRS("CellPhone")%>"></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" width="15%">Work Phone: </td>
							<td width="17%"><input type=text name=txtWPhone size=15 maxlength=23 value="<%=objRS("WorkPhone")%>"></td>
						</tr>
						<tr></tr>
						</table>
						<table border="0" cellpadding="0" cellspacing="0" width="100%" ID="Table7">
						<tr>
							<td bgcolor="#dbdbdb" width="10%">E-mail: </td>
							<td width="29%"><input type=text name=txtemail size=25 maxlength=50 value="<%=objRS("email")%>"></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" width="8%">Fax: </td>
							<td width="17%"><input type=text name=txtFax size=12 maxlength=17 value="<%=objRS("Fax")%>"></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" width="8%">Pager: </td>
							<td width="24%"><input type=text name=txtPager size=12 maxlength=17 value="<%=objRS("Pager")%>"></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Address: </td>
							<td ><input type=text name=txtAddress size=35 maxlength=50 value="<%=objRS("Address")%>"></td>
							<td ></td>
							<td bgcolor="#dbdbdb" >City: </td>
							<td ><input type=text name=txtCity size=12 maxlength=17 value="<%=objRS("City")%>"></td>
							<td ></td>
							<td bgcolor="#dbdbdb" >State: </td>
							<td ><input type=text name=txtState size=3 maxlength=2 value="<%=objRS("State")%>"> Zip:<input type=text name=txtZip size=5 maxlength=5 value="<%=objRS("Zip")%>"></td>
						</tr>
					</table>
					<br>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" ID="Table8">
						<tr><td colspan="2"><p><font color="#191995">Laboratory and Pharmacy</font>
						</p></td></tr>
						<tr><td colspan="8"><hr color="#191995"></td></tr>
						<tr>
							<td bgcolor="#dbdbdb">Pharmacy Address/Phone: </td>
							<td><textarea rows=2 cols=50 name=txtPharmacy ID="Textarea2"><%=objRS("Pharmacy")%></textarea></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb">Home Nursing Address/Phone: </td>
							<td><textarea rows=2 cols=50 name=txtHomeNursing ><%=objRS("HomeNursing")%></textarea></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" width="20%">Lab. Address/Phone: </td>
							<td width="80%"><textarea rows=2 cols=50 name=txtLaboratory ID="Textarea1"><%=objRS("Laboratory")%></textarea></td>
						</tr>
						<tr></tr>


						</table>

					<p height=60><Input type="submit" name=btnSubmit value=Submit ID="Submit1">
								<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset1">
								<input type=hidden name=ID value=<%=objRS("PatientID")%> ID="Hidden2">
					</p>
					</Form>
					<%
					'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing


			UserRS.Close
					Set UserRS=Nothing
					oConn.Close
					Set oConn = Nothing

					%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

