<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">

			<tr>

				<td valign="top" width="597">

	<SCRIPT LANGUAGE="JavaScript">
		function emptyvalidation(entered, alertbox)
				{
		// Emptyfield Validation by Henrik Petersen / NetKontoret
		// Explained at www.echoecho.com/jsforms.htm
		// Please do not remove this line and the two lines above.
		with (entered)
		{
		if (value==null || value=="")
		{if (alertbox!="") {alert(alertbox);} return false;}
		else {return true;}
		}
		}

		function formvalidation(thisform)
		{
		with (thisform)
		{
		if (emptyvalidation(txtRefDate,"The Referral Date is empty")==false) {txtRefDate.focus(); return false;};
		if (emptyvalidation(txtLName,"The Last Name of the patient is empty")==false) {txtLName.focus(); return false;};
		if (emptyvalidation(txtFName,"The First Name of the patient is empty")==false) {txtFName.focus(); return false;};
		if (emptyvalidation(txtHospitalNum,"The HospitalNum is empty")==false) {txtHospitalNum.focus(); return false;};
		if (emptyvalidation(txtDOBNum,"The Birth Date is empty")==false) {txtDOBNum.focus(); return false;};
		if (txtType.selectedIndex == 0) {alert('The Type is empty');txtType.focus(); return false;};
		if (txtPatientStatus.selectedIndex == 0) {alert('The Patient Status is empty');txtPatientStatus.focus(); return false;};
		if (txtOrgan.selectedIndex == 0) {alert('The Organ is empty');txtOrgan.focus(); return false;};
		}
		}

		function UValidation(num) {
		var ssn = num.value;
		var matchArr = ssn.match(/^(\d{1})-?\d{2}-?\d{2}-?\d{2}$/);
		var numDashes = ssn.split('-').length - 1;
		if (!ssn)
  		return true;
		if (matchArr == null || numDashes == 1) {

		alert('Invalid U#. Must be 7 digits or in the form N-NN-NN-NN.');
		num.focus();

		}
		}




<!-- Hide script from old browsers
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

					<%
					Dim strSQL
					Dim oConn
					Dim strSQL2
					Dim strSQL3
					Dim objRS
					Dim objRS2
					Dim objRS1
					Dim objRS3
					Dim objRS4
					Dim objRSNurse


