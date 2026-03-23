<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html><body bgcolor=white style="font:10pt Arial">
<%Dim rsc,conn_max,conn_mindu,conn_mindh,htm
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mindu = Server.CreateObject("ADODB.Connection")
conn_mindu.Open Session("conn_mind")
Set conn_mindh = Server.CreateObject("ADODB.Connection")
conn_mindh.Open Session("conn_mindh")
Set rsc = conn_max.Execute("SELECT MRN='U'+Replace(d.HospitalNum,'-',''),d.LastName,d.FirstName,p.IdealBodyWeight,p.cmHeight" & _
",NotifyPerAntPlan=isnull(p.NotifyPerAntPlan,0),NotifyPerAntPlanAdded=isnull(p.NotifyPerAntPlanAdded,0)" & _
" FROM PatientDemographic d,WorkupLung w,PreTxLungClinical p" & _
" WHERE d.PatientID = " & Request("ID") & _
" AND d.PatientID = w.PatientID" & _
" AND w.ReferralID = p.ReferralID" & _
" ORDER BY w.ReferralDate desc")
If rsc.EOF Then
	Response.Write "<p><b>No Pre-Tx Info Found"
	Response.End
ElseIf Request("Action") = "Send" Then
    saveNote rsc("MRN"),Request("note"),"OTDAI^flex","Transplant Services",Date,"","","","","",""
    Response.Write "<p><font size=+1 color=purple>Sent to ORCA</font></p>"
    Response.Write Request("note")
    Response.End
End If
%>
<form action="txCmvStatus.asp?ID=<%=Request("ID")%>" method=post>
<%htm = "<div style='font:10pt Arial;width:670px'><p><b>" & rsc("LastName") & ", " & rsc("FirstName") & " " & rsc("MRN") & _
"<br>Donor/Recipient Vital Information</b></p>" & _
"Donor UNOS ID: "
If Request("Action") = "Print" Then
	htm = htm & Request("donorUnosID")
Else
	htm = htm & "<input type=text name=donorUnosID size=10>"
End If
htm = htm & "<br>Donor CMV Status: "
If Request("Action") = "Print" Then
	htm = htm & Request("donorCmv")
Else
	htm = htm & "<input type=radio name=donorCmv value=Positive>Positive " & _
	"<input type=radio name=donorCmv value=Negative>Negative " & _
	"<input type=radio name=donorCmv value=Unknown>Unknown"
End If
htm = htm & "<br>Recipient CMV Status: " & getCmv(rsc("MRN"),Request("ID")) & _
"<br>Donor EBV Status: "
If Request("Action") = "Print" Then
	htm = htm & Request("donorEbv")
Else
	htm = htm & "<input type=radio name=donorEbv value=Positive>Positive " & _
	"<input type=radio name=donorEbv value=Negative>Negative " & _
	"<input type=radio name=donorEbv value=Unknown>Unknown"
End If
htm = htm & "<br>Recipient EBV Status: " & getLab(rsc("MRN"),Request("ID"),"EBVIGG","71") & _
"<br>Ideal Body Weight: "
If Len(rsc("IdealBodyWeight")) > 0 Then
	htm = htm & Round(rsc("IdealBodyWeight"),2) & " kg"
Else
	htm = htm & "Unknown"
End If
htm = htm & "<br>Height: "
If Len(rsc("cmHeight")) > 0 Then
	htm = htm & Round(rsc("cmHeight"),2) & " cm"
Else
	htm = htm & "Unknown"
End If
htm = htm & "<br>Donor meets criteria for risk factors for blood-borne disease transmission: "
If Request("Action") = "Print" Then
	htm = htm & Request("donorBbd")
Else
	htm = htm & "<input type=radio name=donorBbd value=Yes>Yes " & _
	"<input type=radio name=donorBbd value=No>No"
End If
If Request("Action") <> "Print" Then
    htm = htm & "<br><i>If the Donor does NOT meet criteria for 'risk factors for blood borne disease transmission,' skip to the COVID19 screening questions."&_
    "<br>If the donor DOES meet criteria for 'risk factors for blood borne disease transmission,' provide the following information to the patient:</i>"&_
    "<br>Organ donors may have factors that increase the chance of contracting blood-borne viruses: HIV, HCV, and HBV. Your donor has risk criteria for contracting blood-borne viruses. However, your donor has tested negative for HIV, HCV, and HBV using very sensitive tests call nucleic acid testing. The chance of undetected HIV, HBV, or HCV is very low but never zero, even in donors who do not have risk criteria. Given the risk is never zero for any organ recipient, all patients will have HIV, HBV, and HCV testing about a month after transplant."
