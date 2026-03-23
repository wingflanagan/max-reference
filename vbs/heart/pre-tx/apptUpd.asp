<%Option Explicit%>
<%
Dim conn_max,rs,rs1,fupId,dueDate,revSql,spiro,spirod,sputum
Function sqlStr(str)
	sqlStr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
End Function
Function boolToBit(bool)
	If bool = "on" Then
		boolToBit = 1
	Else
		boolToBit = 0
	End If
End Function
fupId = Request("fupId")
dueDate = Request("lastVisitDt")
If Len(Request("dueWeeks")) > 0 Then dueDate = DateAdd("d",Request("dueWeeks") * 7,dueDate)
If Len(Request("dueMonths")) > 0 Then dueDate = DateAdd("m",Request("dueMonths"),dueDate)
If Request("btnSubmit") = "Send to PSS" Then revSql = ",Reviewed = 1,ReviewDate = getdate()"

Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

Set rs = conn_max.Execute("SELECT s.StudyID,ApptID=isnull(a.ApptID,0)" & _
" FROM HeartAdditionalStudies s LEFT JOIN HeartPreTxAppt a ON a.FupID = " & fupId & " AND a.ApptType = 'Local Studies' AND s.StudyID = a.StudyID" & _
" WHERE s.ReferralID = " & Request("referral") & _
" AND s.LocationLocal = 1" & _
" ORDER BY Replace(Study,'Other','zzOther')")
Do While Not rs.EOF
	If rs("ApptID") > 0 Then
		conn_max.Execute("UPDATE HeartPreTxAppt SET Comment = '" & sqlStr(Request("localComment"&rs(0))) & "' WHERE ApptID = " & rs("ApptID"))
		If Request("local"&rs(0)) <> "on" Then conn_max.Execute("DELETE FROM HeartPreTxAppt WHERE ApptID = " & rs("ApptID"))
	Else
		If Request("local"&rs(0)) = "on" Then conn_max.Execute("INSERT INTO HeartPreTxAppt (FupID,ApptType,StudyID,Comment) VALUES (" & fupId & ",'Local Studies'," & rs("StudyID") & ",'" & sqlStr(Request("localComment"&rs(0))) & "')")
	End If
	rs.MoveNext
Loop
rs.Close
Set rs = Nothing
Set rs = conn_max.Execute("SELECT s.StudyID,ApptID=isnull(a.ApptID,0)" & _
" FROM HeartAdditionalStudies s LEFT JOIN HeartPreTxAppt a ON a.FupID = " & fupId & " AND a.ApptType = 'UW Studies' AND s.StudyID = a.StudyID" & _
" WHERE s.ReferralID = " & Request("referral") & _
" AND s.StudyNeeded = 1" & _
" ORDER BY Replace(Study,'Other','zzOther')")
Do While Not rs.EOF
	If rs("ApptID") > 0 Then
		conn_max.Execute("UPDATE HeartPreTxAppt SET Comment = '" & sqlStr(Request("uwComment"&rs(0))) & "' WHERE ApptID = " & rs("ApptID"))
		If Request("uw"&rs(0)) <> "on" Then conn_max.Execute("DELETE FROM HeartPreTxAppt WHERE ApptID = " & rs("ApptID"))
	Else
		If Request("uw"&rs(0)) = "on" Then conn_max.Execute("INSERT INTO HeartPreTxAppt (FupID,ApptType,StudyID,Comment) VALUES (" & fupId & ",'UW Studies'," & rs("StudyID") & ",'" & sqlStr(Request("uwComment"&rs(0))) & "')")
	End If
	rs.MoveNext
Loop
rs.Close
Set rs = Nothing
Set rs = conn_max.Execute("SELECT s.StudyID,ApptID=isnull(a.ApptID,0)" & _
" FROM HeartAdditionalStudies s LEFT JOIN HeartPreTxAppt a ON a.FupID = " & fupId & " AND a.ApptType = 'Next Studies' AND s.StudyID = a.StudyID" & _
" WHERE s.ReferralID = " & Request("referral") & _
" AND s.Nextfu = 1" & _
" ORDER BY Replace(Study,'Other','zzOther')")
Do While Not rs.EOF
	If rs("ApptID") > 0 Then
		If Request("next"&rs(0)) <> "on" Then conn_max.Execute("DELETE FROM HeartPreTxAppt WHERE ApptID = " & rs("ApptID"))
	Else
		If Request("next"&rs(0)) = "on" Then conn_max.Execute("INSERT INTO HeartPreTxAppt (FupID,ApptType,StudyID) VALUES (" & fupId & ",'Next Studies'," & rs("StudyID") & ")")
	End If
	rs.MoveNext