' ***************************************************************************************************************
' *  If an add was requested from InitialContact.asp file, display the form to be completed
' ***************************************************************************************************************

					'Create and open the database object
					Set oConn = Server.CreateObject("ADODB.Connection")
					oConn.open Session("conn_max")

					Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL2 = "Select * from qLookInitial Where PatientID ="& Request.Form("ID")&" "
					'Open the recordset getting the patient details
					objRS.Open strSQL2, oConn, 1, 3

					%>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
							<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS("LastName")%>, <%=objRS("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS("HospitalNum")%>  DOB: <%=objRS("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>

					<p>
					<form onsubmit="return formvalidation(this)" action="selectReferral.asp?ID=<%=Request.Form("ID")%>" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="AddReferral">

					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="8"><p><font face=arial><b>Referral Information</td></tr>
						<tr><td colspan="8"><hr noshade size=1></td></tr>
						<tr>
							<td bgcolor="#dbdbdb" width="18%">Referral Date <font color="Red">*</font>: </td>
							<td width="9%"><input type=text name=txtRefDate size=10 onBlur="validate_date(this,'Referral Date')" maxlength=10></td>
							<td width="1%"></td>
							<td bgcolor="#dbdbdb" width="18%">Received via: </td>
							<td width="18%"><Select name="txtVia" >
											<Option>
											<Option>EConsult
											<Option>EPIC
											<Option>Fax
											<Option>Hepatology Clinic
											<Option>Liver Tumor Clinic
											<Option>Mail
											<Option>Patient Call
											<Option>Physician Call
											<Option>Pre-OLT Clinic
											<Option>Renal Clinic
											</Select></td>
							<td width="1%"></td>
							<td bgcolor="#dbdbdb" width="17%">Received by: </td>
							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from Employees where ReferralVia=1 Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td width="18%"><select name=cboEmployeeID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("EmployeeID")%>" >
							<%=objRS1("EmployLName")%>, <%=objRS1("EmployFName")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="4">Is Referral directed to specific attending?</td>
							<td ><input type=radio name=txtRefDirected value=Yes > Yes
							<input type=radio name=txtRefDirected  value=No > No</td>
							<td></td>
							<td  bgcolor="#dbdbdb">Attending: </td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings where Inactive=0 ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboUPIN>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" >
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%><option value="F12453" >Muczynski</option>
							<option value="H71195">Jefferson</option>
							<option value="H00001">Pichler</option>


							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td  colspan="4"></td>
							<td ></td>
							<td></td>
							<td  bgcolor="#dbdbdb">Primary Hepatologist: </td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings where Inactive=0 ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboHepUPIN >
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" >
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Nurse assigned to patient<font color="Red">*</font>:</td>
							<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where Job='Nurse' Order by EmployFName, EmployLName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=cboNurseID>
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
							<td bgcolor="#dbdbdb" colspan="2">Pgr. Coordinator:</td>
							<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where ( EmployeeID=544 or EmployeeID=830 or EmployeeID=855 ) Order by EmployFName, EmployLName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=cboWUSpecialist>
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
							</tr>
						<tr></tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Financial Counselor:</td>
							<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where Title='Financial Counselor' and Inactive=0  Order by EmployFName, EmployLName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=cboFCID>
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
							<td></td>
							<td></td>
							</tr>
						<tr></tr>	
						<tr>
							<td bgcolor="#dbdbdb" colspan="6" nowrap>Referring Provider:
							<%Set objRS4 = OConn.Execute("EXEC qProviders @ID=" & Request("ID"))
							%>
							<select name=cboProviderID>

							<%
							Do While Not objRS4.EOF
							  If objRS4("Referring") = True Then%>
							    <option value="<%=objRS4("PhysicianID")%>" <% If objRS("ProviderCalling")=objRS4("PhysicianID") Then Response.Write "Selected"%> >
							    <%=objRS4("LName")%>, <%=objRS4("FName")%></option>
							    <%
							  End If
							  objRS4.MoveNext
							Loop
							objRS4.Close
							Set objRS4 = Nothing
							%>
							<option></option>
							</select>
							from <A target=_blank HREF=providers.asp?ID=<%=Request("ID")%>>Providers</A>
							</td>
							<td bgcolor="#dbdbdb" colspan="2">Initiated Referral:
							<input type=text onBlur="validate_date(this,'Initiated Date')" maxlength=10 name=txtRefMDInitiated size=10></td>
							</tr>
							<tr></tr>
							<tr>
							<td  colspan="8" bgcolor="#dbdbdb" >Referral Reason:
							<input type=text name=txtReason size=66  maxlength=250></td>
							</tr>
							<tr></tr>
							<tr>
							<td colspan="8" bgcolor="#dbdbdb" >Comments:
							<input type=text name=txtComments maxlength=500 size=66></td>
							</tr>
					</table>
					<br>
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="8"><p><font face=arial><b>Patient Information</td></tr>
						<tr><td colspan="8"><hr noshade size=1>
						<input type=hidden name=txtHospitalNum value="<%=objRS("HospitalNum")%>">
						<input type=hidden name=txtDOBNum value="<%=objRS("DOB")%>">
						<input type=hidden name=txtLName value="<%=objRS("LastName")%>">
						<input type=hidden name=txtFName value="<%=objRS("FirstName")%>">
						<input type=hidden name=txtMName value="<%=objRS("MiddleName")%>">
						</td></tr>
						</table>
						<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" width="20%">Patient Type <font color="Red">*</font>: </td>
							<td width="15%"><Select name=txtType >
											<Option value="" <% If objRS("PatientType")="" Then Response.Write "Selected"%>>
											<Option value="Tx Patient" <% If objRS("PatientType")="Tx Patient" Then Response.Write "Selected"%>>Tx Patient
											<Option value="Outside Tx" <% If objRS("PatientType")="Outside Tx" Then Response.Write "Selected"%>>Outside Tx
											<Option value="Hepatology" <% If objRS("PatientType")="Hepatology" Then Response.Write "Selected"%>>Hepatology
											<Option value="Liver Tumor" <% If objRS("PatientType")="Liver Tumor" Then Response.Write "Selected"%>>Liver Tumor
											<Option value="NWH Hepatology" <% If objRS("PatientType")="NWH Hepatology" Then Response.Write "Selected"%>>NWH Hepatology
											<Option value="General Nephrology" <% If objRS("PatientType")="General Nephrology" Then Response.Write "Selected"%>>General Nephrology
											<Option value="Renal" <% If objRS("PatientType")="Renal" Then Response.Write "Selected"%>>Renal
											<Option value="Donor" <% If objRS("PatientType")="Donor" Then Response.Write "Selected"%>>Donor
											<Option value="Other" <% If objRS("PatientType")="Other" Then Response.Write "Selected"%>>Other
											</Select>
							HTN Clinic<input type=checkbox name=chkRenal value=1 >
							</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" width="14%">Organ Type <font color="Red">*</font>: </td>
							<td width="21%"><Select name=txtOrgan >
											<Option value="">
											<Option value="Kidney" <% If objRS("PatientType")="Renal" Then Response.Write "Selected"%> >Kidney
											<Option value="Pancreas">Pancreas
											<Option value="Liver">Liver
											<Option value="Intestine">Intestine
											<Option value="Pancreas Islet">Islet
											<Option value="Kidney&Pancreas">Kidney&Pancreas
											<Option value="Kidney&Pancreas Islet">Kidney&Islet
											</Select></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" width="10%">Has LRD? </td>
							<td width="16%" ><input type=radio name=txtLRD value=Yes> Yes
							<input type=radio name=txtLRD value=No > No</td>
						</tr>
						</table>
						<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td width="25%"  bgcolor="#dbdbdb" >Patient Status <font color="Red">*</font>:</td>
                <%if objRS("organ")="Kidney" or  objRS("organ")="Pancreas" or objRS("organ")="Kidney&Pancreas" then %>
                            <td width="40%" ><%=objRS("PatientStatus") %></td>
                            <input type=hidden name=txtPatientStatus value="<%=objRS("PatientStatus")%>">
                <%else %>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							if objRS("PatientType")="Donor" then
							objRS4.Open "Select distinct * from PatientDonorStatus order by statusOrder", Oconn, 1, 3
							Else
							objRS4.Open "Select distinct * from PatientStatus order by status", Oconn, 1, 3
							End If	%>
							<td width="40%" ><Select name=txtPatientStatus >
							<option></option>
							<%
							'Loop through the recordset adding each status to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("Status")%>" <% If objRS("PatientStatus")=objRS4("Status") Then Response.Write "Selected"%> >
							<%=objRS4("Status")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							</td>
				<%end if %>			
							<td width="25%"  bgcolor="#dbdbdb" >Liver Referral Code: </td>
							<td width="10%"><Select name=txtLReferralCode >
											<Option value="">
											<Option >A
											<Option >B
											<Option >C
											<Option >D
											</Select></td>

						</tr>
						<tr></tr>
						<tr>
							<td   bgcolor="#dbdbdb" nowrap>Hepatology clinic only? </td>
							<td ><input type=checkbox name=txtHepatologyOnly value=1 ></td>
							<td   bgcolor="#dbdbdb" >Nephrology clinic only? </td>
							<td ><input type=checkbox name=txtNephrologyOnly value=1 ></td>
						</tr>
						<tr></tr>
							<td bgcolor="#dbdbdb" nowrap>Insurance to be Verified By:</td>
							<td colspan=3><input type=text onBlur="validate_date(this,'Finance Date')" maxlength=10 name=txtVerifyInsByDate size=10></td>
						</tr>
						<tr></tr>
							<td bgcolor="#dbdbdb" nowrap>Insurance Comments:</td>
							<td colspan=3><input type=text name=txtInsComments size=70></td>
						</tr>
						</table>
				<p height=60><Input type="submit" name=btnSubmit value=Submit>
								<Input Type="reset" Value="Reset">
								<input type=hidden name=ID value=<%=Request.Form("ID")%>>
								</p>
					</Form>

					<%
					'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing

					oConn.Close
					Set oConn = Nothing

					 %>
					</p>
					</td>
			</tr>
		</table>
	</body>

</html>

