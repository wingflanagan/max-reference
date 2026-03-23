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
			
				<%'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objParm2
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim objRSPCC
					Dim strSQL1
					Dim adCmdText
					Dim objRS3
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim iReason
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
			
				
					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					
					%>
			<tr>
				
			
				<td valign="top" width="597">

				<%

				'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")
					
					Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open  "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3
							
					
					UserRS.Close
					Set UserRS=Nothing
		
				
				
				If Request.Form("btnSubmit")="Create Pre-L Reminder"  then
' *******************************************************************************************************
' * Step1: Sent add Reminder 
' ******************************************************************************************************
					
				
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000
						
        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50
        				
        				objRS1.Fields.Append "PatientID", adInteger, 20

					
						'Open the recordset
						objRS1.Open	
						
					
					
				Set objRS =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qTestToSchedule where DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where DateScheduled Is NOT Null  and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				Do While not objRS.EOF
				
					 
					If Request.Form("txtReminderSent"&objRS("ScheduleID"))=1 Then 
				
						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))
								objRS1("Appointment") = objRS("TestName")&" "&objRS("Other")
        			      	 	objRS1("AppointDate") = objRS("DateScheduled")
								objRS1("AppointTime") =  Right(objRS("TimeScheduled"),11)
        						objRS1.Update
					End If
					
						
				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing
				
				objRS1.Sort = "AppointDate  "	
				
				Set objRSSW =  Server.CreateObject("ADODB.Recordset")
				objRSSW.Open "Select * from qNurseEmail where PatientID ="&objRS1("PatientID")&" and (Organ='Liver' or Organ='Intestine') and Status<>'Inactive' order by ReferralDate desc ", Oconn, 1, 3
				
				Set objREmploy =  Server.CreateObject("ADODB.Recordset")
				objREmploy.Open  "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3
					
					
				
				Do While Not objRS1.EOF 	
					PreviousDate=objRS1("AppointDate")
					note = ""
					
					Do While objRS1("AppointDate")=PreviousDate
				
					note = note&objRS1("Appointment")&"/"
					PreviousDate=objRS1("AppointDate")		
					IDOfPatient=objRS1("PatientID")
					objRS1.MoveNext
					If  objRS1.EOF then 
					Exit Do
					End IF
	
					Loop	
	
					'Start building the SQL string
					strInsert = "Insert into Reminder (PatientID "
					strValues = "Values (" &CStr(IDOfPatient) &" "

					'Add the value if present
					strInsert = strInsert & ", ReminderDate"
					strValues = strValues &", '"&Cstr(PreviousDate) & "' "
					
					strInsert = strInsert & ", ReminderFor"
					strValues = strValues &", '" &objRSSW("EmployFName")&" "&objRSSW("EmployLName")& "' "
					
					strInsert = strInsert & ", ReminderFor2"
					strValues = strValues &", 'Kushi Silva' "
				
							
				
					strInsert = strInsert & ", Reminder"
					strValues = strValues &", 'Appoint made "&note&"' "
					

					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing
					
					
					'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(IDOfPatient) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date() & "' "
					
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(objREmploy("EmployeeID")) & "' "
				
								
					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Medical info' "
					
				
					strInsert = strInsert & ", Message"
					strValues = strValues &", 'Appoint(s) scheduled for "&Cstr(PreviousDate)&": "&note&"' "
					

					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing
										
				
				Loop	
				
				
				Response.Write "<br><br>ALL NEWLY CHECKED TESTS HAVE BEEN ADDED IN THE REMINDER SECTION"
			
			objRSSW.Close
			Set objRSSW = Nothing
						
			objRS1.Close
			Set objRS1 = Nothing
			
		End IF
		
		If Request.Form("btnSubmit")="Create Pre-KP Reminder"  then
