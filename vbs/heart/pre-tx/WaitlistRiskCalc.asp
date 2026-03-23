<%Option Explicit%>
<html>
<head><title>Waitlist Risk Calculator</title></head>
<body bgcolor=white style="font:10pt Arial">
<%
Dim conn_max,conn_mindu,conn_mindh,sql,rs,rs1,job,MRN,pred,val,coef,app,aval,risk,riskt,err,lcs,lcv,diab,bmi,cre,dial,lvad,tah,bil,tran
Dim predCDT,predCHE,coefCDT,coefCHE

Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mindu = Server.CreateObject("ADODB.Connection")
conn_mindu.Open Session("conn_mind")
Set conn_mindh = Server.CreateObject("ADODB.Connection")
conn_mindh.Open Session("conn_mindh")

Set rs = conn_max.Execute("SELECT Job FROM HeartEmployees WHERE EmployeeLogin = '" & Session("user_id") & "'")
If Not rs.EOF Then job = rs(0)
rs.Close
Set rs = Nothing
Set rs = conn_max.Execute("SELECT d.*,w.ReferralDate" & _
" FROM PatientDemographic d,WorkupHeart w" & _
" WHERE d.PatientID = " & Request("ID") & _
" AND d.PatientID = w.PatientID" & _
" AND w.ReferralID = " & Request("Referral"))
MRN = "U"&Replace(rs("HospitalNum"),"-","")
%>
<form action="WaitListRiskCalc.asp?ID=<%=Request("ID")%>&Referral=<%=Request("Referral")%>&DoneDt=<%=Request("DoneDt")%>" method=post>
<table width=800 border=0 cellpadding=0 cellspacing=0 style="font:11pt Arial;color:purple">
<tr><td><b><%=rs("LastName")%>, <%=rs("FirstName")%>&nbsp;<%=rs("MiddleName")%>&nbsp;&nbsp;<%=MRN%></td>
<td><b>Referred <%=rs("ReferralDate")%></td>
<td><b>DOB <%=rs("DOB")%></td>
<td align=right><input type=button value=Print onclick="window.print()">
<tr><td colspan=4><hr noshade size=1><font color=black><b>Waitlist Risk Calculator</td></tr>
</table><p/>
<%
rs.Close
Set rs = Nothing
If Request("btnSubmit") = "Calculate" Then%>
	<table border=1 cellpadding=2 cellspacing=0 style="font:8pt Arial">
	<tr bgcolor=lightyellow><td align=center><b>Predictor</td><td align=center><b>Value</td><td align=center><b>Level</td><td align=center><b>Coefficient</td><td align=center><b>Risk</td></tr>
	<%
	sql = "UPDATE WaitListRiskCalc SET" & _
    " CDT = '" & Level("CDT","r") & "'" & _
    ",CHE = '" & Level("CHE","r") & "'" & _
    ",CR = '" & Level("CR","r") & "'" & _
    ",RPD = '" & Level("RPD","r") & "'" & _
    ",RAL = '" & Level("RAL","ca") & "'" & _
    ",RA70 = '" & Level("RA70","ca") & "'" & _
    ",RA35 = '" & Level("RA35","ca") & "'" & _
    ",RA60 = '" & Level("RA60","ca") & "'" & _
    ",RA = '" & Level("RA","ca") & "'" & _
    ",RB20 = '" & Level("RB20","ca") & "'" & _
    ",RB22 = '" & Level("RB22","ca") & "'" & _
    ",RB30 = '" & Level("RB30","ca") & "'" & _
    ",RB32 = '" & Level("RB32","ca") & "'" & _
    ",RB = '" & Level("RB","ca") & "'" & _
    ",RCO25 = '" & Level("RCO25","c") & "'" & _
    ",RCO4 = '" & Level("RCO4","c") & "'" & _
    ",RCO45 = '" & Level("RCO45","c") & "'" & _
    ",RCO = '" & Level("RCO","c") & "'" & _
    ",RCST = '" & Level("RCST","r") & "'" & _
    ",RMRSC7 = '" & Level("RMRSC7","ca") & "'" & _
    ",RMRSC9 = '" & Level("RMRSC9","ca") & "'" & _
    ",RMRSC1 = '" & Level("RMRSC1","ca") & "'" & _
    ",RMRSC17 = '" & Level("RMRSC17","ca") & "'" & _
    ",RMRSC = '" & Level("RMRSC","ca") & "'" & _
    ",RDSL = '" & Level("RDSL","r") & "'" & _
    ",RTOITL = '" & Level("RTOITL","ca") & "'" & _
    ",RL = '" & Level("RL","r") & "'" & _
    ",RPWP34 = '" & Level("RPWP34","ca") & "'" & _
    ",RPWP8 = '" & Level("RPWP8","ca") & "'" & _
    ",RPWP12 = '" & Level("RPWP12","ca") & "'" & _
    ",RPWP14 = '" & Level("RPWP14","ca") & "'" & _
    ",RPWP16 = '" & Level("RPWP16","ca") & "'" & _
    ",RPWP18 = '" & Level("RPWP18","ca") & "'" & _
    ",RPWP20 = '" & Level("RPWP20","ca") & "'" & _
    ",RPWP = '" & Level("RPWP","ca") & "'" & _
    ",RPT = '" & Level("RPT","r") & "'" & _
    ",RPAD12 = '" & Level("RPAD12","ca") & "'" & _
    ",RPAD = '" & Level("RPAD","ca") & "'" & _
    ",RPAS = '" & Level("RPAS","ca") & "'" & _
    ",RPAS25 = '" & Level("RPAS25","ca") & "'" & _
    ",RT = '" & Level("RT","r") & "'" & _
    ",RMRTBL = '" & Level("RMRTBL","ca") & "'" & _
    ",RMRTB6 = '" & Level("RMRTB6","ca") & "'" & _
    ",RMRTB14 = '" & Level("RMRTB14","ca") & "'" & _
    ",RMRTB24 = '" & Level("RMRTB24","ca") & "'" & _
    ",RMRTB = '" & Level("RMRTB","ca") & "'" & _
    ",RTSL = '" & Level("RTSL","r") & "'" & _
    ",RV = '" & Level("RV","r") & "'" & _
    ",DCU = '" & Level("DCU","r") & "'" & _
    ",DODA = '" & Level("DODA","r") & "'" & _
    ",DCIU = '" & Level("DCIU","r") & "'" & _
    ",DA50 = '" & Level("DA50","ca") & "'" & _
    ",DA = '" & Level("DA","ca") & "'" & _
    ",DB38 = '" & Level("DB38","ca") & "'" & _
    ",DB40 = '" & Level("DB40","ca") & "'" & _
    ",DB = '" & Level("DB","ca") & "'" & _
    ",DBN25 = '" & Level("DBN25","ca") & "'" & _
    ",DBN = '" & Level("DBN","ca") & "'" & _
    ",DCD = '" & Level("DCD","r") & "'" & _
    ",DE = '" & Level("DE","r") & "'" & _
    ",DG = '" & Level("DG","r") & "'" & _
    ",DH26 = '" & Level("DH26","ca") & "'" & _
    ",DH28 = '" & Level("DH28","ca") & "'" & _
    ",DH = '" & Level("DH","ca") & "'" & _
    ",DHC = '" & Level("DHC","r") & "'" & _
    ",DHD = '" & Level("DHD","r") & "'" & _
    ",DHI = '" & Level("DHI","r") & "'" & _
    ",DI125 = '" & Level("DI125","ca") & "'" & _
    ",DI17 = '" & Level("DI17","ca") & "'" & _
    ",DI = '" & Level("DI","ca") & "'" & _
    ",DIC = '" & Level("DIC","r") & "'" & _
    ",DCHR = '" & Level("DCHR","r") & "'" & _
    ",DR = '" & Level("DR","r") & "'" & _
    ",DRHR108 = '" & Level("DRHR108","ca") & "'" & _
    ",DRHR = '" & Level("DRHR","ca") & "'" & _
    ",DRWR7 = '" & Level("DRWR7","ca") & "'" & _
    ",DRWR = '" & Level("DRWR","ca") & "'" & _
    ",DT = '" & Level("DT","r") & "'" & _
    ",DEG110 = '" & Level("DEG110","ca") & "'" & _
    ",DEG130 = '" & Level("DEG130","ca") & "'" & _
    ",DEG = '" & Level("DEG","ca") & "'" & _
	" WHERE PatientID = " & Request("ID") & _
	" AND ReferralID = " & Request("Referral")
	conn_max.Execute(sql)
	Response.Write "<tr><td colspan=4 align=right><font color=purple><b>Total&nbsp;</td><td><font color=purple><b>"
	If err Then
		Response.Write "?"
	Else
		Response.Write riskt
	End If
	Response.Write "</td></tr></table><p/>"
