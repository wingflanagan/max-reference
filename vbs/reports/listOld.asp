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
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objCmd
					Dim objParm2
					Dim ObjRS2
					Dim objRSNurse
					Dim objParm
					Dim ObjRS
					Dim Counter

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

					Set objRS2 = objCmd2.Execute%>

				<tr>
				
				<td valign="top" width="597">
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

		<table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr><form target="report"  action="listKTx.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Kidney Transplant List</font></td>
							<td colspan="2" align="center">From year:<Select name=txtFromYear>
											<Option>
											<Option>1989
											<Option>1990
											<Option>1991
											<Option>1992
											<Option>1993
											<Option>1994
											<Option>1995
											<Option>1996
											<Option>1997
											<Option>1998
											<Option>1999
											<Option>2000
											<Option>2001
											<Option>2002
											<Option>2003
											<Option>2004
											<Option>2005
											<Option>2006
											</select></td>

							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listKPTx.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Pancreas Transplant List</font></td>
							<td colspan="2" align="center">From year:<Select name=txtFromYear>
											<Option>
											<Option>1989
											<Option>1990
											<Option>1991
											<Option>1992
											<Option>1993
											<Option>1994
											<Option>1995
											<Option>1996
											<Option>1997
											<Option>1998
											<Option>1999
											<Option>2000
											<Option>2001
											<Option>2002
											<Option>2003
											<Option>2004
											<Option>2005
											<Option>2006
											</select></td>

							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listLTx.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Liver Transplant List</font></td>
							<td colspan="2" align="center">From year:<Select name=txtFromYear>
											<Option>
											<Option>1990
											<Option>1991
											<Option>1992
											<Option>1993
											<Option>1994
											<Option>1995
											<Option>1996
											<Option>1997
											<Option>1998
											<Option>1999
											<Option>2000
											<Option>2001
											<Option>2002
											<Option>2003
											<Option>2004
											<Option>2005
											<Option>2006
											</select></td>

							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listKWait.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Kidney Waiting List</font></td>
							<td colspan="2" ></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listKPWait.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Pancreas Waiting List</font></td>
							<td colspan="2" ></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listLWait.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Liver Waiting List</font></td>
							<td colspan="2" align="center"></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listBriefLWait.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Brief Liver Waiting List</font></td>
							<td colspan="2" align="center"></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>

						<tr><form target="report" action="listCurrentPtNC.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">All Current Patients List per NC</font></td>
							<td colspan="2" align="center">Type:<Select name=txtType>
											<Option>
											<Option>Tx Patient
											<Option>Outside Tx
											<Option>Other
											</Select>

								<br>
						<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where Job='Nurse' Order by EmployFName, EmployLName", Oconn, 1, 3
								%>
							NC:<select name=txtNC>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option ><%=Left(objRSNurse("EmployFName"),1)&""&objRSNurse("EmployMInitial")&""&Left(objRSNurse("EmployLName"),1)%></option>
							<%
							objRSNurse.MoveNext
							Loop

							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing

							%>
							</select>
							Sort by:<Select name=txtSort>
											<Option>
											<Option value="PatientName">Patient
											<Option value="PatientStatus">Status
											</Select></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listCurrentPt.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">All Current Patients List no NC</font></td>
							<td colspan="2" align="center">Type:<Select name=txtType>
											<Option>
											<Option>Tx Patient
											<Option>Outside Tx
											<Option>Other
											</Select>

								<br>

							Sort by:<Select name=txtSort>
											<Option>
											<Option value="PatientName">Patient
											<Option value="PatientStatus">Status
											</Select></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>

						<tr><form target="report" action="listDonors.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Donors List</font></td>
							<td colspan="2" align="center">
										Status:<Select name=txtStatus>
											<Option>
											<Option>In Workup
											<Option>Donated
											<Option>Inactive
											<Option>Died
											</Select>
								</td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listDonorExchange.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Donor Exchange List</font></td>
							<td colspan="2" align="center"></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listLDonorExtended.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Patients agreed to Extended Liver Donor Criteria List</font></td>
							<td colspan="2" align="center">Sort by:<Select name=txtSort>
											<Option>
											<Option value="MELD">ABO/MELD
											<Option value="Alpha">ABO/Patient
											</Select></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listLDonorHCVpos.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Patients agreed to HCV Ab Liver Donor Criteria List</font></td>
							<td colspan="2" align="center">Sort by:<Select name=txtSort>
											<Option>
											<Option value="MELD">ABO/MELD
											<Option value="Alpha">ABO/Patient
											</Select></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listLDonorHBVpos.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Patients agreed to HBV CAb Liver Donor Criteria List</font></td>
							<td colspan="2" align="center">Sort by:<Select name=txtSort>
											<Option>
											<Option value="MELD">ABO/MELD
											<Option value="Alpha">ABO/Patient
											</Select></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listQuarterly.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Quarterly List</font></td>
							<td colspan="2" align="center">For Referring MD:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select LName, FName, PhysicianID from Physicians ORDER BY LName, FName", Oconn, 1, 3
								%>
							<select name=cboProviderID>
							<option></option>
							<%
							'Loop through the recordset adding each physician to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("PhysicianID")%>" >
							<%=objRS4("LName")%>, <%=objRS4("FName")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>


						<tr><form target="report" action="listMonth.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td ><font face="Arial Black">Monthly Anniversary List</font></td>
							<td  align="right" >
							<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where Job='Nurse' Order by EmployFName, EmployLName", Oconn, 1, 3
								%>
							NC:<select name=txtNC>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option ><%=Left(objRSNurse("EmployFName"),1)&""&objRSNurse("EmployMInitial")&""&Left(objRSNurse("EmployLName"),1)%></option>
							<%
							objRSNurse.MoveNext
							Loop

							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing

							%>
							</select></td>
							<td  align="center">For month:<Select name=txtMonth>
											<Option>
											<Option >January
											<Option >February
											<Option >March
											<Option >April
											<Option >May
											<Option >June
											<Option >July
											<Option>August
											<Option>September
											<Option >October
											<Option >November
											<Option >December
											</select></td>

							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listLabels.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td ><font face="Arial Black">Monthly Anniversary Labels</font></td>
							<td  align="right" >

							Organ:<select name=txtOrgan>
											<Option>
											<Option>Liver
											<Option>Kidney
											<Option>Pancreas
											<Option value=Kidney&Pancreas>K&P
											<Option>Islet
											<Option>Kidney&Islet
							</select></td>
							<td  align="center">For month:<Select name=txtMonth>
											<Option>
											<Option >January
											<Option >February
											<Option >March
											<Option >April
											<Option >May
											<Option >June
											<Option >July
											<Option>August
											<Option>September
											<Option >October
											<Option >November
											<Option >December
											</select></td>

							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listReminders.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Reminders List</font></td>
							<td colspan="2">
						<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Order by EmployFName, EmployLName", Oconn, 1, 3
								%>
							For:<select name=cboNurse>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option><%=objRSNurse("EmployFName")&" "&objRSNurse("EmployLName")%></option>
							<%
							objRSNurse.MoveNext
							Loop

							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing

							%>
							</select>
							Sort by:<Select name=txtSort>
											<Option>
											<Option value="PatientName">Patient
											<Option value="ReminderDate">Date
											</Select></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listPSBC.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">Recipients PSBC Account #</font></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="../InPatient/previewList.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">Current Inpatients</font></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listAdmit.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td ><font face="Arial Black">Admitted Patients</font></td>
							<td  align="center" colspan="2">between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listDischarge.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td ><font face="Arial Black">Discharged Patients</font></td>
							<td  align="center" colspan="2">between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listHBLiver.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">Recipients Eligible for HepB Donor</font></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listHBcAb.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">Recipients with HepB CAb Positive</font></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listHCRNALiver.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="2"><font face="Arial Black">Liver Recipients with HepC RNA Positive</font></td>
							<td>Sort by:<Select name=txtSort>
											<Option>
											<Option value="MELD">ABO/MELD
											<Option value="Alpha">ABO/Patient
											</Select></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>

						<tr><form target="report" action="listHCRNA.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">Recipients with HepC RNA Positive</font></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>

						<tr><form target="report" action="listInsuranceCheck.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">Patients to Check Insurance</font></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listInsuranceTerminatedVisit.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">Patients with expired visit auth.</font></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listInsuranceTerminatedTx.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">Patients with expired tx auth.</font></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>

						<tr><form target="report" action="listBilling.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td ><font face="Arial Black">Weekly Billing Office</font></td>
							<td  align="center" colspan="2">clinic between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listNWRN.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td ><font face="Arial Black">NWRN Transplant Survey</font></td>
							<td colspan="2" align="center">
											between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>

							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>

						<tr><form target="report" action="listMM.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td ><font face="Arial Black">Weekly M&M Report</font></td>
							<td  align="center" colspan="2">between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listUWP.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td ><font face="Arial Black">Comparative UWP Report</font></td>
							<td  align="center" colspan="2">between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>

						<tr><form target="report" action="listKPEventsOutPatient.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td ><font face="Arial Black">Events Outpatients KP Team</font></td>
							<td  align="center" colspan="2">between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listLEventsOutPatient.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td ><font face="Arial Black">Events Outpatients Liver Team</font></td>
							<td  align="center" colspan="2">between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listKPEventsPre.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td ><font face="Arial Black">Deaths Pre-Tx KP Team</font></td>
							<td  align="center" colspan="2">between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>

						<tr><form target="report" action="listLEventsPre.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td ><font face="Arial Black">Deaths Pre-Tx Liver Team</font></td>
							<td  align="center" colspan="2">between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listKPEvents.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td ><font face="Arial Black">Events Post-Tx KP Team</font></td>
							<td  align="center" colspan="2">between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listLEvents.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td ><font face="Arial Black">Events Post-Tx Liver Team</font></td>
							<td  align="center" colspan="2">between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listCMVProtocol.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td ><font face="Arial Black">CMV D+/R- High Risk of Patients Transplanted</font></td>
							<td  align="center" colspan="2">between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listDialysisCenter.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Dialysis Center</font></td>
							<td colspan="2" align="center">For center:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ShortName from DialysisCenters ORDER BY ShortName", Oconn, 1, 3
								%>
							<select name="cboCenter">
							<option></option>
							<%
							'Loop through the recordset adding each center to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ShortName")%>" >
							<%=objRS4("ShortName")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listSteroidFreeProtocol.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td ><font face="Arial Black">Steroid Free Protocol Patients Transplanted</font></td>
							<td  align="center" colspan="2">between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listNephPtNC.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Transplant Nephrology Patient List</font></td>
							<td colspan="2" align="center">
							<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where Job='Nurse' Order by EmployFName, EmployLName", Oconn, 1, 3
								%>
							NC:<select name=txtNC>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option ><%=Left(objRSNurse("EmployFName"),1)&""&objRSNurse("EmployMInitial")&""&Left(objRSNurse("EmployLName"),1)%></option>
							<%
							objRSNurse.MoveNext
							Loop

							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing

							%>
							</select>
							Sort by:<Select name=txtSort>
											<Option>
											<Option value="PatientName">Patient
											<Option value="PatientStatus">Status
											</Select></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="listJStent.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td ><font face="Arial Black">J-Stent Patients Transplanted</font></td>
							<td colspan="2" align="center">
											between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>

							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>

						<tr><form target="report" action="listUNOSDonor.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td ><font face="Arial Black">Recipients with UNOS Donor ID# Transplanted</font></td>
							<td colspan="2" align="center">
											between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>

							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>

					</table>
		<%
					objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</td>
			</tr>
		</table>
	</body>

</html>

