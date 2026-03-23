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
					Dim MindRSApp2
					Dim conn_mind

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

                    Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
					conn_mind.Execute("SET lockmode session where readlock = nolock")

					Set conn_tatyana = Server.CreateObject("ADODB.Connection")
					conn_tatyana.Open Session("conn_mind")
					conn_tatyana.Execute("SET lockmode session where readlock = nolock")

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1


					%>



<br><center><font size=+2>UWMC Transplant Program</font></center>
							<center><font size=+1>admission data</font></center>
						<center><font size=+1>Mind Lab Data as of <%=Date%> </font></center>
						<br>
						<br>


<%

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select * from max_adm.viewLiverTransplants  ", oConn,1,3

%>



<table border=1 cellpadding="0" cellspacing="0" width="100%">
	
	<th>U#</th>
	<th>lastname   </th>
	<th>Firstname</th>
	<th>Status</th>
	<th>TxDate</th>
	<th>AdmitDPT</th>
	<th>AdmitDate</th>
	<th>DiscDate</th>
  
	
	
<%Do while not objRS1.EOF


 ' get scheduled appt date
				  
	Set MindRSApp = conn_mind.Execute("SELECT distinct t.unit_cd, t.svc_cd, s.sv_dt, t.svc_start_dt,s.disch_dt, t.unit_start_dt, t.* " & _
            " FROM sv_ip s,transfer t left join service sv on t.svc_cd = sv.svc_cd" & _
            " WHERE s.pat_no = 'U" & Replace(objRS1("HospitalNum"),"-","") & "'" & _
            " AND s.pat_no = t.pat_no" & _
            " AND  t.unit_cd <> 'IR'" & _
            " AND  t.unit_cd <> 'ULT'" & _
            " AND  t.unit_cd <> 'MOR'" & _
            " AND  t.unit_cd <> 'DIG'" & _
            " AND  t.unit_cd <> 'SPP'" & _
            
            " AND t.svc_start_dt > date('"&objRS1("TxDate")&"')-date('2 days')" & _
            " AND t.svc_start_dt < date('"&objRS1("TxDate")&"')+date('20 days')" & _
            " AND s.sv_seq = t.sv_seq" & _	
            " Order by t.svc_start_dt " )
		
			

             Do while not   MindRSApp.EOF 
             
          
				 				  
				 %>
				  <tr>
			<td><%=objRS1("HospitalNum")%></td>
			<td><%=objRS1("Lastname")%></td>
			<td><%=objRS1("firstname")%>&nbsp;</td>
			<td><%=objRS1("PatientStatus")%>&nbsp;</td>
			<td><%=objRS1("TxDate")%>&nbsp;</td>
			<td><%=MindRSApp("svc_cd")%></td> 
			<td><%=MindRSApp("svc_start_dt")%></td>
     		
     		<%MindRSApp.MoveNext
     		if not MindRSApp.EOF then%>
     		<td><%=MindRSApp("svc_start_dt")%></td>    
     		<%else %>
     		<td>&nbsp;</td>    
     		<%end if %>
			
		</tr>
		<%
        
        Loop
				  
	                MindRSApp.Close
				  Set MindRSApp = Nothing	

objRS1.MoveNext
Loop%>
</table>


<%objRS1.Close
Set objRS1 = Nothing

					conn_mind.Close
					Set conn_mind = Nothing

					conn_tatyana.Close
					Set conn_tatyana = Nothing
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>