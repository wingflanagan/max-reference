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
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objCmd5
					Dim objCmd
					Dim objCmdbis
					Dim objParm2
					Dim ObjRS2
					Dim objParm
					Dim objParmbis
					Dim objRSbis
					Dim ObjRS
					Dim ObjRS1
					Dim patno
					Dim note
					Dim ObjRS4
					Dim ObjRS3
					Dim strSQL
					Dim strSQL1
					Dim strSQL3
					Dim strSQL4
					Dim strSQL5
					Dim strInsert
					Dim strValues
					Dim objCmd3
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
								<b><%If objRS2("RenalPatient")=True then response.Write "Renal Patient"%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
					<%'Verify user access rights
					Dim UserRS
					
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					
If Request.Form("btnSubmit") = "Co-Sign" Then

					'Set required variables
					adCmdText = 1
								
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE RenalClinic SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", ResidentCosign = '"& Cstr(UserRS("UserName"))&"'"
					
					'Set the Where clause
					strSQL = strSQL & " Where (RenalID =" &Request.QueryString("VisitID")&") "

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

' *******************************************************************************************************
' * Step1: Display the clinic note list of a selected patient from scrollbar
' *******************************************************************************************************


	
				Set objRS = Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select * from qRenalClinic Where (PatientID =" & Request.QueryString("ID")&") order by VisitDate desc", oConn, 1, 3

				
		
					%>
					

					List of Renal Clinic Visits</p>
					
					<Table  >

							<th  bgcolor="#dbdbdb" align="center">Visit Date <font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Type <font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Attending<font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Addendum</th>
							<th bgcolor="#dbdbdb" align="center">Note</th>
							<th bgcolor="#dbdbdb" align="center">Authentication</th>
							
							<%Do While not objRS.EOF%>
							<tr><td colspan="6"><hr></td></tr>
							<TR>
						
							<TD align="center"><%=objRS("VisitDate")%></TD>
							<TD align="center"><%=objRS("ClinicType")%>&nbsp; </TD>
							<TD align="center"><%=objRS("Name")%>&nbsp; </TD>
							
							
							
							
							<%If Len(objRS("AuthenticatedBy"))>0 then%>
							<td><form  target="report" onsubmit="return formvalidation(this)" action="Previewnote.asp?ID=<%=Request.QueryString("ID")%>&VisitID=<%=objRS("RenalID")%>" method=post name=frmDisplay ID="Form1">
								<input type="hidden" name="VisitType" value=<%=objRS("ClinicType")%> ID="Hidden1">
								<input type=submit name=btnSubmit value="Preview Dialysis" ID="Submit2">
								<input type=submit name=btnSubmit value="Preview No Dialysis" ID="Submit1">
								 <input type="hidden" name="VisitID" value=<%=objRS("RenalID")%> ID="Hidden2"></form>
								 
								 
							</td>
							<TD align="center">
							
						<a href="javascript:var mindscape = window.top.open ('https://mindscape.mcis.washington.edu/mindscape-uwmc/mindscape.cgi?_trans+U<%=Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)%>+0+0+0+0+0+0+0+0' , 'mindscape');" > Minscape Transcripts</a></td>
							<%Else%>
							<td></td>
							<td></td>
							<%End IF%>
							<%If Len(objRS("AuthenticatedBy"))>0 then%>
							<TD align="center">by <%=objRS("AuthenticatedBy")&" on "&objRS("AuthenticatedDate")%></TD>
							
							<%Else%>
							<td></td>	
							<%End IF%>
							</TR>
							<%If Len(objRS("AuthenticatedBy"))>0 then%>
							<%Else
							Set objCmdbis = Server.CreateObject("ADODB.command")
							Set objParmbis = Server.CreateObject("ADODB.Parameter")
							Set objRSbis = Server.CreateObject("ADODB.recordset")

							Set objCmdbis.ActiveConnection = oConn
							objCmdbis.CommandText = "qProviders"
							objCmdbis.CommandType = adCmdStoredProc

							objParmbis.Name = "ID"
							objParmbis.Type = adInteger
							objParmbis.Direction = adParamInput
							objParmbis.Value = Request.QueryString("ID")

							objCmdbis.Parameters.Append objParmbis

							Set objRSbis = objCmdbis.Execute%>
							<tr><form  onsubmit="return formvalidation(this)" action="note.asp?ID=<%=Request.QueryString("ID")%>&VisitID=<%=objRS("RenalID")%>" method=post name=frmDisplay>
							
								<td colspan="3">Resident: 
												<%if Len(objRS("Resident"))>0 then %>
												<%=objRS("Resident")%>
													<%If Len(objRS("ResidentCosign"))>0 then%>
													Co-Signed by <%=objRS("ResidentCosign")%>
													<%Else%>
													<input type=submit name=btnSubmit value="Co-Sign" >
													<%End If%>
												<%End If%>
												</td></form>
								<td >
							
								<form  target="report" onsubmit="return formvalidation(this)" action="Previewnote.asp?ID=<%=Request.QueryString("ID")%>&VisitID=<%=objRS("RenalID")%>" method=post name=frmDisplay >
								<%If Len(objRS("Addendum"))>0 or Len(objRS("AuthenticatedBy"))>0 then%>
								<%=objRS("Addendum")%><br><%=objRS("AddendumBy")&" "&objRS("AddendumDate")%>
								<%Else%>
								<textarea rows=2 cols=30 name="txtAddendum"></textarea>
								<%End If%>
								
								CC: <input type=checkbox name="txtCCAhmad" value=1>Dr. Ahmad
												<input type=checkbox name="txtCCJulia" value=1>Julia
												<%If Len(objRS("Resident"))>0 then%>
												<input type=checkbox name="txtCCResident" value=1>Dr. <%=objRS("Resident")%>
												<%End IF%>
												
												<%
												Do While Not objRSbis.EOF
													If objRSbis("Inactive")="False" Then%>
													<input type=checkbox name="txtCC<%=objRSbis("PhysicianID")%>" value=1>Dr. <%=objRSbis("FName")&" "&objRSbis("LName")%>
													<%	End If
												objRSbis.MoveNext
												Loop%>
								</td>
								<TD align="center"><input type=submit name=btnSubmit value="Preview Dialysis" ID="Submit3">
								<input type=submit name=btnSubmit value="Preview No Dialysis" ID="Submit4"></TD>
								<td align="center">
								 <input type="hidden" name="VisitID" value=<%=objRS("RenalID")%> >
								<%If Session("user_id")="sahmad"  then%>
								 <%'If Session("user_id")="mpeccoud"  then%>
								<input type=submit name=btnSubmit value="Save Dialysis" >
								<input type=submit name=btnSubmit value="Save No Dialysis" >
								<input type="hidden" name="VisitType" value=<%=objRS("ClinicType")%> >
								<%End If%>
								&nbsp;</td>
							</tr>
							<%objRSbis.Close
							Set objRSbis = Nothing
							Set objParmbis = Nothing
							Set objCmdbis = Nothing
							End If
							objRS.MoveNext
							If not objRS.EOF then %>
								<input type="hidden" name="LabsFrom" value=<%=objRS("VisitDate")%> >
							<%End IF%>
							
							</form>
							<%Loop%>
					</table>
					<br>


					<%objRS.Close
					Set objRS = Nothing
					UserRS.Close
					Set UserRS=Nothing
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

