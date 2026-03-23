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
		if (emptyvalidation(txtHospitalNum1,"The Hospital Number is empty")==false) {txtHospitalNum1.focus(); return false;};
		if (emptyvalidation(txtHospitalNum2,"The Hospital Number is incompleted")==false) {txtHospitalNum2.focus(); return false;};
		if (emptyvalidation(txtHospitalNum3,"The Hospital Number is incompleted")==false) {txtHospitalNum3.focus(); return false;};
		if (emptyvalidation(txtHospitalNum4,"The Hospital Number is incompleted")==false) {txtHospitalNum4.focus(); return false;};
		if (emptyvalidation(txtDOBNum,"The Birth Date is empty")==false) {txtDOBNum.focus(); return false;};
		if (txtType.selectedIndex == 0) {alert('The Type is empty');txtType.focus(); return false;};
		if (txtPatientStatus.selectedIndex == 0) {alert('The Patient Status is empty');txtPatientStatus.focus(); return false;};
		if (txtOrgan.selectedIndex == 0) {alert('The Organ is empty');txtOrgan.focus(); return false;};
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
					Dim oConn
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRSNurse
					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")%>

					<p>
					<form onsubmit="return formvalidation(this)" action="selectReferral.asp" method="post" name="frmAdd">
					<input type="hidden" name="Action" value="Add">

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
											<Option>Fax
											<Option>Mail
											<Option>Patient Call
											<Option>Physician Call
											<Option>Renal Clinic
											<Option>EPIC
											<Option>Liver Tumor Clinic
											<Option>Hepatology Clinic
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

							%><option value="F12453">Muczynski</option>
							<option value="H71195" >Jefferson</option>
							<option value="H90399" >Pichler</option>


							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td  colspan="4"></td>
							<td ></td>
							<td></td>
							<td  bgcolor="#dbdbdb">Hep Advocate: </td>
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
							<td bgcolor="#dbdbdb" colspan="5">Nurse Coordinator assigned to patient<font color="Red">*</font>:</td>
							<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where Job='Nurse' Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="3"><select name=cboNurseID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option value="<%=objRSNurse("EmployeeID")%>" >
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
							<td bgcolor="#dbdbdb" colspan="3">Referring Provider<font color="Red">*</font>:</td>
							<td colspan="2"><i>Enter into Referring Physicians screen</i>
							</td>
							<td bgcolor="#dbdbdb" colspan="2">Initiated Referral:</td>
							<td ><input type=text onBlur="validate_date(this,'Initiated Date')" maxlength=10 name=txtRefMDInitiated size=10 ></td>
							</tr>
							<tr></tr>
							<tr>
							<td  colspan="8" bgcolor="#dbdbdb" >Referral Reason:
							<input type=text name=txtReason size=66 maxlength=250></td>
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
						<tr><td colspan="8"><hr noshade size=1></td></tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="3">Last Name <font color="Red">*</font></td>
							<td ></td>
							<td  bgcolor="#dbdbdb" >First Name <font color="Red">*</font></td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Middle Name</td>
						</tr>
						<tr>
							<td colspan="3"><input type=text name=txtLName size=33 maxlength=50></td>
							<td ></td>
							<td ><input type=text name=txtFName size=22 maxlength=50></td>
							<td ></td>
							<td ><input type=text name=txtMName size=23 maxlength=50></td>
						</tr>
						<tr>
							<td width="20%" bgcolor="#dbdbdb" >Hospital Number<font color="Red">*</font></td>
							<td width="2%" ></td>
							<td width="15%" bgcolor="#dbdbdb" >Birth Date <font color="Red">*</font></td>
							<td width="2%" ></td>
							<td width="29%" bgcolor="#dbdbdb"></td>
							<td width="2%" ></td>
							<td width="30%" bgcolor="#dbdbdb"></td>
						</tr>
						<tr>
							<td >U<input type=text name=txtHospitalNum1 size=1  maxlength=1 value=N>-<input type=text name=txtHospitalNum2 size=1  maxlength=2 value=NN>-<input type=text name=txtHospitalNum3 size=1  maxlength=2 value=NN>-<input type=text name=txtHospitalNum4 size=1  maxlength=2 value=NN></td>
							<td ></td>
							<td ><input type=text name=txtDOBNum size=10  maxlength=10></td>
							<td ></td>
							<td></td>
								<td></td>
								<td ></td>
							</tr>
							<tr>
							<td ></td>
							<td ></td>
							<td></td>
							<td></td>
							<td ></td>
							<td></td>
						</tr>
						<tr>
							<td ></td>
							<td ></td>
							<td></td>
							<td></td>
							<td ></td>
							<td></td>
						</tr>
						<tr></tr>
						</table>
						<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" width="20%">Patient Type <font color="Red">*</font>: </td>
							<td width="15%"><Select name="txtType" >
											<Option value="">
											<Option value="Tx Patient">Tx Patient
											<Option value="Hepatology">Hepatology
											<Option value="Outside Tx">Outside Tx
											<Option value="Donor">Donor
											</Select></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" width="14%">Organ Type <font color="Red">*</font>: </td>
							<td width="21%"><Select name=txtOrgan >
											<Option value="">
											<Option value="Kidney">Kidney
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
							<input type=radio name=txtLRD value=No> No</td>
						</tr>
						</table>
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td width="20%"  bgcolor="#dbdbdb" >Patient Status <font color="Red">*</font>: </td>

							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select distinct * from PatientStatus order by status", Oconn, 1, 3
								%>
							<td width="50%" ><Select name=txtPatientStatus >
							<option></option>
							<%
							'Loop through the recordset adding each status to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("Status")%>" >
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
											<Option value="">
											<Option >A
											<Option >B
											<Option >C
											<Option >D
											</Select></td>

						</tr>

						</table>
					<p height=60><Input type="submit" name=btnSubmit value=Submit>
								<Input Type="reset" Value="Reset">
								<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
					</p>
					</Form>
					<%oConn.Close
					Set oConn = Nothing%>
					</p>
					</td>
			</tr>
		</table>
	</body>

</html>

