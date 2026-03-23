<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html>
<head>
<style type="text/css">
table { page-break-inside:auto }
thead { display:table-header-group }
tr    { page-break-inside:avoid; page-break-after:auto }
</style>
</head>
<body bgcolor=white style="font:10pt Arial">
					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objCmd3
					Dim ofield
					Dim strSQL
					Dim objParm2
					Dim ObjRS2
					Dim FSO
					Dim conn_tatyana
					Dim MindRS1
					Dim objRS1
					Dim objRS3
					Dim objRS5
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim cnt
					Dim sql,MRN,dx
					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

sql = "SELECT * FROM LungWaiting WHERE"
If Request.Form("txtStatus") = "Activated" Then
  sql = sql & " Status = 'Activated' AND StopDate is null"
ElseIf Request.Form("txtStatus") = "Status 7" Then
  sql = sql & " Status = 'Activated' AND StopDate is null AND UNOSStatus = 'Status 7'"
Else
  sql = sql & " Status = '" & Request.Form("txtStatus") & "'"
End If
sql = sql & " ORDER BY ABO,cmHeight,LASScore"
Set objRS1 = oConn.Execute(sql)
%>
<center><font size=+2>UW Medicine Lung Transplant Program</font><br>
<font size=+1><%=Request.Form("txtStatus")%> Patients on Waiting List Sorted by ABO/Height/LAS as of <%=Date%></font>
</center>
<p/>
<table border=1 CELLPADDING=2 CELLSPACING=0 style="font:8pt Arial">
<thead>
<tr bgcolor=lightyellow>
				<td><b>ABO</td>
				<td><b>Ht</td>
				<td><b>LAS</td>
				<td align=center><b>Name</td>
				<td align=center><b>MRN</td>
				<td align=center><b>Age</td>
				<td><b>Wt</td>
				<td><b>IBW</td>
				<td align=center><b>XM<br>CPRA</td>
				<td><b>PA/m/PVR</td>
				<td><b>Diag</td>
				<td><b>Comments</td>
</thead>
</tr>
<%
Do while not objRS1.EOF
	Set objRS =  Server.CreateObject("ADODB.Recordset")
	objRS.Open "Select* from LungPRA where (ReferralID =" & objRS1("ReferralID")&") order by PRAdate desc", oConn, 1, 3

	Set objRS2 =  Server.CreateObject("ADODB.Recordset")
	objRS2.Open "Select* from LungRcath where (ReferralID =" & objRS1("ReferralID")&") order by RCathDate desc", oConn, 1, 3

	Set objRS3 =  Server.CreateObject("ADODB.Recordset")
	objRS3.Open "Select* from LungCommitteeConf where (ReferralID =" & objRS1("ReferralID")&") order by Committee desc", oConn, 1, 3

	Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	objRS4.Open "Select* from LungAdditionalStudies where (ReferralID =" & objRS1("ReferralID")&" and Study='CXR') order by StudyDate desc", oConn, 1, 3

	Set objRS5 =  Server.CreateObject("ADODB.Recordset")
	objRS5.Open "Select* from PatientDemographic where PatientID =" & objRS1("PatientID"), oConn, 1, 3

	MRN = "U"&Replace(objRS1("HospitalNum"),"-","")
	%>
	<tr valign=top>
				<td><%=objRS1("ABO")%>&nbsp;</td>
				<td><%=objRS1("cmHeight")%>&nbsp;</td>
				<td><%=objRS1("LASScore")%>&nbsp;</td>
				<td><%=objRS1("PatientName")%></td>
				<td align=center><a target=_blank href=<%=Session("max2Url")%>lung/default.aspx?tab=pretx&page=vbs/lung/pre-tx/medHx.asp&Referral=<%=objRS1("ReferralID")%>&ID=<%=objRS1("PatientID")%>&MRN=<%=MRN%>><%=MRN%></a></td>
				<td align=center><%=Int((Date()-objRS1("DOB"))/365.25)%></td>
				<td><%If Len(objRS1("kgWeight"))>0 then response.write Round(objRS1("kgWeight"))%>&nbsp;</td>
				<td><%If Len(objRS1("IdealBodyWeight"))>0 then response.write Round(objRS1("IdealBodyWeight"))%>&nbsp;</td>
				<td nowrap align=center>
				<%If objRS1("CrossMatchRqed")="Yes" Then
					Response.Write "XM"
				ElseIf objRS1("CrossMatchRqed")="VXM" Then
					Response.Write "VXM"
				ElseIf objRS1("CrossMatchRqed")="No" Then
					Response.Write "No XM"
				End If%>
				<br>
				<%if not objRS.EOF then response.Write objRS("C")%></td>
				<td>
				<%if not objRS2.EOF then%>
				<% response.Write objRS2("PASys")&"/"& objRS2("PADia")&", "&objRS2("PAMean")%>
				<%if LEN(objRS2("PCWMean"))>0  then response.Write " wedge "&objRS2("PCWMean")%>
				<%if LEN(objRS2("PVR"))>0  then response.Write " PVR "&objRS2("PVR")%>
				<%end IF%>
				&nbsp;</td>
				<td><%=getDx(objRS1("PrimDx"),objRS1("PrimDxSpecify"),objRS1("iipAIP"),objRS1("iipBOOP"),objRS1("iipDIP"),objRS1("iipIPF"),objRS1("iipNIP"),objRS1("iipLIP"),objRS1("iipRB"))%>&nbsp;</td>
				<td><%If Len(objRS1("WaitlistComment")) > 0 Then Response.Write Replace(objRS1("WaitlistComment"),vbcrlf,"<br>")%>&nbsp;</td>
	</tr>
	<%
	objRS1.MoveNext
Loop
objRS.Close
Set objRS = Nothing
objRS1.Close
Set objRS1 = Nothing
objRS2.Close
Set objRS2 = Nothing
objRS3.Close
Set objRS3 = Nothing
objRS4.Close
Set objRS4 = Nothing
objRS5.Close
Set objRS5 = Nothing
oConn.Close
Set oConn = Nothing
%>
</table>
</body>
</html>