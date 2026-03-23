<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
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
					Dim EndDate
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
					objCmd2.CommandText = "qpageInPatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IPID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("IPID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute%>
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			
			<tr>
				
				<td valign="top" width="597">



					<p>

	<%
		If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE InPatients SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", Impression = '"& Cstr(newstr(Request.Form("txtImpression")))&"'"
					strSQL = strSQL & ", Physical = '"& Cstr(newstr(Request.Form("txtPhysical")))&"'"
					strSQL = strSQL & ", [Plan] = '"& Cstr(newstr(Request.Form("txtPlan")))&"'"

					'Set the Where clause
					strSQL = strSQL & " Where (InPatientID =" & Request.QueryString("IPID")&") "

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

					Set objRS2 = objCmd2.Execute
		End If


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
					<br>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >

						<tr align="right">
						<td align="left" width="30%">
							<Font color="#191995"  size=3>
								<b>Age: <%=objRS2("PatientAge")%> years</b></Font></td>
							<td align="left" width="30%">
							<Font color="#191995"  size=3>
								<b>Race: <%=objRS2("Race")%></b></Font></td>
							<td align="left" width="40%">
							<Font color="#191995"  size=3>
								<b>Gender: <%=objRS2("Gender")%></b></Font></td>
							</tr>
					</table>		
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><p>Admit Date: <font color="Red"><%=objRS2("AdmitDate")%></font></p></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
							<td ><p>Admit Reason: <font color="Red"><%=objRS2("Reason")%></font></p></td>

					</tr>
					</table>
					<hr color="#191995">
<%

' *******************************************************************************************************
' * Step1: If the admission reason is pre-tx
' *******************************************************************************************************
If objRS2("Reason")="Pre-transplant complication" Then%>
			
		<table>
			<tr><form action="note.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
				<input type="hidden" name="Action" value="Update">
				<td bgcolor="#dbdbdb"><p><font face="Arial Black">Impression</font></p></td>
				<td><textarea rows=2 cols=50 name=txtImpression><%=objRS2("Impression")%></textarea></td>
			</tr>
			<tr></tr>
			<tr><td  bgcolor="#dbdbdb"><p><font face="Arial Black">Physical Exam</font></p></td>
				<td><textarea rows=2 cols=50 name=txtPhysical><%=objRS2("Physical")%></textarea></td>
			</tr>
			<tr></tr>
			<tr><td  bgcolor="#dbdbdb"><p><font face="Arial Black">Plan</font></p></td>
				<td><textarea rows=2 cols=50 name=txtPlan><%=objRS2("Plan")%></textarea></td>
			</tr>
			<tr><td colspan="2">
						<%If FullAccess then%>
						<input type=submit name=btnSubmit value="Save">
						<%End If%>
						</form>
				</td>
			</tr>
			</table>
			
			<%
