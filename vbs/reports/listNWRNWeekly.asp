<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
		<p>


					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim objParm3
					Dim ObjRS2
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim adDate
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adDate = 7
					adText = 200
					adParamInput = 1
					
							
Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objParm3 = Server.CreateObject("ADODB.Parameter")
		Set objRS1 = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListNWRN"
		objCmd.CommandType = adCmdStoredProc


		objParm2.Name = "Start"
		objParm2.Type = adText
		objParm2.Size = 50
		objParm2.Direction = adParamInput
		objParm2.Value = Request.Form("txtStart")
		objCmd.Parameters.Append objParm2

		objParm3.Name = "End"
		objParm3.Type = adText
		objParm3.Size = 50
		objParm3.Direction = adParamInput
		objParm3.Value = Request.Form("txtEnd")
		objCmd.Parameters.Append objParm3

		Set objRS1 = objCmd.Execute
		
					

Do while not objRS1.EOF


%>
		<p><font size=+1><b>Request to Admit a Patient into a Transplant Center</b></font>
		<br /><b>Purpose:</b> This form is to request assistance admitting a patient to your Transplant Center in CROWNWeb.
		<br />
		<br /><b>Do NOT EMAIL THIS FORM. Emails will be reported to CMS as Security Violations.</b>
		<br />Fax this completed form to the Data Department 206-923-0716. <b><u>Incomplete or handwritten forms will not be processed.</u></b> 
		Every field is <b>required</b>. Please allow five business days for processing.</center>
<table border=1 cellpadding="1" cellspacing="0" width="100%">
<tr bgcolor=black>
    <td colspan=2 align="center" ><b><font color=white>FACILITY INFORMATION</font></td>
</tr>
<tr >
    <td width="25%" bgcolor="#eeeeee"><b>CCN and Facility Name</td>
    <td>University of Washington Medical Center</td>
</tr>
<tr >
    <td bgcolor="#eeeeee"><b>Name of person completing form</td>
    <td>Caitlin Gard</td>
</tr>
<tr >
    <td bgcolor="#eeeeee"><b>Phone/email of person completing form</td>
    <td>206-598-6643 / clgard@uw.edu</td>
</tr>
</table>
<%Set objRS = Server.CreateObject("ADODB.Recordset")
objRS.Open "Select MedicareNum From Insurance Where PatientID="&objRS1("PatientID")&"  and Len(MedicareNum)>0 and MedicareNum<>'none' " , oConn, 1, 3 %>

<table border=1 cellpadding="1" cellspacing="0" width="100%">
<tr bgcolor=black>
    <td colspan=4 align="center" ><b><font color=white>PATIENT INFORMATION</font></td>
</tr>
<tr>
    <td width="25%" bgcolor="#eeeeee"><b>Social Security Number:</b></td>
    <td width="28%"><%=objRS1("SSN")%>&emsp;&emsp;&emsp;&emsp;<input type=checkbox onclick="return false" <%if Len(objRS1("SSN")) = 0 then Response.Write "CHECKED"%> />N/A</td>
    <td width="15%" bgcolor="#eeeeee"><b>Medicare Claim Number/MBI:</b></td>
    <td width="32%"><%if not objRS.EOF then response.write objRS("MedicareNum")%>&emsp;&emsp;&emsp;&emsp;<input type=checkbox onclick="return false" <%if objRS.EOF  then Response.Write "CHECKED"%> />N/A</td>
</tr>
<tr >
    <td bgcolor="#eeeeee"><b>First Name</b></td>
    <td><%=objRS1("FirstName")&" "&objRS1("MiddleName")%></td>
    <td bgcolor="#eeeeee"><b>Last Name</b></td>
    <td><%=objRS1("LastName")%></td>
    
</tr>
<tr >
    <td bgcolor="#eeeeee"><b>Date of Birth</b></td>
    <td><%=objRS1("DOB")%></td>
    <td bgcolor="#eeeeee"><b>Gender</b></td>
    <td><%=objRS1("Gender")%></td>
</tr>
<tr >
    <td bgcolor="#eeeeee"><b>Transplant Date</b></td>
    <td ><%=objRS1("TxDate")%></td>
    <td bgcolor="#eeeeee"><b>Transplant Status</b></td>
    <td ><input type=checkbox onclick="return false" checked />Functioning   <input type=checkbox onclick="return false"  />Non-Functioning</td>
    
