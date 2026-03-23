<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">

		<style type="text/css">
		table{
		border-collapse:collapse;}
		</style>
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
					Dim objRS5
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim FSO
					Dim conn_tatyana
					Dim MindRS
					Dim MindRS1
					Dim objRS1
					Dim objRS3
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim VarStatus
					Dim Counter
					Dim PersonCounter
					PersonCounter = 0

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

						Set FSO = CreateObject("Scripting.FileSystemObject")
Set conn_tatyana = Server.CreateObject("ADODB.Connection")
conn_tatyana.Open Session("conn_mind")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



					%>
	<br><center><font size=+2>UW Medicine Lung Transplant Program</font></center>
						<center><font size=+1>Patients on Waiting List as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from ListLungWaiting order by PatientName "
objRS1.Open strOpen , Oconn, 1, 3

	%>
<table  cellspacing="0" border="1"  width="100%">
<tr >			<td >#</td>
				<td ><font size=-2><font face="Arial Black">Name</font></td>
				<td ><font size=-2><font face="Arial Black">UWMC#</font></td>
				<td ><font size=-2><font face="Arial Black">Dx/ICD9</font></td>
				<td ><font size=-2><font face="Arial Black">Draw Cycle</font></td>
				<td ><font size=-2><font face="Arial Black">MD</font></td>
				<td ><font size=-2><font face="Arial Black">M7</font></td>
				<td ><font size=-2><font face="Arial Black">6MWT</font></td>
				<td ><font size=-2><font face="Arial Black">SPIRO</font></td>
				<td ><font size=-2><font face="Arial Black">CT</font></td>
				<td ><font size=-2><font face="Arial Black">ECHO</font></td>
				<td ><font size=-2><font face="Arial Black">VIROL</font></td>
				<td ><font size=-2><font face="Arial Black">Consent</font></td>
				<td ><font size=-2><font face="Arial Black">Criteria</font></td>


</tr>
<%VarStatus = ""
Do while not objRS1.EOF

Set MindRS = Server.CreateObject("ADODB.Recordset")
MindRS.open "SELECT  collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode='CRE' and pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3

Set MindRS1 = Server.CreateObject("ADODB.Recordset")
MindRS1.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE vw_lab_result_mcode.mcode='H12ER' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3

Set objRS =  Server.CreateObject("ADODB.Recordset")
objRS.Open "Select* from LungPFTs where PatientID ="&objRS1("PatientID")&" order by Testdate desc", oConn, 1, 3

Set objRS2 =  Server.CreateObject("ADODB.Recordset")
objRS2.Open "Select EvalDate from LungNYHAQ Where ReferralID ="&objRS1("ReferralID")&" and Len(Distance)>0 order by EvalDate desc", oConn,1,3


Set objRS3 =  Server.CreateObject("ADODB.Recordset")
objRS3.Open "Select StudyDate from LungAdditionalStudies where (ReferralID =" & objRS1("ReferralID")&" and Study='ECHO') order by StudyDate desc", oConn, 1, 3

Set objRS4 =  Server.CreateObject("ADODB.Recordset")
objRS4.Open "Select StudyDate from LungAdditionalStudies where (ReferralID =" & objRS1("ReferralID")&" and (Study='CT Chest' or Study='CT Non-Contrast Chest')) order by StudyDate desc", oConn, 1, 3


PersonCounter = PersonCounter+1%>

<tr>			<td><%=PersonCounter%></td>
				<td ><font size=-2><%=objRS1("PatientName")%></td>
				<td ><font size=-2><%=objRS1("HospitalNum")%></td>
				<td ><font size=-2>
				<%if Len(objRS1("PrimDx"))=0 or ISNull(objRS1("PrimDx")) then%>
				<%else%>
					<%If Left(objRS1("PrimDx"),4)="1604" then%>
					IPF
					<%elseIf Left(objRS1("PrimDx"),4)="1602" then%>
					CF
					<%elseIf Left(objRS1("PrimDx"),4)="1607" then%>
					COPD
					<%else%>
					<%=Right(objRS1("PrimDx"),Len(objRS1("PrimDx"))-6)%>
					<%end If%>
				<%end If%>
				<%=objRS1("PrimDxSpecify")%>&nbsp;</td>
				<td ><font size=-2><%=objRS1("PRADrawCycle")%>&nbsp;</td>
				<td ><font size=-2><%=objRS1("Attending")%>&nbsp;</td>
				<td ><font size=-2><%if not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),Len(MindRS("collect_dttm"))-11)%>&nbsp;</td>
				<td ><font size=-2><%if not objRS2.EOF then response.Write objRS2("EvalDate")%>&nbsp;</td>
				<td ><font size=-2><%if not objRS.EOF then response.Write objRS("TestDate")%>&nbsp;</td>
				<td ><font size=-2><%if not objRS4.EOF then response.Write objRS4("StudyDate")%>&nbsp;</td>
				<td ><font size=-2><%if not objRS3.EOF then response.Write objRS3("StudyDate")%>&nbsp;</td>
				<td ><font size=-2><%if not MindRS1.EOF then response.Write Left(MindRS1("collect_dttm"),Len(MindRS1("collect_dttm"))-11)%>&nbsp;</td>
				<td align=center><font size=-2><%If  objRS1("NotifyPtAcknowlgt") then response.Write "X"%>&nbsp;</td>
				<td align=center><font size=-2><%if  objRS1("NotifySelectCriteria") then response.Write "X"%>&nbsp;</td>


</tr>
<%
VarStatus = objRS1("UNOSStatus")
objRS1.MoveNext


MindRS.Close
Set MindRS = Nothing
MindRS1.Close
Set MindRS1 = Nothing
objRS.Close
Set objRS = Nothing
objRS2.Close
Set objRS2 = Nothing
objRS3.Close
Set objRS3 = Nothing
objRS4.Close
Set objRS4 = Nothing


Loop
%>

</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

					conn_tatyana.Close
					Set conn_tatyana = Nothing
					oConn.Close
					Set oConn = Nothing
					%>
					</p>
	</body>

</html>
