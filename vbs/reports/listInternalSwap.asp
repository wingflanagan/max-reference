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
					Dim strSQL
					Dim o2field
					Dim objParm2
					Dim ObjRS2
					Dim strValues
					Dim strInsert
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim Counter
					Dim objCmd3
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
				   	'Set required variables
				      adCmdText = 1

					
					
	If Request.Form("btnSubmitNew") = "Save" Then
        If Len(Request.Form("txtEligible"))>0 Then
				    'Start building the SQL string
						strInsert = "Insert into LivingDonorSwap (PatientID, DonorPatientID) Values (" &CStr(Request.Form("PatientID")) & ",'" &CStr(Request.QueryString("IPID")) & "')"

                        strInsert = "Insert into LivingDonorSwap (PatientID, DonorPatientID"
						strValues = "Values (" &CStr(Request.Form("PatientID")) & ", " &CStr(Request.Form("DonorPatientID")) & " "
					
						'Add the value if present
						
						strInsert = strInsert & ", Eligible"
						strValues = strValues &", '" &CStr(Request.Form("txtEligible"))&"' "
						

						strInsert = strInsert & ", Creator"
						strValues = strValues &", '" &Session("user_id")& "' "
						
						strInsert = strInsert & ", Comment"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtComment")))&"' "

						'Create the command object
							Set objCmd = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							Set objCmd.ActiveConnection = oConn
							objCmd.CommandText = strInsert &") "& strValues &")"
							objCmd.CommandType = adCmdText

							'Execute the command
							objCmd.Execute
							'Close and dereference database objects
							Set objCmd = Nothing
			End If	
				
    End If
    
    If Request.Form("Action") = "Update" Then
       
        Set objRS = Server.CreateObject("ADODB.Recordset")
        objRS.Open "Select* from LivingDonorSwap where PatientID ='"&Request.Form("PatientID")&"'  and  DonorPatientID ='"&Request.Form("DonorPatientID")&"' ", oConn, 1, 3
                    
		Do While not objRS.EOF

		 If Request.Form("btnSubmit"&objRS("swapID")) = "Save" Then

		    'Start building the SQL string to update insurance table
				strSQL = "UPDATE LivingDonorSwap SET "
				'Add the value to the SQL string
				strSQL = strSQL & "PatientID = '"& Cstr(Request.Form("PatientID")) & "'"

	            If Request.Form("txtEligible"&objRS("SwapID"))="Yes" then
				strSQL = strSQL & ", Eligible = 'Yes'"
				elseIf Request.Form("txtEligible"&objRS("SwapID"))="No" then
				strSQL = strSQL & ", Eligible = 'No'"
				Else
				strSQL = strSQL & ", Eligible = Null"
				End If

				strSQL = strSQL & ", Updator = '" &Session("user_id")& "'"
				strSQL = strSQL & ", Comment = '"& Cstr(newstr(Request.Form("txtComment"&objRS("SwapID"))))&"'"


				'Set the Where clause
				strSQL = strSQL & " Where (SwapID =" & objRS("SwapID")&") "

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
    
        End If
    
		objRS.MoveNext
		Loop


	    objRS.Close
		Set objRS = Nothing
		
	End If	
			


					%>
	<br><center><font size=+2>UWMC Kidney Transplant Program</font></center>
						<center><font size=+1>Kidney Internal Swap Donor List as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListInternalSwap "
strOpen = strOpen & " order by  DonorName "

objRS1.Open strOpen , Oconn, 1, 3

	%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<%For each ofield in objRS1.Fields
If ofield.name <> "PatientID" then %>
<th><font size=-1><%=ofield.name%></th>
<%End if