End If
If Request("donorBbd") = "Yes" Then htm = htm & "<br><br>Discussed with patient: Organ donors may have factors that increase the chance of contracting blood-borne viruses: HIV, HCV, and HBV. Your donor has risk criteria for contracting blood-borne viruses. However, your donor has tested negative for HIV, HCV, and HBV using very sensitive tests call nucleic acid testing. The chance of undetected HIV, HBV, or HCV is very low but never zero, even in donors who do not have risk criteria. Given the risk is never zero for any organ recipient, all patients will have HIV, HBV, and HCV testing about a month after transplant."
If Request("Action") <> "Print" Then
    htm = htm & "<br><br><i>Things to add to discussion with patient if it makes sense during the conversation:"&_
    "<li>To put it into perspective, you have a higher risk of dying in a plane crash than contracting a blood-borne virus from the donor."&_
    "<li>Most donors are in the hospital for at least several days before becoming an organ donor.  This decreases the risk of undetected virus even further as the tests can generally detect virus within several days."&_
    "<li>If asked, "&Chr(34)&"risk criteria"&Chr(34)&" include social behaviors or if the history of the donor is unknown.  No further information should be provided.</i>"
End If
If rsc("NotifyPerAntPlan") Or rsc("NotifyPerAntPlanAdded") Then
	htm = htm & "<br>Patient has perioperative antibiotic plan.  Refer to ORCA / Outpatient Records / Infectious Disease Note from Dr. Erika Lease."
End If
If Request("Action") = "Print" Then
  	htm = htm & "<p/>" & Replace(Request("comment"),vbcrlf,"<br>")
Else
	htm = htm & "<p/><textarea style='font:10pt Arial' rows=4 cols=60 name=comment></textarea>"
End If
htm = htm & "<p/><b>COVID-19 Screening Questions for Potential SOT Recipients</b>"
If Request("Action") <> "Print" Then htm = htm & "<p/><font color=red><b>Caller Instructions:</font> Initial approach over the phone: We recommend stressing that our goal with these questions is to protect both the potential recipient and also others. Specific wording could include:</b>"
htm = htm & "<p/>We are now asking all potential transplant recipients a series of questions about how you are feeling, where you have been, and who you have been in contact with recently in order to assess for risks of COVID-19, or coronavirus. This will help us determine how safe it is for you to get transplanted. If you are infected with the COVID-19 coronavirus and get transplanted, the infection could become more severe or even life-threatening. We also are trying to avoid exposures to other patients or hospital staff." & _
"<p/><b>Symptom Screen: Right now or in the past three days, have you had any of the following:</b>" & _
"<p/><table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'><tr bgcolor=lightyellow><td align=center>Yes/No</td><td align=center>Symptoms</td><td align=center>Comments/Details</td></tr>" & _
"<tr valign=top><td align=center nowrap>"
If Request("Action") = "Print" Then
	htm = htm & Request("fever")
Else
	htm = htm & "<input type=radio name=fever value=Yes>Yes<input type=radio name=fever value=No>No"
End If
htm = htm & "</td><td>A fever, which is a temperature above 100.4* F (38* C), or a subjective fever, where you haven't measured your temperature?  If subjective fever, can you measure your temperature?</td><td>"
If Request("Action") = "Print" Then
  	htm = htm & Replace(Request("feverC"),vbcrlf,"<br>")
Else
	htm = htm & "<textarea style='font:10pt Arial' rows=4 cols=45 name=feverC></textarea>"
End If
htm = htm & "</td></tr><tr valign=top><td align=center>"
If Request("Action") = "Print" Then
	htm = htm & Request("cough")
Else
	htm = htm & "<input type=radio name=cough value=Yes>Yes<input type=radio name=cough value=No>No"
End If
htm = htm & "</td><td>New or worsened cough that seems different than your lung disease?</td><td>"
If Request("Action") = "Print" Then
  	htm = htm & Replace(Request("coughC"),vbcrlf,"<br>")
Else
	htm = htm & "<textarea style='font:10pt Arial' rows=4 cols=45 name=coughC></textarea>"
End If
htm = htm & "</td></tr><tr valign=top><td align=center>"
If Request("Action") = "Print" Then
	htm = htm & Request("breath")
Else
	htm = htm & "<input type=radio name=breath value=Yes>Yes<input type=radio name=breath value=No>No"
End If
htm = htm & "</td><td>New or worsened shortness of breath or difficulty breathing that seems different than your lung disease?</td><td>"
If Request("Action") = "Print" Then
  	htm = htm & Replace(Request("breathC"),vbcrlf,"<br>")
Else
	htm = htm & "<textarea style='font:10pt Arial' rows=4 cols=45 name=breathC></textarea>"
