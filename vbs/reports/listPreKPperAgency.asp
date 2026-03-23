<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
		<p>


					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim strSQL4
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim objRS2
					Dim objRS3
					Dim strSQL2
					Dim strSQL3
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim apptDt
					Dim strSQL5
					Dim objRS5
					Dim strSQL6
					Dim sql
					Dim MDName
					Dim objRS6
					Dim objCmd3
					Dim PtStatus
					Dim objRS
					Dim adText
					DIm strSQL
					Dim conn_mind
					Dim Counter
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")

					adCmdStoredProc = 4
					adInteger = 3
					adText = 200
					adParamInput = 1

                    'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing

					%>

<%

If Request.Form("btnSubmit") = "Save" Then

				'Set required variables
				adCmdText = 1

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select ReferralID from max_adm.listKPperNCperAgency where Address1 = '"&Request.Form("txtAgency")&"' and EmployFName = '"&Request.Form("txtNC")&"' ORDER BY LName, Status, PatientStatus", Oconn, 1, 3

				Do While not objRS1.EOF
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxKPClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					 strSQL = strSQL & ", OutsideWUComment = '"& Cstr(newstr(Request.Form("txtOutsideWUComment"&objRS1("ReferralID"))))&"'"
					 strSQL = strSQL & ", LKDinfo = '"& Cstr(newstr(Request.Form("txtLKDinfo"&objRS1("ReferralID"))))&"'"

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & objRS1("ReferralID")&") "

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
					objRS1.MoveNext
					Loop

				objRS1.Close
				Set objRS1 = Nothing
      End If
		
        Set objRS =  Server.CreateObject("ADODB.Recordset")
		objRS.Open "Select * from max_adm.listKPperNCperAgency where Address1 = '"&Request.Form("txtAgency")&"' and EmployFName = '"&Request.Form("txtNC")&"' ORDER BY LName, Status, PatientStatus", Oconn, 1, 3
	
	    If objRS.EOF then
	    response.write "<font color=red>NO PATIENTS FOUND</font>"
	    Else
		MDName = objRS("LName")
		End If

	%>


	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1><%=Request.Form("txtNC")%>'s Patient Status Report for <%=Request.Form("txtAgency")%> in <%=objRS("City")%> as of <%=Date%> </font></center>
						<br>
						<br>
	<table border=0 cellpadding="0" cellspacing="0" width="100%">		
	<tr><td colspan="7">
	<form action="listPreKPperAgency.asp" method=post name=frmDisplay>
			<input type="hidden" name="Action" value="Update">
			<input type="hidden" name="txtAgency" value="<%=Request.Form("txtAgency") %>">
			<input type="hidden" name="txtNC" value="<%=Request.Form("txtNC") %>">
	<font face="Arial Black"><%="Dr. "&objRS("FName")&" "&objRS("LName")%><br /><br /></font></td></tr>
  
			
			<%if Request.Form("txtNC")="Arlyn" then %>
			<tr ><td><font size=-2><font face="Arial Black">Patient Name</font></td>
			    <td><font size=-2><font face="Arial Black">Patient Status</font></td>
				<td><font size=-2><font face="Arial Black">UW Visits</font></td>
				<td><font size=-2><font face="Arial Black">Living Donor Info</font></td>
				<td><font size=-2><font face="Arial Black">Updates/Comments</font></td>
			</tr>
			<%else %>
			<tr ><td><font size=-2><font face="Arial Black">Patient Name</font></td>
			    <td><font size=-2><font face="Arial Black">Organ Referral</font></td>
				<td><font size=-2><font face="Arial Black">Patient Status</font></td>
				<td><font size=-2><font face="Arial Black">UW Visits</font></td>
				<td><font size=-2><font face="Arial Black">Updates/Comments</font></td>
			</tr>
			<%end if %>
			<tr><td colspan="7"><hr></td></tr>			
						
	<%Do while not objRS.EOF 
	if not MDName = objRS("LName") then
	    MDName = objRS("LName")
	 %>				
	<tr><td colspan="7"><font face="Arial Black"><%="Dr. "&objRS("FName")&" "&objRS("LName")%><br /><br /></font></td></tr>
  
			<%if Request.Form("txtNC")="Arlyn" then %>
			<tr ><td><font size=-2><font face="Arial Black">Patient Name</font></td>
			    <td><font size=-2><font face="Arial Black">Patient Status</font></td>
				<td><font size=-2><font face="Arial Black">UW Visits</font></td>
				<td><font size=-2><font face="Arial Black">Living Donor Info</font></td>
				<td><font size=-2><font face="Arial Black">Updates/Comments</font></td>
			</tr>
			<%else %>
			<tr ><td><font size=-2><font face="Arial Black">Patient Name</font></td>
			    <td><font size=-2><font face="Arial Black">Organ Referral</font></td>
				<td><font size=-2><font face="Arial Black">Patient Status</font></td>
				<td><font size=-2><font face="Arial Black">UW Visits</font></td>
				<td><font size=-2><font face="Arial Black">Updates/Comments</font></td>
			</tr>
			<%end if %>
			<tr><td colspan="7"><hr></td></tr>
		<%End if
			
			' get scheduled appt date
				  sql = "SELECT max(appt_start_dttm)" & _
				  " FROM appt_sch" & _
				  " WHERE pat_no = 'U" & replace(objRS("HospitalNum"),"-","") & "'" & _
				  " AND appt_poc IN ('079','535','564','565','534')" & _
				  " AND rev_status = 'A'" & _
				  " AND appt_status in ('AR','COM')"
				  Set objRS2 = conn_mind.Execute(sql)
				  If Not objRS2.EOF Then
				    If len(objRS2(0))>0 then  
				          apptDt = FormatDateTime(objRS2(0), 2)
				          End If
				         
				  Else
				    apptDt = ""
				  End If
				  
			
			
			strSQL5 = "Select * from AdditionalStudies Where ReferralID =" &objRS("ReferralID")&"  and (StudyDate is Null) "
			Set objRS5 = Server.CreateObject("ADODB.Recordset")
			objRS5.Open strSQL5, Oconn, 1, 3

			strSQL6 = "Select StartDate from qWUWaitlist Where ReferralID =" &objRS("ReferralID")&"  order by StartDate asc"
			Set objRS6 = Server.CreateObject("ADODB.Recordset")
			objRS6.Open strSQL6, Oconn, 1, 3
			
			%>
			<%if objRS("Status")="Activated" then %>
			<tr <%If Request.Form("btnSubmit") = "Print Preview" Then response.write "" else response.write "bgcolor='#CEE3F6'"%>>
			<%elseif  InStr(objRS("PatientStatus"),"Deferred")>0 or InStr(objRS("PatientStatus"),"Pending")>0 then %>
			<tr <%If Request.Form("btnSubmit") = "Print Preview" Then response.write "" else response.write "bgcolor='#F8E0EC'"%>>
			<%else %>
			<tr <%If Request.Form("btnSubmit") = "Print Preview" Then response.write "" else response.write "bgcolor='#F5ECCE'"%>>
			<%end if %>
				<td width="20%"><font size=-2><font face="Arial Black"><a target=Patient href=<%=Session("max2Url")%>default.aspx?tab=demog&page=vbs/patient/summary.asp&ID=<%=objRS("PatientID")%>&MRN=U<%=Replace(objRS("HospitalNum"),"-","")%>><%=objRS("PatientName")%></a><br />DOB: <%=objRS("DOB")%></font></td>
				<%if Request.Form("txtNC")<>"Arlyn" then %>
				<td width="15%"><font size=-2><%=objRS("ReferralDate")&" for "&objRS("Organ")%></td>
				<%end if %>
				<td width="15%"><font size=-2><font face="Arial Black"><%=objRS("PatientStatus")%></font><%If not objRS6.EOF and objRS("Status")="Activated" then Response.Write "<br>Listing date: "&objRS6("StartDate")%><%if Len(objRS("FirstDialysis"))>0 then response.write "<br>Dialysis start: "&objRS("FirstDialysis")  %><%If Len(objRS("GFRQualDate"))>0 then response.write "<br>GFR listing Date: "&objRS("GFRQualDate")%><%if objRS("CPRA")>0 then response.write "<br><b>CPRA: "&objRS("CPRA")&"</b>"  %></td>
				<td width="15%"><font size=-2>
				Tx Clinic: <%if not objRS2.EOF then response.write apptDt %>
				</td>
				<%if Request.Form("txtNC")="Arlyn" then %>
				        <td width="15%"><font size=-2>
				        <%If Request.Form("btnSubmit") = "Print Preview" Then%>
				        <%=objRS("LKDinfo")%> </td>
				        <%else %>
				        <textarea rows=4 cols=25 style="font:8pt Arial" name="txtLKDinfo<%=objRS("ReferralID")%>"><%=objRS("LKDinfo")%></textarea> </td>
				        <%end if %> 
				        </td>
				        <td width="35%"><font size=-2>
        								               							
				        <%If Request.Form("btnSubmit") = "Print Preview" Then%>
				        <%=objRS("OutsideWUComment")%> </td>
				        <%else %>
				        <textarea rows=4 cols=25 style="font:8pt Arial" name="txtOutsideWUComment<%=objRS("ReferralID")%>"><%=objRS("OutsideWUComment")%></textarea> </td>
				        <%end if %> 
				<%else %>
				        <td width="15%"><font size=-2>
        								
				        <%Do while not objRS5.EOF
				        If objRS5("Study")="Other specify" then%>
					        <br><%=objRS5("Other")%>
				        <%Else%>
				         <br><%=objRS5("Study")&" "&objRS5("Other")%>
				        <%End IF%>
				        <%objRS5.MoveNext
					        Loop
        					
				        objRS5.Close
				        Set objRS5 = Nothing	
				        %>
        							
				        <%If Request.Form("btnSubmit") = "Print Preview" Then%>
				        <br><%=objRS("OutsideWUComment")%> </td>
				        <%else %>
				        <br><textarea rows=4 cols=25 style="font:8pt Arial" name="txtOutsideWUComment<%=objRS("ReferralID")%>"><%=objRS("OutsideWUComment")%></textarea> </td>
				        <%end if %> 
				
				<%end if %>
			</tr>
			<tr><td colspan="7"><hr></td></tr>
			<%	objRS2.Close
				Set objRS2 = Nothing
						
				objRS6.Close
				Set objRS6 = Nothing
			
			objRS.MoveNext
			
			Loop%>
			</table>
			<%If Request.Form("btnSubmit") = "Print Preview" Then%>
			<%else %>
			<%If FullAccess then%>
					<input type=submit name=btnSubmit value="Save">
					<Input Type="reset" Value="Reset">
								
					<%End If%>
					<input type=submit name=btnSubmit value="Print Preview">
			<%end if %>		
			</form>
			<br><br>
			<form action="listPreKPperAgencyFax.asp" method=post name=frmDisplay>
			
			<input type="hidden" name="txtAgency" value="<%=Request.Form("txtAgency") %>">
			<input type="hidden" name="txtNC" value="<%=Request.Form("txtNC") %>">
			    <%If FullAccess then%>
					<input type=submit name=btnSubmit value="Fax Version">
					<br> Comments to add to Fax:<br><textarea rows=15 cols=100 name="txtFaxMessage" ></textarea> 								
					<%End If%>
					
			
			</form>
<%

		'Close and dereference database objects
				objRS.Close
				Set objRS = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
