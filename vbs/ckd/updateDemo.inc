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
				<td valign="top">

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
		if (emptyvalidation(txtLName,"The Last Name of the patient is empty")==false) {txtLName.focus(); return false;};
		if (emptyvalidation(txtFName,"The First Name of the patient is empty")==false) {txtFName.focus(); return false;};
		if (emptyvalidation(txtHospitalNum,"The HospitalNum is empty")==false) {txtHospitalNum.focus(); return false;};
		if (emptyvalidation(txtDOBNum,"The Birth Date is empty")==false) {txtDOBNum.focus(); return false;};
		}
		}

	function SSNValidation(num) {
		var ssn = num.value;
		var matchArr = ssn.match(/^(\d{3})-?\d{2}-?\d{4}$/);
		var numDashes = ssn.split('-').length - 1;
		if (!ssn)
  		return true;
		if (matchArr == null || numDashes == 1) {

		alert('Invalid SSN. Must be 9 digits or in the form NNN-NN-NNNN.');
		num.focus();

		}
		else
		if (parseInt(matchArr[1],10)==0) {
		alert("Invalid SSN: SSN's can't start with 000.");
		num.focus();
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

</script>
					<%
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim objRS6
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim objConn
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim UserSSN
					Dim ViewSSN
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim conn_mind
					Dim adInteger
					Dim adParamInput
					Dim MRN
					Dim addr
					Dim race
					Dim tEmployees,fPatientStatus
					Function ProperWriting(str)
					  Dim sloc
					  str = Trim(str)
					  If Len(str) > 1 Then
					    str = UCase(Left(str,1)) & LCase(Right(str,Len(str)-1))
					    sloc = Instr(str,"-")
					    If sloc > 1 Then
					      str = ProperWriting2(str,sloc)
					    Else
					      sloc = Instr(str,"'")
					      If sloc > 1 Then
					        str = ProperWriting2(str,sloc)
					      Else
					        sloc = Instr(str," ")
					        If sloc > 1 Then
					          str = ProperWriting2(str,sloc)
					        End If
					      End If
					    End If
					  End If
					  ProperWriting = str
					End Function
					Function ProperWriting2(str,sloc)
					  If Mid(str,sloc+1,Len(str)-sloc+1) = "ii" Or Mid(str,sloc+1,Len(str)-sloc+1) = "iii" Then
					    ProperWriting2 = Left(str,sloc) & UCase(Right(str,Len(str)-sloc))
					  Else
					    ProperWriting2 = Left(str,sloc) & UCase(Mid(str,sloc+1,1)) & Right(str,Len(str)-sloc-1)
					  End If
					End Function

					Set oConn = Server.CreateObject("ADODB.Connection")
					oConn.open Session("conn_max")

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
					conn_mind.Execute("SET lockmode session where readlock = nolock")

					If organ = "kpl" Then
					  tEmployees = "Employees"
					  fPatientStatus = "PatientStatus"
					ElseIf organ = "lung" Then
					  tEmployees = "LungEmployees"
					  fPatientStatus = "LungPatientStatus"
					ElseIf organ = "heart" Then
					  tEmployees = "HeartEmployees"
					  fPatientStatus = "HeartPatientStatus"
					ElseIf organ = "vca" Then
					  tEmployees = "VCAEmployees"
					  fPatientStatus = "VCAPatientStatus"
					End If

					Set UserSSN=Server.CreateObject("ADODB.recordset")
					Set UserSSN = oConn.Execute("SELECT SSNAccess FROM " & tEmployees & " WHERE EmployeeLogin = '" &Session("user_id")& "'")
					If UserSSN.EOF then
					  ViewSSN=FALSE
					Else
					  If UserSSN("SSNAccess")=TRUE then
						ViewSSN=TRUE
					  Else
						ViewSSN=FALSE
					  End If
					End IF
					UserSSN.Close
					Set UserSSN=Nothing

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from PatientDemographic Where PatientID = "&Request.Form("ID"), oConn, 1, 3

					Set objRS2 = conn_mind.Execute("SELECT a.pat_no " & _
					"FROM pat_id i1,pat_id i2,pat_addr a " & _
					"WHERE i1.id = 'U"&Replace(objRS("HospitalNum"),"-","")&"' " & _
					"AND i1.ent_id = i2.ent_id " & _
					"AND i2.id_status = 'CURRENT' " & _
					"AND i2.id = a.pat_no " & _
					"ORDER BY a.upd_dttm desc")
					If Not objRS2.EOF Then MRN = objRS2("pat_no")
					objRS2.Close
					Set objRS2 = Nothing
					
					Set objRS3 = conn_mind.Execute("SELECT * FROM vw_pat_addr_phone WHERE pat_no = '"&MRN&"'")

					Set objRS4 = conn_mind.Execute("SELECT * FROM pat_phone WHERE pat_no='"&MRN&"' and ph_type='h' and ph_subtype in ('PRN','ZTM','ZTN') and phone<>'0000000' ORDER BY ph_subtype")

					Set objRS5 = conn_mind.Execute("SELECT * FROM pat_phone WHERE pat_no='"&MRN&"' and ph_type='w' and ph_subtype='PRN' and phone<>'0000000' ORDER BY ph_subtype")

					Set objRS6 = conn_mind.Execute("SELECT * FROM pat_phone WHERE pat_no='"&MRN&"' and ph_type='h' and ph_subtype in ('MOB','ZMB') and phone<>'0000000' ORDER BY ph_subtype")

					If Not objRS3.EOF Then
					  Response.Write "<p><font color=red>Read-only fields in red are updated hourly from Epic.  Contact Epic admin for changes.</font></p>"
					End If
					%>
					<table border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table3">
					<form onsubmit="return formvalidation(this)" action="demographic.asp?ID=<%=Request.Form("ID")%>" method="post" name="frmUpdate" ID="Form1">
					<input type="hidden" name="Action" value="Update" ID="Hidden1">
					<input type="hidden" name="ID" value=<%=Request.Form("ID")%> ID="Hidden2">
						<tr>
							<td bgcolor="#dbdbdb" colspan="2"><font color="Purple">Last Name <font color="Red">*</font></td>
							<td ></td>
							<td bgcolor="#dbdbdb" colspan="2"><font color="Purple">First Name <font color="Red">*</font></td>
							<td ></td>
							<td bgcolor="#dbdbdb" ><font color="Purple">Middle Name</td>
						</tr>
						<tr><%If Not objRS3.EOF Then%>
							<td colspan="2"><input type=hidden name=txtLName size=22 maxlength=50
									value="<%=ProperWriting(objRS3("pat_lname"))%>" ><font color=red><%=ProperWriting(objRS3("pat_lname"))%>
							</td>
							<%Else%>
							<td colspan="2"><input  type="text" name=txtLName size=22 maxlength=50
									value="<%=objRS("Lastname")%>" ID="Text1"></td>
							<%end If%>
							<td ></td>
							<%If Not objRS3.EOF Then%>
							<td colspan="2"><input type=hidden name=txtFName size=22 maxlength=50
									value="<%=ProperWriting(objRS3("pat_fname"))%>" ID="Text2"><font color=red><%=ProperWriting(objRS3("pat_fname"))%>
							</td>
							<%Else%>
							<td colspan="2"><input  type="text" name=txtFName size=22 maxlength=50
									value="<%=objRS("Firstname")%>" ID="Text32"></td>
							<%end If%>
							<td></td>
							<%If Not objRS3.EOF Then%>
							<td ><input type=hidden name=txtMName size=14 maxlength=50
									value="<%=ProperWriting(objRS3("pat_mname"))%>" ID="Text33"><font color=red><%=ProperWriting(objRS3("pat_mname"))%>
							</td>
							<%Else%>
							<td><input type=text name=txtMName size=14 maxlength=50
									value="<%=objRS("Middlename")%>" ID="Text3"></td>
							<%end If%>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Patient Type <font color="Red">*</font></td>
							<td ></td>
							<td bgcolor="#dbdbdb" colspan="2">AKA</td>
							<td></td>
							<td bgcolor="#dbdbdb" >Maiden Name</td>
						</tr>
						<tr>
							<td colspan="2"><Select name=txtType ID="Select1">
							<Option value="" <% If objRS("PatientType")="" Then Response.Write "Selected"%>></Option>
							<Option value="Tx Patient" <% If objRS("PatientType")="Tx Patient" Then Response.Write "Selected"%>>Tx Patient</Option>
							<%If organ <> "vca" Then%>
							  <Option value="Outside Tx" <% If objRS("PatientType")="Outside Tx" Then Response.Write "Selected"%>>Outside Tx</Option>
							<%End If%>
							<%If organ <> "lung" And organ <> "vca" Then%>
							  <Option value="Hepatology" <% If objRS("PatientType")="Hepatology" Then Response.Write "Selected"%>>Hepatology</Option>
							  <Option value="Liver Tumor" <% If objRS("PatientType")="Liver Tumor" Then Response.Write "Selected"%>>Liver Tumor</Option>
							  <Option value="General Nephrology" <% If objRS("PatientType")="General Nephrology" Then Response.Write "Selected"%>>General Nephrology</Option>
							  <Option value="Renal" <% If objRS("PatientType")="Renal" Then Response.Write "Selected"%>>Renal</Option>
							<%End If%>
							<%If organ <> "vca" Then%>
							  <Option value="Donor" <% If objRS("PatientType")="Donor" Then Response.Write "Selected"%>>Donor</Option>
							  <Option value="Infectious Disease" <% If objRS("PatientType")="Infectious Disease" Then Response.Write "Selected"%>>Infectious Disease</Option>
							<%Else%>
							  <Option value="Reconstruction Surgery" <% If objRS("PatientType")="Reconstruction Surgery" Then Response.Write "Selected"%>>Reconstruction Surgery</Option>
							<%End If%>
							<Option value="Other" <% If objRS("PatientType")="Other" Then Response.Write "Selected"%>>Other</Option>
							</Select>
							<%If organ <> "lung" Then%>
							  <br>Renal Clinic<input type=checkbox name=chkRenal value=1 <%If objRS("RenalPatient")=True then Response.Write "Checked"%> ID="Checkbox1">
							  &nbsp;&nbsp;ID Clinic<input type=checkbox name=chkID value=1 <%If objRS("IDPatient")=True then Response.Write "Checked"%> ID="Checkbox1">
							<%End If%>
							</td>
							<td></td>
							<td colspan="2"><input type=text name=txtAKA size=22 maxlength=50
									value="<%=objRS("AKA")%>" ID="Text4"></td>
							<td></td>
							<td ><input type=text name=txtMaidenName size=14 maxlength=50
									value="<%=objRS("MaidenName")%>" ID="Text5"></td>
						</tr>
						<tr>
							<td width="15%" bgcolor="#dbdbdb">Id Number</td>
							<td width="18%" bgcolor="#dbdbdb">Hospital Number <font color="Red">*</font></td>
							<td width="2%"></td>
							<td width="19%" bgcolor="#dbdbdb"><font color="Purple">Soc.Sec.Number</td>
							<td width="19%" bgcolor="#dbdbdb">Alt. SSN</td>
							<td width="2%"></td>
							<td width="25%" bgcolor="#dbdbdb"><font color="Purple">Birth Date <font color="Red">*</font> <font color="Purple">Gender</td>
						</tr>
						<tr>
							<td><%=objRS("PatientID")%></td>
							<%If Not objRS3.EOF Then%>
							<td><font color=red>U<input type=hidden name=txtHospitalNum maxlength=10 size=11
									value=<%=objRS("HospitalNum")%> ID="Text6"><%=objRS("HospitalNum")%>
							</td>
							<%Else%>
							<td>U<input type=text name=txtHospitalNum maxlength=10 size=11
									value=<%=objRS("HospitalNum")%> ID="Text6"></td>
							<%End If%>
							<td></td>
							<td>
							<%If ViewSSN Then
							  If Not objRS3.EOF Then%>
							    <input type=hidden name=txtSSN# maxlength=11 size=10 value="<%=objRS3("soc_sec_no_dsp")%>" ID="Text7"><font color=red><%=objRS3("soc_sec_no_dsp")%>
							  <%Else%>
							    <input type=text name=txtSSN# maxlength=11 size=10 value="<%=objRS("SSN")%>" ID="Text7">
							  <%End If
							Else
							  If Not objRS3.EOF Then%>
							    ###-##-<font color=red><%=Right(objRS3("soc_sec_no_dsp"),4)%><input type=hidden name=txtSSN# value="<%=objRS3("soc_sec_no_dsp")%>" ID="Hidden3">
							  <%Else%>
							    ###-##-<%=Right(objRS("SSN"),4)%><input type=hidden name=txtSSN# value="<%=objRS("SSN")%>" ID="Hidden3">
							  <%End If
							End If
							%>
							</td>
							<td>
							<%If ViewSSN Then%>
							      <input type=text name=txtAltSSN# maxlength=11 size=10 value="<%=objRS("AltSSN")%>" ID="Text7">
							<%Else%>
							  
							    ###-##-<%=Right(objRS("AltSSN"),4)%><input type=hidden name=txtALtSSN# value="<%=objRS("AltSSN")%>" ID="Hidden3">
							<%End If
							%>
							</td>
							<td></td>
							<%If Not objRS3.EOF Then%>
							<td><input type=hidden name=txtDOBNum size=10 maxlength=10
									value="<%=objRS3("birth_dt")%>" ID="Text35"><font color=red><%=objRS3("birth_dt")%>
								<input type=hidden name=txtGender value=<%=objRS3("sex")%>><font color=red><%=objRS3("sex")%>
							</td>
							<%Else%>
							<td><input type=text name=txtDOBNum  maxlength=10 size=10
									value="<%=objRS("DOB")%>" ID="Text8">
							<input type=radio name=txtGender
									value=F <% If objRS("Gender")="F" Then Response.Write "CHECKED"%> ID="Radio11"> Female
											<input type=radio name=txtGender
									value=M <% If objRS("Gender")="M" Then Response.Write "CHECKED"%> ID="Radio12"> Male
							</td>
							<%end If%>
						</tr>

					</table>
					<hr color=purple>
					<table border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr>
							<td  bgcolor="#dbdbdb" >Patient Status</td>

							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							
							if objRS("PatientType")="Donor" then
							objRS1.Open "Select distinct * from PatientDonorStatus order by statusOrder", Oconn, 1, 3
							elseif organ = "kpl"  then
							objRS1.Open "Select distinct * from PatientStatus order by status", Oconn, 1, 3
							
							elseif organ = "lung"  then
							objRS1.Open "Select distinct * from LungPatientStatus order by status", Oconn, 1, 3
							
							elseIf organ = "heart"  then
							objRS1.Open "Select distinct * from HeartPatientStatus order by status", Oconn, 1, 3
							
							elseIf organ = "vca"  then
							objRS1.Open "Select distinct * from VCAPatientStatus order by status", Oconn, 1, 3
							End If
							
							
								%>
							<td bgcolor="#dbdbdb"><Select name=txtPatientStatus ID="Select2">
							<option></option>
							<%
							'Loop through the recordset adding each status to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("Status")%>" <% If objRS(fPatientStatus)=objRS1("Status") Then Response.Write "Selected"%> >
							<%=objRS1("Status")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select>
							<%If organ = "heart" Then%>
							    &nbsp;&nbsp;&nbsp;&nbsp;SW Note Date: <input type=text name=txtSWNoteDt size=8 onBlur="validate_date(this,'Social Work Note Date')" maxlength=10 value=<%=objRS("SWNoteDt")%>>
							<%End If%>
							</td>
						</tr>
						</table>
						<table border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr>
							<td width="6%" bgcolor="#dbdbdb"><font color="Purple">Death Date</td>
							<td width="75%" bgcolor="#dbdbdb"><font color="Purple">Cause of Death</td>
							<td width="19%" bgcolor="#dbdbdb"><font color="Purple">Specify</td>
						</tr>
						<tr>
							<td><input type=text name=txtDeathDate size=8 onBlur="validate_date(this,'Death Date')" maxlength=10
									value=<%=objRS("DeathDate")%> ></td>

							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from CauseOfDeath order by Description", oConn, 1, 3
								%>
							<td><select name=txtCauseDeath ID="Select3">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("Code")&" - "& objRS1("Description")%>" <% If objRS("CauseDeath")=objRS1("Code")&" - "&objRS1("Description") Then Response.Write "Selected"%>>
							<%=objRS1("Code")&" - "& objRS1("Description")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
							<td><input type=text name=txtDeathSpec size=11 maxlength=50
									value="<%=objRS("DeathSpec")%>" ID="Text10"></td>
						</tr>
					</table>
					<hr color=purple>
					<table border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Permanent Address</td>
							<td ></td>
							<td bgcolor="#dbdbdb">Home Phone</td>
							<td></td>
							<td bgcolor="#dbdbdb" ><font color="Purple">Race</td>
						</tr>
						<tr>
							<%If Not objRS3.EOF Then
								addr = Trim(objRS3("addr_1"))
								If Len(Trim(objRS3("addr_2"))) > 0 Then addr = addr + ", " + Trim(objRS3("addr_2"))
								%>
								<td colspan="2"><textarea readonly="readonly" style="color:red" rows=2 cols=20 name=txtAddress ID="Textarea4" ><%=addr%></textarea></td>
								
							<%Else%>
							<td colspan="2"><textarea rows=2 cols=20 name=txtAddress ID="Textarea4"><%=objRS("address")%></textarea></td>
							<%end If%>
							<td></td>
							<%If Not objRS4.EOF And Len(objRS("HomePhone"))=0 Then%>
							  <td><input type=text name=txtHPhone size=20 maxlength=50 value="<%=objRS4("area_cd")&"-"&Left(objRS4("phone"),3)&"-"&Right(objRS4("phone"),4)%>" ID="Text28"></td>
							<%Else%>
							  <td><input type=text name=txtHPhone size=20 maxlength=50 value="<%=objRS("HomePhone")%>" ID="Text28"></td>
							<%End If%>
							<td></td>
							<td>
							<%
							If Not objRS3.EOF Then
							  race = Trim(objRS3("Race"))
							  If race = "C" Then race = "White"
							  If race = "B" Then race = "Black or African American"
							  If race = "A" Then race = "American Indian/Alaska Native"
							  If race = "O" Then race = "Asian"
							  If race = "F" Then race = "Asian Indian"
							  If race = "S" Then race = "Hispanic/Latino"
							  If race = "V" Then race = "Vietnamese"
							  If race = "W" Then race = "Laotian"
							  If race = "N" Then race = "Korean"
							  If race = "M" Then race = "Japanese"
							  If race = "K" Then race = "Filipino"
							  If race = "T" Then race = "Puerto Rican"
							  If race = "G" Then race = "Asian other"
							  If race = "I" Then race = "Chinese"
							  If race = "E" Then race = "Asian"
							  If race = "D" Then race = "Declined to Answer"
							  If race = "P" Then race = "Mexican, Mexican-American or Chicano"
							  If race = "Q" Then race = "Middle Eastern"
							  If race = "R" Then race = "Samoan, Native Hawaiian or Pacific Islander"
							  If race = "X" Then race = ""
							  If race = "Y" Then race = ""
							  Response.Write "<input type=hidden name=txtRace ID=Select9 value='" & race & "'><font color=red>" & race
							Else
							  %>
							  <Select name=txtRace ID="Select9">
											<Option <% If objRS("Race")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Race")="White" Then Response.Write "Selected"%>>White
											<Option <% If objRS("Race")="Black or African American" Then Response.Write "Selected"%>>Black or African American
											<Option <% If objRS("Race")="American Indian/Alaska Native" Then Response.Write "Selected"%>>American Indian/Alaska Native
											<Option <% If objRS("Race")="Asian" Then Response.Write "Selected"%>>Asian
											<Option <% If objRS("Race")="Native Hawaiian or Other Pacific Islander" Then Response.Write "Selected"%>>Native Hawaiian or Other Pacific Islander
											<Option <% If objRS("Race")="Hispanic/Latino" Then Response.Write "Selected"%>>Hispanic/Latino
							  </Select>
							  <%
							End If
							%>
							</td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">City</td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Work Phone</td>
							<td ></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Ethnicity</td>
						</tr>
						<tr>
							<%If Not objRS3.EOF Then%>
							<td colspan="2"><input type=hidden name=txtCity size=21 maxlength=50
									value="<%=objRS3("City")%>" ID="Text12"><font color=red><%=objRS3("City")%>
							</td>
							<%Else%>
							<td colspan="2"><input type=text name=txtCity size=21 maxlength=50
									value="<%=objRS("City")%>" ID="Text34"></td>
							<%End if%>
							<td></td>
							<%If Not objRS5.EOF And Len(objRS("WorkPhone"))=0 Then%>
							  <td><input type=text maxlength=50 name=txtWPhone size=20 value="<%=objRS5("area_cd")&"-"&Left(objRS5("phone"),3)&"-"&Right(objRS5("phone"),4)%>" ID="Text13"></td>
							<%Else%>
							  <td><input type=text maxlength=50 name=txtWPhone size=20 value="<%=objRS("WorkPhone")%>" ID="Text13"></td>
							<%End If%>
							<td></td>
							<td><Select name=txtEthni ID="Select5">
											<Option <% If objRS("Ethnicity")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Ethnicity")="African American" Then Response.Write "Selected"%>>African American
											<Option <% If objRS("Ethnicity")="African (Continental)" Then Response.Write "Selected"%>>African (Continental)
											<Option <% If objRS("Ethnicity")="Alaska Indian" Then Response.Write "Selected"%>>Alaska Indian
											<Option <% If objRS("Ethnicity")="Aleutian" Then Response.Write "Selected"%>>Aleutian
											<Option <% If objRS("Ethnicity")="American Indian" Then Response.Write "Selected"%>>American Indian
											<Option <% If objRS("Ethnicity")="Arab or Middle Eastern" Then Response.Write "Selected"%>>Arab or Middle Eastern
											<Option <% If objRS("Ethnicity")="Asian Indian/Indian Sub-Continent" Then Response.Write "Selected"%>>Asian Indian/Indian Sub-Continent
											<Option <% If objRS("Ethnicity")="Chinese" Then Response.Write "Selected"%>>Chinese
											<Option <% If objRS("Ethnicity")="Cuban" Then Response.Write "Selected"%>>Cuban
											<Option <% If objRS("Ethnicity")="Eskimo" Then Response.Write "Selected"%>>Eskimo
											<Option <% If objRS("Ethnicity")="European Descent" Then Response.Write "Selected"%>>European Descent
											<Option <% If objRS("Ethnicity")="Filipino" Then Response.Write "Selected"%>>Filipino
											<Option <% If objRS("Ethnicity")="Guamanian or Chamorro" Then Response.Write "Selected"%>>Guamanian or Chamorro
											<Option <% If objRS("Ethnicity")="Haitian" Then Response.Write "Selected"%>>Haitian
											<Option <% If objRS("Ethnicity")="Japanese" Then Response.Write "Selected"%>>Japanese
											<Option <% If objRS("Ethnicity")="Korean" Then Response.Write "Selected"%>>Korean
											<Option <% If objRS("Ethnicity")="Mexican" Then Response.Write "Selected"%>>Mexican
											<Option <% If objRS("Ethnicity")="North African (non-Black)" Then Response.Write "Selected"%>>North African (non-Black)
											<Option <% If objRS("Ethnicity")="Puerto Rican (Island)" Then Response.Write "Selected"%>>Puerto Rican (Island)
											<Option <% If objRS("Ethnicity")="Puerto Rican (Mainland)" Then Response.Write "Selected"%>>Puerto Rican (Mainland)
											<Option <% If objRS("Ethnicity")="Samoan" Then Response.Write "Selected"%>>Samoan
											<Option <% If objRS("Ethnicity")="Vietnamese" Then Response.Write "Selected"%>>Vietnamese
											<Option <% If objRS("Ethnicity")="West Indian" Then Response.Write "Selected"%>>West Indian
											<Option <% If objRS("Ethnicity")="White" Then Response.Write "Selected"%>>White
											<Option <% If objRS("Ethnicity")="Other" Then Response.Write "Selected"%>>Other
										</Select>
							</td>
						</tr>
						<tr>
							<td width="8%" bgcolor="#dbdbdb"><font color="Purple">State</td>
							<td width="12%" bgcolor="#dbdbdb"><font color="Purple">Zip Code - Ext</td>
							<td width="2%"></td>
							<td width="10%" bgcolor="#dbdbdb">Cell Phone</td>
							<td width="2%"></td>
							<td width="66%" bgcolor="#dbdbdb">Language</td>
						</tr>
						<tr>
							<%If Not objRS3.EOF Then%>
							<td width="10%"><input type=hidden name=txtState size=5 maxlength=2
									value="<%=objRS3("State")%>" ID="Text14"><font color=red><%=objRS3("State")%>
									</td>
							<%else%>
							<td width="10%"><input type=text name=txtState size=5 maxlength=2
									value="<%=objRS("State")%>" ID="Text36"></td>
							<%End if%>

							<%If Not objRS3.EOF Then%>
							<td width="10%" nowrap><input  type=hidden name=txtZip size=5 maxlength=5
									value="<%=objRS3("Zip")%>" ID="Text15"><font color=red><%=objRS3("Zip")%>
							<%else%>
							<td width="10%" nowrap><input type=text name=txtZip size=5 maxlength=5
									value="<%=objRS("Zip")%>" ID="Text9">
							- <input type=text name=txtZipExt size=3 maxlength=4 value="<%=objRS("Zipext")%>" ID="Text16"></td>
							<%end If%>
							<td width="2%"></td>
							<%If Not objRS6.EOF And Len(objRS("CellPhone"))=0 Then%>
							  <td width="10%"><input type=text name=txtCellPhone size=20 maxlength=50 value="<%=objRS6("area_cd")&"-"&Left(objRS6("phone"),3)&"-"&Right(objRS6("phone"),4)%>" ID="Text17"></td>
							<%Else%>
							  <td width="10%"><input type=text name=txtCellPhone size=20 maxlength=50 value="<%=objRS("CellPhone")%>" ID="Text17"></td>
							<%End If%>
							<td width="2%"></td>
							<td width="66%"><input type=text name=txtPrimLanguage size=20 maxlength=50
									value="<%=objRS("PrimLanguage")%>" ID="Text18"> Interpreter  needed?
										<input type=checkbox name=chkInterpreter value=1
										<% If objRS("Interpreter")=True then Response.Write "Checked"%> ID="Checkbox2"></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Country</td>
							<td></td>
							<td bgcolor="#dbdbdb">Alt.Contact Phone</td>
							<td ></td>
							<td bgcolor="#dbdbdb" ><font color="Purple">Citizenship</td>
						</tr>
						<tr>
							<td colspan="2">
						    <%If Not objRS3.EOF Then%>
							  <input type=hidden name=txtCountry size=21 maxlength=50 value="<%=objRS3("country_cd")%>" ID="Text19"><font color=red><%=objRS3("country_cd")%>
							<%Else%>
							  <input type=text name=txtCountry size=21 maxlength=50 value="<%=objRS("Country")%>" ID="Text19">
							<%End If%>
							</td><td></td>
							<td ><input type=text name=txtAPhone size=20 maxlength=50
									value="<%=objRS("AltPhone")%>" ID="Text20"></td>
							<td></td>
							<td><Select name=txtCitizenship ID="Select6">
											<Option <% If objRS("Citizenship")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Citizenship")="U.S. Citizen" Then Response.Write "Selected"%>>U.S. Citizen
											<Option <% If objRS("Citizenship")="Resident Alien" or objRS("Citizenship")="Non-U.S. Citizen/U.S. Resident" Then Response.Write "Selected"%>>Non-U.S. Citizen/U.S. Resident
											<Option <% If objRS("Citizenship")="Non-Resident Alien" or objRS("Citizenship")="Non-U.S. Citizen/Non-U.S. Resident" Then Response.Write "Selected"%>>Non-U.S. Citizen/Non-U.S. Resident
											
										</Select>
							<br>Traveled to U.S. for reason other than transplant, year entered US:<input type=text name=txtYearEntrytoUS size=5 maxlength=50
									value="<%=objRS("YearEntrytoUS")%>" ID="Text21"></td>
							</td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2"><font color="Purple">Is waiting in permanent Zip?</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" colspan="3">Local Address</td>
						</tr>
						<tr>
							<td colspan="2"><input type=radio name=txtIsWaitingZip value=Yes <% If objRS("IsWaitingZip")="Yes" Then Response.Write "CHECKED"%> ID="Radio3">Yes
							<input type=radio name=txtIsWaitingZip value=No <% If objRS("IsWaitingZip")="No" Then Response.Write "CHECKED"%> ID="Radio4">No
							<input type=radio name=txtIsWaitingZip value=Unk <% If objRS("IsWaitingZip")="Unk" Then Response.Write "CHECKED"%> ID="Radio5">Unk</td>
							<td></td>
							<td colspan="3"><input type=text name=txtLocalAddress size=60 maxlength=500 value="<%=objRS("LocalAddress")%>" ID="Text22"></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Travel Time</td>
							<td></td>
							<td bgcolor="#dbdbdb" >Pager</td>
							<td></td>
							<td bgcolor="#dbdbdb" >Home Country</td>
						</tr>
						<tr>
							<td colspan="2"><input type=text name=txtTravelTime size=21 maxlength=500
									value="<%=objRS("TravelTime")%>" ID="Text23"></td>
							<td ></td>
							<td ><input type=text name=txtPager size=20 maxlength=50
									value="<%=objRS("Pager")%>" ID="Text24"></td>
							<td ></td>
							<td ><input type=text name=txtHomeCountry size=20 maxlength=50
									value="<%=objRS("HomeCountry")%>" ID="Text25"></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">E-mail</td>
							<td></td>
							<td bgcolor="#dbdbdb" >Fax</td>
							<td ></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Highest Education Level</td>
						</tr>
						<tr>
							<td colspan="2">
							
							<input type=text name=txtemail size=21 maxlength=50
									value="<%=objRS("email")%>" ID="Text26">
									
									
							</td>
							<td ></td>
							<td ><input type=text name=txtFax size=20 maxlength=50
									value="<%=objRS("Fax")%>" ID="Text27"></td>
							<td ></td>
							<td ><Select name=txtEducation ID="Select7">
											<Option <% If objRS("Education")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Education")="None" Then Response.Write "Selected"%>>None
											<Option <% If objRS("Education")="Grade School (0-8)" Then Response.Write "Selected"%>>Grade School (0-8)
											<Option <% If objRS("Education")="High School (9-12)" Then Response.Write "Selected"%>>High School (9-12)
											<Option <% If objRS("Education")="Attended College/Technical School" Then Response.Write "Selected"%>>Attended College/Technical School
											<Option <% If objRS("Education")="Associate/Bachelor Degree" Then Response.Write "Selected"%>>Associate/Bachelor Degree
											<Option <% If objRS("Education")="Post-College Graduate Degree" Then Response.Write "Selected"%>>Post-College Graduate Degree
											<Option <% If objRS("Education")="N/A (<5 yrs old)" Then Response.Write "Selected"%>>N/A (<5 yrs old)
											<Option <% If objRS("Education")="Unknown" Then Response.Write "Selected"%>>Unknown
										</Select></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Consent for E-mail use</td>
							<td></td>
							<td ></td>
							<td ></td>
							<td></td>
						</tr>
						<tr>
							<td colspan="2">
							<%If objRS("EmailConsent") then %>
							Yes
							<%else%>
							<input type=checkbox name=chkEmailConsent value=1 <%If objRS("EmailConsent")=True then Response.Write "Checked"%> >
							<%end if%>
							</td>
							<td ></td>
							<td ></td>
							<td ></td>
							<td ></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2"><font color="Purple">Working for income?</td>
							<td width="2%"></td>
							<td colspan="3" bgcolor="#dbdbdb"><font color="Purple">Employment status</td>

						</tr>
						<tr>
							<td colspan="2"><input type=radio name=txtWorking value=Yes <% If objRS("Working")="Yes" Then Response.Write "CHECKED"%> ID="Radio6">Yes
							<input type=radio name=txtWorking value=No <% If objRS("Working")="No" Then Response.Write "CHECKED"%> ID="Radio7">No
							<input type=radio name=txtWorking value=Unk <% If objRS("Working")="Unk" Then Response.Write "CHECKED"%> ID="Radio8">Unk</td>


							<td></td>
							<td colspan="3"><Select name=txtEmplStatus ID="Select8">
											<Option <% If objRS("EmploymentStatus")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("EmploymentStatus")="Working Full Time" Then Response.Write "Selected"%>>Working Full Time
											<Option <% If objRS("EmploymentStatus")="Working Part Time by Choice" or objRS("EmploymentStatus")="Working Part Time due to Patient Choice" Then Response.Write "Selected"%>>Working Part Time due to Patient Choice
											<Option <% If objRS("EmploymentStatus")="Working Part Time due to Disease" or objRS("EmploymentStatus")="Working Part Time due to Demands of Treatment" Then Response.Write "Selected"%>>Working Part Time due to Demands of Treatment
											<Option <% If objRS("EmploymentStatus")="Working Part Time due to Disability" Then Response.Write "Selected"%>>Working Part Time due to Disability
											<Option <% If objRS("EmploymentStatus")="Working Part Time due to Insurance Conflict" Then Response.Write "Selected"%>>Working Part Time due to Insurance Conflict
											<Option <% If objRS("EmploymentStatus")="Working Part Time due to Inability to Find Full Time Work" Then Response.Write "Selected"%>>Working Part Time due to Inability to Find Full Time Work
											<Option <% If objRS("EmploymentStatus")="Working Part Time Reason Unknown" Then Response.Write "Selected"%>>Working Part Time Reason Unknown
											<Option <% If objRS("EmploymentStatus")="Working, Part Time vs. Full Time Unknown" Then Response.Write "Selected"%>>Working, Part Time vs. Full Time Unknown
											<Option value="Insurance Conflict" <% If objRS("EmploymentStatus")="Insurance Conflict" Then Response.Write "Selected"%>>Not Working due to Insurance Conflict
											<Option value="Patient Choice - Homemaker" <% If objRS("EmploymentStatus")="Patient Choice - Homemaker" Then Response.Write "Selected"%>>Not Working Patient Choice - Homemaker
											<Option value="Patient Choice - Student Full Time/Part Time" <% If objRS("EmploymentStatus")="Patient Choice - Student Full Time/Part Time" Then Response.Write "Selected"%>>Not Working Patient Choice - Student Full Time/Part Time
											<Option value="Demands of Treatment" <% If objRS("EmploymentStatus")="Not Working due to Disease" or objRS("EmploymentStatus")="Demands of Treatment" Then Response.Write "Selected"%>>Not Working Demands of Treatment
											<Option <% If objRS("EmploymentStatus")="Not Working Unable to find Employment" or objRS("EmploymentStatus")="Inability to Find Work" Then Response.Write "Selected"%>>Inability to Find Work
											<Option value="Patient Choice - Other" <% If objRS("EmploymentStatus")="Not Working by Choice" or objRS("EmploymentStatus")="Patient Choice - Other" Then Response.Write "Selected"%>>Not Working Patient Choice - Other
											<Option <% If objRS("EmploymentStatus")="Disability" Then Response.Write "Selected"%>>Disability
											<Option <% If objRS("EmploymentStatus")="Retired" or objRS("EmploymentStatus")="Patient Choice - Retired" Then Response.Write "Selected"%>>Patient Choice - Retired
											<Option <% If objRS("EmploymentStatus")="Not Applicable - Hospitalized" Then Response.Write "Selected"%>>Not Applicable - Hospitalized
											<Option <% If objRS("EmploymentStatus")="Unknown" or objRS("EmploymentStatus")="Not Working Reason Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
						</tr>
					</table>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" ID="Table7">

						<tr><td colspan="2"><hr color=purple></td></tr>
						<tr>
							<td bgcolor="#dbdbdb" width="20%">1. Lab. Address/Phone/Fax: </td>
							<td width="80%"><textarea rows=2 cols=60 name=txtLaboratory ID="Textarea2"><%=objRS("Laboratory")%></textarea></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" width="20%">2. Lab. Address/Phone/Fax: </td>
							<td width="80%"><textarea rows=2 cols=60 name=txtLaboratory2 ID="Textarea2"><%=objRS("Laboratory2")%></textarea></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">1. Pharmacy Address/Phone/Fax: </td>
							<td><textarea rows=2 cols=60 name=txtPharmacy ID="Textarea3"><%=objRS("Pharmacy")%></textarea></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">2. Pharmacy Address/Phone/Fax: </td>
							<td><textarea rows=2 cols=60 name=txtPharmacy2 ID="Textarea3"><%=objRS("Pharmacy2")%></textarea></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">1. Other Medical Facility Address/Phone/Fax: </td>
							<td><textarea rows=2 cols=60 name=txtMedFacility ID="Textarea3"><%=objRS("MedFacility")%></textarea></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">2. Other Medical Facility Address/Phone/Fax: </td>
							<td><textarea rows=2 cols=60 name=txtMedFacility2 ID="Textarea3"><%=objRS("MedFacility2")%></textarea></td>
						</tr>
						<%
						If organ = "lung" Or organ = "vca" Then
						  %>
						  <tr></tr>
						  <tr>
							<td bgcolor="#dbdbdb">Home Infusion/VNS/O2 Co.: </td>
							<td><textarea rows=2 cols=60 name=txtHomeInfusion ID="Textarea4"><%=objRS("HomeInfusion")%></textarea></td>
						  </tr>
						  <%
						End If
						%>
						</table>
					<p height=60><Input type="submit" name=btnSubmit value=Save ID="Submit1">
								<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset1"></p>
					</Form>
					<%
					'Close database objects
					objRS.Close
					Set objRS = Nothing
					objRS3.Close
					Set objRS3 = Nothing
					objRS4.Close
					Set objRS4 = Nothing
					objRS5.Close
					Set objRS5 = Nothing
					objRS6.Close
					Set objRS6 = Nothing
					oConn.Close
					Set oConn = Nothing
					conn_mind.Close
					Set conn_mind = Nothing
					%>
				</td>
			</tr>
		</table>
	</body>
</html>