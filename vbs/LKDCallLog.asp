<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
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


					<%
					LogAccess "kpl",""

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
					Dim oRS1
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

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					'Set required variables
	                adCmdText = 1
					%>
					<tr>

				<td valign="top" width="597">
                <p>
<%If Request.Form("Action") = "Update" Then



        Set objRS = Server.CreateObject("ADODB.Recordset")
		strSQL = "Select * from max_adm.LKDCalls where ReferralDate>DateAdd(day,-30,'"&Date&"')  "
		objRS.Open strSQL, Oconn, 1, 3



		Do While not objRS.EOF



		 If Request.Form("btnSubmit"&objRS("CallID")) = "Save" Then

		    'Start building the SQL string to update insurance table
				strSQL = "UPDATE max_adm.LKDCalls SET "
				'Add the value to the SQL string
				strSQL = strSQL & "ReferralDate = '"& Cstr(Request.Form("txtReferralDate"&objRS("CallID"))) & "'"

	            If Len(Request.Form("txtAttempt1"&objRS("CallID")))>0 then
				strSQL = strSQL & ", Attempt1 = '"& Cstr(Request.Form("txtAttempt1"&objRS("CallID"))) & "'"
				    if Len(objRS("Attempt1Stamp"))>0 then
				    else
				    strSQL = strSQL & ", Attempt1Stamp = '"&Now()&"'"
				    end if
				Else
				strSQL = strSQL & ", Attempt1 = Null"
				End If

				If Len(Request.Form("txtAttempt2"&objRS("CallID")))>0 then
				strSQL = strSQL & ", Attempt2 = '"& Cstr(Request.Form("txtAttempt2"&objRS("CallID"))) & "'"
				    if Len(objRS("Attempt2Stamp"))>0 then
				    else
				    strSQL = strSQL & ", Attempt2Stamp = '"&Now()&"'"
				    end if
				Else
				strSQL = strSQL & ", Attempt2 = Null"
				End If

				strSQL = strSQL & ", LName = '"& Cstr(newstr(Request.Form("txtLName"&objRS("CallID"))))&"'"
				strSQL = strSQL & ", FName = '"& Cstr(newstr(Request.Form("txtFName"&objRS("CallID"))))&"'"
				strSQL = strSQL & ", Organ = '"& Request.Form("txtOrgan"&objRS("CallID"))&"'"
				strSQL = strSQL & ", MedCenter = '"& Cstr(newstr(Request.Form("txtMedCenter"&objRS("CallID"))))&"'"
				strSQL = strSQL & ", Outcome = '"& Cstr(newstr(Request.Form("txtOutcome"&objRS("CallID"))))&"'"
				strSQL = strSQL & ", FoundLKDVia = '"& Cstr(newstr(Request.Form("txtFoundLKDVia"&objRS("CallID"))))&"'"
				strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS("CallID"))))&"'"


				'Set the Where clause
				strSQL = strSQL & " Where (CallID =" & objRS("CallID")&") "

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




		objRS.MoveNext
		Loop


	    objRS.Close
		Set objRS = Nothing


		If Request.Form("btnSubmitNew") = "Save" Then

	       'Start building the SQL string
					strInsert = "Insert into max_adm.LKDCalls (ReferralDate "
					strValues = "Values ('"& CStr(Request.Form("txtNewReferralDate"))& "'  "


			strInsert = strInsert & ", LName"
			strValues = strValues &", '"& CStr(newstr(Request.Form("txtNewLName")))& "' "



			strInsert = strInsert & ", FName"
			strValues = strValues &", '"& CStr(newstr(Request.Form("txtNewFName")))& "' "



			strInsert = strInsert & ", FoundLKDVia"
			strValues = strValues &", '"& CStr(Request.Form("txtNewFoundLKDVia"))& "' "

			strInsert = strInsert & ",Organ"
			strValues = strValues & ",'" & Request.Form("txtNewOrgan") & "'"

			strInsert = strInsert & ", MedCenter"
			strValues = strValues &", '"& CStr(Request.Form("txtNewMedCenter"))& "' "

			If Len(Request.Form("txtNewAttempt1"))>0 Then
			strInsert = strInsert & ", Attempt1"
			strValues = strValues &", '"& CStr(Request.Form("txtNewAttempt1"))& "' "
			strInsert = strInsert & ", Attempt1Stamp"
			strValues = strValues &", '"&Now()&"'"
			End If

			If Len(Request.Form("txtNewAttempt2"))>0 Then
			strInsert = strInsert & ", Attempt2"
			strValues = strValues &", '"& CStr(Request.Form("txtNewAttempt2"))& "' "
			strInsert = strInsert & ", Attempt2Stamp"
			strValues = strValues &", '"&Now()&"'"
			End If


			strInsert = strInsert & ", Outcome"
			strValues = strValues &", '"& CStr(Request.Form("txtNewOutcome"))& "' "



			strInsert = strInsert & ", Comments"
			strValues = strValues &", '"& CStr(newstr(Request.Form("txtNewComments")))& "' "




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



