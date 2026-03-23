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
					Dim objRS1
					Dim objCmd
					Dim objParm2
					Dim ObjRS2
					Dim objParm
					Dim ObjRS
					Dim Counter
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
					
					
					<%
					
					
' *******************************************************************************************************
' * Step3: Display UNOS reportd of a selected hepatology patient
' *******************************************************************************************************
			Set objRS1 =  Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select ReferralDate from Workup where PatientID=" &Request.QueryString("ID")&" and HepatologyOnly=1 ", Oconn, 1, 3
			
			If objRS2("PatientType")="Hepatology" or not objRS1.EOF Then%>
			
			<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><form target="report" action="letterCoverFaxPatient.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
						<td><font face="Arial Black">Patient Fax Cover Sheet</font></td>
							<td></td>
							<td align="right"><input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						<tr><form target="report" action="letterPatient.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form7">
						<td><font face="Arial Black">Patient Address Letter Head</font></td>
							<td></td>
							<td align="right"><input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						<tr><form target="report" action="../wustatus/listPtLabels.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form10">
						<td><font face="Arial Black">Patient only Labels (5162)</font></td>
							<td></td>
							<td align="right"><input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						<tr><form target="report" action="listPtMDsLabels.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form16">
						<td><font face="Arial Black">Patient & Prodivers Labels (5260)</font></td>
							<td></td>
							<td align="right"><input type=submit name=btnSubmit value="View" ID="Submit10"></form></td>
						</tr>
						
						
					</table>
			
			<table border=0 cellpadding="0" cellspacing="0" width="100%" >
						
						
						
						
						<tr><form target="report" action="letterHepPatientNotReachedFU.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form8">
						<td><font face="Arial Black">Letter for Patient Unable to Reach for Follow-up</font></td>
							<td>Referred on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select8">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit8"></form></td>
						</tr>
						</table>
					<%end If		
						'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing		
							
' *******************************************************************************************************
' * Step3: Display letters of a selected nephrology patient
' *******************************************************************************************************
			Set objRS1 =  Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select ReferralDate from Workup where PatientID=" &Request.QueryString("ID")&" and NephrologyOnly=1 ", Oconn, 1, 3
			
			If objRS2("PatientType")="General Nephrology" or not objRS1.EOF Then%>
			<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr><form target="report" action="letterCoverFaxPatient.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form5">
						<td><font face="Arial Black">Patient Fax Cover Sheet</font></td>
							<td></td>
							<td align="right"><input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						<tr><form target="report" action="letterPatient.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form17">
						<td><font face="Arial Black">Patient Address Letter Head</font></td>
							<td></td>
							<td align="right"><input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						<tr><form target="report" action="../wustatus/listPtLabels.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form19">
						<td><font face="Arial Black">Patient only Labels (5162)</font></td>
							<td></td>
							<td align="right"><input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						<tr><form target="report" action="listPtMDsLabels.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form20">
						<td><font face="Arial Black">Patient & Prodivers Labels (5260)</font></td>
							<td></td>
							<td align="right"><input type=submit name=btnSubmit value="View" ID="Submit2"></form></td>
						</tr>
						
						
					</table>
			
			<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						
						<tr><form target="report" action="letterNephPatientNotReached.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form11">
						<td><font face="Arial Black">Letter for Patient Unable to Reach</font></td>
							<td>Referred on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select10">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit11"></form></td>
						</tr>
						<tr><form target="report" action="letterNephPatientNew.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form12">
						<td><font face="Arial Black">Letter for Patient New to UWMC</font></td>
							<td>Referred on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select11">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit12"></form></td>
						</tr>
						<tr><form target="report" action="letterNephPatient.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form13">
						<td><font face="Arial Black">Letter for Patient been at UWMC before</font></td>
							<td>Referred on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select12">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit13"></form></td>
						</tr>
						<tr><form target="report" action="letterNephPatientNoFunding.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form14">
						<td><font face="Arial Black">Letter for Patient No Funding</font></td>
							<td>Referred on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select13">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit14"></form></td>
						</tr>
						<tr><form target="report" action="letterNephPatientNotReachedFU.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form15">
						<td><font face="Arial Black">Letter for Patient Unable to Reach for Follow-up</font></td>
							<td>Referred on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select14">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit15"></form></td>
						</tr>
						</table>
					<%end If		
						'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing								

