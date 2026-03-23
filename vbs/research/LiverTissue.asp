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
					Dim strSQL3
					Dim strSQL4
					Dim strSQL5
					Dim objCmd5
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim objParm4
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim UserRS
					Dim FullAccess
					Dim SpecimenFound
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
										
					'Verify user access rights	
					Dim NIDARS
					Dim NIDAAccess
					Set NIDARS=Server.CreateObject("ADODB.recordset")
					Set NIDARS = oConn.Execute("SELECT * FROM ResearchAccess WHERE UserLogin = '" &Session("user_id")& "'")	
					
					If NIDARS.EOF then
					NIDAAccess=False
					Else
					NIDAAccess= NIDARS("NIDAFullAccess")	
					End IF

					NIDARS.Close
					Set NIDARS=Nothing	
					
	
	

	If NIDAAccess then				

		If Request.Form("Action") = "Find" and Len(Request.Form("txtRequestedNumber"))>0 Then
					strSQL4 = "Select * from qNIDAPatient Where SpecimenNumber like '"&Request.Form("txtRequestedNumber")&"%' "
					Set objRS4 = Server.CreateObject("ADODB.Recordset")
					objRS4.Open strSQL4, Oconn, 1, 3
					
					If not objRS4.EOF then
					    SpecimenFound= "Yes"
					    
						Set objCmd2 = Server.CreateObject("ADODB.command")
						Set objParm2 = Server.CreateObject("ADODB.Parameter")
						Set objRS2 = Server.CreateObject("ADODB.recordset")

						Set objCmd2.ActiveConnection = oConn
						objCmd2.CommandText = "qpagePatientInfo"
						objCmd2.CommandType = adCmdStoredProc

						objParm2.Name = "ID"
						objParm2.Type = adInteger
						objParm2.Direction = adParamInput
						objParm2.Value = objRS4("PatientID")
						objCmd2.Parameters.Append objParm2


						Set objRS2 = objCmd2.Execute
					Else
                        
					    Response.write "<font color='red'>NO NEW PATIENT FOUND - NO NEW PATIENT FOUND - NO NEW PATIENT FOUND - NO NEW</font>"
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
						
					End If

					objRS4.Close
					Set objRS4 = Nothing%>
					
					<tr>
				
				<td valign="top" width="597">

					<p>
					

		
		<%End If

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

' *******************************************************************************************************
' * Step1: Display the research data of a selected recipient from scroll bar
' *******************************************************************************************************
			%>


					<table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
							<td><form action="NIDA.asp?ID=<%=objRS2("PatientID")%>" method=post name=frmDisplay>
								<input type=submit name=btnSubmit value="Liver Tissue Repository"></form></td>
						</tr>
						<tr>		
							<td>
					<%if SpecimenFound="Yes" then%>
					<br /><br />Specimen #: <%=Request.Form("txtRequestedNumber")%> of 
					<a target=_top  href=<%=Session("max2Url")%>default.aspx?tab=rsrch&page=vbs/research/NIDA.asp&ID=<%=objRS2("PatientID")%>&MRN=U<%=objRS2("HospitalNum")%> ><%=objRS2("Lastname")&", "&objRS2("Firstname")%></a>
	                <%end If %>		
							<Form Method="post" Action="LiverTissue.asp?ID=<%=Request.QueryString("ID")%>" name=frmDisplay>
					<br /><br />Go to a Specimen # : <Input Type="text" size=9 Name="txtRequestedNumber" >
					<input type="hidden" name="Action" value="Find">
					<Input  Type="submit" Value="Find New Patient">
					
					</Form>
							</td>
							

						</tr>
						
					</table>

				
		<%

		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing


End if

		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