' *******************************************************************************************************
' * Step2: If the admission reason is tx
' *******************************************************************************************************
ElseIf objRS2("Reason")="Transplant" Then %>
		
		<font size=+2 color="red">PAGE UNDER CONSTRUCTION</font>
			<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing

        If Len(objRS2("DischargeDate"))>0 then
        EndDate = objRS2("DischargeDate")
        Else
        EndDate = Date()
        End If

        Set objRS1 =  Server.CreateObject("ADODB.Recordset")
		objRS1.Open "Select* from Transplants where (TxDate Between '"&objRS2("AdmitDate")&"' AND '"&EndDate&"') and  (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3
		%>
		<p>Date of Admission: <%=objRS2("AdmitDate")%>
		<br />Date of Transplant <%=objRS1("TxDate")%>
		<%If Len(objRS1("LiverType"))>0 then %>
		<br>Organ: Liver <%=objRS1("LiverType")%>
		<%else %>
		        <%If Len(objRS1("KidneyType"))>0  And Len(objRS1("PancreasType"))>0 Then%>
							<br />Organ: <%="Kidney "&objRS1("KidneyType")&"/Pancreas "& objRS1("PancreasType")%>
							<%ElseIf Len(objRS1("KidneyType"))>0 Then %>
							<br />Organ: <%="Kidney "&objRS("KidneyType")%>
							<%ElseIf Len(objRS1("PancreasType"))>0 Then %>
							<br>Organ: <%="Pancreas "& objRS("PancreasType")%>
							<%End If%>
		<%end if %>
		<br />Date of Discharge: <%=objRS2("DischargeDate")%>
		<br />Number of days for this Admission: <%=DateDiff("d", objRS2("AdmitDate"), EndDate)%> days
        <br />
		<br /><font face="Arial Black">Clinical Indications</font>
		
		<br>Diagnosis:
		<%=objRS1("PostPrimDx")&" "& objRS1("PostPrimDxSpecify")%>
		<%If Len(objRS1("PostSecDx"))>0  Then
		Response.Write"<br>"&objRS1("PostSecDx")&" "& objRS1("PostSecDxSpecify")
		End If%>
		<%If Len(objRS1("PostOtherDx"))>0  Then%>
		<br> <%=objRS1("PostOtherDx")%>
		<%End If%>
		
		<%If Len(objRS1("LiverType"))>0 then 
		Set objRS3 = Server.CreateObject("ADODB.Recordset")
		objRS3.Open "Select MELDScore From WaitList Where ReferralID="&objRS1("ReferralID")&" and StartDate<'"&EndDate&"' order by StartDate DESC" , oConn, 1, 3%>
							
		<br />MELD Score at transplant: <%if not objRS3.EOF then response.write objRS3("MELDScore") %>
		<%objRS3.Close
		Set objRS3 = Nothing%>
		<%end If %>
	
		
		<br />
		<br /><font face="Arial Black">Donor Data</font>
		<% If Len(objRS1("LiverType"))>0 then 
		    Set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From TxLClinical Where TxID="&objRS1("TxID")&" " , oConn, 1, 3%>
		
		    <br />UNOS#: <%=objRS3("LCadaverUNOSID") %> 
		    <br />Blood type: <%=objRS3("LABO") %>
		    <%If objRS3("BrainDeath") then response.write "<br />Brain Death "%>
		    <%If objRS3("Asystole") then response.write "<br />Asystole "%>
		    <%If objRS3("ExpandedDonor") then response.write "<br />Expanded Criteria Donor "%>
		    <%If objRS3("LHighRiskDonorViral")="Yes" then response.write "<br>High Risk Donor for other Viral Disease"%>
		    <br />Serology: 
		    <%if len(objRS3("LCMV"))>0 then response.write "CMV "&objRS3("LCMV")&"; " %>
		    <%if len(objRS3("LEBV"))>0 then response.write "EBV "&objRS3("LEBV")&"; " %>
		    <%if len(objRS3("LHCV"))>0 then response.write "HCV "&objRS3("LHCV")&"; " %>
		    <%if len(objRS3("LHBcAbV"))>0 then response.write "HBcAb "&objRS3("LHBcAbV") %>
		    <br />Was donor liver biopsied? <%=objRS3("LiverBiopsied") %>
		    <%if len(objRS3("Fat"))>0 then response.write " Fat content: "&objRS3("Fat")&"%"%>
		    <br />
		    <%objRS3.Close
		    Set objRS3 = Nothing%>
		    
		   
		<%else %>
		
		<%end if %>
		
		
		<br /><font face="Arial Black">Immuno Induction</font>
		<%Set objRS3 = Server.CreateObject("ADODB.Recordset")
		objRS3.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StartDate Between '"&objRS2("AdmitDate")&"' AND '"&EndDate&"') and Induction=1 order by StartDate" , oConn, 1, 3%>
			
			<%If objRS3.EOF then response.write"<br>None"%>
					<%Do While Not objRS3.EOF%>
						<br />on <%=objRS3("StartDate")&": "&objRS3("Immuno")&"  "&objRS3("Dose")%>
						<%objRS3.MoveNext
						Loop%>

						
		<%objRS3.Close
		 Set objRS3 = Nothing%>
		    
		 <p><font face="Arial Black">Clinical Events</font>
						<%Set objRS3 = Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and (EventDate Between '"&objRS2("AdmitDate")&"' AND '"&EndDate&"') order by EventDate" , oConn, 1, 3%>

						<%Do While Not objRS3.EOF%>
						<br>on <%=objRS3("EventDate")&" for "&objRS3("Category")&": "& objRS3("Type")&" "& objRS3("OtherType")&"; "&objRS3("Treatment")&" "& objRS3("OtherTreatment")%>
						<%If Len(objRS3("ResolvedDate"))>0 Then Response.Write" resolved on: "& objRS3("ResolvedDate")%>
						<%If objRS3("LeadsToLoss")="True" Then Response.Write" and leaded to graft loss "%>

						<%objRS3.MoveNext

						Loop

						'Close and dereference database objects
						objRS3.Close
						Set objRS3 = Nothing%>   
		    
		<%objRS1.Close
		Set objRS1 = Nothing%>
		
		
		<br /><br />
		<table>
			<tr><form action="note.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
				<input type="hidden" name="Action" value="Update">
				<td ><p><font face="Arial Black">Impression</font></p></td>
				<td><textarea rows=2 cols=50 name=txtImpression><%=objRS2("Impression")%></textarea></td>
			</tr>
			<tr></tr>
			<tr><td  ><p><font face="Arial Black">Physical Exam</font></p></td>
				<td><textarea rows=2 cols=50 name=txtPhysical><%=objRS2("Physical")%></textarea></td>
			</tr>
			<tr></tr>
			<tr><td ><p><font face="Arial Black">Plan</font></p></td>
				<td><textarea rows=2 cols=50 name=txtPlan><%=objRS2("Plan")%></textarea></td>
			</tr>
			<tr><td colspan="2">
						<%If FullAccess then%>
						<input type=submit name=btnSubmit value="Save">
						<%End If%>

						</form>
				</td>
			</tr>
			</table>
			
			<%
