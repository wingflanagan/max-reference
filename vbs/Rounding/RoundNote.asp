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


</SCRIPT>


	</head>
	
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			
			<tr>
				
				<td valign="top" width="597">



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
					Dim strValues
					Dim strSQL
					Dim strSQL1
					dim npi1
					npi1 = 0
					dim npi2
					npi2 = 0
					Dim datedisplay
					dim npi3
					npi3 = 0
					dim npi4
					npi4 = 0
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim objParm3
					Dim adCmdText
					Dim blnCriticalError
					Dim note
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim Patno
					Dim adParamInput
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					
					 Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

                    Dim UserRS
					
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					Dim UserRS1
					Set UserRS1=Server.CreateObject("ADODB.recordset")
			        Set UserRS1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")

                   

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

					Set objRS2 = objCmd2.Execute%>

					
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
				
				
                    <%Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From RoundVisits Where RoundID="&Request.QueryString("RID")&" " , oConn, 1, 3
					
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From InPatients Where inPatientID="&objRS("InPatientID")&" " , oConn, 1, 3
					
					       
							
		
					
' *******************************************************************************************************
' * Step1: Start building note here
' *******************************************************************************************************


                note = "<html>"
				note = objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")&" DOB: "&objRS2("DOB")
				note = note & "<br>Age: "&objRS2("PatientAge")&", Gender: "&objRS2("Gender")&"<br>UWMC Transplant Program - Discharge Planning Rounds/Interdisciplinary Rounds Note"
				note = note & "<br>Service Date: "&objRS("RoundDate")
				note = note & "<br>Admit Date: "&objRS1("AdmitDate")
				note = note & "<br>MAX Clinic Note authenticated by "&userRS1("EmployFName")&" "&userRS1("EmployLName")&", "&userRS1("Prefixe")&" on "&Date
			

                note = note & "<br><br><b>Members Present</b><br>"
                If objRS("MemberARNP") Then note = note & "ARNP, "
                If objRS("MemberRN") Then note = note & "Charge RN, "
                If objRS("MemberTxCoord") Then note = note & "Transplant Coordinator, "
                If objRS("MemberPT") Then note = note & "Physical Therapist, "
                If objRS("MemberDietician") Then note = note & "Dietician, "
                If objRS("MemberST") Then note = note & "Speech Therapist, "
                if objRS("MemberSW") Then note = note & "Social Worker, "
                If objRS("MemberPA") Then note = note & "Physician Assistant , "
                If objRS("MemberOT") Then note = note & "Occupational Therapist, "
                If objRS("MemberFellow") Then note = note & "Fellow, "
                If objRS("MemberSurgeon") Then note = note & "Surgeon, "
                If objRS("MemberResident") Then note = note & "Resident, "
                If objRS("MemberPharmacist") Then note = note & "Pharmacist, "
                If objRS("MemberHep") Then note = note & "Hepatologist, "
                If objRS("MemberNeph") Then note = note & "Nephrologist, "
                If objRS("MemberStudent") Then note = note & "Student, "
                If Len(objRS("MemberOther"))>0 then note = note &objRS("MemberOther")
                
                If objRS("ORCANotes") or Len(objRS("Indication"))>0 or Len(objRS("VolumeMngt"))>0 or Len(objRS("Rehab"))>0 or  Len(objRS("NeuroStatus"))>0 or Len(objRS("WoundCare"))>0 or Len(objRS("PainManagmt"))>0 or Len(objRS("MedIssues"))>0 then
                note = note & "<br><br><b>Medical Issues</b>"
                If objRS("ORCANotes") then note = note & "<br>See ORCA notes "
                If Len(objRS("Indication"))>0 then note = note &"<br>Indications for IP Stay: "&objRS("Indication")
                If Len(objRS("VolumeMngt"))>0 then note = note &"<br>Volume Management: "&objRS("VolumeMngt")
                If Len(objRS("Rehab"))>0 then note = note &"<br>Physical Rehab: "&objRS("Rehab")
                If Len(objRS("NeuroStatus"))>0 then note = note &"<br>Neurological/Mental Status: "&objRS("NeuroStatus")
                If Len(objRS("WoundCare"))>0 then note = note &"<br>Wound Care: "&objRS("WoundCare")
                If Len(objRS("PainManagmt"))>0 then note = note &"<br>Pain Management: "&objRS("PainManagmt")
                If Len(objRS("MedIssues"))>0 then note = note &"<br>"&objRS("MedIssues")
                End If
                
                If objRS("NoSafetyIssue") or objRS("NeuroSafety")  or  Len(objRS("Safety"))>0 then
                note = note & "<br><br><b>Safety</b>"
                If objRS("NoSafetyIssue") then note = note &"<br>No issues" 
                If objRS("NeuroSafety") then note = note &"<br>Neurological issues"
                If Len(objRS("Safety"))>0 then note = note &"<br>"&objRS("Safety")
                End If
                
                If objRS("PTProgressing") or objRS("PTBalanceIssue") or objRS("PTNavigateHome") or  Len(objRS("PTOTIssues"))>0 then
                note = note & "<br><br><b>PT/OT Recs</b>"
                If objRS("PTProgressing") then note = note &"<br>Progressing toward discharge"
                If objRS("PTBalanceIssue") then note = note &"<br>Balance and strength/endurance issues"
                If objRS("PTNavigateHome") then note = note &"<br>Able to navigate home environement"
                If Len(objRS("PTOTIssues"))>0 then note = note &"<br>"&objRS("PTOTIssues")
                End If
                
                 If objRS("HomePT") or objRS("HomeOT") or objRS("PTOTEquipmt") or objRS("SafetyEquipmt") or Len(objRS("PTOTNeeds"))>0 then
                note = note & "<br><br><b>PT/OT Needs for Discharge</b>"
                If objRS("HomePT") then note = note &"<br>Home physcial therapy"
                If objRS("HomeOT") then note = note &"<br>Home occupational therapy"
                If objRS("PTOTEquipmt") then note = note &"<br>Outpatient equipment" 
                If objRS("SafetyEquipmt") then note = note &"<br>Safety equipment"
                If Len(objRS("PTOTNeeds"))>0 then note = note &"<br>"&objRS("PTOTNeeds")
                End If

                   If objRS("NutritionGoalMet")  or objRS("NutritionParent") or objRS("OralSupplement") or objRS("TubeFeed") or  objRS("DMInstruction") or Len(objRS("NutritionIssues"))>0 then
                 note = note & "<br><br><b>Nutrition Goals</b>"
                 If objRS("NutritionGoalMet") then note = note &"<br>Meets nutrition goals and instruction needs"
                 If objRS("NutritionParent") then note = note &"<br>Needs paranteral nutrition"
                 If objRS("OralSupplement") then note = note &"<br>Needs oral supplementation"
                 If objRS("TubeFeed") then note = note &"<br>Needs supplementation with tube feeds"
                 If objRS("DMInstruction") then note = note &"<br>Needs diabetic instruction"
				If Len(objRS("NutritionIssues"))>0 then note = note &"<br>"&objRS("NutritionIssues")
				End If
				
				If objRS("NoDMIssue") or objRS("GlucometerNeed") or objRS("InsulinPlan") or objRS("InsulinSupplies") or objRS("DMFollowup") or Len(objRS("DMIssues"))>0 then
				note = note & "<br><br><b>Diabetic care</b>"
				If objRS("NoDMIssue") then note = note &"<br>No diabetic issues"
				If objRS("GlucometerNeed") then note = note &"<br>Glucometer teaching/supplies"
				If objRS("InsulinPlan") then note = note &"<br>Insulin plan in place"
				If objRS("InsulinSupplies") then note = note &"<br>Insulin pens and supplies"
				If objRS("DMFollowup") then note = note &"<br>Outpatient follow up plan"
				If Len(objRS("DMIssues"))>0 then note = note &"<br>"&objRS("DMIssues")
				End If
				
				If objRS("MedsTeaching") or objRS("WoundCareTeaching") or objRS("DMTeaching") or objRS("DrainTeaching") or objRS("FoleyBagTeaching") or  objRS("OutPtTeaching") or Len(objRS("TeachingIssues"))>0 then
				note = note & "<br><br><b>Patient Education </b>"
				If objRS("MedsTeaching") then note = note &"<br>Understands medications"
				If objRS("WoundCareTeaching") then note = note &"<br>Wound care teaching"
				If objRS("DMTeaching") then note = note &"<br>Diabetic teaching"
				If objRS("DrainTeaching") then note = note &"<br>Drain instruction"
				If objRS("FoleyBagTeaching") then note = note &"<br>Foley bag instruction"
				If objRS("OutPtTeaching") then note = note &"<br>Outpatient follow up"
				If Len(objRS("TeachingIssues"))>0 then note = note &"<br>"&objRS("TeachingIssues")
				End If
				
				If objRS("PharmaTeachingDone") or objRS("PharmaTeachingNeed") or objRS("NoMedsFinPb")  or Len(objRS("PharmaIssues"))>0 then
				note = note & "<br><br><b>Pharmacy</b>"
				If objRS("PharmaTeachingDone") then note = note &"<br>Patient has received appropriate teaching "
				If objRS("PharmaTeachingNeed") then note = note &"<br>Patient needs teaching of medications before discharged"
				If objRS("NoMedsFinPb") then note = note &"<br>No financial concerns for medications"
				If Len(objRS("PharmaIssues"))>0 then note = note &"<br>"&objRS("PharmaIssues")
				End If
				
				If objRS("NoSWBarriers") or objRS("HousingNeed") or objRS("FinIssues") or objRS("TransportIssues")  or objRS("NoHomePlan") or objRS("HomeTherapyNeed") or Len(objRS("SWIssues"))>0  then
				note = note & "<br><br><b>Social Work</b>"
				If objRS("NoSWBarriers") then note = note &"<br>No barriers to discharge"
				If objRS("HousingNeed") then note = note &"<br>Patient needs housing"
				If objRS("FinIssues") then note = note &"<br>Financial concerns"
				If objRS("TransportIssues")  then note = note &"<br>Transportation issues"
				If objRS("NoHomePlan") then note = note &"<br>Home care plan not in place"
				If objRS("HomeTherapyNeed") then note = note &"<br>Home therapy needs"
				If Len(objRS("SWIssues"))>0 then note = note &"<br>"&objRS("SWIssues")	
				End If
				
				If objRS("ProgressingtoDC") or Len(objRS("DCGoal"))>0 or Len(objRS("ProgressIssues"))>0  then
				note = note & "<br><br><b>Progress</b>"
				If objRS("ProgressingtoDC") then note = note &"<br>Patient progressing towards discharge"
				If Len(objRS("DCGoal"))>0 then note = note &"<br>Goal/estimated date of discharge: "&objRS("DCGoal")
				If Len(objRS("ProgressIssues"))>0 then note = note &"<br>"&objRS("ProgressIssues")
				End If
				
				If objRS("SkilledRNNeed") or objRS("RehabNeed") or objRS("MedicalAcuity") or objRS("IntensiveRNNeed")  or Len(objRS("DCIssues"))>0 then
				note = note & "<br><br><b>Barriers to discharge</b>"
				If objRS("SkilledRNNeed") then note = note &"<br>Requires skilled nursing"
				If objRS("RehabNeed") then note = note &"<br>Requires aggressive rehab"
				If objRS("MedicalAcuity")  then note = note &"<br>Medical acuity"
				If objRS("IntensiveRNNeed") then note = note &"<br>Intensive nursing care"
				If Len(objRS("DCIssues"))>0 then note = note &"<br>"&objRS("DCIssues")
				End If
				
				If objRS("NoDCBarriers") or objRS("DCWhenGoalMet") or objRS("NotDC") or Len(objRS("DCPlanIssues"))>0 then 
				note = note & "<br><br><b>Discharge Plan</b>"
				If objRS("NoDCBarriers") then note = note &"<br>Patient without barriers to discharge"
				If objRS("DCWhenGoalMet") then note = note &"<br>Discharge when goals met/barriers solved"
				If objRS("NotDC") then note = note &"<br>No discharge - will discuss at next meeting"
				If Len(objRS("DCPlanIssues"))>0 then note = note &"<br>"&objRS("DCPlanIssues")	
				End If	
						
										
				            note = note &"<br><br><br><b>Signature Line</b>"
							note = note &"<br>Electronically Reviewed/Signed On: "&Date&" "&Time
							note = note &"<br>________________________________________________"
							note = note &"<br>By: "&userRS1("EmployFName")&" "&userRS1("EmployLName")&", "&userRS1("Prefixe")
							note = note &"<br>Transplant Services<br>Box 356174<br>Seattle, WA"
		
		Dim ServiceDate
		ServiceDate = objRS("RoundDate")
							
		'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing
		objRS1.Close
		Set objRS1 = Nothing
		
		
		
		
			
			
        'Send note to ORCA/Mind
	    If Request.Form("btnSubmit") = "SEND" Then


                    adCmdText = 1

				'Start building the SQL string to update insurance table
						strSQL = "UPDATE RoundVisits SET "

						'Add the value to the SQL string
						strSQL = strSQL & " PatientID = '"& Cstr(Request.QueryString("ID"))&"'"
                       	strSQL = strSQL & ", AuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
                        strSQL = strSQL & ", AuthenticatedDate = '"&Now()&"'"

					'Set the Where clause
					strSQL = strSQL & " Where (RoundID =" &Request.QueryString("RID")&") "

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
					
					patno = "U"&Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("RID")&"_"&Date
                            Set objCmd = Server.CreateObject("ADODB.command")
							Set objParm = Server.CreateObject("ADODB.Parameter")
							Set objRS = Server.CreateObject("ADODB.recordset")

							Set objCmd.ActiveConnection = oConn
							objCmd.CommandText = "qProviders"
							objCmd.CommandType = adCmdStoredProc

							objParm.Name = "ID"
							objParm.Type = adInteger
							objParm.Direction = adParamInput
							objParm.Value = objRS2("PatientID")

							objCmd.Parameters.Append objParm

							Set objRS = objCmd.Execute

                            Dim StrNPI
                            StrNPI = ""
                            Dim StrNPISign
                            StrNPISign=""
                            
                           
                            note = Request.Form("txtNote")
                            note = note &"<br><br>CC:"
                            Do While not objRS.EOF
								if Len(Request.Form("txtPhys"&objRS("PhysicianID")))=10 then
								StrNPI=StrNPI&","&objRS("NPI")
								note = note &"<br><br>"&objRS("FName")&" "&objRS("LName")&", "&objRS("Prefixe")
							    if len(objRS("Address1"))>0 then note = note &"<br>"&objRS("Address1")
							    if len(objRS("Address2"))>0 then note = note &"<br>"&objRS("Address2")
							    note = note &"<br>"&objRS("City")&", "&objRS("State")&" "&objRS("Zip")
								End IF
							objRS.MoveNext
					        Loop

							objRS.Close
	                        Set objRS = Nothing
	                        Set objParm = Nothing
	                        Set objCmd = Nothing
	                        
	                        note = note & "</html>"

                            If Len(StrNPI)=11 then npi1=Mid(StrNPI,2,10)
                            If Len(StrNPI)=22 then
                                npi1=Mid(StrNPI,2,10)
                                npi2=Mid(StrNPI,13,10)
                            End If
                            If Len(StrNPI)=33 then
                                npi1=Mid(StrNPI,2,10)
                                npi2=Mid(StrNPI,13,10)
                                npi3=Mid(StrNPI,24,10)
                            End If
                            If Len(StrNPI)=44 then
                                npi1=Mid(StrNPI,2,10)
                                npi2=Mid(StrNPI,13,10)
                                npi3=Mid(StrNPI,24,10)
                                npi4=Mid(StrNPI,35,10)
                            End If

			'response.write note &Request.Form("txtServiceDate") &"<br><br>"&npi1
	        saveNote Mid(patno,1,8),note,"INTERDISC^flex","Transplant Services",Request.Form("txtServiceDate"), npi1,npi2,npi3,npi4,"",""

           

        Else%>
        
        
        <form action="RoundNote.asp?ID=<%=Request.QueryString("ID")%>&RID=<%=Request.QueryString("RID")%>" method=post name=frmDisplay ID="Form1">
		<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b></font>
		<input type=submit name=btnSubmit value="SEND" >
		
		<br><br>
		<% Set objCmd3 = Server.CreateObject("ADODB.command")
							Set objParm3 = Server.CreateObject("ADODB.Parameter")
							Set objRS3 = Server.CreateObject("ADODB.recordset")

							Set objCmd3.ActiveConnection = oConn
							objCmd3.CommandText = "qProviders"
							objCmd3.CommandType = adCmdStoredProc

							objParm3.Name = "ID"
							objParm3.Type = adInteger
							objParm3.Direction = adParamInput
							objParm3.Value = Request.QueryString("ID")

							objCmd3.Parameters.Append objParm3

							Set objRS3 = objCmd3.Execute
							
							response.write note%>
		<br><br><br><b>SELECT UP To 4 CC Addresses</b>
							<%Do While Not objRS3.EOF%>
			                <input type=checkbox name="txtPhys<%=objRS3("PhysicianID")%>" value="<%=objRS3("NPI")%>" ID="Checkbox4"><%=objRS3("FName")&" "&objRS3("LName")&", "&objRS3("Prefixe")%>
			                <%objRS3.MoveNext
			                Loop%>
			                <br />
			                
			                <input type=hidden name="txtNote" value="<%=note%>" >
			                <input type=hidden name="txtServiceDate" value="<%=ServiceDate%>" >
	                        </form>
	                        
                <%
                
                objRS3.Close
		Set objRS3 = Nothing
		Set objParm3 = Nothing
		Set objCmd3 = Nothing%>
<%End If
		
		
		

	

         UserRS.Close
		Set UserRS=Nothing
		UserRS1.Close
		Set UserRS1=Nothing
		   
		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		oConn.Close
		Set oConn = Nothing%>


					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

