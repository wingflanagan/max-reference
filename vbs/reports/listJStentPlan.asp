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
					Dim conn_mind
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objRS3
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim strSQL
					Dim adText
					Dim MindRSApp
					Dim objCmd3
					Dim Counter
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1
					
					Set objRS4 =  Server.CreateObject("ADODB.Recordset")
					objRS4.Open "Select * from Employees where EmployeeLogin ='" &Session("user_id")& "' ", Oconn, 1, 3
					
If Request.Form("Action") = "Update" Then

				'Set required variables
				adCmdText = 1

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select TxID, FoleyPlan, JStentConsent FROM  max_adm.ListJStentPlan ORDER BY TxDate  " , Oconn, 1, 3

        Do While not objRS1.EOF

        If Request.Form("btnSubmit"&objRS1("TxID")) = "Save" Then
	
				  				
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxKClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " FoleyPlan = '"& Cstr(newstr(Request.Form("txtFoleyPlan"&objRS1("TxID"))))&"'"
                    If Request.Form("txtJstentConsent"&objRS1("TxID")) = 1 Then
					strSQL = strSQL & ", JstentConsent = 1 "
					Else
					strSQL = strSQL & ", JstentConsent = 0 "
					End If

					'Set the Where clause
					strSQL = strSQL & " Where (TxID ='"&objRS1("TxID")&"') "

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
					
			objRS1.MoveNext
			Loop
        
        
				objRS1.Close
				Set objRS1 = Nothing
	
	Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select  dbo.PatientDemographic.PatientID, dbo.PatientDemographic.LastName, dbo.PatientDemographic.FirstName, dbo.PatientDemographic.HospitalNum,PatientDemographic.CoumadinManagedACC , dbo.Events.EventID,dbo.Events.Type, dbo.Events.Treatment, EventDate AS AddedDate FROM  dbo.PatientDemographic INNER JOIN dbo.Events ON dbo.PatientDemographic.PatientID = dbo.Events.PatientID WHERE  (dbo.Events.Type = N'J-Stent Added') and (EventDate > '"&Now()-120&"'   ) ORDER BY AddedDate  " , Oconn, 1, 3
			
		 Do While not objRS1.EOF

        If Request.Form("btnSubmitEvent"&objRS1("EventID")) = "Save" Then
	
				  				
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Events SET "

					'Add the value to the SQL string
					strSQL = strSQL & " Treatment = '"& Cstr(newstr(Request.Form("txtTreatment"&objRS1("EventID"))))&"'"
                    

					'Set the Where clause
					strSQL = strSQL & " Where (EventID ='"&objRS1("EventID")&"') "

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
					
			objRS1.MoveNext
			Loop
        
        
				objRS1.Close
				Set objRS1 = Nothing		
				
End If

					%>

<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select * FROM  max_adm.ListJStentPlan ORDER BY TxDate  " , Oconn, 1, 3

	%>
<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>J-Stent Removal Plan for Post-Transplant Kidney Patients as of <%=Date%> </font></center>
						<br>
					
<form action=listJStentPlan.asp method=post name=frmDisplay>
<input type="hidden" name="Action" value="Update">
<%If Request.Form("Action") = "Update" Then response.write "<font color=red>Saved Successfully!</font>"%>
	<br>
	<br />
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<%if objRS4("Job")="Nurse" or objRS4("Job")="PCC" or objRS4("Job")="MD" then response.write "<th></th>" %>
<th>NC</th>
<th>Tx Date</th>
<th>PatientName</th>
<th>HospitalNum</th>
<th>Removal Plan</th>
<th>Next Clinic Appoint</th>
<th>Consent</th>
<th>Removed<br>Date</th>
<th>Attending</th>
<th>Surgeon</th>
<th>Coumadin in<br >UW ACC</th>
<th>#J-stent</th>
<th>Stent<br>To Foley</th>
<%
Do while not objRS1.EOF

' get scheduled appt date
Set MindRSApp = conn_mind.Execute("SELECT *" & _
" FROM appt_sch" & _
" WHERE pat_no = 'U" & Replace(objRS1("HospitalNum"),"-","") & "'" & _
 " AND appt_poc in ('535','565','564','534')" & _
 " AND rev_status = 'A'" & _
  " AND appt_status in ('SCH') order by appt_start_dttm "  )