End If
Set rs = conn_max.Execute("SELECT PatientID FROM WaitListRiskCalc WHERE ReferralID = " & Request("Referral"))
If rs.EOF Then
	conn_max.Execute("INSERT INTO WaitListRiskCalc (PatientID,ReferralID,CHE,RCST,RTOIT,DCU,DODA,DCIU,DCD,DE,DG,DHC,DHD,DHI,DIC,DCHR,DR,DT)" & _
	" VALUES ("&Request("ID")&","&Request("Referral")&",'Missing','No','Missing','Never','Never','Never','Other','Not Latino','Male','No','No','No','No','No','White','Zero')")
End If
rs.Close
Set rs = Nothing
Set rs = Server.CreateObject("ADODB.Recordset")
rs.Open "SELECT w.*,f.FirstListed,p.PrimDx,p.PrimDxSpecify,Weight=isnull(ce.EventVal,p.KgWeight),p.MechSptDevice,Height=p.cmHeight,Race=rtrim(d.Race),age=cast(datediff(day,d.DOB,getdate())/365.25 as int)" & _
",PreviousTx=isnull(d.PreviousTx,''),NumHeartTx=isnull(d.NumHeartTx,0),PASys=Cast(isnull(c.PASys,0) as float),PADia=Cast(isnull(c.PADia,0) as float),c.PCWMean,EvalDate=isnull(v.EvalDate,'1/1/1900'),wlrDx=isnull(dx.wlrDx,'OTH')" & _
" FROM WaitListRiskCalc w" & _
" LEFT JOIN heartCE ce ON w.PatientID = ce.PatientID AND ce.Event = 'Weight'" & _
" LEFT JOIN max_adm.qHeartFirstListed f on w.ReferralID = f.ReferralID" & _
" LEFT JOIN HeartRcath c on w.ReferralID = c.ReferralID AND c.RCathDate = (SELECT MAX(c1.RCathDate) FROM HeartRcath c1 WHERE c.ReferralID = c1.ReferralID)" & _
" LEFT JOIN HeartNYHAQ v on w.ReferralID = v.ReferralID AND v.EvalDate = (SELECT MAX(v1.EvalDate) FROM HeartNYHAQ v1 WHERE v.ReferralID = v1.ReferralID)" & _
",PreTxHeartClinical p LEFT JOIN HeartDiagnosis dx on p.PrimDx = dx.Diagnosis" & _
",PatientDemographic d" & _
" WHERE w.PatientID = " & Request("ID") & _
" AND w.ReferralID = " & Request("Referral") & _
" AND w.ReferralID = p.ReferralID" & _
" AND p.PatientID = d.PatientID",conn_max,1,3
If job = "MD" Or job = "Nurse" Then Response.Write "<input type=submit name=btnSubmit value=Calculate>"%>
<table border=1 cellpadding=2 cellspacing=0 style="font:8pt Arial">
<tr bgcolor=lightyellow><td align=center><b>Predictor</td><td align=center><b>EMR Results</td><td align=center><b>Level/Coefficient</td></tr>
<tr valign=top><td>Candidate Diabetes Type<input type=hidden name=dCDT value='Candidate Diabetes Type'></td><td>
<%
Set rs1 = conn_mindu.Execute("SELECT distinct sv_dt=date_trunc('day',f.sv_dt),dx=trim(m.mcode_label)+' ('+trim(f.mcode)+')'" & _
" FROM sv_find f,mcode m" & _
" WHERE f.pat_no = '" & MRN & "'" & _
" AND f.mcode = m.mcode" & _
" AND f.mcode_origin = m.mcode_origin" & _
" AND lower(m.mcode_label) like '%diabetes%'" & _
" ORDER BY sv_dt desc,dx")
If Not rs1.EOF Then diab = UCase(rs1(1))
Do Until rs1.EOF
  Response.Write rs1(0) & ": " & rs1(1) & "<br>"
  rs1.MoveNext