' *******************************************************************************************************
' * Step1: Display UNOS reports of a selected Recipient
' *******************************************************************************************************
			If objRS2("PatientType")="Tx Patient" Then	%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr><form target="report" action="letterCoverFaxPatient.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form21">
						<td><font face="Arial Black">Patient Fax Cover Sheet</font></td>
							<td></td>
							<td align="right"><input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						<tr><form target="report" action="letterPatient.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form22">
						<td><font face="Arial Black">Patient Address Letter Head</font></td>
							<td></td>
							<td align="right"><input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						<tr><form target="report" action="letterCareEverywhere.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form25">
						<td><font face="Arial Black">Care Everywhere Letter Head</font></td>
							<td></td>
							<td align="right"><input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						<tr><form target="report" action="../wustatus/listPtLabels.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form23">
						<td><font face="Arial Black">Patient only Labels (5162)</font></td>
							<td></td>
							<td align="right"><input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						<tr><form target="report" action="listPtMDsLabels.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form24">
						<td><font face="Arial Black">Patient & Prodivers Labels (5260)</font></td>
							<td></td>
							<td align="right"><input type=submit name=btnSubmit value="View" ID="Submit5"></form></td>
						</tr>
						
						
					</table>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						
						<tr><form target="report" action="letter10DaysWarning.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Pre-Liver Scheduling 10 Days Warning</font></td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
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
						
						<tr><form target="report" action="letterHLAFU.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Pre-op HLA follow-up</font></td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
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

						<tr><form target="report" action="letterStillInterest.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Still Interested in Transplant</font></td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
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
						
						
						
						
						
						<tr><form target="report" action="letterHLA.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">HLA Blood Draw Letter</font></td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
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

						<tr><form target="report" action="letterReviewUpdate.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form34">
						<td><font face="Arial Black" >Kidney Review Update with Testing</font></td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select2">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit19"></form></td>
						</tr>
						<tr><form target="report" action="letterYearlyUpdate.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
						<td><font face="Arial Black" >Kidney Yearly Update with Testing</font></td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select1">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit1"></form></td>
						</tr>
						<tr><form target="report" action="formYearlyUpdate.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form9">
						<td><font face="Arial Black">Letter & Form Kidney Yearly Update</font></td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select9">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit9"></form></td>
						</tr>
						
						
						<tr><form target="report" action="letterLRDScheduled.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Scheduled LRD Transplant on <input type=text name="txtDate" size=9 maxlength=50>
						<br />preop on <input type=text name="txtPreopDate" size=9 maxlength=50></font></td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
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
						
						
						
						
						
						<tr><form target="report" action="letterFUContact.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Follow-up Contact</font></td>
							<td>Transplanted on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate", Oconn, 1, 3
								%>
							<select name=txtTxID>
							<option></option>
							<%
							'Loop through the recordset adding each tx date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" >
							<%=objRS4("TxDate")&" for "%>
							<%If Len(objRS4("LiverType")) then response.write"L "%>
							<%If Len(objRS4("KidneyType")) then response.write"K "%>
							<%If Len(objRS4("PancreasType")) then response.write "P "%>
							tx</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td></td>
						</tr>
						<tr>
							<td colspan="2" align="right">Follow-Up Tx Clinic Appointment Date: <input type=text name="txtFUDate" size=25 maxlength=50>
							Time: <input type=text name="txtFUTime" size=10 maxlength=50>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						
						<tr><form target="report" action="letterFUNeedLabs.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form6">
						<td><font face="Arial Black">Liver Post Tx Follow-up Labs Needed</font></td>
							<td>Transplanted on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate", Oconn, 1, 3
								%>
							<select name=txtTxID ID="Select6">
							<option></option>
							<%
							'Loop through the recordset adding each tx date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" >
							<%=objRS4("TxDate")&" for "%>
							<%If Len(objRS4("LiverType")) then response.write"L "%>
							<%If Len(objRS4("KidneyType")) then response.write"K "%>
							<%If Len(objRS4("PancreasType")) then response.write "P "%>
							tx</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit6"></form></td>
						</tr>
						<tr><form target="report" action="letterFUTransition.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form18">
						<td><font face="Arial Black">LTFU Transitioning Letter</font>
						    To:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from Employees Where Job='Nurse' and Inactive=0 Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<select name=txtNurseID ID="Select15">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("EmployeeID")%>" >
							<%=objRS4("EmployFName")&" "& objRS4("EmployLName")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>

							</select></td>
							<td>Transplanted on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate", Oconn, 1, 3
								%>
							<select name=txtTxID ID="Select7">
							<option></option>
							<%
							'Loop through the recordset adding each tx date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" >
							<%=objRS4("TxDate")&" for "%>
							<%If Len(objRS4("LiverType")) then response.write"L "%>
							<%If Len(objRS4("KidneyType")) then response.write"K "%>
							<%If Len(objRS4("PancreasType")) then response.write "P "%>
							tx</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit7"></form></td>
						</tr>
						<tr><form target="report" action="letterLTFUAddLabs.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form3">
						<td colspan="2"><font face="Arial Black">LTFU Add Labs to Standing Labs</font>
							Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select4">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							<br /><input type=radio name="txtAddLabs" value=1 CHECKED>Add to next lab draw
							<br /><input type=radio name="txtAddLabs" value=2 >Use for next lab draw
							<br /><input type=radio name="txtAddLabs" value=3 >Use for next lab draw in <input type=text name="txtLabweeks"  size=5 > weeks.
							</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit3"></form></td>
						</tr>
						<tr><form target="report" action="letterMonthAnnivPatient.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Liver Anniversary Courtesy Reminder</font></td>
							<td></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="letterMonthAnnivPatientGH.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Liver Anniversary Courtesy Reminder - Kaiser Permanente</font></td>
							<td></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="letterFUDueLabs.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form4">
						<td><font face="Arial Black">KP Post Tx Labs Due/Overdue</font></td>
							<td colspan="2" align="right">Transplanted on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate", Oconn, 1, 3
								%>
							<select name=txtTxID ID="Select3">
							<option></option>
							<%
							'Loop through the recordset adding each tx date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" >
							<%=objRS4("TxDate")&" for "%>
							<%If Len(objRS4("LiverType")) then response.write"L "%>
							<%If Len(objRS4("KidneyType")) then response.write"K "%>
							<%If Len(objRS4("PancreasType")) then response.write "P "%>
							tx</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select><input type=submit name=btnSubmit value="View and Add Communication" ID="Submit4"></form></td>
						</tr>
					</table>
		<%
