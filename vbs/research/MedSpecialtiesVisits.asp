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
					

					Set conn_tatyana = Server.CreateObject("ADODB.Connection")
					conn_tatyana.Open Session("conn_mind")
				

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1


					%>



<br><center><font size=+2>UWMC Transplant Program</font></center>
							<center><font size=+1>Laboratory Results</font></center>
						<center><font size=+1>Mind Lab Data as of <%=Date%> </font></center>
						<br>
						<br>




<table border=1 cellpadding="0" cellspacing="0" width="100%">
	
	<th>U#</th>
	<th>Service</th>
	<th>Type</th>
	<th>Status</th>
	<th>Date</th>
    <th>provider</th>
	
<%


 ' get scheduled appt date
				  sql = "SELECT  distinct 	a.appt_reason, a.appt_start_dttm,a.appt_status,a.pat_no,a.appt_poc,pe.lname " & _
				  " FROM appt_sch a LEFT OUTER JOIN appt_res ar on a.appt_sch_seq = ar.appt_sch_seq and ar.res_seg_type = 'AIP'  LEFT OUTER JOIN prov_ext pe on ar.res_id = pe.prov_ext_id" & _
				  " WHERE a.appt_poc in ('079')" & _
				   " AND a.appt_start_dttm between  '1/1/2018' and '12/31/2018'" 
			
				  
				  Set MindRSApp = conn_mind.Execute(sql)
				  
				  
	
	
Do While not MindRSApp.EOF	
	%>
		<tr>
			<td><%=MindRSApp("pat_no")%></td>
			<td><%=MindRSApp("appt_poc")%></td>
			<td><%=MindRSApp("appt_reason")%>&nbsp;</td>
			<td><%=MindRSApp("appt_status")%>&nbsp;</td>
			<td><%=MindRSApp("appt_start_dttm")%>&nbsp;</td>
			<td><%=MindRSApp("lname")%></td>
			
		</tr>
<%	


MindRSApp.MoveNext
Loop%>
</table>


<%
MindRSApp.Close
Set MindRSApp = Nothing	


					conn_mind.Close
					Set conn_mind = Nothing

					conn_tatyana.Close
					Set conn_tatyana = Nothing
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>