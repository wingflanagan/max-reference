<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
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

// End script hiding -->

</script>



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
					Dim strSQL3
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim objParm4
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim EducationID
					Dim maxnum					
					Dim adParamInput
					Dim objFSO
					Dim strData
					Dim strData1
					Dim objFile
					Dim patno
					Dim NewFile
					Dim PeopleAtEdu
					Dim iFileCounter
					Dim TextComp
					Dim note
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
					objCmd2.CommandText = "qpagePatientDonorEducation"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "EduID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("EduID")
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
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")


' *******************************************************************************************************
' * Step1: Display the Education data of a selected Donor from Nursing.asp screen
' *******************************************************************************************************
		If Request.Form("NewAction") = "SEND Note"  Then
				patno = "U"&Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")
				If objRS2("EducationType")="Hosp Discharge Teaching" then
				saveNote Mid(patno,1,8),Request.Form("txtSaveNote"),"DISCHINST^flex","Transplant Services",objRS2("EducationDate"),"","","","","",""
				Else
				saveNote Mid(patno,1,8),Request.Form("txtSaveNote"),"PIEOUTPT^flex","Transplant Services",objRS2("EducationDate"),"","","","","",""
				ENd If
		End If

			If Request.Form("Action") = "Save" or  Request.Form("Action") = "Check-all" or Request.Form("Action") = "Save and Authenticate"  Then
					'Set required variables
					adCmdText = 1
					
					If Len(Request.QueryString("EduID"))=0 then 
					
					    'Start building the SQL string
						strInsert = "Insert into NursingEducation (PatientID, EducationDate"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(Request.Form("txtEducationDate"))&"' "

						strInsert = strInsert & ", EducationType"
						strValues = strValues &", 'Outpatient Education' "
					
										
						strInsert = strInsert & ", Program "
						strValues = strValues &", 'Kidney Living Donor' "

						strInsert = strInsert & ", NurseID"
						strValues = strValues &", " & Cstr(Request.Form("txtNurseID"))
										
						
						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						
						
						'Get autonumber field value of record just inserted
						strSQL="SELECT Max(EduID) AS maxnum FROM NursingEducation"
						Set objRS1 = oConn.Execute(strSQL)
						maxnum = objRS1("maxnum").Value
						objRS1.Close
						Set objRS1 = Nothing
						
						
						'Close and dereference database objects
						Set objCmd = Nothing
						
						
						
						'Start building the SQL string
						strInsert = "Insert into max_adm.NursingDonorEdu (EduID"
						strValues = "Values (" &maxnum
					
																	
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
						
					    
					    EducationID = maxnum
					Else    
					    EducationID = Request.QueryString("EduID")
					End If
					
					If Request.Form("Action") = "Save and Authenticate" then
					    if  Request.Form("txtLifestyleCareForm") = 1 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Lifestyle and Medical Care Recommendations','" & Cstr(Request.Form("txtEducationDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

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
					    
					     if  Request.Form("txtNonDirectForm") = 1 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Non-directed Agreement form','" & Cstr(Request.Form("txtEducationDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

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
					    
					    if  Request.Form("txtUNOSInfoForm") = 1 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'UNOS Information Document','" & Cstr(Request.Form("txtEducationDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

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
					    
					    if  Request.Form("txtNKRAgreemtForm") = 1 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'NKR Agreement','" & Cstr(Request.Form("txtEducationDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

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
					    
					    if  Request.Form("txtSRTRData") = 1 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'SRTR Data','" & Cstr(Request.Form("txtEducationDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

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
					    
					    if  Request.Form("txtSelectionCriteriaForm") = 1 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Selection Criteria','" & Cstr(Request.Form("txtEducationDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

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
					    
					    if  Request.Form("txtAgreeMedicalEvalForm") = 1 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Patient Agreement for Medical Evaluation','" & Cstr(Request.Form("txtEducationDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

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
					    
					    if  Request.Form("txtNephrectomyForm") = 1 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Patient Agreement for Donor Procedure','" & Cstr(Request.Form("txtEducationDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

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
					    
					    if  Request.Form("txtElevatedRiskForm") = 1 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Elevated Risk for Viral Transmission Form','" & Cstr(Request.Form("txtEducationDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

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
					
					End IF
					

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE NursingEducation SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					If Len(Request.Form("txtEducationDate"))=0 Then
						strSQL = strSQL & ", EducationDate = Null"
					Else
						strSQL = strSQL & ", EducationDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtEducationDate")) & "'"
					End If
					strSQL = strSQL & ", NurseID = '" &Cstr(Request.Form("txtNurseID")) & "' "
					strSQL = strSQL & ", EducationTime = '" &Cstr(Request.Form("txtEducationTime")) & "' "
					strSQL = strSQL & ", EducationMinutes = '" &Cstr(Request.Form("txtEducationMinutes")) & "' "
                    strSQL = strSQL & ", EducationFormat = '" &Cstr(Request.Form("txtEducationFormat")) & "' "

					strSQL = strSQL & ", Comments = '" &Cstr(Request.Form("txtComments")) & "' "

					If Request.Form("txtNoOneatEdu") = 1 Then
					strSQL = strSQL & ", NoOneatEdu = 1 "
					Else
					strSQL = strSQL & ", NoOneatEdu = 0 "
					End If

					If Request.Form("txtSpouseatEdu") = 1 Then
					strSQL = strSQL & ", SpouseatEdu = 1 "
					Else
					strSQL = strSQL & ", SpouseatEdu = 0 "
					End If
					strSQL = strSQL & ", SpouseEdu = '" &Cstr(Request.Form("txtSpouseEdu")) & "' "
					If Request.Form("txtMotheratEdu") = 1 Then
					strSQL = strSQL & ", MotheratEdu = 1 "
					Else
					strSQL = strSQL & ", MotheratEdu = 0 "
					End If
					strSQL = strSQL & ", MotherEdu = '" &Cstr(Request.Form("txtMotherEdu")) & "' "

					If Request.Form("txtFatheratEdu") = 1 Then
					strSQL = strSQL & ", FatheratEdu = 1 "
					Else
					strSQL = strSQL & ", FatheratEdu = 0 "
					End If
					strSQL = strSQL & ", FatherEdu = '" &Cstr(Request.Form("txtFatherEdu")) & "' "

					If Request.Form("txtSonatEdu") = 1 Then
					strSQL = strSQL & ", SonatEdu = 1 "
					Else
					strSQL = strSQL & ", SonatEdu = 0 "
					End If
					strSQL = strSQL & ", SonEdu = '" &Cstr(Request.Form("txtSonEdu")) & "' "

					If Request.Form("txtDaughteratEdu") = 1 Then
					strSQL = strSQL & ", DaughteratEdu = 1 "
					Else
					strSQL = strSQL & ", DaughteratEdu = 0 "
					End If
					strSQL = strSQL & ", DaughterEdu = '" &Cstr(Request.Form("txtDaughterEdu")) & "' "

					If Request.Form("txtInterpreteratEdu") = 1 Then
					strSQL = strSQL & ", InterpreteratEdu = 1 "
					Else
					strSQL = strSQL & ", InterpreteratEdu = 0 "
					End If
					strSQL = strSQL & ", InterpreterEdu = '" &Cstr(Request.Form("txtInterpreterEdu")) & "' "



					If Request.Form("txtOtheratEdu") = 1 Then
					strSQL = strSQL & ", OtheratEdu = 1 "
					Else
					strSQL = strSQL & ", OtheratEdu = 0 "
					End If
					strSQL = strSQL & ", OtherEdu = '" &Cstr(Request.Form("txtOtherEdu")) & "' "

					If Request.Form("Action") = "Save and Authenticate"  then
						strSQL = strSQL & ", EduAuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
						strSQL = strSQL & ", EduAuthenticatedDate = '"&Date &" "&Time&"'"
						strSQL = strSQL & ", EduUpdates = " &Cint(Request.Form("txtEduUpdates") + 1)
					End If


					'Set the Where clause
					strSQL = strSQL & " Where (EduID =" &EducationID&") "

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
				strSQL = "UPDATE max_adm.NursingDonorEdu SET "

					'Add the value to the SQL string
					strSQL = strSQL & " EduID = "&EducationID& " "
					If Request.Form("txtProtocol") = 1 Then
					strSQL = strSQL & ", Protocol = 1 "
					Else
					strSQL = strSQL & ", Protocol = 0 "
					End If
					If Request.Form("txtWUReceived") = 1 Then
					strSQL = strSQL & ", WUReceived = 1 "
					Else
					strSQL = strSQL & ", WUReceived = 0 "
					End If
					If Request.Form("txtAddWURequired") = 1 Then
					strSQL = strSQL & ", AddWURequired = 1 "
					Else
					strSQL = strSQL & ", AddWURequired = 0 "
					End If


					If Request.Form("txtResponsibilityDonor") = 1 Then
					strSQL = strSQL & ", ResponsibilityDonor = 1 "
					Else
					strSQL = strSQL & ", ResponsibilityDonor = 0 "
					End If

					If Request.Form("txtFinance") = 1 Then
					strSQL = strSQL & ", Finance = 1 "
					Else
					strSQL = strSQL & ", Finance = 0 "
					End If
					If Request.Form("txtContactForQuestion") = 1 Then
					strSQL = strSQL & ", ContactForQuestion = 1 "
					Else
					strSQL = strSQL & ", ContactForQuestion = 0 "
					End If

					If Request.Form("txtRecipientOptions") = 1 Then
					strSQL = strSQL & ", RecipientOptions = 1 "
					Else
					strSQL = strSQL & ", RecipientOptions = 0 "
					End If

					If Request.Form("txtNephrectomyForm") = 1 Then
					strSQL = strSQL & ", NephrectomyForm = 1 "
					Else
					strSQL = strSQL & ", NephrectomyForm = 0 "
					End If
					
					If Request.Form("txtElevatedRiskForm") = 1 Then
					strSQL = strSQL & ", ElevatedRiskForm = 1 "
					Else
					strSQL = strSQL & ", ElevatedRiskForm = 0 "
					End If

					If Request.Form("txtLifestyleCareForm") = 1 Then
					strSQL = strSQL & ", LifestyleCareForm = 1 "
					Else
					strSQL = strSQL & ", LifestyleCareForm = 0 "
					End If
					
					If Request.Form("txtLifestyleCareFormReview") = 1 Then
					strSQL = strSQL & ", LifestyleCareFormReview = 1 "
					Else
					strSQL = strSQL & ", LifestyleCareFormReview = 0 "
					End If
					
					If Request.Form("txtNonDirectForm") = 1 Then
					strSQL = strSQL & ", NonDirectForm = 1 "
					Else
					strSQL = strSQL & ", NonDirectForm = 0 "
					End If
					
					If Request.Form("txtUNOSInfoForm") = 1 Then
					strSQL = strSQL & ", UNOSInfoForm= 1 "
					Else
					strSQL = strSQL & ", UNOSInfoForm = 0 "
					End If
					
					If Request.Form("txtNKRAgreemtForm") = 1 Then
					strSQL = strSQL & ", NKRAgreemtForm= 1 "
					Else
					strSQL = strSQL & ", NKRAgreemtForm = 0 "
					End If
					
					If Request.Form("txtSRTRData") = 1 Then
					strSQL = strSQL & ", SRTRData= 1 "
					Else
					strSQL = strSQL & ", SRTRData = 0 "
					End If

					If Request.Form("txtSelectionCriteriaForm") = 1 Then
					strSQL = strSQL & ", SelectionCriteriaForm = 1 "
					Else
					strSQL = strSQL & ", SelectionCriteriaForm = 0 "
					End If

					If Request.Form("txtAgreeMedicalEvalForm") = 1 Then
					strSQL = strSQL & ", AgreeMedicalEvalForm = 1 "
					Else
					strSQL = strSQL & ", AgreeMedicalEvalForm = 0 "
					End If

					If Request.Form("txtClinicLocation") = 1 Then
					strSQL = strSQL & ", ClinicLocation = 1 "
					Else
					strSQL = strSQL & ", ClinicLocation = 0 "
					End If

					If Request.Form("txtFUAppoint") = 1 Then
					strSQL = strSQL & ", FUAppoint = 1 "
					Else
					strSQL = strSQL & ", FUAppoint = 0 "
					End If
					If Request.Form("txtNopostDriving") = 1 Then
					strSQL = strSQL & ", NopostDriving = 1 "
					Else
					strSQL = strSQL & ", NopostDriving = 0 "
					End If

					If Request.Form("txtEmergencyNum") = 1 Then
					strSQL = strSQL & ", EmergencyNum = 1 "
					Else
					strSQL = strSQL & ", EmergencyNum = 0 "
					End If

					If Request.Form("txtAppointLine") = 1 Then
					strSQL = strSQL & ", AppointLine = 1 "
					Else
					strSQL = strSQL & ", AppointLine = 0 "
					End If

					If Request.Form("txtReadmission") = 1 Then
					strSQL = strSQL & ", Readmission = 1 "
					Else
					strSQL = strSQL & ", Readmission = 0 "
					End If



					If Request.Form("txtTemperature") = 1 Then
					strSQL = strSQL & ", Temperature = 1 "
					Else
					strSQL = strSQL & ", Temperature = 0 "
					End If


					If Request.Form("txtVomiting") = 1 Then
					strSQL = strSQL & ", Vomiting = 1 "
					Else
					strSQL = strSQL & ", Vomiting = 0 "
					End If

					If Request.Form("txtNotKeepingMeds") = 1 Then
					strSQL = strSQL & ", NotKeepingMeds = 1 "
					Else
					strSQL = strSQL & ", NotKeepingMeds = 0 "
					End If
					If Request.Form("txtWoundCare") = 1 Then
					strSQL = strSQL & ", WoundCare = 1 "
					Else
					strSQL = strSQL & ", WoundCare = 0 "
					End If

					If Request.Form("txtAcuteAbdPain") = 1 Then
					strSQL = strSQL & ", AcuteAbdPain = 1 "
					Else
					strSQL = strSQL & ", AcuteAbdPain = 0 "
					End If

					If Request.Form("txtConditionChange") = 1 Then
					strSQL = strSQL & ", ConditionChange = 1 "
					Else
					strSQL = strSQL & ", ConditionChange = 0 "
					End If

					If Request.Form("txtUrinationPain") = 1 Then
					strSQL = strSQL & ", UrinationPain = 1 "
					Else
					strSQL = strSQL & ", UrinationPain = 0 "
					End If

					If Request.Form("txtShortBreath") = 1 Then
					strSQL = strSQL & ", ShortBreath = 1 "
					Else
					strSQL = strSQL & ", ShortBreath = 0 "
					End If

					If Request.Form("txtNeuroComplaints") = 1 Then
					strSQL = strSQL & ", NeuroComplaints = 1 "
					Else
					strSQL = strSQL & ", NeuroComplaints = 0 "
					End If

					If Request.Form("txtNoOTC") = 1 Then
					strSQL = strSQL & ", NoOTC = 1 "
					Else
					strSQL = strSQL & ", NoOTC = 0 "
					End If

					If Request.Form("txtBowelReg") = 1 Then
					strSQL = strSQL & ", BowelReg = 1 "
					Else
					strSQL = strSQL & ", BowelReg = 0 "
					End If

					If Request.Form("txtNoNonSteroids") = 1 Then
					strSQL = strSQL & ", NoNonSteroids = 1 "
					Else
					strSQL = strSQL & ", NoNonSteroids = 0 "
					End If

					If Request.Form("txtNarcotics") = 1 Then
					strSQL = strSQL & ", Narcotics = 1 "
					Else
					strSQL = strSQL & ", Narcotics = 0 "
					End If



					If Request.Form("txtHandWash") = 1 Then
					strSQL = strSQL & ", HandWash = 1 "
					Else
					strSQL = strSQL & ", HandWash = 0 "
					End If

					If Request.Form("txtBPandTemp") = 1 Then
					strSQL = strSQL & ", BPandTemp = 1 "
					Else
					strSQL = strSQL & ", BPandTemp = 0 "
					End If

					If Request.Form("txtShowerWound") = 1 Then
					strSQL = strSQL & ", ShowerWound = 1 "
					Else
					strSQL = strSQL & ", ShowerWound = 0 "
					End If

					If Request.Form("txtExercise") = 1 Then
					strSQL = strSQL & ", Exercise = 1 "
					Else
					strSQL = strSQL & ", Exercise = 0 "
					End If

					If Request.Form("txtSexActivity") = 1 Then
					strSQL = strSQL & ", SexActivity = 1 "
					Else
					strSQL = strSQL & ", SexActivity = 0 "
					End If

					If Request.Form("txtLifting") = 1 Then
					strSQL = strSQL & ", Lifting = 1 "
					Else
					strSQL = strSQL & ", Lifting = 0 "
					End If

					If Request.Form("txtWhenCall911") = 1 Then
					strSQL = strSQL & ", WhenCall911 = 1 "
					Else
					strSQL = strSQL & ", WhenCall911 = 0 "
					End If

					If Request.Form("txtClinicFreq") = 1 Then
					strSQL = strSQL & ", ClinicFreq = 1 "
					Else
					strSQL = strSQL & ", ClinicFreq = 0 "
					End If

					If Request.Form("txtBringtoFUclinic") = 1 Then
					strSQL = strSQL & ", BringtoFUclinic = 1 "
					Else
					strSQL = strSQL & ", BringtoFUclinic = 0 "
					End If
					If Request.Form("txtDischargeForm") = 1 Then
					strSQL = strSQL & ", DischargeForm = 1 "
					Else
					strSQL = strSQL & ", DischargeForm = 0 "
					End If
					
					If Request.Form("txtLocalProvider") = 1 Then
					strSQL = strSQL & ", LocalProvider = 1 "
					Else
					strSQL = strSQL & ", LocalProvider = 0 "
					End If
					
					If Request.Form("txtLocalSchedule") = 1 Then
					strSQL = strSQL & ", LocalSchedule = 1 "
					Else
					strSQL = strSQL & ", LocalSchedule = 0 "
					End If
					
					If Request.Form("txtFUAppoint3mo") = 1 Then
					strSQL = strSQL & ", FUAppoint3mo = 1 "
					Else
					strSQL = strSQL & ", FUAppoint3mo = 0 "
					End If
					
					If Request.Form("txtFUAppoint6mo") = 1 Then
					strSQL = strSQL & ", FUAppoint6mo = 1 "
					Else
					strSQL = strSQL & ", FUAppoint6mo = 0 "
					End If
					
					If Request.Form("txtFUAppointYear") = 1 Then
					strSQL = strSQL & ", FUAppointYear = 1 "
					Else
					strSQL = strSQL & ", FUAppointYear = 0 "
					End If
					
					If Request.Form("txtNoNSAIDS") = 1 Then
					strSQL = strSQL & ", NoNSAIDS = 1 "
					Else
					strSQL = strSQL & ", NoNSAIDS = 0 "
					End If
					
										
					If Request.Form("txtLifestyleChanges") = 1 Then
					strSQL = strSQL & ", LifestyleChanges = 1 "
					Else
					strSQL = strSQL & ", LifestyleChanges = 0 "
					End If
					
										
					If Request.Form("txtDonorSurvey") = 1 Then
					strSQL = strSQL & ", DonorSurvey = 1 "
					Else
					strSQL = strSQL & ", DonorSurvey = 0 "
					End If
					
					If Request.Form("txtROItoPCP") = 1 Then
					strSQL = strSQL & ", ROItoPCP = 1 "
					Else
					strSQL = strSQL & ", ROItoPCP = 0 "
					End If
					
					If Request.Form("txtROItoUW") = 1 Then
					strSQL = strSQL & ", ROItoUW = 1 "
					Else
					strSQL = strSQL & ", ROItoUW = 0 "
					End If


					strSQL = strSQL & ", SpecIssues = '"& Cstr(newstr(Request.Form("txtSpecIssues"))) & "'"
					strSQL = strSQL & ", BarriersTx = '"& Cstr(newstr(Request.Form("txtBarriersTx"))) & "'"
					'Set the Where clause
					strSQL = strSQL & " Where (EduID =" &EducationID&") "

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
        
                    objRS2.Close
	            	Set objRS2 = Nothing
		           Set objParm2 = Nothing
		           Set objCmd2 = Nothing
        
	

					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientDonorEducation"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "EduID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("EduID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
				
				
				
				End If


				If Request.Form("Action") = "Save and Authenticate"  Then


'******************************************************************************************************************
'Here below create the authenticated document to upload to Mind/ORCA with Orcaflex
'
'******************************************************************************************************************
						%>

						<form action="nursingDonorEducation.asp?EduID=<%=objRS2("EduID")%>&ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString("VID")%>" method=post name=frmDisplay ID="Form1">
						<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO MINDSCAPE</b></font>
							<input type=submit name="NewAction" value="SEND Note" ID="Submit16">
					<br><br>

					<%

					If objRS2("EduAuthenticatedBy")=objRS2("EmployFName")&" "& objRS2("EmployLName") and objRS2("EducationType")="Pre-tx Workup Education" then

							'File name and path we are creating/writing to
							patno = "U"&Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

							note = "<html>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
							note = note & "<br>Nurse Education Note: "&objRS2("Program")&" Pre-Op Work-Up Education"
							note = note & "<br>Date/Time: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")

							PeopleAtEdu=""
							If objRS2("SpouseatEdu") then  PeopleAtEdu = " and spouse, "&objRS2("SpouseEdu")
							If objRS2("MotheratEdu") then PeopleAtEdu = PeopleAtEdu&" and mother, "&objRS2("MotherEdu")
							If objRS2("FatheratEdu") then PeopleAtEdu = PeopleAtEdu&" and father, "&objRS2("FatherEdu")
							If objRS2("SonatEdu") then PeopleAtEdu = PeopleAtEdu&" and son(s), "&objRS2("SonEdu")
							If objRS2("DaughteratEdu") then PeopleAtEdu = PeopleAtEdu&" and daughter(s), "&objRS2("DaughterEdu")
							If objRS2("InterpreteratEdu") then PeopleAtEdu = PeopleAtEdu&" and Interpreter, "&objRS2("InterpreterEdu")
							If objRS2("OtheratEdu") then PeopleAtEdu = PeopleAtEdu&" and other(s), "&objRS2("OtherEdu")

							 If objRS2("EducationFormat")="in person" then 
							    note = note & "<p>Today, I spent "&objRS2("EducationMinutes")&" minutes discussing organ donation in person with "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu&"."
                            End If
						
							    
							If objRS2("EducationFormat")="by telephone" then 
							    note = note & "<p>Today, I spent "&objRS2("EducationMinutes")&" minutes discussing organ donation on the telephone with "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu&"."
                            End If
                            
                            If objRS2("EducationFormat")="by email" then 
							    note = note & "<p>Today, I spent "&objRS2("EducationMinutes")&" minutes discussing organ donation by email with "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu&"."
                            End If
                            
                            If objRS2("EducationFormat")="by mailing letter" then 
							    note = note & "<p>Today, I mailed to "&objRS2("FirstName")&" "& objRS2("LastName")&" educational information regarding organ donation."
                            End If
                            
							TextComp = ""
							If objRS2("Protocol") then TextComp = " protocol for donor work up"
							If objRS2("WUReceived") then TextComp = TextComp&", work up received"
							If objRS2("AddWURequired") then TextComp = TextComp&", additional work up required"
							If objRS2("ResponsibilityDonor") then TextComp = TextComp&", responsibilities after donation"
							If objRS2("Finance") then TextComp = TextComp&", financial implications"
							If objRS2("ContactForQuestion") then TextComp = TextComp&", who to contact with questions"
							If objRS2("RecipientOptions") then TextComp = TextComp&", options for the recipient"


							note = note & "<p>I addressed"& TextComp&"."
							If objRS2("LifestyleCareForm")  then note = note & "<p>The Lifestyle and Medical Care Recommendations form"
							If objRS2("NephrectomyForm")  then note = note & ", the Patient Acknowledgment for Donor Procedure form"
							If objRS2("SelectionCriteriaForm")  then note = note & ", the Selection Criteria form"
							If objRS2("NonDirectForm")  then note = note & ", the Non-Directed Acknowledgment form"
							If objRS2("UNOSInfoForm")  then note = note & ", the UNOS Information document"
							If objRS2("NKRAgreemtForm")  then note = note & ", the NKR Acknowledgment document"
							If objRS2("SRTRData")  then note = note & ", the SRTR Data for "&objRS2("Program")
							If objRS2("ElevatedRiskForm")  then note = note & ", the Elevated Risk for Viral Transmission Form"
							If objRS2("AgreeMedicalEvalForm")  then note = note & " and the Patient Acknowledgment for Medical Evaluation forms "
							If objRS2("NephrectomyForm") or objRS2("LifestyleCareForm") or objRS2("UNOSInfoForm") or objRS2("NKRAgreemtForm") or objRS2("SRTRData") or objRS2("SelectionCriteriaForm") or objRS2("AgreeMedicalEvalForm") or objRS2("ElevatedRiskForm") then note = note & "were given to the patient. The patient read the forms and signed them. Copies were given to the patient for his/her records."
							If Len(objRS2("SpecIssues"))>0 then note = note & "<p>We discussed "&objRS2("SpecIssues")&"."
							If Len(objRS2("BarriersTx"))>0 then note = note & "<p>We discussed "&objRS2("BarriersTx")&"."

							If Len(objRS2("Comments"))>0  then note = note & "<p>"&objRS2("Comments")
							TextComp=""


							note = note & "<p>This information was provided by: <br><br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")&"."
							note = note & "<br>"&objRS2("Title")
							note = note & "<br>University of Washington Medical Center"
							note = note & "<br></html>"
							response.Write note

						End If
						If objRS2("EduAuthenticatedBy")=objRS2("EmployFName")&" "& objRS2("EmployLName") and objRS2("EducationType")="Hosp Discharge Teaching" then

							'File name and path we are creating/writing to
							patno = "U"&Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

							note = "<html>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")&"<br>UWMC Transplant Program - Inpatient Record"
							note = note & "<br>Nurse Education Note: "&objRS2("Program")&" Hospital Discharge Teaching"
							note = note & "<br>Date/Time: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")

							PeopleAtEdu=""
							If objRS2("SpouseatEdu") then  PeopleAtEdu = " and spouse, "&objRS2("SpouseEdu")
							If objRS2("MotheratEdu") then PeopleAtEdu = PeopleAtEdu&" and mother, "&objRS2("MotherEdu")
							If objRS2("FatheratEdu") then PeopleAtEdu = PeopleAtEdu&" and father, "&objRS2("FatherEdu")
							If objRS2("SonatEdu") then PeopleAtEdu = PeopleAtEdu&" and son(s), "&objRS2("SonEdu")
							If objRS2("DaughteratEdu") then PeopleAtEdu = PeopleAtEdu&" and daughter(s), "&objRS2("DaughterEdu")
							If objRS2("InterpreteratEdu") then PeopleAtEdu = PeopleAtEdu&" and Interpreter, "&objRS2("InterpreterEdu")
							If objRS2("OtheratEdu") then PeopleAtEdu = PeopleAtEdu&" and other(s), "&objRS2("OtherEdu")

							note = note & "<p>To insure a safe discharge and good outcome, I spent "&objRS2("EducationMinutes")&" minutes on "&objRS2("EducationDate")&"  with "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu&" discussing the Discharge Recommendations for "&objRS2("Program")&"s. "
							If objRS2("ClinicLocation") then note = note & "<br><br>I discussed the location of Transplant Clinic in the Medical-Specialty Center and the timing of the 1st clinic appointment. "
							If objRS2("FUAppoint") then note = note & "How to make follow-up appointments was reviewed."

							If objRS2("AppointLine") then note = note & "<br><br>I discussed telephone contacts including Transplant Coordinator office telephone numbers. "
							If objRS2("EmergencyNum") and objRS2("Readmission") then note = note & "<br><br>We reviewed what are the appropriate uses of the Transplant Coordinator on call line, who to contact in case of an emergency, use of the paging operator, readmissions and the use of the emergency room. "

							If objRS2("NopostDriving") then note = note & "The patient was informed that there is no driving for a few weeks secondary to narcotic use and safety post operation."


							if objRS2("Temperature") then note = note & "<br><br>I discussed patient warning signs to be aware of in order to update their coordinator or On-Call staff about including temperatures greater than 101, "
							If objRS2("NotKeepingMeds") then note = note & "inability to keep their medications down, "
							If objRS2("WoundCare") then note = note & "wound care, "
							If objRS2("UrinationPain") then note = note & "inability to void or painful urination, "
							If objRS2("ShortBreath") then note = note & "shortness of breath, "
							If objRS2("Vomiting") then note = note & "vomiting or diarrhea greater than 24 hours, "
							If objRS2("AcuteAbdPain") then note = note & "acute abdominal pain, "
							If objRS2("ConditionChange") then note = note & "sudden changes in condition, "
							If objRS2("BowelReg") then note = note & "constipation, "
							If objRS2("NeuroComplaints") then note = note & "neurological complaints of new onset of worsening severity, "
							If objRS2("WhenCall911") then note = note & "and when to call 911. "


							if objRS2("NoOTC")  then note = note & "<br><br>I discussed the avoidance of herbal supplements and OTC drugs, "
							If objRS2("NoNonSteroids") then note = note & "no use of non-steroidals. "
							If objRS2("Narcotics") then note = note & "I discussed how to obtain refill of narcotics. "

							if objRS2("HandWash") then note = note & "<br><br>I discussed the coordination of the activities of daily living, hand washing, "
							If objRS2("ShowerWound") then note = note & "daily bathing and incision care. "
							If objRS2("BPandTemp") then note = note & "The discussion included taking twice daily blood pressures and temperatures. "
							If objRS2("SexActivity") then note = note & "We discussed sexual activity "
							If objRS2("Lifting") then note = note &"and no lifting greater than 10-15 lbs. "


							if objRS2("Exercise") then note = note & "<br><br>I discussed the need to be out of the house three times per day walking and increasing the patient's endurance."

							if objRS2("ClinicFreq") then note = note & "<br><br>I discussed the potential frequency of clinic appointments and laboratory testing. We discussed when and where their first clinic appointment will occur. "
							If objRS2("BringtoFUclinic") then note = note & "We reviewed what they are required to bring with them each time he/she comes to the clinic including the medication list, medication box, vital signs records and breakfast snacks."

							If Len(objRS2("SpecIssues"))>0 then note = note & "<p>We discussed "&objRS2("SpecIssues")&"."

							note = note & "<br><br>The patient and caregivers verbalized understanding of their medication regime, laboratory and clinic schedules, potential complications to be aware of and how to reach staff in case of emergency. The patient and caregivers stated that they felt safe to be discharged at this time. The patient verbalized that all questions had been answered to their satisfaction."
							note = note & "<p>This information was provided by: <br><br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")&"."
							note = note & "<br>"&objRS2("Title")
							note = note & "<br>University of Washington Medical Center"
							note = note & "<br></html>"
							response.Write note

						End If
						If objRS2("EduAuthenticatedBy")=objRS2("EmployFName")&" "& objRS2("EmployLName") and objRS2("EducationType")="Outpatient Education" then

							'File name and path we are creating/writing to
							patno = "U" & Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

							note = "<html>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
							note = note & "<br>Nurse Education Note: "&objRS2("Program")&" Outpatient Teaching"
							note = note & "<br>Date/Time: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")

							PeopleAtEdu=""
							If objRS2("SpouseatEdu") then  PeopleAtEdu = " and spouse, "&objRS2("SpouseEdu")
							If objRS2("MotheratEdu") then PeopleAtEdu = PeopleAtEdu&" and mother, "&objRS2("MotherEdu")
							If objRS2("FatheratEdu") then PeopleAtEdu = PeopleAtEdu&" and father, "&objRS2("FatherEdu")
							If objRS2("SonatEdu") then PeopleAtEdu = PeopleAtEdu&" and son(s), "&objRS2("SonEdu")
							If objRS2("DaughteratEdu") then PeopleAtEdu = PeopleAtEdu&" and daughter(s), "&objRS2("DaughterEdu")
							If objRS2("InterpreteratEdu") then PeopleAtEdu = PeopleAtEdu&" and Interpreter, "&objRS2("InterpreterEdu")
							If objRS2("OtheratEdu") then PeopleAtEdu = PeopleAtEdu&" and other(s), "&objRS2("OtherEdu")

							note = note & "<p>Today "&objRS2("EducationDate")&", "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu
							If objRS2("EducationFormat")="in person" then 
							    note = note & " attended the Donor Follow-up clinic in preparation for a safe and successful transition back to their local provider."
							    note = note & "<br><br>Over the course of "&objRS2("EducationMinutes")&" minutes, Post Donation Guidelines were discussed in person."
						    End If
						
							    
							If objRS2("EducationFormat")="by telephone" then 
							    note = note & " talked on the phone about Donor Follow-up in preparation for a safe and successful transition back to their local provider. "
							    note = note & "<br><br>Over the course of "&objRS2("EducationMinutes")&" minutes, Post Donation Guidelines were discussed on the phone."
					    	End If
					    	
					    	If objRS2("EducationFormat")="by email" then 
							    note = note & " talked by email about Donor Follow-up in preparation for a safe and successful transition back to their local provider. "
							    note = note & "<br><br>Over the course of "&objRS2("EducationMinutes")&" minutes, Post Donation Guidelines were discussed by email."
					    	End If
							
                            If objRS2("AppointLine") then 
                                note = note & "<br><br>We re-reviewed key telephone contacts within the Transplant Program including contacting their Nurse Coordinator or Patient Care Coordinator for scheduling appointments."
                           	End If
							If objRS2("LocalProvider") then note = note & "<br><br>We discussed the need for follow-up with their local physician. "
							If objRS2("LocalSchedule") then note = note & "We provided a list of laboratory testing to be done yearly. "
							If objRS2("FUAppoint3mo") then note = note & "The patient understands that they will be returning to the Transplant Clinic in 3 months for routine follow-up. "
							If objRS2("FUAppoint6mo") then note = note & "The patient understands that they will be returning to the Transplant Clinic in 6 months for routine follow-up. "
							If objRS2("FUAppointYear") then note = note & "The patient understands that they will be returning to the Transplant Clinic yearly for up to two years after donation. "
							note = note & "In the event that the patient experiences a significant clinical issue, the patient understands the need to contact the "&objRS2("Program")&" Program at the University. "

														
							if objRS2("LifestyleChanges") then note = note & "<br><br>Lifestyle changes were re-reviewed including the need to exercise daily, eat healthy, maintain ideal weight"
							if objRS2("NoNSAIDS") then note = note & ", and to avoid tobacco, alcohol or illicit drug usage. "
														
							
                            if objRS2("DonorSurvey") then note = note & "<br><br>The Living Donor Post Operation Survey was given to the patient. "
                            If objRS2("LifestyleCareFormReview") then note = note & "A copy of The Lifestyle and Medical Care Recommendations form they signed before donation was given to the patient for review."
							
                            if objRS2("ROItoPCP") then note = note & "<br><br>Prior to discharge from the clinic, the patient verbalized the desire to return to the UWMC for follow up. The coordinator will be sending a Release of Information to Medical Records for records to be sent to patient and/or primary care provider."
                            if objRS2("ROItoUW") then note = note & "<br><br>Prior to discharge from the clinic, the patient verbalized the desire to return to their local primary care provider for follow up. The patient signed a Release of Information to get medical information from primary provider to UWMC for follow up."
                           
                
							If Len(objRS2("Comments"))>0  then note = note & "<br><br>"&objRS2("Comments")

							note = note & "<br><br>The patient asked appropriate questions, verbalized understanding of the process of living donor follow up. The patient verbalized that all questions had been answered to their satisfaction."
							
							note = note & "<p>This information was provided by: <br><br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")&"."
							note = note & "<br>"&objRS2("Title")
							note = note & "<br>University of Washington Medical Center"
							note = note & "<br></html>"
							response.Write note

						End If

					%>
				<input type="hidden" name="txtSaveNote" value="<%=note%>" ID="Hidden1">
				</form>
				<%Else%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="nursingDonorEducation.asp?EduID=<%=objRS2("EduID")%>&ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString("VID")%>" method=post name=frmDisplay>
								<input type="hidden" name=txtEduUpdates value=<%=objRS2("EduUpdates")%> >
								

							</td>
							<td>Gender: <font color="Red"><%=objRS2("Gender")%></font></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
							<td><p>Type: <font color="Red"><%=objRS2("EducationType")%></font></p></td>

					</tr>
					</table>
					<hr color="#191995">
			<%If objRS2("EducationType")="Pre-tx Workup Education" then%>
				<%If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then%>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees Where Job='Nurse' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtNurseID>
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("EmployeeID")%>" <% If objRS2("NurseID")=objRS3("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRS3("EmployFName")&" "& objRS3("EmployLName")%></option>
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
								<td width="13%"></td>
								<td width="21%" bgcolor="#dbdbdb">Date of Education:</td>
								<td width="18%" ><input type=text name=txtEducationDate onBlur="validate_date(this,'TalkDate')" maxlength=10 size=10 value=<%=objRS2("EducationDate")%>></td>
								<td width="18%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="30%"><input type=text name=txtEducationTime maxlength=50 size=10 value="<%=objRS2("EducationTime")%>"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
								<td width="13%" ><font face="Arial Black">Present for Education</font></td>
								<td ><input type=checkbox name="txtNoOneatEdu" value=1 <%if objRS2("NoOneatEdu") then Response.Write "CHECKED"%>>No One</td>
								<td ><input type=checkbox name="txtSpouseatEdu" value=1 <%if objRS2("SpouseatEdu") then Response.Write "CHECKED"%>>Spouse:<input type=text name=txtSpouseEdu maxlength=50 size=20 value="<%=objRS2("SpouseEdu")%>"></td>
								<td><input type=checkbox name="txtMotheratEdu" value=1 <%if objRS2("MotheratEdu") then Response.Write "CHECKED"%>>Mother:<input type=text name=txtMotherEdu maxlength=50 size=22 value="<%=objRS2("MotherEdu")%>"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtSonatEdu" value=1 <%if objRS2("SonatEdu") then Response.Write "CHECKED"%>>Son(s):<input type=text name=txtSonEdu maxlength=50 size=32 value="<%=objRS2("SonEdu")%>"></td>
								<td><input type=checkbox name="txtFatheratEdu" value=1 <%if objRS2("FatheratEdu") then Response.Write "CHECKED"%>>Father:<input type=text name=txtFatherEdu maxlength=50 size=22 value="<%=objRS2("FatherEdu")%>"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratEdu" value=1 <%if objRS2("DaughteratEdu") then Response.Write "CHECKED"%>>Daughter(s):<input type=text name=txtDaughterEdu maxlength=50 size=27 value="<%=objRS2("DaughterEdu")%>"></td>
								<td><input type=checkbox name="txtInterpreteratEdu" value=1 <%if objRS2("InterpreteratEdu") then Response.Write "CHECKED"%> ID="Checkbox1">Interpreter:<input type=text name=txtInterpreterEdu maxlength=50 size=20 value="<%=objRS2("InterpreterEdu")%>" ID="Text1"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratEdu" value=1 <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%>>Other(s):<input type=text name=txtOtherEdu maxlength=50 size=69 value="<%=objRS2("OtherEdu")%>"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="<%=objRS2("EducationMinutes")%>">
								minutes spent with patient discussing organ procurement.
								<br />Education format: <Select name="txtEducationFormat" >
											<Option <% If objRS2("EducationFormat")="in person" Then Response.Write "Selected"%>>in person
											<Option <% If objRS2("EducationFormat")="by telephone" Then Response.Write "Selected"%>>by telephone
											<Option <% If objRS2("EducationFormat")="by email" Then Response.Write "Selected"%>>by email
											<Option <% If objRS2("EducationFormat")="by mailing letter" Then Response.Write "Selected"%>>by mailing letter
											</Select></td>

						</tr>

						</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Reviewed</font></p></td>

							<td><input type=checkbox name="txtProtocol" value=1 <%if objRS2("Protocol") then Response.Write "CHECKED"%>>Protocol for donor work up</td>
							</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtWUReceived" value=1 <%if objRS2("WUReceived") then Response.Write "CHECKED"%>>Work up received</td>
							</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtAddWURequired" value=1 <%if objRS2("AddWURequired") then Response.Write "CHECKED"%>>Additional work up required</td>
								</tr>

						<tr>
							<td></td>
							<td><input type=checkbox name="txtResponsibilityDonor" value=1 <%if objRS2("ResponsibilityDonor") then Response.Write "CHECKED"%> >Responsibilities after donation</td>
						</tr>

						<tr>
							<td></td>
							<td><input type=checkbox name="txtFinance" value=1 <%if objRS2("Finance") then Response.Write "CHECKED"%> >Financial implications</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtContactForQuestion" value=1 <%if objRS2("ContactForQuestion") then Response.Write "CHECKED"%> >Who to contact with questions</td>
						</tr>

						<tr>
							<td></td>
							<td><input type=checkbox name="txtRecipientOptions" value=1 <%if objRS2("RecipientOptions") then Response.Write "CHECKED"%> >Options for the recipient</td>
						</tr>
					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Forms given</font></p></td>

							<td><input type=checkbox name="txtLifestyleCareForm" value=1 <%if objRS2("LifestyleCareForm") then Response.Write "CHECKED"%> ID="Checkbox2">Lifestyle and Medical Care Recommendations</td>
							</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtNephrectomyForm" value=1 <%if objRS2("NephrectomyForm") then Response.Write "CHECKED"%> ID="Checkbox3">Patient Acknowledgment for  Donor Procedure</td>
							</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtSelectionCriteriaForm" value=1 <%if objRS2("SelectionCriteriaForm") then Response.Write "CHECKED"%> ID="Checkbox4">Selection Criteria</td>
							</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtNonDirectForm" value=1 <%if objRS2("NonDirectForm") then Response.Write "CHECKED"%> ID="Checkbox17">Non-directed Acknowledgment</td>
							</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtUNOSInfoForm" value=1 <%if objRS2("UNOSInfoForm") then Response.Write "CHECKED"%> ID="Checkbox18">UNOS Information Document</td>
							</tr>		
						<tr>
							<td></td>
							<td><input type=checkbox name="txtAgreeMedicalEvalForm" value=1 <%if objRS2("AgreeMedicalEvalForm") then Response.Write "CHECKED"%> ID="Checkbox16">Patient Acknowledgment for Medical Evaluation</td>
							</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtSRTRData" value=1 <%if objRS2("SRTRData") then Response.Write "CHECKED"%> ID="Checkbox61">SRTR Data for living donors</td>
							</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtNKRAgreemtForm" value=1 <%if objRS2("NKRAgreemtForm") then Response.Write "CHECKED"%> ID="Checkbox62">NKR Acknowledgment Document</td>
							</tr>	
						<tr>
							<td></td>
							<td><input type=checkbox name="txtElevatedRiskForm" value=1 <%if objRS2("ElevatedRiskForm") then Response.Write "CHECKED"%> ID="Checkbox63">Elevated Risk for Viral Transmission Document</td>
							</tr>				
					</table>


					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
							<td width="26%" bgcolor="#dbdbdb">Specific issues to be addressed:</td>
							<td width="74%" >We discussed<textarea rows=2 cols=40 name=txtSpecIssues><%=objRS2("SpecIssues")%></textarea></td>
						</tr>
					<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Barriers to transplant:</td>
							<td  >We discussed<textarea rows=2 cols=40 name=txtBarriersTx ><%=objRS2("BarriersTx")%></textarea></td>
						</tr>
					</table>
					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
									<%If Request.Form("Action") = "Change" then%>
										<input type=submit name="Action" value="Save and Authenticate">
										<Input Type="reset" Value="Reset">
									<%Else%>
										<input type=submit name="Action" value="Save">
										<input type=submit name="Action" value="Save and Authenticate">
										<Input Type="reset" Value="Reset">

									<%End If%>

								<%end If%>
							</form></td>

						</tr>
					</table>

				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td bgcolor="#dbdbdb">By whom:</td>
								<td colspan="2"><%=objRS2("EmployFName")&" "&objRS2("EmployLName")%></td>
						</tr>
						<tr></tr>
						<tr>
								<td width="13%" ></td>
								<td width="21%" bgcolor="#dbdbdb">Date of Education:</td>
								<td width="18%"><%=objRS2("EducationDate")%></td>
								<td width="18%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="30%"><%=objRS2("EducationTime")%></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
								<td width="13%" ><font face="Arial Black">Present</font></td>
								<td ><%if objRS2("NoOneatEdu") then Response.Write "&#9632"%>No One</td>
								<td ><%if objRS2("SpouseatEdu") then Response.Write "&#9632"%>Spouse: <%=objRS2("SpouseEdu")%></td>
								<td><%if objRS2("MotheratEdu") then Response.Write "&#9632"%>Mother: <%=objRS2("MotherEdu")%></td>
						</tr>
						<tr>
								<td><font face="Arial Black">for Education</font></td>
								<td colspan="2"><%if objRS2("SonatEdu") then Response.Write "&#9632"%>Son(s):<%=objRS2("SonEdu")%></td>
								<td><%if objRS2("FatheratEdu") then Response.Write "&#9632"%>Father:<%=objRS2("FatherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("DaughteratEdu") then Response.Write "&#9632"%>Daughter(s):<%=objRS2("DaughterEdu")%></td>
								<td><%if objRS2("InterpreteratEdu") then Response.Write "&#9632"%>Interpreter:<%=objRS2("InterpreterEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><%if objRS2("OtheratEdu") then Response.Write "&#9632"%>Other(s):<%=objRS2("OtherEdu")%></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS2("EducationMinutes")%>	minutes spent with patient discussing organ transplant.
								<br />Education format: <%=objRS2("EducationFormat")%></td>
						</tr>
						</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Reviewed</font></p></td>
							<td><%if objRS2("Protocol") then Response.Write "&#9632"%>Protocol for donor work up</td>
							</tr>
						<tr>
							<td></td>
							<td><%if objRS2("WUReceived") then Response.Write "&#9632"%>Work up received</td>
							</tr>
						<tr>
							<td></td>
							<td><%if objRS2("AddWURequired") then Response.Write "&#9632"%>Additional work up required</td>
								</tr>

						<tr>
							<td></td>
							<td><%if objRS2("ResponsibilityDonor") then Response.Write "&#9632"%>Responsibilities after donation</td>
						</tr>

						<tr>
							<td></td>
							<td><%if objRS2("Finance") then Response.Write "&#9632"%>Financial implications</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("ContactForQuestion") then Response.Write "&#9632"%>Who to contact with questions</td>
						</tr>

						<tr>
							<td></td>
							<td><%if objRS2("RecipientOptions") then Response.Write "&#9632"%>Options for the recipient</td>
						</tr>

					</table>
					<hr>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Forms given</font></p></td>

							<td><%if objRS2("LifestyleCareForm") then Response.Write "&#9632"%>Lifestyle and Medical Care Recommendations</td>
							</tr>
						<tr>
							<td></td>
							<td><%if objRS2("NephrectomyForm") then Response.Write "&#9632"%>Patient Acknowledgment for Donor Procedure</td>
							</tr>
						<tr>
							<td></td>
							<td><%if objRS2("SelectionCriteriaForm") then Response.Write "&#9632"%>Selection Criteria</td>
							</tr>
						<tr>
							<td></td>
							<td><%if objRS2("NonDirectForm") then Response.Write "&#9632"%>Non-directed Acknowledgment</td>
							</tr>
						<tr>
							<td></td>
							<td><%if objRS2("UNOSInfoForm") then Response.Write "&#9632"%>UNOS Information Document</td>
							</tr>		
						<tr>
							<td></td>
							<td><%if objRS2("AgreeMedicalEvalForm") then Response.Write "&#9632"%>Patient Acknowledgment for Medical Evaluation</td>
							</tr>
						<tr>
							<td></td>
							<td><%if objRS2("SRTRData") then Response.Write "&#9632"%>SRTR Data for living donors</td>
							</tr>
						<tr>
							<td></td>
							<td><%if objRS2("NKRAgreemtForm") then Response.Write "&#9632"%>NKR Acknowledgment Document</td>
							</tr>
						<tr>
							<td></td>
							<td><%if objRS2("ElevatedRiskForm") then Response.Write "&#9632"%>Elevated Risk for Viral Transmission Document</td>
							</tr>			
					</table>
					<hr>


					<table border=0 cellpadding="0" cellspacing="0" width="100%">

					<tr>
							<td width="26%" bgcolor="#dbdbdb">Specific issues to be addressed:</td>
							<td width="74%" ><%=objRS2("SpecIssues")%></td>
						</tr>
					<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Barriers to transplant:</td>
							<td  ><%=objRS2("BarriersTx")%></td>
						</tr>


					</table>
					<hr>
					Authenticated by <%=objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name="Action" value="Change">
								<%end If%>
							</form></td>

						</tr>
					</table>

					<!--<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>
					-->
				<%End If
			Elseif objRS2("EducationType")="Hosp Discharge Teaching" then
			 If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then%>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees Where Job='Nurse' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtNurseID ID="Select1">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("EmployeeID")%>" <% If objRS2("NurseID")=objRS3("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRS3("EmployFName")&" "& objRS3("EmployLName")%></option>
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
								<td width="13%"></td>
								<td width="21%" bgcolor="#dbdbdb">Date of Education:</td>
								<td width="18%" ><input type=text name=txtEducationDate onBlur="validate_date(this,'TalkDate')" maxlength=10 size=10 value=<%=objRS2("EducationDate")%> ID="Text2"></td>
								<td width="18%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="30%"><input type=text name=txtEducationTime maxlength=50 size=10 value="<%=objRS2("EducationTime")%>" ID="Text3"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">

						<tr>
								<td width="13%" ><font face="Arial Black">Present for Education</font></td>
								<td ><input type=checkbox name="txtNoOneatEdu" value=1 <%if objRS2("NoOneatEdu") then Response.Write "CHECKED"%> ID="Checkbox5">No One</td>
								<td ><input type=checkbox name="txtSpouseatEdu" value=1 <%if objRS2("SpouseatEdu") then Response.Write "CHECKED"%> ID="Checkbox6">Spouse:<input type=text name=txtSpouseEdu maxlength=50 size=20 value="<%=objRS2("SpouseEdu")%>" ID="Text4"></td>
								<td><input type=checkbox name="txtMotheratEdu" value=1 <%if objRS2("MotheratEdu") then Response.Write "CHECKED"%> ID="Checkbox7">Mother:<input type=text name=txtMotherEdu maxlength=50 size=22 value="<%=objRS2("MotherEdu")%>" ID="Text5"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtSonatEdu" value=1 <%if objRS2("SonatEdu") then Response.Write "CHECKED"%> ID="Checkbox8">Son(s):<input type=text name=txtSonEdu maxlength=50 size=32 value="<%=objRS2("SonEdu")%>" ID="Text6"></td>
								<td><input type=checkbox name="txtFatheratEdu" value=1 <%if objRS2("FatheratEdu") then Response.Write "CHECKED"%> ID="Checkbox9">Father:<input type=text name=txtFatherEdu maxlength=50 size=22 value="<%=objRS2("FatherEdu")%>" ID="Text7"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratEdu" value=1 <%if objRS2("DaughteratEdu") then Response.Write "CHECKED"%> ID="Checkbox10">Daughter(s):<input type=text name=txtDaughterEdu maxlength=50 size=27 value="<%=objRS2("DaughterEdu")%>" ID="Text8"></td>
								<td><input type=checkbox name="txtInterpreteratEdu" value=1 <%if objRS2("InterpreteratEdu") then Response.Write "CHECKED"%> ID="Checkbox11">Interpreter:<input type=text name=txtInterpreterEdu maxlength=50 size=20 value="<%=objRS2("InterpreterEdu")%>" ID="Text9"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratEdu" value=1 <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%> ID="Checkbox12">Other(s):<input type=text name=txtOtherEdu maxlength=50 size=69 value="<%=objRS2("OtherEdu")%>" ID="Text10"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="<%=objRS2("EducationMinutes")%>" ID="Text11">
								minutes spent with patient discussing organ procurement.</td>

						</tr>

						</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table18">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Clinic Site:</font></p></td>
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td><input type=checkbox name="txtClinicLocation" value=1 <%if objRS2("ClinicLocation") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox13">Clinic location</td>
						<td><input type=checkbox name="txtFUAppoint" value=1 <%if objRS2("FUAppoint") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox14">Clinic appt and lab time</td>
						</tr>
						<tr>
							<td><%If FullAccess and Len(Request.Form("Action"))=0 then%>
								<input type=submit name="Action" value="Check-all" >
								<%end If%>
							</td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Telephone Numbers:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtEmergencyNum" value=1 <%if objRS2("EmergencyNum") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox23">Emergency</td>
							<td><input type=checkbox name="txtAppointLine" value=1 <%if objRS2("AppointLine") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox22">Appointments</td>
						</tr>

						<tr>
							<td></td>
							<td><input type=checkbox name="txtNoPostDriving" value=1 <%if objRS2("NoPostDriving") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox27">No driving for few weeks</td>

							<td ><input type=checkbox name="txtReadmission" value=1 <%if objRS2("Readmission") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox25">Readmissions to the hospital</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Clinical Concers to contact your coordinator or on call line:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTemperature" value=1 <%if objRS2("Temperature") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox30">Temperature >101F(38.0C)</td>
						<td><input type=checkbox name="txtVomiting" value=1 <%if objRS2("Vomiting") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox31">Vomiting or diarrhea greater than 24 hours</td>
							</tr>

						<tr>
							<td></td>
							<td><input type=checkbox name="txtNotKeepingMeds" value=1 <%if objRS2("NotKeepingMeds") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox33">Inability to keep medications down</td>
						<td><input type=checkbox name="txtAcuteAbdPain" value=1 <%if objRS2("AcuteAbdPain") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox34">Acute abdominal pain</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtConditionChange" value=1 <%if objRS2("ConditionChange") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox35">Sudden changes in condition</td>
						<td><input type=checkbox name="txtUrinationPain" value=1 <%if objRS2("UrinationPain") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox36">Inability to urinate or painful urination</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtShortBreath" value=1 <%if objRS2("ShortBreath") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox37">Shortness of breath</td>
						<td><input type=checkbox name="txtNeuroComplaints" value=1 <%if objRS2("NeuroComplaints") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox38">Neurological complaints</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtWoundCare" value=1 <%if objRS2("WoundCare") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox39">Wound Care</td>

							<td ><input type=checkbox name="txtWhenCall911" value=1 <%if objRS2("WhenCall911") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox40">Emergencies to call 911</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtBowelReg" value=1 <%if objRS2("BowelReg") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox42">Bowel Regimen</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Other Medications:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtNoNonSteroids" value=1 <%if objRS2("NoNonSteroids") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox45">No non-steroidals</td>
						<td><input type=checkbox name="txtNarcotics" value=1 <%if objRS2("Narcotics") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox46">Refills of Narcotics</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtNoOTC" value=1 <%if objRS2("NoOTC") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox43">No OTC including herbals</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Activities of Daily Living:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtHandWash" value=1 <%if objRS2("HandWash") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox48">Hand washing</td>
						<td><input type=checkbox name="txtBPandTemp" value=1 <%if objRS2("BPandTemp") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox49">Take BP and temp</td>
							</tr>

						<tr>
							<td></td>
							<td><input type=checkbox name="txtShowerWound" value=1 <%if objRS2("ShowerWound") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox50">Shower and wound care</td>
						<td><input type=checkbox name="txtExercise" value=1 <%if objRS2("Exercise") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox51">Activity-Walking/staires</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtSexActivity" value=1 <%if objRS2("SexActivity") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox52">Sexual activity</td>
						<td><input type=checkbox name="txtLifting" value=1 <%if objRS2("Lifting") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox53">Lifting restrictions</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Follow-up Care:</font></p></td>
						</tr>

						<tr>
							<td></td>
							<td><input type=checkbox name="txtClinicFreq" value=1 <%if objRS2("ClinicFreq") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox56">Frequency of clinic visits with labs</td>
						<td><input type=checkbox name="txtBringtoFUclinic" value=1 <%if objRS2("BringtoFUclinic") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox57">What to bring</td>
							</tr>

					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Forms given</font></p></td>

							<td><input type=checkbox name="txtDischargeForm" value=1 <%if objRS2("DischargeForm") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox15">Discharge Recommendations</td>
							</tr>

					</table>

					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table8">

						<tr>
							<td width="26%" bgcolor="#dbdbdb">Specific issues to be addressed:</td>
							<td width="74%" >We discussed<textarea rows=2 cols=40 name=txtSpecIssues ID="Textarea1"><%=objRS2("SpecIssues")%></textarea></td>
						</tr>

					</table>
					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table9">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
									<%If Request.Form("Action") = "Change" then%>
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit1">
										<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset1">
									<%Else%>
										<input type=submit name="Action" value="Save" ID="Submit2">
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit3">
										<Input Type="reset" Value="Reset" ID="Reset2" NAME="Reset2">

									<%End If%>

								<%end If%>
							</form></td>

						</tr>
					</table>

				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table10">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td bgcolor="#dbdbdb">By whom:</td>
								<td colspan="2"><%=objRS2("EmployFName")&" "&objRS2("EmployLName")%></td>
						</tr>
						<tr></tr>
						<tr>
								<td width="13%" ></td>
								<td width="21%" bgcolor="#dbdbdb">Date of Education:</td>
								<td width="18%"><%=objRS2("EducationDate")%></td>
								<td width="18%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="30%"><%=objRS2("EducationTime")%></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table11">

						<tr>
								<td width="13%" ><font face="Arial Black">Present</font></td>
								<td ><%if objRS2("NoOneatEdu") then Response.Write "&#9632"%>No One</td>
								<td ><%if objRS2("SpouseatEdu") then Response.Write "&#9632"%>Spouse: <%=objRS2("SpouseEdu")%></td>
								<td><%if objRS2("MotheratEdu") then Response.Write "&#9632"%>Mother: <%=objRS2("MotherEdu")%></td>
						</tr>
						<tr>
								<td><font face="Arial Black">for Education</font></td>
								<td colspan="2"><%if objRS2("SonatEdu") then Response.Write "&#9632"%>Son(s):<%=objRS2("SonEdu")%></td>
								<td><%if objRS2("FatheratEdu") then Response.Write "&#9632"%>Father:<%=objRS2("FatherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("DaughteratEdu") then Response.Write "&#9632"%>Daughter(s):<%=objRS2("DaughterEdu")%></td>
								<td><%if objRS2("InterpreteratEdu") then Response.Write "&#9632"%>Interpreter:<%=objRS2("InterpreterEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><%if objRS2("OtheratEdu") then Response.Write "&#9632"%>Other(s):<%=objRS2("OtherEdu")%></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS2("EducationMinutes")%>	minutes spent with patient discussing organ transplant.</td>
						</tr>
						</table>
					<hr>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table22">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Clinic Site:</font></p></td>
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td><%if objRS2("ClinicLocation") then Response.Write "&#9632"%>Clinic location</td>
						<td><%if objRS2("FUAppoint") then Response.Write "&#9632"%>Clinic appt and lab time</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Telephone Numbers:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("EmergencyNum") then Response.Write "&#9632"%>Emergency</td>
							<td><%if objRS2("AppointLine") then Response.Write "&#9632"%>Appointments</td>
						</tr>
						<tr>
							<td></td>

						<tr>
							<td></td>
							<td><%if objRS2("NoPostDriving") then Response.Write "&#9632"%>No driving for few weeks</td>

							<td ><%if objRS2("Readmission") then Response.Write "&#9632"%>Readmissions to the hospital</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Clinical Concers to contact your coordinator or on call line:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("Temperature") then Response.Write "&#9632"%>Temperature >101F(38.0C)</td>
						<td><%if objRS2("Vomiting") then Response.Write "&#9632"%>Vomiting or diarrhea greater than 24 hours</td>
							</tr>

						<tr>
							<td></td>
							<td><%if objRS2("NotKeepingMeds") then Response.Write "&#9632"%>Inability to keep medications down</td>
						<td><%if objRS2("AcuteAbdPain") then Response.Write "&#9632"%>Acute abdominal pain</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("ConditionChange") then Response.Write "&#9632"%>Sudden changes in condition</td>
						<td><%if objRS2("UrinationPain") then Response.Write "&#9632"%>Inability to urinate or painful urination</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("ShortBreath") then Response.Write "&#9632"%>Shortness of breath</td>
						<td><%if objRS2("NeuroComplaints") then Response.Write "&#9632"%>Neurological complaints</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("WoundCare") then Response.Write "&#9632"%>Wound Care</td>

							<td ><%if objRS2("WhenCall911") then Response.Write "&#9632"%>Emergencies to call 911</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><%if objRS2("BowelReg") then Response.Write "&#9632"%>Bowel regimen</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Other Medications:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("NoNonSteroids") then Response.Write "&#9632"%>No non-steroidals</td>
						<td><%if objRS2("Narcotics") then Response.Write "&#9632"%>Refills of Narcotics</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><%if objRS2("NoOTC") then Response.Write "&#9632"%>No OTC including herbals</td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Activities of Daily Living:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("HandWash") then Response.Write "&#9632"%>Hand washing</td>
						<td><%if objRS2("BPandTemp") then Response.Write "&#9632"%>Take BP and temp</td>
							</tr>

						<tr>
							<td></td>
							<td><%if objRS2("ShowerWound") then Response.Write "&#9632"%>Shower and wound care</td>
						<td><%if objRS2("Exercise") then Response.Write "&#9632"%>Activity-Walking/staires</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("SexActivity") then Response.Write "&#9632"%>Sexual activity</td>
						<td><%if objRS2("Lifting") then Response.Write "&#9632"%>Lifting restrictions</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Follow-up Care:</font></p></td>
						</tr>

						<tr>
							<td></td>
							<td><%if objRS2("ClinicFreq") then Response.Write "&#9632"%>Frequency of clinic visits with labs</td>
						<td><%if objRS2("BringtoFUclinic") then Response.Write "&#9632"%>What to bring</td>
							</tr>

					</table>
					<hr>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Forms given</font></p></td>

							<td><%if objRS2("DischargeForm") then Response.Write "&#9632"%>Discharge Recommendations</td>
						</tr>

					</table>
					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table14">

					<tr>
							<td width="26%" bgcolor="#dbdbdb">Specific issues to be addressed:</td>
							<td width="74%" ><%=objRS2("SpecIssues")%></td>
						</tr>

					</table>
					<hr>
					Authenticated by <%=objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table15">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name="Action" value="Change" ID="Submit4">
								<%end If%>
							</form></td>

						</tr>
					</table>

					<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>

				<%End If
				
			Elseif objRS2("EducationType")="Outpatient Education" then
			 If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then%>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table12">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees Where Job='Nurse' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtNurseID ID="Select3">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("EmployeeID")%>" <% If objRS2("NurseID")=objRS3("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRS3("EmployFName")&" "& objRS3("EmployLName")%></option>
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
								<td width="13%"></td>
								<td width="21%" bgcolor="#dbdbdb">Date of Education:</td>
								<td width="18%" ><input type=text name=txtEducationDate onBlur="validate_date(this,'TalkDate')" maxlength=10 size=10 value=<%=objRS2("EducationDate")%> ID="Text12"></td>
								<td width="18%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="30%"><input type=text name=txtEducationTime maxlength=50 size=10 value="<%=objRS2("EducationTime")%>" ID="Text29"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table19">

						<tr>
								<td width="13%" ><font face="Arial Black">Present for Education</font></td>
								<td ><input type=checkbox name="txtNoOneatEdu" value=1 <%if objRS2("NoOneatEdu") then Response.Write "CHECKED"%> ID="Checkbox19">No One</td>
								<td ><input type=checkbox name="txtSpouseatEdu" value=1 <%if objRS2("SpouseatEdu") then Response.Write "CHECKED"%> ID="Checkbox20">Spouse:<input type=text name=txtSpouseEdu maxlength=50 size=20 value="<%=objRS2("SpouseEdu")%>" ID="Text30"></td>
								<td><input type=checkbox name="txtMotheratEdu" value=1 <%if objRS2("MotheratEdu") then Response.Write "CHECKED"%> ID="Checkbox21">Mother:<input type=text name=txtMotherEdu maxlength=50 size=22 value="<%=objRS2("MotherEdu")%>" ID="Text31"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtSonatEdu" value=1 <%if objRS2("SonatEdu") then Response.Write "CHECKED"%> ID="Checkbox24">Son(s):<input type=text name=txtSonEdu maxlength=50 size=32 value="<%=objRS2("SonEdu")%>" ID="Text32"></td>
								<td><input type=checkbox name="txtFatheratEdu" value=1 <%if objRS2("FatheratEdu") then Response.Write "CHECKED"%> ID="Checkbox26">Father:<input type=text name=txtFatherEdu maxlength=50 size=22 value="<%=objRS2("FatherEdu")%>" ID="Text33"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratEdu" value=1 <%if objRS2("DaughteratEdu") then Response.Write "CHECKED"%> ID="Checkbox28">Daughter(s):<input type=text name=txtDaughterEdu maxlength=50 size=27 value="<%=objRS2("DaughterEdu")%>" ID="Text34"></td>
								<td></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratEdu" value=1 <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%> ID="Checkbox29">Other(s):<input type=text name=txtOtherEdu size=69 value="<%=objRS2("OtherEdu")%>" ID="Text35"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="<%=objRS2("EducationMinutes")%>" ID="Text36">
								minutes spent with patient discussing post donation 
								<Select name="txtEducationFormat" >
											<Option <% If objRS2("EducationFormat")="in person" Then Response.Write "Selected"%>>in person
											<Option <% If objRS2("EducationFormat")="by telephone" Then Response.Write "Selected"%>>by telephone
											<Option <% If objRS2("EducationFormat")="by email" Then Response.Write "Selected"%>>by email
											</Select></td>

						</tr>

						</table>
					<hr>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table24">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"></td>
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">UW Telephone Numbers:</font></p></td>
						</tr>
						<tr>
							<td><%If FullAccess and Len(Request.Form("Action"))=0 then%>
								<input type=submit name="Action" value="Check-all" ID="Submit14">
								<%end If%>
							</td>
							<td colspan="2"><input type=checkbox name="txtAppointLine" value=1 <%if objRS2("AppointLine") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox32"> Scheduling Appoints with NC and PCC</td>
						
						</tr>
						
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Local Follow-up:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtLocalProvider" value=1 <%if objRS2("LocalProvider") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox54">Local Provider</td>
							<td ><input type=checkbox name="txtLocalSchedule" value=1 <%if objRS2("LocalSchedule") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox55">Local Care schedule</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtFUAppoint3mo" value=1 <%if objRS2("FUAppoint3mo") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox58">3 months F/U</td>
							<td><input type=checkbox name="txtFUAppoint6mo" value=1 <%if objRS2("FUAppoint6mo") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox47">6 months F/U</td>
							
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtFUAppointYear" value=1 <%if objRS2("FUAppointYear") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox59">Yearly F/U</td>
							<td></td>
						</tr>
						
						
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Long Term Lifestyle:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td ><input type=checkbox name="txtLifestyleChanges" value=1 <%if objRS2("LifestyleChanges") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox68">Lifestyle changes</td>
							<td><input type=checkbox name="txtNoNSAIDS" value=1 <%if objRS2("NoNSAIDS") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox74">Avoiding NSAIDS</td>
						    
						</tr>

						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Resources:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtLifestyleCareFormReview" value=1 <%if objRS2("LifestyleCareFormReview") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox44">Review of Lifestyle and Medical Care Recommendations</td>
							<td ><input type=checkbox name="txtDonorSurvey" value=1 <%if objRS2("DonorSurvey") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox71">Donor Survey</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Release of Information:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtROItoPCP" value=1 <%if objRS2("ROItoPCP") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox41">ROI to PCP</td>
							<td ><input type=checkbox name="txtROItoUW" value=1 <%if objRS2("ROItoUW") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox60">ROI to UWMC for followup</td>
						</tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2" >Other Discussion:
							<textarea rows=2 cols=60 name=txtComments ID="Textarea3"><%=objRS2("Comments")%></textarea></td>

						</tr>
					</table>
				<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table16">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
									<%If Request.Form("Action") = "Change" then%>
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit6">
										<Input Type="reset" Value="Reset" ID="Reset3" NAME="Reset1">
									<%Else%>
										<input type=submit name="Action" value="Save" ID="Submit7">
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit8">
										<Input Type="reset" Value="Reset" ID="Reset4" NAME="Reset2">

									<%End If%>

								<%end If%>
							</form></td>

						</tr>
					</table>

				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table26">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td bgcolor="#dbdbdb">By whom:</td>
								<td colspan="2"><%=objRS2("EmployFName")&" "&objRS2("EmployLName")%></td>
						</tr>
						<tr></tr>
						<tr>
								<td width="13%" ></td>
								<td width="21%" bgcolor="#dbdbdb">Date of Education:</td>
								<td width="18%"><%=objRS2("EducationDate")%></td>
								<td width="18%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="30%"><%=objRS2("EducationTime")%></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table27">

						<tr>
								<td width="13%" ><font face="Arial Black">Present</font></td>
								<td ><%if objRS2("NoOneatEdu") then Response.Write "&#9632"%>No One</td>
								<td ><%if objRS2("SpouseatEdu") then Response.Write "&#9632"%>Spouse: <%=objRS2("SpouseEdu")%></td>
								<td><%if objRS2("MotheratEdu") then Response.Write "&#9632"%>Mother: <%=objRS2("MotherEdu")%></td>
						</tr>
						<tr>
								<td><font face="Arial Black">for Education</font></td>
								<td colspan="2"><%if objRS2("SonatEdu") then Response.Write "&#9632"%>Son(s):<%=objRS2("SonEdu")%></td>
								<td><%if objRS2("FatheratEdu") then Response.Write "&#9632"%>Father:<%=objRS2("FatherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("DaughteratEdu") then Response.Write "&#9632"%>Daughter(s):<%=objRS2("DaughterEdu")%></td>
								<td></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><%if objRS2("OtheratEdu") then Response.Write "&#9632"%>Other(s):<%=objRS2("OtherEdu")%></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS2("EducationMinutes")%>	minutes spent with patient discussing liver transplant.
								 <%=objRS2("EducationFormat")%></td>
						</tr>
						</table>
					<hr>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table28">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Clinic Site:</font></p></td>
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">UW Telephone Numbers:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><%if objRS2("AppointLine") then Response.Write "&#9632"%>Scheduling Appoints with NC and PCC</td>
						
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Local Follow-up:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("LocalProvider") then Response.Write "&#9632"%>Local Provider</td>
							<td ><%if objRS2("LocalSchedule")  then Response.Write "&#9632"%>Local Care schedule</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("FUAppoint3mo")  then Response.Write "&#9632"%> 3 months F/U</td>
							<td><%if objRS2("FUAppoint6mo") then Response.Write "&#9632"%> 6 months F/U</td>
							
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("FUAppointYear") then Response.Write "&#9632"%>Yearly F/U</td>
							<td></td>
						</tr>
												
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Long Term Lifestyle:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td ><%if objRS2("LifestyleChanges") then Response.Write "&#9632"%>Lifestyle changes</td>
							<td><%if objRS2("NoNSAIDS")  then Response.Write "&#9632"%>Avoiding NSAIDS</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Resources:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("LifestyleCareFormReview") then Response.Write "&#9632"%>Review of Lifestyle and Medical Care Recommendations</td>
							<td ><%if objRS2("DonorSurvey") then Response.Write "&#9632"%>Donor Survey</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Release of Information:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("ROItoPCP") then Response.Write "&#9632"%>ROI to PCP</td>
							<td ><%if objRS2("ROItoUW") then Response.Write "&#9632"%>ROI to UWMC for followup</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" ><b>Other Discussion:</b> <%response.Write "<br>"&objRS2("Comments")%></td>

						</tr>
					</table>

					Authenticated by <%=objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table13">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name="Action" value="Change" ID="Submit5">
								<%end If%>
							</form></td>

						</tr>
					</table>


					<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>

				<%End If
			Elseif objRS2("EducationType")="Pre-tx Class"  or objRS2("EducationType")="Post-tx Checkout Education" or objRS2("EducationType")="LTFU Education" then

			End If

			End if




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

					</td>
			</tr>
		</table>
	</body>

</html>
