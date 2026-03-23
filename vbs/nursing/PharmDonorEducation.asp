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
					objCmd2.CommandText = "qpagePatientPharmEducation"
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
' * Step1: Display the Education data of a selected KP Recipient from Nursing.asp screen
' *******************************************************************************************************
		If Request.Form("NewAction") = "SEND Note"  Then
				patno = "U"&Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")
				If objRS2("EducationType")="Pharmacy Donor Inpatient Education" then
		    	saveNote Mid(patno,1,8),Request.Form("txtSaveNote"),"PHARMINPT^flex","Transplant Services",objRS2("EducationDate"),"","","","","",""
				Else
				saveNote Mid(patno,1,8),Request.Form("txtSaveNote"),"PHARMOUTP^flex","Transplant Services",objRS2("EducationDate"),"","","","","",""
			    End If	
		End If

			If Request.Form("Action") = "Save" or  Request.Form("Action") = "Check-all" or Request.Form("Action") = "Save and Authenticate"  Then
					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PharmEducation SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					If Len(Request.Form("txtEducationDate"))=0 Then
						strSQL = strSQL & ", EducationDate = Null"
					Else
						strSQL = strSQL & ", EducationDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtEducationDate")) & "'"
					End If
					strSQL = strSQL & ", PharmID = '" &Cstr(Request.Form("txtPharmID")) & "' "
					strSQL = strSQL & ", EducationTime = '" &Cstr(Request.Form("txtEducationTime")) & "' "
					strSQL = strSQL & ", EducationMinutes = '" &Cstr(Request.Form("txtEducationMinutes")) & "' "
					

					If Request.Form("txtPatientEdu") = 1 Then
					strSQL = strSQL & ", PatientEdu = 1 "
					Else
					strSQL = strSQL & ", PatientEdu = 0 "
					End If

					If Request.Form("txtSpouseatEdu") = 1 Then
					strSQL = strSQL & ", SpouseatEdu = 1 "
					Else
					strSQL = strSQL & ", SpouseatEdu = 0 "
					End If
					strSQL = strSQL & ", SpouseEdu = '" &Cstr(newstr(Request.Form("txtSpouseEdu"))) & "' "
					If Request.Form("txtMotheratEdu") = 1 Then
					strSQL = strSQL & ", MotheratEdu = 1 "
					Else
					strSQL = strSQL & ", MotheratEdu = 0 "
					End If
					strSQL = strSQL & ", MotherEdu = '" &Cstr(newstr(Request.Form("txtMotherEdu"))) & "' "

					If Request.Form("txtFatheratEdu") = 1 Then
					strSQL = strSQL & ", FatheratEdu = 1 "
					Else
					strSQL = strSQL & ", FatheratEdu = 0 "
					End If
					strSQL = strSQL & ", FatherEdu = '" &Cstr(newstr(Request.Form("txtFatherEdu"))) & "' "

					If Request.Form("txtSonatEdu") = 1 Then
					strSQL = strSQL & ", SonatEdu = 1 "
					Else
					strSQL = strSQL & ", SonatEdu = 0 "
					End If
					strSQL = strSQL & ", SonEdu = '" &Cstr(newstr(Request.Form("txtSonEdu"))) & "' "

					If Request.Form("txtDaughteratEdu") = 1 Then
					strSQL = strSQL & ", DaughteratEdu = 1 "
					Else
					strSQL = strSQL & ", DaughteratEdu = 0 "
					End If
					strSQL = strSQL & ", DaughterEdu = '" &Cstr(newstr(Request.Form("txtDaughterEdu"))) & "' "

					If Request.Form("txtPartneratEdu") = 1 Then
					strSQL = strSQL & ", PartneratEdu = 1 "
					Else
					strSQL = strSQL & ", PartneratEdu = 0 "
					End If
					strSQL = strSQL & ", PartnerEdu = '" &Cstr(newstr(Request.Form("txtPartnerEdu"))) & "' "



					If Request.Form("txtOtheratEdu") = 1 Then
					strSQL = strSQL & ", OtheratEdu = 1 "
					Else
					strSQL = strSQL & ", OtheratEdu = 0 "
					End If
					strSQL = strSQL & ", OtherEdu = '" &Cstr(newstr(Request.Form("txtOtherEdu"))) & "' "

					If Request.Form("Action") = "Save and Authenticate"  then
						strSQL = strSQL & ", EduAuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
						strSQL = strSQL & ", EduAuthenticatedDate = '"&Date &" "&Time&"'"
						strSQL = strSQL & ", EduUpdates = " &Cint(Request.Form("txtEduUpdates") + 1)
					End If


					'Set the Where clause
					strSQL = strSQL & " Where (EduID =" & Request.QueryString("EduID")&") "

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
				strSQL = "UPDATE max_adm.PharmacyEdu SET "

					'Add the value to the SQL string
					strSQL = strSQL & " EduID = "&Request.QueryString("EduID")& " "
														
					If Request.Form("txtDonorPainMeds") = 1 Then
					strSQL = strSQL & ", DonorPainMeds = 1 "
					Else
					strSQL = strSQL & ", DonorPainMeds = 0 "
					End If
					
					If Request.Form("txtDonorConstipationMeds") = 1 Then
					strSQL = strSQL & ", DonorConstipationMeds = 1 "
					Else
					strSQL = strSQL & ", DonorConstipationMeds = 0 "
					End If
					
					If Request.Form("txtDonorNSAIDS") = 1 Then
					strSQL = strSQL & ", DonorNSAIDS = 1 "
					Else
					strSQL = strSQL & ", DonorNSAIDS = 0 "
					End If
					
					If Request.Form("txtDonorProviderInformed") = 1 Then
					strSQL = strSQL & ", DonorProviderInformed = 1 "
					Else
					strSQL = strSQL & ", DonorProviderInformed = 0 "
					End If
					
					If Request.Form("txtDonorMedManagmt") = 1 Then
					strSQL = strSQL & ", DonorMedManagmt = 1 "
					Else
					strSQL = strSQL & ", DonorMedManagmt = 0 "
					End If
					
					
					If Request.Form("txtDonorIPRound") = 1 Then
					strSQL = strSQL & ", DonorIPRound = 1 "
					Else
					strSQL = strSQL & ", DonorIPRound = 0 "
					End If
					
					If Request.Form("txtDonorIPQuestionsAnswered") = 1 Then
					strSQL = strSQL & ", DonorIPQuestionsAnswered = 1 "
					Else
					strSQL = strSQL & ", DonorIPQuestionsAnswered = 0 "
					End If
					
					If Request.Form("txtDonorIPNoMedPb") = 1 Then
					strSQL = strSQL & ", DonorIPNoMedPb = 1 "
					Else
					strSQL = strSQL & ", DonorIPNoMedPb = 0 "
					End If
					
					If Request.Form("txtDonorIPToContactPharmacist") = 1 Then
					strSQL = strSQL & ", DonorIPToContactPharmacist = 1 "
					Else
					strSQL = strSQL & ", DonorIPToContactPharmacist = 0 "
					End If
					
					
					strSQL = strSQL & ", DonorAnticipatedTx = '"& Cstr(newstr(Request.Form("txtDonorAnticipatedTx"))) & "'"
										
					strSQL = strSQL & ", PMH = '"& Cstr(newstr(Request.Form("txtPMH"))) & "'"
					strSQL = strSQL & ", ClinicalIssue = '"& Cstr(newstr(Request.Form("txtClinicalIssue"))) & "'"
					strSQL = strSQL & ", Pharmacy = '"& Cstr(newstr(Request.Form("txtPharmacy"))) & "'"
					strSQL = strSQL & ", Allergies = '"& Cstr(newstr(Request.Form("txtAllergies"))) & "'"
					strSQL = strSQL & ", Medications = '"& Cstr(newstr(Request.Form("txtMedications"))) & "'"
					strSQL = strSQL & ", DonorRecipientRelation = '"& Cstr(newstr(Request.Form("txtDonorRecipientRelation"))) & "'"
					strSQL = strSQL & ", PlanOther = '"& Cstr(newstr(Request.Form("txtPlanOther"))) & "'"
					strSQL = strSQL & ", SpecIssues = '"& Cstr(newstr(Request.Form("txtSpecIssues"))) & "'"
					
					'Set the Where clause
					strSQL = strSQL & " Where (EduID =" & Request.QueryString("EduID")&") "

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


				If Request.Form("Action") = "Save and Authenticate"  Then


