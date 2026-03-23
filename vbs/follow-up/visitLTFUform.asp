<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
<%Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientFUVisit"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "VID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("VID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					
					
					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")%>
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			
			<tr>
				
				<td valign="top" width="597">



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
				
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
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					%>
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
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><p>Visit Date: <font color="Red"><%=objRS2("VisitDate")%></font></p></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
							<td><input onclick = "window.print();" value="Print" type="button" /></td>
					</tr>
					</table>
					<hr color="#191995">
				<%


	If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE FUVisits SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastSavedBy = '"&UserRS("UserName")&" "&Cstr(Date) & "'"
					strSQL = strSQL & ", FUAttending = '"& Cstr(newstr(Request.Form("txtFUAttending")))&"'"	
					strSQL = strSQL & ", FUChangeMeds = '"& Cstr(newstr(Request.Form("txtFUChangeMeds")))&"'"
					strSQL = strSQL & ", FUNewMeds = '"& Cstr(newstr(Request.Form("txtFUNewMeds")))&"'"
					strSQL = strSQL & ", FUComments = '"& Cstr(newstr(Request.Form("txtFUComments")))&"'"
					strSQL = strSQL & ", FUMeds = '"& Cstr(newstr(Request.Form("txtFUMeds")))&"'"	
					strSQL = strSQL & ", FUMedsSent = '" &Cstr(Request.Form("txtFUMedsSent")) & "'"
					strSQL = strSQL & ", DiscontImmunosuppres = '" &Cstr(Request.Form("txtDiscontImmunosuppres")) & "'"
					strSQL = strSQL & ", FURoutineLab = '" &Cstr(Request.Form("txtFURoutineLab")) & "'"
					strSQL = strSQL & ", FUHBVLab = '" &Cstr(Request.Form("txtFUHBVLab")) & "'"
					strSQL = strSQL & ", FULocationLab = '" &Cstr(Request.Form("txtFULocationLab")) & "'"
					strSQL = strSQL & ", FUImage = '" &Cstr(Request.Form("txtFUImage")) & "'"
					strSQL = strSQL & ", FUImageOther = '"& Cstr(newstr(Request.Form("txtFUImageOther")))&"'"
					strSQL = strSQL & ", FUNextLabs = '"& Cstr(newstr(Request.Form("txtFUNextLabs")))&"'"
					strSQL = strSQL & ", FUHCCExplant = '" &Cstr(Request.Form("txtFUHCCExplant")) & "'"
					strSQL = strSQL & ", FUHCCCirrhosis = '" &Cstr(Request.Form("txtFUHCCCirrhosis")) & "'"
					strSQL = strSQL & ", FUNextAppoint = '"& Cstr(newstr(Request.Form("txtFUNextAppoint")))&"'"
					
					If Request.Form("txtFUTesting") = 1 Then strSQL = strSQL & ", FUTesting = 1 " Else strSQL = strSQL & ", FUTesting = 0 "
					If Request.Form("txtLiverBx") = 1 Then strSQL = strSQL & ", LiverBx = 1 " Else strSQL = strSQL & ", LiverBx = 0 "
					If Request.Form("txtLVOPP") = 1 Then strSQL = strSQL & ", LVOPP = 1 " Else strSQL = strSQL & ", LVOPP = 0 "
					If Request.Form("txtOtherTest") = 1 Then strSQL = strSQL & ", OtherTest = 1 " Else strSQL = strSQL & ", OtherTest = 0 "
					If Request.Form("txtFUFibroscan") = 1 Then strSQL = strSQL & ", FUFibroscan = 1 " Else strSQL = strSQL & ", FUFibroscan = 0 "
                    If Request.Form("txtFUSpokane") = 1 Then strSQL = strSQL & ", FUSpokane = 1 " Else strSQL = strSQL & ", FUSpokane = 0 "
                    If Request.Form("txtFUPharmacist") = 1 Then strSQL = strSQL & ", FUPharmacist = 1 " Else strSQL = strSQL & ", FUPharmacist = 0 "

					'Set the Where clause
					strSQL = strSQL & " Where (VisitID =" & Request.QueryString("VID")&") "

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
		
		
		If Request.Form("btnSubmit") = "Nurse Review" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE FUVisits SET "

					'Add the value to the SQL string
					strSQL = strSQL & "RNReview = '"&UserRS("UserName")&" "&Cstr(Date) & "'"
		            
		            'Set the Where clause
					strSQL = strSQL & " Where (VisitID =" & Request.QueryString("VID")&") "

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
		
		If Request.Form("btnSubmit") = "Coord. Review" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE FUVisits SET "

					'Add the value to the SQL string
					strSQL = strSQL & "PCCReview = '"&UserRS("UserName")&" "&Cstr(Date) & "'"
		            
		            'Set the Where clause
					strSQL = strSQL & " Where (VisitID =" & Request.QueryString("VID")&") "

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
		
		
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From FUVisits Where VisitID="&Request.QueryString("VID")&" " , oConn, 1, 3
    
   %>

				<p><center><font face="Arial Black" size="+1">Liver Transplant Clinic Follow Up<br />Post-OLT Clinic Discharge</font></center></p>
				 
				 <form action="visitLTFUform.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString("VID")%>" method=post name=frmDisplay>
				<input type="hidden" name="Action" value="Update">
		<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
			<tr>
			    <td width="50%"><b>Patient Name/ID</b><br><%=objRS2("LastName")%>, <%=objRS2("FirstName")&" "&objRS2("MiddleName")%>
			        <br>U<%=Replace(objRS2("HospitalNum"),"-","")%></td>
			    <td width="50%"><b>Attending Physician:</b>
			    <br><input type=text name="txtFUAttending" size=35 value="<%=objRS("FUAttending") %>"><br><br></td>
			</tr>		
		</Table>		
				
		<center><font face="Arial Black">IMMUNO</font></center>
		<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
			<tr>
			    <td width="50%"><b>Current:</b>
			        <br><textarea rows=2 cols=35 name=txtFUMeds><%=objRS("FUMeds")%></textarea></td>
			    <td width="50%"><b>Changes:</b>
			    <br><textarea rows=2 cols=35 name=txtFUChangeMeds><%=objRS("FUChangeMeds")%></textarea></td>
			</tr>
			<tr>
			    <td><b>New Prescriptions Sent Today</b>
			     <br><input type=radio name=txtFUMedsSent value="Yes" <% If objRS("FUMedsSent")="Yes" Then Response.Write "CHECKED"%>> Yes
					 <input type=radio name=txtFUMedsSent value="No" <% If objRS("FUMedsSent")="No" Then Response.Write "CHECKED"%>> No</td>
			    <td><b>Other Rx Info
			     <br><textarea rows=2 cols=35 name=txtFUNewMeds><%=objRS("FUNewMeds")%></textarea></td>
			</tr>		
		</Table>	
		<center><font face="Arial Black">LAB MONITORING</font></center>
		<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
			<tr>
			    <td width="50%"><b>Routine protocol:</b>
			     <input type=radio name=txtFURoutineLab value="Yes" <% If objRS("FURoutineLab")="Yes" Then Response.Write "CHECKED"%>> Yes
					 <input type=radio name=txtFURoutineLab value="No" <% If objRS("FURoutineLab")="No" Then Response.Write "CHECKED"%>> No
					 <br><b>HBV Labs:</b><input type=radio name=txtFUHBVLab value="Yes" <% If objRS("FUHBVLab")="Yes" Then Response.Write "CHECKED"%>> Yes
					 <input type=radio name=txtFUHBVLab value="No" <% If objRS("FUHBVLab")="No" Then Response.Write "CHECKED"%>> No
					 
					 <br><b>Location of Labs:</b>  <input type=radio name=txtFULocationLab value="UW" <% If objRS("FULocationLab")="UW" Then Response.Write "CHECKED"%>> UW/EPIC
					 <input type=radio name=txtFULocationLab value="Local" <% If objRS("FULocationLab")="Local" Then Response.Write "CHECKED"%>> Local Lab</td>
			    <td width="50%"><b>Med Change protocol:
			      <input type=radio name=txtDiscontImmunosuppres value="Yes" <% If objRS("DiscontImmunosuppres")="Yes" Then Response.Write "CHECKED"%>> Yes
					 <input type=radio name=txtDiscontImmunosuppres value="No" <% If objRS("DiscontImmunosuppres")="No" Then Response.Write "CHECKED"%>> No
					 <br><b>Other:</b><textarea rows=2 cols=30 name=txtFUNextLabs><%=objRS("FUNextLabs")%></textarea></td>
			</tr>
			
		<tr>
			    <td width="50%"><b>Next Appointment:</b>
			        <br><input type=checkbox name="txtOtherTest" value=1 <% if objRS("OtherTest") then Response.Write "CHECKED"%>>Non-LTFU Appointment
			        <br><input type=checkbox name="txtFUTesting" value=1 <% if objRS("FUTesting") then Response.Write "CHECKED"%>>Non-LTFU Testing (to be scheduled)
			        <br><input type=checkbox name="txtLVOPP" value=1 <% if objRS("LVOPP") then Response.Write "CHECKED"%>>Annual LTFU without biopsy
			        <br><input type=checkbox name="txtLiverBx" value=1 <% if objRS("LiverBx") then Response.Write "CHECKED"%>>Annual LTFU with biopsy
			        <br><input type=checkbox name="txtFUFibroscan" value=1 <% if objRS("FUFibroscan") then Response.Write "CHECKED"%>>Fibroscan w/next LTFU
			        <br><input type=checkbox name="txtFUSpokane" value=1 <% if objRS("FUSpokane") then Response.Write "CHECKED"%>>Next LTFU in Spokane
			        <br><input type=checkbox name="txtFUPharmacist" value=1 <% if objRS("FUPharmacist") then Response.Write "CHECKED"%>>Pharmacy visit w/next LTFU
			        <br>Indication: <input type=text name="txtFUNextAppoint" size=28 value="<%=objRS("FUNextAppoint") %>">
			        </td>
			    <td width="50%"><b>HCC Surveillance due to explant HCC:</b>
			    <br><input type=radio name=txtFUHCCExplant value="Yes" <% If objRS("FUHCCExplant")="Yes" Then Response.Write "CHECKED"%>> Yes
					 <input type=radio name=txtFUHCCExplant value="No" <% If objRS("FUHCCExplant")="No" Then Response.Write "CHECKED"%>> No
			    <br>
			    <br><b>HCC Surveillance due to cirrhosis</b>
			    <br>(if ordered by UW)
			    <br><input type=radio name=txtFUHCCCirrhosis value="Yes" <% If objRS("FUHCCCirrhosis")="Yes" Then Response.Write "CHECKED"%>> Yes
					 <input type=radio name=txtFUHCCCirrhosis value="No" <% If objRS("FUHCCCirrhosis")="No" Then Response.Write "CHECKED"%>> No
			    <br>
			    <br><b>Location of imaging:</b>
			    <br><input type=radio name=txtFUImage value="UW" <% If objRS("FUImage")="UW" Then Response.Write "CHECKED"%>> UW
					 <input type=radio name=txtFUImage value="Other" <% If objRS("FUImage")="Other" Then Response.Write "CHECKED"%>> Other: <input type=text name="txtFUImageOther" size=20 value="<%=objRS("FUImageOther") %>">
			    </td>
			</tr>
		<tr>
		    <td></td>
		</tr>
		</Table>	
				<br />		
				 <Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
			<tr>
			    <td ><b>Additional Studies:</b> <i>(Study name, indication, when due)</i>:
			    <br><textarea rows=5 cols=75 name=txtFUComments><%=objRS("FUComments")%></textarea>
			    </td>
			</tr>
					   
		    </Table>
		    
				<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">	
				<tr>
				
				<td align="left">
				<%	If FullAccess then%>

						<input type=submit name=btnSubmit value="Save">
					<%End If%>
                </td>  
				<td width="40%" align="right"><i>Last saved by: <%=objRS("LastSavedBy") %></i></td>
			</tr>  
				 </Table> 					
					</form>
					
					
		<form action="visitLTFUform.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString("VID")%>" method=post name=frmDisplay>
				<%If Len(objRS("RNReview"))> 0 then 
				  response.write "Nurse Reviewed: "&objRS("RNReview")
				Else
				    If FullAccess then%>
                       	<input type=submit name="btnSubmit" value="Nurse Review">
				   <%End If
				End If  %>			
						<br><br>
				<%If Len(objRS("PCCReview"))> 0 then 
				  response.write "Coord. Reviewed: "&objRS("PCCReview")
				Else
				    If FullAccess then%>		
						<input type=submit name="btnSubmit" value="Coord. Review">
					  <%End If
				End If  %>		
								
		</form>
		
			<%


		'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing
		
	UserRS.Close
	Set UserRS=Nothing


		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		oConn.Close
		Set oConn = Nothing%>


					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