</tr>
<%objRS.Close
Set objRS= Nothing 

Set objRS = Server.CreateObject("ADODB.Recordset")
objRS.Open "Select * From Transplants Where PatientID="&objRS1("PatientID")&"  and TxDate<'"&objRS1("TxDate")&"' and Len(KidneyType)>0 " , oConn, 1, 3

Set objRS2 = Server.CreateObject("ADODB.Recordset")
objRS2.Open "Select * From PreviousTX Where PatientID="&objRS1("PatientID")&" and Organ='Kidney' " , oConn, 1, 3
		%>
 <tr >
    <td bgcolor="#eeeeee"><b>Prior Chronic Outpatient Dialysis or Kidney Transplant?</td> 
    <td colspan=3><input type=checkbox onclick="return false" <%if (not objRS.EOF) or (not objRS2.EOF) or objRS1("DialysisType") = "Hemodialysis" or objRS1("DialysisType") ="Peritoneal Dialysis" or objRS1("DialysisType") ="Unknown Type was performed" then Response.Write "CHECKED"%> />Yes&emsp;&emsp;&emsp;&emsp; <input type=checkbox onclick="return false" <%if (objRS.EOF and objRS2.EOF) and (objRS1("DialysisType")="No Dialysis" or objRS1("DialysisType")="")  then Response.Write "CHECKED"%> />No</td>
    
</tr> 
<tr >
    <td bgcolor="#eeeeee"><b>Primary Type of <br>Transplant</b></td>
    <td colspan=3><input type=checkbox onclick="return false" <%if objRS1("KidneyType")="Living Related" or objRS1("KidneyType")="Right Living Related"  or objRS1("KidneyType")="Left Living Related"  then Response.Write "CHECKED"%> />Living Related &emsp;&emsp;<input type=checkbox onclick="return false" <%if objRS1("KidneyType")="Living Unrelated" or objRS1("KidneyType")="Right Living Unrelated"  or objRS1("KidneyType")="Left Living Unrelated"  then Response.Write "CHECKED"%> />Living Un-Related &emsp;&emsp;<input type=checkbox onclick="return false" <%if InStr(objRS1("KidneyType"),"Cadaveric")  then Response.Write "CHECKED"%> />Deceased</td>
       
</tr>
<tr >
    <td bgcolor="#eeeeee"><b>Attending Practitioner</b></td>
    <td colspan=3><%=objRS1("FullName")%></td>
       
</tr>
</table>


<%objRS.Close
Set objRS= Nothing 

objRS2.Close
Set objRS2= Nothing%>

<table border=1 cellpadding="1" cellspacing="0" width="100%">
<tr bgcolor=black>
    <td colspan=3 align="center" ><b><font color=white>RACE & ETHNICITY </b><br>(Complete this section only if patient has never been treated as ESRD at another facility)</font></td>
</tr>

<tr ><td bgcolor="#eeeeee"><b>Patient's Self-Reporting of Race & Ethnicity?</b></td>
    <td colspan=2> <input type=checkbox  onclick="return false" checked>Yes  &emsp;&emsp;  <input type=checkbox onclick="return false"  />No</td>
         
</tr>
<tr >
    <td width="25%" bgcolor="#eeeeee"><b>Ethnicity</b><br /><i>(select one)</i></td>
    <td width="43%"><b><input type=checkbox onclick="return false" <%if objRS1("Ethnicity")="Hispanic" or objRS1("Ethnicity")="Hispanic/Latino" or objRS1("Ethnicity")="Mexican" or objRS1("Ethnicity")="Puerto Rican (Mainland)" or objRS1("Ethnicity")="Puerto Rican (Island)"  then Response.Write "CHECKED"%> />Hispanic/Latino*<br />*Country /Area of Origin (Required)<br /><u><%if Len(objRS1("HomeCountry"))>0 then response.write objRS1("HomeCountry") else if objRS1("Ethnicity")="Mexican" or objRS1("Ethnicity")="Puerto Rican (Mainland)" or objRS1("Ethnicity")="Puerto Rican (Island)" then response.write objRS1("Ethnicity")%></u>___</td>   
    <td width="32%"><input type=checkbox onclick="return false" <%if objRS1("Ethnicity")="Hispanic" or objRS1("Ethnicity")="Hispanic/Latino" or objRS1("Ethnicity")="Mexican" or objRS1("Ethnicity")="Puerto Rican (Mainland)" or objRS1("Ethnicity")="Puerto Rican (Island)"   then response.write "" else Response.Write "CHECKED"%> />Non-Hispanic/Latino</td>
        
