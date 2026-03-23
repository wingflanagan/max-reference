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
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
			

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1
					
If Request.Form("btnSubmit") = "Save" Then

				'Set required variables
				adCmdText = 1

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from max_adm.listBioSpecimenPatientEnrolled where WithdrewDate is null ", oConn, 1, 3

				Do While not objRS1.EOF
				
				  	If Len(Request.Form("txtPtIDNumber"&objRS1("PtIDNumber")))>0 then
				  				
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE max_adm.BioSpecimenConsent SET "

					'Add the value to the SQL string
					strSQL = strSQL & "PtIDNumber = '"&objRS1("PtIDNumber")& "'"
                    strSQL = strSQL & ", FollowupComment = '"& Cstr(newstr(Request.Form("txtFollowupComment"&objRS1("PtIDNumber"))))&"'"

					'Set the Where clause
					strSQL = strSQL & " Where (PtIDNumber ='"&objRS1("PtIDNumber")&"') "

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
                    strOpen = "Select * from max_adm.listBioSpecimenPatientEnrolled where WithdrewDate is null order by PtIDNumber "
                                        
                    objRS1.Open strOpen , Oconn, 1, 3
                   %>


<br><center><font size=+2>UWMC Transplant Program</font></center>
							<center><font size=+1>Transplant Bio Specimen</font></center>
						<center><font size=+1>All Patients Enrolled and EPIC Clinic Visit Between <%=Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%>  as of <%=Date%>  </font></center>
						<br>
						<br>
<form action=BioSpecimenClinicVisit.asp method=post name=frmDisplay>
<input type=submit name=btnSubmit value="Save">
<input type="hidden" name="txtStart" value="<%=Request.Form("txtStart")%>">	
<input type="hidden" name="txtEnd" value="<%=Request.Form("txtEnd")%>">	
<br />
<br />
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>PtID#</th>
<th>HospitalNum</th>
<th>Lastname</th>
<th>Firstname</th>
<th>LastCollectedVisitType</th>
<th>Followup Comment</th>
<th>EPICNextAppoint</th>

<%Do while not objRS1.EOF%>


<% 
 ' get scheduled appt date
				  sql = "SELECT max(appt_start_dttm)" & _
				  " FROM appt_sch" & _
				  " WHERE pat_no = 'U" & replace(objRS1("HospitalNum"),"-","") & "'" & _
				
				  " AND rev_status = 'A'" & _
				  " AND appt_start_dttm between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"'" & _
				  " AND appt_status = 'SCH'"
				  Set MindRSApp = conn_mind.Execute(sql)
	If Not MindRSApp.EOF Then
	        apptDt = MindRSApp(0)
			if Len(apptDt)>0 then	  
				 %>

            <tr>
                <td><%=objRS1("PtIDNumber")%></td>
                <input type="hidden" name="txtPtIDNumber<%=objRS1("PtIDNumber")%>" value="<%=objRS1("PtIDNumber")%>">	
                <td><%=objRS1("HospitalNum")%></td>
                <td><%=objRS1("LastName")%></td>
                <td><%=objRS1("FirstName")%></td>
                
                
                <%Set objRS = Server.CreateObject("ADODB.Recordset")
                    strOpen = "SELECT  max_adm.BioSpecimenSample.VisitType ,max_adm.BioSpecimenSample.PtIDNumber From   max_adm.qBioSpecimenLastCollected INNER JOIN max_adm.BioSpecimenSample ON max_adm.qBioSpecimenLastCollected.ConsentID = max_adm.BioSpecimenSample.ConsentID AND max_adm.qBioSpecimenLastCollected.Collected = max_adm.BioSpecimenSample.DateCollected where max_adm.BioSpecimenSample.PtIDNumber='"&objRS1("PtIDNumber")&"'  "
                   objRS.Open strOpen , Oconn, 1, 3 %>
                <td><%if not objRS.EOF then response.write objRS("VisitType")%></td>
                <% objRS.Close
                    Set objRS = Nothing%>
                <td><input type=text name="txtFollowupComment<%=objRS1("PtIDNumber")%>" maxlength=4000 size=60 value="<%=objRS1("FollowupComment")%>"></td>
                <td><%=apptDt%>&nbsp;</td>
             
            </tr>
      <% End If
      end if      
    	                     
    MindRSApp.Close
    Set MindRSApp = Nothing
objRS1.MoveNext
Loop%>
</table>
</form>

<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing
                    conn_mind.Close
					Set conn_mind = Nothing
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>