Loop
rs.Close
Set rs = Nothing
Set rs = conn_max.Execute("SELECT ApptID" & _
" FROM HeartPreTxAppt" & _
" WHERE FupID = " & fupId & _
" AND ApptType = 'Next Studies/Labs'")
If Not rs.EOF Then
	conn_max.Execute("UPDATE HeartPreTxAppt SET" &_
	" n6MWT = " & boolToBit(Request("n6MWT")) &_
	",nSpiro = " & boolToBit(Request("nSpiro")) &_
	",nSpiroDLCO = " & boolToBit(Request("nSpiroDLCO")) &_
	",nSputumCf = " & boolToBit(Request("nSputumCf")) &_
	",nSputumCx = " & boolToBit(Request("nSputumCx")) &_
	",nHLA = " & boolToBit(Request("nHLA")) &_
	",nVBG = " & boolToBit(Request("nVBG")) &_
	",nBMP = " & boolToBit(Request("nBMP")) &_
	",nCMP = " & boolToBit(Request("nCMP")) &_
	",nCBC = " & boolToBit(Request("nCBC")) &_
	",nVitD = " & boolToBit(Request("nVitD")) &_
	",nHIV = " & boolToBit(Request("nHIV")) &_
	",nHCV = " & boolToBit(Request("nHCV")) &_
	",nSyphilis = " & boolToBit(Request("nSyphilis")) &_
	",nUrinalysis = " & boolToBit(Request("nUrinalysis")) &_
	",nHBVPCR = " & boolToBit(Request("nHBVPCR")) &_
	",nHBVsAb = " & boolToBit(Request("nHBVsAb")) &_
	",nHCVPCR = " & boolToBit(Request("nHCVPCR")) &_
	",Comment = '" & sqlStr(Request("comment")) & "'"&_
	" WHERE ApptID = " & rs(0))
Else
	Set rs1 = conn_max.Execute("SELECT *" & _
	" FROM PreTxHeartClinical" & _
	" WHERE ReferralID = " & Request("referral") & _
	" AND (PrimDx like '%Chronic Obstructive Pulmonary Disease%' Or PrimDx like '%COPD%' Or PrimDx like '%Antitrypsin Deficiency%' Or PrimDx like '%Cystic Fibrosis%' Or PrimDx = 'CF' Or PrimDx like '%Bronchiectasis%' Or PrimDx like '%Pulmonary Hypertension%'" & _
	" Or PrimDxSpecify like '%Chronic Obstructive Pulmonary Disease%' Or PrimDxSpecify like '%COPD%' Or PrimDxSpecify like '%Antitrypsin Deficiency%' Or PrimDxSpecify like '%Cystic Fibrosis%' Or PrimDxSpecify = 'CF' Or PrimDxSpecify like '%Bronchiectasis%' Or PrimDxSpecify like '%Pulmonary Hypertension%')")
	If Not rs1.EOF Then
		spiro = 1
		spirod = 0
	Else
		spiro = 0
		spirod = 1
	End If
	rs1.Close
	Set rs1 = conn_max.Execute("SELECT *" & _
	" FROM PreTxHeartClinical" & _
	" WHERE ReferralID = " & Request("referral") & _
	" AND (PrimDx like '%Cystic Fibrosis%' Or PrimDx = 'CF' Or PrimDx like '%Bronchiectasis%' Or PrimDxSpecify like '%Cystic Fibrosis%' Or PrimDxSpecify = 'CF' Or PrimDxSpecify like '%Bronchiectasis%')")
	If Not rs1.EOF Then
		sputum = 1
	Else
		sputum = 0
	End If
	rs1.Close
	conn_max.Execute("INSERT INTO HeartPreTxAppt (FupID,ApptType,n6MWT,nSpiro,nSpiroDLCO,nSputumCf,nHLA,nVBG)" & _
	" VALUES (" & fupId & ",'Next Studies/Labs',1," & spiro & "," & spirod & "," & sputum & ",1,1)")
End If
rs.Close
Set rs = Nothing
conn_max.Execute("UPDATE HeartPreTxFup SET" &_
" DueWeeks = '" & Request("dueWeeks") & "'" &_
",DueMonths = '" & Request("dueMonths") & "'" &_
",DueDate = '" & dueDate & "'" & revSql &_
" WHERE FupID = " & fupId)
If Len(revSql) > 0 Then
	Set rs = conn_max.Execute("SELECT FupID" & _
	" FROM HeartPreTxFup" & _
	" WHERE ReferralID = " & Request("referral") & _
	" AND FupID < " & fupId & _
	" AND Done = 0")
	Do While Not rs.EOF
		conn_max.Execute("UPDATE HeartPreTxFup SET Done = 1 WHERE ReferralID = " & Request("referral") & " AND FupID = " & rs("FupID"))
		conn_max.Execute("UPDATE HeartPreTxAppt SET Done = 1,DoneBy = '" & Session("user_id") & " " & DateValue(Now()) & "' WHERE FupID = " & rs("FupID"))
		rs.MoveNext
	Loop
	rs.Close
	Set rs = Nothing
End If
conn_max.Close
Set conn_max = Nothing
Response.Redirect "studies.asp?process=1&ID=" & Request("ID") & "&Referral=" & Request("Referral") & "&fup=1"
%>