next
Do while not objRS1.EOF
Response.write "<tr>"
For each ofield in objRS1.Fields
If ofield.name <> "PatientID" Then
    
    
    If (Request.Form("btnSubmit"&objRS1("PatientID"))="See Recipients")  or StrComp(objRS1("PatientID"),Request.Form("DonorPatientID"))=0 Then 
    
        Response.write "<td bgcolor=#D5DCF3><font size=-1><b>"&ofield.value & "&nbsp;</td>"
    else 
        If ofield.name = "DonorName" Then
             Response.Write "<td>" & ofield.value & "<br>"%>
            <form action=listInternalSwap.asp method=post name=frmDisplay>
            <input type=submit name="btnSubmit<%=objRS1("PatientID")%>" value="See Recipients">
            </form>
            </td>
        <%ELSE
        Response.write "<td><font size=-1>"&ofield.value & "&nbsp;</td>"
        End if
     END IF   
End If    
next

Response.write "</tr>"
 If (Request.Form("btnSubmit"&objRS1("PatientID"))="See Recipients") or StrComp(objRS1("PatientID"),Request.Form("DonorPatientID"))=0  then 
            Response.write "<tr><td></td><td colspan=7>"%>
            
            <table border=1 cellpadding="0" cellspacing="0" width="100%">
                    
               
            
                    <%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                    strOpen = "Select * from max_adm.listInternalSwapRec where DonorPatientID="&objRS1("PatientID")&" order by PatientName "
                    objRS2.Open strOpen , Oconn, 1, 3
            
            
        If not objRS2.EOF then%>
        <th></th>
         <th bgcolor="#dbdbdb" colspan="2"><b>Intended Recipient</b></th>

                 <%For each o2field in objRS2.Fields%>
                <%if o2field.name<>"PatientID" and  o2field.name<>"DonorPatientID" then %>
                <th bgcolor="#dbdbdb"><font size=-2><%=o2field.name%></th>
                <%end if %>
                <%next%>
                
                    <tr>
                        <td bgcolor="#dbdbdb"></td>
                        <td bgcolor="#dbdbdb"></td>
                        <td bgcolor="#dbdbdb"></td>
                        <%
                        For each o2field in objRS2.Fields 
                        if o2field.name<>"PatientID" and  o2field.name<>"DonorPatientID" then 
                        Response.write "<td bgcolor='#dbdbdb'><font size=-2>"& o2field.value & "&nbsp;</td>"
                        End if
                        next
                        objRS2.MoveNext                     

                        Response.write "</tr>"
                
                        
            End If            
                                      
            objRS2.Close
            Set objRS2 = Nothing
                
                    If objRS1("DonorABO")="B" then
                
                        Set objRS2 = Server.CreateObject("ADODB.Recordset")
                        strOpen = "Select * from max_adm.listInternalSwapRec where DonorPatientID<>"&objRS1("PatientID")&" and (ABO in ('B','AB','A1B','A2B')) order by PatientName "
                        objRS2.Open strOpen , Oconn, 1, 3
                    
                    elseif objRS1("DonorABO")="AB" or objRS1("DonorABO")="A1B" or objRS1("DonorABO")="A2B"  then
                    
                        Set objRS2 = Server.CreateObject("ADODB.Recordset")
                        strOpen = "Select * from max_adm.listInternalSwapRec where DonorPatientID<>"&objRS1("PatientID")&" and (ABO in ('AB','A1B','A2B')) order by PatientName "
                        objRS2.Open strOpen , Oconn, 1, 3
                    
                    elseif objRS1("DonorABO")="A1" then
                    
                        Set objRS2 = Server.CreateObject("ADODB.Recordset")
                        strOpen = "Select * from max_adm.listInternalSwapRec where DonorPatientID<>"&objRS1("PatientID")&" and (ABO in ('AB','A1B','A','A1')) order by PatientName "
                        objRS2.Open strOpen , Oconn, 1, 3
                        
                     elseif objRS1("DonorABO")="A" then
                    
                        Set objRS2 = Server.CreateObject("ADODB.Recordset")
                        strOpen = "Select * from max_adm.listInternalSwapRec where DonorPatientID<>"&objRS1("PatientID")&" and (ABO in ('AB','A1B','A','A1','A2','A2B')) order by PatientName "
                        objRS2.Open strOpen , Oconn, 1, 3    
                        
                    else  
                        
                        Set objRS2 = Server.CreateObject("ADODB.Recordset")
                        strOpen = "Select * from max_adm.listInternalSwapRec where DonorPatientID<>"&objRS1("PatientID")&" order by PatientName "
                        objRS2.Open strOpen , Oconn, 1, 3  
                    
                    End if%>
                    
                     <th></th>
                     <th bgcolor="#dbdbdb" colspan="2"><b>Potential Recipients List</b></th>
                 
                  <%For each o2field in objRS2.Fields%>
                <%if o2field.name<>"PatientID" and  o2field.name<>"DonorPatientID" then %>
                <th bgcolor="#dbdbdb"><font size=-2><%=o2field.name%></th>
                <%end if %>
                <%next
                                                    
                              
                Do while not objRS2.EOF
                    Set objRS = Server.CreateObject("ADODB.Recordset")
                    objRS.Open "Select* from LivingDonorSwap where PatientID =" &objRS2("PatientID")&"  and  DonorPatientID =" &objRS1("PatientID")&" ", oConn, 1, 3
                    
                Response.write "<tr>"
                If objRS.EOF then%>
                        <form action=listInternalSwap.asp method=post name=frmDisplay>
                        
                        <td align="center"><input type=submit name=btnSubmitNew value="Save"></td>
                        <input type="hidden" name="PatientID" value=<%=objRS2("PatientID")%>>
                        <input type="hidden" name="DonorPatientID" value=<%=objRS1("PatientID")%>>
                        <td align="center">
                        <input type=checkbox name="txtEligible" value=Yes >YES<input type=checkbox name="txtEligible" value=No >NO
                        <td><textarea rows=3 cols=25  name="txtComment"></textarea></td>
                        </td>
                        <%
                        
                        For each o2field in objRS2.Fields 
                        if o2field.name<>"PatientID" and  o2field.name<>"DonorPatientID" then 
                        Response.write "<td><font size=-2>"& o2field.value & "&nbsp;</td>"
                        End if
                        next
                        objRS2.MoveNext                     

                        Response.write "</tr>"
                        
                      
                
                Else%>
                            <form action=listInternalSwap.asp method=post name=frmDisplay>
                            <input type="hidden" name="Action" value="Update">
                             <input type="hidden" name="DonorPatientID" value=<%=objRS1("PatientID")%>>
                             <input type="hidden" name="PatientID" value=<%=objRS2("PatientID")%>>
                            <td align="center"><input type=submit name="btnSubmit<%=objRS("SwapID")%>" value="Save"></td>
                            <td align="center" <%if objRS("Eligible")="Yes" then Response.Write "bgcolor=#D5F3D8"%> <%if objRS("Eligible")="No" then Response.Write "bgcolor=#F3D5D5"%>>
                            <input type=checkbox name="txtEligible<%=objRS("SwapID")%>" value=Yes <%if objRS("Eligible")="Yes" then Response.Write "CHECKED"%>>YES<input type=checkbox name="txtEligible<%=objRS("SwapID")%>" value=No <%if objRS("Eligible")="No" then Response.Write "CHECKED"%>>NO
                            <td <%if objRS("Eligible")="Yes" then Response.Write "bgcolor=#D5F3D8"%><%if objRS("Eligible")="No" then Response.Write "bgcolor=#F3D5D5"%>><textarea rows=3 cols=25  name="txtComment<%=objRS("SwapID")%>" ><%=objRS("Comment")%></textarea></td>
                            </td>
                            <%
                            For each o2field in objRS2.Fields 
                            if o2field.name<>"PatientID" and  o2field.name<>"DonorPatientID"  then 
                                    Response.write "<td"
                                    if objRS("Eligible")="Yes" then Response.Write " bgcolor=#D5F3D8"
                                    if objRS("Eligible")="No" then Response.Write " bgcolor=#F3D5D5"
                                    Response.write "><font size=-2>"& o2field.value & "&nbsp;</td>"
                            End if
                            next
                            objRS2.MoveNext                     

                            Response.write "</tr>"
                
                End if%>
                 </form>
                <%objRS.Close
                Set objRS = Nothing

                
                Loop%>
                </table>
               
                <%objRS2.Close
                Set objRS2 = Nothing 

            Response.write "</td></tr>"
 End If           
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