IF Request.Form("Action") = "NoUpdate" Then



        Set objRS = Server.CreateObject("ADODB.Recordset")
		strSQL = "Select * from max_adm.LKDCalls where ReferralDate between '"&Request.Form("txtStartDate")&"' and '"&Request.Form("txtEndDate")&"'  "
		objRS.Open strSQL, Oconn, 1, 3



		Do While not objRS.EOF

            If Request.Form("btnSubmit"&objRS("CallID")) = "Save" Then

				'Start building the SQL string to update insurance table
				strSQL = "UPDATE max_adm.LKDCalls SET "
				'Add the value to the SQL string
				strSQL = strSQL & "ReferralDate = '"& Cstr(Request.Form("txtReferralDate"&objRS("CallID"))) & "'"

	            If Len(Request.Form("txtAttempt1"&objRS("CallID")))>0 then
				strSQL = strSQL & ", Attempt1 = '"& Cstr(Request.Form("txtAttempt1"&objRS("CallID"))) & "'"
				    if Len(objRS("Attempt1Stamp"))>0 then
				    else
				    strSQL = strSQL & ", Attempt1Stamp = '"&Now()&"'"
				    end if
				Else
				strSQL = strSQL & ", Attempt1 = Null"
				End If

				If Len(Request.Form("txtAttempt2"&objRS("CallID")))>0 then
				strSQL = strSQL & ", Attempt2 = '"& Cstr(Request.Form("txtAttempt2"&objRS("CallID"))) & "'"
				    if Len(objRS("Attempt2Stamp"))>0 then
				    else
				    strSQL = strSQL & ", Attempt2Stamp = '"&Now()&"'"
				    end if
				Else
				strSQL = strSQL & ", Attempt2 = Null"
				End If

				strSQL = strSQL & ", LName = '"& Cstr(newstr(Request.Form("txtLName"&objRS("CallID"))))&"'"
				strSQL = strSQL & ", FName = '"& Cstr(newstr(Request.Form("txtFName"&objRS("CallID"))))&"'"
				strSQL = strSQL & ", Organ = '"& Cstr(newstr(Request.Form("txtOrgan"&objRS("CallID"))))&"'"
				strSQL = strSQL & ", MedCenter = '"& Cstr(newstr(Request.Form("txtMedCenter"&objRS("CallID"))))&"'"
				strSQL = strSQL & ", Outcome = '"& Cstr(newstr(Request.Form("txtOutcome"&objRS("CallID"))))&"'"
				strSQL = strSQL & ", FoundLKDVia = '"& Cstr(newstr(Request.Form("txtFoundLKDVia"&objRS("CallID"))))&"'"
				strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS("CallID"))))&"'"


				'Set the Where clause
				strSQL = strSQL & " Where (CallID =" & objRS("CallID")&") "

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

		objRS.MoveNext
		Loop


	    objRS.Close
		Set objRS = Nothing

End If


