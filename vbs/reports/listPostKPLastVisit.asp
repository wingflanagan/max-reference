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
					Dim conn_tatyana
					Dim adCmdStoredProc
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter
					Dim MindRSApp
					Dim adVarChar
					Dim conn_mind
					Dim conn_mindh
					Dim MRN
					DIm sql
					Dim adInteger
					Dim minddate
					Dim adDate
	            	Dim maxdate
	            	maxdate=""
	            	Dim requestedMonths 
	            	Dim LookUpDate
	            	Dim maxcollectdate
	            	Dim maxcollectdate1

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
						<center><font size=+1>Post KP Transplant Recipients Less than 3 Years Out and Last Clinic Visit as of <%=Date%> </font></center>
						<br>
						<br>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>NC</th>
<th>Patient Name</th>
<th>U#</th>
<th>Status</th>
<th>Tx Date</th>
<th>Last Clinic Visit</th>
<th>Ordered Clinic Visit</th>				

<%
		Set objRS = Server.CreateObject("ADODB.recordset")
		objRS.Open "Select* from max_adm.listKPTxLess3Years where EmployFName='"&Request.Form("txtNC")&"' order by EmployFName, TxDate ", oConn, 1, 3
		
	
	
Do While Not objRS.EOF	
	       
		
		 
		sql = "SELECT  max(appt_start_dttm) as maxappoint " & _
				  " FROM appt_sch" & _
				  " WHERE pat_no = 'U" & replace(objRS("HospitalNum"),"-","") & "'" & _
				  " AND appt_poc in ('046','535','564','565','534','079')" & _
				   " AND rev_status = 'A'" & _
				  " AND appt_status in ('AR','COM')"
				  
				  Set MindRSApp = conn_mind.Execute(sql)
				  If Not MindRSApp.EOF Then
				    apptDt = MindRSApp("maxappoint")
				    
				  Else
				    apptDt = ""
				   
				  End If
				  MindRSApp.Close
				  Set MindRSApp = Nothing	
				  
				  
				  
		 		 
			    	
 %>	
 <TR> 
 <td><%=objRS("EmployFName")%></td>
 <td><%=objRS("FirstName")&" "&objRS("LastName")%></td>
 <td><%=objRS("HospitalNum") %></td>
 <td><%=objRS("PatientStatus") %></td>
 <td><%=objRS("TxDate") %>&nbsp;</td>
 <td><%=mapptDt%>&nbsp;</td>
 <td>&nbsp;</td>
 </TR>

 

<%
objRS.MoveNext
	Loop
	%>
</table>
<%'Close and dereference database objects
objRS.Close
Set objRS = Nothing
                    conn_mind.Close
					Set conn_mind = Nothing
           
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