' *******************************************************************************************************
' * Step1: Sent add Reminder 
' ******************************************************************************************************
					
				
			Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000
						
        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50
        				
        				objRS1.Fields.Append "PatientID", adInteger, 20

					
						'Open the recordset
						objRS1.Open	
						
					
					
				Set objRS =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qTestToSchedule where DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				Do While not objRS.EOF
				
					 
					If Request.Form("txtReminderSent"&objRS("ScheduleID"))=1 Then 
				
						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))
								objRS1("Appointment") = objRS("TestName")&" "&objRS("Other")
        			      	 	objRS1("AppointDate") = objRS("DateScheduled")
								objRS1("AppointTime") =  Right(objRS("TimeScheduled"),11)
        						objRS1.Update
					End If
					
						
				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing
				
				objRS1.Sort = "AppointDate  "	
				
									
				Do While Not objRS1.EOF 	
					PreviousDate=objRS1("AppointDate")
					note = ""
					
					Do While objRS1("AppointDate")=PreviousDate
				
					note = note&objRS1("Appointment")&"/"
					PreviousDate=objRS1("AppointDate")		
					IDOfPatient=objRS1("PatientID")
					objRS1.MoveNext
					If  objRS1.EOF then 
					Exit Do
					End IF
	
					Loop	
	
					'Start building the SQL string
					strInsert = "Insert into Reminder (PatientID "
					strValues = "Values (" &CStr(IDOfPatient) &" "

					'Add the value if present
					strInsert = strInsert & ", ReminderDate"
					strValues = strValues &", '"&Cstr(PreviousDate) & "' "
					
					strInsert = strInsert & ", ReminderFor"
					strValues = strValues &", 'Christina Hart' "
				
										
					strInsert = strInsert & ", Reminder"
					strValues = strValues &", 'Appoint made "&note&"' "
					

					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing
										
				
				Loop	
				
				
				Response.Write "<br><br>ALL NEWLY CHECKED TESTS HAVE BEEN ADDED IN THE REMINDER SECTION"
			
									
			objRS1.Close
			Set objRS1 = Nothing
			
		End IF
		
		If Request.Form("btnSubmit")="Create Post-KP Reminder"  then
' *******************************************************************************************************
' * Step1: Sent add Reminder 
' ******************************************************************************************************
					
				
			Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000
						
        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50
        				
        				objRS1.Fields.Append "PatientID", adInteger, 20

					
						'Open the recordset
						objRS1.Open	
						
					
					
				Set objRS =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qTestToSchedule where DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				Do While not objRS.EOF
				
					 
					If Request.Form("txtReminderSent"&objRS("ScheduleID"))=1 Then 
				
						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))
								objRS1("Appointment") = objRS("TestName")&" "&objRS("Other")
        			      	 	objRS1("AppointDate") = objRS("DateScheduled")
								objRS1("AppointTime") =  Right(objRS("TimeScheduled"),11)
        						objRS1.Update
					End If
					
						
				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing
				
				objRS1.Sort = "AppointDate  "	
				
									
				Do While Not objRS1.EOF 	
					PreviousDate=objRS1("AppointDate")
					note = ""
					
					Do While objRS1("AppointDate")=PreviousDate
				
					note = note&objRS1("Appointment")&"/"
					PreviousDate=objRS1("AppointDate")		
					IDOfPatient=objRS1("PatientID")
					objRS1.MoveNext
					If  objRS1.EOF then 
					Exit Do
					End IF
	
					Loop	
	
					'Start building the SQL string
					strInsert = "Insert into Reminder (PatientID "
					strValues = "Values (" &CStr(IDOfPatient) &" "

					'Add the value if present
					strInsert = strInsert & ", ReminderDate"
					strValues = strValues &", '"&Cstr(PreviousDate) & "' "
					
					strInsert = strInsert & ", ReminderFor"
					strValues = strValues &", 'Christina Hart' "
				
										
					strInsert = strInsert & ", Reminder"
					strValues = strValues &", 'Appoint made "&note&"' "
					

					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing
										
				
				Loop	
				
				
				Response.Write "<br><br>ALL NEWLY CHECKED TESTS HAVE BEEN ADDED IN THE REMINDER SECTION"
			
									
			objRS1.Close
			Set objRS1 = Nothing
			
		End IF
		
		
		If Request.Form("btnSubmit")="Reminder"  then
