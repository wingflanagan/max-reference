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
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim objRSHCC 
					Dim strSQL
					Dim Counter
                    Counter = 0
                    Dim NameNC
                    Dim sql
                    Dim apptDt
                    Dim conn_mind
                    Dim mindRS
                    Dim i

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
If Len(Request.Form("txtNC"))>0 then
NameNC = Request.Form("txtNC")
else
NameNC = Request.QueryString("NC")
End If

Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListCurrentPtPreKPNC "
strOpen = strOpen & " where Nurse='"&NameNC&"' and  PatientStatus not like '%New Referral%'  "
if len(Request.QueryString("ORD"))>0 then
    if Request.QueryString("ORD")="AnnualVisit" then
    strOpen = strOpen & " order by case when (AnnualVisit is null or AnnualVisit='' ) then 13 end, "&Request.QueryString("ORD")&", Year, status "
    elseif Request.QueryString("ORD")="Year" then
    strOpen = strOpen & " order by case when (Year is null or Year='' ) then 0 end, "&Request.QueryString("ORD")&" desc, AnnualVisit, status "
    else
    strOpen = strOpen & " order by "&Request.QueryString("ORD")&", status "
    end if
else
strOpen = strOpen & " order by  year desc, status, PatientStatus  "
end if

objRS1.Open strOpen , Oconn, 1, 3					
					%>
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>All Current Patients as of <%=Date%> </font></center>
						<br>
						<br>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th >#</th>
<%For i = 1 to 4%>
<th><a href="../reports/listCurrentPtPreKPNC.asp?ORD=<%=objRS1.Fields(i).name%>&NC=<%=NameNC%>"><%=objRS1.Fields(i).name%></a></th>
<%next%>
<th>HasLKD</th>
<%For i = 5 to objRS1.Fields.Count -5%>
<th><a href="../reports/listCurrentPtPreKPNC.asp?ORD=<%=objRS1.Fields(i).name%>&NC=<%=NameNC%>"><%=objRS1.Fields(i).name%></a></th>
<%next
Do while not objRS1.EOF

Counter = Counter+1
Response.write "<tr>"
Response.write "<td>"&Counter&"</td>"
%>
<TD><a target=New href=<%=Session("max2Url")%>default.aspx?tab=pretx&MRN=U<%=Replace(objRS1("HospitalNum"),"-","")%>&page=vbs/pre-tx/studies.asp&Referral=<%=objRS1("ReferralID")%>&ID=<%=objRS1("PatientID")%>><%=objRS1("PatientName")%></a></TD>

<%
For i = 2 to 4
Response.write "<td>"&objRS1.Fields(i).value& "&nbsp;</td>"
next

'look if patient has active living donors
Set objRS2 = Server.CreateObject("ADODB.Recordset")
objRS2.Open "Select * FROM max_adm.ListLKDInworkup WHERE PatientID = " & objRS1("PatientID")&" ", oConn, 1, 3
if objRS2.EOF then                                  
Response.write "<td>&nbsp;</td>"
else
Response.write "<td>Yes</td>"
End if
objRS2.Close
Set objRS2 = Nothing


For i = 5 to objRS1.Fields.Count -5
Response.write "<td>"&objRS1.Fields(i).value& "&nbsp;</td>"
next
objRS1.MoveNext
Response.write "</tr>"
Loop%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

Counter = 0
	
Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select PatientName, Age,covid19PP, PatientStatus,Comment, ReferringOffice, ReferralDate, FirstDialysis, HospitalNum, ReferralID, PatientID from max_adm.ListCurrentPtPreKPNC "
strOpen = strOpen & " where Nurse='"&NameNC&"' and  PatientStatus like '%New Referral%' "
if len(Request.QueryString("ORD"))>0 then
strOpen = strOpen & " order by "&Request.QueryString("ORD")&", status  "
else
strOpen = strOpen & " order by  status, PatientStatus  "
end if

objRS1.Open strOpen , Oconn, 1, 3					
					%>
					
<br><b>New Referrals</b>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th >#</th>
<th><a href="../reports/listCurrentPtPreKPNC.asp?ORD=<%=objRS1.Fields(0).name%>&NC=<%=NameNC%>"><%=objRS1.Fields(0).name%></a></th>
<th >Neph. Appoint</th>
<%For i = 1 to objRS1.Fields.Count -4%>
<th><a href="../reports/listCurrentPtPreKPNC.asp?ORD=<%=objRS1.Fields(i).name%>&NC=<%=NameNC%>"><%=objRS1.Fields(i).name%></a></th>
<%next
Do while not objRS1.EOF
Counter = Counter+1
Response.write "<tr>"


 ' get scheduled appt date
				  sql = "SELECT min(appt_start_dttm)" & _
				  " FROM appt_sch" & _
				  " WHERE pat_no = 'U" & replace(objRS1("HospitalNum"),"-","") & "'" & _
				  " AND appt_poc IN ('534','564')" & _
				  " AND rev_status = 'A'" & _
				  " AND appt_status = 'SCH'"
				  Set MindRS = conn_mind.Execute(sql)
				  If Not MindRS.EOF Then
				    apptDt = MindRS(0)
				  Else
				    apptDt = ""
				  End If
				  MindRS.Close
				  Set MindRS = Nothing

Response.write "<td>"&Counter&"</td>"
%>
<TD><a target=New href=<%=Session("max2Url")%>default.aspx?tab=pretx&MRN=U<%=Replace(objRS1("HospitalNum"),"-","")%>&page=vbs/pre-tx/studies.asp&Referral=<%=objRS1("ReferralID")%>&ID=<%=objRS1("PatientID")%>><%=objRS1("PatientName")%></a></TD>
<TD><%=apptDt%></TD>
<%
For i = 1 to objRS1.Fields.Count -4
Response.write "<td>"&objRS1.Fields(i).value& "&nbsp;</td>"
next
objRS1.MoveNext
Response.write "</tr>"
Loop%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing
	
				

oConn.Close
Set oConn = Nothing

conn_mind.Close
Set conn_mind = Nothing%>
					</p>
	</body>

</html>
