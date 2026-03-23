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
					Dim objRS4
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim objRS2
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim strSQL5
					Dim objRS5
					Dim strSQL6
					Dim objRS6
					Dim objRS
					Dim adText
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adText = 200
					adParamInput = 1


					%>

<%If Request.Form("txtTeam")="Pre-transplant" then

Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objRS = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListQuaterlyKPPre"
		objCmd.CommandType = adCmdStoredProc

		objParm2.Name = "Physician"
		objParm2.Type = adInteger
		objParm2.Direction = adParamInput
		objParm2.Value = Request.Form("cboProviderID")
		objCmd.Parameters.Append objParm2

		Set objRS = objCmd.Execute
		
ElseIf Request.Form("txtTeam")="Post-transplant" then
	Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objRS = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListQuaterlyKPPost"
		objCmd.CommandType = adCmdStoredProc

		objParm2.Name = "Physician"
		objParm2.Type = adInteger
		objParm2.Direction = adParamInput
		objParm2.Value = Request.Form("cboProviderID")
		objCmd.Parameters.Append objParm2

		Set objRS = objCmd.Execute

End If		%>

	<%If not objRS.EOF then	%>
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1><%=Request.Form("txtTeam")%> Patient Status Report for <%=objRS("ReferringMD")%> <%If Len(objRS("Prefixe"))>0 then response.write ", "&objRS("Prefixe")%> as of <%=Date%> </font></center>
						<br>
						<br>

			<table border=0 cellpadding="0" cellspacing="0" width="100%">
			<tr><td><font size=-2><font face="Arial Black">Patient Name</font></td>
				<td><font size=-2><font face="Arial Black">Organ</font></td>
				<td><font size=-2><font face="Arial Black">Patient Status</font></td>
				<td><font size=-2><font face="Arial Black">Transplant Date/Tests Needed</font></td>
			</tr>
			<tr><td colspan="4"><hr></td></tr>
			<%Do while not objRS.EOF

			strSQL5 = "Select * from AdditionalStudies Where ReferralID =" &objRS("ReferralID")&"  and (StudyDate>'"&Date()&"' or StudyDate is Null) "
			Set objRS5 = Server.CreateObject("ADODB.Recordset")
			objRS5.Open strSQL5, Oconn, 1, 3

			strSQL6 = "Select StartDate from qWUWaitlist Where ReferralID =" &objRS("ReferralID")&"  order by StartDate asc"
			Set objRS6 = Server.CreateObject("ADODB.Recordset")
			objRS6.Open strSQL6, Oconn, 1, 3%>
			
			<tr>
				<td width="25%"><font size=-2><font face="Arial Black"><%=objRS("PatientName")%><br />DOB: <%=objRS("DOB")%><br />Attending: <%=objRS("Name")%></font></td>
				<td width="20%"><font size=-2><%=objRS("Organ")%></td>
				<td width="25%"><font size=-2><%=objRS("Status")&"/"%><%=objRS("PatientStatus")%><%If not objRS6.EOF and objRS("Status")="Activated" then Response.Write "<br>Listing date: "&objRS6("StartDate")%><%If Len(objRS("FirstDialysis"))>0 then  Response.Write "<br>Initiation of Dialysis: "&objRS("FirstDialysis")%><%If Len(objRS("ABO"))>0 then  Response.Write "<br>ABO: "&objRS("ABO")%><%If Len(objRS("CPRA"))>0 then  Response.Write "<br>CPRA: "&objRS("CPRA")%></td>
				<td width="30%"><font size=-2><%if Len(objRS("TxDate"))>0 then Response.Write"tx date: "&objRS("TxDate")%>
				<%If not objRS5.EOF then Response.Write "Tests needed:"
				Do while not objRS5.EOF
				If objRS5("Study")="Other specify" then%>
					<br><%=objRS5("Other")%>
				<%Else%>
				 <br><%=objRS5("Study")&" "&objRS5("Other")%>
				<%End IF%>
				<%objRS5.MoveNext
					Loop%>
				 </td>
			</tr>
			<tr><td colspan="4"><hr></td></tr>
			<%objRS5.Close
				Set objRS5 = Nothing
				objRS6.Close
				Set objRS6 = Nothing
			objRS.MoveNext
			Loop%>
			</table>
<%

		objRS.requery%>

				<p style="page-break-before: always">
				
				<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="UWMedicine_TransplantationSvcs_bk.jpg" height="80" width="200"></td>
							
						</tr>
						</table>
						<br><hr>
						<p>
						<%=FormatDateTime(Date,1)%>
						<br>
						<br>
						<br><%=objRS("FName")&" "& objRS("LName")%>, <%if Len(objRS("Prefixe"))>0 then response.Write objRS("Prefixe") else response.Write "M.D."%>
						<%if len(objRS("Address1"))>0 then response.Write "<br>"&objRS("Address1")%>
						<%if len(objRS("Address2"))>0 then response.Write "<br>"&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")%>
						<br>
						<br>
						<br>
						<br>Dear Dr. <%=objRS("LName")%>
						<br>
						<br>Enclosed is a current list of the transplant status for your patients at the University of Washington Medical Center. For your patients that are still in workup for a transplant, please
						let us know if you would like their testing to be coordinated by our office.
						
						<br>
						<br>We would like to again emphasize that transplant outcome is significantly better from a living donor. Please encourage your patients to continue seeking living donors as an option.
						<br />
						<br />To connect with pre-transplant team please contact:
						<br>
						<%if objRS("NurseCoordID")="516" then%>
						<br />Cara Havens, RN
						<br />Pre-Transplant Coordinator
						<br />206-598-6994 phone
						<br />206-598-2201 fax
						<br /><u>cjhavens@uw.edu</u>
						<%elseif objRS("NurseCoordID")="588" then%>
						<br />Arlyn Alm, RN
						<br />Pre-Transplant Coordinator
						<br />206-598-4819 phone
						<br />206-598-2201 fax
						<br /><u>aalm@uw.edu</u>
						<%else %>
						<br />Janette Morantes, RN
						<br />Pre-Transplant Coordinator
						<br />206-598-6679 phone
						<br />206-598-2201 fax
						<br /><u>morantes@uw.edu</u>
						<%end if %>
						<br>
						<br />
						<br />
						<br />Thank you for your patient referrals to UW Medicine Kidney Transplant,
						<br />
						<br />
						<br />
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						 <td>Christopher Blosser, MD<br />Transplant Nephrologist<br />206-385-1849<br /><u>chrisbl@uw.edu</u></td>
						 <td>Nicolae Leca, MD<br />Transplant Nephrologist<br />206-598-5896<br /><u>nleca@uw.edu</u></td>
						 <td>Iris De Castro, MD<br />Transplant Nephrologist<br />206-598-9498<br /><u>icastro@uw.edu</u></td>
						</tr>
						</table>

<%

else%>
<p>No Patient referred by this provider</p>
<%End If
'Close and dereference database objects
				objRS.Close
				Set objRS = Nothing

					Set objCmd = Nothing
					Set objParm2 = Nothing
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