End If
htm = htm & "</td></tr><tr valign=top><td align=center>"
If Request("Action") = "Print" Then
	htm = htm & Request("ache")
Else
	htm = htm & "<input type=radio name=ache value=Yes>Yes<input type=radio name=ache value=No>No"
End If
htm = htm & "</td><td>Body aches or muscle aches?</td><td>"
If Request("Action") = "Print" Then
  	htm = htm & Replace(Request("acheC"),vbcrlf,"<br>")
Else
	htm = htm & "<textarea style='font:10pt Arial' rows=4 cols=45 name=acheC></textarea>"
End If
htm = htm & "</td></tr><tr valign=top><td align=center>"
If Request("Action") = "Print" Then
	htm = htm & Request("cold")
Else
	htm = htm & "<input type=radio name=cold value=Yes>Yes<input type=radio name=cold value=No>No"
End If
htm = htm & "</td><td>Cold symptoms such as:<br>Stuffy, runny nose, nasal congestion?<br>Sore or scratchy throat?</td><td>"
If Request("Action") = "Print" Then
  	htm = htm & Replace(Request("coldC"),vbcrlf,"<br>")
Else
	htm = htm & "<textarea style='font:10pt Arial' rows=4 cols=45 name=coldC></textarea>"
End If
htm = htm & "</td></tr><tr valign=top><td align=center>"
If Request("Action") = "Print" Then
	htm = htm & Request("nausea")
Else
	htm = htm & "<input type=radio name=nausea value=Yes>Yes<input type=radio name=nausea value=No>No"
End If
htm = htm & "</td><td>Nausea, vomiting, or diarrhea?</td><td>"
If Request("Action") = "Print" Then
  	htm = htm & Replace(Request("nauseaC"),vbcrlf,"<br>")
Else
	htm = htm & "<textarea style='font:10pt Arial' rows=4 cols=45 name=nauseaC></textarea>"
End If
htm = htm & "</td></tr></table>" & _
"<p/><b>Exposures: In the last 3 weeks.  If yes, ask the patient to please describe what happened and document.</b>" & _
"<p/><table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'><tr bgcolor=lightyellow><td align=center>Yes/No</td><td align=center>Possible Exposure</td><td align=center>Comments/Details</td></tr>" & _
"<tr valign=top><td align=center nowrap>"
If Request("Action") = "Print" Then
	htm = htm & Request("dx")
Else
	htm = htm & "<input type=radio name=dx value=Yes>Yes<input type=radio name=dx value=No>No"
End If
htm = htm & "</td><td>Had any close contact, which is being within 6 feet of a person, with anyone who has been diagnosed with COVID-19 or coronavirus?</td><td>"
If Request("Action") = "Print" Then
  	htm = htm & Replace(Request("dxC"),vbcrlf,"<br>")
Else
	htm = htm & "<textarea style='font:10pt Arial' rows=4 cols=45 name=dxC></textarea>"
End If
htm = htm & "</td></tr><tr valign=top><td align=center>"
If Request("Action") = "Print" Then
	htm = htm & Request("symptom")
Else
	htm = htm & "<input type=radio name=symptom value=Yes>Yes<input type=radio name=symptom value=No>No"
End If
htm = htm & "</td><td>Had any close contact, which is being within 6 feet of a person, with anyone who had symptoms of COVID-19 or coronavirus, like the symptoms we just discussed? (Especially fever, cough, shortness of breath)</td><td>"
If Request("Action") = "Print" Then
  	htm = htm & Replace(Request("symptomC"),vbcrlf,"<br>")
Else
	htm = htm & "<textarea style='font:10pt Arial' rows=4 cols=45 name=symptomC></textarea>"
End If
htm = htm & "</td></tr><tr valign=top><td align=center>"
If Request("Action") = "Print" Then
	htm = htm & Request("visit")
Else
	htm = htm & "<input type=radio name=visit value=Yes>Yes<input type=radio name=visit value=No>No"
End If
htm = htm & "</td><td>Visited a hospital, nursing home, or other facility where people have been affected by COVID-19 or coronavirus?</td><td>"
If Request("Action") = "Print" Then
  	htm = htm & Replace(Request("visitC"),vbcrlf,"<br>")
Else
	htm = htm & "<textarea style='font:10pt Arial' rows=4 cols=45 name=visitC></textarea>"
End If
htm = htm & "</td></tr><tr valign=top><td align=center>"
If Request("Action") = "Print" Then
	htm = htm & Request("travel")
Else
	htm = htm & "<input type=radio name=travel value=Yes>Yes<input type=radio name=travel value=No>No"