IF Request.Form("Action") = "FindUpdate" Then



        Set objRS = Server.CreateObject("ADODB.Recordset")
		strSQL = "Select * from max_adm.LKDCalls   "
		objRS.Open strSQL, Oconn, 1, 3



		Do While not objRS.EOF

            If Request.Form("btnSubmit"&objRS("CallID")) = "Save" Then

				'Start building the SQL string to update insurance table
				strSQL = "UPDATE max_adm.LKDCalls SET "
				'Add the value to the SQL string
				strSQL = strSQL & "ReferralDate = '"& Cstr(Request.Form("txtReferralDate"&objRS("CallID"))) & "'"

	            If Len(Request.Form("txtAttempt1"&objRS("CallID")))>0 then
				strSQL = strSQL & ", Attempt1 = '"& Cstr(Request.Form("txtAttempt1"&objRS("CallID"))) & "'"
				    if Len(objRS("Attempt1Stamp"))>0 then
				    else
				    strSQL = strSQL & ", Attempt1Stamp = '"&Now()&"'"
				    end if
				Else
				strSQL = strSQL & ", Attempt1 = Null"
				End If

				If Len(Request.Form("txtAttempt2"&objRS("CallID")))>0 then
				strSQL = strSQL & ", Attempt2 = '"& Cstr(Request.Form("txtAttempt2"&objRS("CallID"))) & "'"
				    if Len(objRS("Attempt2Stamp"))>0 then
				    else
				    strSQL = strSQL & ", Attempt2Stamp = '"&Now()&"'"
				    end if
				Else
				strSQL = strSQL & ", Attempt2 = Null"
				End If

				strSQL = strSQL & ", LName = '"& Cstr(newstr(Request.Form("txtLName"&objRS("CallID"))))&"'"
				strSQL = strSQL & ", FName = '"& Cstr(newstr(Request.Form("txtFName"&objRS("CallID"))))&"'"
				strSQL = strSQL & ", Organ = '"& Cstr(newstr(Request.Form("txtOrgan"&objRS("CallID"))))&"'"
				strSQL = strSQL & ", MedCenter = '"& Cstr(newstr(Request.Form("txtMedCenter"&objRS("CallID"))))&"'"
				strSQL = strSQL & ", Outcome = '"& Cstr(newstr(Request.Form("txtOutcome"&objRS("CallID"))))&"'"
				strSQL = strSQL & ", FoundLKDVia = '"& Cstr(newstr(Request.Form("txtFoundLKDVia"&objRS("CallID"))))&"'"
				strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS("CallID"))))&"'"


				'Set the Where clause
				strSQL = strSQL & " Where (CallID =" & objRS("CallID")&") "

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

		objRS.MoveNext
		Loop


	    objRS.Close
		Set objRS = Nothing

End If	%>