' *******************************************************************************************************
' * Step1: Sent Reminder for Post Liver Side
' ******************************************************************************************************
					
				
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000
						
        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50
        				
        				objRS1.Fields.Append "PatientID", adInteger, 20

					
						'Open the recordset
						objRS1.Open	
						
					
					
				Set objRS =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qTestToSchedule where DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				Do While not objRS.EOF
				
					 
					If Request.Form("txtReminderSent"&objRS("ScheduleID"))=1 Then 
				
						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))
								objRS1("Appointment") = objRS("TestName")&" "&objRS("Other")
        			      	 	objRS1("AppointDate") = objRS("DateScheduled")
								objRS1("AppointTime") =  Right(objRS("TimeScheduled"),11)
        						objRS1.Update
					End If
					
						
				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing
				
				objRS1.Sort = "AppointDate  "	
				
				Set objRSSW =  Server.CreateObject("ADODB.Recordset")
				objRSSW.Open "Select * from qNurseEmail where PatientID ="&objRS1("PatientID")&" and (Organ='Liver' or Organ='Intestine') and Status<>'Inactive' order by ReferralDate desc ", Oconn, 1, 3
				
				
					
				Do While Not objRS1.EOF 	
					PreviousDate=objRS1("AppointDate")
					note = ""
					
					Do While objRS1("AppointDate")=PreviousDate
				
					note = note&objRS1("Appointment")&"/"
					PreviousDate=objRS1("AppointDate")		
					IDOfPatient=objRS1("PatientID")
					objRS1.MoveNext
					If  objRS1.EOF then 
					Exit Do
					End IF
	
					Loop	
	
					'Start building the SQL string
					strInsert = "Insert into Reminder (PatientID "
					strValues = "Values (" &CStr(IDOfPatient) &" "

					'Add the value if present
					strInsert = strInsert & ", ReminderDate"
					strValues = strValues &", '"&Cstr(PreviousDate) & "' "
					
					strInsert = strInsert & ", ReminderFor"
					strValues = strValues &", '" &objRSSW("EmployFName")&" "&objRSSW("EmployLName")& "' "
				
										
					strInsert = strInsert & ", Reminder"
					strValues = strValues &", 'Appoint made "&note&"' "
					

					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing
										
				
				Loop	
				
				
				Response.Write "<br><br>ALL NEWLY CHECKED TESTS HAVE BEEN ADDED IN THE REMINDER SECTION"
			
			objRSSW.Close
			Set objRSSW = Nothing
						
			objRS1.Close
			Set objRS1 = Nothing
			
		End IF
		
		If Request.Form("btnSubmit")="Create Donor Reminder"  then