' *******************************************************************************************************
' * Step2: Display letters of a selected Donor
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" Then	%>
				<table border=0 cellpadding="0" cellspacing="0" width="100%">
			
						
						<tr><form target="report" action="letterDonorMedRecord.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
			<td><font face="Arial Black">Medical Record Follow-up</font></td>
							<td>Referred on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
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
						
						<tr><form target="report" action="letterDonorSmoking.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Smoking issue</font></td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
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

						
					<tr><form target="report" action="letterDonorDenial.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Committee Denial</font></td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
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
						<tr><form target="report" action="letterDonorXMatch.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Donor Positive Crossmatch</font></td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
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
						<tr><form target="report" action="letterDonorBloodType.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>

						<td><font face="Arial Black">Incompatible Blood Type</font></td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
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
                        <tr><form target="report" action="letterDonorTestResult.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
                            <td><font face="Arial Black">Post-op Test Result</font></td>
							<td>Referred on:<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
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

						
					</table>
<%' *******************************************************************************************************
' * Step3: Display UNOS reportd of a selected Outside Tx just follow-up at UWMC
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Outside Tx" Then	%>
			<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr><form target="report" action="letterCoverFaxPatient.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form26">
						<td><font face="Arial Black">Patient Fax Cover Sheet</font></td>
							<td></td>
							<td align="right"><input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						<tr><form target="report" action="letterPatient.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form27">
						<td><font face="Arial Black">Patient Address Letter Head</font></td>
							<td></td>
							<td align="right"><input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						<tr><form target="report" action="letterCareEverywhere.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form35">
						<td><font face="Arial Black">Care Everywhere Letter Head</font></td>
							<td></td>
							<td align="right"><input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						
						<tr><form target="report" action="../wustatus/listPtLabels.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form28">
						<td><font face="Arial Black">Patient only Labels (5162)</font></td>
							<td></td>
							<td align="right"><input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						<tr><form target="report" action="listPtMDsLabels.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form29">
						<td><font face="Arial Black">Patient & Prodivers Labels (5260)</font></td>
							<td></td>
							<td align="right"><input type=submit name=btnSubmit value="View" ID="Submit17"></form></td>
						</tr>
						
						
					</table>
			
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form target="report" action="letterLiverFU.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">3 months Liver Follow-up with T-Tube</font></td>
							<td>Transplanted on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate", Oconn, 1, 3
								%>
							<select name=txtTxID>
							<option></option>
							<%
							'Loop through the recordset adding each tx date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" >
							<%=objRS4("TxDate")&" for "%>
							<%If Len(objRS4("LiverType")) then response.write"L "%>
							<%If Len(objRS4("KidneyType")) then response.write"K "%>
							<%If Len(objRS4("PancreasType")) then response.write "P "%>
							tx</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td></td>
						<tr>
							<td colspan="2" align="right">Date: <input type=text name="txtDate1" size=18 maxlength=50> Time: <input type=text name="txtTime1" size=8 maxlength=50> Appoint: <Select name=txtAppoint1 >
											<Option >
											<Option >Blood Draw & Urine Collection
											<Option >T-tube Cholangiogram
											<Option >Abdominal Ultrasound
											<Option >Liver Biopsy & T-tube removal
											</Select>
							<br>Time: <input type=text name="txtTime2" size=8 maxlength=50> Appoint: <Select name=txtAppoint2 >
											<Option >
											<Option >Blood Draw & Urine Collection
											<Option >T-tube Cholangiogram
											<Option >Abdominal Ultrasound
											<Option >Liver Biopsy & T-tube removal
											</Select>
							<br>Time: <input type=text name="txtTime3" size=8 maxlength=50> Appoint: <Select name=txtAppoint3 >
											<Option >
											<Option >Blood Draw & Urine Collection
											<Option >T-tube Cholangiogram
											<Option >Abdominal Ultrasound
											<Option >Liver Biopsy & T-tube removal
											</Select>
							<br>Time: <input type=text name="txtTime4" size=8 maxlength=50> Appoint: <Select name=txtAppoint4 >
											<Option >
											<Option >Blood Draw & Urine Collection
											<Option >T-tube Cholangiogram
											<Option >Abdominal Ultrasound
											<Option >Liver Biopsy & T-tube removal
											</Select>
							<br>Date: <input type=text name="txtDate5" size=18 maxlength=50> Time: <input type=text name="txtTime5" size=8 maxlength=50> Appoint: Transplant Services Clinic Appointm
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="letterTransjugLiverFU.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Liver Follow-up with Transjugular Liver Bx</font></td>
							<td>Transplanted on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate", Oconn, 1, 3
								%>
							<select name=txtTxID>
							<option></option>
							<%
							'Loop through the recordset adding each tx date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" >
							<%=objRS4("TxDate")&" for "%>
							<%If Len(objRS4("LiverType")) then response.write"L "%>
							<%If Len(objRS4("KidneyType")) then response.write"K "%>
							<%If Len(objRS4("PancreasType")) then response.write "P "%>
							tx</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td></td>
						</tr>
						<tr>
							<td colspan="2" align="right">Date: <input type=text name="txtDate1" size=18 maxlength=50> Time: <input type=text name="txtTime1" size=8 maxlength=50> Appoint: <Select name=txtAppoint1 >
											<Option >
											<Option >Blood Draw & Urine Collection
											<Option >Chest X-ray
											<Option >Abdominal Ultrasound
											<Option >Transjugular Liver Biopsy
											</Select>
							<br>Time: <input type=text name="txtTime2" size=8 maxlength=50> Appoint: <Select name=txtAppoint2 >
											<Option >
											<Option >Blood Draw & Urine Collection
											<Option >Chest X-ray
											<Option >Abdominal Ultrasound
											<Option >Transjugular Liver Biopsy
											</Select>
							<br>Time: <input type=text name="txtTime3" size=8 maxlength=50> Appoint: <Select name=txtAppoint3 >
											<Option >
											<Option >Blood Draw & Urine Collection
											<Option >Chest X-ray
											<Option >Abdominal Ultrasound
											<Option >Transjugular Liver Biopsy
											</Select>
							<br>Time: <input type=text name="txtTime4" size=8 maxlength=50> Appoint: <Select name=txtAppoint4 >
											<Option >
											<Option >Blood Draw & Urine Collection
											<Option >Chest X-ray
											<Option >Abdominal Ultrasound
											<Option >Transjugular Liver Biopsy
											</Select>
							<br>Date: <input type=text name="txtDate5" size=18 maxlength=50> Time: <input type=text name="txtTime5" size=8 maxlength=50> Appoint: Transplant Services Clinic Appointm
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="letterLiverBxFU.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Liver Follow-up with Liver Bx</font></td>
							<td>Transplanted on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate", Oconn, 1, 3
								%>
							<select name=txtTxID>
							<option></option>
							<%
							'Loop through the recordset adding each tx date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" >
							<%=objRS4("TxDate")&" for "%>
							<%If Len(objRS4("LiverType")) then response.write"L "%>
							<%If Len(objRS4("KidneyType")) then response.write"K "%>
							<%If Len(objRS4("PancreasType")) then response.write "P "%>
							tx</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td></td>
						</tr>
						<tr>
							<td colspan="2" align="right">Date: <input type=text name="txtDate1" size=18 maxlength=50> Time: <input type=text name="txtTime1" size=8 maxlength=50> Appoint: <Select name=txtAppoint1 >
											<Option >
											<Option >Blood Draw & Urine Collection
											<Option >Chest X-ray
											<Option >Ultrasound and Liver Biopsy
											</Select>
							<br>Time: <input type=text name="txtTime2" size=8 maxlength=50> Appoint: <Select name=txtAppoint2 >
											<Option >
											<Option >Blood Draw & Urine Collection
											<Option >Chest X-ray
											<Option >Ultrasound and Liver Biopsy
											</Select>
							<br>Time: <input type=text name="txtTime3" size=8 maxlength=50> Appoint: <Select name=txtAppoint3 >
											<Option >
											<Option >Blood Draw & Urine Collection
											<Option >Chest X-ray
											<Option >Ultrasound and Liver Biopsy
											</Select>
							<br>Date: <input type=text name="txtDate5" size=18 maxlength=50> Time: <input type=text name="txtTime5" size=8 maxlength=50> Appoint: Transplant Services Clinic Appoint
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="letterLiverAngioFU.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Liver Follow-up with Angio Procedure</font></td>
							<td>Transplanted on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate", Oconn, 1, 3
								%>
							<select name=txtTxID>
							<option></option>
							<%
							'Loop through the recordset adding each tx date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" >
							<%=objRS4("TxDate")&" for "%>
							<%If Len(objRS4("LiverType")) then response.write"L "%>
							<%If Len(objRS4("KidneyType")) then response.write"K "%>
							<%If Len(objRS4("PancreasType")) then response.write "P "%>
							tx</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td></td>
						</tr>
						<tr>
							<td colspan="2" align="right">Date: <input type=text name="txtDate1" size=18 maxlength=50> Time: <input type=text name="txtTime1" size=8 maxlength=50> Appoint: <Select name=txtAppoint1 >
											<Option >
											<Option >Blood Draw
											<Option >Angio Procedure
											</Select>
							<br>Time: <input type=text name="txtTime2" size=8 maxlength=50> Appoint: <Select name=txtAppoint2 >
											<Option >
											<Option >Blood Draw
											<Option >Angio Procedure
											</Select>
							<br>Date: <input type=text name="txtDate5" size=18 maxlength=50> Time: <input type=text name="txtTime5" size=8 maxlength=50> Tx Services Clinic Appointment
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="letterDexa.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Dexa Scan Appointment</font></td>
							<td>Transplanted on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate", Oconn, 1, 3
								%>
							<select name=txtTxID>
							<option></option>
							<%
							'Loop through the recordset adding each tx date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" >
							<%=objRS4("TxDate")&" for "%>
							<%If Len(objRS4("LiverType")) then response.write"L "%>
							<%If Len(objRS4("KidneyType")) then response.write"K "%>
							<%If Len(objRS4("PancreasType")) then response.write "P "%>
							tx</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td></td>
						</tr>
						<tr>
							<td colspan="2" align="right">On Date: <input type=text name="txtDexaDate" size=25 maxlength=50>
							Time: <input type=text name="txtDexaTime" size=9 maxlength=50>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="letterFUContact.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Follow-up Contact</font></td>
							<td>Team:

							<select name=txtTeam>
							<option></option>
							<option value="Kidney/Pancreas" >Kidney/Pancreas</option>
							<option value="Liver" >Liver</option>
							</select></td>
							<td></td>
						</tr>
						<tr>
							<td colspan="2" align="right">Follow-Up Tx Clinic Appointment Date: <input type=text name="txtFUDate" size=25 maxlength=50>
							Time: <input type=text name="txtFUTime" size=10 maxlength=50>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						<tr><form target="report" action="letterFUNoResponse.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Follow-up No Response</font></td>
							<td>Team:

							<select name=txtTeam>
							<option></option>
							<option value="Kidney/Pancreas" >Kidney/Pancreas</option>
							<option value="Liver" >Liver</option>
							</select></td>
							<td><input type=submit name=btnSubmit value="View"></form></td>
						</tr>
						

					</table>

		<%Else%>
    <table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr><form target="report" action="letterCoverFaxPatient.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form30">
						<td><font face="Arial Black">Patient Fax Cover Sheet</font></td>
							<td></td>
							<td align="right"><input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						<tr><form target="report" action="letterPatient.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form31">
						<td><font face="Arial Black">Patient Address Letter Head</font></td>
							<td></td>
							<td align="right"><input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						<tr><form target="report" action="../wustatus/listPtLabels.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form32">
						<td><font face="Arial Black">Patient only Labels (5162)</font></td>
							<td></td>
							<td align="right"><input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						<tr><form target="report" action="listPtMDsLabels.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form33">
						<td><font face="Arial Black">Patient & Prodivers Labels (5260)</font></td>
							<td></td>
							<td align="right"><input type=submit name=btnSubmit value="View" ID="Submit18"></form></td>
						</tr>
						
						
					</table>
		<table border=0 cellpadding="0" cellspacing="0" width="100%">
		<tr><form target="report" action="letterSurgery.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<td><font face="Arial Black">Non-Tx Surgery</font></td>
							<td align="right">
							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from Employees Where Job='PCC' Order by EmployFName, EmployLName", Oconn, 1, 3
								%>
							PCC:<select name=txtPCC>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value=<%=objRS1("EmployeeID")%>><%=Left(objRS1("EmployFName"),1)&""&Left(objRS1("EmployLName"),1)%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select>
							LOS planned: <input type=text name="txtLOS" size=40 maxlength=150></td>
							<td></td>
		</tr>
		<tr>
						<td colspan="2" align="right">
							<table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td>Appointment:</td>
								<td>Date:</td>
								<td>Time:</td>
								<td>Place:</td>
							</tr>
							<tr><td><Select name=txtAppoint1 >
											<Option >
											<Option >Visit with the surgeon
											<Option value="Check into the hospital for surgery">Check into the hospital
											<option>Surgery
											<option>Visit after surgery
											<option> Visit to prepare for anesthesia
											</Select></td>
								<td><input type=text name="txtDate1" size=10 maxlength=50></td>
								<td><input type=text name="txtTime1" size=8 maxlength=50></td>
								<td><Select name=txtPlace1 >
											<Option >
											<Option value="Transplant Services Clinic - 3rd floor">Transplant Services Clinic
											<Option value="Admitting Office - 3rd floor">Admitting Office
											<option>UWMC Operating Room
											<option value="Pre-Surgery Clinic will call you with instructions">Pre-Surgery Clinic will call
											<option value="Pre-Surgery Clinic - NE210 across from Emergency Room">Pre-Surgery Clinic
											</Select></td>
							</tr>
							<tr><td><Select name=txtAppoint2 >
											<Option >
											<Option >Visit with the surgeon
											<Option value="Check into the hospital for surgery">Check into the hospital
											<option>Surgery
											<option>Visit after surgery
											<option> Visit to prepare for anesthesia
											</Select></td>
								<td><input type=text name="txtDate2" size=10 maxlength=50></td>
								<td><input type=text name="txtTime2" size=8 maxlength=50></td>
								<td><Select name=txtPlace2>
											<Option >
											<Option value="Transplant Services Clinic - 3rd floor">Transplant Services Clinic
											<Option value="Admitting Office - 3rd floor">Admitting Office
											<option>UWMC Operating Room
											<option value="Pre-Surgery Clinic will call you with instructions">Pre-Surgery Clinic will call
											<option value="Pre-Surgery Clinic - NE210 across from Emergency Room">Pre-Surgery Clinic
											</Select></td>
							</tr>
							<tr><td><Select name=txtAppoint3>
											<Option >
											<Option >Visit with the surgeon
											<Option value="Check into the hospital for surgery">Check into the hospital
											<option>Surgery
											<option>Visit after surgery
											<option> Visit to prepare for anesthesia
											</Select></td>
								<td><input type=text name="txtDate3" size=10 maxlength=50></td>
								<td><input type=text name="txtTime3" size=8 maxlength=50></td>
								<td><Select name=txtPlace3 >
											<Option >
											<Option value="Transplant Services Clinic - 3rd floor">Transplant Services Clinic
											<Option value="Admitting Office - 3rd floor">Admitting Office
											<option>UWMC Operating Room
											<option value="Pre-Surgery Clinic will call you with instructions">Pre-Surgery Clinic will call
											<option value="Pre-Surgery Clinic - NE210 across from Emergency Room">Pre-Surgery Clinic
											</Select></td>
							</tr>
							<tr><td><Select name=txtAppoint4>
											<Option >
											<Option >Visit with the surgeon
											<Option value="Check into the hospital for surgery">Check into the hospital
											<option>Surgery
											<option>Visit after surgery
											<option> Visit to prepare for anesthesia
											</Select></td>
								<td><input type=text name="txtDate4" size=10 maxlength=50></td>
								<td><input type=text name="txtTime4" size=8 maxlength=50></td>
								<td><Select name=txtPlace4>
											<Option >
											<Option value="Transplant Services Clinic - 3rd floor">Transplant Services Clinic
											<Option value="Admitting Office - 3rd floor">Admitting Office
											<option>UWMC Operating Room
											<option value="Pre-Surgery Clinic will call you with instructions">Pre-Surgery Clinic will call
											<option value="Pre-Surgery Clinic - NE210 across from Emergency Room">Pre-Surgery Clinic
											</Select></td>
							</tr>
							<tr><td><Select name=txtAppoint5 >
											<Option >
											<Option >Visit with the surgeon
											<Option value="Check into the hospital for surgery">Check into the hospital
											<option>Surgery
											<option>Visit after surgery
											<option> Visit to prepare for anesthesia
											</Select></td>
								<td><input type=text name="txtDate5" size=10 maxlength=50></td>
								<td><input type=text name="txtTime5" size=8 maxlength=50></td>
								<td><Select name=txtPlace5>
											<Option >
											<Option value="Transplant Services Clinic - 3rd floor">Transplant Services Clinic
											<Option value="Admitting Office - 3rd floor">Admitting Office
											<option>UWMC Operating Room
											<option value="Pre-Surgery Clinic will call you with instructions">Pre-Surgery Clinic will call
											<option value="Pre-Surgery Clinic - NE210 across from Emergency Room">Pre-Surgery Clinic
											</Select></td>
							</tr>
							<tr><td><input type=text name="txtAppoint6" size=30 maxlength=50></td>
								<td><input type=text name="txtDate6" size=10 maxlength=50></td>
								<td><input type=text name="txtTime6" size=8 maxlength=50></td>
								<td><input type=text name="txtPlace6" size=26 maxlength=50></td>
							</tr>
							<tr><td><input type=text name="txtAppoint7" size=30 maxlength=50></td>
								<td><input type=text name="txtDate7" size=10 maxlength=50></td>
								<td><input type=text name="txtTime7" size=8 maxlength=50></td>
								<td><input type=text name="txtPlace7" size=26 maxlength=50></td>
							</tr>
							</table>
				<td><input type=submit name=btnSubmit value="View"></form></td>
		</tr>
		</table>
		<%End If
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

