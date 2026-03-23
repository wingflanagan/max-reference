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
				
				
										
						AgendaDate = Request.Form("txtBoardDate")
						
						
		If Request.Form("Action") = "Update" Then
		             'Set required variables
					adCmdText = 1
		
		            Set objRS2 =  Server.CreateObject("ADODB.Recordset")
					objRS2.Open "Select* from max_adm.LiverTumorBoard where BoardDate ='"&Request.Form("txtBoardDate")&"' ", oConn, 1, 3
					
					Do While not objRS2.EOF
					
					'Start building the SQL string to update insurance table
						strSQL = "UPDATE max_adm.LiverTumorBoard SET "

						'Add the value to the SQL string
						strSQL = strSQL & " PatientID = '"& Cstr(objRS2("PatientID"))&"'"
						strSQL = strSQL & ", Reason = '"& Cstr(newstr(Request.Form("txtReason"&objRS2("BoardID"))))&"'"
						strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS2("BoardID"))))&"'"
						
						
						'Set the Where clause
						strSQL = strSQL & " Where (BoardID =" & objRS2("BoardID")&") "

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
					objRS2.MoveNext
					Loop
					
					objRS2.Close
					Set objRS2 = Nothing	
		
		End If				
						
						
						%>
            <Table border=0 cellpadding="0" cellspacing="0" width="100%" >
					<tr><td align="center"><font color="#191995" size=3><b>UNIVERSITY OF WASHINGTON MEDICAL CENTER
						<br />LIVER TUMOR CONFERENCE AGENDA</b></font>
						<br />
						<br /><font size=2><b>Date:  <%=Request.Form("txtBoardDate")%></font></b>
					</td></tr>
					
				</Table>			
                   
                         
                    
                    <%if len(AgendaDate)>0  then %>
                    
                     <form onsubmit="return formvalidation(this)" action="LiverTumorBoardList.asp" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">
                    
						
						
						<%Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from max_adm.ListLiverTumorBoard where  BoardDate = '"&AgendaDate&"' ORDER BY Lastname  "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>

                         <h2>
						<b>Patients Presented	</b>
																
                         </h2>
                         
                        
						<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
						<td bgcolor="#dbdbdb"  align="center">Attending</td>
						<td bgcolor="#dbdbdb"  align="center">Pt Lastname</td>
						<td bgcolor="#dbdbdb"  align="center">Pt Firstname</td>
						<td bgcolor="#dbdbdb"  align="center">U#</td>
						<td bgcolor="#dbdbdb"  align="center">Gender</td>
						<td bgcolor="#dbdbdb" align="center">Age</td>
						<td bgcolor="#dbdbdb" align="center">________Reason________</td>
						<td bgcolor="#dbdbdb" align="center">________Comments________</td>
						</tr>
						
						<%Do While not objRS.EOF%>
						
						<TR>
						<TD align="center"><%=objRS("Name")%> &nbsp; </TD>
						<TD align="center"><%=objRS("Lastname")%></TD>
						<TD align="center"><%=objRS("Firstname")%></TD>
						<TD align="center">U<%=replace(objRS("HospitalNum"),"-","")%></TD>
						<TD align="center"><%=objRS("Gender")%> &nbsp; </TD>
						<TD align="center"><%=Int((Date()-objRS("DOB"))/365.25)%>yrs </TD>
						<td><textarea rows=3 cols=30 name="txtReason<%=objRS("BoardID")%>"><%=objRS("Reason")%></textarea></td>
						<td><textarea rows=3 cols=30 name="txtComments<%=objRS("BoardID")%>"><%=objRS("Comments")%></textarea></td>
					
                        
						</TR>
							<%
							
							objRS.MoveNext
						
						Loop
						
						objRS.Close
					   Set objRS = Nothing%>
						</table>
						<%if Session("user_id")="mpeccoud" or Session("user_id")="janlt" or Session("user_id")="kimbern" or Session("user_id")="tfm74" then %>
				        <br /><br />
						<Input type="submit" name=btnSubmit value=Submit>
								<Input Type="reset" Value="Reset">
								 <input type=hidden name=txtBoardDate value="<%=AgendaDate%>">
								 
						<%end if %>		 
								</form>
						<br />
						<font size ="-1"><i>Printed on <%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%></i></font>
					
										
					

                <%End If
                
                
                     
					oConn.Close
					Set oConn = Nothing%>
					

	</body>

</html>

