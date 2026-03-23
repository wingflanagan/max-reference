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
					Dim objCmd3
					Dim objRS4
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim objRS
					Dim Counter
                    Counter = 0
                    Dim EPTSAge
					Dim EPTSDiabetes
					Dim EPTSPriorTx
					Dim EPTSDialysis
					Dim EPTSRaw
					Dim EPTSScore
					Dim strSQL
					Dim conn_mind
					Dim MindRS
					
					'Set required variables
					adCmdText = 1
                    
					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
   
                     Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select* from max_adm.listEPTSCalcul ", oConn, 1, 3

					Do While not objRS.EOF

					      	If len(objRS("Diabetes"))>0 then
					      	
					      	                EPTSAge=Datediff("d",objRS("DOB"),date())/365.25  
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
					      	                If objRS("PreviousTx")="Yes" then
					      	                    EPTSPriorTx = 1
					      	                Else
					      	                    EPTSPriorTx = 0
					      	                End If
                					      	
					      	                If Len(objRS("FirstDialysis"))>0 then
					      	                    EPTSDialysis = Datediff("d",objRS("FirstDialysis"),date())/365.25  
					      	                Else
					      	                     EPTSDialysis = 0
					      	                End If
                					      	
					      	                EPTSRaw =   0.047*EPTSAge - 0.015*EPTSDiabetes*EPTSAge + _
					      	                            0.398*EPTSPriorTx - 0.237*EPTSDiabetes*EPTSPriorTx + _
					      	                            0.315*Log(EPTSDialysis+1) - 0.099*EPTSDiabetes*Log(EPTSDialysis+1) + _
					      	                            1.262*EPTSDiabetes
                					      	            
					      	                If   EPTSDialysis = "0" then
					      	                    EPTSRaw = EPTSRaw + 0.130 - 0.348*EPTSDiabetes
					      	                End If          
					      	    
					      	'find EPTS score from the EPTS mapping table
					      	Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from EPTSMapping where MaxEPTS >=" &EPTSRaw&"  order by EPTSScore", Oconn, 1, 3
						    
						    If not objRS4.EOF then
						    EPTSScore = objRS4("EPTSScore")
						    End If
						    
						    'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing  
							
							Else
							
							    EPTSScore=""
							
							End If
							
							 'Start building the SQL string to update insurance table
					            strSQL = "UPDATE PreTxKPClinical SET "

					            'Add the value to the SQL string
					            strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					            If Len(EPTSScore)=0 Then
						            strSQL = strSQL & ", EPTSScore = Null"
					            Else
						            strSQL = strSQL & ", EPTSScore = "& CInt(EPTSScore)
					            End If
            					
					            'Set the Where clause
					            strSQL = strSQL & " Where (ReferralID =" &objRS("ReferralID")&") "

					            'Create the command object
					            Set objCmd3 = Server.CreateObject("ADODB.Command")

					            'Set the command object properties
					            Set objCmd3.ActiveConnection = oConn
					            objCmd3.CommandText = strSQL
					            objCmd3.CommandType = adCmdText

					            'Execute the command
					            objCmd3.Execute

					            'Close and dereference database objects
					            Set objCmd3 = Nothing
							
							objRS.MoveNext
					        Loop
					
					        objRS.Close
					        Set objRS = Nothing
							
							%>
					
					
					
					
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Active Kidney Waiting List as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
if Request.QueryString("ORD")="EPTS" then
strOpen = "Select * from max_adm.ListBriefKWait order by   EPTS, Age  "
elseif len(Request.QueryString("ORD"))>0 then
strOpen = "Select * from max_adm.ListBriefKWait order by  "&Request.QueryString("ORD")&", EPTS, Age  "
Else
strOpen = "Select * from max_adm.ListBriefKWait order by ABO, EPTS, Age "
End If
objRS1.Open strOpen , Oconn, 1, 3%>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th >#</font></th>
<%For each ofield in objRS1.Fields%>
<th><a href="../reports/listBriefKWait.asp?ORD=<%=ofield.name%>"><%=ofield.name%></a></th>
<%next
Do while not objRS1.EOF



Counter = Counter+1
Response.write "<tr>"
Response.write "<td>"&Counter&"</td>"
For each ofield in objRS1.Fields
Response.write "<td>"&ofield.value & "&nbsp;</td>"
next
%>
</tr>
<%

objRS1.MoveNext
Loop%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing


					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