End If
htm = htm & "</td><td>Traveled to or returned from a country outside of the United States? What country or countries?<li>Any country in Asia<li>Any country in Europe<li>Iran<li>Israel<li>A cruise ship</td><td>"
If Request("Action") = "Print" Then
  	htm = htm & Replace(Request("travelC"),vbcrlf,"<br>")
Else
	htm = htm & "<textarea style='font:10pt Arial' rows=4 cols=45 name=travelC></textarea>"
End If
htm = htm & "</td></tr></table>"
If Request("Action") <> "Print" Then htm = htm & "<p/><font color=red><b>Caller Instructions:</font> If the potential transplant recipient answers 'yes' to any of these questions, please obtain details and then contact the Tx Surgeon and/or Lung Tx Pulmonary MD.  Do not instruct the patient to come to UW until confirmed with Tx Surgeon and/or Lung Tx Pulm MD.</b>"
htm = htm & "</div>"
Response.Write htm
If Request("Action") = "Print" Then%>
	<p style="page-break-before:always">
	<input type=hidden name=Action value=Send>
	<input type=hidden name=note value="<%=htm%>">
	<input type=submit name=btnSubmit value="Send to ORCA"></form>
<%Else%>
	<input type="hidden" name="Action" value="Print">
	<input type=submit name=btnSubmit value='Print Preview'></form>
<%End If
rsc.Close
Set rsc = Nothing
conn_max.Close
Set conn_max = Nothing

Function getCmv(MRN,patientId)
	dim cmvGr,cmvRes
	cmvGr = getLab(MRN,patientId,"CMVGR","164")
	cmvRes = getLab(MRN,patientId,"CMVRES","59")
	If InStr(LCase(cmvGR),"pos") > 0 Then
		getCmv = cmvGr
	ElseIf InStr(LCase(cmvRes),"pos") > 0 Then
		getCmv = cmvRes
	Else
		getCmv = getLab(MRN,patientId,"CMVGR,CMVRES","164,59")
	End If
End Function

Function getLab(MRN,patientId,mcode,labnum)
  Dim resultu,resulth,resulte,result,sql,labuDt,labhDt,labeDt,labDt,rs
  resultu = ""
  resulth = ""
  resulte = ""
  labuDt = "1/1/1900"
  labhDt = labuDt
  labeDt = labuDt

  sql = "SELECT DISTINCT b.collect_dttm,result=t.lab_result_txt" & _
  " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r,lab_result_txt t,mcode m" & _
  " WHERE i1.id = '" & MRN & "'" & _
  " AND i1.ent_id = i2.ent_id" & _
  " AND i2.id = b.pat_no" & _
  " AND b.result_status = 'F'" & _
  " AND b.pat_no = r.pat_no" & _
  " AND b.lab_batt_seq = r.lab_batt_seq" & _
  " AND r.pat_no = t.pat_no" & _
  " AND r.lab_result_seq = t.lab_result_seq" & _
  " AND lower(t.lab_result_txt) not like '%cancel%'" & _
  " AND lower(t.lab_result_txt) not like '%correction%'" & _
  " AND t.lab_result_txt_order = 0" & _
  " AND t.note_no = 0" & _
  " AND r.test_mcode_seq = m.mcode_seq" & _
  " AND m.mcode in ('" & Replace(mcode,",","','") & "')" & _
  " ORDER BY b.collect_dttm desc"
  Set rs = conn_mindu.Execute(sql)
  If Not rs.EOF Then
    labuDt = rs("collect_dttm")
    resultu = rs("result")
  End If
  rs.Close
  Set rs = Nothing

  Set rs = conn_mindh.Execute(sql)
  If Not rs.EOF Then
    labhDt = rs("collect_dttm")
    resulth = rs("result")
  End If
  rs.Close
  Set rs = Nothing

  Set rs = conn_max.Execute("SELECT DISTINCT LabDate,LabValue" & _
  " FROM LabValues" & _
  " WHERE PatientID = " & patientId & _
  " AND LabNum in (" & labnum & ")" & _
  " AND Len(LabValue) > 0" & _
  " ORDER BY LabDate desc")
  If Not rs.EOF Then
    labeDt = rs("LabDate")
    resulte = rs("LabValue")
  End If
  rs.Close
  Set rs = Nothing

  If CDate(labuDt) > CDate(labhDt) And CDate(labuDt) > CDate(labeDt) Then
    labDt = labuDt
    result = resultu
  ElseIf CDate(labhDt) > CDate(labuDt) And CDate(labhDt) > CDate(labeDt) Then
    labDt = labhDt
    result = resulth
  Else
    labDt = labeDt
    result = resulte
  End If
  If Len(result) > 0 Then getLab = result & " on " & labDt
End Function
%>
</body></html>