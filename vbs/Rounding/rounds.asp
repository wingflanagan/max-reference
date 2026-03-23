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
					Dim oRS1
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
					
					
					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					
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

				
				If Len(Request.Form("txtNewAdmitDate"))>0 Then
				
				

					'Start building the SQL string
					strInsert = "Insert into InPatients (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

					strInsert = strInsert & ", AdmitDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAdmitDate"))&"' "

					strInsert = strInsert & ", Program"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewProgram"))&"' "

					If Len(Request.Form("txtNewDischargeDate"))>0 Then
					strInsert = strInsert & ", DischargeDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDischargeDate"))&"' "
					End If

					If Len(Request.Form("cboUPIN"))>0 Then
						strInsert = strInsert & ", AdmitSurgeonUPIN"
						strValues = strValues &", '"&Cstr(Request.Form("cboUPIN"))&"' "
					End If
					strInsert = strInsert & ", RoomNum"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewRoomNum"))&"' "
					
					
					strInsert = strInsert & ", Reason"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewReason"))&"' "

					
					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute
					
					Dim maxnumIP
					'Get autonumber field value of record just inserted
					strSQL="SELECT Max(InPatientID) AS maxnum FROM InPatients"
					Set objRS1 = oConn.Execute(strSQL)
					maxnumIP = objRS1("maxnum").Value

					'Close and dereference database objects
					Set objCmd = Nothing
				End If
				
				If Len(Request.Form("txtNewRoundDate"))>0 Then
				
				   strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Interdisciplinary Rounding Note','"&Request.Form("txtNewRoundDate")&"', '"& Cstr(UserRS("UserName"))&"'  "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					'Start building the SQL string
					strInsert = "Insert into RoundVisits (PatientID, inPatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & "," & maxnumIP & " "
                
                    strInsert = strInsert & ", RoundDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewRoundDate"))&"' "

										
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
				End If
				
                Set objRS1 = Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select InPatientID  from InPatients Where PatientID =" & Request.QueryString("ID")&" ", oConn,1,3

                Do While Not objRS1.EOF
                
                    If Len(Request.Form("txtRoundDate"&objRS1("InPatientID")))>0 then
                    
                    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Interdisciplinary Rounding Note','"&Request.Form("txtRoundDate"&objRS1("InPatientID"))&"', '"& Cstr(UserRS("UserName"))&"'  "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing
                    
                    
                    'Start building the SQL string
					strInsert = "Insert into RoundVisits (PatientID, inPatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & "," &CStr(objRS1("InPatientID"))& " "
                
                    strInsert = strInsert & ", RoundDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtRoundDate"&objRS1("InPatientID")))&"' "

										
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
                    
                    End if
                    
                    If Len(Request.Form("txtdischargeDate"&objRS1("InPatientID")))>0 then
                    
                    'Start building the SQL string to update insurance table
					strSQL = "UPDATE InPatients SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					strSQL = strSQL & ", DischargeDate = '"& Cstr(Request.Form("txtDischargeDate"&objRS1("InPatientID")))&"'"
					
					'Set the Where clause
					strSQL = strSQL & " Where (InPatientID =" & objRS1("InPatientID")&") "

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
                    
                    If Len(Request.Form("txtRoomNum"&objRS1("InPatientID")))>0 then
                    
                    'Start building the SQL string to update insurance table
					strSQL = "UPDATE InPatients SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					strSQL = strSQL & ", RoomNum = '"& Cstr(Request.Form("txtRoomNum"&objRS1("InPatientID")))&"'"
					
					'Set the Where clause
					strSQL = strSQL & " Where (InPatientID =" & objRS1("InPatientID")&") "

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
                
                'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
                
			End If


					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qRounding"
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

							<%objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>


					<p>List of Interdisciplinary Rounds</p>
					<form action="rounds.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">
							
					<Table border=1 >

							<th  bgcolor="#dbdbdb" align="center">Service Date <font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Admit Date</th>
							<th bgcolor="#dbdbdb" align="center">Program <font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Reason admitted <font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Admit Attending <font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Room #</th>
							<th bgcolor="#dbdbdb" align="center">Discharge Date</th>
							
							
						<%If FullAccess then%>
						    <% if not objRS.EOF then
						    dim currentID
						    currentID = 0%>
						    <%if len(objRS("DischargeDate"))>0 then %>
						    <TR>
							<TD align="center"><input type=text name=txtNewRoundDate size=8 onBlur="validate_date(this,'Date')" maxlength=10></TD>
							<TD align="center"><input type=text name=txtNewAdmitDate size=8 onBlur="validate_date(this,'Date')" maxlength=10></TD>
							<TD align="center"><Select name=txtNewProgram>
											<Option value="">
											<Option value="Liver">Liver
											<Option value="Kidney/Pancreas">Kidney/Pancreas
											</Select></TD>
							<TD align="center"><Select name=txtNewReason>
											<Option value="">
											<Option value="Pre-transplant complication">Pre-transplant complication
											<Option value="Transplant">Transplant
											<Option value="Post-transplant complication">Post-transplant complication
											<Option value="Donor">Donor
											<Option value="Urology">Urology
											<Option value="General Surgery">General Surgery
											<Option value="Vascular Access">Vascular Access
											</Select></TD>
							<td><%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings where Inactive=0 ORDER BY Name", Oconn, 1, 3
									%>
								<select name=cboUPIN>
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
								</select>	</td>
							<TD align="center"><input type=text name=txtNewRoomNum size=5 maxlength=10></TD>
							<TD align="center"><input type=text name=txtNewDischargeDate size=8 onBlur="validate_date(this,'Date')" maxlength=10></TD>
							</TR>
						    <%end if %>
							
							
							<%else %>
							<TR>
							<TD align="center"><input type=text name=txtNewRoundDate size=8 onBlur="validate_date(this,'Date')" maxlength=10></TD>
							<TD align="center"><input type=text name=txtNewAdmitDate size=8 onBlur="validate_date(this,'Date')" maxlength=10></TD>
							<TD align="center"><Select name=txtNewProgram>
											<Option value="">
											<Option value="Liver">Liver
											<Option value="Kidney/Pancreas">Kidney/Pancreas
											</Select></TD>
							<TD align="center"><Select name=txtNewReason>
											<Option value="">
											<Option value="Pre-transplant complication">Pre-transplant complication
											<Option value="Transplant">Transplant
											<Option value="Post-transplant complication">Post-transplant complication
											<Option value="Donor">Donor
											<Option value="Urology">Urology
											<Option value="General Surgery">General Surgery
											<Option value="Vascular Access">Vascular Access
											</Select></TD>
							<td><%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings where Inactive=0 ORDER BY Name", Oconn, 1, 3
									%>
								<select name=cboUPIN>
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
								</select>	</td>
							<TD align="center"><input type=text name=txtNewRoomNum size=5 maxlength=10></TD>
							<TD align="center"><input type=text name=txtNewDischargeDate size=8 onBlur="validate_date(this,'Date')" maxlength=10></TD>
							</TR>
							<%end if %>
						<%End If%>
							<%Do While not objRS.EOF
							%>
							<%if currentID <> objRS("InPatientID") then %>
							<TR>
							<TD align="center"><input type=text name=txtRoundDate<%=objRS("InPatientID")%> size=8 onBlur="validate_date(this,'Date')" maxlength=10></TD>
							<TD align="center"><%=objRS("AdmitDate")%>&nbsp; </TD>
							<TD align="center"><%=objRS("Program")%>&nbsp; </TD>
							<TD align="center"><%=objRS("Reason")%>&nbsp; </TD>
							<TD align="center"><%=objRS("Name")%>&nbsp; </TD>	
							<TD align="center"><input type=text name=txtRoomNum<%=objRS("InPatientID")%> size=5 maxlength=10 value=<%=objRS("RoomNum")%>> </TD>
							<TD align="center"><input type=text name=txtDischargeDate<%=objRS("InPatientID")%> size=8 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("DischargeDate")%>></TD>
							</TR>
							<%end if %>
							<TR>
							<TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=hosp&page=vbs/rounding/Plan.asp&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS2("HospitalNum")%>&RID=<%=objRS("RoundID")%>><%=objRS("RoundDate")%></a></TD>
							<TD align="center"><%=objRS("AdmitDate")%>&nbsp; </TD>
							<TD align="center"><%=objRS("Program")%>&nbsp; </TD>
							<TD align="center"><%=objRS("Reason")%>&nbsp; </TD>
							<TD align="center"><%=objRS("Name")%>&nbsp; </TD>	
							<TD align="center"><%=objRS("RoomNum")%>&nbsp; </TD>
						    <TD align="center"><%=objRS("DischargeDate")%>&nbsp; </TD>
						    
							</TR>
							<%
							CurrentID = objRS("InPatientID")
							objRS.MoveNext
							Loop%>
					</table>
					<br>
					<%If FullAccess then%>
					<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
					<%End If%>
						</form>

				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

        UserRS.Close
		Set UserRS=Nothing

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

