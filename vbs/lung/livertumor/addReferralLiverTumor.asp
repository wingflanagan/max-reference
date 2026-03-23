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
					strSQL2 = "Select * from max_adm.qLookInitialLT Where PatientID ="& Request.Form("ID")&" "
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

					
					<form onsubmit="return formvalidation(this)" action="selectReferralLiverTumor.asp?ID=<%=Request.Form("ID")%>" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="AddReferral">
					

					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="4"><p><font face=arial><b>Intake Information</td></tr>
						<tr><td colspan="4"><hr noshade size=1></td></tr>
						<tr>
							<td bgcolor="#dbdbdb" width="25%">Referral Date <font color="Red">*</font>: </td>
							<td width="25%"><input type=text name=txtRefDate size=10 onBlur="validate_date(this,'Referral Date')" maxlength=10></td>
							<td bgcolor="#dbdbdb" width="25%">Received via: </td>
							<td width="25%"><Select name="txtVia" >
											<Option>
											<Option>Fax
											<Option>Mail
											<Option>Patient Call
											<Option>Physician Call
											<Option>EPIC
											<Option>Renal Clinic
											<Option>Liver Tumor Clinic
											<Option>Hepatology Clinic
											<Option>Pre-OLT Clinic
											</Select></td>
													
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb"  nowrap>Referring Provider:</td>
							<td colspan="3"><%Set objRS4 = OConn.Execute("EXEC qProviders @ID=" & Request("ID"))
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
							from <A target=_blank HREF=../patient/providers.asp?ID=<%=Request("ID")%>>Providers</A>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Initial contact with patient:</td>
							<td><input type=text onBlur="validate_date(this,'Initiated Date')" maxlength=10 name=txtRefMDInitiated size=10></td>
						
							<td bgcolor="#dbdbdb" >Status:<font color="Red">*</font>:</td>
							<td ><Select name="txtPatientStatus" >
							<option>New Referral</option>
							<option>Deferred</option>
							<option>Denied</option>
							<option>Withdrew</option>
							</Select>
							</td>
							
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" nowrap>Registration and appointment completed:</td>
							<td colspan=3><input type=text name=txtRegNote size=40></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" nowrap>Insurance in EPIC:</td>
							<td colspan=3><input type=text name=txtInsComments size=40></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" nowrap>Patient Appointment letter and packet sent:</td>
							<td colspan="3"><input type=text name=txtPatientLetterNote size=40></td>
						</tr>
						<tr></tr>
						<tr>
							<td   bgcolor="#dbdbdb" >Referral Reason:</td>
							<td><Select name="txtReason" >
							<option></option>
							<option>Primary HCC</option>
							<option>Cholangio/GB cancer</option>
							<option>Secondary mets to liver</option>
							<option>Benign lesions</option>
							</Select></td>
							
							<td ></td>
							<td></td>
							
						</tr>
						<tr></tr>
						<tr><td bgcolor="#dbdbdb" >Comment:</td>
							<td colspan="3"> <input type=text name=txtComments maxlength=500 size=60></td>
							</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Is Referral directed to specific attending?</td>
							<td><input type=radio name=txtRefDirected value=Yes > Yes
							<input type=radio name=txtRefDirected  value=No > No</td>
						</tr>
						<tr></tr>
						<tr>	
							<td  bgcolor="#dbdbdb">Schedule with: </td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings where Inactive=0 and HepAdvocate = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboUPIN>
							<option></option>
							<option value="H00035" >Yeung</option>
							<option value="H00036">Park</option>
							<option value="H00037">Pillarisetty</option>
							<option>---Hepatologist---</option>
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
							<td bgcolor="#dbdbdb" >Appointment date:</td>
							<td><input type=text onBlur="validate_date(this,'Appointment Date')" maxlength=10 name=txtClinicAppointDate size=10></td>
						</tr>
						<tr><td colspan="4"><hr noshade size=1></td></tr>
						
					</table>
					<br>
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="4" bgcolor="#dbdbdb"><p><font face=arial><b>Ordered Clinical Notes</td></tr>
						<tr>
							<td  >Date:</td>
							<td><input type=text onBlur="validate_date(this,'Ordered Notes Date')" maxlength=10 name=txtChartDate size=10></td>
							<td >Details:</td>
							<td ><textarea rows=2 cols=60 name=txtChartNote></textarea></td>
						</tr>
						<tr><td colspan="4"><hr noshade size=1></td></tr>
						
					</table>
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="4" bgcolor="#dbdbdb"><p><font face=arial><b>Ordered Images</td></tr>
						<tr>
							<td >Date:</td>
							<td><input type=text onBlur="validate_date(this,'Ordered Image Date')" maxlength=10 name=txtCTDate size=10></td>
							<td >Details:</td>
							<td ><textarea rows=2 cols=60 name=txtCTNote></textarea></td>
						</tr>
						<tr><td colspan="4"><hr noshade size=1></td></tr>
					</table>	
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="4" bgcolor="#dbdbdb"><p><font face=arial><b>Pathology Reports and Tissue for Review</td></tr>
						<tr>
							<td  >Date:</td>
							<td><input type=text onBlur="validate_date(this,'Pathology Reports Date')" maxlength=10 name=txtBxReportDate size=10></td>
							<td  >Details:</td>
							<td ><textarea rows=2 cols=60 name=txtBxReportNote></textarea></td>
						</tr>
						<tr><td colspan="4"><hr noshade size=1></td></tr>
					</table>	
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="4" bgcolor="#dbdbdb"><p><font face=arial><b>Liver Tumor Clinic Outcome</td></tr>
						<tr>
							<td ><textarea rows=4 cols=80 name=txtClassComment></textarea></td>
						</tr>
						<tr><td colspan="4"><hr noshade size=1></td></tr>
					</table>	
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="4" bgcolor="#dbdbdb"><p><font face=arial><b>Multiciplinary Conference</td></tr>
						<tr></tr>
						<tr>
						        <td bgcolor="#dbdbdb" width="20%">Date<font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="40%">Reason</td>
								<td bgcolor="#dbdbdb" width="40%">Comments</td>
						</tr>
						
						<tr>
							<td><input type=text onBlur="validate_date(this,'Conference Date')" maxlength=10 name=txtNewBoardDate size=10></td>
							<td><textarea rows=3 cols=35 name=txtNewReason></textarea></td>
							<td><textarea rows=3 cols=35 name=txtNewComments></textarea></td>
						</tr>
						<tr><td colspan="4"><hr noshade size=1></td></tr>
					</table>	
				<%if  Session("user_id")="mpeccoud" or Session("user_id")="janlt" or Session("user_id")="kimbern" or Session("user_id")="tfm74" then %>
				    		
				<p height=60><Input type="submit" name=btnSubmit value=Submit>
								<Input Type="reset" Value="Reset">
								
								</p>
					    <input type=hidden name=txtHospitalNum value="<%=objRS("HospitalNum")%>">
						<input type=hidden name=txtDOBNum value="<%=objRS("DOB")%>">
						<input type=hidden name=txtLName value="<%=objRS("LastName")%>">
						<input type=hidden name=txtFName value="<%=objRS("FirstName")%>">
						<input type=hidden name=txtMName value="<%=objRS("MiddleName")%>">
						<input type=hidden name=txtOrgan value="Liver">
				<%end If %>		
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

