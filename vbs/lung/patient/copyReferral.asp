<%Option Explicit%>
<%
Dim conn_max,rs,sql,col
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

' copy LungAdditionalStudies
col = 0
conn_max.Execute("DELETE FROM LungAdditionalStudies WHERE ReferralID = " & Request("ToReferral"))
Set rs = conn_max.Execute("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS" & _
" WHERE TABLE_NAME = 'LungAdditionalStudies' AND COLUMN_NAME <> 'StudyID'")
Do While Not rs.EOF
	If col = 0 Then
		sql = "INSERT INTO LungAdditionalStudies (" & rs(0)
	Else
		sql = sql & "," & rs(0)
	End If
	col = col + 1
	rs.MoveNext
Loop
rs.Close
col = 0
Set rs = conn_max.Execute("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS" & _
" WHERE TABLE_NAME = 'LungAdditionalStudies' AND COLUMN_NAME not in ('ReferralID','StudyID')")
Do While Not rs.EOF
	If col = 0 Then sql = sql & ") SELECT " & Request("ToReferral")
	sql = sql & "," & rs(0)
	col = col + 1
	rs.MoveNext
Loop
rs.Close
sql = sql & " FROM LungAdditionalStudies" & _
" WHERE ReferralID = " & Request("FromReferral") & _
" AND Len(Findings) > 0"
conn_max.Execute(sql)

' copy LungRCath
col = 0
conn_max.Execute("DELETE FROM LungRCath WHERE ReferralID = " & Request("ToReferral"))
Set rs = conn_max.Execute("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS" & _
" WHERE TABLE_NAME = 'LungRCath' AND COLUMN_NAME != 'RCathID'")
Do While Not rs.EOF
	If col = 0 Then
		sql = "INSERT INTO LungRCath (" & rs(0)
	Else
		sql = sql & "," & rs(0)
	End If
	col = col + 1
	rs.MoveNext
Loop
rs.Close
col = 0
Set rs = conn_max.Execute("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS" & _
" WHERE TABLE_NAME = 'LungRCath' AND COLUMN_NAME not in ('ReferralID','RCathID')")
Do While Not rs.EOF
	If col = 0 Then sql = sql & ") SELECT " & Request("ToReferral")
	sql = sql & "," & rs(0)
	col = col + 1
	rs.MoveNext
Loop
rs.Close
sql = sql & " FROM LungRCath" & _
" WHERE ReferralID = " & Request("FromReferral")
conn_max.Execute(sql)

' copy PreTxLungClinical
col = 0
conn_max.Execute("DELETE FROM PreTxLungClinical WHERE ReferralID = " & Request("ToReferral"))
Set rs = conn_max.Execute("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS" & _
" WHERE TABLE_NAME = 'PreTxLungClinical'")
Do While Not rs.EOF
	If col = 0 Then
		sql = "INSERT INTO PreTxLungClinical (" & rs(0)
	Else
		sql = sql & "," & rs(0)
	End If
	col = col + 1
	rs.MoveNext
Loop
rs.Close
col = 0
Set rs = conn_max.Execute("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS" & _
" WHERE TABLE_NAME = 'PreTxLungClinical' AND COLUMN_NAME not in ('ReferralID')")
Do While Not rs.EOF
	If col = 0 Then sql = sql & ") SELECT " & Request("ToReferral")
	sql = sql & "," & rs(0)
	col = col + 1
	rs.MoveNext
Loop
rs.Close
sql = sql & " FROM PreTxLungClinical" & _
" WHERE ReferralID = " & Request("FromReferral")
conn_max.Execute(sql)

' copy LungNYHAQ
col = 0
conn_max.Execute("DELETE FROM LungNYHAQ WHERE ReferralID = " & Request("ToReferral"))
Set rs = conn_max.Execute("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS" & _
" WHERE TABLE_NAME = 'LungNYHAQ' AND COLUMN_NAME <> 'ClassID'")
Do While Not rs.EOF
	If col = 0 Then
		sql = "INSERT INTO LungNYHAQ (" & rs(0)
	Else
		sql = sql & "," & rs(0)
	End If
	col = col + 1
	rs.MoveNext
Loop
rs.Close
col = 0
Set rs = conn_max.Execute("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS" & _
" WHERE TABLE_NAME = 'LungNYHAQ' AND COLUMN_NAME not in ('ReferralID','ClassID')")
Do While Not rs.EOF
	If col = 0 Then sql = sql & ") SELECT " & Request("ToReferral")
	sql = sql & "," & rs(0)
	col = col + 1
	rs.MoveNext
Loop
rs.Close
sql = sql & " FROM LungNYHAQ" & _
" WHERE ReferralID = " & Request("FromReferral")
conn_max.Execute(sql)

' copy LungAssistVent
col = 0
conn_max.Execute("DELETE FROM LungAssistVent WHERE ReferralID = " & Request("ToReferral"))
Set rs = conn_max.Execute("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS" & _
" WHERE TABLE_NAME = 'LungAssistVent' AND COLUMN_NAME <> 'VentID'")
Do While Not rs.EOF
	If col = 0 Then
		sql = "INSERT INTO LungAssistVent (" & rs(0)
	Else
		sql = sql & "," & rs(0)
	End If
	col = col + 1
	rs.MoveNext
Loop
rs.Close
col = 0
Set rs = conn_max.Execute("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS" & _
" WHERE TABLE_NAME = 'LungAssistVent' AND COLUMN_NAME not in ('ReferralID','VentID')")
Do While Not rs.EOF
	If col = 0 Then sql = sql & ") SELECT " & Request("ToReferral")
	sql = sql & "," & rs(0)
	col = col + 1
	rs.MoveNext
Loop
rs.Close
sql = sql & " FROM LungAssistVent" & _
" WHERE ReferralID = " & Request("FromReferral")
conn_max.Execute(sql)
conn_max.Close
Set conn_max = Nothing
Response.Redirect Session("max2Url")&"lung/default.aspx?tab=wu&page=vbs/lung/wustatus/wuPerReferral1.asp&Referral="&Request("ToReferral")&"&ID="&Request("ID")&"&MRN="&Request("MRN")
%>