Loop
rs1.Close
Set rs1 = Nothing
%>
</td><td>
<input type=radio name=CDT value='None|0' <%If Len(diab) = 0 Or rs("CDT") = "None" Then Response.Write "checked"%>>None (0)<br>
<input type=radio name=CDT value='Type I|0' <%If InStr(diab,"TYPE 1") > 0 Or rs("CDT") = "Type I" Then Response.Write "checked"%>>Type I (0)<br>
<input type=radio name=CDT value='Type II|0.055544109' <%If InStr(diab,"TYPE 2") > 0 Or rs("CDT") = "Type II" Then Response.Write "checked"%>>Type II (0.055544109)<br>
<input type=radio name=CDT value='Type Other/Unknown|0' <%If (Len(diab) > 0 And InStr(diab,"TYPE 1") = 0 And InStr(diab,"TYPE 2") = 0) Or rs("CDT") = "Type Other/Unknown" Then Response.Write "checked"%>>Type Other/Unknown (0)<br>
</td></tr>
<tr valign=top><td>Candidate Highest Education<input type=hidden name=dCHE value='Candidate Highest Education'></td>
<td>&nbsp;</td><td>
<input type=radio name=CHE value='Grade School/None|0.23327324' <%If rs("CHE") = "Grade School/None" Then Response.Write "checked"%>>Grade School/None (0.23327324)<br>
<input type=radio name=CHE value='High School|0' <%If rs("CHE") = "High School" Then Response.Write "checked"%>>High School (0)<br>
<input type=radio name=CHE value='Post High School Degree|0' <%If rs("CHE") = "Post High School Degree" Then Response.Write "checked"%>>Post High School Degree (0)<br>
<input type=radio name=CHE value='Technical|0' <%If rs("CHE") = "Technical" Then Response.Write "checked"%>>Technical (0)<br>
<input type=radio name=CHE value='Missing|0' <%If rs("CHE") = "Missing" Then Response.Write "checked"%>>Missing (0)<br>
</td></tr>
<tr valign=top><td>Candidate Race<input type=hidden name=dCR value='Candidate Race'></td>
<td><%=rs("Race")%></td><td>
<input type=radio name=CR value='Asian|0' <%If InStr(rs("Race"),"Asian") > 0 Or rs("CR") = "Asian" Then Response.Write "checked"%>>Asian (0)<br>
<input type=radio name=CR value='Black|0' <%If InStr(rs("Race"),"Black") > 0 Or rs("CR") = "Black" Then Response.Write "checked"%>>Black (0)<br>
<input type=radio name=CR value='Multiracial|0' <%If InStr(rs("Race"),"Multi") > 0 Or rs("CR") = "Multiracial" Then Response.Write "checked"%>>Multiracial (0)<br>
<input type=radio name=CR value='Native American|0' <%If InStr(rs("Race"),"American Indian") > 0 Or rs("CR") = "Native American" Then Response.Write "checked"%>>Native American (0)<br>
<input type=radio name=CR value='Pacific Islander|-0.028914877' <%If InStr(rs("Race"),"Pacific Islander") > 0 Or rs("CR") = "Pacific Islander" Then Response.Write "checked"%>>Pacific Islander (-0.028914877)<br>
<input type=radio name=CR value='White|0.089621612' <%If InStr(rs("Race"),"White") > 0 Or rs("CR") = "White" Then Response.Write "checked"%>>White (0.089621612)<br>
<input type=radio name=CR value='Missing|-0.028914877' <%If Len(rs("Race")) = 0 Or rs("CR") = "Missing" Then Response.Write "checked"%>>Missing (-0.028914877)<br>
</td></tr>
<tr valign=top><td>Recipient Primary Diagnosis<input type=hidden name=dRPD value='Recipient Primary Diagnosis'></td>
<td><%=rs("PrimDx")%> <%=rs("PrimDxSpecify")%></td><td>
<input type=radio name=RPD value='Cardiomyopathy|-0.064812654' <%If rs("wlrDx") = "CMY" Or rs("RPD") = "Cardiomyopathy" Then Response.Write "checked"%>>Cardiomyopathy (-0.064812654)<br>
<input type=radio name=RPD value='Congenital Heart Disease|0.506393348' <%If rs("wlrDx") = "CHD" Or rs("RPD") = "Congenital Heart Disease" Then Response.Write "checked"%>>Congenital Heart Disease (0.506393348)<br>
<input type=radio name=RPD value='Coronary Artery Disease|0' <%If rs("wlrDx") = "CAD" Or rs("RPD") = "Coronary Artery Disease" Then Response.Write "checked"%>>Coronary Artery Disease (0)<br>
<input type=radio name=RPD value='Other|0' <%If rs("wlrDx") = "OTH" Or rs("RPD") = "Other" Then Response.Write "checked"%>>Other (0)<br>
<input type=radio name=RPD value='Valvular Heart Disease|0' <%If rs("wlrDx") = "VHD" Or rs("RPD") = "Valvular Heart Disease" Then Response.Write "checked"%>>Valvular Heart Disease (0)<br>
<input type=radio name=RPD value='Missing|-0.064812654' <%If rs("RPD") = "Missing" Then Response.Write "checked"%>>Missing (-0.064812654)<br>
</td></tr>
<tr valign=top><td>Recipient Age</td>
<td><%=rs("age")%></td><td>
<input type=checkbox name=RAL value='Recipient Age|<%=rs("age")%>|Linear|0.001870753|0' <%If Len(rs("age")) > 0 Or rs("RA") = "Linear" Then Response.Write "checked"%>>Linear (0.001870753)<br>
<input type=checkbox name=RA70 value='Recipient Age|<%=rs("age")%>|Apply to < 70 (Left LS)|-0.000125099|70' <%If rs("age") < 70 Or rs("RA70") = "Apply to < 70 (Left LS)" Then Response.Write "checked"%>>Apply to < 70 (Left LS) (-0.000125099)<br>
<input type=checkbox name=RA35 value='Recipient Age|<%=rs("age")%>|Apply to > 35 (Right LS)|0.00126694|-35' <%If rs("age") > 35 Or rs("RA35") = "Apply to > 35 (Right LS)" Then Response.Write "checked"%>>Apply to > 35 (Right LS) (0.00126694)<br>
<input type=checkbox name=RA60 value='Recipient Age|<%=rs("age")%>|Apply to > 60 (Right LS)|0.034496634|-60' <%If rs("age") > 60 Or rs("RA60") = "Apply to > 60 (Right LS)" Then Response.Write "checked"%>>Apply to > 60 (Right LS) (0.034496634)<br>
<input type=checkbox name=RA value='Recipient Age|1|Missing|0.030098206|0' <%If Len(rs("age")) = 0 Or rs("RA") = "Missing" Then Response.Write "checked"%>>Missing (0.030098206)<br>
</td></tr>
<tr valign=top><td>Recipient BMI</td><td>
<%
If Len(rs("Weight")) > 0 And Len(rs("Height")) > 0 Then
	bmi = Round(CDbl(rs("Weight")/rs("Height")/rs("Height")*10000),2)
	Response.Write bmi