'******************************************************************************************************************
'Here below create the authenticated document to upload to Mind/ORCA with Orcaflex
'
'******************************************************************************************************************
						%>

						<form action="PharmDonorEducation.asp?EduID=<%=Request.QueryString("EduID")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
						<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO MINDSCAPE</b></font>
							<input type=submit name="NewAction" value="SEND Note" ID="Submit16">
					<br><br>

					<%					
						
						If objRS2("EduAuthenticatedBy")=objRS2("EmployFName")&" "& objRS2("EmployLName") and objRS2("EducationType")="Pharmacy Pre-donation Education" then

							'File name and path we are creating/writing to
							patno = "U"&Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

							note = "<html>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")
							note = note & "<br>Pharmacy Progress Note - "&objRS2("Program")&" Education"
							note = note & "<br>Service Date: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")

							PeopleAtEdu=""
							If objRS2("SpouseatEdu") then  PeopleAtEdu = " and spouse, "&objRS2("SpouseEdu")
							If objRS2("PartneratEdu") then PeopleAtEdu = PeopleAtEdu&" and partner, "&objRS2("PartnerEdu")
							If objRS2("MotheratEdu") then PeopleAtEdu = PeopleAtEdu&" and mother, "&objRS2("MotherEdu")
							If objRS2("FatheratEdu") then PeopleAtEdu = PeopleAtEdu&" and father, "&objRS2("FatherEdu")
							If objRS2("SonatEdu") then PeopleAtEdu = PeopleAtEdu&" and son(s), "&objRS2("SonEdu")
							If objRS2("DaughteratEdu") then PeopleAtEdu = PeopleAtEdu&" and daughter(s), "&objRS2("DaughterEdu")
							If objRS2("OtheratEdu") then PeopleAtEdu = PeopleAtEdu&" and other(s), "&objRS2("OtherEdu")

                            note = note & "<p><br><b><font size=+1>Transplant Pharmacist Clinic Note: Pre-"&objRS2("Program")&" Education</font></b>"
                                                        
                            note = note & "<p>PERSON(S) EDUCATED: "&objRS2("Program")&" "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu&"." 
                                                                                 
                            If Len(objRS2("DonorAnticipatedTx"))>0 then note = note &"<br>Date of anticipated transplant: "&objRS2("DonorAnticipatedTx")
                            If Len(objRS2("DonorRecipientRelation"))>0 then note = note &"<br>Recipient name/relation: "&objRS2("DonorRecipientRelation")
                            
                            If Len(objRS2("PMH"))>0 then note = note &"<br><br><b>PMH:</b><br>"&Replace(objRS2("PMH"),vbCrLf,"<BR>")&"." 
                            
                            If Len(objRS2("ClinicalIssue"))>0 then note = note &"<br><br><b>Clinic Issue:</b><br>"&Replace(objRS2("ClinicalIssue"),vbCrLf,"<BR>")&"." 
                            
                            If Len(objRS2("Pharmacy"))>0 then note = note &"<br><br><b>Pharmacy:</b><br>"&Replace(objRS2("Pharmacy"),vbCrLf,"<BR>")&"." 
                            
                            If Len(objRS2("Allergies"))>0 then note = note &"<br><br><b>Allergies:</b><br>"&Replace(objRS2("Allergies"),vbCrLf,"<BR>")&"." 
                            
                            If Len(objRS2("Medications"))>0 then note = note &"<br><br><b>Current Medications:</b><br>"&Replace(objRS2("Medications"),vbCrLf,"<BR>")&"." 
                             
                            note = note & "<br><br><b>Medications compliance and education: </b>"
                            If objRS2("DonorPainMeds") then note = note & "<br>Discussed management of pain - treatment with narcotics (PCA then oral)  and acetaminophen. "
                            If objRS2("DonorConstipationMeds") then note = note & "<br>Discussed management of constipation - treatment/preventionwith stool softeners/laxatives. "
                            If objRS2("DonorNSAIDS") then note = note & "<br>Discussed limiting use of NSAIDs post-donation to preserve organ function. "
                            If objRS2("DonorProviderInformed") then note = note & "<br>Discussed informing health care providers that you are a "&objRS2("Program")&" and need to avoid nephro-toxic medications. "
                            If objRS2("DonorMedManagmt") then note = note & "<br>Discussed with patient which medications should be held and restarted pre and post-surgery. "
                            
                            If Len(objRS2("PlanOther"))>0 then note = note &"<br><br><b>Assessment/Plan:</b><br>"&Replace(objRS2("PlanOther"),vbCrLf,"<BR>")
                            
                            If Len(objRS2("SpecIssues"))>0 then note = note & "<BR><br><b>ADDITIONAL TOPICS: </b><br>"&objRS2("SpecIssues")&"."
                            
                            note = note & "<br><br>TIME SPENT TEACHING: "&objRS2("EducationMinutes")&" min."

							
							note = note & "<p><b>Signature Line</b>"
							note = note & "<br>Electronically Reviewed/Signed On: "&objRS2("EduAuthenticatedDate")
                            note = note & "<br>______________________________________________________"
							note = note & "<br><br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")&"."
							note = note & "<br>UWMC HMC Pharmacy Services"
							note = note & "<br>Box 356015"
							note = note & "<br></html>"
							
							response.Write note

						End If
						
						If objRS2("EduAuthenticatedBy")=objRS2("EmployFName")&" "& objRS2("EmployLName") and objRS2("EducationType")="Pharmacy Post-donation Education" then

							'File name and path we are creating/writing to
							patno = "U"&Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

							note = "<html>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")
							note = note & "<br>Pharmacy Progress Note - "&objRS2("Program")&" Education"
							note = note & "<br>Service Date: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")

							PeopleAtEdu=""
							If objRS2("SpouseatEdu") then  PeopleAtEdu = " and spouse, "&objRS2("SpouseEdu")
							If objRS2("PartneratEdu") then PeopleAtEdu = PeopleAtEdu&" and partner, "&objRS2("PartnerEdu")
							If objRS2("MotheratEdu") then PeopleAtEdu = PeopleAtEdu&" and mother, "&objRS2("MotherEdu")
							If objRS2("FatheratEdu") then PeopleAtEdu = PeopleAtEdu&" and father, "&objRS2("FatherEdu")
							If objRS2("SonatEdu") then PeopleAtEdu = PeopleAtEdu&" and son(s), "&objRS2("SonEdu")
							If objRS2("DaughteratEdu") then PeopleAtEdu = PeopleAtEdu&" and daughter(s), "&objRS2("DaughterEdu")
							If objRS2("OtheratEdu") then PeopleAtEdu = PeopleAtEdu&" and other(s), "&objRS2("OtherEdu")

                            note = note & "<p><br><b><font size=+1>Transplant Pharmacist Clinic Note: Post-"&objRS2("Program")&" Education</font></b>"
                                                        
                            note = note & "<p>PERSON(S) EDUCATED: "&objRS2("Program")&" "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu&"." 
                                                                                 
                            If Len(objRS2("DonorAnticipatedTx"))>0 then note = note &"<br>Date of transplant: "&objRS2("DonorAnticipatedTx")
                            If Len(objRS2("DonorRecipientRelation"))>0 then note = note &"<br>Recipient name/relation: "&objRS2("DonorRecipientRelation")
                            
                            If Len(objRS2("PMH"))>0 then note = note &"<br><br><b>PMH:</b><br>"&Replace(objRS2("PMH"),vbCrLf,"<BR>")&"." 
                            
                            If Len(objRS2("ClinicalIssue"))>0 then note = note &"<br><br><b>Clinic Issue:</b><br>"&Replace(objRS2("ClinicalIssue"),vbCrLf,"<BR>")&"." 
                            
                            If Len(objRS2("Pharmacy"))>0 then note = note &"<br><br><b>Pharmacy:</b><br>"&Replace(objRS2("Pharmacy"),vbCrLf,"<BR>")&"." 
                            
                            If Len(objRS2("Allergies"))>0 then note = note &"<br><br><b>Allergies:</b><br>"&Replace(objRS2("Allergies"),vbCrLf,"<BR>")&"." 
                            
                            If Len(objRS2("Medications"))>0 then note = note &"<br><br><b>Current Medications:</b><br>"&Replace(objRS2("Medications"),vbCrLf,"<BR>")&"." 
                             
                            note = note & "<br><br><b>Medications compliance and education: </b>"
                            If objRS2("DonorPainMeds") then note = note & "<br>Discussed management of pain - treatment with narcotics (PCA then oral)  and acetaminophen. "
                            If objRS2("DonorConstipationMeds") then note = note & "<br>Discussed management of constipation - treatment/preventionwith stool softeners/laxatives. "
                            If objRS2("DonorNSAIDS") then note = note & "<br>Discussed limiting use of NSAIDs post-donation to preserve organ function. "
                            If objRS2("DonorProviderInformed") then note = note & "<br>Discussed informing health care providers that you are a "&objRS2("Program")&" and need to avoid nephro-toxic medications. "
                            If objRS2("DonorMedManagmt") then note = note & "<br>Discussed with patient which medications should be held and restarted pre and post-surgery. "
                            
                            If Len(objRS2("PlanOther"))>0 then note = note &"<br><br><b>Assessment/Plan:</b><br>"&Replace(objRS2("PlanOther"),vbCrLf,"<BR>")
                            
                            If Len(objRS2("SpecIssues"))>0 then note = note & "<BR><br><b>ADDITIONAL TOPICS: </b><br>"&objRS2("SpecIssues")&"."
                            
                            note = note & "<br><br>TIME SPENT TEACHING: "&objRS2("EducationMinutes")&" min."

							
							note = note & "<p><b>Signature Line</b>"
							note = note & "<br>Electronically Reviewed/Signed On: "&objRS2("EduAuthenticatedDate")
                            note = note & "<br>______________________________________________________"
							note = note & "<br><br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")&"."
							note = note & "<br>UWMC HMC Pharmacy Services"
							note = note & "<br>Box 356015"
							note = note & "<br></html>"
							
							response.Write note

						End If					
						
						If objRS2("EduAuthenticatedBy")=objRS2("EmployFName")&" "& objRS2("EmployLName") and objRS2("EducationType")="Pharmacy Donor Inpatient Education" then

							'File name and path we are creating/writing to
							patno = "U"&Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

							note = "<html>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")
							note = note & "<br>Pharmacy Progress Note - Inpt Record"
							note = note & "<br>Service Date: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")

							PeopleAtEdu=""
							If objRS2("SpouseatEdu") then  PeopleAtEdu = " and spouse, "&objRS2("SpouseEdu")
							If objRS2("PartneratEdu") then PeopleAtEdu = PeopleAtEdu&" and partner, "&objRS2("PartnerEdu")
							If objRS2("MotheratEdu") then PeopleAtEdu = PeopleAtEdu&" and mother, "&objRS2("MotherEdu")
							If objRS2("FatheratEdu") then PeopleAtEdu = PeopleAtEdu&" and father, "&objRS2("FatherEdu")
							If objRS2("SonatEdu") then PeopleAtEdu = PeopleAtEdu&" and son(s), "&objRS2("SonEdu")
							If objRS2("DaughteratEdu") then PeopleAtEdu = PeopleAtEdu&" and daughter(s), "&objRS2("DaughterEdu")
							If objRS2("OtheratEdu") then PeopleAtEdu = PeopleAtEdu&" and other(s), "&objRS2("OtherEdu")

                            note = note & "<p><br><b><font size=+1>Transplant Pharmacist Clinic Note: Inpatient Education</font></b>"
                                                        
                            note = note & "<p>PERSON(S) EDUCATED: "&objRS2("Program")&" "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu&"." 
                                                                                 
                            If Len(objRS2("DonorAnticipatedTx"))>0 then note = note &"<br>Date of transplant: "&objRS2("DonorAnticipatedTx")
                            If Len(objRS2("DonorRecipientRelation"))>0 then note = note &"<br>Recipient name/relation: "&objRS2("DonorRecipientRelation")
                            
                             
                            note = note & "<br><br><b>Medications compliance and education: </b>"
                            If objRS2("DonorIPRound") then note = note & "<br>I saw the patient on multidisciplinary rounds with the transplant tream. "
                            If objRS2("DonorMedManagmt") then note = note & "<br>I discussed the pharmacologic management of organ donation with the patient, including narcotic pain medications, stool softeners, laxatives, etc. "
                            If objRS2("DonorIPQuestionsAnswered") then note = note & "<br>Patient was given the opportunity to ask questions, and those questions were addressed. "
                            If objRS2("DonorIPNoMedPb") then note = note & "<br>The patient has no further pharmacologic problems at this time. "
                            If objRS2("DonorIPToContactPharmacist") then note = note & "<br>Patient was advised to ask nurse to contact transplant clinical pharmacist if questions arose. "
                            
                            
                            If Len(objRS2("SpecIssues"))>0 then note = note & "<BR><br><b>ADDITIONAL TOPICS: </b><br>"&objRS2("SpecIssues")&"."
                            
                            note = note & "<br><br>TIME SPENT TEACHING: "&objRS2("EducationMinutes")&" min."

							
							note = note & "<p><b>Signature Line</b>"
							note = note & "<br>Electronically Reviewed/Signed On: "&objRS2("EduAuthenticatedDate")
                            note = note & "<br>______________________________________________________"
							note = note & "<br><br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")&"."
							note = note & "<br>UWMC HMC Pharmacy Services"
							note = note & "<br>Box 356015"
							note = note & "<br></html>"
							
							response.Write note

						End If			

					%>
				<input type="hidden" name="txtSaveNote" value="<%=note%>" ID="Hidden1">
				</form>
				<%Else%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							 <td><form action="PharmDonorEducation.asp?EduID=<%=Request.QueryString("EduID")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type="hidden" name=txtEduUpdates value=<%=objRS2("EduUpdates")%> >

							</td>
							 <td>Gender: <font color="Red"><%=objRS2("Gender")%></font></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
							<td><p>Type: <font color="Red"><%=objRS2("EducationType")%></font></p></td>

					</tr>
					</table>
					<hr color="#191995">
            <%

			

			if objRS2("EducationType")="Pharmacy Pre-donation Education" then
			 If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then%>



					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees Where Job='Pharm' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtPharmID ID="Select5">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("EmployeeID")%>" <% If objRS2("PharmID")=objRS3("EmployeeID") Then Response.Write "Selected"%>>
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
								<td width="18%" ><input type=text name=txtEducationDate onBlur="validate_date(this,'TalkDate')" maxlength=10 size=10 value=<%=objRS2("EducationDate")%> ID="Text22"></td>
								<td width="22%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="26%"><input type=text name=txtEducationTime maxlength=50 size=10 value="<%=objRS2("EducationTime")%>" ID="Text23"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table13">
                        <tr>
								<td colspan="4" ><font face="Arial Black">Present for Education</font></td>
						</tr>
						<tr>
								<td width="13%"></td>
								<td ><input type=checkbox name="txtPatientEdu" value=1 <%if objRS2("PatientEdu") then Response.Write "CHECKED"%> ID="Checkbox12">Patient</td>
								<td ><input type=checkbox name="txtSpouseatEdu" value=1 <%if objRS2("SpouseatEdu") then Response.Write "CHECKED"%> ID="Checkbox13">Spouse:<input type=text name=txtSpouseEdu maxlength=50 size=20 value="<%=objRS2("SpouseEdu")%>" ID="Text24"></td>
								<td><input type=checkbox name="txtPartneratEdu" value=1 <%if objRS2("PartneratEdu") then Response.Write "CHECKED"%> ID="Checkbox14">Partner:<input type=text name=txtPartnerEdu maxlength=50 size=22 value="<%=objRS2("PartnerEdu")%>" ID="Text25"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtSonatEdu" value=1 <%if objRS2("SonatEdu") then Response.Write "CHECKED"%> ID="Checkbox20">Son(s):<input type=text name=txtSonEdu maxlength=50 size=32 value="<%=objRS2("SonEdu")%>" ID="Text26"></td>
								<td><input type=checkbox name="txtFatheratEdu" value=1 <%if objRS2("FatheratEdu") then Response.Write "CHECKED"%> ID="Checkbox22">Father:<input type=text name=txtFatherEdu maxlength=50 size=22 value="<%=objRS2("FatherEdu")%>" ID="Text27"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratEdu" value=1 <%if objRS2("DaughteratEdu") then Response.Write "CHECKED"%> ID="Checkbox38">Daughter(s):<input type=text name=txtDaughterEdu maxlength=50 size=27 value="<%=objRS2("DaughterEdu")%>" ID="Text28"></td>
								<td><input type=checkbox name="txtMotheratEdu" value=1 <%if objRS2("MotheratEdu") then Response.Write "CHECKED"%> ID="Checkbox23">Mother:<input type=text name=txtMotherEdu maxlength=50 size=22 value="<%=objRS2("MotherEdu")%>" ID="Text1"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratEdu" value=1 <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%> ID="Checkbox39">Other(s):<input type=text name=txtOtherEdu maxlength=50 size=69 value="<%=objRS2("OtherEdu")%>" ID="Text29"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<%if len(objRS2("EducationMinutes"))>0 then %>
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="<%=objRS2("EducationMinutes")%>" ID="Text30">
								<%else %>
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="15" ID="Text2">
								<%end if %>
								minutes spent with patient.
								</td>

						</tr>
						<tr>
						    <td ></td>
						    <td colspan="3" >Date of anticipated transplant: <input type=text name="txtDonorAnticipatedTx"  maxlength=50 size=20 value="<%=objRS2("DonorAnticipatedTx")%>" ></td>
						</tr>
						<tr>
						    <td ></td>
						    <td colspan="3" >Recipient name/relation: <input type=text name="txtDonorRecipientRelation"  maxlength=50 size=50 value="<%=objRS2("DonorRecipientRelation")%>" ></td>
						</tr>

						</table>
					<hr>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table14">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">PMH</font></p></td>
						</tr>
						
						<tr>
							<td>
								</td>
							<td  colspan="2" >
							<textarea rows=4 cols=60 name=txtPMH ID="Textarea7"><%=objRS2("PMH")%></textarea></td>
						</tr>
						
						
					
						<tr>
							<td>
							</td>
							<td colspan="2" bgcolor="#dbdbdb"><p><font face="Arial Black">Clinic Issue</font></p></td>
						</tr>
					
						<tr>
							<td></td>
							<td  colspan="2" >
							<textarea rows=4 cols=60 name=txtClinicalIssue ID="Textarea5"><%=objRS2("ClinicalIssue")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Pharmacy</font></p></td>
						</tr>
						
						<tr>
							<td></td>
							<td  colspan="2" >
							<textarea rows=4 cols=60 name=txtPharmacy ID="Textarea3"><%=objRS2("Pharmacy")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Allergies</font></p></td>
						</tr>
												
						<tr>
							<td></td>
							<td  colspan="2" >
							<textarea rows=4 cols=60 name=txtAllergies ID="Textarea4"><%=objRS2("Allergies")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb"><p><font face="Arial Black">Current Medications</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td  colspan="2" >
							<textarea rows=4 cols=60 name=txtMedications ID="Textarea6"><%=objRS2("Medications")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb"><p><font face="Arial Black">Medications compliance and education</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtDonorPainMeds" value=1 <%if objRS2("DonorPainMeds") then Response.Write "CHECKED"%> ID="Checkbox33">Pain management</td>
						<td><input type=checkbox name="txtDonorConstipationMeds" value=1 <%if objRS2("DonorConstipationMeds")  then Response.Write "CHECKED"%> ID="Checkbox34">Constipation management</td>
						</tr>
                        <tr>
							<td></td>
							<td><input type=checkbox name="txtDonorNSAIDS" value=1 <%if objRS2("DonorNSAIDS") then Response.Write "CHECKED"%> ID="Checkbox1">NSAIDs use</td>
						    <td><input type=checkbox name="txtDonorProviderInformed" value=1 <%if objRS2("DonorProviderInformed") then Response.Write "CHECKED"%> ID="Checkbox3">Informing provider of donation status</td>
						    
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtDonorMedManagmt" value=1 <%if objRS2("DonorMedManagmt") then Response.Write "CHECKED"%> ID="Checkbox2">Periop meds management</td>
						    <td></td>
						</tr>
						
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Assessment/Plan</font></p></td>
						</tr>
												
						<tr>
							<td></td>
							<td  colspan="2" >
							<textarea rows=4 cols=60 name=txtPlanOther ID="Textarea1"><%=objRS2("PlanOther")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Other Discussion</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2">
							<textarea rows=4 cols=60 name=txtSpecIssues ID="Textarea2"><%=objRS2("SpecIssues")%></textarea></td>

						</tr>
					</table>
				<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table28">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
									<%If Request.Form("Action") = "Change" then%>
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit9">
										<Input Type="reset" Value="Reset" ID="Reset5" NAME="Reset3">
									<%Else%>
										<input type=submit name="Action" value="Save" ID="Submit10">
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit11">
										<Input Type="reset" Value="Reset" ID="Reset6" NAME="Reset4">

									<%End If%>

								<%end If%>
							</form></td>

						</tr>
					</table>

				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table29">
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
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table30">
                        <tr>
								<td colspan="4" ><font face="Arial Black">Present for Education</font></td>
						</tr>
						<tr>
								<td width="13%" ></td>
								<td ><%if objRS2("PatientEdu") then Response.Write "&#9632"%>Patient</td>
								<td ><%if objRS2("SpouseatEdu") then Response.Write "&#9632"%>Spouse: <%=objRS2("SpouseEdu")%></td>
								<td><%if objRS2("PartneratEdu") then Response.Write "&#9632"%>Partner: <%=objRS2("PartnerEdu")%></td>
						</tr>
						 
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("SonatEdu") then Response.Write "&#9632"%>Son(s):<%=objRS2("SonEdu")%></td>
								<td><%if objRS2("FatheratEdu") then Response.Write "&#9632"%>Father:<%=objRS2("FatherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("DaughteratEdu") then Response.Write "&#9632"%>Daughter(s):<%=objRS2("DaughterEdu")%></td>
								<td><%if objRS2("MotheratEdu") then Response.Write "&#9632"%>Mother: <%=objRS2("MotherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><%if objRS2("OtheratEdu") then Response.Write "&#9632"%>Other(s):<%=objRS2("OtherEdu")%></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS2("EducationMinutes")%>	minutes spent with patient. </td>
						</tr>
						<tr>
						    <td ></td>
						    <td colspan="3" >Date of anticipated transplant: <%=objRS2("DonorAnticipatedTx")%> </td>
						</tr>
						<tr>
						    <td ></td>
						    <td colspan="3" >Recipient name/relation: <%=objRS2("DonorRecipientRelation")%> </td>
						</tr>
						</table>
					<hr>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table31">
						
						
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">PMH</font></p></td>
						</tr>
						
						<tr>
							<td></td>
							<td  colspan="2" ><%=objRS2("PMH")%></td>

						</tr>
					    <tr>
							<td>
							</td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Clinic Issue</font></p></td>
						</tr>
						
						<tr>
							<td></td>
                            <td  colspan="2" ><%=objRS2("ClinicalIssue")%></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Pharmacy</font></p></td>
						</tr>
						
						<tr>
							<td></td>
                            <td  colspan="2" ><%=objRS2("Pharmacy")%></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Allergies</font></p></td>
						</tr>
						
						<tr>
							<td></td>
                            <td  colspan="2" ><%=objRS2("Allergies")%></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb"><p><font face="Arial Black">Medications</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("DonorPainMeds")  then Response.Write "&#9632"%>Pain management</td>
						<td><%if objRS2("DonorConstipationMeds")  then Response.Write "&#9632"%>Constipation management</td>
						</tr>
						 <tr>
							<td></td>
							<td><%if objRS2("DonorNSAIDS")  then Response.Write "&#9632"%>NSAIDs use</td>
							<td><%if objRS2("DonorProviderInformed") then Response.Write "&#9632"%>Informing provider of donation status</td>
						    
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("DonorMedManagmt") then Response.Write "&#9632"%>Periop meds management</td>
						    <td></td>
						</tr>
                       
						
						<tr>
							<td></td>
                            <td  colspan="2" ><%=objRS2("Medications")%></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Assessment/Plan</font></p></td>
						</tr>
						
						<tr>
							<td></td>
                            <td  colspan="2" ><%=objRS2("PlanOther")%></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb"><p><font face="Arial Black">Other Discussion</font></p></td>
						</tr>
						
						<tr>
							<td></td>
							<td colspan="2"><%If len(objRS2("SpecIssues"))>0 then  response.Write objRS2("SpecIssues")%></td>

						</tr>
					</table>

					<hr>
					Saved by <%=objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table32">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name="Action" value="Change" ID="Submit13">
								<%end If%>
							</form></td>

						</tr>
					</table>

					<!--<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>
					-->
				<%End If
				
				
		elseif objRS2("EducationType")="Pharmacy Post-donation Education" then
			 If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then%>



					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees Where Job='Pharm' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtPharmID ID="Select1">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("EmployeeID")%>" <% If objRS2("PharmID")=objRS3("EmployeeID") Then Response.Write "Selected"%>>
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
								<td width="18%" ><input type=text name=txtEducationDate onBlur="validate_date(this,'TalkDate')" maxlength=10 size=10 value=<%=objRS2("EducationDate")%> ID="Text3"></td>
								<td width="22%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="26%"><input type=text name=txtEducationTime maxlength=50 size=10 value="<%=objRS2("EducationTime")%>" ID="Text4"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
                        <tr>
								<td colspan="4" ><font face="Arial Black">Present for Education</font></td>
						</tr>
						<tr>
								<td width="13%"></td>
								<td ><input type=checkbox name="txtPatientEdu" value=1 <%if objRS2("PatientEdu") then Response.Write "CHECKED"%> ID="Checkbox4">Patient</td>
								<td ><input type=checkbox name="txtSpouseatEdu" value=1 <%if objRS2("SpouseatEdu") then Response.Write "CHECKED"%> ID="Checkbox5">Spouse:<input type=text name=txtSpouseEdu maxlength=50 size=20 value="<%=objRS2("SpouseEdu")%>" ID="Text5"></td>
								<td><input type=checkbox name="txtPartneratEdu" value=1 <%if objRS2("PartneratEdu") then Response.Write "CHECKED"%> ID="Checkbox6">Partner:<input type=text name=txtPartnerEdu maxlength=50 size=22 value="<%=objRS2("PartnerEdu")%>" ID="Text6"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtSonatEdu" value=1 <%if objRS2("SonatEdu") then Response.Write "CHECKED"%> ID="Checkbox7">Son(s):<input type=text name=txtSonEdu maxlength=50 size=32 value="<%=objRS2("SonEdu")%>" ID="Text7"></td>
								<td><input type=checkbox name="txtFatheratEdu" value=1 <%if objRS2("FatheratEdu") then Response.Write "CHECKED"%> ID="Checkbox8">Father:<input type=text name=txtFatherEdu maxlength=50 size=22 value="<%=objRS2("FatherEdu")%>" ID="Text8"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratEdu" value=1 <%if objRS2("DaughteratEdu") then Response.Write "CHECKED"%> ID="Checkbox9">Daughter(s):<input type=text name=txtDaughterEdu maxlength=50 size=27 value="<%=objRS2("DaughterEdu")%>" ID="Text9"></td>
								<td><input type=checkbox name="txtMotheratEdu" value=1 <%if objRS2("MotheratEdu") then Response.Write "CHECKED"%> ID="Checkbox10">Mother:<input type=text name=txtMotherEdu maxlength=50 size=22 value="<%=objRS2("MotherEdu")%>" ID="Text10"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratEdu" value=1 <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%> ID="Checkbox11">Other(s):<input type=text name=txtOtherEdu maxlength=50 size=69 value="<%=objRS2("OtherEdu")%>" ID="Text11"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<%if len(objRS2("EducationMinutes"))>0 then %>
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="<%=objRS2("EducationMinutes")%>" ID="Text12">
								<%else %>
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="15" ID="Text13">
								<%end if %>
								minutes spent with patient.
								</td>

						</tr>
						<tr>
						    <td ></td>
						    <td colspan="3" >Date of transplant: <input type=text name="txtDonorAnticipatedTx"  maxlength=50 size=20 value="<%=objRS2("DonorAnticipatedTx")%>" ></td>
						</tr>
						<tr>
						    <td ></td>
						    <td colspan="3" >Recipient name/relation: <input type=text name="txtDonorRecipientRelation"  maxlength=50 size=50 value="<%=objRS2("DonorRecipientRelation")%>" ></td>
						</tr>

						</table>
					<hr>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">PMH</font></p></td>
						</tr>
						
						<tr>
							<td>
								</td>
							<td  colspan="2" >
							<textarea rows=4 cols=60 name=txtPMH ID="Textarea8"><%=objRS2("PMH")%></textarea></td>
						</tr>
						
						
					
						<tr>
							<td>
							</td>
							<td colspan="2" bgcolor="#dbdbdb"><p><font face="Arial Black">Clinic Issue</font></p></td>
						</tr>
					
						<tr>
							<td></td>
							<td  colspan="2" >
							<textarea rows=4 cols=60 name=txtClinicalIssue ID="Textarea9"><%=objRS2("ClinicalIssue")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Pharmacy</font></p></td>
						</tr>
						
						<tr>
							<td></td>
							<td  colspan="2" >
							<textarea rows=4 cols=60 name=txtPharmacy ID="Textarea10"><%=objRS2("Pharmacy")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Allergies</font></p></td>
						</tr>
												
						<tr>
							<td></td>
							<td  colspan="2" >
							<textarea rows=4 cols=60 name=txtAllergies ID="Textarea11"><%=objRS2("Allergies")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb"><p><font face="Arial Black">Current Medications</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td  colspan="2" >
							<textarea rows=4 cols=60 name=txtMedications ID="Textarea12"><%=objRS2("Medications")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb"><p><font face="Arial Black">Medications compliance and education</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtDonorPainMeds" value=1 <%if objRS2("DonorPainMeds") then Response.Write "CHECKED"%> ID="Checkbox15">Pain management</td>
						<td><input type=checkbox name="txtDonorConstipationMeds" value=1 <%if objRS2("DonorConstipationMeds")  then Response.Write "CHECKED"%> ID="Checkbox16">Constipation management</td>
						</tr>
                        <tr>
							<td></td>
							<td><input type=checkbox name="txtDonorNSAIDS" value=1 <%if objRS2("DonorNSAIDS") then Response.Write "CHECKED"%> ID="Checkbox17">NSAIDs use</td>
						    <td><input type=checkbox name="txtDonorProviderInformed" value=1 <%if objRS2("DonorProviderInformed") then Response.Write "CHECKED"%> ID="Checkbox18">Informing provider of donation status</td>
						    
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtDonorMedManagmt" value=1 <%if objRS2("DonorMedManagmt") then Response.Write "CHECKED"%> ID="Checkbox19">Periop meds management</td>
						    <td></td>
						</tr>
						
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Assessment/Plan</font></p></td>
						</tr>
												
						<tr>
							<td></td>
							<td  colspan="2" >
							<textarea rows=4 cols=60 name=txtPlanOther ID="Textarea13"><%=objRS2("PlanOther")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Other Discussion</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2">
							<textarea rows=4 cols=60 name=txtSpecIssues ID="Textarea14"><%=objRS2("SpecIssues")%></textarea></td>

						</tr>
					</table>
				<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
									<%If Request.Form("Action") = "Change" then%>
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit1">
										<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset3">
									<%Else%>
										<input type=submit name="Action" value="Save" ID="Submit2">
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit3">
										<Input Type="reset" Value="Reset" ID="Reset2" NAME="Reset4">

									<%End If%>

								<%end If%>
							</form></td>

						</tr>
					</table>

				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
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
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
                        <tr>
								<td colspan="4" ><font face="Arial Black">Present for Education</font></td>
						</tr>
						<tr>
								<td width="13%" ></td>
								<td ><%if objRS2("PatientEdu") then Response.Write "&#9632"%>Patient</td>
								<td ><%if objRS2("SpouseatEdu") then Response.Write "&#9632"%>Spouse: <%=objRS2("SpouseEdu")%></td>
								<td><%if objRS2("PartneratEdu") then Response.Write "&#9632"%>Partner: <%=objRS2("PartnerEdu")%></td>
						</tr>
						 
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("SonatEdu") then Response.Write "&#9632"%>Son(s):<%=objRS2("SonEdu")%></td>
								<td><%if objRS2("FatheratEdu") then Response.Write "&#9632"%>Father:<%=objRS2("FatherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("DaughteratEdu") then Response.Write "&#9632"%>Daughter(s):<%=objRS2("DaughterEdu")%></td>
								<td><%if objRS2("MotheratEdu") then Response.Write "&#9632"%>Mother: <%=objRS2("MotherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><%if objRS2("OtheratEdu") then Response.Write "&#9632"%>Other(s):<%=objRS2("OtherEdu")%></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS2("EducationMinutes")%>	minutes spent with patient. </td>
						</tr>
						<tr>
						    <td ></td>
						    <td colspan="3" >Date of transplant: <%=objRS2("DonorAnticipatedTx")%> </td>
						</tr>
						<tr>
						    <td ></td>
						    <td colspan="3" >Recipient name/relation: <%=objRS2("DonorRecipientRelation")%> </td>
						</tr>
						</table>
					<hr>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table8">
						
						
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">PMH</font></p></td>
						</tr>
						
						<tr>
							<td></td>
							<td  colspan="2" ><%=objRS2("PMH")%></td>

						</tr>
					    <tr>
							<td>
							</td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Clinic Issue</font></p></td>
						</tr>
						
						<tr>
							<td></td>
                            <td  colspan="2" ><%=objRS2("ClinicalIssue")%></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Pharmacy</font></p></td>
						</tr>
						
						<tr>
							<td></td>
                            <td  colspan="2" ><%=objRS2("Pharmacy")%></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Allergies</font></p></td>
						</tr>
						
						<tr>
							<td></td>
                            <td  colspan="2" ><%=objRS2("Allergies")%></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb"><p><font face="Arial Black">Medications</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("DonorPainMeds")  then Response.Write "&#9632"%>Pain management</td>
						<td><%if objRS2("DonorConstipationMeds")  then Response.Write "&#9632"%>Constipation management</td>
						</tr>
						 <tr>
							<td></td>
							<td><%if objRS2("DonorNSAIDS")  then Response.Write "&#9632"%>NSAIDs use</td>
							<td><%if objRS2("DonorProviderInformed") then Response.Write "&#9632"%>Informing provider of donation status</td>
						    
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("DonorMedManagmt") then Response.Write "&#9632"%>Periop meds management</td>
						    <td></td>
						</tr>
                       
						
						<tr>
							<td></td>
                            <td  colspan="2" ><%=objRS2("Medications")%></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Assessment/Plan</font></p></td>
						</tr>
						
						<tr>
							<td></td>
                            <td  colspan="2" ><%=objRS2("PlanOther")%></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb"><p><font face="Arial Black">Other Discussion</font></p></td>
						</tr>
						
						<tr>
							<td></td>
							<td colspan="2"><%If len(objRS2("SpecIssues"))>0 then  response.Write objRS2("SpecIssues")%></td>

						</tr>
					</table>

					<hr>
					Saved by <%=objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table9">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name="Action" value="Change" ID="Submit4">
								<%end If%>
							</form></td>

						</tr>
					</table>

					<!--<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>
					-->
				<%End If		
				
				elseif objRS2("EducationType")="Pharmacy Donor Inpatient Education" then
			     If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then%>



					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table10">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees Where Job='Pharm' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtPharmID ID="Select2">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("EmployeeID")%>" <% If objRS2("PharmID")=objRS3("EmployeeID") Then Response.Write "Selected"%>>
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
								<td width="18%" ><input type=text name=txtEducationDate onBlur="validate_date(this,'TalkDate')" maxlength=10 size=10 value=<%=objRS2("EducationDate")%> ID="Text14"></td>
								<td width="22%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="26%"><input type=text name=txtEducationTime maxlength=50 size=10 value="<%=objRS2("EducationTime")%>" ID="Text15"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table11">
                        <tr>
								<td colspan="4" ><font face="Arial Black">Present for Education</font></td>
						</tr>
						<tr>
								<td width="13%"></td>
								<td ><input type=checkbox name="txtPatientEdu" value=1 <%if objRS2("PatientEdu") then Response.Write "CHECKED"%> ID="Checkbox21">Patient</td>
								<td ><input type=checkbox name="txtSpouseatEdu" value=1 <%if objRS2("SpouseatEdu") then Response.Write "CHECKED"%> ID="Checkbox24">Spouse:<input type=text name=txtSpouseEdu maxlength=50 size=20 value="<%=objRS2("SpouseEdu")%>" ID="Text16"></td>
								<td><input type=checkbox name="txtPartneratEdu" value=1 <%if objRS2("PartneratEdu") then Response.Write "CHECKED"%> ID="Checkbox25">Partner:<input type=text name=txtPartnerEdu maxlength=50 size=22 value="<%=objRS2("PartnerEdu")%>" ID="Text17"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtSonatEdu" value=1 <%if objRS2("SonatEdu") then Response.Write "CHECKED"%> ID="Checkbox26">Son(s):<input type=text name=txtSonEdu maxlength=50 size=32 value="<%=objRS2("SonEdu")%>" ID="Text18"></td>
								<td><input type=checkbox name="txtFatheratEdu" value=1 <%if objRS2("FatheratEdu") then Response.Write "CHECKED"%> ID="Checkbox27">Father:<input type=text name=txtFatherEdu maxlength=50 size=22 value="<%=objRS2("FatherEdu")%>" ID="Text19"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratEdu" value=1 <%if objRS2("DaughteratEdu") then Response.Write "CHECKED"%> ID="Checkbox28">Daughter(s):<input type=text name=txtDaughterEdu maxlength=50 size=27 value="<%=objRS2("DaughterEdu")%>" ID="Text20"></td>
								<td><input type=checkbox name="txtMotheratEdu" value=1 <%if objRS2("MotheratEdu") then Response.Write "CHECKED"%> ID="Checkbox29">Mother:<input type=text name=txtMotherEdu maxlength=50 size=22 value="<%=objRS2("MotherEdu")%>" ID="Text21"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratEdu" value=1 <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%> ID="Checkbox30">Other(s):<input type=text name=txtOtherEdu maxlength=50 size=69 value="<%=objRS2("OtherEdu")%>" ID="Text31"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<%if len(objRS2("EducationMinutes"))>0 then %>
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="<%=objRS2("EducationMinutes")%>" ID="Text32">
								<%else %>
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="15" ID="Text33">
								<%end if %>
								minutes spent with patient.
								</td>

						</tr>
						<tr>
						    <td ></td>
						    <td colspan="3" >Date of transplant: <input type=text name="txtDonorAnticipatedTx"  maxlength=50 size=20 value="<%=objRS2("DonorAnticipatedTx")%>" ></td>
						</tr>
						<tr>
						    <td ></td>
						    <td colspan="3" >Recipient name/relation: <input type=text name="txtDonorRecipientRelation"  maxlength=50 size=50 value="<%=objRS2("DonorRecipientRelation")%>" ></td>
						</tr>

						</table>
					<hr>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table12">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Medications compliance and education</font></p></td>
						</tr>
						<tr>
							<td><%If FullAccess and Len(Request.Form("Action"))=0 then%>
								<input type=submit name="Action" value="Check-all" >
								<%end If%>
								</td>
							<td><input type=checkbox name="txtDonorIPRound" value=1 <%if objRS2("DonorIPRound") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox31">Seen on multidisciplinary round</td>
						<td><input type=checkbox name="txtDonorMedManagmt" value=1 <%if objRS2("DonorMedManagmt") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%> ID="Checkbox32">Pharmacologic management</td>
						</tr>
                        <tr>
							<td></td>
							<td><input type=checkbox name="txtDonorIPQuestionsAnswered" value=1 <%if objRS2("DonorIPQuestionsAnswered") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox35">Questions addressed</td>
						    <td><input type=checkbox name="txtDonorIPNoMedPb" value=1 <%if objRS2("DonorIPNoMedPb") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox36">No medications issues</td>
						    
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtDonorIPToContactPharmacist" value=1 <%if objRS2("DonorIPToContactPharmacist") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Contact tx pharmacist if questions</td>
			
						    <td></td>
						</tr>
												
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Other Discussion</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2">
							<textarea rows=4 cols=60 name=txtSpecIssues ID="Textarea21"><%=objRS2("SpecIssues")%></textarea></td>

						</tr>
					</table>
				<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table15">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
									<%If Request.Form("Action") = "Change" then%>
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit5">
										<Input Type="reset" Value="Reset" ID="Reset3" NAME="Reset3">
									<%Else%>
										<input type=submit name="Action" value="Save" ID="Submit6">
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit7">
										<Input Type="reset" Value="Reset" ID="Reset4" NAME="Reset4">

									<%End If%>

								<%end If%>
							</form></td>

						</tr>
					</table>

				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table16">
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
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table17">
                        <tr>
								<td colspan="4" ><font face="Arial Black">Present for Education</font></td>
						</tr>
						<tr>
								<td width="13%" ></td>
								<td ><%if objRS2("PatientEdu") then Response.Write "&#9632"%>Patient</td>
								<td ><%if objRS2("SpouseatEdu") then Response.Write "&#9632"%>Spouse: <%=objRS2("SpouseEdu")%></td>
								<td><%if objRS2("PartneratEdu") then Response.Write "&#9632"%>Partner: <%=objRS2("PartnerEdu")%></td>
						</tr>
						 
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("SonatEdu") then Response.Write "&#9632"%>Son(s):<%=objRS2("SonEdu")%></td>
								<td><%if objRS2("FatheratEdu") then Response.Write "&#9632"%>Father:<%=objRS2("FatherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("DaughteratEdu") then Response.Write "&#9632"%>Daughter(s):<%=objRS2("DaughterEdu")%></td>
								<td><%if objRS2("MotheratEdu") then Response.Write "&#9632"%>Mother: <%=objRS2("MotherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><%if objRS2("OtheratEdu") then Response.Write "&#9632"%>Other(s):<%=objRS2("OtherEdu")%></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS2("EducationMinutes")%>	minutes spent with patient. </td>
						</tr>
						<tr>
						    <td ></td>
						    <td colspan="3" >Date of transplant: <%=objRS2("DonorAnticipatedTx")%> </td>
						</tr>
						<tr>
						    <td ></td>
						    <td colspan="3" >Recipient name/relation: <%=objRS2("DonorRecipientRelation")%> </td>
						</tr>
						</table>
					<hr>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table18">
						
						
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Medications compliance and education</font></p></td>
						</tr>
												
						<tr>
							<td></td>
							<td><%if objRS2("DonorIPRound")  then Response.Write "&#9632"%>Seen on multidisciplinary round</td>
						<td><%if objRS2("DonorMedManagmt")  then Response.Write "&#9632"%>Pharmacologic management</td>
						</tr>
						 <tr>
							<td></td>
							<td><%if objRS2("DonorIPQuestionsAnswered") then Response.Write "&#9632"%>Questions addressed</td>
						    <td><%if objRS2("DonorIPNoMedPb") then Response.Write "&#9632"%>No medications issues</td>
						    
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("DonorIPToContactPharmacist") then Response.Write "&#9632"%>Contact tx pharmacist if questions</td>
						    <td></td>
					    </tr>
                       						
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb"><p><font face="Arial Black">Other Discussion</font></p></td>
						</tr>
						
						<tr>
							<td></td>
							<td colspan="2"><%If len(objRS2("SpecIssues"))>0 then  response.Write objRS2("SpecIssues")%></td>

						</tr>
					</table>

					<hr>
					Saved by <%=objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table19">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name="Action" value="Change" ID="Submit8">
								<%end If%>
							</form></td>

						</tr>
					</table>

					<!--<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>
					-->
				<%End If	
				
				End if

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

					</td>
			</tr>
		</table>
	</body>

</html>