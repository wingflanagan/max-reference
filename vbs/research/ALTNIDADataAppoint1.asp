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
					Dim ifield
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim ObjRS3
					Dim adText
					Dim MindRSApp
					Dim Counter
					Dim sql
					Dim conn_tatyana
					Dim apptDt
					Dim apptType
					Dim conn_mind

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

                    Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
					
				
					adText = 200
					adParamInput = 1


					%>



<br><center><font size=+2>UWMC Transplant Program</font></center>
							<center><font size=+1>Laboratory Results</font></center>
						<center><font size=+1>Mind Lab Data as of <%=Date%> </font></center>
						<br>
						<br>


<%

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select * from max_adm.viewYuIRB47891Unique  ", oConn,1,3

%>



<table border=1 cellpadding="0" cellspacing="0" width="100%">
	
	<th>U#</th>
	<th>Lastname</th>
	<th>Firstname</th>
	<th>PatientStatus</th>
	<th>ReferralDate</th>
	<th>AppointDate</th>
   
	
	
<%Do while not objRS1.EOF


 ' get scheduled appt date
				  
				 
sql = "SELECT max(appt_start_dttm)" & _
" FROM appt_sch" & _
" WHERE pat_no = 'U" & Replace(objRS1("HospitalNum"),"-","") & "'" & _

" AND appt_poc in ('545','544','537','032')" & _
" AND appt_start_dttm > '12/15/2015'" &_
" AND rev_status = 'A'" & _
" AND appt_status in ('COM','AR')" 
Set MindRSApp = conn_mind.Execute(sql)
				 
				  
				  %>
				  
					  
	<%if not MindRSApp.EOF then	 %>
		    <tr>
							  
			<td><%=objRS1("HospitalNum")%></td>
			<td><%=objRS1("LastName")%></td>
			<td><%=objRS1("FirstName")%></td>
			<td><%=objRS1("PatientStatus")%></td>
			<td><%=objRS1("MAXReferralDate")%></td>
		    <td><%=MindRSApp(0)%></td>
			</tr>
		
	<%end if %>		
		<%
				  
				   MindRSApp.Close
				  Set MindRSApp = Nothing	
	objRS1.MoveNext
Loop%>
</table>


<%objRS1.Close
Set objRS1 = Nothing

					conn_mind.Close
					Set conn_mind = Nothing

					
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>