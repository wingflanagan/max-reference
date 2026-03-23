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
					Dim MindRS1
					Dim MindRS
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
	            	Dim apptDt

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
		
					
					


					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Post KP Transplant Recipients Less than 3 Years Out and Last Labs Drawn over 90 days as of <%=Date%> </font></center>
						<br>
						<br>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>NC</th>
<th>Patient Name</th>
<th>U#</th>
<th>Status</th>
<th>Tx Date</th>
<th>Last Labs</th>
<th>Days from Last Labs</th>	
<th>EPIC Neph. Appoint.</th>
<th>Referring MD</th>
<th>Use CareEverywhere</th>	
<th>Alert</th>		

<%
		Set objRS = Server.CreateObject("ADODB.recordset")
		objRS.Open "Select* from max_adm.listKPTxLess3Years where EmployFName='"&Request.Form("txtNC")&"' order by EmployFName, TxDate ", oConn, 1, 3
		
	
	
Do While Not objRS.EOF	
	       
		 MRN = "U" & Replace(objRS("HospitalNum"),"-","")
		
		 
		' get scheduled appt date
  sql = "SELECT max(appt_start_dttm)" & _
  " FROM appt_sch" & _
  " WHERE pat_no = 'U" & replace(objRS("HospitalNum"),"-","") & "'" & _
  " AND appt_poc IN ('079','485','046','535','564','565','534')" & _
  " AND rev_status = 'A'" & _
  " AND appt_status in ('AR','SCH','COM')"
  Set MindRS = conn_mind.Execute(sql)
  If Not MindRS.EOF Then
    apptDt = MindRS(0)
  Else
    apptDt = ""
  End If
  MindRS.Close
  Set MindRS = Nothing
					
		
		set objRS4 = Server.CreateObject("ADODB.Recordset")
		objRS4.Open "Select isnull(max(LabDate),GetDate())  as maxlabdate From ImmunoReview Where PatientID="&objRS("PatientID")&" " , oConn, 1, 3
		
		
		  maxdate = objRS4("maxlabdate")
		
	
		objRS4.close
		Set objRS4 = Nothing
		
		
	    	
 %>	

  
  <%If DATEDIFF("d", maxdate, NOW())>90 then%>
 <TR> 
 <td><%=objRS("EmployFName")%></td>
 <td><%=objRS("FirstName")&" "&objRS("LastName")%></td>
 <td><%=objRS("HospitalNum") %></td>
 <td><%=objRS("PatientStatus") %></td>
 <td><%=objRS("TxDate") %></td>
 <td><%=maxdate%></td>
 <td><%=DATEDIFF("d", maxdate, NOW()) %></td>
 <td><%=apptDt %>&nbsp;</td>
 <td><%=objRS("Lname")%></td>
 <td><%=objRS("Careeverywhere") %></td>
 <td><%=objRS("Alert") %></td>
 </TR> 
<%end if %>
  

 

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
