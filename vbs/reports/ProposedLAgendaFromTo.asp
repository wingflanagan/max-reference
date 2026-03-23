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
				
				
										
						AgendaDate = Request.Form("txtCommitteeDate")
						
						%>
            <Table border=0 cellpadding="0" cellspacing="0" width="100%" >
					<tr><td align="center"><font color="#191995" size=3><b>UNIVERSITY OF WASHINGTON MEDICAL CENTER
						<br />LIVER TRANSPLANT MEETING AGENDA</b></font>
						<br />
						<br /><font size=2><b>From <%=Request.Form("txtStart")%> To <%=Request.Form("txtEnd")%></font></b>
					</td></tr>
					
				</Table>			
                   
                    
                    <%if len(Request.Form("txtStart"))>0 and  len(Request.Form("txtEnd"))>0 then 
                    
						
						
						Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from ProposedCommitteeConf where Organ = 'Liver' and (CommitteeDate between  '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' )  ORDER BY CommitteeDate, PresentationType desc, PatientName  "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>

                         <h2>
						<b>All Presentations	</b>
																
                         </h2>
                         
						<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
						<td bgcolor="#dbdbdb"  align="center">Committee Date</td>
						<td bgcolor="#dbdbdb"  align="center">Presentation</td>
						<td bgcolor="#dbdbdb"  align="center">____U#____</td>
						<td bgcolor="#dbdbdb"  align="center">_____Patient_____ </td>
						<td bgcolor="#dbdbdb" align="center">____Status____</td>
						<td bgcolor="#dbdbdb" align="center">RN</td>
						<td bgcolor="#dbdbdb" align="center">SW</td>
						<td bgcolor="#dbdbdb" align="center">Hepatologist</td>
						<td bgcolor="#dbdbdb" align="center">HCC/NaturalMELD</td>
						<td bgcolor="#dbdbdb" align="center">____MELD____</td>
						<td bgcolor="#dbdbdb" align="center">ABO</td>
						<td bgcolor="#dbdbdb" align="center">________Note________</td>
						</tr>
						
						<%Do While not objRS.EOF%>
						<TR>
						<TD align="center"><%=objRS("CommitteeDate")%></TD>
						<TD align="center"><%=objRS("PresentationType")%></TD>
						<TD align="center">U<%=replace(objRS("HospitalNum"),"-","")%></TD>
						<TD align="center"><%=objRS("PatientName")%></TD>
						<TD align="center"><%=objRS("PatientStatus")%> &nbsp; </TD>
						<TD align="center"><%If Len(objRS("Nurse"))>0 then response.write Left(objRS("Nurse"), 1)&Mid(objRS("Nurse"), InStr(objRS("Nurse")," ") + 1, 1)%>&nbsp; </TD>
						<TD align="center"><%If Len(objRS("SocialWorker"))>0 then response.write Left(objRS("SocialWorker"), 1)&Mid(objRS("SocialWorker"), InStr(objRS("SocialWorker")," ") + 1, 1)%>&nbsp; </TD>
						<TD align="center"><%=objRS("HepAdvocate")%> &nbsp; </TD>
						<TD align="center"><%=objRS("HCC")%>&nbsp; </TD>
						<TD align="center"><%=objRS("MELDScore")%><%if len(objRS("MELDDate"))>0 then response.write "<i> ("&objRS("MELDDate")&")</i>" %>&nbsp; </TD>
						<TD align="center"><%=objRS("ABO")%>&nbsp; </TD>
						<TD align="center"><%=objRS("CommComments")%>&nbsp; </TD>
                        
						</TR>
							<%objRS.MoveNext
						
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

