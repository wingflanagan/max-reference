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
			


	<SCRIPT LANGUAGE="JavaScript">


<!-- // Nannette Thacker http://www.shiningstar.net 
function confirmSubmit() 
{ 
var agree=confirm("Do not leave this Procedure without Saving.\n Are you sure you wish to go there?"); 
if (agree) 
	return true ; 
else 
	return false ; 
} 
// -->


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
		if (emptyvalidation(txtServiceDate,"The Service Date is empty")==false) {txtServiceDate.focus(); return false;};
		}
		}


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
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput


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
				<%


' *
' *******************************************************************************************************
' * Step1: Display the Add Procedure data of a selected patient from Other Procedure Screen
' *******************************************************************************************************
	%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form onsubmit="return formvalidation(this)" action="Procedure.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Add">
							</td>

							<td><p>Service Date <font color="Red">*</font>: <input type=text name=txtServiceDate size=10 onBlur="validate_date(this,'Service Date')" maxlength=10></p></td>

					</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="15%"><p><font face="Arial Black">Surgical</font></p></td>
							<td width="8%" bgcolor="#dbdbdb">MD #1:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings where Inactive=0 ORDER BY Name", Oconn, 1, 3
								%>
							<td width="17%"><select name=cboUPIN1>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>">
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							
							<td width="60%"><input type=radio name=txtAttendingPresent value=1 > Present and
							<input type=radio name=txtAttendingPresent value=0 > immediately available for this operation including the key and critical portions</td>
							</tr>
							<tr></tr>
							<tr>
							<td ><p><font face="Arial Black">Team</font></p></td>
							<td  bgcolor="#dbdbdb">MD #2:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings where Inactive=0 ORDER BY Name", Oconn, 1, 3
								%>
							<td width="22%"><select name=cboUPIN2>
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
							<td><input type=checkbox name="txtScrubbed1" value=1 >Assisted due to lack of qualified resident</td>
							</tr>
							<tr></tr>
							<tr><td></td>
							<td width="8%" bgcolor="#dbdbdb">MD #3:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings where Inactive=0 ORDER BY Name", Oconn, 1, 3
								%>
							<td width="22%"><select name=cboUPIN3>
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
							<td><input type=checkbox name="txtScrubbed2" value=1 ID="Checkbox2">Assisted due to lack of qualified resident</td>

						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" >Fellow:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees where Job='Fellow'", Oconn, 1, 3
								%>
							<td><select name=cboFellow>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("EmployLName")%>" >
							<%=objRS3("EmployLName")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td><input type=checkbox name="txtScrubbed3" value=1 ID="Checkbox3">Assisted due to lack of qualified resident</td>
							</tr>
							<tr></tr>
							<tr><td></td>
							<td bgcolor="#dbdbdb" >Residents:</td>
							<td colspan="2"><input type=text name=txtResidents size=40 maxlength=50></td>
						
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" >Other:</td>
							<td colspan="2">
							<input type=text name=txtAssistant size=40 maxlength=50></td>
						</tr>

					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%"><p><font face="Arial Black">Pre-op Diagnosis</font></p></td>
							<td width="22%" bgcolor="#dbdbdb">Primary diagnosis:</td>
							<td width="65%"><input type=text name=txtPrimDx size=40 maxlength=50></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" >Secondary diagnosis:</td>
							<td ><input type=text name=txtSecDx size=40 maxlength=50></td>
						</tr>
						<tr></tr>
						<tr>
							<td width="13%"><p><font face="Arial Black">Post-op Diagnosis</font></p></td>
							<td width="22%" bgcolor="#dbdbdb">Primary diagnosis:</td>
							<td width="65%"><input type=text name=txtPostPrimDx size=40 maxlength=50 ID="Text1"></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" >Secondary diagnosis:</td>
							<td ><input type=text name=txtPostSecDx size=40 maxlength=50 ID="Text2"></td>
						</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%"><p><font face="Arial Black">Procedures</font></p></td>
							<td width="18%" bgcolor="#dbdbdb">Procedure #1:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY Code", Oconn, 1, 3
								%>
							<td width="69%"><select name=txtProc1>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Code")%>">
							<%=objRS3("CPT")%></option>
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
							<td ></td>
							<td bgcolor="#dbdbdb" >Procedure #2:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY Code", Oconn, 1, 3
								%>
							<td><select name=txtProc2>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Code")%>">
							<%=objRS3("CPT")%></option>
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
							<td ></td>
							<td bgcolor="#dbdbdb" >Procedure #3:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY Code", Oconn, 1, 3
								%>
							<td><select name=txtProc3>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Code")%>">
							<%=objRS3("CPT")%></option>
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
							<td ></td>
							<td bgcolor="#dbdbdb" >Procedure #4:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY Code", Oconn, 1, 3
								%>
							<td><select name=txtProc4>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Code")%>">
							<%=objRS3("CPT")%></option>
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
							<td></td>
							<td colspan="2" >Start Time: <input type=text name=txtStartTime size=8 maxlength=50 >
															Stop Time: <input type=text name=txtEndTime size=8 maxlength=50 ></td>
						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb" >Type of Incision:</td>
							<td><input type=text name=txtIncision size=44 maxlength=50 ID="Text3"></td>

						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb" >Other procedures:</td>
							<td><textarea rows=2 cols=40 name=txtOther></textarea></td>

						</tr>
						<tr></tr>
						<tr>
							<td><p><font face="Arial Black">Anesthesia</font></p></td>
							<td colspan="2">
						
							<input type=radio name=txtAnesthesia value="General endotracheal" ID="Radio1">General endotracheal
										<input type=radio name=txtAnesthesia value=LMA ID="Radio2">LMA
										<input type=radio name=txtAnesthesia value="Monitored anesthesia care" ID="Radio3">Monitored anesthesia care
									
							</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2">
						
							Other:<input type=text name=txtOtherAnesthesia size=44 maxlength=50 ID="Text6">			
							</td>
						</tr>	
						<tr></tr>
						
						<tr>
							<td><p><font face="Arial Black">Findings</font></p></td>
						</tr>
						<tr><td></td>
							<td colspan="2"><textarea rows=4 cols=60 name=txtFindings ID="Textarea1"></textarea></td>
						</tr>
						<tr></tr>
						<tr>
							<td><p><font face="Arial Black">Estimated Blood Loss</font></p></td>
							
							<td colspan="2"><input type=text name=txtBloodLoss size=44 maxlength=50  ID="Text4">	</td>
						</tr>
						<tr></tr>
						<tr>
							<td><p><font face="Arial Black">Urine Output</font></p></td>
							<td colspan="2"><textarea rows=2 cols=40 name=txtUrineOP ID="Textarea2"></textarea></td>
						</tr>
						<tr></tr>
						<tr>
							<td><p><font face="Arial Black">Volume Replacements</font></p></td>
							<td bgcolor="#dbdbdb">Crystalloid:</td>
							<td><input type=text name=txtCrystalloid size=20 maxlength=50  ID="Text5"></td>
						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Albumin:</td>
							<td><input type=text name=txtAlbumin size=20 maxlength=50  ID="Text7"></td>
						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Blood Products:</td>
							<td><input type=text name=txtBlood size=20 maxlength=50  ID="Text8"></td>
						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Other:</td>
							<td><input type=text name=txtOtherVolume size=20 maxlength=50  ID="Text9"></td>
						</tr>
						<tr></tr>
						<tr>
							<td><p><font face="Arial Black">Specimen(s)</font></p></td>
							
							<td colspan="2"><input type=text name=txtSpecimen size=44 maxlength=50  ID="Text10">	</td>
						</tr>
						<tr></tr>
						<tr>
							<td><p><font face="Arial Black">Drains</font></p></td>
							
							<td colspan="2"><input type=text name=txtDrains size=44 maxlength=50  ID="Text11">	</td>
						</tr>
						<tr></tr>
						<tr>
							<td><p><font face="Arial Black">Other Considerations</font></p></td>
							<td bgcolor="#dbdbdb">Complications:</td>
							<td colspan="2"><textarea rows=2 cols=50 name=txtComplication ID="Textarea4"></textarea></td>
						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Instructions:</td>
							<td ><textarea rows=2 cols=50 name=txtInstruction ID="Textarea5"></textarea></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" >Location:</td>
							<td>
							<input type=radio name=txtLocation value=UWMC >UWMC
										<input type=radio name=txtLocation value=CHMC >CHMC
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td colspan="2">Unusual services<input type=checkbox name=chkUnusual value=1
										 ID="Checkbox1">

							</td>
						</tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" >In/Out patient:</td>
							<td>
							<input type=radio name=txtInOut value=In>In
										<input type=radio name=txtInOut value=Out >Out
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Notes:</td>
							<td ><textarea rows=4 cols=50 name=txtNotes ID="Textarea3"></textarea></td>
						</tr>
					</table>

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					strSQL = "Select  TxID, ReferralID,TxDate, ExtraVesselUsed  from Transplants where (PatientID =" & Request.QueryString("ID")&") order by TxDate desc "
					'Open the recordset getting the details
					objRS1.Open strSQL, Oconn, 1, 3
					If not objRS1.EOF  then%>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="15%"><p><font face="Arial Black">Extra Donor Vessels</font></p></td>
							<td width="30%" bgcolor="#dbdbdb">Extra Donor Vessels Used?</td>
							<td width="55%" align="right"><input type=radio name=txtExtraVesselUsed value="No" > No
						<input type=radio name=txtExtraVesselUsed value="Yes, sent by OPO" > Yes, sent by OPO
						<input type=radio name=txtExtraVesselUsed value="Yes, from Storage" > Yes, from Storage
						<BR> (select vessel in <a href="../transplant/storedVessel.asp?Referral=<%=objRS1("ReferralID")%>&ID=<%=Request.QueryString ("ID")%>&Tx=<%=objRS1("TxID")%>" onclick="return confirmSubmit()">extra donor vessels screen</a>)
					</td>
						
					</table>
					<%End IF
					objRS1.Close
					Set objRS1 = Nothing%>
					<hr>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td><input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset"></form></td>

						</tr>
					</table>

	<%

		'Close and dereference database objects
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

