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
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objParm1
					Dim PatUnit
					Dim patno
					Dim objRS1
					dim conn_mind
					Dim objRS3
					Dim strSQL3
					Dim apptDt
					Dim strOpen
					Dim MindRSApp
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter
					Dim strSQL
					Dim objCmd3
					Dim i
					Dim sql
					Dim PersonCounter
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					
					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1
					
If Request.Form("btnSubmit") = "Save" Then

				'Set required variables
				adCmdText = 1

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from max_adm.listKPTeamVisitlist  ", oConn, 1, 3

				Do While not objRS1.EOF
				
				  				
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE KPTeamVisits SET "

					'Add the value to the SQL string
					strSQL = strSQL & " MorT = '"& Cstr(Request.Form("txtMorT"&objRS1("TeamID")))&"'"
                    strSQL = strSQL & ", Testing = '"& Cstr(newstr(Request.Form("txtTesting"&objRS1("TeamID"))))&"'"
                    strSQL = strSQL & ", Notes = '"& Cstr(newstr(Request.Form("txtNotes"&objRS1("TeamID"))))&"'"
                    If Request.Form("txtDone"&objRS1("TeamID")) = 1 Then
					strSQL = strSQL & ", Done = 1 "
					Else
					strSQL = strSQL & ", Done = 0 "
					End If
					If Request.Form("txtRemoved"&objRS1("TeamID")) = 1 Then
					strSQL = strSQL & ", Removed = 1 "
					End If

					'Set the Where clause
					strSQL = strSQL & " Where (TeamID ='"&objRS1("TeamID")&"') "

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
					
				
					
					objRS1.MoveNext
					Loop

				objRS1.Close
				Set objRS1 = Nothing
				
				End If

					%>
					
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
                    strOpen = "Select * from max_adm.listInternalSwapRec  order by Eligible desc, PatientName "
                                        
                    objRS1.Open strOpen , Oconn, 1, 3
                   %>


<br><center><font size=+2>UWMC Transplant Program</font></center>
							<center><font size=+1>Potential Recipient for Internal Swap as of <%=Date%> </font></center>
						<br>
						<br>
<form action=listKPTeamVisitlist.asp method=post name=frmDisplay>
<input type=submit name=btnSubmit value="Save">
<%If Request.Form("btnSubmit") = "Save" Then response.write "<font color=red>Saved Successfully!</font>"%>
<br />
<br />
<table border=1 cellpadding="0" cellspacing="0" width="75%">
<th>Review</th>
<th>Review Comment</th>
<%For each ofield in objRS1.Fields%>
<%if ofield.name<>"PatientID" and ofield.name<>"DonorID"  and ofield.name<>"Eligible" then %>
<th><font size=-1><%=ofield.name%></th>
<%end if %>
<%next
Do while not objRS1.EOF
    Set objRS = Server.CreateObject("ADODB.Recordset")
    objRS.Open "Select* from LivingDonorSwap where PatientID =" &objRS1("PatientID")&"  and  DonorPatientID =" &Request.QueryString("ID")&" ", oConn, 1, 3
    
Response.write "<tr>"
If objRS.EOF then%>
<td align="center">
<input type=checkbox name="txtEligible" value=Yes >YES<input type=checkbox name="txtEligible" value=No >NO
<td><textarea rows=4 cols=30  name="txtComment"></textarea></td>
</td>
<%Else%>
<td align="center">
<input type=checkbox name="txtEligible<%=objRS("SwapID")%>" value=Yes <%if objRS("Eligible")="Yes" then Response.Write "CHECKED"%>>YES<input type=checkbox name="txtEligible<%=objRS("SwapID")%>" value=No <%if objRS("Eligible")="No" then Response.Write "CHECKED"%>>
<td><textarea rows=4 cols=30  name='txtComment"&objRS("SwapID")&"'>"&objRS("Comment")&"</textarea></td>"
</td>
<%End if
objRS.Close
Set objRS = Nothing

For each ofield in objRS1.Fields 
if ofield.name<>"PatientID" and ofield.name<>"DonorID" and ofield.name<>"Eligible" then 
Response.write "<td><font size=-1>"&ofield.value & "&nbsp;</td>"
End if
next
objRS1.MoveNext                     

Response.write "</tr>"
Loop%>
</table>
</form>


<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing
                  
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>