End If
%>
</td><td>
<input type=checkbox name=RB20 value='Recipient BMI|<%=bmi%>|Apply to > 20 (Right LS)|0.017364468|-20' <%If bmi > 20 Or rs("RB20") = "Apply to > 20 (Right LS)" Then Response.Write "checked"%>>Apply to > 20 (Right LS) (0.017364468)<br>
<input type=checkbox name=RB22 value='Recipient BMI|<%=bmi%>|Apply to > 22 (Right LS)|0.000119588|-22' <%If bmi > 22 Or rs("RB22") = "Apply to > 22 (Right LS)" Then Response.Write "checked"%>>Apply to > 22 (Right LS) (0.000119588)<br>
<input type=checkbox name=RB30 value='Recipient BMI|<%=bmi%>|Apply to > 30 (Right LS)|0.052710284|-30' <%If bmi > 30 Or rs("RB30") = "Apply to > 30 (Right LS)" Then Response.Write "checked"%>>Apply to > 30 (Right LS) (0.052710284)<br>
<input type=checkbox name=RB32 value='Recipient BMI|<%=bmi%>|Apply to > 32 (Right LS)|0.005030299|-32' <%If bmi > 32 Or rs("RB32") = "Apply to > 32 (Right LS)" Then Response.Write "checked"%>>Apply to > 32 (Right LS) (0.005030299)<br>
<input type=checkbox name=RB value='Recipient BMI|1|Missing|0|0' <%If rs("RB") = "Missing" Then Response.Write "checked"%>>Missing (0)<br>
</td></tr>
<!--tr valign=top><td>Recipient Cardiac Output (L/min)</td>
<td>&nbsp;</td><td>
<input type=checkbox name=RCO25 value='Recipient Cardiac Output (L/min)|1|Apply to < 2.5 (Left LS)|-0.00728266' <%If rs("RCO25") = "Apply to < 2.5 (Left LS)" Then Response.Write "checked"%>>Apply to < 2.5 (Left LS) (-0.00728266)<br>
<input type=checkbox name=RCO4 value='Recipient Cardiac Output (L/min)|1|Apply to > 4 (Right LS)|-0.046195426' <%If rs("RCO4") = "Apply to > 4 (Right LS)" Then Response.Write "checked"%>>Apply to > 4 (Right LS) (-0.046195426)<br>
<input type=checkbox name=RCO45 value='Recipient Cardiac Output (L/min)|1|Apply to > 4.5 (Right LS)|-0.002914853' <%If rs("RCO45") = "Apply to > 4.5 (Right LS)" Then Response.Write "checked"%>>Apply to > 4.5 (Right LS) (-0.002914853)<br>
<input type=checkbox name=RCO value='Recipient Cardiac Output (L/min)|1|Missing|-0.219538829' <%If rs("RCO") = "Missing" Then Response.Write "checked"%>>Missing (-0.219538829)<br>
</td></tr-->
<tr valign=top><td>Recipient Cardiac Surgery Type Multiple<input type=hidden name=dRCST value='Recipient Cardiac Surgery Type Multiple'></td>
<td>&nbsp;</td><td>
<input type=radio name=RCST value='No|0' <%If rs("RCST") = "No" Then Response.Write "checked"%>>No (0)<br>
<input type=radio name=RCST value='Yes|0.208399317' <%If rs("RCST") = "Yes" Then Response.Write "checked"%>>Yes (0.208399317)<br>
</td></tr>
<tr valign=top><td>Recipient Most Recent Serum Creatinine</td><td>
<%
cre = getLab(MRN,Request("ID"),"CRE",7)
Response.Write cre
%>
</td><td>
<input type=checkbox name=RMRSC7 value='Recipient Most Recent Serum Creatinine|<%=cre%>|Apply to < 0.7 (Left LS)|0.010899322|0.7' <%If cre < 0.7 Or rs("RMRSC7") = "Apply to < 0.7 (Left LS)" Then Response.Write "checked"%>>Apply to < 0.7 (Left LS) (0.010899322)<br>
<input type=checkbox name=RMRSC9 value='Recipient Most Recent Serum Creatinine|<%=cre%>|Apply to > 0.9 (Right LS)|0.026738316|-0.9' <%If cre > 0.9 Or rs("RMRSC9") = "Apply to > 0.9 (Right LS)" Then Response.Write "checked"%>>Apply to > 0.9 (Right LS) (0.026738316)<br>
<input type=checkbox name=RMRSC1 value='Recipient Most Recent Serum Creatinine|<%=cre%>|Apply to > 1 (Right LS)|0.256664283|-1' <%If cre > 1 Or rs("RMRSC1") = "Apply to > 1 (Right LS)" Then Response.Write "checked"%>>Apply to > 1 (Right LS) (0.256664283)<br>
<input type=checkbox name=RMRSC17 value='Recipient Most Recent Serum Creatinine|<%=cre%>|Apply to > 1.7 (Right LS)|0.328560334|-1.7' <%If cre > 1.7 Or rs("RMRSC17") = "Apply to > 1.7 (Right LS)" Then Response.Write "checked"%>>Apply to > 1.7 (Right LS) (0.328560334)<br>
<input type=checkbox name=RMRSC value='Recipient Most Recent Serum Creatinine|1|Missing|0|0' <%If Len(cre) = 0 Or rs("RMRSC") = "Missing" Then Response.Write "checked"%>>Missing (0)<br>
</td></tr>
<tr valign=top><td>Recipient Dialysis since Listing<input type=hidden name=dRDSL value='Recipient Dialysis since Listing'></td><td>
<%
Set rs1 = conn_mindu.Execute("SELECT begin_dt" & _
" FROM sv_proc" & _
" WHERE pat_no = '" + MRN + "'" & _
" AND mcode in ('90935','90937','90945','90947')" & _
" AND begin_dt >= '" & rs("FirstListed") & "'" & _
" ORDER BY begin_dt desc")
If Not rs1.EOF Then dial = rs1(0)
rs1.Close
Set rs1 = Nothing
Response.Write dial
%>
</td><td>
<input type=radio name=RDSL value='No|0' <%If Len(dial) = 0 Or rs("RDSL") = "No" Then Response.Write "checked"%>>No (0)<br>
<input type=radio name=RDSL value='Yes|0.235730023' <%If Len(dial) > 0 Or rs("RDSL") = "Yes" Then Response.Write "checked"%>>Yes (0.235730023)<br>
</td></tr>
<tr valign=top><td>Recipient Total Organ Ischemia Time</td>
<td>197</td><td>
<input type=checkbox name=RTOITL value='Recipient Total Organ Ischemia Time|197|Linear|0.0000255|0' checked>Linear (0.0000255)<br>
</td></tr>
<tr valign=top><td>Recipient LVAD<input type=hidden name=dRL value='Recipient LVAD'></td><td>
<%
If Len(rs("MechSptDevice")) > 0 Then
	If InStr(rs("MechSptDevice"),"TAH") > 0 Then
		tah = rs("MechSptDevice")
	Else
		lvad = rs("MechSptDevice")
		Response.Write lvad
	End If
