<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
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

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS3
					Dim objCmd3
					Dim objRS2
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim objParm1
					Dim objCmd1
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim PreviousDate
					PreviousDate = ""

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


                    Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open  "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3


' *******************************************************************************************************
' * Step1: Display the letter for interested potential candidates
' *******************************************************************************************************
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "LetterPatient"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then
					
					
					
					    If Request.Form("Action") = "Update" Then
					        'Set required variables
					        adCmdText = 1
					        
					        Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select * from AdditionalStudies where AtUW=1 and StudyDate is NULL and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					        Do While not objRS1.EOF
					        
					            
					                'Start building the SQL string to update insurance table
					            	strSQL = "UPDATE AdditionalStudies SET "
                    
                                    If Len(Request.Form("txtDate"&objRS1("StudyID")))>0 then
					            	strSQL = strSQL & " UWAppointDateTime = '"&Request.Form("txtDate"&objRS1("StudyID"))&" "&Request.Form("txtTime"&objRS1("StudyID"))&"' "
						            Else
						            strSQL = strSQL & " UWAppointDateTime = NULL "
						            End IF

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
							
									
							objRS1.MoveNext
					        Loop
		
							objRS1.Close
							Set objRS1 = Nothing
									
					        
					    
					    End IF%>
						
						</p>
						<br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<hr>
						<p>
						<%=FormatDateTime(Date,1)%>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. "%><%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
			            <br>This letter is being sent to confirm your appointments at the University of Washington Medical Center for pre-kidney transplant workup and updates. Please look over the information carefully and call me if you have any questions regarding your appointments.
			            Please note the important dietary instructions for some of the tests.
						
						
						<br></b>
						<form action="LetterReminderWUPatUW.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form5">
							<input type="hidden" name="Action" value="Update" ID="Hidden4">
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where atUW = '1' and StudyDate is Null and (ReferralID =" &Request.QueryString("Referral")&")  order by UWAppointDateTime", oConn, 1, 3
                        Do while not objRS2.EOF %>
                        <%If Request.Form("Action") = "Update" and len(objRS2("UWAppointDateTime"))>0 Then%>
                              <%if PreviousDate <> FormatDateTime(objRS2("UWAppointDateTime"),1) then %>
                              <ul><b><u><%=FormatDateTime(objRS2("UWAppointDateTime"),1)%></u></b></ul>
                              <%end if %>
                              <ul><b><%if FormatDateTime(objRS2("UWAppointDateTime"),3)<>"12:00:00 AM" then response.write Replace(FormatDateTime(objRS2("UWAppointDateTime"),3),":00","")&": "%>  <%=Request.Form("txtAppoint"&objRS2("StudyID")) %></b>  
                               <%If objRS2("Study")="Abdominal US" then %>
                                   <%if Request.Form("txtatHMC"&objRS2("StudyID"))=1 then %>
                                   <br /> Check-in at Radiology/Imaging Services at Harborview on the 1st floor, 325 9th Ave. (206)744-3105.
                                   <%elseif Request.Form("txtatESC"&objRS2("StudyID"))=1 then %>
                                   <br /> Check-in at Radiology/Imaging Services at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000.
                                   <%else %>
                                   <br /> Check-in at Radiology on the 2nd floor near the Pacific Elevators (206)598-6200.
                                   <%end if %>
                                   <br />It should take about 45 minutes to run the test.
                                   <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please drink clear liquids only for 6 hours prior to this exam, do not have any food or dairy.
                               <%elseif InStr(objRS2("Study"),"MRI")>0 then %>
                                    <%if Request.Form("txtatHMC"&objRS2("StudyID"))=1 then %>
                                    <br /> Check-in at Radiology/Imaging Services at Harborview on the 1st floor, 325 9th Ave. (206)744-3105.
                                    <%elseif Request.Form("txtatESC"&objRS2("StudyID"))=1 then %>
                                   <br /> Check-in at Radiology/Imaging Services at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000.
                                   <%else %>
                                    <br /> Check-in at Radiology on the 2nd floor near the Pacific Elevators (206)598-6200.
                                    <%end if %>
                               <br />It should take about 1 hour to run the test.
                               <%elseif objRS2("Study")="Renal US" then %>
                                    <%if Request.Form("txtatHMC"&objRS2("StudyID"))=1 then %>
                                    <br /> Check-in at Radiology/Imaging Services at Harborview on the 1st floor, 325 9th Ave. (206)744-3105.
                                    <%elseif Request.Form("txtatESC"&objRS2("StudyID"))=1 then %>
                                   <br /> Check-in at Radiology/Imaging Services at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000.
                                   <%else %>
                                    <br /> Check-in at Radiology on the 2nd floor near the Pacific Elevators (206)598-6200.
                                    <%end if %>
                               <br />It should take about 90 minutes to run the test.
                               <%elseif objRS2("Study")="Cardiac Consult (Eastside Specialty Clinic)" then %>
                                    
                                    <br /> Check in at the UW Eastside Specialty Center, located at 3100 Northup Way, Bellevue, WA, 98004.
                                  
                                <%elseIf objRS2("Study")="Cardiac Stress" then %>
                                    <%if Request.Form("txtatHMC"&objRS2("StudyID"))=1 then %>
                                    <br /> Check-in at Radiology/Imaging Services at Harborview on the 1st floor, 325 9th Ave. (206)744-3105.
                                    <%elseif Request.Form("txtatESC"&objRS2("StudyID"))=1 then %>
                                   <br /> Check-in at Radiology/Imaging Services at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000.
                                   <%else %>
                                    <br /> Check-in at Radiology on the 2nd floor near the Pacific Elevators (206)598-6200.
                                    <%end if %>
                               <br />It should take about 3 and half hours to run the test.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please drink water only for 6 hours prior to this test, do not have any food or dairy.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please have no caffeine or "decaffeinated" products for 12 hours prior to this test.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please hold if you take any beta blocker or nitrate medications the morning of test.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please wear comfortable clothing for this test.
                                <%elseIf objRS2("Study")="Cardiac Stress Part 1" then %>
                                    <%if Request.Form("txtatHMC"&objRS2("StudyID"))=1 then %>
                                    <br /> Check-in at Radiology/Imaging Services at Harborview on the 1st floor, 325 9th Ave. (206)744-3105.
                                    <%elseif Request.Form("txtatESC"&objRS2("StudyID"))=1 then %>
                                   <br /> Check-in at Radiology/Imaging Services at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000.
                                   <%else %>
                                    <br /> Check-in at Radiology on the 2nd floor near the Pacific Elevators (206)598-6200.
                                    <%end if %>
                               <br />It should take about 90 minutes to run the test.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please drink water only for 6 hours prior to this test, do not have any food or dairy.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please have no caffeine or "decaffeinated" products for 12 hours prior to this test.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please hold if you take any beta blocker or nitrate medications the morning of test.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please wear comfortable clothing for this test.
                                 <%elseIf objRS2("Study")="Cardiac Stress Part 2" then %>
                                    <%if Request.Form("txtatHMC"&objRS2("StudyID"))=1 then %>
                                    <br /> Check-in at Radiology/Imaging Services at Harborview on the 1st floor, 325 9th Ave. (206)744-3105.
                                    <%elseif Request.Form("txtatESC"&objRS2("StudyID"))=1 then %>
                                   <br /> Check-in at Radiology/Imaging Services at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000.
                                   <%else %>
                                    <br /> Check-in at Radiology on the 2nd floor near the Pacific Elevators (206)598-6200.
                                    <%end if %>
                               <br />It should take about 2 hours to run the test.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please drink water only for 6 hours prior to this test, do not have any food or dairy.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please have no caffeine or "decaffeinated" products for 12 hours prior to this test.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please hold if you take any beta blocker or nitrate medications the morning of test.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please wear comfortable clothing for this test.
                                <%elseif objRS2("Study")="ECHO" then %>
                                     <%if Request.Form("txtatHMC"&objRS2("StudyID"))=1 then %>
                                     <br /> Check-in at the Cardiology Clinic at Harborview 325 9th Ave., Ground East Clinic (206)744-8448.
                                     <%elseif Request.Form("txtatESC"&objRS2("StudyID"))=1 then %>
                                   <br /> Check-in at the Cardiology Clinic at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000.
                                   <%else %>   
                                     <br /> Check-in at the Regional Heart Center on the 3rd floor near the main entrance (206)598-7000.
                                     <%end if %>
                               <br />It should take about 80 minutes to run the test.
                                <%elseif objRS2("Study")="Stress ECHO" then %>
                                    <%if Request.Form("txtatHMC"&objRS2("StudyID"))=1 then %>
                                     <br /> Check-in at the Cardiology Clinic at Harborview 325 9th Ave., Ground East Clinic (206)744-8448.
                                     <%elseif Request.Form("txtatESC"&objRS2("StudyID"))=1 then %>
                                   <br /> Check-in at the Cardiology Clinic at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000.
                                   <%else %>   
                                     <br /> Check-in at the Regional Heart Center on the 3rd floor near the main entrance (206)598-7000.
                                     <%end if %>
                               <br />It should take about 60 minutes to run the test.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please drink water only for 2 hours prior to this test, do not have any food or dairy.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please do not have any large meals 4 hours prior to this test.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please have no caffeine or "decaffeinated" products for 2 hours prior to this test.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please hold if you take any beta blocker or nitrate medications the morning of test.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please wear comfortable clothing for this test.
                               <%elseif objRS2("Study")="CT KUB" then %>
                                    <%if Request.Form("txtatHMC"&objRS2("StudyID"))=1 then %>
                                    <br /> Check-in at Radiology/Imaging Services at Harborview on the 1st floor, 325 9th Ave. (206)744-3105.
                                    <%elseif Request.Form("txtatESC"&objRS2("StudyID"))=1 then %>
                                   <br /> Check-in at Radiology/Imaging Services at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000.
                                   <%else %>
                                    <br /> Check-in at Radiology on the 2nd floor near the Pacific Elevators (206)598-6200.
                                    <%end if %>
                               <br />It should take about 45 minutes to run the test.
                               <%elseif InStr(objRS2("Study"),"CT")>0 then %>
                                    <%if Request.Form("txtatHMC"&objRS2("StudyID"))=1 then %>
                                    <br /> Check-in at Radiology/Imaging Services at Harborview on the 1st floor, 325 9th Ave. (206)744-3105.
                                    <%elseif Request.Form("txtatESC"&objRS2("StudyID"))=1 then %>
                                   <br /> Check-in at Radiology/Imaging Services at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000.
                                   <%else %>
                                    <br /> Check-in at Radiology on the 2nd floor near the Pacific Elevators (206)598-6200.
                                    <%end if %>
                               <br />It should take about 30 minutes to run the test.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please drink clear liquids only for 4 hours prior to this exam, but do not have any food or dairy.
                               <%elseif objRS2("Study")="Duplex Carotid Arterial" then %>
                               <br /> Check-in at the Vascular Lab on the 1st floor of the Surgery Pavilion (206)598-4449.
                               <br />It should take about 1 hour to run the test.
                               <%elseif objRS2("Study")="Duplex Low Ext Artery" or objRS2("Study")="Duplex Iliac, Low Ext Artery" or objRS2("Study")="Duplex Carotid, Iliac, Low Ext Artery" then %>
                               <br /> Check-in at the Vascular Lab on the 1st floor of the Surgery Pavilion (206)598-4449.
                               <br />It should take about 90 minutes to run the test.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please do not eat anything for 6 hours prior to this test.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;If you have diabetes, you may have a light meal (dry toast and water) along with your normal medications prior to the test.
                               <%elseif objRS2("Study")="Vaccinations" then %>
                               <br /> Check-in at the Medical Specialties Clinic on the 3rd floor near the Cascade Elevators (206)598-4615.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please bring a record of your previous vaccinations with you to this appointment.
                               <%elseif objRS2("Study")="PPD skin test" then %>
                               <br /> Check-in at the Medical Specialties Clinic on the 3rd floor near the Cascade Elevators (206)598-4615.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please have the PPD skin test checked by a nurse in 48 hours and send the results to <%=objRS("EmployFName")&" "& objRS("EmployLName")&", "&objRS("Prefixe")%> at UWMC Box 356174 or via fax to 206-598-2201.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please bring a record of your previous vaccinations with you to this appointment.
                               <%elseif objRS2("Study")="PFT" then %>
                               <br /> Check-in on the 5th floor near the Pacific Elevators; go directly ahead and to the right.
                               <br />Door will say Lung Function Test.
                               <br />It should take about 80 minutes to run the test.
                                <%elseif objRS2("Study")="PET CT" then %>
                                    <%if Request.Form("txtatHMC"&objRS2("StudyID"))=1 then %>
                                    <br /> Check-in at Radiology/Imaging Services at Harborview on the 1st floor, 325 9th Ave. (206)744-3105.
                                    <%elseif Request.Form("txtatESC"&objRS2("StudyID"))=1 then %>
                                   <br /> Check-in at Radiology/Imaging Services at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000.
                                   <%else %>
                                    <br /> Check-in at Radiology on the 2nd floor near the Pacific Elevators (206)598-6200.
                                    <%end if %>
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Do not eat or drink anything besides water starting 12 hours before your appointment.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;You should try to have a low carbohydrate meal as your last meal before you begin your fast.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Drink 6 to 8 glasses of water the day before the exam, and several on the day of the exam to prevent dehydration.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;If you are DIABETIC, please call to discuss diet and medication instructions with our staff at 206-598-4240 as soon as possible.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Unless otherwise instructed, you may take your prescribed medications (except cough syrup) on the day of your exam if they can be tolerated on an empty stomach.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;You should expect to be in the Medical Imaging Department for about two and a half to three hours for your PET/CT scan.
                                <%elseif objRS2("Study")="Dexascan" then %>
                               <br /> Check-in at UWMC-Roosevelt Radiology, 4245 Roosevelt Way, 2nd floor (206)598-6868.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please inquire at the front desk of the main hospital for information on the shuttle service to the Roosevelt Clinic.
                               <br />&nbsp; &nbsp; &nbsp; &nbsp;&#149&nbsp;&nbsp;&nbsp;&nbsp;Please arrive early (15-30min) to complete paperwork.
                               <%elseif objRS2("Study")="ID Consult" or objRS2("Study")="Social Work" or objRS2("Study")="Dietary"  or objRS2("Study")="Tx Surgeon Visit" or objRS2("Study")="Tx Team Visit" or objRS2("Study")="Tx Nephrology Visit" or objRS2("Study")="Psych Consult" then %>
                               <br /> Check-in at the Medical Specialties Clinic on the 3rd floor near the Cascade Elevators (206)598-4615.
                               <%elseif objRS2("Study")="EKG" then %>
                                        <%if Request.Form("txtatHMC"&objRS2("StudyID"))=1 then %>
                                     <br /> Check-in at the Cardiology Clinic at Harborview 325 9th Ave., Ground East Clinic (206)744-8448.
                                     <%elseif Request.Form("txtatESC"&objRS2("StudyID"))=1 then %>
                                   <br /> Check-in at the Cardiology Clinic at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000.
                                   <%else %>   
                                     <br /> Check-in at the Regional Heart Center on the 3rd floor near the main entrance (206)598-2625.
                                     <%end if %>
                               
                               <br />This test may be conducted at any time before 4:00pm on the day of your appointments.
                                 <%elseif objRS2("Study")="24CrCL/Total Protein" then %>
                               <br /> Check-in at Outpatient Blood Draw on the 3rd floor near the main entrance.
                               <br />Please follow the instructions on the enclosed form.
                               <%elseif objRS2("Study")="CXR" then %>
                                    <%if Request.Form("txtatHMC"&objRS2("StudyID"))=1 then %>
                                    <br /> Check-in at Radiology/Imaging Services at Harborview on the 1st floor, 325 9th Ave. (206)744-3105.
                                    <%elseif Request.Form("txtatESC"&objRS2("StudyID"))=1 then %>
                                   <br /> Check-in at Radiology/Imaging Services at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000.
                                   <%else %>
                                    <br /> Check-in at Radiology on the 2nd floor near the Pacific Elevators (206)598-6200.
                                    <%end if %>
                               <br />This test may be conducted at any time on the day of your appointments.
                                <%elseif objRS2("Study")="ABO" then %>
                               <br /> Check-in at Outpatient Blood Draw on the 3rd floor near the main entrance.
                               <br />This test may be conducted at any time on the day of your appointments.
                               <%else %>
                               <br /> <textarea rows=4 cols=70 style="border: 0"></textarea>
                              <%end if %>
                              </ul>
                             <%PreviousDate = FormatDateTime(objRS2("UWAppointDateTime"),1)
                        
                        elseif Len(Request.Form("Action"))>0 and (objRS2("Study")="Mammogram" or objRS2("Study")="Pap Smear" or objRS2("Study")="Dental" or objRS2("Study")="Colonoscopy") then%>
                            <ul><b><%=Request.Form("txtAppoint"&objRS2("StudyID")) %></b>
                                <%if objRS2("Study")="Mammogram" or objRS2("Study")="Pap Smear" then %>
                               <br />The appointment is yours to schedule at your convenience.  You may call the Seattle Cancer Care Alliance (SCCA) to schedule an appointment Toll-Free: (800) 804-8824 Phone: (206) 288-SCCA (7222).
                               <br />Please have the clinic where the test is performed fax the results to <%=objRS("EmployFName")&" "& objRS("EmployLName")&", "&objRS("Prefixe")%> at (206)598-2201.
                               <%elseif objRS2("Study")="Dental" or objRS2("Study")="Colonoscopy" then %>
                               <br />The appointment is yours to schedule at your convenience.
                               <br />Please have the clinic where the test is performed fax the results to <%=objRS("EmployFName")&" "& objRS("EmployLName")&", "&objRS("Prefixe")%> at (206)598-2201.
                                <%end if %>
                            </ul>
                        <%elseif Len(Request.Form("Action"))=0 then %>
                             <ul>Date: <input type=text onBlur="validate_date(this,'Study Date')" name="txtDate<%=objRS2("StudyID")%>" size=8 > Time:<input type=text name="txtTime<%=objRS2("StudyID")%>" size=5 ><input type=text name="txtAppoint<%=objRS2("StudyID")%>" size=60 value="<%=objRS2("Study")&" "&objRS2("Other") %>" >  at HMC<input type=checkbox name="txtatHMC<%=objRS2("StudyID")%>" value=1> at ESC<input type=checkbox name="txtatESC<%=objRS2("StudyID")%>" value=1></ul>
                        <%end if %>
						
						
						<%
						objRS2.MoveNext
						Loop
						 
						objRS2.Close
					    Set objRS2 = Nothing%>
					     <%If Len(Request.Form("Action"))=0 Then%>
						<input type=submit name=btnSubmit value="Print Preview">
						<%end if %>
						</form>
						
						</b><p>
					
						<br />We look forward to assisting you through your transplant process. Please do not hesitate to contact me with any questions or concerns at <%=objRS3("Phone")%>.
						<br>
						<br>Sincerely,
						<br>
						<br>
											
						<br>
						<br><%=objRS3("EmployFName")&" "& objRS3("EmployLName")&", "&objRS3("Prefixe")%>
						<br><%=objRS3("Title")%>
						<br>Kidney & Pancreas Transplant
						<br>University of Washington Medical Center
						
						

						
					
				<%End IF
				

				'Close and dereference database objects
                    objRS3.Close
					Set objRS3 = Nothing

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
