<%Option Explicit%>
<%
Dim conn_max,rs,sql,col
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

' copy HeartAdditionalStudies
col = 0
conn_max.Execute("DELETE FROM HeartAdditionalStudies WHERE ReferralID = " & Request("ToReferral"))
Set rs = conn_max.Execute("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS" & _
" WHERE TABLE_NAME = 'HeartAdditionalStudies' AND COLUMN_NAME <> 'StudyID'")
Do While Not rs.EOF
	If col = 0 Then
		sql = "INSERT INTO HeartAdditionalStudies (" & rs(0)
	Else
		sql = sql & "," & rs(0)
	End If
	col = col + 1
	rs.MoveNext
Loop
rs.Close
col = 0
Set rs = conn_max.Execute("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS" & _
" WHERE TABLE_NAME = 'HeartAdditionalStudies' AND COLUMN_NAME not in ('ReferralID','StudyID')")
Do While Not rs.EOF
	If col = 0 Then sql = sql & ") SELECT " & Request("ToReferral")
	sql = sql & "," & rs(0)
	col = col + 1
	rs.MoveNext
Loop
rs.Close
sql = sql & " FROM HeartAdditionalStudies" & _
" WHERE ReferralID = " & Request("FromReferral") & _
" AND Len(Findings) > 0"
conn_max.Execute(sql)

' copy PreTxHeartClinical
col = 0
conn_max.Execute("DELETE FROM PreTxHeartClinical WHERE ReferralID = " & Request("ToReferral"))
Set rs = conn_max.Execute("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS" & _
" WHERE TABLE_NAME = 'PreTxHeartClinical'")
Do While Not rs.EOF
	If col = 0 Then
		sql = "INSERT INTO PreTxHeartClinical (" & rs(0)
	Else
		sql = sql & "," & rs(0)
	End If
	col = col + 1
	rs.MoveNext
Loop
rs.Close
col = 0
Set rs = conn_max.Execute("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS" & _
" WHERE TABLE_NAME = 'PreTxHeartClinical' AND COLUMN_NAME != 'ReferralID'")
Do While Not rs.EOF
	If col = 0 Then sql = sql & ") SELECT " & Request("ToReferral")
	sql = sql & "," & rs(0)
	col = col + 1
	rs.MoveNext
Loop
rs.Close
sql = sql & " FROM PreTxHeartClinical" & _
" WHERE ReferralID = " & Request("FromReferral")
conn_max.Execute(sql)

' copy HeartNYHAQ
col = 0
conn_max.Execute("DELETE FROM HeartNYHAQ WHERE ReferralID = " & Request("ToReferral"))
Set rs = conn_max.Execute("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS" & _
" WHERE TABLE_NAME = 'HeartNYHAQ' AND COLUMN_NAME != 'ClassID'")
Do While Not rs.EOF
	If col = 0 Then
		sql = "INSERT INTO HeartNYHAQ (" & rs(0)
	Else
		sql = sql & "," & rs(0)
	End If
	col = col + 1
	rs.MoveNext
Loop
rs.Close
col = 0
Set rs = conn_max.Execute("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS" & _
" WHERE TABLE_NAME = 'HeartNYHAQ' AND COLUMN_NAME not in ('ReferralID','ClassID')")
Do While Not rs.EOF
	If col = 0 Then sql = sql & ") SELECT " & Request("ToReferral")
	sql = sql & "," & rs(0)
	col = col + 1
	rs.MoveNext
Loop
rs.Close
sql = sql & " FROM HeartNYHAQ" & _
" WHERE ReferralID = " & Request("FromReferral")
conn_max.Execute(sql)

' copy HeartRCath
col = 0
conn_max.Execute("DELETE FROM HeartRCath WHERE ReferralID = " & Request("ToReferral"))
Set rs = conn_max.Execute("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS" & _
" WHERE TABLE_NAME = 'HeartRCath' AND COLUMN_NAME != 'RCathID'")
Do While Not rs.EOF
	If col = 0 Then
		sql = "INSERT INTO HeartRCath (" & rs(0)
	Else
		sql = sql & "," & rs(0)
	End If
	col = col + 1
	rs.MoveNext
Loop
rs.Close
col = 0
Set rs = conn_max.Execute("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS" & _
" WHERE TABLE_NAME = 'HeartRCath' AND COLUMN_NAME not in ('ReferralID','RCathID')")
Do While Not rs.EOF
	If col = 0 Then sql = sql & ") SELECT " & Request("ToReferral")
	sql = sql & "," & rs(0)
	col = col + 1
	rs.MoveNext
Loop
rs.Close
sql = sql & " FROM HeartRCath" & _
" WHERE ReferralID = " & Request("FromReferral")
conn_max.Execute(sql)

' copy HeartOtherStudies
col = 0
conn_max.Execute("DELETE FROM HeartOtherStudies WHERE ReferralID = " & Request("ToReferral"))
Set rs = conn_max.Execute("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS" & _
" WHERE TABLE_NAME = 'HeartOtherStudies'")
Do While Not rs.EOF
	If col = 0 Then
		sql = "INSERT INTO HeartOtherStudies (" & rs(0)
	Else
		sql = sql & "," & rs(0)
	End If
	col = col + 1
	rs.MoveNext
Loop
rs.Close
col = 0
Set rs = conn_max.Execute("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS" & _
" WHERE TABLE_NAME = 'HeartOtherStudies' AND COLUMN_NAME != 'ReferralID'")
Do While Not rs.EOF
	If col = 0 Then sql = sql & ") SELECT " & Request("ToReferral")
	sql = sql & "," & rs(0)
	col = col + 1
	rs.MoveNext
Loop
rs.Close
sql = sql & " FROM HeartOtherStudies" & _
" WHERE ReferralID = " & Request("FromReferral")
conn_max.Execute(sql)
conn_max.Close
Set conn_max = Nothing
Response.Redirect Session("max2Url")&"heart/default.aspx?tab=pretx&page=vbs/heart/pre-tx/medHx.asp&Referral="&Request("ToReferral")&"&ID="&Request("ID")&"&MRN="&Request("MRN")
%>