</tr>
<tr >
    <td bgcolor="#eeeeee"><b>Race</b><br /><i>(select ALL that apply)</i></td>
    <td  colspan=2><input type=checkbox onclick="return false" <%if InStr(objRS1("Race"),"White")>0 or InStr(objRS1("Ethnicity"),"White")>0 or InStr(objRS1("Ethnicity"),"Hispanic")>0 or InStr(objRS1("Ethnicity"),"Mexican")>0 or objRS1("Ethnicity")="Puerto Rican (Mainland)" or objRS1("Ethnicity")="Puerto Rican (Island)"  then Response.Write "CHECKED"%> />White    
    &emsp;&emsp;<input type=checkbox onclick="return false" <%if InStr(objRS1("Race"),"Black or African American")>0 or objRS1("Ethnicity")="African American"  then Response.Write "CHECKED"%> />Black or African American  
    &emsp;&emsp;<input type=checkbox onclick="return false" <%if InStr(objRS1("Race"),"Asian")>0 or  objRS1("Ethnicity")="Filipino" or objRS1("Ethnicity")="Japanese" or objRS1("Ethnicity")="Chinese" or objRS1("Ethnicity")="Asian Indian/Indian Sub-Continent" or objRS1("Ethnicity")="Vietnamese" or objRS1("Ethnicity")="Korean"  then Response.Write "CHECKED"%> />Asian   
    <br><input type=checkbox onclick="return false" <%if objRS1("Race")="Native Hawaiian or other Pacific Islander"  then Response.Write "CHECKED"%> />Native Hawaiian or Pacific Islander*<br />*Country of Origin (Required)<br /><u> <%if Len(objRS1("HomeCountry"))>0 then response.write objRS1("HomeCountry")%></u>___ 
    <br><input type=checkbox onclick="return false" <%if objRS1("Race")="Alaska Native" or InStr(objRS1("Race"),"American Indian or Alaska Native")>0 or objRS1("Race")="American Indian/Alaska Native" then Response.Write "CHECKED"%> />American Indian/Alaskan Native**<br />**Name of Enrolled/Principal Tribe (Required)<br />___</td>
    
</tr>
</table>
<table border=1 cellpadding="1" cellspacing="0" width="100%">
<tr bgcolor=black>
    <td colspan=2 align="center" ><b><font color=white>PATIENT CONTACT INFORMATION</font></td>
</tr>
<tr >
    <td colspan=2><input type=checkbox  onclick="return false" >Do Not Contact Patient &emsp;&emsp;&emsp;&emsp;<input type=checkbox  onclick="return false" checked>Physical Address Same as Mailing</td>
         
</tr>
<tr>
    <td width="53%">Mailing Address&emsp;&emsp;<%=objRS1("Address")%></td>
    <td width="47%">Physical Address</td>
    
</tr>
<tr>
    <td>ZIP Code, City, State&emsp;&emsp;<%=objRS1("Zip")&", "&objRS1("City")&", "&objRS1("State")%></td>
    <td>ZIP Code, City, State</td>
    
</tr>
</table>
<table border=1 cellpadding="1" cellspacing="0" width="100%">
<tr bgcolor=black>
    <td colspan=3 align="center" ><b><font color=white>MISC PATIENT INFO</td>
</tr>
<tr ><td width="20%" bgcolor="#eeeeee"><b>Citizenship</b></td>
    <td width="37%"><input type=checkbox onclick="return false" <%if Len(objRS1("Citizenship"))=0  or IsNull(objRS1("Citizenship")) or objRS1("Citizenship")="U.S. Citizen"  then Response.Write "CHECKED"%> />U.S. Citizen
        <br /><input type=checkbox onclick="return false" <%if objRS1("Citizenship")="Non-U.S. Citizen/U.S. Resident" or objRS1("Citizenship")="Resident Alien"  then Response.Write "CHECKED"%> />U.S. Resident</td>
    <td width="43%"><input type=checkbox onclick="return false" <%if objRS1("Citizenship")="Non-U.S. Citizen/Non-U.S. Resident" or objRS1("Citizenship")="Non-U.S. Citizen/U.S. Resident"  or objRS1("Citizenship")="Non-Resident Alien"  then Response.Write "CHECKED"%> />Non-U.S. Citizen
        <br /><input type=checkbox  onclick="return false" <%if objRS1("Citizenship")="Non-U.S. Citizen/Non-U.S. Resident" or objRS1("Citizenship")="Non-Resident Alien"  then Response.Write "CHECKED"%> />Foreign National U.S. Resident</td>
       