<%If Request.Form("Action") = "Update" or Len(Request.Form("Action"))=0 Then%>
                    <form action="LKDCallLog.asp" method="post" name="frmUpdate" ID="Form1">
				Find Donor Firstname <input type=text name="txtFindFirstname" size=15 value=<%=Request.Form("txtFindFirstname") %>> and Lastname <input type=text name="txtFindLastname" size=15 value=<%=Request.Form("txtFindLastname") %>>
                    <input type=submit name=btnSubmit value="Find">
                    <input type="hidden" name="Action" value="FindUpdate">
					</form>
					<%
    End If


 If Request.Form("Action") = "Update" or Len(Request.Form("Action"))=0 Then%>

	        <p><b>LKD Calls</b></p>

					<form action="LKDCallLog.asp" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">



                    <Table border=1 >
                        <th bgcolor="#dbdbdb"></th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Initial Date<font color="Red">*</font></th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Lastname</th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Firstname</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Found out via</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Organ</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Center</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">1st Attempt</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">2nd Attempt</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Outcome</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Comments</font></th>
						<th>&nbsp;</th>
					<TR>
                        <td align="center"><input type=submit name=btnSubmitNew value="Save"></td>
					    <TD align="center"><input type=text name="txtNewReferralDate" size=8  onBlur="validate_date(this,'Initial Date')"  ></TD>
						<TD align="center"><input type=text name="txtNewLname" size=15 maxlength=50 ></TD>
						<TD align="center"><input type=text name="txtNewFname" size=15 maxlength=50 ></TD>
						<TD align="center"><Select name=txtNewFoundLKDVia >
											<Option >
											<Option >Print
											<Option >Television
											<Option >Magazine
											<Option >Facebook
											<Option >Linkedin
											<Option >Twitter
											<Option >MatchingDonor.com
											<Option >Family member
											<Option >Friend
											<Option >Significant other
											<Option >Acquaintance
											<Option >Other
											</Select></TD>
						<TD align="center"><Select name=txtNewOrgan>
											<Option>
											<Option>Kidney
											<Option>Liver
											</Select></TD>
						<TD align="center"><Select name=txtNewMedCenter >

											<Option >UWMC
											<Option >SCH
											</Select></TD>
						<TD align="center"><input type=text name="txtNewAttempt1" size=8 onBlur="validate_date(this,'Attempt1 Date')"  ></TD>
						<TD align="center"><input type=text name="txtNewAttempt2" size=8 onBlur="validate_date(this,'Attempt2 Date')"  ></TD>
						<TD align="center"><Select name=txtNewOutcome >
											<Option >
											<Option >No response
											<Option >R/O
											<Option >Info only
											<Option >Proceed with interview
											</Select></TD>

						<TD align="center"><textarea rows=2 cols=30 name="txtNewComments"></textarea></TD>
						<td>&nbsp;</td>
						</TR>

                   <% Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from max_adm.LKDCalls where ReferralDate>DateAdd(day,-30,'"&Date&"') order by ReferralDate desc, CallID desc "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3



						Do While not objRS.EOF%>

						<TR>
						<td <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %>  align="center"><input type=submit name="btnSubmit<%=objRS("CallID")%>" value="Save"></td>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><input type=text name="txtReferralDate<%=objRS("CallID")%>" size=8 onBlur="validate_date(this,'Initial Date')" value=<%=objRS("ReferralDate")%>></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><input type=text name="txtLname<%=objRS("CallID")%>" size=15 maxlength=50 value="<%=objRS("LName")%>"></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><input type=text name="txtFname<%=objRS("CallID")%>" size=15 maxlength=50 value="<%=objRS("FName")%>"></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><Select name="txtFoundLKDVia<%=objRS("CallID")%>" >
											<Option <% If objRS("FoundLKDVia")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("FoundLKDVia")="Print" Then Response.Write "Selected"%>>Print
											<Option <% If objRS("FoundLKDVia")="Television" Then Response.Write "Selected"%>>Television
											<Option <% If objRS("FoundLKDVia")="Magazine" Then Response.Write "Selected"%>>Magazine
											<Option <% If objRS("FoundLKDVia")="Facebook" Then Response.Write "Selected"%>>Facebook
											<Option <% If objRS("FoundLKDVia")="Linkedin" Then Response.Write "Selected"%>>Linkedin
											<Option <% If objRS("FoundLKDVia")="Twitter" Then Response.Write "Selected"%>>Twitter
											<Option <% If objRS("FoundLKDVia")="MatchingDonor.com" Then Response.Write "Selected"%>>MatchingDonor.com
											<Option <% If objRS("FoundLKDVia")="Family member" Then Response.Write "Selected"%>>Family member
											<Option <% If objRS("FoundLKDVia")="Friend" Then Response.Write "Selected"%>>Friend
											<Option <% If objRS("FoundLKDVia")="Significant other" Then Response.Write "Selected"%>>Significant other
											<Option <% If objRS("FoundLKDVia")="Acquaintance" Then Response.Write "Selected"%>>Acquaintance
											<Option <% If objRS("FoundLKDVia")="Other" Then Response.Write "Selected"%>>Other
											</Select></TD>
						<TD><Select name="txtOrgan<%=objRS("CallID")%>">
											<Option>
											<Option <%If objRS("Organ")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option <%If objRS("Organ")="Liver" Then Response.Write "Selected"%>>Liver
											</Select></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><Select name="txtMedCenter<%=objRS("CallID")%>" >
											<Option <% If objRS("MedCenter")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MedCenter")="UWMC" Then Response.Write "Selected"%>>UWMC
											<Option <% If objRS("MedCenter")="SCH" Then Response.Write "Selected"%>>SCH
											</Select></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><input type=text name="txtAttempt1<%=objRS("CallID")%>" size=8 onBlur="validate_date(this,'Attempt1 Date')" maxlength=50 value=<%=objRS("Attempt1")%>></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><input type=text name="txtAttempt2<%=objRS("CallID")%>" size=8 onBlur="validate_date(this,'Attempt2 Date')" maxlength=50 value=<%=objRS("Attempt2")%>></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><Select name="txtOutcome<%=objRS("CallID")%>" >
											<Option <% If objRS("Outcome")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Outcome")="No response" Then Response.Write "Selected"%>>No response
											<Option <% If objRS("Outcome")="R/O" Then Response.Write "Selected"%>>R/O
											<Option <% If objRS("Outcome")="Info only" Then Response.Write "Selected"%>>Info only
											<Option <% If objRS("Outcome")="Proceed with interview" Then Response.Write "Selected"%>>Proceed with interview
											</Select></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><textarea rows=2 cols=30 name="txtComments<%=objRS("CallID")%>"><%=objRS("Comments")%></textarea></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center">
						<% If Len(objRS("PatientID"))>0 then%>

						<%Else%>
						<%If Request.Form("Action") = "Update" or Len(Request.Form("Action"))=0 Then %>

						    <a target=_top href=<%=Session("max2Url")%>default.aspx?tab=&page=vbs/LKDInterview.asp?ID=<%=objRS("CallID")%>>Screening</a>
						<%end If %>
						<%End If%>
						                    </TD>

						</TR>
							<%objRS.MoveNext
							Loop

							objRS.Close
					Set objRS = Nothing%>

						</table>
                         </form>

    <% elseIf  Request.Form("btnSubmit") = "Preview" or Request.Form("Action") = "NoUpdate" then%>

                <p><b>LKD Donor Calls</b></p>

					<form action="LKDCallLog.asp" method=post name=frmDisplay>
					<input type="hidden" name="Action" value="NoUpdate">
					<input type="hidden" name="txtStartDate" value=<%=Request.Form("txtStartDate") %>>
					<input type="hidden" name="txtEndDate" value=<%=Request.Form("txtEndDate") %>>



					<%If Len(Request.Form("txtStartDate"))>0 and Len(Request.Form("txtEndDate"))>0 then
					    Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from max_adm.LKDCalls where ReferralDate between '"&Request.Form("txtStartDate")&"' and '"&Request.Form("txtEndDate")&"' order by ReferralDate desc, CallID desc "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3


					End If	%>

					<Table border=1 >
					    <th  bgcolor="#dbdbdb" ></th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Initial Date<font color="Red">*</font></th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Lastname</th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Firstname</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Found out via</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Center</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">1st Attempt</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">2nd Attempt</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Outcome</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Comments</font></th>
						<th>&nbsp;</th>

				 <%

						Do While not objRS.EOF%>

						<TR>
						<td <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><input type=submit name="btnSubmit<%=objRS("CallID")%>" value="Save"></td>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><input type=text name="txtReferralDate<%=objRS("CallID")%>" size=8 onBlur="validate_date(this,'Initial Date')" value=<%=objRS("ReferralDate")%>></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><input type=text name="txtLname<%=objRS("CallID")%>" size=15 maxlength=50 value="<%=objRS("LName")%>"></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><input type=text name="txtFname<%=objRS("CallID")%>" size=15 maxlength=50 value="<%=objRS("FName")%>"></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><Select name="txtFoundLKDVia<%=objRS("CallID")%>" >
											<Option <% If objRS("FoundLKDVia")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("FoundLKDVia")="Print" Then Response.Write "Selected"%>>Print
											<Option <% If objRS("FoundLKDVia")="Television" Then Response.Write "Selected"%>>Television
											<Option <% If objRS("FoundLKDVia")="Magazine" Then Response.Write "Selected"%>>Magazine
											<Option <% If objRS("FoundLKDVia")="Facebook" Then Response.Write "Selected"%>>Facebook
											<Option <% If objRS("FoundLKDVia")="Linkedin" Then Response.Write "Selected"%>>Linkedin
											<Option <% If objRS("FoundLKDVia")="Twitter" Then Response.Write "Selected"%>>Twitter
											<Option <% If objRS("FoundLKDVia")="MatchingDonor.com" Then Response.Write "Selected"%>>MatchingDonor.com
											<Option <% If objRS("FoundLKDVia")="Family member" Then Response.Write "Selected"%>>Family member
											<Option <% If objRS("FoundLKDVia")="Friend" Then Response.Write "Selected"%>>Friend
											<Option <% If objRS("FoundLKDVia")="Significant other" Then Response.Write "Selected"%>>Significant other
											<Option <% If objRS("FoundLKDVia")="Acquaintance" Then Response.Write "Selected"%>>Acquaintance
											<Option <% If objRS("FoundLKDVia")="Other" Then Response.Write "Selected"%>>Other
											</Select></TD>
						<TD><Select name="txtOrgan<%=objRS("CallID")%>">
											<Option>
											<Option <%If objRS("Organ")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option <%If objRS("Organ")="Liver" Then Response.Write "Selected"%>>Liver
											</Select></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><Select name="txtMedCenter<%=objRS("CallID")%>" >
											<Option <% If objRS("MedCenter")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MedCenter")="UWMC" Then Response.Write "Selected"%>>UWMC
											<Option <% If objRS("MedCenter")="SCH" Then Response.Write "Selected"%>>SCH
											</Select></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><input type=text name="txtAttempt1<%=objRS("CallID")%>" size=8 onBlur="validate_date(this,'Attempt1 Date')" maxlength=50 value=<%=objRS("Attempt1")%>></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><input type=text name="txtAttempt2<%=objRS("CallID")%>" size=8 onBlur="validate_date(this,'Attempt2 Date')" maxlength=50 value=<%=objRS("Attempt2")%>></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><Select name="txtOutcome<%=objRS("CallID")%>" >
											<Option <% If objRS("Outcome")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Outcome")="No response" Then Response.Write "Selected"%>>No response
											<Option <% If objRS("Outcome")="R/O" Then Response.Write "Selected"%>>R/O
											<Option <% If objRS("Outcome")="Info only" Then Response.Write "Selected"%>>Info only
											<Option <% If objRS("Outcome")="Proceed with interview" Then Response.Write "Selected"%>>Proceed with interview
											</Select></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><textarea rows=2 cols=30 name="txtComments<%=objRS("CallID")%>"><%=objRS("Comments")%></textarea></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center">

						                    </TD>

						</TR>
							<%objRS.MoveNext
							Loop

							objRS.Close
					Set objRS = Nothing%>

						</table>
                         </form>

   <% elseIf  Request.Form("btnSubmit") = "Find" or Request.Form("Action") = "FindUpdate" then%>

                <p><b>LKD Donor Calls</b></p>

					<form action="LKDCallLog.asp" method=post name=frmDisplay>
					<input type="hidden" name="Action" value="FindUpdate">
					<input type="hidden" name="txtFindFirstname" value=<%=Request.Form("txtFindFirstname") %>>
					<input type="hidden" name="txtFindLastname" value=<%=Request.Form("txtFindLastname") %>>

					<%

					if Len(Request.Form("txtFindLastname"))>0 and Len(Request.Form("txtFindFirstname"))>0 then

					    Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from max_adm.LKDCalls where LName like '%"&Request.Form("txtFindLastname")&"%' and FName like '%"&Request.Form("txtFindFirstname")&"%' order by LName, ReferralDate desc "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3

					Elseif Len(Request.Form("txtFindFirstname"))>0 then

					    Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from max_adm.LKDCalls where FName like '%"&Request.Form("txtFindFirstname")&"%' order by LName, ReferralDate desc "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3

					Elseif Len(Request.Form("txtFindLastname"))>0  then

					    Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from max_adm.LKDCalls where LName like '%"&Request.Form("txtFindLastname")&"%'  order by LName, ReferralDate desc "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3


					End If	%>

					<Table border=1 >
					    <th bgcolor="#dbdbdb"></th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Initial Date<font color="Red">*</font></th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Lastname</th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Firstname</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Found out via</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Center</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">1st Attempt</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">2nd Attempt</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Outcome</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Comments</font></th>
						<th>&nbsp;</th>

				 <%

						Do While not objRS.EOF%>

						<TR>
						<td <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><input type=submit name="btnSubmit<%=objRS("CallID")%>" value="Save"></td>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><input type=text name="txtReferralDate<%=objRS("CallID")%>" size=8 onBlur="validate_date(this,'Initial Date')" value=<%=objRS("ReferralDate")%>></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><input type=text name="txtLname<%=objRS("CallID")%>" size=15 maxlength=50 value="<%=objRS("LName")%>"></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><input type=text name="txtFname<%=objRS("CallID")%>" size=15 maxlength=50 value="<%=objRS("FName")%>"></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><Select name="txtFoundLKDVia<%=objRS("CallID")%>" >
											<Option <% If objRS("FoundLKDVia")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("FoundLKDVia")="Print" Then Response.Write "Selected"%>>Print
											<Option <% If objRS("FoundLKDVia")="Television" Then Response.Write "Selected"%>>Television
											<Option <% If objRS("FoundLKDVia")="Magazine" Then Response.Write "Selected"%>>Magazine
											<Option <% If objRS("FoundLKDVia")="Facebook" Then Response.Write "Selected"%>>Facebook
											<Option <% If objRS("FoundLKDVia")="Linkedin" Then Response.Write "Selected"%>>Linkedin
											<Option <% If objRS("FoundLKDVia")="Twitter" Then Response.Write "Selected"%>>Twitter
											<Option <% If objRS("FoundLKDVia")="MatchingDonor.com" Then Response.Write "Selected"%>>MatchingDonor.com
											<Option <% If objRS("FoundLKDVia")="Family member" Then Response.Write "Selected"%>>Family member
											<Option <% If objRS("FoundLKDVia")="Friend" Then Response.Write "Selected"%>>Friend
											<Option <% If objRS("FoundLKDVia")="Significant other" Then Response.Write "Selected"%>>Significant other
											<Option <% If objRS("FoundLKDVia")="Acquaintance" Then Response.Write "Selected"%>>Acquaintance
											<Option <% If objRS("FoundLKDVia")="Other" Then Response.Write "Selected"%>>Other
											</Select></TD>
						<TD><Select name="txtOrgan<%=objRS("CallID")%>">
											<Option>
											<Option <%If objRS("Organ")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option <%If objRS("Organ")="Liver" Then Response.Write "Selected"%>>Liver
											</Select></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><Select name="txtMedCenter<%=objRS("CallID")%>" >
											<Option <% If objRS("MedCenter")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MedCenter")="UWMC" Then Response.Write "Selected"%>>UWMC
											<Option <% If objRS("MedCenter")="SCH" Then Response.Write "Selected"%>>SCH
											</Select></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><input type=text name="txtAttempt1<%=objRS("CallID")%>" size=8 onBlur="validate_date(this,'Attempt1 Date')" maxlength=50 value=<%=objRS("Attempt1")%>></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><input type=text name="txtAttempt2<%=objRS("CallID")%>" size=8 onBlur="validate_date(this,'Attempt2 Date')" maxlength=50 value=<%=objRS("Attempt2")%>></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><Select name="txtOutcome<%=objRS("CallID")%>" >
											<Option <% If objRS("Outcome")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Outcome")="No response" Then Response.Write "Selected"%>>No response
											<Option <% If objRS("Outcome")="R/O" Then Response.Write "Selected"%>>R/O
											<Option <% If objRS("Outcome")="Info only" Then Response.Write "Selected"%>>Info only
											<Option <% If objRS("Outcome")="Proceed with interview" Then Response.Write "Selected"%>>Proceed with interview
											</Select></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center"><textarea rows=2 cols=30 name="txtComments<%=objRS("CallID")%>"><%=objRS("Comments")%></textarea></TD>
						<TD <%if (Len(objRS("Outcome"))=0 or ISNULL(Len(objRS("Outcome")))) and  ISNULL(objRS("Attempt1")) then response.write "bgcolor=#D5F3D8" else if Len(objRS("Outcome"))=0  then response.write "bgcolor=#D5DCF3" %> align="center">

						                    </TD>

						</TR>
							<%objRS.MoveNext
							Loop

							objRS.Close
					Set objRS = Nothing%>

						</table>
                         </form>

    <%End If%>


<%If Request.Form("Action") = "Update" or Len(Request.Form("Action"))=0 Then%>
                    <form action="LKDCallLog.asp" method="post" name="frmUpdate" ID="Form2">
				Calls From <input type="text" name="txtStartDate" size=9 onBlur="validate_date(this,'Start Date')" ID="Text7">
				To <input type="text" name="txtEndDate" size=9 onBlur="validate_date(this,'End Date')"  ID="Text8">
					<input type="hidden" name="Action" value="NoUpdate">
					<input type=submit name="btnSubmit" value="Preview" >
					</form>
					<%
    End If

					oConn.Close
					Set oConn = Nothing
		%>


					</p>

					</td>
			</tr>
		</table>
	</body>

</html>







