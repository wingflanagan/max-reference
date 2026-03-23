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
						<br /><font size=2><b>Date:  <%=AgendaDate %></font></b>
					</td></tr>
					
				</Table>			
                   
                    
                    <%if len(AgendaDate)>0  then %>
                    
						
						
						

                         <h2>
						<b>Formal Presentations	</b>
																
                         </h2>
                         
						<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
						<td bgcolor="#dbdbdb"  align="center">____U#____</td>
						<td bgcolor="#dbdbdb"  align="center">_____Patient_____ </td>
						<td bgcolor="#dbdbdb" align="center">____Status____</td>
						<td bgcolor="#dbdbdb" align="center">RN</td>
						<td bgcolor="#dbdbdb" align="center">SW</td>
						<td bgcolor="#dbdbdb" align="center">Surgeon</td>
						<td bgcolor="#dbdbdb" align="center">Hepatologist</td>
						<td bgcolor="#dbdbdb" align="center">Molina</td>
						<td bgcolor="#dbdbdb" align="center">HCC/NaturalMELD</td>
						<td bgcolor="#dbdbdb" align="center">____MELD____</td>
						<td bgcolor="#dbdbdb" align="center">ABO</td>
						<td bgcolor="#dbdbdb" align="center">________Note________</td>
						</tr>
						
						<%Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from ProposedCommitteeConf where Organ = 'Liver' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'Formal' and PatientStatus<>'Social Work Only' ORDER BY PatientStatus desc, Nurse,MELDScore desc "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>
						
						<%Do While not objRS.EOF
						
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					    objRS1.Open "Select* from max_adm.qPrimInsMolina where PatientID =" & objRS("PatientID")&" ", oConn, 1, 3
					    
					    Set objRS2 =  Server.CreateObject("ADODB.Recordset")
					    objRS2.Open "Select TalkToWhom from PreTxClinical where PatientID =" & objRS("PatientID")&" order by TalkDate desc ", oConn, 1, 3%>
						<TR>
						<TD align="center">U<%=replace(objRS("HospitalNum"),"-","")%></TD>
						<TD align="center"><%=objRS("PatientName")%></TD>
						<TD align="center"><%=objRS("PatientStatus")%> &nbsp; </TD>
						<TD align="center"><%If Len(objRS("Nurse"))>0 then response.write Left(objRS("Nurse"), 1)&Mid(objRS("Nurse"), InStr(objRS("Nurse")," ") + 1, 1)%>&nbsp; </TD>
						<TD align="center"><%If Len(objRS("SocialWorker"))>0 then response.write Left(objRS("SocialWorker"), 1)&Mid(objRS("SocialWorker"), InStr(objRS("SocialWorker")," ") + 1, 1)%>&nbsp; </TD>
						<TD align="center"><%if not objRS1.EOF then If Len(objRS2("TalkToWhom"))>0 then response.write Right(objRS2("TalkToWhom"),Len(objRS2("TalkToWhom"))-InStr(objRS2("TalkToWhom")," "))%> &nbsp; </TD>
						<TD align="center"><%=objRS("HepAdvocate")%> &nbsp; </TD>
						<TD align="center"><%if not objRS1.EOF then response.write "Yes"%> &nbsp; </TD>
						<TD align="center"><%=objRS("HCC")%>&nbsp; </TD>
						<TD align="center"><%=objRS("MELDScore")%><%if len(objRS("MELDDate"))>0 then response.write "<i> ("&objRS("MELDDate")&")</i>" %>&nbsp; </TD>
						<TD align="center"><%=objRS("ABO")%>&nbsp; </TD>
						<TD align="center"><%=objRS("CommComments")%>&nbsp; </TD>
                        
						</TR>
							<%objRS1.Close
					         Set objRS1 = Nothing
					         objRS2.Close
					         Set objRS2 = Nothing
							
							objRS.MoveNext
						
						Loop
						
						objRS.Close
					   Set objRS = Nothing%>
					   
					   
					   <%Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from ProposedCommitteeConf where Organ = 'Liver' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'Formal' and PatientStatus='Social Work Only'  ORDER BY PatientStatus desc, Nurse, MELDScore desc "



						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3 %>
						
						<%Do While not objRS.EOF
						
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					    objRS1.Open "Select* from max_adm.qPrimInsMolina where PatientID =" & objRS("PatientID")&" ", oConn, 1, 3
					    
					    Set objRS2 =  Server.CreateObject("ADODB.Recordset")
					    objRS2.Open "Select TalkToWhom from PreTxClinical where PatientID =" & objRS("PatientID")&" order by TalkDate desc ", oConn, 1, 3%>
						<TR>
						<TD align="center">U<%=replace(objRS("HospitalNum"),"-","")%></TD>
						<TD align="center"><%=objRS("PatientName")%></TD>
						<TD align="center"><%=objRS("PatientStatus")%> &nbsp; </TD>
						<TD align="center"><%If Len(objRS("Nurse"))>0 then response.write Left(objRS("Nurse"), 1)&Mid(objRS("Nurse"), InStr(objRS("Nurse")," ") + 1, 1)%>&nbsp; </TD>
						<TD align="center"><%If Len(objRS("SocialWorker"))>0 then response.write Left(objRS("SocialWorker"), 1)&Mid(objRS("SocialWorker"), InStr(objRS("SocialWorker")," ") + 1, 1)%>&nbsp; </TD>
						<TD align="center"><%if not objRS1.EOF then If Len(objRS2("TalkToWhom"))>0 then response.write Right(objRS2("TalkToWhom"),Len(objRS2("TalkToWhom"))-InStr(objRS2("TalkToWhom")," "))%> &nbsp; </TD>
						<TD align="center"><%=objRS("HepAdvocate")%> &nbsp; </TD>
						<TD align="center"><%if not objRS1.EOF then response.write "Yes"%> &nbsp; </TD>
						<TD align="center"><%=objRS("HCC")%>&nbsp; </TD>
						<TD align="center"><%=objRS("MELDScore")%><%if len(objRS("MELDDate"))>0 then response.write "<i> ("&objRS("MELDDate")&")</i>" %>&nbsp; </TD>
						<TD align="center"><%=objRS("ABO")%>&nbsp; </TD>
						<TD align="center"><%=objRS("CommComments")%>&nbsp; </TD>
                        
						</TR>
							<%objRS1.Close
					         Set objRS1 = Nothing
					         objRS2.Close
					         Set objRS2 = Nothing
							
							objRS.MoveNext
						
						Loop
						
						objRS.Close
					   Set objRS = Nothing%>
						
						
						</table>
						
					
				
						
						<%Set objRS = Server.CreateObject("ADODB.Recordset")
						strSQL = "Select * from ProposedCommitteeConf where Organ = 'Liver' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'Discussion' ORDER BY Nurse, MELDScore desc  "
						objRS.Open strSQL, Oconn, 1, 3%>
                        <br />
                        <h2>
						<b>Follow-up Discussions</b>
					    </h2>
						 <Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr>
						<td bgcolor="#dbdbdb"  align="center">____U#____</td>
						<td bgcolor="#dbdbdb"  align="center">_____Patient_____ </td>
						<td bgcolor="#dbdbdb" align="center">____Status____</td>
						<td bgcolor="#dbdbdb" align="center">RN</td>
						<td bgcolor="#dbdbdb" align="center">SW</td>
						<td bgcolor="#dbdbdb" align="center">Surgeon</td>
						<td bgcolor="#dbdbdb" align="center">Hepatologist</td>
						<td bgcolor="#dbdbdb" align="center">Molina</td>
						<td bgcolor="#dbdbdb" align="center">HCC/NaturalMELD</td>
						<td bgcolor="#dbdbdb" align="center">____MELD____</td>
						<td bgcolor="#dbdbdb" align="center">ABO</td>
						<td bgcolor="#dbdbdb" align="center">________Note________</td>
						</tr>
						
						<%Do While not objRS.EOF
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					    objRS1.Open "Select* from max_adm.qPrimInsMolina where PatientID =" & objRS("PatientID")&" ", oConn, 1, 3
					     Set objRS2 =  Server.CreateObject("ADODB.Recordset")
					    objRS2.Open "Select TalkToWhom from PreTxClinical where PatientID =" & objRS("PatientID")&" order by TalkDate desc ", oConn, 1, 3%>
						
						<TR>
						<TD align="center"><%=objRS("HospitalNum")%>&nbsp; </TD>
						<TD align="center"><%=objRS("PatientName")%></TD>
						<TD align="center"><%=objRS("PatientStatus")%> &nbsp; </TD>
						<TD align="center"><%If Len(objRS("Nurse"))>0 then response.write Left(objRS("Nurse"), 1)&Mid(objRS("Nurse"), InStr(objRS("Nurse")," ") + 1, 1)%>&nbsp; </TD>
						<TD align="center"><%If Len(objRS("SocialWorker"))>0 then response.write Left(objRS("SocialWorker"), 1)&Mid(objRS("SocialWorker"), InStr(objRS("SocialWorker")," ") + 1, 1)%>&nbsp; </TD>
						<TD align="center"><%if not objRS1.EOF then  If Len(objRS2("TalkToWhom"))>0 then response.write Right(objRS2("TalkToWhom"),Len(objRS2("TalkToWhom"))-InStr(objRS2("TalkToWhom")," "))%> &nbsp; </TD>
						<TD align="center"><%=objRS("HepAdvocate")%> &nbsp; </TD>
						<TD align="center"><%if not objRS1.EOF then response.write "Yes"%> &nbsp; </TD>
						<TD align="center"><%=objRS("HCC")%> &nbsp; </TD>
						<TD align="center"><%=objRS("MELDScore")%><%if len(objRS("MELDDate"))>0 then response.write "<i> ("&objRS("MELDDate")&")</i>" %> &nbsp; </TD>
						<TD align="center"><%=objRS("ABO")%> &nbsp; </TD>
						<TD align="center"><%=objRS("CommComments")%>&nbsp; </TD>

						</TR>
							<%
							objRS1.Close
					         Set objRS1 = Nothing
					         objRS2.Close
					         Set objRS2 = Nothing
							objRS.MoveNext
						
						Loop
						
						objRS.Close
					   Set objRS = Nothing%>
						</table>
						
						<%Set objRS = Server.CreateObject("ADODB.Recordset")
						strSQL = "Select * from ProposedCommitteeConf where Organ = 'Liver' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'Inpatient' ORDER BY Nurse, MELDScore desc  "
						objRS.Open strSQL, Oconn, 1, 3%>
                        <br />
                        <br />
                        <h2>
						<b>Current Inpatient List</b>
					    </h2>
						 <Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>
						<td bgcolor="#dbdbdb"  align="center">____U#____</td>
						<td bgcolor="#dbdbdb"  align="center">_____Patient_____ </td>
						<td bgcolor="#dbdbdb" align="center">____Status____</td>
						<td bgcolor="#dbdbdb" align="center">RN</td>
						<td bgcolor="#dbdbdb" align="center">SW</td>
						<td bgcolor="#dbdbdb" align="center">Surgeon</td>
						<td bgcolor="#dbdbdb" align="center">Hepatologist</td>
						<td bgcolor="#dbdbdb" align="center">Molina</td>
						<td bgcolor="#dbdbdb" align="center">HCC/NaturalMELD</td>
						<td bgcolor="#dbdbdb" align="center">____MELD____</td>
						<td bgcolor="#dbdbdb" align="center">ABO</td>
						<td bgcolor="#dbdbdb" align="center">________Note________</td>
						</tr>
						
						<%Do While not objRS.EOF
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					    objRS1.Open "Select* from max_adm.qPrimInsMolina where PatientID =" & objRS("PatientID")&" ", oConn, 1, 3
					     Set objRS2 =  Server.CreateObject("ADODB.Recordset")
					    objRS2.Open "Select TalkToWhom from PreTxClinical where PatientID =" & objRS("PatientID")&" order by TalkDate desc ", oConn, 1, 3%>
						
						<TR>
						<TD align="center"><%=objRS("HospitalNum")%>&nbsp; </TD>
						<TD align="center"><%=objRS("PatientName")%></TD>
						<TD align="center"><%=objRS("PatientStatus")%> &nbsp; </TD>
						<TD align="center"><%If Len(objRS("Nurse"))>0 then response.write Left(objRS("Nurse"), 1)&Mid(objRS("Nurse"), InStr(objRS("Nurse")," ") + 1, 1)%>&nbsp; </TD>
						<TD align="center"><%If Len(objRS("SocialWorker"))>0 then response.write Left(objRS("SocialWorker"), 1)&Mid(objRS("SocialWorker"), InStr(objRS("SocialWorker")," ") + 1, 1)%>&nbsp; </TD>
						<TD align="center"><%if not objRS2.EOF then If Len(objRS2("TalkToWhom"))>0 then response.write Right(objRS2("TalkToWhom"),Len(objRS2("TalkToWhom"))-InStr(objRS2("TalkToWhom")," "))%> &nbsp; </TD>
						<TD align="center"><%=objRS("HepAdvocate")%> &nbsp; </TD>
						<TD align="center"><%if not objRS1.EOF then response.write "Yes"%> &nbsp; </TD>
						<TD align="center"><%=objRS("HCC")%> &nbsp; </TD>
						<TD align="center"><%=objRS("MELDScore")%><%if len(objRS("MELDDate"))>0 then response.write "<i> ("&objRS("MELDDate")&")</i>" %> &nbsp; </TD>
						<TD align="center"><%=objRS("ABO")%> &nbsp; </TD>
						<TD align="center"><%=objRS("CommComments")%>&nbsp; </TD>

						<%objRS1.Close
					         Set objRS1 = Nothing
					         objRS2.Close
					         Set objRS2 = Nothing
							
							objRS.MoveNext
						
						Loop
						
						%>
						</table>
						<br />
						<font size ="-1"><i>Printed on <%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%></i></font>
					
					
					<%objRS.Close
					Set objRS = Nothing%>
					
					

                <%End If
                     
					oConn.Close
					Set oConn = Nothing%>
					

	</body>

</html>
