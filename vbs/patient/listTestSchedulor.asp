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

// End script hiding -->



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
					Dim objRSDelete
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



				%>


					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td><font color="#191995" size=3><b>List of Tests to be Scheduled</b></font></td>
					</tr>
					</table>
					<form action="listTestSchedulor.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
						<b>See Schedulor Tests Needed:	</b>
						<%Set objRSPCC =  Server.CreateObject("ADODB.Recordset")
							objRSPCC.Open "Select * from Employees Where (Job='PCC' or Job='Nurse') and EmployeeID<>365 and Inactive=0 Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<select name="txtSchedulorID" ID="Select9">
							<option></option>
							<option value="1" >LOCALLY</option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSPCC.EOF%>
							<option value="<%=objRSPCC("EmployeeID")%>" >
							<%if objRSPCC("EmployeeID")="79"  then %>
							<%=objRSPCC("EmployLName")&", "& objRSPCC("EmployFName")&" (Daily)"%>
							<%elseif objRSPCC("EmployeeID")="643"  then %>
							<%=objRSPCC("EmployLName")&", "& objRSPCC("EmployFName")&" (L Daily)"%>
							<%else %>
							<%=objRSPCC("EmployLName")&", "& objRSPCC("EmployFName")%>
							<%End if %>
							</option>
							<%
							objRSPCC.MoveNext
							Loop
							'Close and dereference database objects
							objRSPCC.Close
							Set objRSPCC = Nothing

							%>
							<option value="JoannLTFU" >Williams, Joann (LTFU)</option>
							<option value="365" >Romana, Mehakpreet (Daily)</option>
							<option value="IreneLTFU" >Romana, Mehakpreet (LTFU)</option>
							</select>
					<input type=submit name=btnSubmit value="GO">
					</form>
					<form action="listTestSchedulorNotif.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
					<b>See Schedulor Reminders/Letters Needed:	</b>
						<%Set objRSPCC =  Server.CreateObject("ADODB.Recordset")
							objRSPCC.Open "Select * from Employees Where (Job='PCC' or Job='Nurse') and Inactive=0 Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<select name="txtSchedulorID" ID="Select2">
							<option></option>
							<option value="1" >LOCALLY</option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSPCC.EOF%>
							<option value="<%=objRSPCC("EmployeeID")%>" >
							<%=objRSPCC("EmployLName")&", "& objRSPCC("EmployFName")%></option>
							<%
							objRSPCC.MoveNext
							Loop
							'Close and dereference database objects
							objRSPCC.Close
							Set objRSPCC = Nothing

							%>
							
							</select>
					<input type=submit name=btnSubmit value="GO" ID="Submit1">
					</form>
					<br>

						<%

						Set objRS = Server.CreateObject("ADODB.Recordset")

						If Request.Form("Action")="FromTo" then
							'Set the SQL string
							if Len(Request.Form("txtSchedulorID"))>0 then%>
							<input type="hidden" name="txtSchedulorID" value="<%=Request.Form("txtSchedulorID")%>" ID="Hidden2">
								<%If Request.Form("txtSchedulorID")="1" then
								strSQL = "Select * from max_adm.qTestToSchedule where  ScheduledBy="&Request.Form("txtSchedulorID")&" and (LetterSent=0 or  LetterNotNeeded=0 ) and TestDueDate between '"&Request.Form("txtStartDate")&"' and '"&Request.Form("txtEndDate")&"' ORDER BY EmployFName, PatientID, DateScheduled, TestDueDate "
								Elseif Request.Form("txtSchedulorID")="249"  then
								strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy="&Request.Form("txtSchedulorID")&" and TestDueDate between '"&Request.Form("txtStartDate")&"' and '"&Request.Form("txtEndDate")&"' and PatientStatus<>'Back-up' and PatientStatus<>'Denied' and PatientStatus<>'Withdrew' and PatientStatus<>'On-hold' order by Urgency desc, TestDueDate "
								Elseif Request.Form("txtSchedulorID")="JoannLTFU"  then
								strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy='79' and TestDueDate between '"&Request.Form("txtStartDate")&"' and '"&Request.Form("txtEndDate")&"' and TestingSide='LTFU Liver' order by Urgency desc, TestDueDate "
								Elseif Request.Form("txtSchedulorID")="79"  then
								strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy="&Request.Form("txtSchedulorID")&" and TestDueDate between '"&Request.Form("txtStartDate")&"' and '"&Request.Form("txtEndDate")&"' and TestingSide<>'LTFU Liver' order by Urgency desc, TestDueDate "
								Elseif Request.Form("txtSchedulorID")="IreneLTFU"  then
								strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy='365' and TestDueDate between '"&Request.Form("txtStartDate")&"' and '"&Request.Form("txtEndDate")&"' and TestingSide='LTFU KP' order by Urgency desc, TestDueDate "
								Elseif Request.Form("txtSchedulorID")="365"  then
								strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy="&Request.Form("txtSchedulorID")&" and TestDueDate between '"&Request.Form("txtStartDate")&"' and '"&Request.Form("txtEndDate")&"' and TestingSide<>'LTFU KP' order by Urgency desc, TestDueDate "
								
								Elseif Request.Form("txtSchedulorID")="NasserLWU"  then
								strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy='643' and TestDueDate between '"&Request.Form("txtStartDate")&"' and '"&Request.Form("txtEndDate")&"' and PatientStatus='Workup in Progress' order by Urgency desc, TestDueDate "
								Elseif Request.Form("txtSchedulorID")="643"  then
								strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy="&Request.Form("txtSchedulorID")&" and TestDueDate between '"&Request.Form("txtStartDate")&"' and '"&Request.Form("txtEndDate")&"' and PatientStatus<>'Workup in Progress' order by Urgency desc, TestDueDate "
								
								
								Else
								strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy="&Request.Form("txtSchedulorID")&" and TestDueDate between '"&Request.Form("txtStartDate")&"' and '"&Request.Form("txtEndDate")&"' order by Urgency desc, TestDueDate "
								end If
							Else
							    if objRS3("EmployeeID")="249"  then
							    strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy="&objRS3("EmployeeID")&" and (TestDueDate between '"&Request.Form("txtStartDate")&"' and '"&Request.Form("txtEndDate")&"') and PatientStatus<>'Back-up' and PatientStatus<>'On-hold' and PatientStatus<>'Denied' and PatientStatus<>'Withdrew' order by Urgency desc, TestDueDate  "
							    Elseif objRS3("EmployeeID")="79"  then
								strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy="&objRS3("EmployeeID")&" and (TestDueDate between '"&Request.Form("txtStartDate")&"' and '"&Request.Form("txtEndDate")&"') and TestingSide<>'LTFU Liver' order by Urgency desc, TestDueDate "
								Elseif objRS3("EmployeeID")="365"  then
								strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy="&objRS3("EmployeeID")&" and (TestDueDate between '"&Request.Form("txtStartDate")&"' and '"&Request.Form("txtEndDate")&"') and TestingSide<>'LTFU KP' order by Urgency desc, TestDueDate "
								Else
						        strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy="&objRS3("EmployeeID")&" and (TestDueDate between '"&Request.Form("txtStartDate")&"' and '"&Request.Form("txtEndDate")&"') ORDER BY Urgency desc,  TestDueDate "
						        End If
							End If
						
							
						Else

						'Set the SQL string
						if Len(Request.Form("txtSchedulorID"))>0 then%>
						<input type="hidden" name="txtSchedulorID" value="<%=Request.Form("txtSchedulorID")%>">
							<%If Request.Form("txtSchedulorID")="1" then
							strSQL = "Select * from max_adm.qTestToSchedule where  ScheduledBy="&Request.Form("txtSchedulorID")&" and (LetterSent=0 or  LetterNotNeeded=0 ) and (TestDueDate <DateAdd(day,30,'"&Date&"') or TestDueDate is Null) ORDER BY EmployFName, PatientID, DateScheduled,   TestDueDate "
							Elseif Request.Form("txtSchedulorID")="249"  then
							strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy="&Request.Form("txtSchedulorID")&" and (TestDueDate <DateAdd(day,30,'"&Date&"') or TestDueDate is Null) and PatientStatus<>'Back-up' and PatientStatus<>'Denied' and PatientStatus<>'Withdrew' and PatientStatus<>'On-hold' order by Urgency desc,  TestDueDate  "
							Elseif Request.Form("txtSchedulorID")="JoannLTFU"  then
							strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy='79' and  (TestDueDate <DateAdd(day,30,'"&Date&"') or TestDueDate is Null) and TestingSide='LTFU Liver' order by Urgency desc, TestDueDate "
							Elseif Request.Form("txtSchedulorID")="79"  then
							strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy="&Request.Form("txtSchedulorID")&" and (TestDueDate <DateAdd(day,30,'"&Date&"') or TestDueDate is Null) and TestingSide<>'LTFU Liver' order by Urgency desc, TestDueDate "
							Elseif Request.Form("txtSchedulorID")="IreneLTFU"  then
							strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy='365' and  (TestDueDate <DateAdd(day,30,'"&Date&"') or TestDueDate is Null) and TestingSide='LTFU KP' order by Urgency desc, TestDueDate "
							Elseif Request.Form("txtSchedulorID")="365"  then
							strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy="&Request.Form("txtSchedulorID")&" and (TestDueDate <DateAdd(day,30,'"&Date&"') or TestDueDate is Null) and TestingSide<>'LTFU KP' order by Urgency desc, TestDueDate "
							Elseif Request.Form("txtSchedulorID")="243" or Request.Form("txtSchedulorID")="351"  or Request.Form("txtSchedulorID")="329"  or Request.Form("txtSchedulorID")="157"   then
							strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy="&Request.Form("txtSchedulorID")&" and (TestDueDate <DateAdd(day,30,'"&Date&"') or TestDueDate is Null) order by Urgency desc, HCCPatient desc,  TestDueDate  "
							
							Elseif Request.Form("txtSchedulorID")="NasserLWU"  then
								strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy='643' and (TestDueDate <DateAdd(day,30,'"&Date&"') or TestDueDate is Null) and PatientStatus='Workup in Progress' order by Urgency desc, TestDueDate "
								Elseif Request.Form("txtSchedulorID")="643"  then
								strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy="&Request.Form("txtSchedulorID")&" and (TestDueDate <DateAdd(day,30,'"&Date&"') or TestDueDate is Null) and PatientStatus<>'Workup in Progress' order by Urgency desc, TestDueDate "
								
							
							Else
							strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy="&Request.Form("txtSchedulorID")&" and (TestDueDate <DateAdd(day,30,'"&Date&"') or TestDueDate is Null) order by Urgency desc, TestDueDate  "
							end If
						Else
						    if objRS3("EmployeeID")="249"  then
							strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy="&objRS3("EmployeeID")&" and (TestDueDate <DateAdd(day,30,'"&Date&"') or TestDueDate is Null) and PatientStatus<>'Back-up' and PatientStatus<>'Denied' and PatientStatus<>'Withdrew' and PatientStatus<>'On-hold' order by Urgency desc, TestDueDate  "
							Elseif objRS3("EmployeeID")="79"  then
							strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy="&objRS3("EmployeeID")&" and (TestDueDate <DateAdd(day,30,'"&Date&"') or TestDueDate is Null) and TestingSide<>'LTFU Liver' order by Urgency desc, TestDueDate "
							Elseif objRS3("EmployeeID")="365"  then
							strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy="&objRS3("EmployeeID")&" and (TestDueDate <DateAdd(day,30,'"&Date&"') or TestDueDate is Null) and TestingSide<>'LTFU KP' order by Urgency desc, TestDueDate "
							Elseif objRS3("EmployeeID")="243" or Request.Form("txtSchedulorID")="351"  or Request.Form("txtSchedulorID")="329"  or Request.Form("txtSchedulorID")="157"  then
						    strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy="&objRS3("EmployeeID")&" and (TestDueDate <DateAdd(day,30,'"&Date&"') or TestDueDate is Null) ORDER BY  Urgency desc, HCCPatient desc, TestDueDate "
						    Else
						    strSQL = "Select * from max_adm.qTestToSchedule where DateScheduled Is Null and  ScheduledBy="&objRS3("EmployeeID")&" and (TestDueDate <DateAdd(day,30,'"&Date&"') or TestDueDate is Null) ORDER BY Urgency desc, TestDueDate "
						    End If
						End If


						End If

						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>

                        <%if Len(Request.Form("txtSchedulorID"))>0 then%>
                             <%If Request.Form("Action")="FromTo" then%>
						    <i>Tests due between <%=Request.Form("txtStartDate")%> and <%=Request.Form("txtEndDate")%></i>
						    
						    <%Else%>
						     <i>Tests due less than 30 days out</i>
						    <%End If%>
                        
                        <%Else %>

						    <%If Request.Form("Action")="FromTo" then%>
						    <i><%=objRS3("EmployFName")&" "&objRS3("EmployLName")&"'s "%>Tests due between <%=Request.Form("txtStartDate")%> and <%=Request.Form("txtEndDate")%></i>
						    <%Else%>
						     <i><%=objRS3("EmployFName")&" "&objRS3("EmployLName")&"'s "%>Tests due less than 30 days out</i>
						    <%End If%>
						
						<%End If %>
						<Table border=1 >
						<th bgcolor="#dbdbdb" align="center"><font size="-2">To be scheduled by</th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-2">Entered</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-2">Fin Req</th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-2">Patient<font color="Red">*</font></th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-2">Patient Status</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-2">Test Name<font color="Red">*</font></th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-2">Due Date</th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-2">Urgency</th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-2">___________Indication___________</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-2">Comments</th>
						<%Do While not objRS.EOF%>
						<%if objRS("ScheduledBy")="1" then%>
						<TR>
						<td align="center"><font size=-2>LOCALLY</td>
						<TD align="center"><font size=-2><%=objRS("TestingSide") &" "&objRS("Requestor")&" "&objRS("DateEntered")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("FinAuth")%> &nbsp; </TD>
						<TD align="center"><a target=new href=<%=Session("max2Url")%>default.aspx?tab=tests&page=vbs/patient/testSchedule.asp&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS("HospitalNum")%>><%=objRS("LastName")%>, <%=objRS("FirstName")%></a></TD>
						<TD align="center"><font size=-2><%=objRS("PatientStatus")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("TestName")&" "&objRS("Other")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("TestDueDate")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("Urgency")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("Indication")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("Comments")%></TD>

						</TR>
						<%Else
						    If objRS("EmployFName") = "Joann" and (objRS("TestName") = "Transjugular Bx with pressure gradients" or objRS("TestName") = "Liver Bx-Transjugular" or objRS("TestName") = "Abdominal US guided Liver Bx") and Len(objRS("Comments"))>0 then %>
						    <TR>
						<td align="center"><font size=-2 color="green"><%=objRS("EmployFName")%>&nbsp;</td>
						<TD align="center"><font size=-2 color="green"><%=objRS("TestingSide") &" "&objRS("Requestor")&" "&objRS("DateEntered")%> &nbsp; </TD>
						<TD align="center"><font size=-2 color="green"><%=objRS("FinAuth")%> &nbsp; </TD>
						<TD align="center"><a target=new href=<%=Session("max2Url")%>default.aspx?tab=tests&page=vbs/patient/testSchedule.asp&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS("HospitalNum")%>><%=objRS("LastName")%>, <%=objRS("FirstName")%></a></TD>
						<TD align="center"><font size=-2 color="green"><%=objRS("PatientStatus")%><br /><%=objRS("HCCPatient")%> &nbsp; </TD>
						<TD align="center"><font size=-2 color="green"><%=objRS("TestName")&" "&objRS("Other")%> &nbsp;</TD>
						<TD align="center"><font size=-2 color="green"><%=objRS("TestDueDate")%> &nbsp; </TD>
						<TD align="center"><font size=-2 color="green"><%=objRS("Urgency")%> &nbsp; </TD>
						<TD align="center"><font size=-2 color="green"><%=objRS("Indication")%> &nbsp; </TD>
						<TD align="center"><font size=-2 color="green"><%=objRS("Comments")%>&nbsp;</TD>

						</TR>
						    <%else %>
						<TR>
						<td align="center"><font size=-2><%=objRS("EmployFName")%>&nbsp;</td>
						<TD align="center"><font size=-2><%=objRS("TestingSide") &" "&objRS("Requestor")&" "&objRS("DateEntered")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("FinAuth")%> &nbsp; </TD>
						<TD align="center"><a target=new href=<%=Session("max2Url")%>default.aspx?tab=tests&page=vbs/patient/testSchedule.asp&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS("HospitalNum")%>><%=objRS("LastName")%>, <%=objRS("FirstName")%></a></TD>
						<TD align="center"><font size=-2><%=objRS("PatientStatus")%><br /><%=objRS("HCCPatient")%> &nbsp; </TD>
						<%if objRS("ScheduledBy")="243" and objRS("TestName")="Pre-Anesthesia" then%>
						<TD align="center"><font size=-2 color="purple"><%=objRS("TestName")&" "&objRS("Other")%> &nbsp;</TD>
						<%else %>
						<TD align="center"><font size=-2><%=objRS("TestName")&" "&objRS("Other")%> &nbsp;</TD>
						<%end if%>
						<TD align="center"><font size=-2><%=objRS("TestDueDate")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("Urgency")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("Indication")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("Comments")%>&nbsp;</TD>

						</TR>
							<%End If
							End If
							objRS.MoveNext

						Loop%>
						</table>

					<%objRS.Close
					Set objRS = Nothing%>

                
					<form action="listTestSchedulor.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate" ID="Form2">
				Tests Due From <input type="text" name="txtStartDate" size=9 onBlur="validate_date(this,'Start Date')" ID="Text3">
				To <input type="text" name="txtEndDate" size=9 onBlur="validate_date(this,'End Date')"  ID="Text4">
					<input type="hidden" name="Action" value="FromTo" ID="Hidden3">
					<input type="hidden" name="txtSchedulorID" value="<%=Request.Form("txtSchedulorID")%>" ID="Hidden1">
					<input type=submit name=btnSubmit value="Preview" ID="Submit2">
					</form>
				


		<%
		
		objRS3.Close
		Set objRS3 = Nothing
					oConn.Close
					Set oConn = Nothing%>


					</td>
			</tr>
		</table>
	</body>

</html>