End If
%>
</td><td>
<input type=radio name=RL value='No|0' <%If Len(lvad) = 0 Or rs("RL") = "No" Then Response.Write "checked"%>>No (0)<br>
<input type=radio name=RL value='Yes|0.156224002' <%If Len(lvad) > 0 Or rs("RL") = "Yes" Then Response.Write "checked"%>>Yes (0.156224002)<br>
</td></tr>
<tr valign=top><td>Recipient Pulmonary Wedge Pressure (mean)</td>
<td><%=rs("PCWMean")%></td><td>
<input type=checkbox name=RPWP34 value='Recipient Pulmonary Wedge Pressure (mean)|<%=rs("PCWMean")%>|Apply to < 34 (Left LS)|0.0000148|34' <%If rs("PCWMean") < 34 Or rs("RPWP34") = "Apply to < 34 (Left LS)" Then Response.Write "checked"%>>Apply to < 34 (Left LS) (0.0000148)<br>
<input type=checkbox name=RPWP8 value='Recipient Pulmonary Wedge Pressure (mean)|<%=rs("PCWMean")%>|Apply to > 8 (Right LS)|-0.002351414|-8' <%If rs("PCWMean") > 8 Or rs("RPWP8") = "Apply to > 8 (Right LS)" Then Response.Write "checked"%>>Apply to > 8 (Right LS) (-0.002351414)<br>
<input type=checkbox name=RPWP12 value='Recipient Pulmonary Wedge Pressure (mean)|<%=rs("PCWMean")%>|Apply to > 12 (Right LS)|-0.000228266|-12' <%If rs("PCWMean") > 12 Or rs("RPWP12") = "Apply to > 12 (Right LS)" Then Response.Write "checked"%>>Apply to > 12 (Right LS) (-0.000228266)<br>
<input type=checkbox name=RPWP14 value='Recipient Pulmonary Wedge Pressure (mean)|<%=rs("PCWMean")%>|Apply to > 14 (Right LS)|-0.001022813|-14' <%If rs("PCWMean") > 14 Or rs("RPWP14") = "Apply to > 14 (Right LS)" Then Response.Write "checked"%>>Apply to > 14 (Right LS) (-0.001022813)<br>
<input type=checkbox name=RPWP16 value='Recipient Pulmonary Wedge Pressure (mean)|<%=rs("PCWMean")%>|Apply to > 16 (Right LS)|-0.000103019|-16' <%If rs("PCWMean") > 16 Or rs("RPWP16") = "Apply to > 16 (Right LS)" Then Response.Write "checked"%>>Apply to > 16 (Right LS) (-0.000103019)<br>
<input type=checkbox name=RPWP18 value='Recipient Pulmonary Wedge Pressure (mean)|<%=rs("PCWMean")%>|Apply to > 18 (Right LS)|-0.000282053|-18' <%If rs("PCWMean") > 18 Or rs("RPWP18") = "Apply to > 18 (Right LS)" Then Response.Write "checked"%>>Apply to > 18 (Right LS) (-0.000282053)<br>
<input type=checkbox name=RPWP20 value='Recipient Pulmonary Wedge Pressure (mean)|<%=rs("PCWMean")%>|Apply to > 20 (Right LS)|-0.0000403|-20' <%If rs("PCWMean") > 20 Or rs("RPWP20") = "Apply to > 20 (Right LS)" Then Response.Write "checked"%>>Apply to > 20 (Right LS) (-0.0000403)<br>
<input type=checkbox name=RPWP value='Recipient Pulmonary Wedge Pressure (mean)|1|Missing|-0.117713082|0' <%If Len(rs("PCWMean")) = 0 Or rs("RPWP") = "Missing" Then Response.Write "checked"%>>Missing (-0.117713082)<br>
</td></tr>
<tr valign=top><td>Recipient Previous Transplant<input type=hidden name=dRPT value='Recipient Previous Transplant'></td>
<td>&nbsp;</td><td>
<input type=radio name=RPT value='No|0' <%If (rs("PreviousTx") <> "Yes" And rs("NumHeartTx") = 0) Or rs("RPT") = "No" Then Response.Write "checked"%>>No (0)<br>
<input type=radio name=RPT value='Yes|0.515527707' <%If rs("PreviousTx") = "Yes" Or rs("NumHeartTx") > 0 Or rs("RPT") = "Yes" Then Response.Write "checked"%>>Yes (0.515527707)<br>
</td></tr>
<tr valign=top><td>Recipient Pulmonary Artery (Diastolic)</td>
<td><%=Replace(rs("PADia"),0,"")%></td><td>
<input type=checkbox name=RPAD12 value='Recipient Pulmonary Artery (Diastolic)|<%=rs("PADia")%>|Apply to < 12 (Left LS)|-0.000213494|12' <%If (rs("PADia") > 0 And rs("PADia") < 12) Or rs("RPAD12") = "Apply to < 12 (Left LS)" Then Response.Write "checked"%>>Apply to < 12 (Left LS) (-0.000213494)<br>
<input type=checkbox name=RPAD value='Recipient Pulmonary Artery (Diastolic)|1|Missing|-0.001735706|0' <%If rs("PADia") = 0 Or rs("RPAD") = "Missing" Then Response.Write "checked"%>>Missing (-0.001735706)<br>
</td></tr>
<tr valign=top><td>Recipient Pulmonary Artery (Systolic)</td>
<td><%=Replace(rs("PASys"),0,"")%></td><td>
<input type=checkbox name=RPAS25 value='Recipient Pulmonary Artery (Systolic)|<%=rs("PASys")%>|Apply to < 25 (Left LS)|0.027613647|25' <%If (rs("PASys") > 0 And rs("PASys") < 25) Or rs("RPAS25") = "Apply to < 25 (Left LS)" Then Response.Write "checked"%>>Apply to < 25 (Left LS) (0.027613647)<br>
<input type=checkbox name=RPAS value='Recipient Pulmonary Artery (Systolic)|1|Missing|0|0' <%If rs("PASys") = 0 Or rs("RPAS") = "Missing" Then Response.Write "checked"%>>Missing (0)<br>
</td></tr>
<tr valign=top><td>Recipient TAH<input type=hidden name=dRT value='Recipient TAH'></td>
<td><%=tah%></td><td>
<input type=radio name=RT value='No|0' <%If Len(tah) = 0 Or rs("RT") = "No" Then Response.Write "checked"%>>No (0)<br>
<input type=radio name=RT value='Yes|0.895250007' <%If Len(tah) > 0 Or rs("RT") = "Yes" Then Response.Write "checked"%>>Yes (0.895250007)<br>
</td></tr>
<tr valign=top><td>Recipient Most Recent Total Bilirubin</td><td>
<%
bil = getLab(MRN,Request("ID"),"BIL",22)
Response.Write bil
%>
</td><td>
<input type=checkbox name=RMRTBL value='Recipient Most Recent Total Bilirubin|<%=bil%>|Linear|0.189801064|0' <%If Len(bil) > 0 Or rs("RMRTBL") = "Linear" Then Response.Write "checked"%>>Linear (0.189801064)<br>
<input type=checkbox name=RMRTB6 value='Recipient Most Recent Total Bilirubin|<%=bil%>|Apply to < 0.6 (Left LS)|-0.3054455|0.6' <%If bil < 0.6 Or rs("RMRTB6") = "Apply to < 0.6 (Left LS)" Then Response.Write "checked"%>>Apply to < 0.6 (Left LS) (-0.3054455)<br>
<input type=checkbox name=RMRTB14 value='Recipient Most Recent Total Bilirubin|<%=bil%>|Apply to < 1.4 (Left LS)|-0.074791101|1.4' <%If bil < 1.4 Or rs("RMRTB14") = "Apply to < 1.4 (Left LS)" Then Response.Write "checked"%>>Apply to < 1.4 (Left LS) (-0.074791101)<br>
<input type=checkbox name=RMRTB24 value='Recipient Most Recent Total Bilirubin|<%=bil%>|Apply to > 2.4 (Right LS)|0.373622739|-2.4' <%If bil > 2.4 Or rs("RMRTB24") = "Apply to > 2.4 (Right LS)" Then Response.Write "checked"%>>Apply to > 2.4 (Right LS) (0.373622739)<br>
<input type=checkbox name=RMRTB value='Recipient Most Recent Total Bilirubin|1|Missing|-0.173967309|0' <%If Len(bil) = 0 Or rs("RMRTB") = "Missing" Then Response.Write "checked"%>>Missing (-0.173967309)<br>
</td></tr>
<tr valign=top><td>Recipient Transfusions since Listing<input type=hidden name=dRTSL value='Recipient Transfusions since Listing'></td><td>
<%
tran = "False"
Set rs1 = conn_mindu.Execute("SELECT distinct begin_dt=date_trunc('day',p.begin_dt),label=trim(m.mcode_label)+' ('+trim(p.mcode)+')'" & _
" FROM sv_proc p,mcode m" & _
" WHERE p.pat_no = '" + MRN + "'" & _
" AND p.begin_dt >= '" & rs("FirstListed") & "'" & _
" AND p.mcode = m.mcode" & _
" AND p.mcode_origin = m.mcode_origin" & _
" AND lower(m.mcode_label) like '%transfusion%'" & _
" ORDER BY begin_dt desc,label")
Do Until rs1.EOF
  Response.Write rs1(0) & ": " & rs1(1) & "<br>"
  tran = "True"
  rs1.MoveNext