' *******************************************************************************************************
' * Step1: Sent Reminder for Post Donor Side
' ******************************************************************************************************
					
				
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000
						
        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50
        				
        				objRS1.Fields.Append "PatientID", adInteger, 20

					
						'Open the recordset
						objRS1.Open	
						
					
					
				Set objRS =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qTestToSchedule where DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				Do While not objRS.EOF
				
					 
					If Request.Form("txtReminderSent"&objRS("ScheduleID"))=1 Then 
				
						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))
								objRS1("Appointment") = objRS("TestName")&" "&objRS("Other")
        			      	 	objRS1("AppointDate") = objRS("DateScheduled")
								objRS1("AppointTime") =  Right(objRS("TimeScheduled"),11)
        						objRS1.Update
					End If
					
						
				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing
				
				objRS1.Sort = "AppointDate  "	
				
									
				Do While Not objRS1.EOF 	
					PreviousDate=objRS1("AppointDate")
					note = ""
					
					Do While objRS1("AppointDate")=PreviousDate
				
					note = note&objRS1("Appointment")&"/"
					PreviousDate=objRS1("AppointDate")		
					IDOfPatient=objRS1("PatientID")
					objRS1.MoveNext
					If  objRS1.EOF then 
					Exit Do
					End IF
	
					Loop	
	
					'Start building the SQL string
					strInsert = "Insert into Reminder (PatientID "
					strValues = "Values (" &CStr(IDOfPatient) &" "

					'Add the value if present
					strInsert = strInsert & ", ReminderDate"
					strValues = strValues &", '"&Cstr(PreviousDate) & "' "
					
					strInsert = strInsert & ", ReminderFor"
					strValues = strValues &", 'Kami Sneddon' "
				
										
					strInsert = strInsert & ", Reminder"
					strValues = strValues &", 'Appoint made "&note&"' "
					

					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing
										
				
				Loop	
				
				
				Response.Write "<br><br>ALL NEWLY CHECKED TESTS HAVE BEEN ADDED IN THE REMINDER SECTION"
			
									
			objRS1.Close
			Set objRS1 = Nothing
			
		End IF
				
				
				
				
				%>
				

					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td><font color="#191995" size=3><b>List of Tests Scheduled</b></font></td>
					</tr>
					</table>
					<br>
					<b>Create letter and reminder one patient at a time</b><br>
						<form target="report" action="../Reports/letterTestSchedulor.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">
							
						<%

						Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						if Len(Request.Form("txtSchedulorID"))>0 then%>
						<input type="hidden" name="txtSchedulorID" value="<%=Request.Form("txtSchedulorID")%>">
						<%if Request.Form("txtSchedulorID")="1" then
							strSQL = "Select * from max_adm.qTestToSchedule where ( LetterSent=0 ) and  LetterNotNeeded=0  and ScheduledBy="&Request.Form("txtSchedulorID")&" "
							Else
							strSQL = "Select * from max_adm.qTestToSchedule where (ReminderSent=0 or LetterSent=0 ) and  LetterNotNeeded=0 and DateScheduled IS NOT NULL and ScheduledBy="&Request.Form("txtSchedulorID")&" "
							End IF
						Else
						strSQL = "Select * from max_adm.qTestToSchedule where (ReminderSent=0 or LetterSent=0 ) and  LetterNotNeeded=0 and DateScheduled IS NOT NULL and  (ScheduledBy<>1 or ScheduledBy Is Null) "
						End If
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>



						<Table border=1 >
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Scheduled by</th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Patient<font color="Red">*</font></th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Testing Side</th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Patient Status</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Test Name<font color="Red">*</font></th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Appointment Date</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Appointment Time</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Sent in Letter</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Sent in Reminder</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Take off List</th>
						<%Do While not objRS.EOF%>
						
						<TR>
						<%if Request.Form("txtSchedulorID")="1" then%>
						<td align="center">LOCALLY</td>
						<%Else%>
						<td align="center"><%=objRS("EmployFName")%></td>
						<%end If%>
						<TD align="center"><a href="testSchedule.asp?ID=<%=objRS("PatientID")%>">
								 <%=objRS("LastName")%>, <%=objRS("FirstName")%>&nbsp;</a></TD>
						<TD align="center"><%=objRS("TestingSide")%>&nbsp;</TD>
						<TD align="center"><%=objRS("PatientStatus")%> &nbsp; </TD>
						<TD align="center"><%=objRS("TestName")&" "&objRS("Other")%> &nbsp; </TD>
						<TD align="center"><%=objRS("DateScheduled")%>&nbsp;</TD>
						<TD align="center"><%=objRS("TestTime")%>&nbsp;</TD>
						<td align="center">
												<%If objRS("LetterSent") Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name="txtLetterSent<%=objRS("ScheduleID")%>" value=1>
												<%End If%>
						</td>
						<td align="center">
												<%If objRS("ReminderSent") Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name="txtReminderSent<%=objRS("ScheduleID")%>" value=1 ID="Checkbox1">
												<%End If%>
						</td>
						<td align="center">
												<%If objRS("LetterNotNeeded") Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name="txtLetterNotNeeded<%=objRS("ScheduleID")%>" value=1 ID="Checkbox2">
												<%End If%>
						</td>
						</TR>
							<%objRS.MoveNext
					
						Loop%>
						</table>
						<br>
						<%If FullAccess then%>
						<center><input type=submit name=btnSubmit value="Save" ID="Submit6"></center>
							
							<br>
							<hr>
							<table width="100%">
							<tr>
							<td><b>Hepatology Side </b></td>
							<td><input type=submit name=btnSubmit value="Create Hep Letter" ID="Submit4">
							</td>
							</tr>
							<tr><td><hr></td></tr>
							<tr>
							<td><b>Pre-Liver Side </b></td>
							<td><input type=submit name=btnSubmit value="Create Pre-L Letter" ID="Submit1">
							<input type=submit name=btnSubmit value="Create Surgery Letter" ID="Submit14">
							<input type=submit name=btnSubmit value="Create Pre-L Reminder" ID="Submit2">	</td>
							</tr>
							<tr><td><hr></td></tr>
							<tr>
							<td><b>Post-Liver Side </b></td>
							<td>
							<input type=submit name=btnSubmit value="Local Dexa" ID="Submit3">
							<input type=submit name=btnSubmit value="Local Dexa/CXR" ID="Submit7">
							<input type=submit name=btnSubmit value="Local 24hrCr" ID="Submit5">
							<input type=submit name=btnSubmit value="Local CXR" ID="Submit18">
							<input type=submit name=btnSubmit value="Local Dexa/24hrCr" ID="Submit8">
							<input type=submit name=btnSubmit value="Local Dexa/CXR/24hrCr" ID="Submit9">
							<br><input type=submit name=btnSubmit value="UW Letter" ID="Reset3">
							<input type=submit name=btnSubmit value="Reminder" ID="Reset4">
							<br><input type=submit name=btnSubmit value="Surgery Letter" ID="Submit12">
							<input type=submit name=btnSubmit value="Inpatient Letter" ID="Submit13"></td>
							</tr>
							<tr><td><hr></td></tr>
							<tr>
							<td><b>Pre-KP Side </b></td>
							<td><input type=submit name=btnSubmit value="Create Pre-KP Letter" ID="Reset7">
							<input type=submit name=btnSubmit value="Create Pre-KP Reminder" ID="Reset8"></td>
							</tr>
							<tr><td><hr></td></tr>
							<tr>
							<td><b>Post-KP Side </b></td>
							<td><input type=submit name=btnSubmit value="Create LTFU KP Letter" ID="Submit16">
							<input type=submit name=btnSubmit value="LTFU KP-UW Labs Letter" ID="Submit22">
							<input type=submit name=btnSubmit value="Create Biopsy Letter" ID="Submit20">
							<input type=submit name=btnSubmit value="Create Post-KP Reminder" ID="Submit17">
							<input type=submit name=btnSubmit value="Recipient Tx Letter" ID="Reset1">
							</td>
							</tr>
							<tr><td><hr></td></tr>
							<tr>
							<td><b>Donor Side </b></td>
							<td><input type=submit name=btnSubmit value="UW Donor Letter" ID="Reset5">
							<input type=submit name=btnSubmit value="UW Thursday Donor Letter" ID="Submit19">
							<input type=submit name=btnSubmit value="Childrens Donor Letter" ID="Submit11">
							<input type=submit name=btnSubmit value="Local Donor Letter" ID="Submit10">
							<input type=submit name=btnSubmit value="Donor Tx Letter" ID="Submit15">
							<input type=submit  name=btnSubmit value="Create Donor Reminder" ID="Reset6"></td>
							</tr>
							<tr><td><hr></td></tr>
							<tr>
							<td><b>Other </b></td>
							<td>
							<input type=submit name=btnSubmit value="General Surgery Letter" ID="Submit21">
							</td>
							</tr>
							</table>
							<%End IF%>
						</form>
					<%objRS.Close
					Set objRS = Nothing
								
		
		
		objRS3.Close
		Set objRS3 = Nothing
					oConn.Close
					Set oConn = Nothing%>
					

					</td>
			</tr>
		</table>
	</body>

</html>

