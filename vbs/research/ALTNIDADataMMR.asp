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
					Dim MRN

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

                    Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
					conn_mind.Execute("SET lockmode session where readlock = nolock")

					
					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1


					%>



<br><center><font size=+2>UWMC Transplant Program</font></center>
							<center><font size=+1>Vaccination Results</font></center>
						<center><font size=+1>EPIC Vaccination Data as of <%=Date%> </font></center>
						<br>
						<br>


<%

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select * from max_adm.viewPerkinsLivingKQA ", oConn,1,3

MRN = "U"&Replace(objRS1("HospitalNum"),"-","")%>



<table border=1 cellpadding="0" cellspacing="0" width="100%">
	
	
	
	
<%


 ' get scheduled vaccination date
             
 
				  sql = "SELECT Immuniz,ImmunizDt,ImmunizDose" & _
					" FROM Immuniz" & _
					" WHERE MRN = '" & MRN & "'" & _
					" AND (Immuniz like 'MMR%' Or Immuniz like 'measles/mumps/rubella%')" & _
					" ORDER BY ImmunizDt desc"
				  
				  Set MindRSApp = oConn.Execute(sql)
				  Do while  Not MindRSApp.EOF 
				    apptDt = MindRSApp("ImmunizDt")%>
				    
				    <tr>
			        <td><%=objRS1("HospitalNum")%></td>
			        <td><%=objRS1("Patientname")%></td>
			        <td><%=objRS1("PatientType")%>&nbsp;</td>
			        <td><%=objRS1("PatientStatus")%>&nbsp;</td>
			        <td><%=objRS1("TxDate")%>&nbsp;</td>
        			
			        <td><%=objRS1("ComDate")%>&nbsp;</td>
		            <td><%=objRS1("Message")%>&nbsp;</td>
			        <td><%=apptDt%>&nbsp;</td>
        			
			        <td></td>

			        <td></td>
			        <td></td>
        			
		        </tr>
				    
				    
				    <%MindRSApp.MoveNext
                    Loop
				  MindRSApp.Close
				  Set MindRSApp = Nothing	
	
	
	%>
		<tr>
			<td><%=objRS1("HospitalNum")%></td>
			<td><%=objRS1("Patientname")%></td>
			<td><%=objRS1("PatientType")%>&nbsp;</td>
			<td><%=objRS1("PatientStatus")%>&nbsp;</td>
			<td><%=objRS1("TxDate")%>&nbsp;</td>
			
			<td><%=objRS1("ComDate")%>&nbsp;</td>
		    <td><%=objRS1("Message")%>&nbsp;</td>
			<td><%=apptDt%>&nbsp;</td>
			
			<td></td>

			<td></td>
			<td></td>
			
		</tr>
<%	


%>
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