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
					Dim adDate
					Dim adParamInput
					Dim objRSIm
					Dim adCmdText
					Dim objCmd2
					Dim objRS4bis
					Dim objCmd
					Dim objRSMed
					Dim ofield
					Dim strSQL
					Dim strSQL2
					Dim ObjRS2
					Dim iReason
					Dim objRSTx
					Dim objRS1
					Dim objRS3
					Dim strOpen
					Dim MRN
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter
					Dim MindRS
					Dim sql
					Dim result
                	Dim labdate
                	Dim conn_mind

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")


					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1



					%>

<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Liver Waitlist for Live Liver Donor Allocation Model as of <%=Date%> </font></center>
						<br>
						<br>

						<%

						Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * From max_adm.qLLDPredictiveModel order by Lastname, Firstname "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>

						<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<th>MRN</th>
						<th>Last_Name</th>
						<th>First_Name</th>
						<th>Status</th>
						<th>cmHeight</th>
						<th>kgWeight</th>
						<th>Gender</th>
						<th>Age</th>
						<th>ABO</th>
						<th>PrimDx</th>
						<th>PrimOtherDx</th>
						<th>SecDx</th>
						<th>SecOtherDx</th>
						<th>OtherDx</th>
						<th>Diabetes</th>
						<th>Location</th>
						<th>On_life_support</th>
						<th>MeldScore</th>
						<th>Albumin</th>
						<th>Ascites</th>
						<th>CMVAb</th>
						<th>EBVIgG</th>
						<th>SBP</th>
						<th>Dialysis</th>
						<th>PVT</th>
						<th>PrevAbSurg</th>
						<th>HCVAb</th>
						<th>Encephalopathy</th>
						
<%
Do while not objRS.EOF
Response.write "<tr>"

MRN = "U" & Replace(objRS("HospitalNum"),"-","")
 set objRS1 = Server.CreateObject("ADODB.Recordset")   
 objRS1.Open "Select labdate,LabValue From LabValues Where PatientID="&objRS("PatientID")&"  and LabNum =27   order by LabDate desc " , oConn, 1, 3


            		
         sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		            " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		            " WHERE i1.id = '" & MRN & "'" & _
		            " AND i1.ent_id = i2.ent_id" & _
		            " AND i2.id = l.pat_no" & _
		            " AND l.test_mcode ='ALB' "& _
		            " AND l.result IS NOT NULL "& _
		            " ORDER BY l.collect_dttm  desc"   		
            		
		     		Set MindRS = conn_mind.Execute(sql)		
					
					 result=""
                	 labdate=""					
					    
							
If not MindRS.EOF then
    If not objRS1.EOF then
            If MindRS("collect_dttm") < objRS1("labdate") then
                result = objRS1("labvalue")
			    labdate = objRS1("labdate")
    			
		    Else	
		         If MindRS("result") > -1 Then
					             result = MindRS("result")
					             labdate = MindRS("collect_dttm") 
    					
				 End If
            
            End if
            
      Else  
              If MindRS("result") > -1 Then
					         result = MindRS("result")
					         labdate = MindRS("collect_dttm") 
		      End If    
    
    End if
 End if   
    
	  
      objRS1.Close
Set objRS1 = Nothing
 MindRS.Close
 Set MindRS = Nothing               	 
					  			


%>
<td><%=objRS("HospitalNum") %></td>
<td><%=objRS("Lastname") %></td>
<td><%=objRS("Firstname") %></td>
<td><%=objRS("PatientStatus") %></td>
<td><%=objRS("cmHeight") %></td>
<td><%=objRS("kgWeight") %></td>
<td><%=objRS("Gender") %></td>
<td><%=Left(objRS("Age"),2) %></td>
<td><%=objRS("ABO") %></td>
<td><%=objRS("PrimDx") %></td>
<td><%=objRS("PrimDxSpecify") %></td>
<td><%=objRS("SecDx") %></td>
<td><%=objRS("SecDxSpecify") %></td>
<td><%=objRS("OtherDx") %></td>
<td><%=objRS("Diabetes") %></td>
<td><%=objRS("MedCondition") %></td>
<td><%=objRS("LifeSupport") %></td>
<td><%=objRS("MELDScore") %></td>
<td><%=result%></td>
<td><%=objRS("Ascites") %></td>
<td><%=objRS("CMVAb") %></td>
<td><%=objRS("EBVIgG") %></td>
<td><%=objRS("BactPeritonitis") %></td>
<td><%=objRS("DialysisType") %></td>
<td><%=objRS("PortalVein") %></td>
<td><%=objRS("PrevAbdSurg") %></td>
<td><%=objRS("HCAb") %></td>
<td><%=objRS("Encephalopathy") %></td>

<%objRS.MoveNext
Response.write "</tr>"
Loop%>
</table>
	
					
					<%objRS.Close
					Set objRS = Nothing
					
					conn_mind.Close
					Set conn_mind = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
