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

					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					%>

				<tr>

				<td valign="top" width="597">
       <table border="0" cellpadding="0" cellspacing="0" width="100%"  >
					<tr>
						<td align = "center"><font color="#191995" size=3><b>Kidney/Pancreas Program</b></font></td>
					</tr>
					</table>
		<table border=0 cellpadding="0" cellspacing="0" width="100%">
                        <tr ><form target="report" action="listBriefKWait.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">1. Brief Kidney Active-Waiting List</font></td>
							<td colspan="2" align="center"></td>
							<td>

							<input type=submit name=btnSubmit value="View" ID="Submit44">

							</td></form>
						</tr>
                        <tr bgcolor="#dbdbdb" ><form target="report" action="listBriefKWaitStatus7.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">2. Brief Kidney Status7-Waiting List</font></td>
							<td colspan="2" align="center"></td>
							<td>

							<input type=submit name=btnSubmit value="View" ID="Submit4">

							</td></form>
						</tr>

						<tr ><form target="report" action="listKWait.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">3. Kidney Waiting List</font></td>
							<td colspan="2" ></td>
							<td>

							<input type=submit name=btnSubmit value="View">

							</td></form>
						</tr>
						<tr bgcolor="#dbdbdb" ><form target="report" action="listKPWait.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">4. Pancreas Waiting List</font></td>
							<td colspan="2" ></td>
							<td>

							<input type=submit name=btnSubmit value="View" ID="Submit47">

							</td></form>
						</tr>

						<tr ><form target="report" action="listMERCKStudy.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">5. Kidney Active-Waiting List and CMV Status</font></td>
							<td colspan="2" align="center"></td>
							<td>

							<input type=submit name=btnSubmit value="View" ID="Submit45">

							</td></form>
						</tr>

						<tr bgcolor="#dbdbdb"><form target="report" action="listKPInternalHold.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">6. Patients on KP Internal Hold</font></td>
							<td colspan="2" align="center"></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit50">
							<%end If%>
							</td></form>
						</tr>
						<tr ><form target="report" action="listKAddWaitlist.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">7. Patients added to KP Wait List</font></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit51">
							<%end If%>
							</td></form>
						</tr>
						<tr bgcolor="#dbdbdb" ><form target="report" action="listKCovidWaitTime.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">8. Patients Decision of Approved/Deferred - COVID Wait Time</font></td>
							
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit59">
							<%end If%>
							</td></form>
						</tr>
						<tr ><form target="report" action="listCurrentPtPreKPNC.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">9. All Current Pre-Tx Patients List per NC</font></td>
							<td colspan="2" align="center">


						<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where EmployeeID in ('134','900','588','866','841') Order by EmployFName, EmployLName", Oconn, 1, 3
								%>
							NC:<select name=txtNC>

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
							</td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit48">
							<%end If%>
							</td></form>
						</tr>
						<tr bgcolor="#dbdbdb" ><form target="report" action="listCurrentPtNC.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">10. All Current Patients List per NC</font></td>
							<td colspan="2" align="center">Type:<Select name=txtType>
											<Option>
											<Option>Donor
											<Option>Tx Patient
											<Option>Outside Tx
											<Option>Other
											</Select>


						<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where Job='Nurse' and Inactive=0 Order by EmployFName, EmployLName", Oconn, 1, 3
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
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit52">
							<%end If%>
							</td></form>
						</tr>
						<tr  ><form target="report" action="listCurrentPt.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">11. All Current Patients List no NC</font></td>
							<td colspan="2" align="center">Type:<Select name=txtType>
											<Option>
											<Option>Donor
											<Option>Tx Patient
											<Option>Outside Tx
											<Option>Other
											</Select>

								Sort by:<Select name=txtSort>
											<Option>
											<Option value="PatientName">Patient
											<Option value="PatientStatus">Status
											</Select></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit53">
							<%end If%>
							</td></form>
						</tr>


						<%if Request.Form("btnSubmit")="Next" then  %>
						<tr bgcolor="#dbdbdb"><form target="report" action="listPreKPperAgency.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">12. Pre-Transplant Patients in Care List</font>
							<br>Only for NC <Select name=txtNC>
											<Option <% If Request.Form("txtNC")="588"  Then Response.Write "Selected"%>>Arlyn
											<Option <% If Request.Form("txtNC")="900" Then Response.Write "Selected"%>>David
											<Option <% If Request.Form("txtNC")="866" Then Response.Write "Selected"%>>Kelly
											
											</select>
							<br />For Agency:
							<%

							Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from max_adm.listKPreferringAgency where NurseCoordID = '"&Request.Form("txtNC")&"' ORDER BY Address1 ", Oconn, 1, 3
								%>
							<select name=txtAgency>
							<option></option>
							<%
							'Loop through the recordset adding each physician to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("Address1")%>" >
							<%=objRS4("Address1")&" ("&objRS4("City")&")"%>
							</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							</td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit30">
							<%end If%>
							</td></form>
						</tr>
						<%else %>
						 <tr bgcolor="#dbdbdb" ><form action="list.asp" method=post name=frmDisplay>
							<td colspan="4"><font face="Arial Black">12. Pre-Transplant Patients in Care List</font>

							<br>Only for NC <Select name=txtNC>
											<Option value="588">Arlyn
											<Option value="900">David
											<Option value="866">Kelly
											</select>

							<input type=submit name=btnSubmit value="Next" ID="Submit27">
							</td></form>
						</tr>
                        <%end If %>
                        <tr ><form target="report" action="listPreKPperDC.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">13. Pre-Transplant Patients in Care List for Dialysis Center</font></td>
							<td colspan="2" align="center">For center:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ShortName from DialysisCenters ORDER BY ShortName", Oconn, 1, 3
								%>
							<select name="cboCenter">
							<option></option>
							<option value="NWKC">NWKC</option>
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
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit46">
							<%end If%>
							</form></td>
						</tr>

						<tr bgcolor="#dbdbdb"><form target="report" action="listDonorExchange.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">14. Donor Exchange List</font></td>
							<td colspan="2" align="center"></td>
							<td>
							<%If UserRS("DonorFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit55">
							<%end If%>
							</td></form>
						</tr>
					   <tr ><form target="report" action="listNKR.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form6">
							<td><font face="Arial Black">15. National Kidney Registry List</font></td>
							<td colspan="2" align="center"></td>
							<td>
							<%If UserRS("DonorFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit56">
							<%end If%>
							</td></form>
						</tr>


						<tr bgcolor="#dbdbdb"><form target="report" action="listKWaitPerDialysis.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form18">
							<td><font face="Arial Black">16. Patients on the Kidney Waiting List With</font></td>
							<td colspan="2" align="center">Dialysis:<Select name=txtDialysis >
											<Option>
											<Option >No Dialysis
											<Option>Hemodialysis
											<Option>Peritoneal Dialysis
											</Select></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit61">
							<%end If%>
							</td></form>
						</tr>

						<tr><form target="report" action="listKDonorKDPI.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form14">
							<td colspan="3"><font face="Arial Black">17. Patients agreed to KDPI>85 Kidney Donor Criteria List</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit24">
							<%end If%>
							</td></form>
						</tr>

						<tr bgcolor="#dbdbdb"><form target="report" action="listKHepCPos.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form20">
							<td colspan="3"><font face="Arial Black">18. Patients agreed to Hep C Positive Kidney Donor List</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit63">
							<%end If%>
							</td></form>
						</tr>
						<tr ><form target="report" action="listKHighRisk.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form21">
							<td colspan="3"><font face="Arial Black">19. Patients eligible for High Risk Kidney Donor List</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit64">
							<%end If%>
							</td></form>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listPRAData.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">20. PRA Data List</font></td>
							<td colspan="2" align="center"></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit65">
							<%end If%>
							</td></form>
						</tr>
						<tr ><form target="report" action="letterKPQuarterly.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">21. KP Quarterly List/Letter to Providers</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit66">
							<%end If%>
							</td></form>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="labelsKPQuarterly.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">22. Labels for KP Quarterly List/Letter to Providers</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit67">
							<%end If%>
							</td></form>
						</tr>
						<tr ><form target="report" action="listQuarterly.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">23. KP Quarterly List</font></td>
							<td colspan="2" align="center">For Referring MD:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select LName, FName, PhysicianID from max_adm.listKPQuarterlyMDs ORDER BY LName, FName", Oconn, 1, 3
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
							</select>
							<br>Only for <Select name=txtTeam>
											<Option >Pre-transplant
											<Option >Post-transplant
											</select> Team</td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit68">
							<%end If%>
							</td></form>
						</tr>

						
                        <tr ><form target="report" action="listKlistedLastSC.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form24">
							<td colspan="3"><font face="Arial Black">24. Kidney Patients listed with their Last Selection Criteria Form Signed</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit58">
							<%end If%>
							</td></form>
						</tr>

						<tr bgcolor="#dbdbdb"><form target="report" action="listKlistedHBV.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form25">
							<td colspan="3"><font face="Arial Black">25. Kidney Patients listed with HBV</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit72">
							<%end If%>
							</td></form>
						</tr>
						<tr ><form target="report" action="listKlistedHCV.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
							<td colspan="3"><font face="Arial Black">26. Kidney Patients listed with HCV</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit1">
							<%end If%>
							</td></form>
						</tr>
						<tr bgcolor="#dbdbdb" ><form target="report" action="listKlistedHIV.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form3">
							<td colspan="3"><font face="Arial Black">27. Kidney Patients listed with HIV</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit2">
							<%end If%>
							</td></form>
						</tr>
                        <tr><form target="report" action="listKlistedA2A2B.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form22">
							<td colspan="3"><font face="Arial Black">28. Kidney Patients listed B Blood Type and Consent for A2/A2B Donor</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit18">
							<%end If%>
							</td></form>
						</tr>

						<tr bgcolor="#dbdbdb"><form target="report" action="listNewKPReferral.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form30">
							<td><font face="Arial Black">29. New KP Referral Intake Data</font></td>
							<td colspan="2" align="center">
							From: <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							To: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							<br />Sort by:<Select name=txtSort ID="Select8">
											<Option>
											<Option value="PatientName">Patient
											<Option value="ReferralDate">Referral Date
											<Option value="ReferringMD">Referring MD
											</Select></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit77">
							<%end If%>
							</td></form>
						</tr>

						<tr ><form target="report" action="listKPCommitteeConf.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form17">
							<td ><font face="Arial Black">30. KP Committee Conference Attendees</font></td>
							<td colspan="2" align="center">
							From: <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							</td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit38">
							<%end If%>
							</td></form>
						</tr>

						<tr bgcolor="#dbdbdb"><form target="report" action="listKPDeferred.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">31. Pre-KP Deferred Patients with Last Communication</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit32">
							<%end If%>
							</td></form>
						</tr>
						<tr><form target="report" action="listKPDeferredIssues.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">32. Pre-KP Deferred (<60 days) Patients with Issues</font></td>

							<td>
							<%If FullAccess then%>
							<input type="hidden" name="DeferredColor" value="green">
							<input type=submit name=btnSubmit value="View" ID="Submit33">
							<%end If%>
							</td></form>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listKPDeferredIssues.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">33. Pre-KP Deferred (61-120 days) Patients with Issues</font></td>

							<td>
							<%If FullAccess then%>
							<input type="hidden" name="DeferredColor" value="yellow">
							<input type=submit name=btnSubmit value="View" ID="Submit34">
							<%end If%>
							</td></form>
						</tr>
                        <tr ><form target="report" action="listKPDeferredIssues.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">34. Pre-KP Deferred (>120 days) Patients with Issues</font></td>

							<td>
							<%If FullAccess then%>
							<input type="hidden" name="DeferredColor" value="red">
							<input type=submit name=btnSubmit value="View" ID="Submit35">
							<%end If%>
							</td></form>
						</tr>
						 <tr bgcolor="#dbdbdb" ><form target="report" action="listPreTxCMVNEG.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">35. All Pre Transplant patients tested CMV NEG</font></td>

							<td>
							<%If FullAccess or UserRS("IDFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit40">
							<%end If%>
							</td></form>
						</tr>
						 <tr ><form target="report" action="listKDialysisCenters.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">36. All Dialysis Centers Report</font></td>

							<td>
							<%If FullAccess then%>
							<input type="hidden" name="DeferredColor" value="red">
							<input type=submit name=btnSubmit value="View" ID="Submit5">
							<%end If%>
							</td></form>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listKEculizumab.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">37. All Patients needing Solaris (Eculizumab)</font></td>

							<td>
							<%If FullAccess or UserRS("IDFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit37">
							<%end If%>
							</td></form>
						</tr>
						<%If FullAccess then%>
						<tr ><form target="report" action="listUserCommunication.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form23">
							<td colspan="3"><font face="Arial Black">38. Your MAX Patient Communications List</font>
							
							From date: <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							</td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit60">
							<%end If%>
							</td></form>
						</tr>
						<%end if %>
						<tr><td colspan="4">--------------------------------------------------------------------------------------------------------------------------</td></tr>

					</table>


	 <table border="0" cellpadding="0" cellspacing="0" width="100%" >
					<tr>
						<td align = "center"><font color="#191995" size=3><b>Liver Program</b></font></td>
					</tr>
					</table>
		<table border=0 cellpadding="0" cellspacing="0" width="100%">


						<tr ><form target="report" action="listBriefLWait.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Brief Liver Waiting List</font></td>
							<td colspan="2" align="center"></td>
							<td>

							<input type=submit name=btnSubmit value="View" ID="Submit12">

							</td></form>
						</tr>


					    <tr bgcolor="#dbdbdb"><form target="report" action="list10LWait.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Selection Committee Review Top 10 Waiting List</font></td>
							<td colspan="2" align="center"></td>
							<td>

							<input type=submit name=btnSubmit value="View" ID="Submit16">

							</td></form>
						</tr>
						<tr ><form target="report" action="listStatus7over30.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Selection Committee Review Status 7</font></td>
							<td colspan="2" align="center"></td>
							<td>

							<input type=submit name=btnSubmit value="View" ID="Submit23">

							</td></form>
						</tr>
                        <tr bgcolor="#dbdbdb"><form target="report" action="listHCCLWait.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">HCC Liver Pre-Transplant List</font></td>
							<td colspan="2" align="center"></td>
							<td>

							<input type=submit name=btnSubmit value="View" ID="Submit26">

							</td></form>
						</tr>
						<tr ><form target="report" action="../pre-tx/reportMELD25Due.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Waitlist Patients due for MELD 25 and 28</font></td>
							<td colspan="2" align="center"></td>
							<td>

							<input type=submit name=btnSubmit value="View" ID="Submit31">

							</td></form>
						</tr>
						<tr bgcolor="#dbdbdb" ><form target="report" action="listCurrentPtNC.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">All Current Patients List per NC</font></td>
							<td colspan="2" align="center">Type:<Select name=txtType>
											<Option>
											<Option>Donor
											<Option>Tx Patient
											<Option>Outside Tx
											<Option>Other
											</Select>


						<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where Job='Nurse' and Inactive=0 Order by EmployFName, EmployLName", Oconn, 1, 3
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
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit13">
							<%end If%>
							</td></form>
						</tr>
						<tr  ><form target="report" action="listCurrentPt.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">All Current Patients List no NC</font></td>
							<td colspan="2" align="center">Type:<Select name=txtType>
											<Option>
											<Option>Donor
											<Option>Tx Patient
											<Option>Outside Tx
											<Option>Other
											</Select>

								Sort by:<Select name=txtSort>
											<Option>
											<Option value="PatientName">Patient
											<Option value="PatientStatus">Status
											</Select></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit14">
							<%end If%>
							</td></form>
						</tr>


						<tr bgcolor="#dbdbdb" ><form target="report" action="listLDonors.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Current Liver Living Donors Followed</font></td>
							<td colspan="2" align="center">Recipients:<Select name=txtRecipient>
											<Option>UWMC
											<Option value="Children">Children's Hospital
											<Option>Undirected
											</Select>
								</td>
							<td>
							<%If UserRS("DonorFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit17">
							<%end If%>
							</td></form>
						</tr>
						 <tr ><form target="report" action="listLReferralSpokane.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Liver Referrals seen in Spokane</font></td>
							<td colspan="2" align="center"></td>
							<td>

							<input type=submit name=btnSubmit value="View" ID="Submit43">

							</td></form>
						</tr>
						<tr bgcolor="#dbdbdb" ><form target="report" action="listLDLTReviews.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form19">
							<td colspan="3"><font face="Arial Black">Liver Patients with LDLT Reviews (in SC or Clinic)</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit54">
							<%end If%>
							</td></form>
						</tr>
						<tr ><form target="report" action="listLHCVMailed.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form15">
							<td colspan="3"><font face="Arial Black">Liver Patients with HVC Donor Consent Sent and not Received</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit49">
							<%end If%>
							</td></form>
						</tr>
                        <tr bgcolor="#dbdbdb"><form target="report" action="listLlistedHBV.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form4">
							<td colspan="3"><font face="Arial Black">Liver Patients listed with HBV</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit8">
							<%end If%>
							</td></form>
						</tr>
						<tr ><form target="report" action="listLlistedHCV.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form5">
							<td colspan="3"><font face="Arial Black">Liver Patients listed with HCV</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit10">
							<%end If%>
							</td></form>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listLlistedHIV.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form7">
							<td colspan="3"><font face="Arial Black">Liver Patients listed with HIV</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit11">
							<%end If%>
							</td></form>
						</tr>

						<tr><form target="report" action="listLDonorExtended.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Patients Listed and Agreed to Extended Liver Donor Criteria List</font></td>
							<td colspan="2" align="center">Sort by:<Select name=txtSort>
											<Option>
											<Option value="MELD">ABO/MELD
											<Option value="Alpha">ABO/Patient
											</Select></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit19">
							<%end If%>
							</td></form>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listLDonorHCVpos.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Patients Listed and Agreed to HCV Ab Liver Donor Criteria List</font></td>
							<td colspan="2" align="center">Sort by:<Select name=txtSort>
											<Option>
											<Option value="MELD">ABO/MELD
											<Option value="Alpha">ABO/Patient
											</Select></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit20">
							<%end If%>
							</td></form>
						</tr>
						<tr ><form target="report" action="listLDonorHBVpos.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Patients Listed and Agreed to HBV CAb Liver Donor Criteria List</font></td>
							<td colspan="2" align="center">Sort by:<Select name=txtSort>
											<Option>
											<Option value="MELD">ABO/MELD
											<Option value="Alpha">ABO/Patient
											</Select></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit21">
							<%end If%>
							</td></form>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listLDonorSegmen.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Patients Listed and Agreed to Segmental Liver Donor Criteria List</font></td>
							<td colspan="2" align="center">Sort by:<Select name=txtSort>
											<Option>
											<Option value="MELD">ABO/MELD
											<Option value="Alpha">ABO/Patient
											</Select></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit22">
							<%end If%>
							</td></form>
						</tr>





						<tr><form target="report" action="listNewLiverReferral.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
							<td><font face="Arial Black">New Liver Referral Intake Data</font></td>
							<td colspan="2" align="center">From: <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							To: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							<br />Sort by:<Select name=txtSort ID="Select4">
											<Option>
											<Option value="PatientName">Patient
											<Option value="ReferralDate">Referral Date
											<Option value="ReferringMD">Referring MD
											</Select></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit25">
							<%end If%>
							</td></form>
						</tr>


						<tr bgcolor="#dbdbdb"><form target="report" action="letterMonthRecert.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form8">
							<td ><font face="Arial Black">Monthly Liver MELD Recertification</font></td>
							<td  align="right" ></td>
							<td  align="left">Month:<Select name=txtMonth ID="Select5">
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

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit6">
							<%end If%>
							</td></form>
						</tr>

						<tr><form target="report" action="listLInWorkup.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form9">
							<td colspan="3"><font face="Arial Black">Pre-Liver Patients in Workup</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit7">
							<%end If%>
							</td></form>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listLInWorkup30.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form12">
							<td colspan="3"><font face="Arial Black">Pre-Liver Patients In-Workup more than 30 days</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit28">
							<%end If%>
							</td></form>
						</tr>
						<tr><form target="report" action="listLInWorkup90.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form16">
							<td colspan="3"><font face="Arial Black">Pre-Liver Patients In-Workup more than 90 days</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit36">
							<%end If%>
							</td></form>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listLReferralNotScheduled.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form11">
							<td colspan="3"><font face="Arial Black">Pre-Liver New Referral (Patient not seen)</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit9">
							<%end If%>
							</td></form>
						</tr>

						<tr ><form target="report" action="listLCommitteeConf.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form13">
							<td><font face="Arial Black">Liver Committee Conference Attendees</font></td>
							<td colspan="2" align="center">
							From: <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							</td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit29">
							<%end If%>
							</td></form>
						</tr>



						 <tr bgcolor="#dbdbdb"><form target="report" action="listPreTxCMVNEG.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">All Pre Transplant patients tested CMV NEG</font></td>

							<td>
							<%If FullAccess or UserRS("IDFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit40">
							<%end If%>
							</td></form>
						</tr>
						 <tr><form target="report" action="listPreLMolina.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">Pre Liver patients with Molina</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit41">
							<%end If%>
							</td></form>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listPreLKaiser.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">Pre Liver patients with Kaiser</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit57">
							<%end If%>
							</td></form>
						</tr>
						<tr ><form target="report" action="listPreLIDConsult.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">Pre Liver patients with ID Consult requested</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit42">
							<%end If%>
							</td></form>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listPreLDeferredPsychosocial.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="3"><font face="Arial Black">Pre Liver patients deferred over last 6 months</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit3">
							<%end If%>
							</td></form>
						</tr>
						<tr ><form target="report" action="listLTxClass.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Liver Transplant Class</font></td>
							<td colspan="2" align="center">
							From: <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							</td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit39">
							<%end If%>
							</td></form>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listHepAdvocate.asp" method=post name=frmDisplay ID="Form10">
							<td><font face="Arial Black">UW Hepatologist Advocate:</font></td>
						    <%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Attendings where Inactive=0 and HepAdvocate=1 Order by Name", Oconn, 1, 3
							%>
							<td colspan="2"><select name=cboName ID="Select3">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option><%=objRSNurse("Name")%></option>
							<%
							objRSNurse.MoveNext
							Loop

							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing
							%>
							</select>
							Sort by:<Select name=txtSort ID="Select1">
											<Option value="PatientName">Patient Name
											<Option value="PatientStatus">Patient Status
											</Select></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit15">
							<%end If%>
							</td></form>
						</tr>
						<tr><td colspan="4">--------------------------------------------------------------------------------------------------------------------------</td></tr>

					</table>

		 <table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td align = "center"><font color="#191995" size=3><b>Intestine Program</b></font></td>
					</tr>
					</table>
		<table border=0 cellpadding="0" cellspacing="0" width="100%">
			<tr ><form target="report" action="listIntestineRef.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Intestine Referrals</font></td>
							<td colspan="2" align="center"></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit78">
							<%end If%>
							</td></form>
						</tr>
	   </table>
		<%
					UserRS.Close
					Set UserRS=Nothing
					oConn.Close
					Set oConn = Nothing%>
					</td>
			</tr>
		</table>
	</body>

</html>

