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
					Dim sql
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim apptDt
					Dim objRS2
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter
					Dim PersonCounter
					Dim MindRS
					Dim MindRS1
					Dim apptStatus
					Dim conn_mind,conn_mindh
					Dim iReason
					PersonCounter = 0

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1

                    Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
					
				


Set objRS1 =  Server.CreateObject("ADODB.Recordset")
 objRS1.Open "Select * from max_adm.ListPostKPAppoint Where (TxDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"') Order by Nurse, TxDate, Patient ", Oconn, 1, 3
   
   
	%>
	
	<br><center><font size=+2>UWMC Kidney/Pancreas Transplant Program</font></center>
						<center><font size=+1>Transplanted between <%=Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%> as of <%=Date%> </font></center>
						<br>
						<br>
	<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<th>#</th>
						<th  align="center">Patient Name</th>
						<th  align="center">U#</th>
						<th align="center">NC</th>
						<th  align="center">Status</th>
						<th  align="center">Transplant Date</th>
						<th  align="center">Last Tx EPIC Appoint.</th>
						<th  align="center">Last MAX Ordered Due Date</th>
		<%Do While not objRS1.EOF
						
						' get scheduled appt date
				  sql = "SELECT max(appt_start_dttm)" & _
				  " FROM appt_sch" & _
				  " WHERE pat_no = 'U" & replace(objRS1("HospitalNum"),"-","") & "'" & _
				  " AND appt_poc IN ('046','536','535','564','565','534','079')" 
				 
				  Set MindRS = conn_mind.Execute(sql)
				  If Not MindRS.EOF Then
				    apptDt = MindRS(0)
				    sql = "SELECT appt_status,rev_status" & _
				     " FROM appt_sch" & _
				     " WHERE pat_no = 'U" & replace(objRS1("HospitalNum"),"-","") & "'" & _
				      " AND appt_poc IN ('046','536','535','564','565','534','079')" & _
				        " AND appt_start_dttm = '"&apptDt&"' " 
				     Set MindRS1 = conn_mind.Execute(sql)
				      If Not MindRS1.EOF Then
				        apptStatus = MindRS1(0)
				      Else
				        apptStatus = ""
				      End If  
				     MindRS1.Close
				     Set MindRS1 = Nothing
				  Else
				    apptDt = ""
				    apptStatus = ""
				  End If
				  MindRS.Close
				  Set MindRS = Nothing
				  
				  
		 Set objRS2 =  Server.CreateObject("ADODB.Recordset")
      objRS2.Open "Select * from TestScheduling Where PatientID = '"&objRS1("PatientID")&"' and TestName = 'Nephrology Appoint' Order by TestDueDate desc ", Oconn, 1, 3
   		  
				  
						%>
						<%PersonCounter = PersonCounter+1%>
						<TR>
						<td width="5%" align="center"><%=PersonCounter%></td>
						<TD width="15%" align="center"><%=objRS1("Patient")%> &nbsp; </TD>
						<TD width="10%" align="center"><%=objRS1("HospitalNum")%> &nbsp; </TD>
						<TD width="15%" align="center"><%=objRS1("Nurse")%> &nbsp; </TD>
						<TD width="10%" align="center"><%=objRS1("PatientStatus")%> &nbsp; </TD>
						<TD width="10%" align="center"> <%=objRS1("TxDate")%>&nbsp; </TD>
						<TD width="35%" align="center"> <%=apptDt&" - "&apptStatus%>&nbsp; </TD>
						<TD width="10%" align="center"> <%if not objRS2.EOF then response.write objRS2("TestDueDate")%>&nbsp; </TD>
						</TR>
						<%objRS1.MoveNext
					
						Loop
												
						%>
						</table>					
	
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

                    conn_mind.Close
					Set conn_mind = Nothing
					
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
