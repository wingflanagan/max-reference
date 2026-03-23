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
					Dim objRSNurse
					Dim oConn
					Dim strValues
					Dim maxnum
					Dim strSQL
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
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Dim PrimIns
					PrimIns = ""
					Dim SecIns
					SecIns = ""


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
					<hr>
				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing
					
					'Find last referral ID
					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open  "Select ReferralID from Workup Where PatientID="&Request.QueryString("ID")&"  order by ReferralDate desc", Oconn, 1, 3
					dim lastReferralID
					lastReferralID=""
					if not objRS1.eof then
					lastReferralID=objRS1("ReferralID")
					End if
						objRS1.Close
						Set objRS1 = Nothing

' *******************************************************************************************************
' * Step1: Display the Test Scheduling data of a selected patient from scroll bar
' *******************************************************************************************************
			

			

				If Request.Form("Action") = "UpdateEducation" Then

					'Set required variables
					adCmdText = 1

					
					If Len(Request.Form("txtNewEducationDate"))>0 Then
					
					    If Request.Form("txtNewEducationType") ="Interdisciplinary Rounding Note" then
					        Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
						    objRSNurse.Open "Select EmployFname, EmployLName from Employees Where EmployeeID="&Cstr(Request.Form("cboNurseID"))&"  ", Oconn, 1, 3
    								
    					
					        strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy "
						    strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Interdisciplinary Rounding Note','" & Cstr(Request.Form("txtNewEducationDate"))&"', '"& Cstr(objRSNurse("EmployFname"))&" "& Cstr(objRSNurse("EmployLname"))&"'  "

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
    					
				            objRSNurse.Close
						    Set objRSNurse = Nothing
					    
					    Else
					
					    Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
						objRSNurse.Open "Select EmployFname, EmployLName from Employees Where EmployeeID="&Cstr(Request.Form("cboNurseID"))&"  ", Oconn, 1, 3
								
					
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy "
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Nursing Education - "& Cstr(Request.Form("txtNewEducationType"))&"','" & Cstr(Request.Form("txtNewEducationDate"))&"', '"& Cstr(objRSNurse("EmployFname"))&" "& Cstr(objRSNurse("EmployLname"))&"'  "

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
					
				        objRSNurse.Close
						Set objRSNurse = Nothing
						
						end if

						'Start building the SQL string
						strInsert = "Insert into NursingEducation (PatientID, EducationDate"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(Request.Form("txtNewEducationDate"))&"' "

						strInsert = strInsert & ", EducationType"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewEducationType"))&"' "
					
										
						strInsert = strInsert & ", Program "
						strValues = strValues &", '" & Cstr(Request.Form("txtNewProgram"))&"' "

						strInsert = strInsert & ", NurseID"
						strValues = strValues &", " & Cstr(Request.Form("cboNurseID"))
										
						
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
						
						If Request.Form("txtNewProgram")="Liver Living Donor" or Request.Form("txtNewProgram")="Kidney Living Donor" then
						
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
						
						End If
						
						If Request.Form("txtNewProgram")="Kidney/Pancreas" then
						    If Request.Form("txtNewEducationType")="Outpatient Education" then
						        'Start building the SQL string
						        strInsert = "Insert into max_adm.NursingKPEdu (EduID,SpecGenHealth"
						        strValues = "Values (" &maxnum&",'Also we discussed general health promotion in daily living of a transplant patient. Below is the written information given to patient. Discussion of all information given to patient.'"
        					
        																	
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
						    else
						        'Start building the SQL string
						        strInsert = "Insert into max_adm.NursingKPEdu (EduID"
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
						    end if    
						
						End If
						
						If Request.Form("txtNewProgram")="Liver" then
						
						'Start building the SQL string
						strInsert = "Insert into max_adm.NursingLEdu (EduID"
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
						
						End If
						
						If Request.Form("txtNewEducationType")="Hosp Discharge Teaching" and (Request.Form("txtNewProgram")="Liver Living Donor" or Request.Form("txtNewProgram")="Kidney Living Donor" ) then
						 													
								'Start building the SQL string to update table
								strSQL = "UPDATE WorkupDonor SET "

								'Add the value to the SQL string
								strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
								
												
								strSQL = strSQL & ", IPEducationDate = '"& Cstr(Request.Form("txtNewEducationDate")) & "'"
					
								strSQL = strSQL & ", IPEducationID =  '"& Cstr(Request.Form("cboNurseID"))&"'"
								'Set the Where clause
								strSQL = strSQL & " Where (ReferralID =" & CStr(lastReferralID) &") "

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

				
				End If
				
				
				If Request.Form("Action") = "UpdatePharmacy" Then

					'Set required variables
					adCmdText = 1

					
					If Len(Request.Form("txtNewEducationDate"))>0 Then
					
					    Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
						objRSNurse.Open "Select EmployFname, EmployLName from Employees Where EmployeeID="&Cstr(Request.Form("cboPharmID"))&"  ", Oconn, 1, 3
								
					
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy "
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'" & Cstr(Request.Form("txtNewEducationType"))&"','" & Cstr(Request.Form("txtNewEducationDate"))&"', '"& Cstr(objRSNurse("EmployFname"))&" "& Cstr(objRSNurse("EmployLname"))&"'  "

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
					
				        objRSNurse.Close
						Set objRSNurse = Nothing

						'Start building the SQL string
						strInsert = "Insert into PharmEducation (PatientID, EducationDate"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(Request.Form("txtNewEducationDate"))&"' "

						strInsert = strInsert & ", EducationType"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewEducationType"))&"' "
					
										
						strInsert = strInsert & ", Program "
						strValues = strValues &", '" & Cstr(Request.Form("txtNewProgram"))&"' "

						strInsert = strInsert & ", PharmID"
						strValues = strValues &", " & Cstr(Request.Form("cboPharmID"))
										
						
						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						
						
						'Get autonumber field value of record just inserted
						strSQL="SELECT Max(EduID) AS maxnum FROM PharmEducation"
						Set objRS1 = oConn.Execute(strSQL)
						maxnum = objRS1("maxnum").Value
						objRS1.Close
						Set objRS1 = Nothing
						
						
						'Close and dereference database objects
						Set objCmd = Nothing
						
						If Request.Form("txtNewEducationType")="Pharmacy Pre-tx Class" then
						    'Start building the SQL string
						    strInsert = "Insert into max_adm.PharmacyEdu (EduID"
						    strValues = "Values (" &maxnum
    						
    												
						    strInsert = strInsert & ", PreTxClassNote"
						    strValues = strValues &", 'Preparing for transplant: "&VbCrLf&"I discussed pre-transplant preparation issues such as obtaining equipment for monitoring vital signs post-transplant."&VbCrLf&"I recommended to read medication section of the Guide to Your Transplant education manual. "&VbCrLf&VbCrLf&"Financial planning for medications: "&VbCrLf&"I discussed insurance and financial issues regarding paying for medications. I emphasized that patients should understand their prescription benefits and be financially prepared to pay for medications."&VbCrLf&"I discussed that if a patient has multiple insurances that not all pharmacies are able to coordinate benefits between insurance carriers, and that it is important they discuss this with their pharmacy, or may necessitate changing to a pharmacy that is able. "&VbCrLf&"I discussed the issue of copays and deductables and their various stuctures (i.e. flat rate vs percentage), and that understanding this is paramount to calculating out of pocket costs. "&VbCrLf&"I discussed that if anyone is eligible for military prescription benefits that they sign up for this prior to transplant to assist with coverage of medications. "&VbCrLf&"I discussed that in order to understand pharmacy benefit information, the patient may contact their insurance case worker, speak to their community pharmacist, or contact the transplant financial services. "&VbCrLf&"I discussed that it is important that the patient stay current on what their prescription benefits are and any plan changes. In the event that the patient looses prescription benefits before transplant, they should contact the transplant program. Also, I explained that post-transplant, if they should loose prescription coverage or have difficulties paying for medications that they contact the transplant service. "&VbCrLf&"I also discussed the availability of medication assistance resource websites, manufacturer patient assistance programs. "&VbCrLf&"I discussed implications of Medicare part B and D on paying for transplant medications. "&VbCrLf&VbCrLf&"Transplant medication education in the hospital: "&VbCrLf&"I discussed the education process post-transplant including the provision of one-on-one teaching by the transplant pharmacist, provision of a medication list and mediset, and the taking of self-administered medications while in the hospital. "&VbCrLf&"I explained that during the medication education, a family member or care-giver must be present for the medication teaching. "&VbCrLf&VbCrLf&"Pharmacy planning: "&VbCrLf&"I discussed the discharge process including the provision of discharge prescriptions and the need to have a pharmacy plan for filling them. "&VbCrLf&"I discussed that it is important to find out if their prescription insurance coverage requires that they use any specific pharmacies or mail order pharmacy. I explained that we prefer for the first month or two to use a pharmacy locally because of the rapid turn around time required but that eventually can transition to mail order or other preferred pharmacy. "&VbCrLf&"I explained that not all pharmacies are contracted with all insurance carriers including UWMC pharmacy. The inpatient pharmacist will work with them to ensure the outside filling pharmacy can process prescriptions through the patient s insurance plan. If the patient lives outside of the Seattle area and is staying locally, I explained that we will help you to find a pharmacy convenient to your location while you are here. "&VbCrLf&"I explained that if the patient expects to fill medications through the military (i.e. VA Pharmacy), that they will need a provider within the VA system to write the orders to be filled because outside provider orders are not accepted by them. "&VbCrLf&VbCrLf&"Transplant success: "&VbCrLf&"I discussed general prescription-filling practices that will ensure success, such as: planning ahead for refills, filling at the same pharmacy, avoiding natural and herbal medications, alerting other health care providers of current medications, asking for advice on OTC medications to avoid drug interactions "&VbCrLf&"I discussed need to carry a current list of your medications and using your electronic devices to help you maintain a list. "&VbCrLf&"I emphasized that after transplant, it is important that you always have access to your medications, particularly your immunosuppressive drugs, and that if you travel you should carry an adequate supply with you and also enough in case of emergency (i.e. if you go away for a weekend, bring with you a week s worth of medication). "&VbCrLf&"I discussed the obligations of the transplant recipient (such as knowing the side effects of your immunosuppressants) and medication-related follow-up required in the post-transplant follow-up period. "&VbCrLf&VbCrLf&"General medication education: "&VbCrLf&"I discussed the meaning, need, and importance, and life-long commitment for taking immunosuppressive drugs post-transplant. I specifically discussed the function, dosing, length of therapy, cost, and side effects of the following immunosuppressive drugs: Simulect, Thymoglobulin, Prograf, Myfortic, prednisone. "&VbCrLf&"I discussed the possibility of infection in the first 3-6 months and the life-long increased susceptibility to infection. I specifically discussed the function, dosing, length of therapy, cost, and side effects of the following antibiotic, antifungal, antiviral drugs: clotrimazole, valganciclovir/acyclovir, trimethoprim/sulfamethoxazole. "&VbCrLf&"I discussed the function, dosing, length of therapy, cost, and side effects of ranitidine, docusate, multivitamin, calcium, vitamin D, magnesium, ursodiol. "&VbCrLf&VbCrLf&"When you are called for transplant: "&VbCrLf&"I explained when you are called in for transplant, to bring your patient manual (pre-transplant manual), all equipment for home drug monitoring (blood pressure cuff, blood glucose monitors, etc), a list of your medications doses and frequencies, all your medication bottles and pharmacy insurance cards. "&VbCrLf&VbCrLf&"Resources provided for medication education: "&VbCrLf&"The patient was given the following handout entitled University of Washington Medical Center - Transplant Out-Patient Medication Costs and a copy of the powerpoint presentation of this class. ' "
    						
    																					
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
						
						
						
						If Request.Form("txtNewEducationType")= "Pharmacy Inpatient Teaching" then
						
						
						'Start building the SQL string
						strInsert = "Insert into max_adm.PharmacyEdu (EduID"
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
					
						
						End If
						
						If Request.Form("txtNewEducationType")="Pharmacy Pre-donation Education"  then
						
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					    objRS1.Open  "Select Medications, Allergies from DonorClinical Where DonorPatientID="&Request.QueryString("ID")&"  order by ReferralID desc", Oconn, 1, 3
					
						Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					    objRS3.Open  "Select * from qRecipientDonor Where DonorPatientID="&Request.QueryString("ID")&"  ", Oconn, 1, 3
					
						'Start building the SQL string
						strInsert = "Insert into max_adm.PharmacyEdu (EduID"
						strValues = "Values (" &maxnum
						
						
						If not objRS1.EOF then
						If Len(objRS1("Allergies"))>0 then
						strInsert = strInsert & ", Allergies"
						strValues = strValues &", '" & Cstr(objRS1("Allergies"))&"' "
						End If

					    If Len(objRS1("Medications"))>0 then
					    strInsert = strInsert & ", Medications"
						strValues = strValues &", '" & Cstr(objRS1("Medications"))&"' "
						End If
						End If
						
						strInsert = strInsert & ", ClinicalIssue"
						strValues = strValues &", 'Pre and post donation medication review' "
						
						strInsert = strInsert & ", Pharmacy"
						strValues = strValues &", 'UWMC post-donation' "
						
						If not objRS3.EOF then
						strInsert = strInsert & ", DonorRecipientRelation"
						strValues = strValues &", '" & Cstr(newstr(objRS3("Firstname")))&" "& Cstr(newstr(objRS3("Lastname"))&"/"&objRS3("ReUnrelated"))&"' "
						End If
						
						strInsert = strInsert & ", PlanOther"
						strValues = strValues &", 'There is no pharmacologic contraindication to donation at this time.' "
					   																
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
						
						objRS3.Close
						Set objRS3 = Nothing
						
						objRS1.Close
						Set objRS1 = Nothing
						
						End If
						
						If Request.Form("txtNewEducationType")="Pharmacy Post-donation Education"  then
						
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					    objRS1.Open  "Select Medications, Allergies from DonorClinical Where DonorPatientID="&Request.QueryString("ID")&"  order by ReferralID desc", Oconn, 1, 3
					
						Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					    objRS3.Open  "Select * from qRecipientDonor Where DonorPatientID="&Request.QueryString("ID")&"  ", Oconn, 1, 3
					
					    Set objRS4 =  Server.CreateObject("ADODB.Recordset")
					    objRS4.Open  "Select * from KDonorProc Where PatientID="&Request.QueryString("ID")&"  ", Oconn, 1, 3
					
						'Start building the SQL string
						strInsert = "Insert into max_adm.PharmacyEdu (EduID"
						strValues = "Values (" &maxnum
						
						If not objRS1.EOF then
						If Len(objRS1("Allergies"))>0 then
						strInsert = strInsert & ", Allergies"
						strValues = strValues &", '" & Cstr(objRS1("Allergies"))&"' "
						End If
    
                        If Len(objRS1("Medications"))>0 then
					    strInsert = strInsert & ", Medications"
						strValues = strValues &", '" & Cstr(objRS1("Medications"))&"' "
						End IF
						End If
						
						strInsert = strInsert & ", ClinicalIssue"
						strValues = strValues &", 'Post donation medication review' "
						
						strInsert = strInsert & ", Pharmacy"
						strValues = strValues &", 'UWMC post-donation' "
						
						If not objRS4.EOF then
						strInsert = strInsert & ", DonorAnticipatedTx"
						strValues = strValues &", '" & Cstr(objRS4("OpDate"))&"' "
						End If
						
						If not objRS3.EOF then
						strInsert = strInsert & ", DonorRecipientRelation"
						strValues = strValues &", '" & Cstr(newstr(objRS3("Firstname")))&" "& Cstr(newstr(objRS3("Lastname"))&"/"&objRS3("ReUnrelated"))&"' "
						End If
						
						strInsert = strInsert & ", PlanOther"
						strValues = strValues &", 'Patient tolerated procedure well, no pharmacy issues at this time.' "
					   																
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
						
						objRS3.Close
						Set objRS3 = Nothing
						
						objRS4.Close
						Set objRS4 = Nothing
						
						objRS1.Close
						Set objRS1 = Nothing
						
						End If
						
						If Request.Form("txtNewEducationType")="Pharmacy Donor Inpatient Education"  then
						
						
						Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					    objRS3.Open  "Select * from qRecipientDonor Where DonorPatientID="&Request.QueryString("ID")&"  ", Oconn, 1, 3
					
					    Set objRS4 =  Server.CreateObject("ADODB.Recordset")
					    objRS4.Open  "Select * from KDonorProc Where PatientID="&Request.QueryString("ID")&"  ", Oconn, 1, 3
					
						'Start building the SQL string
						strInsert = "Insert into max_adm.PharmacyEdu (EduID"
						strValues = "Values (" &maxnum
						
						
						
						If not objRS4.EOF then
						strInsert = strInsert & ", DonorAnticipatedTx"
						strValues = strValues &", '" & Cstr(objRS4("OpDate"))&"' "
						End If
						
						If not objRS3.EOF then
						strInsert = strInsert & ", DonorRecipientRelation"
						strValues = strValues &", '" & Cstr(newstr(objRS3("Firstname")))&" "& Cstr(newstr(objRS3("Lastname"))&"/"&objRS3("ReUnrelated"))&"' "
						End If
						
						strInsert = strInsert & ", PlanOther"
						strValues = strValues &", 'Patient tolerated procedure well, no pharmacy issues at this time.' "
					   																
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
						
						objRS3.Close
						Set objRS3 = Nothing
						
						objRS4.Close
						Set objRS4 = Nothing
						
						
						End If
						
						
						If Request.Form("txtNewEducationType")="Pharmacy Pre-tx recipient of living donor"  then
						
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					    objRS1.Open  "Select  HSV1, HSV2, EBVIgG, CMVAb,Allergies from PreTxClinical Where PatientID="&Request.QueryString("ID")&"  order by ReferralID desc", Oconn, 1, 3
					
					    Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					    objRS3.Open  "Select  GroupName from Insurance Where OrderNum = 1 and Inactive = 0 and PatientID="&Request.QueryString("ID")&"  ", Oconn, 1, 3
					    If not objRS3.EOF then
					    PrimIns = objRS3("GroupName")
					    End if    
					
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
					    objRS4.Open  "Select  GroupName from Insurance Where OrderNum = 2 and Inactive = 0 and PatientID="&Request.QueryString("ID")&"  ", Oconn, 1, 3
					    If not objRS4.EOF then
					    SecIns = objRS4("GroupName")
					    End if  
					    
						'Start building the SQL string
						strInsert = "Insert into max_adm.PharmacyEdu (EduID"
						strValues = "Values (" &maxnum
						
						If not objRS1.EOF then
						strInsert = strInsert & ", Allergies"
						strValues = strValues &", '" & Cstr(objRS1("Allergies"))&"' "
						End If

					    strInsert = strInsert & ", Insurance"
						strValues = strValues &", 'Primary: "&PrimIns&" "&VbCrLf&"Secondary: "&SecIns&" "&VbCrLf&"Discussed Medicare B billing for immunosuppression drugs "&VbCrLf&"Obtained photocopy of insurance card(s) "&VbCrLf&"Sent insurance assessment to pharmacy billing' "

						strInsert = strInsert & ", ClinicalIssue"
						strValues = strValues &", 'Pre-transplant home medication review "&VbCrLf&"Insurance review "&VbCrLf&"Initial medication education ' "
						
						strInsert = strInsert & ", Pharmacy"
						strValues = strValues &", 'Pre-transplant: "&VbCrLf&"Post transplant plan: "&VbCrLf&"Discussed use of mailorder pharmacy' "
					   	
					   	strInsert = strInsert & ", PlanOther"
						strValues = strValues &", 'CMV: "&objRS1("CMVAb")&" EBV: "&objRS1("EBVIgG")&" HSV1: "&objRS1("HSV1")&" HSV2: "&objRS1("HSV2")&" "&VbCrLf&"Recipient to have CMV serology rechecked today' "
					   	
					   	strInsert = strInsert & ", ImmunoPlan"
						strValues = strValues &", 'Induction plan: "&VbCrLf&"Maintenance: Tacrolimus, Myfortic, prednisone' "
					   	
					   																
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
						
						objRS1.Close
						Set objRS1 = Nothing
						
						objRS3.Close
						Set objRS3 = Nothing
						
						objRS4.Close
						Set objRS4 = Nothing
						
						End If
						
						
						If Request.Form("txtNewEducationType")="Pharmacy Hosp Discharge"  then
						
						
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					    objRS1.Open  "Select  HSV1, HSV2, EBVIgG, CMVAb,Allergies, Medications from PreTxClinical Where PatientID="&Request.QueryString("ID")&"  order by ReferralID desc", Oconn, 1, 3
					
						
						'Start building the SQL string
						strInsert = "Insert into max_adm.PharmacyEdu (EduID"
						strValues = "Values (" &maxnum
						
						'strInsert = strInsert & ", DischargeMeds"
						'strValues = strValues &", 'Acyclovir 400mg po bid "&VbCrLf&"Valganciclovir 450mg po qday "&VbCrLf&"Bactrim SS po qhs "&VbCrLf&"Clotrimazole 10mg po qid "&VbCrLf&"Fluconazole 200mg qweek "&VbCrLf&""&VbCrLf&"Rantidine 150mg po qhs "&VbCrLf&"Pantoprazole 40mg po qday "&VbCrLf&"Docusate 250mg po bid "&VbCrLf&""&VbCrLf&"Multivit po qday "&VbCrLf&"Calcium carbonate 1000mg po bid "&VbCrLf&"Cholecalciferol 1000u po qday "&VbCrLf&"Mag Oxide 400mg po bid "&VbCrLf&"NaPhos 250mg po bid "&VbCrLf&""&VbCrLf&"Ursodiol 250mg po bid "&VbCrLf&"ASA EC 81mg po qday "&VbCrLf&""&VbCrLf&"Acetaminophen 650mg po q4h prn "&VbCrLf&"Oxycodone 5-15mg po q4h prn # "&VbCrLf&"Hydromorphone 2-6mg po q4h prn # "&VbCrLf&"Senna 17.2mg (2 x 8.6mg) po qhs prn '"

					    strInsert = strInsert & ", DischargeMedEdu"
						'strValues = strValues &", 'Self-administered medication (SAM) teaching performed with patient and care-giver on (date), see separate entry for details on teaching.  Was able to fill mediset adequately. Upon f/u and med teach-back ed patient and caregiver appear to have adequate comprehension.' "
					    strValues = strValues &", 'Provided final reconciled medication calendar prior to discharge; changes were reviewed."&VbCrLf&"Patient obtained first month of discharge medications from UW pharmacy and was directed to purchase OTC supplements not covered by insurance."&VbCrLf&"Patient filled 7 day medication box organizer prior to discharge and it was checked by a pharmacist before discharge."&VbCrLf&"Patient will have f/u visit with transplant pharmacist at first clinic visit post-discharge."&VbCrLf&"Patient was instructed to bring medication list, medication box, prescription bottles, vital signs records, and blood sugar log to first visit for team review."&VbCrLf&VbCrLf&"(Other active system review topics PRN - e.g. diabetes, HTN, anticoag, pain, electrolyte/mineral supplementation)'"
					    
					    'strInsert = strInsert & ", DischargeCVthruOther"
						'strValues = strValues &", 'Cardiovascular: "&VbCrLf&VbCrLf&"Hematology: "&VbCrLf&VbCrLf&"Renal Function: "&VbCrLf&VbCrLf&"Liver Function: "&VbCrLf&VbCrLf&"Electrolytes/Nutrition: "&VbCrLf&VbCrLf&"Antithrombosis/Anticoagulation: "&VbCrLf&VbCrLf&"Bone and mineral metabolism: "&VbCrLf&VbCrLf&"Endocrine: "&VbCrLf&VbCrLf&"Lipids: "&VbCrLf&VbCrLf&"GI: "&VbCrLf&VbCrLf&"GU: "&VbCrLf&VbCrLf&"Neuro: "&VbCrLf&VbCrLf&"Pain: "&VbCrLf&VbCrLf&"Psych: "&VbCrLf&VbCrLf&"Other system: ' "
						
						strInsert = strInsert & ", DischargeImmunoGoals"
						strValues = strValues &", 'Maintenance immunosuppression: tacrolimus, mycophenolate, prednisone "&VbCrLf&"Tacro goal level: 4-6ng/ml  7-9ng/ml  8-10ng/ml "&VbCrLf&"Other:' "
					
					    If Len(objRS1("Medications"))>0 then
					    strInsert = strInsert & ", DischargeHomeMeds"
					    strValues = strValues &",  '" & Cstr(objRS1("Medications"))&"' "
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
						
						If Request.Form("txtNewProgram")="Liver" then
	                        Set  objRS3 = Server.CreateObject("ADODB.Recordset")
		                    objRS3.Open "Select * From max_adm.qPharmLDischarge Where EduID="&maxnum&" order by TxDate desc " , oConn, 1, 3	
		                Else
		                    Set objRS3 = Server.CreateObject("ADODB.Recordset")
		                    objRS3.Open "Select * From max_adm.qPharmKPDischarge Where EduID="&maxnum&" order by TxDate desc " , oConn, 1, 3
		                End If
						
						'Start building the SQL string to update table
					    strSQL = "UPDATE max_adm.PharmacyEdu SET "

					    'Add the value to the SQL string
					    strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
						
						If Request.Form("txtNewProgram")="Liver" then
						strSQL = strSQL & ", DischargeIDPlan = 'Donor: CMV "&objRS3("LCMV")&"; EBV "&objRS3("LEBV")&""&VbCrLf&"Recipient: CMV "&objRS1("CMVAb")&"; EBV "&objRS1("EBVIgG")&"; HSV1 "&objRS1("HSV1")&"; HSV2 "&objRS1("HSV2")&""&VbCrLf&"Prophylaxis: "&VbCrLf&"CMV: valgancyclovir x 3-6 months OR received 7 days gan/valgan; PET x 3 months "&VbCrLf&"HSV: acyclovir not required while on valganciclovir OR acyclovir 400mg bid x 3 months. "&VbCrLf&"Fungal: clotrimazole lozenges x 3 months OR Fluconazole 200mg po weekly x 3 months. "&VbCrLf&"PJP: Bactrim x 6 months. "&VbCrLf&"Other ID issues:' "
					   	Else
					   	strSQL = strSQL & ", DischargeIDPlan = 'Donor: CMV "&objRS3("KCMV")&"; EBV "&objRS3("KEBV")&""&VbCrLf&"Recipient: CMV "&objRS1("CMVAb")&"; EBV "&objRS1("EBVIgG")&"; HSV1 "&objRS1("HSV1")&"; HSV2 "&objRS1("HSV2")&""&VbCrLf&"Prophylaxis: "&VbCrLf&"CMV: valgancyclovir x 3-6 months OR received 7 days gan/valgan; PET x 3 months "&VbCrLf&"HSV: acyclovir not required while on valganciclovir OR acyclovir 400mg bid x 3 months. "&VbCrLf&"Fungal: clotrimazole lozenges x 3 months OR Fluconazole 200mg po weekly x 3 months. "&VbCrLf&"PJP: Bactrim x 6 months. "&VbCrLf&"Other ID issues:' "
					   	End If
					   	
					   	'Set the Where clause
					    strSQL = strSQL & " Where EduID ='" &maxnum&"' "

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
						
						objRS3.Close
						Set objRS3 = Nothing
						
						objRS1.Close
						Set objRS1 = Nothing
						
						   
						
						End If
						
											
					End If

				
				End If
				
				If Request.Form("Action") = "UpdatePC" Then

					'Set required variables
					adCmdText = 1

					
					If Len(Request.Form("txtNewEducationDate"))>0 Then
					
					    
						'Start building the SQL string
						strInsert = "Insert into PCEducation (PatientID, EducationDate"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(Request.Form("txtNewEducationDate"))&"' "

						strInsert = strInsert & ", EducationType"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewEducationType"))&"' "
					
										
						strInsert = strInsert & ", Program "
						strValues = strValues &", '" & Cstr(Request.Form("txtNewProgram"))&"' "

						strInsert = strInsert & ", PCID"
						strValues = strValues &", " & Cstr(Request.Form("cboPCID"))
										
						
						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						
						
						'Get autonumber field value of record just inserted
						strSQL="SELECT Max(EduID) AS maxnum FROM PCEducation"
						Set objRS1 = oConn.Execute(strSQL)
						maxnum = objRS1("maxnum").Value
						objRS1.Close
						Set objRS1 = Nothing
						
						
						'Close and dereference database objects
						Set objCmd = Nothing
						
						If Request.Form("txtNewEducationType")="Pre Kidney Donation" then
						
						
						'Start building the SQL string
						strInsert = "Insert into max_adm.PCEdu (EduID"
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
					
						
						End If
						
						End If
				End If
				
					Set objCmd4 = Server.CreateObject("ADODB.command")
					Set objParm4 = Server.CreateObject("ADODB.Parameter")
					Set objRS4 = Server.CreateObject("ADODB.recordset")

					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = "qNursingEducations"
					objCmd4.CommandType = adCmdStoredProc

					objParm4.Name = "IDPatient"
					objParm4.Type = adInteger
					objParm4.Direction = adParamInput
					objParm4.Value = Request.QueryString("ID")

					objCmd4.Parameters.Append objParm4

					Set objRS4 = objCmd4.Execute
					%>
					<font face="Arial Black">List of Nursing Educations 
					 <%if objRS2("CoumadinManagedACC") then response.write "<font  color=orange size=3>COUMADIN managed by UW ACC</font>"%>
					 </font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%" >
							<tr>
								<td bgcolor="#dbdbdb"  align="center">Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb"  align="center">Type</td>
								<td bgcolor="#dbdbdb" align="center">Program </td>
								<td bgcolor="#dbdbdb" align="center">Nurse Coordinator</td>
								<td bgcolor="#dbdbdb" align="center"></td>
							</tr>
					<%If FullAccess then%>	
					
						
							<tr><form  onsubmit="return formvalidation(this)" action="nursing.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString("VID")%>" method=post name=frmDisplay ID="Form3">
							<input type="hidden" name="Action" value="UpdateEducation" >
							<%if objRS2("PatientType")="Donor" then %>	
								<td align="center"><input type=text name="txtNewEducationDate" onBlur="validate_date(this,'Due Date')" maxlength=10 size=10 ></td>
								<td align="center"><Select name="txtNewEducationType" >
											<Option >
											<Option >Pre-tx Workup Education
											<Option >Hosp Discharge Teaching
											<option>Outpatient Education
											
											</Select></td>
								
								<TD align="center"><Select name=txtNewProgram >
											<Option >
											<Option value="Kidney Living Donor">Kidney Living Donor
											<Option value="Liver Living Donor">Liver Living Donor
											</Select></TD>
							<%else %>				
									<td align="center"><input type=text name="txtNewEducationDate" onBlur="validate_date(this,'Due Date')" maxlength=10 size=10 ></td>
								<td align="center"><Select name="txtNewEducationType" >
											<Option >
											<Option >Pre-tx Workup Education
											<Option >Pre-tx Class
											<Option >Pre-op Living Donor Tx Note
											<option>Interdisciplinary Rounding Note
											<Option >Hosp Discharge Teaching
											<option>Outpatient Education
											<Option >Post-tx Checkout Education
											<Option >LTFU Education
											</Select></td>
								
								<TD align="center"><Select name=txtNewProgram >
											<Option value="">
											<Option value="Liver">Liver
											<Option value="Kidney/Pancreas">Kidney/Pancreas
											</Select></TD>		
										
							<%end If %>				
							<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where Job='Nurse' and EmployeeLogin ='" &Session("user_id")& "' and Inactive =0  ", Oconn, 1, 3
							If not objRSNurse.EOF then	%>
							<td align="center"><input type=hidden name=cboNurseID value="<%=objRSNurse("EmployeeID")%>"><%=objRSNurse("EmployFName")&" "& objRSNurse("EmployLName")%></td>
							<td align="center"><input type=submit name=btnSubmit value="Save" ></td>
							</form>			
							</tr>
							<%Else%>
							<td></td>
							<td ></td>
							</form>			
							</tr>
							<%end If 
							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing
							%>
						<%End If%>	
							<%Do While not objRS4.EOF%>
							<tr>
							
								<%If objRS4("Program")="Liver" then%>
								<TD align="center"><a href="NursingLEducation.asp?EduID=<%=objRS4("EduID")%>&ID=<%=objRS4("PatientID")%>"><%=objRS4("EducationDate")%></a></TD>
								<%elseif objRS4("Program")="Kidney/Pancreas" then%>
								<TD align="center"><a href="NursingKPEducation.asp?EduID=<%=objRS4("EduID")%>&ID=<%=objRS4("PatientID")%>"><%=objRS4("EducationDate")%></a></TD>
								<%elseif objRS4("Program")="Kidney Living Donor" or objRS4("Program")="Liver Living Donor" then%>
								<TD align="center"><a href="NursingDonorEducation.asp?EduID=<%=objRS4("EduID")%>&ID=<%=objRS4("PatientID")%>"><%=objRS4("EducationDate")%></a></TD>
								<%else %>
								<TD align="center"><%=objRS4("EducationDate")%></TD>
								<%End If%>
							
							<td align="center"><%=objRS4("EducationType")%></td>
							<td align="center"><%=objRS4("Program")%></td>
							<TD align="center"><%=objRS4("EmployFName")&" "&objRS4("EmployLName")%> &nbsp; </TD>
							</tr>
							<%objRS4.MoveNext
							Loop%>
						</table>
						<%objRS4.Close
						Set objRS4 = Nothing
						Set objParm4 = Nothing
						Set objCmd4 = Nothing
						%>
					
					<br /><br />

				<%	
				
		If Len(Request.QueryString("VID"))>0 then
		
		Else
				Set objCmd4 = Server.CreateObject("ADODB.command")
					Set objParm4 = Server.CreateObject("ADODB.Parameter")
					Set objRS4 = Server.CreateObject("ADODB.recordset")

					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = "qPharmEducations"
					objCmd4.CommandType = adCmdStoredProc

					objParm4.Name = "IDPatient"
					objParm4.Type = adInteger
					objParm4.Direction = adParamInput
					objParm4.Value = Request.QueryString("ID")

					objCmd4.Parameters.Append objParm4

					Set objRS4 = objCmd4.Execute
					%>
					<font face="Arial Black">List of Pharmacy Educations</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%" >
							<tr>
								<td bgcolor="#dbdbdb"  align="center">Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb"  align="center">Type</td>
								<td bgcolor="#dbdbdb" align="center">Program </td>
								<td bgcolor="#dbdbdb" align="center">Pharmacist</td>
								<td bgcolor="#dbdbdb" align="center"></td>
							</tr>
					<%If FullAccess then%>		
							<tr><form  onsubmit="return formvalidation(this)" action="nursing.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
							<input type="hidden" name="Action" value="UpdatePharmacy" >
								
								<td align="center"><input type=text name="txtNewEducationDate" onBlur="validate_date(this,'Due Date')" maxlength=10 size=10 ></td>
								<%if objRS2("PatientType")="Donor" then %>	
								<td align="center"><Select name="txtNewEducationType" >
											<Option >
											<option>Pharmacy Pre-donation Education
											<option>Pharmacy Donor Inpatient Education
											<option>Pharmacy Post-donation Education
											</Select></td>
								
								<TD align="center"><Select name=txtNewProgram >
											<Option >
											<Option value="Kidney Living Donor">Kidney Living Donor
											<Option value="Liver Living Donor">Liver Living Donor
											</Select></TD>
								<%else %>
								<td align="center"><Select name="txtNewEducationType" >
											<Option >
											<option>Pharmacy Pre-tx Class
											<option>Pharmacy Pre-tx recipient of living donor
											<Option >Pharmacy Inpatient Teaching
											<option>Pharmacy Hosp Discharge
											</Select></td>
								
								<TD align="center"><Select name=txtNewProgram >
											<Option value="">
											<Option value="Liver">Liver
											<Option value="Kidney/Pancreas">Kidney/Pancreas
											</Select></TD>
								<%end if %>			
								<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where Job='Pharm' and Inactive =0 and EmployeeLogin ='" &Session("user_id")& "' ", Oconn, 1, 3
							If not objRSNurse.EOF then	%>
							<td align="center"><input type=hidden name=cboPharmID value="<%=objRSNurse("EmployeeID")%>"><%=objRSNurse("EmployFName")&" "& objRSNurse("EmployLName")%></td>
							<td align="center"><input type=submit name=btnSubmit value="Save" ></td>
							</form>			
							</tr>
							<%Else%>
							<td></td>
							<td ></td>
							</form>			
							</tr>
							<%end If 
													
							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing	%>
						<%End If%>	
							<%Do While not objRS4.EOF%>
							<tr>
							<%if objRS4("EducationType")="Pharmacy Hosp Discharge" then %>
							    <TD align="center"><a href="PharmDischarge.asp?EduID=<%=objRS4("EduID")%>&ID=<%=objRS4("PatientID")%>"><%=objRS4("EducationDate")%></a></TD>
							<%elseif objRS4("Program")="Kidney Living Donor" or objRS4("Program")="Liver Living Donor"  then%>
							    <TD align="center"><a href="PharmDonorEducation.asp?EduID=<%=objRS4("EduID")%>&ID=<%=objRS4("PatientID")%>"><%=objRS4("EducationDate")%></a></TD>
							<%else %>
								<TD align="center"><a href="PharmEducation.asp?EduID=<%=objRS4("EduID")%>&ID=<%=objRS4("PatientID")%>"><%=objRS4("EducationDate")%></a></TD>
							<%end if %>	
							<td align="center"><%=objRS4("EducationType")%></td>
							<td align="center"><%=objRS4("Program")%></td>
							<TD align="center"><%=objRS4("EmployFName")&" "&objRS4("EmployLName")%> &nbsp; </TD>
							</tr>
							<%objRS4.MoveNext
							Loop%>
						</table>
						<%objRS4.Close
						Set objRS4 = Nothing
						Set objParm4 = Nothing
						Set objCmd4 = Nothing
			End If			
			
			
			if objRS2("PatientType")="Donor" then 
			
		        	Set objCmd4 = Server.CreateObject("ADODB.command")
					Set objParm4 = Server.CreateObject("ADODB.Parameter")
					Set objRS4 = Server.CreateObject("ADODB.recordset")

					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = "qPCEducations"
					objCmd4.CommandType = adCmdStoredProc

					objParm4.Name = "IDPatient"
					objParm4.Type = adInteger
					objParm4.Direction = adParamInput
					objParm4.Value = Request.QueryString("ID")

					objCmd4.Parameters.Append objParm4

					Set objRS4 = objCmd4.Execute%>	
			<br /><br />
			<font face="Arial Black">List of Program Coordinator Educations</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%" >
							<tr>
								<td bgcolor="#dbdbdb"  align="center">Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb"  align="center">Type</td>
								<td bgcolor="#dbdbdb" align="center">Program </td>
								<td bgcolor="#dbdbdb" align="center">Coordinator</td>
								<td bgcolor="#dbdbdb" align="center"></td>
							</tr>
							<%If FullAccess then%>	
					
						
							<tr><form  onsubmit="return formvalidation(this)" action="nursing.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString("VID")%>" method=post name=frmDisplay ID="Form1">
							<input type="hidden" name="Action" value="UpdatePC" >
								<td align="center"><input type=text name="txtNewEducationDate" onBlur="validate_date(this,'Due Date')" maxlength=10 size=10 ></td>
								<td align="center"><Select name="txtNewEducationType" >
											<Option >Pre Kidney Donation
											</Select></td>
								
								<TD align="center"><Select name=txtNewProgram >
											<Option value="Kidney Living Donor">Kidney Living Donor
											<Option value="Liver Living Donor">Liver Living Donor
											</Select></TD>
									
							<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where EmployeeLogin = 'pestrada' and EmployeeLogin ='" &Session("user_id")& "' and Inactive =0  ", Oconn, 1, 3
							If not objRSNurse.EOF then	%>
							<td align="center"><input type=hidden name=cboPCID value="<%=objRSNurse("EmployeeID")%>"><%=objRSNurse("EmployFName")&" "& objRSNurse("EmployLName")%></td>
							<td align="center"><input type=submit name=btnSubmit value="Save" ></td>
							</form>			
							</tr>
							<%Else%>
							<td></td>
							<td ></td>
							</form>			
							</tr>
							<%end If 
							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing
							%>
						<%End If%>	
					<%Do While not objRS4.EOF%>
							<tr>							
								<TD align="center"><a href="PCDonorEducation.asp?EduID=<%=objRS4("EduID")%>&ID=<%=objRS4("PatientID")%>"><%=objRS4("EducationDate")%></a></TD>
															
							<td align="center"><%=objRS4("EducationType")%></td>
							<td align="center"><%=objRS4("Program")%></td>
							<TD align="center"><%=objRS4("EmployFName")&" "&objRS4("EmployLName")%> &nbsp; </TD>
							</tr>
							<%objRS4.MoveNext
							Loop%>
						</table>
						<%objRS4.Close
						Set objRS4 = Nothing
						Set objParm4 = Nothing
						Set objCmd4 = Nothing
						%>		
			
			<%End if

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

