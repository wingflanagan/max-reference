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
					Dim EPTSAge
					Dim EPTSDialysis
					Dim EPTSDiabetes
					DIm EPTSPriorTx
					Dim MindRSApp2
					Dim EPTSRaw
					Dim EPTSScore
					Dim conn_mind

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

                  

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1


					%>



<br><center><font size=+2>UWMC Transplant Program</font></center>
							<center><font size=+1>EPTS data</font></center>
						<center><font size=+1>KP Data as of <%=Date%> </font></center>
						<br>
						<br>


<%

Set objRS = Server.CreateObject("ADODB.Recordset")
objRS.Open "Select * from max_adm.viewLecaNewAllocation  ", oConn,1,3

%>



<table border=1 cellpadding="0" cellspacing="0" width="100%">
	
	<th>U#</th>
	<th>lastname   </th>
	<th>Firstname</th>
	<th>DOB</th>
	<th>ListedDate</th>
	<th>EPTS at listing</th>
	<th>DeathDate</th>
	<th>TxDate</th>
	<th>Status</th>
	
  
	
	
<%Do while not objRS.EOF

					      	
					      	
							    EPTSAge=Datediff("d",objRS("DOB"),objRS("FirstListed"))/365.25
							
							                If Len(objRS("FirstDialysis"))>0 then
							                    If objRS("FirstDialysis")<objRS("FirstListed") then
					      	                    EPTSDialysis = Datediff("d",objRS("FirstDialysis"),objRS("FirstListed"))/365.25  
					      	                    Else
					      	                    EPTSDialysis = 0
					      	                    End If
					      	                Else
					      	                     EPTSDialysis = 0
					      	                End If
					      	
					      	                  
					      	                if EPTSAge<=25 then
					        	                EPTSAge = 0
					      	                Else
					      	                    EPTSAge = EPTSAge-25
					      	                End If
					      	                If objRS("Diabetes")="No" then
					      	                    EPTSDiabetes = 0
					      	                Else
					      	                    EPTSDiabetes = 1
					      	                End IF
					      	                
					      	                Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							                objRS4.Open "Select TxDate from Transplants where PatientID ='"&objRS("PatientID")&"' and TxDate<'"&objRS("FirstListed")&"'  ", Oconn, 1, 3
							                If not objRS4.EOF then
					      	                
					      	                    EPTSPriorTx = 1
					      	                Else
					      	                    EPTSPriorTx = 0
					      	                End If
                					      	objRS4.Close
							                Set objRS4 = Nothing  
					      	                
                					      	
					      	                EPTSRaw =   0.047*EPTSAge - 0.015*EPTSDiabetes*EPTSAge + _
					      	                            0.398*EPTSPriorTx - 0.237*EPTSDiabetes*EPTSPriorTx + _
					      	                            0.315*Log(EPTSDialysis+1) - 0.099*EPTSDiabetes*Log(EPTSDialysis+1) + _
					      	                            1.262*EPTSDiabetes
                					      	            
					      	                If   EPTSDialysis = "0" then
					      	                    EPTSRaw = EPTSRaw + 0.130 - 0.348*EPTSDiabetes
					      	                End If          
					      	    
					      	'find EPTS score from the EPTS mapping table
					      	Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from EPTSMapping where MaxEPTS >="&EPTSRaw&"  order by EPTSScore", Oconn, 1, 3
						    
						        If not objRS4.EOF then
						            EPTSScore = objRS4("EPTSScore")
						         End If
						    
						    'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing  
							
			
				 				  
				 %>
				  <tr>
			<td><%=objRS("HospitalNum")%></td>
			<td><%=objRS("Lastname")%></td>
			<td><%=objRS("firstname")%>&nbsp;</td>
			<td><%=objRS("DOB")%></td>
			<td><%=objRS("FirstListed")%></td>
			<td><%=EPTSScore%></td>
			<td><%=objRS("DeathDate")%></td>
			<td><%=objRS("TxDate")%></td>
			<td><%=objRS("PatientStatus")%></td>
	
		    
			
		</tr>
		<%
        

objRS.MoveNext
Loop%>
</table>


<%objRS.Close
Set objRS = Nothing

					
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>