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
		if (emptyvalidation(txtNewVisitDate,"The Visit Date is empty")==false) {txtNewVisitDate.focus(); return false;};
		if (txtNewProgram.selectedIndex == 0) {alert('The Program is empty'); txtNewProgram.focus(); return false;};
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
					
					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					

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

			If Request.Form("Action") = "Update" Then

				'Set required variables
				adCmdText = 1

				If Len(Request.Form("txtNewVisitDate"))>0 Then
					If objRS2("PatientType")="Tx Patient" or objRS2("PatientType")="Outside Tx" Then
						

							'Start building the SQL string
							strInsert = "Insert into FUVisits (PatientID"
							strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

							strInsert = strInsert & ", VisitDate"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewVisitDate"))&"' "
							
							strInsert = strInsert & ", VisitType"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewVisitType"))&"' "

							strInsert = strInsert & ", Program"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewProgram"))&"' "
							strInsert = strInsert & ", Center"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewCenter"))&"' "
							
							strInsert = strInsert & ", FunctionStatus "
							strValues = strValues &", '" &Cstr(Request.Form("txtFunctionStatus")) & "' "
                           
                            If Len(Request.Form("cboProviderID"))>0 Then
                            strInsert = strInsert & ", PhysicianID"
                            strValues = strValues &", "&CInt(Request.Form("cboProviderID"))& " "
							End If
							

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

													


						Elseif objRS2("PatientType")="Donor" Then
						
						
							Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From DonorClinical Where DonorPatientID="&Request.QueryString("ID")&"  order by ReferralID Desc " , oConn, 1, 3


							'Start building the SQL string
							strInsert = "Insert into FUVisits (PatientID"
							strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

							strInsert = strInsert & ", VisitDate"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewVisitDate"))&"' "

							strInsert = strInsert & ", Program"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewProgram"))&"' "
							
							strInsert = strInsert & ", VisitType"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewVisitType"))&"' "
							
							strInsert = strInsert & ", Center"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewCenter"))&"' "
							
							strInsert = strInsert & ", FunctionStatus "
							strValues = strValues &", '" &Cstr(Request.Form("txtFunctionStatus")) & "' "
							
							If Len(Request.Form("cboProviderID"))>0 Then
                            strInsert = strInsert & ", PhysicianID"
                            strValues = strValues &", "&CInt(Request.Form("cboProviderID"))& " "
							End If


							If not objRS1.EOF  Then
							    if Len(objRS1("ftHeight"))>0 then
								strInsert = strInsert & ", ftHeight"
								strValues = strValues &", "& objRS1("ftHeight")
								End If
							End If

							If not objRS1.EOF  Then
							    If Len(objRS1("inHeight"))>0 then
								strInsert = strInsert & ", inHeight"
								strValues = strValues &", "& objRS1("inHeight")
								End If
							End If	
							If not objRS1.EOF  Then
							    If Len(objRS1("cmHeight"))>0 then
								strInsert = strInsert & ", cmHeight"
								strValues = strValues &", "& objRS1("cmHeight")
								End If
							End If	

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

							'Close and dereference database objects
									objRS1.Close
									Set objRS1 = Nothing
								
								
							
								
									
						End If
				End If

			End If
			
			If Request.Form("Action") = "Edit" Then

				'Set required variables
				adCmdText = 1

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from FUVisits where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

				Do While not objRS1.EOF
				
				    If Request.Form("btnSubmit"&objRS1("VisitID"))="Save"  then
					
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE FUVisits SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					strSQL = strSQL & ", VisitType = '"& Cstr(Request.Form("txtVisitType"&objRS1("VisitID")))&"'"
                    strSQL = strSQL & ", PhysicianID = '"& Cstr(Request.Form("cboProviderID"&objRS1("VisitID")))&"'"
					strSQL = strSQL & ", Program = '"& Cstr(Request.Form("txtProgram"&objRS1("VisitID")))&"'"
                    strSQL = strSQL & ", Center = '"& Cstr(Request.Form("txtCenter"&objRS1("VisitID")))&"'"
                    strSQL = strSQL & ", FunctionStatus = '"& Cstr(Request.Form("txtFunctionStatus"&objRS1("VisitID")))&"'"

					'Set the Where clause
					strSQL = strSQL & " Where (VisitID =" & objRS1("VisitID")&") "

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strSQL
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing
					
					End If
					
					objRS1.MoveNext
					Loop

				objRS1.Close
				Set objRS1 = Nothing
				
				End If


					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qFUVisit"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDPatient"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					objRS.Close
					Set objRS = Nothing

					Set objRS = Server.CreateObject("ADODB.recordset")
					Set objRS = objCmd3.Execute
					%>
					<p>Organ(s) Transplanted:
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Transplants Where PatientID="&Request.QueryString("ID")&"  order by TxDate " , oConn, 1, 3%>

							<%Do While Not objRS1.EOF%>
							<%If Len(objRS1("KidneyType"))>0 Then Response.Write"<br>on "&objRS1("TxDate")&": "&objRS1("KidneyType")&" kidney transplant"%>
							<%If Len(objRS1("PancreasType"))>0 Then Response.Write"<br>on "&objRS1("TxDate")&": "&objRS1("PancreasType")&" pancreas transplant"%>
							<%If Len(objRS1("LiverType"))>0 Then Response.Write"<br>on "&objRS1("TxDate")&": "&objRS1("LiverType")&" liver transplant"%>
                            <%If Len(objRS1("IntestineType"))>0 Then Response.Write"<br>on "&objRS1("TxDate")&": "&objRS1("IntestineType")&" intestine transplant"%>
							<%objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
					<br><br>List of Follow-up Visits</p>
					
					<Table border=1 >
                
							<th  bgcolor="#dbdbdb" align="center">Visit Date <font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Program <font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Visit Type <font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Follow-up care provided by</th>
							<th bgcolor="#dbdbdb" align="center">Physician</th>
							<th bgcolor="#dbdbdb" align="center">Functional Status (only for 5 years and prior followup):</th>
							<th bgcolor="#dbdbdb" ></th>

						<form   action="followup.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">

						<TR>
							<TD align="center"><input type=text name=txtNewVisitDate onBlur="validate_date(this,'Visit Date')" maxlength=10  size=9></TD>
							<TD align="center"><Select name=txtNewProgram>
											<%if objRS2("PatientType")="Donor" Then %>
											<Option value="Donor">Donor
											<%else %>
											<Option value="">
											<Option value="Kidney">Kidney
											<Option value="Kidney&Pancreas">Kidney&Pancreas
											<Option value="Liver">Liver
											<Option value="Pancreas">Pancreas
											<Option value="Intestine">Intestine
											<%end if %>
											</Select></TD>
							<TD align="center"><Select name=txtNewVisitType>
											<%if objRS2("PatientType")="Donor" Then %>
											<option value="">
											<Option >6 months followup
											<Option >1 year followup
											<Option >2 years followup
											<%Else%>
											<option value="">
											<Option >6 months followup
											<Option >1 year followup
											<Option >2 years followup
											<Option >3 years followup
											<Option >4 years followup
											<Option >5 years followup
											<Option >6 years followup
											<Option >7 years followup
											<Option >8 years followup
											<Option >9 years followup
											<Option >10 years followup
											<Option >11 years followup
											<Option >12 years followup
											<Option >13 years followup
											<Option >14 years followup
											<Option >15 years followup
											<Option >16 years followup
											<Option >17 years followup
											<Option >18 years followup
											<Option >19 years followup
											<Option >20 years followup
											<Option >21 years followup
											<Option >22 years followup
											<Option >23 years followup
											<Option >24 years followup
											<Option >25 years followup
											<%end if %>
											
											</Select></TD>				
							<TD align="center"><Select name=txtNewCenter>
											<Option value="">
											<Option value="Transplant Center">Transplant Center
											<Option value="Non Transplant Center Specialty Physician">Non Transplant Center Specialty Physician
											<Option value="Primary Care Physician">Primary Care Physician
											<Option value="Other">Other
											</Select></TD>
											
							 <%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from Attendings INNER JOIN Physicians ON Attendings.UPIN = Physicians.UPIN  ORDER BY Name", Oconn, 1, 3
								%><td ><select name=cboProviderID>
							<option></option>
							<%
							'Loop through the recordset adding each physician to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("PhysicianID")%>"  >
							<%=objRS4("Name")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							</td>				
							<td><Select name=txtFunctionStatus >
											<Option >
											<Option >100%-Normal, no complaints, no evidence of disease
											<Option >90%-Able to carry on normal activity: minor symptoms of disease
											<Option >80%-Normal activity with effort: some symptoms of disease
											<Option >70%-Cares for self: unable to carry on normal activity or active work
											<Option >60%-Requires occasional assistance but is able to care for needs
											<Option >50%-Requires considerable assistance and frequent medical care
											<Option >40%-Disabled: requires special care and assistance
											<Option >30%-Severely disabled: hospitalization is indicated, death not imminent
											<Option >20%-Very sick, hospitalization necessary: active treatment necessary
											<Option >10%-Moribund, fatal processes progressing rapidly
											<Option>Unknown
											</Select></td>				
							<td align="center">
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="Save">
							<%end if %>
							</td>
								
							</TR>
			        	</form >
						<form  action="followup.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Edit">
							<%Do While not objRS.EOF%>
							<%If Request.Form("btnSubmit"&objRS("VisitID")) = "Edit" Then %>
							      <TR>
							        <%if objRS2("PatientType")="Donor" Then %>
							        <TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=dfup&page=vbs/follow-up/donorClinical.asp&VID=<%=objRS("VisitID")%>&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS2("HospitalNum")%>><%=objRS("VisitDate")%></a></TD>
							        <%Else %>
							        <TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=fup&page=vbs/follow-up/providerStatus.asp&VID=<%=objRS("VisitID")%>&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS2("HospitalNum")%>><%=objRS("VisitDate")%></a></TD>
							        <%end If %>
							        <TD align="center"><Select name="txtProgram<%=objRS("VisitID")%>">
											<%if objRS2("PatientType")="Donor" Then %>
											<Option <% If objRS("Program")="Donor" Then Response.Write "Selected"%>>Donor
											<%else %>
											<Option <% If objRS("Program")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Program")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option <% If objRS("Program")="Kidney&Pancreas" Then Response.Write "Selected"%>>Kidney&Pancreas
											<Option <% If objRS("Program")="Liver" Then Response.Write "Selected"%>>Liver
											<Option <% If objRS("Program")="Pancreas" Then Response.Write "Selected"%>>Pancreas
											<Option <% If objRS("Program")="Intestine" Then Response.Write "Selected"%>>Intestine
											<%end if %>
											</Select></TD>
							        <TD align="center"><Select name="txtVisitType<%=objRS("VisitID")%>">
											<%if objRS2("PatientType")="Donor" Then %>
											<option <% If objRS("VisitType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("VisitType")="6 months followup" Then Response.Write "Selected"%>>6 months followup
											<Option <% If objRS("VisitType")="1 year followup" Then Response.Write "Selected"%>>1 year followup
											<Option <% If objRS("VisitType")="2 years followup" Then Response.Write "Selected"%>>2 years followup
											<%Else%>
											<option <% If objRS("VisitType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("VisitType")="6 months followup" Then Response.Write "Selected"%>>6 months followup
											<Option <% If objRS("VisitType")="1 year followup" Then Response.Write "Selected"%>>1 year followup
											<Option <% If objRS("VisitType")="2 years followup" Then Response.Write "Selected"%>>2 years followup
											<Option <% If objRS("VisitType")="3 years followup" Then Response.Write "Selected"%>>3 years followup
											<Option <% If objRS("VisitType")="4 years followup" Then Response.Write "Selected"%>>4 years followup
											<Option <% If objRS("VisitType")="5 years followup" Then Response.Write "Selected"%>>5 years followup
											<Option <% If objRS("VisitType")="6 years followup" Then Response.Write "Selected"%>>6 years followup
											<Option <% If objRS("VisitType")="7 years followup" Then Response.Write "Selected"%>>7 years followup
											<Option <% If objRS("VisitType")="8 years followup" Then Response.Write "Selected"%>>8 years followup
											<Option <% If objRS("VisitType")="9 years followup" Then Response.Write "Selected"%>>9 years followup
											<Option <% If objRS("VisitType")="10 years followup" Then Response.Write "Selected"%>>10 years followup
											<Option <% If objRS("VisitType")="11 years followup" Then Response.Write "Selected"%>>11 years followup
											<Option <% If objRS("VisitType")="12 years followup" Then Response.Write "Selected"%>>12 years followup
											<Option <% If objRS("VisitType")="13 years followup" Then Response.Write "Selected"%>>13 years followup
											<Option <% If objRS("VisitType")="14 years followup" Then Response.Write "Selected"%>>14 years followup
											<Option <% If objRS("VisitType")="15 years followup" Then Response.Write "Selected"%>>15 years followup
											<Option <% If objRS("VisitType")="16 years followup" Then Response.Write "Selected"%>>16 years followup
											<Option <% If objRS("VisitType")="17 years followup" Then Response.Write "Selected"%>>17 years followup
											<Option <% If objRS("VisitType")="18 years followup" Then Response.Write "Selected"%>>18 years followup
											<Option <% If objRS("VisitType")="19 years followup" Then Response.Write "Selected"%>>19 years followup
											<Option <% If objRS("VisitType")="20 years followup" Then Response.Write "Selected"%>>20 years followup
											<Option <% If objRS("VisitType")="21 years followup" Then Response.Write "Selected"%>>21 years followup
											<Option <% If objRS("VisitType")="22 years followup" Then Response.Write "Selected"%>>22 years followup
											<Option <% If objRS("VisitType")="23 years followup" Then Response.Write "Selected"%>>23 years followup
											<Option <% If objRS("VisitType")="24 years followup" Then Response.Write "Selected"%>>24 years followup
											<Option <% If objRS("VisitType")="25 years followup" Then Response.Write "Selected"%>>25 years followup
											
											<%end if %>
											
											</Select></TD>				
						        	<TD align="center"><Select name="txtCenter<%=objRS("VisitID")%>">
											<Option <% If objRS("Center")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Center")="Transplant Center" Then Response.Write "Selected"%>>Transplant Center
											<Option <% If objRS("Center")="Non Transplant Center Specialty Physician" Then Response.Write "Selected"%>>Non Transplant Center Specialty Physician
											<Option <% If objRS("Center")="Primary Care Physician" Then Response.Write "Selected"%>>Primary Care Physician
											<Option <% If objRS("Center")="Other" Then Response.Write "Selected"%>>Other
											</Select></TD>
											
							             <%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							            objRS4.Open "Select * from Attendings INNER JOIN Physicians ON Attendings.UPIN = Physicians.UPIN ORDER BY Name", Oconn, 1, 3
								            %><td ><select name="cboProviderID<%=objRS("VisitID")%>">
							            <option></option>
							            <%
							            'Loop through the recordset adding each physician to the combo box
							            Do While Not objRS4.EOF%>
							            <option value="<%=objRS4("PhysicianID")%>" <% If objRS("PhysicianID")=objRS4("PhysicianID") Then Response.Write "Selected"%>>
							            <%=objRS4("Name")%></option>
            							
							            <%
							            objRS4.MoveNext
							            Loop

							            'Close and dereference database objects
							            objRS4.Close
							            Set objRS4 = Nothing

							            %>
							            </select>
							            </td>				
							            <td><Select name="txtFunctionStatus<%=objRS("VisitID")%>" >
											            <Option <% If objRS("FunctionStatus")="" Then Response.Write "Selected"%>>
											            <Option <% If objRS("FunctionStatus")="100%-Normal, no complaints, no evidence of disease" Then Response.Write "Selected"%>>100%-Normal, no complaints, no evidence of disease
											            <Option <% If objRS("FunctionStatus")="90%-Able to carry on normal activity: minor symptoms of disease" Then Response.Write "Selected"%>>90%-Able to carry on normal activity: minor symptoms of disease
											            <Option <% If objRS("FunctionStatus")="80%-Normal activity with effort: some symptoms of disease" Then Response.Write "Selected"%>>80%-Normal activity with effort: some symptoms of disease
											            <Option <% If objRS("FunctionStatus")="70%-Cares for self: unable to carry on normal activity or active work" Then Response.Write "Selected"%>>70%-Cares for self: unable to carry on normal activity or active work
											            <Option <% If objRS("FunctionStatus")="60%-Requires occasional assistance but is able to care for needs" Then Response.Write "Selected"%>>60%-Requires occasional assistance but is able to care for needs
											            <Option <% If objRS("FunctionStatus")="50%-Requires considerable assistance and frequent medical care" Then Response.Write "Selected"%>>50%-Requires considerable assistance and frequent medical care
											            <Option <% If objRS("FunctionStatus")="40%-Disabled: requires special care and assistance" Then Response.Write "Selected"%>>40%-Disabled: requires special care and assistance
											            <Option <% If objRS("FunctionStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" Then Response.Write "Selected"%>>30%-Severely disabled: hospitalization is indicated, death not imminent
											            <Option <% If objRS("FunctionStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" Then Response.Write "Selected"%>>20%-Very sick, hospitalization necessary: active treatment necessary
											            <Option <% If objRS("FunctionStatus")="10%-Moribund, fatal processes progressing rapidly" Then Response.Write "Selected"%>>10%-Moribund, fatal processes progressing rapidly
											            <Option <% If objRS("FunctionStatus")="Unknown" Then Response.Write "Selected"%>>Unknown
											            </Select></td>	
							                    <td>
							                    <%If FullAccess then%>
							                    <input type=submit name="btnSubmit<%=objRS("VisitID")%>" value="Save">
							                    <%end if %>
							                    </td>
							                    </TR>
							 <%else %>
							  
							    <TR>
							        <%if objRS2("PatientType")="Donor" Then %>
							        <TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=dfup&page=vbs/follow-up/donorClinical.asp&VID=<%=objRS("VisitID")%>&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS2("HospitalNum")%>><%=objRS("VisitDate")%></a></TD>
							        <%Else %>
							        <TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=fup&page=vbs/follow-up/providerStatus.asp&VID=<%=objRS("VisitID")%>&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS2("HospitalNum")%>><%=objRS("VisitDate")%></a></TD>
							        <%end If %>
							        <TD align="center"><%=objRS("Program")%>&nbsp; </TD>
							        <TD align="center"><%=objRS("VisitType")%>&nbsp; </TD>
							        <TD align="center"><%=objRS("Center")&" "&objRS("OtherCenter")%>&nbsp; </TD>
							        <TD align="center"><%=objRS("FName")&" "&objRS("LName")%>&nbsp; </TD>
							        <td align="center"><%=objRS("FunctionStatus")%>&nbsp;</td>
							        <td><input type=submit name="btnSubmit<%=objRS("VisitID")%>" value="Edit"></td>
							        </TR>
							        
							 <%end if %>      
							<%objRS.MoveNext
							Loop%>
							</form >
					</table>
					<br>


				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing


		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
		
		UserRS.Close
		Set UserRS=Nothing

		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