Loop
rs1.Close
Set rs1 = Nothing
%>
</td><td>
<input type=radio name=RTSL value='No|0' <%If Not tran Or rs("RTSL") = "No" Then Response.Write "checked"%>>No (0)<br>
<input type=radio name=RTSL value='Yes|0.019770716' <%If tran Or rs("RTSL") = "Yes" Then Response.Write "checked"%>>Yes (0.019770716)<br>
</td></tr>
<tr valign=top><td>Recipient Ventilator<input type=hidden name=dRV value='Recipient Ventilator'></td>
<td><%=Replace(rs("EvalDate"),"1/1/1900","")%></td><td>
<input type=radio name=RV value='No|0' <%If rs("EvalDate") = "1/1/1900" Or rs("RV") = "No" Then Response.Write "checked"%>>No (0)<br>
<input type=radio name=RV value='Yes|0.497256212' <%If rs("EvalDate") > "1/1/1900" Or rs("RV") = "Yes" Then Response.Write "checked"%>>Yes (0.497256212)<br>
</td></tr>
<tr bgcolor=lightyellow><td align=center colspan=3>Median Donor</td></tr>
<tr valign=top><td>Donor Cocaine Use<input type=hidden name=dDCU value='Donor Cocaine Use'></td>
<td>&nbsp;</td><td>
<input type=radio name=DCU value='Current|0' <%If rs("DCU") = "Current" Then Response.Write "checked"%>>Current (0)<br>
<input type=radio name=DCU value='Former|-0.040249401' <%If rs("DCU") = "Former" Then Response.Write "checked"%>>Former (-0.040249401)<br>
<input type=radio name=DCU value='Never|0' <%If rs("DCU") = "Never" Then Response.Write "checked"%>>Never (0)<br>
<input type=radio name=DCU value='Missing|-0.040249401' <%If rs("DCU") = "Missing" Then Response.Write "checked"%>>Missing (-0.040249401)<br>
</td></tr>
<tr valign=top><td>Donor Other Drug Abuse<input type=hidden name=dDODA value='Donor Other Drug Abuse'></td>
<td>&nbsp;</td><td>
<input type=radio name=DODA value='Current|0' <%If rs("DODA") = "Current" Then Response.Write "checked"%>>Current (0)<br>
<input type=radio name=DODA value='Former|0' <%If rs("DODA") = "Former" Then Response.Write "checked"%>>Former (0)<br>
<input type=radio name=DODA value='Never|0.050864511' <%If rs("DODA") = "Never" Then Response.Write "checked"%>>Never (0.050864511)<br>
<input type=radio name=DODA value='Missing|0' <%If rs("DODA") = "Missing" Then Response.Write "checked"%>>Missing (0)<br>
</td></tr>
<tr valign=top><td>Donor Cigarette Use (over 20 Pack-years)<input type=hidden name=dDCIU value='Donor Cigarette Use (over 20 Pack-years)'></td>
<td>&nbsp;</td><td>
<input type=radio name=DCIU value='Current|0' <%If rs("DCIU") = "Current" Then Response.Write "checked"%>>Current (0)<br>
<input type=radio name=DCIU value='Former|-0.089196362' <%If rs("DCIU") = "Former" Then Response.Write "checked"%>>Former (-0.089196362)<br>
<input type=radio name=DCIU value='Never|0' <%If rs("DCIU") = "Never" Then Response.Write "checked"%>>Never (0)<br>
<input type=radio name=DCIU value='Missing|-0.089196362' <%If rs("DCIU") = "Missing" Then Response.Write "checked"%>>Missing (-0.089196362)<br>
</td></tr>
<tr valign=top><td>Donor Age</td>
<td>&nbsp;</td><td>
<input type=checkbox name=DA50 value='Donor Age|Apply to > 50 (Right LS)|0.032707272|-50' <%If rs("DA50") = "Apply to > 50 (Right LS)" Then Response.Write "checked"%>>Apply to > 50 (Right LS) (0.032707272)<br>
<input type=checkbox name=DA value='Donor Age|Missing|0|0' <%If rs("DA") = "Missing" Then Response.Write "checked"%>>Missing (0)<br>
</td></tr>
<tr valign=top><td>Donor BMI</td>
<td>&nbsp;</td><td>
<input type=checkbox name=DB38 value='Donor BMI|Apply to > 38 (Right LS)|-0.003153756|-38' <%If rs("DB38") = "Apply to > 38 (Right LS)" Then Response.Write "checked"%>>Apply to > 38 (Right LS) (-0.003153756)<br>
<input type=checkbox name=DB40 value='Donor BMI|Apply to > 40 (Right LS)|-0.020824152|-40' <%If rs("DB40") = "Apply to > 40 (Right LS)" Then Response.Write "checked"%>>Apply to > 40 (Right LS) (-0.020824152)<br>
<input type=checkbox name=DB value='Donor BMI|Missing|-0.182457207|0' <%If rs("DB") = "Missing" Then Response.Write "checked"%>>Missing (-0.182457207)<br>
</td></tr>
<tr valign=top><td>Donor BUN</td>
<td>&nbsp;</td><td>
<input type=checkbox name=DBN25 value='Donor BUN|Apply to < 25 (Left LS)|0.001305538|25' <%If rs("DBN25") = "Apply to < 25 (Left LS)" Then Response.Write "checked"%>>Apply to < 25 (Left LS) (0.001305538)<br>
<input type=checkbox name=DBN value='Donor BUN|Missing|0|0' <%If rs("DBN") = "Missing" Then Response.Write "checked"%>>Missing (0)<br>
</td></tr>
<tr valign=top><td>Donor Cause of Death<input type=hidden name=dDCD value='Donor Cause of Death'></td>
<td>&nbsp;</td><td>
<input type=radio name=DCD value='Anoxia|-0.045690862' <%If rs("DCD") = "Anoxia" Then Response.Write "checked"%>>Anoxia (-0.045690862)<br>
<input type=radio name=DCD value='Cerebrovascular/Stroke|0' <%If rs("DCD") = "Cerebrovascular/Stroke" Then Response.Write "checked"%>>Cerebrovascular/Stroke (0)<br>
<input type=radio name=DCD value='Head Trauma|0' <%If rs("DCD") = "Head Trauma" Then Response.Write "checked"%>>Head Trauma (0)<br>
<input type=radio name=DCD value='Other|0' <%If rs("DCD") = "Other" Then Response.Write "checked"%>>Other (0)<br>
<input type=radio name=DCD value='Missing|-0.045690862' <%If rs("DCD") = "Missing" Then Response.Write "checked"%>>Missing (-0.045690862)<br>
</td></tr>
<tr valign=top><td>Donor Ethnicity<input type=hidden name=dDE value='Donor Ethnicity'></td>
<td>&nbsp;</td><td>
<input type=radio name=DE value='Latino|0.0208622' <%If rs("DE") = "Latino" Then Response.Write "checked"%>>Latino (0.0208622)<br>
<input type=radio name=DE value='Not Latino|0' <%If rs("DE") = "Not Latino" Then Response.Write "checked"%>>Not Latino (0)<br>
<input type=radio name=DE value='Missing|0' <%If rs("DE") = "Missing" Then Response.Write "checked"%>>Missing (0)<br>
</td></tr>
<tr valign=top><td>Donor Gender<input type=hidden name=dDG value='Donor Gender'></td>
<td>&nbsp;</td><td>
<input type=radio name=DG value='Female|0.141425612' <%If rs("DG") = "Female" Then Response.Write "checked"%>>Female (0.141425612)<br>
<input type=radio name=DG value='Male|0' <%If rs("DG") = "Male" Then Response.Write "checked"%>>Male (0)<br>
<input type=radio name=DG value='Missing|0' <%If rs("DG") = "Missing" Then Response.Write "checked"%>>Missing (0)<br>
</td></tr>
<tr valign=top><td>Donor Hematocrit</td>
<td>&nbsp;</td><td>
<input type=checkbox name=DH26 value='Donor Hematocrit|Apply to < 26 (Left LS)|-0.018238016|26' <%If rs("DH26") = "Apply to < 26 (Left LS)" Then Response.Write "checked"%>>Apply to < 26 (Left LS) (-0.018238016)<br>
<input type=checkbox name=DH28 value='Donor Hematocrit|Apply to < 28 (Left LS)|-0.007533788|28' <%If rs("DH28") = "Apply to < 28 (Left LS)" Then Response.Write "checked"%>>Apply to < 28 (Left LS) (-0.007533788)<br>
<input type=checkbox name=DH value='Donor Hematocrit|Missing|-0.1954702|0' <%If rs("DH") = "Missing" Then Response.Write "checked"%>>Missing (-0.1954702)<br>
</td></tr>
<tr valign=top><td>Donor History of Cancer<input type=hidden name=dDHC value='Donor History of Cancer'></td>
<td>&nbsp;</td><td>
<input type=radio name=DHC value='No|0' <%If rs("DHC") = "No" Then Response.Write "checked"%>>No (0)<br>
<input type=radio name=DHC value='Yes|0.418819419' <%If rs("DHC") = "Yes" Then Response.Write "checked"%>>Yes (0.418819419)<br>
<input type=radio name=DHC value='Missing|0' <%If rs("DHC") = "Missing" Then Response.Write "checked"%>>Missing (0)<br>
</td></tr>
<tr valign=top><td>Donor History of Diabetes<input type=hidden name=dDHD value='Donor History of Diabetes'></td>
<td>&nbsp;</td><td>
<input type=radio name=DHD value='No|0' <%If rs("DHD") = "No" Then Response.Write "checked"%>>No (0)<br>
<input type=radio name=DHD value='Yes|-0.004482445' <%If rs("DHD") = "Yes" Then Response.Write "checked"%>>Yes (-0.004482445)<br>
<input type=radio name=DHD value='Missing|-0.004482445' <%If rs("DHD") = "Missing" Then Response.Write "checked"%>>Missing (-0.004482445)<br>
</td></tr>
<tr valign=top><td>Donor History of Insulin<input type=hidden name=dDHI value='Donor History of Insulin'></td>
<td>&nbsp;</td><td>
<input type=radio name=DHI value='No|0' <%If rs("DHI") = "No" Then Response.Write "checked"%>>No (0)<br>
<input type=radio name=DHI value='Yes|-0.063313195' <%If rs("DHI") = "Yes" Then Response.Write "checked"%>>Yes (-0.063313195)<br>
<input type=radio name=DHI value='Missing|-0.063313195' <%If rs("DHI") = "Missing" Then Response.Write "checked"%>>Missing (-0.063313195)<br>
</td></tr>
<tr valign=top><td>Donor INR</td>
<td>&nbsp;</td><td>
<input type=checkbox name=DI125 value='Donor INR|Apply to < 1.25 (Left LS)|-0.030623935|1.25' <%If rs("DI125") = "Apply to < 1.25 (Left LS)" Then Response.Write "checked"%>>Apply to < 1.25 (Left LS) (-0.030623935)<br>
<input type=checkbox name=DI17 value='Donor INR|Apply to > 1.7 (Right LS)|0.233569695|-1.7' <%If rs("DI17") = "Apply to > 1.7 (Right LS)" Then Response.Write "checked"%>>Apply to > 1.7 (Right LS) (0.233569695)<br>
<input type=checkbox name=DI value='Donor INR|Missing|-0.010718377|0' <%If rs("DI") = "Missing" Then Response.Write "checked"%>>Missing (-0.010718377)<br>
</td></tr>
<tr valign=top><td>Donor Intracranial Cancer<input type=hidden name=dDIC value='Donor Intracranial Cancer'></td>
<td>&nbsp;</td><td>
<input type=radio name=DIC value='No|0' <%If rs("DIC") = "No" Then Response.Write "checked"%>>No (0)<br>
<input type=radio name=DIC value='Yes|-0.110373582' <%If rs("DIC") = "Yes" Then Response.Write "checked"%>>Yes (-0.110373582)<br>
<input type=radio name=DIC value='Missing|-0.110373582' <%If rs("DIC") = "Missing" Then Response.Write "checked"%>>Missing (-0.110373582)<br>
</td></tr>
<tr valign=top><td>Donor CDC High Risk<input type=hidden name=dDCHR value='Donor CDC High Risk'></td>
<td>&nbsp;</td><td>
<input type=radio name=DCHR value='No|0' <%If rs("DCHR") = "No" Then Response.Write "checked"%>>No (0)<br>
<input type=radio name=DCHR value='Yes|-0.086154893' <%If rs("DCHR") = "Yes" Then Response.Write "checked"%>>Yes (-0.086154893)<br>
<input type=radio name=DCHR value='Missing|-0.086154893' <%If rs("DCHR") = "Missing" Then Response.Write "checked"%>>Missing (-0.086154893)<br>
</td></tr>
<tr valign=top><td>Donor Race<input type=hidden name=dDR value='Donor Race'></td>
<td>&nbsp;</td><td>
<input type=radio name=DR value='Asian|0' <%If rs("DR") = "Asian" Then Response.Write "checked"%>>Asian (0)<br>
<input type=radio name=DR value='Black|0' <%If rs("DR") = "Black" Then Response.Write "checked"%>>Black (0)<br>
<input type=radio name=DR value='Multiracial|0.377114498' <%If rs("DR") = "Multiracial" Then Response.Write "checked"%>>Multiracial (0.377114498)<br>
<input type=radio name=DR value='Native American|0' <%If rs("DR") = "Native American" Then Response.Write "checked"%>>Native American (0)<br>
<input type=radio name=DR value='Pacific Islander|0' <%If rs("DR") = "Pacific Islander" Then Response.Write "checked"%>>Pacific Islander (0)<br>
<input type=radio name=DR value='White|0' <%If rs("DR") = "White" Then Response.Write "checked"%>>White (0)<br>
<input type=radio name=DR value='Missing|0' <%If rs("DR") = "Missing" Then Response.Write "checked"%>>Missing (0)<br>
</td></tr>
<tr valign=top><td>Donor to Recipient Height Ratio</td>
<td>&nbsp;</td><td>
<input type=checkbox name=DRHR108 value='Donor to Recipient Height Ratio|Apply to > 1.08 (Right LS)|6.266522575' <%If rs("DRHR108") = "Apply to > 1.08 (Right LS)" Then Response.Write "checked"%>>Apply to > 1.08 (Right LS) (6.266522575)<br>
<input type=checkbox name=DRHR value='Donor to Recipient Height Ratio|Missing|0' <%If rs("DRHR") = "Missing" Then Response.Write "checked"%>>Missing (0)<br>
</td></tr>
<tr valign=top><td>Donor to Recipient Weight Ratio</td>
<td>&nbsp;</td><td>
<input type=checkbox name=DRWR7 value='Donor to Recipient Weight Ratio|Apply to < 0.7 (Left LS)|0.562052385' <%If rs("DRWR7") = "Apply to < 0.7 (Left LS)" Then Response.Write "checked"%>>Apply to < 0.7 (Left LS) (0.562052385)<br>
<input type=checkbox name=DRWR value='Donor to Recipient Weight Ratio|Missing|0' <%If rs("DRWR") = "Missing" Then Response.Write "checked"%>>Missing (0)<br>
</td></tr>
<tr valign=top><td>Donor transfusions during current hospitalization<input type=hidden name=dDT value='Donor transfusions during current hospitalization'></td>
<td>&nbsp;</td><td>
<input type=radio name=DT value='Greater Than Ten|0' <%If rs("DT") = "Greater Than Ten" Then Response.Write "checked"%>>Greater Than Ten (0)<br>
<input type=radio name=DT value='One to Five|0' <%If rs("DT") = "One to Five" Then Response.Write "checked"%>>One to Five (0)<br>
<input type=radio name=DT value='Six to Ten|-0.097882659' <%If rs("DT") = "Six to Ten" Then Response.Write "checked"%>>Six to Ten (-0.097882659)<br>
<input type=radio name=DT value='Zero|0' <%If rs("DT") = "Zero" Then Response.Write "checked"%>>Zero (0)<br>
<input type=radio name=DT value='Missing|-0.097882659' <%If rs("DT") = "Missing" Then Response.Write "checked"%>>Missing (-0.097882659)<br>
</td></tr>
<tr valign=top><td>Donor eGFR</td>
<td>&nbsp;</td><td>
<input type=checkbox name=DEG110 value='Donor eGFR|Apply to < 110 (Left LS)|-0.0000742|110' <%If rs("DEG110") = "Apply to < 110 (Left LS)" Then Response.Write "checked"%>>Apply to < 110 (Left LS) (-0.0000742)<br>
<input type=checkbox name=DEG130 value='Donor eGFR|Apply to > 130 (Right LS)|0.004994708|-130' <%If rs("DEG130") = "Apply to > 130 (Right LS)" Then Response.Write "checked"%>>Apply to > 130 (Right LS) (0.004994708)<br>
<input type=checkbox name=DEG value='Donor eGFR|Missing|-0.007618634|0' <%If rs("DEG") = "Missing" Then Response.Write "checked"%>>Missing (-0.007618634)<br>
</td></tr>
</table>
<%If job = "MD" Or job = "Nurse" Then Response.Write "<input type=submit name=btnSubmit value=Calculate>"
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing
conn_mindu.Close
Set conn_mindu = Nothing
conn_mindh.Close
Set conn_mindh = Nothing

