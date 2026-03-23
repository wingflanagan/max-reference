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

	<body bgcolor=white  >
		<table border="0" cellpadding="0" cellspacing="0">
			

					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim nSortBy 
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
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					
					Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open  "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3
						
					UserRS.Close
					Set UserRS=Nothing

' *******************************************************************************************************
' * Step1: Display the Studies data of a selected recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" and not objRS2("PatientType")="Outside Tx" Then

			If Request.Form("btnSubmit") = "Full Workup Studies" Then
			
			             'Set required variables
				    	adCmdText = 1
				    	  
				    	   
				    	 Dim StudyList(18)
				    	  	Dim item                    
				    	                    StudyList(0) = array("ABGs","5")
											StudyList(1) = array("Hepatology Consult","12")
											StudyList(2) = array("Cardiac Stress Test","7")
											StudyList(3) = array("Abdominal CT Multi-phase","1")
											StudyList(4) = array("Chest CT","3")
											StudyList(5) = array("CXR","4")
											StudyList(6) = array("Nutritional Evaluation","15")
											StudyList(7) = array("ECHO","7")
											StudyList(8) = array("EKG","6")
											StudyList(9) = array("Abdominal MRI Multi-phase","1")
											StudyList(10) = array("Pre-Anesthesia","16")
											StudyList(11) = array("Social Work Evaluation","14")
											StudyList(12) = array("Tx Surgical Consult","13")
											StudyList(13) = array("PFT","5")
											StudyList(14) = array("Molina Labs","")
											StudyList(15) = array("Molina Vascular","2")
											StudyList(16) = array("Renal Consult","17")
											StudyList(17) = array("ID Consult","18")
											StudyList(18) = array("Dobutamine Stress Echo","7")
											
											
					FOR EACH item in StudyList						      
			           
						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						If Len(item(1))>0 then						        
						    objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study, AtUW,  SortBy) Values (" &CStr(Request.QueryString("Referral")) & ", '"&CSTR(item(0))&"' ,'1', '"&CSTR(item(1))&"' )"
						Else
						   	objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study, AtUW, SortBy) Values (" &CStr(Request.QueryString("Referral")) & ", '"&CSTR(item(0))&"' ,'1', NULL )"
						End If
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

				Next
				
				Dim StudyList2(5)
				    	  	         
				    	                    
											
											StudyList2(0) = array("24CrCL/Total Protein","9")
											StudyList2(1) = array("Dental","19")
											StudyList2(2) = array("Dexascan","11")
											StudyList2(3) = array("EGD","8")
											StudyList2(4) = array("Advance Directives/POA","14")
											StudyList2(5) = array("Care Plan","14")
											
											
					FOR EACH item in StudyList2						      
			           
						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						If Len(item(1))>0 then						        
						    objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study, SortBy) Values (" &CStr(Request.QueryString("Referral")) & ", '"&CSTR(item(0))&"' , '"&CSTR(item(1))&"' )"
						Else
						   	objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study, SortBy) Values (" &CStr(Request.QueryString("Referral")) & ", '"&CSTR(item(0))&"' , NULL )"
						End If
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

				Next
				
				
				        'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study, Other, SortBy, AtUW) Values (" &CStr(Request.QueryString("Referral")) & ", 'Tx Education','Tx Class','20','1' )"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
						
						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study, SortBy, Findings) Values (" &CStr(Request.QueryString("Referral")) & ", 'Vaccinations','21','Hep A: ;                   Hep B: ;                  Tdap: ;              Shingrix: ;                    Pneumo: ;                    Prevnar: ;                    MMR:' )"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
						
				If objRS2("PatientAge") >"50" then 	
				
				         'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study, SortBy) Values (" &CStr(Request.QueryString("Referral")) & ", 'Colonoscopy','8' )"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
						
				End if				
						
				If objRS2("Gender") ="F" then 	
				
				         'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study, SortBy) Values (" &CStr(Request.QueryString("Referral")) & ", 'Mammogram','10' )"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
						
						 'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study, SortBy) Values (" &CStr(Request.QueryString("Referral")) & ", 'Pap Smear', '11' )"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
						
						 'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study, SortBy) Values (" &CStr(Request.QueryString("Referral")) & ", 'Transvaginal US','2' )"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
				ENd If	
						
			
			End If
			
			If Request.Form("btnSubmit") = "All KP Workup Studies" Then
			
			             'Set required variables
				    	adCmdText = 1
				  
				   	   
				    	 Dim StudyList3(7)
				    	  	                
				    	                    StudyList3(0) = array("CXR")
											StudyList3(1) = array("EKG")
											StudyList3(2) = array("Dental")
											StudyList3(3) = array("Abdominal US")
											StudyList3(4) = array("ECHO")
											StudyList3(5) = array("Cardiac Stress")
											StudyList3(6) = array("Tx Caregiver Requirement")
											StudyList3(7) = array("Pre Transplant Consents")
																			
											
											
				    	FOR EACH item in StudyList3						      
			           
						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study, AtUW) Values (" &CStr(Request.QueryString("Referral")) & ", '"&CSTR(item(0))&"','0' )"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

			        	Next
				
				                Dim StudyList4(3)
				    	  	                
				    	                    StudyList4(0) = array("ABO")
											StudyList4(1) = array("Tx Surgeon Visit")
											StudyList4(2) = array("Tx Team Visit")
											StudyList4(3) = array("Tx Nephrology Visit")
						
											
											
				    	FOR EACH item in StudyList4						      
			           
						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study, AtUW) Values (" &CStr(Request.QueryString("Referral")) & ", '"&CSTR(item(0))&"','0' )"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

				        Next
				
				
				         'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study, AtUW) Values (" &CStr(Request.QueryString("Referral")) & ", 'Quantiferon - QFTB','0' )"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
						  
								
				        'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study, Findings, AtUW) Values (" &CStr(Request.QueryString("Referral")) & ", 'Vaccinations','Hep A:"&vbCrLf&"Hep B:"&vbCrLf&"Tdap:"&vbCrLf&"Flu:"&vbCrLf&"Pneumo:"&vbCrLf&"Prevnar:','0' )"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
						
												
						
						If objRS2("Organ")="Pancreas" or objRS2("Organ")="Kidney&Pancreas" then
						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study, AtUW) Values (" &CStr(Request.QueryString("Referral")) & ", 'Abdomen/Pelvis CT','1' )"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
						
						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study, AtUW) Values (" &CStr(Request.QueryString("Referral")) & ", 'Duplex Carotid, Iliac, Low Ext Artery','1' )"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
						
						End if
						
						
				If objRS2("PatientAge") >"50" or objRS2("KPrimDx") ="3037 - RETRANSPLANT/GRAFT FAILURE" or objRS2("Diabetes") ="Type I" then 	
				
				        'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study) Values (" &CStr(Request.QueryString("Referral")) & ", 'Abdomen/Pelvis CT' )"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
						
						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study) Values (" &CStr(Request.QueryString("Referral")) & ", 'Duplex Carotid, Iliac, Low Ext Artery' )"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
						
				End If		
				
				If objRS2("PatientAge") >"50" then 	
				
				         'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study) Values (" &CStr(Request.QueryString("Referral")) & ", 'Colonoscopy')"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
						
						
						
						If objRS2("Gender") ="M" then
						
						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study) Values (" &CStr(Request.QueryString("Referral")) & ", 'Prostate Specific Antigen')"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
						
						End If
						
				End if				
						
				If objRS2("Gender") ="F" then 	
				         If objRS2("PatientAge") >"40" then
				                 'Create the command object
						        Set objCmd = Server.CreateObject("ADODB.Command")

						        'Set the command object properties
						        Set objCmd.ActiveConnection = oConn
						        objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study) Values (" &CStr(Request.QueryString("Referral")) & ", 'Mammogram' )"
						        objCmd.CommandType = adCmdText

						        'Execute the command
						        objCmd.Execute
						        'Close and dereference database objects
						        Set objCmd = Nothing
						End If
						
						If objRS2("PatientAge") <"65" then
						         'Create the command object
						        Set objCmd = Server.CreateObject("ADODB.Command")

						        'Set the command object properties
						        Set objCmd.ActiveConnection = oConn
						        objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study) Values (" &CStr(Request.QueryString("Referral")) & ", 'Pap Smear' )"
						        objCmd.CommandType = adCmdText

						        'Execute the command
						        objCmd.Execute
						        'Close and dereference database objects
						        Set objCmd = Nothing
						End If
						
				ENd If	
				
						
			
			End If
			
			If Request.Form("btnSubmit") = "Save" or Request.Form("btnSubmitKP") = "Save and Add Test Scheduling" Then

					'Set required variables
					adCmdText = 1

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from AdditionalStudies where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					Do While not objRS1.EOF
					
						'Start building the SQL string to update insurance table
						strSQL = "UPDATE AdditionalStudies SET "

						'Add the value to the SQL string
						strSQL = strSQL & " Study = '"& Cstr(Request.Form("txtStudy"&objRS1("StudyID")))&"'"

						If Len(Request.Form("txtDate"&objRS1("StudyID")))=0 Then
							strSQL = strSQL & ", StudyDate = Null"
						Else
							strSQL = strSQL & ", StudyDate = '"& Cstr(Request.Form("txtDate"&objRS1("StudyID")))&"'"
						End If

						strSQL = strSQL & ", Other = '"& Cstr(newstr(Request.Form("txtOther"&objRS1("StudyID"))))&"'"
						strSQL = strSQL & ", Findings = '"& Cstr(newstr(Request.Form("txtFindings"&objRS1("StudyID"))))&"'"
						If Request.Form("txtAtUW"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", AtUW = 1 "
						Else strSQL = strSQL & ", AtUW = 0 "
						End If
						If Request.Form("txtCompleted"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", Completed = 1 "
						Else strSQL = strSQL & ", Completed = 0 "
						End If
						
						If Len(Request.Form("txtSortBy"&objRS1("StudyID")))=0 Then
						strSQL = strSQL & ", SortBy = Null"
					    Else
						strSQL = strSQL & ", SortBy = "& CInt(Request.Form("txtSortBy"&objRS1("StudyID")))
					    End If
						
						
						If Request.Form("txtLDeferredFor"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", LDeferredFor = 1 "
						Else strSQL = strSQL & ", LDeferredFor = 0 "
						End If
						
						
						If Request.Form("txtReviewed"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", Reviewed = 1 "
						strSQL = strSQL & ", ReviewedBy = '"& Cstr(Date) & "' "
						End If
						
						
						If Request.Form("txtHighlighted"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", Highlighted = 1 "
						else
						strSQL = strSQL & ", Highlighted = 0 "
						End If
                        
                        If Request.Form("txtRequired"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", Required = 1 "
						Else strSQL = strSQL & ", Required = 0 "
						End If
						
						If Request.Form("txtRoutine"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", Routine = 1 "
						Else strSQL = strSQL & ", Routine = 0 "
						End If
						
						If Request.Form("txtPhase2"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", Phase2 = 1 "
						Else strSQL = strSQL & ", Phase2 = 0 "
						End If
						
						If Request.Form("txtMiscellaneous"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", Miscellaneous = 1 "
						Else strSQL = strSQL & ", Miscellaneous = 0 "
						End If
						
						strSQL = strSQL & ", MDReviews = '"& Cstr(newstr(Request.Form("txtMDReviews"&objRS1("StudyID"))))&"'"
						

						'Set the Where clause
						strSQL = strSQL & " Where (StudyID =" & objRS1("StudyID")&") "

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
						
						If Request.Form("txtDelete"&objRS1("StudyID"))=1 then
							Set objRS =  Server.CreateObject("ADODB.Recordset")
							objRS.Open "Select* from AdditionalStudies where (StudyID =" &objRS1("StudyID")&")", oConn, 1, 3
							objRS.Delete

							'Close and dereference database objects
							objRS.Close
							Set objRS = Nothing
						End IF
						
						
						If Request.Form("txtStudy"&objRS1("StudyID"))="PPD skin test" then
						
						Set objRS =  Server.CreateObject("ADODB.Recordset")
						objRS.Open "Select* from IDClinical where (PatientID =" & Request.QueryString("ID")&")  ", oConn, 1, 3
						
						If  objRS.EOF then
							'Start building the SQL string
							strInsert = "Insert into IDClinical (PatientID"
							strValues = "Values (" &CStr(Request.QueryString("ID")) & " "
							
							If Len(Request.Form("txtDate"&objRS1("StudyID")))>0 Then
							strInsert = strInsert & ", PPDSkin"
							strValues = strValues &", 'Yes' "
							strInsert = strInsert & ", PPDSkinDate"
							strValues = strValues &", '"& Cstr(Request.Form("txtDate"&objRS1("StudyID"))) & "'"
							End If
							If Len(Request.Form("txtFindings"&objRS1("StudyID")))>0 Then
							strInsert = strInsert & ", PPDSkinDetail"
							strValues = strValues &", '"& Cstr(newstr(Request.Form("txtFindings"&objRS1("StudyID"))))&"'"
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
						
						Else
							'Start building the SQL string to update insurance table
							strSQL = "UPDATE IDClinical SET "

							'Add the value to the SQL string
							strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
							
							
							If Len(Request.Form("txtDate"&objRS1("StudyID")))>0 Then
							strSQL = strSQL & ", PPDSkin = 'Yes'"
							strSQL = strSQL & ", PPDSkinDate = '"& Cstr(Request.Form("txtDate"&objRS1("StudyID"))) & "'"
							End If
							If Len(Request.Form("txtFindings"&objRS1("StudyID")))>0 Then
							strSQL = strSQL & ", PPDSkinDetail =  '"& Cstr(newstr(Request.Form("txtFindings"&objRS1("StudyID"))))&"'"
							End If
							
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
						objRS.Close
						Set objRS = Nothing
						ENd If
						
						
					objRS1.MoveNext
					Loop
					
					
					
					If Len(Request.Form("txtAnnualVisit"))>0   or Len(Request.Form("txtVisitMonthComment"))>0 then
					
					        'Start building the SQL string to update insurance table
							strSQL = "UPDATE PreTxKPClinical SET "

							'Add the value to the SQL string
							strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
							strSQL = strSQL & ", AnnualVisit = '"& Cstr(Request.Form("txtAnnualVisit")) & "'"
							strSQL = strSQL & ", AnnualVisitYear = '"& Cstr(Request.Form("txtAnnualVisitYear")) & "'"
							strSQL = strSQL & ", SurveillanceVisitOther = '"& Cstr(newstr(Request.Form("txtSurveillanceVisitOther"))) & "'"
							strSQL = strSQL & ", VisitMonthComment = '"& Cstr(newstr(Request.Form("txtVisitMonthComment"))) & "'"
														
							'Set the Where clause
							strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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
					
					End if


					If Len(Request.Form("txtNewStudy"))>0 Then

						'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", '" & Cstr(Request.Form("txtNewStudy"))&"' "

						If Len(Request.Form("txtNewDate"))>0 Then
						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDate"))&"' "
						End If

						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

                        
						strInsert = strInsert & ", Findings"
						If Request.Form("txtNewStudy")="Prostate Cancer - Surveillance" then
						strValues = strValues &", 'Initial diagnostic biopsy - followed by confirmatory biopsy in 6 to 12 months with a multipara metric MRI."& vbCrLf &"To be seen by UW urology team at least once for concurrence.' "
						else
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewFindings")))&"' "
						End If
						
						If Request.Form("txtNewAtUW")=1 Then
						strInsert = strInsert & ", AtUW"
						strValues = strValues &", 1 "
						End If
						
						If Len(Request.Form("txtNewSortBy"))=0 Then
						strInsert = strInsert & ", SortBy"
						strValues = strValues &", Null"
					    Else
					    strInsert = strInsert & ", SortBy"
						strValues = strValues &", '"& CInt(Request.Form("txtNewSortBy"))&"' "
					    End If
						
						
						If Request.Form("txtNewCompleted")=1 Then
						strInsert = strInsert & ", Completed"
						strValues = strValues &", 1 "
						End If
						
						If Request.Form("txtNewLDeferredFor")=1 Then
						strInsert = strInsert & ", LDeferredFor"
						strValues = strValues &", 1 "
						End If
						
						If Request.Form("txtNewRoutine")=1 Then
						strInsert = strInsert & ", Routine"
						strValues = strValues &", 1 "
						End If
						
						If Request.Form("txtNewPhase2")=1 Then
						strInsert = strInsert & ", Phase2"
						strValues = strValues &", 1 "
						End If
						
						If Request.Form("txtNewRequired")=1 Then
						strInsert = strInsert & ", Required"
						strValues = strValues &", 1 "
						End If
						
						If Request.Form("txtNewMiscellaneous")=1 Then
						strInsert = strInsert & ", Miscellaneous"
						strValues = strValues &", 1 "
						End If
						
						If Request.Form("txtNewReviewed")=1 Then
						strInsert = strInsert & ", Reviewed"
						strValues = strValues &", 1 "
						strInsert = strInsert & ", ReviewedBy"
						strValues = strValues &", '"& Cstr(Date) & "' "
						End If

                        strInsert = strInsert & ", MDReviews"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewMDReviews")))&"' "
						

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
						
						
						
						If Request.Form("txtNewStudy")="PPD skin test" then
						
						Set objRS =  Server.CreateObject("ADODB.Recordset")
						objRS.Open "Select* from IDClinical where (PatientID =" & Request.QueryString("ID")&")  ", oConn, 1, 3
						
						If  objRS.EOF then
							'Start building the SQL string
							strInsert = "Insert into IDClinical (PatientID"
							strValues = "Values (" &CStr(Request.QueryString("ID")) & " "
							
							If Len(Request.Form("txtNewDate"))>0 Then
							strInsert = strInsert & ", PPDSkin"
							strValues = strValues &", 'Yes' "
							strInsert = strInsert & ", PPDSkinDate"
							strValues = strValues &", '"& Cstr(Request.Form("txtNewDate")) & "'"
							End If
							If Len(Request.Form("txtNewFindings"))>0 Then
							strInsert = strInsert & ", PPDSkinDetail"
							strValues = strValues &", '"& Cstr(newstr(Request.Form("txtNewFindings")))&"'"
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
						
						Else
							'Start building the SQL string to update insurance table
							strSQL = "UPDATE IDClinical SET "

							'Add the value to the SQL string
							strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
							
							
							If Len(Request.Form("txtNewDate"))>0 Then
							strSQL = strSQL & ", PPDSkin = 'Yes'"
							strSQL = strSQL & ", PPDSkinDate = '"& Cstr(Request.Form("txtNewDate")) & "'"
							End If
							If Len(Request.Form("txtNewFindings"))>0 Then
							strSQL = strSQL & ", PPDSkinDetail =  '"& Cstr(newstr(Request.Form("txtNewFindings")))&"'"
							End If
							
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
						objRS.Close
						Set objRS = Nothing
						ENd If
						
						
						
						
					End If

					objRS1.Close
					Set objRS1 = Nothing


				End If
				
				If Request.Form("btnSubmitKP") = "Save and Add Test Scheduling" Then

					'Set required variables
					adCmdText = 1
					
					Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select EmployeeID from Attendings where UPIN='"&objRS2("SurgeonUPIN")&"' ", Oconn, 1, 3
							

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from AdditionalStudies where AtUW=1 and StudyDate is NULL and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					Do While not objRS1.EOF
					            Set objRS4 = Server.CreateObject("ADODB.Recordset")
					            objRS4.Open "Select * from TestScheduling Where (TestingSide = 'Pre KP Tx' and TestName ='" & Cstr(objRS1("Study"))&"' and IsNull(DateScheduled,0)=0  and Other = '" & Cstr(objRS1("Other"))&"' and PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3
								
								If objRS4.EOF then
								
								'Start building the SQL string
									strInsert = "Insert into TestScheduling (PatientID, TestName"
									strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(objRS1("Study"))&"' "

									strInsert = strInsert & ", TestDueDate"
									strValues = strValues &",'"&DateAdd("d",16,Date)&"'"
									
																				
									strInsert = strInsert & ", TestingSide"
									strValues = strValues &", 'Pre KP Tx' "
												
									strInsert = strInsert & ", Other"
									strValues = strValues &", '" & Cstr(objRS1("Other"))&"' "

									strInsert = strInsert & ", Urgency"
									strValues = strValues &", 'Routine' "
						
									strInsert = strInsert & ", EnteredBy"
									strValues = strValues &", '"& Cstr(ObjRS3("EmployeeID"))&"'"
						
									strInsert = strInsert & ", DateEntered"
									strValues = strValues &", '"&Date&"'"
									
									strInsert = strInsert & ", ScheduledBy"
									strValues = strValues &", '" & Cstr(objRS2("WUSpecialist"))&"' "
									
									If not ObjRS.EOF then
									if Len(ObjRS("EmployeeID"))>0 then
									strInsert = strInsert & ", ReviewedBy"
									strValues = strValues &", '" & Cstr(ObjRS("EmployeeID"))&"' "
									End If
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
									
								End if
								objRS4.Close
							    Set objRS4 = Nothing
																								
									
							objRS1.MoveNext
					        Loop
		
							objRS1.Close
							Set objRS1 = Nothing
									
							objRS.Close
							Set objRS = Nothing
						
						End If
				

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="studies.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Referred on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
							<%if len(objRS("FCName"))>0 then %>
							<td><p>FC: <font color="Red"><%=objRS("FCName")%></font></p></td>
							<%end if %>
							<%if len(objRS("PCName"))>0 then %>
							<td><p>PC: <font color="Red"><%=objRS("PCName")%></font></p></td>
							<%end if %>
					</tr>
					</table>
					<hr color="#191995">

					<%
	if objRS("Organ")="Liver" then				
	
	Set objCmd4 = Server.CreateObject("ADODB.command")
					Set objParm4 = Server.CreateObject("ADODB.Parameter")
					Set objRS4 = Server.CreateObject("ADODB.recordset")

					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = "qAdditionalStudies"
					objCmd4.CommandType = adCmdStoredProc

					objParm4.Name = "IDReferral"
					objParm4.Type = adInteger
					objParm4.Direction = adParamInput
					objParm4.Value = Request.QueryString("Referral")

					objCmd4.Parameters.Append objParm4

					Set objRS4 = objCmd4.Execute%>
					
					<font face="Arial Black">Additonal Studies</font>
					<%If FullAccess then%>
								<br><input type=submit name=btnSubmit value="Save" ID="Submit1">
								<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset1">
								<input type=submit name=btnSubmit value="Full Workup Studies" ID="Submit4">
								<%end If%>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td bgcolor="#dbdbdb" width="2%" align="center">Sort</td>
								<td bgcolor="#dbdbdb" width="20%" align="center">Study <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="2%" align="center">At UW</td>
								<td bgcolor="#dbdbdb" width="2%" align="center">RN Reviewed</td>
								<td bgcolor="#dbdbdb" width="18%" align="center">Study Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="2%" align="center">Completed</td>
								<td bgcolor="#dbdbdb" width="2%" align="center">Missing</td>
								<td bgcolor="#dbdbdb" width="60%" align="center">Findings</td>
								<td bgcolor="#dbdbdb" width="2%" align="center">Delete</td>
							</tr>
							<tr><td align="center"><input type=text name="txtNewSortBy" maxlength=10 size=2 ></td>
								
								<td align="center"><Select name=txtNewStudy>
											<Option>
											<Option>ABGs
											<Option>ABO
											<Option>Advance Directives/POA
											<Option>AFP
											<Option>Biopsy
											<Option>Blood Draw
											<Option>Bone and Joint Consult
											<Option>Bone Scan
											<Option>Bubble Study
											<Option>BVI&Uroflow
											<Option>Cardiac Consult
											<Option>Cardiac Stress Test
											<Option>Care Plan
											<Option>Chemical Dependency Eval
											<Option>Chest CT 
											<Option>Colonoscopy
											<Option>Community Recovery
											<Option>Coronary Angio
											<Option>24CrCL/Total Protein
											<Option>CT
											<Option>Abdominal CT
											<Option>Abdominal CT Multi-phase
											<Option>CTA
											<Option>CXR
											<Option>D&A Assessment
											<Option>Dental
											<Option>Dermatology Consult
											<Option>Dexascan
											<Option>Diabetic Care Center
											<Option>Dobutamine Stress Echo
											<Option>Duplex Carotid Arterial
											<Option>Duplex Iliac, Low Ext Artery
											<Option>Duplex Carotid, Iliac, Low Ext Artery
											<Option>ECHO
											<Option>EGD
											<Option>EKG
											<Option>Endocrine Consult
											<Option>ERCP
											<Option>EUS
											<Option>GFR
											<Option>GI
											<Option>GYN Consult
											<Option>HCC-Outside Scans
											<Option>Hematology Consult
											<Option>Hepatology Consult
											<Option>ID Consult
											<Option>Intensive Outpt Program
											<Option>Interventional Radiology
											<Option>LVWBP, LVWSR, 1st ABO
											<Option>Make ABG/PFTs
											<Option>Mammogram
											<Option>Molina Labs
											<Option>Molina Vascular
											<Option>MRI
											<Option>Abdominal MRI Multi-phase
											<Option>Neurology Consult
											<Option>Nutritional Evaluation
											<Option>Oncology Consult
											<Option>Ophthalmology
											<Option>Pain Consult
											<Option>Pap Smear
											<Option>PEth
											<Option>PFT
											<Option>PPD skin test
											<Option>Pre-Anesthesia
											<Option>Pre-OLT
											<Option>PSA
											<Option>Psych
											<Option>Pulm Consult
											<Option>PVD
											<Option>Quantiferon - QFTB
											<Option>R:R Variability
											<Option>Relapse Prevention
											<Option>Renal Consult
											<Option>Renal US
											<Option>Rheumatology Consult
											<Option>Right Heart Cath
											<Option>Social Work Evaluation
											<Option>Tx Surgical Consult
											<Option>Tx Education
											<Option>TIPS
											<Option>TIPS US
											<Option>Transvaginal US
											<Option>T-Spot
											<Option>Urine Tox
											<Option>Urology Consult
											<Option>US
											<Option>Abdominal US
											<Option>Abdominal US contrast enhanced
											<Option>Vaccinations
											<Option>VCUG
											<Option>Other specify
											</Select>
											<input type=text name=txtNewOther maxlength=250 size=20 ></td>
								<td align="center"><input type=checkbox name=txtNewAtUW value=1></td>			
								<td align="center"><input type=checkbox name=txtNewReviewed value=1></td>			
								<td align="center"><input type=text name=txtNewDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10 ></td>
								<td align="center"><input type=checkbox name=txtNewCompleted value=1 ID="Checkbox5"></td>			
								<td align="center"><input type=checkbox name=txtNewLDeferredFor value=1 ID="Checkbox23"></td>			
								<td align="center"><textarea rows=14 cols=60 name=txtNewFindings></textarea></td>
                                <td></td>
							</tr>
							
							<%Do While not objRS4.EOF
							If  objRS4("SortBy")>=0 then%>
							</tr><td colspan ="7"></td>
							    <td>
							    <%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save" ID="Submit5">
								<%end if %>
								</td>
							<tr>
							<tr><td align="center"><input type=text name="txtSortBy<%=objRS4("StudyID")%>" size=2  maxlength=10 value="<%=objRS4("SortBy")%>"></td>
								<td align="center" <%if not objRS4("Completed") then response.write " bgcolor='khaki' " %> ><Select name="txtStudy<%=objRS4("StudyID")%>" >
											<Option <% If objRS4("Study")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("Study")="ABGs" Then Response.Write "Selected"%>>ABGs
											<Option <% If objRS4("Study")="ABO" Then Response.Write "Selected"%>>ABO
											<Option <% If objRS4("Study")="Advance Directives/POA" Then Response.Write "Selected"%>>Advance Directives/POA
											<Option <% If objRS4("Study")="AFP" Then Response.Write "Selected"%>>AFP
											<Option <% If objRS4("Study")="Biopsy" Then Response.Write "Selected"%>>Biopsy
											<Option <% If objRS4("Study")="Blood Draw" Then Response.Write "Selected"%>>Blood Draw
											<Option <% If objRS4("Study")="Bone and Joint Consult" Then Response.Write "Selected"%>>Bone and Joint Consult
											<Option <% If objRS4("Study")="Bone Scan" Then Response.Write "Selected"%>>Bone Scan
											<Option <% If objRS4("Study")="Bubble Study" Then Response.Write "Selected"%>>Bubble Study
											<Option <% If objRS4("Study")="BVI&Uroflow" Then Response.Write "Selected"%>>BVI&Uroflow
											<Option <% If objRS4("Study")="Cardiac Consult" Then Response.Write "Selected"%>>Cardiac Consult
											<Option <% If objRS4("Study")="Cardiac Stress" Then Response.Write "Selected"%>>Cardiac Stress
											<Option <% If objRS4("Study")="Cardiac Stress Test" Then Response.Write "Selected"%>>Cardiac Stress Test
											<Option <% If objRS4("Study")="Care Plan" Then Response.Write "Selected"%>>Care Plan
											<Option <% If objRS4("Study")="Chemical Dependency Eval" Then Response.Write "Selected"%>>Chemical Dependency Eval
											<Option <% If objRS4("Study")="Chest CT" Then Response.Write "Selected"%>>Chest CT
											<Option <% If objRS4("Study")="Colonoscopy" Then Response.Write "Selected"%>>Colonoscopy
											<Option <% If objRS4("Study")="Community Recovery" Then Response.Write "Selected"%>>Community Recovery
											<Option <% If objRS4("Study")="Coronary Angio" Then Response.Write "Selected"%>>Coronary Angio
											<Option <% If objRS4("Study")="24CrCL/Total Protein" Then Response.Write "Selected"%>>24CrCL/Total Protein
											<Option <% If objRS4("Study")="CT" Then Response.Write "Selected"%>>CT
											<Option <% If objRS4("Study")="CT Abdomen" Then Response.Write "Selected"%>>CT Abdomen
											<Option <% If objRS4("Study")="Abdominal CT" Then Response.Write "Selected"%>>Abdominal CT
											<Option <% If objRS4("Study")="Abdominal CT Multi-phase" Then Response.Write "Selected"%>>Abdominal CT Multi-phase
											<Option <% If objRS4("Study")="CT Chest" Then Response.Write "Selected"%>>CT Chest
											<Option <% If objRS4("Study")="CTA" Then Response.Write "Selected"%>>CTA
											<Option <% If objRS4("Study")="CXR" Then Response.Write "Selected"%>>CXR
											<Option <% If objRS4("Study")="D&A Assessment" Then Response.Write "Selected"%>>D&A Assessment
											<Option <% If objRS4("Study")="Dental" Then Response.Write "Selected"%>>Dental
											<Option <% If objRS4("Study")="Dermatology Consult" Then Response.Write "Selected"%>>Dermatology Consult
											<Option <% If objRS4("Study")="Dexascan" Then Response.Write "Selected"%>>Dexascan
											<Option <% If objRS4("Study")="Dietary" Then Response.Write "Selected"%>>Dietary
											<Option <% If objRS4("Study")="Diabetic Care Center" Then Response.Write "Selected"%>>Diabetic Care Center
											<Option <% If objRS4("Study")="Dobutamine Stress Echo" Then Response.Write "Selected"%>>Dobutamine Stress Echo
											<Option <% If objRS4("Study")="Duplex Carotid Arterial" Then Response.Write "Selected"%>>Duplex Carotid Arterial
											<Option <% If objRS4("Study")="Duplex Iliac, Low Ext Artery" Then Response.Write "Selected"%>>Duplex Iliac, Low Ext Artery
											<Option <% If objRS4("Study")="Duplex Carotid, Iliac, Low Ext Artery" Then Response.Write "Selected"%>>Duplex Carotid, Iliac, Low Ext Artery
											<Option <% If objRS4("Study")="ECHO" Then Response.Write "Selected"%>>ECHO
											<Option <% If objRS4("Study")="EGD" Then Response.Write "Selected"%>>EGD
											<Option <% If objRS4("Study")="EKG" Then Response.Write "Selected"%>>EKG
											<Option <% If objRS4("Study")="Endocrine Consult" Then Response.Write "Selected"%>>Endocrine Consult
											<Option <% If objRS4("Study")="ERCP" Then Response.Write "Selected"%>>ERCP
											<Option <% If objRS4("Study")="EUS" Then Response.Write "Selected"%>>EUS
											<Option <% If objRS4("Study")="GFR" Then Response.Write "Selected"%>>GFR
											<Option <% If objRS4("Study")="HCC-Outside Scans" Then Response.Write "Selected"%>>HCC-Outside Scans
											<Option <% If objRS4("Study")="GI" Then Response.Write "Selected"%>>GI
											<Option <% If objRS4("Study")="GYN Consult" Then Response.Write "Selected"%>>GYN Consult
											<Option <% If objRS4("Study")="Hepatology Consult" Then Response.Write "Selected"%>>Hepatology Consult
											<Option <% If objRS4("Study")="Hematology Consult" Then Response.Write "Selected"%>>Hematology Consult
											<Option <% If objRS4("Study")="ID Consult" Then Response.Write "Selected"%>>ID Consult
											<Option <% If objRS4("Study")="Interventional Radiology" Then Response.Write "Selected"%>>Interventional Radiology
											<Option <% If objRS4("Study")="Intensive Outpt Program" Then Response.Write "Selected"%>>Intensive Outpt Program
											<Option <% If objRS4("Study")="LVWBP, LVWSR, 1st ABO" Then Response.Write "Selected"%>>LVWBP, LVWSR, 1st ABO
											<Option <% If objRS4("Study")="Mammogram" Then Response.Write "Selected"%>>Mammogram
											<Option <% If objRS4("Study")="Make ABG/PFTs" Then Response.Write "Selected"%>>Make ABG/PFTs
											<Option <% If objRS4("Study")="Molina Labs" Then Response.Write "Selected"%>>Molina Labs
											<Option <% If objRS4("Study")="Molina Vascular" Then Response.Write "Selected"%>>Molina Vascular
											<Option <% If objRS4("Study")="MRI" Then Response.Write "Selected"%>>MRI
											<Option <% If objRS4("Study")="Abdominal MRI Multi-phase" Then Response.Write "Selected"%>>Abdominal MRI Multi-phase
											<Option <% If objRS4("Study")="Neurology Consult" Then Response.Write "Selected"%>>Neurology Consult
											<Option <% If objRS4("Study")="Nutritional Evaluation" Then Response.Write "Selected"%>>Nutritional Evaluation
											<Option <% If objRS4("Study")="Oncology Consult" Then Response.Write "Selected"%>>Oncology Consult
											<Option <% If objRS4("Study")="Ophthalmology" Then Response.Write "Selected"%>>Ophthalmology
											<Option <% If objRS4("Study")="Pain Consult" Then Response.Write "Selected"%>>Pain Consult
											<Option <% If objRS4("Study")="Pap Smear" Then Response.Write "Selected"%>>Pap Smear
											<Option <% If objRS4("Study")="PEth" Then Response.Write "Selected"%>>PEth
											<Option <% If objRS4("Study")="PFT" Then Response.Write "Selected"%>>PFT
											<Option <% If objRS4("Study")="PPD skin test" Then Response.Write "Selected"%>>PPD skin test
											<Option <% If objRS4("Study")="Pre-Anesthesia" Then Response.Write "Selected"%>>Pre-Anesthesia
											<Option <% If objRS4("Study")="Pre-OLT" Then Response.Write "Selected"%>>Pre-OLT
											<Option <% If objRS4("Study")="Psych" Then Response.Write "Selected"%>>Psych											
											<Option <% If objRS4("Study")="PSA" Then Response.Write "Selected"%>>PSA											
											<Option <% If objRS4("Study")="Pulm Consult" Then Response.Write "Selected"%>>Pulm Consult
											<Option <% If objRS4("Study")="PVD" Then Response.Write "Selected"%>>PVD
											<Option <% If objRS4("Study")="Quantiferon - QFTB" Then Response.Write "Selected"%>>Quantiferon - QFTB
											<Option <% If objRS4("Study")="R:R Variability" Then Response.Write "Selected"%>>R:R Variability
											<Option <% If objRS4("Study")="Relapse Prevention" Then Response.Write "Selected"%>>Relapse Prevention
											<Option <% If objRS4("Study")="Renal Consult" Then Response.Write "Selected"%>>Renal Consult
											<Option <% If objRS4("Study")="Renal US" Then Response.Write "Selected"%>>Renal US
											<Option <% If objRS4("Study")="Rheumatology Consult" Then Response.Write "Selected"%>>Rheumatology Consult
											<Option <% If objRS4("Study")="Right Heart Cath" Then Response.Write "Selected"%>>Right Heart Cath
											<Option <% If objRS4("Study")="Social Work" Then Response.Write "Selected"%>>Social Work
											<Option <% If objRS4("Study")="Social Work Evaluation" Then Response.Write "Selected"%>>Social Work Evaluation
											<Option <% If objRS4("Study")="Surgeon Talk" Then Response.Write "Selected"%>>Surgeon Talk
											<Option <% If objRS4("Study")="Tx Education" Then Response.Write "Selected"%>>Tx Education
											<Option <% If objRS4("Study")="Tx Surgical Consult" or  objRS4("Study")="Tx Surgeon Talk"  Then Response.Write "Selected"%>>Tx Surgical Consult
											<Option <% If objRS4("Study")="TIPS" Then Response.Write "Selected"%>>TIPS
											<Option <% If objRS4("Study")="TIPS US" Then Response.Write "Selected"%>>TIPS US
											<Option <% If objRS4("Study")="Transvaginal US" Then Response.Write "Selected"%>>Transvaginal US
											<Option <% If objRS4("Study")="T-Spot" Then Response.Write "Selected"%>>T-Spot
											<Option <% If objRS4("Study")="Urine Tox" Then Response.Write "Selected"%>>Urine Tox
											<Option <% If objRS4("Study")="Urology Consult" Then Response.Write "Selected"%>>Urology Consult
											<Option <% If objRS4("Study")="US" Then Response.Write "Selected"%>>US
											<Option <% If objRS4("Study")="Abdominal US" Then Response.Write "Selected"%>>Abdominal US
											<Option <% If objRS4("Study")="Abdominal US contrast enhanced" Then Response.Write "Selected"%>>Abdominal US contrast enhanced
											<Option <% If objRS4("Study")="Vaccinations" Then Response.Write "Selected"%>>Vaccinations
											<Option <% If objRS4("Study")="VCUG" Then Response.Write "Selected"%>>VCUG
											<Option <% If objRS4("Study")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select>
										<input type=text name="txtOther<%=objRS4("StudyID")%>" maxlength=250 size=20 value="<%=objRS4("Other")%>"></td>
								<td align="center"><input type=checkbox name="txtAtUW<%=objRS4("StudyID")%>" value=1 <% If objRS4("AtUW") Then Response.Write "CHECKED"%> ></td>			
								
								<td align="center"><input type=checkbox name="txtReviewed<%=objRS4("StudyID")%>" value=1 <% If objRS4("Reviewed") Then Response.Write "CHECKED DISABLED"%> ><br /><%=objRS4("ReviewedBy")%></td>			
								<td align="center"><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')" maxlength=10 value="<%=objRS4("StudyDate")%>"></td>
								<td align="center"><input type=checkbox name="txtCompleted<%=objRS4("StudyID")%>" value=1 <% If objRS4("Completed") Then Response.Write "CHECKED"%> ID="Checkbox6"></td>			
								<td align="center"><input type=checkbox name="txtLDeferredFor<%=objRS4("StudyID")%>" value=1 <% If objRS4("LDeferredFor") Then Response.Write "CHECKED"%> ID="Checkbox24"></td>			
								<td align="center"><textarea rows=14 cols=60 name="txtFindings<%=objRS4("StudyID")%>"><%=objRS4("Findings")%></textarea></td>
                                <td align="center"><input type=checkbox name="txtDelete<%=objRS4("StudyID")%>" value=1 ID="Checkbox25"></td>	
							</tr>
							<%End If 
							objRS4.MoveNext
							Loop
							
							Set objRS4 = objCmd4.Execute
							
							Do While not objRS4.EOF
							If  Len(objRS4("SortBy"))=0 or isnull(objRS4("SortBy")) then%>
							</tr><td colspan ="7"></td>
							    <td>
							    <%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save" ID="Submit7">
								<%end if %>
								</td>
							<tr>
							<tr><td align="center"><input type=text name="txtSortBy<%=objRS4("StudyID")%>" size=2  maxlength=10 value="<%=objRS4("SortBy")%>"></td>
								<td align="center" <%if not objRS4("Completed") then response.write " bgcolor='khaki' " %>><Select name="txtStudy<%=objRS4("StudyID")%>" >
											<Option <% If objRS4("Study")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("Study")="ABGs" Then Response.Write "Selected"%>>ABGs
											<Option <% If objRS4("Study")="ABO" Then Response.Write "Selected"%>>ABO
											<Option <% If objRS4("Study")="Advance Directives/POA" Then Response.Write "Selected"%>>Advance Directives/POA
											<Option <% If objRS4("Study")="AFP" Then Response.Write "Selected"%>>AFP
											<Option <% If objRS4("Study")="Biopsy" Then Response.Write "Selected"%>>Biopsy
											<Option <% If objRS4("Study")="Blood Draw" Then Response.Write "Selected"%>>Blood Draw
											<Option <% If objRS4("Study")="Bone and Joint Consult" Then Response.Write "Selected"%>>Bone and Joint Consult
											<Option <% If objRS4("Study")="Bone Scan" Then Response.Write "Selected"%>>Bone Scan
											<Option <% If objRS4("Study")="Bubble Study" Then Response.Write "Selected"%>>Bubble Study
											<Option <% If objRS4("Study")="BVI&Uroflow" Then Response.Write "Selected"%>>BVI&Uroflow
											<Option <% If objRS4("Study")="Cardiac Consult" Then Response.Write "Selected"%>>Cardiac Consult
											<Option <% If objRS4("Study")="Cardiac Stress" Then Response.Write "Selected"%>>Cardiac Stress
											<Option <% If objRS4("Study")="Cardiac Stress Test" Then Response.Write "Selected"%>>Cardiac Stress Test
											<Option <% If objRS4("Study")="Care Plan" Then Response.Write "Selected"%>>Care Plan
											<Option <% If objRS4("Study")="Chemical Dependency Eval" Then Response.Write "Selected"%>>Chemical Dependency Eval
											<Option <% If objRS4("Study")="Chest CT" Then Response.Write "Selected"%>>Chest CT
											<Option <% If objRS4("Study")="Colonoscopy" Then Response.Write "Selected"%>>Colonoscopy
											<Option <% If objRS4("Study")="Community Recovery" Then Response.Write "Selected"%>>Community Recovery
											<Option <% If objRS4("Study")="Coronary Angio" Then Response.Write "Selected"%>>Coronary Angio
											<Option <% If objRS4("Study")="24CrCL/Total Protein" Then Response.Write "Selected"%>>24CrCL/Total Protein
											<Option <% If objRS4("Study")="CT" Then Response.Write "Selected"%>>CT
											<Option <% If objRS4("Study")="CT Abdomen" Then Response.Write "Selected"%>>CT Abdomen
											<Option <% If objRS4("Study")="Abdominal CT" Then Response.Write "Selected"%>>Abdominal CT
											<Option <% If objRS4("Study")="Abdominal CT Multi-phase" Then Response.Write "Selected"%>>Abdominal CT Multi-phase
											<Option <% If objRS4("Study")="CT Chest" Then Response.Write "Selected"%>>CT Chest
											<Option <% If objRS4("Study")="CTA" Then Response.Write "Selected"%>>CTA
											<Option <% If objRS4("Study")="CXR" Then Response.Write "Selected"%>>CXR
											<Option <% If objRS4("Study")="D&A Assessment" Then Response.Write "Selected"%>>D&A Assessment
											<Option <% If objRS4("Study")="Dental" Then Response.Write "Selected"%>>Dental
											<Option <% If objRS4("Study")="Dermatology Consult" Then Response.Write "Selected"%>>Dermatology Consult
											<Option <% If objRS4("Study")="Dexascan" Then Response.Write "Selected"%>>Dexascan
											<Option <% If objRS4("Study")="Dietary" Then Response.Write "Selected"%>>Dietary
											<Option <% If objRS4("Study")="Diabetic Care Center" Then Response.Write "Selected"%>>Diabetic Care Center
											<Option <% If objRS4("Study")="Dobutamine Stress Echo" Then Response.Write "Selected"%>>Dobutamine Stress Echo
											<Option <% If objRS4("Study")="Duplex Carotid Arterial" Then Response.Write "Selected"%>>Duplex Carotid Arterial
											<Option <% If objRS4("Study")="Duplex Iliac, Low Ext Artery" Then Response.Write "Selected"%>>Duplex Iliac, Low Ext Artery
											<Option <% If objRS4("Study")="Duplex Carotid, Iliac, Low Ext Artery" Then Response.Write "Selected"%>>Duplex Carotid, Iliac, Low Ext Artery
											<Option <% If objRS4("Study")="ECHO" Then Response.Write "Selected"%>>ECHO
											<Option <% If objRS4("Study")="EGD" Then Response.Write "Selected"%>>EGD
											<Option <% If objRS4("Study")="EKG" Then Response.Write "Selected"%>>EKG
											<Option <% If objRS4("Study")="Endocrine Consult" Then Response.Write "Selected"%>>Endocrine Consult
											<Option <% If objRS4("Study")="ERCP" Then Response.Write "Selected"%>>ERCP
											<Option <% If objRS4("Study")="EUS" Then Response.Write "Selected"%>>EUS
											<Option <% If objRS4("Study")="GFR" Then Response.Write "Selected"%>>GFR
											<Option <% If objRS4("Study")="HCC-Outside Scans" Then Response.Write "Selected"%>>HCC-Outside Scans
											<Option <% If objRS4("Study")="GI" Then Response.Write "Selected"%>>GI
											<Option <% If objRS4("Study")="GYN Consult" Then Response.Write "Selected"%>>GYN Consult
											<Option <% If objRS4("Study")="Hepatology Consult" Then Response.Write "Selected"%>>Hepatology Consult
											<Option <% If objRS4("Study")="Hematology Consult" Then Response.Write "Selected"%>>Hematology Consult
											<Option <% If objRS4("Study")="ID Consult" Then Response.Write "Selected"%>>ID Consult
											<Option <% If objRS4("Study")="Interventional Radiology" Then Response.Write "Selected"%>>Interventional Radiology
											<Option <% If objRS4("Study")="Intensive Outpt Program" Then Response.Write "Selected"%>>Intensive Outpt Program
											<Option <% If objRS4("Study")="LVWBP, LVWSR, 1st ABO" Then Response.Write "Selected"%>>LVWBP, LVWSR, 1st ABO
											<Option <% If objRS4("Study")="Mammogram" Then Response.Write "Selected"%>>Mammogram
											<Option <% If objRS4("Study")="Make ABG/PFTs" Then Response.Write "Selected"%>>Make ABG/PFTs
											<Option <% If objRS4("Study")="Molina Labs" Then Response.Write "Selected"%>>Molina Labs
											<Option <% If objRS4("Study")="Molina Vascular" Then Response.Write "Selected"%>>Molina Vascular
											<Option <% If objRS4("Study")="MRI" Then Response.Write "Selected"%>>MRI
											<Option <% If objRS4("Study")="Abdominal MRI Multi-phase" Then Response.Write "Selected"%>>Abdominal MRI Multi-phase
											<Option <% If objRS4("Study")="Neurology Consult" Then Response.Write "Selected"%>>Neurology Consult
											<Option <% If objRS4("Study")="Nutritional Evaluation" Then Response.Write "Selected"%>>Nutritional Evaluation
											<Option <% If objRS4("Study")="Oncology Consult" Then Response.Write "Selected"%>>Oncology Consult
											<Option <% If objRS4("Study")="Ophthalmology" Then Response.Write "Selected"%>>Ophthalmology
											<Option <% If objRS4("Study")="Pain Consult" Then Response.Write "Selected"%>>Pain Consult
											<Option <% If objRS4("Study")="Pap Smear" Then Response.Write "Selected"%>>Pap Smear
											<Option <% If objRS4("Study")="PEth" Then Response.Write "Selected"%>>PEth
											<Option <% If objRS4("Study")="PFT" Then Response.Write "Selected"%>>PFT
											<Option <% If objRS4("Study")="PPD skin test" Then Response.Write "Selected"%>>PPD skin test
											<Option <% If objRS4("Study")="Pre-Anesthesia" Then Response.Write "Selected"%>>Pre-Anesthesia
											<Option <% If objRS4("Study")="Pre-OLT" Then Response.Write "Selected"%>>Pre-OLT
											<Option <% If objRS4("Study")="Psych" Then Response.Write "Selected"%>>Psych											
											<Option <% If objRS4("Study")="PSA" Then Response.Write "Selected"%>>PSA											
											<Option <% If objRS4("Study")="Pulm Consult" Then Response.Write "Selected"%>>Pulm Consult
											<Option <% If objRS4("Study")="PVD" Then Response.Write "Selected"%>>PVD
											<Option <% If objRS4("Study")="Quantiferon - QFTB" Then Response.Write "Selected"%>>Quantiferon - QFTB
											<Option <% If objRS4("Study")="R:R Variability" Then Response.Write "Selected"%>>R:R Variability
											<Option <% If objRS4("Study")="Relapse Prevention" Then Response.Write "Selected"%>>Relapse Prevention
											<Option <% If objRS4("Study")="Renal Consult" Then Response.Write "Selected"%>>Renal Consult
											<Option <% If objRS4("Study")="Renal US" Then Response.Write "Selected"%>>Renal US
											<Option <% If objRS4("Study")="Rheumatology Consult" Then Response.Write "Selected"%>>Rheumatology Consult
											<Option <% If objRS4("Study")="Right Heart Cath" Then Response.Write "Selected"%>>Right Heart Cath
											<Option <% If objRS4("Study")="Social Work" Then Response.Write "Selected"%>>Social Work
											<Option <% If objRS4("Study")="Social Work Evaluation" Then Response.Write "Selected"%>>Social Work Evaluation
											<Option <% If objRS4("Study")="Surgeon Talk" Then Response.Write "Selected"%>>Surgeon Talk
											<Option <% If objRS4("Study")="Tx Education" Then Response.Write "Selected"%>>Tx Education
											<Option <% If objRS4("Study")="Tx Surgical Consult" or  objRS4("Study")="Tx Surgeon Talk"  Then Response.Write "Selected"%>>Tx Surgical Consult
											<Option <% If objRS4("Study")="TIPS" Then Response.Write "Selected"%>>TIPS
											<Option <% If objRS4("Study")="TIPS US" Then Response.Write "Selected"%>>TIPS US
											<Option <% If objRS4("Study")="Transvaginal US" Then Response.Write "Selected"%>>Transvaginal US
											<Option <% If objRS4("Study")="T-Spot" Then Response.Write "Selected"%>>T-Spot
											<Option <% If objRS4("Study")="Urine Tox" Then Response.Write "Selected"%>>Urine Tox
											<Option <% If objRS4("Study")="Urology Consult" Then Response.Write "Selected"%>>Urology Consult
											<Option <% If objRS4("Study")="US" Then Response.Write "Selected"%>>US
											<Option <% If objRS4("Study")="Abdominal US" Then Response.Write "Selected"%>>Abdominal US
											<Option <% If objRS4("Study")="Abdominal US contrast enhanced" Then Response.Write "Selected"%>>Abdominal US contrast enhanced
											<Option <% If objRS4("Study")="Vaccinations" Then Response.Write "Selected"%>>Vaccinations
											<Option <% If objRS4("Study")="VCUG" Then Response.Write "Selected"%>>VCUG
											<Option <% If objRS4("Study")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select>
										<input type=text name="txtOther<%=objRS4("StudyID")%>" maxlength=250 size=20 value="<%=objRS4("Other")%>"></td>
								<td align="center"><input type=checkbox name="txtAtUW<%=objRS4("StudyID")%>" value=1 <% If objRS4("AtUW") Then Response.Write "CHECKED"%> ></td>			
								
								<td align="center"><input type=checkbox name="txtReviewed<%=objRS4("StudyID")%>" value=1 <% If objRS4("Reviewed") Then Response.Write "CHECKED DISABLED"%> ><br /><%=objRS4("ReviewedBy")%></td>			
								<td align="center"><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')" maxlength=10 value="<%=objRS4("StudyDate")%>"></td>
								<td align="center"><input type=checkbox name="txtCompleted<%=objRS4("StudyID")%>" value=1 <% If objRS4("Completed") Then Response.Write "CHECKED"%> ID="Checkbox7"></td>			
								<td align="center"><input type=checkbox name="txtLDeferredFor<%=objRS4("StudyID")%>" value=1 <% If objRS4("LDeferredFor") Then Response.Write "CHECKED"%> ID="Checkbox26"></td>			
								<td align="center"><textarea rows=14 cols=60 name="txtFindings<%=objRS4("StudyID")%>"><%=objRS4("Findings")%></textarea></td>
                                <td align="center"><input type=checkbox name="txtDelete<%=objRS4("StudyID")%>" value=1 ID="Checkbox27"></td>	
							</tr>
							<%End If 
							objRS4.MoveNext
							Loop%>
							
							
						</table>
						<hr>
						
						
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
								</form></td>
						</tr>		
						</table>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>		
							<td><form target="report" action="addStudies.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type=submit name=btnSubmit value="Printable Report"></form></td>
							<td><form target="report" action="../reports/LOutPreTestingFax.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type=submit name=btnSubmit value="Outside Testing FAX"></form></td>	
                            <td><form target="report" action="../reports/LOutVaccinesFax.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type=submit name=btnSubmit value="Outside Immunization FAX"></form></td>
						</tr>
						<tr><td><form target="report" action="../reports/LetterRepeat24Urine.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type=submit name=btnSubmit value="Repeat 24hr Urine letter"></form></td>
							<td><form target="report" action="../reports/LetterOutsideWUP.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type=submit name=btnSubmit value="Local Studies letter"></form></td>	
						</tr>
					</table>
						<%objRS4.Close
						Set objRS4 = Nothing
						Set objParm4 = Nothing
						Set objCmd4 = Nothing
						
		elseif objRS("Organ")="Intestine" then				
		
	            	Set objCmd4 = Server.CreateObject("ADODB.command")
					Set objParm4 = Server.CreateObject("ADODB.Parameter")
					Set objRS4 = Server.CreateObject("ADODB.recordset")

					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = "qAdditionalStudies"
					objCmd4.CommandType = adCmdStoredProc

					objParm4.Name = "IDReferral"
					objParm4.Type = adInteger
					objParm4.Direction = adParamInput
					objParm4.Value = Request.QueryString("Referral")

					objCmd4.Parameters.Append objParm4

					Set objRS4 = objCmd4.Execute%>
					
					<font face="Arial Black">Additonal Studies</font>
					<%If FullAccess then%>
								<br><input type=submit name=btnSubmit value="Save" ID="Submit3">
								<Input Type="reset" Value="Reset" ID="Reset3" NAME="Reset1">
								<%end If%>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
							<tr><td bgcolor="#dbdbdb" width="2%" align="center">Delete</td>
								<td bgcolor="#dbdbdb" width="20%" align="center">Study <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="2%" align="center">At UW</td>
								<td bgcolor="#dbdbdb" width="18%" align="center">Study Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="2%" align="center">Completed</td>
								<td bgcolor="#dbdbdb" width="60%" align="center">Findings</td>
							</tr>
							<tr><td></td>
								<td align="center"><Select name=txtNewStudy ID="Select3">
											<Option>
											<Option>ABGs
											<Option>ABO
											<Option>BVI&Uroflow
											<Option>Blood Draw
											<Option>Cardiac Consult
											<Option>Cardiac Stress
											<Option>Colonoscopy
											<Option>Coronary Angio
											<Option >Abdominal US contrast enhanced
											<Option>24CrCL/Total Protein
											<Option>CT
											<Option>CT Abdomen
											<Option>CT Chest
											<Option>CTA
											<Option>CXR
											<Option>D&A Assessment
											<Option>Dental
											<Option>Dexascan
											<Option>Dietary
											<Option>Duplex Carotid Arterial
											<Option>Duplex Iliac, Low Ext Artery
											<Option>Duplex Carotid, Iliac, Low Ext Artery
											<Option>ECHO
											<Option>EGD
											<Option>EKG
											<Option>Endocrine Consult
											<Option>EUS
											<Option>GFR
											<Option>GI
											<Option>Hepatology Consult
											<Option>ID Consult
											<Option>Mammogram
											<Option>MRI
											<Option>Neurology Consult
											<Option>Oncology Consult
											<Option>Ophthalmology
											<Option>Pap Smear
											<Option>PFT
											<Option>PPD skin test
											<Option>Psych
											<Option>Pulm Consult
											<Option>PVD
											<Option>R:R Variability
											<Option>Renal Consult
											<Option>Renal US
											<Option>Social Work
											<Option>Urine Tox
											<Option>Urology Consult
											<Option>US
											<Option>TIPS
											<Option>T-Spot
											<Option>Tx Education
											<option>Tx Surgical Consult
											<Option>Vaccinations
											<Option>VCUG
											<Option>Other specify
											</Select>
											<input type=text name=txtNewOther maxlength=250 size=20 ID="Text5"></td>
								<td align="center"><input type=checkbox name=txtNewAtUW value=1 ID="Checkbox8"></td>			
								<td align="center"><input type=text name=txtNewDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10 ID="Text6"></td>
								<td align="center"><input type=checkbox name=txtNewCompleted value=1 ID="Checkbox9"></td>			
								<td align="center"><textarea rows=4 cols=60 name=txtNewFindings ID="Textarea3"></textarea></td>

							</tr>
							<%Do While not objRS4.EOF%>
							<tr><td align="center"><input type=checkbox name="txtDelete<%=objRS4("StudyID")%>" value=1 ID="Checkbox10"></td>			
								<td align="center"><Select name="txtStudy<%=objRS4("StudyID")%>" ID="Select4">
											<Option <% If objRS4("Study")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("Study")="ABGs" Then Response.Write "Selected"%>>ABGs
											<Option <% If objRS4("Study")="ABO" Then Response.Write "Selected"%>>ABO
											<Option <% If objRS4("Study")="Blood Draw" Then Response.Write "Selected"%>>Blood Draw
											<Option <% If objRS4("Study")="BVI&Uroflow" Then Response.Write "Selected"%>>BVI&Uroflow
											<Option <% If objRS4("Study")="Cardiac Consult" Then Response.Write "Selected"%>>Cardiac Consult
											<Option <% If objRS4("Study")="Cardiac Stress" Then Response.Write "Selected"%>>Cardiac Stress
											<Option <% If objRS4("Study")="Colonoscopy" Then Response.Write "Selected"%>>Colonoscopy
											<Option <% If objRS4("Study")="Abdominal US contrast enhanced" Then Response.Write "Selected"%>>Abdominal US contrast enhanced
											<Option <% If objRS4("Study")="Coronary Angio" Then Response.Write "Selected"%>>Coronary Angio
											<Option <% If objRS4("Study")="24CrCL/Total Protein" Then Response.Write "Selected"%>>24CrCL/Total Protein
											<Option <% If objRS4("Study")="CT" Then Response.Write "Selected"%>>CT
											<Option <% If objRS4("Study")="CT Abdomen" Then Response.Write "Selected"%>>CT Abdomen
											<Option <% If objRS4("Study")="CT Chest" Then Response.Write "Selected"%>>CT Chest
											<Option <% If objRS4("Study")="CTA" Then Response.Write "Selected"%>>CTA
											<Option <% If objRS4("Study")="CXR" Then Response.Write "Selected"%>>CXR
											<Option <% If objRS4("Study")="D&A Assessment" Then Response.Write "Selected"%>>D&A Assessment
											<Option <% If objRS4("Study")="Dental" Then Response.Write "Selected"%>>Dental
											<Option <% If objRS4("Study")="Dexascan" Then Response.Write "Selected"%>>Dexascan
											<Option <% If objRS4("Study")="Dietary" Then Response.Write "Selected"%>>Dietary
											<Option <% If objRS4("Study")="Duplex Carotid Arterial" Then Response.Write "Selected"%>>Duplex Carotid Arterial
											<Option <% If objRS4("Study")="Duplex Iliac, Low Ext Artery" Then Response.Write "Selected"%>>Duplex Iliac, Low Ext Artery
											<Option <% If objRS4("Study")="Duplex Carotid, Iliac, Low Ext Artery" Then Response.Write "Selected"%>>Duplex Carotid, Iliac, Low Ext Artery
											<Option <% If objRS4("Study")="ECHO" Then Response.Write "Selected"%>>ECHO
											<Option <% If objRS4("Study")="EGD" Then Response.Write "Selected"%>>EGD
											<Option <% If objRS4("Study")="EKG" Then Response.Write "Selected"%>>EKG
											<Option <% If objRS4("Study")="Endocrine Consult" Then Response.Write "Selected"%>>Endocrine Consult
											<Option <% If objRS4("Study")="EUS" Then Response.Write "Selected"%>>EUS
											<Option <% If objRS4("Study")="GFR" Then Response.Write "Selected"%>>GFR
											<Option <% If objRS4("Study")="GI" Then Response.Write "Selected"%>>GI
											<Option <% If objRS4("Study")="Hepatology Consult" Then Response.Write "Selected"%>>Hepatology Consult
											<Option <% If objRS4("Study")="ID Consult" Then Response.Write "Selected"%>>ID Consult
											<Option <% If objRS4("Study")="Mammogram" Then Response.Write "Selected"%>>Mammogram
											<Option <% If objRS4("Study")="MRI" Then Response.Write "Selected"%>>MRI
											<Option <% If objRS4("Study")="Neurology Consult" Then Response.Write "Selected"%>>Neurology Consult
											<Option <% If objRS4("Study")="Oncology Consult" Then Response.Write "Selected"%>>Oncology Consult
											<Option <% If objRS4("Study")="Ophthalmology" Then Response.Write "Selected"%>>Ophthalmology
											<Option <% If objRS4("Study")="Pap Smear" Then Response.Write "Selected"%>>Pap Smear
											<Option <% If objRS4("Study")="PFT" Then Response.Write "Selected"%>>PFT
											<Option <% If objRS4("Study")="PPD skin test" Then Response.Write "Selected"%>>PPD skin test
											<Option <% If objRS4("Study")="Psych" Then Response.Write "Selected"%>>Psych											
											<Option <% If objRS4("Study")="Pulm Consult" Then Response.Write "Selected"%>>Pulm Consult
											<Option <% If objRS4("Study")="PVD" Then Response.Write "Selected"%>>PVD
											<Option <% If objRS4("Study")="R:R Variability" Then Response.Write "Selected"%>>R:R Variability
											<Option <% If objRS4("Study")="Renal Consult" Then Response.Write "Selected"%>>Renal Consult
											<Option <% If objRS4("Study")="Renal US" Then Response.Write "Selected"%>>Renal US
											<Option <% If objRS4("Study")="Social Work" Then Response.Write "Selected"%>>Social Work
											<Option <% If objRS4("Study")="Urine Tox" Then Response.Write "Selected"%>>Urine Tox
											<Option <% If objRS4("Study")="Urology Consult" Then Response.Write "Selected"%>>Urology Consult
											<Option <% If objRS4("Study")="US" Then Response.Write "Selected"%>>US
											<Option <% If objRS4("Study")="TIPS" Then Response.Write "Selected"%>>TIPS
											<Option <% If objRS4("Study")="T-Spot" Then Response.Write "Selected"%>>T-Spot
											<Option <% If objRS4("Study")="Tx Education" Then Response.Write "Selected"%>>Tx Education
											<Option <% If objRS4("Study")="Tx Surgical Consult" or  objRS4("Study")="Tx Surgeon Talk"  Then Response.Write "Selected"%>>Tx Surgical Consult
											<Option <% If objRS4("Study")="Vaccinations" Then Response.Write "Selected"%>>Vaccinations
											<Option <% If objRS4("Study")="VCUG" Then Response.Write "Selected"%>>VCUG
											<Option <% If objRS4("Study")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select>
										<input type=text name="txtOther<%=objRS4("StudyID")%>" maxlength=250 size=20 value="<%=objRS4("Other")%>" ID="Text7"></td>
								<td align="center"><input type=checkbox name="txtAtUW<%=objRS4("StudyID")%>" value=1 <% If objRS4("AtUW") Then Response.Write "CHECKED"%> ID="Checkbox11"></td>			
								<td align="center"><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')" maxlength=10 value="<%=objRS4("StudyDate")%>" ID="Text8"></td>
								<td align="center"><input type=checkbox name="txtCompleted<%=objRS4("StudyID")%>" value=1 <% If objRS4("Completed") Then Response.Write "CHECKED"%> ID="Checkbox12"></td>			
								<td align="center"><textarea rows=4 cols=60 name="txtFindings<%=objRS4("StudyID")%>" ID="Textarea4"><%=objRS4("Findings")%></textarea></td>

							</tr>
							<%objRS4.MoveNext
							Loop%>
						</table>
						<hr>
						
						
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
								</form></td>
							<td><form target="report" action="addStudies.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type=submit name=btnSubmit value="Printable Report"></form></td>
							

						</tr>
					</table>
						<%objRS4.Close
						Set objRS4 = Nothing
						Set objParm4 = Nothing
						Set objCmd4 = Nothing
										
						
		Else				
	        	    Set objRS4 =  Server.CreateObject("ADODB.Recordset")
					objRS4.Open "Select* from AdditionalStudies where (ReferralID =" & Request.QueryString("Referral")&")  and Len(StudyDate)>0 Order by  StudyDate  DESC, Study", oConn, 1, 3

					%>
					
					<font face="Arial Black">Additonal Studies</font>
					<%If FullAccess then%>
								<br><input type=submit name=btnSubmitKP value="Save and Add Test Scheduling" ID="Submit2">
								<Input Type="reset" Value="Reset" ID="Reset2" NAME="Reset2">
								
								<input type=submit name=btnSubmit value="All KP Workup Studies" ID="Submit6">
								<%end If%>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
							<tr><td bgcolor="#dbdbdb" width="2%" align="center">Delete</td>
							    <td bgcolor="#dbdbdb" width="20%" align="center">Study <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="2%" align="center">At UW</td>
								<td bgcolor="#dbdbdb" width="2%" align="center">Required</td>
								<td bgcolor="#dbdbdb" width="2%" align="center">Routine</td>
								<td bgcolor="#dbdbdb" width="2%" align="center">Phase2</td>
								<td bgcolor="#dbdbdb" width="2%" align="center">Misc.</td>
								<td bgcolor="#dbdbdb" width="18%" align="center">Study Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="62%" align="center">Findings</td>
								<td bgcolor="#dbdbdb" width="2%" align="center">MD Reviewed</td>
								<td bgcolor="#dbdbdb" align="center">High light</td>
							</tr>
							<tr><td></td>
							
								<td align="center"><Select name=txtNewStudy ID="Select1">
											<Option>
											<Option>Financial Initial Referral
											<Option>Records Requested
											<Option>Procedure Note
											<Option>Vaccination Records
											<Option>Recent H&P
											<Option>Dialysis Center Report
											<Option>Recent Labs
											<Option>Dietary
											<Option>GFR
											<Option>***CARDIAC***
											<Option>Cardiac Stress
											<Option>Cardiac Stress Part 1
											<Option>Cardiac Stress Part 2
											<Option>ECHO
											<Option>Cardiac Consult
											<Option>Cardiac Consult (Eastside Specialty Clinic)
											<Option>Cardiac MRI
											<Option>Coronary Angio
											<Option>Stress ECHO
											<Option>***VASCULAR***
											<Option>Duplex Carotid Arterial
											<Option>Duplex Low Ext Artery
											<Option>Duplex Iliac, Low Ext Artery
											<Option>Duplex Carotid, Iliac, Low Ext Artery
											<Option>CT Aortogram
											<Option>***GI***
											<Option>Abdominal US
											<Option>Renal US
											<Option>Abdominal CT
											<Option>Abdominal MRI
											<Option>Abdomen/Pelvis CT
											<Option>Abdomen/Pelvis CTA Runoff
											<Option>Chest CT
											<Option>Chest/Abdomen CT
											<Option>Chest/Abdomen/Pelvis CT
											<Option>Chest/Abdomen/Pelvis CTA Runoff
											<Option>CT
											<Option>CT KUB
											<Option>CTA
											<Option>Colonoscopy
											<Option>EGD
											<Option>GI
											<Option>Venogram/Abdomen/Pelvis CT
											<Option>***UROLOGY***
											<Option>VCUG
											<Option>PVR
											<Option>PVR&Uroflow
											<option>Urology Consult
											<option>CXR
											<Option>EKG
											<Option>Pap Smear
											<Option>Pelvis CT
											<Option>Pelvis MRI
											<Option>Pelvis US
											<Option>Prostate Cancer - Surveillance
											<Option>Prostate Cancer - Prostatectomy
											<Option>Prostate Cancer - Radiation
											<Option>Mammogram
											<Option>Prostate Specific Antigen
											<Option>***IMMUNIZATION***
											<Option>PPD skin test
											<Option>Vaccinations
											<Option>Quantiferon - QFTB
											<Option>***CONSULTS***
											<Option>Allergy Consult
											<Option>D&A Assessment
											<Option>Diabetic Care Center Consult
											<Option>Dermatology Consult
											<Option>Endocrine Consult
											<Option>ENT Consult
											<Option>Financial Consult
											<Option>Glomerular Disease Kidney Clinic
											<Option>Hematology Consult
											<Option>Hepatology Consult
											<Option>ID Consult
											<Option>Neurology Consult
											<Option>Oncology Consult
											<Option>Ophthalmology
											<Option>Podiatry Consult
											<Option>Psych Consult
											<Option>Pulmonary Consult
											<Option>Rheumatology Consult
											<Option>Social Work
											<Option>Vascular Consult
											<Option>Dental
											<Option>Tx Nephrology Visit
											<Option>Tx Surgeon Visit
											<Option>Tx Team Visit
											<Option>Tx Education
											<Option>Tx Education Manual Link
											<Option>***OTHER***
											<Option>ABO
											<Option>ABGs
											<Option>Barium Enema						
											<Option>Biopsy
											<Option>Brain MRI
											<Option>24CrCL/Total Protein
											<Option>Dexascan
											<Option>EUS
											<Option>Fibroscan
											<Option>Fitness/Exercise
											<Option>Head CT
											<Option>MORL
											<Option>Neck CT
											<Option>PET CT
											<Option>PFT
											<Option>Pre Transplant Consents
											<Option>PVD
											<Option>R:R Variability
											<Option>Stop Smoking
											<Option>Strict Adherence
											<Option>Thyroid Function test
											<Option>Thyroid Sestamibi
											<Option>Thyroid US
											<Option>Tx Caregiver Requirement
											<Option>UGI with SBFT
											<Option>Other specify
											</Select>
											<input type=text name=txtNewOther maxlength=250 size=20 ID="Text1"></td>
								<td align="center"><input type=checkbox name=txtNewAtUW value=1 ID="Checkbox1"></td>			
								<td align="center"><input type=checkbox name=txtNewRequired value=1 ID="Checkbox15"></td>
								<td align="center"><input type=checkbox name=txtNewRoutine value=1 ID="Checkbox16"></td>
								<td align="center"><input type=checkbox name=txtNewPhase2 value=1 ID="Checkbox17"></td>
								<td align="center"><input type=checkbox name=txtNewMiscellaneous value=1 ID="Checkbox18"></td>
								<td align="center"><input type=text name=txtNewDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10 ID="Text2"></td>
								<td align="center"><textarea rows=14 cols=60 name=txtNewFindings ID="Textarea1"></textarea></td>
                                <td align="center"><textarea rows=14 cols=30 name=txtNewMDReviews ID="Textarea5"></textarea></td>		
								<td></td>
							</tr>
							<%Do While not objRS4.EOF
							%>
							</tr><td colspan ="9"></td>
							    <td>
							    <%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save" ID="Submit8">
								<%end if %>
								</td>
								<td colspan ="2"></td>
							<tr>
							<tr><td align="center"><input type=checkbox name="txtDelete<%=objRS4("StudyID")%>" value=1 ID="Checkbox13"></td>
							    <td align="center"><Select name="txtStudy<%=objRS4("StudyID")%>" ID="Select2">
											<Option <% If objRS4("Study")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("Study")="CTAbdomen" or objRS4("Study")="CT Abdomen" or objRS4("Study")="Abdominal CT" Then Response.Write "Selected"%>>Abdominal CT
											<Option <% If objRS4("Study")="Abdominal MRI" Then Response.Write "Selected"%>>Abdominal MRI
											<Option <% If objRS4("Study")="Abdominal US" Then Response.Write "Selected"%>>Abdominal US
											<Option <% If objRS4("Study")="ABGs" Then Response.Write "Selected"%>>ABGs
											<Option <% If objRS4("Study")="ABO" Then Response.Write "Selected"%>>ABO
											<Option <% If objRS4("Study")="Allergy Consult" Then Response.Write "Selected"%>>Allergy Consult
											<Option <% If objRS4("Study")="Barium Enema" Then Response.Write "Selected"%>>Barium Enema
											<Option <% If objRS4("Study")="Biopsy" Then Response.Write "Selected"%>>Biopsy
											<Option <% If objRS4("Study")="Brain MRI" Then Response.Write "Selected"%>>Brain MRI
											<Option <% If objRS4("Study")="BVI&Uroflow" Then Response.Write "Selected"%>>BVI&Uroflow
											<Option <% If objRS4("Study")="Cardiac Consult" Then Response.Write "Selected"%>>Cardiac Consult
											<Option <% If objRS4("Study")="Cardiac Consult (Eastside Specialty Clinic)" Then Response.Write "Selected"%>>Cardiac Consult (Eastside Specialty Clinic)
											<Option <% If objRS4("Study")="Cardiac Consult (Edmonds)" Then Response.Write "Selected"%>>Cardiac Consult (Edmonds)
											<Option <% If objRS4("Study")="Cardiac MRI" Then Response.Write "Selected"%>>Cardiac MRI
											<Option <% If objRS4("Study")="Cardiac Stress" Then Response.Write "Selected"%>>Cardiac Stress
											<Option <% If objRS4("Study")="Cardiac Stress Part 1" Then Response.Write "Selected"%>>Cardiac Stress Part 1
											<Option <% If objRS4("Study")="Cardiac Stress Part 2" Then Response.Write "Selected"%>>Cardiac Stress Part 2
											<Option <% If objRS4("Study")="Coronary Angio" Then Response.Write "Selected"%>>Coronary Angio
											<Option <% If objRS4("Study")="Colon" or objRS4("Study")="Colonoscopy" Then Response.Write "Selected"%>>Colonoscopy
											<Option <% If objRS4("Study")="24CrCL/Total Protein" Then Response.Write "Selected"%>>24CrCL/Total Protein
											<Option <% If objRS4("Study")="CT" Then Response.Write "Selected"%>>CT
											<Option <% If objRS4("Study")="CT KUB" Then Response.Write "Selected"%>>CT KUB
											<Option <% If objRS4("Study")="CTA"  Then Response.Write "Selected"%>>CTA
											<Option <% If objRS4("Study")="CTChest" or objRS4("Study")="CT Chest" or objRS4("Study")="Chest CT" Then Response.Write "Selected"%>>Chest CT
											<Option <% If objRS4("Study")="Abdomen/Pelvis CT" Then Response.Write "Selected"%>>Abdomen/Pelvis CT
											<Option <% If objRS4("Study")="Abdomen/Pelvis CTA Runoff" Then Response.Write "Selected"%>>Abdomen/Pelvis CTA Runoff
											<Option <% If objRS4("Study")="Chest/Abdomen CT" Then Response.Write "Selected"%>>Chest/Abdomen CT
											<Option <% If objRS4("Study")="Chest/Abdomen/Pelvis CT" Then Response.Write "Selected"%>>Chest/Abdomen/Pelvis CT
											<Option <% If objRS4("Study")="Chest/Abdomen/Pelvis CTA Runoff" Then Response.Write "Selected"%>>Chest/Abdomen/Pelvis CTA Runoff
											<Option <% If objRS4("Study")="CT Aortogram" Then Response.Write "Selected"%>>CT Aortogram
											<Option <% If objRS4("Study")="CXR" Then Response.Write "Selected"%>>CXR
											<Option <% If objRS4("Study")="D&A Assessment" Then Response.Write "Selected"%>>D&A Assessment
											<Option <% If objRS4("Study")="Diabetic Care Center Consult" Then Response.Write "Selected"%>>Diabetic Care Center Consult
											<Option <% If objRS4("Study")="Dental" Then Response.Write "Selected"%>>Dental
											<Option <% If objRS4("Study")="Dermatology Consult" Then Response.Write "Selected"%>>Dermatology Consult
											<Option <% If objRS4("Study")="Dexascan" Then Response.Write "Selected"%>>Dexascan
											<Option <% If objRS4("Study")="Dialysis Center Report" Then Response.Write "Selected"%>>Dialysis Center Report
											<Option <% If objRS4("Study")="Dietary" Then Response.Write "Selected"%>>Dietary
											<Option <% If objRS4("Study")="Duplex Carotid Arterial" Then Response.Write "Selected"%>>Duplex Carotid Arterial
											<Option <% If objRS4("Study")="Duplex Low Ext Artery" Then Response.Write "Selected"%>>Duplex Low Ext Artery
											<Option <% If objRS4("Study")="Duplex Iliac, Low Ext Artery" Then Response.Write "Selected"%>>Duplex Iliac, Low Ext Artery
											<Option <% If objRS4("Study")="Duplex Carotid, Iliac, Low Ext Artery" Then Response.Write "Selected"%>>Duplex Carotid, Iliac, Low Ext Artery
											<Option <% If objRS4("Study")="ECHO" Then Response.Write "Selected"%>>ECHO
											<Option <% If objRS4("Study")="EGD" Then Response.Write "Selected"%>>EGD
											<Option <% If objRS4("Study")="EKG" Then Response.Write "Selected"%>>EKG
											<Option <% If objRS4("Study")="Endocrine Consult" Then Response.Write "Selected"%>>Endocrine Consult
											<Option <% If objRS4("Study")="ENT Consult" Then Response.Write "Selected"%>>ENT Consult
											<Option <% If objRS4("Study")="EUS" Then Response.Write "Selected"%>>EUS
											<Option <% If objRS4("Study")="Fibroscan" Then Response.Write "Selected"%>>Fibroscan
											<Option <% If objRS4("Study")="Financial Initial Referral" Then Response.Write "Selected"%>>Financial Initial Referral
											<Option <% If objRS4("Study")="Financial Consult" Then Response.Write "Selected"%>>Financial Consult
											<Option <% If objRS4("Study")="Fitness/Exercise" Then Response.Write "Selected"%>>Fitness/Exercise
											<Option <% If objRS4("Study")="GFR" Then Response.Write "Selected"%>>GFR
											<Option <% If objRS4("Study")="GI" Then Response.Write "Selected"%>>GI
											<Option <% If objRS4("Study")="Glomerular Disease Kidney Clinic" Then Response.Write "Selected"%>>Glomerular Disease Kidney Clinic
											<Option <% If objRS4("Study")="Head CT" Then Response.Write "Selected"%>>Head CT
											<Option <% If objRS4("Study")="Hematology Consult" Then Response.Write "Selected"%>>Hematology Consult
											<Option <% If objRS4("Study")="Hepatology Consult" Then Response.Write "Selected"%>>Hepatology Consult
											<Option <% If objRS4("Study")="ID Consult" Then Response.Write "Selected"%>>ID Consult
											<Option <% If objRS4("Study")="Mammogram" Then Response.Write "Selected"%>>Mammogram
											<Option <% If objRS4("Study")="MORL" Then Response.Write "Selected"%>>MORL
											<Option <% If objRS4("Study")="MRI" Then Response.Write "Selected"%>>MRI
											<Option <% If objRS4("Study")="Neck CT" Then Response.Write "Selected"%>>Neck CT
											<Option <% If objRS4("Study")="Neurology Consult" Then Response.Write "Selected"%>>Neurology Consult
											<Option <% If objRS4("Study")="Oncology Consult" Then Response.Write "Selected"%>>Oncology Consult
											<Option <% If objRS4("Study")="Ophthalmology" Then Response.Write "Selected"%>>Ophthalmology
											<Option <% If objRS4("Study")="Pap Smear" Then Response.Write "Selected"%>>Pap Smear
											<Option <% If objRS4("Study")="Pelvis CT" Then Response.Write "Selected"%>>Pelvis CT
											<Option <% If objRS4("Study")="Pelvis MRI" Then Response.Write "Selected"%>>Pelvis MRI
											<Option <% If objRS4("Study")="Pelvis US" Then Response.Write "Selected"%>>Pelvis US
											<Option <% If objRS4("Study")="PET CT" Then Response.Write "Selected"%>>PET CT
											<Option <% If objRS4("Study")="PFT" Then Response.Write "Selected"%>>PFT
											<Option <% If objRS4("Study")="Podiatry Consult" Then Response.Write "Selected"%>>Podiatry Consult
											<Option <% If objRS4("Study")="PPD skin test" Then Response.Write "Selected"%>>PPD skin test
											<Option <% If objRS4("Study")="Pre Transplant Consents" Then Response.Write "Selected"%>>Pre Transplant Consents
											<Option <% If objRS4("Study")="Procedure Note" Then Response.Write "Selected"%>>Procedure Note
											<Option  <% If objRS4("Study")="Prostate Cancer - Surveillance" Then Response.Write "Selected"%>>Prostate Cancer - Surveillance
											<Option  <% If objRS4("Study")="Prostate Cancer - Prostatectomy" Then Response.Write "Selected"%>>Prostate Cancer - Prostatectomy
											<Option  <% If objRS4("Study")="Prostate Cancer - Radiation" Then Response.Write "Selected"%>>Prostate Cancer - Radiation
											<Option <% If objRS4("Study")="Prostate Specific Antigen" Then Response.Write "Selected"%>>Prostate Specific Antigen
											<Option <% If objRS4("Study")="Psych" or objRS4("Study")="Psych Consult"  Then Response.Write "Selected"%>>Psych Consult											
											<Option <% If objRS4("Study")="Pulm Consult" or objRS4("Study")="Pulmonary Consult" Then Response.Write "Selected"%>>Pulmonary Consult
											<Option <% If objRS4("Study")="PVD" Then Response.Write "Selected"%>>PVD
											<Option <% If objRS4("Study")="PVR" Then Response.Write "Selected"%>>PVR
											<Option <% If objRS4("Study")="PVR&Uroflow" Then Response.Write "Selected"%>>PVR&Uroflow
											<Option <% If objRS4("Study")="Quantiferon - QFTB" Then Response.Write "Selected"%>>Quantiferon - QFTB
											<Option <% If objRS4("Study")="Recent H&P" Then Response.Write "Selected"%>>Recent H&P
											<Option <% If objRS4("Study")="Recent Labs" Then Response.Write "Selected"%>>Recent Labs
											<Option <% If objRS4("Study")="Records Requested" Then Response.Write "Selected"%>>Records Requested
											<Option <% If objRS4("Study")="R:R Variability" Then Response.Write "Selected"%>>R:R Variability
											<Option <% If objRS4("Study")="Renal Consult" Then Response.Write "Selected"%>>Renal Consult
											<Option <% If objRS4("Study")="Renal US" Then Response.Write "Selected"%>>Renal US
											<Option <% If objRS4("Study")="Rheumatology Consult" Then Response.Write "Selected"%>>Rheumatology Consult
											<Option <% If objRS4("Study")="Social Work" Then Response.Write "Selected"%>>Social Work
											<Option <% If objRS4("Study")="Stop Smoking" Then Response.Write "Selected"%>>Stop Smoking
											<Option <% If objRS4("Study")="Stress ECHO" Then Response.Write "Selected"%>>Stress ECHO
											<Option <% If objRS4("Study")="Strict Adherence" Then Response.Write "Selected"%>>Strict Adherence
											<Option <% If objRS4("Study")="Thyroid Function test" Then Response.Write "Selected"%>>Thyroid Function test
											<Option <% If objRS4("Study")="Thyroid Sestamibi" Then Response.Write "Selected"%>>Thyroid Sestamibi
											<Option <% If objRS4("Study")="Thyroid US" Then Response.Write "Selected"%>>Thyroid US
											<Option <% If objRS4("Study")="Tx Caregiver Requirement" Then Response.Write "Selected"%>>Tx Caregiver Requirement
											<Option <% If objRS4("Study")="Tx Education" Then Response.Write "Selected"%>>Tx Education
											<Option <% If objRS4("Study")="Tx Education Manual Link" Then Response.Write "Selected"%>>Tx Education Manual Link
											<Option <% If objRS4("Study")="Tx Nephrology Visit" Then Response.Write "Selected"%>>Tx Nephrology Visit
											<Option <% If objRS4("Study")="Tx Surgeon Visit" Then Response.Write "Selected"%>>Tx Surgeon Visit
											<Option <% If objRS4("Study")="Tx Surgeon Visit (8th floor)" Then Response.Write "Selected"%>>Tx Surgeon Visit (8th floor)
											<Option <% If objRS4("Study")="Tx Team Visit" Then Response.Write "Selected"%>>Tx Team Visit
											<Option <% If objRS4("Study")="Tx Team Visit (8th floor)" Then Response.Write "Selected"%>>Tx Team Visit (8th floor)
											<Option <% If objRS4("Study")="Urology Consult" Then Response.Write "Selected"%>>Urology Consult
											<Option <% If objRS4("Study")="US" Then Response.Write "Selected"%>>US
											<Option <% If objRS4("Study")="Vaccinations" Then Response.Write "Selected"%>>Vaccinations
											<Option <% If objRS4("Study")="Vaccination Records" Then Response.Write "Selected"%>>Vaccination Records
											<Option <% If objRS4("Study")="Vascular Consult" Then Response.Write "Selected"%>>Vascular Consult
											<Option <% If objRS4("Study")="Venogram/Abdomen/Pelvis CT" Then Response.Write "Selected"%>>Venogram/Abdomen/Pelvis CT
											<Option <% If objRS4("Study")="VCUG" Then Response.Write "Selected"%>>VCUG
											<Option <% If objRS4("Study")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select>
										<input type=text name="txtOther<%=objRS4("StudyID")%>" maxlength=250 size=20 value="<%=objRS4("Other")%>" ID="Text3"></td>
								<td align="center"><input type=checkbox name="txtAtUW<%=objRS4("StudyID")%>" value=1 <% If objRS4("AtUW") Then Response.Write "CHECKED"%> ID="Checkbox2"></td>			
								<td align="center"><input type=checkbox name="txtRequired<%=objRS4("StudyID")%>" value=1 <% If objRS4("Required") Then Response.Write "CHECKED"%> ID="Checkbox19"></td>
								<td align="center"><input type=checkbox name="txtRoutine<%=objRS4("StudyID")%>" value=1 <% If objRS4("Routine") Then Response.Write "CHECKED"%> ID="Checkbox20"></td>
								<td align="center"><input type=checkbox name="txtPhase2<%=objRS4("StudyID")%>" value=1 <% If objRS4("Phase2") Then Response.Write "CHECKED"%> ID="Checkbox21"></td>
								<td align="center"><input type=checkbox name="txtMiscellaneous<%=objRS4("StudyID")%>" value=1 <% If objRS4("Miscellaneous") Then Response.Write "CHECKED"%> ID="Checkbox22"></td>
								<td align="center"><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')"  maxlength=10 value="<%=objRS4("StudyDate")%>" ID="Text4"></td>
								<td align="center"><textarea  <%if objRS4("Highlighted") then Response.Write " style='background-color:yellow'" %> cols=60 <%if objRS4("Study")="Cardiac Stress" or objRS4("Study")="ECHO" or objRS4("Study")="Cardiac Consult" or objRS4("Study")="Cardiac MRI" or objRS4("Study")="Stress ECHO" or objRS4("Study")="Coronary Angio"  or objRS4("Study")="Urology Consult" or objRS4("Study")="Renal US" or objRS4("Study")="Dietary" or objRS4("Study")="Psych Consult"  then Response.Write "rows=14" else Response.Write "rows=14" %>  name="txtFindings<%=objRS4("StudyID")%>" ID="Textarea2" ><%=objRS4("Findings")%></textarea></td>
                                <td align="center"><textarea  <%if objRS4("Highlighted") then Response.Write " style='background-color:yellow'" %> <%if objRS4("Study")="Cardiac Stress" or objRS4("Study")="ECHO" or objRS4("Study")="Cardiac Consult" or objRS4("Study")="Cardiac MRI" or objRS4("Study")="Stress ECHO" or objRS4("Study")="Coronary Angio"  or objRS4("Study")="Urology Consult" or objRS4("Study")="Renal US" or objRS4("Study")="Dietary" or objRS4("Study")="Psych Consult"  then Response.Write "rows=14" else Response.Write "rows=14" %> cols=30 name="txtMDReviews<%=objRS4("StudyID")%>" ID="Textarea6" ><%=objRS4("MDReviews")%></textarea></td>
                                <td align="center"><input type=checkbox name="txthighlighted<%=objRS4("StudyID")%>" value=1 <% If objRS4("Highlighted") Then Response.Write "CHECKED"%> ><br /></td>			
								
							</tr>
							<%
							objRS4.MoveNext
							Loop
							
							objRS4.Close
						Set objRS4 = Nothing
							
							Set objRS4 =  Server.CreateObject("ADODB.Recordset")
					objRS4.Open "Select* from AdditionalStudies where (ReferralID =" & Request.QueryString("Referral")&") and isnull(StudyDate,0)=0 Order by  StudyDate  DESC, Study", oConn, 1, 3

							
							Do While not objRS4.EOF
							%>
							</tr><td colspan ="9"></td>
							    <td>
							    <%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save" ID="Submit9">
								<%end if %>
								</td>
								<td colspan ="2"></td>
							<tr>
							<tr><td align="center"><input type=checkbox name="txtDelete<%=objRS4("StudyID")%>" value=1 ID="Checkbox28"></td>
							    <td align="center"><Select name="txtStudy<%=objRS4("StudyID")%>" ID="Select6">
											<Option <% If objRS4("Study")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("Study")="CTAbdomen" or objRS4("Study")="CT Abdomen" or objRS4("Study")="Abdominal CT" Then Response.Write "Selected"%>>Abdominal CT
											<Option <% If objRS4("Study")="Abdominal MRI" Then Response.Write "Selected"%>>Abdominal MRI
											<Option <% If objRS4("Study")="Abdominal US" Then Response.Write "Selected"%>>Abdominal US
											<Option <% If objRS4("Study")="ABGs" Then Response.Write "Selected"%>>ABGs
											<Option <% If objRS4("Study")="ABO" Then Response.Write "Selected"%>>ABO
											<Option <% If objRS4("Study")="Allergy Consult" Then Response.Write "Selected"%>>Allergy Consult
											<Option <% If objRS4("Study")="Barium Enema" Then Response.Write "Selected"%>>Barium Enema
											<Option <% If objRS4("Study")="Biopsy" Then Response.Write "Selected"%>>Biopsy
											<Option <% If objRS4("Study")="Brain MRI" Then Response.Write "Selected"%>>Brain MRI
											<Option <% If objRS4("Study")="BVI&Uroflow" Then Response.Write "Selected"%>>BVI&Uroflow
											<Option <% If objRS4("Study")="Cardiac Consult" Then Response.Write "Selected"%>>Cardiac Consult
											<Option <% If objRS4("Study")="Cardiac Consult (Eastside Specialty Clinic)" Then Response.Write "Selected"%>>Cardiac Consult (Eastside Specialty Clinic)
											<Option <% If objRS4("Study")="Cardiac Consult (Edmonds)" Then Response.Write "Selected"%>>Cardiac Consult (Edmonds)
											<Option <% If objRS4("Study")="Cardiac MRI" Then Response.Write "Selected"%>>Cardiac MRI
											<Option <% If objRS4("Study")="Cardiac Stress" Then Response.Write "Selected"%>>Cardiac Stress
											<Option <% If objRS4("Study")="Cardiac Stress Part 1" Then Response.Write "Selected"%>>Cardiac Stress Part 1
											<Option <% If objRS4("Study")="Cardiac Stress Part 2" Then Response.Write "Selected"%>>Cardiac Stress Part 2
											<Option <% If objRS4("Study")="Coronary Angio" Then Response.Write "Selected"%>>Coronary Angio
											<Option <% If objRS4("Study")="Colon" or objRS4("Study")="Colonoscopy" Then Response.Write "Selected"%>>Colonoscopy
											<Option <% If objRS4("Study")="24CrCL/Total Protein" Then Response.Write "Selected"%>>24CrCL/Total Protein
											<Option <% If objRS4("Study")="CT" Then Response.Write "Selected"%>>CT
											<Option <% If objRS4("Study")="CT KUB" Then Response.Write "Selected"%>>CT KUB
											<Option <% If objRS4("Study")="CTA"  Then Response.Write "Selected"%>>CTA
											<Option <% If objRS4("Study")="CTChest" or objRS4("Study")="CT Chest" or objRS4("Study")="Chest CT" Then Response.Write "Selected"%>>Chest CT
											<Option <% If objRS4("Study")="Abdomen/Pelvis CT" Then Response.Write "Selected"%>>Abdomen/Pelvis CT
											<Option <% If objRS4("Study")="Abdomen/Pelvis CTA Runoff" Then Response.Write "Selected"%>>Abdomen/Pelvis CTA Runoff
											<Option <% If objRS4("Study")="Chest/Abdomen CT" Then Response.Write "Selected"%>>Chest/Abdomen CT
											<Option <% If objRS4("Study")="Chest/Abdomen/Pelvis CT" Then Response.Write "Selected"%>>Chest/Abdomen/Pelvis CT
											<Option <% If objRS4("Study")="Chest/Abdomen/Pelvis CTA Runoff" Then Response.Write "Selected"%>>Chest/Abdomen/Pelvis CTA Runoff
											<Option <% If objRS4("Study")="CT Aortogram" Then Response.Write "Selected"%>>CT Aortogram
											<Option <% If objRS4("Study")="CXR" Then Response.Write "Selected"%>>CXR
											<Option <% If objRS4("Study")="D&A Assessment" Then Response.Write "Selected"%>>D&A Assessment
											<Option <% If objRS4("Study")="Diabetic Care Center Consult" Then Response.Write "Selected"%>>Diabetic Care Center Consult
											<Option <% If objRS4("Study")="Dental" Then Response.Write "Selected"%>>Dental
											<Option <% If objRS4("Study")="Dermatology Consult" Then Response.Write "Selected"%>>Dermatology Consult
											<Option <% If objRS4("Study")="Dexascan" Then Response.Write "Selected"%>>Dexascan
											<Option <% If objRS4("Study")="Dialysis Center Report" Then Response.Write "Selected"%>>Dialysis Center Report
											<Option <% If objRS4("Study")="Dietary" Then Response.Write "Selected"%>>Dietary
											<Option <% If objRS4("Study")="Duplex Carotid Arterial" Then Response.Write "Selected"%>>Duplex Carotid Arterial
											<Option <% If objRS4("Study")="Duplex Low Ext Artery" Then Response.Write "Selected"%>>Duplex Low Ext Artery
											<Option <% If objRS4("Study")="Duplex Iliac, Low Ext Artery" Then Response.Write "Selected"%>>Duplex Iliac, Low Ext Artery
											<Option <% If objRS4("Study")="Duplex Carotid, Iliac, Low Ext Artery" Then Response.Write "Selected"%>>Duplex Carotid, Iliac, Low Ext Artery
											<Option <% If objRS4("Study")="ECHO" Then Response.Write "Selected"%>>ECHO
											<Option <% If objRS4("Study")="EGD" Then Response.Write "Selected"%>>EGD
											<Option <% If objRS4("Study")="EKG" Then Response.Write "Selected"%>>EKG
											<Option <% If objRS4("Study")="Endocrine Consult" Then Response.Write "Selected"%>>Endocrine Consult
											<Option <% If objRS4("Study")="ENT Consult" Then Response.Write "Selected"%>>ENT Consult
											<Option <% If objRS4("Study")="EUS" Then Response.Write "Selected"%>>EUS
											<Option <% If objRS4("Study")="Fibroscan" Then Response.Write "Selected"%>>Fibroscan
											<Option <% If objRS4("Study")="Financial Initial Referral" Then Response.Write "Selected"%>>Financial Initial Referral
											<Option <% If objRS4("Study")="Financial Consult" Then Response.Write "Selected"%>>Financial Consult
											<Option <% If objRS4("Study")="Fitness/Exercise" Then Response.Write "Selected"%>>Fitness/Exercise
											<Option <% If objRS4("Study")="GFR" Then Response.Write "Selected"%>>GFR
											<Option <% If objRS4("Study")="GI" Then Response.Write "Selected"%>>GI
											<Option <% If objRS4("Study")="Glomerular Disease Kidney Clinic" Then Response.Write "Selected"%>>Glomerular Disease Kidney Clinic
											<Option <% If objRS4("Study")="Head CT" Then Response.Write "Selected"%>>Head CT
											<Option <% If objRS4("Study")="Hematology Consult" Then Response.Write "Selected"%>>Hematology Consult
											<Option <% If objRS4("Study")="Hepatology Consult" Then Response.Write "Selected"%>>Hepatology Consult
											<Option <% If objRS4("Study")="ID Consult" Then Response.Write "Selected"%>>ID Consult
											<Option <% If objRS4("Study")="Mammogram" Then Response.Write "Selected"%>>Mammogram
											<Option <% If objRS4("Study")="MRI" Then Response.Write "Selected"%>>MRI
											<Option <% If objRS4("Study")="MORL" Then Response.Write "Selected"%>>MORL
											<Option <% If objRS4("Study")="Neck CT" Then Response.Write "Selected"%>>Neck CT
											<Option <% If objRS4("Study")="Neurology Consult" Then Response.Write "Selected"%>>Neurology Consult
											<Option <% If objRS4("Study")="Oncology Consult" Then Response.Write "Selected"%>>Oncology Consult
											<Option <% If objRS4("Study")="Ophthalmology" Then Response.Write "Selected"%>>Ophthalmology
											<Option <% If objRS4("Study")="Pap Smear" Then Response.Write "Selected"%>>Pap Smear
											<Option <% If objRS4("Study")="Pelvis CT" Then Response.Write "Selected"%>>Pelvis CT
											<Option <% If objRS4("Study")="Pelvis MRI" Then Response.Write "Selected"%>>Pelvis MRI
											<Option <% If objRS4("Study")="Pelvis US" Then Response.Write "Selected"%>>Pelvis US
											<Option <% If objRS4("Study")="PET CT" Then Response.Write "Selected"%>>PET CT
											<Option <% If objRS4("Study")="PFT" Then Response.Write "Selected"%>>PFT
											<Option <% If objRS4("Study")="Podiatry Consult" Then Response.Write "Selected"%>>Podiatry Consult
											<Option <% If objRS4("Study")="PPD skin test" Then Response.Write "Selected"%>>PPD skin test
											<Option <% If objRS4("Study")="Pre Transplant Consents" Then Response.Write "Selected"%>>Pre Transplant Consents
											<Option <% If objRS4("Study")="Procedure Note" Then Response.Write "Selected"%>>Procedure Note
											<Option  <% If objRS4("Study")="Prostate Cancer - Surveillance" Then Response.Write "Selected"%>>Prostate Cancer - Surveillance
											<Option  <% If objRS4("Study")="Prostate Cancer - Prostatectomy" Then Response.Write "Selected"%>>Prostate Cancer - Prostatectomy
											<Option  <% If objRS4("Study")="Prostate Cancer - Radiation" Then Response.Write "Selected"%>>Prostate Cancer - Radiation
											<Option <% If objRS4("Study")="Prostate Specific Antigen" Then Response.Write "Selected"%>>Prostate Specific Antigen
											<Option <% If objRS4("Study")="Psych" or objRS4("Study")="Psych Consult"  Then Response.Write "Selected"%>>Psych Consult											
											<Option <% If objRS4("Study")="Pulm Consult" or objRS4("Study")="Pulmonary Consult" Then Response.Write "Selected"%>>Pulmonary Consult
											<Option <% If objRS4("Study")="PVD" Then Response.Write "Selected"%>>PVD
											<Option <% If objRS4("Study")="PVR" Then Response.Write "Selected"%>>PVR
											<Option <% If objRS4("Study")="PVR&Uroflow" Then Response.Write "Selected"%>>PVR&Uroflow
											<Option <% If objRS4("Study")="Quantiferon - QFTB" Then Response.Write "Selected"%>>Quantiferon - QFTB
											<Option <% If objRS4("Study")="Recent H&P" Then Response.Write "Selected"%>>Recent H&P
											<Option <% If objRS4("Study")="Recent Labs" Then Response.Write "Selected"%>>Recent Labs
											<Option <% If objRS4("Study")="Records Requested" Then Response.Write "Selected"%>>Records Requested
											<Option <% If objRS4("Study")="R:R Variability" Then Response.Write "Selected"%>>R:R Variability
											<Option <% If objRS4("Study")="Renal Consult" Then Response.Write "Selected"%>>Renal Consult
											<Option <% If objRS4("Study")="Renal US" Then Response.Write "Selected"%>>Renal US
											<Option <% If objRS4("Study")="Rheumatology Consult" Then Response.Write "Selected"%>>Rheumatology Consult
											<Option <% If objRS4("Study")="Social Work" Then Response.Write "Selected"%>>Social Work
											<Option <% If objRS4("Study")="Stop Smoking" Then Response.Write "Selected"%>>Stop Smoking
											<Option <% If objRS4("Study")="Stress ECHO" Then Response.Write "Selected"%>>Stress ECHO
											<Option <% If objRS4("Study")="Strict Adherence" Then Response.Write "Selected"%>>Strict Adherence
											<Option <% If objRS4("Study")="Thyroid Function test" Then Response.Write "Selected"%>>Thyroid Function test
											<Option <% If objRS4("Study")="Thyroid Sestamibi" Then Response.Write "Selected"%>>Thyroid Sestamibi
											<Option <% If objRS4("Study")="Thyroid US" Then Response.Write "Selected"%>>Thyroid US
											<Option <% If objRS4("Study")="Tx Caregiver Requirement" Then Response.Write "Selected"%>>Tx Caregiver Requirement
											<Option <% If objRS4("Study")="Tx Education" Then Response.Write "Selected"%>>Tx Education
											<Option <% If objRS4("Study")="Tx Education Manual Link" Then Response.Write "Selected"%>>Tx Education Manual Link
											<Option <% If objRS4("Study")="Tx Nephrology Visit" Then Response.Write "Selected"%>>Tx Nephrology Visit
											<Option <% If objRS4("Study")="Tx Surgeon Visit" Then Response.Write "Selected"%>>Tx Surgeon Visit
											<Option <% If objRS4("Study")="Tx Surgeon Visit (8th floor)" Then Response.Write "Selected"%>>Tx Surgeon Visit (8th floor)
											<Option <% If objRS4("Study")="Tx Team Visit" Then Response.Write "Selected"%>>Tx Team Visit
											<Option <% If objRS4("Study")="Tx Team Visit (8th floor)" Then Response.Write "Selected"%>>Tx Team Visit (8th floor)
											<Option <% If objRS4("Study")="Urology Consult" Then Response.Write "Selected"%>>Urology Consult
											<Option <% If objRS4("Study")="US" Then Response.Write "Selected"%>>US
											<Option <% If objRS4("Study")="Vaccinations" Then Response.Write "Selected"%>>Vaccinations
											<Option <% If objRS4("Study")="Vaccination Records" Then Response.Write "Selected"%>>Vaccination Records
											<Option <% If objRS4("Study")="Vascular Consult" Then Response.Write "Selected"%>>Vascular Consult
											<Option <% If objRS4("Study")="Venogram/Abdomen/Pelvis CT" Then Response.Write "Selected"%>>Venogram/Abdomen/Pelvis CT
											<Option <% If objRS4("Study")="VCUG" Then Response.Write "Selected"%>>VCUG
											<Option <% If objRS4("Study")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select>
										<input type=text name="txtOther<%=objRS4("StudyID")%>" maxlength=250 size=20 value="<%=objRS4("Other")%>" ID="Text9"></td>
								<td align="center"><input type=checkbox name="txtAtUW<%=objRS4("StudyID")%>" value=1 <% If objRS4("AtUW") Then Response.Write "CHECKED"%> ID="Checkbox29"></td>			
								<td align="center"><input type=checkbox name="txtRequired<%=objRS4("StudyID")%>" value=1 <% If objRS4("Required") Then Response.Write "CHECKED"%> ID="Checkbox30"></td>
								<td align="center"><input type=checkbox name="txtRoutine<%=objRS4("StudyID")%>" value=1 <% If objRS4("Routine") Then Response.Write "CHECKED"%> ID="Checkbox31"></td>
								<td align="center"><input type=checkbox name="txtPhase2<%=objRS4("StudyID")%>" value=1 <% If objRS4("Phase2") Then Response.Write "CHECKED"%> ID="Checkbox32"></td>
								<td align="center"><input type=checkbox name="txtMiscellaneous<%=objRS4("StudyID")%>" value=1 <% If objRS4("Miscellaneous") Then Response.Write "CHECKED"%> ID="Checkbox33"></td>
								<td align="center"><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')"  maxlength=10 value="<%=objRS4("StudyDate")%>" ID="Text10"></td>
								<td align="center"><textarea  <%if objRS4("Highlighted") then Response.Write " style='background-color:yellow'" %> cols=60 <%if objRS4("Study")="Cardiac Stress" or objRS4("Study")="ECHO" or objRS4("Study")="Cardiac Consult" or objRS4("Study")="Cardiac MRI" or objRS4("Study")="Stress ECHO" or objRS4("Study")="Coronary Angio"  or objRS4("Study")="Urology Consult" or objRS4("Study")="Renal US" or objRS4("Study")="Dietary" or objRS4("Study")="Psych Consult"  then Response.Write "rows=14" else Response.Write "rows=14" %>  name="txtFindings<%=objRS4("StudyID")%>" ID="Textarea7" ><%=objRS4("Findings")%></textarea></td>
                                <td align="center"><textarea  <%if objRS4("Highlighted") then Response.Write " style='background-color:yellow'" %> <%if objRS4("Study")="Cardiac Stress" or objRS4("Study")="ECHO" or objRS4("Study")="Cardiac Consult" or objRS4("Study")="Cardiac MRI" or objRS4("Study")="Stress ECHO" or objRS4("Study")="Coronary Angio"  or objRS4("Study")="Urology Consult" or objRS4("Study")="Renal US" or objRS4("Study")="Dietary" or objRS4("Study")="Psych Consult"  then Response.Write "rows=14" else Response.Write "rows=14" %> cols=30 name="txtMDReviews<%=objRS4("StudyID")%>" ID="Textarea8" ><%=objRS4("MDReviews")%></textarea></td>
                                <td align="center"><input type=checkbox name="txthighlighted<%=objRS4("StudyID")%>" value=1 <% If objRS4("Highlighted") Then Response.Write "CHECKED"%> ><br /></td>			
								
							</tr>
							<%
							objRS4.MoveNext
							Loop%>
							
						</table>
						<hr>
						
						
					<table border=0 cellpadding="0" cellspacing="0" width="110%">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmitKP value="Save and Add Test Scheduling" />
								<br><br>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								
								<%end If%>
								</td>
							<td colspan="2">
							<font color=purple>Annual Visit: <Select name="txtAnnualVisit" ID="Select5">
							                <Option <% If objRS("AnnualVisit")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("AnnualVisit")="01-Jan" Then Response.Write "Selected"%>>01-Jan
											<Option <% If objRS("AnnualVisit")="02-Feb" Then Response.Write "Selected"%>>02-Feb
											<Option <% If objRS("AnnualVisit")="03-Mar" Then Response.Write "Selected"%>>03-Mar
											<Option <% If objRS("AnnualVisit")="04-Apr" Then Response.Write "Selected"%>>04-Apr
											<Option <% If objRS("AnnualVisit")="05-May" Then Response.Write "Selected"%>>05-May
											<Option <% If objRS("AnnualVisit")="06-Jun" Then Response.Write "Selected"%>>06-Jun
											<Option <% If objRS("AnnualVisit")="07-Jul" Then Response.Write "Selected"%>>07-Jul
											<Option <% If objRS("AnnualVisit")="08-Aug" Then Response.Write "Selected"%>>08-Aug
											<Option <% If objRS("AnnualVisit")="09-Sep" Then Response.Write "Selected"%>>09-Sep
											<Option <% If objRS("AnnualVisit")="10-Oct" Then Response.Write "Selected"%>>10-Oct
											<Option <% If objRS("AnnualVisit")="11-Nov" Then Response.Write "Selected"%>>11-Nov
											<Option <% If objRS("AnnualVisit")="12-Dec" Then Response.Write "Selected"%>>12-Dec
										 </Select>	
										 Year: <Select name="txtAnnualVisitYear" ID="Select7">
							                <Option <% If objRS("AnnualVisitYear")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("AnnualVisitYear")="2015" Then Response.Write "Selected"%>>2015
											<Option <% If objRS("AnnualVisitYear")="2016" Then Response.Write "Selected"%>>2016
											<Option <% If objRS("AnnualVisitYear")="2017" Then Response.Write "Selected"%>>2017
											<Option <% If objRS("AnnualVisitYear")="2018" Then Response.Write "Selected"%>>2018
											<Option <% If objRS("AnnualVisitYear")="2019" Then Response.Write "Selected"%>>2019
											<Option <% If objRS("AnnualVisitYear")="2020" Then Response.Write "Selected"%>>2020
											<Option <% If objRS("AnnualVisitYear")="2021" Then Response.Write "Selected"%>>2021
										 </Select>
							&nbsp;Surveillance Flag:<input type=text name="txtSurveillanceVisitOther" size=70  maxlength=1000 value="<%= objRS("SurveillanceVisitOther")%>" >
							&nbsp;Comment:<textarea rows=5 cols=50 name="txtVisitMonthComment"><%= objRS("VisitMonthComment")%></textarea></td>
								</form></tr>
								
							<tr>
							<tr><td>&nbsp;&nbsp;</td></tr>
							<td>
								<form target="report" action="../reports/KOutVaccinesFax.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type=submit name=btnSubmit value="Outside Immunization FAX"></form></td>	
							<td>
							<form target="report" action="../reports/KOutPreTestingFax.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type=submit name=btnSubmit value="Outside Testing FAX"></form>
							</td>
							<td><form target="report" action="previewKPStudies.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type=submit name=btnSubmit value="Printable Report"></form>
								</td>		

						</tr>
						<tr>
							<td><form target="report" action="../reports/letterDentalClearance.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type=submit name=btnSubmit value="Dental Clearance Form"></form>
								</td>	
							<td>
							<form target="report" action="../reports/LetterReminderWUP.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type=submit name=btnSubmit value="Annual Review Patient letter"></form>
							</td>	
							<td><form target="report" action="PreKPEvalSheet.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type=submit name=btnSubmit value="Annual Review Eval. Sheet"></form></td>		

						</tr>
						<tr>
							<td></td>	
							<td>
							<form target="report" action="../reports/LetterReminderWUPatUW.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type=submit name=btnSubmit value="Reminder Studies at UW Patient letter"></form>
							</td>	
							<td></td>		

						</tr>
					</table>
						
					<%
					    objRS4.Close
						Set objRS4 = Nothing
					End if	
						
						
						
						%>
						

				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					
' *******************************************************************************************************
' * Step2: Display the Studies data of a selected donor from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" Then
				If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from AdditionalStudies where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					Do While not objRS1.EOF

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE AdditionalStudies SET "

						'Add the value to the SQL string
						strSQL = strSQL & " Study = '"& Cstr(Request.Form("txtStudy"&objRS1("StudyID")))&"'"

						If Len(Request.Form("txtDate"&objRS1("StudyID")))=0 Then
							strSQL = strSQL & ", StudyDate = Null"
						Else
							strSQL = strSQL & ", StudyDate = '"& Cstr(Request.Form("txtDate"&objRS1("StudyID")))&"'"
						End If

						strSQL = strSQL & ", Other = '"& Cstr(newstr(Request.Form("txtOther"&objRS1("StudyID"))))&"'"
						strSQL = strSQL & ", Findings = '"& Cstr(newstr(Request.Form("txtFindings"&objRS1("StudyID"))))&"'"
						If Request.Form("txtAtUW"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", AtUW = 1 "
						Else strSQL = strSQL & ", AtUW = 0 "
						End If

						'Set the Where clause
						strSQL = strSQL & " Where (StudyID =" & objRS1("StudyID")&") "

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
						
						If Request.Form("txtDelete"&objRS1("StudyID"))=1 then
							Set objRS =  Server.CreateObject("ADODB.Recordset")
							objRS.Open "Select* from AdditionalStudies where (StudyID =" &objRS1("StudyID")&")", oConn, 1, 3
							objRS.Delete

							'Close and dereference database objects
							objRS.Close
							Set objRS = Nothing
						End IF
						
					objRS1.MoveNext
					Loop


					If Len(Request.Form("txtNewStudy"))>0 Then

						'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", '" & Cstr(Request.Form("txtNewStudy"))&"' "

						If Len(Request.Form("txtNewDate"))>0 Then
						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDate"))&"' "
						End If

						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewOther"))&"' "


						strInsert = strInsert & ", Findings"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewFindings")))&"' "
						
						If Request.Form("txtNewAtUW")=1 Then
						strInsert = strInsert & ", AtUW"
						strValues = strValues &", 1 "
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

					objRS1.Close
					Set objRS1 = Nothing


				End If

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qDonorPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="studies.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("WLastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">

					<%Set objCmd4 = Server.CreateObject("ADODB.command")
					Set objParm4 = Server.CreateObject("ADODB.Parameter")
					Set objRS4 = Server.CreateObject("ADODB.recordset")

					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = "qAdditionalStudies"
					objCmd4.CommandType = adCmdStoredProc

					objParm4.Name = "IDReferral"
					objParm4.Type = adInteger
					objParm4.Direction = adParamInput
					objParm4.Value = Request.QueryString("Referral")

					objCmd4.Parameters.Append objParm4

					Set objRS4 = objCmd4.Execute
					%>
					<font face="Arial Black">Additonal Studies</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td bgcolor="#dbdbdb" width="2%" align="center">Delete</td>
								<td bgcolor="#dbdbdb" width="20%" align="center">Study <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="2%" align="center">At UW</td>
								<td bgcolor="#dbdbdb" width="18%" align="center">Study Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="62%" align="center">Findings</td>
							</tr>
							<tr><td></td>
								<td align="center"><Select name=txtNewStudy>
											<Option>
											<Option>24h ABP monitor
											<Option>24h Ur
											<Option>ABGs
											<Option>Admission
											<Option>Alb/Cr Ratio
											<Option>Alpha 1 Antitrypsin Quant Phenotype
											<Option>Anesthesiology Appoint
											<Option>Biopsy
											<Option>Blood draw
											<Option>Blood draw - Post
											<Option>BP Doc
											<Option>Cardiac Stress
											<Option>Colonoscopy
											<Option>CT
											<Option>CTA
											<Option>CTAbdomen
											<Option>CTChest
											<Option>CXR
											<Option>Diabetes Consult
											<Option>ECHO
											<Option>Education
											<Option>EKG
											<Option>Fasting Lipid
											<Option>Follow-up 6 mos
											<Option>Follow-up 1 yr
											<Option>Follow-up 2 yrs
											<Option>2hr Glucose Tol
											<Option>3hr Glucose Tol
											<Option>HBA1C Type1
											<Option>HBA1C Type2
											<Option>HLA Typing
											<Option>HLA Typing/Crossmatch/ABO
											<Option>HLA Typing/NKR Typing/ABO
											<Option>HLA Typing/ABO/A1 Lectin/NKR Typing
											<Option>Hyper coag panel
											<Option>ID Consult
											<Option>IDA Appoint
											<Option>Iothalamate
											<Option>K Donor Procurement
											<Option>K Living Donor Surgery
											<Option>Mammogram
											<Option>MRI
											<Option>Nephrology Appoint
											<Option>Nutrition Eval
											<Option>Pap Smear
											<option>PFT
											<Option>Pharmacy Eval
											<Option>PPD skin test
											<Option>Pr/Cr Ratio
											<Option>Pre-Op Surgeon
											<Option>Post-Op Surgeon
											<Option>Pulmonary Consult
											<Option>PSA
											<Option>Psych
											<Option>Renogram
											<Option>RN Appoint
											<Option>Surgeon Eval
											<Option>Urinalysis
											<Option>Treadmill Stress Echo
											<Option>Urine Toxicology
											<Option>US
											<Option>Vaccinations
											<Option>Whole Team Visit
											<Option>6 Month Follow-Up
											<Option>1 Year Follow-Up
											<Option>2 Year Follow-Up
											<Option>Other specify
											<Option>Other
											</Select>
											<input type=text name=txtNewOther maxlength=250 size=20 ></td>
								<td align="center"><input type=checkbox name=txtNewAtUW value=1 ID="Checkbox3"></td>			
								<td align="center"><input type=text name=txtNewDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10 ></td>
								<td align="center"><textarea rows=4 cols=60 name=txtNewFindings></textarea></td>

							</tr>
							<%Do While not objRS4.EOF%>
							<tr><td align="center"><input type=checkbox name="txtDelete<%=objRS4("StudyID")%>" value=1 ID="Checkbox14"></td>
								<td align="center"><Select name="txtStudy<%=objRS4("StudyID")%>" >
											<Option <% If objRS4("Study")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("Study")="24h ABP monitor" Then Response.Write "Selected"%>>24h ABP monitor
											<Option <% If objRS4("Study")="24h Ur" Then Response.Write "Selected"%>>24h Ur
											<Option <% If objRS4("Study")="ABGs" Then Response.Write "Selected"%>>ABGs
											<Option <% If objRS4("Study")="Admission" Then Response.Write "Selected"%>>Admission
											<Option <% If objRS4("Study")="Alb/Cr Ratio" Then Response.Write "Selected"%>>Alb/Cr Ratio
											<Option <% If objRS4("Study")="Alpha 1 Antitrypsin Quant Phenotype" Then Response.Write "Selected"%>>Alpha 1 Antitrypsin Quant Phenotype
											<Option <% If objRS4("Study")="Anesthesiology Appoint" Then Response.Write "Selected"%>>Anesthesiology Appoint
											<Option <% If objRS4("Study")="Biopsy" Then Response.Write "Selected"%>>Biopsy
											<Option <% If objRS4("Study")="Blood draw" Then Response.Write "Selected"%>>Blood draw
											<Option <% If objRS4("Study")="Blood draw - Post" Then Response.Write "Selected"%>>Blood draw - Post
											<Option <% If objRS4("Study")="BP Doc" Then Response.Write "Selected"%>>BP Doc
											<Option <% If objRS4("Study")="Colonoscopy" Then Response.Write "Selected"%>>Colonoscopy
											<Option <% If objRS4("Study")="CT" Then Response.Write "Selected"%>>CT
											<Option <% If objRS4("Study")="Cardiac Stress" Then Response.Write "Selected"%>>Cardiac Stress
											<Option <% If objRS4("Study")="CTA" Then Response.Write "Selected"%>>CTA
											<Option <% If objRS4("Study")="CTAbdomen" Then Response.Write "Selected"%>>CTAbdomen
											<Option <% If objRS4("Study")="CTChest" Then Response.Write "Selected"%>>CTChest
											<Option <% If objRS4("Study")="CXR" Then Response.Write "Selected"%>>CXR
											<Option <% If objRS4("Study")="Diabetes Consult" Then Response.Write "Selected"%>>Diabetes Consult
											<Option <% If objRS4("Study")="ECHO" Then Response.Write "Selected"%>>ECHO
											<Option <% If objRS4("Study")="Education" Then Response.Write "Selected"%>>Education
											<Option <% If objRS4("Study")="EKG" Then Response.Write "Selected"%>>EKG
											<Option <% If objRS4("Study")="Fasting Lipid" Then Response.Write "Selected"%>>Fasting Lipid
											<Option <% If objRS4("Study")="Follow-up 6 mos" Then Response.Write "Selected"%>>Follow-up 6 mos
											<Option <% If objRS4("Study")="Follow-up 1 yr" Then Response.Write "Selected"%>>Follow-up 1 yr
											<Option <% If objRS4("Study")="Follow-up 2 yrs" Then Response.Write "Selected"%>>Follow-up 2 yrs
											<Option <% If objRS4("Study")="2hr Glucose Tol" Then Response.Write "Selected"%>>2hr Glucose Tol
											<Option <% If objRS4("Study")="3hr Glucose Tol" Then Response.Write "Selected"%>>3hr Glucose Tol
											<Option <% If objRS4("Study")="HBA1C Type1" Then Response.Write "Selected"%>>HBA1C Type1
											<Option <% If objRS4("Study")="HBA1C Type2" Then Response.Write "Selected"%>>HBA1C Type2
											<Option <% If objRS4("Study")="HLA Typing" Then Response.Write "Selected"%>>HLA Typing
											<Option <% If objRS4("Study")="HLA Typing/Crossmatch/ABO" Then Response.Write "Selected"%>>HLA Typing/Crossmatch/ABO
											<Option <% If objRS4("Study")="HLA Typing/NKR Typing/ABO" Then Response.Write "Selected"%>>HLA Typing/NKR Typing/ABO
											<Option <% If objRS4("Study")="HLA Typing/ABO/A1 Lectin/NKR Typing" Then Response.Write "Selected"%>>HLA Typing/ABO/A1 Lectin/NKR Typing
											<Option <% If objRS4("Study")="Hyper coag panel" Then Response.Write "Selected"%>>Hyper coag panel
											<Option <% If objRS4("Study")="ID Consult" Then Response.Write "Selected"%>>ID Consult
											<Option <% If objRS4("Study")="IDA Appoint" Then Response.Write "Selected"%>>IDA Appoint
											<Option <% If objRS4("Study")="Iothalamate" Then Response.Write "Selected"%>>Iothalamate
											<Option <% If objRS4("Study")="K Donor Procurement" Then Response.Write "Selected"%>>K Donor Procurement
											<Option <% If objRS4("Study")="K Living Donor Surgery" Then Response.Write "Selected"%>>K Living Donor Surgery
											<Option <% If objRS4("Study")="Mammogram" Then Response.Write "Selected"%>>Mammogram
											<Option <% If objRS4("Study")="MRI" Then Response.Write "Selected"%>>MRI
											<Option <% If objRS4("Study")="Nephrology Appoint" Then Response.Write "Selected"%>>Nephrology Appoint
											<Option <% If objRS4("Study")="Nutrition Eval" Then Response.Write "Selected"%>>Nutrition Eval
											<Option <% If objRS4("Study")="Pap Smear" Then Response.Write "Selected"%>>Pap Smear
											<Option <% If objRS4("Study")="PFT" Then Response.Write "Selected"%>>PFT
											<Option <% If objRS4("Study")="Pharmacy Eval" Then Response.Write "Selected"%>>Pharmacy Eval
											<Option <% If objRS4("Study")="PPD skin test" Then Response.Write "Selected"%>>PPD skin test
											<Option <% If objRS4("Study")="Pr/Cr Ratio" Then Response.Write "Selected"%>>Pr/Cr Ratio
											<Option <% If objRS4("Study")="Pre-Op Surgeon" Then Response.Write "Selected"%>>Pre-Op Surgeon
											<Option <% If objRS4("Study")="Post-Op Surgeon" Then Response.Write "Selected"%>>Post-Op Surgeon
											<Option <% If objRS4("Study")="PSA" Then Response.Write "Selected"%>>PSA											
											<Option <% If objRS4("Study")="Psych" Then Response.Write "Selected"%>>Psych											
											<Option <% If objRS4("Study")="Pulmonary Consult" Then Response.Write "Selected"%>>Pulmonary Consult											
											<Option <% If objRS4("Study")="Renogram" Then Response.Write "Selected"%>>Renogram
											<Option <% If objRS4("Study")="RN Appoint" Then Response.Write "Selected"%>>RN Appoint											
											<Option <% If objRS4("Study")="Split Renal Function" Then Response.Write "Selected"%>>Split Renal Function
											<Option <% If objRS4("Study")="Surgeon Eval" Then Response.Write "Selected"%>>Surgeon Eval
											<Option <% If objRS4("Study")="Urinalysis" Then Response.Write "Selected"%>>Urinalysis
											<Option <% If objRS4("Study")="Urine Toxicology" Then Response.Write "Selected"%>>Urine Toxicology
											<Option <% If objRS4("Study")="US" Then Response.Write "Selected"%>>US
											<Option <% If objRS4("Study")="Treadmill Stress Echo" Then Response.Write "Selected"%>>Treadmill Stress Echo
											<Option <% If objRS4("Study")="Vaccinations" Then Response.Write "Selected"%>>Vaccinations
											<Option <% If objRS4("Study")="Whole Team Visit" Then Response.Write "Selected"%>>Whole Team Visit
											<Option <% If objRS4("Study")="6 Month Follow-Up" Then Response.Write "Selected"%>>6 Month Follow-Up
											<Option <% If objRS4("Study")="1 Year Follow-Up" Then Response.Write "Selected"%>>1 Year Follow-Up
											<Option <% If objRS4("Study")="2 Year Follow-Up" Then Response.Write "Selected"%>>2 Year Follow-Up
											<Option <% If objRS4("Study")="Other specify" Then Response.Write "Selected"%>>Other specify
											<Option <% If objRS4("Study")="Other" Then Response.Write "Selected"%>>Other
											</Select>
										<input type=text name="txtOther<%=objRS4("StudyID")%>" maxlength=250 size=20 value="<%=objRS4("Other")%>"></td>
								<td align="center"><input type=checkbox name="txtAtUW<%=objRS4("StudyID")%>" value=1 <% If objRS4("AtUW") Then Response.Write "CHECKED"%> ID="Checkbox4"></td>			
								<td align="center"><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')" maxlength=10 value="<%=objRS4("StudyDate")%>"></td>
								<td align="center"><textarea rows=4 cols=60 name="txtFindings<%=objRS4("StudyID")%>"><%=objRS4("Findings")%></textarea></td>

							</tr>
							<%objRS4.MoveNext
							Loop%>
						</table>
						<%objRS4.Close
						Set objRS4 = Nothing
						Set objParm4 = Nothing
						Set objCmd4 = Nothing
						%>
						<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
								</form></td>
							<td><form target="report" action="addStudies.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type=submit name=btnSubmit value="Printable Report"></form></td>

						</tr>
					</table>

				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

		End If

		objRS3.Close
		Set objRS3 = Nothing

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