%>
<tr>
    <%if objRS4("Job")="Nurse" or objRS4("Job")="PCC" or objRS4("Job")="MD" then%>
    <td><input type=submit name="btnSubmit<%=objRS1("TxID")%>" value="Save"></td>
    <%end if %>
    <td><%=objRS1("Nurse") %>&nbsp;</td>
    <td><%=objRS1("TxDate") %>&nbsp;</td>
    <td><%=objRS1("PatientName") %>&nbsp;</td>
    <td><%=objRS1("HospitalNum") %>&nbsp;</td>
    <td><input type=text name="txtFoleyPlan<%=objRS1("TxID")%>"  size=60 value="<%=objRS1("FoleyPlan")%>" ></td>
    <td><i><%if not MindRSApp.EOF then response.write MindRSApp("appt_start_dttm") else response.write ""%></i>&nbsp;</td>
    <td align="center"><input type=checkbox name="txtJStentConsent<%=objRS1("TxID")%>" value=1  <%if objRS1("JStentConsent") then Response.Write "CHECKED"%>></td>
    <td><%=objRS1("RemovedDate") %>&nbsp;</td>
    <td><%=objRS1("Name")%>&nbsp;</td>
    <td><%=objRS1("Surgeon")%>&nbsp;</td>
    <td><%if objRS1("Coumadin mgd UW ACC") then response.write "Yes"%>&nbsp;</td>
    <td><%=objRS1("#JStents")%>&nbsp;</td>
    <td><%=objRS1("StentToFoley") %>&nbsp;</td>
   
</tr>

<%
MindRSApp.Close
Set MindRSApp = Nothing	

objRS1.MoveNext
Loop%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

					Set objParm1 = Nothing
					Set objCmd = Nothing
					Set objParm2 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select  dbo.PatientDemographic.PatientID, dbo.PatientDemographic.LastName, dbo.PatientDemographic.FirstName, dbo.PatientDemographic.HospitalNum,PatientDemographic.CoumadinManagedACC , dbo.Events.EventID,dbo.Events.Type, dbo.Events.Treatment, EventDate AS AddedDate FROM  dbo.PatientDemographic INNER JOIN dbo.Events ON dbo.PatientDemographic.PatientID = dbo.Events.PatientID WHERE  (dbo.Events.Type = N'J-Stent Added') and (EventDate > '"&Now()-120&"'   ) ORDER BY AddedDate  " , Oconn, 1, 3
		
	
		%>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<%if objRS4("Job")="Nurse" or objRS4("Job")="PCC" or objRS4("Job")="MD" then response.write "<th></th>" %>
<th>NC</th>
<th>Added<br>Date</th>
<th>PatientName</th>
<th>HospitalNum</th>
<th>Removal Plan</th>
<th>Removed<br>Date</th>
<th>Attending</th>
<th>Coumadin in<br>UW ACC</th>



<%Do while not objRS1.EOF
Set objRS2 = Server.CreateObject("ADODB.Recordset")
objRS2.Open "Select dbo.Events.Type, EventDate  FROM  dbo.Events  WHERE PatientID = '"&objRS1("PatientID")&"' and  EventDate > '"&objRS1("AddedDate")&"' and (dbo.Events.Type = N'J-Stent Removed') ORDER BY  EventDate  " , Oconn, 1, 3

Set objRS3 =  Server.CreateObject("ADODB.Recordset")
objRS3.Open "Select dbo.Attendings.Name, LEFT(dbo.Employees.EmployFName, 1) + LEFT(dbo.Employees.EmployLName, 1) AS Nurse  FROM dbo.Workup LEFT OUTER JOIN dbo.Attendings ON dbo.Workup.SurgeonUPIN = dbo.Attendings.UPIN  LEFT OUTER JOIN dbo.Employees ON dbo.Workup.NurseCoordID = dbo.Employees.EmployeeID WHERE (dbo.Workup.PatientID = '"&objRS1("PatientID")&"') and (Organ <> 'Liver')  and (Status<>'Inactive') ORDER BY Workup.ReferralDate desc  " , Oconn, 1, 3
 %>
                <tr>
                <%if objRS4("Job")="Nurse" or objRS4("Job")="PCC" or objRS4("Job")="MD" then%>
                <td><input type=submit name="btnSubmitEvent<%=objRS1("EventID")%>" value="Save"></td>
                <%end if %>
                <td><%if objRS3.EOF then response.write "" else response.write objRS3("Nurse")%></td>
                <td><%=objRS1("AddedDate")%></td>
                <td><%=objRS1("Lastname")&", "&objRS1("Firstname")%></td>
                <td><%=objRS1("HospitalNum")%></td>
                <td><input type=text name="txtTreatment<%=objRS1("EventID")%>"  size=60 value="<%=objRS1("Treatment")%>" ></td>
                <td><%if objRS2.EOF then response.write "" else response.write objRS2("EventDate")%></td>
                <td><%if objRS3.EOF then response.write "" else response.write objRS3("Name")%></td>
                <td><%If objRS1("CoumadinManagedACC") then response.write "Yes"%></td>
                
              
                </tr>
                <%
objRS3.Close
Set objRS3 = Nothing

 objRS2.Close
Set objRS2 = Nothing
              
objRS1.MoveNext
 
Loop%>
</table>
</form>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

					objRS4.Close
                    Set objRS4 = Nothing
                    
                    conn_mind.Close
					Set conn_mind = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>