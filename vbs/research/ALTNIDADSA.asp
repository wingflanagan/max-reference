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
					Dim labdate
					Dim labresult
					Dim ObjRS3
					Dim adText
					Dim Counter
					Dim conn_tatyana
					Dim maxlabsbili
					Dim MRN
					Dim sql
					Dim mindRS
					Dim mindRS1
					Dim minOrigin
					Dim maxcollectbili
					Dim maxcollectbili1
					Dim conn_mind,conn_mindh
					

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

									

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
objRS1.Open "Select * from max_adm.viewLecaAllosureLabs ", oConn,1,3

%>



<table border=1 cellpadding="0" cellspacing="0" width="100%">
	<th>Name</th>
	<th>U</th>
	<th>TxDate</th>
	<th>AlloDate</th>
	<th>LabDate</th>
	<th>DSA</th>
	
	
<%Do while not objRS1.EOF%>

            <tr><td><%=objRS1("Name")%></td>
		    <td><%=objRS1("MRN")%></td>
		   <td><%=objRS1("Txdate")%></td>
		    <td><%=objRS1("Allodate")%></td>
			
                  <%               
                	MRN = "U" & Replace(objRS1("MRN"),"-","")
                	
                   	
	
                set objRS = Server.CreateObject("ADODB.Recordset")
                    objRS.Open "Select * From DSAResults Where PatientID="&objRS1("PatientID")&"  and SampleDate< dateadd(d,3,'"&objRS1("Allodate")&"')  and  Results is not null order by SampleDate desc " , oConn, 1, 3
                    'objRS.Open "Select * From DSAResults Where PatientID="&objRS1("PatientID")&"  and  Results is not null order by SampleDate desc " , oConn, 1, 3
            		
            		labdate=""
					labresult= ""
    
					    if not objRS.EOF then
					       
					        labdate=objRS("SampleDate")
					        labresult=objRS("Results") 
					        
					End If    

	%>
		
			<td><%=labdate%></td>
			<td><%=labresult%></td>
	
	
	<%
	objRS.Close
    Set objRS = Nothing
	
    
   %>
    
  		</tr>
<%	


objRS1.MoveNext
Loop%>
</table>


<%objRS1.Close
Set objRS1 = Nothing

										
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>