Function Level(lc,inp)
  If lc = "DCU" Then Response.Write "<tr bgcolor=lightyellow><td align=center colspan=5>Median Donor</td></tr>"
  If inp = "r" Then
	If Len(Request(lc)) > 0 Then
		Level = LevelCoef(Request(lc),1)
		coef = LevelCoef(Request(lc),2)
		risk = CDbl(coef)
		riskt = riskt + risk
		Response.Write "<tr><td>" & Request("d"&lc) & "</td><td align=center>1</td><td>" & Level & "</td><td>" & coef & "</td><td>" & risk & "</td></tr>"
	Else
		Response.Write "<tr><td colspan=5><font color=red><b>Must select " & Request("d"&lc) & ".</td></tr>"
		err = "True"
	End If
  ElseIf inp = "c" Then
	If Len(Request(lc)) > 0 Then
		pred = LevelCoef(Request(lc),1)
		val = LevelCoef(Request(lc),2)
		Level = LevelCoef(Request(lc),3)
		coef = LevelCoef(Request(lc),4)
		risk = Round(CDbl(coef)*CDbl(val),11)
		riskt = riskt + risk
		Response.Write "<tr><td>" & pred & "</td><td align=center>" & val & "</td><td>" & Level & "</td><td>" & coef & "</td><td>" & risk & "</td></tr>"
	End If
  ElseIf inp = "ca" Then
	If Len(Request(lc)) > 0 Then
		pred = LevelCoef(Request(lc),1)
		val = LevelCoef(Request(lc),2)
		Level = LevelCoef(Request(lc),3)
		coef = LevelCoef(Request(lc),4)
		app = LevelCoef(Request(lc),5)
		If app > 0 Then
		  aval = app - val
		ElseIf app < 0 Then
		  aval = CDbl(app) + val
		Else
		  aval = val
		End If
		risk = Round(CDbl(coef)*CDbl(aval),11)
		riskt = riskt + risk
		Response.Write "<tr><td>" & pred & "</td><td align=center>" & val & "</td><td>" & Level & "</td><td>" & coef & "</td><td>" & risk & "</td></tr>"
	End If
  End If
