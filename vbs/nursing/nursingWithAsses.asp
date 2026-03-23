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
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim objRSNurse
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

' *******************************************************************************************************
' * Step1: Display the Test Scheduling data of a selected patient from scroll bar
' *******************************************************************************************************
			

			If Request.Form("Action") = "UpdateAssessment" Then

					'Set required variables
					adCmdText = 1

					
					If Len(Request.Form("txtNewAssessmtDate"))>0 Then

						'Start building the SQL string
						strInsert = "Insert into NursingAssessmt (PatientID, AssessmtDate"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(Request.Form("txtNewAssessmtDate"))&"' "

						strInsert = strInsert & ", AssessmtType"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewAssessmtType"))&"' "
					
						strInsert = strInsert & ", UNOSReportingTime"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewUNOSReportingTime"))&"' "
										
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
						'Close and dereference database objects
						Set objCmd = Nothing
					End If

				
				End If

				If Request.Form("Action") = "UpdateEducation" Then

					'Set required variables
					adCmdText = 1

					
					If Len(Request.Form("txtNewEducationDate"))>0 Then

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
						
						Dim maxnum
						'Get autonumber field value of record just inserted
						strSQL="SELECT Max(EduID) AS maxnum FROM NursingEducation"
						Set objRS1 = oConn.Execute(strSQL)
						maxnum = objRS1("maxnum").Value
						objRS1.Close
						Set objRS1 = Nothing
						
						
						'Close and dereference database objects
						Set objCmd = Nothing
						
						
						If Request.Form("txtNewProgram")="Kidney/Pancreas" then
						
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
						
					End If

				
				End If
					%>
					<hr color="#191995">

					<%Set objCmd4 = Server.CreateObject("ADODB.command")
					Set objParm4 = Server.CreateObject("ADODB.Parameter")
					Set objRS4 = Server.CreateObject("ADODB.recordset")

					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = "qNursingAssessments"
					objCmd4.CommandType = adCmdStoredProc

					objParm4.Name = "IDPatient"
					objParm4.Type = adInteger
					objParm4.Direction = adParamInput
					objParm4.Value = Request.QueryString("ID")

					objCmd4.Parameters.Append objParm4

					Set objRS4 = objCmd4.Execute
					%>
					<font face="Arial Black">List of Nursing Assessments</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr>
								<td bgcolor="#dbdbdb"  align="center">Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb"  align="center">Type</td>
								<td bgcolor="#dbdbdb"  align="center">UNOS Reporting Time</td>
								<td bgcolor="#dbdbdb" align="center">Program </td>
								<td bgcolor="#dbdbdb" align="center">Nurse Coordinator</td>
								<td bgcolor="#dbdbdb" align="center"></td>
							</tr>
					<%If FullAccess then%>		
							<tr><form  onsubmit="return formvalidation(this)" action="nursing.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
							<input type="hidden" name="Action" value="UpdateAssessment" >
								
								<td align="center"><input type=text name="txtNewAssessmtDate" onBlur="validate_date(this,'Due Date')" maxlength=10 size=10 ></td>
								<td align="center"><Select name="txtNewAssessmtType">
											<Option >
											<Option >Phone call
											<Option >Clinic visit
											</Select></td>
								<td align="center"><Select name="txtNewUNOSReportingTime" >
											<Option >
											<Option >1 month
											<Option >3 months
											<Option >6 months
											<Option >1 year
											<Option >2 years
											<Option >3 years
											<Option >4 years
											<Option >5 years
											<Option >6 years
											<Option >7 years
											<Option >8 years
											<Option >9 years
											<Option >10 years
											</Select></td>
								<TD align="center"><Select name=txtNewProgram >
											<Option value="">
											<Option value="Liver">Liver
											<Option value="Kidney/Pancreas">Kidney/Pancreas
											</Select></TD>
								<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where Job='Nurse' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td ><select name=cboNurseID >
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option value="<%=objRSNurse("EmployeeID")%>" >
							<%=objRSNurse("EmployFName")&" "& objRSNurse("EmployLName")%></option>
							<%
							objRSNurse.MoveNext
							Loop

							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing

							%>
							</select></td>
							<td align="center"><input type=submit name=btnSubmit value="Save"></td>
								</form>			
							</tr>
						<%End If%>	
							<%Do While not objRS4.EOF%>
							<tr>
							
							<TD align="center"><a href="NursingAssessmt.asp?AssessID=<%=objRS4("AssessmtID")%>&ID=<%=objRS4("PatientID")%>"><%=objRS4("AssessmtDate")%></a></TD>
							<td align="center"><%=objRS4("AssessmtType")%></td>
							<td align="center"><%=objRS4("UNOSReportingTime")%></td>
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
						
					
					<hr color="#191995">

					<%Set objCmd4 = Server.CreateObject("ADODB.command")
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
					<font face="Arial Black">List of Nursing Educations</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%" >
							<tr>
								<td bgcolor="#dbdbdb"  align="center">Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb"  align="center">Type</td>
								<td bgcolor="#dbdbdb" align="center">Program </td>
								<td bgcolor="#dbdbdb" align="center">Nurse Coordinator</td>
								<td bgcolor="#dbdbdb" align="center"></td>
							</tr>
					<%If FullAccess then%>		
							<tr><form  onsubmit="return formvalidation(this)" action="nursing.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form3">
							<input type="hidden" name="Action" value="UpdateEducation" >
								
								<td align="center"><input type=text name="txtNewEducationDate" onBlur="validate_date(this,'Due Date')" maxlength=10 size=10 ></td>
								<td align="center"><Select name="txtNewEducationType" >
											<Option >
											<Option >Pre-tx Workup Education
											<Option >Pre-tx Class
											<Option >Hosp Discharge Teaching
											<Option >Post-tx Checkout Education
											</Select></td>
								
								<TD align="center"><Select name=txtNewProgram >
											<Option value="">
											<Option value="Liver">Liver
											<Option value="Kidney/Pancreas">Kidney/Pancreas
											</Select></TD>
								<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where Job='Nurse' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td ><select name=cboNurseID >
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option value="<%=objRSNurse("EmployeeID")%>" >
							<%=objRSNurse("EmployFName")&" "& objRSNurse("EmployLName")%></option>
							<%
							objRSNurse.MoveNext
							Loop

							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing

							%>
							</select></td>
							<td align="center"><input type=submit name=btnSubmit value="Save" ></td>
								</form>			
							</tr>
						<%End If%>	
							<%Do While not objRS4.EOF%>
							<tr>
							<%If objRS4("Program")="Liver" then%>
							<TD align="center"><a href="NursingLEducation.asp?EduID=<%=objRS4("EduID")%>&ID=<%=objRS4("PatientID")%>"><%=objRS4("EducationDate")%></a></TD>
							<%else%>
							<TD align="center"><a href="NursingKPEducation.asp?EduID=<%=objRS4("EduID")%>&ID=<%=objRS4("PatientID")%>"><%=objRS4("EducationDate")%></a></TD>
							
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
					
					

				<%	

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

