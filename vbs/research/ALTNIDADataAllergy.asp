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
					Dim minlabsdate
					Dim MRN
					Dim sql
					Dim mindRS
					Dim mindRS1
					Dim maxOrigin
					Dim mincollectdate
					Dim mincollectdate1
					Dim conn_mind,conn_mindh
					Dim Labresult
					Dim maxLabDate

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
objRS1.Open "Select * from max_adm.viewLiverTransplants order by  Lastname", oConn,1,3

%>



<table border=1 cellpadding="0" cellspacing="0" width="100%">
	<th>Lastname</th>
	<th>Firstname</th>
	<th>U#</th>
	<th>TxDate</th>
	<th>Allergen</th>
	
	
<%Do while not objRS1.EOF


                    'Find the last Labs date 

					
                    MRN = "U" & Replace(objRS1("HospitalNum"),"-","")

		        
	
	sql = "SELECT a.DESCRIPTION " & _
		" FROM uwEpicClarity.dbo.IDENTITY_ID i (nolock),uwEpicClarity.dbo.ALLERGY a (nolock)" & _
		" WHERE i.IDENTITY_ID  = '" & MRN & "'" & _
		" AND i.IDENTITY_TYPE_ID = 20" & _
		" AND i.PAT_ID = a.PAT_ID "
		Set mindRS = conn_mind.Execute(sql)
			
		
		Do while not MindRS.EOF%>
		
		<tr><td><%=objRS1("Lastname")%></td>
		    <td><%=objRS1("Firstname")%></td>
			<td><%=objRS1("HospitalNum")%></td>
			<td><%=objRS1("TxDate")%></td>
			<td><%=mindRS("DESCRIPTION")%></td>
			
			
		</tr>
		
		<%MindRS.MoveNext
		Loop
		MindRS.Close
		Set MindRS = Nothing %>
<%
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