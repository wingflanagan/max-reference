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
					Dim conn_mind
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
					Dim adVarChar
					Dim adInteger
					Dim adDate
	            	Dim maxdate
	            	maxdate=""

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
						<center><font size=+1>Post 6 Month - 1 Year Liver Transplant Recipients with Labs past 60 Days as of <%=Date%> </font></center>
						<br>
						<br>				

<%
		Set objRS = Server.CreateObject("ADODB.recordset")
		objRS.Open "Select* from max_adm.listLiverTxOver1Year where DaysOut between 182 and 365", oConn, 1, 3
		
		
		Set objRS1 = Server.CreateObject("ADODB.Recordset")
		            adVarChar = 200
					adInteger = 3
					adDate = 7

					
					'Our PatientName or result field
        				objRS1.Fields.Append "PatientName", adVarChar, 200
        			
        			'Our U number field
        				objRS1.Fields.Append "HospitalNum", adVarChar, 20
        			
					'Our TxDate field
        				objRS1.Fields.Append "TxDate", adDate, 50

					'Our LabDate field
        				objRS1.Fields.Append "LabDate", adDate, 50
        				
        			'Our DaysOut field
        				objRS1.Fields.Append "DaysOut", adinteger, 15
			
        			
					'Open the recordset
					objRS1.Open
	
	Do While Not objRS.EOF	
	        Set MindRS1 = conn_mind.Execute("SELECT max(vw_lab_batt_result_mcode.collect_dttm) as maxcollectdate FROM vw_lab_batt_result_mcode WHERE test_mcode IN ( 'CSA', 'CSPR','SIROL','TACRO','FK506') and  pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' ")
		set objRS4 = Server.CreateObject("ADODB.Recordset")
		objRS4.Open "Select max(LabDate) as maxlabdate From LabValues Where (LabNum between 37 and 39) and PatientID="&objRS("PatientID")&" " , oConn, 1, 3
		If not ISNULL(objRS4("maxlabdate")) and not ISNULL(MindRS1("maxcollectdate") ) then
			If MindRS1("maxcollectdate") > objRS4("maxlabdate") then
			maxdate = MindRS1("maxcollectdate")
			Else
			maxdate = objRS4("maxlabdate")
			End IF
		elseif ISNULL(objRS4("maxlabdate")) then
		maxdate =MindRS1("maxcollectdate")
		Elseif ISNULL(MindRS1("maxcollectdate") ) then
		maxdate = objRS4("maxlabdate")
		End If
		objRS4.close
		Set objRS4 = Nothing
		MindRS1.close
		Set MindRS1 = Nothing
	
	    'Loop through the recordset objRS adding each record to the objRS1
		'Create a new row in our recordset
		If len(maxdate)>0 and DATEDIFF("d", maxdate, NOW())> 60 then 
     					 objRS1.AddNew
     					 objRS1("PatientName") = objRS("FirstName")&" "&objRS("LastName")
        			     objRS1("HospitalNum") = objRS("HospitalNum")
						 objRS1("TxDate") = objRS("TxDate")
						 objRS1("LabDate") = maxdate
						 objRS1("DaysOut") = DATEDIFF("d", maxdate, NOW())
						objRS1.Update			
		End If				
	
	objRS.MoveNext
	Loop	

     objRS1.Sort = "DaysOut desc "   

	%>


<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>Patient Name</th>
<th>U#</th>
<th>Tx Date</th>
<th>Last Labs</th>
<th>Days from Last Labs</th>
<%Do While not objRS1.EOF%>
<tr>
  <td><%=objRS1("PatientName") %></td>
 <td><%=objRS1("HospitalNum") %></td>
  <td><%=objRS1("TxDate") %></td>
  <td><%=objRS1("LabDate") %></td>
 <td><%=objRS1("DaysOut") %></td>

</TR>
<%objRS1.MoveNext
	Loop
	objRS1.Close
	Set objRS1 = Nothing%>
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
