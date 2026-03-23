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
objRS1.Open "Select * from max_adm.viewJohnsonPatientZip  ", oConn,1,3

%>



<table border=1 cellpadding="0" cellspacing="0" width="100%">
	
	<th>U#</th>
	<th>Firstname</th>
	<th>Lastname</th>
	<th>status</th>
	<th>NC</th>
	<th>AppointDate</th>
   
	
	
<%Do while not objRS1.EOF


 ' get scheduled appt date
				  
				 
				 Set MindRSApp = conn_mind.Execute("SELECT *" & _
" FROM appt_sch" & _
" WHERE pat_no = 'U" & Replace(objRS1("HospitalNum"),"-","") & "'" & _
 " AND appt_poc in ('535','565','564','534')" & _
 " AND rev_status = 'A'" & _
  " AND appt_status in ('SCH') order by appt_start_dttm "  )

				 
				 	
				  
				  %>
				  <tr>
				 
			<td><%=objRS1("HospitalNum")%></td>
			<td><%=objRS1("FirstName")%></td>
			<td><%=objRS1("LastName")%></td>
			<td><%=objRS1("PatientStatus")%></td>
			<td><%=objRS1("EmployFName")%></td>
			<td><%if not MindRSApp.EOF then response.write MindRSApp("appt_start_dttm") else response.write ""%></td>
		    
			
		</tr>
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