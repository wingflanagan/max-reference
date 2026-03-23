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
		if (emptyvalidation(txtType.options[],"The Patient Type is empty")==false) {txtType.focus(); return false;};
		if (emptyvalidation(txtOrgan,"The Patient Organ is empty")==false) {txtOrgan.focus(); return false;};
		}
		}

	</SCRIPT>
	<script language=javascript>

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

// End script hiding --></script>
					<%
					Dim strSQL
					Dim oConn
					Dim objRSNurse
					Dim strSQL2
					Dim strSQL3
					Dim objRS
					Dim objRS2
					Dim objRSSW
					Dim objRS1
					Dim objRS3
					Dim objRS4
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function


' ***************************************************************************************************************
' *  If an Update was requested from InitialContact.asp file, display the form to be updated
' ***************************************************************************************************************
					If Request.Form("Action") = "Update" Then

					'Create and open the database object
					Set oConn = Server.CreateObject("ADODB.Connection")
					oConn.open Session("conn_max")

					Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL2 = "Select * from qLookInitial Where ReferralID ="& Request.Form("Referral")&" "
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
					<form onsubmit="return formvalidation(this)" action="selectReferral.asp?Referral=<%=Request.Form("Referral")%>&ID=<%=Request.Form("ID")%>" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">

					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="8"><p><font face=arial><b>Referral Information</td></tr>
						<tr><td colspan="8"><hr noshade size=1></td></tr>
						<tr>
							<td bgcolor="#dbdbdb" width="18%">Referral Date <font color="Red">*</font>: </td>
							<td width="9%"><input type=text onBlur="validate_date(this,'Referral Date')" maxlength=10 name=txtRefDate size=10 value=<%=objRS("ReferralDate")%>></td>
							<td width="1%"></td>
							<td bgcolor="#dbdbdb" width="18%">Received via: </td>
							<td width="18%"><Select name="txtVia" >
											<Option <% If objRS("Via")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Via")="EConsult" Then Response.Write "Selected"%>>EConsult
											<Option <% If objRS("Via")="EPIC" Then Response.Write "Selected"%>>EPIC
											<Option <% If objRS("Via")="Fax" Then Response.Write "Selected"%>>Fax
											<Option <% If objRS("Via")="Hepatology Clinic" Then Response.Write "Selected"%>>Hepatology Clinic
											<Option <% If objRS("Via")="K Tx Clinic" Then Response.Write "Selected"%>>K Tx Clinic
											<Option <% If objRS("Via")="Liver Tumor Clinic" Then Response.Write "Selected"%>>Liver Tumor Clinic
											<Option <% If objRS("Via")="Mail" Then Response.Write "Selected"%>>Mail
											<Option <% If objRS("Via")="Patient Call" Then Response.Write "Selected"%>>Patient Call
											<Option <% If objRS("Via")="Physician Call" Then Response.Write "Selected"%>>Physician Call
											<Option <% If objRS("Via")="Pre-OLT Clinic" Then Response.Write "Selected"%>>Pre-OLT Clinic
											<Option <% If objRS("Via")="Renal Clinic" Then Response.Write "Selected"%>>Renal Clinic
											</Select></td>
							<td width="1%"></td>
							<td bgcolor="#dbdbdb" width="17%">Received by: </td>
							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from Employees Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td width="18%"><select name=cboEmployeeID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("EmployeeID")%>" <% If objRS("EmployeeID")=objRS1("EmployeeID") Then Response.Write "Selected"%>>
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
							<td ><input type=radio name=txtRefDirected value=Yes <% If objRS("DirectRef")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtRefDirected  value=No <% If objRS("DirectRef")="No" Then Response.Write "CHECKED"%>> No</td>
							<td></td>
							<td  bgcolor="#dbdbdb">Attending: </td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboUPIN>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("SurgeonUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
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
						<%if objRS("Organ")="Liver" then%>
						<tr>
							<td colspan="4"></td>
							<td ></td>
							<td></td>
							<td  bgcolor="#dbdbdb">Primary Hepatologist: </td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboHepUPIN >
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("HepUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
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
						<%end If%>
						<tr>
								<td bgcolor="#dbdbdb" colspan="5">Nurse assigned to patient:</td>
							<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where Job='Nurse' and Inactive=0 Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="3"><select name=cboNurseID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option value="<%=objRSNurse("EmployeeID")%>" <% If objRS("NurseCoordID")=objRSNurse("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSNurse("EmployLName")&", "& objRSNurse("EmployFName")%></option>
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
						<tr>
								<td bgcolor="#dbdbdb" colspan="5">Pgr. Coordinator:</td>
							<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where (EmployeeID=544 or EmployeeID=830 or EmployeeID=855) and Inactive=0 Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="3"><select name=cboWUSpecialist>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option value="<%=objRSNurse("EmployeeID")%>" <% If objRS("WUSpecialist")=objRSNurse("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSNurse("EmployLName")&", "& objRSNurse("EmployFName")%></option>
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
						<tr>
								<td bgcolor="#dbdbdb" colspan="5">Financial Counselor:</td>
							<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where Title='Financial Counselor' and Inactive=0 Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="3"><select name=cboFCID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option value="<%=objRSNurse("EmployeeID")%>" <% If objRS("FCID")=objRSNurse("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSNurse("EmployLName")&", "& objRSNurse("EmployFName")%></option>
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
						<tr>
								<td bgcolor="#dbdbdb" colspan="5">Fellow:</td>
							<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where Title like '%Fellow%' and Inactive=0 Order by EmployLName", Oconn, 1, 3
								%>
							<td colspan="3"><select name=cboFellow>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option value="<%=objRSNurse("EmployeeID")%>" <% If objRS("FellowID")=objRSNurse("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSNurse("EmployLName")%></option>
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
						<tr>
							<td bgcolor="#dbdbdb" colspan="5">Social Worker assigned to patient:</td>
							<%Set objRSSW =  Server.CreateObject("ADODB.Recordset")
							objRSSW.Open "Select * from Employees Where Job='SW' and Inactive = 0 Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="3"><select name=cboSW >
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
											Do While Not objRSSW.EOF%>
											<option value="<%=objRSSW("EmployFName")&" "& objRSSW("EmployLName")%>" <% If objRS("SocialWorker")=objRSSW("EmployFName")&" "& objRSSW("EmployLName") Then Response.Write "Selected"%>>
											<%=objRSSW("EmployFName")&" "& objRSSW("EmployLName")%></option>
											<%
											objRSSW.MoveNext
											Loop

											'Close and dereference database objects
											objRSSW.Close
											Set objRSSW = Nothing

							%>
							</select></td>

						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="6" nowrap>Referring Provider:
							<%Set objRS4 = OConn.Execute("EXEC qProviders @ID=" & Request("ID"))
							%>
							<select name=cboProviderID>
							<option></option>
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
							</select>
							from <A target=_blank HREF=providers.asp?ID=<%=Request("ID")%>>Providers</A>
							</td>
							<td bgcolor="#dbdbdb" colspan="2">Initiated Referral:
							<input type=text onBlur="validate_date(this,'Initiated Date')" maxlength=10 name=txtRefMDInitiated size=10 value=<%=objRS("RefMDInitiated")%>></td>
							</tr>
						<tr></tr>
						<tr>
							<td colspan="8" bgcolor="#dbdbdb" >Referral Reason:
						<input type=text name=txtReason maxlength=255 size=66 value="<%=objRS("ReferralReason")%>"></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="8" bgcolor="#dbdbdb" >Comments:
						<input type=text name=txtComments maxlength=500 size=66 value="<%=objRS("Comments")%>"></td>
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
								HTN Clinic<input type=checkbox name=chkRenal value=1 <%If objRS("RenalPatient")=True then Response.Write "Checked"%>>
									</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" width="14%">Organ Type <font color="Red">*</font>: </td>
							<td width="21%"><Select name=txtOrgan >
											<Option value="" <% If objRS("Organ")="" Then Response.Write "Selected"%>>
											<Option value="Kidney" <% If objRS("Organ")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option value="Pancreas" <% If objRS("Organ")="Pancreas" Then Response.Write "Selected"%>>Pancreas
											<Option value="Liver" <% If objRS("Organ")="Liver" Then Response.Write "Selected"%>>Liver
											<Option value="Intestine" <% If objRS("Organ")="Intestine" Then Response.Write "Selected"%>>Intestine
											<Option value="Pancreas Islet" <% If objRS("Organ")="Pancreas Islet" Then Response.Write "Selected"%>>Islet
											<Option value="Kidney&Pancreas" <% If objRS("Organ")="Kidney&Pancreas" Then Response.Write "Selected"%>>Kidney&Pancreas
											<Option value="Kidney&Pancreas Islet" <% If objRS("Organ")="Kidney&Pancreas Islet" Then Response.Write "Selected"%>>Kidney&Islet
											</Select></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" width="10%">Has LRD? </td>
							<td width="16%" ><input type=radio name=txtLRD value=Yes <% If objRS("HasLRD")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtLRD value=No <% If objRS("HasLRD")="No" Then Response.Write "CHECKED"%>> No</td>
						</tr>

						</table>
						<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td width="20%"  bgcolor="#dbdbdb" >Patient Status </td>

							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							if objRS("PatientType")="Donor" then
							objRS4.Open "Select distinct * from PatientDonorStatus order by statusOrder", Oconn, 1, 3
							Else
							objRS4.Open "Select distinct * from PatientStatus order by status", Oconn, 1, 3
							End If	%>
							<td width="50%" ><Select name=txtPatientStatus >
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
							<td width="20%"  bgcolor="#dbdbdb" >Liver Referral Code: </td>
							<td width="10%"><Select name=txtLReferralCode >
											<Option value="" <%If objRS("LReferralCode")="" Then Response.Write "Selected"%>>
											<Option <%If objRS("LReferralCode")="A" Then Response.Write "Selected"%>>A
											<Option <%If objRS("LReferralCode")="B" Then Response.Write "Selected"%>>B
											<Option <%If objRS("LReferralCode")="C" Then Response.Write "Selected"%>>C
											<Option <%If objRS("LReferralCode")="D" Then Response.Write "Selected"%>>D
											</Select></td>
						</tr>
						<!--tr></tr-->
						<!--tr>
							<td   bgcolor="#dbdbdb" nowrap>Hepatology clinic only? </td>
							<td ><input type=checkbox name=txtHepatologyOnly value=1 ></td>
							<td   bgcolor="#dbdbdb" >Nephrology clinic only? </td>
							<td ><input type=checkbox name=txtNephrologyOnly value=1 ></td>
						</tr-->
						<tr></tr>
							<td bgcolor="#dbdbdb" nowrap>Insurance to be Verified By:</td>
							<td colspan=3><input value="<%=objRS("VerifyInsByDate")%>" type=text onBlur="validate_date(this,'Finance Date')" maxlength=10 name=txtVerifyInsByDate size=10></td>
						</tr>
						<tr></tr>
							<td bgcolor="#dbdbdb" nowrap>Insurance Comments:</td>
							<td colspan=3><input value="<%=objRS("InsComments")%>" type=text name=txtInsComments size=70></td>
						</tr>
						</table>
				<p height=60><Input type="submit" name=btnSubmit value=Submit>
								<Input Type="reset" Value="Reset"></p>
					</Form>

					<%
					'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing

					oConn.Close
					Set oConn = Nothing

					End If %>
					</p>
					</td>
			</tr>
		</table>
	</body>

</html>