</tr>

<%Set objRS = Server.CreateObject("ADODB.Recordset")
objRS.Open "Select * From Insurance Where PatientID="&objRS1("PatientID")&"  and Inactive=0 and (GroupName like '%Medicare%' or Type like '%Medicare%' or PlanName like '%Medicare%') " , oConn, 1, 3 %>

<tr ><td bgcolor="#eeeeee"><b>Medicare Enrollment Status</b></td>
    <td ><input type=checkbox  onclick="return false" <%if not objRS.EOF then Response.Write "CHECKED" %> >Enrolled in Medicare Coverage 
        <br><input type=checkbox  onclick="return false" >Medicare Application Pending</td>
    <td><input type=checkbox  onclick="return false" <%if objRS.EOF then Response.Write "CHECKED" %> >No Medicare Coverage</td>
         
</tr>
<tr ><td bgcolor="#eeeeee"><b>Employment </b><br /><i>(select one)</i></td>
    <td colspan="2">
    <input type=checkbox onclick="return false" <%if  objRS1("EmploymentStatus")="Not Working due to Insurance Conflict" or objRS1("EmploymentStatus")="Not Working Patient Choice - Other" or objRS1("EmploymentStatus")="Inability to Find Work" or objRS1("EmploymentStatus")="Demands of Treatment" or objRS1("EmploymentStatus")="Not Working Demands of Treatment" or objRS1("EmploymentStatus")="Patient Choice - Other" then Response.Write "CHECKED"%> />Unemployed
    &emsp;&emsp;&emsp;<input type=checkbox  onclick="return false" <%if  objRS1("EmploymentStatus")="Disability"  then Response.Write "CHECKED"%>>Retired (Disability)
    &emsp;<input type=checkbox  onclick="return false" <%if  objRS1("EmploymentStatus")="Patient Choice - Retired" then Response.Write "CHECKED"%>>Retired (Age/Preference)
    &emsp;<input type=checkbox  onclick="return false" <%if  objRS1("EmploymentStatus")="Patient Choice - Student Full Time/Part Time"  then Response.Write "CHECKED"%>>Student
    <br>
    <input type=checkbox onclick="return false" <%if  objRS1("EmploymentStatus")="Working Full Time" or objRS1("EmploymentStatus")="Working, Part Time vs. Full Time Unknown" then Response.Write "CHECKED"%> />Employed Full Time
    <input type=checkbox onclick="return false" <%if  objRS1("EmploymentStatus")="Working Part Time due to Patient Choice"  or objRS1("EmploymentStatus")="Working Part Time due to Demands of Treatment" or objRS1("EmploymentStatus")="Working Part Time due to Disability" or objRS1("EmploymentStatus")="Working Part Time due to Insurance Conflict" or objRS1("EmploymentStatus")="Working Part Time due to Inability to Find Full Time Work" or objRS1("EmploymentStatus")="Working Part Time Reason Unknown" then Response.Write "CHECKED"%> />Employed Part Time
    <input type=checkbox  onclick="return false">Medical Leave of Absence
    <input type=checkbox  onclick="return false" <%if  objRS1("EmploymentStatus")="Patient Choice - Homemaker"  or objRS1("EmploymentStatus")="Not Working Patient Choice - Homemaker"  then Response.Write "CHECKED"%>>Homemaker
     </td>
         
</tr>

</table>


<%objRS.Close
Set objRS= Nothing %>
<br>
<br><p style="page-break-before: always">		
<%

objRS1.MoveNext
Loop%>

<%'Close and dereference database objects

objRS1.Close
Set objRS1 = Nothing

					Set objCmd = Nothing
					Set objParm2 = Nothing
					Set objParm3 = Nothing
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
