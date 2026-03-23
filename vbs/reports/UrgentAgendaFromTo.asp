<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
		
			
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" >
	<p>

				<%'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objCmd
					Dim objCmd1
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim MRN 
					Dim iReason
					Dim donorFlag
					Dim conn_tatyana
					
					Dim objRSCre
					Dim objRSDelete
					Dim AgendaDate
					Dim objRSBili
					Dim objRSINR
					Dim mindRS
					Dim UMRN
					Dim mindRS1
					Dim maxOrigin
					Dim maxlabsdate
					Dim sql
					Dim maxcollectdate
					Dim maxcollectdate1
					Dim conn_mind,conn_mindh
					Dim Labresult
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function


				Set oConn = Server.CreateObject("ADODB.connection")
				oConn.open Session("conn_max")
				
				
										
						AgendaDate = Request.Form("txtConfDate")
						
						%>
            <Table border=0 cellpadding="0" cellspacing="0" width="100%" >
					<tr><td align="center"><font color="#191995" size=3><b>UNIVERSITY OF WASHINGTON MEDICAL CENTER
						<br />POST LIVER TRANSPLANT URGENT PROCEDURES</b></font>
						<br />
						<br /><font size=2><b>From <%=Request.Form("txtStart")%> To <%=Request.Form("txtEnd")%></font></b>
					</td></tr>
					
				</Table>			
                   
                    
                    <%if len(Request.Form("txtStart"))>0 and  len(Request.Form("txtEnd"))>0 then 
                    
						
						
						Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from UrgentProcAgenda where (ProcDate between  '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' )  ORDER BY ProcDate, PatientName  "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>
                        <br />
                        <br /> 
                        <br /> 
						<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
						<td bgcolor="#dbdbdb"  align="center">Procedure Date</td>
						<td bgcolor="#dbdbdb"  align="center">____U#____</td>
						<td bgcolor="#dbdbdb"  align="center">_____Patient_____ </td>
						<td bgcolor="#dbdbdb"  align="center">____Procedure____</td>
						<td bgcolor="#dbdbdb" align="center">Last Immuno Labs</td>
						<td bgcolor="#dbdbdb" align="center">________History________</td>
						</tr>
						
						<%Do While not objRS.EOF
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				         objRS1.Open "Select * from ImmunoReview where PatientID = '"&objRS("PatientID")&"' and LabDate <= '"&objRS("ProcDate")&"' order by LabDate desc ", oConn, 1, 3
                  %>
						<TR>
						<TD align="center"><%=objRS("ProcDate")%></TD>
						<TD align="center">U<%=replace(objRS("HospitalNum"),"-","")%></TD>
						<TD align="center"><%=objRS("PatientName")%></TD>
						<TD ><%=Replace(objRS("UrgentProc"),vbCrLf,"<BR>")%>&nbsp; </TD>
						<TD align="center"><%if not objRS1.EOF then response.write objRS1("LabDate")%>&nbsp; </TD>
						<TD><%=Replace(objRS("History"),vbCrLf,"<BR>")%>&nbsp; </TD>
                        
						</TR>
							<%objRS1.Close
			    	        Set objRS1 = Nothing
							objRS.MoveNext
						
						Loop
						
						objRS.Close
					   Set objRS = Nothing%>
						</table>
						
						
						<br />
						<font size ="-1"><i>Printed on <%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%></i></font>
					
					
					

                <%End If
                     
					oConn.Close
					Set oConn = Nothing%>
					

	</body>

</html>