' *******************************************************************************************************
' * Step3: If the admission reason is post-tx
' *******************************************************************************************************
ElseIf objRS2("Reason")="Post-transplant complication" Then %>
	
		<table>
			<tr><form action="note.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
				<input type="hidden" name="Action" value="Update">
				<td bgcolor="#dbdbdb"><p><font face="Arial Black">Impression</font></p></td>
				<td><textarea rows=2 cols=50 name=txtImpression><%=objRS2("Impression")%></textarea></td>
			</tr>
			<tr></tr>
			<tr><td  bgcolor="#dbdbdb"><p><font face="Arial Black">Physical Exam</font></p></td>
				<td><textarea rows=2 cols=50 name=txtPhysical><%=objRS2("Physical")%></textarea></td>
			</tr>
			<tr></tr>
			<tr><td  bgcolor="#dbdbdb"><p><font face="Arial Black">Plan</font></p></td>
				<td><textarea rows=2 cols=50 name=txtPlan><%=objRS2("Plan")%></textarea></td>
			</tr>
			<tr><td colspan="2">
						<%If FullAccess then%>
						<input type=submit name=btnSubmit value="Save">
						<%End If%>
					</form>
				</td>
			</tr>
			</table>
			<hr>
			<table>
			<tr>
			<td>
			<form target="report" action="roundingNote.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString ("IPID")%>" method=post name=frmDisplay>
			<input type=submit name=btnSubmit value="Rounding Note"></form>
			</td>
			</tr>
			</table>
			<%
' *******************************************************************************************************
' * Step4: If the admission reason is donor
' *******************************************************************************************************
ElseIf objRS2("Reason")="Donor" Then%>
		
		<table>
			<tr><form action="note.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
				<input type="hidden" name="Action" value="Update">
				<td bgcolor="#dbdbdb"><p><font face="Arial Black">Impression</font></p></td>
				<td><textarea rows=2 cols=50 name=txtImpression><%=objRS2("Impression")%></textarea></td>
			</tr>
			<tr></tr>
			<tr><td  bgcolor="#dbdbdb"><p><font face="Arial Black">Physical Exam</font></p></td>
				<td><textarea rows=2 cols=50 name=txtPhysical><%=objRS2("Physical")%></textarea></td>
			</tr>

			<tr></tr>
			<tr><td  bgcolor="#dbdbdb"><p><font face="Arial Black">Plan</font></p></td>
				<td><textarea rows=2 cols=50 name=txtPlan><%=objRS2("Plan")%></textarea></td>
			</tr>
			<tr><td colspan="2">
						<%If FullAccess then%>
						<input type=submit name=btnSubmit value="Save">
						<%End If%>
					</form>
				</td>
			</tr>
			</table>
			<hr>
			<table>
			<tr>
			<td>
			<form target="report" action="roundingNote.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString ("IPID")%>" method=post name=frmDisplay>
			<input type=submit name=btnSubmit value="Rounding Note"></form>
			</td>

			</tr>
			</table>
			<%
' *******************************************************************************************************
' * Step5: If the admission reason is any other
' *******************************************************************************************************
Else%>
		
		<table>
			<tr><form action="note.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
				<input type="hidden" name="Action" value="Update">
				<td bgcolor="#dbdbdb"><p><font face="Arial Black">Impression</font></p></td>
				<td><textarea rows=2 cols=50 name=txtImpression><%=objRS2("Impression")%></textarea></td>
			</tr>
			<tr></tr>
			<tr><td  bgcolor="#dbdbdb"><p><font face="Arial Black">Physical Exam</font></p></td>
				<td><textarea rows=2 cols=50 name=txtPhysical><%=objRS2("Physical")%></textarea></td>
			</tr>
			<tr></tr>
			<tr><td  bgcolor="#dbdbdb"><p><font face="Arial Black">Plan</font></p></td>
				<td><textarea rows=2 cols=50 name=txtPlan><%=objRS2("Plan")%></textarea></td>
			</tr>
			<tr><td colspan="2">
					<%If FullAccess then%>
						<input type=submit name=btnSubmit value="Save">
						<%End If%>
					</form>
				</td>
			</tr>
			</table>
			
<%End If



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