End Function

Function LevelCoef(lc,pos)
  Dim cnt
  lcs = Split(lc,"|")
  For Each lcv in lcs
    cnt = cnt + 1
    If cnt = pos Then LevelCoef = lcv
  Next
End Function

Function getLab(MRN,patientId,mcode,labnum)
  Dim resultu,resulth,resulte,result,sql,labuDt,labhDt,labeDt,rs
  resultu = ""
  resulth = ""
  resulte = ""
  labuDt = CDate("1/1/1900")
  labhDt = labuDt
  labeDt = labuDt
  sql = "SELECT DISTINCT b.collect_dttm,r.result" & _
  " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r,mcode m" & _
  " WHERE i1.id = '" & MRN & "'" & _
  " AND i1.ent_id = i2.ent_id" & _
  " AND i2.id = b.pat_no" & _
  " AND b.result_status = 'F'" & _
  " AND b.pat_no = r.pat_no" & _
  " AND b.lab_batt_seq = r.lab_batt_seq" & _
  " AND r.result is not null" & _
  " AND r.test_mcode_seq = m.mcode_seq" & _
  " AND m.mcode = '" & mcode & "'" & _
  " ORDER BY b.collect_dttm desc"
  Set rs = conn_mindu.Execute(sql)
  If Not rs.EOF Then
    labuDt = CDate(rs("collect_dttm"))
    resultu = rs("result")
  End If
  rs.Close
  Set rs = Nothing
  Set rs = conn_mindh.Execute(sql)
  If Not rs.EOF Then
    labhDt = CDate(rs("collect_dttm"))
    resulth = rs("result")
  End If
  rs.Close
  Set rs = Nothing
  Set rs = conn_max.Execute("SELECT DISTINCT LabDate,LabValue" & _
  " FROM LabValues" & _
  " WHERE PatientID = " & patientId & _
  " AND LabNum = " & labnum & _
  " AND IsNumeric(LabValue) = 1" & _
  " ORDER BY LabDate desc")
  If Not rs.EOF Then
    labeDt = CDate(rs("LabDate"))
    resulte = rs("LabValue")
  End If
  rs.Close
  Set rs = Nothing
  If labuDt > labhDt And labuDt > labeDt Then
    result = resultu
  ElseIf labhDt > labuDt And labhDt > labeDt Then
    result = resulth
  Else
    result = resulte
  End If
  getLab = result
End Function
%>
</form>
</body>
</html>