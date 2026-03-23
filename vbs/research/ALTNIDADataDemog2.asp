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
					Dim Counter
					Dim conn_tatyana
					Dim maxlabsdate
					Dim MRN
					Dim sql
					Dim mindRS
					Dim mindRS1
					Dim maxOrigin
					Dim maxcollectdate
					Dim maxcollectdate1
					Dim conn_mind,conn_mindh
					Dim result
					Dim labdate
					Dim testname

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
					

				
					adCmdStoredProc = 4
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
objRS1.Open "Select * from max_adm.viewBigginsCirrhosisCovid order by MRN, AdmitDate, LabDate", oConn,1,3
	
%>



<table border=1 cellpadding="0" cellspacing="0" width="100%">
	
	<th>MRN</th>
	<th>Lastname</th>
	<th>Firstname</th>
	<th>DOB</th>
	<th>Gender</th>
	<th>Race</th>
	<th>AdmitDate</th>
	<th>DischargeDate</th>
	<th>HospitalSite</th>
	<th>Diagnosis</th>
	<th>LabDate</th>
	<th>LabResult</th>

	
<%Do while not objRS1.EOF


                    'Find Demographics
					
                	
                    Set MindRS = conn_mind.Execute("SELECT distinct a.*,raceDesc=isnull(d.code_descr,a.race)" & _
					" FROM vw_pat_addr_phone a left join dd_code d ON a.race = d.code_value and d.attr_name = 'pat_race'" & _
					" WHERE a.pat_no = '"&objRS1("MRN")&"'")
                    
			            
                	    
		       if not MindRS.EOF then
						    
					   
					 %>
		<tr>
			<td><%=objRS1("MRN")%></td>
			<td><%=MindRS("pat_lname")%></td>
			<td><%=MindRS("pat_fname")%></td>
			<td><%=MindRS("birth_dt")%></td>
			<td><%=MindRS("sex")%></td>
			<td><%=MindRS("raceDesc")%></td>
			<td><%=objRS1("AdmitDate")%></td>
			<td><%=objRS1("DischargeDate")%></td>
			<td><%=objRS1("HospitalSite")%></td>
			<td><%=objRS1("Diagnosis")%></td>
			<td><%=objRS1("LabDate")%></td>
			<td><%=objRS1("COVIDPCR")%></td>
			
			
		</tr>
	<%  
	
	
	Else
	 %>
		<tr>
			<td><%=objRS1("MRN")%></td>
			<td></td>
			<td></td>
			<td></td>
			<td></td>
			<td></td>
			<td><%=objRS1("AdmitDate")%></td>
			<td><%=objRS1("DischargeDate")%></td>
			<td><%=objRS1("HospitalSite")%></td>
			<td><%=objRS1("Diagnosis")%></td>
			<td><%=objRS1("LabDate")%></td>
			<td><%=objRS1("COVIDPCR")%></td>
			
			
		</tr>
	<%  
	
	end If 

	 MindRS.Close
	 Set MindRS = Nothing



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